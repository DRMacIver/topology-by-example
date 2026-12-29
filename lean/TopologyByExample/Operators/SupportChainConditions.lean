/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.LocalCountabilityMaps
import TopologyByExample.Theorems.LocalPiBaseCriteria

/-!
# Chain conditions in finite support extensions

In a disjoint open family at most one member contains a vertex, since
every such member contains the empty vertex. This works locally over a
union of neighbourhoods of the finitely many points in a support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X]

private theorem ccc_over {ι : Type*} [Countable ι] (V : ι → Set X)
    (hc : ∀ i, HasCountableChainCondition (V i)) :
    HasCountableChainCondition {z : FiniteSupportExtension X | (support z : Set X) ⊆ ⋃ i, V i} := by
  let S := {z : FiniteSupportExtension X | (support z : Set X) ⊆ ⋃ i, V i}
  let p : S := ⟨vertex ∅, by simp [S]⟩
  let f (i : ι) (x : V i) : S :=
    ⟨base x, by simpa [S] using (mem_iUnion.mpr ⟨i, x.property⟩ : x.val ∈ ⋃ j, V j)⟩
  have hf (i : ι) : Continuous (f i) :=
    (continuous_base.comp continuous_subtypeVal).subtype_mk _
  intro B ho hd
  have hp : {U ∈ B | p ∈ U}.Subsingleton := by
    rintro U ⟨hu, hu'⟩ W ⟨hw, hw'⟩
    exact hd.elim hu hw (not_disjoint_iff.mpr ⟨p, hu', hw'⟩)
  have hi (i : ι) := countable_setOf_preimage_nonempty_of_ccc (hf i) (hc i)
    (fun U hU ↦ (ho U hU).1) hd
  refine (hp.countable.union (countable_iUnion hi)).mono fun U hU ↦ ?_
  obtain ⟨⟨x | A, hx⟩, hy⟩ := (ho U hU).2
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hx (by simp : x ∈ (support (base x) : Set X)))
    exact Or.inr (mem_iUnion.mpr ⟨i, hU, ⟨x, hi⟩, hy⟩)
  refine Or.inl ⟨hU, ?_⟩
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho U hU).1
  rw [← he] at hy ⊢
  exact (isOpen_iff.mp hw).2 A hy (vertex ∅) (Finset.empty_subset _)

/-- The countable chain condition passes both ways through the extension. -/
theorem ccc_iff : HasCountableChainCondition (FiniteSupportExtension X) ↔
    HasCountableChainCondition X := by
  refine ⟨ccc_of_isOpenEmbedding isOpenEmbedding_base, fun h ↦ ?_⟩
  have hu := (Homeomorph.countableChainCondition_iff (Homeomorph.Set.univ X)).mpr h
  apply (Homeomorph.countableChainCondition_iff (Homeomorph.Set.univ _)).mp
  have hv := ccc_over (fun _ : Unit ↦ (univ : Set X)) (fun _ ↦ hu)
  have he : {z : FiniteSupportExtension X | (support z : Set X) ⊆ ⋃ _ : Unit, univ} =
      univ := eq_univ_of_forall fun _ _ _ ↦ mem_iUnion.mpr ⟨(), trivial⟩
  rw [he] at hv
  exact hv

/-- A finite support needs only finitely many neighbourhoods satisfying the chain condition. -/
theorem locallyCCC_iff : LocallyCCCSpace (FiniteSupportExtension X) ↔ LocallyCCCSpace X := by
  refine ⟨fun _ ↦ LocallyCCCSpace.of_openEmbedding isOpenEmbedding_base, fun _ ↦ ⟨?_⟩⟩
  intro z
  choose V ho hv hc using fun x : support z ↦ LocallyCCCSpace.exists_open x.val
  refine ⟨_, (isOpen_support_subset (isOpen_iUnion ho)).mem_nhds ?_, ccc_over V hc⟩
  intro x hx
  exact mem_iUnion.mpr ⟨⟨x, hx⟩, hv _⟩

end TopologyByExample.FiniteSupportExtension
