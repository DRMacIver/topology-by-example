/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Small
import all TopologyByExample.Theorems.AlphaTestKernel
import Mathlib.Topology.MetricSpace.Polish

/-!
# Shrinking a parameter patch while retaining a label

When no countable list of tests covers the family on a fixed region,
one can name a point of that region and take an arbitrarily small closed
patch, still without a countable cover, all of whose tests contain the
named point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.Alpha.Obstruction

variable {X P : Type*} [TopologicalSpace X] {x : X} {D Y : Set X}
  {K : Set P} {B : P → Set X}

/-- Restrict to a smaller parameter set. -/
theorem Covered.restrict {V : Set P} (h : Covered x D B Y K) (hs : V ⊆ K) :
    Covered x D B Y V := by
  obtain ⟨G, hg, hc, he⟩ := h
  exact ⟨G, hg, hc, hs.trans he⟩

private theorem kernel [TopologicalSpace P] [SecondCountableTopology P]
    (h : ¬ Covered x D B Y K) :
    ∃ p ∈ K, (Y ∩ B p).Nonempty ∧ ∀ V : Set P, IsOpen V → p ∈ V →
      ¬ Covered x D B Y (K ∩ V) := by
  let T := {V : Set P | IsOpen V ∧ Covered x D B Y (K ∩ V)}
  let G := ⋃₀ T
  have hg : Covered x D B Y (K ∩ G) := by
    obtain ⟨L, hc, hl, he⟩ := isOpen_sUnion_countable T fun V hv ↦ hv.1
    have he' : K ∩ G = ⋃₀ ((K ∩ ·) '' L) := by
      rw [show G = ⋃₀ L from he.symm]
      ext p
      simp only [mem_inter_iff, mem_sUnion, mem_image, exists_exists_and_eq_and,
        and_left_comm, exists_and_left]
    rw [he']
    refine Tests.countable_union (hc.image _) ?_
    rintro _ ⟨V, hv, rfl⟩
    exact (hl hv).2
  by_contra! hn
  obtain ⟨E, he, hc⟩ := covered_iff.mp hg
  apply h
  refine covered_iff.mpr ⟨E, he, fun p hp ↦ ?_⟩
  by_cases hem : (Y ∩ B p).Nonempty
  · obtain ⟨V, hv, hm, hc'⟩ := hn p hp hem
    exact hc p ⟨hp, V, ⟨hv, hc'⟩, hm⟩
  exact ⟨0, fun q hq ↦ (hem ⟨q, hq⟩).elim⟩

/-- Shrink to a closed patch labelled by a point of the region. -/
theorem shrink [MetricSpace P] [SecondCountableTopology P] (hs : Y ⊆ D)
    (ho : ∀ y ∈ D, IsOpen {p | y ∈ B p}) (hk : IsClosed K)
    (h : ¬ Covered x D B Y K) {ε : ℝ} (hε : 0 < ε) :
    ∃ d ∈ Y, ∃ L ⊆ K, IsClosed L ∧ L.Nonempty ∧ ¬ Covered x D B Y L ∧
      (∀ p ∈ L, d ∈ B p) ∧ ∀ p ∈ L, ∀ q ∈ L, dist p q < ε := by
  obtain ⟨p, hp, ⟨d, hd, hb⟩, he⟩ := kernel h
  have hn := ((ho d (hs hd)).inter isOpen_ball).mem_nhds
    (show p ∈ {q | d ∈ B q} ∩ ball p (ε / 2) from ⟨hb, mem_ball_self (half_pos hε)⟩)
  obtain ⟨δ, hδ, hsub⟩ := nhds_basis_closedBall.mem_iff.mp hn
  refine ⟨d, hd, K ∩ closedBall p δ, inter_subset_left, hk.inter isClosed_closedBall,
    ⟨p, hp, mem_closedBall_self hδ.le⟩, ?_, fun _ hq ↦ (hsub hq.2).1, ?_⟩
  · exact fun h ↦ he _ isOpen_ball (mem_ball_self hδ)
      (h.restrict (inter_subset_inter Subset.rfl ball_subset_closedBall))
  intro a ha b hb
  have h₁ := mem_ball.mp (hsub ha.2).2
  have h₂ := mem_ball.mp (hsub hb.2).2
  rw [dist_comm] at h₂
  exact (dist_triangle a p b).trans_lt ((add_lt_add h₁ h₂).trans_eq (add_halves ε))

end TopologyByExample.Alpha.Obstruction
