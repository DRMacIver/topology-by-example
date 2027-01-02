/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.First
public import TopologyByExample.Theorems.AlphaRigidity.All
public import TopologyByExample.Theorems.AlphaRigidity.Join
public import TopologyByExample.Theorems.AlphaRigidity.Unions

/-!
# The entire α-chain over one fixed first derivative

A compactified labelled family has α₃, as does every subspace. Under
𝔭 = 𝔠, all four remaining patterns occur in one nested chain of closed
subspaces, even with their entire first and second derivatives fixed.
Every member of this chain is separable, hereditarily realcompact,
strongly Fréchet and of Cantor–Bendixson rank exactly three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Labelled

open PsiPartitions CardinalCharacteristics

/-- The α-profile of a join is the intersection of the two profiles. -/
theorem join_iff (A B : Labelled) {k : Kind} :
    Space k (join A B).compactum ↔ Space k A.compactum ∧ Space k B.compactum :=
  closed_cover_iff (left A B).closedEmbedding (right A B).closedEmbedding (cover A B)

/-- The two middle gaps can each be realized using every Cantor label
exactly once, under 𝔱 = 𝔟 = 𝔠. -/
theorem middle (ht : towerNumber = boundingNumber) (hb : boundingNumber = 𝔠) :
    ∃ A B : Labelled, Space .two A.compactum ∧ ¬Space .half A.compactum ∧
      Space .three B.compactum ∧ ¬Space .two B.compactum := by
  open PrefixIntervals in
    obtain ⟨f, hf, hu, hd⟩ := ScaleSets.exists_unbounded_tower_of_eq_or_lt (.inl ht)
    obtain ⟨e⟩ := Cardinal.eq.mp
      (cardinal_boundingIndex.trans (hb.trans cardinality_fullTree.symm))
    have hv : Bijective (fun i ↦ (e i).val) :=
      (Equiv.Set.univ Bits).bijective.comp e.bijective
    have hi (k : ℕ) : id k ≤ k := le_rfl
    have hz (k : ℕ) : 0 ≤ k := Nat.zero_le _
    obtain ⟨A, ha⟩ := reindex (u := groundLabel) (family e.toEmbedding f hi) hv
      (limit_groundLabel e.toEmbedding f hi)
    obtain ⟨B, hb'⟩ := reindex (u := groundLabel) (family e.toEmbedding f hz) hv
      (limit_groundLabel e.toEmbedding f hz)
    have hA := two_of_tendsto e.toEmbedding hi hf hu hd cardinal_initial_boundingIndex tendsto_id
    exact ⟨A, B, (space_iff ha).mpr hA,
      fun h ↦ not_half e.toEmbedding f hi hf hu ((space_iff ha).mp h),
      B.profile.2.2.2.2.2.2, fun h ↦ not_two e.toEmbedding f hz hu
        ⟨0, by rintro _ ⟨k, rfl⟩; exact le_rfl⟩ ((space_iff hb').mp h)⟩

/-- Occurrence as a closed subspace, with all non-isolated points
and the second derivative retained. -/
def OverDerivative (A B : Labelled) : Prop :=
  ∃ f : A.compactum → B.compactum, IsClosedEmbedding f ∧
    f '' cbDerivedSet univ = cbDerivedSet univ ∧
    f '' cbDerivedSetIter 2 univ = cbDerivedSetIter 2 univ

/-- Each summand is a closed subspace containing the entire derivative. -/
theorem Inclusion.overDerivative {A B : Labelled} (i : Inclusion A B) : OverDerivative A B :=
  ⟨i.map, i.closedEmbedding, i.image_first, i.image_second⟩

/-- Under 𝔭 = 𝔠 all four possible α-profiles occur in a nested chain,
without changing any non-isolated point. -/
theorem chain (h : pseudoIntersectionNumber = 𝔠) :
    ∃ A B C D : Labelled,
      Space .one A.compactum ∧
      (Space .half B.compactum ∧ ¬Space .one B.compactum) ∧
      (Space .two C.compactum ∧ ¬Space .half C.compactum) ∧
      (Space .three D.compactum ∧ ¬Space .two D.compactum) ∧
      OverDerivative A B ∧ OverDerivative B C ∧ OverDerivative C D := by
  obtain ⟨A, ha⟩ := BranchPromises.Heights.exists_family h
  obtain ⟨B, hb, hb'⟩ := BranchPromises.exists_family h
  have he := boundingNumber_eq_continuum_of_p_eq_c h
  obtain ⟨C, D, hc, hc', _, hd'⟩ := middle
    ((towerNumber_eq_continuum_of_p_eq_c h).trans he.symm) he
  have hab := (join_iff A B).mpr ⟨one_half ha, hb⟩
  have habc := (join_iff _ C).mpr ⟨half_two hab, hc⟩
  let E := join (join (join A B) C) D
  exact ⟨A, join A B, join (join A B) C, E, ha,
    ⟨hab, fun h' ↦ hb' ((join_iff _ _).mp h').2⟩,
    ⟨habc, fun h' ↦ hc' ((join_iff _ _).mp h').2⟩,
    ⟨E.profile.2.2.2.2.2.2, fun h' ↦ hd' ((join_iff _ _).mp h').2⟩,
    (left _ _).overDerivative, (left _ _).overDerivative, (left _ _).overDerivative⟩

end TopologyByExample.Alpha.Labelled
