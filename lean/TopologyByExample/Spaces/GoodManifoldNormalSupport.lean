/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedImageNormality
public import TopologyByExample.Operators.Sum

/-!
# Closed normal neighbourhoods and separation

These separation lemmas support the normality proof for Good's surface. A finite
closed union of normal subspaces is normal. A closed set lying in the interior
of a closed normal subspace can be separated from every disjoint closed set of
the ambient space. The argument uses actual open sets and closed neighbourhoods,
without a formula that subtracts an arbitrary open set from another open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

variable {X : Type*} [TopologicalSpace X]

/-- A finite union of closed normal subspaces is normal. -/
theorem normalSpace_closed_union {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    [NormalSpace A] [NormalSpace B] : NormalSpace (A ∪ B : Set X) := by
  let f : A ⊕ B → X := Sum.elim Subtype.val Subtype.val
  have hfc : Continuous f := continuous_subtypeVal.sumElim continuous_subtypeVal
  have hfclosed : IsClosedMap f :=
    hA.isClosedMap_subtypeVal.sumElim hB.isClosedMap_subtypeVal
  have hfmem (p : A ⊕ B) : f p ∈ A ∪ B := by
    cases p with
    | inl p => exact Or.inl p.property
    | inr p => exact Or.inr p.property
  let g : A ⊕ B → (A ∪ B : Set X) := fun p ↦ ⟨f p, hfmem p⟩
  apply normalSpace_of_closed_continuous_surjective (f := g) (hfc.subtype_mk hfmem)
  · intro C hC
    have he : g '' C = Subtype.val ⁻¹' (f '' C) := by
      ext p
      constructor
      · rintro ⟨q, hq, rfl⟩
        exact ⟨q, hq, rfl⟩
      · rintro ⟨q, hq, hqp⟩
        exact ⟨q, hq, Subtype.ext hqp⟩
    rw [he]
    exact (hfclosed C hC).preimage continuous_subtypeVal
  · rintro ⟨x, hx | hx⟩
    · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
    · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩

/-- A closed normal neighbourhood suffices to separate a closed set globally. -/
theorem separatedNhds_of_closed_normal_neighbourhood {A B H : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hH : IsClosed H) [NormalSpace H] (hAH : A ⊆ interior H) : SeparatedNhds A B := by
  let C : Set H := Subtype.val ⁻¹' A
  let O : Set H := Subtype.val ⁻¹' (interior H ∩ Bᶜ)
  have hC : IsClosed C := hA.preimage continuous_subtypeVal
  have hO : IsOpen O := (isOpen_interior.inter hB.isOpen_compl).preimage continuous_subtypeVal
  have hCO : C ⊆ O := fun x hx ↦ ⟨hAH hx, fun hb ↦ disjoint_left.1 hAB hx hb⟩
  obtain ⟨U, hU, hCU, hUO⟩ := normal_exists_closure_subset hC hO hCO
  obtain ⟨V, hV, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.1 hU
  let F : Set X := Subtype.val '' closure (Subtype.val ⁻¹' V : Set H)
  have hF : IsClosed F := hH.isClosedMap_subtypeVal _ isClosed_closure
  refine ⟨V ∩ interior H, Fᶜ, hV.inter isOpen_interior, hF.isOpen_compl, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨hCU (a := ⟨x, interior_subset (hAH hx)⟩) hx, hAH hx⟩
  · intro x hx
    rintro ⟨y, hy, rfl⟩
    exact (hUO hy).2 hx
  · apply disjoint_left.2
    intro x hx hxn
    exact hxn ⟨⟨x, interior_subset hx.2⟩, subset_closure hx.1, rfl⟩

/-- For each disjoint closed pair it is enough that one member have a closed normal
neighbourhood. The choice may depend on the pair. -/
theorem normalSpace_of_closed_normal_neighbourhoods
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      (∃ H : Set X, IsClosed H ∧ NormalSpace H ∧ A ⊆ interior H) ∨
      (∃ H : Set X, IsClosed H ∧ NormalSpace H ∧ B ⊆ interior H)) : NormalSpace X := by
  constructor
  intro A B hA hB hAB
  rcases h A B hA hB hAB with ⟨H, hH, hN, hAH⟩ | ⟨H, hH, hN, hBH⟩
  · let := hN
    exact separatedNhds_of_closed_normal_neighbourhood hA hB hAB hH hAH
  · let := hN
    exact (separatedNhds_of_closed_normal_neighbourhood hB hA hAB.symm hH hBH).symm

end TopologyByExample.GoodManifold
