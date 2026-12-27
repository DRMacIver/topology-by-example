/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.NormalFamilies

@[expose] public section

/-! # LemmaA2, Cycles

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 4. A cycle in the coordinates of its points -/

section one
variable {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p)

/-- The points `b_m` of the cycle, `m ∈ ℕ` read modulo `p`. -/
def pt (m : ℕ) : ℂ := B.b (m : ZMod p)

/-- The cycle as a set. -/
def pts : Set ℂ := range B.b

/-- The spacing `s_m = dist(b_m, B \ {b_m})`. -/
noncomputable def sp (m : ℕ) : ℝ := infDist (pt B m) (pts B \ {pt B m})

/-- `(f^m)'(b_0)`. -/
noncomputable def Dm (m : ℕ) : ℂ := deriv (f c)^[m] (pt B 0)

/-- `ℓ = b_j - b_0`. -/
def ell (j : ℕ) : ℂ := pt B j - pt B 0

/-- `ℓ_m = ℓ (f^m)'(b_0)`. -/
noncomputable def lm (j m : ℕ) : ℂ := ell B j * Dm B m

/-- `Ψ_m(x) = b_m + ℓ_m x`; `Ψ = Ψ_0`. -/
noncomputable def Psi (j m : ℕ) (x : ℂ) : ℂ := pt B m + lm B j m * x

/-- `Ψ_m⁻¹`. -/
noncomputable def PsiI (j m : ℕ) (z : ℂ) : ℂ := (z - pt B m) / lm B j m

/-- `T_m = Ψ_m⁻¹ ∘ f^m ∘ Ψ`. -/
noncomputable def TT (j m : ℕ) (x : ℂ) : ℂ := PsiI B j m ((f c)^[m] (Psi B j 0 x))

/-- The return in the coordinate of `b_0`, `G = Ψ⁻¹ ∘ f^p ∘ Ψ`. -/
noncomputable def GG (j : ℕ) (x : ℂ) : ℂ := PsiI B j 0 ((f c)^[p] (Psi B j 0 x))

lemma pt_mem (m : ℕ) : pt B m ∈ pts B := mem_range_self _

lemma exists_pt {z : ℂ} (hz : z ∈ pts B) : ∃ m < p, pt B m = z := by
  obtain ⟨i, rfl⟩ := hz
  exact ⟨i.val, ZMod.val_lt i, by rw [pt, ZMod.natCast_zmod_val]⟩

lemma iter_pt (m k : ℕ) : (f c)^[k] (pt B m) = pt B (m + k) := by
  rw [pt, B.iterate_b, pt, Nat.cast_add]

lemma pt_add_p (m : ℕ) : pt B (m + p) = pt B m := by simp [pt]

lemma pt_p : pt B p = pt B 0 := by simp [pt]

lemma pt_inj {m k : ℕ} (hm : m < p) (hk : k < p) (h : pt B m = pt B k) : m = k := by
  have := B.inj h
  rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt hm, Nat.mod_eq_of_lt hk] at this
  exact this

