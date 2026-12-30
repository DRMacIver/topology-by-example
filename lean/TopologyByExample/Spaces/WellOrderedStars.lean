/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Order.Hom.Set
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# Stars with nested vertex sets over a well-order

The isolated neighbours of the centres form a well-ordered chain under
reverse inclusion. They recover all the centres and then all the vertices.
The construction gives rigid submaximal spaces of arbitrarily large size.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.WellOrderedStars

/-- An isolated layer and a layer whose basic neighbourhoods contain tails
of the isolated layer. -/
inductive Point (I : Type*)
  /-- An isolated point. -/
  | vertex (i : I)
  /-- A point whose isolated neighbours have indices at least its own. -/
  | centre (i : I)

open Point

variable {I : Type*} [LinearOrder I]

instance : TopologicalSpace (Point I) where
  IsOpen U := ∀ i j, i ≤ j → centre i ∈ U → vertex j ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hu hv i j hij hi := ⟨hu i j hij hi.1, hv i j hij hi.2⟩
  isOpen_sUnion _ h i j hij hi := by
    obtain ⟨U, hu, hi⟩ := hi
    exact ⟨U, hu, h U hu i j hij hi⟩

private theorem open_vertex (i : I) : IsOpen ({vertex i} : Set (Point I)) :=
  fun _ _ _ h ↦ by cases (mem_singleton_iff.mp h)

private theorem not_open_centre (i : I) : ¬ IsOpen ({centre i} : Set (Point I)) :=
  fun h ↦ by cases (mem_singleton_iff.mp (h i i le_rfl rfl))

/-- Dense sets contain the entire vertex layer and are therefore open. -/
theorem submaximal : SubmaximalSpace (Point I) := by
  intro D hd _ j _ _
  obtain ⟨_, rfl, h⟩ := hd.inter_open_nonempty _ (open_vertex j) (singleton_nonempty _)
  exact h

private theorem spec (i j : I) : vertex j ⤳ centre i ↔ i ≤ j := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ ?_, fun hij U ho hi ↦ ho i j hij hi⟩
  let U : Set (Point I) := insert (centre i) (vertex '' Ici i)
  have ho : IsOpen U := by
    rintro a b hab (ha | ⟨k, _, hk⟩)
    · obtain rfl := Point.centre.inj ha
      exact .inr ⟨b, hab, rfl⟩
    cases hk
  simpa [U] using h U ho (.inl rfl)

private theorem maps_vertices (e : Point I ≃ₜ Point I) (i : I) : ∃ j, e (vertex i) = vertex j := by
  cases he : e (vertex i) with
  | vertex j => exact ⟨j, rfl⟩
  | centre j =>
    have h := e.isOpenMap _ (open_vertex i)
    rw [image_singleton, he] at h
    exact (not_open_centre j h).elim

private theorem maps_centres (e : Point I ≃ₜ Point I) (i : I) : ∃ j, e (centre i) = centre j := by
  cases he : e (centre i) with
  | centre j => exact ⟨j, rfl⟩
  | vertex j =>
    obtain ⟨k, hk⟩ := maps_vertices e.symm j
    rw [← he, e.symm_apply_apply] at hk
    cases hk

private def perm (e : Point I ≃ₜ Point I) (i : I) := (maps_centres e i).choose

private theorem perm_eq (e : Point I ≃ₜ Point I) (i : I) : e (centre i) = centre (perm e i) :=
  (maps_centres e i).choose_spec

private theorem inverse (e : Point I ≃ₜ Point I) (i : I) : perm e.symm (perm e i) = i := by
  apply Point.centre.inj
  rw [← perm_eq, ← perm_eq, e.symm_apply_apply]

private theorem monotone (e : Point I ≃ₜ Point I) : Monotone (perm e) := by
  intro i j hij
  obtain ⟨k, hk⟩ := maps_vertices e.symm (perm e j)
  have hs := ((spec _ _).mpr (le_refl (perm e j))).map e.symm.continuous
  rw [hk, ← perm_eq e j, e.symm_apply_apply] at hs
  have ht := ((spec i k).mpr (hij.trans ((spec j k).mp hs))).map e.continuous
  rw [← hk, e.apply_symm_apply, perm_eq] at ht
  exact (spec _ _).mp ht

private theorem fixed_centre [WellFoundedLT I] (e : Point I ≃ₜ Point I) (i : I) :
    e (centre i) = centre i := by
  let f : I ≃o I :=
    { toFun := perm e
      invFun := perm e.symm
      left_inv := inverse e
      right_inv := inverse e.symm
      map_rel_iff' := by
        intro x y
        change perm e x ≤ perm e y ↔ x ≤ y
        exact ⟨fun h ↦ by simpa only [inverse] using monotone e.symm h, fun h ↦ monotone e h⟩ }
  have hf : f = OrderIso.refl I := Subsingleton.elim _ _
  exact (perm_eq _ _).trans (congrArg centre (DFunLike.congr_fun hf i))

instance [WellFoundedLT I] : RigidSpace (Point I) where
  out e := by
    ext x
    change e x = x
    cases x with
    | centre i => exact fixed_centre e i
    | vertex i =>
      obtain ⟨j, hj⟩ := maps_vertices e i
      have h : ∀ k, k ≤ i ↔ k ≤ j := by
        intro k
        rw [← spec, ← spec]
        constructor
        · intro hk
          simpa only [hj, fixed_centre] using hk.map e.continuous
        intro hk
        rw [← hj] at hk
        simpa only [e.symm_apply_apply, fixed_centre] using hk.map e.symm.continuous
      exact hj.trans (congrArg vertex (le_antisymm ((h j).mpr le_rfl) ((h i).mp le_rfl)))

/-- Well-order the family of all collections of subsets of the real line. -/
def Labels := Set (Set ℝ)

instance : LinearOrder Labels := by
  classical
  exact linearOrderOfSTO WellOrderingRel

instance : WellFoundedLT Labels :=
  ⟨(IsWellOrder.wf (α := Labels) (r := WellOrderingRel)).apply⟩

/-- An example exceeding the cardinality of the power set of the real line. -/
abbrev Large := Point Labels

instance : Nontrivial Large :=
  ⟨⟨vertex (∅ : Set (Set ℝ)), centre (∅ : Set (Set ℝ)), by simp⟩⟩

/-- The isolated vertices alone already have cardinality greater than two
to the power of the continuum. -/
theorem large : ¬ #Large ≤ 2 ^ 𝔠 := by
  have hi : Function.Injective (vertex : Labels → Large) := fun _ _ h ↦ Point.vertex.inj h
  intro h
  have hm := (mk_le_of_injective hi).trans h
  change #(Set (Set ℝ)) ≤ 2 ^ 𝔠 at hm
  rw [mk_set, mk_set, mk_real] at hm
  exact (cantor _).not_ge hm

end TopologyByExample.WellOrderedStars
