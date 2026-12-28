/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LastPass
public import TopologyByExample.Theorems.CellLike.MeshStep

/-!
# Subdivision and its monotone approximation

Retain together the barycentric homeomorphism and a monotone
map sending each point into the face of its barycentric image.
The monotone map preserves all essential sphere tests in
dimensions at least two.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open McCord (Realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- A subdivision and its simplicial approximation. -/
structure Refinement (Q P : Type) [PartialOrder Q] [Fintype Q]
    [PartialOrder P] [Fintype P] where
  /-- Geometric subdivision. -/
  homeo : Poly Q ≃ₜ Poly P
  /-- Approximation by a vertex map. -/
  order : Q →o P
  bary : Bary homeo
  inside : ∀ x : Poly Q, support (Realization.map order x) ⊆ support (homeo x)
  test : ∀ {m : ℕ} {T : Adams.Tower m} {f : Flags P ⟶ Sphere m}, 2 ≤ m →
    T.Essential f → T.Essential (Flags.map order ≫ f)

namespace Refinement

/-- Leave the triangulation unchanged. -/
def same (P : Type) [PartialOrder P] [Fintype P] : Refinement P P where
  homeo := Homeomorph.refl _
  order := OrderHom.id
  bary := Bary.id _
  inside := by
    intro x
    rw [Realization.map_id]
    exact Finset.Subset.refl _
  test := fun _ h ↦ h

/-- The standard barycentric subdivision. -/
def once (P : Type) [PartialOrder P] [Fintype P] : Refinement (Faces P) P where
  homeo := Realization.subdivision _
  order := lastVertex _
  bary := bary_subdivision _
  inside := last_support
  test := fun hm h ↦ h.pre _ (passes_last _ hm P)

/-- Compose two refinements. -/
def trans (D : Refinement R Q) (E : Refinement Q P) : Refinement R P where
  homeo := D.homeo.trans E.homeo
  order := E.order.comp D.order
  bary := E.bary.comp D.bary
  inside := by
    intro x
    rw [Realization.map_comp]
    exact (support_order_mono _ (D.inside x)).trans (E.inside _)
  test := fun hm h ↦ D.test hm (E.test hm h)

end Refinement

end Poly

end TopologyByExample.CellLike
