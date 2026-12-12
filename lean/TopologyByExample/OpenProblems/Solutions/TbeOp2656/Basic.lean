/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Cardinality
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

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
  simp [num]

@[simp] theorem den_one (i : Bool) (x : ℂ) : den 1 i x = 1 := by
  simp [den]

@[simp] theorem frac_one (i : Bool) (x : ℂ) : frac 1 i x = x := by
  simp [frac]

@[simp] theorem act_one (x : Plane) : act 1 x = x := by
  ext i
  simp [act]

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
  simpa [den] using hx

theorem cofinite_free {g : Motion} {i : Bool} (hd : den g i 0 ≠ 0)
    (hg : g ≠ 1 → frac g i 0 ≠ 0) :
    ∀ᶠ x in cofinite, den g i x ≠ 0 ∧ (g ≠ 1 → frac g i x ≠ x) := by
  by_cases he : g = 1
  · simp [he]
  have hn : num g i 0 ≠ 0 := fun h ↦ hg he (by simp [frac, h])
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
