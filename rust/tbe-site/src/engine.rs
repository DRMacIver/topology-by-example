//! The template environment: MiniJinja set up to render the site's Jinja templates exactly as
//! the Python builder's Jinja environment does (`trim_blocks`, `lstrip_blocks`, strict undefined,
//! markupsafe's escaping and Python's spelling of `None`, `True` and `False`), and what every
//! page shares: MathJax loading and the writing and scanning of the page.

use std::path::{Path, PathBuf};
use std::sync::atomic::AtomicU64;
use std::sync::{Arc, Mutex, OnceLock, RwLock};
use std::time::UNIX_EPOCH;

use minijinja::value::{Value, ValueKind};
use minijinja::{context, Environment, Error, ErrorKind, UndefinedBehavior};
use rustc_hash::{FxHashMap, FxHashSet};

use tbe_kernels::htmlscan::{vouch_block, Region, VouchedBlock};

use crate::{Host, RenderError};

fn scan_templates(root: &Path, cur: &Path, out: &mut Vec<(String, PathBuf, u64, u128)>) {
    let Ok(rd) = std::fs::read_dir(cur) else { return };
    for entry in rd.flatten() {
        let path = entry.path();
        let Ok(meta) = entry.metadata() else { continue };
        if meta.is_dir() {
            scan_templates(root, &path, out);
        } else if meta.is_file() {
            let Ok(rel) = path.strip_prefix(root) else { continue };
            let name = rel.to_string_lossy().replace('\\', "/");
            let mtime = meta
                .modified()
                .ok()
                .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
                .map_or(0, |d| d.as_nanos());
            out.push((name, path, meta.len(), mtime));
        }
    }
}

fn build_base_environment(dir: PathBuf, files: &[(String, PathBuf, u64, u128)]) -> Environment<'static> {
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
    for (name, path, _, _) in files {
        if let Ok(src) = std::fs::read_to_string(path) {
            let _ = env.add_template_owned(name.clone(), src);
        }
    }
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
        // what is printed as it stands is written as it stands
        let plain = if value.is_safe() {
            value.as_str()
        } else if let Some(code) = value.downcast_object_ref::<Code>() {
            return code.print(out);
        } else if let Some(nav) = value.downcast_object_ref::<VouchedNav>() {
            return nav.print(out);
        } else if value.kind() == ValueKind::String {
            value.as_str().filter(|s| !needs_escape(s))
        } else {
            None
        };
        if let Some(text) = plain {
            return out
                .write_str(text)
                .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"));
        }
        // (made in the text the thread's last such value was made in)
        thread_local! {
            static SCRATCH: std::cell::Cell<String> = const { std::cell::Cell::new(String::new()) };
        }
        let mut s = SCRATCH.take();
        s.clear();
        let done = if let Some(markup) = value.downcast_object_ref::<crate::examples::Markup>() {
            // a list of examples, written here: where it goes straight into a page, with what
            // the scan of each item found when it was supplied (see `Code::print`)
            let mut runs = Vec::new();
            let before = PAGE.with_borrow(|p| p.on.then_some(p.buf.len()));
            markup
                .table
                .write_noting(markup.study, markup.root, &markup.list, &mut s, &mut runs)
                .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
                .and_then(|_| {
                    out.write_str(&s)
                        .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))?;
                    if let Some(before) = before {
                        PAGE.with_borrow_mut(|p| {
                            if p.buf.len() == before + s.len() {
                                p.regions.extend(runs.into_iter().map(|(start, end, links)| Region {
                                    start: before + start,
                                    end: before + end,
                                    links,
                                    ids: Vec::new(),
                                    landmarks: Vec::new(),
                                    resources: Vec::new(),
                                    whole: true,
                                }));
                            }
                        });
                    }
                    Ok(())
                })
        } else if let Some(markup) = value.downcast_object_ref::<crate::cells::Markup>() {
            let mut regions = Vec::new();
            let before = PAGE.with_borrow(|p| p.on.then_some(p.buf.len()));
            // `Spec::Proofs` emits many `id`s and internal links where allocating per-cell strings
            // for `Noter` costs more than `htmlscan`'s fast SIMD pass; vouch the link-heavy lists
            // (`Derived`, `Column`, `FactSpaces`, `Rows`, `Facts`) instead.
            let vouch_spec = before.is_some()
                && !matches!(markup.spec, crate::cells::Spec::Proofs { .. });
            if vouch_spec {
                markup
                    .table
                    .write_noting(&markup.spec, markup.root, &mut s, &mut regions)
                    .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
                    .and_then(|_| {
                        out.write_str(&s)
                            .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))?;
                        if let Some(before) = before {
                            PAGE.with_borrow_mut(|p| {
                                if p.buf.len() == before + s.len() {
                                    for mut reg in regions {
                                        reg.start += before;
                                        reg.end += before;
                                        p.regions.push(reg);
                                    }
                                }
                            });
                        }
                        Ok(())
                    })
            } else {
                markup
                    .table
                    .write(&markup.spec, markup.root, &mut s)
                    .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
                    .and_then(|()| {
                        out.write_str(&s)
                            .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
                    })
            }
        } else {
            format_value(&mut s, value).and_then(|()| {
                out.write_str(&s)
                    .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
            })
        };
        if s.capacity() <= KEEP_BUFFER {
            SCRATCH.set(s);
        }
        done
    });
    env
}

