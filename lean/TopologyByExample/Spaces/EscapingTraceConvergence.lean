/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEmbedding

/-!
# Infinite sets of integers accumulate

Each designated infinite set converges to an old point or to its own
added limit. Every infinite set has infinite contact with one of these.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology Filter

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem support_converges (i : M.Index) (hi : (M.support i).Infinite) :
    ∃ y : M.Space, ∀ V ∈ 𝓝 y, ∀ᶠ n in atTop, n ∈ M.support i → added n ∈ V := by
  by_cases hp : ∃ x : X, (M.point i : Filter X) ≤ 𝓝 x
  · obtain ⟨x, hx⟩ := hp
    refine ⟨old x, fun V hv ↦ ?_⟩
    obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hv
    obtain ⟨j, k, hj, h⟩ := patch_of_open ho hu
    have hb : j.val ∈ M.point i := hx ((M.core.basis.isOpen j.property).mem_nhds hj)
    filter_upwards [eventually_ge_atTop k, M.decides i j] with n hn he
    exact fun hni ↦ hs (h (added_patch.mpr ⟨(he hni).mpr hb, hn⟩))
  let a : Subtype M.Escapes := ⟨i, hi, hp⟩
  refine ⟨limit a, fun V hv ↦ ?_⟩
  obtain ⟨U, hs, ho, hu⟩ := mem_nhds_iff.mp hv
  obtain ⟨k, hk⟩ := tail_of_open ho hu
  exact (eventually_ge_atTop k).mono fun n hn hni ↦ hs (hk (added_tail.mpr ⟨hni, hn⟩))

theorem accumulates (S : Set ℕ) (hs : S.Infinite) :
    ∃ y : M.Space, ∀ V ∈ 𝓝 y, {n ∈ S | added n ∈ V}.Infinite := by
  obtain ⟨i, hi⟩ := M.meets S hs
  obtain ⟨y, hy⟩ := M.support_converges i (hi.mono inter_subset_left)
  refine ⟨y, fun V hv ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hy V hv)
  refine (hi.sdiff (finite_Iio k)).mono ?_
  exact fun n hn ↦ ⟨hn.1.2, hk _ (not_lt.mp hn.2) hn.1.1⟩

end TopologyByExample.EscapingTraces.Data
