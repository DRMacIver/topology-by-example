/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideVariations
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CpFanIndexed
import all TopologyByExample.Spaces.WideLindelof
import all TopologyByExample.Theorems.CoverGames

/-!
# Menger selection for a wide matrix with finite variations

Countably many columns suffice to refine all the covers by cylinders. Give each
test on these columns one turn, selecting cover members for all variations on
the exceptional columns. The selections cover a cylinder which ignores these
exceptions. The locks on the resulting cylinders form a request compatible with
every consistent condition, so only countably many rows remain uncovered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.WideLindelof

open CoverGames

variable {m : Matrix} {D : Set Column} {a : I}

private def cylinderAt (v : m.space) (E : Finset Column) : Set m.space :=
  {z | ∀ x ∈ E, z.val x = v.val x}

private theorem cylinderAt_open (v : m.space) (E : Finset Column) :
    IsOpen (cylinderAt v E) := by
  have e : cylinderAt v E = ⋂ x ∈ (E : Set Column),
      (fun z : m.space ↦ z.val x) ⁻¹' {v.val x} := by
    ext z
    simp [cylinderAt]
  rw [e]
  exact isOpen_biInter_finset fun x _ ↦
    (isOpen_discrete _).preimage ((continuous_apply x).comp continuous_subtypeVal)

private def Supported (D : Set Column) (U : Set (Set m.space)) : Prop :=
  ∀ v : m.space, ∃ E : Finset Column, (E : Set Column) ⊆ D ∧
    ∃ u ∈ U, cylinderAt v E ⊆ u

private theorem countable_support {U : Set (Set m.space)} (h : Legal .point U) :
    ∃ D : Set Column, D.Countable ∧ Supported D U := by
  have : HereditarilyLindelofSpace m.space := m.hereditary
  have hp (v : m.space) : ∃ E : Finset Column, ∃ u ∈ U, cylinderAt v E ⊆ u := by
    obtain ⟨u, hu, hv⟩ := h.2.2.2 {v} ⟨v, rfl⟩
    obtain ⟨E, he⟩ := cylinder (h.2.1 u hu) (hv (mem_singleton v))
    exact ⟨E, u, hu, fun z hz ↦ he z hz⟩
  choose E u hu he using hp
  obtain ⟨s, hs, hc⟩ := isLindelof_univ.elim_countable_subcover
    (fun v ↦ cylinderAt v (E v)) (fun v ↦ cylinderAt_open _ _)
    (fun v _ ↦ mem_iUnion.mpr ⟨v, fun _ _ ↦ rfl⟩)
  refine ⟨⋃ v ∈ s, (E v : Set Column), hs.biUnion fun v _ ↦ (E v).countable_toSet,
    fun w ↦ ?_⟩
  obtain ⟨v, hv, hw⟩ := mem_iUnion₂.mp (hc (mem_univ w))
  exact ⟨E v, subset_iUnion₂_of_subset v hv (Subset.rfl), u v, hu v,
    fun _ hz ↦ he v fun x hx ↦ (hz x hx).trans (hw x hx)⟩

private theorem select_test (h : m.HasVariations)
    (hd : InjOn (fun x : Column ↦ x ∩ Iio a) D) (t : Test D a)
    {U : Set (Set m.space)} (hu : Supported D U) :
    ∃ (E : Finset Column) (y : Row) (W : Set (Set m.space)), (E : Set Column) ⊆ D ∧
      (∀ x ∈ E, x ∉ t.A) ∧ Realizes y t.p ∧ W ⊆ U ∧ W.Finite ∧
      ∀ z : m.space, Realizes z.val (lock a E y) → ∃ u ∈ W, z ∈ u := by
  classical
  obtain ⟨y, hy, V, hv⟩ := t.variations h hd
  choose F hf u hu hc using hu
  let E := (V.biUnion F) \ t.A
  have hE : (E : Set Column) ⊆ D := by
    intro x hx
    obtain ⟨v, _, h⟩ := Finset.mem_biUnion.mp (Finset.mem_sdiff.mp hx).1
    exact hf v h
  refine ⟨E, y, u '' (V : Set m.space), hE, fun _ hx ↦ (Finset.mem_sdiff.mp hx).2,
    hy, image_subset_iff.mpr (fun v _ ↦ hu v), V.finite_toSet.image _, fun z hz ↦ ?_⟩
  obtain ⟨v, hv, he⟩ := hv z.val
  refine ⟨u v, mem_image_of_mem _ hv, hc v fun x hx ↦ ?_⟩
  rw [he x (hf v hx)]
  split
  · rfl
  exact hz.agree x (Finset.mem_sdiff.mpr ⟨Finset.mem_biUnion.mpr ⟨v, hv, hx⟩, by assumption⟩)

