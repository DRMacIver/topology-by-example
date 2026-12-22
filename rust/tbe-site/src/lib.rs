//! The native renderer of the Topology by Example site: page types that the Python builder
//! (`topology_by_example.site.build`) hands over are rendered here, from the same Jinja templates
//! (with MiniJinja), byte for byte as the Python builder renders them, in parallel, and written
//! and scanned for the site check as they are rendered.
//!
//! Whatever the native code does not model exactly is asked of the Python builder through a
//! [`Host`]: Markdown outside the native subset, code the fast highlighter leaves to Pygments,
//! the TeX lint, and the unescaping of unusual character references.

pub use minijinja;
pub use minijinja_contrib;

pub mod catalogue;
pub mod cells;
pub mod direct;
pub mod engine;
pub mod examples;
pub mod family;
pub mod lean;
pub mod mathtext;
pub mod notation;
pub mod pages;
pub mod property;
pub mod reasons;
pub mod space;
pub mod theorem;

/// What the native renderer asks of the Python builder. Every call may fail with the Python
/// error, which stops the build; the binding keeps the error and raises it.
pub trait Host: Send + Sync {
    /// Python-Markdown's conversion of a Lean docstring (math already replaced by tokens).
    fn markdown(&self, text: &str) -> Result<String, String>;
    /// `lean_pages.highlight` of a block the fast highlighter hands back.
    fn highlight(
        &self,
        code: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        self_href: Option<&str>,
    ) -> Result<String, String>;
    /// `render.lint_tex` (fails with the build's error for a formula that does not parse).
    fn lint_tex(&self, latex: &str, place: &str) -> Result<(), String>;
    /// `Site.lean_doc`, for a docstring the native port leaves to Python.
    fn lean_doc(
        &self,
        text: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        top: bool,
    ) -> Result<String, String>;
    /// `html.unescape` (``attr``: the attribute-value variant `html.parser` uses).
    fn unescape(&self, s: &str, attr: bool) -> Result<String, String>;
    /// `Site.body`, for a content body outside the native markdown/link subset.
    /// Returns `(html, excluded_links)` where `excluded_links` are `(source, rel)` pairs.
    fn content_body(
        &self,
        _text: &str,
        _path: &str,
        _root: &str,
        _shift: usize,
    ) -> Result<(String, Vec<(String, String)>), String> {
        Err("content_body not implemented on host".into())
    }
}

/// An error of the native renderer: a Python error kept by the host, or the build's own error
/// (Python's `SiteError`) with its message.
#[derive(Debug)]
pub enum RenderError {
    Host(String),
    Site(String),
}

impl std::fmt::Display for RenderError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            RenderError::Host(m) | RenderError::Site(m) => f.write_str(m),
        }
    }
}
