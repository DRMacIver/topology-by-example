/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacter
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.MetricSpace.CantorScheme

/-!
# Cardinality of nonempty perfect compact Hausdorff spaces

An actual binary tree of nonempty perfect closed subsets is constructed by
successive splitting. Compactness gives all branch intersections and disjoint
siblings give distinct branch points. No metrizability is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.CardinalFunctions

namespace PerfectCardinality

universe u
variable (X : Type u) [TopologicalSpace X]

/-- A nonempty perfect closed subset, retained throughout the splitting construction. -/
structure Piece where
  /-- The underlying closed set. -/
  carrier : Set X
  /-- Every point is a limit point of the set. -/
  perfect : Perfect carrier
  /-- The set is nonempty. -/
  nonempty : carrier.Nonempty

variable {X} [T2Space X] [CompactSpace X]

/-- Two disjoint nonempty perfect children of a perfect piece. -/
structure Split (P : Piece X) where
  /-- The first child. -/
  left : Piece X
  /-- The second child. -/
  right : Piece X
  /-- The first child lies in its parent. -/
  left_subset : left.carrier ⊆ P.carrier
  /-- The second child lies in its parent. -/
  right_subset : right.carrier ⊆ P.carrier
  /-- Distinct children are disjoint. -/
  disjoint : Disjoint left.carrier right.carrier

/-- Construct the two children using disjoint neighbourhood closures. -/
def split (P : Piece X) : Split P := by
  apply Classical.choice
  obtain ⟨A, B, hA, hB, hd⟩ := P.perfect.splitting P.nonempty
  exact ⟨⟨⟨A, hA.1, hA.2.1⟩, ⟨B, hB.1, hB.2.1⟩, hA.2.2, hB.2.2, hd⟩⟩

/-- Choose one of the two children. -/
def child (P : Piece X) (b : Bool) : Piece X :=
  if b then (split P).right else (split P).left

/-- A child lies in its parent. -/
theorem child_subset (P : Piece X) (b : Bool) : (child P b).carrier ⊆ P.carrier := by
  cases b
  · exact (split P).left_subset
  · exact (split P).right_subset

/-- The two children are disjoint. -/
theorem children_disjoint (P : Piece X) :
    Disjoint (child P false).carrier (child P true).carrier :=
  (split P).disjoint

/-- The binary tree, with the latest choice at the head of each finite list. -/
def tree (P : Piece X) : List Bool → Piece X
  | [] => P
  | b :: l => child (tree P l) b

/-- The closed sets at successive nodes of the tree are nested. -/
theorem tree_antitone (P : Piece X) : CantorScheme.Antitone (fun l => (tree P l).carrier) :=
  fun l b => child_subset (tree P l) b

/-- Different children of any tree node have disjoint carriers. -/
theorem tree_disjoint (P : Piece X) : CantorScheme.Disjoint (fun l => (tree P l).carrier) := by
  intro l a b hab
  cases a <;> cases b
  · exact (hab rfl).elim
  · exact children_disjoint (tree P l)
  · exact (children_disjoint (tree P l)).symm
  · exact (hab rfl).elim

/-- Compactness gives a nonempty intersection along every infinite binary branch. -/
theorem branch_nonempty (P : Piece X) (b : ℕ → Bool) :
    (⋂ n, (tree P (PiNat.res b n)).carrier).Nonempty := by
  apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
  · intro n
    rw [PiNat.res_succ]
    exact tree_antitone P _ _
  · intro n
    exact (tree P (PiNat.res b n)).nonempty
  · exact (tree P (PiNat.res b 0)).perfect.isClosed.isCompact
  · intro n
    exact (tree P (PiNat.res b n)).perfect.isClosed

/-- Branch intersections produce an injection of binary sequences into the ambient space. -/
theorem exists_binary_injection (P : Piece X) : ∃ f : (ℕ → Bool) → X, Injective f := by
  let A : List Bool → Set X := fun l => (tree P l).carrier
  let f : (ℕ → Bool) → X := fun b => (CantorScheme.inducedMap A).2 ⟨b, branch_nonempty P b⟩
  refine ⟨f, fun b c hbc => ?_⟩
  exact congrArg Subtype.val ((tree_disjoint P).map_injective hbc)

/-- Any compact Hausdorff space containing a nonempty perfect subset has continuum many points. -/
theorem continuum_le_cardinal (P : Piece X) : 𝔠 ≤ #X := by
  obtain ⟨f, hf⟩ := exists_binary_injection P
  have hg : Injective (fun b : ULift.{u} (ℕ → Bool) => f b.down) :=
    hf.comp ULift.down_injective
  have h := mk_le_of_injective hg
  simpa using h

end PerfectCardinality

universe u
variable {X : Type u} [TopologicalSpace X]

/-- Infinite local character rules out isolated points. -/
theorem perfectSpace_of_aleph0_le_localCharacter (h : ∀ x : X, ℵ₀ ≤ localCharacter x) :
    PerfectSpace X := by
  apply perfectSpace_iff_forall_not_isolated.mpr
  intro x
  apply neBot_iff.mpr
  intro hx
  have he := localCharacter_eq_one_of_isOpen_singleton
    ((isOpen_singleton_iff_punctured_nhds x).mpr hx)
  exact not_le_of_gt one_lt_aleph0 (he ▸ h x)

/-- The countable instance of the Čech–Pospíšil lower-character theorem. -/
theorem continuum_le_cardinal_of_aleph0_le_localCharacter
    [CompactSpace X] [T2Space X] [Nonempty X] (h : ∀ x : X, ℵ₀ ≤ localCharacter x) :
    𝔠 ≤ #X := by
  have : PerfectSpace X := perfectSpace_of_aleph0_le_localCharacter h
  exact PerfectCardinality.continuum_le_cardinal
    ⟨Set.univ, PerfectSpace.univ_perfect X, univ_nonempty⟩

end TopologyByExample.CardinalFunctions
