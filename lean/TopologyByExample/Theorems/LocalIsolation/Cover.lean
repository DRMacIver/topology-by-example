/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Intervals
public import TopologyByExample.Theorems.LocalIsolation.Center
public import TopologyByExample.Theorems.LocalIsolation.Combine
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Small perturbations of a map whose fixed set lies on a line

Disjoint cubes covering the fixed set can be made sufficiently small
for the original map to have a coordinate expression on every closed
cube. A bound on their diameters controls the full isotopies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {m : ℕ} {X : Type} [MetricSpace X] {e : E m → X}
  {h : X ≃ₜ X} {ε : ℝ}

private theorem radius (he : IsOpenEmbedding e) {K : Set (E m)} (hk : IsCompact K)
    (hf : ∀ x ∈ K, h (e x) = e x) (hε : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ ∀ c, (K ∩ ball c r).Nonempty →
      (∀ z ∈ closedBall c r, h (e z) ∈ range e) ∧
      ∀ x ∈ e '' ball c r, ∀ y ∈ e '' ball c r, dist x y < ε := by
  obtain ⟨a, ha, hu⟩ := hk.exists_cthickening_subset_open
    (he.isOpen_range.preimage (h.continuous.comp he.continuous))
    (fun x hx ↦ show h (e x) ∈ range e by rw [hf x hx]; exact mem_range_self _)
  obtain ⟨b, hb, hb'⟩ := uniform_near_compact hk he.continuous (half_pos hε)
  obtain ⟨r, hr, hl⟩ := exists_between (half_pos (lt_min ha hb))
  refine ⟨r, hr, fun c hn ↦ ?_⟩
  obtain ⟨p, hp, hpc⟩ := hn
  have hd (x) (hx : x ∈ closedBall c r) : dist x p < min a b := by
    exact (dist_triangle_right _ _ c).trans_lt
      (by linarith [mem_ball.mp hpc, mem_closedBall.mp hx])
  refine ⟨fun z hz ↦ hu (mem_cthickening_of_dist_le _ p _ _ hp
    (lt_min_iff.mp (hd z hz)).1.le), ?_⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  have hub (x) (hx : x ∈ ball c r) : dist (e x) (e p) < ε / 2 :=
    hb' _ hp x (lt_min_iff.mp (hd x (ball_subset_closedBall hx))).2
  exact (dist_triangle_right _ _ (e p)).trans_lt
    ((add_lt_add (hub x hx) (hub y hy)).trans_eq (add_halves _))

/-- Perturb a homeomorphism on both sides by arbitrarily small isotopies,
isolating all fixed points while retaining the same chart. -/
theorem perturb [NeZero m] [CompactSpace X] (hw : Available m) (he : IsOpenEmbedding e)
    (hl : ∀ x, h x = x → CanLocalize h x) (hd : IsTotallyDisconnected {x | h x = x})
    (ha : ∀ x, h x = x → ∃ s : ℝ, e (0, s) = x) (hε : 0 < ε) :
    ∃ P Q : Isotopy X, (∀ t x, dist (P.map t x) x < ε) ∧
      (∀ t x, dist (Q.map t x) x < ε) ∧
      ∃ S, FiniteAffine (((P.map 1).trans h).trans (Q.map 1)) e S := by
  let F := {x | h x = x}
  let K := e ⁻¹' F
  have hr : F ⊆ range e := by
    intro x hx
    obtain ⟨s, hs⟩ := ha x hx
    exact ⟨_, hs⟩
  have heq : e '' K = F := image_preimage_eq_of_subset hr
  have hk : IsCompact K := he.isEmbedding.isCompact_iff.mpr
    (heq.symm ▸ (show IsCompact F from (isClosed_eq h.continuous continuous_id).isCompact))
  have ht : IsTotallyDisconnected K := he.isEmbedding.isTotallyDisconnected
    (heq.symm ▸ (show IsTotallyDisconnected F from hd))
  have haxis (x) (hx : x ∈ K) : x.1 = 0 := by
    obtain ⟨s, hs⟩ := ha (e x) hx
    exact congrArg Prod.fst (he.injective hs.symm)
  obtain ⟨r, h₀, hu⟩ := radius (h := h) he hk (fun _ hx ↦ hx) hε
  obtain ⟨s, c, hcov, hn, hc, hb, hdis⟩ := vertical_grid hk ht haxis h₀
  let U (i : ℤ) := e '' ball (c i) r
  apply assemble (U := U) he s hε (fun i ↦ he.isOpenMap _ isOpen_ball)
    (fun _ _ hij ↦ disjoint_image_of_injective he.injective (hdis hij))
    (fun i hi ↦ (hu _ (hn i hi)).2)
  · intro x hx
    obtain ⟨y, hy, rfl⟩ := heq.ge hx
    obtain ⟨i, hi, hy'⟩ := mem_iUnion₂.mp (hcov hy)
    exact mem_iUnion₂.mpr ⟨i, hi, mem_image_of_mem _ hy'⟩
  intro i hi
  obtain ⟨y, hy, hy'⟩ := hn i hi
  exact at_center hw he (hc i) ⟨y, hy', hy⟩ hl (hu _ (hn i hi)).1
    (fun z hz hz' ↦ ⟨hb i z hz' hz, haxis z hz'⟩)

assert_standard_axioms perturb

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
