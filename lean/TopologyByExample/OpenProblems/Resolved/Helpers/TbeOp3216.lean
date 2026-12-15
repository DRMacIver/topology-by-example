/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3216/Weight.lean
section _Consolidated_001

/-!
# Weight of cubes and embeddings of Tychonoff spaces into cubes

Facts about the catalogue's weight `topWeight` (the least cardinality of a basis):

* the infimum defining `topWeight Z` is attained (`exists_isTopologicalBasis_mk_eq_topWeight`),
  and every basis bounds it (`topWeight_le_of_isTopologicalBasis`);
* the real line has countable weight (`topWeight_real_le`);
* for an infinite cardinal `κ` and `#A ≤ κ`, the cube `[0,1]^A` has weight at most `κ`: the finite
  intersections of cylinders over a countable basis of `[0,1]` form a basis
  (`topWeight_pi_unitInterval_le`; the argument follows the cylinder basis used for the torus
  `𝕋^{ω₁}` in `Solutions/TbeOp2831/ProductWeight.lean`);
* a Tychonoff space of weight at most `κ` (with `κ` infinite) embeds into a cube `[0,1]^I` with
  `#I ≤ κ`, indexed by pairs of basic open sets (`exists_isEmbedding_pi_unitInterval`).

These are standard facts of general topology (the last is the classical Tychonoff embedding
theorem in its weight form); the proofs are the agents' own, not claimed as new. They serve the
proof, following M. Krupski (arXiv:2211.13266, read), that `l`-equivalence preserves
`κ`-pseudocompactness.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace Filter Topology TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

