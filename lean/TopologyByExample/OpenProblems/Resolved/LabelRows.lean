/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LabelMaps
public import TopologyByExample.OpenProblems.Resolved.RowTools

/-!
# Rows of linear maps between spaces of labelled points

For a linear homeomorphism between the function spaces of two spaces of labelled points, the entries
of the matrix and of its inverse which connect two points with different labels do not contribute to
the diagonal of the products, apart from an initial segment of the labels. So these matrices can be
divided into matrices which are indexed by the positions, one for each label.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

open Classical in
/-- The entry of a matrix at two arbitrary points, which is zero outside of the domain. -/
noncomputable def mat {S S' : Set Pts} (a : S → S' →₀ ℝ) (w w' : Pts) : ℝ :=
  if h : w ∈ S ∧ w' ∈ S' then a ⟨w, h.1⟩ ⟨w', h.2⟩ else 0

variable {S S' : Set Pts} {a : S → S' →₀ ℝ}

theorem mat_eq (a : S → S' →₀ ℝ) (w : S) (w' : S') : mat a w w' = a w w' :=
  dite_eq_left ⟨w.property, w'.property⟩

theorem mem_of_mat_ne_zero {w w' : Pts} (h : mat a w w' ≠ 0) : w ∈ S ∧ w' ∈ S' := by
  by_contra h1
  exact h (dite_eq_right h1)

/-- The graph of a function which describes a part of the supports of the rows. -/
private def part (a : S → S' →₀ ℝ) (j : ℕ) (s : ℕ × List ℕ) (j' : ℕ) (s' : ℕ × List ℕ)
    (U : Set Pts) : Set (ℝ × ℝ) :=
  {p | ∃ i i', p = (lab i, lab i') ∧ cls i = s ∧ cls i' = s' ∧ pt j' i' ∈ U ∧
    mat a (pt j i) (pt j' i') ≠ 0 ∧ ∀ w ∈ U, mat a (pt j i) w ≠ 0 → w = pt j' i'}

private theorem part_isGraph (ha : IsRows a) (j : ℕ) (s : ℕ × List ℕ) (j' : ℕ) (s' : ℕ × List ℕ)
    {U : Set Pts} (hU : IsOpen U) : IsGraph (part a j s j' s' U) := by
  rintro _ ⟨i, i', rfl, hi, hi', hiU, hne, -⟩ V hV
  let N : Set Pts := {w | w ∈ U ∧ ∀ i'', w = pt j' i'' → cls i'' = cls i' → lab i'' ∈ V}
  have hN : N ∈ 𝓝 (pt j' i') := inter_mem (hU.mem_nhds hiU) (eventually_lab hV)
  obtain ⟨h1, h2⟩ := mem_of_mat_ne_zero hne
  have h3 : a ⟨_, h1⟩ ⟨_, h2⟩ ≠ 0 := by rwa [← mat_eq]
  have h4 := ha.eventually_meets h3 (continuous_subtypeVal.continuousAt hN)
  rw [nhds_subtype_eq_comap, eventually_comap] at h4
  have h5 : Tendsto (fun i₂ ↦ pt j i₂) (comap lab (𝓝 (lab i)) ⊓ 𝓟 {i₂ | cls i₂ = cls i})
      (𝓝 (pt j i)) :=
    tendsto_of_lab (mem_inf_of_right (mem_principal_self _)) (tendsto_comap.mono_left inf_le_left) j
  have h6 := h5.eventually h4
  rw [eventually_inf_principal, eventually_comap] at h6
  filter_upwards [h6] with x hx y hy
  obtain ⟨i₂, i₂', hxy, hc, hc', -, hne', huniq⟩ := hy
  obtain ⟨rfl, rfl⟩ := Prod.mk_inj.1 hxy
  obtain ⟨x', ⟨hxU, hxV⟩, hx0⟩ :=
    hx i₂ rfl (hc.trans hi.symm) ⟨_, (mem_of_mat_ne_zero hne').1⟩ rfl
  have h7 : (x' : Pts) = pt j' i₂' := huniq _ hxU (by
    rwa [← mat_eq] at hx0)
  exact hxV _ h7 (hc'.trans hi'.symm)

instance : SecondCountableTopology Pts := emb_isInducing.secondCountableTopology

/-- Apart from an initial segment of the labels, a row has no entries with later labels. -/
theorem exists_generic (ha : IsRows a) : ∃ g : Idx, ∀ j j' i i', i < i' →
    mat a (pt j i) (pt j' i') ≠ 0 → i' ≤ g := by
  classical
  let B := TopologicalSpace.countableBasis Pts
  have hBc : Countable B := (TopologicalSpace.countable_countableBasis Pts).to_subtype
  have hB := TopologicalSpace.isBasis_countableBasis Pts
  have h1 (q : (ℕ × ℕ × List ℕ) × (ℕ × ℕ × List ℕ) × B) : ∃ g : Idx, ∀ i i', i < i' →
      (lab i, lab i') ∈ part a q.1.1 q.1.2 q.2.1.1 q.2.1.2 q.2.2 → i' ≤ g :=
    lab_rigid (part_isGraph ha _ _ _ _ (hB.isOpen q.2.2.property))
  choose f hf using h1
  obtain ⟨g, hg⟩ := exists_bound f
  refine ⟨g, fun j j' i i' hlt hne ↦ ?_⟩
  obtain ⟨h2, h3⟩ := mem_of_mat_ne_zero hne
  let s : Finset Pts := ((a ⟨_, h2⟩).support.image Subtype.val).erase (pt j' i')
  obtain ⟨U, hU, hmem, hsub⟩ := hB.exists_subset_of_mem_open
    (show pt j' i' ∈ (↑s)ᶜ by simp [s]) s.finite_toSet.isClosed.isOpen_compl
  refine (hf ((j, cls i), (j', cls i'), ⟨U, hU⟩) i i' hlt ⟨i, i', rfl, rfl, rfl, hmem, hne,
    fun w hw hw0 ↦ ?_⟩).trans (hg _)
  by_contra h
  obtain ⟨-, h4⟩ := mem_of_mat_ne_zero hw0
  refine hsub hw ?_
  simp only [s, Finset.coe_erase, Finset.coe_image, Set.mem_sdiff, mem_image, mem_singleton_iff]
  exact ⟨⟨⟨w, h4⟩, Finsupp.mem_support_iff.2 (by rwa [← mat_eq]), rfl⟩, h⟩

/-- The row of the point `infty` has entries at finitely many labels only. -/
theorem exists_generic_infty (a : S → S' →₀ ℝ) :
    ∃ g : Idx, ∀ j i, mat a infty (pt j i) ≠ 0 → i ≤ g := by
  classical
  by_cases h : infty ∈ S
  · let f : (a ⟨_, h⟩).support → Idx := fun w ↦ match w.val.val with
      | none => Classical.arbitrary _
      | some (_, i) => i
    obtain ⟨g, hg⟩ := exists_bound f
    refine ⟨g, fun j i hne ↦ ?_⟩
    obtain ⟨-, h1⟩ := mem_of_mat_ne_zero hne
    exact hg ⟨⟨_, h1⟩, Finsupp.mem_support_iff.2 (by rwa [← mat_eq])⟩
  · exact ⟨Classical.arbitrary _, fun j i hne ↦ (h (mem_of_mat_ne_zero hne).1).elim⟩

/-- The matrices of a linear homeomorphism and of its inverse are inverse to each other at almost
every label. -/
theorem exists_diagonal {c : S' → S →₀ ℝ} (ha : IsRows a) (hc : IsRows c)
    (h : ∀ x, ∑ y ∈ (c x).support, c x y * a y x = 1) :
    ∃ g : Idx, ∀ i, g < i → ∀ j, ∀ E : Finset ℕ,
      (∀ k ∉ E, mat c (pt j i) (pt k i) = 0) → pt j i ∈ S' →
        ∑ k ∈ E, mat c (pt j i) (pt k i) * mat a (pt k i) (pt j i) = 1 := by
  classical
  obtain ⟨g₁, h₁⟩ := exists_generic ha
  obtain ⟨g₂, h₂⟩ := exists_generic hc
  obtain ⟨g₃, h₃⟩ := exists_generic_infty a
  refine ⟨max g₁ (max g₂ g₃), fun i hi j E hE hj ↦ ?_⟩
  simp only [max_lt_iff] at hi
  rw [← h ⟨_, hj⟩]
  have h4 (w : Pts) (hw : mat c (pt j i) w * mat a w (pt j i) ≠ 0) : ∃ k, w = pt k i := by
    have h5 := left_ne_zero_of_mul hw
    have h6 := right_ne_zero_of_mul hw
    rcases w.cases with rfl | ⟨k, i', rfl⟩
    · exact absurd (h₃ _ _ h6) (not_le.2 hi.2.2)
    · rcases lt_trichotomy i i' with h7 | h7 | h7
      · exact absurd (h7.le.trans (h₂ _ _ _ _ h7 h5)) (not_le.2 hi.2.1)
      · exact ⟨k, by rw [h7]⟩
      · exact absurd (h₁ _ _ _ _ h7 h6) (not_le.2 hi.1)
  have h5 : ∑ y ∈ (c ⟨_, hj⟩).support, c ⟨_, hj⟩ y * a y ⟨_, hj⟩ =
      ∑ w ∈ (c ⟨_, hj⟩).support.image Subtype.val, mat c (pt j i) w * mat a w (pt j i) := by
    rw [Finset.sum_image Subtype.val_injective.injOn]
    exact Finset.sum_congr rfl fun y _ ↦ by
      rw [← mat_eq, ← mat_eq]
  have h6 : ∑ k ∈ E, mat c (pt j i) (pt k i) * mat a (pt k i) (pt j i) =
      ∑ w ∈ E.image fun k ↦ pt k i, mat c (pt j i) w * mat a w (pt j i) :=
    (Finset.sum_image (f := fun w ↦ mat c (pt j i) w * mat a w (pt j i))
      fun k _ k' _ hk ↦ (pt_inj.1 hk).1).symm
  rw [h5, h6]
  refine Finset.sum_congr_of_eq_on_inter ?_ ?_ fun _ _ _ ↦ rfl
  · intro w hw hw'
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hw
    by_contra h7
    obtain ⟨h8, h9⟩ := mem_of_mat_ne_zero (left_ne_zero_of_mul h7)
    exact hw' (Finset.mem_image.2 ⟨⟨_, h9⟩, Finsupp.mem_support_iff.2 (by
      rw [← mat_eq]
      exact left_ne_zero_of_mul h7), rfl⟩)
  · intro w hw hw'
    by_contra h7
    obtain ⟨k, rfl⟩ := h4 w h7
    refine hw' (Finset.mem_image.2 ⟨k, ?_, rfl⟩)
    by_contra h8
    exact left_ne_zero_of_mul h7 (hE k h8)

end TopologyByExample.OpenProblems.Resolved.MutualClosed
