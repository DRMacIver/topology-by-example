/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Completely normal $d$-spaces are sober (TBE-OP-10959)

In a completely normal space, two points that are incomparable in the specialisation order have
disjoint open neighbourhoods, so an irreducible set is a chain for the specialisation order. In a
$d$-space a nonempty chain has a specialisation supremum in its closure; for an irreducible closed
set this supremum is a generic point. Hence every completely normal $d$-space is sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10959

variable {X : Type} [TopologicalSpace X]

/-- In a completely normal space, any two points of an irreducible set are comparable in the
specialisation order. -/
theorem specLETotal [CompletelyNormalSpace X] {S : Set X} (hS : IsIrreducible S) {x y : X}
    (hx : x ∈ S) (hy : y ∈ S) : SpecLE x y ∨ SpecLE y x := by
  by_contra h
  push Not at h
  obtain ⟨hxy, hyx⟩ := h
  have h1 : Disjoint (closure ({x} : Set X)) {y} := disjoint_singleton_right.2 hyx
  have h2 : Disjoint ({x} : Set X) (closure {y}) := disjoint_singleton_left.2 hxy
  have hd := completely_normal h1 h2
  rw [nhdsSet_singleton, nhdsSet_singleton] at hd
  obtain ⟨U, hU, V, hV, hUV⟩ := (Filter.disjoint_iff).1 hd
  obtain ⟨U', hU'U, hU'o, hxU'⟩ := mem_nhds_iff.1 hU
  obtain ⟨V', hV'V, hV'o, hyV'⟩ := mem_nhds_iff.1 hV
  obtain ⟨z, -, hzU, hzV⟩ := hS.2 U' V' hU'o hV'o ⟨x, hx, hxU'⟩ ⟨y, hy, hyV'⟩
  exact hUV.ne_of_mem (hU'U hzU) (hV'V hzV) rfl

/-- Every completely normal $d$-space is sober. -/
theorem soberSpaceOfCompletelyNormalDSpace [CompletelyNormalSpace X] (hD : DSpace X) :
    SoberSpace X := by
  have : T0Space X := hD.t0
  refine { sober := ?_ }
  intro S hS hSc
  have hdir : DirectedOn SpecLE S := by
    intro x hx y hy
    rcases specLETotal hS hx hy with h | h
    · exact ⟨y, hy, h, subset_closure rfl⟩
    · exact ⟨x, hx, subset_closure rfl, h⟩
  obtain ⟨s, hlub, hsS⟩ := hD.exists_lub_and_mem_closure S hS.nonempty hdir
  rw [hSc.closure_eq] at hsS
  refine ⟨s, ?_⟩
  rw [isGenericPoint_def]
  apply Subset.antisymm
  · exact (closure_minimal (singleton_subset_iff.2 hsS) hSc)
  · intro d hd
    exact hlub.1 d hd

/-- TBE-OP-10959 has a negative answer: every completely normal $d$-space is sober. -/
theorem not_curated100Frontier10959 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10959 := by
  rintro ⟨X, _, hN, hD, hS⟩
  exact hS (soberSpaceOfCompletelyNormalDSpace hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp10959
