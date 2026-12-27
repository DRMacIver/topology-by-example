/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.BuG

@[expose] public section

/-! # Rounds, IV: all hypotheses of `rounds_arc` in one structure

`Rnds K b m`: one bush `X` with its `q` bushes `Y j`, their disks, and the chain of arcs. The critical petal is `-1`, the arc number `i` goes to the hole `-i`:
`i = 0` is the last arc `F^q δ` (to the hole `0`), `i = 1` is `F^(q-1) δ` (to the critical hole `-1`), …, `i = q` is `δ` itself (to the hole `0` again).
Fields: 1. the bush and its lift `G`; 2. the disks one level down (`Dsk`, `Link`, `PStep`); 3. the points `γ`, `β` of the arcs; 4. the turn.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real
open MLC.Funnel MLC.Cusp MLC.ArmLoop MLC.CoverFacts MLC.CanonProof MLC.Pt

noncomputable section
namespace MLC.Bus

structure Rnds (K : ℝ) (b : ℕ) (m : ℝ) where
  /- 1. the bush `X` in its disk -/
  q : ℕ
  [nz : NeZero q]
  X : Set ℂ
  Y : ZMod q → Set ℂ
  Q : ZMod q → Set ℂ
  h : ZMod q → ℝ
  P : ZMod q → ℂ → ℂ
  h₀ : ℝ
  P₀ : ℂ → ℂ
  p : ℂ → ℂ
  hX : ℝ
  R : ℂ → ℂ
  v : ℂ
  a : ℂ
  ι : ℂ → ℂ
  e : ℂ → ℂ
  hq : q ≤ b
  wd : Wd K X Y h P h₀ P₀ p hX R v a (-1) ι e
  ptl : Ptl X Y v (-1) ι Q
  G : ℂ → ℂ
  pr : ℂ → ℂ
  G_self : Self G
  G_zero : G 0 = 0
  pr_self : Self pr
  pr_zero : pr 0 = a
  G_eq : ∀ u, ‖u‖ < 1 → gg v (pr u) = p u ∧ p (G u) = ι (pr u)
  /- 2. the disks of the bushes `Y j`; `ρX`, `ρ j` = the maps of the disks to the plane, `F` = the dynamics -/
  D : ZMod q → Dsk K
  D_le : ∀ j, (D j).q ≤ b
  ρX : ℂ → ℂ
  ρ : ZMod q → ℂ → ℂ
  F : ℂ → ℂ
  F_diff : Differentiable ℂ F
  ρ_diff : ∀ j, DifferentiableOn ℂ (ρ j) (ball 0 1) ∧ ∀ x ∈ ball (0 : ℂ) 1, deriv (ρ j) x ≠ 0
  semi : ∀ x, ‖x‖ < 1 → ρX (gg v x) = F (ρX (ι x))
  ξ : ZMod q → ℂ → ℂ
  link : ∀ j, Link ρX (P j) (h j) (D j) (ρ j) (ξ j)
  G' : ZMod q → ℂ → ℂ
  pstep : ∀ j, PStep (D (j + 1)) (D j) (G' j)
  semi' : ∀ j u, ‖u‖ < 1 → F (ρ j ((D j).p (G' j u))) = ρ (j + 1) ((D (j + 1)).p u)
  /- 3. the arcs: `γ i`, `β i` = one point near the end of the arc number `i`, from both sides -/
  γ : ℕ → ℂ
  β : ℕ → ℂ
  γ_step : ∀ i < q, γ (i + 1) = G (γ i)
  β_step : ∀ i < q, β (i + 1) = G' (-((i + 1 : ℕ) : ZMod q)) (β i)
  syn : ∀ i ≤ q, ∃ A, CL Y Q h P p (-(i : ZMod q)) A ∧ ∃ w ∈ S (h (-(i : ZMod q))), A w = γ i ∧ (D (-(i : ZMod q))).R (ξ (-(i : ZMod q)) w) = (D (-(i : ZMod q))).p (β i)
  /- 4. the first arc and the turn -/
  A₀ : ℂ → ℂ
  B₀ : ℂ → ℂ
  A₀_cl : CL Y Q h P p 0 A₀
  B₀_side : Side (D 0) (h 0) (ξ 0) B₀
  start : ∃ w ∈ S (h 0), A₀ w = γ 0 ∧ B₀ w = β 0
  turn : ∃ w ∈ S (h 0), A₀ w = γ q ∧ ∃ y₀ ∈ ⋃ j, (D 0).Y j, ∃ N : ℂ → ℂ, DifferentiableOn ℂ N (ball 0 1) ∧ (∀ u ∈ ball (0 : ℂ) 1, exp (N u) = (D 0).p u - y₀) ∧ ‖N (β q) - N (B₀ w)‖ ≤ 2 * π * m

attribute [instance] Rnds.nz

/-- **the common marks**: for every arc of the cycle one point `y` at mid height of the annulus around the next bush, with a bounded path to it from `0` in the class of the arc and from the base point of the next bush -/
theorem Rnds.mark (K : ℝ) (b : ℕ) (m : ℝ) (hK : 0 < K) (hm : 0 ≤ m) : ∃ C : ℝ, ∀ T : Rnds K b m, ∀ i ≤ T.q, ∃ A B : ℂ → ℂ, CL T.Y T.Q T.h T.P T.p (-(i : ZMod T.q)) A ∧ Side (T.D (-(i : ZMod T.q))) (T.h (-(i : ZMod T.q))) (T.ξ (-(i : ZMod T.q))) B ∧
    (∃ w ∈ S (T.h (-(i : ZMod T.q))), A w = T.γ i ∧ B w = T.β i) ∧ ∃ y : ℂ, y.im = T.h (-(i : ZMod T.q)) / 2 ∧ dd 0 (A y) ≤ C ∧ dd 0 (B y) ≤ C := by
  obtain ⟨C, hC⟩ := rounds_arc b K m hK hm
  refine ⟨C, fun T => ?_⟩
  have e0 : -((0 : ℕ) : ZMod T.q) = 0 := by simp
  exact hC T.q T.X T.Y T.Q T.h T.P T.h₀ T.P₀ T.p T.hX T.R T.v T.a (-1) T.ι T.e T.hq T.wd T.ptl T.G T.pr T.G_self T.G_zero T.pr_self T.pr_zero T.G_eq T.D T.D_le T.ρX T.F T.ρ T.ξ T.G' T.link T.semi (fun j => ⟨T.pstep j, T.semi' j⟩) T.F_diff T.ρ_diff
    (fun i => -(i : ZMod T.q)) T.γ T.β (fun i => by push_cast; ring) (fun i hi => ⟨T.γ_step i hi, T.β_step i hi⟩) T.syn T.A₀ T.B₀ (by rw [e0]; exact T.A₀_cl) (by rw [e0]; exact T.B₀_side) (by rw [e0]; exact T.start) (by rw [e0]; exact T.turn)

end MLC.Bus
