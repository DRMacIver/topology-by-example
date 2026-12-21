//! The site's data files (`Site.write_data`) and the query data (`query_kb.compile_kb`): the
//! index of the Lean library they look declarations up in, and their loops over every cell of
//! the grid.

use pyo3::exceptions::PyValueError;
use pyo3::prelude::*;
use pyo3::types::{PyBool, PyDict, PyList, PySet, PyString, PyTuple};
use std::path::PathBuf;
use tbe_kernels::kbindex::LeanIndex;

/// The index of the hand-written Lean modules (`content_lean._hand_written_index`): see
/// `tbe_kernels::kbindex`.
#[pyclass(name = "LeanIndex", module = "topology_by_example._query", frozen)]
pub struct PyLeanIndex {
    inner: LeanIndex,
}

#[pymethods]
impl PyLeanIndex {
    /// Index ``modules`` of the library under ``lean_dir``; ``cache`` names a file that keeps
    /// each module's scan by its file's modification time and size (None: every file is read).
    #[new]
    #[pyo3(signature = (lean_dir, modules, cache=None))]
    fn new(py: Python<'_>, lean_dir: &str, modules: Vec<String>, cache: Option<PathBuf>) -> PyResult<Self> {
        let inner = py
            .detach(|| LeanIndex::load(lean_dir, modules, cache.as_deref()))
            .map_err(PyValueError::new_err)?;
        Ok(Self { inner })
    }

    /// How many modules were read (the others' scans came from the cache).
    #[getter]
    fn scanned(&self) -> usize {
        self.inner.scanned
    }

    /// The modules declaring ``decl``, sorted; None if none does.
    fn mods(&self, decl: &str) -> Option<Vec<&str>> {
        let mut mods: Vec<&str> = self.inner.mods(decl)?.collect();
        mods.sort_unstable();
        Some(mods)
    }

    /// The signature of the theorem or lemma ``decl`` of ``module``, on one line; None if the
    /// module has no such theorem.
    fn sig(&self, module: &str, decl: &str) -> Option<&str> {
        self.inner.sig(module, decl)
    }

