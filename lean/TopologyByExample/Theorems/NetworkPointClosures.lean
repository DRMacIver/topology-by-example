/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointCovering
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SigmaDiscreteCompact
import TopologyByExample.Theorems.TinyBundle028
import Mathlib.Tactic.TypeStar

/-!
# Point closures and countable metacompactness in σ-discrete spaces

A σ-locally finite network cuts each discrete layer into pieces including
all its singletons. For an increasing open cover, take the closures of
these pieces as soon as they fit inside a member of the cover. Local
finiteness gives a closed shrinking if every singleton closure is
countably compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [SigmaDiscreteSpace X]

/-- Countably compact point closures in a σ-discrete space are compact. -/
theorem compact_point_closures [CountablyMetacompactSpace X] (x : X) :
    IsCompact (closure ({x} : Set X)) := by
  have : CountablyCompactSpace (closure {x}) :=
    isCountablyCompact_iff_countablyCompactSpace.mp
      (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
  have : SigmaDiscreteSpace (closure {x}) :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  exact isCompact_iff_compactSpace.mpr compact_of_countablyCompact

variable [SigmaLocallyFiniteNetwork X]

/-- An increasing open cover can be shrunk using the network on each discrete layer. -/
theorem countablyMetacompact_of_point_closures
    (hc : ∀ x : X, IsCountablyCompact (closure ({x} : Set X))) :
    CountablyMetacompactSpace X := by
  classical
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  obtain ⟨D, hd, hi⟩ := SigmaDiscreteSpace.out (X := X)
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G hg ho he
  let F (n i k : ℕ) (b : B k) :=
    if closure (b.val ∩ D i) ⊆ G n then closure (b.val ∩ D i) else ∅
  let C (n : ℕ) := ⋃ i ∈ Iic n, ⋃ k ∈ Iic n, ⋃ b : B k, F n i k b
  refine ⟨C, fun n ↦ ?_, fun n ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · apply (finite_Iic n).isClosed_biUnion
    intro i _
    apply (finite_Iic n).isClosed_biUnion
    intro k _
    have hf : LocallyFinite (F n i k) := by
      refine (hl k).closure.subset fun b ↦ ?_
      unfold F
      split
      · exact closure_mono inter_subset_left
      exact empty_subset _
    apply hf.isClosed_iUnion
    intro b
    unfold F
    split
    · exact isClosed_closure
    exact isClosed_empty
  · refine iUnion₂_subset fun i _ ↦ iUnion₂_subset fun k _ ↦ iUnion_subset fun b ↦ ?_
    unfold F
    split
    · assumption
    exact empty_subset _
  · obtain ⟨n, hn⟩ := (hc x).elim_directed_cover G ho (he ▸ subset_univ _) hg.directed_le
    obtain ⟨i, hx⟩ := mem_iUnion.mp (hd ▸ mem_univ x)
    obtain ⟨U, hu, hd'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hi i) x hx
    obtain ⟨V, hv, hxv, hs⟩ := hb x U hu (show x ∈ U ∩ D i by rw [hd']; exact rfl).1
    obtain ⟨k, hk⟩ := mem_iUnion.mp hv
    have hv' : V ∩ D i = {x} :=
      Subset.antisymm ((inter_subset_inter_left _ hs).trans hd'.subset)
        (singleton_subset_iff.mpr ⟨hxv, hx⟩)
    let m := max n (max i k)
    refine mem_iUnion.mpr ⟨m, ?_⟩
    refine mem_iUnion₂.mpr ⟨i, show i ≤ m by unfold m; omega, ?_⟩
    refine mem_iUnion₂.mpr ⟨k, show k ≤ m by unfold m; omega, ?_⟩
    refine mem_iUnion.mpr ⟨⟨V, hk⟩, ?_⟩
    have hm : closure ({x} : Set X) ⊆ G m := hn.trans (hg (le_max_left _ _))
    simpa only [F, hv', ite_eq_left hm] using
      (subset_closure (mem_singleton x) : x ∈ closure ({x} : Set X))

/-- For σ-discrete spaces with σ-locally finite networks, compactness of
point closures characterises countable metacompactness. -/
theorem countablyMetacompact_iff :
    CountablyMetacompactSpace X ↔ ∀ x : X, IsCompact (closure ({x} : Set X)) :=
  ⟨fun _ ↦ compact_point_closures,
    fun h ↦ countablyMetacompact_of_point_closures fun x ↦ (h x).isCountablyCompact⟩

/-- Local relative compactness supplies compact point closures. -/
theorem countablyMetacompact_of_locallyRelativelyCompact [LocallyRelativelyCompactSpace X] :
    CountablyMetacompactSpace X :=
  countablyMetacompact_iff.mpr isCompact_closure_singleton_of_locallyRelativelyCompact

end TopologyByExample.SigmaDiscreteSpace
