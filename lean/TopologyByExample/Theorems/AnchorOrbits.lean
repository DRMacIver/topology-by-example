/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Anchor
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Data.Set.Finite.Powerset

/-!
# Infinitely many orbits from the finite indices

The points specialising to a point indexed by a finite set are the
anchor and the points indexed by its subsets. Their finite cardinalities
are unbounded. This persists in any ambient space containing the extension
as an open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Anchor

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def above (y : Y) : Set Y := {z | z ⤳ y}

private theorem above_image {i : X → Y} (hi : IsOpenEmbedding i) (x : X) :
    above (i x) = i '' above x := by
  ext z
  constructor
  · intro h
    obtain ⟨z, rfl⟩ := Specializes.mem_open h hi.isOpen_range (mem_range_self x)
    exact mem_image_of_mem _ (show z ∈ above x from hi.isInducing.specializes_iff.mp h)
  · rintro ⟨z, hz, rfl⟩
    exact hi.isInducing.specializes_iff.mpr hz

private theorem bound [FinitelyManyOrbitsSpace Y] : ∃ n : ℕ, ∀ y : Y, (above y).ncard ≤ n := by
  obtain ⟨S, hs, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace Y)
  obtain ⟨n, hn⟩ := (hs.image (fun s ↦ (above s).ncard)).bddAbove
  refine ⟨n, fun y ↦ ?_⟩
  obtain ⟨s, hs, e, rfl⟩ := h y
  rw [above_image e.isOpenEmbedding, ncard_image_of_injective _ e.injective]
  exact hn (mem_image_of_mem _ hs)

variable (o : X)

private theorem finite_above [T1Space X] (D : Index X) (hd : D.val.Finite) :
    (above (tip o D)).Finite := by
  let S : Set (Index X) := {E | E.val ⊆ D.val}
  have hs : S.Finite := hd.powerset.preimage Subtype.val_injective.injOn
  apply ((hs.image (tip o)).insert (old o o)).subset
  rintro (x | E) hz
  · change old o x ⤳ tip o D at hz
    by_cases hx : x = o
    · exact Or.inl (congrArg (old o) hx)
    have hu : IsOpen ({old o x}ᶜ : Set (Space o)) := by
      have he : old o ⁻¹' ({old o x}ᶜ : Set (Space o)) = {x}ᶜ := by
        ext y
        exact not_congr (old_injective o).eq_iff
      rw [isOpen_iff, he]
      refine ⟨isClosed_singleton.isOpen_compl, fun F _ ↦ ⟨Ne.symm hx, ?_, ?_⟩⟩
      · exact (countable_singleton x).mono (closure_minimal
          (fun _ h ↦ not_not.mp h.2) isClosed_singleton)
      · exact fun _ _ h ↦ (old_ne_tip o _ _ (Eq.symm h)).elim
    exact (hz.mem_open hu (fun h ↦ old_ne_tip o _ _ (Eq.symm h)) rfl).elim
  · let U : Set (Space o) := {z | Sum.elim (fun _ ↦ True) (fun F : Index X ↦ F ∈ S) z}
    have hu : IsOpen U := by
      refine ⟨isOpen_univ, fun F hf ↦ ⟨trivial, ?_, fun B h ↦ h.trans hf⟩⟩
      change (closure (F.val \ univ)).Countable
      simp
    have hm : tip o D ∈ U := Subset.rfl
    change tip o E ⤳ tip o D at hz
    have he : tip o E ∈ U := hz.mem_open hu hm
    exact Or.inr ⟨E, he, rfl⟩

/-- An open copy of the extension forces infinitely many orbits. -/
theorem infinite_orbits [T1Space X] [Infinite X] {i : Space o → Y} (hi : IsOpenEmbedding i) :
    ¬FinitelyManyOrbitsSpace Y := by
  intro h
  obtain ⟨n, hn⟩ := bound (Y := Y)
  obtain ⟨F, -, hf, he⟩ := (infinite_univ (α := X)).exists_subset_ncard_eq (n + 1)
  let D : Index X := ⟨F, hf.countable⟩
  have hu := hn (i (tip o D))
  rw [above_image hi, ncard_image_of_injective _ hi.injective] at hu
  let j := fun x : X ↦ tip o ⟨{x}, countable_singleton x⟩
  have hj : Function.Injective j := by
    intro x y hxy
    have ht : Function.Injective (tip o) := Sum.inr_injective
    exact singleton_injective (congrArg Subtype.val (ht hxy))
  have hm (x) (hx : x ∈ F) : j x ∈ above (tip o D) :=
    specializes_iff_forall_open.mpr fun _ ho ht ↦
      (ho.2 D ht).2.2 _ (singleton_subset_iff.mpr hx)
  have hle := ncard_le_ncard_of_injOn j hm hj.injOn (finite_above o D hf)
  rw [he] at hle
  exact Nat.not_succ_le_self n (hle.trans hu)

end TopologyByExample.Anchor
