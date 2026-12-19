/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteProductTransfers
import TopologyByExample.Theorems.TinyBundle062
import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Recovering properties of a space from a family of copies

A clopen copy inherits the compact-open group property, and countably many
copies of a connected space reflect countable dense homogeneity. A compatible
topological group law restricts to the identity component, giving a further
reflection even for a totally disconnected index space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.HomeoGroups.Copies

variable {D X : Type*} [TopologicalSpace D] [TopologicalSpace X]

private def copy (d : D) : ↥(({d} : Set D) ×ˢ (univ : Set X)) ≃ₜ X where
  toFun z := z.val.2
  invFun x := ⟨(d, x), rfl, trivial⟩
  left_inv z := Subtype.ext (Prod.ext (show z.val.1 = d from z.property.1).symm rfl)
  right_inv _ := rfl
  continuous_toFun := continuous_snd.comp continuous_subtypeVal
  continuous_invFun := (continuous_const.prodMk continuous_id).subtype_mk _

/-- A compatible group structure restricts to a copy of the connected factor. -/
theorem group_of_prod [TotallyDisconnectedSpace D] [PreconnectedSpace X]
    [AdmitsTopologicalGroupStructure (D × X)] : AdmitsTopologicalGroupStructure X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := D × X)
  let _ : Group (D × X) := g
  let _ : IsTopologicalGroup (D × X) := hg
  let H := Subgroup.connectedComponentOfOne (D × X)
  have h : (H : Set (D × X)) = {(1 : D × X).1} ×ˢ univ := by
    change connectedComponent ((1 : D × X).1, (1 : D × X).2) = _
    rw [connectedComponent_prod, connectedComponent_eq_singleton,
      PreconnectedSpace.connectedComponent_eq_univ]
  let e : H ≃ₜ X := (Homeomorph.setCongr h).trans (copy _)
  have : AdmitsTopologicalGroupStructure H := ⟨inferInstance, inferInstance⟩
  exact Homeomorph.admitsTopologicalGroupStructure_of_homeomorph e

/-- Each copy is clopen and thus inherits the compact-open group property. -/
theorem compactOpenHomeoGroup_of_prod [Nonempty D] [DiscreteTopology D]
    [CompactOpenHomeoGroup (D × X)] : CompactOpenHomeoGroup X := by
  obtain ⟨d⟩ := ‹Nonempty D›
  have h : IsClopen (({d} : Set D) ×ˢ (univ : Set X)) :=
    ⟨isClosed_singleton.prod isClosed_univ, (isOpen_discrete _).prod isOpen_univ⟩
  exact (Homeomorph.compactOpenHomeoGroup_iff (copy d)).mp (compactOpenHomeoGroup_of_isClopen h)

/-- Matching countable dense sets on every copy at once gives a match on a single copy. -/
theorem cdh_of_prod [Nonempty D] [DiscreteTopology D] [Countable D] [PreconnectedSpace X]
    [CountableDenseHomogeneousSpace (D × X)] : CountableDenseHomogeneousSpace X := by
  obtain ⟨d⟩ := ‹Nonempty D›
  refine ⟨fun A B ha hda hb hdb ↦ ?_⟩
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨Homeomorph.refl X, Subsingleton.elim _ _⟩
  | inr h =>
    obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out _ _
      ((countable_univ (α := D)).prod ha) (dense_univ.prod hda)
      (countable_univ.prod hb) (dense_univ.prod hdb)
    refine ⟨slice f d, Set.ext fun y ↦ ?_⟩
    constructor
    · rintro ⟨x, hx, rfl⟩
      have hm : f (d, x) ∈ (univ : Set D) ×ˢ B :=
        hf ▸ mem_image_of_mem f (show (d, x) ∈ (univ : Set D) ×ˢ A from ⟨trivial, hx⟩)
      exact hm.2
    · intro hy
      obtain ⟨x, rfl⟩ := (slice f d).surjective y
      have hm : f (d, x) ∈ f '' ((univ : Set D) ×ˢ A) := by
        rw [hf]
        exact ⟨trivial, hy⟩
      obtain ⟨p, hp, he⟩ := hm
      have hpx : p = (d, x) := f.injective he
      subst p
      exact ⟨x, hp.2, rfl⟩

end TopologyByExample.HomeoGroups.Copies
