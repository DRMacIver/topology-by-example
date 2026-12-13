/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# Asphericity and covering maps

The relative homotopy lifting theorem gives the injectivity on positive-dimensional
cubical homotopy classes needed to pull asphericity back along a covering map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u v

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X] {p : E → X}

/-- A covering map is injective on positive-dimensional cubical homotopy classes.
For vanishing, only the injectivity part of the covering comparison is needed. -/
theorem subsingleton_homotopyGroup_of_isCoveringMap (hp : IsCoveringMap p)
    (e : E) (n : ℕ) (hn : 0 < n) (h : Subsingleton (HomotopyGroup.Pi n X (p e))) :
    Subsingleton (HomotopyGroup.Pi n E e) := by
  let P : C(E, X) := ⟨p, hp.continuous⟩
  constructor
  intro a b
  refine Quotient.inductionOn₂ a b fun f g ↦ ?_
  let f' : GenLoop (Fin n) X (p e) := ⟨P.comp f.val, fun t ht ↦ congrArg p (f.property t ht)⟩
  let g' : GenLoop (Fin n) X (p e) := ⟨P.comp g.val, fun t ht ↦ congrArg p (g.property t ht)⟩
  have heq : (Quotient.mk'' f' : HomotopyGroup.Pi n X (p e)) = Quotient.mk'' g' :=
    h.elim _ _
  have h' : GenLoop.Homotopic f' g' := Quotient.exact heq
  have h0 : (fun _ : Fin n ↦ (0 : unitInterval)) ∈ Cube.boundary (Fin n) :=
    ⟨⟨0, hn⟩, Or.inl rfl⟩
  apply Quotient.sound
  exact (hp.homotopicRel_iff_comp (S := Cube.boundary (Fin n))
    ⟨_, h0, (f.property _ h0).trans (g.property _ h0).symm⟩).mpr h'

/-- The total space of a covering map over an aspherical space is aspherical. -/
theorem asphericalSpace_of_isCoveringMap (hp : IsCoveringMap p) [AsphericalSpace X] :
    AsphericalSpace E where
  out e n hn :=
    subsingleton_homotopyGroup_of_isCoveringMap hp e n (by omega)
      (AsphericalSpace.out (p e) n hn)

end TopologyByExample