/// markupsafe's escaping (`&<>"'`).
pub fn escape_into(out: &mut String, s: &str) {
    tbe_kernels::leanhl::escape_into(out, s)
}

pub fn escape(s: &str) -> String {
    let mut out = String::with_capacity(s.len() + 8);
    escape_into(&mut out, s);
    out
}

/// The shared environment for the templates in `dir` (reusing the pre-parsed template cache when
/// `dir`'s files have not changed, without cloning the compiled `Environment`).
pub fn environment_arc(dir: PathBuf) -> Arc<Environment<'static>> {
    struct CachedEnv {
        dir_mtime: u128,
        files: Vec<(PathBuf, u64, u128)>,
        env: Arc<Environment<'static>>,
    }
    static CACHE: OnceLock<Mutex<FxHashMap<PathBuf, CachedEnv>>> = OnceLock::new();
    let dir_mtime = std::fs::metadata(&dir)
        .ok()
        .and_then(|m| m.modified().ok())
        .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
        .map_or(0, |d| d.as_nanos());
    let cache = CACHE.get_or_init(|| Mutex::new(FxHashMap::default()));
    if let Ok(guard) = cache.lock() {
        if let Some(entry) = guard.get(&dir) {
            if entry.dir_mtime == dir_mtime
                && entry.files.iter().all(|(p, sz, mt)| {
                    std::fs::metadata(p).ok().is_some_and(|m| {
                        m.len() == *sz
                            && m.modified()
                                .ok()
                                .and_then(|t| t.duration_since(UNIX_EPOCH).ok())
                                .map_or(0, |d| d.as_nanos())
                                == *mt
                    })
                })
            {
                return entry.env.clone();
            }
        }
    }
    let mut files = Vec::new();
    scan_templates(&dir, &dir, &mut files);
    files.sort_by(|a, b| a.0.cmp(&b.0));
    let env = Arc::new(build_base_environment(dir.clone(), &files));
    let cached_files: Vec<(PathBuf, u64, u128)> = files
        .into_iter()
        .map(|(_, p, sz, mt)| (p, sz, mt))
        .collect();
    if let Ok(mut guard) = cache.lock() {
        if guard.len() > 16 {
            guard.clear();
        }
        guard.insert(
            dir,
            CachedEnv {
                dir_mtime,
                files: cached_files,
                env: env.clone(),
            },
        );
    }
    env
}

/// The environment for the templates in `dir` (reusing the pre-parsed template cache when
/// `dir`'s files have not changed).
pub fn environment(dir: PathBuf) -> Environment<'static> {
    (*environment_arc(dir)).clone()
}

/// Highlighted code, printed as it is (markup that is not copied to become a value), with the
/// links the highlighter noted as it wrote them: where the code is printed straight into a
/// page ([`render_page`]), the page's scan need not read it ([`htmlscan::Region`]).
#[derive(Debug)]
pub struct Code {
    html: String,
    /// (taken by the first printing into a page)
    links: std::sync::Mutex<Option<Vec<(String, u32)>>>,
}

thread_local! {
    /// The text of code that was printed and dropped, for the thread's next.
    static SPARE: std::cell::Cell<String> = const { std::cell::Cell::new(String::new()) };
}

impl Drop for Code {
    fn drop(&mut self) {
        let mut html = std::mem::take(&mut self.html);
        if html.capacity() <= KEEP_BUFFER {
            html.clear();
            // (the larger of the two is kept)
            let _ = SPARE.try_with(|spare| {
                let held = spare.take();
                spare.set(if held.capacity() > html.capacity() { held } else { html });
            });
        }
    }
}

impl Code {
    /// `links`: `None` for code that a scan must read.
    pub fn new(html: String, links: Option<Vec<(String, u32)>>) -> Self {
        Code { html, links: std::sync::Mutex::new(links) }
    }

    /// An empty text to write code in (that of code this thread has done with, if any).
    pub fn buffer() -> String {
        SPARE.take()
    }

    fn print(&self, out: &mut minijinja::Output<'_>) -> Result<(), Error> {
        let before = PAGE.with_borrow(|p| p.on.then_some(p.buf.len()));
        out.write_str(&self.html)
            .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))?;
        let Some(before) = before else { return Ok(()) };
        PAGE.with_borrow_mut(|p| {
            // (only where the page itself was written to, not something that keeps the
            // output for another use: then the page is that much longer, and ends with the code)
            if !self.html.is_empty() && p.buf.len() == before + self.html.len() {
                if let Some(links) = self.links.lock().unwrap().take() {
                    p.regions.push(Region { start: before, end: p.buf.len(), links, ids: Vec::new(), landmarks: Vec::new(), resources: Vec::new(), whole: false });
                }
            }
        });
        Ok(())
    }
}

impl minijinja::value::Object for Code {
    fn render(self: &std::sync::Arc<Self>, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.html)
    }
}

