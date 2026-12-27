/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ClopenPartition
import Mathlib.Logic.Equiv.List

/-!
# Uncountably many clopens force an infinite clopen partition

Choose countably many clopens separating every ordered pair separated
by some clopen. Without an infinite clopen partition, a finite-subcover
argument applied first to the complement and then to the clopen itself
expresses each clopen by finitely many members of this family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]

/-- Countably many clopens capture all separations by clopens. -/
theorem countable_separations (X : Type*) [TopologicalSpace X] [SecondCountableTopology X] :
    ∃ C : ℕ → Set X, (∀ n, IsClopen (C n)) ∧
      ∀ U : Set X, IsClopen U → ∀ x ∈ U, ∀ y ∉ U, ∃ n, x ∈ C n ∧ y ∉ C n := by
  let I := {s : Set X // IsClopen s}
  let D := fun i : I ↦ i.val ×ˢ i.valᶜ
  have : Nonempty I := ⟨⟨∅, isClopen_empty⟩⟩
  have hl := HereditarilyLindelofSpace.isLindelof (⋃ i, D i)
  obtain ⟨f, hf⟩ := hl.indexed_countable_subcover D
    (fun i ↦ i.property.isOpen.prod i.property.isClosed.isOpen_compl) Subset.rfl
  refine ⟨fun n ↦ (f n).val, fun n ↦ (f n).property, fun U hu x hx y hy ↦ ?_⟩
  have hm : (x, y) ∈ ⋃ i, D i := mem_iUnion.mpr ⟨⟨U, hu⟩, hx, hy⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hf hm)
  exact ⟨n, hn.1, hn.2⟩

private theorem basic_clopens (hp : ¬ HasClopenPartition X) :
    ∃ G : Finset ℕ → Set X, (∀ s, IsClopen (G s)) ∧
      ∀ U : Set X, IsClopen U → ∀ x ∈ U, ∃ s, x ∈ G s ∧ G s ⊆ U := by
  classical
  obtain ⟨C, hc, hsep⟩ := countable_separations X
  refine ⟨fun s ↦ ⋂ n ∈ s, C n, fun s ↦ isClopen_biInter_finset (fun n _ ↦ hc n),
    fun U hu x hx ↦ ?_⟩
  let I := {n // x ∈ C n}
  have hcov : Uᶜ ⊆ ⋃ i : I, (C i.val)ᶜ := by
    intro y hy
    obtain ⟨n, hn, hn'⟩ := hsep U hu x hx y hy
    exact mem_iUnion.mpr ⟨⟨n, hn⟩, hn'⟩
  obtain ⟨t, ht⟩ := finite_clopen_cover hp hu.compl _ (fun i : I ↦ (hc i.val).compl) hcov
  refine ⟨t.image Subtype.val, mem_iInter₂.mpr ?_, fun y hy ↦ ?_⟩
  · intro n hn
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hn
    exact i.property
  · by_contra he
    obtain ⟨i, hi, hnot⟩ := mem_iUnion₂.mp (ht he)
    exact hnot (mem_iInter₂.mp hy i.val (Finset.mem_image_of_mem _ hi))

/-- With no countably infinite clopen partition there are only countably
many clopen sets. No separation condition on the space is needed. -/
theorem countable_clopens (hp : ¬ HasClopenPartition X) :
    {U : Set X | IsClopen U}.Countable := by
  classical
  obtain ⟨G, hg, hb⟩ := basic_clopens hp
  refine (Set.countable_range (fun T : Finset (Finset ℕ) ↦ ⋃ s ∈ T, G s)).mono ?_
  intro U hu
  let I := {s // G s ⊆ U}
  have hcov : U ⊆ ⋃ i : I, G i.val := by
    intro x hx
    obtain ⟨s, hs, hs'⟩ := hb U hu x hx
    exact mem_iUnion.mpr ⟨⟨s, hs'⟩, hs⟩
  obtain ⟨t, ht⟩ := finite_clopen_cover hp hu _ (fun i : I ↦ hg i.val) hcov
  refine ⟨t.image Subtype.val, subset_antisymm ?_ ?_⟩
  · refine iUnion₂_subset fun s hs ↦ ?_
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs
    exact i.property
  · intro x hx
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (ht hx)
    exact mem_iUnion₂.mpr ⟨i.val, Finset.mem_image_of_mem _ hi, hm⟩

theorem exists_clopen_partition (h : ¬ {U : Set X | IsClopen U}.Countable) :
    HasClopenPartition X := Classical.byContradiction fun hp ↦ h (countable_clopens hp)

omit [SecondCountableTopology X] in
theorem clopen_union_partition {C : ℕ → Set X} (hc : ∀ i, IsClopen (C i))
    (hd : Pairwise (Disjoint on C)) (hu : ⋃ i, C i = univ) (s : Set ℕ) :
    IsClopen (⋃ i ∈ s, C i) := by
  have he : (⋃ i ∈ s, C i)ᶜ = ⋃ i ∈ sᶜ, C i := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, C i from hu.symm ▸ mem_univ x)
      exact mem_iUnion₂.mpr ⟨i, fun h ↦ hx (mem_iUnion₂.mpr ⟨i, h, hi⟩), hi⟩
    · intro hx h
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
      exact Set.disjoint_left.mp (hd (show i ≠ j from fun e ↦ hi (e.symm ▸ hj))) hxi hxj
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_biUnion fun i _ ↦ (hc i).isOpen⟩
  rw [he]
  exact isOpen_biUnion fun i _ ↦ (hc i).isOpen

end TopologyByExample.ConnectedCuts