/-- The infimum defining the weight is attained by some basis. -/
theorem exists_isTopologicalBasis_mk_eq_topWeight (Z : Type) [TopologicalSpace Z] :
    ∃ B : Set (Set Z), IsTopologicalBasis B ∧ #B = topWeight Z :=
  csInf_mem (s := {μ : Cardinal.{0} | ∃ B : Set (Set Z), IsTopologicalBasis B ∧ #B = μ})
    ⟨_, _, isTopologicalBasis_opens, rfl⟩

/-- The weight is at most the cardinality of any basis. -/
theorem topWeight_le_of_isTopologicalBasis {Z : Type} [TopologicalSpace Z] {B : Set (Set Z)}
    (hB : IsTopologicalBasis B) : topWeight Z ≤ #B :=
  csInf_le' ⟨B, hB, rfl⟩

/-- The weight of a second-countable space is at most `ℵ₀`. -/
theorem topWeight_le_aleph0 (Z : Type) [TopologicalSpace Z] [SecondCountableTopology Z] :
    topWeight Z ≤ ℵ₀ :=
  (topWeight_le_of_isTopologicalBasis (isBasis_countableBasis Z)).trans
    (Cardinal.mk_le_aleph0_iff.2 (countable_countableBasis Z).to_subtype)

/-- The real line has countable weight. -/
theorem topWeight_real_le : topWeight ℝ ≤ ℵ₀ :=
  topWeight_le_aleph0 ℝ

/-- The finite intersections of cylinders over basic open subsets of `[0,1]`. -/
def cubeCylinder (A : Type) (l : List (A × countableBasis unitInterval)) :
    Set (A → unitInterval) :=
  ⋂ p ∈ l, (fun x : A → unitInterval => x p.1) ⁻¹' (p.2 : Set unitInterval)

/-- The finite cylinder intersections form a basis of the cube. -/
theorem isTopologicalBasis_range_cubeCylinder (A : Type) :
    IsTopologicalBasis (range (cubeCylinder A)) := by
  classical
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨l, rfl⟩
    refine (l.finite_toSet).isOpen_biInter fun p _ => ?_
    exact (isOpen_of_mem_countableBasis p.2.property).preimage (continuous_apply p.1)
  · intro x U hxU hU
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxS, hSU⟩ :=
      (isTopologicalBasis_pi fun _ : A =>
        isBasis_countableBasis unitInterval).exists_subset_of_mem_open hxU hU
    let t : List (A × countableBasis unitInterval) :=
      (F.attach.image fun i =>
        (i.val, (⟨V i.val, hV i.val i.property⟩ : countableBasis unitInterval))).toList
    refine ⟨cubeCylinder A t, ⟨t, rfl⟩, ?_, ?_⟩
    · simp only [cubeCylinder, mem_iInter₂, mem_preimage]
      intro p hp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_toList.1 hp)
      exact hxS i.val i.property
    · intro y hy
      apply hSU
      intro i hi
      simp only [cubeCylinder, mem_iInter₂, mem_preimage] at hy
      exact hy (i, ⟨V i, hV i hi⟩)
        (Finset.mem_toList.2 (Finset.mem_image.2 ⟨⟨i, hi⟩, Finset.mem_attach _ _, rfl⟩))

/-- For infinite `κ` and `#A ≤ κ`, the cube `[0,1]^A` has weight at most `κ`. -/
theorem topWeight_pi_unitInterval_le {A : Type} {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hA : #A ≤ κ) : topWeight (A → unitInterval) ≤ κ := by
  refine (topWeight_le_of_isTopologicalBasis (isTopologicalBasis_range_cubeCylinder A)).trans ?_
  have hcb : #(countableBasis unitInterval) ≤ κ :=
    (Cardinal.mk_le_aleph0_iff.2 (countable_countableBasis unitInterval).to_subtype).trans hκ
  calc #(range (cubeCylinder A)) ≤ #(List (A × countableBasis unitInterval)) :=
        Cardinal.mk_range_le
    _ ≤ max ℵ₀ #(A × countableBasis unitInterval) := Cardinal.mk_list_le_max _
    _ ≤ κ := by
      refine max_le hκ ?_
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      exact (mul_le_mul' hA hcb).trans (Cardinal.mul_eq_self hκ).le

section Embedding

variable {Z : Type} [TopologicalSpace Z]

/-- A pair `(U, V)` of sets is *separated* if some continuous map to `[0,1]` is `0` on `U` and `1`
off `V`. -/
def SeparatedPair (U V : Set Z) : Prop :=
  ∃ f : Z → unitInterval, Continuous f ∧ EqOn f 0 U ∧ EqOn f 1 Vᶜ

/-- A chosen separating map for a separated pair, and `0` otherwise. -/
noncomputable def sepMap (U V : Set Z) : Z → unitInterval := by
  classical
  exact if h : SeparatedPair U V then Classical.choose h else fun _ => 0

/-- The chosen separating maps are continuous. -/
theorem continuous_sepMap (U V : Set Z) : Continuous (sepMap U V) := by
  unfold sepMap
  split_ifs with h
  · exact (Classical.choose_spec h).1
  · exact continuous_const

/-- For a separated pair, the chosen map separates it. -/
theorem sepMap_spec {U V : Set Z} (h : SeparatedPair U V) :
    EqOn (sepMap U V) 0 U ∧ EqOn (sepMap U V) 1 Vᶜ := by
  unfold sepMap
  simp only [h, dite_true]
  exact (Classical.choose_spec h).2

/-- In a completely regular space with a basis `B`, every open neighbourhood `W` of a point `z`
contains a set `{w | sepMap U V w < 1}` containing `z`, for some basic `U, V`. -/
theorem exists_sepMap_lt_one [CompletelyRegularSpace Z] {B : Set (Set Z)}
    (hB : IsTopologicalBasis B) {z : Z} {W : Set Z} (hW : IsOpen W) (hz : z ∈ W) :
    ∃ U ∈ B, ∃ V ∈ B, ((sepMap U V z : ℝ) < 1) ∧
      ∀ w, (sepMap U V w : ℝ) < 1 → w ∈ W := by
  obtain ⟨V, hVB, hzV, hVW⟩ := hB.exists_subset_of_mem_open hz hW
  obtain ⟨g, hg, hgz, hg1⟩ := CompletelyRegularSpace.completely_regular z Vᶜ
    (hB.isOpen hVB).isClosed_compl (fun h => h hzV)
  have hO : IsOpen {y : Z | (g y : ℝ) < 1 / 2} :=
    isOpen_lt (continuous_subtypeVal.comp hg) continuous_const
  have hzO : z ∈ {y : Z | (g y : ℝ) < 1 / 2} := by
    simp only [mem_ofPred_eq, hgz, Set.Icc.coe_zero]
    norm_num
  obtain ⟨U, hUB, hzU, hUO⟩ := hB.exists_subset_of_mem_open hzO hO
  have hsep : SeparatedPair U V := by
    refine ⟨fun y => projIcc (0 : ℝ) 1 zero_le_one (2 * (g y : ℝ) - 1),
      continuous_projIcc.comp ((continuous_const.mul (continuous_subtypeVal.comp hg)).sub
        continuous_const), ?_, ?_⟩
    · intro y hy
      have : (g y : ℝ) < 1 / 2 := hUO hy
      change projIcc (0 : ℝ) 1 zero_le_one (2 * (g y : ℝ) - 1) = 0
      rw [projIcc_of_le_left _ (by linarith)]
      rfl
    · intro y hy
      have : g y = 1 := hg1 hy
      change projIcc (0 : ℝ) 1 zero_le_one (2 * (g y : ℝ) - 1) = 1
      rw [this, projIcc_of_right_le _ (by norm_num)]
      rfl
  obtain ⟨h0, h1⟩ := sepMap_spec hsep
  refine ⟨U, hUB, V, hVB, ?_, fun w hw => hVW ?_⟩
  · rw [h0 hzU]
    simp
  · by_contra hwV
    rw [h1 hwV] at hw
    simp at hw

/-- A Tychonoff space of weight at most an infinite cardinal `κ` embeds into a cube `[0,1]^I`
with `#I ≤ κ`. -/
theorem exists_isEmbedding_pi_unitInterval [T35Space Z] {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hZ : topWeight Z ≤ κ) :
    ∃ (I : Type) (e : Z → (I → unitInterval)), #I ≤ κ ∧ IsEmbedding e := by
  obtain ⟨B, hB, hBw⟩ := exists_isTopologicalBasis_mk_eq_topWeight Z
  refine ⟨B × B, fun z i => sepMap i.1.val i.2.val z, ?_, ?_⟩
  · rw [Cardinal.mk_prod, Cardinal.lift_id, hBw]
    exact (mul_le_mul' hZ hZ).trans (Cardinal.mul_eq_self hκ).le
  have hc : Continuous fun z (i : B × B) => sepMap i.1.val i.2.val z :=
    continuous_pi fun i => continuous_sepMap _ _
  have key : ∀ z W, IsOpen W → z ∈ W → ∃ i : B × B, (sepMap i.1.val i.2.val z : ℝ) < 1 ∧
      ∀ w, (sepMap i.1.val i.2.val w : ℝ) < 1 → w ∈ W := by
    intro z W hW hz
    obtain ⟨U, hU, V, hV, h1, h2⟩ := exists_sepMap_lt_one hB hW hz
    exact ⟨(⟨U, hU⟩, ⟨V, hV⟩), h1, h2⟩
  refine ⟨isInducing_iff_nhds.2 fun z => le_antisymm (hc.tendsto z).le_comap ?_, ?_⟩
  · intro W hW
    obtain ⟨W', hW'W, hW', hzW'⟩ := mem_nhds_iff.1 hW
    obtain ⟨i, h1, h2⟩ := key z W' hW' hzW'
    refine mem_comap.2 ⟨{y : B × B → unitInterval | (y i : ℝ) < 1}, ?_, fun w hw => hW'W
      (h2 w hw)⟩
    exact (isOpen_lt (continuous_subtypeVal.comp (continuous_apply i)) continuous_const).mem_nhds
      h1
  · intro z z' hzz'
    by_contra hne
    obtain ⟨i, h1, h2⟩ := key z {z'}ᶜ isOpen_compl_singleton hne
    have : (sepMap i.1.val i.2.val z' : ℝ) < 1 := by
      have := congr_fun hzz' i
      simp only at this
      rw [← this]
      exact h1
    exact h2 z' this rfl

end Embedding

end TopologyByExample.OpenProblems.Solutions.TbeOp3216

end
end _Consolidated_001
