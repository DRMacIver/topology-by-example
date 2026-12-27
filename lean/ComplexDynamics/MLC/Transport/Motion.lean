/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Lifting

@[expose] public section

/-! # Transport, Motion

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 5. Holomorphic motions and the objects of Section 12 -/

/-- a holomorphic motion of the plane over the unit disk (as in `MLC/MovingC.lean`) -/
structure Motion where
  H : ℂ → ℂ ≃ₜ ℂ
  start : ∀ z, H 0 z = z
  hol : ∀ z, DifferentiableOn ℂ (fun s => H s z) (ball 0 1)
  cont : ContinuousOn (fun p : ℂ × ℂ => H p.1 p.2) (ball 0 1 ×ˢ univ)
  cont_symm : ContinuousOn (fun p : ℂ × ℂ => (H p.1).symm p.2) (ball 0 1 ×ˢ univ)

/-- the constant motion -/
noncomputable def Motion.const : Motion where
  H _ := Homeomorph.refl ℂ
  start _ := rfl
  hol _ := differentiableOn_const _
  cont := continuous_snd.continuousOn
  cont_symm := continuous_snd.continuousOn

/-- PROVED (`Slod.transport`): Słodkowski's theorem [Sło91] (as `MLC.Moving.Slodkowski`). A holomorphic motion over the unit disk of any set
`S ⊂ ℂ` extends to a holomorphic motion of the plane. -/
def Slodkowski : Prop := ∀ (S : Set ℂ) (m : ℂ → ℂ → ℂ), (∀ p ∈ S, m 0 p = p) →
  (∀ p ∈ S, DifferentiableOn ℂ (fun s => m s p) (ball 0 1)) → (∀ s ∈ ball (0 : ℂ) 1, InjOn (m s) S) →
  ∃ M : Motion, ∀ s ∈ ball (0 : ℂ) 1, ∀ p ∈ S, M.H s p = m s p

lemma zero_D : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos

/-- Słodkowski's theorem for labelled points (as `MLC.Moving.labelled_motion`) -/
lemma labelled_motion (hS : Slodkowski) {ι : Type*} (p : ι → ℂ → ℂ) (hd : ∀ i, DifferentiableOn ℂ (p i) (ball 0 1))
    (heq : ∀ i j, ∀ s ∈ ball (0 : ℂ) 1, p i s = p j s → ∀ t ∈ ball (0 : ℂ) 1, p i t = p j t) :
    ∃ M : Motion, ∀ i, ∀ s ∈ ball (0 : ℂ) 1, M.H s (p i 0) = p i s := by
  classical
  have hlab : ∀ y ∈ range fun i => p i 0, ∃ i, p i 0 = y := fun y hy => hy
  rcases isEmpty_or_nonempty ι with h | h
  · exact ⟨Motion.const, fun i => h.elim i⟩
  choose! l hl using hlab
  obtain ⟨M, hM⟩ := hS (range fun i => p i 0) (fun s y => p (l y) s) hl (fun y _ => hd _) (fun s hs y hy y' hy' h => by
    rw [← hl y hy, ← hl y' hy']; exact heq _ _ s hs h 0 zero_D)
  exact ⟨M, fun i s hs => by rw [hM s hs _ ⟨i, rfl⟩]; exact heq _ _ 0 zero_D (hl _ ⟨i, rfl⟩) s hs⟩

/-- The objects of Section 12 for one satellite component `H`, as functions of the multiplier `μ`: the chart `ψ`, the labelled
cycle `w` of period `n = k n₋` (the set `W`), the labelled vertices `v` of period `n₋` (the set `𝒱`), the vertex `α = v 0`
next to the arm of the critical value basin, and the points `y σ d` of depth `d` of the rays `R^±` at `α`. -/
structure Obj where
  k : ℕ
  nm : ℕ
  ψ : ℂ → ℂ
  w : ℤ → ℂ → ℂ
  v : ℤ → ℂ → ℂ
  y : Bool → ℝ → ℂ → ℂ

namespace Obj
variable (O : Obj)

/-- the period `n` -/
def n : ℕ := O.k * O.nm
/-- the return `F = f^n` -/
def F (μ : ℂ) : ℂ → ℂ := (f (O.ψ μ))^[O.n]
/-- the marks `z_j = f^j(0)` -/
def z (j : ℕ) (μ : ℂ) : ℂ := (f (O.ψ μ))^[j] 0
/-- the vertex `α` -/
def α : ℂ → ℂ := O.v 0
/-- the cycle `W` -/
def W (μ : ℂ) : Set ℂ := range fun i => O.w i μ

