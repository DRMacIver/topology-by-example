/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Convergence
public import TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Network

/-!
# Finite unions of cs*-network members

Inside any open neighbourhood, some finite union of network members
contains almost all of a prescribed converging set. Otherwise distinct
points outside longer and longer finite unions escape every eligible
member. This direction does not need countability of the support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} [TopologicalSpace X] {x : X} {D A U : Set X} {L : Set (Set X)}

/-- A countable cs*-network gives almost containment in a finite union
inside a prescribed neighbourhood. -/
theorem finite_cover (hl : L.Countable) (hw : NetworkOn x D L)
    (hu : IsOpen U) (hx : x ∈ U) (ha : A ⊆ D) (hc : Converges x A) :
    ∃ F : Set (Set X), (F.Finite ∧ F ⊆ L) ∧ ⋃₀ F ⊆ U ∧ (A \ ⋃₀ F).Finite := by
  obtain ⟨e, he⟩ := (hl.insert ∅).exists_eq_range (insert_nonempty _ _)
  let F n := (e '' Iic n) ∩ {W | W ∈ L ∧ W ⊆ U}
  have hf (n) : (F n).Finite := ((finite_Iic n).image _).inter_of_left _
  by_contra! hn
  have hi (n) : (A \ ⋃₀ F n).Infinite :=
    hn (F n) ⟨hf n, fun _ hz ↦ hz.2.1⟩ (sUnion_subset fun _ hz ↦ hz.2.2)
  obtain ⟨f, hif, hm⟩ := choose_distinct _ hi
  have ht : range f ⊆ A := range_subset_iff.mpr fun n ↦ (hm n).1
  obtain ⟨W, hW, hs, hin⟩ := hw U hu hx _ (ht.trans ha)
    (infinite_range_of_injective hif) (hc.subset ht)
  obtain ⟨j, rfl⟩ := show W ∈ range e from he ▸ mem_insert_of_mem _ hW
  apply hin
  refine ((finite_Iio j).image f).subset ?_
  rintro _ ⟨hz, n, rfl⟩
  exact ⟨n, lt_of_not_ge fun hj ↦ (hm n).2
    ⟨e j, ⟨mem_image_of_mem _ (mem_Iic.mpr hj), hW, hs⟩, hz⟩, rfl⟩

/-- Traces of finite unions separate converging sets from those missing
a neighbourhood. The separator avoids the entire second set. -/
theorem separated_of_network (hl : L.Countable) (hw : NetworkOn x D L) :
    CountablySeparated (converging x D) (avoiding x D) := by
  let f : D → X := Subtype.val
  refine ⟨(fun F ↦ f ⁻¹' (⋃₀ F)) '' {F | F.Finite ∧ F ⊆ L},
    (countable_ofPred_finite_subset hl).image _, ?_⟩
  rintro A ha B ⟨U, hu, hx, hb⟩
  have hsub : f '' A ⊆ D := by
    rintro _ ⟨z, _, rfl⟩
    exact z.property
  obtain ⟨F, hf, hs, he⟩ := finite_cover hl hw hu hx hsub ha
  refine ⟨_, mem_image_of_mem _ hf, ?_, ?_⟩
  · apply (finite_image_iff (show Injective f from Subtype.val_injective).injOn).mp
    rwa [image_sdiff_preimage]
  exact finite_empty.subset fun z hz ↦ (hb z hz.1 (hs hz.2)).elim

end TopologyByExample.Alpha.Transversal.Separation
