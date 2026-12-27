/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes
public import TopologyByExample.Theorems.WeakProductNetworkBoxes
public import Mathlib.Data.Set.Finite.Range

/-!
# Finite witnesses for external networks

Each finite set supplies a countable family of subsets. At a limit
point the requested neighbourhood can be refined by one such subset
from a finite selection of the approximating points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

/-- The finite-set characterization of monotone monolithicity,
allowing a restriction on the sets whose closures are tested. -/
def Selectors {Y : Type} [TopologicalSpace Y] (Small : Set Y → Prop) : Prop :=
  ∃ N : Set Y → Set (Set Y), (∀ F : Set Y, F.Finite → (N F).Countable) ∧
    ∀ A : Set Y, Small A → ∀ x ∈ closure A, ∀ U : Set Y, IsOpen U → x ∈ U →
      ∃ F ⊆ A, F.Finite ∧ ∃ P ∈ N F, x ∈ P ∧ P ⊆ U

variable {I : Type} {X : I → Type} {b : ∀ i, X i}

/-- The finite collection of coordinates used by finitely many points. -/
def used (F : Set (Space b)) : Set I := ⋃ x ∈ F, supp x

theorem used_finite {F : Set (Space b)} (hf : F.Finite) : (used F).Finite :=
  hf.biUnion fun x _ ↦ supp_finite x

/-- All the factor sets available from subsets of this finite sample. -/
def available (N : ∀ i, Set (X i) → Set (Set (X i))) (F : Set (Space b)) (i : I) :
    Set (Set (X i)) :=
  ⋃ S ∈ 𝒫 ((fun z : Space b ↦ z.val i) '' F), N i S

theorem available_countable {N : ∀ i, Set (X i) → Set (Set (X i))}
    (h : ∀ i (F : Set (X i)), F.Finite → (N i F).Countable) {F : Set (Space b)} (hf : F.Finite)
    (i : I) : (available N F i).Countable := by
  have hi := hf.image (fun z : Space b ↦ z.val i)
  exact hi.powerset.countable.biUnion fun S hs ↦ h i S (hi.subset hs)

variable [∀ i, TopologicalSpace (X i)]

theorem seen_support [∀ i, T1Space (X i)] {A : Set (Space b)} {x : Space b}
    (h : x ∈ closure A) : ∃ z ∈ A, supp x ⊆ supp z := by
  obtain ⟨z, hx, hz⟩ := mem_closure_iff_nhds.mp h _ (preserve_support x)
  exact ⟨z, hz, hx⟩

theorem seen_choice {A : Set (Space b)} {x : Space b} (hx : x ∈ closure A)
    {Small : ∀ i, Set (X i) → Prop} {N : ∀ i, Set (X i) → Set (Set (X i))}
    (h : ∀ i B, Small i B → ∀ t ∈ closure B, ∀ U : Set (X i), IsOpen U → t ∈ U →
      ∃ F ⊆ B, F.Finite ∧ ∃ P ∈ N i F, t ∈ P ∧ P ⊆ U)
    (i : I) (ha : Small i ((fun z : Space b ↦ z.val i) '' A)) {V : Set (X i)}
    (hv : IsOpen V) (hm : x.val i ∈ V) :
    ∃ F ⊆ A, F.Finite ∧ ∀ H : Set (Space b), F ⊆ H →
      ∃ P ∈ available N H i, x.val i ∈ P ∧ P ⊆ V := by
  have he := image_closure_subset_closure_image (continuous_coord (b := b) i)
    (mem_image_of_mem _ hx)
  obtain ⟨D, hd, hf, P, hp, hpx, hs⟩ := h i _ ha _ he V hv hm
  obtain ⟨F, hfa, hff, rfl⟩ := hf.exists_subset_finite_image_eq hd
  exact ⟨F, hfa, hff, fun H hh ↦
    ⟨P, mem_iUnion₂.mpr ⟨_, image_mono hh, hp⟩, hpx, hs⟩⟩

end TopologyByExample.WeakProduct
