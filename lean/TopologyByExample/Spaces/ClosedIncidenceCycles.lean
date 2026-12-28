/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# Countable endomorphisms after adding a generic point

When every proper closed set of the original space is finite, a continuous
self-map of the closed extension either induces a self-map of the original
space or takes the new value off a finite set. This applies to the
incidence space of six sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- Adjoining a generic point preserves countability of the endomorphism
monoid if every proper closed set of the original space is finite. -/
theorem ClosedExtension.countableEndomorphisms {X : Type*} [TopologicalSpace X]
    [h : CountableEndomorphisms X] (hp : ∀ F : Set X, IsClosed F → F ≠ univ → F.Finite) :
    CountableEndomorphisms (ClosedExtension X) := by
  classical
  have : Countable X := countable_of_countableEndomorphisms
  have := h.out
  let Code := C(X, X) ⊕ ((F : Finset X) × (F → ClosedExtension X))
  let decode : Code → X → ClosedExtension X
    | .inl g => fun x ↦ some (g x)
    | .inr ⟨F, g⟩ => fun x ↦ if hx : x ∈ F then g ⟨x, hx⟩ else point
  have code (f : C(ClosedExtension X, ClosedExtension X)) :
      ∃ c : Code, ∀ x : X, decode c x = f (some x) := by
    let F := (f ∘ some) ⁻¹' range (some : X → ClosedExtension X)
    have hf : Continuous (f ∘ some) := f.continuous.comp continuous_some
    by_cases he : F = univ
    · have hex (x : X) : ∃ y : X, some y = f (some x) := he.symm.subset (mem_univ x)
      choose g hg using hex
      have hc : Continuous g := isEmbedding_some.isInducing.continuous_iff.mpr
        (show Continuous (some ∘ g) by rw [show some ∘ g = f ∘ some from funext hg]; exact hf)
      exact ⟨.inl ⟨g, hc⟩, hg⟩
    have hfin := hp F (isClosed_range_some.preimage hf) he
    refine ⟨.inr ⟨hfin.toFinset, fun x ↦ f (some x.val)⟩, fun x ↦ ?_⟩
    simp only [decode, Finite.mem_toFinset]
    split
    · rfl
    rename_i hx
    change f (some x) ∉ range (some : X → ClosedExtension X) at hx
    rw [range_some, notMem_compl_iff] at hx
    exact Eq.symm hx
  choose c hc using code
  refine ⟨Function.Injective.countable (f := fun f ↦ (f point, c f)) ?_⟩
  intro f g he
  obtain ⟨hp', he'⟩ := Prod.mk.inj he
  ext x
  cases x with
  | point => exact hp'
  | coe x => exact (hc f x).symm.trans (he' ▸ hc g x)

/-- The closed extension of the incidence space of six sequences has
countably many endomorphisms. -/
theorem IncidenceCycles.closedExtension_countableEndomorphisms :
    CountableEndomorphisms (ClosedExtension IncidenceCycles.Space) := by
  have := IncidenceCycles.countableMaps
  apply ClosedExtension.countableEndomorphisms
  intro F hf hn
  simpa only [compl_compl] using hf.isOpen_compl.1 (nonempty_compl.mpr hn)

end TopologyByExample
