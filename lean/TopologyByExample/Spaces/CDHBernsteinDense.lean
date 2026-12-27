/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinPosition
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Bases

/-!
# Initial disjoint countable dense sets

Baire category gives a dense complement to every countable set in a
crowded Baire space. Second countability then gives a countable dense
subset of this complement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V] [PerfectSpace V] [T1Space V] [BaireSpace V]

/-- The complement of every countable set is dense. -/
theorem dense_compl {D : Set V} (hD : D.Countable) : Dense Dᶜ := by
  have h := dense_biInter_of_isOpen (f := fun x : V ↦ {x}ᶜ)
    (fun _ _ ↦ isOpen_compl_singleton) hD (fun x _ ↦ dense_compl_singleton x)
  apply h.mono
  intro x hx he
  have hn : x ∉ ({x} : Set V) := mem_iInter₂.mp hx x he
  exact hn rfl

/-- Two disjoint countable dense sets with no prescribed symmetries. -/
theorem initial [SecondCountableTopology V] : ∃ p : Position V, p.Small := by
  obtain ⟨X, hc, hd⟩ := exists_countable_dense V
  obtain ⟨Y, hcY, hY, he⟩ := exists_countable_dense_subset Xᶜ
  have hdY : Dense Y := by
    intro x
    simpa only [closure_closure] using closure_mono he (dense_compl hc x)
  exact ⟨⟨X, Y, ∅, hd, hdY, disjoint_left.mpr (fun _ hx hy ↦ hY hy hx),
    fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩, hc, hcY, countable_empty⟩

end TopologyByExample.CDHBernstein
