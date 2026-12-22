//! Templates that read the builder itself: a template rendered by MiniJinja whose variables are
//! Python's own objects. An attribute, an item, a call or an iteration is asked of the object as
//! Jinja would ask it, and what it gives is a string, a number or another such object; a filter
//! that is Jinja's own or the builder's is Jinja's function, called. So a page that calls the
//! model as it is rendered (`site.…(…)`) is rendered here as Jinja renders it, in the thread
//! that asks for it, which holds the interpreter.

use std::cell::RefCell;
use std::cmp::Ordering;
use std::path::PathBuf;
use std::sync::Arc;

use pyo3::exceptions::{PyAttributeError, PyLookupError, PyTypeError};
use pyo3::prelude::*;
use pyo3::sync::PyOnceLock;
use pyo3::types::{PyBool, PyDict, PyFloat, PyFrozenSet, PyInt, PyList, PySet, PyString, PyTuple};
use tbe_site::minijinja::value::{DynObject, Enumerator, Object, ObjectRepr, Rest, ValueKind};
use tbe_site::minijinja::{Environment, Error, ErrorKind, State, Value};

thread_local! {
    /// the first Python error of the page being rendered (the template engine is told only
    /// that something failed)
    static ERROR: RefCell<Option<PyErr>> = const { RefCell::new(None) };
}

thread_local! {
    /// the names the templates ask for (attributes, methods), as Python's strings: made once
    static NAMES: RefCell<rustc_hash::FxHashMap<String, Py<PyString>>> = RefCell::new(Default::default());
    /// what kind of value the objects of each class are (the class is kept, so that its
    /// address stays its own)
    static CLASSES: RefCell<rustc_hash::FxHashMap<usize, (Py<PyAny>, Class)>> = RefCell::new(Default::default());
}

/// `name` as Python's string (interned: an attribute is found by the string's identity).
fn name<'py>(py: Python<'py>, name: &str) -> Bound<'py, PyString> {
    NAMES.with(|names| {
        if let Some(known) = names.borrow().get(name) {
            return known.bind(py).clone();
        }
        let made = PyString::intern(py, name);
        names.borrow_mut().insert(name.to_owned(), made.clone().unbind());
        made
    })
}

/// What the objects of a class are to a template.
#[derive(Clone, Copy)]
enum Class {
    /// markup: what `__html__` gives
    Html,
    Object(Kind),
}

/// The Python error of the page just rendered, if any.
pub fn take_error() -> Option<PyErr> {
    ERROR.with(|e| e.borrow_mut().take())
}

/// Keep `e` as the error of the page being rendered, unless it has one.
pub fn keep_error(e: PyErr) {
    ERROR.with(|slot| {
        slot.borrow_mut().get_or_insert(e);
    });
}

fn fail(e: PyErr) -> Error {
    let msg = e.to_string();
    ERROR.with(|slot| {
        slot.borrow_mut().get_or_insert(e);
    });
    Error::new(ErrorKind::InvalidOperation, msg)
}

/// Keep `e` unless it only says that the object has no such attribute or item.
fn missing(py: Python<'_>, e: PyErr) {
    if !(e.is_instance_of::<PyAttributeError>(py)
        || e.is_instance_of::<PyLookupError>(py)
        || e.is_instance_of::<PyTypeError>(py))
    {
        ERROR.with(|slot| {
            slot.borrow_mut().get_or_insert(e);
        });
    }
}