end Obj

/-- The basic properties of the objects on the parameter set `Dm` (`= 𝔻 ∪ D(ζ, ϵ)` below), for rays down to depth
`D = (N + 2) n`; `N` is the number of the turns of Lemma 4.1 used, `j = 4N`.
* `w`, `v`: NEW, [Jas26b, Lemma 4.1(c) and Lemma 5.3(a)] (as `Sat.W_loc`, `Sat.V_*` in `MLC/Moving.lean`): the cycle `W` of
  period `n` and the vertices continue holomorphically, keep their labels, and are disjoint (they have periods `n` and `n₋`).
* `y`: ACCEPTED, Böttcher coordinates: `y σ d μ = β_c(exp(2^{-d} + 2πiϑ_σ))` with the Böttcher map `β_c` of `c = ψ(μ)`, which is
  holomorphic in both variables above the height of the critical point; `F(y(d + n)) = y(d)` as `2^n ϑ_σ = ϑ_σ`, `G_c(y(d)) = 2^{-d}`
  and the two angles differ. The angles `ϑ_±` and the fact that these are the rays `R^±` at the center enter only through
  Proposition 11.3 and Lemma 11.2(b) below.
* `orbit`: NEW, [Jas26b, Lemma 4.1(a),(b)] with `j = 4N` (proved as `MLC.FinOrb.section_4`, valid on `|μ| < 1 + ε_F/(4N)²`).
PROVED where used (`Transport.obj_basic`); the labels give the origin. -/
structure Basic (O : Obj) (Dm : Set ℂ) (N : ℕ) : Prop where
  two_le : 2 ≤ O.k
  nm_pos : 0 < O.nm
  ψ_diff : DifferentiableOn ℂ O.ψ Dm
  w_diff : ∀ i, DifferentiableOn ℂ (O.w i) Dm
  v_diff : ∀ i, DifferentiableOn ℂ (O.v i) Dm
  w_dyn : ∀ i, ∀ μ ∈ Dm, f (O.ψ μ) (O.w i μ) = O.w (i + 1) μ
  w_per : ∀ i, O.w (i + O.n) = O.w i
  v_dyn : ∀ i, ∀ μ ∈ Dm, f (O.ψ μ) (O.v i μ) = O.v (i + 1) μ
  v_per : ∀ i, O.v (i + O.nm) = O.v i
  w_inj : ∀ i j, ∀ μ ∈ Dm, O.w i μ = O.w j μ → ∀ μ' ∈ Dm, O.w i μ' = O.w j μ'
  v_inj : ∀ i j, ∀ μ ∈ Dm, O.v i μ = O.v j μ → ∀ μ' ∈ Dm, O.v i μ' = O.v j μ'
  wv : ∀ i j, ∀ μ ∈ Dm, O.w i μ ≠ O.v j μ
  y_diff : ∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), DifferentiableOn ℂ (O.y σ d) Dm
  y_cont : ∀ σ, ∀ μ ∈ Dm, ContinuousOn (fun d => O.y σ d μ) (Icc 0 ((N + 2) * O.n : ℕ))
  y_back : ∀ σ (d : ℝ), ∀ μ ∈ Dm, 0 ≤ d → d + O.n ≤ (((N + 2) * O.n : ℕ) : ℝ) → O.F μ (O.y σ (d + O.n) μ) = O.y σ d μ
  y_Gr : ∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), ∀ μ ∈ Dm, Gr (O.ψ μ) (O.y σ d μ) = (2 : ℝ) ^ (-d)
  y_inj : ∀ σ σ' d, ∀ μ ∈ Dm, O.y σ d μ = O.y σ' d μ → σ = σ'
  orbit_Gr : ∀ μ ∈ Dm, Gr (O.ψ μ) 0 < ((2 : ℝ) ^ (4 * N * O.n))⁻¹
  orbit_inj : ∀ μ ∈ Dm, μ ≠ 0 → InjOn (fun i : ℕ => O.z i μ) (Iic (4 * N * O.n))

/-- points of cycles have height `0` -/
lemma Gr_periodic {c z : ℂ} {m : ℕ} (hm : 0 < m) (h : (f c)^[m] z = z) : Gr c z = 0 := by
  have h1 := Gr_iter c z m
  rw [h] at h1
  have h2 : (1 : ℝ) < 2 ^ m := one_lt_pow₀ (by norm_num) hm.ne'
  nlinarith [Gr_nonneg c z]

namespace Basic
variable {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N)
include B

lemma n_pos : 0 < O.n := Nat.mul_pos (by have := B.two_le; omega) B.nm_pos

lemma w_iter (i : ℤ) (j : ℕ) {μ : ℂ} (hμ : μ ∈ Dm) : (f (O.ψ μ))^[j] (O.w i μ) = O.w (i + j) μ := by
  induction j with
  | zero => simp
  | succ j ih => rw [Function.iterate_succ_apply', ih, B.w_dyn _ _ hμ]; push_cast; rw [add_assoc]

lemma v_iter (i : ℤ) (j : ℕ) {μ : ℂ} (hμ : μ ∈ Dm) : (f (O.ψ μ))^[j] (O.v i μ) = O.v (i + j) μ := by
  induction j with
  | zero => simp
  | succ j ih => rw [Function.iterate_succ_apply', ih, B.v_dyn _ _ hμ]; push_cast; rw [add_assoc]

lemma v_per_mul (i : ℤ) (m : ℕ) : O.v (i + (m * O.nm : ℕ)) = O.v i := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [show i + (((m + 1) * O.nm : ℕ) : ℤ) = (i + (m * O.nm : ℕ)) + O.nm by push_cast; ring, B.v_per, ih]

/-- the vertex is fixed by `F` -/
lemma F_α {μ : ℂ} (hμ : μ ∈ Dm) : O.F μ (O.α μ) = O.α μ := by
  unfold Obj.F Obj.α
  rw [B.v_iter 0 O.n hμ]; exact congrFun (B.v_per_mul 0 O.k) μ

lemma Gr_w (i : ℤ) {μ : ℂ} (hμ : μ ∈ Dm) : Gr (O.ψ μ) (O.w i μ) = 0 :=
  Gr_periodic B.n_pos (by rw [B.w_iter i O.n hμ, B.w_per])

lemma Gr_v (i : ℤ) {μ : ℂ} (hμ : μ ∈ Dm) : Gr (O.ψ μ) (O.v i μ) = 0 :=
  Gr_periodic B.nm_pos (by rw [B.v_iter i O.nm hμ, B.v_per])

lemma y_Gr_pos {σ : Bool} {d : ℝ} (hd : d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ)) {μ : ℂ} (hμ : μ ∈ Dm) :
    0 < Gr (O.ψ μ) (O.y σ d μ) := by rw [B.y_Gr σ d hd μ hμ]; positivity

lemma y_ne_w {σ : Bool} {d : ℝ} (hd : d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ)) {μ : ℂ} (hμ : μ ∈ Dm) (i : ℤ) :
    O.y σ d μ ≠ O.w i μ := fun h => by have := B.y_Gr_pos hd hμ (σ := σ); rw [h, B.Gr_w i hμ] at this; exact lt_irrefl _ this

lemma y_ne_v {σ : Bool} {d : ℝ} (hd : d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ)) {μ : ℂ} (hμ : μ ∈ Dm) (i : ℤ) :
    O.y σ d μ ≠ O.v i μ := fun h => by have := B.y_Gr_pos hd hμ (σ := σ); rw [h, B.Gr_v i hμ] at this; exact lt_irrefl _ this

/-- the heights of the marks: `G_c(z_j) = 2^j G_c(0) < 2^{-(N+2)n} ≤ 2^{-d}` for `j + (N + 2)n ≤ 4Nn` -/
lemma z_Gr_lt {j : ℕ} (hj : j + (N + 2) * O.n ≤ 4 * N * O.n) {d : ℝ} (hd : d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ)) {μ : ℂ}
    (hμ : μ ∈ Dm) : Gr (O.ψ μ) (O.z j μ) < (2 : ℝ) ^ (-d) := by
  unfold Obj.z
  rw [Gr_iter]
  have h1 := B.orbit_Gr μ hμ
  have h2 : (2 : ℝ) ^ j * ((2 : ℝ) ^ (4 * N * O.n))⁻¹ ≤ (2 : ℝ) ^ (-d) := by
    rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_neg (by norm_num), ← Real.rpow_add (by norm_num)]
    refine Real.rpow_le_rpow_of_exponent_le (by norm_num) ?_
    have := hd.2
    have h3 : ((j : ℕ) : ℝ) + ((N + 2) * O.n : ℕ) ≤ ((4 * N * O.n : ℕ) : ℝ) := by exact_mod_cast hj
    push_cast at this h3 ⊢; linarith
  calc (2 : ℝ) ^ j * Gr (O.ψ μ) 0 < (2 : ℝ) ^ j * ((2 : ℝ) ^ (4 * N * O.n))⁻¹ := by gcongr
    _ ≤ _ := h2