/// The page a thread is rendering: what the template has written of it, and the stretches of
/// it that are highlighted code printed there.
#[derive(Default)]
struct PageSink {
    on: bool,
    buf: Vec<u8>,
    regions: Vec<Region>,
}

thread_local! {
    static PAGE: std::cell::RefCell<PageSink> = Default::default();
}

struct PageWriter;

impl std::io::Write for PageWriter {
    fn write(&mut self, bytes: &[u8]) -> std::io::Result<usize> {
        PAGE.with_borrow_mut(|p| p.buf.extend_from_slice(bytes));
        Ok(bytes.len())
    }

    fn flush(&mut self) -> std::io::Result<()> {
        Ok(())
    }
}

/// A page's buffer is kept for the thread's next page unless it is larger than this.
const KEEP_BUFFER: usize = 64 << 20;

/// Render a page of `template`: its text, and the stretches of it that a scan need not read.
pub fn render_page(
    template: &minijinja::Template<'_, '_>,
    ctx: Value,
) -> Result<(String, Vec<Region>), Error> {
    if PAGE.with_borrow(|p| p.on) {
        // (a page within a page, which nothing renders: without the thread's buffer)
        return template.render(ctx).map(|html| (html, Vec::new()));
    }
    PAGE.with_borrow_mut(|p| {
        p.on = true;
        p.buf.clear();
        p.regions.clear();
    });
    let result = template.render_captured_to(ctx, PageWriter).map(drop);
    let (buf, regions) = PAGE.with_borrow_mut(|p| {
        p.on = false;
        (std::mem::take(&mut p.buf), std::mem::take(&mut p.regions))
    });
    result?;
    // SAFETY: the buffer is the concatenation of what the template engine wrote, each piece
    // the bytes of a whole `&str` or of a character (`fmt::Write` through `io::Write::write_all`).
    Ok((unsafe { String::from_utf8_unchecked(buf) }, regions))
}

/// Take the thread's recycled page buffer (or allocate one with at least `min_cap` bytes).
pub(crate) fn take_buffer(min_cap: usize) -> String {
    let mut buf = PAGE.with_borrow_mut(|p| {
        if !p.on && p.buf.capacity() > 0 {
            let mut b = std::mem::take(&mut p.buf);
            b.clear();
            b
        } else {
            Vec::with_capacity(min_cap)
        }
    });
    if buf.capacity() < min_cap {
        buf.reserve(min_cap);
    }
    String::from_utf8(buf).expect("empty buffer is valid utf-8")
}

/// Give a page's text back when it is done with, for the thread's next page to be written in.
pub fn recycle(html: String) {
    if html.capacity() <= KEEP_BUFFER {
        PAGE.with_borrow_mut(|p| {
            if !p.on && p.buf.capacity() < html.capacity() {
                p.buf = html.into_bytes();
                p.buf.clear();
            }
        });
    }
}

/// Whether markupsafe's escaping changes `s`.
#[inline]
pub(crate) fn needs_escape(s: &str) -> bool {
    tbe_kernels::leanhl::find_escape_byte(s.as_bytes()).is_some()
}

