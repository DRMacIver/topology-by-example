/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCyclicHomology
public import TopologyByExample.Theorems.CWComplexExclusions
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Infinite real projective space `ℝP^∞`

We construct the infinite sphere `S^∞` as the unit sphere in the finitely supported sequences
`ℕ →₀ ℝ` equipped with the weak (inductive limit) topology from the finite-dimensional unit spheres
`S^n`, and define `InfiniteRealProjectiveSpace` (`ℝP^∞`) as its quotient by the antipodal action of
`Multiplicative (ZMod 2)`.

## Main results

* `TopologyByExample.InfiniteRealProjectiveSpace.nonempty`
* `TopologyByExample.InfiniteRealProjectiveSpace.asphericalSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.not_finitelyGeneratedHomologySpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.not_acyclicSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.rationallyAcyclicSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.cardinalityContinuum`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric Function
open Convexity
open scoped unitInterval Cardinal

namespace TopologyByExample

private lemma zmod2_eq_zero_or_one (x : ZMod 2) : x = 0 ∨ x = 1 := by
  fin_cases x
  · exact Or.inl rfl
  · exact Or.inr rfl

/-! ### The infinite sphere `S^∞` with the weak topology -/

/-- Sum of squares of a finitely supported real sequence. -/
def infSphereNormSq (x : ℕ →₀ ℝ) : ℝ :=
  x.sum (fun _ r ↦ r ^ 2)

/-- The infinite sphere `S^∞`: finitely supported real sequences of Euclidean norm `1`, equipped
with the weak (colimit) topology induced by the finite-dimensional unit spheres `S^n`. -/
def InfiniteSphere : Type :=
  {x : ℕ →₀ ℝ // infSphereNormSq x = 1}

namespace InfiniteSphere

lemma normSq_nonneg (x : ℕ →₀ ℝ) : 0 ≤ infSphereNormSq x :=
  Finsupp.sum_nonneg fun _ _ ↦ sq_nonneg _

lemma normSq_eq_zero_iff (x : ℕ →₀ ℝ) : infSphereNormSq x = 0 ↔ x = 0 := by
  constructor
  · intro h
    ext n
    have h0 : ∀ i ∈ x.support, (x i) ^ 2 = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg fun i _ ↦ sq_nonneg (x i)).mp h
    by_cases hn : n ∈ x.support
    · exact sq_eq_zero_iff.mp (h0 n hn)
    · exact Finsupp.notMem_support_iff.mp hn
  · rintro rfl
    simp [infSphereNormSq]

lemma normSq_pos_of_ne_zero {x : ℕ →₀ ℝ} (hx : x ≠ 0) : 0 < infSphereNormSq x :=
  lt_of_le_of_ne (normSq_nonneg x) (Ne.symm (mt (normSq_eq_zero_iff x).mp hx))

lemma normSq_smul (c : ℝ) (x : ℕ →₀ ℝ) : infSphereNormSq (c • x) = c ^ 2 * infSphereNormSq x := by
  rw [infSphereNormSq, infSphereNormSq,
    Finsupp.sum_of_support_subset (c • x) Finsupp.support_smul _ (by simp),
    Finsupp.sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp [mul_pow]

lemma normSq_neg (x : ℕ →₀ ℝ) : infSphereNormSq (-x) = infSphereNormSq x := by
  have := normSq_smul (-1) x
  simpa using this

/-- Normalize a nonzero finitely supported sequence to lie on `S^∞`. -/
def normalize (x : ℕ →₀ ℝ) (hx : x ≠ 0) : InfiniteSphere :=
  ⟨(Real.sqrt (infSphereNormSq x))⁻¹ • x, by
    rw [normSq_smul, inv_pow, Real.sq_sqrt (normSq_nonneg x)]
    exact inv_mul_cancel₀ (ne_of_gt (normSq_pos_of_ne_zero hx))⟩

/-- Inclusion of `ℝ^{n+1}` into `ℕ →₀ ℝ` on the first `n + 1` coordinates. -/
def embVec (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) : ℕ →₀ ℝ :=
  Finsupp.equivFunOnFinite.symm v |>.mapDomain Fin.val

@[simp] lemma embVec_apply (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) (k : ℕ) :
    embVec n v k = if h : k < n + 1 then v ⟨k, h⟩ else 0 := by
  unfold embVec
  by_cases h : k < n + 1
  · simp only [h, ↓reduceDIte]
    rw [Finsupp.mapDomain_apply, Finsupp.sum_fintype _ _ (by simp)]
    simp only [Finsupp.single_apply]
    rw [Finset.sum_eq_single (⟨k, h⟩ : Fin (n + 1))]
    · simp
    · intro b _ hb
      have hne : b.val ≠ k := fun heq ↦ hb (Fin.ext heq)
      simp [hne]
    · simp
  · simp only [h, ↓reduceDIte]
    refine Finsupp.mapDomain_of_notMem_range _ _ ?_
    rintro ⟨i, rfl⟩
    exact h i.isLt

lemma normSq_embVec (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) :
    infSphereNormSq (embVec n v) = ‖v‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, infSphereNormSq]
  rw [Finsupp.sum_of_support_subset (embVec n v) (s := Finset.range (n + 1)) ?_ _ (by simp)]
  · rw [Finset.sum_range]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp [embVec_apply, i.isLt, Real.norm_eq_abs, sq_abs]
  · intro k hk
    rw [Finsupp.mem_support_iff, embVec_apply] at hk
    by_contra h
    rw [Finset.mem_range] at h
    simp [h] at hk

/-- Inclusion of the `n`-sphere `EuclSphere n` into `InfiniteSphere`. -/
def incl (n : ℕ) (v : EuclSphere n) : InfiniteSphere :=
  ⟨embVec n v.val, by
    rw [normSq_embVec, mem_sphere_zero_iff_norm.mp v.property, one_pow]⟩

/-- The weak (inductive limit) topology on `InfiniteSphere`. -/
instance instTopologicalSpace : TopologicalSpace InfiniteSphere :=
  ⨆ n : ℕ, TopologicalSpace.coinduced (incl n) inferInstance

lemma isOpen_iff {U : Set InfiniteSphere} :
    IsOpen U ↔ ∀ n : ℕ, IsOpen (incl n ⁻¹' U) := by
  rw [show IsOpen U ↔ @IsOpen _ (⨆ n : ℕ, TopologicalSpace.coinduced (incl n) inferInstance) U
    from Iff.rfl, isOpen_iSup_iff]
  simp [isOpen_coinduced]

lemma continuous_incl (n : ℕ) : Continuous (incl n) := by
  rw [continuous_def]
  intro U hU
  exact (isOpen_iff.mp hU) n

lemma continuous_iff {Y : Type*} [TopologicalSpace Y] {f : InfiniteSphere → Y} :
    Continuous f ↔ ∀ n : ℕ, Continuous (f ∘ incl n) := by
  simp only [continuous_def, isOpen_iff, preimage_comp]
  exact ⟨fun h n U hU ↦ h U hU n, fun h U hU n ↦ h n U hU⟩

/-- Continuity of a homotopy `I × InfiniteSphere → Y` checked on each finite sphere `S^n`. -/
lemma continuous_prod_of_incl {Y : Type*} [TopologicalSpace Y] (f : I × InfiniteSphere → Y)
    (hf : ∀ n : ℕ, Continuous (fun p : I × EuclSphere n ↦ f (p.1, incl n p.2))) :
    Continuous f := by
  have hcurry : ∀ x : InfiniteSphere, Continuous (fun t : I ↦ f (t, x)) := by
    intro x
    obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ k ∈ x.val.support, k < N + 1 := by
      refine ⟨x.val.support.sup id, fun k hk ↦ ?_⟩
      exact Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
    let v : EuclideanSpace ℝ (Fin (N + 1)) := WithLp.toLp 2 (fun i : Fin (N + 1) ↦ x.val i.val)
    have hv_emb : embVec N v = x.val := by
      ext k
      rw [embVec_apply]
      by_cases hk : k < N + 1
      · simp [hk, v]
      · simp only [hk, ↓reduceDIte]
        by_contra hne
        exact hk (hN k (Finsupp.mem_support_iff.mpr (Ne.symm hne)))
    have hv_mem : v ∈ sphere (0 : EuclideanSpace ℝ (Fin (N + 1))) 1 := by
      rw [mem_sphere_zero_iff_norm]
      have hsq : ‖v‖ ^ 2 = 1 := by rw [← normSq_embVec, hv_emb, x.property]
      nlinarith [norm_nonneg v]
    have hxeq : incl N ⟨v, hv_mem⟩ = x := Subtype.ext hv_emb
    rw [← hxeq]
    exact (hf N).comp (continuous_id.prodMk continuous_const)
  let g : InfiniteSphere → C(I, Y) := fun x ↦ ⟨fun t ↦ f (t, x), hcurry x⟩
  have hg : Continuous g := by
    rw [continuous_iff]
    intro n
    refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact (hf n).comp continuous_swap
  have hunc : Continuous (fun p : InfiniteSphere × I ↦ g p.1 p.2) :=
    ContinuousMap.continuous_uncurry_of_continuous (ContinuousMap.mk g hg)
  exact hunc.comp continuous_swap

/-- Coordinate projection on `InfiniteSphere` is continuous. -/
lemma continuous_coord (k : ℕ) : Continuous (fun x : InfiniteSphere ↦ x.val k) := by
  rw [continuous_iff]
  intro n
  change Continuous (fun v : EuclSphere n ↦ embVec n v.val k)
  by_cases h : k < n + 1
  · have hfun : (fun v : EuclSphere n ↦ embVec n v.val k) = fun v ↦ v.val ⟨k, h⟩ := by
      funext v; simp [embVec_apply, h]
    rw [hfun]
    exact (EuclideanSpace.proj (⟨k, h⟩ : Fin (n + 1))).continuous.comp continuous_subtypeVal
  · have hfun : (fun v : EuclSphere n ↦ embVec n v.val k) = fun _ ↦ 0 := by
      funext v; simp [embVec_apply, h]
    rw [hfun]
    exact continuous_const

/-- The basepoint `e₀ ∈ S^∞`. -/
def basepoint : InfiniteSphere :=
  ⟨Finsupp.single 0 1, by simp [infSphereNormSq]⟩

instance : Nonempty InfiniteSphere := ⟨basepoint⟩

/-- Right shift on `ℕ →₀ ℝ`: `(shift x) 0 = 0`, `(shift x) (n + 1) = x n`. -/
def shiftVec (x : ℕ →₀ ℝ) : ℕ →₀ ℝ :=
  x.mapDomain Nat.succ

@[simp] lemma shiftVec_zero (x : ℕ →₀ ℝ) : shiftVec x 0 = 0 :=
  Finsupp.mapDomain_of_notMem_range _ _ (by simp)

@[simp] lemma shiftVec_succ (x : ℕ →₀ ℝ) (n : ℕ) : shiftVec x (n + 1) = x n := by
  rw [shiftVec, Finsupp.mapDomain_apply, Finsupp.sum]
  by_cases hn : n ∈ x.support
  · rw [Finset.sum_eq_single n]
    · simp
    · intro b _ hb
      exact Finsupp.single_eq_of_ne (by omega)
    · intro hnot; exact absurd hn hnot
  · rw [Finsupp.notMem_support_iff.mp hn]
    refine Finset.sum_eq_zero fun b hb ↦ ?_
    have hne : b ≠ n := fun heq ↦ hn (heq ▸ hb)
    exact Finsupp.single_eq_of_ne (by omega)

lemma normSq_shiftVec (x : ℕ →₀ ℝ) : infSphereNormSq (shiftVec x) = infSphereNormSq x := by
  simp [infSphereNormSq, shiftVec, Finsupp.sum_mapDomain_index_inj Nat.succ_injective]

/-- Convex combination of `x` and `shiftVec x` is never zero for `x ≠ 0`. -/
lemma shift_comb_ne_zero (t : I) (x : InfiniteSphere) :
    (1 - (t : ℝ)) • x.val + (t : ℝ) • shiftVec x.val ≠ 0 := by
  have hx0 : x.val ≠ 0 := by
    intro h
    have := x.property
    simp [h, infSphereNormSq] at this
  by_cases ht0 : (t : ℝ) = 0
  · simpa [ht0] using hx0
  by_cases ht1 : (t : ℝ) = 1
  · intro h
    simp only [ht1, sub_self, zero_smul, zero_add, one_smul] at h
    have := normSq_shiftVec x.val
    rw [h, x.property] at this
    simp [infSphereNormSq] at this
  have h1t : (1 - (t : ℝ)) ≠ 0 := sub_ne_zero.mpr (Ne.symm ht1)
  have hsupp : x.val.support.Nonempty := Finsupp.support_nonempty_iff.mpr hx0
  let k := x.val.support.min' hsupp
  have hk_mem : k ∈ x.val.support := Finset.min'_mem _ hsupp
  have hk_ne : x.val k ≠ 0 := Finsupp.mem_support_iff.mp hk_mem
  have hshift_k : shiftVec x.val k = 0 := by
    rcases hk_eq : k with _ | m
    · exact shiftVec_zero x.val
    · rw [shiftVec_succ]
      by_contra hm
      have hm_mem : m ∈ x.val.support := Finsupp.mem_support_iff.mpr hm
      have hle : k ≤ m := Finset.min'_le _ m hm_mem
      omega
  intro hzero
  have hval := DFunLike.congr_fun hzero k
  simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    hshift_k, mul_zero, add_zero, Finsupp.coe_zero, Pi.zero_apply] at hval
  exact mul_ne_zero h1t hk_ne hval

