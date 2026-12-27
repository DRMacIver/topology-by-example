/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes
public import TopologyByExample.Theorems.WeakProductSections

/-!
# Separating a closed pair in a countable projection

Use Lindelöfness to retain countably many finite cylinders missing one
of two closed sets. Every projection retaining those coordinates keeps
even the closures of the images disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Dimension

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

/-- The finite coordinates on which a set depends. -/
def determined (U : Set (Space b)) (F : Set I) : Prop :=
  ∀ x ∈ U, ∀ y : Space b, (∀ i ∈ F, x.val i = y.val i) → y ∈ U

theorem local_test {U : Set (Space b)} {x : Space b} (h : U ∈ 𝓝 x) :
    ∃ V : Set (Space b), ∃ F : Set I, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ F.Finite ∧
      determined V F := by
  obtain ⟨F, hf, B, ho, hm, he⟩ := cylinder h
  let V := {z : Space b | ∀ i ∈ F, z.val i ∈ B i}
  refine ⟨V, F, ?_, fun i _ ↦ hm i, fun z ↦ he z, hf, fun z hz y he i hi ↦ ?_⟩
  · exact isOpen_iff_mem_nhds.mpr fun z hz ↦
      eventually_box hf z B fun i hi ↦ (ho i).mem_nhds (hz i hi)
  rw [← he i hi]
  exact hz i hi

theorem portion_onto (J : Set I) : Function.Surjective (portion (b := b) J) := by
  let z : Part b Jᶜ := ⟨_, finite_empty.subset fun _ h ↦ (h rfl).elim⟩
  exact fun x ↦ ⟨_, congrArg Prod.fst ((separateParts J b).apply_symm_apply (x, z))⟩

theorem reflected {V A : Set (Space b)} {F J : Set I} (ho : IsOpen V)
    (h : determined V F) (hs : F ⊆ J) (hd : Disjoint V A) {x : Space b} (hx : x ∈ V) :
    portion J x ∉ closure (portion J '' A) := by
  have hp : IsOpenMap (portion (b := b) J) :=
    isOpenMap_fst.comp (separateParts J b).isOpenMap
  intro hc
  obtain ⟨_, ⟨y, hy, rfl⟩, z, hz, he⟩ :=
    mem_closure_iff.mp hc _ (hp V ho) (mem_image_of_mem _ hx)
  exact disjoint_left.mp hd (h y hy z fun i hi ↦
    congrArg (fun v : Part b J ↦ v.val ⟨i, hs hi⟩) he.symm) hz

end Dimension

end TopologyByExample.WeakProduct
