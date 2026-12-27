/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Lifts

/-!
# Finite sets of pairs as columns

Group a sum indexed by pairs by the second coordinate. The ambient
sets of indices need not be finite. We only require finiteness of the
columns at the degree under consideration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {I J M : Type*} [AddCommMonoid M]

/-- The first coordinates paired with a fixed second coordinate. -/
def column (s : Finset (J × I)) (i : I) : Finset J := by
  classical
  exact (s.filter (fun z ↦ z.2 = i)).image Prod.fst

theorem mem_column {s : Finset (J × I)} {j : J} {i : I} : j ∈ column s i ↔ (j, i) ∈ s := by
  classical
  rw [column, mem_image]
  constructor
  · rintro ⟨⟨j', i'⟩, h, hj⟩
    obtain ⟨he, hi⟩ := mem_filter.mp h
    change j' = j at hj
    change i' = i at hi
    rwa [← hj, ← hi]
  · intro h
    exact ⟨_, mem_filter.mpr ⟨h, rfl⟩, rfl⟩

theorem sum_column (s : Finset (J × I)) (i : I) (g : J × I → M) [DecidableEq I] :
    ∑ j ∈ column s i, g (j, i) = ∑ z ∈ s with z.2 = i, g z := by
  refine sum_bij (fun j _ ↦ (j, i)) ?_ ?_ ?_ (fun _ _ ↦ rfl)
  · exact fun _ h ↦ mem_filter.mpr ⟨mem_column.mp h, rfl⟩
  · exact fun _ _ _ _ e ↦ (Prod.mk.inj e).1
  · rintro ⟨j, k⟩ h
    obtain ⟨he, hi⟩ := mem_filter.mp h
    change k = i at hi
    subst k
    exact ⟨j, mem_column.mpr he, rfl⟩

theorem sum_columns {P : I → Prop} [Fintype (Subtype P)] {s : Finset (J × I)}
    (h : ∀ z ∈ s, P z.2) (g : J × I → M) :
    ∑ i : Subtype P, ∑ j ∈ column s i.val, g (j, i.val) = ∑ z ∈ s, g z := by
  classical
  let t := (univ : Finset (Subtype P)).map (Function.Embedding.subtype _)
  have ht (z) (hz : z ∈ s) : z.2 ∈ t := mem_map.mpr ⟨⟨_, h z hz⟩, mem_univ _, rfl⟩
  rw [← sum_fiberwise_of_maps_to (g := Prod.snd) ht g]
  unfold t
  rw [sum_map]
  exact sum_congr rfl fun _ _ ↦ sum_column s _ _

theorem assemble_columns {P : I → Prop} [Finite (Subtype P)]
    (t : Subtype P → Finset J) :
    ∃ s : Finset (J × I), (∀ z ∈ s, P z.2) ∧ ∀ i, column s i.val = t i := by
  classical
  let _ := Fintype.ofFinite (Subtype P)
  let s := univ.biUnion (fun i : Subtype P ↦ (t i).image (fun j ↦ (j, i.val)))
  refine ⟨s, ?_, ?_⟩
  · intro z hz
    obtain ⟨i, -, hi⟩ := mem_biUnion.mp hz
    obtain ⟨j, -, rfl⟩ := mem_image.mp hi
    exact i.property
  · intro i
    ext j
    rw [mem_column]
    constructor
    · intro h
      obtain ⟨k, -, hk⟩ := mem_biUnion.mp h
      obtain ⟨l, hl, he⟩ := mem_image.mp hk
      obtain ⟨rfl, he'⟩ := Prod.mk.inj he
      exact (Subtype.ext he' : k = i) ▸ hl
    · intro h
      exact mem_biUnion.mpr ⟨i, mem_univ _, mem_image.mpr ⟨j, h, rfl⟩⟩

end TopologyByExample.CellLike