/// What Jinja (with markupsafe) prints for a value.
pub fn format_value(out: &mut String, value: &Value) -> Result<(), Error> {
    if value.is_safe() {
        out.push_str(value.as_str().unwrap_or_default());
        return Ok(());
    }
    if let Some(code) = value.downcast_object_ref::<Code>() {
        out.push_str(&code.html);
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
pub fn has_math(html: &str) -> bool {
    // (`"math` is rare where `class=` is not: a page of code has one for every token)
    let b = html.as_bytes();
    memchr::memmem::find_iter(b, "\"math").any(|k| {
        matches!(b.get(k + 5), Some(b' ' | b'\\' | b'"'))
            && (b[..k].ends_with(b"class=") || b[..k].ends_with(b"class=\\"))
    })
}

/// Like [`has_math`], skipping byte ranges known not to contain `"math`.
pub fn has_math_skipping(html: &str, skip: &[(usize, usize)]) -> bool {
    if skip.is_empty() {
        return has_math(html);
    }
    let mut pos = 0usize;
    for &(s, e) in skip {
        if s > pos && has_math(&html[pos..s]) {
            return true;
        }
        if e > pos {
            pos = e;
        }
    }
    pos < html.len() && has_math(&html[pos..])
}

impl MathJax {
    /// The inline `<script>` tags for `<head>` and `<noscript>` note for `<main>` when `has` is true.
    pub fn head_and_note(&self, root: &str, has: bool) -> (String, &'static str) {
        if !has {
            return (String::new(), "");
        }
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
             it is typeset by MathJax, which needs JavaScript.</p></noscript>",
        )
    }

    /// `Site._mathjax(html, root)`.
    pub fn apply(&self, html: String, root: &str, force: bool) -> Result<String, RenderError> {
        self.apply_to(html, root, force, &mut [])
    }

    /// [`MathJax::apply`] to a page with `regions` (none of which holds a marker), which are
    /// moved with the text.
    pub fn apply_to(
        &self,
        mut html: String,
        root: &str,
        force: bool,
        regions: &mut [Region],
    ) -> Result<String, RenderError> {
        let has = force || has_math(&html);
        let (head, note_str) = self.head_and_note(root, has);
        let note = note_str.to_string();
        // each marker once: both begin alike, so one search finds them
        const HEAD: &str = "<!--MATHJAX-->";
        const NOTE: &str = "<!--MATHJAX-NOSCRIPT-->";
        let (mut heads, mut notes) = ((0, 0), (0, 0));
        for k in memchr::memmem::find_iter(html.as_bytes(), "<!--MATHJAX-") {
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
        // in place, the later marker first (so the earlier one stays where it was found)
        let mut parts = [(heads.1, HEAD.len(), head), (notes.1, NOTE.len(), note)];
        parts.sort_by_key(|p| std::cmp::Reverse(p.0));
        for (k, len, text) in &parts {
            html.replace_range(*k..*k + *len, text);
            for r in regions.iter_mut().filter(|r| r.start >= *k) {
                // (a stretch that held the marker is no longer one)
                if r.start < *k + *len {
                    (r.start, r.end) = (0, 0);
                } else {
                    r.start = r.start - *len + text.len();
                    r.end = r.end - *len + text.len();
                }
            }
        }
        Ok(html)
    }
}

/// A page as written: its path and its scan (`None` where the native scanner leaves the page to
/// `html.parser`).
pub struct Written {
    pub path: String,
    pub scan: Option<tbe_kernels::htmlscan::Scan>,
}

/// Pre-opened directory descriptors for `openat` fast file writes on Unix (falls back cleanly
/// to `std::fs::write` for paths not in the map or on non-Unix platforms).
pub struct DirFds {
    #[cfg(unix)]
    fds: FxHashMap<String, std::os::fd::RawFd>,
}

#[cfg(unix)]
impl Drop for DirFds {
    fn drop(&mut self) {
        for &fd in self.fds.values() {
            unsafe {
                libc::close(fd);
            }
        }
    }
}

impl DirFds {
    #[cfg(unix)]
    fn open_dir(dir: &Path) -> Option<std::os::fd::RawFd> {
        use std::ffi::CString;
        use std::os::unix::ffi::OsStrExt;
        let c = CString::new(dir.as_os_str().as_bytes()).ok()?;
        let fd = unsafe { libc::open(c.as_ptr(), libc::O_RDONLY | libc::O_DIRECTORY | libc::O_CLOEXEC) };
        if fd >= 0 { Some(fd) } else { None }
    }

    #[cfg(unix)]
    fn write_file(&self, out: &Path, path: &str, data: &[u8]) -> std::io::Result<()> {
        let (parent, name) = match path.rsplit_once('/') {
            Some((p, n)) => (p, n),
            None => ("", path),
        };
        if let Some(&dirfd) = self.fds.get(parent) {
            let nb = name.as_bytes();
            if !nb.is_empty() && nb.len() < 255 && !nb.contains(&0) {
                let mut buf = [0u8; 256];
                buf[..nb.len()].copy_from_slice(nb);
                buf[nb.len()] = 0;
                let fd = unsafe {
                    libc::openat(
                        dirfd,
                        buf.as_ptr() as *const libc::c_char,
                        libc::O_WRONLY | libc::O_CREAT | libc::O_TRUNC | libc::O_CLOEXEC,
                        0o666 as libc::c_uint,
                    )
                };
                if fd < 0 {
                    return Err(std::io::Error::last_os_error());
                }
                let mut written = 0usize;
                let mut err: Option<std::io::Error> = None;
                while written < data.len() {
                    let n = unsafe {
                        libc::write(
                            fd,
                            data.as_ptr().add(written) as *const libc::c_void,
                            data.len() - written,
                        )
                    };
                    if n < 0 {
                        let e = std::io::Error::last_os_error();
                        if e.kind() == std::io::ErrorKind::Interrupted {
                            continue;
                        }
                        err = Some(e);
                        break;
                    }
                    written += n as usize;
                }
                let close_rc = unsafe { libc::close(fd) };
                if let Some(e) = err {
                    return Err(e);
                }
                if close_rc < 0 {
                    return Err(std::io::Error::last_os_error());
                }
                return Ok(());
            }
        }
        std::fs::write(out.join(path), data)
    }

    #[cfg(not(unix))]
    fn write_file(&self, out: &Path, path: &str, data: &[u8]) -> std::io::Result<()> {
        std::fs::write(out.join(path), data)
    }
}

/// Pre-create every unique parent directory for `paths` below `out`.
pub fn ensure_parent_dirs<'a>(out: &Path, paths: impl Iterator<Item = &'a str>) -> Result<(), RenderError> {
    let mut created: rustc_hash::FxHashSet<&'a str> = rustc_hash::FxHashSet::default();
    for path in paths {
        if let Some((parent, _)) = path.rsplit_once('/') {
            if created.insert(parent) {
                let dir = out.join(parent);
                std::fs::create_dir_all(&dir)
                    .map_err(|e| RenderError::Site(format!("{}: {e}", dir.display())))?;
            }
        }
    }
    Ok(())
}

/// Like [`ensure_parent_dirs`], also returning pre-opened directory file descriptors (up to 128
/// directories on Unix) so workers can write pages with `openat` without repeated full-path walks.
pub fn ensure_parent_dirs_fds<'a>(
    out: &Path,
    paths: impl Iterator<Item = &'a str>,
) -> Result<DirFds, RenderError> {
    let mut created: rustc_hash::FxHashSet<&'a str> = rustc_hash::FxHashSet::default();
    #[cfg(unix)]
    let mut fds: FxHashMap<String, std::os::fd::RawFd> = FxHashMap::default();
    #[cfg(unix)]
    const MAX_FDS: usize = 128;
    for path in paths {
        if let Some((parent, _)) = path.rsplit_once('/') {
            if created.insert(parent) {
                let dir = out.join(parent);
                std::fs::create_dir_all(&dir)
                    .map_err(|e| RenderError::Site(format!("{}: {e}", dir.display())))?;
                #[cfg(unix)]
                if fds.len() < MAX_FDS {
                    if let Some(fd) = DirFds::open_dir(&dir) {
                        fds.insert(parent.to_owned(), fd);
                    }
                }
            }
        } else {
            #[cfg(unix)]
            if created.insert("") && fds.len() < MAX_FDS {
                if let Some(fd) = DirFds::open_dir(out) {
                    fds.insert(String::new(), fd);
                }
            }
        }
    }
    Ok(DirFds {
        #[cfg(unix)]
        fds,
    })
}

