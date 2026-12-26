/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.NNReal.Lemmas
import Mathlib.Tactic

/-!
# Continua in which the proper subcontinua through a point are arcs of a line

Let `φ` be a map of the real line to a continuum such that the proper subcontinua containing `φ 0`
are the images of the intervals `[-l z, r z]`, where `z` runs over the closed quadrant, and these
images converge to the whole space as `z` tends to infinity. Then the space of subcontinua
containing `φ 0` is the one-point compactification of the quadrant, that is, a disc.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter
open scoped NNReal

namespace TopologyByExample.OpenProblems.Resolved.PointedArcs

/-- The closed quadrant. -/
public abbrev Quad : Type := ℝ≥0 × ℝ≥0

/-- A compact set of reals that is mapped injectively onto a connected set is an interval. -/
public theorem eq_image_Icc {X : Type*} [TopologicalSpace X] [T2Space X] {φ : ℝ → X}
    (hφ : Continuous φ) {S : Set ℝ} (hS : IsCompact S) (hinj : InjOn φ S)
    (hc : IsPreconnected (φ '' S)) (h0 : 0 ∈ S) :
    ∃ l r : ℝ, 0 ≤ l ∧ 0 ≤ r ∧ -l ∈ S ∧ r ∈ S ∧ φ '' S = φ '' Icc (-l) r := by
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS
  let j : S → X := fun s ↦ φ s.val
  have hj : IsClosedEmbedding j := Continuous.isClosedEmbedding (hφ.comp continuous_subtypeVal)
    fun a b h ↦ Subtype.ext (hinj a.property b.property h)
  have h1 : IsPreconnected (univ : Set S) := by
    rw [← hj.isInducing.isPreconnected_image]
    convert! hc
    ext x
    constructor
    · rintro ⟨s, -, rfl⟩; exact ⟨s.val, s.property, rfl⟩
    · rintro ⟨s, hs, rfl⟩; exact ⟨⟨s, hs⟩, mem_univ _, rfl⟩
  have h2 : IsConnected S := by
    refine ⟨⟨0, h0⟩, ?_⟩
    have := h1.image _ (continuous_subtypeVal (p := (· ∈ S))).continuousOn
    rwa [image_univ, Subtype.range_coe] at this
  have h3 := eq_Icc_of_connected_compact h2 hS
  refine ⟨-sInf S, sSup S, ?_, ?_, ?_, ?_, ?_⟩
  · linarith [csInf_le hS.bddBelow h0]
  · exact le_csSup hS.bddAbove h0
  · rw [neg_neg]; exact hS.sInf_mem ⟨0, h0⟩
  · exact hS.sSup_mem ⟨0, h0⟩
  · rw [neg_neg, ← h3]

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ConnectedSpace X]