lemma y_ne_z {σ : Bool} {d : ℝ} (hd : d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ)) {μ : ℂ} (hμ : μ ∈ Dm) {j : ℕ}
    (hj : j + (N + 2) * O.n ≤ 4 * N * O.n) : O.y σ d μ ≠ O.z j μ := fun h => by
  have := B.z_Gr_lt hj hd hμ
  rw [← h, B.y_Gr σ d hd μ hμ] at this; exact lt_irrefl _ this

/-- the marks avoid `W` [Jas26b, p. 58]: otherwise the orbit would repeat after `n` more steps -/
lemma z_ne_w {μ : ℂ} (hμ : μ ∈ Dm) (h0 : μ ≠ 0) {j : ℕ} (hj : j + O.n ≤ 4 * N * O.n) (i : ℤ) : O.z j μ ≠ O.w i μ := fun h => by
  have h1 : O.z (j + O.n) μ = O.z j μ := by
    unfold Obj.z at h ⊢
    rw [add_comm, Function.iterate_add_apply, h, B.w_iter i O.n hμ, B.w_per]
  have := B.orbit_inj μ hμ h0 (show j + O.n ∈ Iic (4 * N * O.n) from hj) (show j ∈ Iic (4 * N * O.n) by
    simp only [mem_Iic]; omega) h1
  have := B.n_pos; omega

lemma z_ne_v {μ : ℂ} (hμ : μ ∈ Dm) (h0 : μ ≠ 0) {j : ℕ} (hj : j + O.n ≤ 4 * N * O.n) (i : ℤ) : O.z j μ ≠ O.v i μ := fun h => by
  have h1 : O.z (j + O.nm) μ = O.z j μ := by
    unfold Obj.z at h ⊢
    rw [add_comm, Function.iterate_add_apply, h, B.v_iter i O.nm hμ, B.v_per]
  have hnm : O.nm ≤ O.n := Nat.le_mul_of_pos_left _ (by have := B.two_le; omega)
  have := B.orbit_inj μ hμ h0 (show j + O.nm ∈ Iic (4 * N * O.n) by simp only [mem_Iic]; omega)
    (show j ∈ Iic (4 * N * O.n) by simp only [mem_Iic]; omega) h1
  have := B.nm_pos; omega

lemma z_diff (j : ℕ) : DifferentiableOn ℂ (O.z j) Dm := by
  unfold Obj.z
  exact hol_iter B.ψ_diff (differentiableOn_const 0) j

/-- the rays are not critical values -/
lemma raysAt {μ : ℂ} (hμ : μ ∈ Dm) (hN : 1 ≤ N) :
    RaysAt (O.ψ μ) O.n (fun σ d => O.y σ d μ) ((N + 2) * O.n : ℕ) :=
  ⟨fun σ => B.y_cont σ μ hμ, fun σ d hd hdD => B.y_back σ d μ hμ hd hdD, fun σ d hd l hl hln => B.y_ne_z hd hμ (by
    have := B.n_pos
    have : (N + 2) * O.n + O.n ≤ 4 * N * O.n := by nlinarith
    nlinarith)⟩

end Basic

/-! ## 6. The marked motion over a step, carrying the arcs (and the marks) -/

/-- the labels moved over a step: `W`, `𝒱`, the arcs down to depth `(N + 2)n`, and `M` marks -/
inductive Lab (D : ℝ) (M : ℕ)
  | w (i : ℤ)
  | v (i : ℤ)
  | y (σ : Bool) (d : Icc (0 : ℝ) D)
  | z (j : Fin M)

/-- the labelled points as functions of the multiplier -/
noncomputable def Lab.val {D : ℝ} {M : ℕ} (O : Obj) : Lab D M → ℂ → ℂ
  | .w i => O.w i
  | .v i => O.v i
  | .y σ d => O.y σ d
  | .z j => O.z (j + 1)

namespace Basic
variable {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N)
include B