/// Write a page below `out` and scan it as `check.scan_text` does. The page's renderer vouches
/// for `regions` ([`render_page`]), which the scan does not read; with `check`, the page is also scanned whole, and it is an error for
/// the two scans to differ.
pub fn write_and_scan_with(
    out: &Path,
    path: &str,
    html: &str,
    resources: bool,
    host: &dyn Host,
    regions: &mut [Region],
    check: bool,
) -> Result<Written, RenderError> {
    let p = out.join(path);
    if let Some(dir) = p.parent() {
        std::fs::create_dir_all(dir)
            .map_err(|e| RenderError::Site(format!("{}: {e}", dir.display())))?;
    }
    write_and_scan_file(&p, path, html, resources, host, regions, check)
}

/// Like [`write_and_scan_with`] when parent directories were already created via [`ensure_parent_dirs`].
pub fn write_and_scan_in_dir(
    out: &Path,
    path: &str,
    html: &str,
    resources: bool,
    host: &dyn Host,
    regions: &mut [Region],
    check: bool,
) -> Result<Written, RenderError> {
    let p = out.join(path);
    write_and_scan_file(&p, path, html, resources, host, regions, check)
}

static PROF_WRITE_NS: AtomicU64 = AtomicU64::new(0);
static PROF_SCAN_NS: AtomicU64 = AtomicU64::new(0);

#[inline]
pub fn rust_profile_enabled() -> bool {
    static ON: OnceLock<bool> = OnceLock::new();
    *ON.get_or_init(|| std::env::var_os("TBX_RUST_PROFILE").is_some())
}

pub fn take_io_scan_profile_ns() -> (u64, u64) {
    (
        PROF_WRITE_NS.swap(0, std::sync::atomic::Ordering::Relaxed),
        PROF_SCAN_NS.swap(0, std::sync::atomic::Ordering::Relaxed),
    )
}

/// Like [`write_and_scan_in_dir`], using pre-opened directory descriptors from [`ensure_parent_dirs_fds`].
#[allow(clippy::too_many_arguments)]
pub fn write_and_scan_in_dir_fd(
    fds: &DirFds,
    out: &Path,
    path: &str,
    html: &str,
    resources: bool,
    host: &dyn Host,
    regions: &mut [Region],
    check: bool,
) -> Result<Written, RenderError> {
    if rust_profile_enabled() {
        let t0 = std::time::Instant::now();
        fds.write_file(out, path, html.as_bytes())
            .map_err(|e| RenderError::Site(format!("{}: {e}", out.join(path).display())))?;
        let t1 = std::time::Instant::now();
        let w = scan_written_html(path, html, resources, host, regions, check)?;
        let t2 = std::time::Instant::now();
        PROF_WRITE_NS.fetch_add((t1 - t0).as_nanos() as u64, std::sync::atomic::Ordering::Relaxed);
        PROF_SCAN_NS.fetch_add((t2 - t1).as_nanos() as u64, std::sync::atomic::Ordering::Relaxed);
        return Ok(w);
    }
    fds.write_file(out, path, html.as_bytes())
        .map_err(|e| RenderError::Site(format!("{}: {e}", out.join(path).display())))?;
    scan_written_html(path, html, resources, host, regions, check)
}

fn write_and_scan_file(
    p: &Path,
    path: &str,
    html: &str,
    resources: bool,
    host: &dyn Host,
    regions: &mut [Region],
    check: bool,
) -> Result<Written, RenderError> {
    std::fs::write(p, html).map_err(|e| RenderError::Site(format!("{}: {e}", p.display())))?;
    scan_written_html(path, html, resources, host, regions, check)
}

