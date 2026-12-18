/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerRecognitionDimension
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PeanoRecognitionFundamental
public import TopologyByExample.Theorems.SparseTwin007

/-!
# Symmetry, dispersion and fundamental group of the Menger curve

Central inversion gives a fixed-point-free homeomorphism, the Cantor family
of line segments prevents a countable dispersion set, and the opposite
square boundaries give disjoint embedded circles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MengerCurve

private theorem perm_mem (σ : Equiv.Perm (Fin 3)) {x : Ambient} (hx : x ∈ carrier) :
    x ∘ σ ∈ carrier := by
  have h (n : ℕ) : ∀ y ∈ stage n, y ∘ σ ∈ stage n := by
    induction n with
    | zero =>
      intro y hy
      change y ∈ Icc 0 1 at hy
      exact ⟨fun j ↦ hy.1 (σ j), fun j ↦ hy.2 (σ j)⟩
    | succ n ih =>
      intro y hy
      rw [stage] at hy ⊢
      obtain ⟨d, z, hz, rfl⟩ := mem_iUnion.mp hy
      obtain ⟨i, hi⟩ := d.property
      let d' : Digit := ⟨d.val ∘ σ, σ.symm i, fun j hj ↦
        hi (σ j) (fun he ↦ hj (σ.eq_symm_apply.mpr he))⟩
      exact mem_iUnion.mpr ⟨d', z ∘ σ, ih _ hz, rfl⟩
  exact mem_iInter.mpr fun n ↦ h n x (mem_iInter.mp hx n)

/-- A permutation of the coordinate axes acts by a homeomorphism. -/
def permute (σ : Equiv.Perm (Fin 3)) : MengerCurve ≃ₜ MengerCurve where
  toFun x := ⟨x.val ∘ σ, perm_mem σ x.property⟩
  invFun x := ⟨x.val ∘ σ.symm, perm_mem σ.symm x.property⟩
  left_inv x := Subtype.ext (funext fun j ↦ congrArg x.val (σ.apply_symm_apply j))
  right_inv x := Subtype.ext (funext fun j ↦ congrArg x.val (σ.symm_apply_apply j))
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun j ↦ (continuous_apply (σ j)).comp continuous_subtypeVal
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun j ↦ (continuous_apply (σ.symm j)).comp continuous_subtypeVal

/-- Two coordinate transpositions fail to commute even on the vertices. -/
theorem not_abelian_homeomorphisms : ¬AbelianHomeomorphismGroup MengerCurve := by
  intro h
  let x : Ambient := fun j ↦ if j = 0 then 1 else 0
  have hx : x ∈ carrier :=
    edge_mem x 0 (by simp [x]) fun j hj ↦ .inl (ite_eq_right hj)
  have he := h.out (permute (Equiv.swap 0 1)) (permute (Equiv.swap 1 2))
  have hc := congrArg (fun f : MengerCurve ≃ₜ MengerCurve ↦ (f ⟨x, hx⟩).val 2) he
  exact one_ne_zero (show (1 : ℝ) = 0 from hc)