private instance : T2Space (SubcontinuumHyperspace X) := by
  have key (K L : SubcontinuumHyperspace X) (h : ¬ K.val.val ⊆ L.val.val) :
      ∃ u v : Set (SubcontinuumHyperspace X), IsOpen u ∧ IsOpen v ∧ K ∈ u ∧ L ∈ v ∧
        Disjoint u v := by
    obtain ⟨x, hx, hx'⟩ := not_subset.1 h
    obtain ⟨U, V, hU, hV, hxU, hLV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact
      (isCompact_singleton (x := x)) L.val.property.1.isCompact (disjoint_singleton_left.2 hx')
    refine ⟨{F | (F.val.val ∩ U).Nonempty}, {F | F.val.val ⊆ V}, ?_, ?_, ⟨x, hx, hxU rfl⟩, hLV, ?_⟩
    · exact IsOpen.preimage continuous_subtypeVal (t := {F : VietorisHyperspace X |
        (F.val ∩ U).Nonempty}) (.basic _ (Or.inr ⟨U, hU, rfl⟩))
    · exact IsOpen.preimage continuous_subtypeVal (t := {F : VietorisHyperspace X |
        F.val ⊆ V}) (.basic _ (Or.inl ⟨V, hV, rfl⟩))
    · refine disjoint_left.2 ?_
      rintro F ⟨y, hy, hyU⟩ hF
      exact disjoint_left.1 hUV hyU (hF hy)
  refine ⟨fun K L hKL ↦ ?_⟩
  by_cases h : K.val.val ⊆ L.val.val
  · have h' : ¬ L.val.val ⊆ K.val.val := fun h' ↦
      hKL (Subtype.ext (Subtype.ext (h.antisymm h')))
    obtain ⟨u, v, h1, h2, h3, h4, h5⟩ := key L K h'
    exact ⟨v, u, h2, h1, h4, h3, h5.symm⟩
  · exact key K L h

/-- The space of subcontinua through `φ 0` is the one-point compactification of the quadrant. -/
public theorem nonempty_homeomorph {φ : ℝ → X} (hφ : Continuous φ) {l r : Quad → ℝ}
    (hl : Continuous l) (hr : Continuous r) (hl0 : ∀ z, 0 ≤ l z) (hr0 : ∀ z, 0 ≤ r z)
    (hinj : ∀ z w, φ '' Icc (-l z) (r z) = φ '' Icc (-l w) (r w) → z = w)
    (hproper : ∀ z, φ '' Icc (-l z) (r z) ≠ univ)
    (hsurj : ∀ K : Set X, IsCompact K → IsConnected K → φ 0 ∈ K → K ≠ univ →
      ∃ z, φ '' Icc (-l z) (r z) = K)
    (hlim : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ N : ℝ≥0, ∀ z : Quad, N ≤ z.1 ∨ N ≤ z.2 →
      (φ '' Icc (-l z) (r z) ∩ U).Nonempty) :
    Nonempty (OnePoint Quad ≃ₜ {A : SubcontinuumHyperspace X // φ 0 ∈ A.val.val}) := by
  have hle (z) : -l z ≤ r z := by linarith [hl0 z, hr0 z]
  let arc (z : Quad) : {A : SubcontinuumHyperspace X // φ 0 ∈ A.val.val} :=
    ⟨⟨⟨φ '' Icc (-l z) (r z), (isCompact_Icc.image hφ).isClosed, (nonempty_Icc.2 (hle z)).image φ⟩,
      (isConnected_Icc (hle z)).image φ hφ.continuousOn⟩,
      0, ⟨by linarith [hl0 z], hr0 z⟩, rfl⟩
  let top : {A : SubcontinuumHyperspace X // φ 0 ∈ A.val.val} :=
    ⟨⟨⟨univ, isClosed_univ, univ_nonempty⟩, isConnected_univ⟩, mem_univ _⟩
  let F : OnePoint Quad → {A : SubcontinuumHyperspace X // φ 0 ∈ A.val.val} :=
    fun z ↦ z.elim top arc
  have hF : Function.Bijective F := by
    constructor
    · intro z w h
      have h' : (F z).val.val.val = (F w).val.val.val := by rw [h]
      induction z using OnePoint.rec with
      | infty =>
        induction w using OnePoint.rec with
        | infty => rfl
        | coe w => exact absurd h'.symm (hproper w)
      | coe z =>
        induction w using OnePoint.rec with
        | infty => exact absurd h' (hproper z)
        | coe w => exact congrArg _ (hinj z w h')
    · intro K
      by_cases hK : K.val.val.val = univ
      · exact ⟨OnePoint.infty, Subtype.ext (Subtype.ext (Subtype.ext hK.symm))⟩
      · obtain ⟨z, hz⟩ := hsurj _ K.val.val.property.1.isCompact K.val.property K.property hK
        exact ⟨(z : OnePoint Quad), Subtype.ext (Subtype.ext (Subtype.ext hz))⟩
  let g (p : Quad × unitInterval) : X := φ (-l p.1 + p.2 * (l p.1 + r p.1))
  have hg : Continuous g := hφ.comp (by fun_prop)
  have hgarc (z : Quad) (x : X) : x ∈ φ '' Icc (-l z) (r z) ↔ ∃ t, g (z, t) = x := by
    constructor
    · rintro ⟨s, hs, rfl⟩
      have h1 : 0 ≤ l z + r z := by linarith [hle z]
      rcases h1.eq_or_lt with h2 | h2
      · refine ⟨0, congrArg φ ?_⟩
        change -l z + 0 * (l z + r z) = s
        linarith [hs.1, hs.2]
      · refine ⟨⟨(s + l z) / (l z + r z), div_nonneg (by linarith [hs.1]) h1,
          (div_le_one h2).2 (by linarith [hs.2])⟩, congrArg φ ?_⟩
        change -l z + (s + l z) / (l z + r z) * (l z + r z) = s
        rw [div_mul_cancel₀ _ h2.ne']; ring
    · rintro ⟨t, rfl⟩
      have h1 : 0 ≤ l z + r z := by linarith [hle z]
      have h2 := mul_nonneg t.property.1 h1
      have h3 := mul_le_mul_of_nonneg_right t.property.2 h1
      exact ⟨_, ⟨by simp only; linarith, by simp only; linarith⟩, rfl⟩
  have hmeet (U : Set X) (hU : IsOpen U) :
      IsOpen {z : Quad | (φ '' Icc (-l z) (r z) ∩ U).Nonempty} := by
    have : {z : Quad | (φ '' Icc (-l z) (r z) ∩ U).Nonempty} =
        ⋃ t : unitInterval, (fun z ↦ g (z, t)) ⁻¹' U := by
      ext z
      rw [mem_iUnion]
      constructor
      · rintro ⟨x, hx, hxU⟩
        obtain ⟨t, rfl⟩ := (hgarc z x).1 hx
        exact ⟨t, hxU⟩
      · rintro ⟨t, ht⟩
        exact ⟨_, (hgarc z _).2 ⟨t, rfl⟩, ht⟩
    rw [this]
    exact isOpen_iUnion fun t ↦ hU.preimage (hg.comp (by fun_prop))
  have hsub (U : Set X) (hU : IsOpen U) : IsOpen {z : Quad | φ '' Icc (-l z) (r z) ⊆ U} := by
    have : {z : Quad | φ '' Icc (-l z) (r z) ⊆ U} = (Prod.fst '' (g ⁻¹' Uᶜ))ᶜ := by
      ext z
      rw [mem_compl_iff]
      constructor
      · rintro h ⟨⟨z', t⟩, ht, rfl⟩
        exact ht (h ((hgarc z' _).2 ⟨t, rfl⟩))
      · intro h x hx
        obtain ⟨t, rfl⟩ := (hgarc z x).1 hx
        by_contra hxU
        exact h ⟨(z, t), hxU, rfl⟩
    rw [this]
    exact (isClosedMap_fst_of_compactSpace _ (hU.isClosed_compl.preimage hg)).isOpen_compl
  have hcont : Continuous F := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_generateFrom_iff.2 ?_) _) _
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · by_cases h : U = univ
      · convert! isOpen_univ
        exact eq_univ_of_forall fun z ↦ h ▸ subset_univ _
      · rw [OnePoint.isOpen_iff_of_notMem]
        · exact hsub U hU
        · intro h'
          exact h (univ_subset_iff.1 h')
    · rcases U.eq_empty_or_nonempty with rfl | hne
      · convert! isOpen_empty
        refine eq_empty_of_forall_notMem fun z hz ↦ ?_
        obtain ⟨x, -, hx⟩ := hz
        exact hx
      · rw [OnePoint.isOpen_iff_of_mem]
        · refine ⟨(hmeet U hU).isClosed_compl, ?_⟩
          obtain ⟨N, hN⟩ := hlim U hU hne
          refine (isCompact_Icc (a := ((0, 0) : Quad)) (b := (N, N))).of_isClosed_subset
            (hmeet U hU).isClosed_compl fun z hz ↦ ⟨⟨zero_le, zero_le⟩, ?_⟩
          by_contra h
          have h1 : N ≤ z.1 ∨ N ≤ z.2 := by
            by_contra! h2
            exact h ⟨h2.1.le, h2.2.le⟩
          exact hz (hN z h1)
        · exact ⟨hne.some, mem_univ _, hne.some_mem⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective F hF) hcont⟩

end TopologyByExample.OpenProblems.Resolved.PointedArcs
