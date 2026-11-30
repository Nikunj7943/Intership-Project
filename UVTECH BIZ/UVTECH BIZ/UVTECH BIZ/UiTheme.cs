using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Windows.Forms;

namespace UVTECH_BIZ
{
    // Ek hi jagah se saare forms ka background + emoji (logic yahin, forms me sirf UiTheme.Apply(this)).
    public static class UiTheme
    {
        public static readonly Color FormBack = Color.FromArgb(240, 245, 251);

        // Exact text (lowercase) -> emoji, Buttons / Toolbar / Menu
        private static readonly Dictionary<string, string> ActionIcons = new Dictionary<string, string>
        {
            { "add", "➕" }, { "edit", "\U0001F4DD" }, { "update", "\U0001F504" },
            { "delete", "\U0001F5D1" }, { "close", "❌" }, { "search", "\U0001F50D" },
            { "save", "\U0001F4BE" }, { "export", "\U0001F4E4" },
            { "master", "\U0001F4C1" }, { "customer", "\U0001F465" }, { "supplier", "\U0001F69A" },
            { "item", "\U0001F4E6" }, { "transaction", "\U0001F4B1" },
            { "purchase invoice", "\U0001F6D2" }, { "sales invoice", "\U0001F9FE" },
            { "receipt", "\U0001F4E5" }, { "payment", "\U0001F4B3" },
            { "administation", "⚙" }, { "user", "\U0001F464" },
            { "login", "\U0001F511" }, { "forgot password", "❓" }
        };

        // Label keyword (pehla match jeetta hai) -> emoji
        private static readonly KeyValuePair<string, string>[] LabelIcons =
        {
            new KeyValuePair<string,string>("username", "\U0001F464"),
            new KeyValuePair<string,string>("user name", "\U0001F464"),
            new KeyValuePair<string,string>("password", "\U0001F512"),
            new KeyValuePair<string,string>("address", "\U0001F4CD"),
            new KeyValuePair<string,string>("phone", "\U0001F4DE"),
            new KeyValuePair<string,string>("contact name", "\U0001F9D1"),
            new KeyValuePair<string,string>("city", "\U0001F3D9"),
            new KeyValuePair<string,string>("postcode", "\U0001F4EE"),
            new KeyValuePair<string,string>("country", "\U0001F30D"),
            new KeyValuePair<string,string>("date", "\U0001F4C5"),
            new KeyValuePair<string,string>("amount", "\U0001F4B0"),
            new KeyValuePair<string,string>("quantity", "\U0001F522"),
            new KeyValuePair<string,string>("rate", "\U0001F4B2"),
            new KeyValuePair<string,string>("price", "\U0001F4B2"),
            new KeyValuePair<string,string>("notes", "\U0001F4DD"),
            new KeyValuePair<string,string>("barcode", "\U0001F516"),
            new KeyValuePair<string,string>("code", "\U0001F516"),
            new KeyValuePair<string,string>("group", "\U0001F5C2"),
            new KeyValuePair<string,string>("reference", "\U0001F517"),
            new KeyValuePair<string,string>("name", "\U0001F3F7"),
            new KeyValuePair<string,string>(" no", "\U0001F522"),
        };

        public static void Apply(Form form)
        {
            form.Load += (s, e) => ApplyNow(form);
        }

        private static void ApplyNow(Form form)
        {
            // Background: sirf jab designer me custom color nahi diya (Login/Dashboard ka apna design safe rehta hai)
            if (form.BackColor == SystemColors.Control)
                form.BackColor = FormBack;
            foreach (MdiClient mdi in form.Controls.OfType<MdiClient>())
                mdi.BackColor = FormBack;

            foreach (Control c in Flatten(form))
            {
                if (c is Button) TryPrefix(c, LookupAction(c.Text));
                else if (c is Label) TryPrefix(c, LookupLabel(c.Text));
                else if (c is ToolStrip ts) ApplyToolStrip(ts);
            }
            // Menu/Toolbar items (ToolStrip ko Flatten me Control ki tarah milta hai)
        }

        private static void ApplyToolStrip(ToolStrip ts)
        {
            foreach (ToolStripItem item in ItemsOf(ts.Items))
            {
                if (item is ToolStripLabel && !(item is ToolStripButton)) continue;
                if (item is ToolStripStatusLabel) continue;
                string icon = LookupAction(item.Text);
                if (icon != null && !HasIcon(item.Text)) item.Text = icon + " " + item.Text;
            }
        }

        private static IEnumerable<ToolStripItem> ItemsOf(ToolStripItemCollection items)
        {
            foreach (ToolStripItem i in items)
            {
                yield return i;
                if (i is ToolStripDropDownItem dd)
                    foreach (ToolStripItem sub in ItemsOf(dd.DropDownItems))
                        yield return sub;
            }
        }

        private static IEnumerable<Control> Flatten(Control root)
        {
            foreach (Control c in root.Controls)
            {
                yield return c;
                foreach (Control sub in Flatten(c)) yield return sub;
            }
        }

        private static bool HasIcon(string text)
        {
            return !string.IsNullOrEmpty(text) && text[0] > 127;
        }

        private static string LookupAction(string text)
        {
            if (string.IsNullOrWhiteSpace(text) || HasIcon(text)) return null;
            string icon;
            return ActionIcons.TryGetValue(text.Trim().ToLowerInvariant(), out icon) ? icon : null;
        }

        private static string LookupLabel(string text)
        {
            if (string.IsNullOrWhiteSpace(text) || HasIcon(text)) return null;
            string t = text.Trim().ToLowerInvariant();
            if (!t.Any(char.IsLetter) || t.Length < 3) return null;
            foreach (var kv in LabelIcons)
                if (t.Contains(kv.Key)) return kv.Value;
            return null;
        }

        // Emoji tabhi lagta hai jab text control me fit ho aur padosi control se na takraye
        private static void TryPrefix(Control c, string icon)
        {
            if (icon == null) return;
            string old = c.Text;
            string text = icon + " " + old;
            Size need = TextRenderer.MeasureText(text, c.Font);
            Rectangle proposed;
            if (c is Label lbl && lbl.AutoSize)
                proposed = new Rectangle(c.Location, new Size(need.Width + 6, c.Height));
            else if (need.Width + 12 > c.Width)
                return; // fixed-size button/label me jagah nahi
            else
                proposed = c.Bounds;

            if (c.Parent != null && c.Parent.Controls.Cast<Control>()
                    .Any(o => o != c && o.Visible && o.Bounds.IntersectsWith(proposed)))
                return;
            c.Text = text;
        }
    }
}
