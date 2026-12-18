/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CompletePartialOrder
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.SparseTwin085
import Mathlib.Tactic.TypeStar

/-!
# A separable family of tests (Lemma 6)

This module formalises Section 5 of Vinicius de Oliveira Rodrigues,
*A Polish biconnected space without a dispersion point under `V = L`*.

Given the analytic set `M₀ ⊆ K` of Proposition 4, we construct a zero-dimensional Polish parameter
space `TestIndex := (ℕ → ℕ) × ℕ` together with jointly continuous embeddings
`h_λ : Cantor → K` and continuous discrete label maps `ℓ_λ : ℕ → ℕ` such that:
1. Each `h_λ` is an embedding with `h_λ[Cantor] ⊆ M₀`, `h_λ ⁻¹' D = B_0`, and
   `h_λ (bPt 0 m) = markedPt (ℓ_λ m)` for all `m`.
2. For every finite `F ⊂ ℕ` and every coloring `c : ℕ → Bool` nonconstant on `Fᶜ`, infinitely many
   distinct parameters `λ ∈ TestIndex` satisfy `(∀ m, ℓ_λ m ∉ F)` and admit no continuous
   `f : ZSpace → Bool` with `∀ m, f (ePt m) = c (ℓ_λ m)`.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter MeasureTheory

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Countable dense homogeneity of `Cantor` -/

/-- Local XOR bump homeomorphism on `Cantor` supported on `cylinder w`, swapping `x` and `y`. -/
private def cantorBump (w : List Bool) (x y : Cantor) (z : Cantor) : Cantor :=
  open Classical in
  if z ∈ cylinder w then fun i ↦ xor (z i) (xor (x i) (y i)) else z

private theorem cantorBump_mem_cylinder {w : List Bool} {x y z : Cantor}
    (hx : x ∈ cylinder w) (hy : y ∈ cylinder w) (hz : z ∈ cylinder w) :
    (fun i ↦ xor (z i) (xor (x i) (y i))) ∈ cylinder w := by
  intro ⟨i, hi⟩
  have h1 : x i = w[i]'hi := hx ⟨i, hi⟩
  have h2 : y i = w[i]'hi := hy ⟨i, hi⟩
  have h3 : z i = w[i]'hi := hz ⟨i, hi⟩
  change xor (z i) (xor (x i) (y i)) = w[i]'hi
  rw [h1, h2, h3]
  cases w[i]'hi <;> rfl

private theorem cantorBump_involutive {w : List Bool} {x y : Cantor}
    (hx : x ∈ cylinder w) (hy : y ∈ cylinder w) (z : Cantor) :
    cantorBump w x y (cantorBump w x y z) = z := by
  classical
  simp only [cantorBump]
  by_cases hz : z ∈ cylinder w
  · have hz' := cantorBump_mem_cylinder hx hy hz
    simp only [hz, hz', ↓reduceIte]
    funext i
    cases z i <;> cases x i <;> cases y i <;> rfl
  · simp only [hz, ↓reduceIte]

private theorem continuous_cantorBump (w : List Bool) (x y : Cantor) :
    Continuous (cantorBump w x y) := by
  classical
  have hcl : IsClopen (cylinder w) := ⟨isClosed_cylinder w, isOpen_cylinder w⟩
  rw [continuous_pi_iff]
  intro i
  have hEq : (fun z ↦ cantorBump w x y z i) =
      fun z ↦ if z ∈ cylinder w then xor (z i) (xor (x i) (y i)) else z i := by
    ext z; simp only [cantorBump]; split_ifs <;> rfl
  rw [hEq]
  refine Continuous.if (fun z hz ↦ ?_)
    ((continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (xor (x i) (y i)))).comp
      (continuous_apply i))
    (continuous_apply i)
  change z ∈ frontier (cylinder w) at hz
  rw [hcl.frontier_eq] at hz
  exact False.elim hz

/-- `Cantor` is countable dense homogeneous via `PolishSpaces.cdh_of_local_bump_homeomorphs`. -/
theorem cantor_countableDenseHomogeneous : CountableDenseHomogeneousSpace Cantor := by
  refine PolishSpaces.cdh_of_local_bump_homeomorphs fun x U hUo hxU ↦ ?_
  obtain ⟨w, hxw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  refine ⟨cylinder w, isOpen_cylinder w, hxw, hwU, fun y hyw ↦ ?_⟩
  let e : Cantor ≃ Cantor :=
    { toFun := cantorBump w x y
      invFun := cantorBump w x y
      left_inv := cantorBump_involutive hxw hyw
      right_inv := cantorBump_involutive hxw hyw }
  refine ⟨⟨e, continuous_cantorBump w x y, continuous_cantorBump w x y⟩, ?_, fun z hzU ↦ ?_⟩
  · classical
    change cantorBump w x y x = y
    simp only [cantorBump, hxw, ↓reduceIte]
    funext i
    cases x i <;> cases y i <;> rfl
  · classical
    have hzw : z ∉ cylinder w := fun h ↦ hzU (hwU h)
    change cantorBump w x y z = z
    simp only [cantorBump, hzw, ↓reduceIte]

/-- Any two countable dense subsets of `Cantor` are carried to each other by a homeomorphism. -/
theorem exists_homeo_matching_countable_dense {A B : Set Cantor}
    (hAc : A.Countable) (hAd : Dense A) (hBc : B.Countable) (hBd : Dense B) :
    ∃ φ : Cantor ≃ₜ Cantor, φ '' A = B :=
  cantor_countableDenseHomogeneous.out A B hAc hAd hBc hBd

/-! ### Finitary coding of continuous maps `Cantor → Cantor` -/

/-- Evaluate a finitary code `α : ℕ → ℕ` on `x : Cantor`: output bit `k` reads the first `m` bits
of `x` via `res m x` and looks up that entry in the truth table `t`, where `(m, t) = unpair (α k)`.
-/
def evalCantor (α : ℕ → ℕ) (x : Cantor) : Cantor :=
  fun k ↦ Nat.testBit (Nat.unpair (α k)).2 (res (Nat.unpair (α k)).1 x)