fn markup(py: Python<'_>) -> &Bound<'_, PyAny> {
    static MARKUP: PyOnceLock<Py<PyAny>> = PyOnceLock::new();
    MARKUP
        .get_or_init(py, || {
            py.import("markupsafe").and_then(|m| m.getattr("Markup")).expect("markupsafe.Markup").unbind()
        })
        .bind(py)
}

/// What kind of container an object is.
#[derive(Debug, Clone, Copy, PartialEq)]
enum Kind {
    /// a dictionary: its items first, then (not a plain `dict`) its attributes
    Dict { exact: bool },
    /// a set: an "item" is a member
    Set,
    /// a list or a tuple
    Seq,
    /// anything else that can be iterated
    Iterable,
    Plain,
}

/// One of Python's objects, as a template value.
pub struct PyObj {
    obj: Py<PyAny>,
    kind: Kind,
}

impl std::fmt::Debug for PyObj {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        Python::attach(|py| match self.obj.bind(py).repr() {
            Ok(r) => f.write_str(&r.to_string_lossy()),
            Err(_) => f.write_str("<object>"),
        })
    }
}

/// A Python object as a template value: text, numbers and `None` as themselves (markup as a
/// safe string), anything else as the object.
pub fn value(x: &Bound<'_, PyAny>) -> Value {
    if x.is_none() {
        return Value::from(());
    }
    if let Ok(s) = x.cast::<PyString>() {
        let text = s.to_string_lossy();
        return if !s.is_exact_instance_of::<PyString>() && s.hasattr(pyo3::intern!(x.py(), "__html__")).unwrap_or(false)
        {
            Value::from_safe_string(text.into_owned())
        } else {
            Value::from(text.as_ref())
        };
    }
    if let Ok(b) = x.cast_exact::<PyBool>() {
        return Value::from(b.is_true());
    }
    if x.is_instance_of::<PyInt>() {
        if let Ok(i) = x.extract::<i64>() {
            return Value::from(i);
        }
    } else if let Ok(f) = x.cast_exact::<PyFloat>() {
        return Value::from(f.value());
    }
    let class = x.get_type();
    let id = class.as_ptr() as usize;
    let known = CLASSES.with(|classes| classes.borrow().get(&id).map(|(_, c)| *c));
    let class = known.unwrap_or_else(|| {
        let kind = if let Ok(d) = x.cast::<PyDict>() {
            Class::Object(Kind::Dict { exact: d.is_exact_instance_of::<PyDict>() })
        } else if x.is_instance_of::<PyList>() || x.is_instance_of::<PyTuple>() {
            Class::Object(Kind::Seq)
        } else if x.is_instance_of::<PySet>() || x.is_instance_of::<PyFrozenSet>() {
            Class::Object(Kind::Set)
        } else if let Ok(Some(_)) = class.getattr_opt(pyo3::intern!(x.py(), "__html__")) {
            // (something that prints as markup is that markup)
            Class::Html
        } else if class.hasattr(pyo3::intern!(x.py(), "__iter__")).unwrap_or(false) {
            Class::Object(Kind::Iterable)
        } else {
            Class::Object(Kind::Plain)
        };
        CLASSES.with(|classes| classes.borrow_mut().insert(id, (class.clone().into_any().unbind(), kind)));
        kind
    });
    let kind = match class {
        Class::Object(kind) => kind,
        Class::Html => {
            return match x.call_method0(pyo3::intern!(x.py(), "__html__")).and_then(|h| h.extract::<String>()) {
                Ok(h) => Value::from_safe_string(h),
                Err(e) => {
                    fail(e);
                    Value::UNDEFINED
                }
            };
        }
    };
    Value::from_object(PyObj { obj: x.clone().unbind(), kind })
}

/// A template value as a Python object: the object it came from, or Python's own text, number,
/// list or dictionary.
pub fn object<'py>(py: Python<'py>, v: &Value) -> PyResult<Bound<'py, PyAny>> {
    if let Some(o) = v.downcast_object_ref::<PyObj>() {
        return Ok(o.obj.bind(py).clone());
    }
    Ok(match v.kind() {
        ValueKind::Undefined | ValueKind::None => py.None().into_bound(py),
        ValueKind::Bool => PyBool::new(py, v.is_true()).to_owned().into_any(),
        ValueKind::Number => match v.as_i64().filter(|_| v.is_integer()) {
            Some(i) => i.into_pyobject(py)?.into_any(),
            None => f64::try_from(v.clone())
                .map_err(|e| PyTypeError::new_err(e.to_string()))?
                .into_pyobject(py)?
                .into_any(),
        },
        ValueKind::String => {
            let s = PyString::new(py, v.as_str().unwrap_or_default());
            if v.is_safe() {
                markup(py).call1((s,))?
            } else {
                s.into_any()
            }
        }
        ValueKind::Map => {
            let d = PyDict::new(py);
            if let Some(o) = v.as_object() {
                if let Some(pairs) = o.try_iter_pairs() {
                    for (k, x) in pairs {
                        d.set_item(object(py, &k)?, object(py, &x)?)?;
                    }
                }
            }
            d.into_any()
        }
        ValueKind::Seq | ValueKind::Iterable => {
            let mut items = Vec::new();
            for x in v.try_iter().map_err(|e| PyTypeError::new_err(e.to_string()))? {
                items.push(object(py, &x)?);
            }
            if v.is_tuple() {
                PyTuple::new(py, items)?.into_any()
            } else {
                PyList::new(py, items)?.into_any()
            }
        }
        // a pieces value of a view, or anything else that prints
        _ => {
            let s = PyString::new(py, &v.to_string());
            if v.as_object().is_some() {
                markup(py).call1((s,))?
            } else {
                s.into_any()
            }
        }
    })
}

/// The arguments of a call: the positional ones, and the keyword ones.
fn arguments<'py>(py: Python<'py>, args: &[Value]) -> PyResult<(Bound<'py, PyTuple>, Option<Bound<'py, PyDict>>)> {
    let (args, kwargs) = match args.split_last() {
        Some((last, rest)) if last.is_kwargs() => (rest, Some(last)),
        _ => (args, None),
    };
    let positional = PyTuple::new(py, args.iter().map(|a| object(py, a)).collect::<PyResult<Vec<_>>>()?)?;
    let keywords = match kwargs {
        None => None,
        Some(kw) => {
            let d = PyDict::new(py);
            if let Some(pairs) = kw.as_object().and_then(|o| o.try_iter_pairs()) {
                for (k, x) in pairs {
                    d.set_item(object(py, &k)?, object(py, &x)?)?;
                }
            }
            Some(d)
        }
    };
    Ok((positional, keywords))
}

impl Object for PyObj {
    fn repr(self: &Arc<Self>) -> ObjectRepr {
        match self.kind {
            Kind::Dict { .. } | Kind::Set => ObjectRepr::Map,
            Kind::Seq => ObjectRepr::Seq,
            Kind::Iterable => ObjectRepr::Iterable,
            Kind::Plain => ObjectRepr::Plain,
        }
    }

