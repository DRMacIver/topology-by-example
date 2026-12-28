/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointOrthogonal
public import Mathlib.Topology.GDelta.Basic

/-!
# The nowhere dense ideal of a countable crowded space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.IdealPoint

variable {X : Type} [TopologicalSpace X] [T1Space X] [∀ x : X, NeBot (𝓝[≠] x)]

/-- A finite trace in some neighbourhood of each point precludes density
in any open set. -/
theorem nowhere_of_locally_finite {A : Set X}
    (h : ∀ x ∈ A, ∃ U ∈ 𝓝 x, (U ∩ A).Finite) : IsNowhereDense A := by
  apply isNowhereDense_iff_forall_notMem_nhds.mpr
  intro x hx ha
  obtain ⟨U, hu, hf⟩ := h x hx
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  apply infinite_of_mem_nhds x (inter_mem (ho.mem_nhds hx) ha)
  apply hf.subset
  exact ho.inter_closure.trans
    (closure_minimal (inter_subset_inter_left A hv) hf.isClosed)

variable [Countable X]

/-- The ideal of nowhere dense subsets in the original topology. -/
def nowhere (X : Type) [TopologicalSpace X] [T1Space X] [∀ x : X, NeBot (𝓝[≠] x)]
    [Countable X] : System X where
  Small := IsNowhereDense
  empty := isNowhereDense_empty
  single x := isClosed_singleton.isNowhereDense_iff.mpr (interior_singleton x)
  mono h hs := hs.mono h
  union h g := h.union g
  countable _ := to_countable _

theorem nowhere_proper [Nonempty X] : ¬(nowhere X).Small univ := by
  intro h
  simpa [IsNowhereDense] using (show IsNowhereDense (univ : Set X) from h)

omit [Countable X] in
/-- An open set on which a subset is dense meets it infinitely often. -/
theorem infinite_trace {A V : Set X} (ho : IsOpen V) (hne : V.Nonempty)
    (hs : V ⊆ closure A) : (V ∩ A).Infinite := by
  obtain ⟨x, hx⟩ := hne
  intro hf
  apply infinite_of_mem_nhds x (ho.mem_nhds hx)
  exact hf.subset fun y hy ↦ hf.isClosed.closure_subset (ho.inter_closure ⟨hy, hs hy⟩)

end TopologyByExample.IdealPoint