fn scan_written_html(
    path: &str,
    html: &str,
    resources: bool,
    host: &dyn Host,
    regions: &mut [Region],
    check: bool,
) -> Result<Written, RenderError> {
    let normalised;
    let mut regions = regions;
    let has_cr = if check || regions.is_empty() {
        memchr::memchr(b'\r', html.as_bytes()).is_some()
    } else {
        // `whole: true` regions are vouched to contain no `\r`; scan only gaps between them.
        let bytes = html.as_bytes();
        let mut pos = 0usize;
        let mut found = false;
        for r in regions.iter() {
            if r.whole && r.start >= pos && r.end <= bytes.len() {
                if r.start > pos && memchr::memchr(b'\r', &bytes[pos..r.start]).is_some() {
                    found = true;
                    break;
                }
                pos = r.end;
            }
        }
        found || (pos < bytes.len() && memchr::memchr(b'\r', &bytes[pos..]).is_some())
    };
    let text = if has_cr {
        normalised = html.replace("\r\n", "\n").replace('\r', "\n");
        regions = &mut []; // (which were of the page as written)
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
    let whole = if check && !regions.is_empty() {
        Some(tbe_kernels::htmlscan::scan(text, resources, |s| un(s, false), |s| un(s, true)))
    } else {
        None
    };
    let scan = tbe_kernels::htmlscan::scan_with_no_cr(text, resources, |s| un(s, false), |s| un(s, true), regions);
    if let Some(e) = err.into_inner() {
        return Err(RenderError::Host(e));
    }
    if whole.is_some_and(|whole| whole != scan) {
        return Err(RenderError::Site(format!(
            "{path}: the scan made of what the renderer noted differs from the scan of the page"
        )));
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

/// Rendered `_nav.html` cached together with its pre-scanned [`VouchedBlock`], so every page
/// skips scanning the ~3.5 KB / ~30 links of navigation HTML.
#[derive(Debug)]
pub struct VouchedNav {
    pub html: String,
    pub vouched: Option<(usize, VouchedBlock)>,
    pub has_math: bool,
}

/// Per-thread link deduplication state within one output directory (`compact_links == 2 && !check_scan`).
/// Mirrors `compact_written_links(mode=2)` while avoiding allocating millions of duplicate `String`s
/// for repeated `examples::Table`, `cells::Table`, navigation, and chrome links.
#[derive(Default)]
pub struct DirDedup {
    pub dir: String,
    pub hrefs: FxHashSet<String>,
    /// Page-local `#fragment` hrefs already noted on the current page (cleared per page).
    pub page_hrefs: FxHashSet<String>,
    /// Page-local bitset of `#p-<prop>` self-links already noted on a standalone space page
    /// (cleared per page).
    pub page_self_props: Vec<u64>,
    /// True while rendering a standalone space page that always emits `Proofs` for every property
    /// in `sections(space)` (`0..main` and `listed[space]`), so `#p-<prop>` links to those
    /// properties are guaranteed to resolve on the same page and would be stripped by mode-2
    /// compaction anyway.
    pub in_standalone_space: bool,
    /// Example items already noted in this `dir` for `(table_ptr, study, root)`.
    pub example_items: FxHashMap<(usize, u32, u8), Vec<bool>>,
    /// Cells `derived` indices already noted in this `dir` for `(table_ptr, root)`.
    pub derived_cells: FxHashMap<(usize, u8), Vec<u64>>,
    /// `cells::Table` `SPACE_LINK` space indices already noted in this `dir` for `(table_ptr, root)`.
    pub space_links: FxHashMap<(usize, u8), Vec<u64>>,
    /// `cells::Table` slots already noted in this `dir` for `(table_ptr, slot)`.
    pub slots: FxHashSet<(usize, u64)>,
    /// O(1) bitset of `cells::Supplied::slot_entries` indices already noted for `slot_bits_table` in this `dir`.
    pub slot_bits_table: usize,
    pub slot_bits: Vec<u64>,
    /// O(1) bitset of `cells::Supplied::hows` `(how_idx << 1 | capital)` already noted for `how_bits_table` in this `dir`.
    pub how_bits_table: usize,
    pub how_bits: Vec<u64>,
    /// Optional cross-thread lock-free bitsets shared across worker threads rendering one directory
    /// (e.g. `theorems/`), avoiding emitting identical derived-cell and space links once per thread.
    pub shared_derived: Option<(usize, u8, Arc<Vec<AtomicU64>>)>,
    pub shared_space: Option<(usize, u8, Arc<Vec<AtomicU64>>)>,
}

impl DirDedup {
    /// Switch to `dir`, clearing directory-scoped state only when the directory changes,
    /// and always clearing page-local `#fragment` state.
    pub fn switch_dir(&mut self, dir: &str) {
        self.page_hrefs.clear();
        self.page_self_props.fill(0);
        self.in_standalone_space = false;
        if self.dir != dir {
            self.dir.clear();
            self.dir.push_str(dir);
            self.hrefs.clear();
            self.example_items.clear();
            self.derived_cells.clear();
            self.space_links.clear();
            self.slots.clear();
            self.slot_bits.fill(0);
            self.how_bits.fill(0);
        }
    }

    /// Zero-allocation per-page deduplication for `#p-<prop>` self-links on standalone space pages.
    #[inline]
    pub fn want_page_self_prop(&mut self, prop: u32) -> bool {
        let w = (prop as usize) >> 6;
        let m = 1u64 << (prop & 63);
        if w >= self.page_self_props.len() {
            self.page_self_props.resize(w + 1, 0);
        }
        if self.page_self_props[w] & m != 0 {
            return false;
        }
        self.page_self_props[w] |= m;
        true
    }

    /// Whether `href` should be emitted into a page's `Region::links`.
    /// Empty and `?query` hrefs are never deduplicated; `#fragment` hrefs are deduplicated within
    /// the current page; other hrefs are deduplicated across pages in the same directory.
    #[inline]
    pub fn want_href(&mut self, href: &str) -> bool {
        if href.is_empty() || href.starts_with('?') {
            return true;
        }
        if href.starts_with('#') {
            if self.page_hrefs.contains(href) {
                return false;
            }
            self.page_hrefs.insert(href.to_owned());
            return true;
        }
        if self.hrefs.contains(href) {
            return false;
        }
        self.hrefs.insert(href.to_owned());
        true
    }
}

/// Whether `path` may use per-directory link deduplication under `compact_links == 2`.
#[inline]
pub fn can_dedup_dir(path: &str, compact_links: u8, check_scan: bool) -> bool {
    compact_links == 2
        && !check_scan
        && path != "implications/index.html"
        && !(path.starts_with("properties/") && !path.ends_with("/index.html"))
}

/// The directory prefix of a page path (empty string for top-level pages).
#[inline]
pub fn page_dir(path: &str) -> &str {
    match path.rfind('/') {
        Some(k) => &path[..k],
        None => "",
    }
}

thread_local! {
    static THREAD_DEDUP: std::cell::RefCell<(bool, DirDedup)> = Default::default();
}

/// Run `f` with this thread's per-directory link deduplicator enabled for `dir` (or disabled if `None`).
pub fn with_dir_dedup<R>(dir: Option<&str>, f: impl FnOnce() -> R) -> R {
    with_dir_dedup_shared(dir, None, None, f)
}

/// Like [`with_dir_dedup`], additionally attaching optional cross-thread atomic bitsets for
/// `cells::Table` derived-cell and space-link deduplication within `dir`.
pub fn with_dir_dedup_shared<R>(
    dir: Option<&str>,
    shared_derived: Option<(usize, u8, Arc<Vec<AtomicU64>>)>,
    shared_space: Option<(usize, u8, Arc<Vec<AtomicU64>>)>,
    f: impl FnOnce() -> R,
) -> R {
    struct Reset {
        prev: bool,
        prev_derived: Option<(usize, u8, Arc<Vec<AtomicU64>>)>,
        prev_space: Option<(usize, u8, Arc<Vec<AtomicU64>>)>,
    }
    impl Drop for Reset {
        fn drop(&mut self) {
            let _ = THREAD_DEDUP.try_with(|c| {
                let mut st = c.borrow_mut();
                st.0 = self.prev;
                st.1.shared_derived = self.prev_derived.take();
                st.1.shared_space = self.prev_space.take();
            });
        }
    }
    let (prev, prev_derived, prev_space) = THREAD_DEDUP.with_borrow_mut(|state| {
        let prev = state.0;
        let prev_d = state.1.shared_derived.take();
        let prev_s = state.1.shared_space.take();
        if let Some(d) = dir {
            state.1.switch_dir(d);
            state.1.shared_derived = shared_derived;
            state.1.shared_space = shared_space;
            state.0 = true;
        } else {
            state.0 = false;
        }
        (prev, prev_d, prev_s)
    });
    let _guard = Reset {
        prev,
        prev_derived,
        prev_space,
    };
    f()
}

/// Call `f` with `Some(&mut DirDedup)` if per-directory deduplication is active on this thread.
#[inline]
pub fn with_active_dedup<R>(f: impl FnOnce(Option<&mut DirDedup>) -> R) -> R {
    THREAD_DEDUP.with_borrow_mut(|state| {
        if state.0 {
            f(Some(&mut state.1))
        } else {
            f(None)
        }
    })
}

/// Return whether per-directory link dedup is active, and if so filter `href`.
#[inline]
pub fn dedup_want_href(href: &str) -> bool {
    THREAD_DEDUP.with_borrow_mut(|state| if state.0 { state.1.want_href(href) } else { true })
}

/// Call `f` with the active dedup directory (`Some(&str)`) or `None`.
#[inline]
pub fn with_active_dedup_dir<R>(f: impl FnOnce(Option<&str>) -> R) -> R {
    THREAD_DEDUP.with_borrow(|state| {
        if state.0 {
            f(Some(state.1.dir.as_str()))
        } else {
            f(None)
        }
    })
}

/// Append this navigation HTML to `out` and record its vouched [`Region`] in `regions`.
impl VouchedNav {
    pub fn new(html: String) -> Self {
        let trimmed = html.trim_end_matches('\n');
        let vouched = vouch_block(trimmed).map(|b| (trimmed.len(), b));
        let nav_has_math = has_math(&html);
        VouchedNav {
            html,
            vouched,
            has_math: nav_has_math,
        }
    }

    /// Append this navigation HTML to `out` and record its vouched [`Region`] in `regions`.
    pub fn write_into(&self, out: &mut String, regions: &mut Vec<Region>) {
        self.write_into_dedup(out, regions, None);
    }

    /// Like [`VouchedNav::write_into`], filtering already-seen links through `dedup`.
    pub fn write_into_dedup(
        &self,
        out: &mut String,
        regions: &mut Vec<Region>,
        mut dedup: Option<&mut DirDedup>,
    ) {
        let start = out.len();
        out.push_str(&self.html);
        if let Some((len, block)) = &self.vouched {
            let links = match dedup.as_deref_mut() {
                Some(d) => block
                    .links
                    .iter()
                    .filter(|(h, _)| d.want_href(h))
                    .cloned()
                    .collect(),
                None => block.links.clone(),
            };
            regions.push(Region {
                start,
                end: start + *len,
                links,
                ids: block.ids.clone(),
                landmarks: block.landmarks.clone(),
                resources: Vec::new(),
                whole: true,
            });
        }
    }

    fn print(&self, out: &mut minijinja::Output<'_>) -> Result<(), Error> {
        let before = PAGE.with_borrow(|p| p.on.then_some(p.buf.len()));
        out.write_str(&self.html)
            .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))?;
        if let (Some(before), Some((len, block))) = (before, &self.vouched) {
            PAGE.with_borrow_mut(|p| {
                if p.buf.len() == before + self.html.len() {
                    p.regions.push(Region {
                        start: before,
                        end: before + *len,
                        links: block.links.clone(),
                        ids: block.ids.clone(),
                        landmarks: block.landmarks.clone(),
                        resources: Vec::new(),
                        whole: true,
                    });
                }
            });
        }
        Ok(())
    }
}

impl minijinja::value::Object for VouchedNav {
    fn render(self: &Arc<Self>, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.html)
    }
}

