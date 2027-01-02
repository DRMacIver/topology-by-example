/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Columns
public import TopologyByExample.Theorems.AlphaPsiTest
public import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Universal α-profiles on common refinements of one compactum

The swapping sets can be required to be almost disjoint. Start
with a countable point model, then represent it by a family of
almost disjoint orthogonality tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Swaps

open _root_.OnePoint Orthogonal

private theorem compact_metric {X : Type} (t : TopologicalSpace X)
    (e : @Homeomorph X Carrier t inferInstance) :
    @CompactSpace X t ∧ @MetrizableSpace X t := by
  let := t
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : SecondCountableTopology (OnePoint ℕ) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  exact ⟨e.symm.compactSpace, e.isEmbedding.metrizableSpace⟩

/-- Every individual topology in the refinement is compact and metrizable. -/
theorem compact_metrizable (a : Set ℕ) :
    @CompactSpace Carrier (sheet a) ∧ @MetrizableSpace Carrier (sheet a) :=
  compact_metric (sheet a) (copy a)

/-- Almost disjoint swaps agree on all five α-properties with
the compactified Ψ-space of the swap sets. -/
theorem of_almostDisjoint {A : Set (Set ℕ)}
    (ha : TopologyByExample.IsAlmostDisjointFamily A) (k : Kind) :
    @Space k Carrier (refinement A) ↔ Space k (OnePoint (PsiSpace A)) :=
  (profile _).trans (Psi.space_iff ha).symm

/-- Every profile at a single point is the profile of a common
refinement of copies of two convergent sequences. The supports
of the nontrivial swaps are almost disjoint. -/
theorem point_profile {X : Type*} [TopologicalSpace X] (x : X) :
    ∃ A : Set (Set ℕ), TopologyByExample.IsAlmostDisjointFamily A ∧
      ∀ k, @Space k Carrier (refinement A) ↔ Selects k x := by
  obtain ⟨u, y, -, -, ho, he⟩ := point_model x
  let := u
  obtain ⟨A, ha, h⟩ := Psi.represent y
  exact ⟨A, ha, fun k ↦ (of_almostDisjoint ha k).trans
    ((h k).trans ((space_iff_at ho k).symm.trans (he k)))⟩

/-- Every global α-profile is realized on the same countable
carrier by a common refinement of the swapped topologies. -/
theorem universal (X : Type*) [TopologicalSpace X] [Nonempty X] :
    ∃ A : Set (Set ℕ), TopologyByExample.IsAlmostDisjointFamily A ∧
      ∀ k, @Space k Carrier (refinement A) ↔ Space k X := by
  obtain ⟨x, hx⟩ := exists_profile_point X
  obtain ⟨A, ha, hp⟩ := point_profile x
  exact ⟨A, ha, fun k ↦ (hp k).trans (hx k)⟩

end Swaps

end TopologyByExample.Alpha
