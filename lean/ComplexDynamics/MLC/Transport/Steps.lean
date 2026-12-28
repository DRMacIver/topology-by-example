/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Centre

@[expose] public section

/-! # Transport, Steps

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 11. Steps, (7.4), and the transitions from step to step -/

/-- the set `Π` of [Jas26b, 7.1] (as `MLC.Moving.Pi`) -/
noncomputable def Pi (c₈ : ℝ) (ζ : ℂ) (δ : ℝ) : Set ℂ := {μ | ‖μ‖ < 1 ∧ δ / 4 ≤ ‖1 - μ‖} ∪ ball ζ (c₈ * δ ^ 2)

/-- `H` is a *marked motion* over the step `φ` [Jas26b, 7.2] (as `MLC.Moving.Sat.MarkedOver`) -/
def Marked (O : Obj) (φ : ℂ → ℂ) (H : Motion) : Prop :=
  (∀ i, ∀ s ∈ ball (0 : ℂ) 1, H.H s (O.v i (φ 0)) = O.v i (φ s)) ∧ ∀ s ∈ ball (0 : ℂ) 1, ∀ x ∈ O.W (φ 0), H.H s x ∈ O.W (φ s)

lemma Carries.marked {O : Obj} {N M : ℕ} {φ : ℂ → ℂ} {H : Motion} (h : Carries O N M φ H) : Marked O φ H :=
  ⟨fun i s hs => h (.v i) s hs, fun s hs x hx => by
    obtain ⟨i, rfl⟩ := hx
    exact ⟨i, (h (.w i) s hs).symm⟩⟩

/-- the steps of [Jas26b, 7.2] (as `MLC.Moving.IsStep`, with `Dm` for `Sat.Dom K`): holomorphic maps of the disk into
`Dm ∖ {0}`, and the initial step `φ(s) = r_* s` -/
def IsStep (Dm : Set ℂ) (rs : ℝ) (φ : ℂ → ℂ) : Prop :=
  (DifferentiableOn ℂ φ (ball 0 1) ∧ ∀ s ∈ ball (0 : ℂ) 1, φ s ∈ Dm ∧ φ s ≠ 0) ∨ φ = fun s => (rs : ℂ) * s

/-- **(7.4)**, NEW, PROVED where used (`Transport.obj_eq74`): [Jas26b, Lemma 7.3(b)] at the vertex `α`, composed with the lift `h` (`π' ∘ h = H ∘ π`): for every step from
a point of `Π`, every marked motion over it, every `|s₁| ≤ 1/2` and `a ≥ 1`,
`H(π(𝔻_{a'})) ⊂ π'(𝔻_a)` and `H⁻¹(π'(𝔻_{a'})) ⊂ π(𝔻_a)`, `a' = (B_δ a)^{C_E}`. (`MLC.Moving.Sat.lemma_7_3` states it for the lift
`h`: `h(𝔻_{a'}) ⊂ 𝔻_a` and `h⁻¹(𝔻_{a'}) ⊂ 𝔻_a`.) -/
def Eq74 (O : Obj) (Dm P : Set ℂ) (rs Bδ : ℝ) (CE : ℕ) (πs : ℂ → ℂ → ℂ) : Prop :=
  ∀ φ : ℂ → ℂ, IsStep Dm rs φ → φ 0 ∈ P → ∀ H : Motion, Marked O φ H → ∀ s₁ : ℂ, ‖s₁‖ ≤ 1 / 2 → ∀ a : ℝ, 1 ≤ a →
    (∀ u ∈ Dk O.k ((Bδ * a) ^ CE), H.H s₁ (πs (φ 0) u) ∈ πs (φ s₁) '' Dk O.k a) ∧
    ∀ u ∈ Dk O.k ((Bδ * a) ^ CE), (H.H s₁).symm (πs (φ s₁) u) ∈ πs (φ 0) '' Dk O.k a

lemma IsStep.diff {Dm : Set ℂ} {rs : ℝ} {φ : ℂ → ℂ} (h : IsStep Dm rs φ) : DifferentiableOn ℂ φ (ball 0 1) := by
  rcases h with h | rfl
  · exact h.1
  · fun_prop