/-- Convex combination of `shiftVec x` and `e₀` is never zero. -/
lemma push_comb_ne_zero (t : I) (x : InfiniteSphere) :
    (1 - (t : ℝ)) • shiftVec x.val + (t : ℝ) • Finsupp.single 0 (1 : ℝ) ≠ 0 := by
  intro hzero
  by_cases ht0 : t = 0
  · simp only [ht0, Set.Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero] at hzero
    have := normSq_shiftVec x.val
    rw [hzero, x.property] at this
    simp [infSphereNormSq] at this
  · have hval := DFunLike.congr_fun hzero 0
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      shiftVec_zero, mul_zero, zero_add, Finsupp.single_eq_same, mul_one, Finsupp.coe_zero,
      Pi.zero_apply] at hval
    exact ht0 (Subtype.ext hval)

/-- Step 1 of the contraction: homotopy from `id` to the right shift. -/
def shiftHomotopyFun (p : I × InfiniteSphere) : InfiniteSphere :=
  normalize ((1 - (p.1 : ℝ)) • p.2.val + (p.1 : ℝ) • shiftVec p.2.val)
    (shift_comb_ne_zero p.1 p.2)

/-- Step 2 of the contraction: homotopy from the right shift to `basepoint`. -/
def pushHomotopyFun (p : I × InfiniteSphere) : InfiniteSphere :=
  normalize ((1 - (p.1 : ℝ)) • shiftVec p.2.val + (p.1 : ℝ) • Finsupp.single 0 (1 : ℝ))
    (push_comb_ne_zero p.1 p.2)

