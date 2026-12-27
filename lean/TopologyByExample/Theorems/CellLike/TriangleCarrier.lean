/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TriangleSpace
public import TopologyByExample.Theorems.CellLike.DeckLast

/-!
# Least carriers

The least carrier of an admissible simplex contains precisely
the vertices forced by the flag and the triangle coefficients.
It can only shrink under a simplex operator, so the decorated
order gives a monotone family of carriers.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace TriangleSpace

open ChainData

variable {P : Type} [PartialOrder P] [Fintype P] {n : SimplexCategoryᵒᵖ}

open Classical in
/-- The intersection of all possible carriers. -/
def carrier (x : (TriangleSpace P).obj n) : Finset P :=
  Finset.univ.filter fun p ↦ ∀ s, x ∈ (piece s).obj n → p ∈ s

theorem mem_carrier {x : (TriangleSpace P).obj n} {p : P} :
    p ∈ carrier x ↔ ∀ s, x ∈ (piece s).obj n → p ∈ s := by
  classical
  simp [carrier]

theorem minimal {x : (TriangleSpace P).obj n} {s : Finset P} :
    x ∈ (piece s).obj n ↔ carrier x ⊆ s := by
  constructor
  · exact fun hx _ hp ↦ mem_carrier.mp hp s hx
  intro h
  refine ⟨fun i ↦ h (mem_carrier.mpr (fun _ hx ↦ hx.vertices i)), ?_⟩
  intro i j k a ha
  exact ⟨h (mem_carrier.mpr fun _ hx ↦ (hx.supports i j k a ha).1),
    h (mem_carrier.mpr fun _ hx ↦ (hx.supports i j k a ha).2.1),
    h (mem_carrier.mpr fun _ hx ↦ (hx.supports i j k a ha).2.2)⟩

theorem fits (x : (TriangleSpace P).obj n) : x ∈ (piece (carrier x)).obj n :=
  minimal.mpr (Finset.Subset.refl _)

theorem carrier_face (x : (TriangleSpace P).obj n) : Flags.Face (carrier x) := by
  obtain ⟨s, hs, hi⟩ := carried x
  exact hs.mono (minimal.mp hi)

/-- The carrier of a decorated vertex. -/
def carriers (P : Type) [PartialOrder P] [Fintype P] :
    Shade (TriangleSpace P) →o Finset P where
  toFun q := carrier q.value
  monotone' := by
    intro x y h
    apply minimal.mp
    rw [← Shade.index_value h]
    exact (piece _).map _ (fits y.value)

theorem last_carrier (x : Vtx n →o Shade (TriangleSpace P)) (q : Shade (TriangleSpace P))
    (h : Deck.tip x ≤ q) :
    (Deck.last (TriangleSpace P)).app _ x ∈ (piece (carriers P q)).obj n :=
  Deck.last_mem x _ (minimal.mpr ((carriers P).monotone h))

end TriangleSpace

end TopologyByExample.CellLike
