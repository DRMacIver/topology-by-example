/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Pointwise
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# The countable direct sum of real lines `ℝ^∞`

`RealDirectSum` is the countable algebraic direct sum `ℕ →₀ ℝ` equipped with the CW / inductive
limit topology of the finite-dimensional subspaces `ℝ^n` (`n : ℕ`).

It is a connected, contractible, separable, infinite-dimensional CW-complex and a topological
group (hence homogeneous, strongly locally homogeneous, and an H-space) whose autohomeomorphism
group fails to be a topological group in the compact-open topology (`¬CompactOpenHomeoGroup`).
In particular, it shows that finite-dimensionality cannot be dropped from the theorem that
homogeneous finite-dimensional CW-complexes are locally compact, and provides a connected
CW-complex witness for both `¬FiniteDimensionalSpace` and `¬CompactOpenHomeoGroup`.

It is hereditarily separable, and it is not a Baire space: it is the union of the countably many
closed subspaces `ℝ^n`, each with empty interior.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
The Baire and hereditary-separability lemmas were added by Claude Opus 5.5 (Anthropic's AI model)
working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open scoped BigOperators unitInterval

namespace TopologyByExample

/-- The countable direct sum `ℝ^∞` of finitely supported real sequences, equipped with the
inductive-limit (CW) topology over `ℝ^n`. -/
def RealDirectSum : Type := ℕ →₀ ℝ

namespace RealDirectSum

instance : AddCommGroup RealDirectSum :=
  inferInstanceAs (AddCommGroup (ℕ →₀ ℝ))

instance : Module ℝ RealDirectSum :=
  inferInstanceAs (Module ℝ (ℕ →₀ ℝ))

instance : FunLike RealDirectSum ℕ ℝ :=
  inferInstanceAs (FunLike (ℕ →₀ ℝ) ℕ ℝ)

@[ext]
lemma ext {x y : RealDirectSum} (h : ∀ k : ℕ, x k = y k) : x = y :=
  DFunLike.ext x y h

/-- Canonical coercion from `RealDirectSum` to `ℕ →₀ ℝ`. -/
def toFinsupp (x : RealDirectSum) : ℕ →₀ ℝ := x

/-- Finite support of `x : RealDirectSum`. -/
def supp (x : RealDirectSum) : Finset ℕ := (toFinsupp x).support

@[simp]
lemma mem_supp_iff {x : RealDirectSum} {k : ℕ} : k ∈ supp x ↔ x k ≠ 0 :=
  Finsupp.mem_support_iff

/-- Standard basis vector scaled by `r` in coordinate `k`. -/
def single (k : ℕ) (r : ℝ) : RealDirectSum :=
  Finsupp.single k r

@[simp]
lemma zero_apply (k : ℕ) : (0 : RealDirectSum) k = 0 :=
  Finsupp.zero_apply

@[simp]
lemma single_apply (k j : ℕ) (r : ℝ) :
    single k r j = if k = j then r else 0 := by
  change Finsupp.single k r j = _
  simp only [Finsupp.single_apply]

@[simp]
lemma single_zero (k : ℕ) : single k 0 = 0 := by
  ext j; simp only [single_apply, ite_self, zero_apply]

@[simp]
lemma add_apply (x y : RealDirectSum) (k : ℕ) : (x + y) k = x k + y k :=
  Finsupp.add_apply x y k

@[simp]
lemma sub_apply (x y : RealDirectSum) (k : ℕ) : (x - y) k = x k - y k :=
  Finsupp.sub_apply x y k

@[simp]
lemma neg_apply (x : RealDirectSum) (k : ℕ) : (-x) k = -(x k) :=
  Finsupp.neg_apply x k

@[simp]
lemma smul_apply (c : ℝ) (x : RealDirectSum) (k : ℕ) : (c • x) k = c * x k :=
  Finsupp.smul_apply c x k

lemma finset_sum_apply {ι : Type*} (s : Finset ι) (f : ι → RealDirectSum) (k : ℕ) :
    (∑ i ∈ s, f i) k = ∑ i ∈ s, f i k := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty, zero_apply]
  | @insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, add_apply, ih]

/-- Canonical inclusion of `Fin n → ℝ` into `RealDirectSum` as the first `n` coordinates. -/
def embedN (n : ℕ) (v : Fin n → ℝ) : RealDirectSum :=
  ∑ i : Fin n, single i.val (v i)

lemma embedN_apply (n : ℕ) (v : Fin n → ℝ) (k : ℕ) :
    embedN n v k = if h : k < n then v ⟨k, h⟩ else 0 := by
  classical
  dsimp only [embedN]
  rw [finset_sum_apply]
  by_cases h : k < n
  · simp only [h, ↓reduceDIte]
    rw [Finset.sum_eq_single ⟨k, h⟩]
    · simp only [single_apply, ↓reduceIte]
    · intro i _ hi
      have hne : i.val ≠ k := fun heq ↦ hi (Fin.ext heq)
      simp only [single_apply, hne, ↓reduceIte]
    · intro hmem; exact (hmem (Finset.mem_univ _)).elim
  · simp only [h, ↓reduceDIte]
    refine Finset.sum_eq_zero fun i _ ↦ ?_
    have hne : i.val ≠ k := by omega
    simp only [single_apply, hne, ↓reduceIte]

lemma embedN_injective (n : ℕ) : Injective (embedN n) := by
  intro u v huv
  ext i
  have := congrFun (congrArg DFunLike.coe huv) i.val
  simpa only [embedN_apply, i.isLt, ↓reduceDIte, Fin.eta] using this

lemma embedN_zero (n : ℕ) : embedN n 0 = 0 := by
  ext k; simp only [embedN_apply, Pi.zero_apply, dite_eq_ite, ite_self, zero_apply]

lemma embedN_add (n : ℕ) (u v : Fin n → ℝ) :
    embedN n (u + v) = embedN n u + embedN n v := by
  ext k
  change embedN n (u + v) k = embedN n u k + embedN n v k
  by_cases h : k < n <;> simp [embedN_apply, h]

lemma embedN_smul (n : ℕ) (c : ℝ) (v : Fin n → ℝ) :
    embedN n (c • v) = c • embedN n v := by
  ext k
  change embedN n (c • v) k = c * embedN n v k
  by_cases h : k < n <;> simp [embedN_apply, h]

/-- Every element of `RealDirectSum` lies in the image of `embedN n` for some `n`. -/
lemma exists_embedN (x : RealDirectSum) : ∃ (n : ℕ) (v : Fin n → ℝ), embedN n v = x := by
  let n : ℕ := (x : ℕ →₀ ℝ).support.sup id + 1
  refine ⟨n, fun i ↦ x i.val, ?_⟩
  ext k
  rw [embedN_apply]
  by_cases h : k < n
  · simp only [h, ↓reduceDIte]
  · simp only [h, ↓reduceDIte]
    by_contra hne
    have hmem : k ∈ (x : ℕ →₀ ℝ).support := Finsupp.mem_support_iff.mpr (Ne.symm hne)
    have hle : k ≤ (x : ℕ →₀ ℝ).support.sup id := Finset.le_sup (f := id) hmem
    omega

/-- The inductive-limit topology on `RealDirectSum` induced by the inclusions `embedN n`. -/
instance instTopologicalSpace : TopologicalSpace RealDirectSum :=
  ⨆ n : ℕ, TopologicalSpace.coinduced (embedN n) inferInstance