/-- **A transition, large `k`** [Jas26b, p. 60]: capture by `π(𝔻_{a'})` at the start of a step gives capture by `π(𝔻_{a'})` at
the end of the step, `m ≥ 4a'/(c₈δ²)` turns later. -/
theorem trans_large {O : Obj} {Dm P : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) (hS : Slodkowski) {rs : ℝ} {φ : ℂ → ℂ}
    (hst : IsStep Dm rs φ) (hφm : ∀ s ∈ ball (0 : ℂ) 1, φ s ∈ Dm) (hφ0 : φ 0 ∈ P) (hhalf : ∀ s ∈ ball (0 : ℂ) (1 / 2), φ s ∈ P)
    {πs Is : ℂ → ℂ → ℂ} {c₈ δ Bδ : ℝ} {CE : ℕ} (hc₈ : 0 < c₈) (hδ : 0 < δ) (hy : c₈ * δ ^ 2 / (2 * O.k) ≤ 1)
    (h73 : ∀ μ ∈ P, DiskAt O μ (πs μ) (Is μ) (Bδ ^ CE) (1 - c₈ * δ ^ 2 / (2 * O.k))) (h74 : Eq74 O Dm P rs Bδ CE πs)
    (hB : 0 ≤ Bδ) {a : ℝ} (ha1 : 1 ≤ a) (haCE : Bδ ^ CE ≤ a) (haa : a ≤ (Bδ * a) ^ CE) (ha'k : (Bδ * a) ^ CE ≤ O.k / 2)
    {s₁ : ℂ} (hs₁ : s₁ ∈ ball (0 : ℂ) (1 / 2)) {j m : ℕ} (hjm : j + m ≤ N) (hm : 4 * (Bδ * a) ^ CE / (c₈ * δ ^ 2) ≤ m)
    (hcap : Captures (O.F (φ 0)) O.n (O.α (φ 0)) (fun σ d => O.y σ d (φ 0)) (πs (φ 0) '' Dk O.k ((Bδ * a) ^ CE)) j
      (gOf O.k (πs (φ 0)) (Is (φ 0)) (Bδ ^ CE))) :
    Captures (O.F (φ s₁)) O.n (O.α (φ s₁)) (fun σ d => O.y σ d (φ s₁)) (πs (φ s₁) '' Dk O.k ((Bδ * a) ^ CE)) (j + m)
      (gOf O.k (πs (φ s₁)) (Is (φ s₁)) (Bδ ^ CE)) := by
  have hk : 0 < O.k := by have := B.two_le; omega
  have hk' : (0 : ℝ) < O.k := by exact_mod_cast hk
  obtain ⟨H, hH⟩ := B.exists_motion hS hst.diff hφm (M := 0) (by have := B.n_pos; nlinarith) (Or.inl rfl)
  have hmk := Carries.marked hH
  have hq0 : 0 ≤ 1 - c₈ * δ ^ 2 / (2 * O.k) := by linarith
  have hpos : 0 < c₈ * δ ^ 2 / (2 * O.k) := by positivity
  have hq1 : 1 - c₈ * δ ^ 2 / (2 * O.k) < 1 := by linarith
  have hCE0 : 0 ≤ Bδ ^ CE := by positivity
  have hak : a < O.k := by linarith
  have h1 := step_large B hN hst.diff hφm hH (ϖs := πs) (Is := Is) hq0 hq1 hCE0 haCE haa hak
    (fun s hs => h73 _ (hhalf s hs))
    (fun s hs u hu => (h74 φ hst hφ0 H hmk s (by rw [mem_ball_zero_iff] at hs; linarith) a ha1).1 u hu)
    (by omega) hcap s₁ hs₁
  exact disk_shrink B hN (hφm s₁ (half_sub hs₁)) hc₈ hδ hy (h73 _ (hhalf s₁ hs₁)) hCE0 haCE haa ha'k hjm hm h1

/-- the least distance from `α` to the marks `z_1, …, z_M` -/
noncomputable def rad (O : Obj) (M : ℕ) (μ : ℂ) : ℝ := ⨅ i : Fin M, ‖O.z (i + 1) μ - O.α μ‖

lemma rad_le (O : Obj) (M : ℕ) (μ : ℂ) {i : ℕ} (hi1 : 1 ≤ i) (hiM : i ≤ M) : rad O M μ ≤ ‖O.z i μ - O.α μ‖ := by
  have := ciInf_le (Set.finite_range fun i : Fin M => ‖O.z (i + 1) μ - O.α μ‖).bddBelow ⟨i - 1, by omega⟩
  simp only at this
  rwa [show i - 1 + 1 = i by omega] at this

lemma rad_eq (O : Obj) {M : ℕ} (hM : 1 ≤ M) (μ : ℂ) : ∃ i, 1 ≤ i ∧ i ≤ M ∧ rad O M μ = ‖O.z i μ - O.α μ‖ := by
  have : Nonempty (Fin M) := ⟨⟨0, hM⟩⟩
  obtain ⟨i, hi⟩ := exists_eq_ciInf_of_finite (f := fun i : Fin M => ‖O.z (i + 1) μ - O.α μ‖)
  exact ⟨i + 1, by omega, by have := i.2; omega, hi.symm⟩

lemma rad_pos (O : Obj) {M : ℕ} (hM : 1 ≤ M) {μ : ℂ} (h : ∀ i, 1 ≤ i → i ≤ M → O.z i μ ≠ O.α μ) : 0 < rad O M μ := by
  obtain ⟨i, h1, h2, h3⟩ := rad_eq O hM μ
  rw [h3]; exact norm_pos_iff.2 (sub_ne_zero.2 (h i h1 h2))

lemma rad_anti (O : Obj) {M M' : ℕ} (hM : 1 ≤ M) (hMM : M ≤ M') (μ : ℂ) : rad O M' μ ≤ rad O M μ := by
  obtain ⟨i, h1, h2, h3⟩ := rad_eq O hM μ
  rw [h3]; exact rad_le O M' μ h1 (h2.trans hMM)

/-- **the round disk exists** at every parameter where the marks `z_1, …, z_M` differ from `α` and (7.1) holds -/
lemma exists_round {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) {μ : ℂ} (hμ : μ ∈ Dm) {M : ℕ} (hM : O.n ≤ M)
    (hz : ∀ i, 1 ≤ i → i ≤ M → O.z i μ ≠ O.α μ) {y : ℝ} (h71 : ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - 2 * y) :
    ∃ g : ℂ → ℂ, RoundAt O μ M (rad O M μ) g y := by
  have hn := B.n_pos
  have hpos := rad_pos O (by omega) hz
  obtain ⟨g, h1, h2, h3⟩ := round_branch (c := O.ψ μ) (n := O.n) hpos (B.F_α hμ) (fun z hz l hl hln h => by
    have := rad_le O M μ hl (hln.trans hM)
    rw [mem_ball_iff_norm, h] at hz; unfold Obj.z at this; linarith)
  exact ⟨g, hpos, fun i h1 h2 => rad_le O M μ h1 h2, rad_eq O (by omega) μ, hM, h1, h2, h3, h71⟩

/-- **A transition, small `k`** [Jas26b, pp. 60-61]: capture by `D(α, x^E s)` at the start of a step gives capture by
`D(α, x^E s)` at the end of the step, `m` turns later, `(1 - y)^m x ≤ x^E`. -/
theorem trans_small {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) {E : ℝ}
    (hE : ∀ q : ℂ → ℂ, DifferentiableOn ℂ q (ball 0 1) → (∀ s ∈ ball (0 : ℂ) 1, q s ≠ 0 ∧ q s ≠ 1) → ∀ x : ℝ, 0 < x →
      x ≤ 1 / 3 → ‖q 0‖ ≤ x ^ E → ∀ s ∈ ball (0 : ℂ) (1 / 2), ‖q s‖ < x) (hE1 : 1 ≤ E)
    {φ : ℂ → ℂ} (hφ : DifferentiableOn ℂ φ (ball 0 1)) (hφm : ∀ s ∈ ball (0 : ℂ) 1, φ s ∈ Dm) {M : ℕ}
    (hM : M + (N + 2) * O.n ≤ 4 * N * O.n) (hzα : ∀ s ∈ ball (0 : ℂ) 1, ∀ i, 1 ≤ i → i ≤ M → O.z i (φ s) ≠ O.α (φ s))
    {g : ℂ → ℂ → ℂ} {y x : ℝ} (hround : ∀ s ∈ ball (0 : ℂ) (1 / 2), RoundAt O (φ s) M (rad O M (φ s)) (g (φ s)) y)
    (hy0 : 0 < y) (hy : y ≤ 1 / 2) (hx0 : 0 < x) (hx : x ≤ y / 4) {s₁ : ℂ} (hs₁ : s₁ ∈ ball (0 : ℂ) (1 / 2)) {j m : ℕ}
    (hjm : j + m ≤ N) (hm : (1 - y) ^ m * x ≤ x ^ E)
    (hcap : Captures (O.F (φ 0)) O.n (O.α (φ 0)) (fun σ d => O.y σ d (φ 0)) (ball (O.α (φ 0)) (x ^ E * rad O M (φ 0))) j
      (g (φ 0))) :
    Captures (O.F (φ s₁)) O.n (O.α (φ s₁)) (fun σ d => O.y σ d (φ s₁)) (ball (O.α (φ s₁)) (x ^ E * rad O M (φ s₁))) (j + m)
      (g (φ s₁)) := by
  have h1 := step_small B hN hE hφ hφm hM hzα hround hy0 hy hx0 hx (by omega) hcap s₁ hs₁
  have hx1 : x ≤ 1 := by linarith
  have hxE : x ^ E ≤ x := by
    calc x ^ E ≤ x ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_ge hx0 hx1 hE1
      _ = x := Real.rpow_one x
  exact round_shrink B hN (hφm s₁ (half_sub hs₁)) (hround s₁ hs₁) hy0 hy (Real.rpow_pos_of_pos hx0 E) hx hxE hjm hm h1

/-! ## 12. Chains of steps -/

/-- a chain of `K` steps `φ_0, …, φ_{K-1}`, each starting where the previous one ends: `φ_{i+1}(0) = φ_i(s_i)`,
`|s_i| < 1/2`, with the start of a further step `φ_K` at its end -/
structure Chain (Dm P : Set ℂ) (rs : ℝ) (K : ℕ) (φ : ℕ → ℂ → ℂ) (sq : ℕ → ℂ) : Prop where
  step : ∀ i, IsStep Dm rs (φ i)
  dom : ∀ i, ∀ s ∈ ball (0 : ℂ) 1, φ i s ∈ Dm
  half : ∀ i, ∀ s ∈ ball (0 : ℂ) (1 / 2), φ i s ∈ P
  sq_mem : ∀ i, sq i ∈ ball (0 : ℂ) (1 / 2)
  link : ∀ i < K, φ (i + 1) 0 = φ i (sq i)

lemma Chain.start {Dm P : Set ℂ} {rs : ℝ} {K : ℕ} {φ : ℕ → ℂ → ℂ} {sq : ℕ → ℂ} (C : Chain Dm P rs K φ sq) (i : ℕ) :
    φ i 0 ∈ P := C.half i 0 (mem_ball_self (by norm_num))

/-- **Lemma 12.4, the chain, large `k`**: `m` turns per step -/
theorem chain_large {O : Obj} {Dm P : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) (hS : Slodkowski) {rs : ℝ} {K : ℕ}
    {φ : ℕ → ℂ → ℂ} {sq : ℕ → ℂ} (C : Chain Dm P rs K φ sq)
    {πs Is : ℂ → ℂ → ℂ} {c₈ δ Bδ : ℝ} {CE : ℕ} (hc₈ : 0 < c₈) (hδ : 0 < δ) (hy : c₈ * δ ^ 2 / (2 * O.k) ≤ 1)
    (h73 : ∀ μ ∈ P, DiskAt O μ (πs μ) (Is μ) (Bδ ^ CE) (1 - c₈ * δ ^ 2 / (2 * O.k))) (h74 : Eq74 O Dm P rs Bδ CE πs)
    (hB : 0 ≤ Bδ) {a : ℝ} (ha1 : 1 ≤ a) (haCE : Bδ ^ CE ≤ a) (haa : a ≤ (Bδ * a) ^ CE) (ha'k : (Bδ * a) ^ CE ≤ O.k / 2)
    {j m : ℕ} (hjm : j + K * m ≤ N) (hm : 4 * (Bδ * a) ^ CE / (c₈ * δ ^ 2) ≤ m)
    (hcap : Captures (O.F (φ 0 0)) O.n (O.α (φ 0 0)) (fun σ d => O.y σ d (φ 0 0)) (πs (φ 0 0) '' Dk O.k ((Bδ * a) ^ CE)) j
      (gOf O.k (πs (φ 0 0)) (Is (φ 0 0)) (Bδ ^ CE))) :
    Captures (O.F (φ K 0)) O.n (O.α (φ K 0)) (fun σ d => O.y σ d (φ K 0)) (πs (φ K 0) '' Dk O.k ((Bδ * a) ^ CE)) (j + K * m)
      (gOf O.k (πs (φ K 0)) (Is (φ K 0)) (Bδ ^ CE)) := by
  have key : ∀ i ≤ K, Captures (O.F (φ i 0)) O.n (O.α (φ i 0)) (fun σ d => O.y σ d (φ i 0))
      (πs (φ i 0) '' Dk O.k ((Bδ * a) ^ CE)) (j + i * m) (gOf O.k (πs (φ i 0)) (Is (φ i 0)) (Bδ ^ CE)) := by
    intro i
    induction i with
    | zero => intro _; simpa using hcap
    | succ i ih =>
      intro hi
      have h1 := trans_large B hN hS (C.step i) (C.dom i) (C.start i) (C.half i) hc₈ hδ hy h73 h74 hB ha1 haCE haa ha'k
        (C.sq_mem i) (j := j + i * m) (m := m) (by nlinarith) hm (ih (by omega))
      rw [C.link i (by omega), show j + (i + 1) * m = j + i * m + m by ring]
      exact h1
  exact key K le_rfl

/-- **Lemma 12.4, the chain, small `k`**: the round disks `D(α, x^E s)`, `s` the least distance to `z_1, …, z_n`, and `m`
turns per step -/
theorem chain_small {O : Obj} {Dm P : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) {E : ℝ}
    (hE : ∀ q : ℂ → ℂ, DifferentiableOn ℂ q (ball 0 1) → (∀ s ∈ ball (0 : ℂ) 1, q s ≠ 0 ∧ q s ≠ 1) → ∀ x : ℝ, 0 < x →
      x ≤ 1 / 3 → ‖q 0‖ ≤ x ^ E → ∀ s ∈ ball (0 : ℂ) (1 / 2), ‖q s‖ < x) (hE1 : 1 ≤ E)
    {rs : ℝ} {K : ℕ} {φ : ℕ → ℂ → ℂ} {sq : ℕ → ℂ} (C : Chain Dm P rs K φ sq) {M : ℕ}
    (hM : M + (N + 2) * O.n ≤ 4 * N * O.n)
    (hzα : ∀ μ ∈ Dm, ∀ i, 1 ≤ i → i ≤ M → O.z i μ ≠ O.α μ)
    {g : ℂ → ℂ → ℂ} {y x : ℝ} (hround : ∀ μ ∈ P, RoundAt O μ M (rad O M μ) (g μ) y)
    (hy0 : 0 < y) (hy : y ≤ 1 / 2) (hx0 : 0 < x) (hx : x ≤ y / 4) {j m : ℕ}
    (hjm : j + K * m ≤ N) (hm : (1 - y) ^ m * x ≤ x ^ E)
    (hcap : Captures (O.F (φ 0 0)) O.n (O.α (φ 0 0)) (fun σ d => O.y σ d (φ 0 0)) (ball (O.α (φ 0 0)) (x ^ E * rad O M (φ 0 0))) j
      (g (φ 0 0))) :
    Captures (O.F (φ K 0)) O.n (O.α (φ K 0)) (fun σ d => O.y σ d (φ K 0)) (ball (O.α (φ K 0)) (x ^ E * rad O M (φ K 0)))
      (j + K * m) (g (φ K 0)) := by
  have key : ∀ i ≤ K, Captures (O.F (φ i 0)) O.n (O.α (φ i 0)) (fun σ d => O.y σ d (φ i 0))
      (ball (O.α (φ i 0)) (x ^ E * rad O M (φ i 0))) (j + i * m) (g (φ i 0)) := by
    intro i
    induction i with
    | zero => intro _; simpa using hcap
    | succ i ih =>
      intro hi
      have h1 := trans_small B hN hE hE1 (C.step i).diff (C.dom i) hM (fun s hs => hzα _ (C.dom i s hs))
        (fun s hs => hround _ (C.half i s hs)) hy0 hy hx0 hx (C.sq_mem i) (j := j + i * m) (m := m) (by nlinarith) hm
        (ih (by omega))
      rw [C.link i (by omega), show j + (i + 1) * m = j + i * m + m by ring]
      exact h1
  exact key K le_rfl

end MLC.Transport