theorem continuous_evalCantor :
    Continuous (fun p : (ℕ → ℕ) × Cantor ↦ evalCantor p.1 p.2) := by
  rw [continuous_pi_iff]
  intro k
  rw [continuous_iff_continuousAt]
  rintro ⟨α₀, x₀⟩
  rw [ContinuousAt, nhds_discrete (α := Bool), Filter.tendsto_pure]
  let m := (Nat.unpair (α₀ k)).1
  let U : Set ((ℕ → ℕ) × Cantor) :=
    ((fun p : (ℕ → ℕ) × Cantor ↦ p.1 k) ⁻¹' {α₀ k}) ∩
    ((fun p : (ℕ → ℕ) × Cantor ↦ res m p.2) ⁻¹' {res m x₀})
  have hUo : IsOpen U :=
    ((isOpen_discrete ({α₀ k} : Set ℕ)).preimage
      ((continuous_apply k).comp continuous_fst)).inter
      ((isOpen_discrete ({res m x₀} : Set ℕ)).preimage
        ((continuous_res m).comp continuous_snd))
  refine Filter.mem_of_superset (hUo.mem_nhds ⟨rfl, rfl⟩) fun p hp ↦ ?_
  have h1 : p.1 k = α₀ k := hp.1
  have h2 : res m p.2 = res m x₀ := hp.2
  change evalCantor p.1 p.2 k = evalCantor α₀ x₀ k
  simp only [evalCantor, h1]
  exact congrArg _ h2

/-- The `n`-th eventually-false binary sequence `i ↦ Nat.testBit n i`. -/
def padNat (n : ℕ) : Cantor :=
  fun i ↦ Nat.testBit n i

private theorem res_padNat (m : ℕ) : ∀ r < 2 ^ m, res m (padNat r) = r := by
  induction m with
  | zero =>
    intro r hr
    simp only [pow_zero] at hr
    have : r = 0 := by omega
    subst this
    exact res_zero _
  | succ m ih =>
    intro r hr
    rw [res_succ]
    have hmod : r % 2 ^ m < 2 ^ m := Nat.mod_lt r (by positivity)
    have hagree : res m (padNat r) = res m (padNat (r % 2 ^ m)) := by
      simp only [res]
      refine Finset.sum_congr rfl fun k hk ↦ ?_
      have hkm : k < m := Finset.mem_range.mp hk
      have hbit : Nat.testBit r k = Nat.testBit (r % 2 ^ m) k := by
        simp only [Nat.testBit_mod_two_pow, hkm, decide_true, Bool.true_and]
      simp only [padNat, hbit]
      rfl
    rw [hagree, ih (r % 2 ^ m) hmod]
    have hdiv : r / 2 ^ m < 2 := by
      rw [Nat.div_lt_iff_lt_mul (by positivity)]
      simpa only [pow_succ, mul_comm] using hr
    have hcases : r / 2 ^ m = 0 ∨ r / 2 ^ m = 1 := by
      match h : r / 2 ^ m, hdiv with
      | 0, _ => exact Or.inl rfl
      | 1, _ => exact Or.inr rfl
      | k + 2, hlt => exact absurd hlt (by omega)
    have htest : padNat r m = decide (r / 2 ^ m = 1) := by
      simp only [padNat, Nat.testBit, Nat.shiftRight_eq_div_pow]
      rcases hcases with h | h <;> simp [h]
    rw [htest]
    have hdm : 2 ^ m * (r / 2 ^ m) + r % 2 ^ m = r := Nat.div_add_mod r (2 ^ m)
    rcases hcases with h0 | h1
    · simp only [h0, zero_ne_one, decide_false, Bool.false_eq_true, ↓reduceIte, add_zero]
      rw [h0, mul_zero, zero_add] at hdm
      exact hdm
    · simp only [h1, decide_true, ↓reduceIte]
      rw [h1, mul_one] at hdm
      omega

private theorem agree_of_res_eq {m : ℕ} {x y : Cantor} (h : res m x = res m y) :
    ∀ i < m, x i = y i := by
  induction m with
  | zero => intro i hi; omega
  | succ m ih =>
    rw [res_succ, res_succ] at h
    have hx := res_lt m x
    have hy := res_lt m y
    have hxm : x m = y m := by
      set B := 2 ^ m
      cases h1 : x m <;> cases h2 : y m <;> simp [h1, h2] at h <;> first | rfl | omega
    rw [hxm] at h
    have hprev : res m x = res m y := by omega
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
    · exact ih hprev i hlt
    · exact hxm

private def encodeBits : ℕ → (ℕ → Bool) → ℕ
  | 0, _ => 0
  | n + 1, f => encodeBits n f + if f n then 2 ^ n else 0

private theorem encodeBits_lt (N : ℕ) (f : ℕ → Bool) : encodeBits N f < 2 ^ N := by
  induction N with
  | zero => simp only [encodeBits, pow_zero, Order.lt_one_iff]
  | succ n ih =>
    simp only [encodeBits, pow_succ]
    cases f n <;> simp <;> omega

private theorem testBit_encodeBits (N : ℕ) (f : ℕ → Bool) :
    ∀ r < N, Nat.testBit (encodeBits N f) r = f r := by
  induction N with
  | zero => intro r hr; omega
  | succ n ih =>
    intro r hr
    simp only [encodeBits]
    have hlt := encodeBits_lt n f
    rcases Nat.lt_succ_iff_lt_or_eq.mp hr with hlt_r | rfl
    · rw [← ih r hlt_r]
      cases f n
      · simp only [Bool.false_eq_true, ↓reduceIte, add_zero]
      · simp only [↓reduceIte, Nat.testBit, Nat.shiftRight_eq_div_pow]
        have hpow : 2 ^ n = 2 ^ r * 2 ^ (n - r) := by
          rw [← pow_add]; congr 1; omega
        have hpos : 0 < 2 ^ r := by positivity
        have hdiv : (encodeBits n f + 2 ^ n) / 2 ^ r = encodeBits n f / 2 ^ r + 2 ^ (n - r) := by
          rw [hpow, Nat.add_mul_div_left _ _ hpos]
        have heven : 2 ∣ 2 ^ (n - r) := dvd_pow_self 2 (by omega)
        obtain ⟨q, hq⟩ := heven
        rw [hdiv, hq]
        simp only [Nat.one_and_eq_mod_two, Nat.add_mul_mod_self_left, Nat.mod_two_bne_zero]
    · simp only [Nat.testBit, Nat.shiftRight_eq_div_pow]
      cases f r
      · simp only [Bool.false_eq_true, ↓reduceIte, add_zero]
        rw [Nat.div_eq_of_lt hlt]
        rfl
      · simp only [↓reduceIte]
        have hdiv : (encodeBits r f + 2 ^ r) / 2 ^ r = 1 := by
          rw [Nat.add_div_right _ (by positivity), Nat.div_eq_of_lt hlt]
        rw [hdiv]
        rfl

theorem exists_code_of_continuous {φ : Cantor → Cantor} (hφ : Continuous φ) :
    ∃ α : ℕ → ℕ, ∀ x, evalCantor α x = φ x := by
  have hex_k : ∀ k : ℕ, ∃ a : ℕ,
      ∀ x : Cantor, Nat.testBit (Nat.unpair a).2 (res (Nat.unpair a).1 x) = φ x k := by
    intro k
    have hcont_k : Continuous fun x : Cantor ↦ φ x k := (continuous_apply k).comp hφ
    -- Cover compact `Cantor` by cylinders on which `x ↦ φ x k` is constant.
    have hcov : ∀ x : Cantor, ∃ w : List Bool,
        x ∈ cylinder w ∧ ∀ y ∈ cylinder w, φ y k = φ x k := fun x ↦ by
      have ho : IsOpen ((fun y ↦ φ y k) ⁻¹' {φ x k}) := (isOpen_discrete _).preimage hcont_k
      obtain ⟨w, hxw, hw⟩ := exists_cylinder_subset_of_isOpen ho rfl
      exact ⟨w, hxw, fun y hy ↦ hw hy⟩
    choose W hWx hWconst using hcov
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : Cantor ↦ cylinder (W x))
      (fun x ↦ isOpen_cylinder (W x)) (fun x _ ↦ Set.mem_iUnion.mpr ⟨x, hWx x⟩)
    let m : ℕ := s.sup fun x ↦ (W x).length
    have hdep : ∀ x y : Cantor, res m x = res m y → φ x k = φ y k := fun x y hres ↦ by
      have hxy := agree_of_res_eq hres
      obtain ⟨z, hz, hxz⟩ := Set.mem_iUnion₂.mp (hs (mem_univ x))
      have hyz : y ∈ cylinder (W z) := fun ⟨i, hi⟩ ↦ by
        have him : i < m := lt_of_lt_of_le hi (Finset.le_sup (f := fun x ↦ (W x).length) hz)
        rw [← hxy i him]
        exact hxz ⟨i, hi⟩
      exact (hWconst z x hxz).trans (hWconst z y hyz).symm
    let tbl : ℕ := encodeBits (2 ^ m) fun r ↦ φ (padNat r) k
    refine ⟨Nat.pair m tbl, fun x ↦ ?_⟩
    simp only [Nat.unpair_pair]
    rw [testBit_encodeBits (2 ^ m) (fun r ↦ φ (padNat r) k) (res m x) (res_lt m x)]
    exact hdep (padNat (res m x)) x (res_padNat m (res m x) (res_lt m x))
  choose α hα using hex_k
  exact ⟨α, fun x ↦ funext fun k ↦ hα k x⟩

theorem dense_range_padNat : Dense (range padNat) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨w, -, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  let y := prependWord w (fun _ ↦ false)
  let r := res w.length y
  have hr : r < 2 ^ w.length := res_lt w.length y
  have hmem : padNat r ∈ cylinder w := fun ⟨i, hi⟩ ↦ by
    have hagree := agree_of_res_eq (res_padNat w.length r hr) i hi
    rw [hagree]
    exact prependWord_mem_cylinder w (fun _ ↦ false) ⟨i, hi⟩
  exact ⟨padNat r, hwU hmem, mem_range_self r⟩

/-! ### Metric on `K` and clopen partition `U_n(z)` of `Cantor \ {z}` -/

/-- Distance on `K` induced by a fixed compatible complete metric on `K`. -/
def distK (a b : K) : ℝ :=
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  dist a b

theorem continuous_distK : Continuous (fun p : K × K ↦ distK p.1 p.2) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact continuous_dist

theorem distK_self (a : K) : distK a a = 0 := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_self a

theorem distK_nonneg (a b : K) : 0 ≤ distK a b := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_nonneg

theorem distK_comm (a b : K) : distK a b = distK b a := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_comm a b

theorem distK_triangle (a b c : K) : distK a c ≤ distK a b + distK b c := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_triangle a b c

theorem distK_eq_zero {a b : K} : distK a b = 0 ↔ a = b := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_eq_zero

theorem distK_pos {a b : K} : 0 < distK a b ↔ a ≠ b := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  exact dist_pos

/-- The `n`-th clopen cylinder `U_n(z) = {x | x|_n = z|_n ∧ x n ≠ z n}` as a finite word. -/
def uWord (z : Cantor) (n : ℕ) : List Bool :=
  (List.ofFn fun i : Fin n ↦ z i.val) ++ [!(z n)]

theorem length_uWord (z : Cantor) (n : ℕ) : (uWord z n).length = n + 1 := by
  simp [uWord]

theorem mem_cylinder_uWord_iff {z x : Cantor} {n : ℕ} :
    x ∈ cylinder (uWord z n) ↔ (∀ i < n, x i = z i) ∧ x n ≠ z n := by
  constructor
  · intro hx
    refine ⟨fun i hi ↦ ?_, ?_⟩
    · have hi' : i < (uWord z n).length := by rw [length_uWord]; omega
      have h1 : x i = (uWord z n)[i]'hi' := hx ⟨i, hi'⟩
      have h2 : (uWord z n)[i]'hi' = z i := by
        simp only [uWord]
        rw [List.getElem_append_left (by simp only [List.length_ofFn]; exact hi), List.getElem_ofFn]
      exact h1.trans h2
    · have hn' : n < (uWord z n).length := by rw [length_uWord]; omega
      have h1 : x n = (uWord z n)[n]'hn' := hx ⟨n, hn'⟩
      have h2 : (uWord z n)[n]'hn' = !(z n) := by
        simp only [uWord]
        rw [List.getElem_append_right (by simp only [List.length_ofFn, le_refl])]
        simp only [List.length_ofFn, Nat.sub_self, List.getElem_cons_zero]
      rw [h1, h2]
      cases z n <;> decide
  · rintro ⟨hagree, hne⟩ ⟨i, hi⟩
    have hi' : i < n + 1 := by rw [length_uWord] at hi; exact hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi' with hlt | rfl
    · change x i = (uWord z n)[i]'hi
      have h2 : (uWord z n)[i]'hi = z i := by
        simp only [uWord]
        rw [List.getElem_append_left (by simp only [List.length_ofFn]; exact hlt),
          List.getElem_ofFn]
      rw [h2]; exact hagree i hlt
    · change x i = (uWord z i)[i]'hi
      have h2 : (uWord z i)[i]'hi = !(z i) := by
        simp only [uWord]
        rw [List.getElem_append_right (by simp only [List.length_ofFn, le_refl])]
        simp only [List.length_ofFn, Nat.sub_self, List.getElem_cons_zero]
      rw [h2]
      cases hx : x i <;> cases hz : z i <;> simp_all

/-- Tail of `x : Cantor` after index `n`: `i ↦ x (n + 1 + i)`. -/
def tailFrom (n : ℕ) (x : Cantor) : Cantor :=
  fun i ↦ x (n + 1 + i)

theorem prependWord_uWord_tailFrom {z x : Cantor} {n : ℕ} (hx : x ∈ cylinder (uWord z n)) :
    prependWord (uWord z n) (tailFrom n x) = x := by
  funext i
  simp only [prependWord, tailFrom]
  by_cases hi : i < (uWord z n).length
  · simp only [hi, ↓reduceDIte]
    exact (hx ⟨i, hi⟩).symm
  · simp only [hi, ↓reduceDIte]
    rw [length_uWord]
    congr 1
    rw [length_uWord] at hi
    omega

theorem continuous_tailFrom (n : ℕ) : Continuous (tailFrom n) :=
  continuous_pi fun i ↦ continuous_apply (n + 1 + i)

/-! ### The Polish parameter space `TestParam` and the analytic set `GoodTestParam` -/

/-- Parameter space for piecewise Cantor embeddings `h : Cantor → K` with discrete labels `ℓ`.
Components: `(z, k, qIdx, vIdx, α, β, ℓ)`. -/
abbrev TestParam :=
  Cantor × K × (ℕ → ℕ) × (ℕ → ℕ) × (ℕ → ℕ → ℕ) × (ℕ → ℕ → ℕ) × (ℕ → ℕ)

/-- Projection to `z : Cantor`. -/
def pZ (p : TestParam) : Cantor := p.1

/-- Projection to `k : K`. -/
def pK (p : TestParam) : K := p.2.1

/-- Projection to the `n`-th dyadic height `q_n ∈ DyadicPt`. -/
def pQ (p : TestParam) (n : ℕ) : DyadicPt := (enumTask (p.2.2.1 n)).1

/-- Projection to the `n`-th dyadic height as a point in `(0, 1)`. -/
def pQReal (p : TestParam) (n : ℕ) : Set.Ioo (0 : ℝ) 1 :=
  ⟨(pQ p n).val, (pQ p n).property.1, (pQ p n).property.2.1⟩

/-- Projection to the `n`-th target cylinder word `V_n : List Bool`. -/
def pV (p : TestParam) (n : ℕ) : List Bool := enumWord (p.2.2.2.1 n)

/-- Projection to the `n`-th forward homeomorphism code `α_n : ℕ → ℕ`. -/
def pAlpha (p : TestParam) (n : ℕ) : ℕ → ℕ := p.2.2.2.2.1 n

/-- Projection to the `n`-th inverse homeomorphism code `β_n : ℕ → ℕ`. -/
def pBeta (p : TestParam) (n : ℕ) : ℕ → ℕ := p.2.2.2.2.2.1 n

/-- Projection to the discrete label sequence `ℓ : ℕ → ℕ`. -/
def pEll (p : TestParam) : ℕ → ℕ := p.2.2.2.2.2.2

/-- `TestParam` is a Polish space. -/
local instance instPolishSpaceTestParam : PolishSpace TestParam := ⟨⟩

/-- Borel measurable space on `TestParam`. -/
local instance instMeasurableSpaceTestParam : MeasurableSpace TestParam := borel TestParam

/-- `TestParam` carries its Borel measurable structure. -/
local instance instBorelSpaceTestParam : BorelSpace TestParam := ⟨rfl⟩

/-- The `n`-th horizontal piece map `Cantor → K` for parameter `p`. -/
def pieceChart (p : TestParam) (n : ℕ) (x : Cantor) : K :=
  openChart (prependWord (pV p n) (evalCantor (pAlpha p n) x), pQReal p n)

private theorem continuous_pZ : Continuous pZ := continuous_fst
private theorem continuous_pK : Continuous pK := continuous_fst.comp continuous_snd
private theorem continuous_pQidx (n : ℕ) : Continuous (fun p : TestParam ↦ p.2.2.1 n) :=
  (continuous_apply n).comp (continuous_fst.comp (continuous_snd.comp continuous_snd))
private theorem continuous_pVidx (n : ℕ) : Continuous (fun p : TestParam ↦ p.2.2.2.1 n) :=
  (continuous_apply n).comp (continuous_fst.comp (continuous_snd.comp
    (continuous_snd.comp continuous_snd)))
private theorem continuous_pAlpha (n : ℕ) : Continuous (fun p : TestParam ↦ pAlpha p n) :=
  (continuous_apply n).comp (continuous_fst.comp (continuous_snd.comp
    (continuous_snd.comp (continuous_snd.comp continuous_snd))))
private theorem continuous_pBeta (n : ℕ) : Continuous (fun p : TestParam ↦ pBeta p n) :=
  (continuous_apply n).comp (continuous_fst.comp (continuous_snd.comp
    (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))))
private theorem continuous_pEll_m (m : ℕ) : Continuous (fun p : TestParam ↦ pEll p m) :=
  (continuous_apply m).comp (continuous_snd.comp (continuous_snd.comp
    (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))))

