/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactIdealLayers
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactTraceSelection
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.IdealSelections
public import TopologyByExample.Theorems.PseudoRelative
import Mathlib.Tactic.TypeStar
import TopologyByExample.Theorems.ParacompactRelative
import all TopologyByExample.Theorems.LeafBundle027

/-!
# Relatively compact sets from a Markov k-Menger strategy

At each turn consider the points covered by the response to every possible
move. Each compact set is contained in one of the resulting sets, and any
open cover of the space covers each such set with finitely many members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A Markov k-Menger strategy gives a sequence of relatively compact
sets cofinal among the compact subsets, without separation assumptions. -/
theorem relative_cofinal (h : Wins .compact .fin .current X) :
    ∃ A : ℕ → Set X, (∀ n, WayBelowOpen (A n) univ) ∧
      ∀ K : Set X, IsCompact K → ∃ n, K ⊆ A n := by
  obtain ⟨F, he, hw⟩ := h.out
  let A (n : ℕ) := {x : X | ∀ U, Legal .compact U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  refine ⟨A, fun n ↦ ⟨subset_univ _, ?_⟩, ?_⟩
  · intro U ho hc
    by_cases hu : univ ∈ unions U
    · obtain ⟨V, hv, hf, hV⟩ := hu
      exact ⟨V, hv, hf, hV.symm ▸ subset_univ _⟩
    have hp : Legal .point U := by
      refine ⟨?_, ho, fun hn ↦ (hn rfl).elim, ?_⟩
      · by_contra hne
        exact hu ⟨U, Subset.rfl, by simp [not_nonempty_iff_eq_empty.mp hne],
          eq_univ_of_forall (fun x ↦ hc (mem_univ x))⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨u, hu', hx⟩ := hc (mem_univ x)
      exact ⟨u, hu', singleton_subset_iff.mpr hx⟩
    have hl := unions_legal (k := .compact) (fun _ hs ↦ hs) hp hu
    obtain ⟨hs, hf⟩ := (hw (fun _ ↦ unions U) (fun _ ↦ hl)).1 n
    obtain ⟨V, hv, hfin, hsub⟩ := flatten_finite hs hf
    exact ⟨V, hv, hfin, fun _ hx ↦ hsub (hx _ hl)⟩
  intro K hk
  by_contra! hn
  have miss (n : ℕ) : ∃ U, Legal .compact U ∧ ¬ K ⊆ ⋃₀ F (fun _ ↦ U) n := by
    by_contra! h'
    exact hn n fun _ hx U hu ↦ h' U hu hx
  choose U hu hbad using miss
  obtain ⟨u, hmem, hs⟩ := (hw U hu).2 K hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
  have heq := he U (fun _ ↦ U n) n fun _ hi ↦ congrArg U hi
  exact hbad n fun _ hx ↦ ⟨u, heq ▸ hn, hs hx⟩

end TopologyByExample.CoverGames

end

/-!
## Compact bounds from k-cover games

Combine the ideal of compact traces with compact coherence or pseudoradiality.
Under the two game hypotheses, any set way below the whole space is contained
in a compact set. This applies in particular to the cofinal family obtained
from a Markov strategy.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- If every infinite subsequence has an infinite part with a compact bound, the
entire sequence has a compact bound. -/
theorem compact_of_tall_traces (hm : Wins .compact .fin .history X)
    (hr : Wins .compact .one .sequence X) (f : ℕ → X)
    (ht : ∀ s : Set ℕ, s.Infinite → ∃ t ⊆ s, t.Infinite ∧ t ∈ compactTraces f) :
    ∃ C : Set X, IsCompact C ∧ range f ⊆ C := by
  obtain ⟨K, hsub, hher, hcov, hcl⟩ := ideal_layers hm f
  have hi : Ideals.IdealData (compactTraces f) K :=
    ⟨compactTraces.finite, compactTraces.mono, compactTraces.union,
      compactTraces.select hr, hsub, hher, hcov, hcl⟩
  obtain ⟨C, hc, hs⟩ := hi.univ ht
  exact ⟨C, hc, by rwa [image_univ] at hs⟩

/-- Every relatively compact subset is contained in a compact set. -/
def CompactBounds (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ B : Set X, WayBelowOpen B univ → ∃ K : Set X, IsCompact K ∧ B ⊆ K

namespace CompactBounds

/-- Pseudoradiality supplies convergent subsequences in relatively compact sets. -/
theorem of_pseudoradial [RadialMore.Pseudo X] (hm : Wins .compact .fin .history X)
    (hr : Wins .compact .one .sequence X) : CompactBounds X := by
  intro B hb
  refine compact_of_sequence_bounds hr.finite.countable fun f hf ↦
    compact_of_tall_traces hm hr f (compactTraces.tall hf ?_)
  intro g hg
  obtain ⟨x, _, hs⟩ := RadialMore.Pseudo.subsequence_of_wayBelow hb isOpen_univ
    (Eventually.of_forall hg)
  exact ⟨x, hs⟩

/-- Compact coherence supplies infinite compactly bounded sets of indices. -/
theorem of_kOne [CompactlyCoherentSpace X] (hm : Wins .compact .fin .history X)
    (hr : Wins .compact .one .sequence X) : CompactBounds X := by
  intro B hb
  exact compact_of_sequence_bounds hr.finite.countable fun f hf ↦
    compact_of_tall_traces hm hr f (compactTraces.tall_kOne hf hb)

variable (h : CompactBounds X)

include h in
/-- Enlarge a relatively compact neighbourhood to a compact one. -/
theorem localCompact [CoreCompactSpace X] : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  obtain ⟨K, hk, hs⟩ := h U hw
  exact ⟨K, hk, mem_of_superset (hu.mem_nhds hx) hs⟩

include h in
/-- Enlarge the members of a countable relatively compact cover. -/
theorem sigma [hs : SigmaRelative X] : SigmaCompactSpace X := by
  obtain ⟨s, hc, hr⟩ := hs.out
  choose K hk hsub using fun n ↦ h (s n) (wayBelowOpen_univ_of_relative (hr n))
  exact ⟨⟨K, hk, eq_univ_of_forall fun x ↦ iUnion_mono hsub (hc.ge (mem_univ x))⟩⟩

include h in
/-- Enlarge the cofinal family associated with a Markov strategy. -/
theorem hemi (hm : Wins .compact .fin .current X) : CompactTests.Hemicompact X := by
  obtain ⟨A, ha, hc⟩ := relative_cofinal hm
  choose K hk hsub using fun n ↦ h (A n) (ha n)
  refine ⟨K, hk, fun S hs ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc S hs
  exact ⟨n, hn.trans (hsub n)⟩

/-- Weak local compactness in a core compact k₁-space under the k-cover hypotheses. -/
theorem core_of_kOne [CompactlyCoherentSpace X] [CoreCompactSpace X]
    (hm : Wins .compact .fin .history X) (hr : Wins .compact .one .sequence X) :
    WeaklyLocallyCompactSpace X :=
  (of_kOne hm hr).localCompact

/-- σ-compactness in a σ-relatively compact k₁-space under the k-cover hypotheses. -/
theorem sigma_of_kOne [CompactlyCoherentSpace X] [SigmaRelative X]
    (hm : Wins .compact .fin .history X) (hr : Wins .compact .one .sequence X) :
    SigmaCompactSpace X :=
  (of_kOne hm hr).sigma

/-- Hemicompactness in a Markov k-Menger, k-Rothberger k₁-space. -/
theorem hemi_of_kOne [CompactlyCoherentSpace X]
    (hm : Wins .compact .fin .current X) (hr : Wins .compact .one .sequence X) :
    CompactTests.Hemicompact X :=
  (of_kOne hm.strategic hr).hemi hm

/-- Weak local compactness for core compact pseudoradial spaces under the k-cover hypotheses. -/
theorem core_of_pseudoradial [RadialMore.Pseudo X] [CoreCompactSpace X]
    (hm : Wins .compact .fin .history X) (hr : Wins .compact .one .sequence X) :
    WeaklyLocallyCompactSpace X :=
  (of_pseudoradial hm hr).localCompact

/-- σ-compactness for σ-relatively compact pseudoradial spaces under the k-cover hypotheses. -/
theorem sigma_of_pseudoradial [RadialMore.Pseudo X] [SigmaRelative X]
    (hm : Wins .compact .fin .history X) (hr : Wins .compact .one .sequence X) :
    SigmaCompactSpace X :=
  (of_pseudoradial hm hr).sigma

/-- Hemicompactness for pseudoradial Markov k-Menger, k-Rothberger spaces. -/
theorem hemi_of_pseudoradial [RadialMore.Pseudo X]
    (hm : Wins .compact .fin .current X) (hr : Wins .compact .one .sequence X) :
    CompactTests.Hemicompact X :=
  (of_pseudoradial hm.strategic hr).hemi hm

end CompactBounds

end TopologyByExample.CoverGames
