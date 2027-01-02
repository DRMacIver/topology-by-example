/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiProfiles
public import TopologyByExample.Theorems.AlphaPsi
public import TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The first two derivatives of a compactified Ψ-space

For any infinite indexed almost disjoint family the first derivative
consists of the tips and infinity, and the second consists of infinity
alone. In particular the first derivative is as large as the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.PsiPartitions.Data

open PsiSpace Alpha

variable {I : Type} (A : Data I)

/-- The one-point compactification of an indexed Ψ-space. -/
abbrev compactum := OnePoint A.Space

/-- The tip with a given label, viewed in the compactification. -/
def compactTip (i : I) : A.compactum := ↑(A.tip i)

/-- Different labels give distinct tips in the compactification. -/
theorem compactTip_injective : Injective A.compactTip :=
  fun _ _ h ↦ A.injective_tip (coe_injective h)

/-- Separate the three kinds of points. -/
theorem cases_compactum (z : A.compactum) :
    z = ∞ ∨ (∃ i, z = A.compactTip i) ∨ ∃ n, z = ↑(A.pt n) := by
  induction z using OnePoint.rec with
  | infty => exact .inl rfl
  | coe z =>
    rcases A.cases_space z with ⟨n, rfl⟩ | ⟨x, rfl⟩
    · exact .inr (.inr ⟨n, rfl⟩)
    exact .inr (.inl ⟨x, rfl⟩)

variable [Infinite I]

private theorem infty_closure : (∞ : A.compactum) ∈ closure (range A.compactTip) := by
  have hc : Converges ∞ (range A.compactTip) := by
    apply (Psi.converges A.almostDisjoint _).mpr
    intro a _
    have he : Psi.ground (range A.trace) ⁻¹' range A.compactTip = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr ?_
      rintro n ⟨x, hx⟩
      cases coe_injective hx
    rw [he, empty_inter]
    exact finite_empty
  have hi : (range A.compactTip).Infinite := infinite_range_of_injective A.compactTip_injective
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨z, hz, hn⟩ := (hi.sdiff (hc _ (ho.mem_nhds hu))).nonempty
  exact ⟨z, by_contra fun h ↦ hn ⟨hz, h⟩, hz⟩

/-- The first derivative consists of all the tips together with infinity. -/
theorem first_derivative :
    cbDerivedSet (univ : Set A.compactum) = insert ∞ (range A.compactTip) := by
  ext z
  constructor
  · intro hz
    rcases A.cases_compactum z with rfl | ⟨x, rfl⟩ | ⟨n, rfl⟩
    · exact .inl rfl
    · exact .inr (mem_range_self _)
    have ho := isOpenEmbedding_coe.isOpenMap _
      (isOpen_singleton_nat (𝒜 := range A.trace) n)
    rw [image_singleton] at ho
    obtain ⟨_, he, hx⟩ := mem_closure_iff.mp hz.2 _ ho rfl
    exact (hx.2 he).elim
  rintro (rfl | ⟨x, rfl⟩)
  · refine ⟨mem_univ _, closure_mono ?_ A.infty_closure⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨mem_univ _, coe_ne_infty _⟩
  refine ⟨mem_univ _, mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
  have hv := A.isOpen_iff.mp (ho.preimage continuous_coe) x hu
  obtain ⟨n, hn, hn'⟩ := ((A.infinite x).sdiff hv).nonempty
  exact ⟨(↑(A.pt n) : A.compactum), by_contra fun h ↦ hn' ⟨hn, h⟩, mem_univ _, by
    intro h
    cases coe_injective (show (↑(A.pt n) : A.compactum) = A.compactTip x from h)⟩

/-- The first derivative has the same cardinality as the label set. -/
theorem first_cardinality : #(cbDerivedSet (univ : Set A.compactum)) = #I := by
  have hn : (∞ : A.compactum) ∉ range A.compactTip := by
    rintro ⟨x, hx⟩
    exact coe_ne_infty _ hx
  rw [first_derivative, mk_insert hn, mk_range_eq A.compactTip A.compactTip_injective]
  exact add_eq_left (aleph0_le_mk I) (one_le_aleph0.trans (aleph0_le_mk I))

/-- All compacta in the construction have exactly one second derivative point. -/
theorem second_derivative :
    cbDerivedSetIter 2 (univ : Set A.compactum) = {∞} := by
  change cbDerivedSet (cbDerivedSet (univ : Set A.compactum)) = _
  rw [first_derivative]
  ext z
  constructor
  · rintro ⟨(rfl | ⟨x, rfl⟩), hz⟩
    · rfl
    let a : range A.trace := ⟨_, mem_range_self x⟩
    have ho := isOpenEmbedding_coe.isOpenMap _ (isOpen_basic a ∅)
    obtain ⟨_, ⟨p, hp, rfl⟩, (he | ⟨y, he⟩), hn⟩ :=
      mem_closure_iff.mp hz _ ho (mem_image_of_mem _ (mem_basic a _))
    · exact (coe_ne_infty _ he).elim
    obtain rfl : A.tip y = p := coe_injective he
    have hy := inr_mem_basic_iff.mp hp
    exact (hn (congrArg OnePoint.some (congrArg PsiSpace.point hy))).elim
  rintro rfl
  refine ⟨mem_insert _ _, closure_mono ?_ A.infty_closure⟩
  rintro _ ⟨x, rfl⟩
  exact ⟨.inr (mem_range_self x), coe_ne_infty _⟩

end TopologyByExample.PsiPartitions.Data
