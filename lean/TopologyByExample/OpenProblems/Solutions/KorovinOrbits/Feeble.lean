/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.GridProperties

/-!
# Feeble compactness

A space is *feebly compact* if every sequence `U₀, U₁, …` of nonempty open sets has a point every
neighbourhood of which meets `Uₙ` for infinitely many `n`. This file proves that a feebly compact
space is pseudocompact (no separation axiom is needed) and that a countably compact space is
feebly compact. The library's `IsFeeblyCompact` (in `OpenProblems.RecentProgress3Part2`) is the
locally-finite formulation of the same notion; the two are not identified here.

## Main statements

* `KorovinOrbits.FeeblyCompact.pseudocompactSpace`: feebly compact spaces are pseudocompact.
* `KorovinOrbits.feeblyCompact_of_countablyCompactSpace`: countably compact spaces are feebly
  compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

variable {X : Type*} [TopologicalSpace X]

/-- A space is *feebly compact* if every sequence of nonempty open sets has a point each of whose
neighbourhoods meets infinitely many terms of the sequence. -/
def FeeblyCompact (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ x, ∀ V ∈ 𝓝 x, ∃ᶠ n in atTop, (V ∩ U n).Nonempty

/-- On a feebly compact space every continuous real function is bounded above. -/
theorem FeeblyCompact.bddAbove_range (h : FeeblyCompact X) {g : X → ℝ} (hg : Continuous g) :
    BddAbove (range g) := by
  by_contra hb
  have hne : ∀ n : ℕ, (g ⁻¹' Ioi (n : ℝ)).Nonempty := fun n ↦ by
    obtain ⟨_, ⟨y, rfl⟩, hy⟩ := not_bddAbove_iff.1 hb n
    exact ⟨y, hy⟩
  obtain ⟨x, hx⟩ := h _ (fun n ↦ isOpen_Ioi.preimage hg) hne
  have hV : g ⁻¹' Iio (g x + 1) ∈ 𝓝 x :=
    hg.continuousAt.preimage_mem_nhds (Iio_mem_nhds (lt_add_one _))
  obtain ⟨n, hn, z, hz1, hz2⟩ := frequently_atTop.1 (hx _ hV) (⌈g x⌉₊ + 1)
  have h1 : g x + 1 ≤ (n : ℝ) := by
    have := Nat.le_ceil (g x)
    have : ((⌈g x⌉₊ + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast hn
    push_cast at this
    linarith
  have h2 : g z < g x + 1 := hz1
  have h3 : (n : ℝ) < g z := hz2
  linarith

/-- A feebly compact space is pseudocompact. -/
theorem FeeblyCompact.pseudocompactSpace (h : FeeblyCompact X) : PseudocompactSpace X := by
  refine ⟨fun g ↦ ⟨h.bddAbove_range g.continuous, ?_⟩⟩
  obtain ⟨M, hM⟩ := h.bddAbove_range g.continuous.neg
  refine ⟨-M, ?_⟩
  rintro _ ⟨y, rfl⟩
  have : -g y ≤ M := hM ⟨y, rfl⟩
  linarith

/-- A countably compact space is feebly compact: a cluster point of a sequence `xₙ ∈ Uₙ` works. -/
theorem feeblyCompact_of_countablyCompactSpace [CountablyCompactSpace X] : FeeblyCompact X := by
  intro U _ hne
  choose x hx using hne
  obtain ⟨a, -, ha⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x (by simp)
  exact ⟨a, fun V hV ↦ (mapClusterPt_iff_frequently.1 ha V hV).mono fun n hn ↦ ⟨x n, hn, hx n⟩⟩

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits
