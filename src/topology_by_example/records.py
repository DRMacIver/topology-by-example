"""Compact pickling for the small frozen records the site holds by the million.

A frozen slotted dataclass pickles through the ``__getstate__``/``__setstate__`` that
:mod:`dataclasses` gives it, which look up the class's fields for every object. :func:`compact`
replaces them with ones that read and set the fields by name, which pickles and unpickles a
computed site (some two million records) noticeably faster.
"""

from __future__ import annotations

import dataclasses
import operator


def compact(cls):
    """Class decorator, below ``@dataclass(frozen=True, slots=True)``: faster pickling."""
    names = tuple(f.name for f in dataclasses.fields(cls))
    get = operator.attrgetter(*names) if len(names) > 1 else (lambda o, n=names[0]: (getattr(o, n),))
    put = object.__setattr__

    def __getstate__(self):
        return get(self)

    def __setstate__(self, state):
        for name, value in zip(names, state):
            put(self, name, value)

    cls.__getstate__ = __getstate__
    cls.__setstate__ = __setstate__
    return cls
