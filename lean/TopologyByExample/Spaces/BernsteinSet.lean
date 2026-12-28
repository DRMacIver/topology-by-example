/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RealBernstein
public import TopologyByExample.Theorems.CompletelyBaireHits
public import TopologyByExample.Theorems.SparseTwin023

/-!
# A Bernstein subspace of the real line

Take the first points from the pairs selected by the Bernstein
recursion. Both the set and its complement meet every uncountable
closed set. Study the set itself in the usual subspace topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.BernsteinSet

open BernsteinUncountableClosed RealBernstein

/-- The subspace of first points in the Bernstein recursion. -/
abbrev Space := ↥bern

/-- The space has more than one point. -/
theorem nontrivial : Nontrivial Space := by
  refine not_subsingleton_iff_nontrivial.mp ?_
  intro _
  exact not_countable_bern (to_countable bern)

/-- The space is nonempty. -/
theorem nonempty : Nonempty Space := nontrivial.to_nonempty

/-- The space embeds in the real line by inclusion. -/
theorem embeds : EmbeddableInRealLine Space :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- The first points hit all uncountable closed sets. -/
theorem hits : Hits bern := by
  intro C hc hu
  obtain ⟨a, ha⟩ := enumeration.surjective ⟨C, hc, hu⟩
  refine ⟨(pairs a).1, ?_, mem_range_self a⟩
  have h := (BernsteinRecursion.pairs_spec (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _) a).1
  rw [ha] at h
  exact h

/-- The second points witness the same condition for the complement. -/
theorem hits_compl : Hits bernᶜ := fun _ hc hu ↦ meets_compl hc hu

/-- There are continuum many distinct first points. -/
theorem cardinality : #Space = 𝔠 := by
  refine le_antisymm ((mk_set_le bern).trans mk_real.le) ?_
  rw [← BernsteinRecursion.cardinal_index]
  have hi := BernsteinRecursion.first_injective (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _)
  exact mk_le_of_injective (f := fun a ↦ (⟨(pairs a).1, mem_range_self a⟩ : bern))
    (fun _ _ h ↦ hi (congrArg Subtype.val h))

/-- The second points prevent any uncountable compact subset. -/
theorem compactSetsCountable : CompactSetsCountable Space :=
  Hits.compactSetsCountable hits_compl

/-- All closed subspaces remain Baire. -/
theorem completelyBaire : CompletelyBaire Space := by
  refine CompletelyBaire.of_hits IsEmbedding.subtypeVal ?_
  intro K hk hu
  rw [Subtype.range_val]
  exact hits K hk.isClosed hu

/-- Compact subsets of the space have empty interior. -/
theorem nowhere : NowhereLocallyCompactSpace Space :=
  nowhere_of_dense (Hits.dense hits) (Hits.dense hits_compl)

/-- Baire space is a continuous image, obstructing projective Menger selection. -/
theorem not_projectivelyMenger : ¬ ProjectivelyMenger Space :=
  Hits.not_projectivelyMenger hits (Hits.dense hits_compl)

end TopologyByExample.BernsteinSet
