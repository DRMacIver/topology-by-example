/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyExamples
public import TopologyByExample.Spaces.RigidGapDouble

/-!
# Independent permutations in a network of parallel rigid edges

Use two vertices and countably many labels with a fixed number of parallel
copies of each label. A homeomorphism may permute the copies of a label
independently. A single family of simultaneous permutations enumerates
all point orbits even though the group is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.ParallelSquares

open Cayley (Plan)

/-- A single orientation, starting on the first vertex. -/
def oneWay : Unit ↪ Bool := ⟨fun _ ↦ false, fun _ _ _ ↦ Subsingleton.elim _ _⟩

/-- Both orientations of every labelled edge. -/
def twoWay : Bool ↪ Bool := Embedding.refl _

variable {D : Type} [Nonempty D] (dir : D ↪ Bool) (n : ℕ) [NeZero n] (weak : Bool)

/-- Edges of a given label and direction come in families of size n. -/
def diagram : Plan Bool (ℕ × D × Fin n) where
  src e := dir e.2.1
  dst e := !(dir e.2.1)
  distinct e := by cases dir e.2.1 <;> decide
  many v := by
    apply infinite_univ.mono
    intro e _
    cases dir e.2.1 <;> cases v <;> simp
  mark e := RepeatedBouquet.Compact.heights e.1
  nz e := (ThinBouquet.sequence e.1).property
  weak := weak

/-- The two-vertex network with labelled parallel edges. -/
abbrev Space := (diagram dir n weak).Space

instance : Nonempty (Space dir n weak) := ⟨(diagram dir n weak).vertex false⟩

theorem connected : PreconnectedSpace (Space dir n weak) := by
  let P := diagram dir n weak
  let := RigidSquare.preconnectedSpace
  constructor
  apply isPreconnected_of_forall (P.vertex false)
  intro z _
  obtain ⟨e, x, rfl⟩ := P.edge_cases z
  refine ⟨range (P.put e), subset_univ _, ?_, mem_range_self x,
    isPreconnected_range (P.continuous_put e)⟩
  cases h : dir e.2.1
  · exact ⟨_, (P.put_src e).trans (congrArg P.vertex h)⟩
  exact ⟨_, (P.put_dst e).trans (congrArg P.vertex (congrArg Bool.not h))⟩

theorem metrizable : MetrizableSpace (Space dir n false) :=
  ((diagram dir n false).induced rfl).metrizableSpace

theorem weak_not_metrizable : ¬MetrizableSpace (Space dir n true) :=
  fun _ ↦ (diagram dir n true).not_firstCountable rfl false inferInstance

theorem noncompact : ¬CompactSpace (Space dir n weak) :=
  fun _ ↦ (diagram dir n weak).no_compact false univ isCompact_univ Filter.univ_mem

theorem orbits : ¬FinitelyManyOrbitsSpace (Space dir n weak) :=
  (diagram dir n weak).orbits

theorem separable [Finite D] : SeparableSpace (Space dir n weak) :=
  (diagram dir n weak).separates

theorem not_cdh [Finite D] : ¬CountableDenseHomogeneousSpace (Space dir n weak) :=
  let := separable dir n weak
  (diagram dir n weak).not_cdh

variable [DecidableEq D]

omit [Nonempty D] in
theorem swap_dir (u v d : D) :
    swap (dir u) (dir v) (dir d) = dir (swap u v d) := by
  simp [swap_apply_def, dir.injective.eq_iff, apply_ite dir]

theorem swap_not (a b c : Bool) : swap a b (!c) = !(swap a b c) := by
  cases a <;> cases b <;> cases c <;> decide

/-- Simultaneously interchange the indicated directions and permute the
copies of each label. -/
def symmetry (u v : D) (π : ℕ → Perm (Fin n)) : (diagram dir n weak).Symmetry where
  nodes := swap (dir u) (dir v)
  edges :=
    { toFun := fun e ↦ (e.1, swap u v e.2.1, π e.1 e.2.2)
      invFun := fun e ↦ (e.1, swap u v e.2.1, (π e.1).symm e.2.2)
      left_inv := by rintro ⟨i, d, j⟩; simp
      right_inv := by rintro ⟨i, d, j⟩; simp }
  src e := swap_dir dir u v e.2.1
  dst e := (swap_not _ _ _).trans (congrArg Bool.not (swap_dir dir u v e.2.1))
  mark _ := rfl

/-- The action when the directions are left unchanged. -/
def permute (π : ℕ → Perm (Fin n)) :=
  let u := Classical.arbitrary D
  (symmetry dir n weak u u π).act

theorem permute_put (π : ℕ → Perm (Fin n)) (k : ℕ) (d : D) (j : Fin n) (x : RigidSquare) :
    permute dir n weak π ((diagram dir n weak).put (k, d, j) x) =
      (diagram dir n weak).put (k, d, π k j) x := by
  unfold permute
  rw [Plan.Symmetry.act_put]
  simp [symmetry]

omit [DecidableEq D] in
theorem label_preserved (h : Space dir n weak ≃ₜ Space dir n weak)
    (k : ℕ) (d : D) (j : Fin n) :
    ∃ u i, ∀ x, h ((diagram dir n weak).put (k, d, j) x) =
      (diagram dir n weak).put (k, u, i) x := by
  obtain ⟨⟨l, u, i⟩, he, -, -, hx⟩ := (diagram dir n weak).preserves h (k, d, j)
  have ht : l = k := RepeatedBouquet.Compact.heights.injective he
  subst l
  exact ⟨u, i, hx⟩

end TopologyByExample.ParallelSquares
