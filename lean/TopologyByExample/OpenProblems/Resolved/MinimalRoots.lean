/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import TopologyByExample.OpenProblems.Resolved.CrookedSeparators
import TopologyByExample.OpenProblems.Resolved.WindingNumbers
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Tactic

/-!
# A hereditarily indecomposable continuum with a map to the circle which is not a square

We construct a closed connected subset `Z` of the annulus in which any two subcontinua which meet
are nested, together with a map `θ` from `Z` to the circle which has no continuous square root,
although its restriction to each proper closed subset has one.

Let `Z'` be a closed set with nested subcontinua which separates the two boundary circles of the
annulus, see `CrookedSeparators`, and let `θ` be the angle. If `θ` had a square root on `Z'`,
it would have a square root on a neighbourhood `{|u| ≤ ε}` of `Z'`, where `u` is negative on one of
the boundary circles and positive on the other. On the double cover of the annulus the square root
gives an odd function `V` without zeros on this neighbourhood, and `u + iV` has no zeros. A
logarithm of this function shows that this is impossible. Now let `Z` be a minimal closed subset of
`Z'` on which `θ` has no square root.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CoversOfHereditarilyIndecomposables

open PlaneExterior

/-- The map to the circle has a continuous square root on the set. -/
@[expose] public def HasRoot {A : Type*} [TopologicalSpace A] (θ : A → Circle) (S : Set A) : Prop :=
  ∃ b : A → Circle, ContinuousOn b S ∧ ∀ z ∈ S, b z ^ 2 = θ z

section General

variable {A : Type*} [TopologicalSpace A] {θ : A → Circle}

private theorem HasRoot.mono {S T : Set A} (h : HasRoot θ T) (hST : S ⊆ T) : HasRoot θ S := by
  obtain ⟨b, hb, h⟩ := h
  exact ⟨b, hb.mono hST, fun z hz ↦ h z (hST hz)⟩

