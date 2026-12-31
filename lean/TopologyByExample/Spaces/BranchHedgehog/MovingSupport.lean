/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.MarkedExits

/-!
# Arms which can be moved inside compact-open tests

Choose sufficiently late tails on finitely many branches. All
but finitely many marked tests contain at least one corresponding
tip. Each chosen arm meets a prescribed compact set only at the
allowed small heights.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Binary

/-- A support from which to move tips to the zero branch. -/
structure Support (K : Set Space) (V : Set ℝ) where
  /-- The arms to be moved. -/
  arms : Set Word
  /-- The selected parameters. -/
  codes : Set Code
  /-- Only finitely many parameters are selected. -/
  finite : codes.Finite
  /-- The chosen arms meet the compact set only at allowed heights. -/
  small : ∀ w ∈ arms, ∀ t, arm w t ∈ K → t.val ∈ V
  /-- Some selected branch reads the full height on each chosen arm. -/
  visible : ∀ w ∈ arms, ∃ r ∈ codes, ∀ t, watch (parameter r) (arm w t) = t.val
  /-- No chosen arm lies along the zero branch. -/
  separate : ∀ w ∈ arms, w ∉ range (cut zeroBranch)
  /-- Every other marked test contains the tip of a chosen arm. -/
  hits : ∀ r ∉ codes, ∃ w ∈ arms, tip w ∈ markedTest r

theorem moving_support {K : Set Space} (hk : IsCompact K) {V : Set ℝ} (hv : V ∈ 𝓝 0) :
    Nonempty (Support K V) := by
  have h (r : Code) : ∃ n ≥ marker + 1, ∀ m ≥ n, ∀ t,
      arm (cut (parameter r) m) t ∈ K → t.val ∈ V := by
    obtain ⟨n, hn⟩ := eventually_atTop.mp (late_arms (full_parameter r) hk hv)
    exact ⟨_, le_max_right n _, fun m hm ↦ hn m ((le_max_left _ _).trans hm)⟩
  choose N hn ha using h
  choose U hu ho hm using fun r : Code ↦ mem_nhds_iff.mp (contact_above r (N r))
  obtain ⟨G, hg⟩ := isCompact_univ.elim_finite_subcover U ho
    (fun r _ ↦ mem_iUnion.mpr ⟨r, hm r⟩)
  let D := {w : Word | ∃ r ∈ G, ∃ m ≥ N r, cut (parameter r) m = w}
  refine ⟨⟨D, G, G.finite_toSet, ?_, ?_, ?_, ?_⟩⟩
  · rintro w ⟨r, _, m, hh, rfl⟩
    exact ha r m hh
  · rintro w ⟨r, hr, m, _, rfl⟩
    exact ⟨r, hr, full_parameter r m⟩
  · rintro w ⟨r, _, m, hh, rfl⟩
    exact marked_not_zero r ((hn r).trans hh)
  intro s hs
  obtain ⟨r, hr, hm'⟩ := mem_iUnion₂.mp (hg (mem_univ s))
  obtain ⟨m, hm, hx⟩ := hu r hm' (fun h ↦ hs (h.symm ▸ hr))
  exact ⟨_, ⟨r, hr, m, hm, rfl⟩, hx⟩

end Binary

end TopologyByExample.BranchHedgehog
