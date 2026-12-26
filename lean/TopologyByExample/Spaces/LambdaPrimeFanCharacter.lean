/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaPrimeFan
import all TopologyByExample.Spaces.LambdaPrimeFan

/-!
# Failure of first countability in a fan over an uncountable set

Every neighbourhood of the apex contains codes of balls covering Cantor
space except for finitely many points. Countably many neighbourhoods all
cover a common member of the uncountable set, while a neighbourhood may
require the balls to miss this point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Metric

namespace TopologyByExample.LambdaPrimeFan

open OpenProblems.Solutions.TbeOp0149 Point

attribute [local instance] metric

variable {H : Set Cantor}

private theorem small_cell {x b : Cantor} (h : x ≠ b) (n : ℕ) :
    ∃ p : Point H, x ∈ cell p ∧ b ∉ cell p ∧ radius p < 1 / ((n : ℝ) + 1) := by
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt
    (lt_min (half_pos (dist_pos.mpr h)) (show 0 < 1 / ((n : ℝ) + 1) by positivity))
  obtain ⟨m, hm⟩ := denseRange_iff.mp (denseRange_denseSeq Cantor) x
    (1 / ((k : ℝ) + 1)) (by positivity)
  refine ⟨ballCode m k, mem_ball.mpr hm, ?_, (lt_min_iff.mp hk).2⟩
  intro hb
  have h₁ := hm.trans (lt_min_iff.mp hk).1
  have h₂ : dist (denseSeq Cantor m) b < dist x b / 2 :=
    (mem_ball'.mp hb).trans (lt_min_iff.mp hk).1
  exact (dist_triangle _ _ _).not_gt ((add_lt_add h₁ h₂).trans_eq (add_halves _))

private theorem covers_cofinite {U : Set (Point H)} (hu : U ∈ 𝓝 apex) :
    {x : Cantor | ∀ p ∈ U, x ∉ cell p}.Finite := by
  by_contra hi
  let S := {x : Cantor | ∀ p ∈ U, x ∉ cell p}
  obtain ⟨b, _, hb⟩ := isCompact_univ.isCountablyCompact.exists_accPt_of_infinite
    (subset_univ S) hi
  have hcl : b ∈ closure (S \ {b}) := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨x, ⟨hx, hs⟩, hne⟩ := accPt_iff_nhds.mp hb _ hv
    exact ⟨x, hx, hs, hne⟩
  obtain ⟨x, hx, ht⟩ := mem_closure_iff_seq_limit.mp hcl
  choose p hp hn hr using fun n ↦ small_cell (H := H) (show x n ≠ b from (hx n).2) n
  have hs := shrink (fun n ↦ radius (p n)) hr
  have hc : Tendsto (centre ∘ p) atTop (𝓝 b) := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    filter_upwards [hs _ (half_pos hε), Metric.tendsto_nhds.mp ht _ (half_pos hε)] with n h₁ h₂
    exact (dist_triangle _ (x n) _).trans_lt
      ((add_lt_add ((mem_ball'.mp (hp n)).trans h₁) h₂).trans_eq (add_halves ε))
  have ha : Admissible p := by
    refine ⟨hs, fun y _ ↦ ?_⟩
    by_cases he : b = y
    · subst y
      exact Eventually.of_forall hn
    exact (avoid_closed hs hc isClosed_singleton he).mono fun n h ↦ h y rfl
  have hpu : ∀ᶠ n in atTop, p n ∈ U := ha.tendsto hu
  obtain ⟨n, hm⟩ := hpu.exists
  exact (hx n).1 (p n) hm (hp n)

/-- An uncountable set of tests precludes first countability at the apex. -/
theorem not_firstCountable (hh : ¬H.Countable) : ¬FirstCountableTopology (Point H) := by
  intro h
  obtain ⟨U, hu⟩ := (𝓝 (apex : Point H)).exists_antitone_basis
  have hc := countable_iUnion fun n ↦ (covers_cofinite (hu.mem n)).countable
  obtain ⟨x, hx, hn⟩ := not_subset.mp fun hs ↦ hh (hc.mono hs)
  let V : Set (Point H) := {p | x ∉ cell p}
  have ho : IsOpen V := fun _ _ ha ↦ ha.2 _ hx
  have hm : apex ∈ V := fun h ↦ dist_nonneg.not_gt (mem_ball.mp h)
  obtain ⟨n, _, hs⟩ := hu.toHasBasis.mem_iff.mp (ho.mem_nhds hm)
  exact hn (mem_iUnion.mpr ⟨n, fun _ hp ↦ hs hp⟩)

end TopologyByExample.LambdaPrimeFan
