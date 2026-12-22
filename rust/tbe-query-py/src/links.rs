//! `Renderer.content_links` for many bodies at once (`tbe_kernels::mdlinks`).

use std::borrow::Cow;
use std::collections::HashMap;
use std::path::Path;

use pyo3::prelude::*;
use pyo3::pybacked::PyBackedStr;

/// The directory of a file as `render._resolved_parent` gives it, for a file that is no
/// symbolic link (None for any other, and for a directory that cannot be resolved).
fn resolved_parent(path: &str, held: &mut HashMap<String, Option<String>>) -> Option<String> {
    if !std::fs::symlink_metadata(path).is_ok_and(|m| !m.file_type().is_symlink()) {
        return None;
    }
    let parent = Path::new(path).parent()?.to_str()?;
    if let Some(hit) = held.get(parent) {
        return hit.clone();
    }
    let resolved = std::fs::canonicalize(parent).ok().and_then(|p| p.to_str().map(str::to_string));
    held.insert(parent.to_string(), resolved.clone());
    resolved
}

fn extract_one(text: &str, path: &str, base: Option<&str>, root: &str) -> Option<Vec<String>> {
    if !text.contains("](") && !text.contains("]:") {
        return Some(Vec::new());
    }
    let stripped: Cow<'_, str> = if !text.as_bytes().contains(&b'$') {
        Cow::Borrowed(text)
    } else {
        Cow::Owned(tbe_site::mathtext::extract_math(text, path).ok()?.0)
    };
    tbe_kernels::mdlinks::content_links(&stripped, base?, root, tbe_kernels::frontmatter::python_space)
}

fn dir_to_kind(dir: &str) -> Option<&'static str> {
    match dir {
        "properties" => Some("property"),
        "theorems" => Some("theorem"),
        "operators" => Some("operator"),
        "axioms" => Some("axiom"),
        "slices" => Some("slice"),
        "problems" => Some("problem"),
        "families" => Some("family"),
        "glossary" => Some("glossary"),
        _ => None,
    }
}

fn rel_to_citation_key(rel: &str) -> Option<(&'static str, String)> {
    let trimmed = rel.strip_suffix(".md").unwrap_or(rel);
    let mut parts = trimmed.split('/');
    let p0 = parts.next()?;
    let p1 = parts.next()?;
    match parts.next() {
        None => {
            let kind = dir_to_kind(p0)?;
            Some((kind, p1.to_string()))
        }
        Some("results") => {
            let p3 = parts.next()?;
            if parts.next().is_some() || (p0 != "spaces" && p0 != "families") {
                return None;
            }
            let mut key = String::with_capacity(p1.len() + 1 + p3.len());
            key.push_str(p1);
            key.push('/');
            key.push_str(p3);
            Some(("result", key))
        }
        Some(_) => None,
    }
}

/// For each body (its text and its file, an absolute path): the content files it links to,
/// relative to ``root`` (the content root, absolute and normalised), as
/// ``Renderer.content_links`` gives them; None for a body that is left to it (its text is
/// outside what `tbe_kernels::mdlinks` reads, its mathematics is malformed, or its file is a
/// symbolic link). On ``threads`` threads, which live for the call only.
#[pyfunction]
#[pyo3(signature = (texts, paths, root, threads, symlink_free=false))]
pub fn content_links(
    py: Python<'_>,
    texts: Vec<PyBackedStr>,
    paths: Vec<PyBackedStr>,
    root: &str,
    threads: usize,
    symlink_free: bool,
) -> Vec<Option<Vec<String>>> {
    py.detach(|| {
        let mut held: HashMap<String, Option<String>> = HashMap::new();
        let jobs: Vec<(&str, &str, Option<String>)> = texts
            .iter()
            .zip(&paths)
            .map(|(text, path)| {
                let (text, path): (&str, &str) = (text, path);
                let linked = text.contains("](") || text.contains("]:");
                let base = if !linked {
                    None
                } else if symlink_free {
                    Path::new(path).parent().and_then(|p| p.to_str()).map(str::to_string)
                } else {
                    resolved_parent(path, &mut held)
                };
                (text, path, base)
            })
            .collect();
        let links = |&(text, path, ref base): &(&str, &str, Option<String>)| -> Option<Vec<String>> {
            extract_one(text, path, base.as_deref(), root)
        };
        let threads = threads.clamp(1, jobs.len().max(1));
        if threads == 1 {
            return jobs.iter().map(links).collect();
        }
        let size = jobs.len().div_ceil(threads);
        std::thread::scope(|scope| {
            let handles: Vec<_> = jobs
                .chunks(size)
                .map(|part| scope.spawn(|| part.iter().map(links).collect::<Vec<_>>()))
                .collect();
            handles
                .into_iter()
                .flat_map(|h| h.join().expect("reading a body's links panicked"))
                .collect()
        })
    })
}

