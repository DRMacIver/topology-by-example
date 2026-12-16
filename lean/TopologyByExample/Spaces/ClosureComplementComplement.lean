/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.ClosureComplementSubsets
public import TopologyByExample.Theorems.SparseTwin004

/-!
# `TopologyByExample.Spaces.ClosureComplementComplement`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.RealRaySums
section _Consolidated_001

/-!
# Open rays in the closure–complement example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.RealRaySums
open SeparatedRealSubsets ClosureComplementSubsets

/-- Translate an upper open ray to the positive real numbers. -/
def upperPositive (a : ℝ) : Ioi a ≃ₜ Ioi (0 : ℝ) where
  toFun x := ⟨x.val - a, sub_pos.mpr x.property⟩
  invFun y := ⟨y.val + a, by have h : 0 < y.val := y.property; change a < y.val + a; linarith⟩
  left_inv x := Subtype.ext (by simp)
  right_inv y := Subtype.ext (by simp)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Reflect a lower open ray to the positive real numbers. -/
def lowerPositive (a : ℝ) : Iio a ≃ₜ Ioi (0 : ℝ) where
  toFun x := ⟨a - x.val, sub_pos.mpr x.property⟩
  invFun y := ⟨a - y.val, by have h : 0 < y.val := y.property; change a - y.val < a; linarith⟩
  left_inv x := Subtype.ext (by ring)
  right_inv y := Subtype.ext (by ring)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Every upper open ray is a real line. -/
def upperReal (a : ℝ) : Ioi a ≃ₜ ℝ :=
  (upperPositive a).trans Real.expOrderIso.toHomeomorph.symm

/-- Every lower open ray is a real line. -/
def lowerReal (a : ℝ) : Iio a ≃ₜ ℝ :=
  (lowerPositive a).trans Real.expOrderIso.toHomeomorph.symm

/-- The complement of the two closed intervals consists of three open intervals or rays. -/
theorem complement_twoClosed : (Icc (2 : ℝ) 4 ∪ Icc 5 6)ᶜ =
    (Iio 2 ∪ Ioo 4 5) ∪ Ioi 6 := by
  ext x
  simp only [mem_compl_iff, mem_union, mem_Icc, mem_Iio, mem_Ioo, mem_Ioi, not_or]
  constructor
  · rintro ⟨h24, h56⟩
    by_cases h2 : x < 2
    · exact Or.inl (Or.inl h2)
    · have h4 : 4 < x := lt_of_not_ge (fun h ↦ h24 ⟨le_of_not_gt h2, h⟩)
      by_cases h5 : x < 5
      · exact Or.inl (Or.inr ⟨h4, h5⟩)
      · exact Or.inr (lt_of_not_ge (fun h ↦ h56 ⟨le_of_not_gt h5, h⟩))
  · rintro ((h | ⟨h4, h5⟩) | h)
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith
    · constructor <;> rintro ⟨ha, hb⟩ <;> linarith