lemma continuous_shiftHomotopyFun : Continuous shiftHomotopyFun := by
  refine continuous_prod_of_incl shiftHomotopyFun fun n ↦ ?_
  let f : I × EuclSphere n → EuclideanSpace ℝ (Fin (n + 2)) := fun p ↦
    WithLp.toLp 2 fun i : Fin (n + 2) ↦
      (1 - (p.1 : ℝ)) * (if h : i.val < n + 1 then p.2.val ⟨i.val, h⟩ else 0) +
      (p.1 : ℝ) * (if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0)
  have hf_emb (p : I × EuclSphere n) :
      embVec (n + 1) (f p) = (1 - (p.1 : ℝ)) • (incl n p.2).val +
        (p.1 : ℝ) • shiftVec (incl n p.2).val := by
    ext k
    rw [embVec_apply]
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, incl]
    by_cases hk2 : k < n + 2
    · simp only [hk2, ↓reduceDIte, f]
      congr 1
      · rw [embVec_apply]
      · cases k with
        | zero => simp [shiftVec_zero]
        | succ m =>
          have hm : m < n + 1 := by omega
          simp [shiftVec_succ, embVec_apply, hm]
    · simp only [hk2, ↓reduceDIte]
      have hk1 : ¬(k < n + 1) := by omega
      have hshift : shiftVec (embVec n p.2.val) k = 0 := by
        cases k with
        | zero => exact shiftVec_zero _
        | succ m =>
          have hm : ¬(m < n + 1) := by omega
          simp [shiftVec_succ, embVec_apply, hm]
      simp [embVec_apply, hk1, hshift]
  have hf_ne (p : I × EuclSphere n) : f p ≠ 0 := by
    intro h0
    have h1 := hf_emb p
    rw [h0] at h1
    have hem0 : embVec (n + 1) 0 = 0 := by ext k; simp [embVec_apply]
    rw [hem0] at h1
    exact shift_comb_ne_zero p.1 (incl n p.2) h1.symm
  have hf_cont : Continuous f := by
    refine (EuclideanSpace.equiv (Fin (n + 2)) ℝ).symm.continuous.comp (continuous_pi fun i ↦ ?_)
    have h1 : Continuous (fun p : I × EuclSphere n ↦
        if h : i.val < n + 1 then p.2.val ⟨i.val, h⟩ else 0) := by
      by_cases h : i.val < n + 1
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val, h⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    have h2 : Continuous (fun p : I × EuclSphere n ↦
        if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) := by
      by_cases h : 0 < i.val
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val - 1, by omega⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul h1).add
      ((continuous_subtypeVal.comp continuous_fst).mul h2)
  let g : I × EuclSphere n → EuclSphere (n + 1) := fun p ↦
    ⟨‖f p‖⁻¹ • f p, by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hf_ne p))]⟩
  have hg_cont : Continuous g :=
    ((hf_cont.norm.inv₀ fun p ↦ norm_ne_zero_iff.mpr (hf_ne p)).smul hf_cont).subtype_mk _
  have heq : (fun p : I × EuclSphere n ↦ shiftHomotopyFun (p.1, incl n p.2)) =
      incl (n + 1) ∘ g := by
    funext p
    apply Subtype.ext
    change ((Real.sqrt (infSphereNormSq _))⁻¹ • _) = embVec (n + 1) (‖f p‖⁻¹ • f p)
    rw [← hf_emb p, normSq_embVec, Real.sqrt_sq (norm_nonneg (f p))]
    ext k
    simp only [Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, embVec_apply]
    by_cases hk : k < n + 2 <;> simp [hk]
  rw [heq]
  exact (continuous_incl (n + 1)).comp hg_cont

lemma continuous_pushHomotopyFun : Continuous pushHomotopyFun := by
  refine continuous_prod_of_incl pushHomotopyFun fun n ↦ ?_
  let f : I × EuclSphere n → EuclideanSpace ℝ (Fin (n + 2)) := fun p ↦
    WithLp.toLp 2 fun i : Fin (n + 2) ↦
      (1 - (p.1 : ℝ)) * (if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) +
      (p.1 : ℝ) * (if i.val = 0 then 1 else 0)
  have hf_emb (p : I × EuclSphere n) :
      embVec (n + 1) (f p) = (1 - (p.1 : ℝ)) • shiftVec (incl n p.2).val +
        (p.1 : ℝ) • Finsupp.single 0 (1 : ℝ) := by
    ext k
    rw [embVec_apply]
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, incl]
    by_cases hk2 : k < n + 2
    · simp only [hk2, ↓reduceDIte, f]
      cases k with
      | zero => simp [shiftVec_zero]
      | succ m =>
        have hm : m < n + 1 := by omega
        simp [shiftVec_succ, embVec_apply, hm]
    · simp only [hk2, ↓reduceDIte]
      cases k with
      | zero => omega
      | succ m =>
        have hm : ¬(m < n + 1) := by omega
        simp [shiftVec_succ, embVec_apply, hm]
  have hf_ne (p : I × EuclSphere n) : f p ≠ 0 := by
    intro h0
    have h1 := hf_emb p
    rw [h0] at h1
    have hem0 : embVec (n + 1) 0 = 0 := by ext k; simp [embVec_apply]
    rw [hem0] at h1
    exact push_comb_ne_zero p.1 (incl n p.2) h1.symm
  have hf_cont : Continuous f := by
    refine (EuclideanSpace.equiv (Fin (n + 2)) ℝ).symm.continuous.comp (continuous_pi fun i ↦ ?_)
    have h1 : Continuous (fun p : I × EuclSphere n ↦
        if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) := by
      by_cases h : 0 < i.val
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val - 1, by omega⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul h1).add
      ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
  let g : I × EuclSphere n → EuclSphere (n + 1) := fun p ↦
    ⟨‖f p‖⁻¹ • f p, by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hf_ne p))]⟩
  have hg_cont : Continuous g :=
    ((hf_cont.norm.inv₀ fun p ↦ norm_ne_zero_iff.mpr (hf_ne p)).smul hf_cont).subtype_mk _
  have heq : (fun p : I × EuclSphere n ↦ pushHomotopyFun (p.1, incl n p.2)) =
      incl (n + 1) ∘ g := by
    funext p
    apply Subtype.ext
    change ((Real.sqrt (infSphereNormSq _))⁻¹ • _) = embVec (n + 1) (‖f p‖⁻¹ • f p)
    rw [← hf_emb p, normSq_embVec, Real.sqrt_sq (norm_nonneg (f p))]
    ext k
    simp only [Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, embVec_apply]
    by_cases hk : k < n + 2 <;> simp [hk]
  rw [heq]
  exact (continuous_incl (n + 1)).comp hg_cont

