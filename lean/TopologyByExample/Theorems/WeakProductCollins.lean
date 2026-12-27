/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes
public import TopologyByExample.Theorems.WeakProductNetworkBoxes

/-!
# Preservation of the Collins–Roscoe property

The point family at a tuple only needs to use the finitely many
coordinates in its support. Values outside this set are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

/-- Countable families giving the Collins–Roscoe property. -/
def CollinsRoscoe (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ G : Y → Set (Set Y), (∀ y, (G y).Countable) ∧
    ∀ x U, IsOpen U → x ∈ U →
      ∃ V : Set Y, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
        ∀ y ∈ V, ∃ P ∈ G y, x ∈ P ∧ P ⊆ U

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

/-- Weak products preserve the Collins–Roscoe property. -/
theorem collins_roscoe [∀ i, T1Space (X i)] (h : ∀ i, CollinsRoscoe (X i)) :
    CollinsRoscoe (Space b) := by
  choose G hg hr using h
  refine ⟨fun y ↦ pieces b (supp y) fun i ↦ G i (y.val i),
    fun y ↦ pieces_countable _ _ _ (supp_finite y) fun i ↦ hg i _, ?_⟩
  intro x U ho hx
  obtain ⟨S, hs, V, hv, hvx, he⟩ := cylinder (ho.mem_nhds hx)
  choose W hw hxm hsub hw' using fun i ↦ hr i _ _ (hv i) (hvx i)
  have ha := eventually_box hs x W fun i _ ↦ (hw i).mem_nhds (hxm i)
  obtain ⟨R, hr, ho, hm⟩ := mem_nhds_iff.mp ((preserve_support x).and ha)
  refine ⟨R, ho, hm, fun y hy ↦ he y fun i hi ↦ hsub i ((hr hy).2 i hi), ?_⟩
  intro y h
  obtain ⟨hy, hy'⟩ := hr h
  obtain ⟨P, hp, hx', hb⟩ := pieces_refine hy hvx (F := S)
    (N := fun i ↦ G i (y.val i)) fun i _ hi ↦ hw' i _ (hy' i hi)
  exact ⟨P, hp, hx', fun z hz ↦ he z (hb z hz)⟩

end TopologyByExample.WeakProduct