    /// The modules the Lean expression ``text`` needs, with ``extra``, sorted
    /// (`query_kb._make_mod_resolver`). None for a text that Python must read itself.
    #[pyo3(signature = (text, extra=None))]
    fn resolve(&self, text: &str, extra: Option<&Bound<'_, PyAny>>) -> PyResult<Option<Vec<String>>> {
        match extra {
            None => return Ok(self.inner.resolve(text, &[])),
            Some(ex) => {
                if let Ok(tup) = ex.cast_exact::<PyTuple>() {
                    if tup.is_empty() {
                        return Ok(self.inner.resolve(text, &[]));
                    }
                }
            }
        }
        let held: Vec<Bound<'_, PyString>> = match extra {
            None => Vec::new(),
            Some(extra) => {
                let mut held = Vec::new();
                for item in extra.try_iter()? {
                    let item = item?;
                    if !item.is_truthy()? {
                        continue;
                    }
                    held.push(item.cast_into::<PyString>().map_err(|_| PyValueError::new_err("a module name is a string"))?);
                }
                held
            }
        };
        let mut names: Vec<&str> = Vec::with_capacity(held.len());
        for item in &held {
            names.push(item.to_str()?);
        }
        Ok(self.inner.resolve(text, &names))
    }

    /// Batch version of [`resolve`] with no extra modules, parallelized across threads.
    fn resolve_many(
        &self,
        py: Python<'_>,
        texts: Vec<pyo3::pybacked::PyBackedStr>,
    ) -> Vec<Option<Vec<String>>> {
        py.detach(|| {
            let n = texts.len();
            let nthreads = tbe_kernels::par::thread_count(n, 0, 256);
            if nthreads <= 1 {
                return texts.iter().map(|t| self.inner.resolve(t, &[])).collect();
            }
            let chunk = n.div_ceil(nthreads);
            std::thread::scope(|s| {
                let handles: Vec<_> = texts
                    .chunks(chunk)
                    .map(|part| s.spawn(|| part.iter().map(|t| self.inner.resolve(t, &[])).collect::<Vec<_>>()))
                    .collect();
                handles
                    .into_iter()
                    .flat_map(|h| h.join().expect("resolve_many worker panicked"))
                    .collect()
            })
        })
    }

    /// Batch version of [`resolve`] for `(text, extra)` pairs, parallelized across threads.
    fn resolve_many_pairs(
        &self,
        py: Python<'_>,
        items: Vec<(pyo3::pybacked::PyBackedStr, Vec<pyo3::pybacked::PyBackedStr>)>,
    ) -> Vec<Option<Vec<String>>> {
        py.detach(|| {
            let n = items.len();
            let resolve_item = |(t, ex): &(pyo3::pybacked::PyBackedStr, Vec<pyo3::pybacked::PyBackedStr>)| {
                if ex.is_empty() {
                    self.inner.resolve(t, &[])
                } else {
                    let refs: Vec<&str> = ex.iter().map(|s| s.as_ref()).filter(|s: &&str| !s.is_empty()).collect();
                    self.inner.resolve(t, &refs)
                }
            };
            let nthreads = tbe_kernels::par::thread_count(n, 0, 256);
            if nthreads <= 1 {
                return items.iter().map(resolve_item).collect();
            }
            let chunk = n.div_ceil(nthreads);
            std::thread::scope(|s| {
                let handles: Vec<_> = items
                    .chunks(chunk)
                    .map(|part| s.spawn(|| part.iter().map(resolve_item).collect::<Vec<_>>()))
                    .collect();
                handles
                    .into_iter()
                    .flat_map(|h| h.join().expect("resolve_many_pairs worker panicked"))
                    .collect()
            })
        })
    }

    /// What `content_lean._hand_written_index` is made from: the modules of each declaration,
    /// the imports of each module, the modules with an instance, the signatures as (module,
    /// declaration, signature), and the companion modules of each space module.
    #[allow(clippy::type_complexity)]
    fn tables<'py>(
        &self,
        py: Python<'py>,
    ) -> PyResult<(Bound<'py, PyDict>, Bound<'py, PyDict>, Vec<&str>, Bound<'py, PyDict>, Bound<'py, PyDict>)> {
        let ix = &self.inner;
        let names: Vec<Bound<'py, PyString>> = ix.modules.iter().map(|m| PyString::new(py, m)).collect();
        let decls = PyDict::new(py);
        let imports = PyDict::new(py);
        let sigs = PyDict::new(py);
        let mut with_instance = Vec::new();
        for (i, scan) in ix.scans.iter().enumerate() {
            for d in &scan.decls {
                match decls.get_item(d)? {
                    Some(set) => set.cast_into::<PySet>()?.add(&names[i])?,
                    None => decls.set_item(d, PySet::new(py, [&names[i]])?)?,
                }
            }
            imports.set_item(&names[i], PySet::new(py, &scan.imports)?)?;
            if scan.has_instance {
                with_instance.push(ix.modules[i].as_str());
            }
            for (d, s) in &scan.sigs {
                sigs.set_item((&names[i], d), s)?;
            }
        }
        let ext = PyDict::new(py);
        for (space, mods) in ix.space_ext() {
            ext.set_item(space, PySet::new(py, mods)?)?;
        }
        Ok((decls, imports, with_instance, sigs, ext))
    }
}