/// Like [`content_links`], returning parsed `(kind, id)` citation keys directly and omitting
/// bodies that have no citation links (`Some(empty)`). Entries with `None` need Python fallback.
#[pyfunction]
#[pyo3(signature = (texts, paths, root, threads, symlink_free=false))]
#[allow(clippy::type_complexity)]
pub fn content_citation_keys(
    py: Python<'_>,
    texts: &Bound<'_, pyo3::types::PyList>,
    paths: &Bound<'_, pyo3::types::PyList>,
    root: &str,
    threads: usize,
    symlink_free: bool,
) -> PyResult<Vec<(usize, Option<Vec<(&'static str, String)>>)>> {
    let n = texts.len().min(paths.len());
    let texts_ptr = texts.as_ptr();
    let paths_ptr = paths.as_ptr();
    let mut selected: Vec<(usize, String, String)> = Vec::new();
    for idx in 0..n {
        let t_ptr = unsafe { pyo3::ffi::PyList_GET_ITEM(texts_ptr, idx as pyo3::ffi::Py_ssize_t) };
        let mut t_len: pyo3::ffi::Py_ssize_t = 0;
        let t_cstr = unsafe { pyo3::ffi::PyUnicode_AsUTF8AndSize(t_ptr, &mut t_len) };
        if t_cstr.is_null() {
            return Err(PyErr::fetch(py));
        }
        let tb = unsafe { std::slice::from_raw_parts(t_cstr as *const u8, t_len as usize) };
        if !tb.contains(&b']') {
            continue;
        }
        let text_s_ref = unsafe { std::str::from_utf8_unchecked(tb) };
        if !text_s_ref.contains("](") && !text_s_ref.contains("]:") {
            continue;
        }
        let text_s = text_s_ref.to_owned();
        let p_ptr = unsafe { pyo3::ffi::PyList_GET_ITEM(paths_ptr, idx as pyo3::ffi::Py_ssize_t) };
        let mut p_len: pyo3::ffi::Py_ssize_t = 0;
        let p_cstr = unsafe { pyo3::ffi::PyUnicode_AsUTF8AndSize(p_ptr, &mut p_len) };
        if p_cstr.is_null() {
            return Err(PyErr::fetch(py));
        }
        let pb = unsafe { std::slice::from_raw_parts(p_cstr as *const u8, p_len as usize) };
        let path_s = unsafe { std::str::from_utf8_unchecked(pb) }.to_owned();
        selected.push((idx, text_s, path_s));
    }
    Ok(py.detach(|| {
        let extract_keys = |idx: usize, text: &str, path: &str, base: Option<&str>| -> Option<(usize, Option<Vec<(&'static str, String)>>)> {
            match extract_one(text, path, base, root) {
                None => Some((idx, None)),
                Some(rels) => {
                    if rels.is_empty() {
                        return None;
                    }
                    let mut keys: Vec<(&'static str, String)> = Vec::with_capacity(rels.len());
                    for rel in &rels {
                        if let Some(k) = rel_to_citation_key(rel) {
                            if !keys.contains(&k) {
                                keys.push(k);
                            }
                        }
                    }
                    if keys.is_empty() {
                        None
                    } else {
                        Some((idx, Some(keys)))
                    }
                }
            }
        };
        if symlink_free {
            let process_fast = |(idx, text, path): &(usize, String, String)| {
                let base = Path::new(path.as_str()).parent().and_then(|p| p.to_str());
                extract_keys(*idx, text.as_str(), path.as_str(), base)
            };
            let threads = threads.clamp(1, selected.len().max(1));
            if threads == 1 || selected.len() < 64 {
                return selected.iter().filter_map(process_fast).collect();
            }
            let size = selected.len().div_ceil(threads);
            return std::thread::scope(|scope| {
                let handles: Vec<_> = selected
                    .chunks(size)
                    .map(|part| scope.spawn(|| part.iter().filter_map(process_fast).collect::<Vec<_>>()))
                    .collect();
                handles
                    .into_iter()
                    .flat_map(|h| h.join().expect("reading body citations panicked"))
                    .collect()
            });
        }
        let mut held: HashMap<String, Option<String>> = HashMap::new();
        let jobs: Vec<(usize, &str, &str, Option<String>)> = selected
            .iter()
            .map(|(idx, text, path)| {
                let base = resolved_parent(path.as_str(), &mut held);
                (*idx, text.as_str(), path.as_str(), base)
            })
            .collect();
        let process = |&(idx, text, path, ref base): &(usize, &str, &str, Option<String>)| {
            extract_keys(idx, text, path, base.as_deref())
        };
        let threads = threads.clamp(1, jobs.len().max(1));
        if threads == 1 || jobs.len() < 64 {
            return jobs.iter().filter_map(process).collect();
        }
        let size = jobs.len().div_ceil(threads);
        std::thread::scope(|scope| {
            let handles: Vec<_> = jobs
                .chunks(size)
                .map(|part| scope.spawn(|| part.iter().filter_map(process).collect::<Vec<_>>()))
                .collect();
            handles
                .into_iter()
                .flat_map(|h| h.join().expect("reading body citations panicked"))
                .collect()
        })
    }))
}