/-- distinct labels have distinct values, up to the periods -/
lemma lab_eq {M : ℕ} (hM : M + (N + 2) * O.n ≤ 4 * N * O.n) (a b : Lab ((N + 2) * O.n : ℕ) M) {μ : ℂ} (hμ : μ ∈ Dm)
    (h0 : M = 0 ∨ μ ≠ 0) (h : Lab.val O a μ = Lab.val O b μ) : ∀ μ' ∈ Dm, Lab.val O a μ' = Lab.val O b μ' := by
  have hn := B.n_pos
  have hzw : ∀ (j : Fin M) (i : ℤ), O.z (j + 1) μ ≠ O.w i μ := fun j i => by
    rcases h0 with h0 | h0
    · exact absurd j.2 (by omega)
    · exact B.z_ne_w hμ h0 (by have := j.2; nlinarith) i
  have hzv : ∀ (j : Fin M) (i : ℤ), O.z (j + 1) μ ≠ O.v i μ := fun j i => by
    rcases h0 with h0 | h0
    · exact absurd j.2 (by omega)
    · exact B.z_ne_v hμ h0 (by have := j.2; nlinarith) i
  have hzy : ∀ (j : Fin M) σ (d : Icc (0 : ℝ) ((N + 2) * O.n : ℕ)), O.z (j + 1) μ ≠ O.y σ d μ := fun j σ d h =>
    B.y_ne_z d.2 hμ (j := j + 1) (by have := j.2; omega) h.symm
  cases a with
  | w i => cases b with
    | w j => exact B.w_inj i j μ hμ h
    | v j => exact absurd h (B.wv i j μ hμ)
    | y σ d => exact absurd h.symm (B.y_ne_w d.2 hμ i)
    | z j => exact absurd h.symm (hzw j i)
  | v i => cases b with
    | w j => exact absurd h.symm (B.wv j i μ hμ)
    | v j => exact B.v_inj i j μ hμ h
    | y σ d => exact absurd h.symm (B.y_ne_v d.2 hμ i)
    | z j => exact absurd h.symm (hzv j i)
  | y σ d => cases b with
    | w j => exact absurd h (B.y_ne_w d.2 hμ j)
    | v j => exact absurd h (B.y_ne_v d.2 hμ j)
    | y σ' d' =>
      have hG := congrArg (Gr (O.ψ μ)) h
      simp only [Lab.val] at hG
      rw [B.y_Gr σ d d.2 μ hμ, B.y_Gr σ' d' d'.2 μ hμ] at hG
      have hdd : (d : ℝ) = d' := by
        exact neg_inj.mp ((Real.rpow_right_inj (by norm_num : (0 : ℝ) < 2) (by norm_num)).mp hG)

      have hd : d = d' := Subtype.ext hdd
      subst hd
      have := B.y_inj σ σ' d μ hμ h
      subst this
      exact fun _ _ => rfl
    | z j => exact absurd h.symm (hzy j σ d)
  | z i => cases b with
    | w j => exact absurd h (hzw i j)
    | v j => exact absurd h (hzv i j)
    | y σ d => exact absurd h (hzy i σ d)
    | z j =>
      rcases h0 with h0 | h0
      · exact absurd i.2 (by omega)
      have := B.orbit_inj μ hμ h0 (show (i : ℕ) + 1 ∈ Iic (4 * N * O.n) by simp only [mem_Iic]; have := i.2; nlinarith)
        (show (j : ℕ) + 1 ∈ Iic (4 * N * O.n) by simp only [mem_Iic]; have := j.2; nlinarith) h
      have hij : i = j := Fin.ext (by omega)
      subst hij
      exact fun _ _ => rfl

/-- **A marked motion over a step that carries the arcs of the rays and `M` marks** [Jas26b, pp. 60 and 61]: over every
holomorphic map `φ` of the disk into `Dm`, by Słodkowski's theorem. Marks are carried only off the center. -/
theorem exists_motion (hS : Slodkowski) {φ : ℂ → ℂ} (hφ : DifferentiableOn ℂ φ (ball 0 1)) (hφm : ∀ s ∈ ball (0 : ℂ) 1, φ s ∈ Dm)
    {M : ℕ} (hM : M + (N + 2) * O.n ≤ 4 * N * O.n) (h0 : M = 0 ∨ ∀ s ∈ ball (0 : ℂ) 1, φ s ≠ 0) :
    ∃ H : Motion, ∀ a : Lab ((N + 2) * O.n : ℕ) M, ∀ s ∈ ball (0 : ℂ) 1, H.H s (Lab.val O a (φ 0)) = Lab.val O a (φ s) := by
  have hd : ∀ a : Lab ((N + 2) * O.n : ℕ) M, DifferentiableOn ℂ (Lab.val O a) Dm := fun a => by
    cases a with
    | w i => exact B.w_diff i
    | v i => exact B.v_diff i
    | y σ d => exact B.y_diff σ d d.2
    | z j => exact B.z_diff _
  obtain ⟨H, hH⟩ := labelled_motion hS (fun a s => Lab.val O a (φ s)) (fun a => (hd a).comp hφ hφm)
    (fun a b s hs h t ht => B.lab_eq hM a b (hφm s hs) (h0.imp_right fun h => h s hs) h (φ t) (hφm t ht))
  exact ⟨H, hH⟩

end Basic

end MLC.Transport
