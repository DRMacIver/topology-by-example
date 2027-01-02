/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Pieces.Pullback
public import TopologyByExample.Theorems.BorelGaps.Model
public import Mathlib.Topology.Separation.Regular

/-!
# Regions on which the restricted ideals are generated

We ask for generation on every restriction over the region, with
arbitrary injective labels. Shrinking such a region therefore preserves
this property. The points in no such clopen region form a closed set
of accumulation points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} {p : X → (ℕ → Bool)} {I : Bool → Set (Set X)}
  {V W : Set (ℕ → Bool)} {z : ℕ → Bool}

/-- Both families are generated on all restrictions with codes in this region. -/
def GeneratedOn (p : X → (ℕ → Bool)) (I : Bool → Set (Set X)) (V : Set (ℕ → Bool)) : Prop :=
  ∀ {Y : Type} (f : Y → X), Injective f → (∀ y, p (f y) ∈ V) →
    ∀ i, Generated (traceAlong f (I i))

/-- The complement of the union of the clopens with generated restrictions. -/
def residue (p : X → (ℕ → Bool)) (I : Bool → Set (Set X)) : Set (ℕ → Bool) :=
  (⋃₀ {V | IsClopen V ∧ GeneratedOn p I V})ᶜ

/-- Shrinking the region preserves generation on all restrictions. -/
theorem GeneratedOn.mono (hv : GeneratedOn p I V) (h : W ⊆ V) :
    GeneratedOn p I W :=
  fun f hf hw ↦ hv f hf fun y ↦ h (hw y)

/-- The points outside the union of the good clopens form a closed set. -/
theorem isClosed_residue (p : X → (ℕ → Bool)) (I : Bool → Set (Set X)) :
    IsClosed (residue p I) := by
  apply IsOpen.isClosed_compl
  apply isOpen_sUnion
  exact fun _ hv ↦ hv.1.isOpen

/-- A point in the residue cannot lie in any clopen with generated restrictions. -/
theorem not_generatedOn_of_mem_residue (hz : z ∈ residue p I)
    (hv : IsClopen V) (hm : z ∈ V) : ¬ GeneratedOn p I V :=
  fun hg ↦ hz (mem_sUnion.mpr ⟨V, ⟨hv, hg⟩, hm⟩)

/-- Failure of generation on the ground set rules out generation on the whole cube. -/
theorem not_generatedOn_univ (p : X → (ℕ → Bool)) (hn : ¬ Generated (I false)) :
    ¬ GeneratedOn p I univ := by
  intro hg
  have h := hg id injective_id (fun _ ↦ mem_univ _) false
  have he : traceAlong id (I false) = I false := by
    ext A
    change id '' A ∈ I false ↔ A ∈ I false
    rw [image_id]
  exact hn (he ▸ h)

variable [Countable X]

/-- On a region with finite preimage both restrictions are power sets. -/
theorem generatedOn_of_finite (ho : ∀ i, orth (I i) = I (!i))
    (h : (p ⁻¹' V).Finite) : GeneratedOn p I V := by
  intro Y f hf hv i
  have : Countable Y := hf.countable
  have he : traceAlong f (I i) = univ := by
    refine eq_univ_of_forall fun A ↦ (bipolar_of_mutual ho i).finite_mem (h.subset ?_)
    rintro _ ⟨y, _, rfl⟩
    exact hv y
  rw [he]
  exact generated_univ _

/-- Every point of the residue accumulates infinitely many ground points. -/
theorem residue_subset_acc (ho : ∀ i, orth (I i) = I (!i)) :
    residue p I ⊆ {z | Acc p univ z} := by
  intro z hz U hu hn
  obtain ⟨V, ⟨hv, hm⟩, hs⟩ := (nhds_basis_isClopen z).mem_iff.mp hu
  exact not_generatedOn_of_mem_residue hz hv hm
    (generatedOn_of_finite ho (hn.subset fun _ hy ↦ ⟨mem_univ _, hs hy⟩))

end TopologyByExample.Alpha.Transversal.Separation
