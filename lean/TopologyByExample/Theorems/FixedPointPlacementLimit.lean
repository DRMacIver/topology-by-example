/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.UniformSpace.CompactConvergence
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# Passing from finite placement to an ambient homeomorphism

A homeomorphism admits finite placement at a given tolerance if it can be
adjusted within that tolerance to send any finite set near the compactum
into the target. Refining these tolerances geometrically gives a limit
homeomorphism carrying the entire compactum into the closed target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

variable {X : Type*} [MetricSpace X] [CompactSpace X]
local notation "E" => C(X, X) × C(X, X)

/-- A homeomorphism and its inverse as a pair of continuous maps. -/
@[expose] def mapPair (g : X ≃ₜ X) : E :=
  (⟨g, g.continuous⟩, ⟨g.symm, g.symm.continuous⟩)

theorem mapPair_dist_lt_iff {g h : X ≃ₜ X} {ε : ℝ} (hε : 0 < ε) :
    dist (mapPair g) (mapPair h) < ε ↔ (∀ x, dist (g x) (h x) < ε) ∧
      ∀ x, dist (g.symm x) (h.symm x) < ε := by
  rw [Prod.dist_eq, max_lt_iff, ContinuousMap.dist_lt_iff hε, ContinuousMap.dist_lt_iff hε]
  rfl

private theorem isClosed_range_mapPair : IsClosed (range (mapPair (X := X))) := by
  have he : range (mapPair (X := X)) =
      ⋂ x, {p : E | p.2 (p.1 x) = x} ∩ {p : E | p.1 (p.2 x) = x} := by
    ext p
    simp only [mem_inter_iff, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨g, rfl⟩
      exact fun x ↦ ⟨g.symm_apply_apply x, g.apply_symm_apply x⟩
    · intro hi
      let g : X ≃ₜ X :=
        { toFun := p.1
          invFun := p.2
          left_inv := fun x ↦ (hi x).1
          right_inv := fun x ↦ (hi x).2
          continuous_toFun := p.1.continuous
          continuous_invFun := p.2.continuous }
      exact ⟨g, rfl⟩
  rw [he]
  exact isClosed_iInter fun x ↦ IsClosed.inter
    (isClosed_eq (continuous_snd.eval (continuous_fst.eval_const x)) continuous_const)
    (isClosed_eq (continuous_fst.eval (continuous_snd.eval_const x)) continuous_const)

/-- One may place finite subsets near the given set inside the target by a
homeomorphism close to the prescribed one in both directions. -/
@[expose] def FinitePlacement (K P : Set X) (g : X ≃ₜ X) (ε : ℝ) : Prop :=
  ∃ U, IsOpen U ∧ K ⊆ U ∧ ∀ s : Set X, s.Finite →
    ∃ h : X ≃ₜ X, dist (mapPair h) (mapPair g) < ε ∧ MapsTo h (s ∩ U) P

/-- If finite placement can be refined at a cost bounded by twice the current
tolerance, there is a single homeomorphism realising the whole placement. -/
theorem FinitePlacement.limit {K P : Set X} (hp : IsClosed P)
    {g : X ≃ₜ X} {R : ℝ} (hR : 0 < R) (h : FinitePlacement K P g R)
    (href : ∀ ⦃f : X ≃ₜ X⦄ ⦃ε : ℝ⦄, 0 < ε → FinitePlacement K P f ε →
      ∀ ⦃δ : ℝ⦄, 0 < δ → ∃ q : X ≃ₜ X, dist (mapPair q) (mapPair f) < 2 * ε ∧
        FinitePlacement K P q δ) :
    ∃ ψ : X ≃ₜ X, MapsTo ψ K P := by
  let a (n : ℕ) := R * (1 / 2 : ℝ) ^ n
  have ha (n) : 0 < a n := by unfold a; positivity
  let A (n : ℕ) := {f : X ≃ₜ X // FinitePlacement K P f (a n)}
  have step (n : ℕ) (f : A n) : ∃ q : A (n + 1),
      dist (mapPair f.val) (mapPair q.val) ≤ (2 * R) * (1 / 2 : ℝ) ^ n := by
    obtain ⟨q, hq, hh⟩ := href (ha n) f.property (ha (n + 1))
    refine ⟨⟨q, hh⟩, ?_⟩
    rw [dist_comm, mul_assoc]
    exact hq.le
  choose advance hadv using step
  let F : ∀ n, A n := Nat.rec (motive := A) ⟨g, by simpa only [a, pow_zero, mul_one] using h⟩
    advance
  let G (n : ℕ) := mapPair (F n).val
  have hG : CauchySeq G := cauchySeq_of_le_geometric _ _ (half_lt_self one_pos)
    (fun n ↦ hadv n (F n))
  obtain ⟨p, hlim⟩ := cauchySeq_tendsto_of_complete hG
  have hr : p ∈ range (mapPair (X := X)) := isClosed_range_mapPair.mem_of_tendsto hlim
    (Eventually.of_forall fun n ↦ mem_range_self _)
  obtain ⟨ψ, rfl⟩ := hr
  have ha' : Tendsto a atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_const_nhds (x := R)).mul
      (tendsto_pow_atTop_nhds_zero_of_lt_one (half_pos one_pos).le (half_lt_self one_pos))
  refine ⟨ψ, fun x hx ↦ hp.closure_subset (Metric.mem_closure_iff.mpr fun ε hε ↦ ?_)⟩
  obtain ⟨n, h₁, h₂⟩ := ((ha'.eventually (gt_mem_nhds (half_pos hε))).and
    (hlim.eventually (ball_mem_nhds _ (half_pos hε)))).exists
  obtain ⟨U, -, hU, hmove⟩ := (F n).property
  obtain ⟨q, hq, hqp⟩ := hmove {x} (finite_singleton _)
  refine ⟨q x, hqp ⟨rfl, hU hx⟩, ?_⟩
  rw [dist_comm]
  have hd : dist (mapPair q) (mapPair ψ) < ε :=
    (dist_triangle _ (G n) _).trans_lt
      ((add_lt_add (hq.trans h₁) (mem_ball.mp h₂)).trans_eq (add_halves ε))
  exact ((mapPair_dist_lt_iff hε).mp hd).1 x

end TopologyByExample.FixedPointIndex
