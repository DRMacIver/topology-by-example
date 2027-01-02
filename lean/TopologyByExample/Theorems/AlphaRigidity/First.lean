/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Recursion
public import TopologyByExample.Theorems.AlphaRigidity.Labels
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The first α-gap among compactified labelled Ψ-spaces

A candidate for α₁ on the vertical rows would contain all prescribed
tails for some height function, so would contain an entire trace. At
the same time every disjoint matrix in the orthogonal ideal has a promise
in that ideal which captures almost all of infinitely many rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.BranchPromises

open Orthogonal PsiPartitions CardinalCharacteristics

variable {e : Stage → Task} {f : Stage → Entry}
    (he : Surjective e) (hf : ∀ a, Works (fun i : Iio a ↦ f i.val) (f a) (e a))

include he hf in
/-- The request schedule enumerates the Cantor labels without repetition. -/
theorem all_limits : Bijective (fun a ↦ (f a).point) := by
  refine bijective_limits he (fun a ↦ (hf a).chosen.fresh) fun a ha ↦ (hf a).request ?_
  rw [ha]
  exact fun hd ↦ disjoint_left.mp (hd (show 0 ≠ 1 by decide)) (mem_singleton 0)
    (mem_singleton 0)

/-- The chosen traces are almost disjoint by convergence to distinct labels. -/
@[expose] def family : Data Stage :=
  Labelled.dataOfLimits (u := label) (fun a ↦ (f a).trace) (fun a ↦ (hf a).chosen.infinite)
    (all_limits he hf).1 (fun a ↦ (hf a).chosen.limit)

/-- Every promise is orthogonal to every trace, past, present or future. -/
theorem avoids_keep (a : Stage) : Avoids (range (family he hf).trace) (f a).keep := by
  rintro _ ⟨b, rfl⟩
  rcases lt_trichotomy a b with hlt | rfl | hgt
  · exact (hf b).chosen.previous ⟨a, hlt⟩
  · exact (hf a).chosen.current
  exact (hf a).orthogonal ⟨b, hgt⟩

/-- Any matrix that is still eligible in the final space was handled
by a promise in the final ideal. -/
theorem half : Space .half (OnePoint (family he hf).Space) := by
  let A := range (family he hf).trace
  apply (Psi.space_iff_selects (family he hf).almostDisjoint (converges_iff A)).mpr
  intro s hs hd
  obtain ⟨a, ha⟩ := he (0, s, fun _ ↦ false)
  have hc := (hf a).capture
  rw [ha] at hc
  have h (n b) : (s n ∩ (f b).trace).Finite :=
    (converges_iff A _).mp (hs n).2.2 _ (mem_range_self b)
  obtain ⟨hb, hcap⟩ := hc (hd rfl) (fun n i ↦ h n i.val) (fun n ↦ h n a)
  refine ⟨_, hb, to_countable _, ?_, (converges_iff A _).mpr (avoids_keep he hf a), hcap⟩
  obtain ⟨n, hn⟩ := hcap.nonempty
  exact fun h' ↦ (hs n).2.1 (.of_sdiff hn h')

/-- No common almost union of the original rows is orthogonal to all
traces, because the union contains all row tails above some heights. -/
theorem not_one : ¬Space .one (OnePoint (family he hf).Space) := by
  let A := range (family he hf).trace
  intro h
  have hs := (Psi.space_iff_selects (family he hf).almostDisjoint (converges_iff A)).mp h
  have hr (m) : Avoids A (row m) := by
    rintro _ ⟨b, rfl⟩
    exact (hf b).chosen.rows m
  obtain ⟨B, _, _, _, hb, hc⟩ := hs row (fun m ↦ ⟨to_countable _,
    (infinite_row isOpen_univ univ_nonempty m).mono inter_subset_left,
    (converges_iff A _).mpr (hr m)⟩) (by simp)
  change ∀ m, (row m \ B).Finite at hc
  choose g hg using fun m ↦ ((hc m).image fun p ↦ (Nat.unpair p).2).bddAbove
  obtain ⟨a, ha⟩ := he (g, row, fun _ ↦ false)
  have ha' := (hf a).chosen.below
  rw [ha] at ha'
  refine (hf a).chosen.infinite (((converges_iff A _).mp hb _ (mem_range_self a)).subset ?_)
  intro p hp
  refine ⟨?_, hp⟩
  by_contra hn
  exact not_le.mpr (ha' hp) (hg _ ⟨p, ⟨⟨_, Nat.pair_unpair p⟩, hn⟩, rfl⟩)

/-- A labelled almost disjoint family of size continuum giving the first gap. -/
theorem exists_family (h : pseudoIntersectionNumber = 𝔠) :
    ∃ A : Labelled, Space .half A.compactum ∧ ¬Space .one A.compactum := by
  obtain ⟨e, f, he, hf⟩ := exists_entries h
  obtain ⟨A, ha⟩ := Labelled.reindex (u := label) (family he hf) (all_limits he hf)
    (fun a ↦ (hf a).chosen.limit)
  exact ⟨A, (Labelled.space_iff ha).mpr (half he hf),
    fun h' ↦ not_one he hf ((Labelled.space_iff ha).mp h')⟩

/-- The first gap in a separable, hereditarily realcompact, strictly
Fréchet Hausdorff compactum of Cantor–Bendixson rank at most three. -/
theorem exists_compact_hereditary_half_not_one (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧
      HereditarilyRealcompactSpace X ∧ cbDerivedSetIter 3 (univ : Set X) = ∅ ∧
      StrictlyFrechetUrysohn X ∧ Space .half X ∧ ¬Space .one X := by
  obtain ⟨A, hh, ho⟩ := exists_family h
  obtain ⟨hc, h2, hs, hR, hr, hstrong, _⟩ := A.profile
  have := hstrong.frechet
  have := half_two hh
  exact ⟨_, _, hc, h2, hs, hR, hr, StrictlyFrechetUrysohn.of_alphaTwo, hh, ho⟩

end TopologyByExample.Alpha.BranchPromises
