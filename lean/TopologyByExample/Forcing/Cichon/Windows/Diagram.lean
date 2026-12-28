/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Windows.Projection
public import TopologyByExample.Forcing.Boolean.Algebra.Pullback
public import Mathlib.CategoryTheory.Category.Preorder

/-!
# Subiterations as a diagram of forcing algebras

The overlaps in the preparatory forcing are genuine categorical
pullbacks. The comparison maps are given by the actual restrictions
of conditions in the order with memory.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

universe u

open CategoryTheory

namespace Engine

variable {I L : Type u} [Zero L] {d : Layout I} {s t v : Window d} (E : Engine d L)

/-- All restrictions to sets of coordinates closed under dependencies. -/
def diagram : Window d ⥤ ForcingAlgebra.{u} where
  obj w := .of (E.Val w)
  map i := ⟨E.emb (leOfHom i), E.emb_injective _⟩
  map_id _ := ForcingAlgebra.ext fun a => E.emb_refl a
  map_comp i j := ForcingAlgebra.ext fun a => (E.emb_emb (leOfHom i) (leOfHom j) a).symm

theorem correct (hs : s ≤ v) (ht : t ≤ v) :
    ForcingAlgebra.Correct (E.diagram.map (homOfLE (inf_le_left : s ⊓ t ≤ s)))
      (E.diagram.map (homOfLE inf_le_right)) (E.diagram.map (homOfLE hs))
      (E.diagram.map (homOfLE ht)) := by
  apply ForcingAlgebra.Correct.of_project
  · constructor
    rw [← Functor.map_comp, ← Functor.map_comp]
    exact congrArg E.diagram.map (Subsingleton.elim _ _)
  · exact E.project_emb hs ht

theorem pullback (hs : s ≤ v) (ht : t ≤ v) :
    IsPullback (E.diagram.map (homOfLE (inf_le_left : s ⊓ t ≤ s)))
      (E.diagram.map (homOfLE inf_le_right)) (E.diagram.map (homOfLE hs))
      (E.diagram.map (homOfLE ht)) :=
  (E.correct hs ht).isPullback

end Engine

end TopologyByExample.Forcing.Preparation