/-- The right-shift self-map on `S^∞`. -/
def shiftMap : C(InfiniteSphere, InfiniteSphere) where
  toFun x := ⟨shiftVec x.val, (normSq_shiftVec x.val).trans x.property⟩
  continuous_toFun := by
    have heq : (fun x : InfiniteSphere ↦
        (⟨shiftVec x.val, (normSq_shiftVec x.val).trans x.property⟩ : InfiniteSphere)) =
        fun x ↦ shiftHomotopyFun (1, x) := by
      funext x
      apply Subtype.ext
      simp [shiftHomotopyFun, normalize, normSq_shiftVec, x.property]
    rw [heq]
    exact continuous_shiftHomotopyFun.comp (continuous_const.prodMk continuous_id)

/-- `S^∞` with the weak topology is contractible. -/
instance contractibleSpace : ContractibleSpace InfiniteSphere := by
  have h1 : (ContinuousMap.id InfiniteSphere).Homotopic shiftMap := by
    refine ⟨{
      toFun := shiftHomotopyFun
      continuous_toFun := continuous_shiftHomotopyFun
      map_zero_left := fun x ↦ by
        apply Subtype.ext
        simp [shiftHomotopyFun, normalize, x.property]
      map_one_left := fun x ↦ by
        apply Subtype.ext
        simp [shiftHomotopyFun, normalize, normSq_shiftVec, x.property]
        rfl
    }⟩
  have h2 : shiftMap.Homotopic (ContinuousMap.const InfiniteSphere basepoint) := by
    refine ⟨{
      toFun := pushHomotopyFun
      continuous_toFun := continuous_pushHomotopyFun
      map_zero_left := fun x ↦ by
        apply Subtype.ext
        simp [pushHomotopyFun, normalize, normSq_shiftVec, x.property]
        rfl
      map_one_left := fun x ↦ by
        apply Subtype.ext
        simp [pushHomotopyFun, normalize, infSphereNormSq]
        rfl
    }⟩
  exact ⟨⟨{
    toFun := ContinuousMap.const InfiniteSphere ()
    invFun := ContinuousMap.const Unit basepoint
    left_inv := (h1.trans h2).symm
    right_inv := ContinuousMap.Homotopic.refl _
  }⟩⟩

/-! ### The antipodal action on `S^∞` -/

/-- Antipodal scalar action of `Multiplicative (ZMod 2)` on `S^∞`. -/
def antipodalSMul (g : Multiplicative (ZMod 2)) (x : InfiniteSphere) : InfiniteSphere :=
  if Multiplicative.toAdd g = 0 then x
  else ⟨-x.val, (normSq_neg x.val).trans x.property⟩

/-- The antipodal `MulAction` of `Multiplicative (ZMod 2)` on `S^∞`. -/
instance antipodalAction : MulAction (Multiplicative (ZMod 2)) InfiniteSphere where
  smul := antipodalSMul
  one_smul x := by
    change antipodalSMul 1 x = x
    simp [antipodalSMul]
  mul_smul g₁ g₂ x := by
    change antipodalSMul (g₁ * g₂) x = antipodalSMul g₁ (antipodalSMul g₂ x)
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g₁) with h1 | h1 <;>
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g₂) with h2 | h2
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 0 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 0; rw [h1, h2]; decide
      simp [antipodalSMul, h1, h2, h12]
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 1 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 1; rw [h1, h2]; decide
      simp [antipodalSMul, h1, h2, h12]
      rfl
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 1 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 1; rw [h1, h2]; decide
      simp [antipodalSMul, h1, h2, h12]
      rfl
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 0 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 0; rw [h1, h2]; decide
      apply Subtype.ext
      simp [antipodalSMul, h1, h2, h12]

/-- The antipodal involution `x ↦ -x` on `S^∞`. -/
def negMap (x : InfiniteSphere) : InfiniteSphere :=
  ⟨-x.val, (normSq_neg x.val).trans x.property⟩

lemma continuous_negMap : Continuous negMap := by
  rw [continuous_iff]
  intro n
  let negSn : EuclSphere n → EuclSphere n := fun v ↦
    ⟨-v.val, by simp [mem_sphere_zero_iff_norm.mp v.property]⟩
  have hneg : Continuous negSn := (continuous_subtypeVal.neg).subtype_mk _
  have heq : negMap ∘ incl n = incl n ∘ negSn := by
    funext v
    apply Subtype.ext
    ext k
    simp only [Function.comp_apply, negMap, incl, negSn, Finsupp.coe_neg, Pi.neg_apply,
      embVec_apply]
    by_cases hk : k < n + 1 <;> simp [hk]
  rw [heq]
  exact (continuous_incl n).comp hneg

/-- Setoid of the antipodal equivalence relation on `S^∞`. -/
def antipodalSetoid : Setoid InfiniteSphere :=
  MulAction.orbitRel (Multiplicative (ZMod 2)) InfiniteSphere

end InfiniteSphere

/-! ### Infinite real projective space `ℝP^∞` -/

