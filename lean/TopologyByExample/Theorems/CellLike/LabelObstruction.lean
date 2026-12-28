/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FaceLabels
public import TopologyByExample.Theorems.CellLike.SphereVisible
public import TopologyByExample.Theorems.CellLike.LastPass

/-!
# The finite labelling obstruction

A vertex labelling is compatible with the geometric boundary
map when the label of each vertex in each face is visible at
the barycentre of that face. Such a labelling must use more
than m labels on some face.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Sphere

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {m : ℕ}

open Poly

namespace Visible

variable [Fintype P] {T : Adams.Tower m} {f : Flags P ⟶ Sphere m}
  {A : Poly P → Geo (m + 2)}

theorem no_few (h : Visible f A) (hm : 2 ≤ m) (hf : T.Essential f)
    (l : P → Fin (m + 2))
    (hl : ∀ B : Faces P, ∀ i ∈ vset B, 0 < (A (center B)).weight (l i))
    (hc : ∀ B : Faces P, ∃ s : Finset (Fin (m + 2)), s.card ≤ m ∧ ∀ i ∈ vset B, l i ∈ s) :
    False := by
  have he := hf.pre _ (passes_last T hm P)
  refine obstruction hm he (max_together f l ?_) (max_few l hc)
  intro B
  obtain ⟨j, hj⟩ := h.boundary (center B)
  refine ⟨j, ?_⟩
  intro i hi
  have ha := h.pos _ i (center_pos.mpr hi)
  have hb := hl B i hi
  constructor
  · intro e
    rw [e, hj] at ha
    exact lt_irrefl _ ha
  · intro e
    rw [e, hj] at hb
    exact lt_irrefl _ hb

end Visible

end Sphere

end TopologyByExample.CellLike