/// The rows of the dynamic grid (`Site.grid_client_data`): for each space of ``spaces``, the
/// letters of its cells for ``props`` in order, the columns whose value is independent, and
/// (with ``drafts``) the columns whose value is known but not verified in Lean.
///
/// ``cells`` holds the cells by ``(space, property)`` (each with ``value`` and ``status``; a
/// pair without one is unknown), ``letters`` and ``capitals`` give the letter of each value,
/// ``main[i]`` says whether ``props[i]`` is a main property, and ``anchored`` holds the pairs
/// whose fact has a section to link to: the cell of a secondary property without one is written
/// with the capital letter.
#[pyfunction]
#[allow(clippy::too_many_arguments, clippy::type_complexity)]
pub fn grid_rows<'py>(
    py: Python<'py>,
    cells: &Bound<'py, PyDict>,
    spaces: Vec<Bound<'py, PyString>>,
    props: Vec<Bound<'py, PyString>>,
    main: Vec<bool>,
    anchored: &Bound<'py, PyAny>,
    letters: &Bound<'py, PyDict>,
    capitals: &Bound<'py, PyDict>,
    drafts: bool,
) -> PyResult<Vec<(String, Vec<usize>, Vec<usize>)>> {
    if main.len() != props.len() {
        return Err(PyValueError::new_err("one flag per property"));
    }
    let (value_attr, status_attr) = (pyo3::intern!(py, "value"), pyo3::intern!(py, "status"));
    // The values met so far (a handful of strings, nearly always the same objects): by the
    // object, then by its text.
    struct Value {
        text: String,
        letter: String,
        capital: String,
        independent: bool,
        unknown: bool,
    }
    let mut values: Vec<Value> = Vec::new();
    // (each object is held while the rows are made, so that it stands for one value)
    let mut objects: Vec<(Bound<'py, PyAny>, usize)> = Vec::new();
    let mut value_of = |value: &Bound<'py, PyAny>, values: &mut Vec<Value>| -> PyResult<usize> {
        if let Some((_, at)) = objects.iter().find(|(o, _)| o.is(value)) {
            return Ok(*at);
        }
        let text = value.cast::<PyString>()?.to_str()?;
        let at = match values.iter().position(|v| v.text == text) {
            Some(at) => at,
            None => {
                let get = |table: &Bound<'py, PyDict>| -> PyResult<String> {
                    table
                        .get_item(value)?
                        .ok_or_else(|| pyo3::exceptions::PyKeyError::new_err(text.to_string()))?
                        .extract()
                };
                values.push(Value {
                    text: text.to_string(),
                    letter: get(letters)?,
                    capital: get(capitals)?,
                    independent: text == "independent",
                    unknown: text == "unknown",
                });
                values.len() - 1
            }
        };
        if objects.len() < 64 {
            objects.push((value.clone(), at));
        }
        Ok(at)
    };
    let unknown = value_of(&PyString::new(py, "unknown").into_any(), &mut values)?;
    // (the statuses likewise: is this object the text "lean"?)
    let mut statuses: Vec<(Bound<'py, PyAny>, bool)> = Vec::new();
    let mut out = Vec::with_capacity(spaces.len());
    for sid in &spaces {
        let mut chars = String::with_capacity(props.len());
        let (mut independent, mut expected) = (Vec::new(), Vec::new());
        for (ci, pid) in props.iter().enumerate() {
            let key = PyTuple::new(py, [sid, pid])?;
            let cell = cells.get_item(&key)?;
            let capital = !main[ci] && !anchored.contains(&key)?;
            let at = match &cell {
                None => unknown,
                Some(cell) => {
                    value_of(&cell.getattr(value_attr)?, &mut values)?
                }
            };
            let value = &values[at];
            chars.push_str(if capital { &value.capital } else { &value.letter });
            if let Some(cell) = &cell {
                if value.independent {
                    independent.push(ci);
                }
                if drafts && !value.unknown {
                    let status = cell.getattr(status_attr)?;
                    let lean = match statuses.iter().find(|(o, _)| o.is(&status)) {
                        Some((_, lean)) => *lean,
                        None => {
                            let lean = status.eq("lean")?;
                            if statuses.len() < 64 {
                                statuses.push((status, lean));
                            }
                            lean
                        }
                    };
                    if !lean {
                        expected.push(ci);
                    }
                }
            }
        }
        out.push((chars, independent, expected));
    }
    Ok(out)
}

/// The numbers of the properties a row gives a value of an allowed status, the true ones and
/// the false ones, each in the row's order (`query_kb.compile_kb`): ``derivations`` are the
/// row's, by property, ``index`` numbers the properties, ``allowed`` holds the statuses.
#[pyfunction]
pub fn kb_row_props<'py>(
    py: Python<'py>,
    derivations: &Bound<'py, PyDict>,
    index: &Bound<'py, PyDict>,
    allowed: &Bound<'py, PyAny>,
) -> PyResult<(Bound<'py, PyList>, Bound<'py, PyList>)> {
    let (value_attr, status_attr) = (pyo3::intern!(py, "value"), pyo3::intern!(py, "status"));
    let (pos, neg) = (PyList::empty(py), PyList::empty(py));
    // (the statuses are a few strings, each one object for all the derivations that have it)
    let mut seen: Vec<(Bound<'py, PyAny>, bool)> = Vec::new();
    for (pid, d) in derivations.iter() {
        let status = d.getattr(status_attr)?;
        let ok = match seen.iter().find(|(o, _)| o.is(&status)) {
            Some((_, ok)) => *ok,
            None => {
                let ok = allowed.contains(&status)?;
                if seen.len() < 16 {
                    seen.push((status, ok));
                }
                ok
            }
        };
        if !ok {
            continue;
        }
        let value = d.getattr(value_attr)?;
        let Ok(value) = value.cast::<PyBool>() else { continue };
        if let Some(i) = index.get_item(&pid)? {
            (if value.is_true() { &pos } else { &neg }).append(i)?;
        }
    }
    Ok((pos, neg))
}

/// How [`json_dumps`] writes.
struct JsonStyle {
    sort_keys: bool,
    item_separator: &'static str,
    key_separator: &'static str,
    ensure_ascii: bool,
    script: bool,
}

/// The value is not one the writer writes as `json.dumps` does: the caller asks `json.dumps`.
struct Unsupported;

enum JsonError {
    Unsupported,
    Python(PyErr),
}

impl From<PyErr> for JsonError {
    fn from(e: PyErr) -> Self {
        JsonError::Python(e)
    }
}

impl From<Unsupported> for JsonError {
    fn from(_: Unsupported) -> Self {
        JsonError::Unsupported
    }
}

const HEX: &[u8; 16] = b"0123456789abcdef";

fn push_u_escape(out: &mut Vec<u8>, unit: u32) {
    out.extend_from_slice(b"\\u");
    for shift in [12, 8, 4, 0] {
        out.push(HEX[((unit >> shift) & 0xf) as usize]);
    }
}

/// A string as `json` writes it (`py_encode_basestring`, or `..._ascii` with `ensure_ascii`),
/// and with `script` the characters `<`, `>` and `&` as `\u003c`, `\u003e` and `\u0026`.
fn push_json_string(out: &mut Vec<u8>, text: &str, style: &JsonStyle) {
    let bytes = text.as_bytes();
    let plain = |b: u8| -> bool {
        b >= 0x20
            && b != b'"'
            && b != b'\\'
            && !(style.script && (b == b'<' || b == b'>' || b == b'&'))
            && !(style.ensure_ascii && b >= 0x7f)
    };
    out.push(b'"');
    let mut from = 0;
    let mut i = 0;
    while i < bytes.len() {
        let b = bytes[i];
        if plain(b) {
            i += 1;
            continue;
        }
        out.extend_from_slice(&bytes[from..i]);
        if b < 0x80 {
            match b {
                b'"' => out.extend_from_slice(b"\\\""),
                b'\\' => out.extend_from_slice(b"\\\\"),
                b'\n' => out.extend_from_slice(b"\\n"),
                b'\r' => out.extend_from_slice(b"\\r"),
                b'\t' => out.extend_from_slice(b"\\t"),
                0x08 => out.extend_from_slice(b"\\b"),
                0x0c => out.extend_from_slice(b"\\f"),
                _ => push_u_escape(out, b as u32),
            }
            i += 1;
        } else {
            // (with ensure_ascii only: a character outside ASCII, as one or two UTF-16 units)
            let ch = text[i..].chars().next().expect("a character starts here");
            let c = ch as u32;
            if c >= 0x10000 {
                let v = c - 0x10000;
                push_u_escape(out, 0xd800 | ((v >> 10) & 0x3ff));
                push_u_escape(out, 0xdc00 | (v & 0x3ff));
            } else {
                push_u_escape(out, c);
            }
            i += ch.len_utf8();
        }
        from = i;
    }
    out.extend_from_slice(&bytes[from..]);
    out.push(b'"');
}

#[inline]
fn push_i64(out: &mut Vec<u8>, n: i64) {
    let mut buf = [0u8; 24];
    let neg = n < 0;
    let mut v = n.unsigned_abs();
    let mut i = buf.len();
    loop {
        i -= 1;
        buf[i] = b'0' + (v % 10) as u8;
        v /= 10;
        if v == 0 {
            break;
        }
    }
    if neg {
        i -= 1;
        buf[i] = b'-';
    }
    out.extend_from_slice(&buf[i..]);
}

type SortScratch = Vec<(*const u8, usize, *mut pyo3::ffi::PyObject)>;

#[inline]
unsafe fn py_str_bytes<'a>(ptr: *mut pyo3::ffi::PyObject) -> Result<&'a str, JsonError> {
    let mut len: pyo3::ffi::Py_ssize_t = 0;
    let data = unsafe { pyo3::ffi::PyUnicode_AsUTF8AndSize(ptr, &mut len) };
    if data.is_null() {
        unsafe { pyo3::ffi::PyErr_Clear() };
        return Err(Unsupported.into());
    }
    let slice = unsafe { std::slice::from_raw_parts(data as *const u8, len as usize) };
    Ok(unsafe { std::str::from_utf8_unchecked(slice) })
}

fn push_json_raw(
    py: Python<'_>,
    out: &mut Vec<u8>,
    ptr: *mut pyo3::ffi::PyObject,
    style: &JsonStyle,
    depth: usize,
    scratch: &mut SortScratch,
) -> Result<(), JsonError> {
    use pyo3::ffi;
    if depth > 200 {
        return Err(Unsupported.into()); // (json.dumps says what is wrong with it)
    }
    if ptr == unsafe { ffi::Py_None() } {
        out.extend_from_slice(b"null");
        return Ok(());
    }
    let ty = unsafe { ffi::Py_TYPE(ptr) };
    if ty == &raw mut ffi::PyUnicode_Type {
        let text = unsafe { py_str_bytes(ptr)? };
        push_json_string(out, text, style);
        return Ok(());
    }
    if ty == &raw mut ffi::PyBool_Type {
        out.extend_from_slice(if ptr == unsafe { ffi::Py_True() } { b"true" } else { b"false" });
        return Ok(());
    }
    if ty == &raw mut ffi::PyLong_Type {
        let mut overflow: std::ffi::c_int = 0;
        let v = unsafe { ffi::PyLong_AsLongLongAndOverflow(ptr, &mut overflow) };
        if overflow == 0 && !(v == -1 && unsafe { !ffi::PyErr_Occurred().is_null() }) {
            push_i64(out, v);
        } else {
            unsafe {
                if !ffi::PyErr_Occurred().is_null() {
                    return Err(PyErr::fetch(py).into());
                }
                let repr = ffi::PyObject_Repr(ptr);
                if repr.is_null() {
                    return Err(PyErr::fetch(py).into());
                }
                let res = py_str_bytes(repr);
                if let Ok(s) = res {
                    out.extend_from_slice(s.as_bytes());
                }
                ffi::Py_DECREF(repr);
                res?;
            }
        }
        return Ok(());
    }
    if ty == &raw mut ffi::PyList_Type {
        out.push(b'[');
        let n = unsafe { ffi::PyList_GET_SIZE(ptr) };
        for i in 0..n {
            if i > 0 {
                out.extend_from_slice(style.item_separator.as_bytes());
            }
            let item = unsafe { ffi::PyList_GET_ITEM(ptr, i) };
            push_json_raw(py, out, item, style, depth + 1, scratch)?;
        }
        out.push(b']');
        return Ok(());
    }
    if ty == &raw mut ffi::PyDict_Type {
        out.push(b'{');
        let n = unsafe { ffi::PyDict_Size(ptr) };
        if !style.sort_keys || n <= 1 {
            let mut pos: ffi::Py_ssize_t = 0;
            let mut key: *mut ffi::PyObject = std::ptr::null_mut();
            let mut val: *mut ffi::PyObject = std::ptr::null_mut();
            let mut first = true;
            while unsafe { ffi::PyDict_Next(ptr, &mut pos, &mut key, &mut val) } != 0 {
                if unsafe { ffi::PyUnicode_Check(key) } == 0 {
                    return Err(Unsupported.into());
                }
                let ks = unsafe { py_str_bytes(key)? };
                if !first {
                    out.extend_from_slice(style.item_separator.as_bytes());
                }
                first = false;
                push_json_string(out, ks, style);
                out.extend_from_slice(style.key_separator.as_bytes());
                push_json_raw(py, out, val, style, depth + 1, scratch)?;
            }
        } else {
            let base = scratch.len();
            let mut pos: ffi::Py_ssize_t = 0;
            let mut key: *mut ffi::PyObject = std::ptr::null_mut();
            let mut val: *mut ffi::PyObject = std::ptr::null_mut();
            let mut sorted = true;
            let mut prev: Option<&[u8]> = None;
            while unsafe { ffi::PyDict_Next(ptr, &mut pos, &mut key, &mut val) } != 0 {
                if unsafe { ffi::PyUnicode_Check(key) } == 0 {
                    scratch.truncate(base);
                    return Err(Unsupported.into());
                }
                let ks = match unsafe { py_str_bytes(key) } {
                    Ok(s) => s,
                    Err(e) => {
                        scratch.truncate(base);
                        return Err(e);
                    }
                };
                let kb = ks.as_bytes();
                if let Some(p) = prev {
                    if kb < p {
                        sorted = false;
                    }
                }
                prev = Some(kb);
                scratch.push((kb.as_ptr(), kb.len(), val));
            }
            let end = scratch.len();
            if !sorted {
                scratch[base..end].sort_unstable_by(|a, b| {
                    let sa = unsafe { std::slice::from_raw_parts(a.0, a.1) };
                    let sb = unsafe { std::slice::from_raw_parts(b.0, b.1) };
                    sa.cmp(sb)
                });
            }
            for idx in base..end {
                if idx > base {
                    out.extend_from_slice(style.item_separator.as_bytes());
                }
                let (kp, kl, vp) = scratch[idx];
                let ks = unsafe { std::str::from_utf8_unchecked(std::slice::from_raw_parts(kp, kl)) };
                push_json_string(out, ks, style);
                out.extend_from_slice(style.key_separator.as_bytes());
                if let Err(e) = push_json_raw(py, out, vp, style, depth + 1, scratch) {
                    scratch.truncate(base);
                    return Err(e);
                }
            }
            scratch.truncate(base);
        }
        out.push(b'}');
        return Ok(());
    }
    if ty == &raw mut ffi::PyTuple_Type {
        out.push(b'[');
        let n = unsafe { ffi::PyTuple_GET_SIZE(ptr) };
        for i in 0..n {
            if i > 0 {
                out.extend_from_slice(style.item_separator.as_bytes());
            }
            let item = unsafe { ffi::PyTuple_GET_ITEM(ptr, i) };
            push_json_raw(py, out, item, style, depth + 1, scratch)?;
        }
        out.push(b']');
        return Ok(());
    }
    if ty == &raw mut ffi::PyFloat_Type {
        let f = unsafe { ffi::PyFloat_AS_DOUBLE(ptr) };
        if !f.is_finite() {
            return Err(Unsupported.into());
        }
        unsafe {
            let repr = ffi::PyObject_Repr(ptr);
            if repr.is_null() {
                return Err(PyErr::fetch(py).into());
            }
            let res = py_str_bytes(repr);
            if let Ok(s) = res {
                out.extend_from_slice(s.as_bytes());
            }
            ffi::Py_DECREF(repr);
            res?;
        }
        return Ok(());
    }
    // Subclasses of str / list / tuple (e.g. markupsafe.Markup)
    if unsafe { ffi::PyUnicode_Check(ptr) } != 0 {
        let text = unsafe { py_str_bytes(ptr)? };
        push_json_string(out, text, style);
        return Ok(());
    }
    if unsafe { ffi::PyList_Check(ptr) } != 0 {
        out.push(b'[');
        let n = unsafe { ffi::PyList_GET_SIZE(ptr) };
        for i in 0..n {
            if i > 0 {
                out.extend_from_slice(style.item_separator.as_bytes());
            }
            let item = unsafe { ffi::PyList_GET_ITEM(ptr, i) };
            push_json_raw(py, out, item, style, depth + 1, scratch)?;
        }
        out.push(b']');
        return Ok(());
    }
    if unsafe { ffi::PyTuple_Check(ptr) } != 0 {
        out.push(b'[');
        let n = unsafe { ffi::PyTuple_GET_SIZE(ptr) };
        for i in 0..n {
            if i > 0 {
                out.extend_from_slice(style.item_separator.as_bytes());
            }
            let item = unsafe { ffi::PyTuple_GET_ITEM(ptr, i) };
            push_json_raw(py, out, item, style, depth + 1, scratch)?;
        }
        out.push(b']');
        return Ok(());
    }
    Err(Unsupported.into())
}

fn push_json(out: &mut Vec<u8>, value: &Bound<'_, PyAny>, style: &JsonStyle, depth: usize) -> Result<(), JsonError> {
    let mut scratch = SortScratch::with_capacity(64);
    push_json_raw(value.py(), out, value.as_ptr(), style, depth, &mut scratch)
}

/// ``json.dumps(value, sort_keys=..., ensure_ascii=..., separators=...)``, the same text, for a
/// value made of dicts with string keys, lists, tuples, strings, integers, finite floats,
/// booleans and None (the data files of the site are): the separators are ``(",", ":")`` with
/// ``compact`` and the default ``(", ", ": ")`` without. With ``script``, ``<``, ``>`` and ``&``
/// are written as JSON escapes (`site.build.json_script`). None for a value with anything else
/// in it, which is `json.dumps`'s to write or to refuse.
#[pyfunction]
#[pyo3(signature = (value, *, sort_keys=false, ensure_ascii=true, compact=false, script=false))]
pub fn json_dumps<'py>(
    py: Python<'py>,
    value: &Bound<'py, PyAny>,
    sort_keys: bool,
    ensure_ascii: bool,
    compact: bool,
    script: bool,
) -> PyResult<Option<Bound<'py, PyString>>> {
    let style = JsonStyle {
        sort_keys,
        item_separator: if compact { "," } else { ", " },
        key_separator: if compact { ":" } else { ": " },
        ensure_ascii,
        script,
    };
    let mut out: Vec<u8> = Vec::with_capacity(1 << 16);
    match push_json(&mut out, value, &style, 0) {
        Ok(()) => {}
        Err(JsonError::Unsupported) => return Ok(None),
        Err(JsonError::Python(e)) => return Err(e),
    }
    // (made of the UTF-8 of strings, cut only at ASCII characters, and of ASCII)
    let text = String::from_utf8(out).map_err(|e| PyValueError::new_err(e.to_string()))?;
    Ok(Some(PyString::new(py, &text)))
}

