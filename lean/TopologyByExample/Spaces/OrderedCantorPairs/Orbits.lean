/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedCantorPairs.Model
public import TopologyByExample.Spaces.OrderedCantorPairs.Lifts
public import TopologyByExample.Theorems.OrderedCantorPairs.Automorphisms
import TopologyByExample.Theorems.HomeomorphismGroupExamples2

/-!
# Two orbits and no open orbit of added points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

open Extension Cardinal

/-- Use a fixed old point as the default entry. -/
def origin : Model := base fun _ ↦ false

/-- A particular ordered pair. -/
def link : Edge Cantor :=
  ⟨fun _ ↦ false, fun _ ↦ true, fun he ↦ Bool.false_ne_true (congrFun he 0)⟩

instance : Nontrivial Model := ⟨⟨origin, tip link, by simp [origin]⟩⟩

/-- Mark precisely the new points. -/
def marked : Set Model := range tip

theorem origin_old : origin ∉ marked := by simp [origin, marked]

theorem marked_nonempty : marked.Nonempty := ⟨_, mem_range_self link⟩

theorem two_parts : Layer.TwoParts marked :=
  Extension.two_parts HomeoGroups.cantor_stronglyTwoHomogeneous

/-- Two points of the model are in one orbit exactly when they are
both new or both old. -/
theorem orbit_iff (x y : Model) :
    (∃ f : Model ≃ₜ Model, f x = y) ↔ (x ∈ marked ↔ y ∈ marked) := by
  have := punctured
  have ht (z : Model) : z ∈ marked ↔ z ∉ range base := by cases z <;> simp [marked]
  constructor
  · rintro ⟨f, rfl⟩
    rw [ht, ht, old_map]
  intro he
  obtain ⟨f, hf, -⟩ := two_parts x y he
  exact ⟨f, hf⟩

theorem finite_orbits : FinitelyManyOrbitsSpace Model := by
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨{origin, tip link}, (finite_singleton _).insert _, fun x ↦ ?_⟩
  by_cases hx : x ∈ marked
  · exact ⟨tip link, Or.inr rfl, (orbit_iff _ _).mpr (iff_of_true (mem_range_self _) hx)⟩
  exact ⟨origin, Or.inl rfl, (orbit_iff _ _).mpr (iff_of_false origin_old hx)⟩

theorem not_open_orbits : ¬OpenOrbitsSpace Model := by
  intro ho
  have := punctured
  have hu : IsOpen marked := by
    have he : {y : Model | ∃ f : Model ≃ₜ Model, f (tip link) = y} = marked := by
      ext y
      exact (orbit_iff _ _).trans (by simp [marked])
    rw [← he]
    exact ho.out _
  obtain ⟨z, hz, x, rfl⟩ := dense_iff_inter_open.mp (Extension.dense (X := Cantor))
    marked hu marked_nonempty
  exact (show base x ∉ marked by simp [marked]) hz

/-- A dense set of old points cannot be moved to one containing
an added point. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Model := by
  intro hd
  have := punctured
  obtain ⟨C, hc, hC⟩ := exists_countable_dense Cantor
  let D := base '' C
  have hm : D.Countable := hc.image _
  have hD : Dense D := Extension.dense.dense_image embedding.continuous hC
  obtain ⟨e, he⟩ := hd.out D (insert (tip link) D) hm hD (hm.insert _)
    (hD.mono (subset_insert _ _))
  obtain ⟨_, ⟨x, -, rfl⟩, hx⟩ := show tip link ∈ e '' D by rw [he]; simp
  have h := (orbit_iff _ _).mp ⟨e, hx⟩
  simp [marked] at h

/-- The added points form a closed discrete family of size at least
the continuum. -/
theorem many_tips : ∃ D : Set Model, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  choose y hy using fun x : Cantor ↦ exists_ne x
  let f := fun x ↦ (⟨x, y x, (hy x).symm⟩ : Edge Cantor)
  have hf : Injective f := fun _ _ he ↦ congrArg Edge.left he
  refine ⟨range tip, ?_, discrete_tips, ?_⟩
  · rw [← image_univ]
    exact closed_tips _
  rw [mk_range_eq _ tip_injective]
  have hc : #Cantor = 𝔠 := by rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0]
  exact hc.ge.trans (mk_le_of_injective hf)

end TopologyByExample.OrderedCantorPairs
