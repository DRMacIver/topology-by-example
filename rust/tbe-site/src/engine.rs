//! The template environment: MiniJinja set up to render the site's Jinja templates exactly as
//! the Python builder's Jinja environment does (`trim_blocks`, `lstrip_blocks`, strict undefined,
//! markupsafe's escaping and Python's spelling of `None`, `True` and `False`), and what every
//! page shares: MathJax loading and the writing and scanning of the page.

use std::path::{Path, PathBuf};

use minijinja::value::{Value, ValueKind};
use minijinja::{Environment, Error, ErrorKind, UndefinedBehavior};

use crate::{Host, RenderError};

/// markupsafe's escaping (`&<>"'`).
pub fn escape_into(out: &mut String, s: &str) {
    tbe_kernels::leanhl::escape_into(out, s)
}

pub fn escape(s: &str) -> String {
    let mut out = String::with_capacity(s.len() + 8);
    escape_into(&mut out, s);
    out
}

/// The environment for the templates in `dir`.
pub fn environment(dir: PathBuf) -> Environment<'static> {
    let mut env = Environment::new();
    env.set_syntax(
        minijinja::syntax::SyntaxConfig::builder()
            .trim_blocks(true)
            .lstrip_blocks(true)
            .build()
            .expect("syntax"),
    );
    env.set_undefined_behavior(UndefinedBehavior::Strict);
    env.set_unknown_method_callback(minijinja_contrib::pycompat::unknown_method_callback);
    env.set_loader(move |name| {
        let p = dir.join(name);
        match std::fs::read_to_string(&p) {
            Ok(s) => Ok(Some(s)),
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(None),
            Err(e) => Err(Error::new(
                ErrorKind::InvalidOperation,
                format!("cannot read {}: {e}", p.display()),
            )),
        }
    });
    env.set_formatter(|out, _state, value| {
        let mut s = String::new();
        format_value(&mut s, value)?;
        out.write_str(&s)
            .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
    });
    env
}

/// What Jinja (with markupsafe) prints for a value.
pub fn format_value(out: &mut String, value: &Value) -> Result<(), Error> {
    if value.is_safe() {
        out.push_str(value.as_str().unwrap_or_default());
        return Ok(());
    }
    match value.kind() {
        // (what a conditional expression without `else` gives where its condition fails: the
        // engine stops at any other undefined value before it is printed)
        ValueKind::Undefined => Ok(()),
        ValueKind::None => {
            out.push_str("None");
            Ok(())
        }
        ValueKind::Bool => {
            out.push_str(if value.is_true() { "True" } else { "False" });
            Ok(())
        }
        ValueKind::String => {
            escape_into(out, value.as_str().unwrap_or_default());
            Ok(())
        }
        ValueKind::Number => {
            if let Some(i) = value.as_i64() {
                out.push_str(&i.to_string());
                Ok(())
            } else {
                Err(Error::new(
                    ErrorKind::InvalidOperation,
                    "printing a non-integer number",
                ))
            }
        }
        _ => {
            if let Some(pieces) = value.downcast_object_ref::<crate::pages::Pieces>() {
                // markup, joined here
                pieces.write(out);
                Ok(())
            } else if let Some(markup) = value.downcast_object_ref::<crate::cells::Markup>() {
                // markup made of the build's cell table, written here
                markup
                    .table
                    .write(&markup.spec, markup.root, out)
                    .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
            } else if let Some(markup) = value.downcast_object_ref::<crate::examples::Markup>() {
                // a list of examples, written here
                markup
                    .table
                    .write(markup.study, markup.root, &markup.list, out)
                    .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
            } else {
                Err(Error::new(
                    ErrorKind::InvalidOperation,
                    format!("printing a {:?}", value.kind()),
                ))
            }
        }
    }
}

/// How pages load MathJax (`Site._mathjax`): the inline configuration, the script's source (a
/// path below the site root when vendored), and its SRI attribute.
pub struct MathJax {
    pub config_script: String,
    pub src: String,
    pub vendored: bool,
    pub sri: String,
}

/// `_HAS_MATH`: `class=\\?"math[ \\"]`.
fn has_math(html: &str) -> bool {
    // (`"math` is rare where `class=` is not: a page of code has one for every token)
    let b = html.as_bytes();
    html.match_indices("\"math").any(|(k, _)| {
        matches!(b.get(k + 5), Some(b' ' | b'\\' | b'"'))
            && (b[..k].ends_with(b"class=") || b[..k].ends_with(b"class=\\"))
    })
}

