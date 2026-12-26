/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Constructions

/-!
# Adding points to a space by means of filters

Let `G` be a space and `N d`, for `d ∈ D`, a filter on `G`. The set `G ⊔ D` has a topology in which
`G` is an open subspace, `D` is closed and discrete, and an open subset `T` of `G` together with
`d` is open if and only if `T ∈ N d`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.OpenUltrafilterAssignment

variable {G D : Type*} [TopologicalSpace G]

/-- The space `G` with one more point for each filter `N d`. -/
inductive AddPoints (N : D → Filter G) : Type _
  /-- The points of `G`. -/
  | old (g : G) : AddPoints N
  /-- The additional points. -/
  | new (d : D) : AddPoints N

namespace AddPoints

variable {N : D → Filter G}

instance : TopologicalSpace (AddPoints N) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ d, new d ∈ U → old ⁻¹' U ∈ N d
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ univ_mem⟩
  isOpen_inter _ _ hU hV := ⟨hU.1.inter hV.1, fun d hd ↦ inter_mem (hU.2 d hd.1) (hV.2 d hd.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun d ⟨U, hU, hd⟩ ↦ mem_of_superset ((hS U hU).2 d hd)
      (preimage_mono (subset_sUnion_of_mem hU))⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1

theorem isOpen_iff {U : Set (AddPoints N)} :
    IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ ∀ d, new d ∈ U → old ⁻¹' U ∈ N d := Iff.rfl

theorem continuous_old : Continuous (old : G → AddPoints N) := ⟨fun _ hU ↦ hU.1⟩

/-- The set consisting of the points of `T` and of the additional point `d`. -/
def nbhd (N : D → Filter G) (d : D) (T : Set G) : Set (AddPoints N) := insert (new d) (old '' T)

omit [TopologicalSpace G] in
theorem preimage_nbhd (d : D) (T : Set G) : old ⁻¹' nbhd N d T = T := by
  ext g
  simp [nbhd]

omit [TopologicalSpace G] in
theorem new_mem_nbhd {d e : D} {T : Set G} : new e ∈ nbhd N d T ↔ e = d := by
  simp [nbhd]

theorem isOpen_nbhd {d : D} {T : Set G} (hT : IsOpen T) (h : T ∈ N d) : IsOpen (nbhd N d T) := by
  refine isOpen_iff.2 ⟨by rwa [preimage_nbhd], fun e he ↦ ?_⟩
  rw [new_mem_nbhd] at he
  rwa [preimage_nbhd, he]

theorem isOpen_image_old {T : Set G} (hT : IsOpen T) : IsOpen (old '' T : Set (AddPoints N)) := by
  refine isOpen_iff.2 ⟨?_, fun e he ↦ ?_⟩
  · rwa [preimage_image_eq _ fun a b h ↦ by cases h; rfl]
  · obtain ⟨g, -, h⟩ := he
    cases h

/-- The additional points are separated if the filters have disjoint open members, and points of `G`
have neighbourhoods whose complements belong to all filters. -/
theorem t2Space [T2Space G]
    (h1 : ∀ d e, d ≠ e → ∃ S T, IsOpen S ∧ IsOpen T ∧ S ∈ N d ∧ T ∈ N e ∧ Disjoint S T)
    (h2 : ∀ (g : G) (d : D), ∃ S T, IsOpen S ∧ IsOpen T ∧ g ∈ S ∧ T ∈ N d ∧ Disjoint S T) :
    T2Space (AddPoints N) := by
  have hdis {S T : Set G} (h : Disjoint S T) :
      Disjoint (old '' S : Set (AddPoints N)) (old '' T) :=
    disjoint_image_of_injective (fun a b h ↦ by cases h; rfl) h
  have hnew (e : D) (S : Set G) : new e ∉ (old '' S : Set (AddPoints N)) := by
    rintro ⟨g, -, h⟩
    cases h
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | old g =>
    cases y with
    | old g' =>
      obtain ⟨S, T, hS, hT, hg, hg', hST⟩ := t2_separation (show g ≠ g' from
        fun h ↦ hxy (h ▸ rfl))
      exact ⟨_, _, isOpen_image_old hS, isOpen_image_old hT, mem_image_of_mem _ hg,
        mem_image_of_mem _ hg', hdis hST⟩
    | new d =>
      obtain ⟨S, T, hS, hT, hg, hd, hST⟩ := h2 g d
      refine ⟨_, _, isOpen_image_old hS, isOpen_nbhd hT hd, mem_image_of_mem _ hg,
        mem_insert _ _, ?_⟩
      exact disjoint_insert_right.2 ⟨hnew d S, hdis hST⟩
  | new d =>
    cases y with
    | old g =>
      obtain ⟨S, T, hS, hT, hg, hd, hST⟩ := h2 g d
      refine ⟨_, _, isOpen_nbhd hT hd, isOpen_image_old hS, mem_insert _ _,
        mem_image_of_mem _ hg, ?_⟩
      exact disjoint_insert_left.2 ⟨hnew d S, (hdis hST).symm⟩
    | new e =>
      have hde : d ≠ e := fun h ↦ hxy (h ▸ rfl)
      obtain ⟨S, T, hS, hT, hd, he, hST⟩ := h1 d e hde
      refine ⟨_, _, isOpen_nbhd hS hd, isOpen_nbhd hT he, mem_insert _ _, mem_insert _ _, ?_⟩
      refine disjoint_insert_left.2 ⟨fun h ↦ hde (new_mem_nbhd.1 h), ?_⟩
      exact disjoint_insert_right.2 ⟨hnew e S, hdis hST⟩

/-- An additional point `e` is in the closure of a set which meets all members of the filter of
`e`. -/
theorem new_mem_closure {e : D} {U : Set (AddPoints N)}
    (h : ∀ T ∈ N e, (old ⁻¹' U ∩ T).Nonempty) : new e ∈ closure U := by
  rw [mem_closure_iff]
  intro V hV he
  obtain ⟨g, hg, hg'⟩ := h _ (hV.2 e he)
  exact ⟨old g, hg', hg⟩

end AddPoints

end TopologyByExample.OpenProblems.Resolved.OpenUltrafilterAssignment

end
