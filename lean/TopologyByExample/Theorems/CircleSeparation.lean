/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArgumentSubgroup
public import TopologyByExample.Theorems.PeanoRecognition
import Mathlib.Topology.Constructions.SumProd

/-!
# Separating maps by a circle and a continuous argument

A simple closed curve in a one-dimensional normal Hausdorff space
can be retracted onto while sending any disjoint closed subset to
one point. This yields clopen sets in the compact-open topology
separating maps with disjoint images of a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T2Space Y] [NormalSpace Y] [DimAtMostOneSpace Y]

/-- The circle extension theorem with a prescribed constant value
on a disjoint closed set. -/
theorem circle_extension_of_disjoint {e : C(Circle, Y)} (he : Injective e)
    {K : Set Y} (hk : IsClosed K) (hd : Disjoint (range e) K) :
    ∃ r : C(Y, Circle), (∀ z, r (e z) = z) ∧ ∀ y ∈ K, r y = 1 := by
  have hsep : ∀ z (y : K), e z ≠ y.val := fun z y h ↦
    disjoint_left.mp hd (mem_range_self z) (h.symm ▸ y.property)
  have hi := he.sumElim Subtype.val_injective hsep
  have hem := (e.continuous.isClosedEmbedding he).sumElim hk.isClosedEmbedding_subtypeVal hi
  let g : C(Circle ⊕ K, Circle) :=
    ⟨Sum.elim id (fun _ ↦ 1), continuous_id.sumElim continuous_const⟩
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension hem g
  exact ⟨r, fun z ↦ hr (Sum.inl z), fun y hy ↦ hr (Sum.inr ⟨y, hy⟩)⟩

/-- Circle images which are disjoint, at least one of them simple,
can be distinguished by a clopen set in the mapping space. -/
theorem exists_isClopen_of_disjoint_circle_images (f g : C(X, Y)) (e : C(Circle, X))
    (hi : Injective (f.comp e)) (hd : Disjoint (range (f.comp e)) (range (g.comp e))) :
    ∃ S : Set C(X, Y), IsClopen S ∧ f ∈ S ∧ g ∉ S := by
  obtain ⟨r, hr, hg⟩ := circle_extension_of_disjoint hi
    (isCompact_range (g.comp e).continuous).isClosed hd
  let F : C(X, Y) → C(Circle, Circle) := fun h ↦ r.comp (h.comp e)
  have hf : Continuous F :=
    (ContinuousMap.continuous_postcomp r).comp (ContinuousMap.continuous_precomp e)
  refine ⟨_, ((isClopen_argumentSubgroup Circle).preimage hf).compl, ?_, ?_⟩
  · have he : F f = ContinuousMap.id Circle := ContinuousMap.ext hr
    change F f ∉ argumentSubgroup Circle
    rw [he]
    exact id_notMem_argumentSubgroup
  · refine fun h ↦ h (show F g ∈ argumentSubgroup Circle from ?_)
    exact ⟨0, fun z ↦ Circle.exp_zero.trans (hg _ (mem_range_self z)).symm⟩

end TopologyByExample