private theorem continuous_pieceChart (n : ℕ) :
    Continuous (fun q : TestParam × Cantor ↦ pieceChart q.1 n q.2) := by
  have hV : Continuous (fun q : TestParam × Cantor ↦ q.1.2.2.2.1 n) :=
    (continuous_pVidx n).comp continuous_fst
  have hQ : Continuous (fun q : TestParam × Cantor ↦ q.1.2.2.1 n) :=
    (continuous_pQidx n).comp continuous_fst
  have hA : Continuous (fun q : TestParam × Cantor ↦ evalCantor (pAlpha q.1 n) q.2) :=
    continuous_evalCantor.comp (((continuous_pAlpha n).comp continuous_fst).prodMk continuous_snd)
  have hprep : Continuous (fun q : TestParam × Cantor ↦
      prependWord (pV q.1 n) (evalCantor (pAlpha q.1 n) q.2)) := by
    rw [continuous_pi_iff]
    intro i
    rw [continuous_iff_continuousAt]
    intro q₀
    rw [ContinuousAt, nhds_discrete (α := Bool), Filter.tendsto_pure]
    let w := pV q₀.1 n
    have hVopen : IsOpen ((fun q : TestParam × Cantor ↦ q.1.2.2.2.1 n) ⁻¹' {q₀.1.2.2.2.1 n}) :=
      (isOpen_discrete _).preimage hV
    by_cases hi : i < w.length
    · refine Filter.mem_of_superset (hVopen.mem_nhds rfl) fun q hq ↦ ?_
      have hq' : q.1.2.2.2.1 n = q₀.1.2.2.2.1 n := hq
      have hw : pV q.1 n = w := by simp only [pV, w, hq']
      change prependWord (pV q.1 n) (evalCantor (pAlpha q.1 n) q.2) i =
        prependWord (pV q₀.1 n) (evalCantor (pAlpha q₀.1 n) q₀.2) i
      simp only [prependWord, hw, show pV q₀.1 n = w from rfl, hi, ↓reduceDIte]
    · have hAopen : IsOpen ((fun q : TestParam × Cantor ↦
          evalCantor (pAlpha q.1 n) q.2 (i - w.length)) ⁻¹'
          {evalCantor (pAlpha q₀.1 n) q₀.2 (i - w.length)}) :=
        (isOpen_discrete _).preimage ((continuous_apply (i - w.length)).comp hA)
      refine Filter.mem_of_superset ((hVopen.inter hAopen).mem_nhds ⟨rfl, rfl⟩) fun q hq ↦ ?_
      have hq1 : q.1.2.2.2.1 n = q₀.1.2.2.2.1 n := hq.1
      have hq2 : evalCantor (pAlpha q.1 n) q.2 (i - w.length) =
          evalCantor (pAlpha q₀.1 n) q₀.2 (i - w.length) := hq.2
      have hw : pV q.1 n = w := by simp only [pV, w, hq1]
      change prependWord (pV q.1 n) (evalCantor (pAlpha q.1 n) q.2) i =
        prependWord (pV q₀.1 n) (evalCantor (pAlpha q₀.1 n) q₀.2) i
      simp only [prependWord, hw, show pV q₀.1 n = w from rfl, hi, ↓reduceDIte, hq2]
  have hQreal : Continuous (fun q : TestParam × Cantor ↦ pQReal q.1 n) :=
    (continuous_of_discreteTopology (f := fun a : ℕ ↦
      (⟨(enumTask a).1.val, (enumTask a).1.property.1, (enumTask a).1.property.2.1⟩ :
        Set.Ioo (0 : ℝ) 1))).comp hQ
  exact isOpenEmbedding_openChart.continuous.comp (hprep.prodMk hQreal)

/-- Evaluate the piecewise map `h_p : Cantor → K` associated to `p : TestParam`. -/
def evalTestMap (p : TestParam) (x : Cantor) : K :=
  open Classical in
  if h : x = pZ p then pK p
  else
    let hex : ∃ n : ℕ, x n ≠ pZ p n := by
      by_contra hall; push Not at hall; exact h (funext hall)
    let n := Nat.find hex
    pieceChart p n (tailFrom n x)

theorem evalTestMap_self (p : TestParam) : evalTestMap p (pZ p) = pK p := by
  classical
  simp only [evalTestMap, ↓reduceDIte]

theorem evalTestMap_of_mem_uWord (p : TestParam) {x : Cantor} {n : ℕ}
    (hx : x ∈ cylinder (uWord (pZ p) n)) :
    evalTestMap p x = pieceChart p n (tailFrom n x) := by
  classical
  have ⟨hagree, hne⟩ := mem_cylinder_uWord_iff.mp hx
  have hxne : x ≠ pZ p := fun hEq ↦ hne (congrArg (fun f : Cantor ↦ f n) hEq)
  simp only [evalTestMap, hxne, ↓reduceDIte]
  have hex : ∃ m : ℕ, x m ≠ pZ p m := ⟨n, hne⟩
  have hfind : Nat.find hex = n := by
    apply le_antisymm
    · exact Nat.find_min' hex hne
    · by_contra hlt
      exact Nat.find_spec hex (hagree (Nat.find hex) (not_le.mp hlt))
  simp only [hfind]

/-- The parameter condition defining valid tests in `TestParam` for an analytic set `M₀ ⊆ K`. -/
def GoodTestParam (M₀ : Set K) : Set TestParam :=
  {p |
    -- (1) `k ∈ M₀`
    pK p ∈ M₀ ∧
    -- (2) `z ∈ B_0 ↔ k ∈ D`
    (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
    -- (3) `α_n` and `β_n` are mutual inverses on `Cantor` (tested on `range padNat`)
    (∀ n m : ℕ,
      evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
      evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
    -- (4) Uniform convergence of the `n`-th horizontal piece to `k` at rate `1 / (n + 1)`
    (∀ n m : ℕ,
      distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
        1 / ((n : ℝ) + 1)) ∧
    -- (5) Each horizontal piece is bounded away from `k`
    (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
      1 / ((r : ℝ) + 1) ≤
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
    -- (6) Distinct horizontal pieces are pairwise disjoint
    (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
      pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))) ∧
    -- (7) `h_p (bPt 0 m) = markedPt (ℓ m)` for all `m`
    (∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)) ∧
    -- (8) Every marked point in the `n`-th piece is hit by some `bPt 0 m ∈ U_n(z)`
    (∀ n r : ℕ, markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
      ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r)}

private theorem analyticSet_inter_test {s t : Set TestParam}
    (hs : AnalyticSet s) (ht : AnalyticSet t) : AnalyticSet (s ∩ t) := by
  have hEq : s ∩ t = ⋂ b : Bool, if b then s else t := by
    ext x; simp only [mem_inter_iff, mem_iInter, Bool.forall_bool, Bool.false_eq_true, ↓reduceIte,
        and_comm]
  rw [hEq]
  exact AnalyticSet.iInter fun b ↦ by cases b <;> assumption

private theorem isOpen_bPt_mem_uWord (m n : ℕ) :
    IsOpen {p : TestParam | bPt 0 m ∈ cylinder (uWord (pZ p) n)} := by
  have hEq : {p : TestParam | bPt 0 m ∈ cylinder (uWord (pZ p) n)} =
      (⋂ i : Fin n, {p : TestParam | pZ p i.val = bPt 0 m i.val}) ∩
        {p : TestParam | pZ p n ≠ bPt 0 m n} := by
    ext p
    simp only [mem_ofPred_eq, mem_cylinder_uWord_iff, mem_inter_iff, mem_iInter]
    exact ⟨fun ⟨h1, h2⟩ ↦ ⟨fun ⟨i, hi⟩ ↦ (h1 i hi).symm, h2.symm⟩,
      fun ⟨h1, h2⟩ ↦ ⟨fun i hi ↦ (h1 ⟨i, hi⟩).symm, h2.symm⟩⟩
  rw [hEq]
  refine (isOpen_iInter_of_finite fun i : Fin n ↦
    (isOpen_discrete ({bPt 0 m i.val} : Set Bool)).preimage
      ((continuous_apply i.val).comp continuous_pZ)).inter ?_
  exact (isOpen_discrete ({bPt 0 m n}ᶜ : Set Bool)).preimage
    ((continuous_apply n).comp continuous_pZ)

private theorem measurableSet_goodTest_cond2_6 :
    MeasurableSet {p : TestParam |
      (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
      (∀ n m : ℕ,
        evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
        evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
      (∀ n m : ℕ,
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
          1 / ((n : ℝ) + 1)) ∧
      (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
        1 / ((r : ℝ) + 1) ≤
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
      (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
        pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂)))} := by
  have hraw : ∀ n m : ℕ, Continuous (fun p : TestParam ↦
      openChart (prependWord (pV p n) (padNat m), pQReal p n)) := fun n m ↦
    (continuous_of_discreteTopology (f := fun ab : ℕ × ℕ ↦
      let q : DyadicPt := (enumTask ab.2).1
      openChart (prependWord (enumWord ab.1) (padNat m),
        (⟨q.val, q.property.1, q.property.2.1⟩ : Set.Ioo (0 : ℝ) 1)))).comp
      ((continuous_pVidx n).prodMk (continuous_pQidx n))
  have h2 : MeasurableSet {p : TestParam | pZ p ∈ BSet 0 ↔ pK p ∈ D} := by
    have hB : MeasurableSet {p : TestParam | pZ p ∈ BSet 0} := by
      have hEq : {p : TestParam | pZ p ∈ BSet 0} = ⋃ m : ℕ, pZ ⁻¹' {bPt 0 m} := by
        ext p; simp only [BSet, mem_range, mem_ofPred_eq, mem_iUnion, mem_preimage,
            mem_singleton_iff, eq_comm]
      rw [hEq]
      exact MeasurableSet.iUnion fun m ↦ (isClosed_singleton.preimage continuous_pZ).measurableSet
    have hD : MeasurableSet {p : TestParam | pK p ∈ D} := by
      have hEq : {p : TestParam | pK p ∈ D} = ⋃ r : ℕ, pK ⁻¹' {markedPt r} := by
        ext p; simp only [D, mem_range, mem_ofPred_eq, mem_iUnion, mem_preimage, mem_singleton_iff,
            eq_comm]
      rw [hEq]
      exact MeasurableSet.iUnion fun r ↦ (isClosed_singleton.preimage continuous_pK).measurableSet
    have hEq : {p : TestParam | pZ p ∈ BSet 0 ↔ pK p ∈ D} =
        ({p | pZ p ∈ BSet 0} ∩ {p | pK p ∈ D}) ∪ ({p | pZ p ∈ BSet 0}ᶜ ∩ {p | pK p ∈ D}ᶜ) := by
      ext p; simp only [iff_iff_and_or_not_and_not, mem_ofPred_eq, mem_union, mem_inter_iff,
          mem_compl_iff]
    rw [hEq]
    exact (hB.inter hD).union (hB.compl.inter hD.compl)
  have h3 : MeasurableSet {p : TestParam | ∀ n m : ℕ,
      evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
      evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m} := by
    have hEq : {p : TestParam | ∀ n m : ℕ,
        evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
        evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m} =
        ⋂ n : ℕ, ⋂ m : ℕ,
          {p | evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m} ∩
          {p | evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m} := by
      ext p; simp only [mem_ofPred_eq, mem_iInter, mem_inter_iff]
    rw [hEq]
    refine MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun m ↦ ?_
    have hc1 : Continuous (fun p : TestParam ↦
        evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m))) :=
      continuous_evalCantor.comp ((continuous_pBeta n).prodMk
        (continuous_evalCantor.comp ((continuous_pAlpha n).prodMk continuous_const)))
    have hc2 : Continuous (fun p : TestParam ↦
        evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m))) :=
      continuous_evalCantor.comp ((continuous_pAlpha n).prodMk
        (continuous_evalCantor.comp ((continuous_pBeta n).prodMk continuous_const)))
    exact (isClosed_eq hc1 continuous_const).measurableSet.inter
      (isClosed_eq hc2 continuous_const).measurableSet
  have h4 : MeasurableSet {p : TestParam | ∀ n m : ℕ,
      distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
        1 / ((n : ℝ) + 1)} := by
    have hEq : {p : TestParam | ∀ n m : ℕ,
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
          1 / ((n : ℝ) + 1)} =
        ⋂ n : ℕ, ⋂ m : ℕ,
          {p | distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
            1 / ((n : ℝ) + 1)} := by ext p; simp only [one_div, mem_ofPred_eq, mem_iInter]
    rw [hEq]
    exact MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun m ↦
      (isClosed_le (continuous_distK.comp ((hraw n m).prodMk continuous_pK))
        continuous_const).measurableSet
  have h5 : MeasurableSet {p : TestParam | ∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
      1 / ((r : ℝ) + 1) ≤
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)} := by
    have hEq : {p : TestParam | ∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
        1 / ((r : ℝ) + 1) ≤
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)} =
        ⋂ n : ℕ, ⋃ r : ℕ, ⋂ m : ℕ,
          {p | 1 / ((r : ℝ) + 1) ≤
            distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)} := by
      ext p; simp only [one_div, mem_ofPred_eq, mem_iInter, mem_iUnion]
    rw [hEq]
    exact MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun r ↦ MeasurableSet.iInter fun m ↦
      (isClosed_le continuous_const
        (continuous_distK.comp ((hraw n m).prodMk continuous_pK))).measurableSet
  have h6 : MeasurableSet {p : TestParam | ∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
      pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))} := by
    have hEq : {p : TestParam | ∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
        pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))} =
        ⋂ n₁ : ℕ, ⋂ n₂ : ℕ, {p | n₁ ≠ n₂ →
          pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))} := by
      ext p; simp only [ne_eq, mem_ofPred_eq, mem_iInter]
    rw [hEq]
    refine MeasurableSet.iInter fun n₁ ↦ MeasurableSet.iInter fun n₂ ↦ ?_
    by_cases hne : n₁ = n₂
    · simp only [hne, ne_eq, not_true_eq_false, disjoint_self, bot_eq_empty, false_or,
        IsEmpty.forall_iff, ofPred_true, MeasurableSet.univ]
    · have hS : {p : TestParam | n₁ ≠ n₂ →
          pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))} =
          (fun p : TestParam ↦ ((p.2.2.1 n₁, p.2.2.1 n₂), (p.2.2.2.1 n₁, p.2.2.2.1 n₂))) ⁻¹'
            {q | (enumTask q.1.1).1 ≠ (enumTask q.1.2).1 ∨
              Disjoint (cylinder (enumWord q.2.1)) (cylinder (enumWord q.2.2))} := by
        ext p; simp only [ne_eq, hne, not_false_eq_true, pQ, pV, forall_const, mem_ofPred_eq,
            preimage_ofPred_eq]
      rw [hS]
      have hc : Continuous (fun p : TestParam ↦
          ((p.2.2.1 n₁, p.2.2.1 n₂), (p.2.2.2.1 n₁, p.2.2.2.1 n₂))) :=
        ((continuous_pQidx n₁).prodMk (continuous_pQidx n₂)).prodMk
          ((continuous_pVidx n₁).prodMk (continuous_pVidx n₂))
      exact ((isOpen_discrete _).preimage hc).measurableSet
  have hEqAll : {p : TestParam |
      (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
      (∀ n m : ℕ,
        evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
        evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
      (∀ n m : ℕ,
        distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
          1 / ((n : ℝ) + 1)) ∧
      (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
        1 / ((r : ℝ) + 1) ≤
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
      (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
        pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂)))} =
      ({p | pZ p ∈ BSet 0 ↔ pK p ∈ D} ∩
       {p | ∀ n m : ℕ,
         evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
         evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m} ∩
       {p | ∀ n m : ℕ,
         distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
           1 / ((n : ℝ) + 1)} ∩
       {p | ∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
         1 / ((r : ℝ) + 1) ≤
           distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)} ∩
       {p | ∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
         pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂))}) := by
    ext p; simp only [mem_ofPred_eq, mem_inter_iff]; tauto
  rw [hEqAll]
  exact (((h2.inter h3).inter h4).inter h5).inter h6

