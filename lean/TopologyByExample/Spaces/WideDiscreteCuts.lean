/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Coding countable initial segments by two natural-number columns

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

namespace Cuts

open DiscreteNaturalsPower

/-- One injection on each closed initial segment. -/
def code (i : OmegaOne) : OmegaOne → ℕ :=
  (countable_iff_exists_injOn.mp (OmegaOne.countable_Iic i)).choose

theorem code_inj (i : OmegaOne) : InjOn (code i) (Iic i) :=
  (countable_iff_exists_injOn.mp (OmegaOne.countable_Iic i)).choose_spec

/-- The first block records an injection on the initial segment of a row.
On its tail the second block distinguishes the possible indices. -/
def row (a : OmegaOne) (p : OmegaOne × Bool) : ℕ :=
  if p.1 < a then if p.2 then 0 else code a p.1 + 1
  else if p.2 then code p.1 a else 0

theorem inj : Injective row := by
  intro a b h
  have aux (i j : OmegaOne) (e : row i = row j) : j ≤ i := by
    by_contra! lt
    have hh := congrFun e (i, false)
    simp [row, lt] at hh
  exact le_antisymm (aux b a h.symm) (aux a b h)

/-- Every possible limit has a zero among its initial-segment columns. -/
theorem zero {x : OmegaOne × Bool → ℕ} (hx : x ∈ closure (range row)) :
    ∃ i, x (i, false) = 0 := by
  by_contra! h
  apply not_countable (α := OmegaOne)
  suffices Injective (fun i ↦ x (i, false)) from this.countable
  intro i j he
  let F : Finset (OmegaOne × Bool) := {(i, false), (j, false)}
  obtain ⟨_, hc, a, rfl⟩ := mem_closure_iff.mp hx _ (isOpen_cylinder x F) (mem_cylinder x F)
  have hi := mem_cylinder_iff.mp hc (i, false) (by simp [F])
  have hj := mem_cylinder_iff.mp hc (j, false) (by simp [F])
  have l (k : OmegaOne) (hk : row a (k, false) = x (k, false)) : k < a := by
    by_contra hn
    exact h k (by simpa [row, hn] using hk.symm)
  apply code_inj a (l i hi).le (l j hj).le
  simpa [row, l i hi, l j hj] using hi.trans (he.trans hj.symm)

end Cuts

end TopologyByExample.WideDiscrete
