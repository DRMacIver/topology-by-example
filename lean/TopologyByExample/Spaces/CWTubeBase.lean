/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationCW

/-!
# The order of disjoint face pairs for a complex and its Alexander dual

Allow vertices on which no face is supported. Each pair consists of a nonempty
face and a disjoint nonempty dual face. Its signed indicator function has values
in the three-element set consisting of one, zero and minus one. On taking
convex combinations along chains, the positive and negative supports still
form such a pair, and both extreme values are attained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.CWTube

/-- A proper simplicial complex, including the empty face. -/
structure Complex (V : Type) where
  /-- The faces. -/
  face : Set V → Prop
  empty : face ∅
  lower : ∀ {s t : Set V}, s ⊆ t → face t → face s
  proper : ¬face univ

variable {V : Type} (K : Complex V)

/-- The faces of the Alexander dual are complements of nonfaces. -/
def Complex.dual : Complex V where
  face s := ¬K.face sᶜ
  empty := by simpa using K.proper
  lower := fun h hn hf ↦ hn (K.lower (compl_subset_compl.mpr h) hf)
  proper := by simp [K.empty]

@[simp]
theorem Complex.dual_dual : K.dual.dual = K := by
  cases K
  simp [Complex.dual]

/-- The face order, omitting the empty face. -/
abbrev Faces := {s : Set V // s.Nonempty ∧ K.face s}

/-- The two faces are ordered by simultaneous inclusion. -/
abbrev Pairs := {p : Set V × Set V // p.1.Nonempty ∧ p.2.Nonempty ∧
  Disjoint p.1 p.2 ∧ K.face p.1 ∧ K.dual.face p.2}

/-- Forget the negative support. -/
def fst : Pairs K →o Faces K where
  toFun p := ⟨p.val.1, p.property.1, p.property.2.2.2.1⟩
  monotone' := fun _ _ h ↦ h.1

/-- There are at least n unused vertices. -/
def Ghosts (n : ℕ) : Prop := ∃ g : Fin n ↪ V, ∀ i, ¬K.face {g i}

/-- The strictly positive coordinates. -/
def pos (x : V → ℝ) : Set V := {i | 0 < x i}

/-- The strictly negative coordinates. -/
def neg (x : V → ℝ) : Set V := {i | x i < 0}

/-- The level set in the cube with both extreme values attained. -/
def Level : Set (V → ℝ) := {x | (∀ i, |x i| ≤ 1) ∧ (∃ i, x i = 1) ∧
   (∃ i, x i = -1) ∧ K.face (pos x) ∧ K.dual.face (neg x)}

variable [Fintype V]

instance : Fintype (Faces K) := Fintype.ofFinite _

instance : Fintype (Pairs K) := Fintype.ofFinite _

/-- The finite order complex of the face pairs. -/
abbrev Space := McCord.Realization (Pairs K)

end TopologyByExample.CWTube