private theorem HasRoot.of_complex {S : Set A} {c : A → ℂ} (hc : ContinuousOn c S)
    (h : ∀ z ∈ S, c z ^ 2 = θ z) : HasRoot θ S := by
  have hn (z) : ∃ w : Circle, z ∈ S → (w : ℂ) = c z := by
    by_cases hz : z ∈ S
    · have h1 := congrArg norm (h z hz)
      rw [norm_pow, Circle.norm_coe] at h1
      exact ⟨⟨c z, mem_sphere_zero_iff_norm.2
        ((pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h1)⟩, fun _ ↦ rfl⟩
    · exact ⟨1, fun h ↦ (hz h).elim⟩
  choose b hb using hn
  refine ⟨b, ?_, fun z hz ↦ Circle.ext ?_⟩
  · exact (IsInducing.subtypeVal : IsInducing fun z : Circle ↦ (z : ℂ)).continuousOn_iff.2
      (hc.congr hb)
  · rw [Circle.coe_pow, hb z hz, h z hz]

private theorem HasRoot.exists_isOpen [NormalSpace A] (hθ : Continuous θ) {S : Set A}
    (hS : IsClosed S) (h : HasRoot θ S) : ∃ G, IsOpen G ∧ S ⊆ G ∧ HasRoot θ G := by
  obtain ⟨b, hb, h⟩ := h
  obtain ⟨B, hB⟩ := ContinuousMap.exists_restrict_eq hS
    (⟨fun z ↦ (b z.val : ℂ), continuous_subtypeVal.comp hb.domRestrict⟩ : C(S, ℂ))
  have hB (z) (hz : z ∈ S) : B z = b z := DFunLike.congr_fun hB ⟨z, hz⟩
  let q (z : A) : ℂ := θ z * (starRingEnd ℂ (B z)) ^ 2
  have hq : Continuous q := by fun_prop
  have hB0 (z) (hz : 0 < (q z).re) : ((‖B z‖ : ℂ)) ^ 2 ≠ 0 := by
    intro h0
    have h1 : B z = 0 := by simpa using h0
    simp only [q, h1, map_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero,
      Complex.zero_re, lt_self_iff_false] at hz
  refine ⟨{z | 0 < (q z).re}, isOpen_lt continuous_const (by fun_prop), fun z hz ↦ ?_, ?_⟩
  · have h1 : q z = 1 := by
      simp only [q, hB z hz, ← h z hz, Circle.coe_pow]
      rw [← mul_pow, Complex.mul_conj, Circle.normSq_coe]
      simp
    change 0 < (q z).re
    rw [h1]
    exact zero_lt_one
  · refine HasRoot.of_complex (c := fun z ↦ B z * q z ^ (((2 : ℕ) : ℂ)⁻¹) / (‖B z‖ : ℂ) ^ 2)
      ?_ fun z hz ↦ ?_
    · refine ContinuousOn.div (ContinuousOn.mul (by fun_prop) ?_) (by fun_prop) hB0
      exact hq.continuousOn.cpow continuousOn_const fun z hz ↦ Or.inl hz
    · have h1 := hB0 z hz
      have h2 : B z * starRingEnd ℂ (B z) = (‖B z‖ : ℂ) ^ 2 := Complex.mul_conj' _
      rw [div_pow, mul_pow, Complex.cpow_nat_inv_pow _ two_ne_zero, div_eq_iff (pow_ne_zero _ h1),
        ← h2]
      ring

private theorem HasRoot.union {S T : Set A} (hS : IsClosed S) (hT : IsClosed T)
    (hST : Disjoint S T) (h : HasRoot θ S) (h' : HasRoot θ T) : HasRoot θ (S ∪ T) := by
  classical
  obtain ⟨b, hb, h⟩ := h
  obtain ⟨b', hb', h'⟩ := h'
  have h1 (z) (hz : z ∈ T) : z ∉ S := fun hz' ↦ disjoint_left.1 hST hz' hz
  refine ⟨S.piecewise b b', ContinuousOn.union_of_isClosed ?_ ?_ hS hT, ?_⟩
  · exact hb.congr fun z hz ↦ piecewise_eq_of_mem _ _ _ hz
  · exact hb'.congr fun z hz ↦ piecewise_eq_of_notMem _ _ _ (h1 z hz)
  · rintro z (hz | hz)
    · rw [piecewise_eq_of_mem _ _ _ hz, h z hz]
    · rw [piecewise_eq_of_notMem _ _ _ (h1 z hz), h' z hz]

/-- There are minimal closed sets on which a map has no square root. -/
private theorem exists_minimal [CompactSpace A] [T2Space A] (hθ : Continuous θ) {Z : Set A}
    (hZ : IsClosed Z) (h : ¬ HasRoot θ Z) : ∃ Z₀ ⊆ Z, IsClosed Z₀ ∧ ¬ HasRoot θ Z₀ ∧
      ∀ S ⊆ Z₀, IsClosed S → S ≠ Z₀ → HasRoot θ S := by
  obtain ⟨Z₀, hZ₀, hm⟩ := zorn_superset_nonempty {S : Set A | IsClosed S ∧ ¬ HasRoot θ S}
    (fun c hc hcc hcn ↦ by
      refine ⟨⋂₀ c, ⟨isClosed_sInter fun S hS ↦ (hc hS).1, fun hr ↦ ?_⟩,
        fun S hS ↦ sInter_subset_of_mem hS⟩
      obtain ⟨G, hG, hcG, hr⟩ := hr.exists_isOpen hθ (isClosed_sInter fun S hS ↦ (hc hS).1)
      have hne : Nonempty c := hcn.to_subtype
      rw [sInter_eq_iInter] at hcG
      obtain ⟨S, hS⟩ : ∃ S : c, S.val ⊆ G := exists_subset_nhds_of_isCompact'
        (V := fun S : c ↦ S.val) (fun S T ↦ (hcc.total S.property T.property).elim
          (fun h ↦ ⟨S, subset_rfl, h⟩) fun h ↦ ⟨T, h, subset_rfl⟩)
        (fun S ↦ (hc S.property).1.isCompact) (fun S ↦ (hc S.property).1) (hG.mem_nhdsSet.2 hcG)
      exact (hc S.property).2 (hr.mono hS)) Z ⟨hZ, h⟩
  refine ⟨Z₀, hZ₀, hm.prop.1, hm.prop.2, fun S hS hSc hne ↦ ?_⟩
  by_contra h1
  exact hne (hS.antisymm (hm.le_of_le ⟨hSc, h1⟩ hS))

end General

/-! ### The annulus -/

private theorem not_hasRoot_annulus {u : C(Circle × unitInterval, ℝ)} {ε : ℝ} (hε : 0 < ε)
    (h0 : ∀ z, u (z, 0) < 0) (h1 : ∀ z, 0 < u (z, 1)) :
    ¬ HasRoot (Prod.fst : Circle × unitInterval → Circle) {x | |u x| ≤ ε} := by
  rintro ⟨b, hb, h⟩
  have hN : IsClosed {x | |u x| ≤ ε} := isClosed_le (by fun_prop) continuous_const
  obtain ⟨B, hB⟩ := ContinuousMap.exists_restrict_eq hN
    (⟨fun z ↦ (b z.val : ℂ), continuous_subtypeVal.comp hb.domRestrict⟩ :
      C({x | |u x| ≤ ε}, ℂ))
  have hB (z) (hz : z ∈ {x | |u x| ≤ ε}) : B z = b z := DFunLike.congr_fun hB ⟨z, hz⟩
  -- the double cover, with universal cover the plane
  let w (x : ℝ) : Circle := Circle.exp (2 * Real.pi * x)
  have hw : Continuous w := by fun_prop
  have hw' (x : ℝ) : w (x + 1 / 2) = -w x := by
    have h2 : 2 * Real.pi * (x + 1 / 2) = 2 * Real.pi * x + Real.pi := by ring
    refine Circle.ext ?_
    simp only [w, h2, Circle.exp_add, Circle.coe_mul, Circle.coe_neg, Circle.coe_exp,
      Complex.exp_pi_mul_I, mul_neg, mul_one]
  let q (p : ℝ × ℝ) : Circle × unitInterval := (w p.1 ^ 2, projIcc 0 1 zero_le_one p.2)
  have hq : Continuous q := by
    have := continuous_projIcc (a := (0 : ℝ)) (b := 1) (h := zero_le_one)
    fun_prop
  have hq' (x t : ℝ) : q (x + 1 / 2, t) = q (x, t) := by simp only [q, hw', neg_sq]
  let V (p : ℝ × ℝ) : ℝ := (B (q p) * (w p.1 : ℂ)⁻¹).re
  have hV : Continuous V := by
    have h2 : Continuous fun p : ℝ × ℝ ↦ (w p.1 : ℂ)⁻¹ :=
      Continuous.inv₀ (by fun_prop) fun p ↦ Circle.coe_ne_zero _
    fun_prop
  have hV' (x t : ℝ) : V (x + 1 / 2, t) = -V (x, t) := by
    simp only [V, hq', hw', Circle.coe_neg, inv_neg, mul_neg, Complex.neg_re]
  let H (p : ℝ × ℝ) : ℂ := ⟨u (q p), V p⟩
  have hH : Continuous H := by
    have h2 : H = fun p ↦ ((u (q p) : ℝ) : ℂ) + (V p : ℂ) * Complex.I := by
      ext1 p
      exact Complex.mk_eq_add_mul_I _ _
    rw [h2]
    fun_prop
  have hH0 (p) : H p ≠ 0 := by
    intro h2
    have h3 : u (q p) = 0 := congrArg Complex.re h2
    have h4 : V p = 0 := congrArg Complex.im h2
    have h5 : q p ∈ {x | |u x| ≤ ε} := by
      change |u (q p)| ≤ ε
      rw [h3, abs_zero]
      exact hε.le
    have h6 : b (q p) ^ 2 = w p.1 ^ 2 := h _ h5
    have h7 : (b (q p) : ℂ) ^ 2 = (w p.1 : ℂ) ^ 2 := by
      exact_mod_cast congrArg (fun z : Circle ↦ (z : ℂ)) h6
    simp only [V, hB _ h5] at h4
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h7 with h8 | h8 <;>
    simp [h8, Circle.coe_ne_zero] at h4
  obtain ⟨L, hL, hLH⟩ := exists_log hH hH0
  have hconj (x t : ℝ) : Complex.exp (starRingEnd ℂ (L (x + 1 / 2, t))) =
      Complex.exp (L (x, t)) := by
    rw [Complex.exp_conj, hLH, hLH]
    refine Complex.ext ?_ ?_
    · simp only [H, Complex.conj_re, hq']
    · simp only [H, Complex.conj_im, hV', neg_neg]
  -- the sum of the arguments at opposite points is constant
  have hsum (x t : ℝ) : (L (x, t)).im + (L (x + 1 / 2, t)).im =
      (L (0, 0)).im + (L (0 + 1 / 2, 0)).im := by
    have h2 := log_unique (A := ℝ × ℝ) isPreconnected_univ
      (L := fun p ↦ starRingEnd ℂ (L (p.1 + 1 / 2, p.2))) (M := L)
      (Continuous.continuousOn (by fun_prop)) hL.continuousOn (fun p _ ↦ hconj p.1 p.2)
      (mem_univ (x, t)) (mem_univ (0, 0))
    have h3 := congrArg Complex.im h2
    simp only [Complex.sub_im, Complex.conj_im] at h3
    linarith
  set c := (L (0, 0)).im + (L (0 + 1 / 2, 0)).im
  have hmid (t : ℝ) : ∃ x, (L (x, t)).im = c / 2 := by
    have h2 := hsum 0 t
    have h3 : ContinuousOn (fun x : ℝ ↦ (L (x, t)).im) (uIcc 0 (0 + 1 / 2)) :=
      Continuous.continuousOn (by fun_prop)
    obtain ⟨x, -, hx⟩ := intermediate_value_uIcc h3 (show c / 2 ∈ _ from by
      rw [mem_uIcc]
      rcases le_total (L (0, t)).im (c / 2) with h4 | h4
      · exact Or.inl ⟨h4, by linarith⟩
      · exact Or.inr ⟨by linarith, h4⟩)
    exact ⟨x, hx⟩
  have hre (x t : ℝ) : u (q (x, t)) = Real.exp (L (x, t)).re * Real.cos (L (x, t)).im := by
    rw [← Complex.exp_re, hLH]
  obtain ⟨x, hx⟩ := hmid 0
  obtain ⟨y, hy⟩ := hmid 1
  have h2 := h0 (w x ^ 2)
  have h3 := h1 (w y ^ 2)
  have h4 : u (w x ^ 2, 0) = Real.exp (L (x, 0)).re * Real.cos (c / 2) := by
    rw [← hx, ← hre]
    simp only [q, projIcc_left]
    rfl
  have h5 : u (w y ^ 2, 1) = Real.exp (L (y, 1)).re * Real.cos (c / 2) := by
    rw [← hy, ← hre]
    simp only [q, projIcc_right]
    rfl
  rw [h4] at h2
  rw [h5] at h3
  have h6 := (mul_pos_iff_of_pos_left (Real.exp_pos _)).1 h3
  exact h2.not_gt (mul_pos (Real.exp_pos _) h6)

/-- There is a metrizable continuum in which any two subcontinua which meet are nested, with a map
to the circle which has no square root, although it has one on every proper closed subset. -/
public theorem exists_minimal_continuum : ∃ (Z : Set (Circle × unitInterval)) (θ : C(Z, Circle)),
    IsClosed Z ∧ ConnectedSpace Z ∧ ¬ HasRoot θ univ ∧
    (∀ S : Set Z, IsClosed S → S ≠ univ → HasRoot θ S) ∧
    ∀ K L : Set Z, IsCompact K → IsCompact L → IsPreconnected K → IsPreconnected L →
      (K ∩ L).Nonempty → K ⊆ L ∨ L ⊆ K := by
  obtain ⟨Z, hZ, hn, hu⟩ := exists_nested_separator (A := Circle × unitInterval)
    (E := {x | x.2 = 0}) (F := {x | x.2 = 1}) (isClosed_eq (by fun_prop) continuous_const)
    (isClosed_eq (by fun_prop) continuous_const) (disjoint_left.2 fun x hx hx' ↦
      zero_ne_one ((show x.2 = 0 from hx).symm.trans hx'))
  have hr : ¬ HasRoot (Prod.fst : Circle × unitInterval → Circle) Z := by
    intro hr
    obtain ⟨G, hG, hZG, hr⟩ := hr.exists_isOpen continuous_fst hZ
    obtain ⟨u, ε, hε, h0, h1, h2⟩ := hu G hG hZG
    exact not_hasRoot_annulus hε (fun z ↦ h0 _ rfl) (fun z ↦ h1 _ rfl) (hr.mono h2)
  obtain ⟨Z₀, hZ₀, hc, hr₀, hm⟩ := exists_minimal continuous_fst hZ hr
  have him {S : Set Z₀} (hS : IsClosed S) (hne : S ≠ univ) :
      HasRoot (Prod.fst : Circle × unitInterval → Circle) (Subtype.val '' S) := by
    refine hm _ (Subtype.coe_image_subset _ _) (hc.isClosedMap_subtypeVal _ hS) fun h ↦ hne ?_
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨z', hz', h'⟩ : z.val ∈ Subtype.val '' S := by
      rw [h]
      exact z.property
    exact Subtype.ext h' ▸ hz'
  refine ⟨Z₀, ⟨fun z ↦ z.val.1, by fun_prop⟩, hc, ?_, ?_, fun S hS hne ↦ ?_, ?_⟩
  · have hne : Nonempty Z₀ := by
      by_contra h
      refine hr₀ ⟨fun _ ↦ 1, continuousOn_const, fun z hz ↦ (h ⟨⟨z, hz⟩⟩).elim⟩
    refine { toPreconnectedSpace := preconnectedSpace_iff_clopen.2 fun P hP ↦ ?_,
             toNonempty := hne }
    by_contra! H
    have h1 := him hP.1 H.2
    have h2 := him hP.compl.1 (compl_ne_univ.2 H.1)
    refine hr₀ ((h1.union (hc.isClosedMap_subtypeVal _ hP.1)
      (hc.isClosedMap_subtypeVal _ hP.compl.1) ?_ h2).mono fun z hz ↦ ?_)
    · exact (disjoint_image_iff Subtype.val_injective).2 disjoint_compl_right
    · rw [← image_union, union_compl_self]
      exact ⟨⟨z, hz⟩, mem_univ _, rfl⟩
  · rintro ⟨b, hb, h⟩
    refine hr₀ ?_
    classical
    refine ⟨fun z ↦ if hz : z ∈ Z₀ then b ⟨z, hz⟩ else 1, ?_, fun z hz ↦ ?_⟩
    · refine continuousOn_iff_continuous_domRestrict.2 ?_
      convert! continuousOn_univ.1 hb using 1
      ext1 z
      exact dite_eq_left z.property
    · simp only [dite_eq_left hz]
      exact h ⟨z, hz⟩ (mem_univ _)
  · obtain ⟨b, hb, h⟩ := him hS hne
    exact ⟨fun z ↦ b z.val, hb.comp continuous_subtypeVal.continuousOn (mapsTo_image _ _),
      fun z hz ↦ h _ (mem_image_of_mem _ hz)⟩
  · intro K L hK hL hKc hLc ⟨c, hcK, hcL⟩
    have hs (S : Set Z₀) : Subtype.val '' S ⊆ Z :=
      (Subtype.coe_image_subset _ _).trans hZ₀
    have h := hn _ _ (hs K) (hs L) (hK.image continuous_subtypeVal)
      (hL.image continuous_subtypeVal) (hKc.image _ continuous_subtypeVal.continuousOn)
      (hLc.image _ continuous_subtypeVal.continuousOn)
      ⟨c.val, mem_image_of_mem _ hcK, mem_image_of_mem _ hcL⟩
    exact h.imp (image_subset_image_iff Subtype.val_injective).1
      (image_subset_image_iff Subtype.val_injective).1

end TopologyByExample.OpenProblems.Resolved.CoversOfHereditarilyIndecomposables
