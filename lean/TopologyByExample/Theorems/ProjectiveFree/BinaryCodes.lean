/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Theorems.ProjectiveFree.Rows

/-!
# Projecting integer rows to a binary tree

Map the integers onto a two-letter alphabet.
Different integer nodes can give the same binary node. Padding by
zeros ensures that they then have the same height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row}

/-- Translate the ordinals indexing diamond to the ordinals indexing
binary trees. -/
def levels : Ω ≃o OmegaOne := by
  unfold OrdinalCombinatorics.OmegaOne RudinDowker.Index
  rw [Nat.cast_zero,zero_add]
  exact OrderIso.refl _

/-- A choice of binary projection for each integer letter. -/
structure Encoding where
  /-- One bit from each integer. -/
  bit : ℤ → Bool
  /-- Both bit values occur. -/
  onto : Surjective bit

variable {E : Encoding}

/-- The signed letters used in a binary Souslin tree. -/
def Encoding.letter (E : Encoding) (k : ℤ) := if E.bit k then (1 : ℤ) else -1

/-- Both signed letters occur. -/
theorem Encoding.realize (E : Encoding) {e : ℤ} (he : e = -1 ∨ e = 1) :
    ∃ k, E.letter k = e := by
  rcases he with rfl | rfl
  · obtain ⟨k,hk⟩ := E.onto false
    exact ⟨k,by simp only [letter,hk,Bool.false_eq_true,ite_false]⟩
  obtain ⟨k,hk⟩ := E.onto true
  exact ⟨k,by simp only [letter,hk,ite_true]⟩

/-- A binary sequence padded by zeros after its height. -/
def project (E : Encoding) (f : Ω → Row) (u : Node) : Lex (OmegaOne → ℤ) :=
  toLex fun i ↦ if i < levels u.1 then E.letter (f u.1 u.2 (levels.symm i)) else 0

/-- The family of all projected sequences. -/
def nodes (E : Encoding) (f : Ω → Row) := range (project E f)

/-- The node represented by an indexed row. -/
def node (E : Encoding) (f : Ω → Row) (u : Node) : nodes E f :=
  ⟨project E f u,mem_range_self _⟩

/-- Every projected node is represented by a row. -/
theorem onto (E : Encoding) (f : Ω → Row) : Surjective (node E f) :=
  fun x ↦ ⟨x.property.choose,Subtype.ext x.property.choose_spec⟩

/-- A letter strictly before the projection height. -/
theorem entry {u : Node} {i : OmegaOne} (hi : i < levels u.1) :
    project E f u i = E.letter (f u.1 u.2 (levels.symm i)) :=
  ite_eq_left hi

/-- The letters after the projection height vanish. -/
theorem padding {u : Node} {i : OmegaOne} (hi : levels u.1 ≤ i) : project E f u i = 0 :=
  ite_eq_right (not_lt.mpr hi)

/-- Every actual letter is nonzero. -/
theorem letter_nonzero (E : Encoding) (i : ℤ) : E.letter i ≠ 0 := by
  unfold Encoding.letter
  split <;> norm_num

/-- Equality of projections implies equality of heights. -/
theorem level_eq {u v : Node} (h : project E f u = project E f v) :
    levels u.1 = levels v.1 := by
  rcases lt_trichotomy (levels u.1) (levels v.1) with h' | h' | h'
  · exact (letter_nonzero E _ ((entry h' (E := E) (f := f)).symm.trans
      ((congrFun (congrArg ofLex h) _).symm.trans (padding le_rfl)))).elim
  · exact h'
  exact (letter_nonzero E _ ((entry h' (E := E) (f := f)).symm.trans
    ((congrFun (congrArg ofLex h) _).trans (padding le_rfl)))).elim

/-- The height of any row representing a projected node. -/
def height (x : nodes E f) : OmegaOne := levels x.property.choose.1

/-- Projection preserves heights. -/
theorem height_node (E : Encoding) (f : Ω → Row) (u : Node) : height (node E f u) = levels u.1 :=
  level_eq (node E f u).property.choose_spec

/-- Projection respects extension. -/
theorem node_prefix {u v : Node} (h : Le f u v) :
    IsPrefix height (node E f u) (node E f v) := by
  have hu := levels.monotone h.1
  refine ⟨by rw [height_node,height_node]; exact hu,fun i hi ↦ ?_⟩
  rw [height_node] at hi
  change project E f u i = project E f v i
  rw [entry hi,entry (hi.trans_le hu),h.2 _ (levels.symm_apply_lt.mpr hi)]

end TopologyByExample.ProjectiveFree
