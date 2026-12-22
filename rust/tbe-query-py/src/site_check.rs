//! The site check's resolution of every page's links (`site.check._check_site`), in threads.
//!
//! `kernels::check_links` is the same loop in one thread, asking Python's sets for the ids; this
//! one reads the ids packed in a string (`site.check.Ids`), so that nothing of it needs the
//! interpreter but the few links it leaves to Python, which are asked once the threads are done.

use pyo3::exceptions::PyValueError;
use pyo3::prelude::*;
use pyo3::pybacked::PyBackedStr;
use pyo3::types::PyString;
use rustc_hash::{FxHashMap, FxHashSet};
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::OnceLock;

use crate::kernels::ScanTuple;

/// A page scan as `kernels::scan_to_py` gives it, but its ids packed in one string (separated
/// by NULs, as `site.check.Ids` keeps them) unless an id has the separator in it.
pub type PackedScan = (
    Py<PyAny>,
    Py<PyAny>,
    Vec<Py<PyAny>>,
    Vec<(String, Option<String>, Option<String>, Option<String>)>,
    bool,
    Vec<Py<PyAny>>,
);

/// [`PackedScan`] of a scan.
pub fn pack_ids(py: Python<'_>, scan: ScanTuple) -> PyResult<PackedScan> {
    let (ids, links, problems, landmarks, unrendered, resources) = scan;
    let ids = if ids.iter().any(|i| i.is_empty() || i.contains('\0')) {
        ids.into_pyobject(py)?.into_any().unbind()
    } else {
        PyString::new(py, &ids.join("\0")).into_any().unbind()
    };
    Ok((ids, links, problems, landmarks, unrendered, resources))
}

/// What a path names on disk: a directory, anything else, or nothing.
#[derive(Clone, Copy, PartialEq)]
enum Kind {
    Dir,
    File,
    Missing,
}

fn kind_of(cache: &mut FxHashMap<String, Kind>, path: &str) -> Kind {
    if let Some(k) = cache.get(path) {
        return *k;
    }
    let k = match std::fs::metadata(path) {
        Ok(m) if m.is_dir() => Kind::Dir,
        Ok(_) => Kind::File,
        Err(_) => Kind::Missing,
    };
    cache.insert(path.to_string(), k);
    k
}

fn is_html(path: &str) -> bool {
    let name = path.rsplit('/').next().unwrap_or(path);
    name.ends_with(".html") && name != ".html"
}

/// `os.path.normpath(os.path.join(here, rel))` for an absolute normal `here` and a relative `rel`.
fn join_norm(here: &str, rel: &str) -> String {
    let mut parts: Vec<&str> = here.split('/').filter(|s| !s.is_empty()).collect();
    for seg in rel.split('/') {
        match seg {
            "" | "." => {}
            ".." => {
                parts.pop();
            }
            s => parts.push(s),
        }
    }
    let mut out = String::with_capacity(here.len() + rel.len() + 1);
    for p in &parts {
        out.push('/');
        out.push_str(p);
    }
    if out.is_empty() {
        out.push('/');
    }
    out
}

enum Ids {
    Packed(PyBackedStr),
    List(Vec<String>),
}

enum Links {
    Packed(PyBackedStr),
    List(Vec<(String, u32)>),
}

struct Page<'a> {
    path: &'a str,
    here: &'a str,
    dir: usize,
    ids: &'a Ids,
    links: &'a Links,
    /// the ids as a set, made when a link to the page first names one
    set: OnceLock<FxHashSet<&'a str>>,
}

impl<'a> Page<'a> {
    fn has_id(&self, id: &str) -> bool {
        self.set
            .get_or_init(|| match self.ids {
                Ids::Packed(p) if p.is_empty() => Default::default(),
                Ids::Packed(p) => p.split('\0').collect(),
                Ids::List(v) => v.iter().map(String::as_str).collect(),
            })
            .contains(id)
    }
}

/// What is to be said of a link.
#[derive(Clone, Copy, PartialEq)]
enum Verdict {
    Good,
    Wrong,
    /// Python judges it
    Hard,
}

/// What a thread knows of the links it has judged.
#[derive(Default)]
struct Known {
    kinds: FxHashMap<String, Kind>,
    /// what a path of a link names, by the directory of the page: (kind, an HTML file, page)
    targets: FxHashMap<usize, FxHashMap<String, (Kind, bool, Option<usize>)>>,
    by_dir: FxHashMap<usize, FxHashMap<String, Verdict>>,
    within: FxHashMap<String, Verdict>,
}

