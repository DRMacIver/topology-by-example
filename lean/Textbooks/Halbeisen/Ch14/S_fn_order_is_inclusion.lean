/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.fn_order_is_inclusion: the order on finite partial functions is inclusion of graphs

The item remarks that, if finite partial functions are regarded as sets of ordered pairs, the
forcing order on `Fn(I, J)` is just inclusion. The Lean statement renders a finite partial function
as its graph, the set of pairs `(i, j)` with `p` defined at `i` with value `j`, and says that the
order `p ≤ q` of `FnPoset I J` holds exactly when these graphs are included in one another. No
degenerate-case hypothesis is needed: the empty function has the empty graph.

The graph construction is used only by this statement, so it is a local definition here and not a
glossary entry.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u v

-- LOCAL DEF
/-- Halbeisen 14.S.fn_order_is_inclusion. The graph of a finite partial function `p : Fn(I, J)`, as
a set of ordered pairs: the pairs `(i, j)` such that `p` is defined at `i` with value `j`. -/
def fnGraph {I : Type u} {J : Type v} (p : FnPoset I J) : Set (I × J) :=
  {x | p.1 x.1 = some x.2}

/-- Halbeisen 14.S.fn_order_is_inclusion. For finite partial functions `p` and `q` regarded as sets
of ordered pairs, `p ≤ q` in the forcing order holds exactly when the graph of `p` is included in the
graph of `q`. -/
theorem fnPoset_le_iff_fnGraph_subset {I : Type u} {J : Type v} (p q : FnPoset I J) :
    p ≤ q ↔ fnGraph p ⊆ fnGraph q := by
  constructor
  · intro h x hx
    -- A pair in the graph of `p` is a point where `p` is defined, so `q` agrees with `p` there.
    have hne : p.1 x.1 ≠ none := by
      rw [show p.1 x.1 = some x.2 from hx]
      exact Option.some_ne_none _
    show q.1 x.1 = some x.2
    rw [← hx]
    exact h x.1 hne
  · intro h i hi
    -- Choose the value `p` takes at `i`; the corresponding pair lies in the graph of `p`.
    obtain ⟨j, hj⟩ := Option.ne_none_iff_exists'.mp hi
    have hmem : (i, j) ∈ fnGraph p := hj
    have hq : (i, j) ∈ fnGraph q := h hmem
    show q.1 i = p.1 i
    rw [hj]
    exact hq

end Halbeisen