    fn get_value(self: &Arc<Self>, key: &Value) -> Option<Value> {
        Python::attach(|py| {
            let o = self.obj.bind(py);
            let item = |k: Bound<'_, PyAny>| match o.get_item(k) {
                Ok(v) => Some(value(&v)),
                Err(e) => {
                    missing(py, e);
                    None
                }
            };
            let attr = |k: &Bound<'_, PyAny>| match o.getattr_opt(k.cast::<PyString>().ok()?) {
                Ok(v) => v.map(|v| value(&v)),
                Err(e) => {
                    missing(py, e);
                    None
                }
            };
            let k = match key.as_str() {
                Some(text) => name(py, text).into_any(),
                None => match object(py, key) {
                    Ok(k) => k,
                    Err(e) => {
                        missing(py, e);
                        return None;
                    }
                },
            };
            match (self.kind, key.as_str()) {
                (Kind::Set, _) => match o.contains(k) {
                    Ok(true) => Some(Value::from(true)),
                    Ok(false) => None,
                    Err(e) => {
                        missing(py, e);
                        None
                    }
                },
                (Kind::Dict { exact: true }, _) => item(k),
                (Kind::Dict { exact: false }, Some(_)) => item(k.clone()).or_else(|| attr(&k)),
                (_, Some(_)) => attr(&k).or_else(|| item(k)),
                (_, None) => item(k),
            }
        })
    }

    fn enumerate(self: &Arc<Self>) -> Enumerator {
        if self.kind == Kind::Plain {
            return Enumerator::NonEnumerable;
        }
        Python::attach(|py| {
            let mut items = Vec::new();
            match self.obj.bind(py).try_iter() {
                Ok(iter) => {
                    for x in iter {
                        match x {
                            Ok(x) => items.push(value(&x)),
                            Err(e) => {
                                fail(e);
                                break;
                            }
                        }
                    }
                }
                Err(e) => {
                    fail(e);
                }
            }
            Enumerator::Values(items)
        })
    }

    fn enumerator_len(self: &Arc<Self>) -> Option<usize> {
        if self.kind == Kind::Plain {
            return None;
        }
        Python::attach(|py| self.obj.bind(py).len().ok())
    }

    fn is_true(self: &Arc<Self>) -> bool {
        Python::attach(|py| match self.obj.bind(py).is_truthy() {
            Ok(b) => b,
            Err(e) => {
                fail(e);
                false
            }
        })
    }

    fn call(self: &Arc<Self>, _state: &mut State<'_, '_>, args: &[Value]) -> Result<Value, Error> {
        Python::attach(|py| {
            let (args, kwargs) = arguments(py, args).map_err(fail)?;
            let r = self.obj.bind(py).call(args, kwargs.as_ref()).map_err(fail)?;
            Ok(value(&r))
        })
    }

    fn call_method(self: &Arc<Self>, _state: &mut State<'_, '_>, method: &str, args: &[Value]) -> Result<Value, Error> {
        Python::attach(|py| {
            let (args, kwargs) = arguments(py, args).map_err(fail)?;
            let f = self.obj.bind(py).getattr(name(py, method)).map_err(fail)?;
            let r = f.call(args, kwargs.as_ref()).map_err(fail)?;
            Ok(value(&r))
        })
    }

    fn custom_cmp(self: &Arc<Self>, other: &DynObject) -> Option<Ordering> {
        let other = other.downcast_ref::<PyObj>()?;
        Python::attach(|py| {
            let (a, b) = (self.obj.bind(py), other.obj.bind(py));
            if a.eq(b).ok()? {
                Some(Ordering::Equal)
            } else if a.lt(b).ok()? {
                Some(Ordering::Less)
            } else {
                Some(Ordering::Greater)
            }
        })
    }

    fn render(self: &Arc<Self>, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        Python::attach(|py| match self.obj.bind(py).str() {
            Ok(s) => f.write_str(&s.to_string_lossy()),
            Err(e) => {
                fail(e);
                Err(std::fmt::Error)
            }
        })
    }
}

/// The filters that are MiniJinja's own here (they give what Jinja's give for what the
/// templates pass them); every other is Jinja's or the builder's function, called.
const NATIVE_FILTERS: &[&str] = &["length", "count", "safe", "list"];

