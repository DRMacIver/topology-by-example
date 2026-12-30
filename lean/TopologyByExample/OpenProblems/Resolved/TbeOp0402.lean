/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Operators.DyadicStepFunctions
import TopologyByExample.OpenProblems.Resolved.UltrafilterOperators
import TopologyByExample.Theorems.Banach.Reflexivity.Stable
import TopologyByExample.Theorems.DiamondArrays
public import TopologyByExample.Axioms.Independence.Diamond
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Separation.DisjointCover
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Grothendieck and Nikodým under diamond

Under Jensen's diamond principle, the two universal implications in Questions 8
and 9 of Koszmider both fail. These are the negative consistency directions of
TBE-OP-0402 and TBE-OP-3041. The positive consistency questions are left open.

We use the sign tests of Sobota and Zdomskyy, *Construction under Martin's axiom of
a Boolean algebra with the Grothendieck property but without the Nikodym property*
(arXiv:2312.16155). The proof here constructs the algebra from diamond.

* On the binary product with fair coin measure, write `L i` for the integral of
  the i-th sign on a set multiplied by i. We keep countable algebras of Borel
  sets containing all clopens. On a good algebra arbitrary finite lists of sets
  have arbitrarily large cutoffs n such that above n the scaled integrals are
  uniformly small even after restricting each set by any test on the first n bits.
* The key step is to enlarge a small set while avoiding another small set and
  keeping all the scaled integrals small. In a cylinder almost contained in a
  prescribed region, minimize the sum of squared sign integrals over a finite
  block of coordinates. Toggling a single cell shows the minimizing correction
  nearly contains the negative region of the normalized residual polynomial and
  avoids its positive region. The second and fourth moments contradict a large
  residual. Small mass handles the lower coordinates and goodness the higher ones.
* A task specifies a finitely additive cost dominating the coin measure, and
  arbitrarily cheap disjoint pairs avoiding any previously reserved set of
  sufficiently low cost. We adjoin countably many disjoint sets, each separating
  arbitrarily late pairs. Each step protects all previous cutoffs with summable
  errors. Diamond lets us anticipate every task on the final algebra.
* A quotient onto the convergent sequences would give bounded weak-star null
  functionals realizing all finite sign patterns. Such functionals have large
  values on arbitrarily cheap sets, where cost is the coin measure plus an
  ultralimit of the variations. A pair nearly maximizing the absolute difference
  at small cost continues to have a large value on any cheap separator oriented
  toward the larger absolute value. Otherwise adding the rest of the separator to
  the opposite member of the pair would increase the difference. The task gives
  disjoint separators, one of which must be cheap, contrary to weak-star nullity.
* On the Stone space, the functionals defined by the scaled signs witness both
  failures. Clopen approximation on the binary product gives countable type.

The finite sign-pattern argument and passage from a quotient to functionals
adapt `DisjointLarge` and `UltrafilterOperators` by Claude Opus 5.6 (Anthropic's
AI model) under the direction of Deklan Webster. The earlier sign-test and
variation reductions by Codex under the same direction informed this proof.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0402

open Set Filter Topology MeasureTheory Opit2Ch38To55 DyadicSteps BetaNatOperators
open scoped _root_.OnePoint

noncomputable section

private abbrev X := ℕ → Bool
private abbrev m := DyadicSteps.coins
private abbrev P := @Measure.real X _ m

private def Mask (k : ℕ) (A : Set X) :=
  ∀ x y : X, initial k x = initial k y → x ∈ A → y ∈ A

private theorem Mask.mono {k l : ℕ} {A : Set X} (h : Mask k A) (hl : k ≤ l) : Mask l A :=
  fun x y he ↦ h x y (funext fun i ↦ congrFun he ⟨i, i.isLt.trans_le hl⟩)

private theorem mask_iff (k : ℕ) (A : Set X) :
    Mask k A ↔ ∃ B, A = initial k ⁻¹' B := by
  refine ⟨fun h ↦ ⟨initial k '' A, subset_antisymm (subset_preimage_image _ _) ?_⟩, ?_⟩
  · rintro y ⟨x, hx, he⟩
    exact h _ _ he hx
  rintro ⟨B, rfl⟩ x y h hx
  exact show initial k y ∈ B from h ▸ (show initial k x ∈ B from hx)

private theorem Mask.cl {k : ℕ} {A : Set X} (h : Mask k A) : IsClopen A := by
  obtain ⟨B, rfl⟩ := (mask_iff _ _).mp h
  exact isClopen_cylinder _ _

