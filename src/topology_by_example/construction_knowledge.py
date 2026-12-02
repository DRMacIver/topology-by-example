"""Isolated Lean-status inputs for finite-state construction search.

The ordinary evaluator intentionally accepts several verification statuses.
Filtering only its output is insufficient for exact-state search: an unretained
lower-status argument fact can still affect propagation or contradiction checks.
This module filters the inputs before any rows or characterisation clauses are
computed. The returned view is for deduction, not publication or content export.
"""
from __future__ import annotations

from copy import deepcopy
from dataclasses import fields, replace

from .content import Content


def lean_only_content(content: Content) -> Content:
    """Deep-copy the recorded inputs and retain only Lean-status deduction facts.

    Independent branches keep their original axiom guards and are filtered
    individually; a surviving branch never becomes an unconditional fact. Family
    parameter conditions remain intact: they are declarative hypotheses with
    checked implications, not status-bearing facts about every family member.

    Constructing a fresh Content from its initialisable fields deliberately omits
    all runtime caches, including rows, induced characterisation clauses and
    derived independence cases. Subsequent edits to either view are isolated.
    This selects recorded verification status; it does not run the Lean kernel.
    """
    recorded = {field.name: getattr(content, field.name)
                for field in fields(Content) if field.init}
    view = Content(**deepcopy(recorded))
    view.theorems = {tid: theorem for tid, theorem in view.theorems.items()
                     if theorem.status == 'lean'}
    for space in view.spaces.values():
        values = {}
        for pid, value in space.values.items():
            if value.value == 'independent':
                cases = tuple(case for case in value.cases if case.status == 'lean')
                if cases:
                    values[pid] = replace(value, cases=cases, status='lean')
            elif value.bool_value is not None and value.status == 'lean':
                values[pid] = value
        space.values = values
        space.conditions = {cid: condition for cid, condition in space.conditions.items()
                            if condition.status == 'lean'}
    for family in view.families.values():
        # FamilyValue represents both property values and established side conditions.
        family.values = {vid: value for vid, value in family.values.items()
                         if value.status == 'lean'}
    return view