lemma pt_eq_iff {m k : ℕ} : pt B m = pt B k ↔ m % p = k % p := by
  rw [← ZMod.natCast_eq_natCast_iff']; exact B.inj.eq_iff

lemma pt_step (m : ℕ) : pt B (m + 1) = f c (pt B m) := by
  have := iter_pt B m 1; rw [← this]; rfl

lemma pts_finite : (pts B).Finite := finite_range _

lemma diff_iter (m : ℕ) : Differentiable ℂ (f c)^[m] := (Quad.differentiable_f c).iterate m

lemma Dm_eq (m : ℕ) : Dm B m = ∏ k ∈ Finset.range m, 2 * pt B k := by
  rw [Dm, (Quad.hasDerivAt_iterate c _ m).deriv]
  exact Finset.prod_congr rfl fun k _ => by rw [iter_pt, zero_add]

lemma Dm_zero : Dm B 0 = 1 := by simp [Dm_eq]

lemma Dm_p : Dm B p = B.mult := (B.hasDerivAt_return _).deriv

lemma Dm_ne (h : B.mult ≠ 0) (m : ℕ) : Dm B m ≠ 0 := by
  rw [Dm_eq]
  exact Finset.prod_ne_zero_iff.2 fun k _ => mul_ne_zero two_ne_zero (B.b_ne h _)

lemma lm_zero (j : ℕ) : lm B j 0 = ell B j := by rw [lm, Dm_zero, mul_one]

variable {j : ℕ}

lemma lm_ne (h : B.mult ≠ 0) (hj : ell B j ≠ 0) (m : ℕ) : lm B j m ≠ 0 := mul_ne_zero hj (Dm_ne B h m)

lemma Psi_PsiI (h : B.mult ≠ 0) (hj : ell B j ≠ 0) (m : ℕ) (z : ℂ) : Psi B j m (PsiI B j m z) = z := by
  rw [Psi, PsiI, mul_div_cancel₀ _ (lm_ne B h hj m)]; ring

lemma PsiI_Psi (h : B.mult ≠ 0) (hj : ell B j ≠ 0) (m : ℕ) (x : ℂ) : PsiI B j m (Psi B j m x) = x := by
  rw [PsiI, Psi, add_sub_cancel_left, mul_div_cancel_left₀ _ (lm_ne B h hj m)]

lemma PsiI_pt (m : ℕ) : PsiI B j m (pt B m) = 0 := by simp [PsiI]

lemma Psi_zero (m : ℕ) : Psi B j m 0 = pt B m := by simp [Psi]

lemma Psi_one : Psi B j 0 1 = pt B j := by rw [Psi, lm_zero, ell]; ring

lemma PsiI_sub (m : ℕ) (z w : ℂ) : PsiI B j m z - PsiI B j m w = (z - w) / lm B j m := by
  rw [PsiI, PsiI, ← sub_div]; congr 1; ring

lemma Psi_TT (h : B.mult ≠ 0) (hj : ell B j ≠ 0) (m : ℕ) (x : ℂ) :
    Psi B j m (TT B j m x) = (f c)^[m] (Psi B j 0 x) := Psi_PsiI B h hj m _

lemma Psi_GG (h : B.mult ≠ 0) (hj : ell B j ≠ 0) (x : ℂ) :
    Psi B j 0 (GG B j x) = (f c)^[p] (Psi B j 0 x) := Psi_PsiI B h hj 0 _

lemma differentiable_Psi (m : ℕ) : Differentiable ℂ (Psi B j m) := by unfold Psi; fun_prop

lemma differentiable_PsiI (m : ℕ) : Differentiable ℂ (PsiI B j m) := by
  unfold PsiI; exact (differentiable_id.sub_const _).div_const _

lemma differentiable_TT (m : ℕ) : Differentiable ℂ (TT B j m) :=
  (differentiable_PsiI B m).comp ((diff_iter m).comp (differentiable_Psi B 0))

lemma differentiable_GG : Differentiable ℂ (GG B j) :=
  (differentiable_PsiI B 0).comp ((diff_iter p).comp (differentiable_Psi B 0))

lemma TT_zero (m : ℕ) : TT B j m 0 = 0 := by
  rw [TT, Psi_zero, iter_pt, zero_add, PsiI_pt]

lemma deriv_TT (h : B.mult ≠ 0) (hj : ell B j ≠ 0) (m : ℕ) : deriv (TT B j m) 0 = 1 := by
  have h1 : HasDerivAt (Psi B j 0) (ell B j) 0 := by
    have : HasDerivAt (Psi B j 0) (lm B j 0 * 1) 0 :=
      ((hasDerivAt_id' (0 : ℂ)).const_mul (lm B j 0)).const_add (pt B 0)
    rwa [mul_one, lm_zero] at this
  have h2 : HasDerivAt (f c)^[m] (Dm B m) (Psi B j 0 0) := by
    rw [Psi_zero]; exact ((diff_iter m) _).hasDerivAt
  have h3 := ((h2.comp 0 h1).sub_const (pt B m)).div_const (lm B j m)
  have h4 : HasDerivAt (TT B j m) (Dm B m * ell B j / lm B j m) 0 := h3
  rw [h4.deriv, lm, mul_comm (Dm B m)]
  exact div_self (lm_ne B h hj m)

/-- `T_m` is injective where `G` is. -/
lemma TT_inj (h : B.mult ≠ 0) (hj : ell B j ≠ 0) {m : ℕ} (hm : m ≤ p) {S : Set ℂ} (hG : InjOn (GG B j) S) :
    InjOn (TT B j m) S := by
  intro x hx y hy hxy
  refine hG hx hy ?_
  have h1 : (f c)^[m] (Psi B j 0 x) = (f c)^[m] (Psi B j 0 y) := by
    rw [← Psi_TT B h hj, ← Psi_TT B h hj, hxy]
  have h2 : ∀ z, (f c)^[p] z = (f c)^[p - m] ((f c)^[m] z) := fun z => by
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel hm]
  rw [GG, GG, h2, h2, h1]

/-- **The bound behind (A.9)**: Koebe's growth theorem. -/
lemma TT_near (h : B.mult ≠ 0) (hj : ell B j ≠ 0) {m : ℕ} (hm : m ≤ p) {L : ℝ} (hL : 0 < L)
    (hG : InjOn (GG B j) (ball 0 L)) {x : ℂ} (hx : ‖x‖ < L / 2) : ‖TT B j m x - x‖ ≤ 10 * ‖x‖ ^ 2 / L := by
  have := Near.near_affine hL (differentiable_TT B m).differentiableOn (TT_inj B h hj hm hG) (TT_zero B m) hx
  rwa [deriv_TT B h hj, one_mul, norm_one, mul_one] at this

/-- One member of the sequence is `(L, ε)`-good: on the disk of radius `L`, `G` is injective, and `G` and all `T_m`,
`m ≤ p`, are within `ε` of the identity. -/
structure Good (j : ℕ) (L ε : ℝ) : Prop where
  mult_ne : B.mult ≠ 0
  ell_ne : ell B j ≠ 0
  inj : InjOn (GG B j) (ball 0 L)
  G_near : ∀ x : ℂ, ‖x‖ ≤ L → ‖GG B j x - x‖ ≤ ε
  T_near : ∀ m ≤ p, ∀ x : ℂ, ‖x‖ ≤ L → ‖TT B j m x - x‖ ≤ ε

/-- A holomorphic function within `1/2` of the identity on a larger disk is injective. -/
lemma inj_of_near {F : ℂ → ℂ} (hF : Differentiable ℂ F) {L : ℝ} (h : ∀ x : ℂ, ‖x‖ ≤ L + 1 → ‖F x - x‖ ≤ 1 / 2) :
    InjOn F (ball 0 L) := by
  have h1 : ∀ x ∈ ball (0 : ℂ) L, ‖deriv (fun x => F x - x) x‖ ≤ 1 / 2 := fun x hx => by
    have := norm_deriv_le_of_forall_mem_sphere_norm_le (f := fun x => F x - x) (c := x) (R := 1) one_pos
      ((hF.sub differentiable_id).diffContOnCl) (C := 1 / 2) fun w hw => h w (by
        rw [mem_ball_zero_iff] at hx
        rw [mem_sphere_iff_norm] at hw
        have := norm_add_le (w - x) x
        rw [sub_add_cancel] at this; linarith)
    simpa using this
  intro x hx y hy hxy
  have h2 := (convex_ball (0 : ℂ) L).norm_image_sub_le_of_norm_deriv_le (f := fun x => F x - x)
    (fun x _ => (hF x).sub differentiableAt_id) h1 hx hy
  have h3 : F y - y - (F x - x) = -(y - x) := by rw [hxy]; ring
  simp only [h3, norm_neg] at h2
  have h4 : ‖y - x‖ = 0 := le_antisymm (by linarith) (norm_nonneg _)
  exact (sub_eq_zero.1 (norm_eq_zero.1 h4)).symm

end one

/-- `F i → id` locally uniformly on the plane. -/
def ToId {ι : Type*} (l : Filter ι) (F : ι → ℂ → ℂ) : Prop :=
  ∀ R ε : ℝ, 0 < ε → ∀ᶠ i in l, ∀ x : ℂ, ‖x‖ ≤ R → ‖F i x - x‖ ≤ ε

lemma toId_of_idAt {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} (h : ∀ x, IdAt l F x) : ToId l F :=
  fun R ε hε => (IdAt.compact (isCompact_closedBall (0 : ℂ) R) (fun x _ => h x) hε).mono
    fun i hi x hx => hi x (by simpa using hx)

section seq
variable {ι : Type*} {l : Filter ι} {c : ι → ℂ} {p : ι → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ι → ℕ}

/-- **(A.9)** and its consequence: if `G → id` locally uniformly, the members of the sequence are eventually good. -/
theorem eventually_good (h0 : ∀ᶠ n in l, (B n).mult ≠ 0 ∧ ell (B n) (j n) ≠ 0)
    (hG : ToId l fun n => GG (B n) (j n)) (L : ℝ) {ε : ℝ} (hε : 0 < ε) : ∀ᶠ n in l, Good (B n) (j n) L ε := by
  set L₁ := max L 1
  have hL₁ : 1 ≤ L₁ := le_max_right _ _
  set L₂ := max (2 * L₁ + 1) (10 * L₁ ^ 2 / ε)
  have hL₂ : 2 * L₁ + 1 ≤ L₂ := le_max_left _ _
  have hL₃ : 10 * L₁ ^ 2 / ε ≤ L₂ := le_max_right _ _
  filter_upwards [h0, hG (L₂ + 1) (1 / 2) (by norm_num), hG L ε hε] with n ⟨h1, h2⟩ h3 h4
  have h5 := inj_of_near (differentiable_GG (B n)) h3
  have hLL : L ≤ L₁ := le_max_left _ _
  refine ⟨h1, h2, h5.mono (ball_subset_ball (by linarith)), h4, fun m hm x hx => ?_⟩
  refine (TT_near (B n) h1 h2 hm (by linarith) h5 (by linarith)).trans ?_
  rw [div_le_iff₀ (by linarith)]
  rw [div_le_iff₀ hε] at hL₃
  have : ‖x‖ ^ 2 ≤ L₁ ^ 2 := by gcongr; linarith
  linarith

end seq

section good
variable {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j : ℕ} {L ε : ℝ}

lemma Good.mono (g : Good B j L ε) {L' ε' : ℝ} (hL : L' ≤ L) (hε : ε ≤ ε') : Good B j L' ε' :=
  ⟨g.mult_ne, g.ell_ne, g.inj.mono (ball_subset_ball hL), fun x hx => (g.G_near x (hx.trans hL)).trans hε,
    fun m hm x hx => (g.T_near m hm x (hx.trans hL)).trans hε⟩

/-- `T_m` covers a slightly smaller disk. -/
lemma Good.surj (g : Good B j L ε) (hε : 0 < ε) {m : ℕ} (hm : m ≤ p) {y : ℂ} (hy : 2 * ‖y‖ + 3 * ε ≤ L) :
    ∃ x, TT B j m x = y ∧ ‖x - y‖ ≤ ε := by
  have hy0 := norm_nonneg y
  have hL : 0 < 2 * ‖y‖ + 3 * ε := by linarith
  have h1 : ball (TT B j m 0) ((2 * ‖y‖ + 2 * ε) / 2) ⊆ TT B j m '' closedBall 0 (2 * ‖y‖ + 3 * ε) := by
    refine (differentiable_TT B m).diffContOnCl.ball_subset_image_closedBall hL (fun z hz => ?_) ?_
    · rw [TT_zero, sub_zero]
      rw [mem_sphere_zero_iff_norm] at hz
      have h2 := g.T_near m hm z (by linarith)
      have h3 := norm_sub_norm_le z (TT B j m z)
      rw [norm_sub_rev] at h3; linarith
    · refine Eventually.frequently (f := 𝓝[≠] (0 : ℂ)) ?_ |>.filter_mono nhdsWithin_le_nhds
      have h2 : HasDerivAt (TT B j m) 1 0 := by
        have := (differentiable_TT B (j := j) m 0).hasDerivAt
        rwa [deriv_TT B g.mult_ne g.ell_ne] at this
      exact h2.eventually_ne one_ne_zero
  obtain ⟨x, hx, hxy⟩ := h1 (show y ∈ _ by rw [TT_zero, mem_ball_zero_iff]; linarith)
  refine ⟨x, hxy, ?_⟩
  rw [mem_closedBall_zero_iff] at hx
  rw [norm_sub_rev, ← hxy]
  exact g.T_near m hm x (by linarith)

/-- A point near `b_0` that `f^m` maps into the cycle belongs to the cycle. -/
lemma Good.mem_pts (g : Good B j L ε) {m : ℕ} (hm : m ≤ p) {x : ℂ} (hx : ‖x‖ < L) (hx' : ‖x‖ + ε < L)
    (h : (f c)^[m] (Psi B j 0 x) ∈ pts B) : Psi B j 0 x ∈ pts B ∧ GG B j x = x := by
  obtain ⟨k, -, hk⟩ := exists_pt B h
  have h1 : Psi B j 0 (GG B j x) = pt B (k + (p - m)) := by
    rw [Psi_GG B g.mult_ne g.ell_ne, ← iter_pt, hk, ← Function.iterate_add_apply, Nat.sub_add_cancel hm]
  have h2 : (f c)^[m] (Psi B j 0 (GG B j x)) = (f c)^[m] (Psi B j 0 x) := by
    rw [h1, iter_pt, show k + (p - m) + m = k + p by omega, pt_add_p, hk]
  have h3 : GG B j x = x := by
    refine TT_inj B g.mult_ne g.ell_ne hm g.inj ?_ (by simpa using hx) (by rw [TT, TT, h2])
    have := g.G_near x hx.le
    have h4 := norm_add_le (GG B j x - x) x
    rw [sub_add_cancel] at h4
    rw [mem_ball_zero_iff]; linarith
  rw [h3] at h1
  exact ⟨h1 ▸ pt_mem B _, h3⟩

end good

/-! ## 5. Lemma A.2(b) for one good member -/

section good
variable {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j : ℕ} {L ε R : ℝ}

/-- `b_0, b_j` is a closest pair of `B`. -/
def Closest (B : Cycle c p) (j : ℕ) : Prop := ∀ i k, i ≠ k → ‖ell B j‖ ≤ ‖B.b i - B.b k‖

lemma Closest.sep (hcl : Closest B j) {z w : ℂ} (hz : z ∈ pts B) (hw : w ∈ pts B) (h : z ≠ w) :
    ‖ell B j‖ ≤ ‖z - w‖ := by
  obtain ⟨i, rfl⟩ := hz
  obtain ⟨k, rfl⟩ := hw
  exact hcl i k fun hik => h (by rw [hik])

/-- Distinct marks have distance at least `1`. -/
lemma Closest.marks (hcl : Closest B j) (hj : ell B j ≠ 0) {z w : ℂ} (hz : z ∈ pts B) (hw : w ∈ pts B)
    (h : z ≠ w) : 1 ≤ ‖PsiI B j 0 z - PsiI B j 0 w‖ := by
  rw [PsiI_sub, lm_zero, norm_div, one_le_div (norm_pos_iff.2 hj)]
  exact hcl.sep hz hw h

lemma TT_mark (g : Good B j L ε) (m : ℕ) (w : ℂ) : TT B j m (PsiI B j 0 w) = PsiI B j m ((f c)^[m] w) := by
  rw [TT, Psi_PsiI B g.mult_ne g.ell_ne]

lemma iter_mem {w : ℂ} (hw : w ∈ pts B) (m : ℕ) : (f c)^[m] w ∈ pts B := by
  obtain ⟨k, -, rfl⟩ := exists_pt B hw
  rw [iter_pt]; exact pt_mem B _

/-- The points of `Ψ_m⁻¹(B)` in a disk are images under `T_m` of marks. -/
lemma Good.exists_mark (g : Good B j L ε) (hε : 0 < ε) {m : ℕ} (hm : m ≤ p) {z : ℂ} (hz : z ∈ pts B)
    (hR : 2 * ‖PsiI B j m z‖ + 3 * ε ≤ L) :
    ∃ w ∈ pts B, (f c)^[m] w = z ∧ GG B j (PsiI B j 0 w) = PsiI B j 0 w ∧ ‖PsiI B j 0 w - PsiI B j m z‖ ≤ ε := by
  obtain ⟨x, hx, hx'⟩ := g.surj hε hm hR
  have h1 : (f c)^[m] (Psi B j 0 x) = z := by
    rw [← Psi_TT B g.mult_ne g.ell_ne, hx, Psi_PsiI B g.mult_ne g.ell_ne]
  have h2 : ‖x‖ ≤ ‖PsiI B j m z‖ + ε := by
    have := norm_add_le (x - PsiI B j m z) (PsiI B j m z)
    rw [sub_add_cancel] at this; linarith
  have h0 := norm_nonneg (PsiI B j m z)
  obtain ⟨h3, h4⟩ := g.mem_pts hm (x := x) (by linarith) (by linarith) (h1 ▸ hz)
  refine ⟨_, h3, h1, ?_, ?_⟩ <;> rw [PsiI_Psi B g.mult_ne g.ell_ne]
  · exact h4
  · exact hx'

/-- Distinct points of `Ψ_m⁻¹(B)` in a disk have distance at least `1 - 2ε`. -/
lemma Good.sep (g : Good B j L ε) (hε : 0 < ε) (hcl : Closest B j) {m : ℕ} (hm : m ≤ p) {z w : ℂ}
    (hz : z ∈ pts B) (hw : w ∈ pts B) (hzw : z ≠ w)
    (hzR : 2 * ‖PsiI B j m z‖ + 3 * ε ≤ L) (hwR : 2 * ‖PsiI B j m w‖ + 3 * ε ≤ L) :
    1 - 2 * ε ≤ ‖PsiI B j m z - PsiI B j m w‖ := by
  obtain ⟨z', hz', rfl, -, h1⟩ := g.exists_mark hε hm hz hzR
  obtain ⟨w', hw', rfl, -, h2⟩ := g.exists_mark hε hm hw hwR
  have h3 := hcl.marks g.ell_ne hz' hw' fun h => hzw (by rw [h])
  set a := PsiI B j 0 z'
  set b := PsiI B j 0 w'
  set a' := PsiI B j m ((f c)^[m] z')
  set b' := PsiI B j m ((f c)^[m] w')
  have h4 : a - b = (a - a') + (a' - b') - (b - b') := by ring
  have h5 := norm_sub_le ((a - a') + (a' - b')) (b - b')
  have h6 := norm_add_le (a - a') (a' - b')
  rw [← h4] at h5; linarith

lemma norm_PsiI (m : ℕ) (z : ℂ) : ‖PsiI B j m z‖ = ‖z - pt B m‖ / ‖lm B j m‖ := norm_div _ _

lemma pt_add_ne (hj : ell B j ≠ 0) (m : ℕ) : pt B (m + j) ≠ pt B m := by
  intro h
  rw [pt, pt, Nat.cast_add] at h
  have h1 := B.inj h
  apply hj
  have h2 : (j : ZMod p) = 0 := by simpa using h1
  rw [ell, pt, pt, h2]; simp

/-- **Lemma A.2(b), first assertion** for one good member: `s_m / |ℓ_m|` is within `2ε` of `1`. -/
lemma Good.spacing (g : Good B j L ε) (hε : 0 < ε) (hcl : Closest B j) {m : ℕ} (hm : m ≤ p) (hL : 2 + 3 * ε ≤ L) :
    |sp B m / ‖lm B j m‖ - 1| ≤ 2 * ε := by
  have hl : 0 < ‖lm B j m‖ := norm_pos_iff.2 (lm_ne B g.mult_ne g.ell_ne m)
  have hmem : pt B (m + j) ∈ pts B \ {pt B m} := ⟨pt_mem B _, pt_add_ne g.ell_ne m⟩
  have h1 : sp B m ≤ (1 + ε) * ‖lm B j m‖ := by
    refine (infDist_le_dist_of_mem hmem).trans ?_
    have h2 : TT B j m 1 = PsiI B j m (pt B (m + j)) := by
      rw [TT, Psi_one, iter_pt, add_comm]
    have h3 := g.T_near m hm 1 (by rw [norm_one]; linarith)
    have h4 := norm_add_le (TT B j m 1 - 1) 1
    rw [sub_add_cancel, norm_one, h2, norm_PsiI, ← h2, div_le_iff₀ hl] at h4
    rw [dist_comm, dist_eq_norm]
    exact h4.trans (mul_le_mul_of_nonneg_right (by linarith) hl.le)
  have h2 : (1 - 2 * ε) * ‖lm B j m‖ ≤ sp B m := by
    refine (le_infDist ⟨_, hmem⟩).2 fun z ⟨hz, hz'⟩ => ?_
    rw [dist_comm, dist_eq_norm, ← le_div_iff₀ hl, ← norm_PsiI (B := B) (j := j)]
    rcases le_total ‖PsiI B j m z‖ 1 with h | h
    · have := g.sep hε hcl hm hz (pt_mem B m) hz' (by linarith) (by rw [PsiI_pt, norm_zero]; linarith)
      rwa [PsiI_pt, sub_zero] at this
    · linarith
  rw [abs_le]
  constructor
  · have := (le_div_iff₀ hl).2 h2; linarith
  · have := (div_le_iff₀ hl).2 h1; linarith

/-- **Lemma A.2(b), second assertion** for one good member. The index `m + m'` is reduced modulo `p`. -/
lemma Good.step (g : Good B j L ε) (hε : 0 < ε) {m m' : ℕ} (hm : m < p) (hm' : m' ≤ p) {y : ℂ}
    (hy : 2 * ‖y‖ + 3 * ε ≤ L) : ‖PsiI B j ((m + m') % p) ((f c)^[m'] (Psi B j m y)) - y‖ ≤ 3 * ε := by
  obtain ⟨x, rfl, hx⟩ := g.surj hε hm.le hy
  set y := TT B j m x
  have hy0 := norm_nonneg y
  have hx1 : ‖x‖ ≤ ‖y‖ + ε := by
    have := norm_add_le (x - y) y
    rw [sub_add_cancel] at this; linarith
  have h1 : (f c)^[m'] (Psi B j m y) = (f c)^[m' + m] (Psi B j 0 x) := by
    rw [Psi_TT B g.mult_ne g.ell_ne, ← Function.iterate_add_apply]
  rw [h1]
  rcases lt_or_ge (m + m') p with h | h
  · rw [Nat.mod_eq_of_lt h, add_comm m' m]
    have h2 := g.T_near (m + m') h.le x (by linarith)
    have h3 := norm_add_le (TT B j (m + m') x - x) (x - y)
    rw [sub_add_sub_cancel] at h3
    exact h3.trans (by linarith)
  · obtain ⟨q, hq⟩ := Nat.exists_eq_add_of_le h
    have hq' : q < p := by omega
    have h2 : (m + m') % p = q := by rw [hq, Nat.add_mod_left, Nat.mod_eq_of_lt hq']
    have h3 : (f c)^[m' + m] (Psi B j 0 x) = (f c)^[q] (Psi B j 0 (GG B j x)) := by
      rw [Psi_GG B g.mult_ne g.ell_ne, ← Function.iterate_add_apply]; congr 1; omega
    rw [h2, h3]
    have h4 := g.G_near x (by linarith)
    have h5 : ‖GG B j x‖ ≤ ‖x‖ + ε := by
      have := norm_add_le (GG B j x - x) x
      rw [sub_add_cancel] at this; linarith
    have h6 := g.T_near q hq'.le (GG B j x) (by linarith)
    have h7 : TT B j q (GG B j x) - y = (TT B j q (GG B j x) - GG B j x) + (GG B j x - x) + (x - y) := by ring
    change ‖TT B j q (GG B j x) - y‖ ≤ _
    rw [h7]
    exact norm_add₃_le.trans (by linarith)

/-- **Lemma A.2(b), last assertion** for one good member: `f^{m'}` is univalent on `D(b_m, R s_m)`. -/
lemma Good.univalent (g : Good B j L ε) (hε : 0 < ε) (hε' : ε ≤ 1 / 4) (hcl : Closest B j) {m m' : ℕ} (hm : m < p)
    (hm' : m' ≤ p) (hR : 0 ≤ R) (hL : 4 * R + 4 * ε + 2 ≤ L) :
    InjOn (f c)^[m'] (ball (pt B m) (R * sp B m)) := by
  have hl : 0 < ‖lm B j m‖ := norm_pos_iff.2 (lm_ne B g.mult_ne g.ell_ne m)
  have hs : sp B m ≤ 2 * ‖lm B j m‖ := by
    have := (abs_le.1 (g.spacing hε hcl hm.le (by linarith))).2
    have h2 : sp B m / ‖lm B j m‖ ≤ 2 := by linarith
    exact (div_le_iff₀ hl).1 h2
  have key : ∀ z ∈ ball (pt B m) (R * sp B m), ∃ x, (f c)^[m] (Psi B j 0 x) = z ∧ ‖x‖ + ε < L := fun z hz => by
    have h1 : ‖PsiI B j m z‖ ≤ 2 * R := by
      rw [norm_PsiI, div_le_iff₀ hl]
      rw [mem_ball_iff_norm] at hz
      nlinarith
    obtain ⟨x, hx, hx'⟩ := g.surj hε hm.le (y := PsiI B j m z) (by linarith)
    refine ⟨x, by rw [← Psi_TT B g.mult_ne g.ell_ne, hx, Psi_PsiI B g.mult_ne g.ell_ne], ?_⟩
    have := norm_add_le (x - PsiI B j m z) (PsiI B j m z)
    rw [sub_add_cancel] at this; linarith
  intro z hz w hw hzw
  obtain ⟨x, rfl, hx⟩ := key z hz
  obtain ⟨y, rfl, hy⟩ := key w hw
  suffices x = y by rw [this]
  rw [← Function.iterate_add_apply, ← Function.iterate_add_apply] at hzw
  have hxL : x ∈ ball (0 : ℂ) L := by rw [mem_ball_zero_iff]; linarith
  have hyL : y ∈ ball (0 : ℂ) L := by rw [mem_ball_zero_iff]; linarith
  have hGm : ∀ u : ℂ, ‖u‖ + ε < L → GG B j u ∈ ball (0 : ℂ) L := fun u hu => by
    have h1 := g.G_near u (by linarith)
    have := norm_add_le (GG B j u - u) u
    rw [sub_add_cancel] at this
    rw [mem_ball_zero_iff]; linarith
  rcases le_total (m' + m) p with h | h
  · exact TT_inj B g.mult_ne g.ell_ne h g.inj hxL hyL (by rw [TT, TT, hzw])
  · obtain ⟨q, hq⟩ := Nat.exists_eq_add_of_le h
    have h3 : ∀ u, (f c)^[m' + m] (Psi B j 0 u) = (f c)^[q] (Psi B j 0 (GG B j u)) := fun u => by
      rw [Psi_GG B g.mult_ne g.ell_ne, ← Function.iterate_add_apply]; congr 1; omega
    rw [h3, h3] at hzw
    exact g.inj hxL hyL (TT_inj B g.mult_ne g.ell_ne (show q ≤ p by omega) g.inj (hGm x hx) (hGm y hy)
      (by rw [TT, TT, hzw]))

end good

end MLC.Ident