private theorem measurableSet_goodTest_cond7_8 :
    MeasurableSet {p : TestParam |
      (∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)) ∧
      (∀ n r : ℕ, markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
        ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r)} := by
  have h7 : MeasurableSet {p : TestParam |
      ∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)} := by
    have hEq0 : {p : TestParam | ∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)} =
        ⋂ m : ℕ, {p | evalTestMap p (bPt 0 m) = markedPt (pEll p m)} := by ext p; simp only [
            mem_ofPred_eq, mem_iInter]
    rw [hEq0]
    refine MeasurableSet.iInter fun m ↦ ?_
    have hEq : {p : TestParam | evalTestMap p (bPt 0 m) = markedPt (pEll p m)} =
        ({p : TestParam | pZ p = bPt 0 m} ∩ {p : TestParam | pK p = markedPt (pEll p m)}) ∪
        ⋃ n : ℕ, ({p : TestParam | bPt 0 m ∈ cylinder (uWord (pZ p) n)} ∩
          {p : TestParam | pieceChart p n (tailFrom n (bPt 0 m)) = markedPt (pEll p m)}) := by
      ext p
      simp only [mem_ofPred_eq, mem_union, mem_inter_iff, mem_iUnion]
      constructor
      · intro h
        by_cases hEqz : bPt 0 m = pZ p
        · left
          rw [hEqz, evalTestMap_self] at h
          exact ⟨hEqz.symm, h⟩
        · right
          have hex : ∃ n, bPt 0 m n ≠ pZ p n := by
            by_contra hall; push Not at hall; exact hEqz (funext hall)
          classical
          let n := Nat.find hex
          have hmem : bPt 0 m ∈ cylinder (uWord (pZ p) n) :=
            mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
              by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
          rw [evalTestMap_of_mem_uWord p hmem] at h
          exact ⟨n, hmem, h⟩
      · rintro (⟨hEqz, hk⟩ | ⟨n, hmem, hp⟩)
        · rw [← hEqz, evalTestMap_self]; exact hk
        · rw [evalTestMap_of_mem_uWord p hmem]; exact hp
    rw [hEq]
    have hmark : Continuous (fun p : TestParam ↦ markedPt (pEll p m)) :=
      (continuous_of_discreteTopology (f := markedPt)).comp (continuous_pEll_m m)
    refine ((isClosed_eq continuous_pZ continuous_const).measurableSet.inter
      (isClosed_eq continuous_pK hmark).measurableSet).union ?_
    refine MeasurableSet.iUnion fun n ↦ (isOpen_bPt_mem_uWord m n).measurableSet.inter ?_
    have hpc : Continuous (fun p : TestParam ↦ pieceChart p n (tailFrom n (bPt 0 m))) :=
      (continuous_pieceChart n).comp (continuous_id.prodMk continuous_const)
    exact (isClosed_eq hpc hmark).measurableSet
  have h8 : MeasurableSet {p : TestParam | ∀ n r : ℕ,
      markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
      ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} := by
    have hEq0 : {p : TestParam | ∀ n r : ℕ,
        markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
        ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} =
        ⋂ n : ℕ, ⋂ r : ℕ, {p | markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
          ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} := by ext p; simp only [
              mem_ofPred_eq, mem_iInter]
    rw [hEq0]
    refine MeasurableSet.iInter fun n ↦ MeasurableSet.iInter fun r ↦ ?_
    have hhyp : MeasurableSet {p : TestParam |
        markedHeight r = pQReal p n ∧ pickPt r ∈ cylinder (pV p n)} := by
      have hS : {p : TestParam | markedHeight r = pQReal p n ∧ pickPt r ∈ cylinder (pV p n)} =
          (fun p : TestParam ↦ (p.2.2.1 n, p.2.2.2.1 n)) ⁻¹'
            {q | markedHeight r =
              ⟨(enumTask q.1).1.val, (enumTask q.1).1.property.1,
                (enumTask q.1).1.property.2.1⟩ ∧
              pickPt r ∈ cylinder (enumWord q.2)} := by
        ext p; simp only [pQReal, pQ, pV, mem_ofPred_eq, preimage_ofPred_eq]
      rw [hS]
      exact ((isOpen_discrete _).preimage
        ((continuous_pQidx n).prodMk (continuous_pVidx n))).measurableSet
    have hconcl : MeasurableSet {p : TestParam |
        ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} := by
      have hEq : {p : TestParam | ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} =
          ⋃ m : ℕ, {p | bPt 0 m ∈ cylinder (uWord (pZ p) n)} ∩ {p | pEll p m = r} := by
        ext p; simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff]
      rw [hEq]
      exact MeasurableSet.iUnion fun m ↦
        (isOpen_bPt_mem_uWord m n).measurableSet.inter
          ((isOpen_discrete ({r} : Set ℕ)).preimage (continuous_pEll_m m)).measurableSet
    have hEq : {p : TestParam | markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
        ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} =
        {p : TestParam | markedHeight r = pQReal p n ∧ pickPt r ∈ cylinder (pV p n)}ᶜ ∪
        {p : TestParam | ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r} := by
      ext p; simp only [mem_ofPred_eq, mem_union, mem_compl_iff]; tauto
    rw [hEq]
    exact hhyp.compl.union hconcl
  exact h7.inter h8

/-- `GoodTestParam M₀` is an analytic subset of `TestParam` whenever `M₀` is analytic in `K`. -/
theorem analyticSet_goodTestParam {M₀ : Set K} (hM₀ : AnalyticSet M₀) :
    AnalyticSet (GoodTestParam M₀) := by
  have h1 : AnalyticSet {p : TestParam | pK p ∈ M₀} := hM₀.preimage continuous_pK
  have hBorel : MeasurableSet (
      {p : TestParam |
        (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
        (∀ n m : ℕ,
          evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
          evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
        (∀ n m : ℕ,
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
            1 / ((n : ℝ) + 1)) ∧
        (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
          1 / ((r : ℝ) + 1) ≤
            distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
        (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
          pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂)))} ∩
      {p : TestParam |
        (∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)) ∧
        (∀ n r : ℕ, markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
          ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r)}) :=
    measurableSet_goodTest_cond2_6.inter measurableSet_goodTest_cond7_8
  have hEq : GoodTestParam M₀ = {p : TestParam | pK p ∈ M₀} ∩ (
      {p : TestParam |
        (pZ p ∈ BSet 0 ↔ pK p ∈ D) ∧
        (∀ n m : ℕ,
          evalCantor (pBeta p n) (evalCantor (pAlpha p n) (padNat m)) = padNat m ∧
          evalCantor (pAlpha p n) (evalCantor (pBeta p n) (padNat m)) = padNat m) ∧
        (∀ n m : ℕ,
          distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p) ≤
            1 / ((n : ℝ) + 1)) ∧
        (∀ n : ℕ, ∃ r : ℕ, ∀ m : ℕ,
          1 / ((r : ℝ) + 1) ≤
            distK (openChart (prependWord (pV p n) (padNat m), pQReal p n)) (pK p)) ∧
        (∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
          pQ p n₁ ≠ pQ p n₂ ∨ Disjoint (cylinder (pV p n₁)) (cylinder (pV p n₂)))} ∩
      {p : TestParam |
        (∀ m : ℕ, evalTestMap p (bPt 0 m) = markedPt (pEll p m)) ∧
        (∀ n r : ℕ, markedHeight r = pQReal p n → pickPt r ∈ cylinder (pV p n) →
          ∃ m : ℕ, bPt 0 m ∈ cylinder (uWord (pZ p) n) ∧ pEll p m = r)}) := by
    ext p
    simp only [GoodTestParam, mem_ofPred_eq, mem_inter_iff]
    tauto
  rw [hEq]
  exact analyticSet_inter_test h1 hBorel.analyticSet

/-! ### Properties of `evalTestMap` on `GoodTestParam M₀` -/

private theorem piece_dist_le_of_good {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀)
    (n : ℕ) (x : Cantor) :
    distK (openChart (prependWord (pV p n) x, pQReal p n)) (pK p) ≤ 1 / ((n : ℝ) + 1) := by
  have hcont : Continuous fun y : Cantor ↦
      distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p) := by
    have hprep : Continuous (fun y : Cantor ↦ prependWord (pV p n) y) := by
      rw [continuous_pi_iff]
      intro i
      by_cases hi : i < (pV p n).length
      · have hEq : (fun y : Cantor ↦ prependWord (pV p n) y i) = fun _ ↦ (pV p n)[i]'hi := by
          ext y; simp only [prependWord, hi, ↓reduceDIte]
        rw [hEq]; exact continuous_const
      · have hEq : (fun y : Cantor ↦ prependWord (pV p n) y i) =
            fun y ↦ y (i - (pV p n).length) := by
          ext y; simp only [prependWord, hi, ↓reduceDIte]
        rw [hEq]; exact continuous_apply _
    exact continuous_distK.comp
      ((isOpenEmbedding_openChart.continuous.comp (hprep.prodMk continuous_const)).prodMk
        continuous_const)
  have hcl : IsClosed {y : Cantor |
      distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p) ≤ 1 / ((n : ℝ) + 1)} :=
    isClosed_le hcont continuous_const
  have hsub : range padNat ⊆ {y : Cantor |
      distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p) ≤ 1 / ((n : ℝ) + 1)} := by
    rintro _ ⟨m, rfl⟩
    exact hp.2.2.2.1 n m
  have hclo := closure_minimal hsub hcl
  rw [dense_range_padNat.closure_eq] at hclo
  exact hclo (mem_univ x)

private theorem piece_omits_k_of_good {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀)
    (n : ℕ) (x : Cantor) :
    openChart (prependWord (pV p n) x, pQReal p n) ≠ pK p := by
  obtain ⟨r, hr⟩ := hp.2.2.2.2.1 n
  have hcont : Continuous fun y : Cantor ↦
      distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p) := by
    have hprep : Continuous (fun y : Cantor ↦ prependWord (pV p n) y) := by
      rw [continuous_pi_iff]
      intro i
      by_cases hi : i < (pV p n).length
      · have hEq : (fun y : Cantor ↦ prependWord (pV p n) y i) = fun _ ↦ (pV p n)[i]'hi := by
          ext y; simp only [prependWord, hi, ↓reduceDIte]
        rw [hEq]; exact continuous_const
      · have hEq : (fun y : Cantor ↦ prependWord (pV p n) y i) =
            fun y ↦ y (i - (pV p n).length) := by
          ext y; simp only [prependWord, hi, ↓reduceDIte]
        rw [hEq]; exact continuous_apply _
    exact continuous_distK.comp
      ((isOpenEmbedding_openChart.continuous.comp (hprep.prodMk continuous_const)).prodMk
        continuous_const)
  have hcl : IsClosed {y : Cantor |
      1 / ((r : ℝ) + 1) ≤ distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p)} :=
    isClosed_le continuous_const hcont
  have hsub : range padNat ⊆ {y : Cantor |
      1 / ((r : ℝ) + 1) ≤ distK (openChart (prependWord (pV p n) y, pQReal p n)) (pK p)} := by
    rintro _ ⟨m, rfl⟩
    exact hr m
  have hclo := closure_minimal hsub hcl
  rw [dense_range_padNat.closure_eq] at hclo
  have hge : 1 / ((r : ℝ) + 1) ≤ distK (openChart (prependWord (pV p n) x, pQReal p n)) (pK p) :=
    hclo (mem_univ x)
  intro hEq
  rw [hEq, distK_self] at hge
  have hpos : (0 : ℝ) < 1 / ((r : ℝ) + 1) := by positivity
  linarith

private theorem alpha_beta_inv_of_good {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀)
    (n : ℕ) (x : Cantor) :
    evalCantor (pBeta p n) (evalCantor (pAlpha p n) x) = x ∧
    evalCantor (pAlpha p n) (evalCantor (pBeta p n) x) = x := by
  have hcA : Continuous (evalCantor (pAlpha p n)) :=
    continuous_evalCantor.comp (continuous_const.prodMk continuous_id)
  have hcB : Continuous (evalCantor (pBeta p n)) :=
    continuous_evalCantor.comp (continuous_const.prodMk continuous_id)
  have h1 : evalCantor (pBeta p n) ∘ evalCantor (pAlpha p n) = id :=
    Continuous.ext_on dense_range_padNat (hcB.comp hcA) continuous_id
      (by rintro _ ⟨m, rfl⟩; exact (hp.2.2.1 n m).1)
  have h2 : evalCantor (pAlpha p n) ∘ evalCantor (pBeta p n) = id :=
    Continuous.ext_on dense_range_padNat (hcA.comp hcB) continuous_id
      (by rintro _ ⟨m, rfl⟩; exact (hp.2.2.1 n m).2)
  exact ⟨congrFun h1 x, congrFun h2 x⟩

