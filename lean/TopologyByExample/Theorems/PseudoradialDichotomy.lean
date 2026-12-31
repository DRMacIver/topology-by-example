/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ReapingGroupingDichotomy
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.CompactRadialOrbits
import Mathlib.Tactic.TypeStar

/-!
# Locally finite sets in countably tight pseudoradial spaces

A countable family of singleton closures meeting each compact set in just
finitely many members has closed union by pseudoradiality. Countable tightness
then yields local finiteness for arbitrary compact-finite sets. Thus the
P-ideal argument for relative compact exhaustions applies in these spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Filter

namespace TopologyByExample.CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] [RadialMore.Pseudo X]

/-- Countably many points of a compact-finite set have closed union of
singleton closures in a pseudoradial space. -/
theorem compactFinite.isClosed_of_pseudoradial {D : Set X} (h : D ∈ compactFinite X)
    (hc : D.Countable) : IsClosed (⋃ d ∈ D, closure ({d} : Set X)) := by
  rcases D.eq_empty_or_nonempty with rfl | hn
  · simp
  obtain ⟨f, hf⟩ := hc.exists_eq_range hn
  rw [hf, biUnion_range]
  apply CompactRadialOrbits.closed_of_countable_union _ (fun _ ↦ isClosed_closure)
  intro u x hu hx
  let K := insert x (range u)
  let E := D ∩ saturation K
  have he : E.Finite := h _ (IsCompact.saturation hx.isCompact_insert_range)
  have ht : IsClosed (⋃ d ∈ E, closure ({d} : Set X)) :=
    he.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hm (n : ℕ) : u n ∈ ⋃ d ∈ E, closure ({d} : Set X) := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu n)
    refine mem_iUnion₂.mpr ⟨f i, ⟨hf.symm ▸ mem_range_self i, ?_⟩, hi⟩
    exact mem_saturation_iff.mpr ⟨u n, Or.inr (mem_range_self n), hi⟩
  obtain ⟨d, hd, hdx⟩ := mem_iUnion₂.mp (ht.mem_of_tendsto hx (Eventually.of_forall hm))
  obtain ⟨i, rfl⟩ := hf ▸ hd.1
  exact mem_iUnion.mpr ⟨i, hdx⟩

variable [CountablyTightSpace X]

/-- Compact-finite sets in a countably tight pseudoradial space are locally finite. -/
theorem compactFinite.of_tight_pseudoradial : LocalFiniteness X := by
  intro D h x
  let E := D \ saturation {x}
  refine ⟨(closure E)ᶜ, isClosed_closure.isOpen_compl, ?_,
    (h _ (IsCompact.saturation (isCompact_singleton (x := x)))).subset ?_⟩
  · intro hx
    obtain ⟨A, ha, hc, hax⟩ := CountablyTightSpace.out _ _ hx
    have hu : A ∈ compactFinite X := fun K hk ↦
      (h K hk).subset (inter_subset_inter_left _ (ha.trans sdiff_subset))
    have hs : A ⊆ ⋃ a ∈ A, closure ({a} : Set X) :=
      fun a hA ↦ mem_iUnion₂.mpr ⟨a, hA, subset_closure rfl⟩
    obtain ⟨a, hA, hxa⟩ := mem_iUnion₂.mp
      (closure_minimal hs (isClosed_of_pseudoradial hu hc) hax)
    exact (ha hA).2 (mem_saturation_iff.mpr ⟨x, rfl, hxa⟩)
  intro a ha
  exact ⟨ha.1, by_contra fun hn ↦ ha.2 (subset_closure ⟨ha.1, hn⟩)⟩

/-- Under the joint principle, a countably tight pseudoradial k-Rothberger
space admits a Markov winning strategy in the Menger game. -/
theorem ReapingGroupingDichotomy.markov_of_tight_pseudoradial
    (hd : ReapingGroupingDichotomy.{u}) (h : Wins .compact .one .sequence X) :
    Wins .point .fin .current X := by
  have he := EventualCompactSelection.of_reaping_grouping hd.1 hd.2.1 h
  have : SigmaRelative X := he.sigmaRelative_of_localFiniteness
    compactFinite.of_tight_pseudoradial (hd.2.2 X)
  exact markov_of_sigmaRelative

end TopologyByExample.CoverGames