/// The environment of the templates in `dir`: `filters(name, value, args, kwargs)` is the
/// builder's application of the filter `name`.
/// `globals` are the variables every template has (`site` among them).
pub fn environment(
    dir: PathBuf,
    filters: Py<PyAny>,
    names: Vec<String>,
    globals: &Bound<'_, PyDict>,
) -> PyResult<Environment<'static>> {
    use std::sync::{Mutex, OnceLock};

    struct CachedLive {
        base_ptr: usize,
        filters_ptr: usize,
        names: Vec<String>,
        env: Environment<'static>,
    }
    static LIVE_CACHE: OnceLock<Mutex<Vec<CachedLive>>> = OnceLock::new();

    let base_arc = tbe_site::engine::environment_arc(dir);
    let base_ptr = Arc::as_ptr(&base_arc) as usize;
    let filters_ptr = filters.as_ptr() as usize;
    let cache = LIVE_CACHE.get_or_init(|| Mutex::new(Vec::new()));
    let mut env = {
        let guard = cache.lock().unwrap();
        guard
            .iter()
            .find(|c| c.base_ptr == base_ptr && c.filters_ptr == filters_ptr && c.names == names)
            .map(|c| c.env.clone())
    };
    if env.is_none() {
        let mut built = (*base_arc).clone();
        let filters = Arc::new(filters);
        for name in &names {
            if NATIVE_FILTERS.contains(&name.as_str()) {
                continue;
            }
            let (f, n) = (filters.clone(), name.clone());
            built.add_filter(name.clone(), move |v: Value, args: Rest<Value>| -> Result<Value, Error> {
                Python::attach(|py| {
                    let (args, kwargs) = arguments(py, &args).map_err(fail)?;
                    let v = object(py, &v).map_err(fail)?;
                    let r = f.bind(py).call1((n.as_str(), v, args, kwargs)).map_err(fail)?;
                    Ok(value(&r))
                })
            });
        }
        // a method of a string is Python's (of a list or a dictionary the template made, the
        // engine's port of Python's)
        built.set_unknown_method_callback(|state, receiver, method, args| {
            if receiver.kind() != ValueKind::String {
                return tbe_site::minijinja_contrib::pycompat::unknown_method_callback(
                    state, receiver, method, args,
                );
            }
            Python::attach(|py| {
                let o = object(py, receiver).map_err(fail)?;
                let Some(f) = o.getattr_opt(method).map_err(fail)? else {
                    return Err(Error::from(ErrorKind::UnknownMethod));
                };
                let (args, kwargs) = arguments(py, args).map_err(fail)?;
                Ok(value(&f.call(args, kwargs.as_ref()).map_err(fail)?))
            })
        });
        // one of Python's objects prints as its text, a number that is not whole as Python prints it
        built.set_formatter(|out, _state, v| {
            if v.is_safe() {
                if let Some(text) = v.as_str() {
                    return out
                        .write_str(text)
                        .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"));
                }
            } else if v.kind() == ValueKind::String {
                if let Some(text) = v.as_str() {
                    if !text.bytes().any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'')) {
                        return out
                            .write_str(text)
                            .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"));
                    }
                }
            }
            thread_local! {
                static LIVE_SCRATCH: std::cell::Cell<String> = const { std::cell::Cell::new(String::new()) };
            }
            let mut s = LIVE_SCRATCH.take();
            s.clear();
            let res = if let Some(o) = v.downcast_object_ref::<PyObj>() {
                Python::attach(|py| -> Result<(), Error> {
                    let text = o.obj.bind(py).str().map_err(fail)?;
                    tbe_site::engine::escape_into(&mut s, &text.to_string_lossy());
                    Ok(())
                })
            } else if v.kind() == ValueKind::Number && !v.is_integer() {
                Python::attach(|py| -> Result<(), Error> {
                    let text = object(py, v).and_then(|f| f.str()).map_err(fail)?;
                    s.push_str(&text.to_string_lossy());
                    Ok(())
                })
            } else {
                tbe_site::engine::format_value(&mut s, v)
            };
            let wrote = res.and_then(|()| {
                out.write_str(&s)
                    .map_err(|_| Error::new(ErrorKind::WriteFailure, "write"))
            });
            if s.capacity() <= 65536 {
                LIVE_SCRATCH.set(s);
            }
            wrote
        });
        let mut guard = cache.lock().unwrap();
        if guard.len() >= 4 {
            guard.clear();
        }
        guard.push(CachedLive {
            base_ptr,
            filters_ptr,
            names,
            env: built.clone(),
        });
        env = Some(built);
    }
    let mut env = env.unwrap();
    for (k, v) in globals.iter() {
        env.add_global(k.extract::<String>()?, value(&v));
    }
    Ok(env)
}