fn fast_sha256_hex(py: Python<'_>, data: &[u8]) -> PyResult<String> {
    if data.len() < 4096 {
        return Ok(tbe_kernels::leanparse::sha256_hex(data));
    }
    static SHA256_FN: std::sync::OnceLock<Py<PyAny>> = std::sync::OnceLock::new();
    let sha256 = if let Some(f) = SHA256_FN.get() {
        f.bind(py)
    } else {
        let m = py.import("hashlib")?;
        let f = m.getattr("sha256")?.unbind();
        let _ = SHA256_FN.set(f);
        SHA256_FN.get().unwrap().bind(py)
    };
    // Zero-copy read-only memoryview over `data` (drops before `data` does).
    let mv_ptr = unsafe {
        pyo3::ffi::PyMemoryView_FromMemory(
            data.as_ptr() as *mut std::ffi::c_char,
            data.len() as pyo3::ffi::Py_ssize_t,
            pyo3::ffi::PyBUF_READ,
        )
    };
    if mv_ptr.is_null() {
        return Err(PyErr::fetch(py));
    }
    let mv = unsafe { Bound::from_owned_ptr(py, mv_ptr) };
    let hex: String = sha256.call1((&mv,))?.call_method0("hexdigest")?.extract()?;
    Ok(hex)
}