private theorem almost_cover (h : m.HasVariations) {U : ℕ → Set (Set m.space)}
    (hu : ∀ n, Legal .point (U n)) :
    ∃ W : ℕ → Set (Set m.space), (∀ n, W n ⊆ U n ∧ (W n).Finite) ∧
      {z : m.space | ¬ ∃ n, ∃ u ∈ W n, z ∈ u}.Countable := by
  classical
  choose D hD hs using fun n ↦ countable_support (hu n)
  let S := ⋃ n, D n
  have hS : S.Countable := countable_iUnion hD
  obtain ⟨a, hd⟩ := distinguish hS
  have sup (n) : Supported S (U n) := by
    intro v
    obtain ⟨E, he, hw⟩ := hs n v
    exact ⟨E, he.trans (subset_iUnion D n), hw⟩
  let _ := countable_test hS a
  let _ : Nonempty (Test S a) := ⟨⟨∅, ∅, by simp, ⟨fun _ ↦ false, by simp [Realizes]⟩,
    by simp, by simp⟩⟩
  obtain ⟨t, ht⟩ := exists_surjective_nat (Test S a)
  choose E y W hE ha hy hw hf hc using fun n ↦ select_test h hd (t n) (sup n)
  let f (n : ℕ) := lock a (E n) (y n)
  obtain ⟨b, hb⟩ := m.decides ⟨range f, countable_range _⟩
  refine ⟨W, fun n ↦ ⟨hw n, hf n⟩, (((countable_Iic b).image m.row).preimage
    Subtype.val_injective).mono ?_⟩
  intro z hz
  obtain ⟨i, hi⟩ := z.property
  by_cases hle : i ≤ b
  · exact ⟨i, hle, hi⟩
  have dec : Decides z.val (range f) := hi ▸ hb i (lt_of_not_ge hle)
  rcases dec with ⟨_, ⟨n, rfl⟩, hn⟩ | ⟨p, hp, hn⟩
  · exact (hz ⟨n, hc n z hn⟩).elim
  obtain ⟨q, hq⟩ := exists_compatible_test hd hp
  obtain ⟨n, rfl⟩ := ht q
  obtain ⟨v, hv, hv'⟩ := hq (y n) (hy n) (E n) (hE n) (ha n)
  exact (hn _ (mem_range_self n) v hv hv').elim

/-- Every wide matrix admitting simultaneous finite variations is Menger. -/
theorem Matrix.HasVariations.menger (h : m.HasVariations) :
    Wins .point .fin .sequence m.space := by
  classical
  apply Wins.of_selections
  intro U hu
  obtain ⟨W, hw, hc⟩ := almost_cover h hu
  have : Nonempty m.space := ⟨⟨m.row (Classical.arbitrary I), mem_range_self _⟩⟩
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hc
  choose u hU hcov using fun n ↦ (hu n).2.2.2 {f n} ⟨f n, rfl⟩
  refine ⟨fun n ↦ insert (u n) (W n), fun n ↦
    ⟨insert_subset (hU n) (hw n).1, (hw n).2.insert _⟩, ?_⟩
  rintro _ ⟨z, rfl⟩
  by_cases hz : ∃ n, ∃ v ∈ W n, z ∈ v
  · obtain ⟨n, v, hv, hvz⟩ := hz
    exact ⟨v, mem_iUnion.mpr ⟨n, mem_insert_of_mem _ hv⟩, singleton_subset_iff.mpr hvz⟩
  obtain ⟨n, rfl⟩ := hf hz
  exact ⟨u n, mem_iUnion.mpr ⟨n, mem_insert _ _⟩, hcov n⟩

end TopologyByExample.WideLindelof
