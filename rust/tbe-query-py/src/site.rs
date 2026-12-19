//! Binding of the native page renderer (`tbe_site`): the Python builder hands over a page type's
//! data as JSON and a host object that answers what the native code leaves to Python.

use std::path::PathBuf;
use std::sync::{Arc, Mutex};

use pyo3::prelude::*;
use tbe_site::{Host, RenderError};

use crate::kernels::{learn_chars, scan_to_py, ScanTuple};

/// The Python host: an object with `markdown`, `highlight`, `lint_tex`, `unescape` and
/// `unescape_attr`. The first Python error is kept, and raised once rendering stops.
struct PyHost {
    obj: Py<PyAny>,
    /// Python's objects (the Markdown converter above all) are not used by two threads at once:
    /// the GIL alone would interleave them. Taken before the GIL, which the rendering threads
    /// take only here (and the calling thread has let go of).
    lock: Mutex<()>,
    error: Mutex<Option<PyErr>>,
}

impl PyHost {
    fn call<T: for<'a, 'py> FromPyObjectOwned<'py>>(
        &self,
        f: impl for<'py> FnOnce(&Bound<'py, PyAny>) -> PyResult<Bound<'py, PyAny>>,
    ) -> Result<T, String> {
        let _serial = self.lock.lock().unwrap_or_else(|e| e.into_inner());
        Python::attach(|py| {
            let r = f(self.obj.bind(py)).and_then(|v| v.extract::<T>().map_err(Into::into));
            r.map_err(|e| {
                let msg = e.to_string();
                self.error.lock().unwrap().get_or_insert(e);
                msg
            })
        })
    }
}

impl Host for PyHost {
    fn markdown(&self, text: &str) -> Result<String, String> {
        self.call(|o| o.call_method1("markdown", (text,)))
    }
    fn highlight(
        &self,
        code: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        self_href: Option<&str>,
    ) -> Result<String, String> {
        self.call(|o| {
            o.call_method1(
                "highlight",
                (code, root, namespace, opens.to_vec(), self_href),
            )
        })
    }
    fn lint_tex(&self, latex: &str, place: &str) -> Result<(), String> {
        self.call::<Option<bool>>(|o| o.call_method1("lint_tex", (latex, place)))
            .map(|_| ())
    }
    fn lean_doc(
        &self,
        text: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        top: bool,
    ) -> Result<String, String> {
        self.call(|o| o.call_method1("lean_doc", (text, root, namespace, opens.to_vec(), top)))
    }
    fn unescape(&self, s: &str, attr: bool) -> Result<String, String> {
        self.call(|o| o.call_method1(if attr { "unescape_attr" } else { "unescape" }, (s,)))
    }
}

/// The Lean module pages' data, parsed from the builder's JSON (`LeanPages(data)`), so that the
/// JSON text can be freed before the pages are rendered (`render`, once).
#[pyclass(name = "LeanPages")]
pub struct PyLeanPages {
    site: Mutex<Option<tbe_site::lean::LeanSite>>,
}

#[pymethods]
impl PyLeanPages {
    #[new]
    fn new(py: Python<'_>, data: &str) -> PyResult<Self> {
        let site: tbe_site::lean::LeanSite = py
            .detach(|| serde_json::from_str(data))
            .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("Lean page data: {e}")))?;
        Ok(PyLeanPages {
            site: Mutex::new(Some(site)),
        })
    }

    /// Render, write and scan every Lean module page; returns `(path, scan)` for each, in the
    /// order of the modules. `site_error` is the build's error class, raised with the native
    /// message.
    fn render(
        &self,
        py: Python<'_>,
        templates: PathBuf,
        out: PathBuf,
        resources: bool,
        host: Py<PyAny>,
        site_error: Bound<'_, PyAny>,
    ) -> PyResult<Vec<(String, Option<ScanTuple>)>> {
        let site = self.site.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the Lean pages were rendered already")
        })?;
        let table = std::sync::RwLock::new(tbe_kernels::leanhl::CharTable::default());
        let chars: String = tbe_site::lean::non_ascii_chars(&site).into_iter().collect();
        learn_chars(py, &table, [chars.as_str()])?;
        let chars = table.into_inner().unwrap();
        let host = Arc::new(PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        });
        let h: Arc<dyn Host> = host.clone();
        let result =
            py.detach(|| tbe_site::lean::render(site, &templates, &out, resources, chars, h));
        if let Some(e) = host.error.lock().unwrap().take() {
            return Err(e);
        }
        match result {
            Ok(written) => written
                .into_iter()
                .map(|w| Ok((w.path, w.scan.map(|s| scan_to_py(py, s)).transpose()?)))
                .collect(),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        }
    }
}

/// The native renderer of the pages whose templates read only a view (`tbe_site::pages`):
/// `PageRenderer(head, templates, host)`, with `head` the JSON of what every page shares.
#[pyclass(name = "PageRenderer")]
pub struct PyPageRenderer {
    renderer: tbe_site::pages::Renderer,
    host: Arc<PyHost>,
}

#[pymethods]
impl PyPageRenderer {
    #[new]
    fn new(head: &str, templates: PathBuf, host: Py<PyAny>) -> PyResult<Self> {
        let head: tbe_site::pages::Head = serde_json::from_str(head)
            .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("page data: {e}")))?;
        let host = Arc::new(PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        });
        let h: Arc<dyn Host> = host.clone();
        Ok(PyPageRenderer {
            renderer: tbe_site::pages::Renderer::new(head, &templates, h),
            host,
        })
    }

    /// Add to the view strings (`tbe_site::pages::PIECES_KEY`): the next numbers are theirs.
    fn add_strings(&self, strings: Vec<String>) {
        self.renderer.add_strings(strings);
    }

    /// Render, write (below `out`) and scan the pages of `batch` (JSON: the pages and the
    /// classification of their characters); returns `(path, scan)` for each, in order.
    /// `site_error` is the build's error class, raised with the native message.
    fn render(
        &self,
        py: Python<'_>,
        batch: &str,
        out: PathBuf,
        resources: bool,
        parallel: bool,
        site_error: Bound<'_, PyAny>,
    ) -> PyResult<Vec<(String, Option<ScanTuple>)>> {
        let renderer = &self.renderer;
        let result = py.detach(|| {
            let batch: tbe_site::pages::Batch = serde_json::from_str(batch)
                .map_err(|e| RenderError::Site(format!("page data: {e}")))?;
            renderer.render(batch, &out, resources, parallel)
        });
        if let Some(e) = self.host.error.lock().unwrap().take() {
            return Err(e);
        }
        match result {
            Ok(written) => written
                .into_iter()
                .map(|w| Ok((w.path, w.scan.map(|s| scan_to_py(py, s)).transpose()?)))
                .collect(),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        }
    }
}

/// `render.extract_math(text, where)`: the text with each formula replaced by a token, and the
/// formulas `(TeX, display)`; `site_error` (the build's error class) for an unterminated or
/// empty formula.
#[pyfunction]
pub fn extract_math(
    text: &str,
    place: &str,
    site_error: Bound<'_, PyAny>,
) -> PyResult<(String, Vec<(String, bool)>)> {
    match tbe_site::mathtext::extract_math(text, place) {
        Ok(r) => Ok(r),
        Err(e) => Err(PyErr::from_value(site_error.call1((e.to_string(),))?)),
    }
}