private theorem flip_mem {x : Ambient} (hx : x ∈ carrier) : (1 - x) ∈ carrier := by
  have h (n : ℕ) : ∀ y ∈ stage n, 1 - y ∈ stage n := by
    induction n with
    | zero =>
      intro y hy
      change y ∈ Icc 0 1 at hy
      exact ⟨sub_nonneg.mpr hy.2, sub_le_self _ hy.1⟩
    | succ n ih =>
      intro y hy
      rw [stage] at hy ⊢
      obtain ⟨d, z, hz, rfl⟩ := mem_iUnion.mp hy
      obtain ⟨i, hi⟩ := d.property
      let d' : Digit := ⟨fun j ↦ (d.val j).rev, i, fun j hj ↦ by
        have := hi j hj
        intro he
        have := congrArg Fin.val he
        simp only [Fin.val_rev, Fin.val_one] at this
        omega⟩
      refine mem_iUnion.mpr ⟨d', 1 - z, ih _ hz, ?_⟩
      funext j
      have h₀ : ((d'.val j).val : ℝ) + (d.val j).val = 2 := by
        exact_mod_cast (show (d'.val j).val + (d.val j).val = 2 by
          simp only [d', Fin.val_rev]; omega)
      simp only [step, Pi.sub_apply, Pi.one_apply]
      linarith
  exact mem_iInter.mpr fun n ↦ h n x (mem_iInter.mp hx n)

/-- Central inversion preserves the curve. -/
def inversion : MengerCurve ≃ₜ MengerCurve where
  toFun x := ⟨1 - x.val, flip_mem x.property⟩
  invFun x := ⟨1 - x.val, flip_mem x.property⟩
  left_inv _ := Subtype.ext (sub_sub_cancel _ _)
  right_inv _ := Subtype.ext (sub_sub_cancel _ _)
  continuous_toFun := (continuous_const.sub continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_const.sub continuous_subtypeVal).subtype_mk _

/-- The centre was removed at the first stage. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty MengerCurve := by
  intro h
  obtain ⟨x, he⟩ := h.out inversion
  have he' : 1 - x.val = x.val := congrArg Subtype.val he
  have hx := self_similar.le x.property
  obtain ⟨d, y, hy, hd⟩ := mem_iUnion.mp hx
  obtain ⟨i, hi⟩ := d.property
  obtain ⟨j, hj⟩ := exists_ne i
  have h₀ : 0 ≤ y j := (subset_cube hy).1 j
  have h₁ : y j ≤ 1 := (subset_cube hy).2 j
  rw [← hd] at he'
  have heq := congrFun he' j
  have hne := hi j hj
  rcases (show d.val j = 0 ∨ d.val j = 2 by omega) with h | h <;>
    norm_num [step, h] at heq <;> linarith

private theorem cantor_uncountable : ¬cantorSet.Countable := by
  intro h
  have : Countable cantorSet := h.to_subtype
  have : Countable (ℕ → Bool) := cantorSetEquivNatToBool.surjective.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hf fun n ↦ !f n n
  have he := congrFun hn n
  cases h : f n n <;> simp [h] at he

/-- The bottom face contains uncountably many disjoint nondegenerate arcs. -/
theorem not_dispersion : ¬HasCountableDispersionSet MengerCurve := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨x, hx, hx'⟩ := not_subset.mp (show ¬cantorSet ⊆ (fun p : MengerCurve ↦ p.val 0) '' D
    from fun hs ↦ cantor_uncountable ((hd.image _).mono hs))
  let f (t : unitInterval) : MengerCurve := ⟨![x, t.val, 0],
    line_mem _ 1 t.property (by
      intro j hj
      fin_cases j
      · exact hx
      · exact (hj rfl).elim
      · exact zero_mem_cantorSet)⟩
  have hf : Continuous f := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦ by fin_cases i <;> fun_prop
  have hs : range f ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ h
    exact hx' ⟨_, h, rfl⟩
  have he := ht _ hs (isPreconnected_range hf) (mem_range_self 0) (mem_range_self 1)
  exact zero_ne_one (congrArg (fun p : MengerCurve ↦ p.val 1) he : (0 : ℝ) = 1)

private def radius (z : Circle) : ℝ := max |(z : ℂ).re| |(z : ℂ).im|

private theorem radius_pos (z : Circle) : 0 < radius z := by
  by_contra! h
  obtain ⟨hr, hi⟩ := max_le_iff.mp h
  exact Circle.coe_ne_zero z (Complex.ext (abs_nonpos_iff.mp hr) (abs_nonpos_iff.mp hi))

private def side (r u : ℝ) := (u / r + 1) / 2

private theorem side_bounds {r u : ℝ} (hr : 0 < r) (hu : |u| ≤ r) :
    side r u ∈ Icc (0 : ℝ) 1 := by
  have hl := (le_div_iff₀ hr).mpr (show -1 * r ≤ u by linarith [(abs_le.mp hu).1])
  have hh := (div_le_iff₀ hr).mpr (show u ≤ 1 * r by linarith [(abs_le.mp hu).2])
  unfold side
  constructor <;> linarith

private theorem side_edge {r u : ℝ} (hr : 0 < r) (hu : |u| = r) :
    side r u = 0 ∨ side r u = 1 := by
  rcases le_total 0 u with h | h
  · rw [abs_of_nonneg h] at hu
    right
    norm_num [side, hu, hr.ne']
  · rw [abs_of_nonpos h] at hu
    left
    norm_num [side, show u = -r by linarith, hr.ne']

private def square (t : ℝ) (z : Circle) : Ambient :=
  ![side (radius z) (z : ℂ).re, side (radius z) (z : ℂ).im, t]

private theorem square_mem {t : ℝ} (ht : t = 0 ∨ t = 1) (z : Circle) :
    square t z ∈ carrier := by
  have hr := radius_pos z
  rcases le_total |(z : ℂ).re| |(z : ℂ).im| with h | h
  · have he := side_edge hr (max_eq_right h).symm
    refine edge_mem _ 0 (side_bounds hr (le_max_left _ _)) ?_
    intro j hj
    fin_cases j
    · exact (hj rfl).elim
    · exact he
    · exact ht
  · have he := side_edge hr (max_eq_left h).symm
    refine edge_mem _ 1 (side_bounds hr (le_max_right _ _)) ?_
    intro j hj
    fin_cases j
    · exact he
    · exact (hj rfl).elim
    · exact ht

private theorem square_inj (t : ℝ) : Injective (square t) := by
  intro z w he
  have hr := congrFun he 0
  have hi := congrFun he 1
  simp [square, side] at hr hi
  have heq : (z : ℂ) / radius z = (w : ℂ) / radius w := by
    apply Complex.ext
    · rw [Complex.div_ofReal_re, Complex.div_ofReal_re]
      linarith
    · rw [Complex.div_ofReal_im, Complex.div_ofReal_im]
      linarith
  have hn := congrArg norm heq
  simp only [norm_div, Circle.norm_coe, Complex.norm_real, Real.norm_eq_abs,
    abs_of_pos (radius_pos _), one_div] at hn
  have he' : radius z = radius w := inv_injective hn
  rw [he'] at heq
  exact Subtype.ext (div_left_inj₀ (Complex.ofReal_ne_zero.mpr (radius_pos w).ne') |>.mp heq)

private def face {t : ℝ} (ht : t = 0 ∨ t = 1) : C(Circle, MengerCurve) where
  toFun z := ⟨square t z, square_mem ht z⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    have hr : Continuous radius := by unfold radius; fun_prop
    have hne (z : Circle) := (radius_pos z).ne'
    apply continuous_pi
    intro j
    fin_cases j <;> unfold square side <;> fun_prop (disch := exact hne _)

private theorem near_circle (n : ℕ) (x : MengerCurve) :
    ∃ e : C(Circle, MengerCurve), Injective e ∧
      ∀ z, dist (e z) x ≤ (1 / 3 : ℝ) ^ n := by
  induction n generalizing x with
  | zero =>
    refine ⟨face (.inl rfl), fun _ _ he ↦ square_inj _ (congrArg Subtype.val he), fun z ↦ ?_⟩
    rw [pow_zero]
    exact dist_cube (square_mem (.inl rfl) z) x.property
  | succ n ih =>
    obtain ⟨x, hx⟩ := x
    rw [self_similar] at hx
    obtain ⟨d, y, hy, rfl⟩ := mem_iUnion.mp hx
    obtain ⟨e, hi, hd⟩ := ih ⟨y, hy⟩
    refine ⟨⟨fun z ↦ ⟨step d (e z).val, step_mem d (e z).property⟩,
      ((continuous_step d).comp (continuous_subtypeVal.comp e.continuous)).subtype_mk _⟩,
      fun a b h ↦ hi (Subtype.ext (step_injective d (congrArg Subtype.val h))),
      fun z ↦ dist_step d (hd z)⟩

/-- Every nonempty open set in the curve contains an embedded circle. -/
theorem circles (U : Set MengerCurve) (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ e : C(Circle, MengerCurve), Injective e ∧ range e ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨ε, hε, hu⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hx)
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 / 3 : ℝ) < 1 by norm_num)
  obtain ⟨e, hi, hd⟩ := near_circle n x
  exact ⟨e, hi, range_subset_iff.mpr fun z ↦ hu ((hd z).trans_lt hn)⟩

/-- The opposite faces contain disjoint embedded circles, so the fundamental
group cannot be abelian. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace MengerCurve := by
  intro h
  have := dimension
  have : LocallyPathConnectedSpace MengerCurve :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : ConnectedSpace MengerCurve := ⟨inferInstance⟩
  have := PathConnectedSpace.of_locallyPathConnectedSpace (X := MengerCurve)
  have hi {t : ℝ} (ht : t = 0 ∨ t = 1) : Injective (face ht) :=
    fun _ _ he ↦ square_inj t (congrArg Subtype.val he)
  obtain ⟨x, ⟨z, hz⟩, ⟨w, hw⟩⟩ := PolishSpaces.circles_intersect
    (face (.inl rfl)) (face (.inr rfl)) (hi _) (hi _)
  exact zero_ne_one (congrArg (fun p : MengerCurve ↦ p.val 2) (hz.trans hw.symm) : (0 : ℝ) = 1)

end TopologyByExample.MengerCurve