/// Cache of rendered `_nav.html` blocks, keyed by `(root, equivalence class of page_path)`.
pub struct NavCache {
    exact_paths: FxHashSet<String>,
    child_sections: FxHashSet<String>,
    rendered: RwLock<FxHashMap<(String, String), (Arc<VouchedNav>, Value)>>,
}

impl NavCache {
    pub fn from_items<'a>(
        items: impl Iterator<Item = (&'a str, &'a str, bool, Vec<&'a str>)>,
    ) -> Self {
        let mut exact_paths = FxHashSet::default();
        exact_paths.insert("index.html".to_string());
        exact_paths.insert("problems/bounds.html".to_string());
        exact_paths.insert("problems/leaderboard.html".to_string());
        exact_paths.insert("problems/faq.html".to_string());
        exact_paths.insert("problems/resolved/index.html".to_string());
        exact_paths.insert("problems/index.html".to_string());
        let mut child_sections = FxHashSet::default();
        for (path, section, has_children, children) in items {
            exact_paths.insert(path.to_string());
            if has_children {
                child_sections.insert(section.to_string());
                for ch in children {
                    exact_paths.insert(ch.to_string());
                }
            }
        }
        NavCache {
            exact_paths,
            child_sections,
            rendered: RwLock::default(),
        }
    }