/-- The complement of the three closed intervals has four open components. -/
theorem complement_threeClosed : ((Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ Icc 7 8)ᶜ =
    (Iio 2 ∪ Ioo 4 5) ∪ (Ioo 6 7 ∪ Ioi 8) := by
  rw [compl_union, complement_twoClosed]
  ext x
  simp only [mem_inter_iff, mem_compl_iff, mem_union, mem_Icc, mem_Iio, mem_Ioo, mem_Ioi]
  constructor
  · rintro ⟨(h | h6), h78⟩
    · exact Or.inl h
    · by_cases h7 : x < 7
      · exact Or.inr (Or.inl ⟨h6, h7⟩)
      · exact Or.inr (Or.inr (lt_of_not_ge (fun h ↦ h78 ⟨le_of_not_gt h7, h⟩)))
  · rintro (h | (h | h))
    · refine ⟨Or.inl h, ?_⟩
      rcases h with h | ⟨_, h⟩ <;> rintro ⟨ha, hb⟩ <;> linarith
    · exact ⟨Or.inr h.1, fun hx ↦ (not_lt_of_ge hx.1) h.2⟩
    · exact ⟨Or.inr (by linarith), fun hx ↦ (not_lt_of_ge hx.2) h⟩

/-- The left ray and next bounded interval form two real lines. -/
def firstPair : (Iio (2 : ℝ) ∪ Ioo 4 5 : Set ℝ) ≃ₜ ℝ ⊕ ℝ :=
  (cutHomeomorph (Iio 2) (Ioo 4 5) 3
    (by intro x hx; change x < 3; have h : x < 2 := hx; linarith)
    (by intro x hx; change 3 < x; linarith [hx.1])).trans
    ((lowerReal 2).sumCongr (intervalReal 4 5 (by norm_num)))

/-- The next bounded interval and the right ray form two real lines. -/
def lastPair : (Ioo (6 : ℝ) 7 ∪ Ioi 8 : Set ℝ) ≃ₜ ℝ ⊕ ℝ :=
  (cutHomeomorph (Ioo 6 7) (Ioi 8) (15 / 2)
    (by intro x hx; change x < (15 : ℝ) / 2; linarith [hx.2])
    (by intro x hx; change (15 : ℝ) / 2 < x; have h : 8 < x := hx; linarith)).trans
    ((intervalReal 6 7 (by norm_num)).sumCongr (upperReal 8))

/-- Complementing the closed interior gives the same three-real-line type. -/
def complementClosureInteriorHomeomorph : ↥((closure (interior original))ᶜ) ≃ₜ (ℝ ⊕ ℝ) ⊕ ℝ :=
  (Homeomorph.setCongr (congrArg compl closure_interior_original |>.trans
    complement_twoClosed)).trans
    ((cutHomeomorph (Iio 2 ∪ Ioo 4 5) (Ioi 6) (11 / 2)
      (by
        rintro x (hx | hx)
        · change x < (11 : ℝ) / 2; have h : x < 2 := hx; linarith
        · change x < (11 : ℝ) / 2; linarith [hx.2])
      (by intro x hx; change (11 : ℝ) / 2 < x; have h : 6 < x := hx; linarith)).trans
      (firstPair.sumCongr (upperReal 6)))

/-- Complementing the closed interior of the closure gives four real lines. -/
def complementClosureInteriorClosureHomeomorph : ↥((closure (interior (closure original)))ᶜ) ≃ₜ
    (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ) :=
  (Homeomorph.setCongr (congrArg compl closure_interior_closure_original |>.trans
    complement_threeClosed)).trans
    ((cutHomeomorph (Iio 2 ∪ Ioo 4 5) (Ioo 6 7 ∪ Ioi 8) (11 / 2)
      (by
        rintro x (hx | hx)
        · change x < (11 : ℝ) / 2; have h : x < 2 := hx; linarith
        · change x < (11 : ℝ) / 2; linarith [hx.2])
      (by
        rintro x (hx | hx)
        · change (11 : ℝ) / 2 < x; linarith [hx.1]
        · change (11 : ℝ) / 2 < x; have h : 8 < x := hx; linarith)).trans
      (firstPair.sumCongr lastPair))

end TopologyByExample.RealRaySums

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ComplementClosureIntervals
section _Consolidated_002

/-!
# Open intervals complementary to the fourteen-set closure

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter
namespace TopologyByExample.ComplementClosureIntervals
open ClosureComplementSubsets ReciprocalSubsets

/-- Consecutive reciprocal points bound one component of the open complement. -/
def gap (n : ℕ) : Set ℝ := Ioo (reciprocal (n + 1)) (reciprocal n)

/-- Reciprocal points decrease strictly. -/
theorem reciprocal_strictAnti : StrictAnti reciprocal := by
  intro m n h
  unfold reciprocal
  apply one_div_lt_one_div_of_lt (by positivity)
  exact_mod_cast Nat.add_lt_add_right h 1

/-- A positive point below one, not on the reciprocal sequence, lies in a gap. -/
theorem exists_gap {x : ℝ} (hx : 0 < x) (h1 : x ≤ 1) (hn : x ∉ reciprocalSet) :
    ∃ n, x ∈ gap n := by
  have ht : Tendsto reciprocal atTop (𝓝 (0 : ℝ)) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have he : ∃ n, reciprocal n < x := ((tendsto_order.mp ht).2 x hx).exists
  let k := Nat.find he
  have hk : reciprocal k < x := Nat.find_spec he
  have hk0 : k ≠ 0 := by
    intro h
    simp [h, reciprocal, not_lt_of_ge h1] at hk
  obtain ⟨n, hnEq⟩ := Nat.exists_eq_succ_of_ne_zero hk0
  refine ⟨n, ?_, lt_of_le_of_ne ?_ ?_⟩
  · simpa only [hnEq, Nat.succ_eq_add_one] using hk
  · exact le_of_not_gt (Nat.find_min he (by change n < k; rw [hnEq]; omega))
  · intro h
    exact hn ⟨n, h.symm⟩

/-- The six components outside the reciprocal gaps. -/
def outer : Fin 6 → Set ℝ
  | 0 => Iio 0
  | 1 => Ioo 1 2
  | 2 => Ioo 4 (9 / 2)
  | 3 => Ioo (9 / 2) 5
  | 4 => Ioo 6 7
  | 5 => Ioi 8

/-- The entire countable family of complementary components. -/
def component : ℕ ⊕ Fin 6 → Set ℝ := Sum.elim gap outer

/-- Every component is open in the real line. -/
theorem isOpen_component (i : ℕ ⊕ Fin 6) : IsOpen (component i) := by
  cases i with
  | inl n => exact isOpen_Ioo
  | inr i => fin_cases i <;> simp [component, outer, isOpen_Ioo, isOpen_Iio, isOpen_Ioi]

/-- The reciprocal gaps lie strictly between zero and one. -/
theorem gap_subset (n : ℕ) : gap n ⊆ Ioo (0 : ℝ) 1 := by
  intro x hx
  exact ⟨(by have hp : 0 < reciprocal (n + 1) := by unfold reciprocal; positivity
             exact hp.trans hx.1), hx.2.trans_le (reciprocal_le_one n)⟩

/-- Distinct reciprocal gaps do not meet. -/
theorem disjoint_gap {m n : ℕ} (h : m ≠ n) : Disjoint (gap m) (gap n) := by
  wlog hmn : m < n generalizing m n
  · exact (this h.symm (lt_of_le_of_ne (le_of_not_gt hmn) h.symm)).symm
  apply Set.disjoint_left.mpr
  intro x hm hn
  have hh := reciprocal_strictAnti.antitone (Nat.succ_le_of_lt hmn)
  exact (not_lt_of_ge hh) (hm.1.trans hn.2)

/-- The harmonic sequence lies between zero and one. -/
theorem harmonic_bounds {x : ℝ} (hx : x ∈ FortSpaces.harmonicSet) : 0 ≤ x ∧ x ≤ 1 := by
  rcases hx with hx | ⟨n, rfl⟩
  · have hx' : x = 0 := hx
    subst x
    norm_num
  · exact ⟨by positivity, reciprocal_le_one n⟩

/-- No reciprocal point belongs to a gap. -/
theorem gap_avoids_harmonic {n : ℕ} {x : ℝ} (hx : x ∈ gap n) :
    x ∉ FortSpaces.harmonicSet := by
  rintro (h0 | ⟨k, rfl⟩)
  · have h0' : x = 0 := h0
    have hp := (gap_subset n hx).1
    rw [h0'] at hp
    exact lt_irrefl _ hp
  · have h1 := reciprocal_strictAnti.lt_iff_gt.mp hx.1
    have h2 := reciprocal_strictAnti.lt_iff_gt.mp hx.2
    omega

/-- Each reciprocal gap avoids the entire closed set. -/
theorem gap_subset_complement (n : ℕ) : gap n ⊆ (closure original)ᶜ := by
  intro x hx hc
  rw [closure_original] at hc
  have hb := gap_subset n hx
  rcases hc with ((hh | hp) | h78) | (h24 | h56)
  · exact gap_avoids_harmonic hx hh
  · have hp' : x = 9 / 2 := hp
    linarith [hb.2]
  · linarith [hb.2, h78.1]
  · linarith [hb.2, h24.1]
  · linarith [hb.2, h56.1]

/-- Each of the six outer components avoids the entire closed set. -/
theorem outer_subset_complement (i : Fin 6) : outer i ⊆ (closure original)ᶜ := by
  intro x hx hc
  rw [closure_original] at hc
  rcases hc with ((hh | hp) | h78) | (h24 | h56)
  · have hb := harmonic_bounds hh
    fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hx <;>
      grind
  · have hp' : x = 9 / 2 := hp
    subst x
    fin_cases i <;> norm_num [outer] at hx
  · fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hx <;>
      grind
  · fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hx <;>
      grind
  · fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hx <;>
      grind

/-- The countable family covers exactly the complement of the closure. -/
theorem union_components : (⋃ i, component i) = (closure original)ᶜ := by
  apply subset_antisymm
  · rintro x ⟨s, ⟨i, rfl⟩, hx⟩
    cases i with
    | inl n => exact gap_subset_complement n hx
    | inr i => exact outer_subset_complement i hx
  · intro x hx
    have hn : x ∉ FortSpaces.harmonicSet := fun h ↦ hx (by
      rw [closure_original]; exact Or.inl (Or.inl (Or.inl h)))
    by_cases h0 : x < 0
    · exact mem_iUnion.mpr ⟨Sum.inr 0, h0⟩
    by_cases h1 : x ≤ 1
    · have hp : 0 < x := lt_of_le_of_ne (le_of_not_gt h0)
        (fun he ↦ hn (Or.inl he.symm))
      have hr : x ∉ reciprocalSet := fun h ↦ hn (Or.inr h)
      obtain ⟨n, hg⟩ := exists_gap hp h1 hr
      exact mem_iUnion.mpr ⟨Sum.inl n, hg⟩
    · have h24 : x ∉ Icc (2 : ℝ) 4 := fun h ↦ hx (by
        rw [closure_original]; exact Or.inr (Or.inl h))
      have h56 : x ∉ Icc (5 : ℝ) 6 := fun h ↦ hx (by
        rw [closure_original]; exact Or.inr (Or.inr h))
      have h78 : x ∉ Icc (7 : ℝ) 8 := fun h ↦ hx (by
        rw [closure_original]; exact Or.inl (Or.inr h))
      have h45 : x ≠ 9 / 2 := fun h ↦ hx (by
        rw [closure_original]; exact Or.inl (Or.inl (Or.inr h)))
      have he : x ∈ outer 1 ∨ x ∈ outer 2 ∨ x ∈ outer 3 ∨
          x ∈ outer 4 ∨ x ∈ outer 5 := by
        simp only [outer, mem_Ioo, mem_Ioi, mem_Icc] at *
        grind
      rcases he with h | h | h | h | h
      · exact mem_iUnion.mpr ⟨Sum.inr 1, h⟩
      · exact mem_iUnion.mpr ⟨Sum.inr 2, h⟩
      · exact mem_iUnion.mpr ⟨Sum.inr 3, h⟩
      · exact mem_iUnion.mpr ⟨Sum.inr 4, h⟩
      · exact mem_iUnion.mpr ⟨Sum.inr 5, h⟩

/-- Distinct outer intervals do not meet. -/
theorem disjoint_outer {i j : Fin 6} (h : i ≠ j) : Disjoint (outer i) (outer j) := by
  apply Set.disjoint_left.mpr
  intro x hx hy
  fin_cases i <;> fin_cases j <;>
    simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at * <;> grind

/-- A reciprocal gap does not meet an outer interval. -/
theorem disjoint_gap_outer (n : ℕ) (i : Fin 6) : Disjoint (gap n) (outer i) := by
  apply Set.disjoint_left.mpr
  intro x hx hy
  have hb := gap_subset n hx
  fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hy <;> grind

/-- The open components are pairwise disjoint. -/
theorem pairwise_components : Pairwise (fun i j ↦ Disjoint (component i) (component j)) := by
  intro i j h
  cases i with
  | inl n =>
    cases j with
    | inl m => exact disjoint_gap (fun hn ↦ h (congrArg Sum.inl hn))
    | inr j => exact disjoint_gap_outer n j
  | inr i =>
    cases j with
    | inl n => exact (disjoint_gap_outer n i).symm
    | inr j => exact disjoint_outer (fun hi ↦ h (congrArg Sum.inr hi))

/-- Each outer component is homeomorphic to the real line. -/
def outerHomeomorph : (i : Fin 6) → outer i ≃ₜ ℝ
  | 0 => RealRaySums.lowerReal 0
  | 1 => SeparatedRealSubsets.intervalReal 1 2 (by norm_num)
  | 2 => SeparatedRealSubsets.intervalReal 4 (9 / 2) (by norm_num)
  | 3 => SeparatedRealSubsets.intervalReal (9 / 2) 5 (by norm_num)
  | 4 => SeparatedRealSubsets.intervalReal 6 7 (by norm_num)
  | 5 => RealRaySums.upperReal 8

/-- Each component is homeomorphic to the real line. -/
def componentHomeomorph (i : ℕ ⊕ Fin 6) : component i ≃ₜ ℝ := by
  cases i with
  | inl n => exact SeparatedRealSubsets.intervalReal _ _ (reciprocal_strictAnti (by omega))
  | inr i => exact outerHomeomorph i

/-- The open complement is the topological sum of its explicit components. -/
def complementSigma : ↥((closure original)ᶜ) ≃ₜ Σ i, component i :=
  (Homeomorph.setCongr union_components.symm).trans (Homeomorph.Set.iUnion
    (fun i ↦ ⟨component i, (isOpen_component i).mem_nhdsSet.mpr (subset_refl _),
      fun _ h ↦ pairwise_components h.symm⟩))

/-- Componentwise interval homeomorphisms identify the sum with copies of the real line. -/
def sigmaLines : (Σ i, component i) ≃ₜ (Σ _ : ℕ ⊕ Fin 6, ℝ) :=
  (IsHomeomorph.sigmaMap Function.bijective_id
    (fun i ↦ (componentHomeomorph i).isHomeomorph)).homeomorph _

/-- A sum of copies of the real line over a discrete index is its product with that index. -/
def sigmaProduct {I : Type*} [TopologicalSpace I] [DiscreteTopology I] :
    (Σ _ : I, ℝ) ≃ₜ I × ℝ :=
  (Equiv.sigmaEquivProd I ℝ).toHomeomorphOfContinuousOpen
    (continuous_sigma (fun _ ↦ continuous_const.prodMk continuous_id))
    (isOpenMap_sigma.mpr (fun i s hs ↦ by
      change IsOpen ((fun x : ℝ ↦ (i, x)) '' s)
      have he : (fun x : ℝ ↦ (i, x)) '' s = {i} ×ˢ s := by
        ext ⟨j, x⟩
        simp only [mem_image, Prod.mk.injEq, mem_prod, mem_singleton_iff]
        aesop
      rw [he]
      exact (isOpen_discrete _).prod hs))

/-- The exact complement of the closure is a countable sum of real lines. -/
def complementHomeomorph : ↥((closure original)ᶜ) ≃ₜ ℝ × ℕ := by
  let e : (ℕ ⊕ Fin 6) ≃ ℕ := Classical.choice nonempty_equiv_of_countable
  exact complementSigma.trans (sigmaLines.trans (sigmaProduct.trans
    (((Homeomorph.ofDiscrete e).prodCongr (Homeomorph.refl ℝ)).trans
      (Homeomorph.prodComm _ _))))

end TopologyByExample.ComplementClosureIntervals

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ClosureComplementComplement
section _Consolidated_003

/-!
# Failure of local connectedness in the complementary fourteen-set example

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter TopologicalSpace
namespace TopologyByExample.ClosureComplementSubsets
open ReciprocalSubsets ComplementClosureIntervals

/-- Zero belongs to the complement of the original subset. -/
def zeroComplement : ComplementSpace :=
  ⟨0, fun h ↦ lt_irrefl _ (positive_of_mem_original h)⟩

/-- The complementary set is nonempty. -/
theorem nonempty_complement : Nonempty ComplementSpace := ⟨zeroComplement⟩

/-- A positive midpoint in each reciprocal gap, regarded as a point of the complement. -/
def gapMidpoint (n : ℕ) : ComplementSpace :=
  ⟨(reciprocal (n + 1) + reciprocal n) / 2, by
    have hlt := reciprocal_strictAnti (Nat.lt_succ_self n)
    have hg : (reciprocal (n + 1) + reciprocal n) / 2 ∈ gap n := by
      constructor <;> linarith
    exact fun h ↦ gap_subset_complement n hg (subset_closure h)⟩

/-- The positive complementary points converge to zero. -/
theorem tendsto_gapMidpoint : Tendsto gapMidpoint atTop (𝓝 zeroComplement) := by
  apply tendsto_subtype_rng.mpr
  have ht : Tendsto reciprocal atTop (𝓝 (0 : ℝ)) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  simpa only [gapMidpoint, zeroComplement, Function.comp_def, zero_add, zero_div] using
    ((ht.comp (tendsto_add_atTop_nat 1)).add ht).div_const 2

/-- No positive point is in the connected component of zero in the complement. -/
theorem component_zero_nonpos {x : ComplementSpace} (hx : x ∈ connectedComponent zeroComplement) :
    x.val ≤ 0 := by
  by_contra hn
  have hp : 0 < x.val := lt_of_not_ge hn
  have ht : Tendsto reciprocal atTop (𝓝 (0 : ℝ)) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨n, hlt⟩ := ((tendsto_order.mp ht).2 x.val hp).exists
  have hc : IsPreconnected (Subtype.val '' connectedComponent zeroComplement : Set ℝ) :=
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
  have hz : (0 : ℝ) ∈ Subtype.val '' connectedComponent zeroComplement :=
    ⟨zeroComplement, mem_connectedComponent, rfl⟩
  have hx' : x.val ∈ Subtype.val '' connectedComponent zeroComplement := ⟨x, hx, rfl⟩
  have hpos : 0 < reciprocal n := by unfold reciprocal; positivity
  obtain ⟨y, _, hy⟩ := hc.ordConnected.out hz hx' ⟨hpos.le, hlt.le⟩
  apply y.property
  rw [hy]
  exact Or.inl (Or.inl (Or.inl ⟨n, rfl⟩))

/-- The connected component of zero is not open, so the complement is not locally connected. -/
theorem not_locallyConnected_complement : ¬LocallyConnectedSpace ComplementSpace := by
  intro h
  have he : ∀ᶠ n in atTop, gapMidpoint n ∈ connectedComponent zeroComplement :=
    tendsto_gapMidpoint.eventually (isOpen_connectedComponent.mem_nhds mem_connectedComponent)
  obtain ⟨n, hn⟩ := he.exists
  have hle := component_zero_nonpos hn
  change (reciprocal (n + 1) + reciprocal n) / 2 ≤ 0 at hle
  have hpos : 0 < (reciprocal (n + 1) + reciprocal n) / 2 := by
    unfold reciprocal
    positivity
  exact (not_lt_of_ge hle) hpos

end TopologyByExample.ClosureComplementSubsets

end
end _Consolidated_003
