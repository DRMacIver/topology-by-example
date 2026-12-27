/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EdgeGraph.Eliminate
public import TopologyByExample.Theorems.LocallyFreeFundamentalGroups

/-!
# Eliminating relators by a change of basis

A generating family of the right size in a finite rank free group
is a basis. A presentation complex can therefore be simplified by
simultaneously contracting the disks of all relators in such a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel

/-! ## Elimination using a free basis

For a finite rank free group, a generating family of the same size
as the alphabet is a basis. When this family includes indexed relators,
one can eliminate all of them at once from the presentation complex.
-/

section

open Function

open PresentationMoves EdgeGraph
open scoped ContinuousMap

namespace Basis

variable {I J E L A : Type}

/-- The labels of relations other than the selected ones. -/
abbrev Other (s : J → L) := {l : L // l ∉ Set.range s}

/-- Order the selected relations first. -/
def split (s : J → L) (hs : Injective s) : J ⊕ Other s ≃ L :=
  Equiv.ofBijective (Sum.elim s Subtype.val) (by
    constructor
    · rintro (j | a) (k | b) h
      · exact congrArg Sum.inl (hs h)
      · exact (b.property ⟨j, h⟩).elim
      · exact (a.property ⟨k, h.symm⟩).elim
      exact congrArg Sum.inr (Subtype.ext h)
    intro l
    by_cases h : l ∈ Set.range s
    · obtain ⟨j, rfl⟩ := h
      exact ⟨.inl j, rfl⟩
    exact ⟨.inr ⟨l, h⟩, rfl⟩)

/-- Send a full list of candidate generators to a free group. -/
def basis (r : L → FreeGroup E) (s : J → L) (x : I → FreeGroup E) :
    FreeGroup (I ⊕ Other s) →* FreeGroup E :=
  FreeGroup.lift (Sum.elim x (fun a ↦ r a.val))

@[simp] theorem basis_left (r : L → FreeGroup E) (s : J → L) (x : I → FreeGroup E) (i : I) :
    basis r s x (.of (.inl i)) = x i := FreeGroup.lift_apply_of

@[simp] theorem basis_right (r : L → FreeGroup E) (s : J → L) (x : I → FreeGroup E)
    (a : Other s) : basis r s x (.of (.inr a)) = r a.val := FreeGroup.lift_apply_of

theorem bijective [Finite I] [Finite E] (f : FreeGroup I →* FreeGroup E)
    (h : Surjective f) (n : Nat.card I = Nat.card E) : Bijective f := by
  let e := FreeGroup.freeGroupCongr (Classical.choice (Finite.card_eq.mp n))
  have hh := IsFreeGroup.hopfian (e.symm.toMonoidHom.comp f)
    (e.symm.surjective.comp h)
  exact ⟨fun _ _ he ↦ hh (congrArg e.symm he), h⟩

/-- Eliminating the second summand of a disjoint alphabet leaves a
copy of the first. -/
def keep (I A : Type) :
    I ≃ Letters (Eliminate.selected (Sum.inr : A → I ⊕ A)) :=
  Equiv.ofBijective (fun i ↦ ⟨.inl i, by rintro ⟨a, h⟩; cases h⟩) (by
    refine ⟨fun _ _ e ↦ Sum.inl.inj (congrArg Subtype.val e), ?_⟩
    rintro ⟨i | a, h⟩
    · exact ⟨i, rfl⟩
    exact (h ⟨a, rfl⟩).elim)

/-- The map on words that deletes the second summand. -/
def erase (I A : Type) : FreeGroup (I ⊕ A) →* FreeGroup I :=
  (FreeGroup.map (keep I A).symm).comp (projection (Eliminate.selected Sum.inr))

@[simp] theorem erase_left (i : I) : erase I A (.of (.inl i)) = .of i := by
  have h : ¬ Eliminate.selected (Sum.inr : A → I ⊕ A) (.inl i) := by
    rintro ⟨a, h⟩
    cases h
  rw [erase, MonoidHom.comp_apply, projection, FreeGroup.lift_apply_of, dite_eq_right h,
    FreeGroup.map.of]
  exact congrArg FreeGroup.of ((keep I A).symm_apply_apply i)

@[simp] theorem erase_right (a : A) : erase I A (.of (.inr a)) = 1 := by
  have h : Eliminate.selected (Sum.inr : A → I ⊕ A) (.inr a) := ⟨a, rfl⟩
  rw [erase, MonoidHom.comp_apply, projection, FreeGroup.lift_apply_of, dite_eq_left h, map_one]

theorem delete (r : J → FreeGroup (I ⊕ A)) :
    Nonempty (Complex (Sum.elim r (FreeGroup.of ∘ Sum.inr)) ≃ₕ
      Complex (erase I A ∘ r)) := by
  obtain ⟨e⟩ := Eliminate.eliminate _ Sum.inr_injective r
  obtain ⟨g⟩ := rename (projection (Eliminate.selected Sum.inr) ∘ r) (keep I A).symm
  exact ⟨e.trans g⟩

/-- Recognize a presentation complex from a free basis consisting
of new letters together with the unwanted relators. -/
theorem reduce [Finite I] [Finite E] [Finite L] (r : L → FreeGroup E)
    (s : J → L) (hs : Injective s) (x : I → FreeGroup E)
    (hn : Nat.card (I ⊕ Other s) = Nat.card E) (hg : Surjective (basis r s x))
    (z : FreeGroup E →* FreeGroup I)
    (h₀ : ∀ i, z (x i) = FreeGroup.of i)
    (h₁ : ∀ l, l ∉ Set.range s → z (r l) = 1) :
    Nonempty (Complex r ≃ₕ Complex (z ∘ r ∘ s)) := by
  let e := MulEquiv.ofBijective (basis r s x) (bijective _ hg hn)
  have h (i : Other s) : e.symm (r i.val) = FreeGroup.of (.inr i) := by
    apply e.injective
    rw [e.apply_symm_apply]
    exact (basis_right r s x i).symm
  let w (j : J) := e.symm (r (s j))
  have hrel : e.symm ∘ r ∘ split s hs = Sum.elim w (FreeGroup.of ∘ Sum.inr) := by
    funext i
    cases i with
    | inl j => rfl
    | inr a => exact h a
  have hz : z.comp e.toMonoidHom = erase I (Other s) := by
    apply FreeGroup.ext_hom
    rintro (i | a)
    · change z (basis r s x (.of (.inl i))) = _
      rw [basis_left, h₀, erase_left]
    change z (basis r s x (.of (.inr a))) = _
    rw [basis_right, h₁ _ a.property, erase_right]
  have hres : erase I (Other s) ∘ w = z ∘ r ∘ s := by
    funext j
    rw [comp_apply, ← hz, MonoidHom.comp_apply]
    exact congrArg z (e.apply_symm_apply _)
  obtain ⟨f⟩ := nielsen e.symm (r ∘ split s hs)
  rw [hrel] at f
  obtain ⟨d⟩ := delete w
  rw [hres] at d
  exact ⟨(relabel r (split s hs)).symm.toHomotopyEquiv.trans (f.trans d)⟩

end Basis

end

end TopologyByExample.PresentationModel