    fn key(&self, root: &str, page_path: &str) -> (String, String) {
        let section = page_path.split('/').next().unwrap_or("");
        let bucket = if self.exact_paths.contains(page_path) || self.child_sections.contains(section) {
            format!("E:{page_path}")
        } else if page_path.starts_with("problems/resolved/") {
            "R".to_string()
        } else {
            format!("S:{section}")
        };
        (root.to_string(), bucket)
    }

    pub fn get_or_render_arc(
        &self,
        env: &Environment<'static>,
        site: &Value,
        root: &str,
        page_path: &str,
    ) -> Result<(Arc<VouchedNav>, Value), RenderError> {
        let key = self.key(root, page_path);
        if let Some(v) = self.rendered.read().unwrap().get(&key) {
            return Ok(v.clone());
        }
        let tmpl = env
            .get_template("_nav.html")
            .map_err(|e| RenderError::Site(format!("_nav.html: {e:#}")))?;
        let html = tmpl
            .render(context! { site => site.clone(), root => root, page_path => page_path })
            .map_err(|e| RenderError::Site(format!("{page_path}: template _nav.html: {e:#}")))?;
        let nav = Arc::new(VouchedNav::new(html));
        let val = Value::from_dyn_object(nav.clone());
        self.rendered.write().unwrap().insert(key, (nav.clone(), val.clone()));
        Ok((nav, val))
    }

    pub fn get_or_render(
        &self,
        env: &Environment<'static>,
        site: &Value,
        root: &str,
        page_path: &str,
    ) -> Result<Value, RenderError> {
        Ok(self.get_or_render_arc(env, site, root, page_path)?.1)
    }
}