impl Known {
    fn verdict(
        &mut self,
        pages: &[Page<'_>],
        index: &FxHashMap<&str, usize>,
        at: usize,
        href: &str,
    ) -> Result<Verdict, String> {
        // External URLs with standard schemes (or protocol-relative `//...`) are always valid
        // without touching disk or calling Python `urlsplit` (matches `site/check.py:verdict`).
        if href.starts_with("https://")
            || href.starts_with("http://")
            || href.starts_with("mailto:")
            || href.starts_with("//")
        {
            return Ok(Verdict::Good);
        }
        let page = &pages[at];
        let own = matches!(href.as_bytes().first(), None | Some(b'#') | Some(b'?'));
        if own {
            if let Some(v) = self.within.get(href) {
                return Ok(*v);
            }
        } else if let Some(v) = self.by_dir.get(&page.dir).and_then(|m| m.get(href)) {
            return Ok(*v);
        }
        let simple = !href.contains([':', '?', '%']) && !href.starts_with('/');
        let mut has_frag = false;
        let v = if !simple {
            Verdict::Hard
        } else {
            let (upath, fragment) = match href.split_once('#') {
                Some((u, f)) => {
                    has_frag = true;
                    (u, f)
                }
                None => (href, ""),
            };
            let (kind, checked, target) = if upath.is_empty() {
                let k = kind_of(&mut self.kinds, page.path);
                (k, k == Kind::File && is_html(page.path), Some(at))
            } else {
                let cached = self.targets.get(&page.dir).and_then(|m| m.get(upath)).copied();
                match cached {
                    Some(t) => t,
                    None => {
                        let mut target = join_norm(page.here, upath);
                        if !index.contains_key(target.as_str())
                            && kind_of(&mut self.kinds, &target) == Kind::File
                        {
                            if let Ok(real) = std::fs::canonicalize(&target) {
                                target = real
                                    .to_str()
                                    .ok_or_else(|| "check_links: a path is not UTF-8".to_string())?
                                    .to_string();
                            }
                        }
                        let k = kind_of(&mut self.kinds, &target);
                        let t = (k, k == Kind::File && is_html(&target), index.get(target.as_str()).copied());
                        self.targets
                            .entry(page.dir)
                            .or_default()
                            .insert(upath.to_string(), t);
                        t
                    }
                }
            };
            match kind {
                Kind::Missing | Kind::Dir => Verdict::Wrong,
                Kind::File if fragment.is_empty() || !checked => Verdict::Good,
                Kind::File => match target {
                    Some(p) if pages[p].has_id(fragment) => Verdict::Good,
                    Some(_) => Verdict::Wrong,
                    // the ids of an HTML file that is not a page: Python reads it
                    None => Verdict::Hard,
                },
            }
        };
        if own {
            self.within.insert(href.to_string(), v);
        } else {
            let dir_cache = self.by_dir.entry(page.dir).or_default();
            // Avoid growing `by_dir` with hundreds of thousands of one-off `#p-` cell-anchor links
            // (whose target page is already O(1)-cached in `self.targets` and `Page::has_id`).
            if !has_frag || dir_cache.len() < 32768 {
                dir_cache.insert(href.to_string(), v);
            }
        }
        Ok(v)
    }
}

/// The links of a page that are wrong or left to Python: (line, href, left to Python), in order.
type Found = Vec<(u32, String, bool)>;

fn page_links(
    known: &mut Known,
    pages: &[Page<'_>],
    index: &FxHashMap<&str, usize>,
    at: usize,
) -> Result<Found, String> {
    let mut out = Vec::new();
    known.within.clear();
    let mut one = |known: &mut Known, href: &str, line: &mut dyn FnMut() -> Result<u32, String>| {
        match known.verdict(pages, index, at, href)? {
            Verdict::Good => {}
            v => out.push((line()?, href.to_string(), v == Verdict::Hard)),
        }
        Ok::<(), String>(())
    };
    match pages[at].links {
        Links::Packed(packed) => {
            // line, href, line, href, ... separated by NULs
            if !packed.is_empty() {
                let malformed = || "check_links: malformed packed links".to_string();
                let mut parts = packed.split('\0');
                while let Some(line) = parts.next() {
                    let href = parts.next().ok_or_else(malformed)?;
                    one(known, href, &mut || line.parse::<u32>().map_err(|_| malformed()))?;
                }
            }
        }
        Links::List(list) => {
            for (href, line) in list {
                one(known, href, &mut || Ok(*line))?;
            }
        }
    }
    Ok(out)
}

/// The links of a built site that are wrong (`site.check._check_site`): `(page index, line,
/// href)` in order, as `check_links` gives them, found in `threads` threads (0: as many as the
/// machine has, at most eight). `pages` is a list of `(path, ids, links)` with absolute normal
/// paths; the ids packed in a string (`site.check.Ids`) or any collection of strings, the links
/// packed in a string (`site.check.Links`) or a list of `(href, line)`. A link this does not
/// judge itself (one with a scheme, a query, an escape or an absolute path, or to an HTML file
/// that is not a page) is judged by `hard(path, directory, href)`, true when wrong, once the
/// threads are done: once for each such link of a directory (of a page, for a link within it).
#[pyfunction]
#[pyo3(signature = (pages, hard, threads=0))]
pub fn check_links_threads(
    py: Python<'_>,
    pages: Vec<(PyBackedStr, Bound<'_, PyAny>, Bound<'_, PyAny>)>,
    hard: Bound<'_, PyAny>,
    threads: usize,
) -> PyResult<Vec<(usize, u32, String)>> {
    let mut read: Vec<(Ids, Links)> = Vec::with_capacity(pages.len());
    for (spath, ids, links) in &pages {
        if !spath.starts_with('/') {
            return Err(PyValueError::new_err("check_links: page paths must be absolute"));
        }
        let ids = match ids.cast::<PyString>() {
            Ok(s) => Ids::Packed(s.clone().try_into()?),
            Err(_) => Ids::List(ids.try_iter()?.map(|i| i?.extract()).collect::<PyResult<_>>()?),
        };
        let links = match links.cast::<PyString>() {
            Ok(s) => Links::Packed(s.clone().try_into()?),
            Err(_) => Links::List(links.try_iter()?.map(|i| i?.extract()).collect::<PyResult<_>>()?),
        };
        read.push((ids, links));
    }
    let mut dirs: FxHashMap<&str, usize> = Default::default();
    let table: Vec<Page<'_>> = pages
        .iter()
        .zip(&read)
        .map(|((spath, _, _), (ids, links))| {
            let path: &str = spath;
            let here = match path.rfind('/') {
                Some(0) | None => "/",
                Some(k) => &path[..k],
            };
            let next = dirs.len();
            Page { path, here, dir: *dirs.entry(here).or_insert(next), ids, links, set: OnceLock::new() }
        })
        .collect();
    let index: FxHashMap<&str, usize> = table.iter().enumerate().map(|(i, p)| (p.path, i)).collect();
    let threads = if table.len() < 128 {
        1
    } else {
        match threads {
            0 => std::thread::available_parallelism().map_or(1, |n| n.get()).min(8),
            n => n,
        }
        .min(table.len().div_ceil(CHUNK))
        .max(1)
    };
    // (pages of a directory stand together, and a thread knows the links of a directory it has
    // judged: so they are handed out some at a time)
    const CHUNK: usize = 32;
    let next = AtomicUsize::new(0);
    let work = || -> Result<Vec<(usize, Found)>, String> {
        let mut known = Known::default();
        let mut out = Vec::new();
        loop {
            let from = next.fetch_add(CHUNK, Ordering::Relaxed);
            if from >= table.len() {
                return Ok(out);
            }
            for at in from..(from + CHUNK).min(table.len()) {
                let found = page_links(&mut known, &table, &index, at)?;
                if !found.is_empty() {
                    out.push((at, found));
                }
            }
        }
    };
    let results: Vec<Result<Vec<(usize, Found)>, String>> = py.detach(|| {
        if threads == 1 {
            vec![work()]
        } else {
            std::thread::scope(|s| {
                let running: Vec<_> = (0..threads).map(|_| s.spawn(work)).collect();
                running
                    .into_iter()
                    .map(|t| t.join().unwrap_or_else(|_| Err("check_links: a thread failed".into())))
                    .collect()
            })
        }
    });
    let mut found: Vec<(usize, Found)> = Vec::new();
    for r in results {
        found.extend(r.map_err(PyValueError::new_err)?);
    }
    found.sort_by_key(|(at, _)| *at);
    // what was left to Python, asked once for each link of a directory (of a page, for a link
    // within it), as the loop in one thread asks
    let mut asked: FxHashMap<(usize, String), bool> = Default::default();
    let mut within: FxHashMap<String, bool> = Default::default();
    let mut bad = Vec::new();
    for (at, links) in found {
        let page = &table[at];
        within.clear();
        for (line, href, left) in links {
            let wrong = if !left {
                true
            } else {
                let own = matches!(href.as_bytes().first(), None | Some(b'#') | Some(b'?'));
                let ask = || hard.call1((page.path, page.here, href.as_str()))?.is_truthy();
                if own {
                    match within.get(&href) {
                        Some(v) => *v,
                        None => {
                            let v = ask()?;
                            within.insert(href.clone(), v);
                            v
                        }
                    }
                } else {
                    let key = (page.dir, href.clone());
                    match asked.get(&key) {
                        Some(v) => *v,
                        None => {
                            let v = ask()?;
                            asked.insert(key, v);
                            v
                        }
                    }
                }
            };
            if wrong {
                bad.push((at, line, href));
            }
        }
    }
    Ok(bad)
}