impl MathJax {
    /// `Site._mathjax(html, root)`.
    pub fn apply(&self, html: &str, root: &str, force: bool) -> Result<String, RenderError> {
        let has = force || has_math(html);
        let (head, note) = if has {
            let src = if self.vendored {
                format!("{root}{}", self.src)
            } else {
                self.src.clone()
            };
            (
                format!(
                    "<script>{}</script>\n<script defer src=\"{}\"{}></script>",
                    self.config_script,
                    escape(&src),
                    self.sri
                ),
                "<noscript><p class=\"noscript-note\">The mathematics on this page is shown as TeX source; \
                 it is typeset by MathJax, which needs JavaScript.</p></noscript>"
                    .to_string(),
            )
        } else {
            (String::new(), String::new())
        };
        // each marker once: both begin alike, so one search finds them
        const HEAD: &str = "<!--MATHJAX-->";
        const NOTE: &str = "<!--MATHJAX-NOSCRIPT-->";
        let (mut heads, mut notes) = ((0, 0), (0, 0));
        for (k, _) in html.match_indices("<!--MATHJAX-") {
            let rest = &html[k..];
            if rest.starts_with(HEAD) {
                heads = (heads.0 + 1, k);
            } else if rest.starts_with(NOTE) {
                notes = (notes.0 + 1, k);
            }
        }
        for (marker, n) in [(HEAD, heads.0), (NOTE, notes.0)] {
            if n != 1 {
                return Err(RenderError::Site(format!(
                    "template marker {marker} must occur exactly once"
                )));
            }
        }
        let mut parts = [(heads.1, HEAD.len(), head), (notes.1, NOTE.len(), note)];
        parts.sort_by_key(|p| p.0);
        let mut out = String::with_capacity(html.len() + parts[0].2.len() + parts[1].2.len());
        let mut at = 0;
        for (k, len, text) in &parts {
            out.push_str(&html[at..*k]);
            out.push_str(text);
            at = k + len;
        }
        out.push_str(&html[at..]);
        let html = out;
        Ok(html)
    }
}

/// A page as written: its path and its scan (`None` where the native scanner leaves the page to
/// `html.parser`).
pub struct Written {
    pub path: String,
    pub scan: Option<tbe_kernels::htmlscan::Scan>,
}

/// Write a page below `out` and scan it as `check.scan_text` does.
pub fn write_and_scan(
    out: &Path,
    path: &str,
    html: &str,
    resources: bool,
    host: &dyn Host,
) -> Result<Written, RenderError> {
    let p = out.join(path);
    if let Some(dir) = p.parent() {
        std::fs::create_dir_all(dir)
            .map_err(|e| RenderError::Site(format!("{}: {e}", dir.display())))?;
    }
    std::fs::write(&p, html).map_err(|e| RenderError::Site(format!("{}: {e}", p.display())))?;
    let normalised;
    let text = if html.contains('\r') {
        normalised = html.replace("\r\n", "\n").replace('\r', "\n");
        normalised.as_str()
    } else {
        html
    };
    let err: std::cell::RefCell<Option<String>> = std::cell::RefCell::new(None);
    let un = |s: &str, attr: bool| -> String {
        match unescape_simple(s) {
            Some(v) => v,
            None => match host.unescape(s, attr) {
                Ok(v) => v,
                Err(e) => {
                    err.borrow_mut().get_or_insert(e);
                    String::new()
                }
            },
        }
    };
    let scan = tbe_kernels::htmlscan::scan(text, resources, |s| un(s, false), |s| un(s, true));
    if let Some(e) = err.into_inner() {
        return Err(RenderError::Host(e));
    }
    Ok(Written {
        path: path.to_string(),
        scan,
    })
}

/// `html.unescape` for text whose only character references are `&amp;`, `&lt;`, `&gt;`,
/// `&quot;`, `&#34;` and `&#39;` (then both variants agree); `None` for anything else.
fn unescape_simple(s: &str) -> Option<String> {
    if !s.contains('&') {
        return Some(s.to_string());
    }
    let mut out = String::with_capacity(s.len());
    let mut rest = s;
    while let Some(k) = rest.find('&') {
        out.push_str(&rest[..k]);
        let r = &rest[k..];
        let (rep, len) = if r.starts_with("&amp;") {
            ('&', 5)
        } else if r.starts_with("&lt;") {
            ('<', 4)
        } else if r.starts_with("&gt;") {
            ('>', 4)
        } else if r.starts_with("&quot;") {
            ('"', 6)
        } else if r.starts_with("&#34;") {
            ('"', 5)
        } else if r.starts_with("&#39;") {
            ('\'', 5)
        } else {
            return None;
        };
        out.push(rep);
        rest = &r[len..];
    }
    out.push_str(rest);
    Some(out)
}