private theorem masks_finite (k : ℕ) : {A | Mask k A}.Finite :=
  (finite_range (fun B : Set (Fin k → Bool) ↦ initial k ⁻¹' B)).subset
    fun _ ha ↦ let ⟨B, he⟩ := (mask_iff _ _).mp ha; ⟨B, he.symm⟩

private theorem integ (f : C(X, ℝ)) (A : Set X) : IntegrableOn f A m :=
  (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)).integrableOn

private def Q (A : Set X) : C(X, ℝ) →ₗ[ℝ] ℝ where
  toFun f := ∫ x in A, f x ∂m
  map_add' f g := integral_add (integ f A) (integ g A)
  map_smul' c f := integral_smul c f

private theorem Q_one (A : Set X) : Q A 1 = P A := by
  change (∫ _ in A, (1 : ℝ) ∂m) = _
  rw [setIntegral_const, smul_eq_mul, mul_one]

private theorem Q_union {A B : Set X} (h : Disjoint A B) (hb : MeasurableSet B) (f : C(X, ℝ)) :
    Q (A ∪ B) f = Q A f + Q B f :=
  setIntegral_union h hb (integ f A) (integ f B)

private theorem Q_mono {A : Set X} (ha : MeasurableSet A) {f g : C(X, ℝ)}
    (h : ∀ x ∈ A, f x ≤ g x) : Q A f ≤ Q A g :=
  integral_mono_ae (integ f A) (integ g A) ((ae_restrict_mem ha).mono h)

private def r (i : ℕ) : C(X, ℝ) :=
  ⟨fun x ↦ sg (x i), (continuous_of_discreteTopology (f := sg)).comp (continuous_apply i)⟩

private theorem corr_le (A : Set X) (i : ℕ) : |Q A (r i)| ≤ P A := by
  change |∫ x in A, sg (x i) ∂m| ≤ _
  rw [← Real.norm_eq_abs]
  refine (norm_integral_le_integral_norm _).trans ?_
  simp only [Real.norm_eq_abs, abs_sg, setIntegral_const, smul_eq_mul, mul_one, le_refl]

private def flipBit (i : ℕ) (x : X) (j : ℕ) := if j = i then !(x j) else x j

private theorem Q_flip {A : Set X} {k i : ℕ} (ha : Mask k A) (hi : k ≤ i)
    (f g : C(X, ℝ)) (he : ∀ x, f (flipBit i x) = g x) : Q A f = Q A g := by
  let t (j : ℕ) (b : Bool) := if j = i then !b else b
  have ht (j) : Measurable (t j) := .of_discrete
  have hcoin (j) : Measure.map (t j) coin = coin := by
    rw [coin, Measure.map_smul _ (ht j).aemeasurable, Measure.map_add _ _ (ht j),
      Measure.map_dirac, Measure.map_dirac]
    by_cases hj : j = i <;> simp [t, hj, add_comm]
  have hmap : Measure.map (flipBit i) m = m := by
    change Measure.map (fun (x : X) j ↦ t j (x j)) _ = _
    rw [m, coins, Measure.infinitePi_map_pi _ ht]
    simp_rw [hcoin]
  have hpre : flipBit i ⁻¹' A = A := by
    ext x
    have h : initial k (flipBit i x) = initial k x := by
      ext j
      exact ite_eq_right (j.isLt.trans_le hi).ne
    exact ⟨ha _ _ h, ha _ _ h.symm⟩
  have hm : Measurable (flipBit i) := Measurable.of_eval fun j ↦
    (ht j).comp (measurable_pi_apply (X := fun _ : ℕ ↦ Bool) j)
  have h := setIntegral_map (μ := m) ha.cl.isOpen.measurableSet
    f.continuous.aestronglyMeasurable hm.aemeasurable
  simp_rw [hmap, hpre, he] at h
  exact h

private theorem corr_zero {A : Set X} {k i : ℕ} (ha : Mask k A) (hi : k ≤ i) :
    Q A (r i) = 0 := by
  have h := Q_flip ha hi (r i) (-r i) (fun x ↦ by
    change sg (flipBit i x i) = - sg (x i)
    simp [flipBit, sg_not])
  rw [map_neg] at h
  linarith

private def poly (I : Finset ℕ) (a : ℕ → ℝ) : C(X, ℝ) := ∑ i ∈ I, a i • r i

private theorem moments {A : Set X} {k : ℕ} (ha : Mask k A)
    (I : Finset ℕ) (a : ℕ → ℝ) (hI : ∀ i ∈ I, k ≤ i) :
    Q A (poly I a) = 0 ∧ Q A (poly I a ^ 2) = P A * ∑ i ∈ I, a i ^ 2 ∧
      Q A (poly I a ^ 4) ≤ 3 * P A * (∑ i ∈ I, a i ^ 2) ^ 2 := by
  induction I using Finset.induction_on with
  | empty => simp [poly]
  | @insert j I hj ih =>
    obtain ⟨h₁, h₂, h₄⟩ := ih (fun i hi ↦ hI i (Finset.mem_insert_of_mem hi))
    let f := poly I a
    let g := a j • r j
    have hf (x : X) : f (flipBit j x) = f x := by
      simp only [f, poly, ContinuousMap.sum_apply, ContinuousMap.smul_apply]
      exact Finset.sum_congr rfl fun i hi ↦ by
        have hij : i ≠ j := by rintro rfl; contradiction
        simp [r, flipBit, hij]
    have hg (x : X) : g (flipBit j x) = -g x := by simp [g, r, flipBit, sg_not]
    have hg2 : g ^ 2 = a j ^ 2 • (1 : C(X, ℝ)) := by
      ext x
      change (a j * sg (x j)) ^ 2 = a j ^ 2 * 1
      rw [mul_pow, sq (sg _), sg_mul_self]
    have hm (d : ℕ) : Q A ((g + f) ^ d) = Q A ((-g + f) ^ d) := by
      apply Q_flip ha (hI j (Finset.mem_insert_self _ _))
      intro x
      simp [hg, hf]
    have hs : poly (insert j I) a = g + f := Finset.sum_insert hj
    rw [hs, Finset.sum_insert hj]
    change Q A f = 0 at h₁
    change Q A (f ^ 2) = _ at h₂
    change Q A (f ^ 4) ≤ _ at h₄
    have hq : Q A (g ^ 2) = a j ^ 2 * P A := by rw [hg2, map_smul, Q_one, smul_eq_mul]
    have hq' : Q A (g ^ 4) = a j ^ 4 * P A := by
      rw [show g ^ 4 = g ^ 2 * g ^ 2 by ring, hg2, smul_mul_assoc, one_mul, map_smul,
        map_smul, Q_one, smul_eq_mul, smul_eq_mul]
      ring
    have hq'' : Q A (g ^ 2 * f ^ 2) = a j ^ 2 * Q A (f ^ 2) := by
      rw [hg2, smul_mul_assoc, one_mul, map_smul, smul_eq_mul]
    refine ⟨?_, ?_, ?_⟩
    · rw [map_add, h₁, show g = a j • r j from rfl, map_smul,
        corr_zero ha (hI j (Finset.mem_insert_self _ _)), smul_zero, add_zero]
    · have h := congrArg (Q A) (show (g + f) ^ 2 + (-g + f) ^ 2 =
          g ^ 2 + g ^ 2 + (f ^ 2 + f ^ 2) by ring)
      simp only [map_add, ← hm, hq, h₂] at h
      linarith
    · have h := congrArg (Q A) (show (g + f) ^ 4 + (-g + f) ^ 4 =
          (2 : ℝ) • g ^ 4 + (12 : ℝ) • (g ^ 2 * f ^ 2) + (2 : ℝ) • f ^ 4 by
            ext x
            simp only [ContinuousMap.add_apply, ContinuousMap.neg_apply, ContinuousMap.pow_apply,
              ContinuousMap.smul_apply, ContinuousMap.mul_apply, smul_eq_mul]
            ring)
      simp only [map_add, map_smul, smul_eq_mul, ← hm, hq', hq'', h₂] at h
      linarith [mul_nonneg (show 0 ≤ P A from measureReal_nonneg) (show 0 ≤ a j ^ 4 by positivity)]

private theorem Q_small {A D : Set X} (ha : MeasurableSet A) (f : C(X, ℝ))
    (hs : A ⊆ D) (h : Q D (f ^ 2) ≤ P D) {t : ℝ} (ht : 0 < t)
    (hp : P A ≤ P D * t ^ 2) : Q A f ≤ P D * t := by
  have hq : Q A (f ^ 2) ≤ P D := by
    refine le_trans ?_ h
    have hu := Q_union (disjoint_sdiff_left (s := A) (t := D)) ha (f ^ 2)
    rw [sdiff_union_of_subset hs] at hu
    rw [hu]
    exact le_add_of_nonneg_left (integral_nonneg fun x ↦ by
      rw [ContinuousMap.pow_apply]; exact sq_nonneg _)
  have hq'' : Q A ((2 * t) • f) ≤ Q A ((t ^ 2) • (f ^ 2) + (1 : C(X, ℝ))) :=
    Q_mono ha fun x _ ↦ by
      simp only [ContinuousMap.smul_apply, smul_eq_mul, ContinuousMap.add_apply,
        ContinuousMap.pow_apply, ContinuousMap.one_apply]
      nlinarith [sq_nonneg (t * f x - 1)]
  rw [map_smul, map_add, map_smul, Q_one, smul_eq_mul, smul_eq_mul] at hq''
  nlinarith [mul_le_mul_of_nonneg_left hq (sq_nonneg t)]

private theorem Q_neg {D : Set X} (hd : MeasurableSet D) (f : C(X, ℝ)) (h : Q D f = 0)
    (h₂ : Q D (f ^ 2) = P D) (h₄ : Q D (f ^ 4) ≤ 3 * P D) :
    Q D (f ⊓ 0) ≤ -(P D / 32) := by
  have hq : Q D ((32 : ℝ) • (f ⊓ 0)) ≤
      Q D ((16 : ℝ) • f - (4 : ℝ) • (f ^ 2) + f ^ 4) := by
    refine Q_mono hd fun x _ ↦ ?_
    simp only [ContinuousMap.inf_apply, ContinuousMap.zero_apply,
      ContinuousMap.add_apply, ContinuousMap.sub_apply, ContinuousMap.smul_apply,
      ContinuousMap.pow_apply, smul_eq_mul]
    have aux (a : ℝ) (ha : 0 ≤ a) : 0 ≤ 16 * a - 4 * a ^ 2 + a ^ 4 := by
      rcases le_total a 4 with he | he
      · nlinarith [mul_nonneg ha (sub_nonneg.mpr he), show 0 ≤ a ^ 4 by positivity]
      · nlinarith [mul_nonneg (sq_nonneg a) (show 0 ≤ a ^ 2 - 4 by nlinarith)]
    rcases le_total (f x) 0 with hx | hx
    · rw [min_eq_left hx]; linarith [aux (-f x) (by linarith)]
    · rw [min_eq_right hx]; linarith [aux (f x) hx]
  simp only [map_add, map_sub, map_smul, smul_eq_mul] at hq
  linarith

private theorem Q_min {D R C : Set X} (hd : MeasurableSet D) (hr : MeasurableSet R)
    (hc : MeasurableSet C) (hcr : C ⊆ R) (hrd : R ⊆ D)
    {f : C(X, ℝ)} (h : Q D (f ^ 2) ≤ P D) {t : ℝ} (ht : 0 < t)
    (hp : P (D \ R) ≤ P D * t ^ 2)
    (hu : ∀ᵐ x ∂m, x ∈ C → f x ≤ t) (hl : ∀ᵐ x ∂m, x ∈ R \ C → -t ≤ f x) :
    Q C f ≤ Q D (f ⊓ 0) + 2 * P D * t := by
  let g := f ⊓ 0
  have hsq : Q D ((-g) ^ 2) ≤ P D := by
    refine le_trans ?_ h
    apply Q_mono hd
    intro x _
    simp only [g, ContinuousMap.pow_apply,
      ContinuousMap.inf_apply, ContinuousMap.zero_apply, neg_sq]
    rcases le_total (f x) 0 with h | h
    · rw [min_eq_left h]
    · rw [min_eq_right h]; nlinarith
  have hdiff := Q_small (hd.diff hr) (-g) (sdiff_subset) hsq ht hp
  rw [map_neg] at hdiff
  have h₁ : Q C f ≤ Q C (g + t • (1 : C(X, ℝ))) := by
    refine integral_mono_ae (integ _ _) (integ _ _) ?_
    filter_upwards [ae_restrict_mem hc, ae_restrict_of_ae hu] with x hx hux
    simp [g]
    grind
  have h₂ : Q (R \ C) 0 ≤ Q (R \ C) (g + t • (1 : C(X, ℝ))) := by
    refine integral_mono_ae (integ _ _) (integ _ _) ?_
    filter_upwards [ae_restrict_mem (hr.diff hc), ae_restrict_of_ae hl] with x hx hlx
    simp [g]
    grind
  have he : Q C (g + t • 1) + Q (R \ C) (g + t • 1) =
      Q R g + t * P R := by
    rw [← Q_union disjoint_sdiff_right (hr.diff hc), union_sdiff_cancel hcr, map_add,
      map_smul, Q_one, smul_eq_mul]
  have he' : Q R g + Q (D \ R) g = Q D (f ⊓ 0) := by
    rw [← Q_union disjoint_sdiff_right (hd.diff hr), union_sdiff_cancel hrd]
  have hp' : P R ≤ P D := measureReal_mono hrd
  rw [map_zero] at h₂
  nlinarith

private theorem Q_cell {n : ℕ} {x : X} {D : Set X} (hd : MeasurableSet D)
    (hc : D ⊆ initial n ⁻¹' {initial n x}) {i : ℕ} (hi : i < n) :
    Q D (r i) = P D * sg (x i) := by
  change (∫ y in D, sg (y i) ∂m) = _
  rw [← smul_eq_mul, ← setIntegral_const]
  refine setIntegral_congr_fun hd fun y hy ↦ ?_
  exact congrArg sg (congrFun (show initial n y = initial n x from hc hy) ⟨i, hi⟩)


private theorem toggle {n k : ℕ} {a : ℕ → ℝ} {x : X} {z b u : ℝ}
    (hu : 0 < u) (hb : 0 < b)
    (hmin : ∑ i ∈ Finset.Ico k n, a i ^ 2 ≤
      ∑ i ∈ Finset.Ico k n, (a i + z * (u * sg (x i))) ^ 2) (hz : z ^ 2 = 1) :
    -(n : ℝ) * u ≤ 2 * b * (z * poly (Finset.Ico k n) (fun i ↦ a i / b) x) := by
  let I := Finset.Ico k n
  have he (i : ℕ) : (a i + z * (u * sg (x i))) ^ 2 =
      a i ^ 2 + 2 * b * z * u * (a i / b * sg (x i)) + u ^ 2 := by
    rw [add_sq, mul_pow z, hz, one_mul, mul_pow, sq (sg _), sg_mul_self]
    field_simp
  simp_rw [he, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const,
    Nat.card_Ico, nsmul_eq_mul] at hmin
  have hle : ((n - k : ℕ) : ℝ) * u ^ 2 ≤ n * u ^ 2 :=
    mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.sub_le n k) (sq_nonneg _)
  simp only [poly, ContinuousMap.sum_apply, ContinuousMap.smul_apply, smul_eq_mul,
    r, ContinuousMap.coe_mk]
  apply le_of_mul_le_mul_right _ hu
  linarith

private theorem minimize {n k : ℕ} {E R : Set X} (hr : MeasurableSet R) :
    ∃ H, Mask n H ∧ ∀ b : ℝ, 0 < b →
      let f := poly (Finset.Ico k n) (fun i ↦ (Q E (r i) + Q (R ∩ H) (r i)) / b)
      ∀ᵐ x ∂m, x ∈ R → (x ∈ H → 2 * b * f x ≤ n * (1 / 2 : ℝ) ^ n) ∧
        (x ∉ H → -(n * (1 / 2 : ℝ) ^ n) ≤ 2 * b * f x) := by
  classical
  let I := Finset.Ico k n
  let W (H : Set X) (i : ℕ) := Q E (r i) + Q (R ∩ H) (r i)
  obtain ⟨H, hH, hmin⟩ := (masks_finite n).toFinset.exists_min_image
    (fun H ↦ ∑ i ∈ I, W H i ^ 2) ((masks_finite n).toFinset_nonempty.mpr
      ⟨univ, fun _ _ _ _ ↦ mem_univ _⟩)
  have hm : Mask n H := (masks_finite n).mem_toFinset.mp hH
  refine ⟨H, hm, fun b hb ↦ ?_⟩
  let D (a : Fin n → Bool) := initial n ⁻¹' {a}
  have hD (a) : Mask n (D a) := (mask_iff _ _).mpr ⟨_, rfl⟩
  have hpos : ∀ᵐ x ∂m, ∀ a, x ∈ R ∩ D a → 0 < P (R ∩ D a) := by
    refine ae_all_iff.mpr fun a ↦ ?_
    rcases (show 0 ≤ P (R ∩ D a) from measureReal_nonneg).eq_or_lt with he | he
    · apply ae_iff.mpr
      exact measure_mono_null (fun _ hh ↦ by exact of_not_not fun h ↦ hh (fun hx ↦ (h hx).elim))
        ((measureReal_eq_zero_iff (μ := m) (s := R ∩ D a)).mp he.symm)
    exact Eventually.of_forall fun _ _ ↦ he
  filter_upwards [hpos] with x hx hxr
  let a := initial n x
  have hd := (hD a).cl.isOpen.measurableSet
  have hc : MeasurableSet (R ∩ D a) := hr.inter hd
  have hn : 0 < P (R ∩ D a) := hx a ⟨hxr, rfl⟩
  have hle : P (R ∩ D a) ≤ (1 / 2 : ℝ) ^ n :=
    (measureReal_mono inter_subset_right).trans_eq (coins_cylinder _ a)
  have hnu := mul_le_mul_of_nonneg_left hle (Nat.cast_nonneg (α := ℝ) n)
  have haux (z : ℝ) (hz : z ^ 2 = 1) (B : Set X) (hB : Mask n B)
      (he : ∀ i ∈ I, W B i = W H i + z * (P (R ∩ D a) * sg (x i))) :
      -(n : ℝ) * P (R ∩ D a) ≤ 2 * b * (z * poly I (fun i ↦ W H i / b) x) :=
    toggle hn hb ((hmin B ((masks_finite n).mem_toFinset.mpr hB)).trans_eq
      (Finset.sum_congr rfl fun i hi ↦ congrArg (· ^ 2) (he i hi))) hz
  constructor
  · intro h
    have hd' : D a ⊆ H := fun y hy ↦ hm x y (show initial n y = a from hy).symm h
    have hB : Mask n (H \ D a) := fun y z e hy ↦
      ⟨hm _ _ e hy.1, fun hz ↦ hy.2 (hD _ _ _ e.symm hz)⟩
    have hu : R ∩ (H \ D a) ∪ R ∩ D a = R ∩ H := by grind
    have hq (i : ℕ) := Q_union (A := R ∩ (H \ D a))
      (by exact disjoint_left.mpr fun _ hy hz ↦ hy.2.2 hz.2) hc (r i)
    have h' := haux (-1) (by norm_num) _ hB fun i hi ↦ by
      have hqi := hq i
      rw [hu, Q_cell (x := x) hc inter_subset_right (Finset.mem_Ico.mp hi).2] at hqi
      unfold W
      linarith
    change 2 * b * poly I (fun i ↦ W H i / b) x ≤ _
    linarith
  · intro h
    have hd' : Disjoint H (D a) := disjoint_left.mpr fun y hy hz ↦
      h (hm y x (show initial n y = a from hz) hy)
    have hB : Mask n (H ∪ D a) := fun y z e hy ↦ hy.imp (hm _ _ e) (hD _ _ _ e)
    have h' := haux 1 (by norm_num) _ hB fun i hi ↦ by
      unfold W
      rw [inter_union_distrib_left, Q_union (hd'.mono inter_subset_right inter_subset_right) hc,
        Q_cell (x := x) hc inter_subset_right (Finset.mem_Ico.mp hi).2]
      ring
    change _ ≤ 2 * b * poly I (fun i ↦ W H i / b) x
    linarith

private theorem balance {n k : ℕ} {D E R : Set X} (hm : Mask k D) (hd : 0 < P D)
    (he : MeasurableSet E) (hr : MeasurableSet R) (hrd : R ⊆ D)
    (hp : P (D \ R) ≤ P D * (1 / 256) ^ 2) (hpe : P E ≤ (P D / 256) ^ 2)
    {ε : ℝ} (hε : 0 < ε) (hn : (n : ℝ) ^ 2 * (1 / 2 : ℝ) ^ n ≤ ε / 256) :
    ∃ H, Mask n H ∧ ∀ i ∈ Finset.Ico k n, i * |Q E (r i) + Q (R ∩ H) (r i)| ≤ ε := by
  obtain ⟨H, hH, hmin⟩ := minimize (E := E) (k := k) (n := n) hr
  refine ⟨H, hH, fun i hi ↦ ?_⟩
  let I := Finset.Ico k n
  let w (j : ℕ) := Q E (r j) + Q (R ∩ H) (r j)
  let b := Real.sqrt (∑ j ∈ I, w j ^ 2)
  have hb : b ^ 2 = ∑ j ∈ I, w j ^ 2 := Real.sq_sqrt (Finset.sum_nonneg fun j _ ↦ sq_nonneg _)
  have hb₀ : 0 ≤ b := Real.sqrt_nonneg _
  have hw : |w i| ≤ b := by
    have h := Finset.single_le_sum (f := fun j ↦ w j ^ 2) (fun j _ ↦ sq_nonneg _) hi
    nlinarith [sq_abs (w i)]
  by_contra! h
  have hin : (i : ℝ) ≤ n := by exact_mod_cast (Finset.mem_Ico.mp hi).2.le
  have hnb : ε < n * b :=
    h.trans_le (mul_le_mul hin hw (abs_nonneg _) (Nat.cast_nonneg _))
  have hb' : 0 < b := pos_of_mul_pos_right (hε.trans hnb) (Nat.cast_nonneg _)
  have ht : n * (1 / 2 : ℝ) ^ n ≤ 2 * b * (1 / 256) := by
    have hnp : (0 : ℝ) < n := pos_of_mul_pos_left (hε.trans hnb) hb₀
    apply le_of_mul_le_mul_left _ hnp
    nlinarith
  let a j := w j / b
  let f := poly I a
  have hsum : ∑ j ∈ I, a j ^ 2 = 1 := by
    simp only [a, div_pow, ← Finset.sum_div, ← hb, div_self (by positivity : b ^ 2 ≠ 0)]
  obtain ⟨h₁, h₂, h₄⟩ := moments hm I a (fun _ hj ↦ (Finset.mem_Ico.mp hj).1)
  rw [hsum, mul_one] at h₂
  rw [hsum, one_pow, mul_one] at h₄
  have hf := (moments (A := univ) (k := 0) (fun _ _ _ _ ↦ mem_univ _) I a
    (fun _ _ ↦ Nat.zero_le _)).2.1
  have hpu : P univ = 1 := probReal_univ
  rw [hsum, mul_one] at hf
  have h₅ := Q_small he f (subset_univ _) hf.le (by positivity : 0 < P D / 256)
    (by rwa [hpu, one_mul])
  rw [hpu] at h₅
  have h₆ := Q_neg hm.cl.isOpen.measurableSet f h₁ h₂ h₄
  have h₇ := Q_min hm.cl.isOpen.measurableSet hr (hr.inter hH.cl.isOpen.measurableSet)
    inter_subset_left hrd h₂.le (by norm_num) hp
    (show ∀ᵐ x ∂m, x ∈ R ∩ H → f x ≤ 1 / 256 by
      filter_upwards [hmin b hb'] with x hx hxr
      exact le_of_mul_le_mul_left (((hx hxr.1).1 hxr.2).trans ht) (by positivity))
    (show ∀ᵐ x ∂m, x ∈ R \ (R ∩ H) → -(1 / 256) ≤ f x by
      filter_upwards [hmin b hb'] with x hx hxr
      refine le_of_mul_le_mul_left ?_ (by positivity : 0 < 2 * b)
      rw [mul_neg]
      exact (neg_le_neg ht).trans ((hx hxr.1).2 fun hh ↦ hxr.2 ⟨hxr.1, hh⟩))
  have heq : Q E f + Q (R ∩ H) f = b := by
    simp only [f, poly, map_sum, map_smul, smul_eq_mul, ← Finset.sum_add_distrib]
    calc
      _ = ∑ j ∈ I, w j ^ 2 / b := Finset.sum_congr rfl fun j _ ↦ by unfold a w; ring
      _ = b := by rw [← Finset.sum_div, ← hb]; field_simp
  linarith

private theorem toMask {A : Set X} (ha : IsClopen A) : ∃ k, Mask k A := by
  obtain ⟨k, hk⟩ := DyadicSteps.exists_level (LocallyConstant.charFn ℝ ha)
  refine ⟨k, fun x y h hx ↦ ?_⟩
  have he : A.indicator (1 : X → ℝ) x = A.indicator 1 y := hk x y h
  by_contra hn
  simp [hx, hn] at he

private theorem approx {A : Set X} (ha : MeasurableSet A) {ε : ℝ} (he : 0 < ε) :
    ∃ B, IsClopen B ∧ P (A \ B) < ε ∧ P (B \ A) < ε := by
  have hp := ENNReal.ofReal_ne_zero_iff.mpr he
  obtain ⟨F, hfa, hf, h₁⟩ := ha.exists_isClosed_sdiff_lt (measure_ne_top m A) hp
  obtain ⟨U, hau, hu, -, h₂⟩ := ha.exists_isOpen_sdiff_lt (measure_ne_top m A) hp
  choose V hv hx hsub using fun x : F ↦ isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (hau (hfa x.property)) hu
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover V (fun x ↦ (show IsClopen _ from hv x).isOpen)
    (fun x hx' ↦ mem_iUnion.mpr ⟨⟨x, hx'⟩, hx _⟩)
  exact ⟨_, isClopen_biUnion_finset (s := s) (f := V) (fun i _ ↦ hv i),
    (measureReal_mono (sdiff_subset_sdiff_right hs)).trans_lt (ENNReal.toReal_lt_of_lt_ofReal h₁),
    (measureReal_mono (sdiff_subset_sdiff_left (iUnion₂_subset fun i _ ↦ hsub i))).trans_lt
      (ENNReal.toReal_lt_of_lt_ofReal h₂)⟩

private structure Alg (A : Set (Set X)) : Prop where
  basic : ∀ U, IsClopen U → U ∈ A
  meas : ∀ U ∈ A, MeasurableSet U
  union : ∀ {U V}, U ∈ A → V ∈ A → U ∪ V ∈ A
  diff : ∀ {U V}, U ∈ A → V ∈ A → U \ V ∈ A

private theorem Alg.inter {A : Set (Set X)} (ha : Alg A) {U V}
    (hu : U ∈ A) (hv : V ∈ A) : U ∩ V ∈ A := by
  simpa using ha.diff hu (ha.diff hu hv)

private structure Cost (A : Set (Set X)) (ν : Set X → ℝ) : Prop where
  dom : ∀ U ∈ A, P U ≤ ν U
  add : ∀ {U V}, U ∈ A → V ∈ A → Disjoint U V → ν (U ∪ V) = ν U + ν V

variable {A : Set (Set X)} {ν : Set X → ℝ}

private theorem Cost.nn (h : Cost A ν) {U} (hu : U ∈ A) : 0 ≤ ν U :=
  measureReal_nonneg.trans (h.dom _ hu)

private theorem Cost.mono (h : Cost A ν) (ha : Alg A) {U V} (hu : U ∈ A) (hv : V ∈ A)
    (hs : U ⊆ V) : ν U ≤ ν V := by
  have he := h.add hu (ha.diff hv hu) disjoint_sdiff_right
  rw [union_sdiff_cancel hs] at he
  linarith [h.nn (ha.diff hv hu)]

private theorem Cost.sum (h : Cost A ν) (ha : Alg A) {ι : Type} (s : Finset ι) (f : ι → Set X)
    (hf : ∀ i ∈ s, f i ∈ A) (hd : Pairwise fun i j ↦ Disjoint (f i) (f j)) :
    (⋃ i ∈ s, f i) ∈ A ∧ ν (⋃ i ∈ s, f i) = ∑ i ∈ s, ν (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    have h₀ := ha.basic _ isClopen_empty
    have he := h.add h₀ h₀ (by simp)
    simp only [union_empty] at he
    simpa using And.intro h₀ (show ν ∅ = 0 by linarith)
  | @insert i s hi ih =>
    obtain ⟨hu, he⟩ := ih fun j hj ↦ hf j (Finset.mem_insert_of_mem hj)
    have hv := hf i (Finset.mem_insert_self _ _)
    rw [Finset.set_biUnion_insert, Finset.sum_insert hi, h.add hv hu
      (disjoint_iUnion₂_right.mpr fun j hj ↦ hd (by rintro rfl; contradiction)), he]
    exact ⟨ha.union hv hu, rfl⟩

private theorem reservoir (ha : Alg A) (h : Cost A ν) {U : Set X} (hu : U ∈ A)
    (hp : 0 < P U) {ε : ℝ} (he : 0 < ε) :
    ∃ k D, Mask k D ∧ 0 < P D ∧ ν D ≤ ε ∧ (k : ℝ) * P D ≤ ε ∧
      P (D \ U) ≤ P D / 262144 := by
  obtain ⟨B, hb, h₁, h₂⟩ := approx (ha.meas _ hu) (by positivity : 0 < P U / 1048576)
  have hpb : P U ≤ P (U \ B) + P B := by
    have hx := measureReal_union_le (μ := m) (U \ B) B
    exact (measureReal_mono (show U ⊆ U \ B ∪ B by grind)).trans hx
  obtain ⟨l, hl⟩ := toMask hb
  have hlim := tendsto_pow_const_mul_const_pow_of_lt_one 1
    (by norm_num : (0 : ℝ) ≤ 1/2) (by norm_num)
  have hlim' := (tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0 : ℝ) ≤ 1/2) (by norm_num)).mul_const (ν univ)
  rw [zero_mul] at hlim'
  obtain ⟨k, hk, hk₁, hk₂⟩ := ((eventually_ge_atTop l).and
    ((hlim.eventually (gt_mem_nhds he)).and
      (hlim'.eventually (gt_mem_nhds (by positivity : 0 < P U * ε / 8))))).exists
  let d := (1/2 : ℝ) ^ k
  let D (a : Fin k → Bool) := initial k ⁻¹' {a}
  have hm (a) : Mask k (D a) := (mask_iff _ _).mpr ⟨_, rfl⟩
  have hd : Pairwise fun a b ↦ Disjoint (D a) (D b) :=
    fun a b hab ↦ (disjoint_singleton.mpr hab).preimage _
  obtain ⟨S, rfl⟩ := (mask_iff _ _).mp (hl.mono hk)
  classical
  let s := S.toFinset
  have hs : (⋃ a ∈ s, D a) = initial k ⁻¹' S := by ext; simp [s, D]
  have hf (i) : D i ∈ A := ha.basic _ (hm i).cl
  obtain ⟨hsu, hse⟩ := h.sum ha s D (fun i _ ↦ hf i) hd
  have hle : ∑ i ∈ s, ν (D i) ≤ ν univ := by
    rw [← hse]; exact h.mono ha hsu (ha.basic _ isClopen_univ) (subset_univ _)
  have hsp := measureReal_biUnion_finset (μ := m) (s := s) (f := D)
    (fun _ _ _ _ h ↦ hd h) (fun i _ ↦ ha.meas _ (hf i))
  rw [hs] at hsp
  have hsp' := measureReal_biUnion_finset (μ := m) (s := s) (f := fun i ↦ D i \ U)
    (fun _ _ _ _ h ↦ (hd h).mono sdiff_subset sdiff_subset)
    (fun i _ ↦ (ha.meas _ (hf i)).diff (ha.meas _ hu))
  rw [show (⋃ i ∈ s, D i \ U) = (⋃ i ∈ s, D i) \ U by ext; simp; grind, hs] at hsp'
  by_contra! hn
  have aux (i) : P (D i) = d := coins_cylinder _ _
  have ht : ∀ i ∈ s, ε * P (D i) ≤ d * ν (D i) + ε * 262144 * P (D i \ U) := by
    intro i _
    by_cases hi : ν (D i) ≤ ε
    · have hz := hn k (D i) (hm i) (by rw [aux]; unfold d; positivity) hi
        (by rw [aux]; simpa [d] using le_of_lt hk₁)
      nlinarith [mul_nonneg (show 0 ≤ d by unfold d; positivity) (h.nn (hf i))]
    rw [aux]
    have hd' : 0 < d := by unfold d; positivity
    nlinarith [show 0 ≤ P (D i \ U) from measureReal_nonneg]
  have hsum := Finset.sum_le_sum ht
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum,
    ← hsp, ← hsp'] at hsum
  have hdk : d * ν univ < P U * ε / 8 := hk₂
  nlinarith [mul_le_mul_of_nonneg_left hle (by unfold d; positivity : 0 ≤ d)]

private def L (i : ℕ) (U : Set X) := i * Q U (r i)

private theorem L_union {U V : Set X} (hd : Disjoint U V) (hv : MeasurableSet V) (i : ℕ) :
    L i (U ∪ V) = L i U + L i V := by rw [L, Q_union hd hv, mul_add]; rfl

private theorem L_diff {U V : Set X} (hs : V ⊆ U) (hv : MeasurableSet V) (i : ℕ) :
    L i (U \ V) = L i U - L i V := by
  have he := L_union (U := U \ V) disjoint_sdiff_left hv i
  rw [sdiff_union_of_subset hs] at he
  exact eq_sub_of_add_eq he.symm

private theorem abs_L (i : ℕ) (U : Set X) : |L i U| = i * |Q U (r i)| := by
  rw [L, abs_mul, Nat.abs_cast]

private def Quiet (n : ℕ) (ε : ℝ) (U : Set X) :=
  ∀ H, Mask n H → ∀ i ≥ n, |L i (U ∩ H)| ≤ ε

private def Good (A : Set (Set X)) :=
  ∀ F : Set (Set X), F.Finite → F ⊆ A → ∀ ε : ℝ, 0 < ε → ∀ k : ℕ,
    ∃ n ≥ k, ∀ U ∈ F, Quiet n ε U

private theorem Cost.subadd (h : Cost A ν) (ha : Alg A) {U V} (hu : U ∈ A) (hv : V ∈ A) :
    ν (U ∪ V) ≤ ν U + ν V := by
  have he := h.add hu (ha.diff hv hu) disjoint_sdiff_right
  rw [union_sdiff_self] at he
  exact he.trans_le (add_le_add le_rfl (h.mono ha (ha.diff hv hu) hv sdiff_subset))

private theorem choose_one (ha : Alg A) (hg : Good A) (h : Cost A ν) {U : Set X}
    (hu : U ∈ A) {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ E ∈ A, ∀ F ∈ A, ν E ≤ δ → ν F ≤ δ → Disjoint E F →
      ∃ B ∈ A, E ∩ U ⊆ B ∧ B ⊆ U ∧ Disjoint B F ∧ ν B ≤ ε ∧ ∀ i, |L i B| ≤ ε := by
  by_cases hp : 0 < P U
  · obtain ⟨k, D, hm, hd, hdν, hkd, hup⟩ := reservoir ha h hu hp (half_pos he)
    let δ := min (min (P D) (P D / 262144)) (min (ε / 2) ((P D / 256) ^ 2))
    have hδ : 0 < δ := by unfold δ; positivity
    refine ⟨δ, hδ, fun E hE F hF hEδ hFδ hef ↦ ?_⟩
    have hδ' := show δ ≤ P D ∧ δ ≤ P D / 262144 ∧ δ ≤ ε / 2 ∧ δ ≤ (P D / 256) ^ 2 by
      exact ⟨le_trans (min_le_left _ _) (min_le_left _ _), le_trans (min_le_left _ _)
        (min_le_right _ _), le_trans (min_le_right _ _) (min_le_left _ _),
        le_trans (min_le_right _ _) (min_le_right _ _)⟩
    let R := (D ∩ U) \ (E ∪ F)
    have hr := ha.diff (ha.inter (ha.basic _ hm.cl) hu) (ha.union hE hF)
    have hrm : MeasurableSet R := ha.meas _ hr
    have hrd : R ⊆ D := sdiff_subset.trans inter_subset_left
    have hpr : P (D \ R) ≤ P D * (1 / 256) ^ 2 := by
      have hs : D \ R ⊆ (D \ U) ∪ (E ∪ F) := by unfold R; intro x; simp; tauto
      have hle := (measureReal_mono (μ := m) hs).trans (measureReal_union_le _ _)
      change P (D \ R) ≤ P (D \ U) + P (E ∪ F) at hle
      linarith [h.dom _ (ha.union hE hF), h.subadd ha hE hF]
    have heu := ha.inter hE hu
    have heν := (h.mono ha heu hE inter_subset_left).trans hEδ
    have hep := (h.dom _ heu).trans heν
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_pow_const_mul_const_pow_of_lt_one 2 (by norm_num : (0 : ℝ) ≤ 1/2)
        (by norm_num)).eventually (gt_mem_nhds (by positivity : 0 < ε / 256)))
    obtain ⟨n, hn, hq⟩ := hg {E ∩ U, R} (by simp)
      (insert_subset heu (singleton_subset_iff.mpr hr)) _ (half_pos he) N
    obtain ⟨H, hH, hbal⟩ := balance hm hd (ha.meas _ heu) hrm hrd hpr
      (hep.trans hδ'.2.2.2) he (hN n hn).le
    have hh := ha.inter hr (ha.basic _ hH.cl)
    have hhd : R ∩ H ⊆ D := inter_subset_left.trans hrd
    have hB := ha.union heu hh
    refine ⟨_, hB, subset_union_left, ?_, ?_, ?_, fun i ↦ ?_⟩
    · exact union_subset inter_subset_right
        (inter_subset_left.trans (sdiff_subset.trans inter_subset_right))
    · exact disjoint_left.mpr fun x hx hf ↦ hx.elim (fun he ↦ disjoint_left.mp hef he.1 hf)
        (fun hr ↦ hr.1.2 (.inr hf))
    · have ht := h.mono ha hh (ha.basic _ hm.cl) hhd
      linarith [h.subadd ha heu hh]
    have hdj : Disjoint (E ∩ U) (R ∩ H) := disjoint_left.mpr (fun _ hx hy ↦ hy.1.2 (.inl hx.1))
    rcases lt_or_ge i k with hi | hi
    · rw [abs_L]
      have hle := (corr_le _ i).trans ((measureReal_union_le _ _).trans
        (add_le_add hep (measureReal_mono hhd)))
      have hik : (i : ℝ) ≤ k := by exact_mod_cast hi.le
      exact (mul_le_mul hik hle (abs_nonneg _) (Nat.cast_nonneg _)).trans (by nlinarith)
    rcases lt_or_ge i n with hi' | hi'
    · rw [abs_L, Q_union hdj (ha.meas _ hh)]
      exact hbal i (Finset.mem_Ico.mpr ⟨hi, hi'⟩)
    have h₁ := hq (E ∩ U) (by simp) univ (fun _ _ _ _ ↦ mem_univ _) i hi'
    rw [inter_univ] at h₁
    rw [L_union hdj (ha.meas _ hh)]
    exact (abs_add_le _ _).trans ((add_le_add h₁
      (hq R (by simp) H hH i hi')).trans_eq (add_halves _))
  refine ⟨ε, he, fun E hE F _ hEδ _ hef ↦ ⟨_, ha.inter hE hu, Subset.rfl, inter_subset_right,
    hef.mono_left inter_subset_left, (h.mono ha (ha.inter hE hu) hE inter_subset_left).trans hEδ,
    fun i ↦ ?_⟩⟩
  rw [abs_L]
  have hq := (corr_le (E ∩ U) i).trans (measureReal_mono inter_subset_right)
  exact (mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _) (hq.trans (not_lt.mp hp))).trans he.le

private theorem choose_many (ha : Alg A) (hg : Good A) (h : Cost A ν)
    {S : Set (Set X)} (hs : S.Finite) (hsa : S ⊆ A) {U : Set X} (hu : U ∈ A)
    {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ E ∈ A, ∀ F ∈ A, ν E ≤ δ → ν F ≤ δ → Disjoint E F →
      ∃ B ∈ A, E ∩ U ⊆ B ∧ B ⊆ U ∧ Disjoint B F ∧ ν B ≤ ε ∧
        (∀ i, |L i B| ≤ ε) ∧ ∀ V ∈ S, ∀ i, |L i (V ∩ B)| ≤ ε := by
  induction S, hs using Set.Finite.induction_on generalizing U ε with
  | empty => simpa using choose_one ha hg h hu he
  | @insert V S _ _ ih =>
    obtain ⟨hv, hs⟩ := insert_subset_iff.mp hsa
    obtain ⟨d, hd, h₁⟩ := ih hs (ha.inter hu hv) (half_pos he)
    obtain ⟨e, he', h₂⟩ := ih hs (ha.diff hu hv) (half_pos he)
    refine ⟨min d e, lt_min hd he', fun E hE F hF hEδ hFδ hef ↦ ?_⟩
    obtain ⟨B, hb, hb₁, hb₂, hb₃, hb₄, hb₅, hb₆⟩ := h₁ E hE F hF
      (le_min_iff.mp hEδ).1 (le_min_iff.mp hFδ).1 hef
    obtain ⟨C, hc, hc₁, hc₂, hc₃, hc₄, hc₅, hc₆⟩ := h₂ E hE F hF
      (le_min_iff.mp hEδ).2 (le_min_iff.mp hFδ).2 hef
    have hdj : Disjoint B C := disjoint_left.mpr fun _ hx hy ↦ (hc₂ hy).2 (hb₂ hx).2
    refine ⟨_, ha.union hb hc, fun x hx ↦ (Classical.em (x ∈ V)).imp
      (fun h ↦ hb₁ ⟨hx.1, hx.2, h⟩) (fun h ↦ hc₁ ⟨hx.1, hx.2, h⟩),
      union_subset (hb₂.trans inter_subset_left) (hc₂.trans sdiff_subset),
      disjoint_union_left.mpr ⟨hb₃, hc₃⟩,
      by linarith [h.subadd ha hb hc], fun i ↦ ?_, fun W hw i ↦ ?_⟩
    · rw [L_union hdj (ha.meas _ hc)]
      exact (abs_add_le _ _).trans ((add_le_add (hb₅ i) (hc₅ i)).trans_eq (add_halves _))
    rcases mem_insert_iff.mp hw with rfl | hw
    · rw [show W ∩ (B ∪ C) = B by ext x; exact ⟨fun hx ↦ hx.2.resolve_right (fun hc ↦
         (hc₂ hc).2 hx.1), fun hx ↦ ⟨(hb₂ hx).2, .inl hx⟩⟩]
      exact (hb₅ i).trans (half_le_self he.le)
    rw [inter_union_distrib_left, L_union (hdj.mono inter_subset_right inter_subset_right)
      (ha.meas _ (ha.inter (hs hw) hc))]
    exact (abs_add_le _ _).trans
      ((add_le_add (hb₆ _ hw i) (hc₆ _ hw i)).trans_eq (add_halves _))

private def Stable (c : ℕ → ℕ) (U : Set X) :=
  MeasurableSet U ∧ ∀ ε : ℝ, 0 < ε → ∀ᶠ j in atTop, Quiet (c j) ε U

private theorem combine {c : ℕ → ℕ} {B U V : Set X}
    (hu : Stable c (U ∩ B)) (hv : Stable c (V ∩ B)) (hw : Stable c V) :
    Stable c (U ∩ B ∪ V \ B) := by
  have hd : MeasurableSet (V \ B) := by
    rw [show V \ B = V \ (V ∩ B) by ext; simp]
    exact hw.1.diff hv.1
  refine ⟨hu.1.union hd, fun ε he ↦ ?_⟩
  have ht : 0 < ε / 3 := by positivity
  filter_upwards [hu.2 _ ht, hv.2 _ ht, hw.2 _ ht] with j hj hk hl
  intro H hh i hi
  have hm := hh.cl.isOpen.measurableSet
  rw [union_inter_distrib_right, L_union (U := U ∩ B ∩ H) (V := (V \ B) ∩ H) (disjoint_left.mpr
    (fun _ hx hy ↦ hy.1.2 hx.1.2)) (hd.inter hm)]
  rw [show (V \ B) ∩ H = (V ∩ H) \ (V ∩ B ∩ H) by ext; simp; tauto,
    L_diff (inter_subset_inter inter_subset_left Subset.rfl) (hv.1.inter hm)]
  refine (abs_add_le _ _).trans ?_
  linarith [hj H hh i hi, hk H hh i hi, hl H hh i hi,
    abs_sub (L i (V ∩ H)) (L i (V ∩ B ∩ H))]

private def adjoin (A : Set (Set X)) (B : Set X) : Set (Set X) :=
  {T | ∃ U ∈ A, ∃ V ∈ A, T = U ∩ B ∪ V \ B}

private theorem adjoin_mem (B : Set X) : A ⊆ adjoin A B :=
  fun U h ↦ ⟨U, h, U, h, (inter_union_sdiff _ _).symm⟩

private theorem adjoin_alg (ha : Alg A) (B : Set X) (hb : MeasurableSet B) :
    Alg (adjoin A B) := by
  refine ⟨fun _ h ↦ adjoin_mem _ (ha.basic _ h), ?_, ?_, ?_⟩
  · rintro _ ⟨U, hu, V, hv, rfl⟩
    exact ((ha.meas _ hu).inter hb).union ((ha.meas _ hv).diff hb)
  · rintro _ _ ⟨U, hu, V, hv, rfl⟩ ⟨W, hw, Z, hz, rfl⟩
    exact ⟨_, ha.union hu hw, _, ha.union hv hz, by ext; simp; tauto⟩
  · rintro _ _ ⟨U, hu, V, hv, rfl⟩ ⟨W, hw, Z, hz, rfl⟩
    exact ⟨_, ha.diff hu hw, _, ha.diff hv hz, by ext; simp; tauto⟩

private theorem stable_good {c : ℕ → ℕ} (hc : ∀ i, i ≤ c i)
    (h : ∀ U ∈ A, Stable c U) : Good A := by
  intro F hf hs ε he k
  obtain ⟨j, hj, hq⟩ := ((eventually_ge_atTop k).and
    ((eventually_all_finite hf).mpr fun U hu ↦ (h U (hs hu)).2 ε he)).exists
  exact ⟨_, hj.trans (hc j), hq⟩

private theorem chain {ι : Type} [LinearOrder ι] [Nonempty ι]
    {T : ι → Set (Set X)} (hm : Monotone T) (ha : ∀ i, Alg (T i)) (hg : ∀ i, Good (T i)) :
    Alg (⋃ i, T i) ∧ Good (⋃ i, T i) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  refine ⟨⟨fun U hu ↦ mem_iUnion.mpr ⟨i, (ha i).basic _ hu⟩, ?_, ?_, ?_⟩, ?_⟩
  · intro U hu
    obtain ⟨j, hj⟩ := mem_iUnion.mp hu
    exact (ha j).meas _ hj
  · intro U V hU hV
    obtain ⟨j, hj⟩ := mem_iUnion.mp hU
    obtain ⟨k, hk⟩ := mem_iUnion.mp hV
    exact mem_iUnion.mpr ⟨max j k, (ha _).union (hm (le_max_left j k) hj)
      (hm (le_max_right j k) hk)⟩
  · intro U V hU hV
    obtain ⟨j, hj⟩ := mem_iUnion.mp hU
    obtain ⟨k, hk⟩ := mem_iUnion.mp hV
    exact mem_iUnion.mpr ⟨max j k, (ha _).diff (hm (le_max_left j k) hj)
      (hm (le_max_right j k) hk)⟩
  · intro F hf hs
    have aux : ∃ j, F ⊆ T j := by
      induction F, hf using Set.Finite.induction_on with
      | empty => exact ⟨i, empty_subset _⟩
      | @insert U F _ _ ih =>
        obtain ⟨hu, hs⟩ := insert_subset_iff.mp hs
        obtain ⟨j, hj⟩ := ih hs
        obtain ⟨k, hk⟩ := mem_iUnion.mp hu
        exact ⟨max j k, insert_subset (hm (le_max_right j k) hk)
          (hj.trans (hm (le_max_left j k)))⟩
    obtain ⟨j, hj⟩ := aux
    exact hg j _ hf hj

private theorem extend {c : ℕ → ℕ} (ha : Alg A) (hs : A.Countable)
    (hc : ∀ i, i ≤ c i) (h : ∀ U ∈ A, Stable c U)
    {B : ℕ → Set X} (hd : Pairwise fun i j ↦ Disjoint (B i) (B j))
    (hb : ∀ U ∈ A, ∀ j, Stable c (U ∩ B j)) :
    ∃ T, A ⊆ T ∧ Alg T ∧ T.Countable ∧ Good T ∧ ∀ j, B j ∈ T := by
  let T : ℕ → Set (Set X) := Nat.rec A (fun i S ↦ adjoin S (B i))
  have ht (i) : T (i + 1) = adjoin (T i) (B i) := rfl
  have hm : Monotone T := monotone_nat_of_le_succ fun i ↦ adjoin_mem (B i)
  have hu (i) : MeasurableSet (B i) := by
    simpa using (hb _ (ha.basic _ isClopen_univ) i).1
  have hT (i) : Alg (T i) ∧ (T i).Countable ∧ (∀ U ∈ T i, Stable c U) ∧
      ∀ U ∈ T i, ∀ j ≥ i, Stable c (U ∩ B j) := by
    induction i with
    | zero => exact ⟨ha, hs, h, fun U hU j _ ↦ hb U hU j⟩
    | succ i ih =>
      obtain ⟨ha', hs', h', hb'⟩ := ih
      rw [ht]
      refine ⟨adjoin_alg ha' _ (hu _), ?_, ?_, ?_⟩
      · refine ((hs'.prod hs').image (fun p ↦ p.1 ∩ B i ∪ p.2 \ B i)).mono ?_
        rintro _ ⟨U, hU, V, hV, rfl⟩
        exact ⟨(U, V), ⟨hU, hV⟩, rfl⟩
      · rintro _ ⟨U, hU, V, hV, rfl⟩
        exact combine (hb' _ hU _ le_rfl) (hb' _ hV _ le_rfl) (h' _ hV)
      · rintro _ ⟨U, -, V, hV, rfl⟩ j hj
        have hd' := disjoint_left.mp (hd (Nat.lt_of_succ_le hj).ne)
        rw [show (U ∩ B i ∪ V \ B i) ∩ B j = V ∩ B j by ext; simp; grind]
        exact hb' _ hV j (by omega)
  obtain ⟨h₁,h₂⟩ := chain hm (fun i ↦ (hT i).1) (fun i ↦ stable_good hc (hT i).2.2.1)
  refine ⟨_, subset_iUnion T 0, h₁, countable_iUnion fun i ↦ (hT i).2.1, h₂, fun j ↦
    mem_iUnion.mpr ⟨j+1, ?_⟩⟩
  rw [ht]
  exact ⟨_, (hT j).1.basic _ isClopen_univ, _, (hT j).1.basic _ isClopen_empty, by simp⟩

private structure Task where
  cost : Set X → ℝ
  budget : ℝ
  pair : Set X → ℕ → Set X × Set X

private def tick (n : ℕ) := 1 / ((n : ℝ) + 1)

private theorem ticks (n : ℕ) {δ : ℝ} (hd : 0 < δ) : ∃ k ≥ n, tick k ≤ δ := by
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hd
  refine ⟨max n k, le_max_left _ _, le_trans ?_ hk.le⟩
  unfold tick
  gcongr
  exact le_max_right _ _

private structure Valid (A : Set (Set X)) (T : Task) : Prop where
  charge : Cost A T.cost
  pos : 0 < T.budget
  total : ∀ U ∈ A, ∀ n, (T.pair U n).1 ∈ A ∧ (T.pair U n).2 ∈ A
  small : ∀ W ∈ A, T.cost W ≤ T.budget → ∀ n,
    let (E,F) := T.pair W n
    E ∈ A ∧ F ∈ A ∧ T.cost E ≤ tick n ∧ T.cost F ≤ tick n ∧
      Disjoint E F ∧ Disjoint E W ∧ Disjoint F W

private def Hits (A : Set (Set X)) (T : Task) (B : ℕ → Set X) :=
  Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
  ∀ j n : ℕ, ∃ W ∈ A, T.cost W ≤ T.budget ∧
    ∃ k ≥ n, (T.pair W k).1 ⊆ B j ∧ Disjoint (T.pair W k).2 (B j)

private def fuel (T : Task) (n : ℕ) := (1 / 2 : ℝ) ^ n * T.budget

private theorem fuel_succ (T : Task) (n : ℕ) :
    fuel T (n + 1) = fuel T n / 2 := by simp only [fuel, pow_succ]; ring

private theorem fuel_limit (T : Task) : Tendsto (fuel T) atTop (𝓝 0) := by
  unfold fuel
  simpa only [zero_mul] using
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1/2)
      (by norm_num)).mul_const T.budget

private def pool (e : ℕ → Set X) (n : ℕ) := e '' (Iic n)

private theorem pool_fin (e : ℕ → Set X) (n : ℕ) : (pool e n).Finite :=
  (finite_Iic n).image e

private theorem pool_mono (e : ℕ → Set X) : Monotone (pool e) :=
  fun _ _ h ↦ image_mono (Iic_subset_Iic.mpr h)

private structure Stage (A : Set (Set X)) (T : Task) (n : ℕ) where
  w : Set X
  b : ℕ → Set X
  cutoff : ℕ
  mem : w ∈ A
  bound : T.cost w + fuel T n ≤ T.budget
  sets : ∀ j, b j ∈ A
  sub : ∀ j, b j ⊆ w
  dis : Pairwise fun i j ↦ Disjoint (b i) (b j)
  finite : (range b).Finite

variable {T : Task} {e : ℕ → Set X}

private structure Move (e : ℕ → Set X) {n : ℕ} (s : Stage A T n) (u : Stage A T (n + 1)) :
    Prop where
  inc : s.w ⊆ u.w
  keep : ∀ j, s.b j ⊆ u.b j
  clean : ∀ j, Disjoint (s.w \ s.b j) (u.b j)
  cut : max s.cutoff n ≤ u.cutoff
  quiet : ∀ U ∈ pool e n, Quiet u.cutoff (fuel T n) U ∧
    ∀ j, Quiet u.cutoff (fuel T n) (U ∩ s.b j)
  step : ∀ U ∈ pool e n, ∀ H, Mask u.cutoff H → ∀ i j,
    |L i (U ∩ u.b j ∩ H) - L i (U ∩ s.b j ∩ H)| ≤ fuel T (n+1)
  hit : ∃ k ≥ n, (T.pair s.w k).1 ⊆ u.b (Nat.unpair n).1 ∧
    (T.pair s.w k).2 ⊆ u.w ∧ Disjoint (T.pair s.w k).2 (u.b (Nat.unpair n).1)

private theorem move (ha : Alg A) (hg : Good A) (ht : Valid A T)
    (he : range e ⊆ A) {n : ℕ} (s : Stage A T n) :
    ∃ u, Move e s u := by
  have hp : 0 < fuel T n := mul_pos (by positivity) ht.pos
  have hw := (le_add_of_nonneg_right hp.le).trans s.bound
  have hpool : pool e n ⊆ A := (image_subset_range _ _).trans he
  let tests := image2 (· ∩ ·) (pool e n) (range s.b)
  have hft : tests.Finite := (pool_fin e n).image2 _ s.finite
  have hst : tests ⊆ A := by
    rintro _ ⟨U, hu, _, ⟨j, rfl⟩, rfl⟩
    exact ha.inter (hpool hu) (s.sets j)
  obtain ⟨c, hc, hq⟩ := hg _ ((pool_fin e n).union hft) (union_subset hpool hst)
    _ hp (max s.cutoff n)
  let checks := image2 (· ∩ ·) (pool e n) {H | Mask c H}
  have hfc : checks.Finite := (pool_fin e n).image2 _ (masks_finite c)
  have hsc : checks ⊆ A := by
    rintro _ ⟨U, hu, H, hh, rfl⟩
    exact ha.inter (hpool hu) (ha.basic _ (Mask.cl hh))
  have hco : s.wᶜ ∈ A := by
    simpa only [compl_eq_univ_sdiff] using ha.diff (ha.basic _ isClopen_univ) s.mem
  obtain ⟨δ, hd, h⟩ := choose_many ha hg ht.charge hfc hsc hco
    (by positivity : 0 < fuel T n / 4)
  obtain ⟨k, hk, hk'⟩ := ticks n (lt_min hd (by positivity : 0 < fuel T n / 4))
  let E := (T.pair s.w k).1
  let F := (T.pair s.w k).2
  obtain ⟨hE, hF, he', hf', hef, hew, hfw⟩ := ht.small s.w s.mem hw k
  obtain ⟨B, hb, heb, hbw, hbf, hbν, -, hbc⟩ :=
    h E hE F hF (he'.trans (hk'.trans (min_le_left _ _)))
      (hf'.trans (hk'.trans (min_le_left _ _))) hef
  let b (j : ℕ) := if j = (Nat.unpair n).1 then s.b j ∪ B else s.b j
  have hbw' : Disjoint B s.w := disjoint_left.mpr fun _ hx hy ↦ hbw hx hy
  have hc' (j) : Disjoint B (s.b j) := hbw'.mono_right (s.sub j)
  let u : Stage A T (n+1) :=
    { w := s.w ∪ B ∪ F
      b := b
      cutoff := c
      mem := ha.union (ha.union s.mem hb) hF
      bound := by
        rw [fuel_succ]
        linarith [ht.charge.subadd ha s.mem hb, ht.charge.subadd ha (ha.union s.mem hb) hF,
          s.bound, hk'.trans (min_le_right _ _)]
      sets := fun j ↦ by
        unfold b
        split
        · exact ha.union (s.sets j) hb
        · exact s.sets j
      sub := fun j ↦ by
        unfold b
        split
        · exact (union_subset_union (s.sub j) Subset.rfl).trans subset_union_left
        · exact (s.sub j).trans (subset_union_left.trans subset_union_left)
      dis := fun i j hij ↦ by
        have hdij := s.dis hij
        change Disjoint (b i) (b j)
        unfold b
        split <;> split
        · exact (hij (by subst i; subst j; rfl)).elim
        · exact disjoint_union_left.mpr ⟨hdij, hc' j⟩
        · exact disjoint_union_right.mpr ⟨hdij, (hc' i).symm⟩
        · exact hdij
      finite := by
        refine (s.finite.insert (s.b (Nat.unpair n).1 ∪ B)).subset ?_
        rintro _ ⟨j, rfl⟩
        unfold b
        split
        · subst j; exact mem_insert _ _
        · exact mem_insert_of_mem _ (mem_range_self _) }
  refine ⟨u, subset_union_left.trans subset_union_left, fun j ↦ ?_, fun j ↦ ?_, hc,
    fun U hU ↦ ⟨hq _ (.inl hU), fun j ↦ hq _ (.inr ⟨U, hU, _, mem_range_self j, rfl⟩)⟩,
    fun U hU H hH i j ↦ ?_, k, hk, ?_, subset_union_right, ?_⟩
  · change s.b j ⊆ b j
    unfold b
    split
    · exact subset_union_left
    · exact Subset.rfl
  · change Disjoint _ (b j)
    unfold b
    split
    · exact disjoint_union_right.mpr ⟨disjoint_sdiff_left,
        hbw'.symm.mono_left sdiff_subset⟩
    · exact disjoint_sdiff_left
  · change |L i (U ∩ b j ∩ H) - _| ≤ _
    unfold b
    split
    · rw [show U ∩ (s.b j ∪ B) ∩ H = U ∩ s.b j ∩ H ∪ U ∩ H ∩ B by ext; simp; tauto]
      have hdj := (hc' j).symm.mono (show U ∩ s.b j ∩ H ⊆ s.b j from
        inter_subset_left.trans inter_subset_right) (show U ∩ H ∩ B ⊆ B from inter_subset_right)
      rw [L_union hdj (ha.meas _ (ha.inter (hsc ⟨U, hU, H, hH, rfl⟩) hb)), add_sub_cancel_left,
        fuel_succ]
      exact (hbc _ ⟨U, hU, H, hH, rfl⟩ i).trans (by linarith)
    · rw [sub_self, abs_zero, fuel_succ]; positivity
  · change E ⊆ b _
    simp only [b, ite_true]
    exact fun _ hx ↦ .inr (heb ⟨hx, disjoint_left.mp hew hx⟩)
  · change Disjoint F (b _)
    simp only [b, ite_true]
    exact disjoint_union_right.mpr ⟨hfw.mono_right (s.sub _), hbf.symm⟩

private theorem solve (ha : Alg A) (hg : Good A) (hs : A.Countable) (ht : Valid A T) :
    ∃ D, A ⊆ D ∧ Alg D ∧ D.Countable ∧ Good D ∧ ∃ B : ℕ → Set X, range B ⊆ D ∧ Hits A T B := by
  obtain ⟨a, he⟩ := hs.exists_eq_range ⟨_, ha.basic _ isClopen_empty⟩
  have h₀ := ha.basic _ isClopen_empty
  have hz : T.cost ∅ = 0 := by
    have he := ht.charge.add h₀ h₀ (by simp)
    rw [union_empty] at he
    linarith
  let s₀ : Stage A T 0 := ⟨∅, fun _ ↦ ∅, 0, h₀, by simp [hz, fuel], fun _ ↦ h₀,
    fun _ ↦ Subset.rfl, fun _ _ _ ↦ by simp, by simp⟩
  choose next hn using fun (n : ℕ) (s : Stage A T n) ↦ move ha hg ht he.ge s
  let S (n : ℕ) : Stage A T n := Nat.rec s₀ next n
  have hS (n : ℕ) : Move a (S n) (S (n+1)) := hn n (S n)
  let B (j : ℕ) := ⋃ n, (S n).b j
  let c (n : ℕ) := (S (n+1)).cutoff
  have hc (n : ℕ) : n ≤ c n := (le_max_right _ _).trans (hS n).cut
  have hm : Monotone c := monotone_nat_of_le_succ fun n ↦
    (le_max_left _ _).trans (hS (n+1)).cut
  have hbm (j : ℕ) : Monotone fun n ↦ (S n).b j :=
    monotone_nat_of_le_succ fun n ↦ (hS n).keep j
  have hwm : Monotone fun n ↦ (S n).w := monotone_nat_of_le_succ fun n ↦ (hS n).inc
  have hb (j : ℕ) : MeasurableSet (B j) :=
    MeasurableSet.iUnion fun n ↦ ha.meas _ ((S n).sets j)
  have hd : Pairwise fun i j ↦ Disjoint (B i) (B j) := by
    intro i j hij
    exact disjoint_iUnion_left.mpr fun k ↦ disjoint_iUnion_right.mpr fun l ↦
      ((S (max k l)).dis hij).mono (hbm i (le_max_left _ _)) (hbm j (le_max_right _ _))
  have aux (U : Set X) (hU : U ∈ A) : ∀ᶠ n in atTop, U ∈ pool a n := by
    obtain ⟨j, rfl⟩ : U ∈ range a := he ▸ hU
    exact (eventually_ge_atTop j).mono fun n hn ↦ ⟨j, hn, rfl⟩
  have hst (U : Set X) (hU : U ∈ A) : Stable c U := by
    refine ⟨ha.meas _ hU, fun ε hε ↦ ?_⟩
    filter_upwards [aux U hU, (fuel_limit T).eventually (gt_mem_nhds hε)]
      with n hu hn H hh i hi
    exact (((hS n).quiet U hu).1 H hh i hi).trans hn.le
  have hst' (U : Set X) (hU : U ∈ A) (j : ℕ) : Stable c (U ∩ B j) := by
    refine ⟨(ha.meas _ hU).inter (hb j), fun ε hε ↦ ?_⟩
    filter_upwards [aux U hU, (fuel_limit T).eventually (gt_mem_nhds (half_pos hε))]
      with n hu hn H hh i hi
    let V (l : ℕ) := U ∩ (S l).b j ∩ H
    have hv (l) : MeasurableSet (V l) :=
      ((ha.meas _ hU).inter (ha.meas _ ((S l).sets j))).inter hh.cl.isOpen.measurableSet
    have hv' : Monotone V := fun l q hlq ↦
      inter_subset_inter (inter_subset_inter Subset.rfl (hbm j hlq)) Subset.rfl
    have ht' : Tendsto (fun l ↦ L i (V l)) atTop (𝓝 (L i (⋃ l, V l))) :=
      (tendsto_setIntegral_of_monotone hv hv' (integ (r i) _)).const_mul (i : ℝ)
    rw [show U ∩ B j ∩ H = ⋃ l, V l by simp [V, B, inter_iUnion, iUnion_inter]]
    have hle (l : ℕ) (hl : n ≤ l) : |L i (V l)| + fuel T l ≤ 2 * fuel T n := by
      induction l, hl using Nat.le_induction with
      | base =>
        have hb' : |L i (V n)| ≤ fuel T n := ((hS n).quiet U hu).2 j H hh i hi
        linarith
      | succ l hl ih =>
        have hΔ : |L i (V (l+1)) - L i (V l)| ≤ fuel T (l+1) :=
          (hS l).step U (pool_mono _ hl hu) H (hh.mono (hm hl)) i j
        have hl' := abs_sub_abs_le_abs_sub (L i (V (l+1))) (L i (V l))
        linarith [fuel_succ T l]
    refine le_of_tendsto ht'.abs ?_
    filter_upwards [eventually_ge_atTop n] with l hl
    have hpos : 0 < fuel T l := mul_pos (by positivity) ht.pos
    linarith [hle l hl]
  obtain ⟨D, hD, h₁, h₂, h₃, h₄⟩ := extend ha hs hc hst hd hst'
  refine ⟨D, hD, h₁, h₂, h₃, B, range_subset_iff.mpr h₄, hd, fun j n ↦ ?_⟩
  let l := Nat.pair j n
  obtain ⟨k, hk, hE, hF, hd'⟩ := (hS l).hit
  have hj : (Nat.unpair l).1 = j := by simp [l]
  rw [hj] at hE hd'
  have hp : 0 < fuel T l := mul_pos (by positivity) ht.pos
  refine ⟨_, (S l).mem, (le_add_of_nonneg_right hp.le).trans (S l).bound, k,
    (Nat.right_le_pair j n).trans hk, hE.trans (subset_iUnion (fun r ↦ (S r).b j) (l+1)), ?_⟩
  apply disjoint_iUnion_right.mpr
  intro p
  rcases le_total p (l+1) with hp | hp
  · exact hd'.mono_right (hbm j hp)
  induction p, hp using Nat.le_induction with
  | base => exact hd'
  | succ p hp ih =>
    refine ((hS p).clean j).mono_left ?_
    intro x hx
    exact ⟨hwm hp (hF hx), disjoint_left.mp ih hx⟩

open OrdinalCombinatorics
open scoped Cardinal

private abbrev W := OrdinalCombinatorics.OmegaOne


private abbrev Entry := ℝ × ℝ × (W × ℕ) × (W × ℕ)
private abbrev Guess := W → ℕ → ℕ → Entry

private def ClosedAt (a : W) (G : Guess) :=
  ∀ i < a, ∀ j k, (G i j k).2.2.1.1 < a ∧ (G i j k).2.2.2.1 < a

private theorem predict (hd : Diamond) :
    ∃ g : W → Guess, ∀ G : Guess, ∃ a, (Iio a).Nonempty ∧ ClosedAt a G ∧
      ∀ i < a, g a i = G i := by
  classical
  obtain ⟨d⟩ := hd
  have hW : #W = ℵ₁ := by simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
  have hc : #ℝ = ℵ₁ := Cardinal.mk_real.trans (Diamond.continuum_hypothesis ⟨d⟩)
  have hcode : #((ℕ × ℕ) × W × W × Entry) ≤ #W := by
    simp only [Entry, Cardinal.mk_prod, Cardinal.lift_id, hc, hW, Cardinal.mk_nat]
    repeat' first | exact le_rfl | exact Cardinal.aleph0_lt_aleph_one.le
                  | apply Cardinal.mul_le_of_le Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨code⟩ := hcode
  let pick (a i : W) (j k : ℕ) : Entry :=
    if h : ∃ v, code ((j,k),i,i,v) ∈ d.guess a then h.choose else (0,0,(i,0),(i,0))
  refine ⟨pick, fun G ↦ ?_⟩
  let bound (i : W) (p : ℕ × ℕ) :=
    max (G i p.1 p.2).2.2.1.1 (G i p.1 p.2).2.2.2.1
  choose f hf using fun i ↦ exists_bound_of_countable (countable_range (bound i))
  have hcf : Order.cof W ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hclub : IsClub {a | ∀ i < a, f i < a} := IsClub.diag hcf fun i ↦ isClub_Ioi (f i)
  obtain ⟨a, ha, hlim, h⟩ :=
    d.guess_arrays code (fun p i _ ↦ G i p.1 p.2) hclub
  refine ⟨a, ?_, ?_, fun i hi ↦ ?_⟩
  · by_contra hn
    exact hlim.not_isMin fun b _ ↦ le_of_not_gt fun h ↦ hn ⟨b,h⟩
  · intro i hi j k
    exact max_lt_iff.mp ((show bound i (j,k) < f i from hf i (mem_range_self _)).trans (ha i hi))
  funext j k
  have he : ∃ v, code ((j,k),i,i,v) ∈ d.guess a := ⟨_, (h (j,k) i hi i hi _).mpr rfl⟩
  unfold pick
  rw [dite_eq_left he]
  exact (h (j,k) i hi i hi _).mp he.choose_spec

private def listing (D : Set (Set X)) : ℕ → Set X :=
  open Classical in if h : ∃ f, D = range f then h.choose else fun _ ↦ ∅

private theorem listed (hs : A.Countable) (ha : Alg A) : range (listing A) = A := by
  have h := hs.exists_eq_range ⟨_, ha.basic _ isClopen_empty⟩
  rw [listing, dite_eq_left h, ← h.choose_spec]

private def Agrees (a : W) (G : Guess) (D : W → Set (Set X)) (t : Task) :=
  ∀ i < a, ∀ j k,
    let v := G i j k
    let U := listing (D i) j
    t.cost U = v.1 ∧ t.budget = v.2.1 ∧
      t.pair U k = (listing (D v.2.2.1.1) v.2.2.1.2, listing (D v.2.2.2.1) v.2.2.2.2)

private def prior (D : W → Set (Set X)) (a : W) := ⋃ i : Iio a, D i.val

private structure OK (A : Set (Set X)) : Prop where
  alg : Alg A
  size : A.Countable
  good : Good A

private theorem clopens_ok : OK {U : Set X | IsClopen U} := by
  constructor
  · exact ⟨fun _ h ↦ h, fun _ h ↦ (IsClopen.isOpen h).measurableSet,
      fun h h' ↦ IsClopen.union h h', fun h h' ↦ IsClopen.diff h h'⟩
  · exact (countable_iUnion fun k ↦ (masks_finite k).countable).mono
      fun _ h ↦ mem_iUnion.mpr (toMask h)
  · intro F hf hs ε he k
    have aux : ∃ n ≥ k, ∀ U ∈ F, Mask n U := by
      induction F, hf using Set.Finite.induction_on with
      | empty => exact ⟨k, le_rfl, by simp⟩
      | @insert U F _ _ ih =>
        obtain ⟨hu, hs⟩ := insert_subset_iff.mp hs
        obtain ⟨j, hj⟩ := toMask hu
        obtain ⟨l, hl, hm⟩ := ih hs
        refine ⟨max j l, hl.trans (le_max_right _ _), fun V hv ↦ ?_⟩
        rcases mem_insert_iff.mp hv with rfl | hv
        · exact hj.mono (le_max_left _ _)
        · exact (hm _ hv).mono (le_max_right _ _)
    obtain ⟨n, hn, hm⟩ := aux
    refine ⟨n, hn, fun U hu H hh i hi ↦ ?_⟩
    have h : Mask n (U ∩ H) := fun x y e hx ↦ ⟨hm U hu _ _ e hx.1, hh _ _ e hx.2⟩
    rw [L, corr_zero h hi, mul_zero, abs_zero]
    exact he.le

private def Respond (a : W) (G : Guess) (D : W → Set (Set X)) (B : Set (Set X)) :=
  OK B ∧ prior D a ⊆ B ∧ ∀ t, (Iio a).Nonempty → ClosedAt a G → Valid (prior D a) t →
    Agrees a G D t →
    ∃ b : ℕ → Set X, range b ⊆ B ∧ Hits (prior D a) t b

private theorem response (a : W) (G : Guess) (D : W → Set (Set X))
    (hD : ∀ i < a, OK (D i) ∧ prior D i ⊆ D i) : ∃ B, Respond a G D B := by
  classical
  rcases (Iio a).eq_empty_or_nonempty with h | h
  · have h' : prior D a = ∅ := by simp [prior, h]
    refine ⟨_, clopens_ok, h'.le.trans (empty_subset _), fun t hn ↦ ?_⟩
    exact (hn.ne_empty h).elim
  have : Nonempty (Iio a) := h.to_subtype
  have hm : Monotone fun i : Iio a ↦ D i.val := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | hij
    · exact Subset.rfl
    · exact (subset_iUnion (fun k : Iio j.val ↦ D k.val) ⟨i.val, hij⟩).trans
        (hD j.val j.property).2
  obtain ⟨ha, hg⟩ := chain hm (fun i ↦ (hD _ i.property).1.alg)
    (fun i ↦ (hD _ i.property).1.good)
  have hs : (prior D a).Countable := countable_iUnion fun i ↦ (hD _ i.property).1.size
  by_cases hex : ∃ t, Valid (prior D a) t ∧ Agrees a G D t
  · obtain ⟨t, ht, ht'⟩ := hex
    obtain ⟨B, hB, h₁, h₂, h₃, b, hb, hd, hhit⟩ := solve ha hg hs ht
    refine ⟨B, ⟨h₁, h₂, h₃⟩, hB, fun s _ _ _ hs' ↦
      ⟨b, hb, hd, fun j n ↦ ?_⟩⟩
    obtain ⟨U, hU, hu, k, hk, he, hf⟩ := hhit j n
    refine ⟨U, hU, ?_, k, hk, ?_, ?_⟩ <;>
      obtain ⟨i, hi⟩ := mem_iUnion.mp hU <;>
      obtain ⟨l, rfl⟩ : U ∈ range (listing (D i.val)) :=
        (listed (hD _ i.property).1.size (hD _ i.property).1.alg).symm ▸ hi
    · obtain ⟨hsc, hsb, _⟩ := hs' _ i.property l k
      obtain ⟨htc, htb, _⟩ := ht' _ i.property l k
      rwa [hsc, hsb, ← htc, ← htb]
    · rw [(hs' _ i.property l k).2.2, ← (ht' _ i.property l k).2.2]
      exact he
    · rw [(hs' _ i.property l k).2.2, ← (ht' _ i.property l k).2.2]
      exact hf
  exact ⟨_, ⟨ha, hs, hg⟩, Subset.rfl, fun t _ _ ht ht' ↦ (hex ⟨t, ht, ht'⟩).elim⟩

private theorem recursion (g : W → Guess) : ∃ D, ∀ a, Respond a (g a) D (D a) := by
  classical
  let pad (a : W) (f : ∀ i, i < a → Set (Set X)) (i : W) :=
    if h : i < a then f i h else ∅
  let step (a : W) (f : ∀ i, i < a → Set (Set X)) :=
    if h : ∃ B, Respond a (g a) (pad a f) B then h.choose else ∅
  let D := WellFoundedLT.fix (motive := fun _ ↦ Set (Set X)) step
  refine ⟨D, fun a ↦ ?_⟩
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    let f (i : W) (_ : i < a) := D i
    have he (i : W) (hi : i < a) : pad a f i = D i := dite_eq_left hi
    have hp (i : W) (hi : i ≤ a) : prior (pad a f) i = prior D i :=
      iUnion_congr fun j ↦ he j (lt_of_lt_of_le j.property hi)
    have hx : ∃ B, Respond a (g a) (pad a f) B := by
      refine response _ _ _ fun i hi ↦ ?_
      rw [he i hi, hp i hi.le]
      exact ⟨(ih i hi).1, (ih i hi).2.1⟩
    have hh : D a = hx.choose := by
      change WellFoundedLT.fix step a = _
      rw [WellFoundedLT.fix_eq]
      exact dite_eq_left hx
    rw [hh]
    obtain ⟨h₁, h₂, h₃⟩ := hx.choose_spec
    rw [hp a le_rfl] at h₂ h₃
    refine ⟨h₁, h₂, fun t hn hclosed ht ha ↦ h₃ t hn hclosed ht ?_⟩
    · intro i hi j k
      have h := ha i hi j k
      simp only [he i hi, he _ (hclosed i hi j k).1, he _ (hclosed i hi j k).2]
      exact h

private def Rich (A : Set (Set X)) :=
  ∀ t, Valid A t → ∃ B : ℕ → Set X, range B ⊆ A ∧ Hits A t B

private theorem construction (hd : Diamond) : ∃ A, Alg A ∧ Good A ∧ Rich A := by
  classical
  obtain ⟨g, hg⟩ := predict hd
  obtain ⟨D, hD⟩ := recursion g
  have hm : Monotone D := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | hij
    · exact Subset.rfl
    · exact (subset_iUnion (fun k : Iio j ↦ D k.val) ⟨i, hij⟩).trans (hD j).2.1
  obtain ⟨ha, hgood⟩ := chain hm (fun i ↦ (hD i).1.alg) (fun i ↦ (hD i).1.good)
  let A := ⋃ i, D i
  refine ⟨A, ha, hgood, fun t ht ↦ ?_⟩
  have en (i) := listed (hD i).1.size (hD i).1.alg
  have index (U : Set X) : ∃ p : W × ℕ, U ∈ A → listing (D p.1) p.2 = U := by
    by_cases hu : U ∈ A
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hu
      obtain ⟨j,hj⟩ := (show U ∈ range (listing (D i)) by rwa [en])
      exact ⟨(i,j), fun _ ↦ hj⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (hu h).elim⟩
  choose idx hidx using index
  let G : Guess := fun i j k ↦
    let U := listing (D i) j
    (t.cost U, t.budget, idx (t.pair U k).1, idx (t.pair U k).2)
  obtain ⟨a, hne, hc, hga⟩ := hg G
  have hsub : prior D a ⊆ A := iUnion_subset fun i ↦ subset_iUnion D i.val
  have he (i j) : listing (D i) j ∈ A :=
    subset_iUnion D i ((en i).le (mem_range_self _))
  have hag : Agrees a (g a) D t := by
    intro i hi j k
    rw [hga _ hi]
    exact ⟨rfl, rfl, Prod.ext (hidx _ (ht.total _ (he i j) k).1).symm
      (hidx _ (ht.total _ (he i j) k).2).symm⟩
  have ht' (U) (hu : U ∈ prior D a) (k) :
      (t.pair U k).1 ∈ prior D a ∧ (t.pair U k).2 ∈ prior D a := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp hu
    obtain ⟨j, rfl⟩ : U ∈ range (listing (D i.val)) := (en _).symm ▸ hi
    have aux (p : W × ℕ) (h : p.1 < a) : listing (D p.1) p.2 ∈ prior D a :=
      mem_iUnion.mpr ⟨⟨_, h⟩, (en _).le (mem_range_self _)⟩
    rw [(hag _ i.property j k).2.2, hga _ i.property]
    exact ⟨aux _ (hc _ i.property j k).1, aux _ (hc _ i.property j k).2⟩
  have hv : Valid (prior D a) t := by
    refine ⟨⟨fun U hu ↦ ht.charge.dom _ (hsub hu),
      fun hu hv ↦ ht.charge.add (hsub hu) (hsub hv)⟩, ht.pos, ht', fun U hu h k ↦ ?_⟩
    exact ⟨(ht' _ hu k).1, (ht' _ hu k).2, (ht.small U (hsub hu) h k).2.2⟩
  have hc' : ClosedAt a (g a) := by
    intro i hi j k
    rw [hga _ hi]
    exact hc i hi j k
  obtain ⟨B, hb, hdb, hhit⟩ := (hD a).2.2 t hne hc' hv hag
  refine ⟨B, hb.trans (subset_iUnion D a), hdb, fun j n ↦ ?_⟩
  obtain ⟨U, hu, h⟩ := hhit j n
  exact ⟨U, hsub hu, h⟩


private structure Charge (A : Set (Set X)) (μ : Set X → ℝ) (M : ℝ) : Prop where
  norm : ∀ U ∈ A, |μ U| ≤ M
  add : ∀ {U V}, U ∈ A → V ∈ A → Disjoint U V → μ (U ∪ V) = μ U + μ V

variable {M : ℝ} {μ : Set X → ℝ}

private theorem Charge.zero (h : Charge A μ M) (ha : Alg A) : μ ∅ = 0 := by
  have he := h.add (ha.basic _ isClopen_empty) (ha.basic _ isClopen_empty) (by simp)
  rw [union_empty] at he
  linarith

private theorem Charge.sub (h : Charge A μ M) (ha : Alg A) {U V} (hu : U ∈ A) (hv : V ∈ A)
    (hs : V ⊆ U) : μ (U \ V) = μ U - μ V := by
  have he := h.add (ha.diff hu hv) hv disjoint_sdiff_left
  rw [sdiff_union_of_subset hs] at he
  exact eq_sub_of_add_eq he.symm

private def amount (A : Set (Set X)) (μ : Set X → ℝ) (U : Set X) : ℝ :=
  sSup {x | ∃ E ∈ A, E ⊆ U ∧ ∃ F ∈ A, F ⊆ U ∧ x = μ E - μ F}

private theorem Charge.lower (h : Charge A μ M) {U E F} (he : E ∈ A) (hes : E ⊆ U)
    (hf : F ∈ A) (hfs : F ⊆ U) : μ E - μ F ≤ amount A μ U := by
  refine le_csSup ?_ ⟨E, he, hes, F, hf, hfs, rfl⟩
  refine ⟨2 * M, ?_⟩
  rintro _ ⟨E, hE, -, F, hF, -, rfl⟩
  linarith [(abs_le.mp (h.norm E hE)).2, (abs_le.mp (h.norm F hF)).1]

private theorem amount_le (ha : Alg A) {U : Set X} {b : ℝ}
    (h : ∀ E ∈ A, E ⊆ U → ∀ F ∈ A, F ⊆ U → μ E - μ F ≤ b) :
    amount A μ U ≤ b := by
  have h₀ := ha.basic _ isClopen_empty
  refine csSup_le ⟨_, ∅, h₀, empty_subset _, ∅, h₀, empty_subset _, rfl⟩ ?_
  rintro _ ⟨E, he, hes, F, hf, hfs, rfl⟩
  exact h E he hes F hf hfs

private theorem Charge.dom (h : Charge A μ M) (ha : Alg A) {U V} (hu : U ∈ A) (hs : U ⊆ V) :
    |μ U| ≤ amount A μ V := by
  have h₀ := ha.basic _ isClopen_empty
  exact abs_le.mpr ⟨by linarith [h.lower h₀ (empty_subset _) hu hs, h.zero ha],
    by linarith [h.lower hu hs h₀ (empty_subset _), h.zero ha]⟩

private theorem Charge.bound (h : Charge A μ M) (ha : Alg A) (U : Set X) :
    |amount A μ U| ≤ 2 * M := by
  rw [abs_of_nonneg ((abs_nonneg _).trans (h.dom ha (ha.basic _ isClopen_empty)
    (empty_subset U)))]
  exact amount_le ha fun E he _ F hf _ ↦ by
    linarith [(abs_le.mp (h.norm _ he)).2, (abs_le.mp (h.norm _ hf)).1]

private theorem Charge.add_amount (h : Charge A μ M) (ha : Alg A) {U V}
    (hu : U ∈ A) (hv : V ∈ A) (hd : Disjoint U V) :
    amount A μ (U ∪ V) = amount A μ U + amount A μ V := by
  apply le_antisymm
  · have aux (E) (he : E ∈ A) (hs : E ⊆ U ∪ V) : μ E = μ (E ∩ U) + μ (E ∩ V) := by
      rw [← h.add (ha.inter he hu) (ha.inter he hv) (hd.mono inter_subset_right inter_subset_right),
        ← inter_union_distrib_left, inter_eq_self_of_subset_left hs]
    refine amount_le ha fun E he hes F hf hfs ↦ ?_
    rw [aux E he hes, aux F hf hfs]
    have hl (W) (hw : W ∈ A) := h.lower (ha.inter he hw) inter_subset_right
      (ha.inter hf hw) inter_subset_right
    linarith [hl U hu, hl V hv]
  rw [← le_sub_iff_add_le]
  refine amount_le ha fun E he hes F hf hfs ↦ ?_
  rw [le_sub_iff_add_le, add_comm, ← le_sub_iff_add_le]
  refine amount_le ha fun C hc hcs D hd' hds ↦ ?_
  have he' := h.lower (ha.union he hc) (union_subset_union hes hcs)
    (ha.union hf hd') (union_subset_union hfs hds)
  rw [h.add he hc (hd.mono hes hcs), h.add hf hd' (hd.mono hfs hds)] at he'
  linarith

private abbrev pU := Ultrafilter.of (atTop : Filter ℕ)
private abbrev along := (pU : Filter ℕ)

private theorem large_set {S : Set ℕ} (h : S ∈ along) : S.Infinite := by
  intro hf
  have hc : Sᶜ ∈ along := (show along ≤ cofinite by
    rw [Nat.cofinite_eq_atTop]; exact Ultrafilter.of_le _) hf.compl_mem_cofinite
  exact (Filter.nonempty_of_mem (inter_mem h hc)).elim fun _ hx ↦ hx.2 hx.1

private def limitCost (A : Set (Set X)) (φ : ℕ → Set X → ℝ) (U : Set X) :=
  P U + limUnder along fun n ↦ amount A (φ n) U

variable {φ : ℕ → Set X → ℝ}

private theorem limitAmount (ha : Alg A) (hp : ∀ n, Charge A (φ n) M) (U : Set X) :
    Tendsto (fun n ↦ amount A (φ n) U) along (𝓝 (limitCost A φ U - P U)) := by
  rw [limitCost, add_sub_cancel_left]
  exact Banach.tendsto_ultralimit_of_abs_le pU fun n ↦ (hp n).bound ha U

private theorem costLimit (ha : Alg A) (hp : ∀ n, Charge A (φ n) M) :
    Cost A (limitCost A φ) := by
  refine ⟨fun U hU ↦ ?_, fun {U V} hu hv hd ↦ ?_⟩
  · apply sub_nonneg.mp
    exact ge_of_tendsto (limitAmount ha hp U) (Eventually.of_forall fun n ↦
      (abs_nonneg _).trans ((hp n).dom ha hU Subset.rfl))
  have h₁ := tendsto_nhds_unique (limitAmount ha hp (U ∪ V))
    (((limitAmount ha hp U).add (limitAmount ha hp V)).congr
      (fun n ↦ ((hp n).add_amount ha hu hv hd).symm))
  have he : P (U ∪ V) = P U + P V := measureReal_union hd (ha.meas _ hv)
  linarith


private def Peak (A : Set (Set X)) (ν μ : Set X → ℝ) (t b : ℝ) :=
  ∃ E ∈ A, ∃ F ∈ A, Disjoint E F ∧ ν E ≤ t ∧ ν F ≤ t ∧ b ≤ |μ E - μ F|

private def Spike (A : Set (Set X)) (φ : ℕ → Set X → ℝ) (γ : ℝ) :=
  ∀ δ : ℝ, 0 < δ → ∀ᶠ n in along, ∃ E ∈ A, limitCost A φ E ≤ δ ∧ γ ≤ |φ n E|

private theorem saturate (ha : Alg A) (hp : ∀ n, Charge A (φ n) M) {γ : ℝ} (hg : 0 < γ)
    (hsp : Spike A φ (32 * γ)) :
    ∃ b ≥ 31 * γ, ∃ t : ℝ, 0 < t ∧
      (∀ δ : ℝ, 0 < δ → ∀ᶠ n in along, Peak A (limitCost A φ) (φ n) δ b) ∧
      ∀ᶠ n in along, ¬ Peak A (limitCost A φ) (φ n) t (b + γ) := by
  let S := {b : ℝ | ∀ δ : ℝ, 0 < δ → ∀ᶠ n in along, Peak A (limitCost A φ) (φ n) δ b}
  have h₀ := ha.basic _ isClopen_empty
  have hz : limitCost A φ ∅ = 0 := by
    have he := (costLimit ha hp).add h₀ h₀ (by simp)
    rw [union_empty] at he
    linarith
  have hmem : 32 * γ ∈ S := by
    intro δ hd
    filter_upwards [hsp δ hd] with n hn
    obtain ⟨E, hE, h₁, h₂⟩ := hn
    exact ⟨E, hE, ∅, h₀, by simp, h₁, hz.trans_le hd.le,
      by rwa [(hp n).zero ha, sub_zero]⟩
  have hb : BddAbove S := by
    refine ⟨2 * M, fun b h ↦ ?_⟩
    obtain ⟨n, E, he, F, hf, -, -, -, hs⟩ := (h 1 zero_lt_one).exists
    exact hs.trans ((abs_sub _ _).trans ((add_le_add ((hp n).norm _ he) ((hp n).norm _ hf)).trans_eq
      (two_mul _).symm))
  obtain ⟨b, hb', hlt⟩ := exists_lt_of_lt_csSup (show S.Nonempty from ⟨_, hmem⟩)
    (sub_lt_self (sSup S) hg)
  have hn : b + γ ∉ S := fun h ↦ by linarith [le_csSup hb h]
  change ¬ ∀ δ : ℝ, 0 < δ → ∀ᶠ n in along, Peak A (limitCost A φ) (φ n) δ (b + γ) at hn
  push Not at hn
  obtain ⟨t, ht, he⟩ := hn
  exact ⟨b, by linarith [le_csSup hb hmem], t, ht, hb', he⟩

private def Detect (A : Set (Set X)) (φ : ℕ → Set X → ℝ) (γ t : ℝ)
    (k : ℕ) (E F : Set X) :=
  ∃ n ≥ k, ∀ B ∈ A, limitCost A φ B ≤ t / 2 → E ⊆ B → Disjoint F B → γ ≤ |φ n B|

private theorem detect (ha : Alg A) (hp : ∀ n, Charge A (φ n) M) {γ b t : ℝ}
    (hg : 0 < γ) (hb : 31 * γ ≤ b)
    {E F : Set X} (he : E ∈ A) (hf : F ∈ A) (hd : Disjoint E F)
    (hf' : limitCost A φ F ≤ t / 2) {k n : ℕ} (hn : k ≤ n)
    (hgap : b - 4 * γ ≤ |φ n E - φ n F|) (hmax : |φ n F| ≤ |φ n E|)
    (hbad : ¬ Peak A (limitCost A φ) (φ n) t (b + γ)) : Detect A φ γ t k E F := by
  refine ⟨n, hn, fun B hB hcost hsub hd' ↦ ?_⟩
  by_contra! hsmall
  let C := B \ E
  have hc := ha.diff hB he
  have hν := costLimit ha hp
  have h₁ : limitCost A φ (F ∪ C) ≤ t := by
    linarith [hν.subadd ha hf hc, hν.mono ha hc hB sdiff_subset]
  have h₂ := hν.mono ha he hB hsub
  have ht := hν.nn hB
  apply hbad
  refine ⟨E, he, _, ha.union hf hc, disjoint_union_right.mpr ⟨hd, disjoint_sdiff_right⟩,
    by linarith, h₁, ?_⟩
  rw [(hp n).add hf hc (hd'.mono_right sdiff_subset), (hp n).sub ha hB he hsub]
  rw [le_abs] at hgap ⊢
  rcases hgap with h | h
  · left
    have h₃ : b - 4*γ ≤ 2 * φ n E := by
      rcases le_abs.mp ((neg_le_abs _).trans hmax) with h' | h' <;> linarith
    linarith [(abs_lt.mp hsmall).2]
  right
  have h₃ : b - 4*γ ≤ -2 * φ n E := by
    rcases le_abs.mp ((le_abs_self _).trans hmax) with h' | h' <;> linarith
  linarith [(abs_lt.mp hsmall).1]

private theorem make_task (ha : Alg A) (hp : ∀ n, Charge A (φ n) M) {γ : ℝ}
    (hg : 0 < γ) (hsp : Spike A φ (32 * γ)) :
    ∃ T : Task, Valid A T ∧ T.cost = limitCost A φ ∧ ∃ t : ℝ, 0 < t ∧
      ∀ U ∈ A, T.cost U ≤ T.budget → ∀ k, Detect A φ γ t k (T.pair U k).1 (T.pair U k).2 := by
  classical
  obtain ⟨b, hb, t, ht, h₁, h₂⟩ := saturate ha hp hg hsp
  let ν := limitCost A φ
  have hν := costLimit ha hp
  have aux (U : Set X) (k : ℕ) : ∃ E ∈ A, ∃ F ∈ A, U ∈ A → ν U ≤ γ →
      ν E ≤ tick k ∧ ν F ≤ tick k ∧ Disjoint E F ∧ Disjoint E U ∧ Disjoint F U ∧
        Detect A φ γ t k E F := by
    have h₀ := ha.basic _ isClopen_empty
    by_cases hu : U ∈ A ∧ ν U ≤ γ
    case neg => exact ⟨_, h₀, _, h₀, fun h h' ↦ (hu ⟨h,h'⟩).elim⟩
    obtain ⟨hu, hνu⟩ := hu
    have hsmall : ∀ᶠ n in along, amount A (φ n) U < 2*γ :=
      (limitAmount ha hp U).eventually (gt_mem_nhds (by
        change ν U - P U < _
        linarith [show 0 ≤ P U from measureReal_nonneg]))
    have hδ : 0 < min (tick k) (t/2) := by unfold tick; positivity
    obtain ⟨n, hn, hs, hbad, E, he, F, hf, hd, he', hf', hgap⟩ :=
      (((eventually_ge_atTop k).filter_mono (show along ≤ atTop from Ultrafilter.of_le _)).and
        (hsmall.and (h₂.and (h₁ _ hδ)))).exists
    have cut (V) (hv : V ∈ A) : |φ n V - φ n (V \ U)| ≤ 2*γ := by
      have heq := (hp n).add (ha.inter hv hu) (ha.diff hv hu) disjoint_sdiff_inter.symm
      rw [inter_union_sdiff] at heq
      rw [heq, add_sub_cancel_right]
      exact ((hp n).dom ha (ha.inter hv hu) inter_subset_right).trans hs.le
    have hgap' : b - 4 * γ ≤ |φ n (E \ U) - φ n (F \ U)| := by
      rw [le_abs] at hgap ⊢
      rcases hgap with h | h
      · left; linarith [(abs_le.mp (cut E he)).2, (abs_le.mp (cut F hf)).1]
      · right; linarith [(abs_le.mp (cut E he)).1, (abs_le.mp (cut F hf)).2]
    have hE := ha.diff he hu
    have hF := ha.diff hf hu
    have hE' := le_min_iff.mp ((hν.mono ha hE he sdiff_subset).trans he')
    have hF' := le_min_iff.mp ((hν.mono ha hF hf sdiff_subset).trans hf')
    have hd' := hd.mono (show E \ U ⊆ E from sdiff_subset) (show F \ U ⊆ F from sdiff_subset)
    rcases le_total |φ n (F \ U)| |φ n (E \ U)| with hx | hx
    · exact ⟨_, hE, _, hF, fun _ _ ↦ ⟨hE'.1, hF'.1, hd', disjoint_sdiff_left,
        disjoint_sdiff_left, detect ha hp hg hb hE hF hd' hF'.2 hn hgap' hx hbad⟩⟩
    rw [abs_sub_comm] at hgap'
    exact ⟨_, hF, _, hE, fun _ _ ↦ ⟨hF'.1, hE'.1, hd'.symm, disjoint_sdiff_left,
      disjoint_sdiff_left, detect ha hp hg hb hF hE hd'.symm hE'.2 hn hgap' hx hbad⟩⟩
  choose E he F hf hw using aux
  exact ⟨⟨ν, γ, fun U k ↦ (E U k,F U k)⟩, ⟨hν, hg, fun U _ k ↦ ⟨he U k, hf U k⟩,
    fun U hu h k ↦ let h' := hw U k hu h;
                    ⟨he U k, hf U k, h'.1, h'.2.1, h'.2.2.1, h'.2.2.2.1, h'.2.2.2.2.1⟩⟩,
    rfl, t, ht, fun U hu h k ↦ (hw U k hu h).2.2.2.2.2⟩

private theorem no_spike (ha : Alg A) (hr : Rich A) (hp : ∀ n, Charge A (φ n) M)
    (hn : ∀ U ∈ A, Tendsto (fun n ↦ φ n U) atTop (𝓝 0))
    {γ : ℝ} (hg : 0 < γ) (hsp : Spike A φ (32 * γ)) : False := by
  obtain ⟨T, hT, heq, t, ht, htest⟩ := make_task ha hp hg hsp
  obtain ⟨B, hb, hd, hhit⟩ := hr T hT
  have hb' (i) := hb (mem_range_self i)
  have hex : ∃ j, T.cost (B j) ≤ t / 2 := by
    by_contra! h
    obtain ⟨q,hq⟩ := exists_nat_gt (T.cost univ / (t/2))
    rw [div_lt_iff₀ (half_pos ht)] at hq
    obtain ⟨hs, hs'⟩ := hT.charge.sum ha (Finset.range q) B (fun j _ ↦ hb' j) hd
    have hle := hT.charge.mono ha hs (ha.basic _ isClopen_univ) (subset_univ _)
    rw [hs'] at hle
    have hge := Finset.card_nsmul_le_sum (Finset.range q) (fun j ↦ T.cost (B j))
      (t/2) (fun j _ ↦ (h j).le)
    rw [nsmul_eq_mul, Finset.card_range] at hge
    exact hq.not_ge (hge.trans hle)
  obtain ⟨j, hj⟩ := hex
  rw [heq] at hj
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((hn (B j) (hb' j)).abs.eventually
    (gt_mem_nhds (by rwa [abs_zero] : |(0 : ℝ)| < γ)))
  obtain ⟨U, hu, h, k, hk, hs, hf⟩ := hhit j N
  obtain ⟨n, hn', h₁⟩ := htest U hu h k
  exact (hN n (hk.trans hn')).not_ge (h₁ (B j) (hb' j) hj hs hf)



variable {K : Type} [TopologicalSpace K]

private structure Model (A : Set (Set X)) (K : Type) [TopologicalSpace K] where
  point : X → K
  dense : DenseRange point
  pull : ∀ U, IsClopen U → point ⁻¹' U ∈ A
  lift : ∀ U ∈ A, ∃ B, IsClopen B ∧ point ⁻¹' B = U

private theorem finite_cover {ι : Type} {D : Set K} (hd : IsCompact D)
    {f : X → K} (ha : Alg A) {U : ι → Set K} (hc : ∀ i, IsClopen (U i))
    (hp : ∀ i, f ⁻¹' U i ∈ A) (hs : D ⊆ ⋃ i, U i) :
    ∃ B, IsClopen B ∧ f ⁻¹' B ∈ A ∧ D ⊆ B ∧ B ⊆ ⋃ i, U i := by
  obtain ⟨s, h⟩ := hd.elim_finite_subcover _ (fun i ↦ (hc i).isOpen) hs
  refine ⟨_, isClopen_biUnion_finset (fun i _ ↦ hc i), ?_, h,
    iUnion₂_subset fun i _ ↦ subset_iUnion _ i⟩
  clear h
  classical
  induction s using Finset.induction_on with
  | empty => simpa using ha.basic _ isClopen_empty
  | insert i s _ ih =>
    rw [Finset.set_biUnion_insert, preimage_union]
    exact ha.union (hp i) ih

private theorem stone (ha : Alg A) :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧
      TotallyDisconnectedSpace K ∧ Nonempty (Model A K) := by
  classical
  let e : X → A → Bool := fun x U ↦ decide (x ∈ U.val)
  let K := ↥(closure (range e))
  let f : X → K := fun x ↦ ⟨e x, subset_closure (mem_range_self _)⟩
  have hden : DenseRange f := by
    have h := (denseRange_inclusion_iff (s := range e) subset_closure).mpr Subset.rfl
    exact h.comp (show Function.Surjective (rangeFactorization e) by
      rintro ⟨_, x, rfl⟩; exact ⟨x,rfl⟩).denseRange
      (continuous_inclusion _)
  let D (U : A) := {x : K | x.val U = true}
  have hd (U) : IsClopen (D U) := (isClopen_discrete {true}).preimage
    ((continuous_apply U).comp continuous_subtypeVal)
  have he (U : A) : f ⁻¹' D U = U.val := by ext; simp [D, f, e]
  have hsep (x y : K) (hne : x ≠ y) :
      ∃ B, IsClopen B ∧ f ⁻¹' B ∈ A ∧ x ∈ B ∧ y ∉ B := by
    obtain ⟨U, hu⟩ : ∃ U, x.val U ≠ y.val U := by
      by_contra! h
      exact hne (Subtype.ext (funext h))
    by_cases hx : x.val U = true
    · exact ⟨D U, hd U, (he U).symm ▸ U.property, hx, fun h ↦ hu (hx.trans h.symm)⟩
    refine ⟨(D U)ᶜ, (hd U).compl, ?_, hx, fun h ↦ h ?_⟩
    · rw [preimage_compl, he, compl_eq_univ_sdiff]
      exact ha.diff (ha.basic _ isClopen_univ) U.property
    · change y.val U = true; grind
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  refine ⟨K, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨f, hden, fun U hU ↦ ?_, fun U hu ↦ ⟨D ⟨U,hu⟩, hd _, he _⟩⟩⟩
  have aux (x : U) : ∃ V, IsClopen V ∧ f ⁻¹' V ∈ A ∧ x.val ∈ V ∧ V ⊆ U := by
    choose B hB hp hm hn using fun y : ↥(Uᶜ) ↦ hsep y.val x.val (by
      intro h; exact y.property (h.symm ▸ x.property))
    obtain ⟨C, hc, ha', h₁, h₂⟩ := finite_cover hU.compl.isClosed.isCompact ha hB hp
      (fun y hy ↦ mem_iUnion.mpr ⟨⟨y,hy⟩, hm _⟩)
    refine ⟨Cᶜ, hc.compl, ?_, fun h ↦ ?_, fun y hy ↦ by_contra fun h ↦ hy (h₁ h)⟩
    · rw [preimage_compl, compl_eq_univ_sdiff]
      exact ha.diff (ha.basic _ isClopen_univ) ha'
    obtain ⟨y, hy⟩ := mem_iUnion.mp (h₂ h)
    exact hn y hy
  choose B hB hp hm hs using aux
  obtain ⟨C, -, hc, h₁, h₂⟩ := finite_cover hU.isClosed.isCompact ha hB hp
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x,hx⟩, hm _⟩)
  rw [subset_antisymm h₁ (h₂.trans (iUnion_subset hs))]
  exact hc

private def char (U : Set K) (hu : IsClopen U) : C(K, ℝ) :=
  ⟨U.indicator (fun _ ↦ 1), hu.continuous_indicator continuous_const⟩

private def imageSet (S : Model A K) (U : Set X) : Set K :=
  open Classical in if h : U ∈ A then (S.lift U h).choose else ∅

private theorem image_prop (S : Model A K) {U : Set X} (hu : U ∈ A) :
    IsClopen (imageSet S U) ∧ S.point ⁻¹' imageSet S U = U := by
  rw [imageSet, dite_eq_left hu]
  exact (S.lift U hu).choose_spec

private def test (S : Model A K) (U : Set X) : C(K, ℝ) :=
  open Classical in if h : U ∈ A then char (imageSet S U) (image_prop S h).1 else 0

private theorem test_apply (S : Model A K) {U : Set X} (hu : U ∈ A) (x : X) :
    test S U (S.point x) = U.indicator (fun _ ↦ 1) x := by
  rw [test, dite_eq_left hu]
  have hx : S.point x ∈ imageSet S U ↔ x ∈ U := Set.ext_iff.mp (image_prop S hu).2 x
  by_cases h : x ∈ U
  · simp [char, h, hx.mpr h]
  · simp [char, h, mt hx.mp h]


variable [CompactSpace K]

private theorem norm_by_dense (S : Model A K) {f : C(K, ℝ)} {b : ℝ}
    (hb : 0 ≤ b) (h : ∀ x, |f (S.point x)| ≤ b) : ‖f‖ ≤ b :=
  (ContinuousMap.norm_le _ hb).mpr fun y ↦ S.dense.induction_on
    (p := fun y ↦ |f y| ≤ b) y (isClosed_le f.continuous.abs continuous_const) h

private theorem test_charge (ha : Alg A) (S : Model A K)
    (p : C(K, ℝ) →L[ℝ] ℝ) (hm : ‖p‖ ≤ M) : Charge A (fun U ↦ p (test S U)) M := by
  refine ⟨fun U hu ↦ ?_, fun {U V} hu hv hd ↦ ?_⟩
  · have ht : ‖test S U‖ ≤ 1 := by
      apply norm_by_dense S zero_le_one
      intro x
      rw [test_apply _ hu]
      by_cases hx : x ∈ U <;> simp [hx]
    change ‖p (test S U)‖ ≤ _
    exact (p.le_opNorm _).trans ((mul_le_of_le_one_right (norm_nonneg _) ht).trans hm)
  · rw [← map_add]
    refine congrArg p (ContinuousMap.ext (congrFun (S.dense.equalizer
      (test S (U ∪ V)).continuous (test S U + test S V).continuous ?_)))
    funext x
    simp only [Function.comp_apply, ContinuousMap.add_apply, test_apply _ (ha.union hu hv),
      test_apply _ hu, test_apply _ hv, indicator_union_of_disjoint hd]

private theorem Charge.sum (h : Charge A μ M) (ha : Alg A) {ι : Type} (s : Finset ι)
    (f : ι → Set X) (hf : ∀ i, f i ∈ A) (hd : Pairwise fun i j ↦ Disjoint (f i) (f j)) :
    (⋃ i ∈ s, f i) ∈ A ∧ μ (⋃ i ∈ s, f i) = ∑ i ∈ s, μ (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using And.intro (ha.basic _ isClopen_empty) (h.zero ha)
  | @insert i s hi ih =>
    rw [Finset.set_biUnion_insert, Finset.sum_insert hi, h.add (hf i) ih.1
      (disjoint_iUnion₂_right.mpr fun j hj ↦ hd (by rintro rfl; contradiction)), ih.2]
    exact ⟨ha.union (hf i) ih.1, rfl⟩

private theorem Charge.sum_abs (h : Charge A μ M) (ha : Alg A) {ι : Type} (s : Finset ι)
    (f : ι → Set X) (hf : ∀ i, f i ∈ A) (hd : Pairwise fun i j ↦ Disjoint (f i) (f j)) :
    ∑ i ∈ s, |μ (f i)| ≤ 2 * M := by
  obtain ⟨q, -, hq⟩ := exists_half_sum s fun i ↦ μ (f i)
  obtain ⟨hu, he⟩ := h.sum ha q f hf hd
  rw [← he] at hq
  exact hq.trans (by linarith [h.norm _ hu])

variable [T2Space K] [TotallyDisconnectedSpace K]

private theorem approximate (S : Model A K) {ι : Type} [Finite ι] (f : ι → C(K, ℝ))
    {δ : ℝ} (hd : 0 < δ) :
    ∃ (n : ℕ) (U : Fin n → Set X) (p : Fin n → K), (∀ j, U j ∈ A) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) ∧
      ∀ i, ‖f i - ∑ j, f i (p j) • test S (U j)‖ ≤ δ := by
  classical
  let V (x : K) : TopologicalSpace.Opens K :=
    ⟨⋂ i, {y | |f i y - f i x| < δ}, isOpen_iInter_of_finite fun i ↦
      isOpen_lt ((f i).continuous.sub continuous_const).abs continuous_const⟩
  have hV : TopologicalSpace.IsOpenCover V := by
    apply TopologicalSpace.IsOpenCover.mk
    apply SetLike.coe_injective
    rw [TopologicalSpace.Opens.coe_iSup, TopologicalSpace.Opens.coe_top]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, mem_iInter.mpr fun i ↦ by
      change |f i x - f i x| < δ
      simpa using hd⟩
  obtain ⟨n, W, hw, hc, hdj⟩ := hV.exists_finite_nonempty_disjoint_clopen_cover
  choose p hp using fun j ↦ (hw j).2
  let U (j) := S.point ⁻¹' (W j : Set K)
  have hu (j) : U j ∈ A := S.pull _ (W j).isClopen
  have hdis : Pairwise fun i j ↦ Disjoint (U i) (U j) := fun i j h ↦
    (TopologicalSpace.Clopens.coe_disjoint.mpr (hdj h)).preimage _
  refine ⟨n, U, p, hu, hdis, fun i ↦ norm_by_dense S hd.le fun x ↦ ?_⟩
  obtain ⟨j,hj⟩ := mem_iUnion.mp (hc (mem_univ (S.point x)))
  have hx : x ∈ U j := hj
  rw [ContinuousMap.sub_apply, ContinuousMap.sum_apply,
    Finset.sum_eq_single_of_mem j (Finset.mem_univ _) fun k _ hk ↦ ?_]
  · rw [ContinuousMap.smul_apply, smul_eq_mul, test_apply S (hu j),
      indicator_of_mem hx, mul_one]
    exact (show |f i (S.point x) - f i (p j)| < δ from mem_iInter.mp (hp j hj) i).le
  · rw [ContinuousMap.smul_apply, test_apply S (hu k),
      indicator_of_notMem (disjoint_left.mp (hdis hk.symm) hx), smul_zero]


private theorem large_patterns (ha : Alg A) (S : Model A K)
    (p : ℕ → (C(K, ℝ) →L[ℝ] ℝ)) (hm : 0 < M) (hp : ∀ n, ‖p n‖ ≤ M)
    {C : ℝ} (hc : 0 < C) (I : Finset ℕ) (hi : I.Nonempty)
    (hpat : ∀ ε : I → Bool, ∃ f : C(K, ℝ), ‖f‖ ≤ C ∧ ∀ i : I, p i f = sg (ε i)) :
    ∃ G : I → Set X, (∀ j, G j ∈ A) ∧ Pairwise (fun i j ↦ Disjoint (G i) (G j)) ∧
      (I.card : ℝ) ≤ 16 * M * C ^ 2 * ∑ i : I, |p i (test S (G i))| := by
  classical
  have : Nonempty I := hi.to_subtype
  choose f hf hpat' using hpat
  obtain ⟨n, U, y, hu, hd, happrox⟩ := approximate S f (by positivity : 0 < 1 / (2 * M))
  let a (i : I) (j : Fin n) := p i (test S (U j))
  have hμ (i : I) := test_charge ha S (p i) (hp i)
  obtain ⟨c, h⟩ := card_le_sum_max a (by positivity : 0 < 2 * M) hc
    (fun i ↦ (hμ i).sum_abs ha Finset.univ U hu hd) fun ε ↦ by
      refine ⟨fun j ↦ f ε (y j), fun j ↦ ((f ε).norm_coe_le_norm _).trans (hf ε), fun i ↦ ?_⟩
      let g := ∑ j, f ε (y j) • test S (U j)
      have he : ∑ j, a i j * f ε (y j) = p i g := by
        simp only [g, map_sum, map_smul, smul_eq_mul, a]
        exact Finset.sum_congr rfl fun _ _ ↦ mul_comm _ _
      have hl : |p i (f ε - g)| ≤ 1 / 2 := by
        rw [← Real.norm_eq_abs]
        exact ((p i).le_opNorm _).trans ((mul_le_mul (hp i) (happrox ε)
          (norm_nonneg _) hm.le).trans_eq (by field_simp))
      have hl' : |sg (ε i) * p i (f ε - g)| ≤ 1 / 2 := by rwa [abs_mul, abs_sg, one_mul]
      rw [map_sub, hpat', mul_sub, sg_mul_self] at hl'
      rw [he]
      linarith [(abs_le.mp hl').2]
  choose D hD hsum using fun i : I ↦ exists_half_sum (Finset.univ.filter fun j ↦ c j = i) (a i)
  let G (i : I) := ⋃ j ∈ D i, U j
  refine ⟨G, fun i ↦ ((hμ i).sum ha (D i) U hu hd).1, fun i j hij ↦ ?_, ?_⟩
  · refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨s, hs, hs'⟩ := mem_iUnion₂.mp hx
    obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp hy
    have he : s = t := by_contra fun h ↦ disjoint_left.mp (hd h) hs' ht'
    subst t
    exact hij (((Finset.mem_filter.mp (hD _ hs)).2).symm.trans (Finset.mem_filter.mp (hD _ ht)).2)
  · have he : ∑ j, |a (c j) j| = ∑ i : I, ∑ j with c j = i, |a i j| := by
      rw [← Finset.sum_fiberwise Finset.univ c]
      exact Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j hj ↦ by
        rw [(Finset.mem_filter.mp hj).2]
    have hle : ∑ j, |a (c j) j| ≤ 2 * ∑ i : I, |p i (test S (G i))| := by
      rw [he, Finset.mul_sum]
      refine Finset.sum_le_sum fun i _ ↦ ?_
      have hq : p i (test S (G i)) = ∑ j ∈ D i, a i j := ((hμ i).sum ha _ U hu hd).2
      rw [hq]
      exact hsum i
    rw [Fintype.card_coe] at h
    linarith [mul_le_mul_of_nonneg_left hle (by positivity : 0 ≤ 4 * (2 * M) * C ^ 2)]

private theorem spike_of_patterns (ha : Alg A) (S : Model A K)
    (p : ℕ → (C(K, ℝ) →L[ℝ] ℝ)) (hm : 0 < M) (hp : ∀ n, ‖p n‖ ≤ M)
    {C : ℝ} (hc : 0 < C)
    (hpat : ∀ (I : Finset ℕ) (ε : I → Bool), ∃ f, ‖f‖ ≤ C ∧ ∀ i : I, p i f = sg (ε i)) :
    Spike A (fun n U ↦ p n (test S U)) (1 / (32 * M * C ^ 2)) := by
  classical
  let φ (n : ℕ) (U) := p n (test S U)
  have hφ (n) : Charge A (φ n) M := test_charge ha S (p n) (hp n)
  let ν := limitCost A φ
  have hν : Cost A ν := costLimit ha hφ
  let γ := 1 / (32 * M * C ^ 2)
  have hg : 0 < γ := by unfold γ; positivity
  intro δ hδ
  by_contra hn
  have he : ∀ᶠ n in along, ¬ ∃ E ∈ A, ν E ≤ δ ∧ γ ≤ |φ n E| :=
    Ultrafilter.frequently_iff_eventually.mp (fun h ↦ hn (h.mono fun _ hh ↦ of_not_not hh))
  have hi := large_set he
  obtain ⟨q, hq⟩ := exists_nat_gt (M / δ * ν univ / γ)
  have hq' : 0 < (q : ℝ) := lt_of_le_of_lt
    (div_nonneg (mul_nonneg (by positivity) (hν.nn (ha.basic _ isClopen_univ))) hg.le) hq
  obtain ⟨I, hs, hiq⟩ := hi.exists_subset_card_eq q
  have hI : I.Nonempty := Finset.card_pos.mp (hiq.symm ▸ Nat.cast_pos.mp hq')
  obtain ⟨G, hG, hd, hbig⟩ := large_patterns ha S p hm hp hc I hI (hpat I)
  obtain ⟨hu, hu'⟩ := hν.sum ha Finset.univ G (fun i _ ↦ hG i) hd
  have hcost := hν.mono ha hu (ha.basic _ isClopen_univ) (subset_univ _)
  rw [hu'] at hcost
  have ht (i : I) : |φ i (G i)| ≤ γ + M / δ * ν (G i) := by
    by_cases h : ν (G i) ≤ δ
    · have hlt : |φ i (G i)| < γ := lt_of_not_ge fun hx ↦ hs i.property ⟨_, hG i, h, hx⟩
      exact hlt.le.trans (le_add_of_nonneg_right
        (mul_nonneg (by positivity) (hν.nn (hG i))))
    · have hl := mul_le_mul_of_nonneg_left (not_le.mp h).le (by positivity : 0 ≤ M / δ)
      rw [div_mul_cancel₀ _ hδ.ne'] at hl
      linarith [(hφ i).norm _ (hG i)]
  have hsum := Finset.sum_le_sum (s := Finset.univ) fun i _ ↦ ht i
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_coe,
    nsmul_eq_mul, ← Finset.mul_sum, hiq] at hsum
  rw [div_lt_iff₀ hg] at hq
  have hus : ∑ i : I, |p i (test S (G i))| < 2 * q * γ := by
    change ∑ i : I, |φ i (G i)| < _
    linarith [mul_le_mul_of_nonneg_left hcost (by positivity : 0 ≤ M / δ)]
  rw [hiq] at hbig
  have hbad := hbig.trans_lt (mul_lt_mul_of_pos_left hus (by positivity))
  have heq : 16 * M * C ^ 2 * (2 * q * γ) = q := by unfold γ; field_simp; norm_num
  exact hbad.ne heq.symm

private theorem grothendieck (ha : Alg A) (hr : Rich A) (S : Model A K) :
    IsGrothendieckCK K := by
  rintro ⟨T, ⟨hadd, hmul, N, -, hN⟩, hsurj⟩
  let L' : C(K, ℝ) →ₗ[ℝ] C(OnePoint ℕ, ℝ) :=
    { toFun := T
      map_add' := fun f g ↦ ContinuousMap.ext (hadd f g)
      map_smul' := fun c f ↦ ContinuousMap.ext (hmul c f) }
  let R : C(K, ℝ) →L[ℝ] C(OnePoint ℕ, ℝ) := L'.mkContinuous N fun f ↦ by
    have h1 := hN f ‖f‖ (norm_nonneg f) f.norm_coe_le_norm
    exact (ContinuousMap.norm_le _ ((abs_nonneg _).trans (h1 ∞))).2 h1
  obtain ⟨C, hc, hpre⟩ := R.exists_preimage_norm_le hsurj
  let p (n : ℕ) : C(K, ℝ) →L[ℝ] ℝ :=
    ((ContinuousMap.evalCLM ℝ (n : OnePoint ℕ) : C(OnePoint ℕ, ℝ) →L[ℝ] ℝ) -
      ContinuousMap.evalCLM ℝ ∞).comp R
  have he (n f) : p n f = R f n - R f ∞ := rfl
  let M := 2 * ‖R‖ + 1
  have hm : 0 < M := by unfold M; positivity
  have hp (n) : ‖p n‖ ≤ M := by
    refine ContinuousLinearMap.opNorm_le_bound _ hm.le fun f ↦ ?_
    rw [he]
    unfold M
    linarith [norm_sub_le (R f n) (R f ∞), (R f).norm_coe_le_norm n,
      (R f).norm_coe_le_norm ∞, R.le_opNorm f, norm_nonneg f]
  have hnull (f : C(K, ℝ)) : Tendsto (fun n ↦ p n f) atTop (𝓝 0) := by
    have h₁ : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 ∞) := by
      rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
      exact OnePoint.tendsto_coe_infty
    have h₂ := (((R f).continuous.tendsto ∞).comp h₁).sub_const (R f ∞)
    rwa [sub_self] at h₂
  let γ := 1 / (32 * M * C ^ 2)
  have hg : 0 < γ := by unfold γ; positivity
  refine no_spike ha hr (fun n ↦ test_charge ha S (p n) (hp n))
    (fun U _ ↦ hnull (test S U)) (by positivity : 0 < γ / 32) ?_
  rw [mul_div_cancel₀ _ (by norm_num : (32 : ℝ) ≠ 0)]
  refine spike_of_patterns ha S p hm hp hc fun I ε ↦ ?_
  let y (n : ℕ) := if h : n ∈ I then sg (ε ⟨n,h⟩) else 0
  have hy : Tendsto y atTop (𝓝 0) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop (I.sup id)] with n hn
    have h : n ∉ I := fun h ↦ hn.not_ge (Finset.le_sup (f := id) h)
    simp [y, h]
  let Y : C(OnePoint ℕ, ℝ) := OnePoint.continuousMapMkNat y 0 hy
  have hY (n : ℕ) : Y n = y n := rfl
  have hz : Y ∞ = 0 := rfl
  have hle : ‖Y‖ ≤ 1 := (ContinuousMap.norm_le _ zero_le_one).mpr fun x ↦ by
    induction x using OnePoint.rec with
    | infty => rw [hz, norm_zero]; exact zero_le_one
    | coe n =>
      rw [hY, Real.norm_eq_abs]
      unfold y
      split
      · rw [abs_sg]
      · rw [abs_zero]; exact zero_le_one
  obtain ⟨f, hf, hfc⟩ := hpre Y
  refine ⟨f, hfc.trans (mul_le_of_le_one_right hc.le hle), fun i ↦ ?_⟩
  rw [he, hf, hY, hz, sub_zero]
  exact dite_eq_left i.property


private theorem pull_measurable (ha : Alg A) (S : Model A K) (f : C(K, ℝ)) :
    Measurable (fun x ↦ f (S.point x)) := by
  have aux (n : ℕ) : ∃ g : X → ℝ, Measurable g ∧
      ∀ x, |f (S.point x) - g x| ≤ tick n := by
    obtain ⟨q, U, p, hu, -, h⟩ := approximate S (fun _ : Unit ↦ f)
      (by unfold tick; positivity : 0 < tick n)
    let g := ∑ j, f (p j) • test S (U j)
    refine ⟨fun x ↦ g (S.point x), ?_, fun x ↦
      ((f - g).norm_coe_le_norm (S.point x)).trans (h ())⟩
    simp only [g, ContinuousMap.sum_apply, ContinuousMap.smul_apply, smul_eq_mul]
    apply Finset.measurable_fun_sum
    intro j _
    simp_rw [test_apply S (hu j)]
    exact measurable_const.mul (measurable_const.indicator (ha.meas _ (hu j)))
  choose g hg h using aux
  refine measurable_of_tendsto_metrizable hg (tendsto_pi_nhds.mpr fun x ↦
    Metric.tendsto_atTop.mpr fun ε he ↦ ?_)
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt he
  refine ⟨n, fun k hk ↦ ?_⟩
  rw [dist_comm, Real.dist_eq]
  exact (h k x).trans_lt (lt_of_le_of_lt (by unfold tick; gcongr) hn)

private def functional (ha : Alg A) (S : Model A K) (n : ℕ) : C(K, ℝ) →L[ℝ] ℝ := by
  have hi (f : C(K, ℝ)) : Integrable (fun x ↦ r n x * f (S.point x)) m := by
    refine Integrable.of_bound (((r n).continuous.measurable.mul
      (pull_measurable ha S f)).aestronglyMeasurable) ‖f‖ (Eventually.of_forall fun x ↦ ?_)
    rw [Real.norm_eq_abs, abs_mul, show |r n x| = 1 from abs_sg _, one_mul]
    exact f.norm_coe_le_norm _
  let l : C(K, ℝ) →ₗ[ℝ] ℝ :=
    { toFun f := ∫ x, r n x * f (S.point x) ∂m
      map_add' f g := by
        simp only [ContinuousMap.add_apply, mul_add]
        exact integral_add (hi f) (hi g)
      map_smul' c f := by
        simp only [ContinuousMap.smul_apply, RingHom.id_apply, smul_eq_mul]
        rw [← integral_const_mul]
        exact integral_congr_ae (Eventually.of_forall fun _ ↦ by ring) }
  refine (n : ℝ) • l.mkContinuous 1 fun f ↦ ?_
  rw [one_mul]
  have h := norm_integral_le_of_norm_le_const (μ := m) (f := fun x ↦ r n x * f (S.point x))
    (C := ‖f‖) (Eventually.of_forall fun x ↦ by
      rw [Real.norm_eq_abs, abs_mul, show |r n x| = 1 from abs_sg _, one_mul]
      exact f.norm_coe_le_norm _)
  rw [probReal_univ, mul_one] at h
  exact h

private theorem on_clopen (ha : Alg A) (S : Model A K) {U : Set K}
    (hu : IsClopen U) {f : C(K, ℝ)}
    (hf : ∀ x, (x ∈ U → f x = 1) ∧ (x ∉ U → f x = 0)) (n : ℕ) :
    functional ha S n f = L n (S.point ⁻¹' U) := by
  have he : (fun x ↦ r n x * f (S.point x)) = (S.point ⁻¹' U).indicator (r n) := by
    ext x
    by_cases h : S.point x ∈ U
    · rw [(hf _).1 h, mul_one, indicator_of_mem (show x ∈ S.point ⁻¹' U from h)]
    rw [(hf _).2 h, mul_zero, indicator_of_notMem (show x ∉ S.point ⁻¹' U from h)]
  change (n : ℝ) * (∫ x, r n x * f (S.point x) ∂m) = _
  rw [he, integral_indicator (ha.meas _ (S.pull _ hu))]
  rfl

private theorem bound_clopen (ha : Alg A) (hg : Good A) (S : Model A K) (U : Set K)
    (hu : IsClopen U) (f : C(K, ℝ))
    (hf : ∀ x, (x ∈ U → f x = 1) ∧ (x ∉ U → f x = 0)) :
    ∃ B, ∀ n, |functional ha S n f| ≤ B := by
  obtain ⟨k, -, hk⟩ := hg _ (finite_singleton _) (singleton_subset_iff.mpr (S.pull _ hu))
    _ zero_lt_one 0
  refine ⟨(k : ℝ) + 1, fun n ↦ ?_⟩
  rw [on_clopen ha S hu hf]
  rcases le_total k n with h | h
  · have hle := hk _ (mem_singleton _) univ (fun _ _ _ _ ↦ mem_univ _) n h
    rw [inter_univ] at hle
    exact hle.trans (le_add_of_nonneg_left (Nat.cast_nonneg _))
  rw [abs_L]
  have hq : |Q (S.point ⁻¹' U) (r n)| ≤ 1 :=
    (corr_le _ _).trans ((measureReal_mono (subset_univ _)).trans_eq probReal_univ)
  exact (mul_le_of_le_one_right (Nat.cast_nonneg _) hq).trans
    ((Nat.cast_le.mpr h).trans (le_add_of_nonneg_right zero_le_one))

private theorem unbounded (ha : Alg A) (S : Model A K) :
    ¬ ∃ M : ℝ, ∀ n, ∀ f : C(K, ℝ), (∀ x : K, |f x| ≤ 1) →
      |functional ha S n f| ≤ M := by
  rintro ⟨M, hm⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  let U := {x : X | x n = true}
  have hu : U ∈ A := ha.basic _ ((isClopen_discrete {true}).preimage (continuous_apply n))
  let f := test S U + test S U - 1
  have h (x : X) : f (S.point x) = r n x := by
    simp only [f, ContinuousMap.sub_apply, ContinuousMap.add_apply, ContinuousMap.one_apply,
      test_apply S hu]
    change _ = sg (x n)
    cases hx : x n <;> norm_num [indicator, U, hx, sg]
  have hle (x : K) : |f x| ≤ 1 :=
    S.dense.induction_on (p := fun x ↦ |f x| ≤ 1) x (isClosed_le f.continuous.abs continuous_const)
      fun y ↦ by rw [h]; exact (abs_sg _).le
  have he : functional ha S n f = n := by
    change (n : ℝ) * (∫ x, r n x * f (S.point x) ∂m) = _
    have h₁ (x) : r n x * f (S.point x) = 1 := by rw [h]; exact sg_mul_self _
    simp_rw [h₁]
    simp
  have h' := hm n f hle
  rw [he, Nat.abs_cast] at h'
  exact hn.not_ge h'

omit [CompactSpace K] [T2Space K] [TotallyDisconnectedSpace K] in
private theorem countable_type (ha : Alg A) (S : Model A K) :
    ∃ D : Set (Set K), D.Countable ∧ (∀ U ∈ D, IsClopen U) ∧
      ∀ U, IsClopen U → ∀ ε : ℝ, 0 < ε →
        ∃ V ∈ D, P (S.point ⁻¹' ((U \ V) ∪ (V \ U))) < ε := by
  refine ⟨imageSet S '' {U : Set X | IsClopen U}, clopens_ok.size.image _,
    ?_, fun U hu ε he ↦ ?_⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact (image_prop S (ha.basic U hU)).1
  obtain ⟨V, hv, h₁, h₂⟩ := approx (ha.meas _ (S.pull _ hu)) (half_pos he)
  refine ⟨_, mem_image_of_mem _ hv, ?_⟩
  rw [preimage_union, preimage_sdiff, preimage_sdiff, (image_prop S (ha.basic V hv)).2]
  exact (measureReal_union_le _ _).trans_lt ((add_lt_add h₁ h₂).trans_eq (add_halves _))

/-- Under diamond there is a totally disconnected compact Hausdorff space whose
continuous functions have no bounded linear quotient onto the convergent sequences
and whose clopens fail the Nikodým boundedness test. -/
public theorem disproved0402 (hd : Diamond) :
    ¬ KoszmiderConsistentGrothendieckImpliesNikodym := by
  obtain ⟨A, ha, hg, hr⟩ := construction hd
  obtain ⟨K, _, hc, ht, htd, ⟨S⟩⟩ := stone ha
  intro h
  exact unbounded ha S (h K hc ht htd (grothendieck ha hr S) _ (bound_clopen ha hg S))

/-- The same construction has the countable approximation and individual absolute
continuity required by the catalogue version of property (∗). -/
public theorem disproved3041 (hd : Diamond) :
    ¬ KoszmiderConsistentPropertyStarNotGrothendieck := by
  obtain ⟨A, ha, hg, hr⟩ := construction hd
  obtain ⟨K, _, hc, ht, htd, ⟨S⟩⟩ := stone ha
  obtain ⟨D, hD, hcl, happ⟩ := countable_type ha S
  intro h
  refine h K hc ht htd ⟨fun U ↦ P (S.point ⁻¹' U), D, functional ha S, hD, hcl,
    ?_, ?_, fun _ _ ↦ measureReal_nonneg, ?_, happ, bound_clopen ha hg S, unbounded ha S,
    ?_⟩ (grothendieck ha hr S)
  · exact measureReal_empty
  · exact probReal_univ
  · intro U V _ hv hdj
    exact measureReal_union (hdj.preimage _) (ha.meas _ (S.pull _ hv))
  intro n ε he
  refine ⟨ε / (n + 1), by positivity, fun U hu hU f hf ↦ ?_⟩
  rw [on_clopen ha S hu hf, abs_L]
  have hn := (lt_div_iff₀ (by positivity : (0 : ℝ) < n + 1)).mp hU
  exact (mul_le_mul_of_nonneg_left (corr_le _ _) (Nat.cast_nonneg _)).trans_lt
    (by nlinarith [show 0 ≤ P (S.point ⁻¹' U) from measureReal_nonneg])

/-- A common consistency certificate for the two negative directions. -/
public def consistent : Forcing.ConsistentWithZFC Diamond :=
  Forcing.diamondIndependentOfZFC.toConsistentWithZFC

end

end TopologyByExample.OpenProblems.Resolved.TbeOp0402
