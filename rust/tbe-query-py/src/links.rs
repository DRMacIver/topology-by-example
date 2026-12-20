//! `Renderer.content_links` for many bodies at once (`tbe_kernels::mdlinks`).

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

/// For each body (its text and its file, an absolute path): the content files it links to,
/// relative to ``root`` (the content root, absolute and normalised), as
/// ``Renderer.content_links`` gives them; None for a body that is left to it (its text is
/// outside what `tbe_kernels::mdlinks` reads, its mathematics is malformed, or its file is a
/// symbolic link). On ``threads`` threads, which live for the call only.
#[pyfunction]
pub fn content_links(
    py: Python<'_>,
    texts: Vec<PyBackedStr>,
    paths: Vec<PyBackedStr>,
    root: &str,
    threads: usize,
) -> Vec<Option<Vec<String>>> {
    let mut held: HashMap<String, Option<String>> = HashMap::new();
    // (the directories first, each resolved once)
    let jobs: Vec<(&str, &str, Option<String>)> = texts
        .iter()
        .zip(&paths)
        .map(|(text, path)| {
            let (text, path): (&str, &str) = (text, path);
            let linked = text.contains("](") || text.contains("]:");
            (text, path, if linked { resolved_parent(path, &mut held) } else { None })
        })
        .collect();
    let links = |&(text, path, ref base): &(&str, &str, Option<String>)| -> Option<Vec<String>> {
        if !text.contains("](") && !text.contains("]:") {
            return Some(Vec::new());
        }
        let (stripped, _) = tbe_site::mathtext::extract_math(text, path).ok()?;
        tbe_kernels::mdlinks::content_links(&stripped, base.as_deref()?, root, tbe_kernels::frontmatter::python_space)
    };
    let threads = threads.clamp(1, jobs.len().max(1));
    if threads == 1 {
        return jobs.iter().map(links).collect();
    }
    let size = jobs.len().div_ceil(threads);
    py.detach(|| {
        std::thread::scope(|scope| {
            let handles: Vec<_> =
                jobs.chunks(size).map(|part| scope.spawn(|| part.iter().map(links).collect::<Vec<_>>())).collect();
            handles.into_iter().flat_map(|h| h.join().expect("reading a body's links panicked")).collect()
        })
    })
}