/-- Infinite real projective space `ℝP^∞`: the quotient of `S^∞` (with the weak topology) by the
antipodal action `x ~ -x`. -/
def InfiniteRealProjectiveSpace : Type :=
  Quotient InfiniteSphere.antipodalSetoid

namespace InfiniteRealProjectiveSpace

instance instTopologicalSpace : TopologicalSpace InfiniteRealProjectiveSpace :=
  instTopologicalSpaceQuotient

/-- The quotient projection `S^∞ → ℝP^∞`. -/
def mk : InfiniteSphere → InfiniteRealProjectiveSpace :=
  Quotient.mk InfiniteSphere.antipodalSetoid

theorem nonempty : Nonempty InfiniteRealProjectiveSpace :=
  ⟨mk InfiniteSphere.basepoint⟩

/-- The projection `S^∞ → ℝP^∞` is a 2-sheeted quotient covering map. -/
theorem isQuotientCoveringMap_mk :
    IsQuotientCoveringMap mk (Multiplicative (ZMod 2)) where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with hg | hg
    · have hfun : (fun x : InfiniteSphere ↦ g • x) = id := by
        funext x
        change InfiniteSphere.antipodalSMul g x = x
        simp [InfiniteSphere.antipodalSMul, hg]
      rw [hfun]; exact continuous_id
    · have hfun : (fun x : InfiniteSphere ↦ g • x) = InfiniteSphere.negMap := by
        funext x
        change InfiniteSphere.antipodalSMul g x = _
        simp [InfiniteSphere.antipodalSMul, hg, InfiniteSphere.negMap]
        rfl
      rw [hfun]; exact InfiniteSphere.continuous_negMap
  apply_eq_iff_mem_orbit := fun {e₁ e₂} ↦ by
    change Quotient.mk InfiniteSphere.antipodalSetoid e₁ =
      Quotient.mk InfiniteSphere.antipodalSetoid e₂ ↔ _
    rw [Quotient.eq]
    rfl
  disjoint e := by
    have he0 : e.val ≠ 0 := by
      intro h
      have := e.property
      simp [h, infSphereNormSq] at this
    obtain ⟨k, hk⟩ : ∃ k : ℕ, e.val k ≠ 0 := by
      by_contra! H
      exact he0 (Finsupp.ext H)
    let U : Set InfiniteSphere := {x | 0 < e.val k * x.val k}
    have hU_open : IsOpen U :=
      isOpen_lt continuous_const (continuous_const.mul (InfiniteSphere.continuous_coord k))
    have heU : e ∈ U := mul_self_pos.mpr hk
    refine ⟨U, hU_open.mem_nhds heU, fun g ⟨y, ⟨x, hx, hgx⟩, hy⟩ ↦ ?_⟩
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with h0 | h1
    · exact Multiplicative.toAdd.injective h0
    · exfalso
      have hsmul : (g • x).val = -x.val := by
        change (InfiniteSphere.antipodalSMul g x).val = -x.val
        simp [InfiniteSphere.antipodalSMul, h1]
      have hyx : y.val k = -x.val k := by
        have := congrArg (fun z : InfiniteSphere ↦ z.val k) hgx
        rw [hsmul] at this
        simpa using this.symm
      have hx' : 0 < e.val k * x.val k := hx
      have hy' : 0 < e.val k * y.val k := hy
      rw [hyx, mul_neg] at hy'
      linarith

/-- `ℝP^∞` is aspherical, being covered by the contractible space `S^∞`. -/
theorem asphericalSpace : AsphericalSpace InfiniteRealProjectiveSpace := by
  have : AsphericalSpace InfiniteSphere := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    isQuotientCoveringMap_mk.isCoveringMap isQuotientCoveringMap_mk.surjective

/-- `ℝP^∞` does not have finitely generated total homology: its integral homology is nonzero in
arbitrarily high degrees. -/
theorem not_finitelyGeneratedHomologySpace :
    ¬ FinitelyGeneratedHomologySpace InfiniteRealProjectiveSpace := by
  intro hfg
  obtain ⟨N, hN⟩ := hfg.bounded
  obtain ⟨n, hn, hnt⟩ := CWComplexes.cyclic_quotient_unbounded isQuotientCoveringMap_mk N
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((hN n hn.le).elim a b)

/-- `ℝP^∞` is not acyclic. -/
theorem not_acyclicSpace : ¬ AcyclicSpace InfiniteRealProjectiveSpace := by
  intro h
  obtain ⟨n, hn, hnt⟩ := CWComplexes.cyclic_quotient_unbounded isQuotientCoveringMap_mk 0
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((h.vanish n hn).elim a b)

/-! ### Rational acyclicity via transfer -/

section RationalTransfer

private abbrev Simp (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

private theorem liftSimplex {E B G : Type} [TopologicalSpace E] [TopologicalSpace B]
    [Group G] [MulAction G E] {q : E → B} (hq : IsQuotientCoveringMap q G) (n : ℕ)
    (s : Simp B n) : ∃ l : Simp E n, (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)).comp l = s := by
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic (StdSimplex ℝ (Fin (n + 1)))
  obtain ⟨y, hy⟩ := hq.surjective (s x)
  let F := s.comp H.symm.toContinuousMap
  let g := ContinuousMap.const (StdSimplex ℝ (Fin (n + 1))) y
  have h0 (a) : F (0, a) = q (g a) := (congrArg s (H.symm.map_zero_left a)).trans hy.symm
  let L := hq.isCoveringMap.liftHomotopy F g h0
  refine ⟨⟨fun a ↦ L (1, a), by fun_prop⟩, ContinuousMap.ext fun a ↦ ?_⟩
  exact (congrFun (hq.isCoveringMap.liftHomotopy_lifts F g h0) (1, a)).trans
    (congrArg s (H.symm.map_one_left a))

