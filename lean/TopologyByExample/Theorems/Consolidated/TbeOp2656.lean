/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Cardinality
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import TopologyByExample.Theorems.SparseTwin023

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp2656`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2656/Basic.lean
section _Consolidated_001

/-!
# Paired fractional linear transformations with a discrete label

A subgroup acts on the orbit of zero in two copies of the complex plane. We only evaluate
fractions at regular points, and keep the label entirely separate from the topology.
Each extra point chosen for the construction avoids fewer than continuum many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

/-- The ambient space for the orbit. -/
abbrev Plane := Bool → ℂ

/-- Auxiliary integer labels for the large-weight construction. -/
abbrev Label := Multiplicative ℤ

/-- A pair of fractional linear transformations and two labels. -/
abbrev Motion := (Bool → (Matrix (Fin 2) (Fin 2) ℂ)ˣ) × (Label × Label)

/-- The numerator in coordinate `i`. -/
def num (g : Motion) (i : Bool) (x : ℂ) : ℂ :=
  (g.1 i).val 0 0 * x + (g.1 i).val 0 1

/-- The denominator in coordinate `i`. -/
def den (g : Motion) (i : Bool) (x : ℂ) : ℂ :=
  (g.1 i).val 1 0 * x + (g.1 i).val 1 1

/-- The coordinate map, used at points with nonzero denominator. -/
def frac (g : Motion) (i : Bool) (x : ℂ) : ℂ := num g i x / den g i x

/-- The paired coordinate maps. -/
def act (g : Motion) (x : Plane) : Plane := fun i ↦ frac g i (x i)

/-- The orbit map at zero. -/
def pt (g : Motion) : Plane := act g 0

@[simp] theorem num_one (i : Bool) (x : ℂ) : num 1 i x = x := by
  simp only [num, Prod.fst_one, Pi.one_apply, Fin.isValue, Units.val_one, Matrix.one_apply_eq,
      one_mul, ne_eq, zero_ne_one, not_false_eq_true, Matrix.one_apply_ne, add_zero]

@[simp] theorem den_one (i : Bool) (x : ℂ) : den 1 i x = 1 := by
  simp only [den, Prod.fst_one, Pi.one_apply, Fin.isValue, Units.val_one, ne_eq, one_ne_zero,
      not_false_eq_true, Matrix.one_apply_ne, zero_mul, Matrix.one_apply_eq, zero_add]

@[simp] theorem frac_one (i : Bool) (x : ℂ) : frac 1 i x = x := by
  simp only [frac, num_one, den_one, div_one]

@[simp] theorem act_one (x : Plane) : act 1 x = x := by
  ext i
  simp only [act, frac_one]

@[simp] theorem pt_one : pt 1 = 0 := act_one _

theorem den_mul (g h : Motion) (i : Bool) {x : ℂ} (hd : den h i x ≠ 0) :
    den (g * h) i x = den g i (frac h i x) * den h i x := by
  unfold frac den num at *
  simp only [Prod.fst_mul, Pi.mul_apply, Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two]
  field_simp
  ring

theorem num_mul (g h : Motion) (i : Bool) {x : ℂ} (hd : den h i x ≠ 0) :
    num (g * h) i x = num g i (frac h i x) * den h i x := by
  unfold frac den num at *
  simp only [Prod.fst_mul, Pi.mul_apply, Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two]
  field_simp
  ring

theorem frac_mul (g h : Motion) (i : Bool) {x : ℂ} (hd : den h i x ≠ 0) :
    frac (g * h) i x = frac g i (frac h i x) := by
  rw [frac, den_mul _ _ _ hd, num_mul _ _ _ hd, mul_div_mul_right _ _ hd]
  rfl

theorem frac_inverse (g : Motion) (i : Bool) {x : ℂ} (hd : den g i x ≠ 0) :
    frac g⁻¹ i (frac g i x) = x := by
  rw [← frac_mul _ _ _ hd, inv_mul_cancel, frac_one]

theorem continuousAt_act (g : Motion) {x : Plane} (h : ∀ i, den g i (x i) ≠ 0) :
    ContinuousAt (act g) x := by
  apply continuousAt_pi.mpr
  intro i
  apply ContinuousAt.div (f := fun y : Plane ↦ num g i (y i)) (g := fun y ↦ den g i (y i))
  · exact ((continuous_const.mul (continuous_apply i)).add continuous_const).continuousAt
  · exact ((continuous_const.mul (continuous_apply i)).add continuous_const).continuousAt
  · exact h i

/-- Every orbit point is finite and the basepoint stabilizer in each coordinate is trivial. -/
def Good (H : Subgroup Motion) : Prop :=
  ∀ g ∈ H, ∀ i, den g i 0 ≠ 0 ∧ (g ≠ 1 → frac g i 0 ≠ 0)

/-- Regularity and trivial stabilizer at an auxiliary coordinate. -/
def FreeAt (H : Subgroup Motion) (i : Bool) (x : ℂ) : Prop :=
  ∀ g ∈ H, den g i x ≠ 0 ∧ (g ≠ 1 → frac g i x ≠ x)

theorem Good.freeAt_zero {H : Subgroup Motion} (hH : Good H) (i : Bool) :
    FreeAt H i 0 := fun g hg ↦ hH g hg i

theorem FreeAt.eq_of_frac_eq {H : Subgroup Motion} {i : Bool} {x : ℂ}
    (hx : FreeAt H i x) {g h : Motion} (hg : g ∈ H) (hh : h ∈ H)
    (heq : frac g i x = frac h i x) : g = h := by
  by_contra hne
  apply (hx (g⁻¹ * h) (H.mul_mem (H.inv_mem hg) hh)).2
    (fun he ↦ hne (inv_mul_eq_one.mp he))
  rw [frac_mul _ _ _ (hx h hh).1, ← heq, frac_inverse _ _ (hx g hg).1]

theorem Good.injective {H : Subgroup Motion} (hH : Good H) :
    Function.Injective fun g : H ↦ pt g := by
  intro g h e
  exact Subtype.ext ((hH.freeAt_zero false).eq_of_frac_eq g.property h.property (congrFun e false))

theorem Good.pt_mul {H : Subgroup Motion} (hH : Good H) {h : Motion} (hh : h ∈ H)
    (g : Motion) : pt (g * h) = act g (pt h) := by
  funext i
  exact frac_mul g h i (hH h hh i).1

theorem Good.den_pt {H : Subgroup Motion} (hH : Good H) {g h : Motion} (hg : g ∈ H)
    (hh : h ∈ H) (i : Bool) : den g i (pt h i) ≠ 0 := by
  have hne := (hH (g * h) (H.mul_mem hg hh) i).1
  rw [den_mul g h i (hH h hh i).1] at hne
  exact left_ne_zero_of_mul hne

/-- A condition satisfied by all but fewer than continuum many parameters. -/
def Large (p : ℂ → Prop) : Prop := #{x | ¬ p x} < 𝔠

theorem Large.mono {p q : ℂ → Prop} (h : Large p) (hp : ∀ x, p x → q x) : Large q := by
  have hs : {x | ¬ q x} ⊆ {x | ¬ p x} := fun x hx hpx ↦ hx (hp x hpx)
  exact (mk_le_mk_of_subset hs).trans_lt h

theorem Large.and {p q : ℂ → Prop} (hp : Large p) (hq : Large q) :
    Large fun x ↦ p x ∧ q x := by
  have he : {x | ¬ (p x ∧ q x)} ⊆ {x | ¬ p x} ∪ {x | ¬ q x} := by
    intro x hx
    exact or_iff_not_imp_left.mpr fun hn h ↦ hx ⟨not_not.mp hn, h⟩
  exact (mk_le_mk_of_subset he).trans_lt ((mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le hp hq))

theorem Large.all {ι : Type} (hι : #ι < 𝔠) {p : ι → ℂ → Prop}
    (h : ∀ i, ∀ᶠ x in cofinite, p i x) : Large fun x ↦ ∀ i, p i x := by
  let s := fun i ↦ {x | ¬ p i x}
  have hs : ∀ i, #(s i) ≤ ℵ₀ :=
    fun i ↦ le_aleph0_iff_set_countable.mpr (show (s i).Finite from h i).countable
  have he : {x | ¬ ∀ i, p i x} ⊆ ⋃ i, s i := fun _ hx ↦ mem_iUnion.mpr (not_forall.mp hx)
  exact (mk_le_mk_of_subset he).trans_lt ((mk_iUnion_le s).trans_lt
    (mul_lt_of_lt aleph0_lt_continuum.le hι ((ciSup_le' hs).trans_lt aleph0_lt_continuum)))

theorem Large.exists {p : ℂ → Prop} (h : Large p) : ∃ x, p x := by
  by_contra! hf
  have he : {x | ¬ p x} = Set.univ := eq_univ_of_forall hf
  exact h.not_ge (by rw [he, mk_univ_complex])

/-- An auxiliary coordinate whose orbit avoids zero, poles and the indicated projections. -/
def Fresh (H : Subgroup Motion) (B : Set Plane) (i : Bool) (x : ℂ) : Prop :=
  FreeAt H i x ∧ (∀ g ∈ H, frac g i x ≠ 0) ∧
    ∀ g ∈ H, ∀ b ∈ B, frac g i x ≠ b i

open Polynomial

theorem avoid_poly (p : ℂ[X]) (h : p.eval 0 ≠ 0) : ∀ᶠ x in cofinite, p.eval x ≠ 0 := by
  have hp : p ≠ 0 := fun he ↦ h (by rw [he, eval_zero])
  exact (finite_setOfPred_isRoot hp).subset fun x hx ↦ not_not.mp hx

theorem cofinite_regular {g : Motion} {i : Bool} (hd : den g i 0 ≠ 0) :
    ∀ᶠ x in cofinite, den g i x ≠ 0 := by
  filter_upwards [avoid_poly (C ((g.1 i).val 1 0) * X + C ((g.1 i).val 1 1))
    (by simpa [den] using hd)] with x hx
  simpa only [den, Fin.isValue, ne_eq, eval_add, eval_mul, eval_C, eval_X] using hx

theorem cofinite_free {g : Motion} {i : Bool} (hd : den g i 0 ≠ 0)
    (hg : g ≠ 1 → frac g i 0 ≠ 0) :
    ∀ᶠ x in cofinite, den g i x ≠ 0 ∧ (g ≠ 1 → frac g i x ≠ x) := by
  by_cases he : g = 1
  · simp only [he, den_one, ne_eq, one_ne_zero, not_false_eq_true, not_true_eq_false, frac_one,
      imp_self, and_self, eventually_cofinite, ofPred_false, finite_empty]
  have hn : num g i 0 ≠ 0 := fun h ↦ hg he (by simp only [frac, h, zero_div])
  let p := C ((g.1 i).val 0 0) * X + C ((g.1 i).val 0 1) -
    X * (C ((g.1 i).val 1 0) * X + C ((g.1 i).val 1 1))
  filter_upwards [cofinite_regular hd, avoid_poly p (by simpa [p, num] using hn)] with x hx hx'
  refine ⟨hx, fun _ ex ↦ hx' ?_⟩
  simpa [p, num, den, sub_eq_zero] using (div_eq_iff hx).mp ex

theorem Good.large_fresh {H : Subgroup Motion} (hH : Good H) (hcard : #H < 𝔠)
    {B : Set Plane} (hB : #B < 𝔠) (i : Bool) : Large (Fresh H B i) := by
  have hf : Large fun x ↦ ∀ g : H,
      den g i x ≠ 0 ∧ ((g : Motion) ≠ 1 → frac g i x ≠ x) :=
    Large.all hcard fun g ↦ cofinite_free (hH g g.property i).1 (hH g g.property i).2
  have hm : #(H × ↥(insert (0 : Plane) B)) < 𝔠 := by
    simp only [mk_prod, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le hcard
      ((mk_insert_le).trans_lt (add_lt_of_lt aleph0_lt_continuum.le hB
        (one_lt_aleph0.trans aleph0_lt_continuum)))
  have ha : Large fun x ↦ ∀ a : H × ↥(insert (0 : Plane) B),
      x ≠ frac (a.1.val)⁻¹ i (a.2.val i) :=
    Large.all hm fun _ ↦ eventually_cofinite_ne _
  apply (hf.and ha).mono
  intro x hx
  have he (g : H) (b : ↥(insert (0 : Plane) B)) : frac g i x ≠ b.val i := by
    intro e
    apply hx.2 (g, b)
    change x = frac (g.val)⁻¹ i (b.val i)
    rw [← e, frac_inverse _ _ (hx.1 g).1]
  exact ⟨fun g hg ↦ hx.1 ⟨g, hg⟩, fun g hg ↦ he ⟨g, hg⟩ ⟨0, mem_insert _ _⟩,
    fun g hg b hb ↦ he ⟨g, hg⟩ ⟨b, mem_insert_of_mem _ hb⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_001

-- Source: TbeOp2656/Coding.lean
section _Consolidated_002

/-!
# Coding continuous maps on arbitrary subspaces

A code records, for each basic open set in the range, which basic opens in the ambient
space are used in describing its inverse image. A single partial continuous map represents
all the restrictions compatible with the code. We also show that removing fewer than
continuum many points of the complex plane leaves a dense, path connected set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

theorem Large.dense {p : ℂ → Prop} (hp : Large p) : Dense {x | p x} := by
  intro a
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  let f : ℂ → ℝ := fun x ↦ (x - a).re
  have h : ¬ Ioo 0 ε ⊆ f '' {x | ¬ p x} := by
    intro he
    exact hp.not_ge ((mk_Ioo_real hε).symm.le.trans
      ((mk_le_mk_of_subset he).trans mk_image_le))
  obtain ⟨r, hr, hn⟩ := not_subset.mp h
  refine ⟨(r : ℂ) + a, ?_, ?_⟩
  · by_contra hf
    exact hn ⟨_, hf, by simp [f]⟩
  · simpa only [dist_add_self_right, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hr.1] using hr.2

theorem Large.arc {p : ℂ → Prop} (hp : Large p) {a b : ℂ} (ha : p a) (hb : p b) :
    ∃ γ : ℝ → ℂ, Continuous γ ∧ γ 0 = a ∧ γ 1 = b ∧ ∀ t ∈ Icc (0 : ℝ) 1, p (γ t) := by
  by_cases he : b = a
  · exact ⟨fun _ ↦ a, continuous_const, rfl, he.symm, fun _ _ ↦ ha⟩
  let v := fun x : ℂ ↦ (x - a) / (b - a)
  let f := fun x : ℂ ↦ (v x).im / ((v x).re * (1 - (v x).re))
  have h : ¬ Set.univ ⊆ f '' {x | ¬ p x} := fun he ↦ hp.not_ge
    (mk_univ_real.symm.le.trans ((mk_le_mk_of_subset he).trans mk_image_le))
  obtain ⟨r, -, hr⟩ := not_subset.mp h
  let γ : ℝ → ℂ := fun t ↦ a + (b - a) * (t + (r * (t * (1 - t)) : ℝ) * Complex.I)
  have hz : γ 0 = a := by simp only [Complex.ofReal_mul, Complex.ofReal_sub, Complex.ofReal_one,
      Complex.ofReal_zero, sub_zero, mul_one, mul_zero, zero_mul, add_zero, γ]
  have ho : γ 1 = b := by simp only [Complex.ofReal_mul, Complex.ofReal_sub, Complex.ofReal_one,
      sub_self, mul_zero, zero_mul, add_zero, mul_one, add_sub_cancel, γ]
  refine ⟨γ, by unfold γ; fun_prop, hz, ho, ?_⟩
  intro t _
  by_cases ht : t = 0
  · rwa [ht, hz]
  by_cases ht' : 1 - t = 0
  · rwa [(sub_eq_zero.mp ht').symm, ho]
  by_contra hbad
  apply hr
  refine ⟨γ t, hbad, ?_⟩
  have hval : v (γ t) = (t : ℂ) + (r * (t * (1 - t)) : ℝ) * Complex.I := by
    unfold v γ
    rw [add_sub_cancel_left, mul_div_cancel_left₀ _ (sub_ne_zero.mpr he)]
  unfold f
  rw [hval]
  simp only [Complex.ofReal_mul, Complex.ofReal_sub, Complex.ofReal_one, Complex.add_im,
      Complex.ofReal_im, Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.sub_re,
      Complex.one_re, Complex.sub_im, Complex.one_im, sub_self, mul_zero, sub_zero, zero_mul,
      add_zero, Complex.I_im, mul_one, Complex.I_re, zero_add, Complex.add_re, ne_eq, mul_eq_zero,
      ht, ht', or_self, not_false_eq_true, mul_div_cancel_right₀]

theorem Large.eq_of_small_range {p : ℂ → Prop} (hp : Large p) {a b : ℂ} (ha : p a)
    (hb : p b) {f : ℂ → ℂ} (hf : ContinuousOn f {x | p x}) {S : Set ℂ} (hS : #S < 𝔠)
    (hmap : ∀ x, p x → f x ∈ S) : f a = f b := by
  obtain ⟨γ, hγ, hz, ho, hmem⟩ := hp.arc ha hb
  let d := fun x ↦ dist (f a) x
  have hc : ContinuousOn (d ∘ f ∘ γ) (Icc (0 : ℝ) 1) :=
    (continuous_const.dist continuous_id).comp_continuousOn
      (hf.comp hγ.continuousOn hmem)
  by_contra hne
  have hlt : (d ∘ f ∘ γ) 0 < (d ∘ f ∘ γ) 1 := by
    simpa [d, hz, ho] using dist_pos.mpr hne
  apply hS.not_ge
  refine (mk_Icc_real hlt).symm.le.trans ((mk_le_mk_of_subset
    (isPreconnected_Icc.intermediate_value (left_mem_Icc.mpr zero_le_one)
      (right_mem_Icc.mpr zero_le_one) hc)).trans ?_)
  have he : (d ∘ f ∘ γ) '' Icc (0 : ℝ) 1 ⊆ d '' S := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨_, hmap (γ x) (hmem x hx), rfl⟩
  exact (mk_le_mk_of_subset he).trans mk_image_le

/-- Basic open sets in the ambient space. -/
abbrev Base := ↥(countableBasis Plane)

/-- An ambient open set, represented by basic opens, for each basic open in the range. -/
abbrev Code := Set (Base × Base)

theorem mk_code : #Code ≤ 𝔠 := by
  have : Countable Base := (countable_countableBasis Plane).to_subtype
  rw [show #Code = 2 ^ #(Base × Base) from mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

/-- The graph determined by a code. -/
def Describes (c : Code) (x y : Plane) : Prop :=
  ∀ v : Base, y ∈ v.val ↔ ∃ u : Base, (u, v) ∈ c ∧ x ∈ u.val

theorem Describes.unique {c : Code} {x y z : Plane} (hy : Describes c x y)
    (hz : Describes c x z) : y = z :=
  (isBasis_countableBasis Plane).eq_iff.mpr fun s hs ↦
    (hy ⟨s, hs⟩).trans (hz ⟨s, hs⟩).symm

/-- Decode where a value exists, and choose zero elsewhere. -/
def readCode (c : Code) (x : Plane) : Plane := by
  classical
  exact if h : ∃ y, Describes c x y then h.choose else 0

/-- The domain where the code gives a value. -/
def domain (c : Code) : Set Plane := {x | ∃ y, Describes c x y}

theorem describes_readCode {c : Code} {x : Plane} (hx : x ∈ domain c) :
    Describes c x (readCode c x) := by
  classical
  unfold readCode
  change ∃ y, Describes c x y at hx
  rw [dite_eq_left hx]
  exact hx.choose_spec

theorem Describes.read_eq {c : Code} {x y : Plane} (h : Describes c x y) :
    readCode c x = y :=
  (describes_readCode ⟨y, h⟩).unique h

theorem continuousOn_readCode (c : Code) : ContinuousOn (readCode c) (domain c) := by
  intro x hx V hV
  obtain ⟨v, hv, hmem, hsub⟩ := (isBasis_countableBasis Plane).mem_nhds_iff.mp hV
  obtain ⟨u, hu, hxu⟩ := (describes_readCode hx ⟨v, hv⟩).mp hmem
  change readCode c ⁻¹' V ∈ 𝓝[domain c] x
  filter_upwards [mem_nhdsWithin_of_mem_nhds
    (((isBasis_countableBasis Plane).isOpen u.property).mem_nhds hxu),
    self_mem_nhdsWithin] with y hy hyd
  exact hsub ((describes_readCode hyd ⟨v, hv⟩).mpr ⟨u, hu, hy⟩)

theorem exists_code {A : Type} [TopologicalSpace A] {e f : A → Plane}
    (he : IsInducing e) (hf : Continuous f) :
    ∃ c : Code, ∀ a, Describes c (e a) (f a) := by
  let c : Code := {p | ∀ a, e a ∈ p.1.val → f a ∈ p.2.val}
  refine ⟨c, fun a v ↦ ⟨?_, ?_⟩⟩
  · intro h
    obtain ⟨U, hU, hu⟩ := he.isOpen_iff.mp
      (((isBasis_countableBasis Plane).isOpen v.property).preimage hf)
    have ha : e a ∈ U := show a ∈ e ⁻¹' U by rwa [hu]
    obtain ⟨s, hs, ha', hsub⟩ :=
      (isBasis_countableBasis Plane).exists_subset_of_mem_open ha hU
    refine ⟨⟨s, hs⟩, ?_, ha'⟩
    intro b hb
    change b ∈ f ⁻¹' v.val
    rw [← hu]
    exact hsub hb
  · rintro ⟨u, hu, ha⟩
    exact hu a ha

theorem readCode_eq_of_dense {c : Code} {A : Set Plane} (hA : Dense A) (hd : A ⊆ domain c)
    {f : Plane → Plane} (he : EqOn (readCode c) f A) {x : Plane} (hx : x ∈ domain c)
    (hf : ContinuousAt f x) : readCode c x = f x := by
  have : (𝓝[A] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp (hA x)
  exact tendsto_nhds_unique_of_eventuallyEq ((continuousOn_readCode c x hx).mono hd)
    hf.continuousWithinAt (eventually_mem_nhdsWithin.mono fun _ h ↦ he h)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_002

-- Source: TbeOp2656/Generator.lean
section _Consolidated_003

/-!
# A one-parameter extension by fractional linear transformations

On complex numbers the generator is u ↦ x + t u / (u - z). After clearing scalars,
its forward and backward matrices have rank one at t = 0. We track the last column of a
word as two polynomials up to rescaling, so the special value controls all but finitely
many parameters for each inequality required.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open Matrix Polynomial

/-- The forward polynomial matrix. -/
def forward (x z t : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![x + t, -(x * z); 1, -z]

/-- A polynomial representative of the inverse. -/
def backward (x z t : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![z, -(z * x); 1, -(x + t)]

/-- The unit with the prescribed forward matrix. -/
def pair (x z t : ℂ) (h : z * t ≠ 0) : (Matrix (Fin 2) (Fin 2) ℂ)ˣ where
  val := forward x z t
  inv := (z * t)⁻¹ • backward x z t
  val_inv := by
    have hz := left_ne_zero_of_mul h
    have ht := right_ne_zero_of_mul h
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [forward, backward, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring
  inv_val := by
    have hz := left_ne_zero_of_mul h
    have ht := right_ne_zero_of_mul h
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [forward, backward, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- A signed generator family, with the parameter allowed to be zero for convenience. -/
def gen (x z : Plane) (d : Label × Label) (t : ℂ) : Motion :=
  (fun i ↦ if h : z i * t ≠ 0 then pair (x i) (z i) t h else 1, d)

/-- Choose the forward or backward letter. -/
def letter (x z : Plane) (d : Label × Label) (s : Bool) (t : ℂ) : Motion :=
  if s then gen x z d t else (gen x z d t)⁻¹

theorem letter_cancel (x z : Plane) (d : Label × Label) (s : Bool) (t : ℂ) :
    letter x z d s t * letter x z d (!s) t = 1 := by
  cases s <;> simp [letter]

theorem pt_gen {x z : Plane} {d : Label × Label} {t : ℂ} (hz : ∀ i, z i ≠ 0)
    (ht : t ≠ 0) : pt (gen x z d t) = x := by
  funext i
  simp only [pt, act, frac, num, gen, ne_eq, mul_eq_zero, ht, or_false, pair, forward,
      _root_.mul_inv_rev, dite_not, hz i, ↓reduceDIte, Fin.isValue, of_apply, cons_val',
      cons_val_zero, cons_val_fin_one, Pi.zero_apply, mul_zero, cons_val_one, zero_add, den,
      neg_div_neg_eq, not_false_eq_true, mul_div_cancel_right₀]

/-- The projective image at zero of the last column of a family of matrices.
It is represented by polynomials up to nonzero scalar multiples at nonzero parameters. -/
def Ray (a : ℂ → Motion) (i : Bool) (y : ℂ) : Prop :=
  ∃ p q : ℂ[X], q.eval 0 ≠ 0 ∧ p.eval 0 = y * q.eval 0 ∧
    ∀ t : ℂ, t ≠ 0 → ∃ r : ℂ, r ≠ 0 ∧
      p.eval t = num (a t) i 0 * r ∧ q.eval t = den (a t) i 0 * r

theorem Ray.const (g : Motion) (i : Bool) (h : den g i 0 ≠ 0) :
    Ray (fun _ ↦ g) i (frac g i 0) :=
  ⟨C (num g i 0), C (den g i 0), by simpa using h, by simp [frac, h],
    fun _ _ ↦ ⟨1, one_ne_zero, by simp only [eval_C, mul_one], by simp only [eval_C, mul_one]⟩⟩

theorem Ray.old {a : ℂ → Motion} {i : Bool} {y : ℂ} (h : Ray a i y) (g : Motion)
    (hd : den g i y ≠ 0) : Ray (fun t ↦ g * a t) i (frac g i y) := by
  obtain ⟨p, q, hq, hp, hval⟩ := h
  let m := (g.1 i).val
  let p' := C (m 0 0) * p + C (m 0 1) * q
  let q' := C (m 1 0) * p + C (m 1 1) * q
  have hq' : q'.eval 0 = den g i y * q.eval 0 := by
    simp only [Fin.isValue, eval_add, eval_mul, eval_C, hp, den, q', m]
    ring
  refine ⟨p', q', hq' ▸ ?_, ?_, ?_⟩
  · exact mul_ne_zero hd hq
  · rw [hq', frac, ← mul_assoc, div_mul_cancel₀ _ hd]
    simp only [Fin.isValue, eval_add, eval_mul, eval_C, hp, num, p', m]
    ring
  · intro t ht
    obtain ⟨r, hr, hp', hq''⟩ := hval t ht
    refine ⟨r, hr, ?_, ?_⟩ <;>
      simp [p', q', hp', hq'', num, den, m, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- The attracting coordinate of a letter. Its exceptional input is the attracting
coordinate of the opposite letter. -/
def target (x z : Plane) (s : Bool) : Plane := if s then x else z

theorem Ray.letter {a : ℂ → Motion} {i : Bool} {y : ℂ} (h : Ray a i y)
    {x z : Plane} (d : Label × Label) (s : Bool) (hz : z i ≠ 0)
    (hy : y ≠ target x z (!s) i) :
    Ray (fun t ↦ TbeOp2656.letter x z d s t * a t) i (target x z s i) := by
  obtain ⟨p, q, hq, hp, hval⟩ := h
  cases s
  · change y ≠ x i at hy
    refine ⟨C (z i) * p - C (z i * x i) * q, p - (C (x i) + X) * q, ?_, ?_, ?_⟩
    · simpa only [eval_sub, hp, eval_mul, eval_add, eval_C, eval_X, add_zero, ne_eq,
        sub_mul] using mul_ne_zero (sub_ne_zero.mpr hy) hq
    · simp only [map_mul, eval_sub, eval_mul, eval_C, target, Bool.false_eq_true, ↓reduceIte,
        eval_add, eval_X, add_zero]
      ring
    · intro t ht
      obtain ⟨r, hr, hp', hq'⟩ := hval t ht
      refine ⟨z i * t * r, mul_ne_zero (mul_ne_zero hz ht) hr, ?_, ?_⟩ <;>
        simp [TbeOp2656.letter, gen, hz, ht, pair, backward, num, den, Matrix.mul_apply,
          Fin.sum_univ_two, hp', hq'] <;> field_simp <;> ring
  · change y ≠ z i at hy
    refine ⟨(C (x i) + X) * p - C (x i * z i) * q, p - C (z i) * q, ?_, ?_, ?_⟩
    · simpa only [eval_sub, hp, eval_mul, eval_C, ne_eq,
        sub_mul] using mul_ne_zero (sub_ne_zero.mpr hy) hq
    · simp only [map_mul, eval_sub, eval_mul, eval_add, eval_C, eval_X, add_zero, target,
        ↓reduceIte]
      ring
    · intro t ht
      obtain ⟨r, hr, hp', hq'⟩ := hval t ht
      refine ⟨r, hr, ?_, ?_⟩ <;>
        simp [TbeOp2656.letter, gen, hz, ht, pair, forward, num, den, Matrix.mul_apply,
          Fin.sum_univ_two, hp', hq'] <;> ring

theorem Ray.avoid {a : ℂ → Motion} {i : Bool} {y b : ℂ} (h : Ray a i y) (hne : y ≠ b) :
    ∀ᶠ t in cofinite, den (a t) i 0 ≠ 0 ∧ frac (a t) i 0 ≠ b := by
  obtain ⟨p, q, hq, hp, hval⟩ := h
  have hd : (p - C b * q).eval 0 ≠ 0 := by
    simpa only [eval_sub, hp, eval_mul, eval_C, ne_eq,
        sub_mul] using mul_ne_zero (sub_ne_zero.mpr hne) hq
  filter_upwards [eventually_cofinite_ne 0, avoid_poly q hq, avoid_poly _ hd] with t ht hq' hp'
  obtain ⟨r, -, hrp, hrq⟩ := hval t ht
  have hden := left_ne_zero_of_mul (hrq ▸ hq' : den (a t) i 0 * r ≠ 0)
  refine ⟨hden, fun he ↦ hp' ?_⟩
  rw [eval_sub, eval_mul, eval_C, hrp, hrq, (div_eq_iff hden).mp he, mul_assoc, sub_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_003

-- Source: TbeOp2656/Words.lean
section _Consolidated_004

/-!
# Reduced words and a simultaneous parameter choice

A certificate records a word's leading old element, its first new letter and its suffix.
The stored polynomial representatives at that letter permit immediate cancellation
or extension. This avoids a separate normal form theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

/-- All elements generated from a small set are products of signed letters. -/
theorem small_closure {G : Type} [Group G] {S : Set G} (hS : #S < 𝔠) :
    #(Subgroup.closure S) < 𝔠 := by
  let read := fun a : S × Bool ↦ if a.2 then a.1.val else a.1.val⁻¹
  let ev := fun l : List (S × Bool) ↦ (l.map read).prod
  have hsub : (Subgroup.closure S : Set G) ⊆ range ev := by
    intro g hg
    induction hg using Subgroup.closure_induction_left with
    | one => exact ⟨[], rfl⟩
    | mul_left x hx _ _ ih =>
      obtain ⟨l, rfl⟩ := ih
      exact ⟨(⟨x, hx⟩, true) :: l, rfl⟩
    | inv_mul_cancel x hx _ _ ih =>
      obtain ⟨l, rfl⟩ := ih
      exact ⟨(⟨x, hx⟩, false) :: l, rfl⟩
  refine (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt
    ((mk_list_le_max _).trans_lt (max_lt aleph0_lt_continuum ?_)))
  simp only [mk_prod, lift_id]
  exact mul_lt_of_lt aleph0_lt_continuum.le hS (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- Conditions on the attracting and exceptional points of a new letter. -/
structure Ready (H : Subgroup Motion) (B : Set Plane) (x z : Plane) : Prop where
  good : Good H
  avoids : ∀ g ∈ H, pt g ∉ B
  base : ∀ i, FreeAt H i (x i) ∧ ∀ g ∈ H, frac g i (x i) ≠ 0
  misses : ∀ g ∈ H, act g x ∉ B
  extra : ∀ i, Fresh H (insert x B) i (z i)

variable {H : Subgroup Motion} {B : Set Plane} {x z : Plane} {d : Label × Label}

theorem Ready.z_ne (R : Ready H B x z) (i : Bool) : z i ≠ 0 := by
  simpa only [ne_eq, frac_one] using (R.extra i).2.1 1 H.one_mem

theorem Ready.regular (R : Ready H B x z) (s i : Bool) :
    FreeAt H i (target x z s i) ∧ ∀ g ∈ H, frac g i (target x z s i) ≠ 0 := by
  cases s
  · exact ⟨(R.extra i).1, (R.extra i).2.1⟩
  · exact R.base i

theorem Ready.disjoint (R : Ready H B x z) (s i : Bool) {g : Motion} (hg : g ∈ H) :
    frac g i (target x z s i) ≠ target x z (!s) i := by
  cases s
  · exact (R.extra i).2.2 g hg x (mem_insert _ _)
  · intro he
    apply (R.extra i).2.2 g⁻¹ (H.inv_mem hg) x (mem_insert _ _)
    change frac g i (x i) = z i at he
    rw [← he, frac_inverse g i ((R.base i).1 g hg).1]

theorem Ready.miss (R : Ready H B x z) (s : Bool) {g : Motion} (hg : g ∈ H) :
    act g (target x z s) ∉ B := by
  cases s
  · intro he
    exact (R.extra false).2.2 g hg _ (mem_insert_of_mem _ he) rfl
  · exact R.misses g hg

/-- A word decomposed into an old prefix and either no new letter or a new letter
with a polynomial representative at its suffix. -/
inductive Certified (H : Subgroup Motion) (x z : Plane) (d : Label × Label) :
    (ℂ → Motion) → Prop where
  | old (g : Motion) (hg : g ∈ H) : Certified H x z d (fun _ ↦ g)
  | step (g : Motion) (hg : g ∈ H) (s : Bool) (a : ℂ → Motion) (ha : Certified H x z d a)
      (hr : ∀ i, Ray (fun t ↦ letter x z d s t * a t) i (target x z s i)) :
      Certified H x z d (fun t ↦ g * (letter x z d s t * a t))

theorem Certified.mul {a : ℂ → Motion} (ha : Certified H x z d a) {g : Motion}
    (hg : g ∈ H) : Certified H x z d (fun t ↦ g * a t) := by
  cases ha with
  | old h hh => exact .old _ (H.mul_mem hg hh)
  | step h hh s b hb hr =>
    simpa only [mul_assoc] using Certified.step (g * h) (H.mul_mem hg hh) s b hb hr

theorem Certified.prepend {a : ℂ → Motion} (ha : Certified H x z d a) (R : Ready H B x z)
    (s : Bool) : Certified H x z d (fun t ↦ letter x z d s t * a t) := by
  by_cases he : ∀ i, ∃ y, Ray a i y ∧ y ≠ target x z (!s) i
  · have hr (i : Bool) : Ray (fun t ↦ letter x z d s t * a t) i (target x z s i) := by
      obtain ⟨_, h, hy⟩ := he i
      exact h.letter d s (R.z_ne i) hy
    simpa only [one_mul] using Certified.step 1 H.one_mem s a ha hr
  cases ha with
  | old g hg =>
    exfalso
    apply he
    intro i
    have hd := (R.good g hg i).1
    refine ⟨_, Ray.const g i hd, fun h ↦ ?_⟩
    apply (R.regular (!s) i).2 g⁻¹ (H.inv_mem hg)
    rw [← h, frac_inverse _ _ hd]
  | step g hg r b hb hr =>
    by_cases hc : r = (!s) ∧ g = 1
    · obtain ⟨rfl', rfl⟩ := hc
      subst r
      simpa only [one_mul, ← mul_assoc, letter_cancel] using hb
    exfalso
    apply he
    intro i
    have hfree := (R.regular r i).1 g hg
    refine ⟨_, (hr i).old g hfree.1, ?_⟩
    by_cases hs : r = (!s)
    · rw [← hs]
      exact hfree.2 fun eg ↦ hc ⟨hs, eg⟩
    · have h : r = s := by cases r <;> cases s <;> simp_all
      subst r
      exact R.disjoint s i hg

/-- A subgroup of parameterized words. -/
def families (H : Subgroup Motion) (x z : Plane) (d : Label × Label) :
    Subgroup (ℂ → Motion) :=
  Subgroup.closure (insert (gen x z d) (range fun g : H ↦ fun _ : ℂ ↦ g.val))

theorem families_small (hH : #H < 𝔠) : #(families H x z d) < 𝔠 :=
  small_closure (mk_insert_le.trans_lt (add_lt_of_lt aleph0_lt_continuum.le
    (mk_range_le.trans_lt hH) (one_lt_aleph0.trans aleph0_lt_continuum)))

theorem Ready.certified (R : Ready H B x z) (a : ℂ → Motion) (ha : a ∈ families H x z d) :
    Certified H x z d a := by
  induction ha using Subgroup.closure_induction_left with
  | one => exact .old 1 H.one_mem
  | mul_left f hf _ _ ih =>
    rcases hf with rfl | ⟨g, rfl⟩
    · exact ih.prepend R true
    · exact ih.mul g.property
  | inv_mul_cancel f hf _ _ ih =>
    rcases hf with rfl | ⟨g, rfl⟩
    · exact ih.prepend R false
    · exact ih.mul (H.inv_mem g.property)

theorem families_spec {t : ℂ} {g : Motion} (hg : g ∈ Subgroup.closure
    (insert (gen x z d t) (H : Set Motion))) : ∃ a : families H x z d, a.val t = g := by
  induction hg using Subgroup.closure_induction_left with
  | one => exact ⟨1, rfl⟩
  | mul_left f hf _ _ ih =>
    obtain ⟨a, rfl⟩ := ih
    rcases hf with rfl | hf
    · exact ⟨⟨_, Subgroup.subset_closure (mem_insert (gen x z d) _)⟩ * a, rfl⟩
    · have hm : (fun _ : ℂ ↦ f) ∈ families H x z d :=
        Subgroup.subset_closure (Or.inr ⟨⟨f, hf⟩, rfl⟩)
      exact ⟨⟨_, hm⟩ * a, rfl⟩
  | inv_mul_cancel f hf _ _ ih =>
    obtain ⟨a, rfl⟩ := ih
    rcases hf with rfl | hf
    · have hm : gen x z d ∈ families H x z d := Subgroup.subset_closure (mem_insert _ _)
      exact ⟨(⟨_, hm⟩ : families H x z d)⁻¹ * a, rfl⟩
    · have hm : (fun _ : ℂ ↦ f) ∈ families H x z d :=
        Subgroup.subset_closure (Or.inr ⟨⟨f, hf⟩, rfl⟩)
      exact ⟨(⟨_, hm⟩ : families H x z d)⁻¹ * a, rfl⟩

theorem Ready.good_eventually (R : Ready H B x z) (a : families H x z d) (i : Bool) :
    ∀ᶠ t in cofinite, den (a.val t) i 0 ≠ 0 ∧ (a.val t ≠ 1 → frac (a.val t) i 0 ≠ 0) := by
  have ha := R.certified _ a.property
  generalize a.val = f at *
  cases ha with
  | old g hg => exact Eventually.of_forall fun _ ↦ R.good g hg i
  | step g hg s b _ hr =>
    have h := R.regular s i
    filter_upwards [((hr i).old g (h.1 _ hg).1).avoid (h.2 g hg)] with t ht
    exact ⟨ht.1, fun _ ↦ ht.2⟩

theorem Ready.avoid_eventually (R : Ready H B x z) (a : families H x z d) (u : B) :
    ∀ᶠ t in cofinite, pt (a.val t) ≠ u.val := by
  have ha := R.certified _ a.property
  generalize a.val = f at *
  cases ha with
  | old g hg =>
    exact Eventually.of_forall fun _ e ↦ R.avoids g hg (e ▸ u.property)
  | step g hg s b _ hr =>
    have h : act g (target x z s) ≠ u.val := fun e ↦ R.miss s hg (e ▸ u.property)
    obtain ⟨i, hi⟩ := Function.ne_iff.mp h
    have ha := ((hr i).old g ((R.regular s i).1 _ hg).1).avoid hi
    filter_upwards [ha] with t ht
    exact fun e ↦ ht.2 (congrFun e i)

theorem Ready.noncommute (R : Ready H B x z) (g : H) (d : Label × Label) :
    ∀ᶠ t in cofinite, g.val ≠ 1 → gen x z d t * g.val ≠ g.val * gen x z d t := by
  by_cases hg : g.val = 1
  · exact Eventually.of_forall fun _ h ↦ (h hg).elim
  have hd := (R.good g g.property false).1
  have he : frac g false 0 ≠ z false := by
    intro h
    apply (R.extra false).2.1 g.val⁻¹ (H.inv_mem g.property)
    rw [← h, frac_inverse _ _ hd]
  have hr := (Ray.const g false hd).letter (x := x) (z := z) d true (R.z_ne false) he
  have hx : x false ≠ frac g false (x false) :=
    ((R.base false).1 g g.property).2 hg |>.symm
  filter_upwards [hr.avoid hx, eventually_cofinite_ne 0] with t ht ht'
  intro _ hc
  apply ht.2
  have hm : den (gen x z d t) false 0 ≠ 0 := by
    simp only [den, gen, ne_eq, mul_eq_zero, ht', or_false, pair, forward, mul_inv_rev, dite_not,
        R.z_ne false, ↓reduceDIte, Fin.isValue, Matrix.of_apply, Matrix.cons_val',
        Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, mul_zero, zero_add,
        neg_eq_zero, not_false_eq_true]
  change frac (gen x z d t * g.val) false 0 = frac g false (x false)
  rw [hc, frac_mul _ _ _ hm]
  exact congrArg (frac g false) (congrFun (pt_gen R.z_ne ht') false)

/-- A simultaneous choice of generator satisfying all orbit restrictions.
The new generator fails to commute with every nonidentity element of the old subgroup. -/
theorem Ready.adjoin (R : Ready H B x z) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (d : Label × Label) : ∃ g : Motion, pt g = x ∧ g.2 = d ∧
      Good (Subgroup.closure (insert g (H : Set Motion))) ∧
      (∀ a ∈ Subgroup.closure (insert g (H : Set Motion)), pt a ∉ B) ∧
      ∀ a ∈ H, a ≠ 1 → g * a ≠ a * g := by
  have hF : #(families H x z d) < 𝔠 := families_small hH
  have hg := Large.all hF (fun a ↦ eventually_all.mpr (R.good_eventually a))
  have hb' : #(families H x z d × B) < 𝔠 := by
    simp only [mk_prod, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le hF hB
  have hb := Large.all hb' fun p ↦ R.avoid_eventually p.1 p.2
  have hc := Large.all hH fun g ↦ R.noncommute g d
  have hn : Large fun t ↦ t ≠ 0 := by
    have h := Large.all (show #Unit < 𝔠 from mk_le_aleph0.trans_lt aleph0_lt_continuum)
      (fun _ ↦ eventually_cofinite_ne (0 : ℂ))
    exact h.mono fun _ e ↦ e ()
  obtain ⟨t, ht, hgt, hbt, hct⟩ := (hn.and (hg.and (hb.and hc))).exists
  refine ⟨gen x z d t, pt_gen R.z_ne ht, rfl, ?_, ?_, fun a ha ↦ hct ⟨a, ha⟩⟩
  · intro a ha i
    obtain ⟨p, rfl⟩ := families_spec ha
    exact hgt p i
  · intro a ha hmem
    obtain ⟨p, rfl⟩ := families_spec ha
    exact hbt (p, ⟨_, hmem⟩) rfl

/-- Adjoin a point while avoiding a prescribed set of ordered pairs. -/
theorem Good.extend {C : Set Plane} (h : Good H) (hH : #H < 𝔠)
    (hC : #C < 𝔠) (havoid : ∀ g ∈ H, pt g ∉ C) (hx : ∀ i, Fresh H B i (x i))
    (hmiss : ∀ g ∈ H, act g x ∉ C) (d : Label × Label) :
    ∃ g : Motion, pt g = x ∧ g.2 = d ∧ Good (Subgroup.closure (insert g (H : Set Motion))) ∧
      (∀ a ∈ Subgroup.closure (insert g (H : Set Motion)), pt a ∉ C) ∧
      ∀ a ∈ H, a ≠ 1 → g * a ≠ a * g := by
  have hc : #↥(insert x C) < 𝔠 := mk_insert_le.trans_lt (add_lt_of_lt
    aleph0_lt_continuum.le hC (one_lt_aleph0.trans aleph0_lt_continuum))
  choose z hz using fun i ↦ (h.large_fresh hH hc i).exists
  have R : Ready H C x z :=
    ⟨h, havoid, fun i ↦ ⟨(hx i).1, (hx i).2.1⟩, hmiss, hz⟩
  exact R.adjoin hH hC d

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_004

-- Source: TbeOp2656/Rigidity.lean
section _Consolidated_005

/-!
# Continuous selections on the product of fresh coordinates

The coordinate images on a transverse slice are small and therefore constant. Each
coordinate determines both the selected element and whether it acts on the point or
on zero. Comparing slices makes these choices global.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

variable {H : Subgroup Motion} {B : Set Plane} {c : Code}

/-- The fresh points of the plane. -/
def region (H : Subgroup Motion) (B : Set Plane) : Set Plane :=
  {x | ∀ i, Fresh H B i (x i)}

theorem Good.dense_region (h : Good H) (hH : #H < 𝔠) (hB : #B < 𝔠) :
    Dense (region H B) := by
  apply Dense.mono _ (dense_pi (s := fun i ↦ {x | Fresh H B i x}) Set.univ
    fun i _ ↦ (h.large_fresh hH hB i).dense)
  exact fun _ hx i ↦ hx i (mem_univ _)

/-- The two sorts of allowable formulas at this stage are constants and actions. -/
def formula (a : H × Bool) (x : Plane) : Plane :=
  if a.2 then act a.1 x else pt a.1

theorem formula_coord (a : H × Bool) (x : Plane) (i : Bool) :
    formula a x i = frac a.1 i (if a.2 then x i else 0) := by
  rcases a with ⟨g, _ | _⟩ <;> rfl

theorem Fresh.ne_old {i : Bool} {u : ℂ} (hf : Fresh H B i u) (h : Good H) (a b : H) :
    frac a i u ≠ frac b i 0 := by
  intro he
  apply hf.2.1 (b.val⁻¹ * a.val) (H.mul_mem (H.inv_mem b.property) a.property)
  rw [frac_mul _ _ _ (hf.1 _ a.property).1, he, frac_inverse _ _ (h _ b.property i).1]

theorem formula_injective (h : Good H) {x : Plane} (hx : x ∈ region H B) (i : Bool) :
    Function.Injective fun a : H × Bool ↦ formula a x i := by
  rintro ⟨a, _ | _⟩ ⟨b, _ | _⟩ he
  · exact Prod.ext (Subtype.ext ((h.freeAt_zero i).eq_of_frac_eq a.property b.property he)) rfl
  · exact ((hx i).ne_old h b a he.symm).elim
  · exact ((hx i).ne_old h a b he).elim
  · exact Prod.ext (Subtype.ext ((hx i).1.eq_of_frac_eq a.property b.property he)) rfl

/-- Equality of the choices for any two fresh points sharing one coordinate. -/
theorem formula_slice (h : Good H) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (hd : region H B ⊆ domain c)
    (hp : ∀ x ∈ region H B, ∃ a : H × Bool, readCode c x = formula a x)
    {x y : Plane} (hx : x ∈ region H B) (hy : y ∈ region H B)
    {a b : H × Bool} (ha : readCode c x = formula a x) (hb : readCode c y = formula b y)
    {i : Bool} (hi : x i = y i) : a = b := by
  let f : ℂ → Plane := fun u j ↦ if j = i then x j else u
  have hf : Continuous f := by
    apply continuous_pi
    intro j
    by_cases hji : j = i
    · simp only [f, hji, ↓reduceIte]
      exact continuous_const
    · simp only [f, hji, ↓reduceIte]
      exact continuous_id
  have hmem (u : ℂ) (hu : Fresh H B (!i) u) : f u ∈ region H B := by
    intro j
    by_cases hji : j = i
    · simpa [f, hji] using hx i
    · have hj : j = (!i) := by cases i <;> cases j <;> simp_all
      simpa [f, hji, hj] using hu
  let v : ℂ → ℂ := fun u ↦ readCode c (f u) i
  have hv : ContinuousOn v {u | Fresh H B (!i) u} :=
    (continuous_apply i).comp_continuousOn
      ((continuousOn_readCode c).comp hf.continuousOn fun u hu ↦ hd (hmem u hu))
  let S := range fun t : H × Bool ↦ formula t x i
  have hS : #S < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    simp only [mk_prod, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le hH (mk_le_aleph0.trans_lt aleph0_lt_continuum)
  have hvS (u : ℂ) (hu : Fresh H B (!i) u) : v u ∈ S := by
    obtain ⟨t, ht⟩ := hp _ (hmem u hu)
    exact ⟨t, by simp only [formula_coord, ht, ↓reduceIte, v, f]⟩
  have he := (h.large_fresh hH hB (!i)).eq_of_small_range (hx _) (hy _) hv hS hvS
  have hx' : f (x (!i)) = x := by
    funext j
    cases i <;> cases j <;> rfl
  have hy' : f (y (!i)) = y := by
    funext j
    cases i <;> cases j <;> simp_all [f]
  apply formula_injective h hx i
  simpa only [v, hx', hy', ha, hb, formula_coord, hi] using he

theorem formula_global (h : Good H) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (hd : region H B ⊆ domain c)
    (hp : ∀ x ∈ region H B, ∃ a : H × Bool, readCode c x = formula a x) :
    ∃ a : H × Bool, EqOn (readCode c) (formula a) (region H B) := by
  obtain ⟨x, hx⟩ := (h.dense_region hH hB).nonempty
  obtain ⟨a, ha⟩ := hp x hx
  refine ⟨a, ?_⟩
  intro y hy
  let z : Plane := fun i ↦ if i then x i else y i
  have hz : z ∈ region H B := by
    intro i
    cases i
    · exact hy false
    · exact hx true
  obtain ⟨b, hb⟩ := hp z hz
  obtain ⟨d, hd'⟩ := hp y hy
  have hab := formula_slice h hH hB hd hp hx hz ha hb (i := true) rfl
  have hbd := formula_slice h hH hB hd hp hz hy hb hd' (i := false) rfl
  rwa [hab, hbd]

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_005

-- Source: TbeOp2656/Stage.lean
section _Consolidated_006

/-!
# Meeting one request in the orbit construction

An open-set request supplies a generator in a prescribed label fibre. A code request
either settles the formula on the whole fresh region or puts a counterexample into the
kernel, excluding its image if necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

/-- A nonempty basic open set. -/
abbrev Window := {U : Base // U.val.Nonempty}

/-- Each open-set request is repeated continuum many times. -/
abbrev Request := Code ⊕ (Window × (Label × Label) × ℝ)

/-- One generator and at most one additional point to avoid. -/
abbrev Move := Motion × Option Plane

/-- The forbidden set contributed by a move. -/
def ban (m : Move) : Set Plane := {y | m.2 = some y}

/-- The orbit avoids the chosen ordered pairs. -/
def Avoid (H : Subgroup Motion) (B : Set Plane) : Prop := ∀ g ∈ H, pt g ∉ B

/-- A code gives a map from the label kernel to the group. -/
def Represents (c : Code) (K : Subgroup Motion) : Prop :=
  ∀ g ∈ K, g.2 = 1 → ∃ h ∈ K, Describes c (pt g) (pt h)

/-- Any such map has a single formula. -/
def Resolved (c : Code) (K : Subgroup Motion) : Prop :=
  Represents c K → ∃ a : K × Bool, ∀ g ∈ K, g.2 = 1 → readCode c (pt g) = formula a (pt g)

/-- Conditions on the final group that a single move must guarantee. -/
def Meets (r : Request) (H : Subgroup Motion) (m : Move) : Prop :=
  match r with
  | .inl c => ∀ K : Subgroup Motion, H ≤ K → m.1 ∈ K → Good K → Avoid K (ban m) → Resolved c K
  | .inr p => pt m.1 ∈ p.1.val.val ∧ m.1.2 = p.2.1 ∧ m.1 ≠ 1 ∧
      ∀ a ∈ H, a ≠ 1 → m.1 * a ≠ a * m.1

/-- The inductive invariant immediately after a step. -/
def Valid (H : Subgroup Motion) (B : Set Plane) (m : Move) : Prop :=
  Good (Subgroup.closure (insert m.1 (H : Set Motion))) ∧
  Avoid (Subgroup.closure (insert m.1 (H : Set Motion))) (B ∪ ban m)

variable {H : Subgroup Motion} {B : Set Plane} {c : Code}

theorem ban_none (g : Motion) : ban (g, none) = ∅ := by ext; simp only [ban, reduceCtorEq,
    ofPred_false, mem_empty_iff_false]

theorem ban_some (g : Motion) (x : Plane) : ban (g, some x) = {x} := by
  ext
  simp only [ban, Option.some.injEq, ofPred_eq_eq_singleton', mem_singleton_iff, eq_comm]

theorem region_misses {x : Plane} (hx : x ∈ region H B) : ∀ g ∈ H, act g x ∉ B :=
  fun g hg he ↦ (hx false).2.2 g hg _ he rfl

theorem valid_none (g : Motion) (h : Good (Subgroup.closure (insert g (H : Set Motion))))
    (ha : Avoid (Subgroup.closure (insert g (H : Set Motion))) B) :
    Valid H B (g, none) := by
  simpa only [Valid, ban_none, union_empty] using And.intro h ha

theorem stage_open (h : Good H) (ha : Avoid H B) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (w : Window) (d : Label × Label) (i : ℝ) :
    ∃ m, Valid H B m ∧ Meets (.inr (w, d, i)) H m := by
  obtain ⟨x, hx, hmem⟩ := (h.dense_region hH hB).exists_mem_open
    ((TopologicalSpace.isBasis_countableBasis Plane).isOpen w.val.property) w.property
  obtain ⟨g, he, hd, hg, hga, hgc⟩ := h.extend hH hB ha hx (region_misses hx) d
  refine ⟨(g, none), valid_none g hg hga, he.symm ▸ hmem, hd, ?_, hgc⟩
  intro eg
  change g = 1 at eg
  rw [eg, pt_one] at he
  rw [← he] at hx
  exact (hx false).2.1 1 H.one_mem (frac_one _ _)

theorem stage_code (h : Good H) (ha : Avoid H B) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (c : Code) : ∃ m, Valid H B m ∧ Meets (.inl c) H m := by
  by_cases hd : region H B ⊆ domain c
  swap
  · obtain ⟨x, hx, hn⟩ := not_subset.mp hd
    obtain ⟨g, he, hg, h', ha', -⟩ := h.extend hH hB ha hx (region_misses hx) 1
    refine ⟨(g, none), valid_none g h' ha', ?_⟩
    intro K _ hmem _ _ hr
    obtain ⟨a, -, had⟩ := hr g hmem hg
    exact (hn ⟨pt a, he ▸ had⟩).elim
  by_cases hp : ∀ x ∈ region H B, ∃ a : H × Bool, readCode c x = formula a x
  · obtain ⟨a, hs⟩ := formula_global h hH hB hd hp
    have he : Subgroup.closure (insert (1 : Motion) (H : Set Motion)) = H := by
      rw [insert_eq_of_mem H.one_mem, Subgroup.closure_eq]
    refine ⟨(1, none), valid_none 1 (by rwa [he]) (by rwa [he]), ?_⟩
    intro K hle _ hk _ hr
    let b : K × Bool := (⟨a.1.val, hle a.1.property⟩, a.2)
    refine ⟨b, ?_⟩
    intro g hg hg'
    obtain ⟨y, -, hy⟩ := hr g hg hg'
    have hcont : ContinuousAt (formula b) (pt g) := by
      unfold formula
      split
      · exact continuousAt_act _ (hk.den_pt b.1.property hg)
      · exact continuousAt_const
    exact readCode_eq_of_dense (h.dense_region hH hB) hd hs ⟨_, hy⟩ hcont
  push Not at hp
  obtain ⟨x, hx, hn⟩ := hp
  let y := readCode c x
  have hy : Avoid H (insert y B) := by
    intro g hg
    rintro (he | hb)
    · exact hn (⟨g, hg⟩, false) he.symm
    exact ha g hg hb
  have hmiss : ∀ g ∈ H, act g x ∉ insert y B := by
    intro g hg
    rintro (he | hb)
    · exact hn (⟨g, hg⟩, true) he.symm
    exact region_misses hx g hg hb
  have hcard : #↥(insert y B) < 𝔠 := mk_insert_le.trans_lt (add_lt_of_lt
    aleph0_lt_continuum.le hB (one_lt_aleph0.trans aleph0_lt_continuum))
  obtain ⟨g, he, hg, h', ha', -⟩ := h.extend hH hcard hy hx hmiss 1
  refine ⟨(g, some y), ⟨h', ?_⟩, ?_⟩
  · rw [ban_some, union_comm, singleton_union]
    exact ha'
  intro K _ hmem _ hak hr
  obtain ⟨a, hka, had⟩ := hr g hmem hg
  rw [he] at had
  exact (hak a hka (by rw [ban_some]; exact mem_singleton_iff.mpr had.read_eq.symm)).elim

theorem stage (h : Good H) (ha : Avoid H B) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (r : Request) : ∃ m, Valid H B m ∧ Meets r H m := by
  rcases r with c | ⟨w, d, i⟩
  · exact stage_code h ha hH hB c
  · exact stage_open h ha hH hB w d i

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_006

-- Source: TbeOp2656/Recursion.lean
section _Consolidated_007

/-!
# Well-ordered construction of the orbit group

We store one generator and at most one exclusion per stage. At a limit every group
element and every exclusion under consideration occur together at an earlier stage.
Only proper initial segments must have cardinality below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open TopologicalSpace

theorem mk_request : #Request ≤ 𝔠 := by
  have : Countable Base := (countable_countableBasis Plane).to_subtype
  have : Countable Label := inferInstanceAs (Countable ℤ)
  simp only [Request, mk_sum, lift_id, mk_prod, mk_real]
  have ha := aleph0_lt_continuum.le
  have hw : #Window ≤ 𝔠 := mk_le_aleph0.trans ha
  have hd : #Label ≤ 𝔠 := mk_le_aleph0.trans ha
  exact add_le_of_le ha mk_code (mul_le_of_le ha hw
    (mul_le_of_le ha (mul_le_of_le ha hd hd) le_rfl))

/-- Index all the requests by their initial ordinal. -/
abbrev Index := NovakRecursion.Index #Request

/-- A well-ordering of the requests. -/
def request : Index ≃ Request := (Cardinal.eq.mp (mk_ord_toType #Request)).some

theorem small_initial (i : Index) : #(Iio i) < 𝔠 :=
  (NovakRecursion.cardinal_initial #Request i).trans_le mk_request

/-- The subgroup generated by a set of stages. -/
def groupAt (f : Index → Move) (s : Set Index) : Subgroup Motion :=
  Subgroup.closure ((fun i ↦ (f i).1) '' s)

/-- The points excluded by a set of stages. -/
def bans (f : Index → Move) (s : Set Index) : Set Plane :=
  {x | ∃ i ∈ s, x ∈ ban (f i)}

variable {f : Index → Move} {s t : Set Index} {i : Index}

theorem groupAt_mono (h : s ⊆ t) : groupAt f s ≤ groupAt f t :=
  Subgroup.closure_mono (image_mono h)

theorem mem_groupAt (f : Index → Move) (h : i ∈ s) : (f i).1 ∈ groupAt f s :=
  Subgroup.subset_closure ⟨i, h, rfl⟩

theorem small_groupAt (f : Index → Move) (i : Index) : #(groupAt f (Iio i)) < 𝔠 :=
  small_closure (mk_image_le.trans_lt (small_initial i))

theorem small_bans (f : Index → Move) (i : Index) : #(bans f (Iio i)) < 𝔠 := by
  have hs : bans f (Iio i) ⊆ (fun j ↦ (f j).2.getD 0) '' Iio i := by
    rintro x ⟨j, hj, hx⟩
    change (f j).2 = some x at hx
    exact ⟨j, hj, by simp only [hx, Option.getD_some]⟩
  exact (mk_le_mk_of_subset hs).trans_lt (mk_image_le.trans_lt (small_initial i))

theorem groupAt_step (f : Index → Move) (i : Index) :
    groupAt f (Iic i) = Subgroup.closure (insert (f i).1 (groupAt f (Iio i) : Set Motion)) := by
  have hle : groupAt f (Iio i) ≤ groupAt f (Iic i) := groupAt_mono Iio_subset_Iic_self
  apply le_antisymm
  · unfold groupAt
    rw [← insert_Iio, image_insert_eq]
    exact Subgroup.closure_mono (insert_subset_insert Subgroup.subset_closure)
  · exact (Subgroup.closure_le _).mpr (insert_subset (mem_groupAt f self_mem_Iic) hle)

theorem bans_step (f : Index → Move) (i : Index) :
    bans f (Iic i) = bans f (Iio i) ∪ ban (f i) := by
  rw [← insert_Iio]
  ext x
  simp only [bans, mem_ofPred_eq, mem_insert_iff, mem_union]
  constructor
  · rintro ⟨j, rfl | hj, h⟩
    · exact Or.inr h
    exact Or.inl ⟨j, hj, h⟩
  rintro (⟨j, hj, h⟩ | h)
  · exact ⟨j, Or.inr hj, h⟩
  exact ⟨i, Or.inl rfl, h⟩

theorem earlier (hs : s.Nonempty) {g : Motion} (hg : g ∈ groupAt f s) :
    ∃ i ∈ s, g ∈ groupAt f (Iic i) := by
  have step {x y : Motion} (hx : x ∈ (fun j ↦ (f j).1) '' s)
      (hy : ∃ i ∈ s, y ∈ groupAt f (Iic i)) :
      ∃ i ∈ s, x ∈ groupAt f (Iic i) ∧ y ∈ groupAt f (Iic i) := by
    obtain ⟨i, hi, rfl⟩ := hx
    obtain ⟨j, hj, hj'⟩ := hy
    rcases le_total i j with hij | hji
    · exact ⟨j, hj, mem_groupAt f hij, hj'⟩
    · exact ⟨i, hi, mem_groupAt f self_mem_Iic, groupAt_mono (Iic_subset_Iic.mpr hji) hj'⟩
  induction hg using Subgroup.closure_induction_left with
  | one => exact ⟨_, hs.choose_spec, (groupAt f _).one_mem⟩
  | mul_left _ hx _ _ ih =>
    obtain ⟨i, hi, hx', hy⟩ := step hx ih
    exact ⟨i, hi, (groupAt f _).mul_mem hx' hy⟩
  | inv_mul_cancel _ hx _ _ ih =>
    obtain ⟨i, hi, hx', hy⟩ := step hx ih
    exact ⟨i, hi, (groupAt f _).mul_mem ((groupAt f _).inv_mem hx') hy⟩

theorem accumulated
    (h : ∀ i ∈ s, Valid (groupAt f (Iio i)) (bans f (Iio i)) (f i)) :
    Good (groupAt f s) ∧ Avoid (groupAt f s) (bans f s) := by
  have hv (i : Index) (hi : i ∈ s) :
      Good (groupAt f (Iic i)) ∧ Avoid (groupAt f (Iic i)) (bans f (Iic i)) := by
    rw [groupAt_step, bans_step]
    exact h i hi
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp only [Good, groupAt, image_empty, Subgroup.closure_empty, Subgroup.mem_bot, ne_eq,
      Bool.forall_bool, forall_eq, den_one, one_ne_zero, not_false_eq_true, not_true_eq_false,
      frac_one, imp_self, and_self, Avoid, bans, mem_empty_iff_false, false_and, exists_false,
      ofPred_false, implies_true]
  constructor
  · intro g hg
    obtain ⟨i, hi, hgi⟩ := earlier hs hg
    exact (hv i hi).1 g hgi
  intro g hg
  rintro ⟨j, hj, hj'⟩
  obtain ⟨i, hi, hgi⟩ := earlier hs hg
  rcases le_total i j with hij | hji
  · exact (hv j hj).2 g (groupAt_mono (Iic_subset_Iic.mpr hij) hgi) ⟨j, self_mem_Iic, hj'⟩
  exact (hv i hi).2 g hgi ⟨j, hji, hj'⟩

/-- At every stage with a valid history, there is a suitable next move. -/
theorem next_move (i : Index) (f : Index → Move) :
    ∃ m, (∀ j < i, Valid (groupAt f (Iio j)) (bans f (Iio j)) (f j)) →
      Valid (groupAt f (Iio i)) (bans f (Iio i)) m ∧ Meets (request i) (groupAt f (Iio i)) m := by
  by_cases hv : ∀ j < i, Valid (groupAt f (Iio j)) (bans f (Iio j)) (f j)
  · obtain ⟨hg, hb⟩ := accumulated (s := Iio i) hv
    obtain ⟨m, hm⟩ := stage hg hb (small_groupAt f i) (small_bans f i) (request i)
    exact ⟨m, fun _ ↦ hm⟩
  exact ⟨default, fun h ↦ (hv h).elim⟩

/-- Extend a history by irrelevant default values off the initial segment. -/
def history (i : Index) (old : ∀ j, j < i → Move) (j : Index) : Move :=
  if hj : j < i then old j hj else default

/-- The sequence of generators and exclusions. -/
def moves : Index → Move :=
  wellFounded_lt.fix fun i old ↦ (next_move i (history i old)).choose

theorem groupAt_congr {f g : Index → Move} (he : EqOn f g s) :
    groupAt f s = groupAt g s := by
  unfold groupAt
  rw [image_congr (show EqOn (fun i ↦ (f i).1) (fun i ↦ (g i).1) s from
    fun i hi ↦ congrArg Prod.fst (he hi))]

theorem bans_congr {f g : Index → Move} (he : EqOn f g s) : bans f s = bans g s := by
  ext x
  exact exists_congr fun i ↦ and_congr_right fun hi ↦ by rw [he hi]

theorem moves_spec (i : Index) :
    Valid (groupAt moves (Iio i)) (bans moves (Iio i)) (moves i) ∧
    Meets (request i) (groupAt moves (Iio i)) (moves i) := by
  induction i using (wellFounded_lt (α := Index)).induction with
  | h i ih =>
    let f := history i (fun j _ ↦ moves j)
    have he : EqOn f moves (Iio i) := fun j hj ↦ dite_eq_left (show j < i from hj)
    have hm : moves i = (next_move i f).choose := by rw [moves, WellFounded.fix_eq]; rfl
    have h := (next_move i f).choose_spec (by
      intro j hj
      have he' := he.mono (Iio_subset_Iio hj.le)
      rw [groupAt_congr he', bans_congr he', he hj]
      exact (ih j hj).1)
    rwa [← hm, groupAt_congr he, bans_congr he] at h

/-- The final subgroup of motions. -/
def orbitGroup := groupAt moves univ

theorem orbit_valid : Good orbitGroup ∧ Avoid orbitGroup (bans moves univ) :=
  accumulated fun i _ ↦ (moves_spec i).1

theorem resolved (c : Code) : Resolved c orbitGroup := by
  obtain ⟨i, hi⟩ := request.surjective (.inl c)
  have h := (moves_spec i).2
  rw [hi] at h
  exact h orbitGroup (groupAt_mono (subset_univ _)) (mem_groupAt _ (mem_univ _))
    orbit_valid.1 (fun g hg hb ↦ orbit_valid.2 g hg ⟨i, mem_univ _, hb⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end
end _Consolidated_007
