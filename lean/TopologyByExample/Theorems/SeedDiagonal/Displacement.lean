/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.SparseTwin057
public import TopologyByExample.Theorems.GridProperties

/-!
# Small displacement forces translations without a deletion hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open Cardinal

variable {X : Type} [TopologicalSpace X]

/-- A connected image of small cardinality cannot separate two points. -/
theorem small_preconnected [FunctionallyHausdorffSpace X] {S : Set X}
    (hc : IsPreconnected S) (hs : #S < 𝔠) : S.Subsingleton := by
  intro x hx y hy
  by_contra h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y h
  have bound (a b : X) (ha : a ∈ S) (hb : b ∈ S) (hlt : f a < f b) : False := by
    have hi : Icc (f a) (f b) ⊆ f '' S := hc.intermediate_value ha hb f.continuous.continuousOn
    exact hs.not_ge ((mk_Icc_real hlt).ge.trans ((mk_le_mk_of_subset hi).trans mk_image_le))
  exact (lt_or_gt_of_ne hf).elim (bound x y hx hy) (bound y x hy hx)

variable {G : Type} [AddCommGroup G]

/-- A single set of size below the continuum contains either the image
or the displacement of each point. -/
def SmallShift (e : G → G) : Prop :=
  ∃ S : Set G, #S < 𝔠 ∧ ∀ x, e x ∈ S ∨ e x - x ∈ S

/-- Countable fibres suffice to absorb the exceptional values. -/
theorem small_displacement {e : G → G} (hs : SmallShift e)
    (he : ∀ y, {x | e x = y}.Countable) : #(range fun x ↦ e x - x) < 𝔠 := by
  obtain ⟨S, hS, hd⟩ := hs
  let F := fun y : S ↦ {x | e x = y.val}
  have hm : #(⋃ y, F y) < 𝔠 := by
    refine (mk_iUnion_le F).trans_lt (mul_lt_of_lt aleph0_le_continuum hS ?_)
    exact (ciSup_le' fun y : S ↦ le_aleph0_iff_set_countable.mpr (he y.val)).trans_lt
      aleph0_lt_continuum
  have h : (range fun x ↦ e x - x) ⊆ S ∪ (fun x ↦ e x - x) '' (⋃ y, F y) := by
    rintro _ ⟨x, rfl⟩
    rcases hd x with h | h
    · exact Or.inr ⟨x, mem_iUnion.mpr ⟨⟨_, h⟩, rfl⟩, rfl⟩
    · exact Or.inl h
  exact ((mk_le_mk_of_subset h).trans (mk_union_le _ _)).trans_lt
    (add_lt_of_lt aleph0_le_continuum hS (mk_image_le.trans_lt hm))

variable [TopologicalSpace G] [IsTopologicalAddGroup G] [FunctionallyHausdorffSpace G]
  [PreconnectedSpace G]

/-- A continuous countable-to-one self-map satisfying the small-set alternative
on a connected group is translation by its value at zero. -/
theorem translation {e : G → G} (hs : SmallShift e) (hc : Continuous e)
    (he : ∀ y, {x | e x = y}.Countable) (x : G) : e x = x + e 0 := by
  have h := small_preconnected (isPreconnected_range (hc.sub continuous_id))
    (small_displacement hs he) (mem_range_self x) (mem_range_self 0)
  change e x - x = e 0 - 0 at h
  exact sub_eq_iff_eq_add'.mp (h.trans (sub_zero _))

/-- Lemma U for connected abelian groups. -/
theorem unique (hs : ∀ e : G ≃ₜ G, SmallShift e) : UniquelyHomogeneousSpace G := by
  apply VanMillProfile.uniquelyHomogeneous
  intro e
  refine ⟨e 0, translation (hs e) e.continuous fun y ↦ Set.Subsingleton.countable ?_⟩
  exact fun _ hx _ hz ↦ e.injective (Eq.trans hx (Eq.symm hz))

end TopologyByExample.SeedDiagonal