/-- A finite-group quotient covering of a contractible space is rationally acyclic. -/
theorem rationallyAcyclic_of_finite_quotientCovering {E B G : Type} [TopologicalSpace E]
    [TopologicalSpace B] [ContractibleSpace E] [Group G] [Finite G] [MulAction G E]
    {q : E → B} (hq : IsQuotientCoveringMap q G) : RationallyAcyclicSpace B := by
  let := Fintype.ofFinite G
  have : ContinuousConstSMul G E := hq.toContinuousConstSMul
  have hpc : PathConnectedSpace B :=
    hq.surjective.pathConnectedSpace hq.isCoveringMap.continuous
  refine ⟨hpc, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.mp hn)
  suffices hsub : Subsingleton (CWComplexes.ConcreteHSucc ℚ B m) from
    (CWComplexes.singularHomologySuccEquivConcrete ℚ B m).toEquiv.subsingleton
  let qC : C(E, B) := ⟨q, hq.isCoveringMap.continuous⟩
  have liftOrbit (k : ℕ) (l₁ l₂ : Simp E k) (h : qC.comp l₁ = qC.comp l₂) :
      ∃ g : G, (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l₂ = l₁ := by
    let x₀ : StdSimplex ℝ (Fin (k + 1)) := .single 0
    obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp (DFunLike.congr_fun h x₀)
    refine ⟨g, DFunLike.coe_injective (hq.isCoveringMap.eq_of_comp_eq
      ((continuous_const_smul g).comp l₂.continuous) l₁.continuous (funext fun z ↦ ?_) x₀ hg)⟩
    exact (hq.map_smul g).trans (DFunLike.congr_fun h.symm z)
  let trSimp (k : ℕ) (l : Simp E k) : ConcreteChain ℚ E k :=
    ((Fintype.card G : ℚ)⁻¹) • ∑ g : G,
      Finsupp.single ((⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l) (1 : ℚ)
  have trSimp_eq (k : ℕ) (l₁ l₂ : Simp E k) (h : qC.comp l₁ = qC.comp l₂) :
      trSimp k l₁ = trSimp k l₂ := by
    obtain ⟨h₀, hh₀⟩ := liftOrbit k l₁ l₂ h
    simp only [trSimp]
    congr 1
    rw [← hh₀]
    refine Fintype.sum_equiv (Equiv.mulRight h₀) _ _ fun g ↦ ?_
    congr 1
    ext z
    simp [mul_smul]
  let transfer (k : ℕ) : ConcreteChain ℚ B k →ₗ[ℚ] ConcreteChain ℚ E k :=
    Finsupp.lsum ℚ fun s ↦ LinearMap.smulRight LinearMap.id (trSimp k (liftSimplex hq k s).choose)
  have transfer_single (k : ℕ) (l : Simp E k) :
      transfer k (Finsupp.single (qC.comp l) (1 : ℚ)) = trSimp k l := by
    simp only [transfer, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
      one_smul]
    exact trSimp_eq k _ l (liftSimplex hq k (qC.comp l)).choose_spec
  have hcard_ne : (Fintype.card G : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have map_transfer (k : ℕ) (c : ConcreteChain ℚ B k) :
      concreteMapChain ℚ qC k (transfer k c) = c := by
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, ha, hb]
    | single s r =>
      have hsr : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by simp
      rw [hsr, map_smul, map_smul]
      congr 1
      obtain ⟨l, rfl⟩ := liftSimplex hq k s
      rw [transfer_single]
      simp only [trSimp, map_smul, map_sum]
      have hterm (g : G) :
          concreteMapChain ℚ qC k
            (Finsupp.single ((⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l) (1 : ℚ)) =
          Finsupp.single (qC.comp l) (1 : ℚ) := by
        simp only [concreteMapChain, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
        congr 1
        ext z
        exact hq.map_smul g
      simp only [hterm, Finset.sum_const, Finset.card_univ]
      rw [← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ hcard_ne, one_smul]
  have d_transfer (k : ℕ) (c : ConcreteChain ℚ B (k + 1)) :
      concreteBoundary ℚ E k (transfer (k + 1) c) = transfer k (concreteBoundary ℚ B k c) := by
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, map_add, map_add, ha, hb]
    | single s r =>
      have hsr : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by simp
      rw [hsr, map_smul, map_smul, map_smul, map_smul]
      congr 1
      obtain ⟨l, rfl⟩ := liftSimplex hq (k + 1) s
      rw [transfer_single]
      simp only [trSimp, map_smul, map_sum, concreteBoundary_single]
      rw [Finset.sum_comm, Finset.smul_sum]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [← Finset.smul_sum, smul_comm ((Fintype.card G : ℚ)⁻¹) ((-1 : ℚ) ^ (i : ℕ))]
      have hface : (qC.comp l).comp (stdFaceMap i) = qC.comp (l.comp (stdFaceMap i)) := rfl
      rw [hface, transfer_single]
      simp only [trSimp]
      rfl
  refine ⟨fun x y ↦ ?_⟩
  suffices h0 : ∀ z : CWComplexes.ConcreteHSucc ℚ B m, z = 0 by
    rw [h0 x, h0 y]
  intro z
  induction z using Quotient.inductionOn with
  | h z =>
    change Submodule.Quotient.mk z = 0
    rw [Submodule.Quotient.mk_eq_zero]
    have hz_ker : concreteBoundary ℚ E m (transfer (m + 1) z.val) = 0 := by
      rw [d_transfer, LinearMap.mem_ker.mp z.property, map_zero]
    have : Subsingleton (SingularHomology ℚ E (m + 1)) :=
      contractible_singularHomology_subsingleton ℚ (Nat.succ_pos m)
    obtain ⟨b, hb⟩ := CWComplexes.concrete_boundary_exists (R := ℚ) (transfer (m + 1) z.val) hz_ker
    refine ⟨concreteMapChain ℚ qC (m + 2) b, Subtype.ext ?_⟩
    change concreteBoundary ℚ B (m + 1) (concreteMapChain ℚ qC (m + 1 + 1) b) = z.val
    have hcomp := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ qC (m + 1)) b
    simp only [LinearMap.comp_apply] at hcomp
    rw [hcomp, hb, map_transfer]

end RationalTransfer

/-- `ℝP^∞` is rationally acyclic. -/
theorem rationallyAcyclicSpace : RationallyAcyclicSpace InfiniteRealProjectiveSpace :=
  rationallyAcyclic_of_finite_quotientCovering isQuotientCoveringMap_mk

/-! ### Cardinality equal to `𝔠` -/

/-- `ℝP^∞` has cardinality equal to the continuum `𝔠`. -/
theorem cardinalityContinuum : Cardinal.mk InfiniteRealProjectiveSpace = 𝔠 := by
  apply le_antisymm
  · have hq : #InfiniteRealProjectiveSpace ≤ #InfiniteSphere :=
      Cardinal.mk_le_of_surjective Quotient.exists_rep
    have hs : #InfiniteSphere ≤ #(ℕ →₀ ℝ) :=
      Cardinal.mk_subtype_le _
    have hf : #(ℕ →₀ ℝ) ≤ 𝔠 := by
      have hle : #(ℕ →₀ ℝ) ≤ #(ℕ → ℝ) :=
        Cardinal.mk_le_of_injective DFunLike.coe_injective
      simpa [Cardinal.mk_pi, Cardinal.mk_real, Cardinal.mk_nat,
        Cardinal.power_def, Cardinal.continuum_power_aleph0] using hle
    exact hq.trans (hs.trans hf)
  · let p : Ioo (0 : ℝ) 1 → InfiniteSphere := fun t ↦
      ⟨Finsupp.single 0 (t.val) + Finsupp.single 1 (Real.sqrt (1 - t.val ^ 2)), by
        have hdisj : Disjoint (Finsupp.single 0 t.val).support
            (Finsupp.single 1 (Real.sqrt (1 - t.val ^ 2))).support := by
          refine Finset.disjoint_left.mpr fun k hk0 hk1 ↦ ?_
          have h0 : k = 0 := Finset.mem_singleton.mp (Finsupp.support_single_subset hk0)
          have h1 : k = 1 := Finset.mem_singleton.mp (Finsupp.support_single_subset hk1)
          omega
        rw [infSphereNormSq, Finsupp.sum_add_index_of_disjoint hdisj]
        simp only [Finsupp.sum_single_index, zero_pow two_ne_zero]
        have hnonneg : 0 ≤ 1 - t.val ^ 2 := by nlinarith [t.property.1, t.property.2]
        rw [Real.sq_sqrt hnonneg]
        ring⟩
    let f : Ioo (0 : ℝ) 1 → InfiniteRealProjectiveSpace := fun t ↦ mk (p t)
    have hinj : Function.Injective f := by
      intro a b hab
      obtain ⟨g, hg⟩ := isQuotientCoveringMap_mk.apply_eq_iff_mem_orbit.mp hab
      rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with h0 | h1
      · have hsmul : (g • p b).val 0 = b.val := by
          change (InfiniteSphere.antipodalSMul g (p b)).val 0 = b.val
          simp [InfiniteSphere.antipodalSMul, h0, p, Finsupp.single_eq_of_ne Nat.zero_ne_one]
        have hval := congrArg (fun z : InfiniteSphere ↦ z.val 0) hg
        rw [hsmul] at hval
        simp only [p, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
          Finsupp.single_eq_of_ne Nat.zero_ne_one, add_zero] at hval
        exact Subtype.ext hval.symm
      · exfalso
        have hsmul : (g • p b).val 0 = -b.val := by
          change (InfiniteSphere.antipodalSMul g (p b)).val 0 = -b.val
          simp [InfiniteSphere.antipodalSMul, h1, p, Finsupp.single_eq_of_ne Nat.zero_ne_one]
        have hval := congrArg (fun z : InfiniteSphere ↦ z.val 0) hg
        rw [hsmul] at hval
        simp only [p, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
          Finsupp.single_eq_of_ne Nat.zero_ne_one, add_zero] at hval
        linarith [a.property.1, b.property.1]
    have hIoo : #(Ioo (0 : ℝ) 1) = 𝔠 := Cardinal.mk_Ioo_real zero_lt_one
    exact hIoo ▸ Cardinal.mk_le_of_injective hinj

end InfiniteRealProjectiveSpace

end TopologyByExample
