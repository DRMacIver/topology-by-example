/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.LinearAlgebra.Countable

/-!
# A closed countable obstruction to complete Baireness

An infinite group embedded in a product of finite groups has no isolated
points. If closures of countable sets are countable, take the closure of any
countably infinite subgroup. This closed subspace is not Baire.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

variable {I D G : Type*} [TopologicalSpace D] [AddGroup D] [Finite D]
  [TopologicalSpace G] [T1Space G] [AddCommGroup G] [Infinite G]

private theorem not_baire [Countable G] (e : G →+ (I → D)) (he : IsEmbedding e) :
    ¬ BaireSpace G := by
  intro h
  obtain ⟨x, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun i : G ↦ ({i} : Set G)) (fun _ ↦ isClosed_singleton)
    (eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨i, rfl⟩)
  obtain ⟨U, hu, hU⟩ := he.isInducing.isOpen_iff.mp (isOpen_interior (s := {x}))
  have hyu : e y ∈ U := by
    rw [← hU] at hy
    exact hy
  obtain ⟨J, u, hj, hs⟩ := isOpen_pi_iff.mp hu _ hyu
  obtain ⟨p, q, hpq, hagree⟩ :=
    Finite.exists_ne_map_eq_of_infinite (fun g : G ↦ fun j : J ↦ e g j)
  have hz : y + (p - q) ∈ e ⁻¹' U := by
    apply hs
    intro j h
    have heq : e p j = e q j := congrFun hagree ⟨j, h⟩
    rw [map_add, map_sub, Pi.add_apply, Pi.sub_apply, heq, sub_self, add_zero]
    exact (hj j h).2
  rw [hU] at hz
  have hzy : y + (p - q) = y :=
    (mem_singleton_iff.mp (interior_subset hz)).trans
      (mem_singleton_iff.mp (interior_subset hy)).symm
  exact hpq (sub_eq_zero.mp (add_left_cancel (hzy.trans (add_zero y).symm)))

/-- An infinite Hausdorff abelian group embedded in a product of finite groups
cannot be completely Baire if every countable set has countable closure. -/
theorem not_completelyBaire [IsTopologicalAddGroup G]
    (e : G →+ (I → D)) (he : IsEmbedding e)
    (hc : ∀ A : Set G, A.Countable → (closure A).Countable) :
    ¬ CompletelyBaire G := by
  let f := Infinite.natEmbedding G
  let H := (Submodule.span ℤ (range f)).toAddSubgroup
  let K := H.topologicalClosure
  have hcount : Countable (Submodule.span ℤ (range f)) := inferInstance
  have : Countable K := (hc (H : Set G) (countable_coe_iff.mp hcount)).to_subtype
  have hi (n) : f n ∈ K := H.le_topologicalClosure
    (Submodule.subset_span (mem_range_self n) : f n ∈ Submodule.span ℤ (range f))
  have : Infinite K := Infinite.of_injective (fun n ↦ (⟨f n, hi n⟩ : K))
    (fun _ _ h ↦ f.injective (congrArg Subtype.val h))
  exact fun h ↦ not_baire (e.comp K.subtype) (he.comp IsEmbedding.subtypeVal)
    (h _ H.isClosed_topologicalClosure)

end TopologyByExample.LuzinBoolean