/-- Joint continuity of `(g a, x) ↦ evalTestMap (g a) x` whenever `g` maps continuously into
`GoodTestParam M₀`. -/
theorem continuous_evalTestMap_comp {α : Type*} [TopologicalSpace α] {M₀ : Set K}
    {g : α → TestParam} (hg : Continuous g) (hgood : ∀ a, g a ∈ GoodTestParam M₀) :
    Continuous (fun q : α × Cantor ↦ evalTestMap (g q.1) q.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨a₀, x₀⟩
  by_cases hEq : x₀ = pZ (g a₀)
  · -- Continuity at `(a₀, pZ (g a₀))` via uniform bound `distK ≤ 1 / (n + 1)`!
    let := TopologicalSpace.upgradeIsCompletelyMetrizable K
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (2 / ε)
    have hNlt : 1 / ((N : ℝ) + 1) < ε / 2 := by
      rw [div_lt_iff₀ (by positivity)]
      have h1 := (div_lt_iff₀ hε).mp hN
      linarith
    let U₁ : Set α := ((fun a ↦ distK (pK (g a)) (pK (g a₀))) ⁻¹' Iio (ε / 2)) ∩
      ⋂ i : Fin N, (fun a ↦ pZ (g a) i.val) ⁻¹' {pZ (g a₀) i.val}
    let U₂ : Set Cantor := ⋂ i : Fin N, (fun x : Cantor ↦ x i.val) ⁻¹' {pZ (g a₀) i.val}
    have hU₁o : IsOpen U₁ :=
      (isOpen_Iio.preimage (continuous_distK.comp
        ((continuous_pK.comp hg).prodMk continuous_const))).inter
        (isOpen_iInter_of_finite fun i ↦
          (isOpen_discrete ({pZ (g a₀) i.val} : Set Bool)).preimage
            ((continuous_apply i.val).comp (continuous_pZ.comp hg)))
    have hU₂o : IsOpen U₂ :=
      isOpen_iInter_of_finite fun i ↦
        (isOpen_discrete ({pZ (g a₀) i.val} : Set Bool)).preimage (continuous_apply i.val)
    have hmem : (a₀, x₀) ∈ U₁ ×ˢ U₂ :=
      ⟨⟨by change distK (pK (g a₀)) (pK (g a₀)) < ε / 2; rw [distK_self]; linarith,
        mem_iInter.mpr fun _ ↦ rfl⟩,
       mem_iInter.mpr fun i ↦ by change x₀ i.val = pZ (g a₀) i.val; rw [hEq]⟩
    refine Filter.mem_of_superset ((hU₁o.prod hU₂o).mem_nhds hmem) ?_
    rintro ⟨a, x⟩ ⟨⟨hdk, hza⟩, hzx⟩
    change distK (pK (g a)) (pK (g a₀)) < ε / 2 at hdk
    change distK (evalTestMap (g a) x) (evalTestMap (g a₀) x₀) < ε
    rw [hEq, evalTestMap_self]
    by_cases hxa : x = pZ (g a)
    · rw [hxa, evalTestMap_self]; linarith
    · have hex : ∃ n, x n ≠ pZ (g a) n := by
        by_contra hall; push Not at hall; exact hxa (funext hall)
      classical
      let n := Nat.find hex
      have hmem_u : x ∈ cylinder (uWord (pZ (g a)) n) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
      have hn_ge : N ≤ n := by
        by_contra hlt
        have h1 : x n = pZ (g a₀) n := mem_iInter.mp hzx ⟨n, not_le.mp hlt⟩
        have h2 : pZ (g a) n = pZ (g a₀) n := mem_iInter.mp hza ⟨n, not_le.mp hlt⟩
        exact Nat.find_spec hex (h1.trans h2.symm)
      rw [evalTestMap_of_mem_uWord (g a) hmem_u]
      have hd1 : distK (pieceChart (g a) n (tailFrom n x)) (pK (g a)) ≤ 1 / ((n : ℝ) + 1) :=
        piece_dist_le_of_good (hgood a) n _
      have hd_le : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
        gcongr
      have htri := distK_triangle (pieceChart (g a) n (tailFrom n x)) (pK (g a)) (pK (g a₀))
      linarith
  · -- Continuity away from `pZ (g a₀)`: `x₀ ∈ U_n(pZ (g a₀))` is open in `(a, x)`!
    have hex : ∃ n, x₀ n ≠ pZ (g a₀) n := by
      by_contra hall; push Not at hall; exact hEq (funext hall)
    classical
    let n := Nat.find hex
    have hx₀_u : x₀ ∈ cylinder (uWord (pZ (g a₀)) n) :=
      mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
        by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
    let U : Set (α × Cantor) :=
      {q | (∀ i : Fin n, q.2 i.val = pZ (g q.1) i.val) ∧ q.2 n ≠ pZ (g q.1) n}
    have hUo : IsOpen U := by
      have hEqU : U = (⋂ i : Fin n, {q : α × Cantor | q.2 i.val = pZ (g q.1) i.val}) ∩
          {q : α × Cantor | q.2 n ≠ pZ (g q.1) n} := by ext q; simp only [ne_eq, mem_ofPred_eq,
              mem_inter_iff, mem_iInter, U]
      rw [hEqU]
      refine (isOpen_iInter_of_finite fun i ↦ ?_).inter ?_
      · have h1 : Continuous (fun q : α × Cantor ↦ (q.2 i.val, pZ (g q.1) i.val)) :=
          ((continuous_apply i.val).comp continuous_snd).prodMk
            ((continuous_apply i.val).comp (continuous_pZ.comp (hg.comp continuous_fst)))
        exact (isOpen_discrete ({p : Bool × Bool | p.1 = p.2})).preimage h1
      · exact (isClosed_eq ((continuous_apply n).comp continuous_snd)
          ((continuous_apply n).comp (continuous_pZ.comp (hg.comp continuous_fst)))).isOpen_compl
    have hmem : (a₀, x₀) ∈ U := by
      have ⟨h1, h2⟩ := mem_cylinder_uWord_iff.mp hx₀_u
      exact ⟨fun ⟨i, hi⟩ ↦ h1 i hi, h2⟩
    have hcont_pc : ContinuousAt (fun q : α × Cantor ↦ pieceChart (g q.1) n (tailFrom n q.2))
        (a₀, x₀) :=
      ((continuous_pieceChart n).comp
        ((hg.comp continuous_fst).prodMk
          ((continuous_tailFrom n).comp continuous_snd))).continuousAt
    refine hcont_pc.congr (Filter.mem_of_superset (hUo.mem_nhds hmem) fun q hq ↦ ?_)
    have hqu : q.2 ∈ cylinder (uWord (pZ (g q.1)) n) :=
      mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ hq.1 ⟨i, hi⟩, hq.2⟩
    exact (evalTestMap_of_mem_uWord (g q.1) hqu).symm

theorem evalTestMap_injective {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀) :
    Function.Injective (evalTestMap p) := by
  intro x₁ x₂ hEq
  by_cases h1 : x₁ = pZ p
  · subst h1
    by_contra h2
    have hex : ∃ n, x₂ n ≠ pZ p n := by
      by_contra hall; push Not at hall; exact h2 (funext hall).symm
    classical
    let n := Nat.find hex
    have hm : x₂ ∈ cylinder (uWord (pZ p) n) :=
      mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
        by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
    rw [evalTestMap_self, evalTestMap_of_mem_uWord p hm] at hEq
    exact piece_omits_k_of_good hp n _ hEq.symm
  · by_cases h2 : x₂ = pZ p
    · subst h2
      have hex : ∃ n, x₁ n ≠ pZ p n := by
        by_contra hall; push Not at hall; exact h1 (funext hall)
      classical
      let n := Nat.find hex
      have hm : x₁ ∈ cylinder (uWord (pZ p) n) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
      rw [evalTestMap_self, evalTestMap_of_mem_uWord p hm] at hEq
      exact False.elim (piece_omits_k_of_good hp n _ hEq)
    · have hex1 : ∃ n, x₁ n ≠ pZ p n := by
        by_contra hall; push Not at hall; exact h1 (funext hall)
      have hex2 : ∃ n, x₂ n ≠ pZ p n := by
        by_contra hall; push Not at hall; exact h2 (funext hall)
      classical
      let n₁ := Nat.find hex1
      let n₂ := Nat.find hex2
      have hm1 : x₁ ∈ cylinder (uWord (pZ p) n₁) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex1 hi hne, Nat.find_spec hex1⟩
      have hm2 : x₂ ∈ cylinder (uWord (pZ p) n₂) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex2 hi hne, Nat.find_spec hex2⟩
      rw [evalTestMap_of_mem_uWord p hm1, evalTestMap_of_mem_uWord p hm2] at hEq
      have hpair := isOpenEmbedding_openChart.injective hEq
      have hq : pQ p n₁ = pQ p n₂ := Subtype.ext (congrArg (fun u : Set.Ioo (0 : ℝ) 1 ↦ u.val)
        (congrArg Prod.snd hpair))
      have hcyl : prependWord (pV p n₁) (evalCantor (pAlpha p n₁) (tailFrom n₁ x₁)) =
          prependWord (pV p n₂) (evalCantor (pAlpha p n₂) (tailFrom n₂ x₂)) :=
        congrArg Prod.fst hpair
      have hnEq : n₁ = n₂ := by
        by_contra hne
        rcases hp.2.2.2.2.2.1 n₁ n₂ hne with hqne | hdisj
        · exact hqne hq
        · exact Set.disjoint_left.mp hdisj
            (prependWord_mem_cylinder (pV p n₁) _)
            (hcyl ▸ prependWord_mem_cylinder (pV p n₂) _)
      have htail_alpha : evalCantor (pAlpha p n₁) (tailFrom n₁ x₁) =
          evalCantor (pAlpha p n₁) (tailFrom n₁ x₂) := by
        rw [← hnEq] at hcyl
        funext i
        have hbit := congrFun hcyl ((pV p n₁).length + i)
        simp only [prependWord] at hbit
        have hnot : ¬(pV p n₁).length + i < (pV p n₁).length := by omega
        rw [dite_eq_right (fun h ↦ absurd h hnot), dite_eq_right (fun h ↦ absurd h hnot),
          Nat.add_sub_cancel_left] at hbit
        exact hbit
      have htail : tailFrom n₁ x₁ = tailFrom n₁ x₂ := by
        have hinv1 := (alpha_beta_inv_of_good hp n₁ (tailFrom n₁ x₁)).1
        have hinv2 := (alpha_beta_inv_of_good hp n₁ (tailFrom n₁ x₂)).1
        rw [← hinv1, htail_alpha, hinv2]
      rw [← hnEq] at hm2
      rw [← prependWord_uWord_tailFrom hm1, ← prependWord_uWord_tailFrom hm2, htail]

theorem evalTestMap_preimage_D {M₀ : Set K} {p : TestParam} (hp : p ∈ GoodTestParam M₀) :
    evalTestMap p ⁻¹' D = BSet 0 := by
  ext x
  simp only [mem_preimage]
  constructor
  · rintro ⟨r, hr⟩
    by_cases hx : x = pZ p
    · subst hx
      rw [evalTestMap_self] at hr
      exact hp.2.1.mpr ⟨r, hr⟩
    · have hex : ∃ n, x n ≠ pZ p n := by
        by_contra hall; push Not at hall; exact hx (funext hall)
      classical
      let n := Nat.find hex
      have hmem : x ∈ cylinder (uWord (pZ p) n) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
      rw [evalTestMap_of_mem_uWord p hmem] at hr
      have hpair := isOpenEmbedding_openChart.injective hr.symm
      have hq : markedHeight r = pQReal p n := (congrArg Prod.snd hpair).symm
      have hpick : pickPt r ∈ cylinder (pV p n) := by
        have hx1 : pickPt r = prependWord (pV p n) (evalCantor (pAlpha p n) (tailFrom n x)) :=
          (congrArg Prod.fst hpair).symm
        rw [hx1]
        exact prependWord_mem_cylinder _ _
      obtain ⟨m, _, hmell⟩ := hp.2.2.2.2.2.2.2 n r hq hpick
      have hEq : evalTestMap p (bPt 0 m) = evalTestMap p x := by
        rw [hp.2.2.2.2.2.2.1 m, hmell, evalTestMap_of_mem_uWord p hmem, hr]
      have hxEq : bPt 0 m = x := evalTestMap_injective hp hEq
      exact ⟨m, hxEq⟩
  · rintro ⟨m, rfl⟩
    rw [hp.2.2.2.2.2.2.1 m]
    exact mem_range_self _

theorem evalTestMap_range_subset {M₀ : Set K}
    (hDyad : ∀ (x : Cantor) (q : DyadicPt),
      openChart (x, ⟨q.val, q.property.1, q.property.2.1⟩) ∈ M₀)
    {p : TestParam} (hp : p ∈ GoodTestParam M₀) (x : Cantor) :
    evalTestMap p x ∈ M₀ := by
  by_cases hx : x = pZ p
  · rw [hx, evalTestMap_self]; exact hp.1
  · have hex : ∃ n, x n ≠ pZ p n := by
      by_contra hall; push Not at hall; exact hx (funext hall)
    classical
    let n := Nat.find hex
    have hmem : x ∈ cylinder (uWord (pZ p) n) :=
      mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
        by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
    rw [evalTestMap_of_mem_uWord p hmem]
    exact hDyad _ (pQ p n)

/-! ### Constructing a witness `p ∈ GoodTestParam M₀` for any finite `F` and coloring `c` -/

/-- Helper: given a sequence of distinct marked points `markedPt (idx n) ≠ k` converging rapidly to
`k`, construct the sequence of pairwise disjoint cylinder words `V n` around `pickPt (idx n)`. -/
private theorem exists_disjoint_cylinders_for_seq {F : Finset ℕ} {k : K}
    {idx : ℕ → ℕ}
    (hnotF : ∀ n, idx n ∉ F)
    (hpos : ∀ n, 0 < distK (markedPt (idx n)) k) :
    ∃ V : ℕ → List Bool,
      (∀ n, pickPt (idx n) ∈ cylinder (V n)) ∧
      (∀ n (x : Cantor), x ∈ cylinder (V n) →
        distK (openChart (x, markedHeight (idx n))) (markedPt (idx n)) <
          distK (markedPt (idx n)) k / 4) ∧
      (∀ n (x : Cantor), x ∈ cylinder (V n) →
        ∀ i ∈ F, openChart (x, markedHeight (idx n)) ≠ markedPt i) := by
  have hex_V : ∀ n : ℕ, ∃ w : List Bool,
      pickPt (idx n) ∈ cylinder w ∧
      (∀ x ∈ cylinder w,
        distK (openChart (x, markedHeight (idx n))) (markedPt (idx n)) <
          distK (markedPt (idx n)) k / 4) ∧
      (∀ x ∈ cylinder w, ∀ i ∈ F, openChart (x, markedHeight (idx n)) ≠ markedPt i) := by
    intro n
    let U₁ : Set K := {y | distK y (markedPt (idx n)) < distK (markedPt (idx n)) k / 4}
    let U₂ : Set K := (markedPt '' (F : Set ℕ))ᶜ
    have hU₁o : IsOpen U₁ :=
      isOpen_Iio.preimage (continuous_distK.comp (continuous_id.prodMk continuous_const))
    have hU₂o : IsOpen U₂ := (F.finite_toSet.image markedPt).isClosed.isOpen_compl
    have hmem1 : markedPt (idx n) ∈ U₁ := by
      change distK (markedPt (idx n)) (markedPt (idx n)) < _
      rw [distK_self]; linarith [hpos n]
    have hmem2 : markedPt (idx n) ∈ U₂ := by
      rintro ⟨i, hi, hEq⟩
      exact hnotF n ((markedPt_injective hEq) ▸ hi)
    have hpre_o : IsOpen ((fun x : Cantor ↦ openChart (x, markedHeight (idx n))) ⁻¹' (U₁ ∩ U₂)) :=
      (hU₁o.inter hU₂o).preimage
        (isOpenEmbedding_openChart.continuous.comp (continuous_id.prodMk continuous_const))
    obtain ⟨w, hxw, hw⟩ := exists_cylinder_subset_of_isOpen hpre_o ⟨hmem1, hmem2⟩
    refine ⟨w, hxw, fun x hx ↦ (hw hx).1, fun x hx i hi hEq ↦ (hw hx).2 ⟨i, hi, hEq.symm⟩⟩
  choose V hV1 hV2 hV3 using hex_V
  exact ⟨V, hV1, hV2, hV3⟩

/-- Helper: construct a homeomorphism `Cantor ≃ₜ Cantor` matching the pullback of `B_0 ∩ U_n(z)`
with the pullback of `D_{q} ∩ cylinder V`. -/
private theorem exists_piece_homeo_matching (z : Cantor) (n r₀ : ℕ) (V : List Bool) :
    ∃ φ : Cantor ≃ₜ Cantor,
      φ '' {t : Cantor | prependWord (uWord z n) t ∈ BSet 0} =
        {t : Cantor | ∃ r : ℕ, markedHeight r = markedHeight r₀ ∧
          pickPt r = prependWord V t} := by
  let A : Set Cantor := {t | prependWord (uWord z n) t ∈ BSet 0}
  let B : Set Cantor := {t | ∃ r : ℕ, markedHeight r = markedHeight r₀ ∧
    pickPt r = prependWord V t}
  have hAc : A.Countable := by
    have hinj : Function.Injective (prependWord (uWord z n)) := fun t₁ t₂ hEq ↦ by
      funext i
      have hbit := congrFun hEq ((uWord z n).length + i)
      simp only [prependWord] at hbit
      have hnot : ¬(uWord z n).length + i < (uWord z n).length := by omega
      rw [dite_eq_right (fun h ↦ absurd h hnot), dite_eq_right (fun h ↦ absurd h hnot),
        Nat.add_sub_cancel_left] at hbit
      exact hbit
    exact (Set.countable_range (bPt 0)).preimage hinj
  have hAd : Dense A := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨t, htU⟩
    obtain ⟨w, -, hwU⟩ := exists_cylinder_subset_of_isOpen hUo htU
    obtain ⟨m, hm⟩ := enumWord_surjective (uWord z n ++ w)
    have hb_mem : bPt 0 m ∈ cylinder (uWord z n ++ w) := hm ▸ bPt_mem_cylinder 0 m
    have hb_u : bPt 0 m ∈ cylinder (uWord z n) := fun ⟨i, hi⟩ ↦ by
      have hi' : i < (uWord z n ++ w).length := by simp only [List.length_append]; omega
      have h1 : bPt 0 m i = (uWord z n ++ w)[i]'hi' := hb_mem ⟨i, hi'⟩
      rw [List.getElem_append_left hi] at h1
      exact h1
    let t' := tailFrom n (bPt 0 m)
    have ht'_w : t' ∈ cylinder w := fun ⟨i, hi⟩ ↦ by
      have hi' : (uWord z n).length + i < (uWord z n ++ w).length := by simp; omega
      have h1 : bPt 0 m ((uWord z n).length + i) = (uWord z n ++ w)[(uWord z n).length + i]'hi' :=
        hb_mem ⟨(uWord z n).length + i, hi'⟩
      have h2 : (uWord z n ++ w)[(uWord z n).length + i]'hi' = w[i]'hi := by
        rw [List.getElem_append_right (by omega)]; simp only [add_tsub_cancel_left]
      rw [h2] at h1
      simpa only [t', tailFrom, length_uWord, Fin.getElem_fin] using h1
    have ht'_A : t' ∈ A := by
      change prependWord (uWord z n) (tailFrom n (bPt 0 m)) ∈ BSet 0
      rw [prependWord_uWord_tailFrom hb_u]
      exact mem_range_self m
    exact ⟨t', hwU ht'_w, ht'_A⟩
  have hBc : B.Countable := by
    have hinj : Function.Injective (prependWord V) := fun t₁ t₂ hEq ↦ by
      funext i
      have hbit := congrFun hEq (V.length + i)
      simp only [prependWord] at hbit
      have hnot : ¬V.length + i < V.length := by omega
      rw [dite_eq_right (fun h ↦ absurd h hnot), dite_eq_right (fun h ↦ absurd h hnot),
        Nat.add_sub_cancel_left] at hbit
      exact hbit
    have hsub : B ⊆ (prependWord V) ⁻¹' range pickPt := by
      rintro t ⟨r, _, hr⟩; exact ⟨r, hr⟩
    exact ((Set.countable_range pickPt).preimage hinj).mono hsub
  have hBd : Dense B := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨t, htU⟩
    obtain ⟨w, -, hwU⟩ := exists_cylinder_subset_of_isOpen hUo htU
    let q : DyadicPt := (enumTask r₀).1
    obtain ⟨r, hr⟩ := enumTask_surjective (q, V ++ w)
    have hpick_mem : pickPt r ∈ cylinder (V ++ w) := by
      have h1 := pickPt_mem_cylinder r
      rw [hr] at h1
      exact h1
    have hmh : markedHeight r = markedHeight r₀ := by
      simp only [markedHeight, hr, q]
    let t' : Cantor := fun i ↦ pickPt r (V.length + i)
    have ht'_w : t' ∈ cylinder w := fun ⟨i, hi⟩ ↦ by
      have hi' : V.length + i < (V ++ w).length := by simp; omega
      have h1 : pickPt r (V.length + i) = (V ++ w)[V.length + i]'hi' :=
        hpick_mem ⟨V.length + i, hi'⟩
      have h2 : (V ++ w)[V.length + i]'hi' = w[i]'hi := by
        rw [List.getElem_append_right (by omega)]; simp only [add_tsub_cancel_left]
      rw [h2] at h1
      exact h1
    have hprep_eq : prependWord V t' = pickPt r := by
      funext i
      simp only [prependWord, t']
      by_cases hi : i < V.length
      · simp only [hi, ↓reduceDIte]
        have hi' : i < (V ++ w).length := by simp only [List.length_append]; omega
        have h1 : pickPt r i = (V ++ w)[i]'hi' := hpick_mem ⟨i, hi'⟩
        rw [List.getElem_append_left hi] at h1
        exact h1.symm
      · simp only [hi, ↓reduceDIte]
        congr 1; omega
    exact ⟨t', hwU ht'_w, r, hmh, hprep_eq.symm⟩
  exact exists_homeo_matching_countable_dense hAc hAd hBc hBd

/-- Helper: given a convergent sequence of marked points `idx : ℕ → ℕ` and cylinder words `V`,
build a valid `p ∈ GoodTestParam M₀` with `∀ m, pEll p m ∉ F` and each `idx n` occurring in
`U_n(z)`. -/
private theorem build_goodTestParam {M₀ : Set K} {F : Finset ℕ} {k : K} {z : Cantor}
    (hkM : k ∈ M₀) (hkF : ∀ i ∈ F, k ≠ markedPt i) (hzD : z ∈ BSet 0 ↔ k ∈ D)
    {idx : ℕ → ℕ}
    (hnotF : ∀ n, idx n ∉ F)
    (hpos : ∀ n, 0 < distK (markedPt (idx n)) k)
    (hbound : ∀ n, distK (markedPt (idx n)) k < 1 / (2 * ((n : ℝ) + 1)))
    (hdec : ∀ n, distK (markedPt (idx (n + 1))) k < distK (markedPt (idx n)) k / 2) :
    ∃ p ∈ GoodTestParam M₀,
      pZ p = z ∧ pK p = k ∧ (∀ m, pEll p m ∉ F) ∧
      (∀ n, ∃ m, bPt 0 m ∈ cylinder (uWord z n) ∧ pEll p m = idx n) := by
  obtain ⟨V, hVpick, hVball, hVnotF⟩ := exists_disjoint_cylinders_for_seq hnotF hpos
  -- Strictly decreasing distances imply the balls of radius `distK / 4` are pairwise disjoint!
  have hdec_lt : ∀ {n₁ n₂ : ℕ}, n₁ < n₂ →
      distK (markedPt (idx n₂)) k < distK (markedPt (idx n₁)) k / 2 := by
    intro n₁ n₂ hlt
    induction hlt with
    | refl => exact hdec n₁
    | @step m _ ih =>
      have h1 := hdec m
      have h2 := hpos m
      linarith
  have hpiece_disj : ∀ n₁ n₂ : ℕ, n₁ ≠ n₂ →
      ∀ x₁ ∈ cylinder (V n₁), ∀ x₂ ∈ cylinder (V n₂),
        openChart (x₁, markedHeight (idx n₁)) ≠ openChart (x₂, markedHeight (idx n₂)) := by
    intro n₁ n₂ hne x₁ hx₁ x₂ hx₂ hEq
    wlog hlt : n₁ < n₂ generalizing n₁ n₂ x₁ x₂
    · exact this n₂ n₁ hne.symm x₂ hx₂ x₁ hx₁ hEq.symm (lt_of_le_of_ne (not_lt.mp hlt) hne.symm)
    have hd1 := hVball n₁ x₁ hx₁
    have hd2 := hVball n₂ x₂ hx₂
    have hlt2 := hdec_lt hlt
    have htri1 := distK_triangle (markedPt (idx n₁)) (openChart (x₁, markedHeight (idx n₁))) k
    have htri2 := distK_triangle (openChart (x₂, markedHeight (idx n₂))) (markedPt (idx n₂)) k
    have hcomm := distK_comm (openChart (x₁, markedHeight (idx n₁))) (markedPt (idx n₁))
    have hpos1 := hpos n₁
    rw [hEq] at hd1 htri1 hcomm
    linarith
  -- Choose dyadic index `qIdx n` and word index `vIdx n`.
  have hq_ex : ∀ n, ∃ a : ℕ, (enumTask a).1 =
      ⟨(markedHeight (idx n)).val,
        (enumTask (idx n)).1.property⟩ := fun n ↦
    ⟨idx n, rfl⟩
  let qIdx : ℕ → ℕ := fun n ↦ idx n
  have hv_ex : ∀ n, ∃ a : ℕ, enumWord a = V n := fun n ↦ enumWord_surjective (V n)
  choose vIdx hvIdx using hv_ex
  -- For each `n`, match the pullback of `B_0 ∩ U_n(z)` with `Dq (q_n) ∩ cylinder (V n)`.
  have hmatch : ∀ n : ℕ, ∃ φ : Cantor ≃ₜ Cantor,
      φ '' {t : Cantor | prependWord (uWord z n) t ∈ BSet 0} =
        {t : Cantor | ∃ r : ℕ, markedHeight r = markedHeight (idx n) ∧
          pickPt r = prependWord (V n) t} :=
    fun n ↦ exists_piece_homeo_matching z n (idx n) (V n)
  choose φ hφ using hmatch
  have hcodeA : ∀ n, ∃ α : ℕ → ℕ, ∀ x, evalCantor α x = φ n x := fun n ↦
    exists_code_of_continuous (φ n).continuous
  have hcodeB : ∀ n, ∃ β : ℕ → ℕ, ∀ x, evalCantor β x = (φ n).symm x := fun n ↦
    exists_code_of_continuous (φ n).symm.continuous
  choose α hα using hcodeA
  choose β hβ using hcodeB
  -- Define `ℓ m`: for each `m`, determine the unique `r` with `h(bPt 0 m) = markedPt r`.
  have hlabel_ex : ∀ m : ℕ, ∃ r : ℕ,
      (bPt 0 m = z ∧ k = markedPt r) ∨
      (∃ n : ℕ, bPt 0 m ∈ cylinder (uWord z n) ∧
        openChart (prependWord (V n) (φ n (tailFrom n (bPt 0 m))), markedHeight (idx n)) =
          markedPt r) := by
    intro m
    by_cases hEq : bPt 0 m = z
    · obtain ⟨r, hr⟩ := hzD.mp (hEq ▸ mem_range_self m)
      exact ⟨r, Or.inl ⟨hEq, hr.symm⟩⟩
    · have hex : ∃ n, bPt 0 m n ≠ z n := by
        by_contra hall; push Not at hall; exact hEq (funext hall)
      classical
      let n := Nat.find hex
      have hmem : bPt 0 m ∈ cylinder (uWord z n) :=
        mem_cylinder_uWord_iff.mpr ⟨fun i hi ↦ by
          by_contra hne; exact Nat.find_min hex hi hne, Nat.find_spec hex⟩
      have ht_in : tailFrom n (bPt 0 m) ∈ {t | prependWord (uWord z n) t ∈ BSet 0} := by
        change prependWord (uWord z n) (tailFrom n (bPt 0 m)) ∈ BSet 0
        rw [prependWord_uWord_tailFrom hmem]
        exact mem_range_self m
      have hφ_in := hφ n ▸ mem_image_of_mem (φ n) ht_in
      obtain ⟨r, hmh, hpick⟩ := hφ_in
      refine ⟨r, Or.inr ⟨n, hmem, ?_⟩⟩
      simp only [markedPt, hmh, hpick]
  choose ℓ hℓ using hlabel_ex
  let p : TestParam := (z, k, qIdx, vIdx, α, β, ℓ)
  have hpQ : ∀ n, pQReal p n = markedHeight (idx n) := fun n ↦ rfl
  have hpV : ∀ n, pV p n = V n := fun n ↦ hvIdx n
  have hpc_eq : ∀ n x, pieceChart p n x =
      openChart (prependWord (V n) (φ n x), markedHeight (idx n)) := fun n x ↦ by
    simp only [pieceChart, hpV, hpQ, pAlpha, p, hα]
  have hpGood : p ∈ GoodTestParam M₀ := by
    refine ⟨hkM, hzD, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro n m
      simp only [pBeta, pAlpha, p, hα, hβ, Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply,
        and_self]
    · intro n m
      simp only [hpV, hpQ, pK, p]
      have hd1 := hVball n (prependWord (V n) (padNat m)) (prependWord_mem_cylinder _ _)
      have hd2 := hbound n
      have htri := distK_triangle
        (openChart (prependWord (V n) (padNat m), markedHeight (idx n))) (markedPt (idx n)) k
      have hhalf : 1 / (2 * ((n : ℝ) + 1)) = (1 / ((n : ℝ) + 1)) / 2 := by field_simp
      have hpos_n : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    · intro n
      obtain ⟨r, hr⟩ := exists_nat_gt (4 / distK (markedPt (idx n)) k)
      refine ⟨r, fun m ↦ ?_⟩
      simp only [hpV, hpQ, pK, p]
      have hd1 := hVball n (prependWord (V n) (padNat m)) (prependWord_mem_cylinder _ _)
      have htri := distK_triangle (markedPt (idx n))
        (openChart (prependWord (V n) (padNat m), markedHeight (idx n))) k
      have hcomm := distK_comm (openChart (prependWord (V n) (padNat m), markedHeight (idx n)))
        (markedPt (idx n))
      have hpos_d := hpos n
      have h1 : 1 / ((r : ℝ) + 1) < distK (markedPt (idx n)) k / 4 := by
        rw [div_lt_iff₀ (by positivity)]
        have h2 := (div_lt_iff₀ hpos_d).mp hr
        linarith
      linarith
    · intro n₁ n₂ hne
      by_cases hq : pQ p n₁ = pQ p n₂
      · right
        rw [Set.disjoint_left]
        intro x hx1 hx2
        rw [hpV] at hx1 hx2
        have hmh : markedHeight (idx n₁) = markedHeight (idx n₂) := by
          have : pQReal p n₁ = pQReal p n₂ := by simp only [pQReal, hq]
          exact this
        exact hpiece_disj n₁ n₂ hne x hx1 x hx2 (by rw [hmh])
      · exact Or.inl hq
    · intro m
      rcases hℓ m with ⟨hEq, hk⟩ | ⟨n, hmem, hpc⟩
      · rw [show bPt 0 m = pZ p from hEq, evalTestMap_self]; exact hk
      · rw [evalTestMap_of_mem_uWord p hmem, hpc_eq]
        exact hpc
    · intro n r hmh hpick
      rw [hpV] at hpick
      rw [hpQ] at hmh
      let t' : Cantor := fun i ↦ pickPt r ((V n).length + i)
      have hprep : prependWord (V n) t' = pickPt r := by
        funext i
        simp only [prependWord, t']
        by_cases hi : i < (V n).length
        · simp only [hi, ↓reduceDIte]; exact (hpick ⟨i, hi⟩).symm
        · simp only [hi, ↓reduceDIte]; congr 1; omega
      have ht'_B : t' ∈ {t | ∃ r' : ℕ, markedHeight r' = markedHeight (idx n) ∧
          pickPt r' = prependWord (V n) t} := ⟨r, hmh, hprep.symm⟩
      rw [← hφ n] at ht'_B
      obtain ⟨s, hsA, hφs⟩ := ht'_B
      obtain ⟨m, hm⟩ := hsA
      have hm_u : bPt 0 m ∈ cylinder (uWord z n) := hm ▸ prependWord_mem_cylinder _ _
      have htail : tailFrom n (bPt 0 m) = s := by
        funext i
        have hbit := congrFun hm ((uWord z n).length + i)
        simp only [prependWord, tailFrom, length_uWord] at hbit ⊢
        have hnot : ¬n + 1 + i < n + 1 := by omega
        rw [dite_eq_right (fun h ↦ absurd h hnot), Nat.add_sub_cancel_left] at hbit
        exact hbit
      refine ⟨m, hm_u, ?_⟩
      have hev : evalTestMap p (bPt 0 m) = markedPt r := by
        rw [evalTestMap_of_mem_uWord p hm_u, hpc_eq, htail, hφs, hprep, ← hmh]
        rfl
      rcases hℓ m with ⟨hEq, _⟩ | ⟨n', hmem', hpc'⟩
      · exfalso
        have ⟨_, hne⟩ := mem_cylinder_uWord_iff.mp hm_u
        exact hne (congrFun hEq n)
      · have hev2 : evalTestMap p (bPt 0 m) = markedPt (ℓ m) := by
          rw [evalTestMap_of_mem_uWord p hmem', hpc_eq]; exact hpc'
        exact markedPt_injective (hev2.symm.trans hev)
  -- Verify `∀ m, pEll p m ∉ F` and each `idx n` appears in `U_n(z)`.
  refine ⟨p, hpGood, rfl, rfl, fun m hmF ↦ ?_, fun n ↦ ?_⟩
  · rcases hℓ m with ⟨_, hk⟩ | ⟨n, _, hpc⟩
    · exact hkF (ℓ m) hmF hk
    · exact hVnotF n (prependWord (V n) (φ n (tailFrom n (bPt 0 m))))
        (prependWord_mem_cylinder _ _) (ℓ m) hmF hpc
  · exact hpGood.2.2.2.2.2.2.2 n (idx n) rfl (by rw [hpV]; exact hVpick n)

/-- Helper: given a target color sequence `target : ℕ → Bool` and a step oracle producing points of
`D \ F` arbitrarily close to `k` of color `target n`, build a rapidly converging sequence `idx`. -/
private theorem exists_rapid_seq_in_closure {F : Finset ℕ} {c : ℕ → Bool} {k : K}
    (target : ℕ → Bool)
    (hstep : ∀ (n : ℕ) (δ : ℝ), 0 < δ →
      ∃ r : ℕ, r ∉ F ∧ c r = target n ∧
        0 < distK (markedPt r) k ∧ distK (markedPt r) k < δ) :
    ∃ idx : ℕ → ℕ,
      (∀ n, idx n ∉ F) ∧
      (∀ n, 0 < distK (markedPt (idx n)) k) ∧
      (∀ n, distK (markedPt (idx n)) k < 1 / (2 * ((n : ℝ) + 1))) ∧
      (∀ n, distK (markedPt (idx (n + 1))) k < distK (markedPt (idx n)) k / 2) ∧
      (∀ n, c (idx n) = target n) := by
  have hrec : ∀ (n : ℕ) (prev : ℕ), 0 < distK (markedPt prev) k →
      ∃ r : ℕ, r ∉ F ∧ c r = target (n + 1) ∧
        0 < distK (markedPt r) k ∧
        distK (markedPt r) k <
          min (1 / (2 * (((n + 1 : ℕ) : ℝ) + 1))) (distK (markedPt prev) k / 2) := by
    intro n prev hprev
    have hδ : 0 < min (1 / (2 * (((n + 1 : ℕ) : ℝ) + 1))) (distK (markedPt prev) k / 2) :=
      lt_min (by positivity) (by linarith)
    exact hstep (n + 1) _ hδ
  let base : {r : ℕ // r ∉ F ∧ c r = target 0 ∧ 0 < distK (markedPt r) k ∧
      distK (markedPt r) k < 1 / (2 * (((0 : ℕ) : ℝ) + 1))} :=
    let h0 := hstep 0 (1 / (2 * (((0 : ℕ) : ℝ) + 1))) (by positivity)
    ⟨h0.choose, h0.choose_spec⟩
  let step : ∀ n, {r : ℕ // r ∉ F ∧ c r = target n ∧ 0 < distK (markedPt r) k ∧
      distK (markedPt r) k < 1 / (2 * ((n : ℝ) + 1))} →
      {r : ℕ // r ∉ F ∧ c r = target (n + 1) ∧ 0 < distK (markedPt r) k ∧
      distK (markedPt r) k < 1 / (2 * (((n + 1 : ℕ) : ℝ) + 1))} := fun n prev ↦
    let h := hrec n prev.val prev.property.2.2.1
    ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2.1,
      lt_of_lt_of_le h.choose_spec.2.2.2 (min_le_left _ _)⟩
  let recIdx : ∀ n, {r : ℕ // r ∉ F ∧ c r = target n ∧ 0 < distK (markedPt r) k ∧
      distK (markedPt r) k < 1 / (2 * ((n : ℝ) + 1))} :=
    Nat.rec base step
  refine ⟨fun n ↦ (recIdx n).val,
    fun n ↦ (recIdx n).property.1,
    fun n ↦ (recIdx n).property.2.2.1,
    fun n ↦ (recIdx n).property.2.2.2,
    fun n ↦ ?_,
    fun n ↦ (recIdx n).property.2.1⟩
  exact lt_of_lt_of_le (hrec n (recIdx n).val (recIdx n).property.2.2.1).choose_spec.2.2.2
    (min_le_right _ _)

/-- For every finite `F` and nonconstant `c` on `Fᶜ`, there is `p ∈ GoodTestParam M₀` avoiding `F`
that admits no continuous `f : ZSpace → Bool` matching `c ∘ pEll p` on `PStar`. -/
theorem exists_goodTestParam_for_coloring {M₀ : Set K}
    (hMix : ∀ (F : Finset ℕ) (c : ℕ → Bool),
      (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
      ∃ k ∈ M₀, (∀ i ∈ F, k ≠ markedPt i) ∧
        k ∈ closure {x : K | ∃ m ∉ F, c m = false ∧ markedPt m = x} ∧
        k ∈ closure {x : K | ∃ n ∉ F, c n = true ∧ markedPt n = x})
    (F : Finset ℕ) (c : ℕ → Bool)
    (h0 : ∃ m ∉ F, c m = false) (h1 : ∃ n ∉ F, c n = true) :
    ∃ p ∈ GoodTestParam M₀, (∀ m, pEll p m ∉ F) ∧
      ∀ (f : ZSpace → Bool), Continuous f → ¬(∀ m, f (ePt m) = c (pEll p m)) := by
  classical
  obtain ⟨k, hkM, hkF, hkCl0, hkCl1⟩ := hMix F c h0 h1
  let target : ℕ → Bool := fun n ↦
    if h : k ∈ D then !(c h.choose) else decide (n % 2 = 0)
  have hstep : ∀ (n : ℕ) (δ : ℝ), 0 < δ →
      ∃ r : ℕ, r ∉ F ∧ c r = target n ∧
        0 < distK (markedPt r) k ∧ distK (markedPt r) k < δ := by
    intro n δ hδ
    have hkCl : k ∈ closure {x : K | ∃ r ∉ F, c r = target n ∧ markedPt r = x} := by
      cases hb : target n
      · exact hkCl0
      · exact hkCl1
    have hball_o : IsOpen {x : K | distK x k < δ} :=
      isOpen_Iio.preimage (continuous_distK.comp (continuous_id.prodMk continuous_const))
    have hk_in : k ∈ {x : K | distK x k < δ} := by
      change distK k k < δ; rw [distK_self]; exact hδ
    obtain ⟨x, hxBall, r, hrF, hcr, rfl⟩ := mem_closure_iff.mp hkCl _ hball_o hk_in
    have hne : markedPt r ≠ k := by
      intro hEq
      by_cases hkD : k ∈ D
      · have hr_eq : r = hkD.choose := markedPt_injective (hEq.trans hkD.choose_spec.symm)
        have hb_eq : target n = !(c hkD.choose) := by simp only [target, hkD, ↓reduceDIte]
        rw [hr_eq, hb_eq] at hcr
        cases h : c hkD.choose <;> simp [h] at hcr
      · exact hkD ⟨r, hEq⟩
    exact ⟨r, hrF, hcr, distK_pos.mpr hne, hxBall⟩
  obtain ⟨idx, hnotF, hpos, hbound, hdec, hcol⟩ := exists_rapid_seq_in_closure target hstep
  -- Choose `z = bPt 0 0` if `k ∈ D`, or `z = fun _ ↦ false` if `k ∉ D`.
  by_cases hkD : k ∈ D
  · have hzD : bPt 0 0 ∈ BSet 0 ↔ k ∈ D := ⟨fun _ ↦ hkD, fun _ ↦ mem_range_self 0⟩
    obtain ⟨p, hpGood, hpZ_eq, hpK_eq, hpNotF, hpHit⟩ :=
      build_goodTestParam hkM hkF hzD hnotF hpos hbound hdec
    refine ⟨p, hpGood, hpNotF, fun f hf hmatch ↦ ?_⟩
    -- Apply Lemma 5(3) to `f` restricted to `∅ᶜ` at `0 : ℕ`!
    let f' : ↥((∅ : Set ZSpace)ᶜ) → Bool := fun z ↦ f z.val
    have hf' : Continuous f' := hf.comp continuous_subtypeVal
    obtain ⟨_, _, hstrip3⟩ := strip_coloring_detection finite_empty f' hf'
    obtain ⟨U, hUo, hb0U, hleft⟩ := hstrip3 0 (notMem_empty _)
    obtain ⟨w, hbw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hb0U
    obtain ⟨n, hn_ge, hbn_true⟩ := (twoSided_bPt 0 0).1 w.length
    obtain ⟨m, hm_u, hm_ell⟩ := hpHit n
    have hm_in_U : bPt 0 m ∈ U := hwU fun ⟨i, hi⟩ ↦ by
      have ⟨hagree, _⟩ := mem_cylinder_uWord_iff.mp hm_u
      rw [hagree i (lt_of_lt_of_le hi hn_ge)]
      exact hbw ⟨i, hi⟩
    have hm_lt : cantorLt (bPt 0 m) (bPt 0 0) := by
      have ⟨hagree, hne⟩ := mem_cylinder_uWord_iff.mp hm_u
      refine ⟨n, hagree, ?_, hbn_true⟩
      cases h : bPt 0 m n
      · rfl
      · exact absurd (h.trans hbn_true.symm) hne
    have hfeq : f (ePt m) = f (ePt 0) := hleft m hm_in_U hm_lt (notMem_empty _)
    rw [hmatch m, hmatch 0, hm_ell] at hfeq
    have hp0_eq : pEll p 0 = hkD.choose := by
      have h1 : evalTestMap p (bPt 0 0) = markedPt (pEll p 0) := hpGood.2.2.2.2.2.2.1 0
      rw [← hpZ_eq, evalTestMap_self, hpK_eq] at h1
      exact markedPt_injective (h1.symm.trans hkD.choose_spec.symm)
    have hcol_n : c (idx n) = !(c hkD.choose) := by
      have h1 := hcol n; simp only [target, hkD, ↓reduceDIte] at h1; exact h1
    rw [hp0_eq, hcol_n] at hfeq
    cases h : c hkD.choose <;> simp [h] at hfeq
  · let z₀ : Cantor := fun _ ↦ false
    have hz₀_notB : z₀ ∉ BSet 0 := by
      rintro ⟨m, hm⟩
      obtain ⟨k, _, hk⟩ := (twoSided_bPt 0 m).1 0
      have hbit := congrFun hm k
      rw [hk] at hbit
      exact absurd hbit (by decide)
    have hzD : z₀ ∈ BSet 0 ↔ k ∈ D := ⟨fun h ↦ absurd h hz₀_notB, fun h ↦ absurd h hkD⟩
    obtain ⟨p, hpGood, hpZ_eq, _, hpNotF, hpHit⟩ :=
      build_goodTestParam hkM hkF hzD hnotF hpos hbound hdec
    refine ⟨p, hpGood, hpNotF, fun f hf hmatch ↦ ?_⟩
    -- Apply Lemma 5(2) to `f` restricted to `∅ᶜ` at `z₀ ∉ BSet 0`!
    let f' : ↥((∅ : Set ZSpace)ᶜ) → Bool := fun z ↦ f z.val
    have hf' : Continuous f' := hf.comp continuous_subtypeVal
    obtain ⟨_, hstrip2, _⟩ := strip_coloring_detection finite_empty f' hf'
    obtain ⟨U, hUo, hz₀U, bconst, hconst⟩ := hstrip2 z₀ hz₀_notB
    obtain ⟨w, hzw, hwU⟩ := exists_cylinder_subset_of_isOpen hUo hz₀U
    let N := w.length
    obtain ⟨m₀, hm₀_u, hm₀_ell⟩ := hpHit (2 * N)
    obtain ⟨m₁, hm₁_u, hm₁_ell⟩ := hpHit (2 * N + 1)
    have hm₀_U : bPt 0 m₀ ∈ U := hwU fun ⟨i, hi⟩ ↦ by
      have ⟨hagree, _⟩ := mem_cylinder_uWord_iff.mp hm₀_u
      rw [hagree i (by omega)]; exact hzw ⟨i, hi⟩
    have hm₁_U : bPt 0 m₁ ∈ U := hwU fun ⟨i, hi⟩ ↦ by
      have ⟨hagree, _⟩ := mem_cylinder_uWord_iff.mp hm₁_u
      rw [hagree i (by omega)]; exact hzw ⟨i, hi⟩
    have h0' : f (ePt m₀) = bconst := hconst m₀ hm₀_U (notMem_empty _)
    have h1' : f (ePt m₁) = bconst := hconst m₁ hm₁_U (notMem_empty _)
    have hfeq : c (idx (2 * N)) = c (idx (2 * N + 1)) := by
      rw [← hm₀_ell, ← hm₁_ell, ← hmatch m₀, ← hmatch m₁, h0', h1']
    have hc0 : c (idx (2 * N)) = true := by
      have h1 := hcol (2 * N); simp only [target, hkD, ↓reduceDIte] at h1; simpa only [
          Nat.mul_mod_right, decide_true] using h1
    have hc1 : c (idx (2 * N + 1)) = false := by
      have h1 := hcol (2 * N + 1); simp only [target, hkD, ↓reduceDIte] at h1; simpa only [
          Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero, decide_false] using h1
    rw [hc0, hc1] at hfeq
    exact absurd hfeq (by decide)

/-! ### Lemma 6 (`family`): the zero-dimensional Polish test family -/

/-- The zero-dimensional Polish parameter space `Λ := (ℕ → ℕ) × ℕ`. -/
abbrev TestIndex := (ℕ → ℕ) × ℕ

/-- `TestIndex` is a Polish space. -/
instance instPolishSpaceTestIndex : PolishSpace TestIndex := ⟨⟩

/-- `TestIndex` is totally disconnected. -/
instance instTotallyDisconnectedSpaceTestIndex : TotallyDisconnectedSpace TestIndex :=
  inferInstance

/-- **Lemma 6 (`family`)** of Rodrigues: given `M₀ ⊆ K` from Proposition 4, there exist jointly
continuous embeddings `h_λ : Cantor → K` and continuous discrete label maps `ℓ_λ : ℕ → ℕ`
parametrized by the zero-dimensional Polish space `TestIndex := (ℕ → ℕ) × ℕ` satisfying (1)–(2). -/
theorem exists_test_family {M₀ : Set K} (hM₀ : AnalyticSet M₀)
    (hDyad : ∀ (x : Cantor) (q : DyadicPt),
      openChart (x, ⟨q.val, q.property.1, q.property.2.1⟩) ∈ M₀)
    (hMix : ∀ (F : Finset ℕ) (c : ℕ → Bool),
      (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
      ∃ k ∈ M₀, (∀ i ∈ F, k ≠ markedPt i) ∧
        k ∈ closure {x : K | ∃ m ∉ F, c m = false ∧ markedPt m = x} ∧
        k ∈ closure {x : K | ∃ n ∉ F, c n = true ∧ markedPt n = x}) :
    ∃ (h : TestIndex → Cantor → K) (ℓ : TestIndex → ℕ → ℕ),
      Continuous (fun q : TestIndex × Cantor ↦ h q.1 q.2) ∧
      (∀ m : ℕ, Continuous (fun lam : TestIndex ↦ ℓ lam m)) ∧
      (∀ lam : TestIndex, IsEmbedding (h lam) ∧
        range (h lam) ⊆ M₀ ∧
        (h lam) ⁻¹' D = BSet 0 ∧
        ∀ m : ℕ, h lam (bPt 0 m) = markedPt (ℓ lam m)) ∧
      (∀ (F : Finset ℕ) (c : ℕ → Bool),
        (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
        {lam : TestIndex | (∀ m, ℓ lam m ∉ F) ∧
          ∀ (f : ZSpace → Bool), Continuous f → ¬(∀ m, f (ePt m) = c (ℓ lam m))}.Infinite) := by
  have hne : (GoodTestParam M₀).Nonempty := by
    obtain ⟨p, hp, _⟩ := exists_goodTestParam_for_coloring hMix ∅ (fun n ↦ decide (n ≠ 0))
      ⟨0, Finset.notMem_empty 0, rfl⟩ ⟨1, Finset.notMem_empty 1, rfl⟩
    exact ⟨p, hp⟩
  have hAna : AnalyticSet (GoodTestParam M₀) := analyticSet_goodTestParam hM₀
  obtain ⟨β, _, _, fβ, hfβ_cont, hfβ_range⟩ :=
    analyticSet_iff_exists_polishSpace_range.mp hAna
  have hβ_ne : Nonempty β := by
    obtain ⟨p, hp⟩ := hne
    obtain ⟨b, _⟩ := hfβ_range.symm ▸ hp
    exact ⟨b⟩
  obtain ⟨sβ, hsβ_cont, hsβ_surj⟩ := PolishSpace.exists_nat_nat_continuous_surjective β
  let g : (ℕ → ℕ) → TestParam := fβ ∘ sβ
  have hg_cont : Continuous g := hfβ_cont.comp hsβ_cont
  have hg_range : range g = GoodTestParam M₀ := by
    rw [range_comp, hsβ_surj.range_eq, image_univ, hfβ_range]
  have hgood : ∀ lam : TestIndex, g lam.1 ∈ GoodTestParam M₀ := fun lam ↦
    hg_range ▸ mem_range_self lam.1
  refine ⟨fun lam x ↦ evalTestMap (g lam.1) x, fun lam m ↦ pEll (g lam.1) m, ?_, ?_, ?_, ?_⟩
  · exact continuous_evalTestMap_comp (hg_cont.comp continuous_fst) hgood
  · intro m
    have hpEll_m : Continuous (fun p : TestParam ↦ pEll p m) :=
      (continuous_apply m).comp (continuous_snd.comp (continuous_snd.comp
        (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))))
    exact hpEll_m.comp (hg_cont.comp continuous_fst)
  · intro lam
    have hcont_lam : Continuous (evalTestMap (g lam.1)) :=
      (continuous_evalTestMap_comp (hg_cont.comp continuous_fst) hgood).comp
        (continuous_const.prodMk continuous_id)
    have hinj_lam : Function.Injective (evalTestMap (g lam.1)) :=
      evalTestMap_injective (hgood lam)
    refine ⟨(hcont_lam.isClosedEmbedding hinj_lam).isEmbedding,
      fun _ ⟨x, hx⟩ ↦ hx ▸ evalTestMap_range_subset hDyad (hgood lam) x,
      evalTestMap_preimage_D (hgood lam),
      (hgood lam).2.2.2.2.2.2.1⟩
  · intro F c h0 h1
    obtain ⟨p, hpGood, hpNotF, hpNoF⟩ := exists_goodTestParam_for_coloring hMix F c h0 h1
    obtain ⟨a, ha⟩ := hg_range.symm ▸ hpGood
    have hinj : Function.Injective (fun k : ℕ ↦ ((a, k) : TestIndex)) :=
      fun _ _ hEq ↦ congrArg Prod.snd hEq
    refine Set.infinite_of_injective_forall_mem hinj fun k ↦ ?_
    simp only [mem_ofPred_eq, ha]
    exact ⟨hpNotF, hpNoF⟩

end TopologyByExample.PolishBiconnectedVL