lemma isOpen_iff (U : Set RealDirectSum) :
    IsOpen U ↔ ∀ n : ℕ, IsOpen (embedN n ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

lemma isClosed_iff (F : Set RealDirectSum) :
    IsClosed F ↔ ∀ n : ℕ, IsClosed (embedN n ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

lemma continuous_embedN (n : ℕ) : Continuous (embedN n) := by
  rw [continuous_def]
  intro U hU
  exact (isOpen_iff U).mp hU n

lemma continuous_iff {Z : Type*} [TopologicalSpace Z] (f : RealDirectSum → Z) :
    Continuous f ↔ ∀ n : ℕ, Continuous (f ∘ embedN n) := by
  constructor
  · intro hf n; exact hf.comp (continuous_embedN n)
  · intro hf
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff]
    intro n
    exact (hf n).isOpen_preimage U hU

lemma continuous_eval (k : ℕ) : Continuous (fun x : RealDirectSum ↦ x k) := by
  rw [continuous_iff]
  intro n
  have hfun : (fun v : Fin n → ℝ ↦ embedN n v k) =
      if h : k < n then fun v ↦ v ⟨k, h⟩ else fun _ ↦ 0 := by
    ext v; rw [embedN_apply]; split_ifs <;> rfl
  change Continuous (fun v : Fin n → ℝ ↦ embedN n v k)
  rw [hfun]
  split_ifs
  · exact continuous_apply _
  · exact continuous_const

instance : T2Space RealDirectSum := by
  refine T2Space.of_injective_continuous (f := fun x : RealDirectSum ↦ fun k : ℕ ↦ x k) ?_ ?_
  · intro x y hxy
    exact DFunLike.ext x y (congrFun hxy)
  · exact continuous_pi continuous_eval

/-! ### Open boxes and topological group / contractibility / SLH structure -/

/-- The open coordinate box around `x₀` with radii `ε : ℕ → ℝ`. -/
def openBox (x₀ : RealDirectSum) (ε : ℕ → ℝ) : Set RealDirectSum :=
  {x | ∀ k : ℕ, |x k - x₀ k| < ε k}

lemma isOpen_openBox (x₀ : RealDirectSum) (ε : ℕ → ℝ) : IsOpen (openBox x₀ ε) := by
  rw [isOpen_iff]
  intro n
  have heq : embedN n ⁻¹' openBox x₀ ε =
      (⋂ i : Fin n, {v : Fin n → ℝ | |v i - x₀ i.val| < ε i.val}) ∩
        {v : Fin n → ℝ | ∀ k : ℕ, n ≤ k → |x₀ k| < ε k} := by
    ext v
    simp only [mem_preimage, openBox, mem_ofPred_eq, mem_inter_iff, mem_iInter]
    constructor
    · intro hv
      refine ⟨fun i ↦ ?_, fun k hk ↦ ?_⟩
      · simpa only [embedN_apply, i.isLt, ↓reduceDIte, Fin.eta] using hv i.val
      · have hnot : ¬(k < n) := by omega
        have := hv k
        simpa only [gt_iff_lt, embedN_apply, hnot, ↓reduceDIte, zero_sub, abs_neg] using this
    · rintro ⟨h1, h2⟩ k
      by_cases hk : k < n
      · simpa only [embedN_apply, hk, ↓reduceDIte] using h1 ⟨k, hk⟩
      · have := h2 k (by omega)
        simpa only [embedN_apply, hk, ↓reduceDIte, zero_sub, abs_neg, gt_iff_lt] using this
  rw [heq]
  refine (isOpen_iInter_of_finite fun i ↦ ?_).inter ?_
  · exact isOpen_lt (continuous_abs.comp ((continuous_apply i).sub continuous_const))
      continuous_const
  · by_cases h : ∀ k : ℕ, n ≤ k → |x₀ k| < ε k
    · have : {v : Fin n → ℝ | ∀ k : ℕ, n ≤ k → |x₀ k| < ε k} = Set.univ := by
        ext v; exact ⟨fun _ ↦ trivial, fun _ ↦ h⟩
      rw [this]; exact isOpen_univ
    · have : {v : Fin n → ℝ | ∀ k : ℕ, n ≤ k → |x₀ k| < ε k} = ∅ := by
        ext v; exact ⟨fun hv ↦ h hv, False.elim⟩
      rw [this]; exact isOpen_empty

lemma mem_openBox_self (x₀ : RealDirectSum) {ε : ℕ → ℝ} (hε : ∀ k, 0 < ε k) :
    x₀ ∈ openBox x₀ ε := fun k ↦ by simpa only [sub_self, abs_zero] using hε k

/-- Helper: extending a closed box in `ℝ^n` to `ℝ^(n+1)` inside an open set `U`. -/
private lemma box_step (x₀ : RealDirectSum) {U : Set RealDirectSum} (hUo : IsOpen U)
    (n : ℕ) (r : Fin n → ℝ)
    (hsub : ∀ v : Fin n → ℝ, (∀ i : Fin n, |v i - x₀ i.val| ≤ r i) → embedN n v ∈ U)
    (hx₀n : ∀ k : ℕ, n ≤ k → x₀ k = 0) :
    ∃ δ : ℝ, 0 < δ ∧
      ∀ v : Fin (n + 1) → ℝ,
        (∀ i : Fin n, |v ⟨i.val, by omega⟩ - x₀ i.val| ≤ r i) →
        |v ⟨n, by omega⟩| ≤ δ → embedN (n + 1) v ∈ U := by
  let K : Set (Fin (n + 1) → ℝ) :=
    Set.univ.pi fun j : Fin (n + 1) ↦
      if hj : j.val < n then Icc (x₀ j.val - r ⟨j.val, hj⟩) (x₀ j.val + r ⟨j.val, hj⟩)
      else Icc 0 0
  have hKcmp : IsCompact K := isCompact_univ_pi fun j ↦ by
    by_cases hj : j.val < n <;> simp [hj, isCompact_Icc]
  have hKU : K ⊆ embedN (n + 1) ⁻¹' U := by
    intro v hv
    have hvn : v ⟨n, by omega⟩ = 0 := by
      have := hv ⟨n, by omega⟩ (Set.mem_univ _)
      simp only [lt_self_iff_false, ↓reduceDIte, mem_Icc] at this
      linarith
    have heq : embedN (n + 1) v = embedN n (fun i ↦ v ⟨i.val, by omega⟩) := by
      ext k
      rw [embedN_apply, embedN_apply]
      by_cases hkn : k < n
      · have hkn1 : k < n + 1 := by omega
        simp only [hkn1, ↓reduceDIte, hkn]
      · by_cases hkn1 : k < n + 1
        · have hk : k = n := by omega
          subst hk
          simp only [lt_add_iff_pos_right, Order.lt_one_iff, ↓reduceDIte, hvn, lt_self_iff_false]
        · simp only [hkn1, ↓reduceDIte, hkn]
    rw [mem_preimage, heq]
    refine hsub (fun i ↦ v ⟨i.val, by omega⟩) fun i ↦ ?_
    have hi := hv ⟨i.val, by omega⟩ (Set.mem_univ _)
    simp only [i.isLt, ↓reduceDIte, mem_Icc] at hi
    exact abs_sub_le_iff.mpr ⟨by linarith, by linarith⟩
  have hopen : IsOpen (embedN (n + 1) ⁻¹' U) := (isOpen_iff U).mp hUo (n + 1)
  obtain ⟨δ, hδpos, hthick⟩ := hKcmp.exists_thickening_subset_open hopen hKU
  refine ⟨δ / 2, half_pos hδpos, fun v hv hvn ↦ hthick ?_⟩
  let w : Fin (n + 1) → ℝ := fun j ↦ if j.val < n then v j else 0
  have hwK : w ∈ K := by
    intro j _
    by_cases hj : j.val < n
    · simp only [hj, ↓reduceDIte, w, ↓reduceIte, mem_Icc]
      have h1 := abs_sub_le_iff.mp (hv ⟨j.val, hj⟩)
      exact ⟨by linarith [h1.1, h1.2], by linarith [h1.1, h1.2]⟩
    · simp only [hj, ↓reduceDIte, Icc_self, ↓reduceIte, mem_singleton_iff, w]
  have hdist : dist v w < δ := by
    rw [dist_pi_lt_iff hδpos]
    intro j
    by_cases hj : j.val < n
    · simp only [hj, ↓reduceIte, dist_self, hδpos, w]
    · have hjn_val : j.val = n := by have := j.isLt; omega
      have hjn : j = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hjn_val
      rw [hjn]
      simp only [w, lt_self_iff_false, ↓reduceIte, Real.dist_eq, sub_zero]
      linarith
  exact Metric.mem_thickening_iff.mpr ⟨w, hwK, hdist⟩

/-- Every open neighbourhood of `x₀` in `RealDirectSum` contains an open coordinate box around
`x₀`. -/
theorem exists_openBox_subset {x₀ : RealDirectSum} {U : Set RealDirectSum}
    (hUo : IsOpen U) (hx₀ : x₀ ∈ U) :
    ∃ ε : ℕ → ℝ, (∀ k, 0 < ε k) ∧ openBox x₀ ε ⊆ U := by
  classical
  let M : ℕ := (x₀ : ℕ →₀ ℝ).support.sup id + 1
  have hx₀M : ∀ k : ℕ, M ≤ k → x₀ k = 0 := fun k hk ↦ by
    by_contra hne
    have hmem : k ∈ (x₀ : ℕ →₀ ℝ).support := Finsupp.mem_support_iff.mpr hne
    have hle : k ≤ (x₀ : ℕ →₀ ℝ).support.sup id := Finset.le_sup (f := id) hmem
    omega
  have hx₀emb : embedN M (fun i ↦ x₀ i.val) = x₀ := by
    ext k
    rw [embedN_apply]
    by_cases hk : k < M
    · simp only [hk, ↓reduceDIte]
    · simp only [hk, ↓reduceDIte, hx₀M k (by omega)]
  have hopenM : IsOpen (embedN M ⁻¹' U) := (isOpen_iff U).mp hUo M
  have hmemM : (fun i : Fin M ↦ x₀ i.val) ∈ embedN M ⁻¹' U := by
    rw [mem_preimage, hx₀emb]; exact hx₀
  obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hopenM _ hmemM
  -- Construct radii `r : ℕ → ℝ` recursively for `k ≥ M`.
  let P : (d : ℕ) → Type := fun d ↦
    {r : Fin (M + d) → ℝ // (∀ i, 0 < r i) ∧
      ∀ v : Fin (M + d) → ℝ, (∀ i, |v i - x₀ i.val| ≤ r i) → embedN (M + d) v ∈ U}
  have hbase : P 0 := by
    refine ⟨fun _ ↦ r₀ / 2, fun _ ↦ half_pos hr₀pos, fun v hv ↦ hr₀sub ?_⟩
    rw [Metric.mem_ball, dist_pi_lt_iff hr₀pos]
    intro i
    rw [Real.dist_eq]
    have := hv i
    linarith
  let hstep : ∀ d, P d → P (d + 1) := fun d ⟨r, hrpos, hrsub⟩ ↦ by
    have hex := box_step x₀ hUo (M + d) r hrsub (fun k hk ↦ hx₀M k (by omega))
    let δ := hex.choose
    have hδpos : 0 < δ := hex.choose_spec.1
    have hδsub := hex.choose_spec.2
    refine ⟨fun j ↦ if h : j.val < M + d then r ⟨j.val, h⟩ else δ, fun j ↦ ?_, fun v hv ↦ ?_⟩
    · by_cases h : j.val < M + d
      · simp only [h, ↓reduceDIte]; exact hrpos _
      · simp only [h, ↓reduceDIte]; exact hδpos
    · refine hδsub v (fun i ↦ ?_) ?_
      · have hi := hv ⟨i.val, by omega⟩
        simpa only [ge_iff_le, i.isLt, ↓reduceDIte, Fin.eta] using hi
      · have hn := hv ⟨M + d, by omega⟩
        have hnot : ¬(M + d < M + d) := lt_irrefl _
        simp only [hnot, ↓reduceDIte, hx₀M (M + d) (by omega), sub_zero] at hn
        exact hn
  let seq : (d : ℕ) → P d := Nat.rec hbase hstep
  have hseq_agree : ∀ d (i : Fin (M + d)),
      (seq (d + 1)).val ⟨i.val, by omega⟩ = (seq d).val i := fun d i ↦ by
    change (if h : i.val < M + d then (seq d).val ⟨i.val, h⟩ else _) = (seq d).val i
    simp only [i.isLt, ↓reduceDIte]
  have hseq_mono : ∀ d₁ d₂ (h : d₁ ≤ d₂) (i : Fin (M + d₁)),
      (seq d₂).val ⟨i.val, by omega⟩ = (seq d₁).val i := by
    intro d₁ d₂ h
    induction h with
    | refl => intro i; rfl
    | @step m hm ih =>
      intro i
      have hi : i.val < M + m := by have h1 := i.isLt; have h2 : d₁ ≤ m := hm; omega
      rw [hseq_agree m ⟨i.val, hi⟩]
      exact ih i
  let ε : ℕ → ℝ := fun k ↦
    if hk : k < M then (seq 0).val ⟨k, hk⟩
    else (seq (k - M + 1)).val ⟨k, by omega⟩
  refine ⟨ε, fun k ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hk : k < M
    · simp only [ε, hk, ↓reduceDIte]; exact (seq 0).property.1 _
    · simp only [ε, hk, ↓reduceDIte]; exact (seq (k - M + 1)).property.1 _
  · obtain ⟨N, v, rfl⟩ := exists_embedN x
    let d : ℕ := N
    have hNM : N ≤ M + d := by omega
    have hemb : embedN N v = embedN (M + d) (fun i ↦ embedN N v i.val) := by
      ext k
      rw [embedN_apply, embedN_apply]
      by_cases hk : k < N
      · have hk2 : k < M + d := by omega
        simp only [hk, ↓reduceDIte, hk2, embedN_apply]
      · by_cases hk2 : k < M + d
        · simp only [hk, ↓reduceDIte, hk2, embedN_apply]
        · simp only [hk, ↓reduceDIte, hk2]
    rw [hemb]
    refine (seq d).property.2 (fun i ↦ embedN N v i.val) fun i ↦ ?_
    have hxi := le_of_lt (hx i.val)
    have hε_eq : ε i.val = (seq d).val i := by
      by_cases hiM : i.val < M
      · simp only [ε, hiM, ↓reduceDIte]
        exact (hseq_mono 0 d (Nat.zero_le d) ⟨i.val, hiM⟩).symm
      · simp only [ε, hiM, ↓reduceDIte]
        have hle : i.val - M + 1 ≤ d := by omega
        exact (hseq_mono (i.val - M + 1) d hle ⟨i.val, by omega⟩).symm
    rwa [← hε_eq]

/-- Addition on `RealDirectSum` is continuous. -/
theorem continuous_add : Continuous (fun p : RealDirectSum × RealDirectSum ↦ p.1 + p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨x₀, y₀⟩
  rw [ContinuousAt, tendsto_def]
  intro U hU
  obtain ⟨W, hWU, hWo, hxyW⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, hεpos, hbox⟩ := exists_openBox_subset hWo hxyW
  refine Filter.mem_of_superset
    (prod_mem_nhds
      ((isOpen_openBox x₀ (fun k ↦ ε k / 2)).mem_nhds
        (mem_openBox_self x₀ fun k ↦ half_pos (hεpos k)))
      ((isOpen_openBox y₀ (fun k ↦ ε k / 2)).mem_nhds
        (mem_openBox_self y₀ fun k ↦ half_pos (hεpos k))))
    ?_
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  apply hWU
  apply hbox
  intro k
  simp only [add_apply]
  calc |(x k + y k) - (x₀ k + y₀ k)|
      = |(x k - x₀ k) + (y k - y₀ k)| := by ring_nf
    _ ≤ |x k - x₀ k| + |y k - y₀ k| := abs_add_le _ _
    _ < ε k / 2 + ε k / 2 := add_lt_add (hx k) (hy k)
    _ = ε k := add_halves _

/-- Negation on `RealDirectSum` is continuous. -/
theorem continuous_neg : Continuous (fun x : RealDirectSum ↦ -x) := by
  rw [continuous_iff]
  intro n
  have hfun : (fun v : Fin n → ℝ ↦ -(embedN n v)) = fun v ↦ embedN n (-v) := by
    funext v
    ext k
    simp only [neg_apply]
    by_cases h : k < n <;> simp [embedN_apply, h]
  change Continuous (fun v : Fin n → ℝ ↦ -(embedN n v))
  rw [hfun]
  exact (continuous_embedN n).comp (continuous_pi fun i ↦ (continuous_apply i).neg)

instance : IsTopologicalAddGroup RealDirectSum where
  continuous_add := continuous_add
  continuous_neg := continuous_neg

/-- Scalar multiplication `(t, x) ↦ t • x` is continuous on `ℝ × RealDirectSum`. -/
theorem continuous_smul : Continuous (fun p : ℝ × RealDirectSum ↦ p.1 • p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t₀, x₀⟩
  rw [ContinuousAt, tendsto_def]
  intro U hU
  obtain ⟨W, hWU, hWo, htxW⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, hεpos, hbox⟩ := exists_openBox_subset hWo htxW
  let M : ℕ := (x₀ : ℕ →₀ ℝ).support.sup id + 1
  have hx₀M : ∀ k, M ≤ k → x₀ k = 0 := fun k hk ↦ by
    by_contra hne
    have hle : k ≤ (x₀ : ℕ →₀ ℝ).support.sup id :=
      Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hne)
    omega
  have hδ_ex : ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ ∀ k < M, δ * |x₀ k| < ε k / 2 := by
    have h1 : ∀ i : Fin M, ∃ d : ℝ, 0 < d ∧ d * |x₀ i.val| < ε i.val / 2 := fun i ↦ by
      have hpos : 0 < |x₀ i.val| + 1 := by linarith [abs_nonneg (x₀ i.val)]
      have hdpos : 0 < ε i.val / (4 * (|x₀ i.val| + 1)) :=
        div_pos (hεpos i.val) (mul_pos (by norm_num) hpos)
      refine ⟨ε i.val / (4 * (|x₀ i.val| + 1)), hdpos, ?_⟩
      calc ε i.val / (4 * (|x₀ i.val| + 1)) * |x₀ i.val|
          ≤ ε i.val / (4 * (|x₀ i.val| + 1)) * (|x₀ i.val| + 1) :=
            mul_le_mul_of_nonneg_left (by linarith) hdpos.le
        _ = ε i.val / 4 := by field_simp
        _ < ε i.val / 2 := by linarith [hεpos i.val]
    choose d hdpos hdbnd using h1
    by_cases hM : M = 0
    · exact ⟨1, zero_lt_one, le_rfl, fun k hk ↦ by omega⟩
    · have hne : (Finset.univ : Finset (Fin M)).Nonempty :=
        ⟨⟨0, Nat.pos_of_ne_zero hM⟩, Finset.mem_univ _⟩
      let δ := min 1 ((Finset.univ : Finset (Fin M)).inf' hne d)
      refine ⟨δ, lt_min zero_lt_one ((Finset.lt_inf'_iff hne).mpr fun i _ ↦ hdpos i),
        min_le_left _ _, fun k hk ↦ ?_⟩
      have hle : δ ≤ d ⟨k, hk⟩ := (min_le_right _ _).trans (Finset.inf'_le d (Finset.mem_univ _))
      calc δ * |x₀ k| ≤ d ⟨k, hk⟩ * |x₀ k| := mul_le_mul_of_nonneg_right hle (abs_nonneg _)
        _ < ε k / 2 := hdbnd ⟨k, hk⟩
  obtain ⟨δ, hδpos, hδ1, hδbnd⟩ := hδ_ex
  let η : ℕ → ℝ := fun k ↦ ε k / (2 * (|t₀| + 2))
  have hηpos : ∀ k, 0 < η k := fun k ↦
    div_pos (hεpos k) (mul_pos zero_lt_two (by linarith [abs_nonneg t₀]))
  refine Filter.mem_of_superset
    (prod_mem_nhds
      (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hδpos))
      ((isOpen_openBox x₀ η).mem_nhds (mem_openBox_self x₀ hηpos)))
    ?_
  rintro ⟨t, x⟩ ⟨ht, hx⟩
  rw [Metric.mem_ball, Real.dist_eq] at ht
  apply hWU
  apply hbox
  intro k
  simp only [smul_apply]
  have ht_abs : |t| < |t₀| + 2 := by
    have : |t| - |t₀| ≤ |t - t₀| := abs_sub_abs_le_abs_sub t t₀
    linarith
  have hterm1 : |t| * |x k - x₀ k| < ε k / 2 := by
    have hxk := hx k
    have hpos : 0 < |t₀| + 2 := by linarith [abs_nonneg t₀]
    calc |t| * |x k - x₀ k|
        ≤ (|t₀| + 2) * |x k - x₀ k| := mul_le_mul_of_nonneg_right ht_abs.le (abs_nonneg _)
      _ < (|t₀| + 2) * η k := mul_lt_mul_of_pos_left hxk hpos
      _ = ε k / 2 := by dsimp only [η]; field_simp
  have hterm2 : |t - t₀| * |x₀ k| < ε k / 2 := by
    by_cases hk : k < M
    · calc |t - t₀| * |x₀ k| ≤ δ * |x₀ k| := mul_le_mul_of_nonneg_right ht.le (abs_nonneg _)
        _ < ε k / 2 := hδbnd k hk
    · rw [hx₀M k (by omega), abs_zero, mul_zero]
      exact half_pos (hεpos k)
  calc |t * x k - t₀ * x₀ k|
      = |t * (x k - x₀ k) + (t - t₀) * x₀ k| := by ring_nf
    _ ≤ |t * (x k - x₀ k)| + |(t - t₀) * x₀ k| := abs_add_le _ _
    _ = |t| * |x k - x₀ k| + |t - t₀| * |x₀ k| := by rw [abs_mul, abs_mul]
    _ < ε k / 2 + ε k / 2 := add_lt_add hterm1 hterm2
    _ = ε k := add_halves _

/-- `RealDirectSum` is contractible via straight-line contraction to `0`. -/
theorem contractibleSpace : ContractibleSpace RealDirectSum :=
  ⟨⟨{
    toFun := ContinuousMap.const RealDirectSum ()
    invFun := ContinuousMap.const Unit 0
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ (p.1 : ℝ) • p.2,
        continuous_smul.comp
          ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)⟩
      map_zero_left := fun x ↦ by simp only [Icc.coe_zero, zero_smul, ContinuousMap.const_zero,
          ContinuousMap.comp_const, ContinuousMap.zero_apply]
      map_one_left := fun x ↦ by simp only [Icc.coe_one, one_smul, ContinuousMap.id_apply]
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩
  }⟩⟩

/-- `RealDirectSum` is nonempty. -/
theorem nonempty : Nonempty RealDirectSum := ⟨0⟩

/-- `RealDirectSum` is nontrivial. -/
theorem nontrivial : Nontrivial RealDirectSum := by
  refine ⟨⟨0, single 0 1, fun h ↦ ?_⟩⟩
  have := congrArg (fun x : RealDirectSum ↦ x 0) h
  simp only [zero_apply, single_apply, ↓reduceIte, zero_ne_one] at this

/-- `RealDirectSum` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton RealDirectSum :=
  not_subsingleton_iff_nontrivial.mpr nontrivial

/-- `RealDirectSum` is connected. -/
theorem connectedSpace : ConnectedSpace RealDirectSum :=
  have := contractibleSpace
  inferInstance

/-- `RealDirectSum` admits a topological group structure. -/
theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure RealDirectSum := by
  let grp : Group RealDirectSum :=
    { mul := (· + ·)
      one := 0
      inv := (-·)
      mul_assoc := add_assoc
      one_mul := zero_add
      mul_one := add_zero
      inv_mul_cancel := neg_add_cancel }
  refine ⟨⟨grp, ?_⟩⟩
  exact
    { continuous_mul := continuous_add
      continuous_inv := continuous_neg }

/-- `RealDirectSum` is homogeneous (translations are autohomeomorphisms). -/
theorem homogeneousSpace : HomogeneousSpace RealDirectSum :=
  ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp only [Homeomorph.coe_addRight, add_sub_cancel]⟩⟩

/-- `RealDirectSum` is separable: finitely supported rational sequences are countable and dense. -/
theorem separableSpace : SeparableSpace RealDirectSum := by
  classical
  have hcnt : Countable (ℕ →₀ ℚ) := by
    refine Function.Injective.countable (β := Finset (ℕ × ℚ))
      (f := fun q : ℕ →₀ ℚ ↦ q.support.image fun k ↦ (k, q k)) ?_
    intro q₁ q₂ h
    dsimp only at h
    ext k
    by_cases hk : k ∈ q₁.support
    · have hmem : (k, q₁ k) ∈ q₂.support.image (fun j ↦ (j, q₂ j)) := by
        rw [← h]; exact Finset.mem_image_of_mem _ hk
      obtain ⟨j, _, hj⟩ := Finset.mem_image.mp hmem
      rcases Prod.mk.inj hj with ⟨rfl, hval⟩
      exact hval.symm
    · have h1 : q₁ k = 0 := Finsupp.notMem_support_iff.mp hk
      have hk2 : k ∉ q₂.support := fun hm ↦ by
        have hmem : (k, q₂ k) ∈ q₁.support.image (fun j ↦ (j, q₁ j)) := by
          rw [h]; exact Finset.mem_image_of_mem _ hm
        obtain ⟨j, hj1, hj⟩ := Finset.mem_image.mp hmem
        rcases Prod.mk.inj hj with ⟨rfl, _⟩
        exact hk hj1
      rw [h1, Finsupp.notMem_support_iff.mp hk2]
  have hsum_rat : ∀ {ι : Type} (s : Finset ι) (g : ι → (ℕ →₀ ℚ)) (k : ℕ),
      (∑ i ∈ s, g i) k = ∑ i ∈ s, g i k := by
    intro ι s g k
    induction s using Finset.induction_on with
    | empty => simp only [Finset.sum_empty, Finsupp.coe_zero, Pi.zero_apply]
    | @insert a s ha ih =>
      rw [Finset.sum_insert ha, Finset.sum_insert ha, Finsupp.add_apply, ih]
  let f : (ℕ →₀ ℚ) → RealDirectSum := fun q ↦ q.mapRange (fun r : ℚ ↦ (r : ℝ)) (by simp)
  refine ⟨range f, countable_range f, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x₀, hx₀⟩
  obtain ⟨ε, hεpos, hbox⟩ := exists_openBox_subset hUo hx₀
  have hrat : ∀ k ∈ supp x₀, ∃ q : ℚ, |(q : ℝ) - x₀ k| < ε k := fun k _ ↦ by
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (sub_lt_self (x₀ k) (hεpos k))
    refine ⟨q, abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩⟩
  choose qf hqf using hrat
  let q : ℕ →₀ ℚ :=
    ∑ k ∈ (supp x₀).attach, Finsupp.single k.val (qf k.val k.property)
  refine ⟨f q, hbox ?_, ⟨q, rfl⟩⟩
  intro k
  by_cases hk : k ∈ supp x₀
  · have hqk : f q k = (qf k hk : ℝ) := by
      have hq_eq : q k = qf k hk := by
        dsimp only [q]
        rw [hsum_rat, Finset.sum_eq_single ⟨k, hk⟩]
        · simp only [Finsupp.single_eq_same]
        · intro j _ hne
          have hval : j.val ≠ k := fun h ↦ hne (Subtype.ext h)
          simp only [ne_eq, hval, not_false_eq_true, Finsupp.single_eq_of_ne']
        · intro hmem; exact (hmem (Finset.mem_attach _ _)).elim
      change (q k : ℝ) = (qf k hk : ℝ)
      rw [hq_eq]
    rw [hqk]
    exact hqf k hk
  · have hx0 : x₀ k = 0 := not_not.mp (mt mem_supp_iff.mpr hk)
    have hqk : f q k = 0 := by
      have hq_eq : q k = 0 := by
        dsimp only [q]
        rw [hsum_rat]
        refine Finset.sum_eq_zero fun j _ ↦ ?_
        have hne : j.val ≠ k := fun h ↦ hk (h ▸ j.property)
        simp only [ne_eq, hne, not_false_eq_true, Finsupp.single_eq_of_ne']
      change (q k : ℝ) = 0
      rw [hq_eq]; simp only [Rat.cast_zero]
    rw [hqk, hx0]; simpa only [sub_self, abs_zero, gt_iff_lt] using hεpos k

/-- `RealDirectSum` does not have the fixed-point property (translation by `e₀` is fixed-point
free). -/
theorem not_fixedPointProperty : ¬FixedPointProperty RealDirectSum := by
  intro hfpp
  let f : RealDirectSum → RealDirectSum := fun x ↦ x + single 0 1
  obtain ⟨x, hx⟩ := hfpp.out f (continuous_add.comp (continuous_id.prodMk continuous_const))
  have := congrArg (fun z : RealDirectSum ↦ z 0) hx
  simp only [add_apply, single_apply, ↓reduceIte, add_eq_left, one_ne_zero, f] at this

/-- `RealDirectSum` does not have the homeomorphism fixed-point property. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty RealDirectSum := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.addRight (single 0 1))
  have := congrArg (fun z : RealDirectSum ↦ z 0) hx
  simp only [Homeomorph.coe_addRight, add_apply, single_apply, ↓reduceIte, add_eq_left,
      one_ne_zero] at this

/-! ### Strong local homogeneity -/

/-- Piecewise-linear 1D homeomorphism of `ℝ` supported on `(-r, r)` sending `0 ↦ t * a` for
`|a| < r` and `t ∈ [0, 1]`. -/
private def tent1D (r a t x : ℝ) : ℝ :=
  if x ≤ -r then x
  else if x ≤ 0 then x + t * a * (x + r) / r
  else if x ≤ r then x + t * a * (r - x) / r
  else x

private lemma tent1D_eq_self_of_abs_ge {r a t x : ℝ} (hx : r ≤ |x|) (hr : 0 < r) :
    tent1D r a t x = x := by
  rcases le_abs.mp hx with h1 | h1
  · by_cases hlt : x = r
    · subst hlt
      have h1' : ¬(x ≤ -x) := by linarith
      have h2' : ¬(x ≤ 0) := by linarith
      simp only [tent1D, h1', ↓reduceIte, h2', Std.le_refl, sub_self, mul_zero, zero_div, add_zero]
    · have h1' : ¬(x ≤ -r) := by linarith
      have h2' : ¬(x ≤ 0) := by linarith
      have h3' : ¬(x ≤ r) := by linarith [lt_of_le_of_ne h1 (Ne.symm hlt)]
      simp only [tent1D, h1', ↓reduceIte, h2', h3']
  · have hle : x ≤ -r := by linarith
    simp only [tent1D, hle, ↓reduceIte]

private lemma tent1D_zero (r a t : ℝ) (hr : 0 < r) : tent1D r a t 0 = t * a := by
  have h1 : ¬((0 : ℝ) ≤ -r) := by linarith
  simp only [tent1D, h1, ↓reduceIte, le_refl, zero_add]
  field_simp

private lemma tent1D_t_zero (r a x : ℝ) : tent1D r a 0 x = x := by
  unfold tent1D; split_ifs <;> simp

private lemma continuous_tent1D (r a : ℝ) (hr : 0 < r) :
    Continuous (fun p : ℝ × ℝ ↦ tent1D r a p.1 p.2) := by
  unfold tent1D
  refine Continuous.if_le continuous_snd ?_ continuous_snd continuous_const ?_
  · refine Continuous.if_le (by fun_prop) ?_ continuous_snd continuous_const ?_
    · refine Continuous.if_le (by fun_prop) continuous_snd continuous_snd continuous_const ?_
      intro p hp; rw [hp]; simp only [sub_self, mul_zero, zero_div, add_zero]
    · intro p hp; rw [hp]; simp only [zero_add, hr.le, ↓reduceIte, sub_zero]
  · intro p hp
    have h1 : -r ≤ 0 := by linarith
    simp only [hp, h1, ↓reduceIte, neg_add_cancel, mul_zero, zero_div, add_zero]

/-- Inverse of `tent1D r a t` when `|a| < r` and `t ∈ [0, 1]`. -/
private def tent1DInv (r a t y : ℝ) : ℝ :=
  if y ≤ -r then y
  else if y ≤ t * a then (r * y - t * a * r) / (r + t * a)
  else if y ≤ r then (r * y - t * a * r) / (r - t * a)
  else y

private lemma tent1D_inv_left {r a t x : ℝ} (hr : 0 < r) (ha : |a| < r)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    tent1DInv r a t (tent1D r a t x) = x := by
  have hta : |t * a| < r := by
    rw [abs_mul, abs_of_nonneg ht0]
    calc t * |a| ≤ 1 * |a| := mul_le_mul_of_nonneg_right ht1 (abs_nonneg _)
      _ = |a| := one_mul _
      _ < r := ha
  have hta1 : -r < t * a := (abs_lt.mp hta).1
  have hta2 : t * a < r := (abs_lt.mp hta).2
  have hpos1 : 0 < r + t * a := by linarith
  have hpos2 : 0 < r - t * a := by linarith
  unfold tent1D
  split_ifs with h1 h2 h3
  · simp only [tent1DInv, h1, ↓reduceIte]
  · have hy1 : ¬(x + t * a * (x + r) / r ≤ -r) := by
      have : (r + t * a) * (x + r) > 0 := mul_pos hpos1 (by linarith)
      intro hc
      have hmul := mul_le_mul_of_nonneg_right hc hr.le
      field_simp at hmul
      nlinarith
    have hy2 : x + t * a * (x + r) / r ≤ t * a := by
      have : (r + t * a) * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hpos1.le h2
      have hdiv : (x + t * a * (x + r) / r - t * a) * r = (r + t * a) * x := by field_simp; ring
      nlinarith
    simp only [tent1DInv, hy1, hy2, ↓reduceIte]
    field_simp; ring
  · have hy1 : ¬(x + t * a * (r - x) / r ≤ -r) := by
      have hmul : (r - t * a) * x > 0 := mul_pos hpos2 (by linarith)
      have hdiv : (x + t * a * (r - x) / r - t * a) * r = (r - t * a) * x := by field_simp; ring
      nlinarith
    have hy2 : ¬(x + t * a * (r - x) / r ≤ t * a) := by
      have hmul : (r - t * a) * x > 0 := mul_pos hpos2 (by linarith)
      have hdiv : (x + t * a * (r - x) / r - t * a) * r = (r - t * a) * x := by field_simp; ring
      nlinarith
    have hy3 : x + t * a * (r - x) / r ≤ r := by
      have hmul : (r - t * a) * (r - x) ≥ 0 := mul_nonneg hpos2.le (by linarith)
      have hdiv : (r - (x + t * a * (r - x) / r)) * r = (r - t * a) * (r - x) := by field_simp; ring
      nlinarith
    simp only [tent1DInv, hy1, hy2, hy3, ↓reduceIte]
    field_simp; ring
  · have hy1 : ¬(x ≤ -r) := by linarith
    have hy2 : ¬(x ≤ t * a) := by linarith
    simp only [tent1DInv, hy1, ↓reduceIte, hy2, h3]

private lemma tent1D_inv_right {r a t y : ℝ} (hr : 0 < r) (ha : |a| < r)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    tent1D r a t (tent1DInv r a t y) = y := by
  have hta : |t * a| < r := by
    rw [abs_mul, abs_of_nonneg ht0]
    calc t * |a| ≤ 1 * |a| := mul_le_mul_of_nonneg_right ht1 (abs_nonneg _)
      _ = |a| := one_mul _
      _ < r := ha
  have hta1 : -r < t * a := (abs_lt.mp hta).1
  have hta2 : t * a < r := (abs_lt.mp hta).2
  have hpos1 : 0 < r + t * a := by linarith
  have hpos2 : 0 < r - t * a := by linarith
  unfold tent1DInv
  split_ifs with h1 h2 h3
  · simp only [tent1D, h1, ↓reduceIte]
  · have hx1 : ¬((r * y - t * a * r) / (r + t * a) ≤ -r) := by
      rw [div_le_iff₀ hpos1]; nlinarith
    have hx2 : (r * y - t * a * r) / (r + t * a) ≤ 0 := by
      rw [div_le_iff₀ hpos1]; nlinarith
    simp only [tent1D, hx1, hx2, ↓reduceIte]
    field_simp; ring
  · have hx1 : ¬((r * y - t * a * r) / (r - t * a) ≤ -r) := by
      rw [div_le_iff₀ hpos2]; nlinarith
    have hx2 : ¬((r * y - t * a * r) / (r - t * a) ≤ 0) := by
      rw [div_le_iff₀ hpos2]; nlinarith
    have hx3 : (r * y - t * a * r) / (r - t * a) ≤ r := by
      rw [div_le_iff₀ hpos2]; nlinarith
    simp only [tent1D, hx1, hx2, hx3, ↓reduceIte]
    field_simp; ring
  · have hx1 : ¬(y ≤ -r) := by linarith
    have hx2 : ¬(y ≤ 0) := by linarith
    simp only [tent1D, hx1, ↓reduceIte, hx2, h3]

private lemma continuous_tent1DInv (r a : ℝ) (hr : 0 < r) (ha : |a| < r) :
    Continuous (fun p : I × ℝ ↦ tent1DInv r a (p.1 : ℝ) p.2) := by
  have hpos1 : ∀ p : I × ℝ, r + (p.1 : ℝ) * a ≠ 0 := fun p ↦ by
    have hta : |(p.1 : ℝ) * a| < r := by
      rw [abs_mul, abs_of_nonneg p.1.property.1]
      calc (p.1 : ℝ) * |a| ≤ 1 * |a| := mul_le_mul_of_nonneg_right p.1.property.2 (abs_nonneg _)
        _ = |a| := one_mul _
        _ < r := ha
    linarith [(abs_lt.mp hta).1]
  have hpos2 : ∀ p : I × ℝ, r - (p.1 : ℝ) * a ≠ 0 := fun p ↦ by
    have hta : |(p.1 : ℝ) * a| < r := by
      rw [abs_mul, abs_of_nonneg p.1.property.1]
      calc (p.1 : ℝ) * |a| ≤ 1 * |a| := mul_le_mul_of_nonneg_right p.1.property.2 (abs_nonneg _)
        _ = |a| := one_mul _
        _ < r := ha
    linarith [(abs_lt.mp hta).2]
  unfold tent1DInv
  refine Continuous.if_le continuous_snd ?_ continuous_snd continuous_const ?_
  · refine Continuous.if_le (Continuous.div (by fun_prop) (by fun_prop) hpos1) ?_
      continuous_snd ((continuous_subtypeVal.comp continuous_fst).mul continuous_const) ?_
    · refine Continuous.if_le (Continuous.div (by fun_prop) (by fun_prop) hpos2) continuous_snd
        continuous_snd continuous_const ?_
      intro p hp; rw [hp]
      have hne := hpos2 p
      field_simp
    · intro p hp; rw [hp]
      have hne1 := hpos1 p
      have hne2 := hpos2 p
      have hle : (p.1 : ℝ) * a ≤ r := by
        have hta : |(p.1 : ℝ) * a| < r := by
          rw [abs_mul, abs_of_nonneg p.1.property.1]
          calc (p.1 : ℝ) * |a| ≤ 1 * |a| := mul_le_mul_of_nonneg_right p.1.property.2 (abs_nonneg _)
            _ = |a| := one_mul _
            _ < r := ha
        linarith [(abs_lt.mp hta).2]
      simp only [hle, ↓reduceIte]
      have hnum : r * ((p.1 : ℝ) * a) - (p.1 : ℝ) * a * r = 0 := by ring
      rw [hnum, zero_div, zero_div]
  · intro p hp; rw [hp]
    have hne1 := hpos1 p
    have hle : -r ≤ (p.1 : ℝ) * a := by
      have hta : |(p.1 : ℝ) * a| < r := by
        rw [abs_mul, abs_of_nonneg p.1.property.1]
        calc (p.1 : ℝ) * |a| ≤ 1 * |a| := mul_le_mul_of_nonneg_right p.1.property.2 (abs_nonneg _)
          _ = |a| := one_mul _
          _ < r := ha
      linarith [(abs_lt.mp hta).1]
    simp only [hle, ↓reduceIte]
    field_simp; ring

/-- Coordinatewise basis map `t ↦ single k t` is continuous. -/
private lemma continuous_single (k : ℕ) : Continuous (fun t : ℝ ↦ single k t) := by
  have hfun : (fun t : ℝ ↦ single k t) =
      fun t ↦ embedN (k + 1) (fun i ↦ if i.val = k then t else 0) := by
    funext t; ext j
    rw [embedN_apply]
    by_cases hjk : j = k
    · subst hjk; simp only [single_apply, ↓reduceIte, lt_add_iff_pos_right, Order.lt_one_iff,
        ↓reduceDIte]
    · by_cases hlt : j < k + 1
      · simp only [single_apply, Ne.symm hjk, ↓reduceIte, hlt, ↓reduceDIte, hjk]
      · simp only [single_apply, Ne.symm hjk, ↓reduceIte, hlt, ↓reduceDIte]
  rw [hfun]
  refine (continuous_embedN (k + 1)).comp (continuous_pi fun i ↦ ?_)
  by_cases hi : i.val = k
  · simp only [hi, ↓reduceIte]; exact continuous_id
  · simp only [hi, ↓reduceIte]; exact continuous_const

/-- Helper: finite product of real numbers in `[0, 1]` lies in `[0, 1]`. -/
private lemma prod_le_one_of_mem_Icc {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (h0 : ∀ i ∈ s, 0 ≤ f i) (h1 : ∀ i ∈ s, f i ≤ 1) : ∏ i ∈ s, f i ≤ 1 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.prod_empty, Std.le_refl]
  | @insert a s ha ih =>
    rw [Finset.prod_insert ha]
    have ha0 : 0 ≤ f a := h0 a (Finset.mem_insert_self a s)
    have ha1 : f a ≤ 1 := h1 a (Finset.mem_insert_self a s)
    have hs0 : 0 ≤ ∏ i ∈ s, f i := Finset.prod_nonneg fun i hi ↦ h0 i (Finset.mem_insert_of_mem hi)
    have hs1 : ∏ i ∈ s, f i ≤ 1 := ih (fun i hi ↦ h0 i (Finset.mem_insert_of_mem hi))
      (fun i hi ↦ h1 i (Finset.mem_insert_of_mem hi))
    calc f a * ∏ i ∈ s, f i ≤ 1 * 1 := mul_le_mul ha1 hs1 hs0 zero_le_one
      _ = 1 := one_mul 1

/-- Flat-top coordinate bump factor: `1` on `[-r k, r k]`, `0` outside `(-ε k, ε k)`. -/
private def flatBumpTerm (ε r : ℕ → ℝ) (k : ℕ) (x : RealDirectSum) : ℝ :=
  min 1 (max 0 ((ε k - |x k|) / (ε k - r k)))

/-- Product of `flatBumpTerm` over all nonzero coordinates `k ≠ j`. -/
private def coordBump (ε r : ℕ → ℝ) (j : ℕ) (x : RealDirectSum) : I :=
  ⟨∏ k ∈ (supp x).filter (fun k ↦ k ≠ j), flatBumpTerm ε r k x,
    Finset.prod_nonneg fun _ _ ↦ le_min zero_le_one (le_max_left 0 _),
    prod_le_one_of_mem_Icc _ _ (fun _ _ ↦ le_min zero_le_one (le_max_left 0 _))
      (fun _ _ ↦ min_le_left _ _)⟩

private lemma coordBump_val (ε r : ℕ → ℝ) (j : ℕ) (x : RealDirectSum) :
    (coordBump ε r j x : ℝ) =
      ∏ k ∈ (supp x).filter (fun k ↦ k ≠ j), flatBumpTerm ε r k x := rfl

private lemma continuous_coordBump (ε r : ℕ → ℝ) (hrlt : ∀ k, r k < ε k) (hrpos : ∀ k, 0 < r k)
    (j : ℕ) : Continuous (coordBump ε r j) := by
  refine Continuous.subtype_mk ?_ _
  rw [continuous_iff]
  intro n
  have hfun : (fun v : Fin n → ℝ ↦ (coordBump ε r j (embedN n v) : ℝ)) =
      fun v ↦ ∏ k ∈ (Finset.range n).filter (fun k ↦ k ≠ j),
        flatBumpTerm ε r k (embedN n v) := by
    funext v
    rw [coordBump_val]
    refine Finset.prod_subset ?_ fun k hk hnot ↦ ?_
    · intro k hk
      simp only [Finset.mem_filter, mem_supp_iff, Finset.mem_range] at hk ⊢
      refine ⟨?_, hk.2⟩
      by_contra hge
      exact hk.1 (by rw [embedN_apply, dite_eq_right hge])
    · simp only [Finset.mem_filter, Finset.mem_range, mem_supp_iff, not_and, not_not] at hk hnot
      have h0 : embedN n v k = 0 := by
        by_contra hne
        exact hk.2 (hnot hne)
      have hden : 0 < ε k - r k := sub_pos.mpr (hrlt k)
      have hge1 : 1 ≤ ε k / (ε k - r k) := (one_le_div hden).mpr (by linarith [hrpos k])
      simp only [flatBumpTerm, h0, abs_zero, sub_zero, max_eq_right (zero_le_one.trans hge1),
          min_eq_left hge1]
  change Continuous (fun v : Fin n → ℝ ↦ (coordBump ε r j (embedN n v) : ℝ))
  rw [hfun]
  have hprod_cont : ∀ (s : Finset ℕ),
      Continuous (fun v : Fin n → ℝ ↦ ∏ k ∈ s, flatBumpTerm ε r k (embedN n v)) := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp only [Finset.prod_empty]; exact continuous_const
    | @insert a s ha ih =>
      simp only [Finset.prod_insert ha]
      refine Continuous.mul ?_ ih
      exact continuous_const.min (continuous_const.max
        ((continuous_const.sub (continuous_abs.comp
          ((continuous_eval a).comp (continuous_embedN n)))).div_const _))
  exact hprod_cont _

/-- `coordBump ε r j` is unchanged by modifying coordinate `j`. -/
private lemma coordBump_add_single (ε r : ℕ → ℝ) (j : ℕ) (x : RealDirectSum) (t : ℝ) :
    coordBump ε r j (x + single j t) = coordBump ε r j x := by
  apply Subtype.ext
  rw [coordBump_val, coordBump_val]
  have hset : (supp (x + single j t)).filter (fun k ↦ k ≠ j) =
      (supp x).filter (fun k ↦ k ≠ j) := by
    ext k
    simp only [Finset.mem_filter, mem_supp_iff]
    constructor <;> rintro ⟨h1, h2⟩ <;>
      exact ⟨by simpa [add_apply, single_apply, Ne.symm h2] using h1, h2⟩
  rw [hset]
  refine Finset.prod_congr rfl fun k hk ↦ ?_
  have hkj : k ≠ j := (Finset.mem_filter.mp hk).2
  simp only [flatBumpTerm, add_apply, single_apply, Ne.symm hkj, ↓reduceIte, add_zero]

/-- Single-coordinate shift homeomorphism supported in `openBox 0 ε`, sending `x` with `x j = 0`
and `∀ k ≠ j, |x k| ≤ r k` to `x + single j c`. -/
private def coordShiftHomeo (ε r : ℕ → ℝ) (hεpos : ∀ k, 0 < ε k) (hrpos : ∀ k, 0 < r k)
    (hrlt : ∀ k, r k < ε k) (j : ℕ) (c : ℝ) (hc : |c| < ε j) :
    RealDirectSum ≃ₜ RealDirectSum where
  toFun x := x + single j (tent1D (ε j) c (coordBump ε r j x : ℝ) (x j) - x j)
  invFun x := x + single j (tent1DInv (ε j) c (coordBump ε r j x : ℝ) (x j) - x j)
  left_inv x := by
    ext k
    rw [add_apply, single_apply, coordBump_add_single, add_apply, single_apply]
    by_cases hkj : k = j
    · subst hkj
      simp only [↓reduceIte, add_apply, single_apply, add_sub_cancel]
      exact tent1D_inv_left (hεpos k) hc (coordBump ε r k x).property.1
        (coordBump ε r k x).property.2
    · simp only [Ne.symm hkj, ↓reduceIte, add_zero]
  right_inv x := by
    ext k
    rw [add_apply, single_apply, coordBump_add_single, add_apply, single_apply]
    by_cases hkj : k = j
    · subst hkj
      simp only [↓reduceIte, add_apply, single_apply, add_sub_cancel]
      exact tent1D_inv_right (hεpos k) hc (coordBump ε r k x).property.1
        (coordBump ε r k x).property.2
    · simp only [Ne.symm hkj, ↓reduceIte, add_zero]
  continuous_toFun := continuous_id.add ((continuous_single j).comp
    (((continuous_tent1D (ε j) c (hεpos j)).comp
      ((continuous_subtypeVal.comp (continuous_coordBump ε r hrlt hrpos j)).prodMk
        (continuous_eval j))).sub (continuous_eval j)))
  continuous_invFun := continuous_id.add ((continuous_single j).comp
    (((continuous_tent1DInv (ε j) c (hεpos j) hc).comp
      ((continuous_coordBump ε r hrlt hrpos j).prodMk (continuous_eval j))).sub
      (continuous_eval j)))

private lemma coordShiftHomeo_eq_self_of_notMem {ε r : ℕ → ℝ} (hεpos : ∀ k, 0 < ε k)
    (hrpos : ∀ k, 0 < r k) (hrlt : ∀ k, r k < ε k) (j : ℕ) (c : ℝ) (hc : |c| < ε j)
    {x : RealDirectSum} (hx : x ∉ openBox 0 ε) :
    coordShiftHomeo ε r hεpos hrpos hrlt j c hc x = x := by
  simp only [openBox, mem_ofPred_eq, not_forall, not_lt] at hx
  obtain ⟨k₀, hk₀⟩ := hx
  have hk₀' : ε k₀ ≤ |x k₀| := by simpa only [zero_apply, sub_zero] using hk₀
  ext k
  change (x + single j (tent1D (ε j) c (coordBump ε r j x : ℝ) (x j) - x j)) k = x k
  rw [add_apply, single_apply]
  by_cases hkj : k = j
  · subst hkj
    simp only [↓reduceIte, add_sub_cancel]
    by_cases hkk₀ : k = k₀
    · subst hkk₀; exact tent1D_eq_self_of_abs_ge hk₀' (hεpos k)
    · have hxk₀ : x k₀ ≠ 0 := fun h ↦ by rw [h, abs_zero] at hk₀'; linarith [hεpos k₀]
      have hmem : k₀ ∈ (supp x).filter (fun m ↦ m ≠ k) :=
        Finset.mem_filter.mpr ⟨mem_supp_iff.mpr hxk₀, Ne.symm hkk₀⟩
      have hzero : flatBumpTerm ε r k₀ x = 0 := by
        have hden : 0 < ε k₀ - r k₀ := sub_pos.mpr (hrlt k₀)
        have hle0 : (ε k₀ - |x k₀|) / (ε k₀ - r k₀) ≤ 0 :=
          div_nonpos_of_nonpos_of_nonneg (by linarith) hden.le
        simp only [flatBumpTerm, max_eq_left hle0, zero_le_one, inf_of_le_right]
      have hprod : (coordBump ε r k x : ℝ) = 0 := by
        rw [coordBump_val]; exact Finset.prod_eq_zero hmem hzero
      rw [hprod, tent1D_t_zero]
  · simp only [Ne.symm hkj, ↓reduceIte, add_zero]

private lemma coordShiftHomeo_apply_of_small {ε r : ℕ → ℝ} (hεpos : ∀ k, 0 < ε k)
    (hrpos : ∀ k, 0 < r k) (hrlt : ∀ k, r k < ε k) (j : ℕ) (c : ℝ) (hc : |c| < ε j)
    {x : RealDirectSum} (hxj : x j = 0) (hxsmall : ∀ k, k ≠ j → |x k| ≤ r k) :
    coordShiftHomeo ε r hεpos hrpos hrlt j c hc x = x + single j c := by
  ext k
  change (x + single j (tent1D (ε j) c (coordBump ε r j x : ℝ) (x j) - x j)) k =
    (x + single j c) k
  rw [add_apply, add_apply, single_apply, single_apply]
  by_cases hkj : k = j
  · subst hkj
    simp only [↓reduceIte, hxj, sub_zero, zero_add]
    have hprod : (coordBump ε r k x : ℝ) = 1 := by
      rw [coordBump_val]
      refine Finset.prod_eq_one fun m hm ↦ ?_
      have hmk : m ≠ k := (Finset.mem_filter.mp hm).2
      have hden : 0 < ε m - r m := sub_pos.mpr (hrlt m)
      have hge1 : 1 ≤ (ε m - |x m|) / (ε m - r m) :=
        (one_le_div hden).mpr (by linarith [hxsmall m hmk])
      simp only [flatBumpTerm, max_eq_right (zero_le_one.trans hge1), min_eq_left hge1]
    rw [hprod, tent1D_zero _ _ _ (hεpos k), one_mul]
  · simp only [Ne.symm hkj, ↓reduceIte, add_zero]

/-- Helper: given `a ∈ openBox 0 ε`, there is an autohomeomorphism supported in `openBox 0 ε`
sending `0 ↦ a`. -/
private lemma exists_homeo_zero_to_of_mem_openBox {ε : ℕ → ℝ} (hεpos : ∀ k, 0 < ε k)
    {a : RealDirectSum} (ha : a ∈ openBox 0 ε) :
    ∃ h : RealDirectSum ≃ₜ RealDirectSum, h 0 = a ∧ ∀ z, z ∉ openBox 0 ε → h z = z := by
  classical
  have ha_lt : ∀ k, |a k| < ε k := fun k ↦ by simpa only [zero_apply, sub_zero] using ha k
  let r : ℕ → ℝ := fun k ↦ (|a k| + ε k) / 2
  have hrpos : ∀ k, 0 < r k := fun k ↦ by dsimp only [r]; linarith [abs_nonneg (a k), hεpos k]
  have hrlt : ∀ k, r k < ε k := fun k ↦ by dsimp only [r]; linarith [ha_lt k]
  have har : ∀ k, |a k| ≤ r k := fun k ↦ by dsimp only [r]; linarith [ha_lt k]
  let N : ℕ := (a : ℕ →₀ ℝ).support.sup id + 1
  have haN : ∀ k, N ≤ k → a k = 0 := fun k hk ↦ by
    by_contra hne
    have hle : k ≤ (a : ℕ →₀ ℝ).support.sup id :=
      Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hne)
    omega
  let pref (m : ℕ) : RealDirectSum := ∑ j ∈ Finset.range m, single j (a j)
  have hpref_apply : ∀ m k, pref m k = if k < m then a k else 0 := fun m k ↦ by
    dsimp only [pref]
    rw [finset_sum_apply]
    by_cases hk : k < m
    · simp only [hk, ↓reduceIte]
      rw [Finset.sum_eq_single k]
      · simp only [single_apply, ↓reduceIte]
      · intro j _ hne; simp only [single_apply, hne, ↓reduceIte]
      · intro hmem; exact (hmem (Finset.mem_range.mpr hk)).elim
    · simp only [hk, ↓reduceIte]
      refine Finset.sum_eq_zero fun j hj ↦ ?_
      have hne : j ≠ k := by have := Finset.mem_range.mp hj; omega
      simp only [single_apply, hne, ↓reduceIte]
  have hbuild : ∀ m : ℕ, ∃ h0 : RealDirectSum ≃ₜ RealDirectSum,
      h0 0 = pref m ∧ ∀ z, z ∉ openBox 0 ε → h0 z = z := by
    intro m
    induction m with
    | zero => exact ⟨Homeomorph.refl _, by simp [pref], fun _ _ ↦ rfl⟩
    | succ m ih =>
      obtain ⟨h0, h0zero, h0fix⟩ := ih
      let step := coordShiftHomeo ε r hεpos hrpos hrlt m (a m) (ha_lt m)
      refine ⟨h0.trans step, ?_, ?_⟩
      · change step (h0 0) = pref (m + 1)
        rw [h0zero]
        have h1 : pref m m = 0 := by rw [hpref_apply]; simp only [lt_self_iff_false, ↓reduceIte]
        have h2 : ∀ k, k ≠ m → |pref m k| ≤ r k := fun k _ ↦ by
          rw [hpref_apply]
          split_ifs
          · exact har k
          · rw [abs_zero]; exact (hrpos k).le
        rw [coordShiftHomeo_apply_of_small hεpos hrpos hrlt m (a m) (ha_lt m) h1 h2]
        simp only [Finset.sum_range_succ, pref]
      · intro z hz
        change step (h0 z) = z
        rw [h0fix z hz]
        exact coordShiftHomeo_eq_self_of_notMem hεpos hrpos hrlt m (a m) (ha_lt m) hz
  obtain ⟨h0, h0zero, h0fix⟩ := hbuild N
  have hprefN : pref N = a := by
    ext k
    rw [hpref_apply]
    by_cases hk : k < N
    · simp only [hk, ↓reduceIte]
    · simp only [hk, ↓reduceIte, haN k (by omega)]
  exact ⟨h0, h0zero.trans hprefN, h0fix⟩

/-- `RealDirectSum` is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneousSpace : StronglyLocallyHomogeneousSpace RealDirectSum := by
  refine ⟨fun x₀ W hWo hx₀W ↦ ?_⟩
  let W₀ : Set RealDirectSum := (fun z ↦ z + x₀) ⁻¹' W
  have hW₀o : IsOpen W₀ := hWo.preimage (continuous_id.add continuous_const)
  have h0W₀ : (0 : RealDirectSum) ∈ W₀ := by simpa [W₀] using hx₀W
  obtain ⟨ε, hεpos, hbox⟩ := exists_openBox_subset hW₀o h0W₀
  let U : Set RealDirectSum := (fun z ↦ z - x₀) ⁻¹' openBox 0 ε
  refine ⟨U, (isOpen_openBox 0 ε).preimage (continuous_id.sub continuous_const),
    by simpa only [mem_preimage, sub_self, U] using mem_openBox_self 0 hεpos,
    fun z hz ↦ by simpa only [mem_preimage, sub_add_cancel, W₀] using hbox hz,
    fun a haU b hbU ↦ ?_⟩
  obtain ⟨ha, ha0, hafix⟩ := exists_homeo_zero_to_of_mem_openBox hεpos haU
  obtain ⟨hb, hb0, hbfix⟩ := exists_homeo_zero_to_of_mem_openBox hεpos hbU
  let h0 : RealDirectSum ≃ₜ RealDirectSum := ha.symm.trans hb
  let h : RealDirectSum ≃ₜ RealDirectSum :=
    (Homeomorph.addRight (-x₀)).trans (h0.trans (Homeomorph.addRight x₀))
  refine ⟨h, ?_, ?_⟩
  · change hb (ha.symm (a + -x₀)) + x₀ = b
    dsimp only at ha0 hb0
    have ha_eq : a + -x₀ = a - x₀ := (sub_eq_add_neg a x₀).symm
    rw [ha_eq, ← ha0, ha.symm_apply_apply, hb0]
    abel
  · intro z hzU
    change hb (ha.symm (z + -x₀)) + x₀ = z
    have hnot : z - x₀ ∉ openBox 0 ε := hzU
    have hzx : z + -x₀ = z - x₀ := (sub_eq_add_neg z x₀).symm
    have ha_symm_fix : ha.symm (z - x₀) = z - x₀ := by
      have := hafix (z - x₀) hnot
      exact (ha.symm_apply_eq.mpr this.symm)
    rw [hzx, ha_symm_fix, hbfix (z - x₀) hnot]
    abel

/-! ### CW-complex structure on `RealDirectSum` -/

/-- A 1D cubical cell code in `ℝ`: `inl z` is the vertex `{z}` (`z : ℤ`), `inr z` is the open
interval `(z, z + 1)`. The default code `0` is `inl 0`. -/
private def CellCode : Type := ℤ ⊕ ℤ

private instance : Zero CellCode := ⟨Sum.inl 0⟩

private def CellCode.isOpenCell : CellCode → Bool
  | Sum.inl _ => false
  | Sum.inr _ => true

private def CellCode.baseInt : CellCode → ℤ
  | Sum.inl z => z
  | Sum.inr z => z

/-- Active (1-dimensional) coordinate indices of a cubical cell code `c : ℕ →₀ CellCode`. -/
private noncomputable def activeDims (c : ℕ →₀ CellCode) : Finset ℕ :=
  c.support.filter fun k ↦ (c k).isOpenCell

private lemma mem_activeDims_iff (c : ℕ →₀ CellCode) (k : ℕ) :
    k ∈ activeDims c ↔ (c k).isOpenCell = true := by
  simp only [activeDims, Finset.mem_filter, Finsupp.mem_support_iff, and_iff_right_iff_imp]
  intro h h0
  rw [h0] at h
  exact Bool.false_ne_true h

/-- Cubical `d`-cells of `RealDirectSum`. -/
private def CubicalCell (d : ℕ) : Type :=
  {c : ℕ →₀ CellCode // (activeDims c).card = d}

/-- Characteristic map for a cubical `d`-cell `c`. -/
private def cubicalToPt (d : ℕ) (c : CubicalCell d) (v : Fin d → ℝ) : RealDirectSum :=
  let e : Fin d ≃o activeDims c.val := (activeDims c.val).orderIsoOfFin c.property
  (∑ k ∈ c.val.support, single k ((c.val k).baseInt : ℝ)) +
    ∑ i : Fin d, single (e i).val ((v i + 1) / 2)

private lemma cubicalToPt_apply (d : ℕ) (c : CubicalCell d) (v : Fin d → ℝ) (k : ℕ) :
    cubicalToPt d c v k =
      match c.val k with
      | Sum.inl z => (z : ℝ)
      | Sum.inr z =>
        if h : k ∈ activeDims c.val then
          (z : ℝ) + (v (((activeDims c.val).orderIsoOfFin c.property).symm ⟨k, h⟩) + 1) / 2
        else (z : ℝ) := by
  classical
  let e : Fin d ≃o activeDims c.val := (activeDims c.val).orderIsoOfFin c.property
  dsimp only [cubicalToPt]
  rw [add_apply, finset_sum_apply, finset_sum_apply]
  have hbase : (∑ j ∈ c.val.support, single j ((c.val j).baseInt : ℝ) k) =
      ((c.val k).baseInt : ℝ) := by
    by_cases hk : k ∈ c.val.support
    · rw [Finset.sum_eq_single k]
      · simp only [single_apply, ↓reduceIte]
      · intro j _ hne; simp only [single_apply, hne, ↓reduceIte]
      · intro hm; exact (hm hk).elim
    · have h0 : c.val k = 0 := Finsupp.notMem_support_iff.mp hk
      have hsum0 : (∑ j ∈ c.val.support, single j ((c.val j).baseInt : ℝ) k) = 0 :=
        Finset.sum_eq_zero fun j hj ↦ by
          have hne : j ≠ k := fun h ↦ hk (h ▸ hj)
          simp only [single_apply, hne, ↓reduceIte]
      rw [hsum0, h0]
      change (0 : ℝ) = ((0 : ℤ) : ℝ)
      simp only [Int.cast_zero]
  rw [hbase]
  cases hck : c.val k with
  | inl z =>
    have hnot : k ∉ activeDims c.val := by simp only [mem_activeDims_iff, CellCode.isOpenCell, hck,
        Bool.false_eq_true, not_false_eq_true]
    have hsum0 : (∑ i : Fin d, single (e i).val ((v i + 1) / 2) k) = 0 :=
      Finset.sum_eq_zero fun i _ ↦ by
        have hne : (e i).val ≠ k := fun h ↦ hnot (h ▸ (e i).property)
        simp only [single_apply, hne, ↓reduceIte]
    rw [hsum0, add_zero]; rfl
  | inr z =>
    have hmem : k ∈ activeDims c.val :=
      (mem_activeDims_iff c.val k).mpr (by simp only [CellCode.isOpenCell, hck])
    simp only [hmem, ↓reduceDIte]
    rw [Finset.sum_eq_single (e.symm ⟨k, hmem⟩)]
    · have heq : ((activeDims c.val).orderIsoOfFin c.property (e.symm ⟨k, hmem⟩)).val = k :=
        congrArg Subtype.val (e.apply_symm_apply _)
      simp only [single_apply, heq, ↓reduceIte]
      rfl
    · intro i _ hne
      have hval : ((activeDims c.val).orderIsoOfFin c.property i).val ≠ k := fun h ↦ by
        apply hne
        apply e.injective
        apply Subtype.ext
        have h1 : (e i).val = k := h
        have h2 : (e (e.symm ⟨k, hmem⟩)).val = k := congrArg Subtype.val (e.apply_symm_apply _)
        exact h1.trans h2.symm
      simp only [single_apply, hval, ↓reduceIte]
    · intro hm; exact (hm (Finset.mem_univ _)).elim

/-- Inverse coordinate map for a cubical `d`-cell. -/
private def cubicalInvPt (d : ℕ) (c : CubicalCell d) (x : RealDirectSum) : Fin d → ℝ := fun i ↦
  let k := ((activeDims c.val).orderIsoOfFin c.property i).val
  2 * (x k - ((c.val k).baseInt : ℝ)) - 1

/-- Open cell target for a cubical `d`-cell. -/
private def cubicalOpenTgt (d : ℕ) (c : CubicalCell d) : Set RealDirectSum :=
  {x | ∀ k : ℕ, match c.val k with
    | Sum.inl z => x k = (z : ℝ)
    | Sum.inr z => (z : ℝ) < x k ∧ x k < (z : ℝ) + 1}

/-- Partial equivalence for a cubical `d`-cell. -/
private def cubicalMapCell (d : ℕ) (c : CubicalCell d) :
    PartialEquiv (Fin d → ℝ) RealDirectSum where
  toFun := cubicalToPt d c
  invFun := cubicalInvPt d c
  source := Metric.ball 0 1
  target := cubicalOpenTgt d c
  map_source' := fun v hv k ↦ by
    rw [cubicalToPt_apply]
    cases hck : c.val k with
    | inl z => rfl
    | inr z =>
      have hmem : k ∈ activeDims c.val :=
        (mem_activeDims_iff c.val k).mpr (by simp only [CellCode.isOpenCell, hck])
      simp only [hmem, ↓reduceDIte]
      have hvi : |v (((activeDims c.val).orderIsoOfFin c.property).symm ⟨k, hmem⟩)| < 1 := by
        have := (Metric.mem_ball.mp hv)
        rw [dist_zero_right] at this
        exact lt_of_le_of_lt (norm_le_pi_norm v _) this
      rcases abs_lt.mp hvi with ⟨h1, h2⟩
      exact ⟨by linarith, by linarith⟩
  map_target' := fun x hx ↦ by
    rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro i
    let k := ((activeDims c.val).orderIsoOfFin c.property i).val
    have hkmem : k ∈ activeDims c.val := ((activeDims c.val).orderIsoOfFin c.property i).property
    have hopen : (c.val k).isOpenCell = true := (mem_activeDims_iff c.val k).mp hkmem
    have hxk := hx k
    cases hck : c.val k with
    | inl z => simp only [CellCode.isOpenCell, hck, Bool.false_eq_true] at hopen
    | inr z =>
      rw [hck] at hxk
      dsimp only at hxk
      change |2 * (x k - ((c.val k).baseInt : ℝ)) - 1| < 1
      rw [hck]; dsimp only [CellCode.baseInt]
      exact abs_lt.mpr ⟨by linarith [hxk.1, hxk.2], by linarith [hxk.1, hxk.2]⟩
  left_inv' := fun v _ ↦ by
    ext i
    let e := (activeDims c.val).orderIsoOfFin c.property
    let k := (e i).val
    have hkmem : k ∈ activeDims c.val := (e i).property
    have hopen : (c.val k).isOpenCell = true := (mem_activeDims_iff c.val k).mp hkmem
    change 2 * (cubicalToPt d c v k - ((c.val k).baseInt : ℝ)) - 1 = v i
    rw [cubicalToPt_apply]
    cases hck : c.val k with
    | inl z => simp only [CellCode.isOpenCell, hck, Bool.false_eq_true] at hopen
    | inr z =>
      simp only [hkmem, ↓reduceDIte, CellCode.baseInt]
      have hsym : e.symm ⟨k, hkmem⟩ = i := e.symm_apply_apply i
      rw [hsym]
      ring
  right_inv' := fun x hx ↦ by
    ext k
    rw [cubicalToPt_apply]
    have hxk := hx k
    cases hck : c.val k with
    | inl z => rw [hck] at hxk; exact hxk.symm
    | inr z =>
      have hkmem : k ∈ activeDims c.val :=
        (mem_activeDims_iff c.val k).mpr (by simp only [CellCode.isOpenCell, hck])
      simp only [hkmem, ↓reduceDIte]
      let e := (activeDims c.val).orderIsoOfFin c.property
      have heq : (e (e.symm ⟨k, hkmem⟩)).val = k := congrArg Subtype.val (e.apply_symm_apply _)
      change (z : ℝ) + ((2 * (x (e (e.symm ⟨k, hkmem⟩)).val -
          ((c.val (e (e.symm ⟨k, hkmem⟩)).val).baseInt : ℝ)) - 1) + 1) / 2 = x k
      rw [heq, hck]; dsimp only [CellCode.baseInt]; ring

private lemma cubicalClosed_eq (d : ℕ) (c : CubicalCell d) :
    cubicalMapCell d c '' Metric.closedBall 0 1 =
      {x | ∀ k : ℕ, match c.val k with
        | Sum.inl z => x k = (z : ℝ)
        | Sum.inr z => (z : ℝ) ≤ x k ∧ x k ≤ (z : ℝ) + 1} := by
  ext x
  constructor
  · rintro ⟨v, hv, rfl⟩ k
    change match c.val k with
      | Sum.inl z => cubicalToPt d c v k = (z : ℝ)
      | Sum.inr z => (z : ℝ) ≤ cubicalToPt d c v k ∧ cubicalToPt d c v k ≤ (z : ℝ) + 1
    rw [cubicalToPt_apply]
    cases hck : c.val k with
    | inl z => rfl
    | inr z =>
      have hmem : k ∈ activeDims c.val :=
        (mem_activeDims_iff c.val k).mpr (by simp only [CellCode.isOpenCell, hck])
      simp only [hmem, ↓reduceDIte]
      have hvi : |v (((activeDims c.val).orderIsoOfFin c.property).symm ⟨k, hmem⟩)| ≤ 1 := by
        have := Metric.mem_closedBall.mp hv
        rw [dist_zero_right] at this
        exact le_trans (norm_le_pi_norm v _) this
      rcases abs_le.mp hvi with ⟨h1, h2⟩
      exact ⟨by linarith, by linarith⟩
  · intro hx
    refine ⟨cubicalInvPt d c x, ?_, ?_⟩
    · rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
      intro i
      let k := ((activeDims c.val).orderIsoOfFin c.property i).val
      have hkmem : k ∈ activeDims c.val := ((activeDims c.val).orderIsoOfFin c.property i).property
      have hopen : (c.val k).isOpenCell = true := (mem_activeDims_iff c.val k).mp hkmem
      have hxk := hx k
      cases hck : c.val k with
      | inl z => simp only [CellCode.isOpenCell, hck, Bool.false_eq_true] at hopen
      | inr z =>
        rw [hck] at hxk
        dsimp only at hxk
        change |2 * (x k - ((c.val k).baseInt : ℝ)) - 1| ≤ 1
        rw [hck]; dsimp only [CellCode.baseInt]
        exact abs_le.mpr ⟨by linarith [hxk.1, hxk.2], by linarith [hxk.1, hxk.2]⟩
    · ext k
      change cubicalToPt d c (cubicalInvPt d c x) k = x k
      rw [cubicalToPt_apply]
      have hxk := hx k
      cases hck : c.val k with
      | inl z => rw [hck] at hxk; exact hxk.symm
      | inr z =>
        have hkmem : k ∈ activeDims c.val :=
          (mem_activeDims_iff c.val k).mpr (by simp only [CellCode.isOpenCell, hck])
        simp only [hkmem, ↓reduceDIte]
        let e := (activeDims c.val).orderIsoOfFin c.property
        have heq : (e (e.symm ⟨k, hkmem⟩)).val = k := congrArg Subtype.val (e.apply_symm_apply _)
        change (z : ℝ) + ((2 * (x (e (e.symm ⟨k, hkmem⟩)).val -
            ((c.val (e (e.symm ⟨k, hkmem⟩)).val).baseInt : ℝ)) - 1) + 1) / 2 = x k
        rw [heq, hck]; dsimp only [CellCode.baseInt]; ring

open Classical in
private def cubicalCodeOf (x : RealDirectSum) : ℕ →₀ CellCode :=
  Finsupp.onFinset (supp x)
    (fun k ↦ if h : ∃ z : ℤ, x k = z then Sum.inl h.choose else Sum.inr ⌊x k⌋)
    (fun k hk ↦ by
      by_contra hnot
      have hx0 : x k = 0 := not_not.mp (mt mem_supp_iff.mpr hnot)
      have hex : ∃ z : ℤ, x k = z := ⟨0, by simp only [hx0, Int.cast_zero]⟩
      have hch : hex.choose = 0 := by exact_mod_cast hex.choose_spec.symm.trans hx0
      apply hk
      simp only [hex, ↓reduceDIte, hch]
      rfl)

private lemma cubicalCodeOf_mem (x : RealDirectSum) :
    x ∈ cubicalOpenTgt (activeDims (cubicalCodeOf x)).card ⟨cubicalCodeOf x, rfl⟩ := by
  classical
  intro k
  change match (if h : ∃ z : ℤ, x k = z then Sum.inl h.choose else Sum.inr ⌊x k⌋) with
    | Sum.inl z => x k = (z : ℝ)
    | Sum.inr z => (z : ℝ) < x k ∧ x k < (z : ℝ) + 1
  by_cases h : ∃ z : ℤ, x k = z
  · simp only [h, ↓reduceDIte]; exact h.choose_spec
  · simp only [h, ↓reduceDIte]
    have hne : (⌊x k⌋ : ℝ) ≠ x k := fun heq ↦ h ⟨⌊x k⌋, heq.symm⟩
    exact ⟨lt_of_le_of_ne (Int.floor_le (x k)) hne, Int.lt_floor_add_one (x k)⟩

private lemma continuous_cubicalToPt (d : ℕ) (c : CubicalCell d) :
    Continuous (cubicalToPt d c) := by
  let N : ℕ := c.val.support.sup id + 1
  have hfact : cubicalToPt d c = embedN N ∘ fun v (j : Fin N) ↦ cubicalToPt d c v j.val := by
    funext v
    ext k
    change cubicalToPt d c v k = embedN N (fun j : Fin N ↦ cubicalToPt d c v j.val) k
    rw [embedN_apply]
    by_cases hk : k < N
    · simp only [hk, ↓reduceDIte]
    · simp only [hk, ↓reduceDIte]
      have hnot : k ∉ c.val.support := fun hm ↦ by
        have hle : k ≤ c.val.support.sup id := Finset.le_sup (f := id) hm
        omega
      have h0 : c.val k = Sum.inl 0 := Finsupp.notMem_support_iff.mp hnot
      rw [cubicalToPt_apply, h0]; simp only [Int.cast_zero]
  rw [hfact]
  refine (continuous_embedN N).comp (continuous_pi fun j ↦ ?_)
  have hc : (fun v : Fin d → ℝ ↦ cubicalToPt d c v j.val) =
      match c.val j.val with
      | Sum.inl z => fun _ ↦ (z : ℝ)
      | Sum.inr z =>
        if h : j.val ∈ activeDims c.val then
          fun v ↦ (z : ℝ) + (v (((activeDims c.val).orderIsoOfFin c.property).symm
            ⟨j.val, h⟩) + 1) / 2
        else fun _ ↦ (z : ℝ) := by
    funext v; rw [cubicalToPt_apply]; cases c.val j.val with
    | inl z => rfl
    | inr z => by_cases h : j.val ∈ activeDims c.val <;> simp [h]
  rw [hc]
  cases hcj : c.val j.val with
  | inl z => exact continuous_const
  | inr z =>
    split_ifs
    · fun_prop
    · exact continuous_const

private lemma cubical_mapsTo (d : ℕ) (c : CubicalCell d) :
    ∃ J : ∀ m, Finset (CubicalCell m), MapsTo (cubicalMapCell d c) (Metric.sphere 0 1)
      (⋃ (m < d) (j ∈ J m), cubicalMapCell m j '' Metric.closedBall 0 1) := by
  classical
  let faceCode (f : activeDims c.val → Fin 3) : ℕ →₀ CellCode :=
    Finsupp.onFinset c.val.support
      (fun k ↦ if hk : k ∈ activeDims c.val then
          let z := (c.val k).baseInt
          if f ⟨k, hk⟩ = 0 then Sum.inr z
          else if f ⟨k, hk⟩ = 1 then Sum.inl z
          else Sum.inl (z + 1)
        else c.val k)
      (fun k hk ↦ by
        by_contra hnot
        have h0 : c.val k = 0 := Finsupp.notMem_support_iff.mp hnot
        have hnotA : k ∉ activeDims c.val := fun ha ↦ hnot (Finset.mem_filter.mp ha).1
        exact hk (by simp only [hnotA, ↓reduceDIte, h0]))
  let J (m : ℕ) : Finset (CubicalCell m) :=
    Finset.univ.biUnion fun f : activeDims c.val → Fin 3 ↦
      if hm : (activeDims (faceCode f)).card = m then {⟨faceCode f, hm⟩} else ∅
  refine ⟨J, fun v hv ↦ ?_⟩
  let e := (activeDims c.val).orderIsoOfFin c.property
  let f : activeDims c.val → Fin 3 := fun k ↦
    if v (e.symm k) = -1 then ⟨1, by omega⟩
    else if v (e.symm k) = 1 then ⟨2, by omega⟩
    else ⟨0, by omega⟩
  have hsub : activeDims (faceCode f) ⊆ activeDims c.val := fun k hk ↦ by
    rw [mem_activeDims_iff] at hk
    by_contra hnot
    have h1 : faceCode f k = c.val k := by
      change (if hk' : k ∈ activeDims c.val then _ else c.val k) = c.val k
      simp only [hnot, ↓reduceDIte]
    rw [h1] at hk
    exact hnot ((mem_activeDims_iff c.val k).mpr hk)
  have hnorm : ‖v‖ = 1 := by simpa only [mem_sphere_iff_norm, sub_zero] using hv
  have hne_d : d ≠ 0 := by
    intro hd; subst hd
    have : ‖v‖ = 0 := by simp only [Pi.norm_def, Finset.univ_eq_empty,
        Finset.sup_eq_bot_of_isEmpty, bot_eq_zero', NNReal.coe_zero]
    linarith
  have hex_i : ∃ i₀ : Fin d, |v i₀| = 1 := by
    have hpos : (Finset.univ : Finset (Fin d)).Nonempty :=
      ⟨⟨0, Nat.pos_of_ne_zero hne_d⟩, Finset.mem_univ _⟩
    obtain ⟨i₀, _, hi₀⟩ := Finset.exists_mem_eq_sup' hpos fun i : Fin d ↦ ‖v i‖₊
    refine ⟨i₀, ?_⟩
    have hsup : ‖v‖ = ‖v i₀‖ := by
      have h1 : Finset.univ.sup (fun i : Fin d ↦ ‖v i‖₊) =
          Finset.univ.sup' hpos (fun i : Fin d ↦ ‖v i‖₊) := (Finset.sup'_eq_sup hpos _).symm
      rw [Pi.norm_def, h1, hi₀]
      rfl
    rw [← Real.norm_eq_abs, ← hsup, hnorm]
  obtain ⟨i₀, hi₀⟩ := hex_i
  have hnot_mem : (e i₀).val ∉ activeDims (faceCode f) := by
    rw [mem_activeDims_iff]
    have hfk : f ⟨(e i₀).val, (e i₀).property⟩ =
        if v i₀ = -1 then ⟨1, by omega⟩ else ⟨2, by omega⟩ := by
      dsimp only [f]
      have hsym : e.symm ⟨(e i₀).val, (e i₀).property⟩ = i₀ := e.symm_apply_apply i₀
      rw [hsym]
      rcases abs_eq zero_le_one |>.mp hi₀ with h1 | h1
      · simp only [h1, Fin.mk_one, Fin.isValue, ↓reduceIte, Fin.reduceFinMk]
      · simp only [h1, ↓reduceIte, Fin.mk_one, Fin.isValue]
    have hval : faceCode f (e i₀).val =
        if v i₀ = -1 then Sum.inl (c.val (e i₀).val).baseInt
        else Sum.inl ((c.val (e i₀).val).baseInt + 1) := by
      change (if hk : (e i₀).val ∈ activeDims c.val then _ else _) = _
      rw [dite_eq_left (e i₀).property, hfk]
      by_cases hneg : v i₀ = -1
      · simp only [hneg, ↓reduceIte]; rfl
      · simp only [hneg, ↓reduceIte]; rfl
    rw [hval]
    split_ifs <;> simp [CellCode.isOpenCell]
  have hm_lt : (activeDims (faceCode f)).card < d := by
    rw [← c.property]
    exact Finset.card_lt_card
      (Finset.ssubset_iff_of_subset hsub |>.mpr ⟨(e i₀).val, (e i₀).property, hnot_mem⟩)
  let m := (activeDims (faceCode f)).card
  let c' : CubicalCell m := ⟨faceCode f, rfl⟩
  have hc'mem : c' ∈ J m := by
    refine Finset.mem_biUnion.mpr ⟨f, Finset.mem_univ f, ?_⟩
    simp only [m, ↓reduceDIte]
    exact Finset.mem_singleton.mpr rfl
  refine Set.mem_iUnion₂.mpr ⟨m, hm_lt, Set.mem_iUnion₂.mpr ⟨c', hc'mem, ?_⟩⟩
  change cubicalToPt d c v ∈ cubicalMapCell m c' '' Metric.closedBall 0 1
  rw [cubicalClosed_eq m c']
  intro k
  rw [cubicalToPt_apply]
  by_cases hk : k ∈ activeDims c.val
  · have hopen : (c.val k).isOpenCell = true := (mem_activeDims_iff c.val k).mp hk
    cases hck : c.val k with
    | inl z => simp only [CellCode.isOpenCell, hck, Bool.false_eq_true] at hopen
    | inr z =>
      have hvi : |v (e.symm ⟨k, hk⟩)| ≤ 1 := by
        have := norm_le_pi_norm v (e.symm ⟨k, hk⟩)
        rw [hnorm] at this; exact this
      rcases abs_le.mp hvi with ⟨h1, h2⟩
      dsimp only [e] at h1 h2
      by_cases hneg : v (((activeDims c.val).orderIsoOfFin c.property).symm ⟨k, hk⟩) = -1
      · have hfc : faceCode f k = Sum.inl z := by
          change (if hk' : k ∈ activeDims c.val then _ else _) = _
          rw [dite_eq_left hk]
          have hfk : f ⟨k, hk⟩ = ⟨1, by omega⟩ := by
            dsimp only [f, e]; simp only [hneg, ↓reduceIte, Fin.mk_one, Fin.isValue]
          rw [hfk, hck]; rfl
        rw [hfc]
        dsimp only
        simp only [hk, ↓reduceDIte, hneg]
        ring
      · by_cases hpos : v (((activeDims c.val).orderIsoOfFin c.property).symm ⟨k, hk⟩) = 1
        · have hfc : faceCode f k = Sum.inl (z + 1) := by
            change (if hk' : k ∈ activeDims c.val then _ else _) = _
            rw [dite_eq_left hk]
            have hfk : f ⟨k, hk⟩ = ⟨2, by omega⟩ := by
              dsimp only [f, e]; simp [hpos]; norm_num
            rw [hfk, hck]; rfl
          rw [hfc]
          dsimp only
          simp only [hk, ↓reduceDIte, hpos, Int.cast_add, Int.cast_one]
          ring
        · have hfc : faceCode f k = Sum.inr z := by
            change (if hk' : k ∈ activeDims c.val then _ else _) = _
            rw [dite_eq_left hk]
            have hfk : f ⟨k, hk⟩ = ⟨0, by omega⟩ := by
              dsimp only [f, e]; simp only [hneg, ↓reduceIte, hpos, Fin.zero_eta, Fin.isValue]
            rw [hfk, hck]; rfl
          rw [hfc]
          dsimp only
          simp only [hk, ↓reduceDIte]
          exact ⟨by linarith, by linarith⟩
  · have hfc : faceCode f k = c.val k := by
      change (if hk' : k ∈ activeDims c.val then _ else c.val k) = c.val k
      simp only [hk, ↓reduceDIte]
    rw [hfc]
    cases hck : c.val k with
    | inl z => rfl
    | inr z =>
      exact (hk ((mem_activeDims_iff c.val k).mpr (by simp only [CellCode.isOpenCell, hck]))).elim

private lemma cubical_closed (A : Set RealDirectSum)
    (hA : ∀ n (j : CubicalCell n), IsClosed (A ∩ cubicalMapCell n j '' Metric.closedBall 0 1)) :
    IsClosed A := by
  classical
  rw [isClosed_iff]
  intro n
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro v₀ hv₀
  let a : Fin n → ℤ := fun i ↦ ⌊v₀ i⌋ - 1
  let b : Fin n → ℤ := fun i ↦ ⌊v₀ i⌋ + 2
  let box : Set (Fin n → ℝ) := Set.univ.pi fun i ↦ Icc (a i : ℝ) (b i : ℝ)
  let openB : Set (Fin n → ℝ) := Set.univ.pi fun i ↦ Ioo (a i : ℝ) (b i : ℝ)
  have hv₀_open : v₀ ∈ openB := fun i _ ↦ by
    simp only [a, b, mem_Ioo, Int.cast_sub, Int.cast_add, Int.cast_one, Int.cast_ofNat]
    exact ⟨by linarith [Int.floor_le (v₀ i)], by linarith [Int.lt_floor_add_one (v₀ i)]⟩
  have hopenB_o : IsOpen openB := isOpen_set_pi Set.finite_univ fun _ _ ↦ isOpen_Ioo
  have hopenB_sub : openB ⊆ box := fun v hv i _ ↦ Ioo_subset_Icc_self (hv i trivial)
  let S : Finset (Fin n → ℤ) := Fintype.piFinset fun i ↦ Finset.Ico (a i) (b i)
  let cubeCode (z : Fin n → ℤ) : ℕ →₀ CellCode :=
    Finsupp.onFinset (Finset.range n)
      (fun k ↦ if hk : k < n then Sum.inr (z ⟨k, hk⟩) else Sum.inl 0)
      (fun k hk ↦ Finset.mem_range.mpr (by
        by_contra hge
        exact hk (by simp only [hge, ↓reduceDIte]; rfl)))
  have hcube_active : ∀ z : Fin n → ℤ, (activeDims (cubeCode z)).card = n := fun z ↦ by
    have heq : activeDims (cubeCode z) = Finset.range n := by
      ext k
      rw [mem_activeDims_iff, Finset.mem_range]
      change (if hk : k < n then Sum.inr (z ⟨k, hk⟩) else Sum.inl 0 : CellCode).isOpenCell =
          true ↔ k < n
      by_cases hk : k < n <;> simp [hk, CellCode.isOpenCell]
    rw [heq, Finset.card_range]
  let cOf (z : Fin n → ℤ) : CubicalCell n := ⟨cubeCode z, hcube_active z⟩
  have hbox_cover : embedN n '' box ⊆
      ⋃ z ∈ (S : Set (Fin n → ℤ)), cubicalMapCell n (cOf z) '' Metric.closedBall 0 1 := by
    rintro _ ⟨v, hv, rfl⟩
    let z : Fin n → ℤ := fun i ↦ if v i = (b i : ℝ) then b i - 1 else ⌊v i⌋
    have hzS : z ∈ S := by
      rw [Fintype.mem_piFinset]
      intro i
      rw [Finset.mem_Ico]
      have hvi := hv i trivial
      simp only [z]
      by_cases htop : v i = (b i : ℝ)
      · simp only [htop, ↓reduceIte, a, b]; omega
      · simp only [htop, ↓reduceIte]
        refine ⟨Int.le_floor.mpr hvi.1, ?_⟩
        have hlt : v i < (b i : ℝ) := lt_of_le_of_ne hvi.2 htop
        have hle : (⌊v i⌋ : ℝ) < (b i : ℝ) := lt_of_le_of_lt (Int.floor_le _) hlt
        exact_mod_cast hle
    refine Set.mem_iUnion₂.mpr ⟨z, hzS, ?_⟩
    rw [cubicalClosed_eq n (cOf z)]
    intro k
    change match (if hk : k < n then Sum.inr (z ⟨k, hk⟩) else Sum.inl 0 : CellCode) with
      | Sum.inl w => embedN n v k = (w : ℝ)
      | Sum.inr w => (w : ℝ) ≤ embedN n v k ∧ embedN n v k ≤ (w : ℝ) + 1
    rw [embedN_apply]
    by_cases hk : k < n
    · simp only [hk, ↓reduceDIte]
      set i : Fin n := ⟨k, hk⟩
      have hvi := hv i trivial
      simp only [z]
      by_cases htop : v i = (b i : ℝ)
      · simp only [htop, ↓reduceIte, Int.cast_sub, Int.cast_one]
        exact ⟨by linarith, by linarith⟩
      · simp only [htop, ↓reduceIte]
        exact ⟨Int.floor_le (v i), (Int.lt_floor_add_one (v i)).le⟩
    · simp only [hk, ↓reduceDIte, Int.cast_zero]
  have hAbox_closed : IsClosed ((embedN n ⁻¹' A) ∩ box) := by
    have heq : (embedN n ⁻¹' A) ∩ box =
        ⋃ z ∈ S, (embedN n ⁻¹' (A ∩ cubicalMapCell n (cOf z) '' Metric.closedBall 0 1)) ∩ box := by
      ext v
      simp only [mem_inter_iff, mem_preimage, mem_iUnion]
      constructor
      · rintro ⟨hvA, hvbox⟩
        have hmem := hbox_cover ⟨v, hvbox, rfl⟩
        simp only [mem_iUnion, exists_prop] at hmem
        obtain ⟨z, hzS, hvcell⟩ := hmem
        exact ⟨z, hzS, ⟨hvA, hvcell⟩, hvbox⟩
      · rintro ⟨z, _, ⟨hvA, _⟩, hvbox⟩
        exact ⟨hvA, hvbox⟩
    rw [heq]
    refine S.finite_toSet.isClosed_biUnion fun z _ ↦ ?_
    have hcell_closed : IsClosed (A ∩ cubicalMapCell n (cOf z) '' Metric.closedBall 0 1) :=
      hA n (cOf z)
    have hbox_closed : IsClosed box := isClosed_set_pi fun _ _ ↦ isClosed_Icc
    exact (hcell_closed.preimage (continuous_embedN n)).inter hbox_closed
  refine Filter.mem_of_superset ((hopenB_o.inter hAbox_closed.isOpen_compl).mem_nhds
    ⟨hv₀_open, fun hmem ↦ hv₀ hmem.1⟩) ?_
  intro v ⟨hvopen, hvnot⟩ hvA
  exact hvnot ⟨hvA, hopenB_sub hvopen⟩

/-- `RealDirectSum` is a CW-complex via the cubical decomposition into open unit cubes. -/
theorem cwComplexSpace : CWComplexSpace RealDirectSum := by
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk
    (cell := CubicalCell)
    (map := cubicalMapCell)
    (source_eq := fun _ _ ↦ rfl)
    (continuousOn := fun d c ↦ (continuous_cubicalToPt d c).continuousOn)
    (continuousOn_symm := fun d c ↦ by
      refine (continuous_pi fun i ↦ ?_).continuousOn
      exact (continuous_const.mul ((continuous_eval _).sub continuous_const)).sub continuous_const)
    (pairwiseDisjoint' := by
      rintro ⟨d₁, c₁⟩ _ ⟨d₂, c₂⟩ _ hne
      dsimp only [Function.onFun]
      rw [Set.disjoint_left]
      rintro x ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hx₂⟩
      have hx1 : cubicalToPt d₁ c₁ v₁ ∈ cubicalOpenTgt d₁ c₁ :=
        (cubicalMapCell d₁ c₁).map_source hv₁
      have hx2 : cubicalToPt d₁ c₁ v₁ ∈ cubicalOpenTgt d₂ c₂ := by
        have hEq : cubicalToPt d₂ c₂ v₂ = cubicalToPt d₁ c₁ v₁ := hx₂
        rw [← hEq]; exact (cubicalMapCell d₂ c₂).map_source hv₂
      have hc_eq : c₁.val = c₂.val := by
        ext k
        have h1 := hx1 k
        have h2 := hx2 k
        cases hc1 : c₁.val k <;> cases hc2 : c₂.val k <;> rw [hc1] at h1 <;> rw [hc2] at h2
        · rename_i z₁ z₂
          have : (z₁ : ℝ) = (z₂ : ℝ) := h1.symm.trans h2
          exact congrArg Sum.inl (Int.cast_injective this)
        · rename_i z₁ z₂
          rw [h1] at h2
          have hlt1 : z₂ < z₁ := by exact_mod_cast h2.1
          have hlt2 : z₁ < z₂ + 1 := by exact_mod_cast h2.2
          omega
        · rename_i z₁ z₂
          rw [h2] at h1
          have hlt1 : z₁ < z₂ := by exact_mod_cast h1.1
          have hlt2 : z₂ < z₁ + 1 := by exact_mod_cast h1.2
          omega
        · rename_i z₁ z₂
          have hlt1 : z₁ < z₂ + 1 := by exact_mod_cast lt_trans h1.1 h2.2
          have hlt2 : z₂ < z₁ + 1 := by exact_mod_cast lt_trans h2.1 h1.2
          exact congrArg Sum.inr (by omega)
      apply hne
      have hd : d₁ = d₂ := by rw [← c₁.property, ← c₂.property, hc_eq]
      subst hd
      have : c₁ = c₂ := Subtype.ext hc_eq
      subst this; rfl)
    (mapsTo' := cubical_mapsTo)
    (closed' := fun A _ hA ↦ cubical_closed A hA)
    (union' := by
      ext x
      simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
      let c : CubicalCell (activeDims (cubicalCodeOf x)).card := ⟨cubicalCodeOf x, rfl⟩
      refine ⟨(activeDims (cubicalCodeOf x)).card, c, cubicalInvPt _ c x, ?_, ?_⟩
      · exact Metric.ball_subset_closedBall ((cubicalMapCell _ c).map_target (cubicalCodeOf_mem x))
      · exact (cubicalMapCell _ c).right_inv (cubicalCodeOf_mem x))⟩⟩

/-! ### Failure of compact-open homeomorphism group, local compactness, and finite dimension -/

/-- Every compact subset of `RealDirectSum` is contained in `range (embedN N)` for some `N`. -/
theorem isCompact_subset_range_embedN {K : Set RealDirectSum} (hK : IsCompact K) :
    ∃ N : ℕ, K ⊆ range (embedN N) := by
  classical
  by_contra hnot
  push Not at hnot
  -- Construct a sequence `x : ℕ → RealDirectSum` in `K` with strictly increasing max-support.
  have hstep : ∀ m : ℕ, ∃ x ∈ K, ∃ k : ℕ, m ≤ k ∧ x k ≠ 0 := fun m ↦ by
    obtain ⟨x, hxK, hxnot⟩ := Set.not_subset.mp (hnot m)
    refine ⟨x, hxK, ?_⟩
    by_contra hall
    push Not at hall
    apply hxnot
    refine ⟨fun i ↦ x i.val, ?_⟩
    ext k
    rw [embedN_apply]
    by_cases hk : k < m
    · simp only [hk, ↓reduceDIte]
    · simp only [hk, ↓reduceDIte]; exact (hall k (by omega)).symm
  -- Build `(x_j, B_j)` via `Nat.rec` so `x_j ∈ K` has a nonzero coordinate `≥ B_j`, and
  -- `B_{j+1} = max(B_j, sup(support x_j)) + 1`.
  let build0 : RealDirectSum × ℕ :=
    ((hstep 0).choose, ((hstep 0).choose : ℕ →₀ ℝ).support.sup id + 1)
  let buildStep : ℕ → RealDirectSum × ℕ → RealDirectSum × ℕ := fun _ prev ↦
    let hj := hstep prev.2
    (hj.choose, max prev.2 ((hj.choose : ℕ →₀ ℝ).support.sup id + 1))
  let build : ℕ → RealDirectSum × ℕ := Nat.rec build0 buildStep
  let x (j : ℕ) : RealDirectSum := (build j).1
  let B (j : ℕ) : ℕ := (build j).2
  have hxK : ∀ j, x j ∈ K := fun j ↦ by
    cases j with
    | zero => exact (hstep 0).choose_spec.1
    | succ j => exact (hstep (build j).2).choose_spec.1
  have hB_ge_sup : ∀ j, ∀ k, B j ≤ k → x j k = 0 := fun j k hk ↦ by
    cases j with
    | zero =>
      by_contra hne
      have hle : k ≤ ((hstep 0).choose : ℕ →₀ ℝ).support.sup id :=
        Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hne)
      change ((hstep 0).choose : ℕ →₀ ℝ).support.sup id + 1 ≤ k at hk
      omega
    | succ j =>
      by_contra hne
      have hle : k ≤ ((hstep (build j).2).choose : ℕ →₀ ℝ).support.sup id :=
        Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hne)
      have hle2 : ((hstep (build j).2).choose : ℕ →₀ ℝ).support.sup id + 1 ≤ B (j + 1) :=
        le_max_right _ _
      omega
  have hB_strict : ∀ j, ∃ k, B j ≤ k ∧ x (j + 1) k ≠ 0 := fun j ↦
    (hstep (build j).2).choose_spec.2
  have hB_lt : ∀ j, B j < B (j + 1) := fun j ↦ by
    obtain ⟨k, hkB, hxk⟩ := hB_strict j
    by_contra hge
    have : x (j + 1) k = 0 := hB_ge_sup (j + 1) k (by omega)
    exact hxk this
  have hB_ge : ∀ j, j ≤ B j := by
    intro j
    induction j with
    | zero => exact Nat.zero_le _
    | succ j ih => have := hB_lt j; omega
  have hx_inj : Injective x := by
    intro i j hij
    by_contra hne
    wlog hlt : i < j generalizing i j
    · exact this hij.symm (Ne.symm hne) (by omega)
    have hBmono : B i ≤ B (j - 1) := by
      have : ∀ a b, a ≤ b → B a ≤ B b := fun a b hab ↦ by
        induction hab with
        | refl => exact le_rfl
        | @step m _ ih => exact ih.trans (hB_lt m).le
      exact this i (j - 1) (by omega)
    have hjsucc : j = (j - 1) + 1 := by omega
    obtain ⟨k, hkB, hxk⟩ := hB_strict (j - 1)
    rw [← hjsucc, ← hij] at hxk
    exact hxk (hB_ge_sup i k (hBmono.trans hkB))
  -- Every subset of `range x` is closed in `RealDirectSum` because it meets `range (embedN n)` in
  -- a finite set.
  have hclosed_sub : ∀ S : Set RealDirectSum, S ⊆ range x → IsClosed S := fun S hS ↦ by
    rw [isClosed_iff]
    intro n
    have hfin : (embedN n ⁻¹' S).Finite := by
      refine Set.Finite.subset ((Finset.range (n + 1)).finite_toSet.image
        (fun j ↦ fun i : Fin n ↦ x j i.val)) ?_
      intro v hv
      obtain ⟨j, hj⟩ := hS hv
      have hjn : j < n + 1 := by
        by_contra hge
        have hj1 : n ≤ B (j - 1) := le_trans (by omega) (hB_ge (j - 1))
        obtain ⟨k, hkB, hxk⟩ := hB_strict (j - 1)
        have hjsucc : j = (j - 1) + 1 := by omega
        rw [← hjsucc, hj, embedN_apply] at hxk
        have hnot : ¬(k < n) := by omega
        simp only [hnot, ↓reduceDIte, ne_eq, not_true_eq_false] at hxk
      refine ⟨j, Finset.mem_range.mpr hjn, ?_⟩
      ext i
      have := congrArg (fun z : RealDirectSum ↦ z i.val) hj
      simpa only [embedN_apply, i.isLt, ↓reduceDIte, Fin.eta] using this
    exact hfin.isClosed
  -- `range x` is an infinite closed discrete subset of the compact set `K`, contradiction.
  have hK_range : IsCompact (range x) :=
    hK.of_isClosed_subset (hclosed_sub (range x) subset_rfl) (range_subset_iff.mpr hxK)
  have hcov : range x ⊆ ⋃ j : ℕ, (range x \ {x j})ᶜ := fun y hy ↦ by
    obtain ⟨j, rfl⟩ := hy
    exact mem_iUnion.mpr ⟨j, fun h ↦ h.2 rfl⟩
  obtain ⟨F, hF⟩ := hK_range.elim_finite_subcover (fun j ↦ (range x \ {x j})ᶜ)
    (fun j ↦ (hclosed_sub _ sdiff_subset).isOpen_compl) hcov
  let j₀ : ℕ := F.sup id + 1
  have hmem := hF (mem_range_self j₀)
  simp only [mem_iUnion] at hmem
  obtain ⟨j, hjF, hnot⟩ := hmem
  have heq : x j₀ = x j := by
    by_contra hne
    exact hnot ⟨mem_range_self j₀, hne⟩
  have hj_eq : j₀ = j := hx_inj heq
  have hle : j ≤ F.sup id := Finset.le_sup (f := id) hjF
  omega

/-- Tube lemma helper: if `K ⊆ U` is compact in open `U`, then `K + single N t ⊆ U` for small
`|t|`. -/
private lemma exists_shift_radius {K U : Set RealDirectSum} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) (N : ℕ) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ t : ℝ, |t| < δ → ∀ x ∈ K, x + single N t ∈ U := by
  let φ : ℝ × RealDirectSum → RealDirectSum := fun p ↦ p.2 + single N p.1
  have hφ : Continuous φ := continuous_snd.add ((continuous_single N).comp continuous_fst)
  have hopen : IsOpen (φ ⁻¹' U) := hU.preimage hφ
  have htube : ∀ x : K, ∃ (ε : ℝ) (W : Set RealDirectSum),
      0 < ε ∧ IsOpen W ∧ x.val ∈ W ∧ Metric.ball (0 : ℝ) ε ×ˢ W ⊆ φ ⁻¹' U := fun x ↦ by
    have hmem : ((0 : ℝ), x.val) ∈ φ ⁻¹' U := by simpa [φ] using hKU x.property
    rw [isOpen_prod_iff] at hopen
    obtain ⟨U₁, W, hU₁o, hWo, h0U₁, hxW, hprod⟩ := hopen 0 x.val hmem
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hU₁o 0 h0U₁
    exact ⟨ε, W, hεpos, hWo, hxW, (Set.prod_mono_left hball).trans hprod⟩
  choose εf Wf hεpos hWo hxW hsub using htube
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover Wf hWo fun x hx ↦
    mem_iUnion.mpr ⟨⟨x, hx⟩, hxW ⟨x, hx⟩⟩
  classical
  by_cases hFne : F.Nonempty
  · let δ := F.inf' hFne εf
    have hδpos : 0 < δ := (Finset.lt_inf'_iff hFne).mpr fun y _ ↦ hεpos y
    refine ⟨δ, hδpos, fun t ht x hx ↦ ?_⟩
    have hmem := hF hx
    simp only [mem_iUnion] at hmem
    obtain ⟨y, hyF, hxy⟩ := hmem
    have ht_lt : |t| < εf y := lt_of_lt_of_le ht (Finset.inf'_le εf hyF)
    have hball : t ∈ Metric.ball (0 : ℝ) (εf y) := by
      simpa only [mem_ball, dist_zero_right, Real.norm_eq_abs] using ht_lt
    exact hsub y (Set.mk_mem_prod hball hxy)
  · refine ⟨1, zero_lt_one, fun _ _ x hx ↦ ?_⟩
    have hmem := hF hx
    simp only [mem_iUnion] at hmem
    obtain ⟨y, hyF, _⟩ := hmem
    exact (hFne ⟨y, hyF⟩).elim

/-- Linear coordinate shear `x ↦ x + c * (x N) • e_0` (`N ≠ 0`). -/
private def coordShearHomeo (N : ℕ) (hN0 : N ≠ 0) (c : ℝ) : RealDirectSum ≃ₜ RealDirectSum where
  toFun x := x + single 0 (c * x N)
  invFun x := x - single 0 (c * x N)
  left_inv x := by
    dsimp only
    have hN : (x + single 0 (c * x N)) N = x N := by
      simp only [add_apply, single_apply, Ne.symm hN0, ↓reduceIte, add_zero]
    rw [hN, add_sub_cancel_right]
  right_inv x := by
    dsimp only
    have hN : (x - single 0 (c * x N)) N = x N := by
      simp only [sub_apply, single_apply, Ne.symm hN0, ↓reduceIte, sub_zero]
    rw [hN, sub_add_cancel]
  continuous_toFun := continuous_id.add
    ((continuous_single 0).comp (continuous_const.mul (continuous_eval N)))
  continuous_invFun := continuous_id.sub
    ((continuous_single 0).comp (continuous_const.mul (continuous_eval N)))

/-- General compact-open neighbourhood extraction at `(id, id)` for `CompactOpenHomeoGroup`. -/
private lemma exists_compactOpen_finset_of_compactOpenHomeoGroup {X : Type*} [TopologicalSpace X]
    (hco : CompactOpenHomeoGroup X) {x₀ : X} {U₀ : Set X} (hU₀o : IsOpen U₀) (hx₀ : x₀ ∈ U₀) :
    ∃ (S : Set (Set C(X, X))) (_ : S.Finite) (Kf Uf : S → Set X),
      (∀ s, IsCompact (Kf s)) ∧ (∀ s, IsOpen (Uf s)) ∧ (∀ s, Kf s ⊆ Uf s) ∧
      ∀ g f : X ≃ₜ X,
        (∀ s, MapsTo g (Kf s) (Uf s)) → (∀ s, MapsTo f (Kf s) (Uf s)) →
        f (g x₀) ∈ U₀ := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let W : Set (X ≃ₜ X) :=
    Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x₀} U₀}
  have hWo : IsOpen W :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU₀o).preimage continuous_induced_dom
  have hreflW : (Homeomorph.refl X, Homeomorph.refl X) ∈
      (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) ⁻¹' W := by
    simp only [preimage_ofPred_eq, MapsTo, mem_singleton_iff, Homeomorph.coe_toContinuousMap,
        forall_eq, Homeomorph.trans_apply, mem_ofPred_eq, Homeomorph.refl_apply, id_eq, hx₀, W]
  have hcomp_open : IsOpen
      ((fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) ⁻¹' W) := hWo.preimage hco.continuous_comp
  rw [isOpen_prod_iff] at hcomp_open
  obtain ⟨A, B, hAo, hBo, hreflA, hreflB, hAB⟩ := hcomp_open _ _ hreflW
  let A' := A ∩ B
  have hA'o : IsOpen A' := hAo.inter hBo
  have hreflA' : Homeomorph.refl X ∈ A' := ⟨hreflA, hreflB⟩
  rw [isOpen_induced_iff] at hA'o
  obtain ⟨V, hVo, hVA'⟩ := hA'o
  have hreflV : (Homeomorph.refl X).toContinuousMap ∈ V := by
    rw [← hVA'] at hreflA'; exact hreflA'
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set X) (U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  have hKU : ∀ s : S, ∃ K U : Set X,
      IsCompact K ∧ IsOpen U ∧ s.val = {f : C(X, X) | MapsTo f K U} :=
    fun s ↦ by obtain ⟨K, hK, U, hU, hse⟩ := hSsub s.property; exact ⟨K, U, hK, hU, hse.symm⟩
  choose Kf Uf hKf hUf hs_eq using hKU
  refine ⟨S, hSfin, Kf, Uf, hKf, hUf, fun s x hx ↦ ?_, fun g f hg hf ↦ ?_⟩
  · have hid := hreflS s.val s.property
    change (Homeomorph.refl X).toContinuousMap ∈ s.val at hid
    rw [hs_eq s] at hid
    exact hid hx
  · have hgA' : g ∈ A' := by
      rw [← hVA']
      refine hSV fun t ht ↦ ?_
      change g.toContinuousMap ∈ (⟨t, ht⟩ : S).val
      rw [hs_eq ⟨t, ht⟩]
      exact hg ⟨t, ht⟩
    have hfA' : f ∈ A' := by
      rw [← hVA']
      refine hSV fun t ht ↦ ?_
      change f.toContinuousMap ∈ (⟨t, ht⟩ : S).val
      rw [hs_eq ⟨t, ht⟩]
      exact hf ⟨t, ht⟩
    have hfgW : g.trans f ∈ W := hAB (show (g, f) ∈ A ×ˢ B from ⟨hgA'.1, hfA'.2⟩)
    exact hfgW (mem_singleton x₀)

/-- Composition in `Homeo(RealDirectSum)` is discontinuous in the compact-open topology, via
two global coordinate shears. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup RealDirectSum := by
  intro hco
  let U₀ : Set RealDirectSum := {x : RealDirectSum | |x 0| < 1}
  have hU₀o : IsOpen U₀ := isOpen_lt (continuous_abs.comp (continuous_eval 0)) continuous_const
  obtain ⟨S, hSfin, Kf, Uf, hKf, hUf, hKUsub, hcomp⟩ :=
    exists_compactOpen_finset_of_compactOpenHomeoGroup hco (x₀ := 0) hU₀o (by simp [U₀])
  have : Finite S := hSfin.to_subtype
  let K : Set RealDirectSum := ⋃ s : S, Kf s
  have hKcmp : IsCompact K := isCompact_iUnion hKf
  obtain ⟨M, hKM⟩ := isCompact_subset_range_embedN hKcmp
  let N : ℕ := max 1 M
  have hN0 : N ≠ 0 := by omega
  have hKN : ∀ s : S, ∀ x ∈ Kf s, x N = 0 := fun s x hx ↦ by
    obtain ⟨v, rfl⟩ := hKM (mem_iUnion.mpr ⟨s, hx⟩)
    rw [embedN_apply, dite_eq_right (by omega)]
  have hδs : ∀ s : S, ∃ δ : ℝ, 0 < δ ∧
      ∀ t : ℝ, |t| < δ → ∀ x ∈ Kf s, x + single N t ∈ Uf s := fun s ↦
    exists_shift_radius (hKf s) (hUf s) (hKUsub s) N
  choose δf hδpos hδsub using hδs
  have hexδ : ∃ δ : ℝ, 0 < δ ∧ ∀ s : S, |δ| < δf s := by
    classical
    have : Fintype S := Fintype.ofFinite S
    by_cases hne : (Finset.univ : Finset S).Nonempty
    · refine ⟨((Finset.univ : Finset S).inf' hne δf) / 2,
        half_pos ((Finset.lt_inf'_iff hne).mpr fun s _ ↦ hδpos s), fun s ↦ ?_⟩
      have hle : (Finset.univ : Finset S).inf' hne δf ≤ δf s :=
        Finset.inf'_le δf (Finset.mem_univ s)
      have hpos : 0 < (Finset.univ : Finset S).inf' hne δf :=
        (Finset.lt_inf'_iff hne).mpr fun s' _ ↦ hδpos s'
      rw [abs_of_pos (half_pos hpos)]
      linarith
    · exact ⟨1, zero_lt_one, fun s ↦ (hne ⟨s, Finset.mem_univ s⟩).elim⟩
  obtain ⟨δ, hδp, hδlt⟩ := hexδ
  let g : RealDirectSum ≃ₜ RealDirectSum := Homeomorph.addRight (single N δ)
  let f : RealDirectSum ≃ₜ RealDirectSum := coordShearHomeo N hN0 (2 / δ)
  have h0U : |(f (g 0)) 0| < 1 := hcomp g f
    (fun s x hx ↦ hδsub s δ (hδlt s) x hx)
    (fun s x hx ↦ by
      have hxN : x N = 0 := hKN s x hx
      have hfx : f x = x := by
        change x + single 0 ((2 / δ) * x N) = x
        rw [hxN, mul_zero, single_zero, add_zero]
      rw [hfx]
      exact hKUsub s hx)
  have hval : (f (g 0)) 0 = 2 := by
    have hg0 : g 0 = single N δ := by simp only [Homeomorph.coe_addRight, zero_add, g]
    rw [hg0]
    change (single N δ + single 0 ((2 / δ) * single N δ N)) 0 = 2
    simp only [add_apply, single_apply, hN0, ↓reduceIte, zero_add]
    have hδne : δ ≠ 0 := hδp.ne'
    field_simp
  rw [hval] at h0U
  norm_num at h0U

/-- `RealDirectSum` is not locally compact (since every locally compact CW-complex has a
compact-open topological homeomorphism group). -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace RealDirectSum := by
  intro hlc
  have := cwComplexSpace
  exact not_compactOpenHomeoGroup CWComplexes.cw_locallyCompact_compactOpenHomeoGroup

/-- `RealDirectSum` is not finite-dimensional (since every finite-dimensional homogeneous
CW-complex is locally compact). -/
theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace RealDirectSum := by
  intro hfd
  have := cwComplexSpace
  have := homogeneousSpace
  exact not_locallyCompactSpace CWComplexes.cw_finiteDimensional_homogeneous_locallyCompact


/-- A point lies in the image of `embedN n` exactly when its coordinates from `n` on vanish. -/
theorem mem_range_embedN_iff {n : ℕ} {x : RealDirectSum} :
    x ∈ range (embedN n) ↔ ∀ k, n ≤ k → x k = 0 := by
  constructor
  · rintro ⟨v, rfl⟩ k hk
    simp only [embedN_apply, show ¬k < n by omega, ↓reduceDIte]
  · intro hx
    refine ⟨fun i ↦ x i.val, ext fun k ↦ ?_⟩
    rw [embedN_apply]
    split_ifs with h
    · rfl
    · exact (hx k (by omega)).symm

/-- The finite-dimensional subspaces `range (embedN n)` are closed. -/
theorem isClosed_range_embedN (n : ℕ) : IsClosed (range (embedN n)) := by
  have : range (embedN n) = ⋂ k, ⋂ (_ : n ≤ k), (fun x : RealDirectSum ↦ x k) ⁻¹' {0} := by
    ext x
    rw [mem_range_embedN_iff]
    simp only [mem_iInter, mem_preimage, mem_singleton_iff]
  rw [this]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
    isClosed_singleton.preimage (continuous_eval k)

/-- The finite-dimensional subspaces `range (embedN n)` have empty interior. -/
theorem interior_range_embedN (n : ℕ) : interior (range (embedN n)) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
  obtain ⟨v, rfl⟩ := interior_subset hx
  let g : ℝ → RealDirectSum := fun t ↦
    embedN (n + 1) fun i ↦ if h : (i : ℕ) < n then v ⟨i, h⟩ else t
  have hg : Continuous g := by
    refine (continuous_embedN (n + 1)).comp (continuous_pi fun i ↦ ?_)
    by_cases h : (i : ℕ) < n
    · simp only [h, ↓reduceDIte]
      exact continuous_const
    · simp only [h, ↓reduceDIte]
      exact continuous_id
  have hg0 : g 0 = embedN n v := by
    refine ext fun k ↦ ?_
    simp only [g, embedN_apply]
    by_cases hk : k < n
    · simp only [show k < n + 1 by omega, ↓reduceDIte, hk]
    · by_cases hk' : k < n + 1 <;> simp [hk, hk']
  have hnhds : g ⁻¹' interior (range (embedN n)) ∈ 𝓝 (0 : ℝ) :=
    hg.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds (hg0 ▸ hx))
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  have ht : ε / 2 ∈ g ⁻¹' interior (range (embedN n)) :=
    hball (by simpa [abs_of_pos hε] using half_lt_self hε)
  have hmem := mem_range_embedN_iff.1 (interior_subset ht) n le_rfl
  have hε0 : ε = 0 := by simpa [g, embedN_apply] using hmem
  exact hε.ne' hε0

/-- `RealDirectSum` is not a Baire space. -/
theorem not_baireSpace : ¬BaireSpace RealDirectSum := by
  intro _
  have : Nonempty RealDirectSum := nonempty
  have hcover : ⋃ n, range (embedN n) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.2 <| (exists_embedN x).elim fun n hn ↦ ⟨n, hn⟩
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed isClosed_range_embedN hcover
  simp only [interior_range_embedN, Set.not_nonempty_empty] at hn

/-- `RealDirectSum` is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace RealDirectSum := by
  refine ⟨fun S ↦ ?_⟩
  -- For each `n`, a countable dense subset of the trace of `S` on `ℝ^n`.
  have hD : ∀ n, ∃ D : Set (Fin n → ℝ), D.Countable ∧ D ⊆ embedN n ⁻¹' S ∧
      embedN n ⁻¹' S ⊆ closure D := by
    intro n
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (embedN n ⁻¹' S)
    refine ⟨(↑) '' D, hDc.image _, by rintro _ ⟨y, -, rfl⟩; exact y.property, ?_⟩
    exact Subtype.dense_iff.1 hDd
  choose D hDc hDS hDcl using hD
  let T : Set RealDirectSum := ⋃ n, embedN n '' D n
  have hTS : T ⊆ S := iUnion_subset fun n ↦ image_subset_iff.2 (hDS n)
  have hST : S ⊆ closure T := by
    intro x hx
    obtain ⟨n, v, rfl⟩ := exists_embedN x
    have hv : v ∈ closure (D n) := hDcl n hx
    exact closure_mono (subset_iUnion (fun n ↦ embedN n '' D n) n)
      (image_closure_subset_closure_image (continuous_embedN n) (mem_image_of_mem _ hv))
  refine ⟨⟨(↑) ⁻¹' T, ?_, ?_⟩⟩
  · exact (countable_iUnion fun n ↦ (hDc n).image _).preimage Subtype.val_injective
  · rw [Subtype.dense_iff]
    rwa [Subtype.image_preimage_coe, inter_eq_right.2 hTS]

end RealDirectSum

end TopologyByExample