/// SHA-256 hex digest of ``json_dumps(value, ...).encode("utf-8")`` without allocating a Python
/// string or bytes buffer for the serialized JSON. Returns None if `value` contains an
/// unsupported type (caller falls back to Python `json.dumps`).
#[pyfunction]
#[pyo3(signature = (value, *, sort_keys=false, ensure_ascii=true, compact=false, script=false))]
pub fn json_sha256(
    py: Python<'_>,
    value: &Bound<'_, PyAny>,
    sort_keys: bool,
    ensure_ascii: bool,
    compact: bool,
    script: bool,
) -> PyResult<Option<String>> {
    let style = JsonStyle {
        sort_keys,
        item_separator: if compact { "," } else { ", " },
        key_separator: if compact { ":" } else { ": " },
        ensure_ascii,
        script,
    };
    let mut out: Vec<u8> = Vec::with_capacity(1 << 16);
    match push_json(&mut out, value, &style, 0) {
        Ok(()) => {}
        Err(JsonError::Unsupported) => return Ok(None),
        Err(JsonError::Python(e)) => return Err(e),
    }
    Ok(Some(fast_sha256_hex(py, &out)?))
}

/// Serialize a top-level dict once with `sort_keys=true`, compute the SHA-256 hex digest of those
/// bytes (truncated to `fp_len`), and splice `fp_key: digest` into the sorted top-level JSON
/// object. Returns `(json_text, digest)`, or `None` if `value` is not a plain dict or contains
/// `fp_key` or an unsupported type.
#[pyfunction]
#[pyo3(signature = (value, *, ensure_ascii=true, compact=true, fp_key="fingerprint", fp_len=16))]
pub fn json_dumps_fingerprinted<'py>(
    py: Python<'py>,
    value: &Bound<'py, PyAny>,
    ensure_ascii: bool,
    compact: bool,
    fp_key: &str,
    fp_len: usize,
) -> PyResult<Option<(Bound<'py, PyString>, String)>> {
    let Ok(dict) = value.cast_exact::<PyDict>() else {
        return Ok(None);
    };
    let style = JsonStyle {
        sort_keys: true,
        item_separator: if compact { "," } else { ", " },
        key_separator: if compact { ":" } else { ": " },
        ensure_ascii,
        script: false,
    };
    let pairs: Vec<(Bound<'_, PyAny>, Bound<'_, PyAny>)> = dict.iter().collect();
    let mut keyed: Vec<(&str, &Bound<'_, PyAny>)> = Vec::with_capacity(pairs.len());
    let mut has_fp_key = false;
    for (key, item) in &pairs {
        let Ok(ks_obj) = key.cast::<PyString>() else {
            return Ok(None);
        };
        let Ok(ks) = ks_obj.to_str() else {
            return Ok(None);
        };
        if ks == fp_key {
            // Match `compile_kb`: payload already contains `"fingerprint": ""` before hashing.
            let Ok(vs) = item.cast_exact::<PyString>() else {
                return Ok(None);
            };
            if vs.to_str().ok() != Some("") {
                return Ok(None);
            }
            has_fp_key = true;
        }
        keyed.push((ks, item));
    }
    keyed.sort_unstable_by(|a, b| a.0.cmp(b.0));

    let mut out: Vec<u8> = Vec::with_capacity(1 << 18);
    out.push(b'{');
    let mut fp_val_pos: Option<usize> = None;
    let mut insert_pos: Option<usize> = None;
    let mut had_before = false;
    let mut had_after = false;
    let mut first = true;
    for (key, item) in keyed {
        if !has_fp_key && insert_pos.is_none() && fp_key < key {
            insert_pos = Some(out.len());
            had_before = !first;
            had_after = true;
        }
        if !first {
            out.extend_from_slice(style.item_separator.as_bytes());
        }
        first = false;
        push_json_string(&mut out, key, &style);
        out.extend_from_slice(style.key_separator.as_bytes());
        if has_fp_key && key == fp_key {
            out.push(b'"');
            fp_val_pos = Some(out.len());
            out.push(b'"');
            continue;
        }
        match push_json(&mut out, item, &style, 1) {
            Ok(()) => {}
            Err(JsonError::Unsupported) => return Ok(None),
            Err(JsonError::Python(e)) => return Err(e),
        }
    }
    out.push(b'}');

    let full_hex = fast_sha256_hex(py, &out)?;
    let digest = full_hex[..fp_len.min(full_hex.len())].to_string();

    let final_out = if let Some(val_pos) = fp_val_pos {
        let mut buf = Vec::with_capacity(out.len() + digest.len());
        buf.extend_from_slice(&out[..val_pos]);
        buf.extend_from_slice(digest.as_bytes());
        buf.extend_from_slice(&out[val_pos..]);
        buf
    } else {
        let pos = match insert_pos {
            Some(p) => p,
            None => {
                had_before = !first;
                had_after = false;
                out.len() - 1
            }
        };
        let mut snippet = Vec::with_capacity(fp_key.len() + digest.len() + 12);
        if had_before {
            snippet.extend_from_slice(style.item_separator.as_bytes());
        }
        push_json_string(&mut snippet, fp_key, &style);
        snippet.extend_from_slice(style.key_separator.as_bytes());
        push_json_string(&mut snippet, &digest, &style);
        if !had_before && had_after {
            snippet.extend_from_slice(style.item_separator.as_bytes());
        }
        let mut buf = Vec::with_capacity(out.len() + snippet.len());
        buf.extend_from_slice(&out[..pos]);
        buf.extend_from_slice(&snippet);
        buf.extend_from_slice(&out[pos..]);
        buf
    };
    let text = String::from_utf8(final_out).map_err(|e| PyValueError::new_err(e.to_string()))?;
    Ok(Some((PyString::new(py, &text), digest)))
}
