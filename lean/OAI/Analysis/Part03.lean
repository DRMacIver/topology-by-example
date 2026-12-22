/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.List.OfFn
public import OAI.Analysis.Part01
public import OAI.Analysis.Part02

/-!
# `OAI.Analysis.Part03`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: OAI.Analysis.Nonexpansive.CandidateStages
section _Consolidated_001

/-!
# The actual recursively constructed infinite frontier tower

A stage is an already constructed finite frontier with its chronological
candidate counter and the actual ancestor maps. The next stage is obtained
by the concrete finite parent selections. No infinite tree, future detector,
or future coefficient is supplied to this recursion.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

namespace CandidateContext

variable {D : NormalizedMinimalData (X := X)} (C : CandidateContext D)

/-- A conservative positive tolerance using the complete candidate counter.
Its comparison with the retained-budget tolerance is proved
separately after the global labels are extracted. -/
def runTolerance : ℝ := (1 / 2 : ℝ) ^ C.depth * candidateBudget C.base

theorem runTolerance_pos : 0 < C.runTolerance :=
  mul_pos (pow_pos (by norm_num : (0 : ℝ) < 1 / 2) _) (candidateBudget_pos _)

variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (hanchor : C.anchor = A.x)

/-- The actual extension used at this stage. -/
def selectedExtension : FrontierExtension C.frontier :=
  C.levelExtension A hanchor C.runTolerance_pos

/-- Candidate counts include every map chosen before zero coefficients are removed. -/
def candidateCount : ℕ :=
  OrderedGroupConcat.total (fun p => (C.group A hanchor C.runTolerance_pos p).N)

theorem candidateCount_pos : 0 < C.candidateCount A hanchor := by
  apply OrderedGroupConcat.total_pos _ C.frontier.size_pos
  intro p
  exact (C.group A hanchor C.runTolerance_pos p).N_pos

/-- Advance to the next finite frontier using only the completed choices. -/
def advance : CandidateContext D where
  frontier := (C.selectedExtension A hanchor).toFrontier
  frontier_generated := C.levelExtension_generated A hanchor C.runTolerance_pos
  anchor := C.anchor
  terminal := C.terminal
  ultrafilter := C.ultrafilter
  depth := C.depth + 1
  base := C.base + C.candidateCount A hanchor
  ancestors := fun c =>
    C.ancestors ((C.selectedExtension A hanchor).parent c) ++
      [⟨C.frontier.map ((C.selectedExtension A hanchor).parent c),
        C.frontier_generated ((C.selectedExtension A hanchor).parent c)⟩]

@[simp] theorem advance_frontier :
    (C.advance A hanchor).frontier = (C.selectedExtension A hanchor).toFrontier := rfl

@[simp] theorem advance_anchor : (C.advance A hanchor).anchor = C.anchor := rfl

@[simp] theorem advance_terminal : (C.advance A hanchor).terminal = C.terminal := rfl

@[simp] theorem advance_ultrafilter : (C.advance A hanchor).ultrafilter = C.ultrafilter := rfl

@[simp] theorem advance_depth : (C.advance A hanchor).depth = C.depth + 1 := rfl

@[simp] theorem advance_base :
    (C.advance A hanchor).base = C.base + C.candidateCount A hanchor := rfl

@[simp] theorem advance_ancestors (c : Fin (C.advance A hanchor).frontier.size) :
    (C.advance A hanchor).ancestors c =
      C.ancestors ((C.selectedExtension A hanchor).parent c) ++
        [⟨C.frontier.map ((C.selectedExtension A hanchor).parent c),
          C.frontier_generated ((C.selectedExtension A hanchor).parent c)⟩] := rfl

end CandidateContext

/-- An actual stage remembers that its anchor is the one selected initially. -/
abbrev AnchoredCandidateContext (D : NormalizedMinimalData (X := X))
    (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive)) :=
  {C : CandidateContext D // C.anchor = A.x}

namespace AnchoredCandidateContext

variable (D : NormalizedMinimalData (X := X))
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (U : Ultrafilter ℕ)

/-- The initial frontier consists solely of the identity map at the root. -/
def initial : AnchoredCandidateContext D A :=
  ⟨{
    frontier := TreeFrontier.root D.convex
    frontier_generated := fun _ => Generated.id
    anchor := A.x
    terminal := terminalSequence D.closed D.convex D.T D.nonexpansive A.x
    ultrafilter := U
    depth := 1
    base := 0
    ancestors := fun _ => []
  }, rfl⟩

/-- One concrete finite stage, with the original anchor preserved. -/
def next (S : AnchoredCandidateContext D A) : AnchoredCandidateContext D A :=
  ⟨S.val.advance A S.property, S.property⟩

/-- Ordinary natural recursion constructs all finite levels successively. -/
def stages : ℕ → AnchoredCandidateContext D A
  | 0 => initial D A U
  | k + 1 => next D A (stages k)

@[simp] theorem stages_zero : stages D A U 0 = initial D A U := rfl

@[simp] theorem stages_succ (k : ℕ) :
    stages D A U (k + 1) = next D A (stages D A U k) := rfl

def context (k : ℕ) : CandidateContext D := (stages D A U k).val

theorem context_anchor (k : ℕ) : (context D A U k).anchor = A.x :=
  (stages D A U k).property

@[simp] theorem context_succ (k : ℕ) :
    context D A U (k + 1) =
      (context D A U k).advance A (context_anchor D A U k) := rfl

@[simp] theorem context_depth (k : ℕ) : (context D A U k).depth = k + 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
      change (context D A U k).depth + 1 = (k + 1) + 1
      rw [ih]

@[simp] theorem context_terminal (k : ℕ) :
    (context D A U k).terminal =
      terminalSequence D.closed D.convex D.T D.nonexpansive A.x := by
  induction k with
  | zero => rfl
  | succ k ih => exact ih

@[simp] theorem context_ultrafilter (k : ℕ) : (context D A U k).ultrafilter = U := by
  induction k with
  | zero => rfl
  | succ k ih => exact ih

@[simp] theorem context_base_zero : (context D A U 0).base = 0 := rfl

@[simp] theorem context_base_succ (k : ℕ) :
    (context D A U (k + 1)).base = (context D A U k).base +
      (context D A U k).candidateCount A (context_anchor D A U k) := rfl

/-- The infinite evaluated tree is extracted only after the finite recursion. -/
def tower : FrontierTower D.K where
  convex := D.convex
  frontier := fun k => (context D A U k).frontier
  step := fun k =>
    (context D A U k).selectedExtension A (context_anchor D A U k)
  zero := rfl
  next := fun _ => rfl

@[simp] theorem tower_frontier (k : ℕ) :
    (tower D A U).frontier k = (context D A U k).frontier := rfl

@[simp] theorem tower_step (k : ℕ) :
    (tower D A U).step k =
      (context D A U k).selectedExtension A (context_anchor D A U k) := rfl

/-- All maps of the resulting tree retain their concrete generated origin. -/
theorem tower_generated (k : ℕ) (v : (tower D A U).toOrderedTree.Node k) :
    Generated D.closed D.convex D.T D.nonexpansive
      ((tower D A U).toEvaluation.map k v) :=
  (context D A U k).frontier_generated v

/-- The parent return was proved for the actual new child outputs. -/
theorem tower_childAverage_near (k : ℕ)
    (p : (tower D A U).toOrderedTree.Node k) :
    ‖((tower D A U).toEvaluation.childAverage k
      (fun v => (tower D A U).toEvaluation.map (k + 1) v A.x) p : X) - (A.x : X)‖ <
        (context D A U k).runTolerance := by
  rw [(tower D A U).childAverage_agreement]
  have hmaps : (fun c => (tower D A U).toEvaluation.map (k + 1)
      (((tower D A U).nextNode k).symm c) A.x) =
      (fun c => ((tower D A U).step k).map c A.x) := by
    funext c
    have hmap := (tower D A U).toEvaluation_map_succ k
      (((tower D A U).nextNode k).symm c)
    exact congrFun (hmap.trans (congrArg ((tower D A U).step k).map
      (Equiv.apply_symm_apply ((tower D A U).nextNode k) c))) A.x
  rw [hmaps]
  have h := (context D A U k).levelExtension_childAverage_near A
    (context_anchor D A U k) (context D A U k).runTolerance_pos p
  change ‖(((tower D A U).step k).childAverage
      (fun c => ((tower D A U).step k).map c (context D A U k).anchor) p : X) -
      ((context D A U k).anchor : X)‖ < (context D A U k).runTolerance at h
  simpa only [context_anchor] using h

end AnchoredCandidateContext
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_001

-- Source: OAI.Analysis.Nonexpansive.CandidateAncestors
section _Consolidated_002

/-!
# The stored ancestor lists are the actual paths of the constructed tree

The stage recursion appends the current parent's map to its stored strict
ancestor list. This is exactly the recursion defining `pathDisplacement`.
The finite sums used when selecting candidates therefore bound the final
tree's actual proper-ancestor displacement.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

namespace CandidateContext

variable {D : NormalizedMinimalData (X := X)} (C : CandidateContext D)

/-- Reading a stored ancestor list by finite indices gives its literal list sum. -/
theorem ancestorMap_sum_eq_list (p : Fin C.frontier.size) (z : D.K) :
    (∑ i : Fin (C.ancestors p).length, ‖(C.ancestorMap p i z : X) - z‖) =
      ((C.ancestors p).map (fun g => ‖(g.val z : X) - z‖)).sum := by
  simpa only [ancestorMap, List.get_eq_getElem] using
    Fin.sum_univ_fun_getElem (C.ancestors p) (fun g => ‖(g.val z : X) - z‖)

theorem candidateAncestorMap_sum_eq_list (p : Fin C.frontier.size) (z : D.K) :
    (∑ i : Fin (C.candidateAncestors p).length,
      ‖(C.candidateAncestorMap p i z : X) - z‖) =
      ((C.candidateAncestors p).map (fun g => ‖(g.val z : X) - z‖)).sum := by
  simpa only [candidateAncestorMap, List.get_eq_getElem] using
    Fin.sum_univ_fun_getElem (C.candidateAncestors p) (fun g => ‖(g.val z : X) - z‖)

/-- A new child's proper ancestors include its current parent's map. -/
theorem candidateAncestorMap_sum_eq (p : Fin C.frontier.size) (z : D.K) :
    (∑ i : Fin (C.candidateAncestors p).length,
      ‖(C.candidateAncestorMap p i z : X) - z‖) =
      (∑ i : Fin (C.ancestors p).length, ‖(C.ancestorMap p i z : X) - z‖) +
        ‖(C.frontier.map p z : X) - z‖ := by
  rw [C.candidateAncestorMap_sum_eq_list, C.ancestorMap_sum_eq_list]
  simp only [candidateAncestors, List.map_append, List.sum_append,
    List.map_singleton, List.sum_singleton]

end CandidateContext

namespace AnchoredCandidateContext

variable (D : NormalizedMinimalData (X := X))
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (U : Ultrafilter ℕ)

/-- The actual successor list appends the final tree's current parent map. -/
theorem context_ancestors_succ (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (context D A U (k + 1)).ancestors v =
      (context D A U k).candidateAncestors ((tower D A U).toOrderedTree.parent k v) := rfl

/-- List recursion and actual path recursion compute the same displacement. -/
theorem ancestorList_displacement_eq (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node k) (z : D.K) :
    (((context D A U k).ancestors v).map (fun g => ‖(g.val z : X) - z‖)).sum =
      (tower D A U).toEvaluation.pathDisplacement k v z := by
  induction k with
  | zero => rfl
  | succ k ih =>
      let p : Fin (context D A U k).frontier.size :=
        (tower D A U).toOrderedTree.parent k v
      change
        (((context D A U k).ancestors p ++
          [(⟨(context D A U k).frontier.map p,
            (context D A U k).frontier_generated p⟩ : GeneratedSelfMap D)]).map
          (fun g : GeneratedSelfMap D => ‖(g.val z : X) - z‖)).sum =
        (tower D A U).toEvaluation.pathDisplacement k p z +
          ‖((context D A U k).frontier.map p z : X) - z‖
      simp only [List.map_append, List.sum_append, List.map_singleton, List.sum_singleton]
      exact congrArg
        (fun r : ℝ => r + ‖((context D A U k).frontier.map p z : X) - z‖)
        (ih p)

/-- The exact finite sum over stored strict ancestors equals the final path sum. -/
theorem ancestorMap_sum_eq_pathDisplacement (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node k) (z : D.K) :
    (∑ i : Fin ((context D A U k).ancestors v).length,
      ‖((context D A U k).ancestorMap v i z : X) - z‖) =
      (tower D A U).toEvaluation.pathDisplacement k v z := by
  let p : Fin (context D A U k).frontier.size := v
  exact ((context D A U k).ancestorMap_sum_eq_list p z).trans
    (ancestorList_displacement_eq D A U k v z)

/-- The candidate-selection ancestor sum is exactly the path sum of its new child. -/
theorem candidateAncestorMap_sum_eq_pathDisplacement (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) (z : D.K) :
    (∑ i : Fin ((context D A U k).candidateAncestors
        ((tower D A U).toOrderedTree.parent k v)).length,
      ‖((context D A U k).candidateAncestorMap
        ((tower D A U).toOrderedTree.parent k v) i z : X) - z‖) =
      (tower D A U).toEvaluation.pathDisplacement (k + 1) v z := by
  let p : Fin (context D A U k).frontier.size :=
    (tower D A U).toOrderedTree.parent k v
  exact ((context D A U k).candidateAncestorMap_sum_eq_list p z).trans
    ((congrArg (fun gs : List (GeneratedSelfMap D) =>
        (gs.map (fun g => ‖(g.val z : X) - z‖)).sum)
      (context_ancestors_succ D A U k v).symm).trans
      (ancestorList_displacement_eq D A U (k + 1) v z))

end AnchoredCandidateContext
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_002

-- Source: OAI.Analysis.Nonexpansive.CandidateLabels
section _Consolidated_003

/-!
# Actual global labels of the retained candidates

Within a parent, the original positive-support embedding keeps the candidate
indices.  Concatenation preserves the parent order.  The stage's base counter
then places this entire finite sequence after all preceding sequences.  Consequently
the labels are globally injective even though zero-weight candidates leave
gaps among the labels of retained children.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

namespace CandidateContext

variable {D : NormalizedMinimalData (X := X)} (C : CandidateContext D)
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (hanchor : C.anchor = A.x)

/-- Retained children keep their positions in the complete candidate sequence. -/
def retainedCandidate :
    Fin (C.selectedExtension A hanchor).size ↪o Fin (C.candidateCount A hanchor) :=
  OrderedGroupConcat.retain
    (fun p => (C.group A hanchor C.runTolerance_pos p).retain)

@[simp] theorem retainedCandidate_group (p : Fin C.frontier.size)
    (j : Fin (C.group A hanchor C.runTolerance_pos p).q) :
    C.retainedCandidate A hanchor
      (OrderedGroupConcat.group
        (fun p => (C.group A hanchor C.runTolerance_pos p).q) p j) =
      OrderedGroupConcat.group
        (fun p => (C.group A hanchor C.runTolerance_pos p).N) p
        ((C.group A hanchor C.runTolerance_pos p).retain j) :=
  OrderedGroupConcat.retain_group
    (fun p => (C.group A hanchor C.runTolerance_pos p).retain) p j

/-- The original candidate index has exactly the same parent as its child. -/
theorem retainedCandidate_parent (v : Fin (C.selectedExtension A hanchor).size) :
    OrderedGroupConcat.parent
      (fun p => (C.group A hanchor C.runTolerance_pos p).N)
      (C.retainedCandidate A hanchor v) =
      (C.selectedExtension A hanchor).parent v :=
  OrderedGroupConcat.parent_retain
    (fun p => (C.group A hanchor C.runTolerance_pos p).retain) v

/-- The retained node uses the same actual map as the corresponding full candidate. -/
theorem retainedCandidate_map (v : Fin (C.selectedExtension A hanchor).size) :
    FrontierExtension.groupValue
      (fun p => (C.group A hanchor C.runTolerance_pos p).N)
      (fun p i => (C.group A hanchor C.runTolerance_pos p).selected i)
      (C.retainedCandidate A hanchor v) =
      (C.selectedExtension A hanchor).map v := by
  obtain ⟨⟨p, j⟩, rfl⟩ :=
    (OrderedGroupConcat.equiv
      (fun p => (C.group A hanchor C.runTolerance_pos p).q)).surjective v
  change FrontierExtension.groupValue _ _
    (C.retainedCandidate A hanchor (OrderedGroupConcat.group _ p j)) =
    (C.selectedExtension A hanchor).map (OrderedGroupConcat.group _ p j)
  rw [retainedCandidate_group, FrontierExtension.groupValue_group]
  exact (C.levelExtension_map_group A hanchor C.runTolerance_pos p j).symm

end CandidateContext

namespace AnchoredCandidateContext

variable (D : NormalizedMinimalData (X := X))
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (U : Ultrafilter ℕ)

/-- Transport the retained embedding to the actual next level of the infinite tree. -/
def retainedCandidate (k : ℕ) :
    (tower D A U).toOrderedTree.Node (k + 1) ↪o
      Fin ((context D A U k).candidateCount A (context_anchor D A U k)) :=
  OrderEmbedding.ofStrictMono
    (fun v => (context D A U k).retainedCandidate A (context_anchor D A U k)
      ((tower D A U).nextNode k v)) (by
        intro a b hab
        apply ((context D A U k).retainedCandidate A
          (context_anchor D A U k)).strictMono
        exact hab)

@[simp] theorem retainedCandidate_apply (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    retainedCandidate D A U k v =
      (context D A U k).retainedCandidate A (context_anchor D A U k)
        ((tower D A U).nextNode k v) := rfl

/-- The original global candidate ordinal, with no renumbering after retention. -/
def candidateLabel (v : (tower D A U).toOrderedTree.NonrootNode) : ℕ :=
  (context D A U v.1).base + (retainedCandidate D A U v.1 v.2).val

@[simp] theorem candidateLabel_apply (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    candidateLabel D A U ⟨k, v⟩ =
      (context D A U k).base + (retainedCandidate D A U k v).val := rfl

/-- Exact ordinal of a retained member of a particular parent group. -/
theorem candidateLabel_group (k : ℕ) (p : Fin (context D A U k).frontier.size)
    (j : Fin ((context D A U k).group A (context_anchor D A U k)
      (context D A U k).runTolerance_pos p).q) :
    candidateLabel D A U
      ⟨k, ((tower D A U).nextNode k).symm
        (OrderedGroupConcat.group
          (fun p => ((context D A U k).group A (context_anchor D A U k)
            (context D A U k).runTolerance_pos p).q) p j)⟩ =
      (context D A U k).base +
        OrderedGroupConcat.offset
          (fun p => ((context D A U k).group A (context_anchor D A U k)
            (context D A U k).runTolerance_pos p).N) p +
        (((context D A U k).group A (context_anchor D A U k)
          (context D A U k).runTolerance_pos p).retain j).val := by
  let v : Fin ((tower D A U).step k).size :=
    OrderedGroupConcat.group
      (fun p => ((context D A U k).group A (context_anchor D A U k)
        (context D A U k).runTolerance_pos p).q) p j
  exact
    (congrArg
      (fun w : Fin ((tower D A U).step k).size =>
        (context D A U k).base +
          ((context D A U k).retainedCandidate A (context_anchor D A U k) w).val)
      (Equiv.apply_symm_apply ((tower D A U).nextNode k) v)).trans
      ((congrArg (fun i : ℕ => (context D A U k).base + i)
        (OrderedGroupConcat.retain_group_val
          (fun p => ((context D A U k).group A (context_anchor D A U k)
            (context D A U k).runTolerance_pos p).retain) p j)).trans
        (Nat.add_assoc _ _ _).symm)

/-- The concrete candidate counter never decreases between stages. -/
theorem context_base_monotone : Monotone (fun k => (context D A U k).base) :=
  GlobalCandidateOrdinals.base_monotone
    (fun k => (context D A U k).base)
    (fun k => (context D A U k).candidateCount A (context_anchor D A U k))
    (context_base_succ D A U)

/-- Every retained label lies in its actual stage's complete candidate interval. -/
theorem candidateLabel_lt_next_base (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    candidateLabel D A U ⟨k, v⟩ < (context D A U (k + 1)).base := by
  rw [candidateLabel_apply, context_base_succ]
  exact Nat.add_lt_add_left (retainedCandidate D A U k v).isLt _

theorem context_base_le_candidateLabel (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (context D A U k).base ≤ candidateLabel D A U ⟨k, v⟩ := by
  rw [candidateLabel_apply]
  exact Nat.le_add_right _ _

/-- Every candidate from an earlier level precedes the current base counter. -/
theorem candidateLabel_lt_base_of_lt {i k : ℕ} (hik : i < k)
    (v : (tower D A U).toOrderedTree.Node (i + 1)) :
    candidateLabel D A U ⟨i, v⟩ < (context D A U k).base :=
  (candidateLabel_lt_next_base D A U i v).trans_le
    (context_base_monotone D A U (Nat.succ_le_of_lt hik))

/-- Global injectivity follows from the actual counter recurrence and the
proved within-level retained embeddings. -/
theorem candidateLabel_injective : Function.Injective (candidateLabel D A U) :=
  GlobalCandidateOrdinals.label_injective
    (fun k => (context D A U k).base)
    (context_base_succ D A U) (retainedCandidate D A U)

end AnchoredCandidateContext
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_003

-- Source: OAI.Analysis.Nonexpansive.CandidateTreeTolerance
section _Consolidated_004

/-!
# Exact tolerance for the actual recursively constructed tree

Every earlier retained candidate ordinal precedes the counter at the current
finite stage. Thus the conservative scale used by actual adaptive selection
is bounded by the precise retained-budget tolerance, which is the scale
exported by the tree construction.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



namespace ReflexiveFixedPoints
namespace AnchoredCandidateContext

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable (D : NormalizedMinimalData (X := X))
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (U : Ultrafilter ℕ)

/-- The actual requested return accuracy implies the exact scale. -/
theorem runTolerance_le_tolerance (k : ℕ) :
    (context D A U k).runTolerance ≤
      (tower D A U).toOrderedTree.tolerance
        (OrderedTree.retainedBudget (candidateLabel D A U)) k := by
  have h := (tower D A U).toOrderedTree.candidateScale_le_tolerance_of_lt
    (candidateLabel D A U) k (context D A U k).base
    (fun i hi v => candidateLabel_lt_base_of_lt D A U hi v)
  simpa only [CandidateContext.runTolerance, context_depth] using h

/-- Every actual parent has the required child-average estimate in the
original normalized norm, with the exact retained-budget tolerance. -/
theorem tower_child_average (k : ℕ)
    (p : (tower D A U).toOrderedTree.Node k) :
    ‖((tower D A U).toEvaluation.childAverage k
      (fun v => (tower D A U).toEvaluation.map (k + 1) v A.x) p : X) - (A.x : X)‖ ≤
      (tower D A U).toOrderedTree.tolerance
        (OrderedTree.retainedBudget (candidateLabel D A U)) k :=
  (tower_childAverage_near D A U k p).le.trans
    (runTolerance_le_tolerance D A U k)

end AnchoredCandidateContext
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_004

-- Source: OAI.Analysis.Nonexpansive.ParentReturnHistory
section _Consolidated_005

/-!
# Exact chronological records of a finite parent return

The returned adaptive transitions append actual records. Their full list,
including records of coefficient zero, is recovered without changing the
prefix against which any detector was chosen.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

namespace ReflexiveFixedPoints

universe u

/-- A finite append sequence has its literal initial list followed by its records. -/
theorem append_run_prefix {R : Type*} {N : ℕ}
    (state : Fin (N + 1) → List R) (record : Fin N → R)
    (hstep : ∀ i : Fin N, state i.succ = state i.castSucc ++ [record i])
    (n : ℕ) (hn : n ≤ N) :
    state ⟨n, Nat.lt_succ_of_le hn⟩ =
      state ⟨0, Nat.succ_pos N⟩ ++
        List.ofFn (fun i : Fin n => record ⟨i, Nat.lt_of_lt_of_le i.isLt hn⟩) := by
  induction n with
  | zero => simp
  | succ n ih =>
      have hlt : n < N := Nat.lt_of_lt_of_le (Nat.lt_succ_self n) hn
      have hle : n ≤ N := hlt.le
      rw [List.ofFn_succ', List.concat_eq_append, ← List.append_assoc]
      change state (Fin.succ ⟨n, hlt⟩) =
        (state ⟨0, Nat.succ_pos N⟩ ++
          List.ofFn (fun i : Fin n => record ⟨i, Nat.lt_of_lt_of_le i.isLt hle⟩)) ++
            [record ⟨n, hlt⟩]
      rw [hstep, Fin.castSucc_mk, ih hle]

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

namespace CandidateContext
namespace ParentReturn

variable {D : NormalizedMinimalData (X := X)} {C : CandidateContext D}
variable {p : Fin C.frontier.size} {initial : C.State} {τ : ℝ}
variable (R : C.ParentReturn p initial τ)

/-- The actual record appended by this adaptive step. -/
def record (i : Fin R.N) : CandidateRecord C :=
  Classical.choose ((R.legal i).2)

theorem record_parent (i : Fin R.N) : (R.record i).parent = p :=
  (Classical.choose_spec ((R.legal i).2)).1

theorem record_map (i : Fin R.N) : (R.record i).map = R.selected i :=
  (Classical.choose_spec ((R.legal i).2)).2.1

theorem record_legal (i : Fin R.N) :
    C.Legal (R.state i.castSucc).entries (R.record i) :=
  Classical.choose ((Classical.choose_spec ((R.legal i).2)).2.2)

/-- No previous record is rewritten by a transition. -/
theorem state_succ_entries (i : Fin R.N) :
    (R.state i.succ).entries =
      (R.state i.castSucc).entries ++ [R.record i] := by
  have hs := Classical.choose_spec ((Classical.choose_spec ((R.legal i).2)).2.2)
  rw [hs]
  rfl

/-- The selected prefix has exactly the state recorded at that time. -/
theorem state_entries (n : ℕ) (hn : n ≤ R.N) :
    (R.state ⟨n, Nat.lt_succ_of_le hn⟩).entries = initial.entries ++
      List.ofFn (fun i : Fin n => R.record ⟨i, Nat.lt_of_lt_of_le i.isLt hn⟩) := by
  have h := append_run_prefix (fun i => (R.state i).entries) R.record
    R.state_succ_entries n hn
  simpa only [R.start] using h

/-- Each candidate receives a fresh chronological position. -/
theorem state_length (n : ℕ) (hn : n ≤ R.N) :
    (R.state ⟨n, Nat.lt_succ_of_le hn⟩).entries.length =
      initial.entries.length + n := by
  rw [R.state_entries n hn]
  simp

/-- The full candidate group retains every record, including discarded ones. -/
def records : List (CandidateRecord C) := List.ofFn R.record

@[simp] theorem records_length : R.records.length = R.N := by
  simp [records]

def finalState : C.State := R.state ⟨R.N, Nat.lt_succ_self R.N⟩

theorem finalState_entries :
    R.finalState.entries = initial.entries ++ R.records := by
  exact R.state_entries R.N (Nat.le_refl R.N)

@[simp] theorem finalState_length :
    R.finalState.entries.length = initial.entries.length + R.N := by
  rw [R.finalState_entries, List.length_append, R.records_length]

/-- The exact stored record at its global position. -/
theorem finalState_get_record (i : Fin R.N) :
    R.finalState.entries[initial.entries.length + i.val]'(by
      rw [R.finalState_length]
      exact Nat.add_lt_add_left i.isLt _) = R.record i := by
  simp only [R.finalState_entries]
  rw [List.getElem_append_right (Nat.le_add_right _ _)]
  simp [records]

/-- Every record of this group belongs to the one parent being processed. -/
theorem records_parent (r : CandidateRecord C) (hr : r ∈ R.records) : r.parent = p := by
  have hmem : ∃ i, R.record i = r := by
    simpa only [records, List.mem_ofFn] using hr
  obtain ⟨i, rfl⟩ := hmem
  exact R.record_parent i

/-- An earlier state is exactly the corresponding prefix of the completed history. -/
theorem state_entries_eq_final_take (n : ℕ) (hn : n ≤ R.N) :
    (R.state ⟨n, Nat.lt_succ_of_le hn⟩).entries =
      R.finalState.entries.take (initial.entries.length + n) := by
  rw [R.state_entries n hn, R.finalState_entries]
  rw [List.take_length_add_append]
  congr 1
  apply List.ext_getElem
  · simp only [List.length_ofFn, List.length_take, records_length, Nat.min_eq_left hn]
  · intro i hi hi'
    simp only [List.getElem_ofFn, List.getElem_take, records, List.getElem_ofFn]

end ParentReturn
end CandidateContext
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_005

-- Source: OAI.Analysis.Nonexpansive.CandidateLevelHistory
section _Consolidated_006

/-!
# The literal chronological history of a completed candidate level

The parent sequences append their actual records to one shared history. The
concatenated group ordinal identifies both the stored record and exactly
the prefix used to choose its budget, compact prediction set and detector.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints.CandidateContext

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable {D : NormalizedMinimalData (X := X)} (C : CandidateContext D)
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (hanchor : C.anchor = A.x) {τ : ℝ} (hτ : 0 < τ)

/-- The actual parent sequence at a natural stage of the level recursion. -/
def stageReturn (n : ℕ) :
    C.ParentReturn (C.parentAt n) (C.levelStates A hanchor hτ n) τ :=
  C.selectParent A hanchor (C.parentAt n) (C.levelStates A hanchor hτ n) hτ

def stageRecords (n : ℕ) : List (CandidateRecord C) :=
  (C.stageReturn A hanchor hτ n).records

/-- The number of candidates actually selected for each parent. -/
def groupN (p : Fin C.frontier.size) : ℕ := (C.group A hanchor hτ p).N

@[simp] theorem stageRecords_length (n : ℕ) :
    (C.stageRecords A hanchor hτ n).length = (C.stageReturn A hanchor hτ n).N :=
  (C.stageReturn A hanchor hτ n).records_length

/-- This is the append equation of the concrete selected sequence. -/
theorem levelStates_succ_entries (n : ℕ) :
    (C.levelStates A hanchor hτ (n + 1)).entries =
      (C.levelStates A hanchor hτ n).entries ++ C.stageRecords A hanchor hτ n :=
  (C.stageReturn A hanchor hτ n).finalState_entries

theorem levelStates_prefix {i j : ℕ} (h : i ≤ j) :
    (C.levelStates A hanchor hτ i).entries <+:
      (C.levelStates A hanchor hτ j).entries :=
  ListRunPrefix.prefix_of_le (fun n => (C.levelStates A hanchor hτ n).entries)
    (C.stageRecords A hanchor hτ) (C.levelStates_succ_entries A hanchor hτ) h

/-- The length counts every selected record, before discarding zero weights. -/
theorem levelStates_length (n : ℕ) :
    (C.levelStates A hanchor hτ n).entries.length =
      ∑ i : Fin n, (C.stageReturn A hanchor hτ i.val).N := by
  calc
    _ = ∑ i ∈ Finset.range n, (C.stageRecords A hanchor hτ i).length :=
      ListRunPrefix.length_eq_sum
        (fun n => (C.levelStates A hanchor hτ n).entries)
        (C.stageRecords A hanchor hτ) rfl
        (C.levelStates_succ_entries A hanchor hτ) n
    _ = ∑ i ∈ Finset.range n, (C.stageReturn A hanchor hτ i).N := by
      simp only [C.stageRecords_length]
    _ = _ := (Fin.sum_univ_eq_sum_range
      (fun i => (C.stageReturn A hanchor hτ i).N) n).symm

theorem levelStates_length_eq_prefix (n : ℕ) (hn : n ≤ C.frontier.size) :
    (C.levelStates A hanchor hτ n).entries.length =
      ∑ i : Fin n, C.groupN A hanchor hτ (FinitePrefix.inclusion hn i) := by
  rw [C.levelStates_length A hanchor hτ]
  rfl

/-- The state before a parent group has exactly the preceding groups' size. -/
theorem levelStates_length_eq_offset (p : Fin C.frontier.size) :
    (C.levelStates A hanchor hτ p.val).entries.length =
      OrderedGroupConcat.offset (C.groupN A hanchor hτ) p := by
  rw [C.levelStates_length_eq_prefix A hanchor hτ p.val p.isLt.le,
    FinitePrefix.sum_prefix_eq_sum_cutoff]
  simp only [OrderedGroupConcat.offset, Finset.sum_filter]
  rfl

/-- The final history consists of exactly all candidate groups. -/
theorem finalState_length_eq_total :
    (C.finalState A hanchor hτ).entries.length =
      OrderedGroupConcat.total (C.groupN A hanchor hτ) := by
  change (C.levelStates A hanchor hτ C.frontier.size).entries.length = _
  rw [C.levelStates_length A hanchor hτ]
  rfl

theorem group_finalState_eq (p : Fin C.frontier.size) :
    (C.group A hanchor hτ p).finalState =
      C.levelStates A hanchor hτ (p.val + 1) := rfl

theorem group_finalState_prefix (p : Fin C.frontier.size) :
    (C.group A hanchor hτ p).finalState.entries <+:
      (C.finalState A hanchor hτ).entries := by
  rw [C.group_finalState_eq A hanchor hτ p]
  exact C.levelStates_prefix A hanchor hτ (Nat.succ_le_of_lt p.isLt)

/-- The state before a local candidate has its actual global ordinal as length. -/
theorem group_state_length (p : Fin C.frontier.size)
    (i : Fin (C.group A hanchor hτ p).N) :
    ((C.group A hanchor hτ p).state i.castSucc).entries.length =
      OrderedGroupConcat.offset (C.groupN A hanchor hτ) p + i.val := by
  calc
    _ = (C.levelStates A hanchor hτ p.val).entries.length + i.val :=
      (C.group A hanchor hτ p).state_length i.val i.isLt.le
    _ = _ := by rw [C.levelStates_length_eq_offset A hanchor hτ p]

/-- Later groups do not alter the prefix used by this candidate. -/
theorem group_state_eq_final_take (p : Fin C.frontier.size)
    (i : Fin (C.group A hanchor hτ p).N) :
    ((C.group A hanchor hτ p).state i.castSucc).entries =
      (C.finalState A hanchor hτ).entries.take
        (OrderedGroupConcat.offset (C.groupN A hanchor hτ) p + i.val) := by
  have hp : ((C.group A hanchor hτ p).state i.castSucc).entries <+:
      (C.group A hanchor hτ p).finalState.entries := by
    change ((C.group A hanchor hτ p).state
      ⟨i.val, Nat.lt_succ_of_le i.isLt.le⟩).entries <+: _
    rw [(C.group A hanchor hτ p).state_entries_eq_final_take i.val i.isLt.le]
    exact List.take_prefix _ _
  have heq := List.prefix_iff_eq_take.mp
    (hp.trans (C.group_finalState_prefix A hanchor hτ p))
  simpa only [C.group_state_length A hanchor hτ p i] using heq

/-- The actual global entry at a group coordinate is its originally chosen record. -/
theorem finalState_get_groupRecord (p : Fin C.frontier.size)
    (i : Fin (C.group A hanchor hτ p).N) :
    (C.finalState A hanchor hτ).entries[
      OrderedGroupConcat.offset (C.groupN A hanchor hτ) p + i.val]'(by
        rw [C.finalState_length_eq_total A hanchor hτ]
        exact (OrderedGroupConcat.group (C.groupN A hanchor hτ) p i).isLt) =
      (C.group A hanchor hτ p).record i := by
  have hb : OrderedGroupConcat.offset (C.groupN A hanchor hτ) p + i.val <
      (C.group A hanchor hτ p).finalState.entries.length := by
    rw [(C.group A hanchor hτ p).finalState_length,
      C.levelStates_length_eq_offset A hanchor hτ p]
    exact Nat.add_lt_add_left i.isLt _
  have hget := (C.group A hanchor hτ p).finalState_get_record i
  simp only [C.levelStates_length_eq_offset A hanchor hτ p] at hget
  exact ((C.group_finalState_prefix A hanchor hτ p).getElem hb).symm.trans hget

/-- Decode the actual concatenated ordinal into its originally chosen record. -/
def levelRecord (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    CandidateRecord C :=
  let s := (OrderedGroupConcat.equiv (C.groupN A hanchor hτ)).symm i
  (C.group A hanchor hτ s.1).record s.2

@[simp] theorem levelRecord_group (p : Fin C.frontier.size)
    (i : Fin (C.group A hanchor hτ p).N) :
    C.levelRecord A hanchor hτ
      (OrderedGroupConcat.group (C.groupN A hanchor hτ) p i) =
      (C.group A hanchor hτ p).record i := by
  change (fun s : OrderedGroupConcat.Index (C.groupN A hanchor hτ) =>
    (C.group A hanchor hτ s.1).record s.2)
      ((OrderedGroupConcat.equiv (C.groupN A hanchor hτ)).symm
        (OrderedGroupConcat.equiv (C.groupN A hanchor hτ) ⟨p, i⟩)) = _
  rw [Equiv.symm_apply_apply]

theorem levelRecord_parent
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    (C.levelRecord A hanchor hτ i).parent =
      OrderedGroupConcat.parent (C.groupN A hanchor hτ) i := by
  obtain ⟨⟨p, j⟩, rfl⟩ :=
    (OrderedGroupConcat.equiv (C.groupN A hanchor hτ)).surjective i
  change (C.levelRecord A hanchor hτ
    (OrderedGroupConcat.group (C.groupN A hanchor hτ) p j)).parent = _
  exact (congrArg (fun r : CandidateRecord C => r.parent)
    (C.levelRecord_group A hanchor hτ p j)).trans
      (((C.group A hanchor hτ p).record_parent j).trans
        ((C.parentAt_fin p).trans
          (OrderedGroupConcat.parent_group (C.groupN A hanchor hτ) p j).symm))

theorem finalState_get_levelRecord
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    (C.finalState A hanchor hτ).entries[i.val]'(by
      rw [C.finalState_length_eq_total A hanchor hτ]
      exact i.isLt) = C.levelRecord A hanchor hτ i := by
  obtain ⟨⟨p, j⟩, rfl⟩ :=
    (OrderedGroupConcat.equiv (C.groupN A hanchor hτ)).surjective i
  change (C.finalState A hanchor hτ).entries[
    (OrderedGroupConcat.group (C.groupN A hanchor hτ) p j).val]'(by
      rw [C.finalState_length_eq_total A hanchor hτ]
      exact (OrderedGroupConcat.group (C.groupN A hanchor hτ) p j).isLt) =
      C.levelRecord A hanchor hτ
        (OrderedGroupConcat.group (C.groupN A hanchor hτ) p j)
  simpa only [OrderedGroupConcat.group_val, C.levelRecord_group A hanchor hτ p j] using
    C.finalState_get_groupRecord A hanchor hτ p j

/-- Legality remains relative to the exact full candidate prefix. -/
theorem levelRecord_legal
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    C.Legal ((C.finalState A hanchor hτ).entries.take i.val)
      (C.levelRecord A hanchor hτ i) := by
  have h := (C.finalState A hanchor hτ).legal_get i.val (by
    rw [C.finalState_length_eq_total A hanchor hτ]
    exact i.isLt)
  simpa only [C.finalState_get_levelRecord A hanchor hτ i] using h

theorem prefix_nextOrdinal
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    C.nextOrdinal ((C.finalState A hanchor hτ).entries.take i.val) =
      C.base + i.val := by
  unfold nextOrdinal
  rw [List.length_take, C.finalState_length_eq_total A hanchor hτ,
    Nat.min_eq_left i.isLt.le]

theorem prefix_nextBudget
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    C.nextBudget ((C.finalState A hanchor hτ).entries.take i.val) =
      candidateBudget (C.base + i.val) := by
  unfold nextBudget
  rw [C.prefix_nextOrdinal A hanchor hτ i]

/-- Detector and full proper-ancestor estimates for the actual stored record. -/
theorem levelRecord_spec
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    ‖(C.levelRecord A hanchor hτ i).functional‖ ≤ 1 ∧
    (∀ z ∈ C.detectorSet ((C.finalState A hanchor hτ).entries.take i.val),
      1 - candidateBudget (C.base + i.val) ≤
        (C.levelRecord A hanchor hτ i).functional
          (((C.levelRecord A hanchor hτ i).map C.anchor : X) - z)) ∧
    (∑ j : Fin (C.candidateAncestors (C.levelRecord A hanchor hτ i).parent).length,
      ‖(C.candidateAncestorMap (C.levelRecord A hanchor hτ i).parent j
          ((C.levelRecord A hanchor hτ i).map C.anchor) : X) -
        ((C.levelRecord A hanchor hτ i).map C.anchor : X)‖) ≤
      candidateBudget (C.base + i.val) := by
  simpa only [Legal, C.prefix_nextBudget A hanchor hτ i] using
    C.levelRecord_legal A hanchor hτ i

end ReflexiveFixedPoints.CandidateContext

end

end OAI

end

end _Consolidated_006

-- Source: OAI.Analysis.Nonexpansive.CandidateLedgerJoin
section _Consolidated_007

/-!
# The candidate ledger of the actual recursively constructed tree

The full ordered candidate groups supply the ledger's records.  The actual
positive-support embeddings select its retained entries.  Thus its parent
map and its retained maps agree with the tree extracted from the frontier
tower, including all discarded records in every earlier prefix.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

namespace CandidateContext

variable {D : NormalizedMinimalData (X := X)} (C : CandidateContext D)
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (hanchor : C.anchor = A.x)

variable {τ : ℝ} (hτ : 0 < τ)

/-- The literal immutable history preceding a candidate in the full level. -/
def levelPrefix (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    List (CandidateRecord C) :=
  (C.finalState A hanchor hτ).entries.take i.val

@[simp] theorem levelPrefix_length
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    (C.levelPrefix A hanchor hτ i).length = i.val := by
  rw [levelPrefix, List.length_take, C.finalState_length_eq_total]
  exact Nat.min_eq_left i.isLt.le

/-- The prefix indices are the corresponding initial candidate ordinals. -/
def levelPrefixInclusion
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    Fin (C.levelPrefix A hanchor hτ i).length ↪
      Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ)) :=
  FinitePrefix.inclusion (by rw [C.levelPrefix_length]; exact i.isLt.le)

/-- Reading the immutable prefix returns exactly the full ledger record. -/
theorem levelPrefix_get
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ)))
    (j : Fin (C.levelPrefix A hanchor hτ i).length) :
    (C.levelPrefix A hanchor hτ i).get j =
      C.levelRecord A hanchor hτ (C.levelPrefixInclusion A hanchor hτ i j) := by
  change ((C.finalState A hanchor hτ).entries.take i.val)[j.val] = _
  rw [List.getElem_take]
  exact C.finalState_get_levelRecord A hanchor hτ
    (C.levelPrefixInclusion A hanchor hτ i j)

/-- Legality was established against this literal preceding prefix. -/
theorem levelPrefix_legal
    (i : Fin (OrderedGroupConcat.total (C.groupN A hanchor hτ))) :
    C.Legal (C.levelPrefix A hanchor hτ i) (C.levelRecord A hanchor hτ i) :=
  C.levelRecord_legal A hanchor hτ i

/-- The retained record stores the very map installed in the extension. -/
theorem levelRecord_retainedCandidate_map
    (v : Fin (C.selectedExtension A hanchor).size) :
    (C.levelRecord A hanchor C.runTolerance_pos
      (C.retainedCandidate A hanchor v)).map =
        (C.selectedExtension A hanchor).map v := by
  obtain ⟨⟨p, j⟩, rfl⟩ :=
    (OrderedGroupConcat.equiv
      (fun p => (C.group A hanchor C.runTolerance_pos p).q)).surjective v
  change (C.levelRecord A hanchor C.runTolerance_pos
      (C.retainedCandidate A hanchor (OrderedGroupConcat.group
        (fun p => (C.group A hanchor C.runTolerance_pos p).q) p j))).map = _
  rw [C.retainedCandidate_group]
  change (C.levelRecord A hanchor C.runTolerance_pos
      (OrderedGroupConcat.group (C.groupN A hanchor C.runTolerance_pos) p
        ((C.group A hanchor C.runTolerance_pos p).retain j))).map = _
  rw [C.levelRecord_group A hanchor C.runTolerance_pos p
      ((C.group A hanchor C.runTolerance_pos p).retain j),
    (C.group A hanchor C.runTolerance_pos p).record_map]
  exact (C.levelExtension_map_group A hanchor C.runTolerance_pos p j).symm

end CandidateContext

namespace AnchoredCandidateContext

variable (D : NormalizedMinimalData (X := X))
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (U : Ultrafilter ℕ)

/-- The concrete ledger retains every candidate chosen at this level. -/
def candidateLedger (k : ℕ) :
    CandidateLedger (tower D A U).toOrderedTree k
      (CandidateRecord (context D A U k)) where
  count := (context D A U k).candidateCount A (context_anchor D A U k)
  parent := OrderedGroupConcat.parent
    ((context D A U k).groupN A (context_anchor D A U k)
      (context D A U k).runTolerance_pos)
  parent_monotone := OrderedGroupConcat.parent_monotone _
  point := (context D A U k).levelRecord A (context_anchor D A U k)
    (context D A U k).runTolerance_pos
  retain := retainedCandidate D A U k
  parent_retain := by
    intro v
    change OrderedGroupConcat.parent
        ((context D A U k).groupN A (context_anchor D A U k)
          (context D A U k).runTolerance_pos)
        ((context D A U k).retainedCandidate A (context_anchor D A U k)
          ((tower D A U).nextNode k v)) =
      ((context D A U k).selectedExtension A (context_anchor D A U k)).parent
        ((tower D A U).nextNode k v)
    exact (context D A U k).retainedCandidate_parent A
      (context_anchor D A U k) ((tower D A U).nextNode k v)

@[simp] theorem candidateLedger_count (k : ℕ) :
    (candidateLedger D A U k).count =
      (context D A U k).candidateCount A (context_anchor D A U k) := rfl

@[simp] theorem candidateLedger_retain (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (candidateLedger D A U k).retain v = retainedCandidate D A U k v := rfl

/-- Each ledger entry's stored parent equals its ordered ledger parent. -/
theorem candidateLedger_point_parent (k : ℕ)
    (i : Fin (candidateLedger D A U k).count) :
    ((candidateLedger D A U k).point i).parent =
      (candidateLedger D A U k).parent i :=
  (context D A U k).levelRecord_parent A (context_anchor D A U k)
    (context D A U k).runTolerance_pos i

/-- Retaining a record preserves the parent of the final tree node. -/
theorem candidateLedger_retainedPoint_parent (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    ((candidateLedger D A U k).retainedPoint v).parent =
      (tower D A U).toOrderedTree.parent k v := by
  rw [CandidateLedger.retainedPoint, candidateLedger_point_parent,
    CandidateLedger.parent_retain]

/-- The retained point is the actual map used by the infinite evaluator. -/
theorem candidateLedger_retainedPoint_map (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    ((candidateLedger D A U k).retainedPoint v).map =
      (tower D A U).toEvaluation.map (k + 1) v := by
  change ((context D A U k).levelRecord A (context_anchor D A U k)
      (context D A U k).runTolerance_pos
      ((context D A U k).retainedCandidate A (context_anchor D A U k)
        ((tower D A U).nextNode k v))).map = _
  exact ((context D A U k).levelRecord_retainedCandidate_map A
    (context_anchor D A U k) ((tower D A U).nextNode k v)).trans
    ((tower D A U).toEvaluation_map_succ k v).symm

/-- Each actual retained map carries its original generation derivation. -/
theorem candidateLedger_retainedPoint_generated (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    Generated D.closed D.convex D.T D.nonexpansive
      (((candidateLedger D A U k).retainedPoint v).map) :=
  ((candidateLedger D A U k).retainedPoint v).generated

/-- The detector functional is the one chosen for this candidate record. -/
def candidateFunctional (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) : X →L[ℝ] ℝ :=
  ((candidateLedger D A U k).retainedPoint v).functional

/-- The same actual ledger, evaluated at the single fixed anchor. -/
def candidatePointLedger (k : ℕ) :
    CandidateLedger (tower D A U).toOrderedTree k D.K where
  count := (candidateLedger D A U k).count
  parent := (candidateLedger D A U k).parent
  parent_monotone := (candidateLedger D A U k).parent_monotone
  point := fun i => ((candidateLedger D A U k).point i).map A.x
  retain := (candidateLedger D A U k).retain
  parent_retain := (candidateLedger D A U k).parent_retain

/-- Its retained outputs are the actual final tree maps at the fixed anchor. -/
theorem candidatePointLedger_retainedPoint (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (candidatePointLedger D A U k).retainedPoint v =
      (tower D A U).toEvaluation.map (k + 1) v A.x := by
  change ((candidateLedger D A U k).retainedPoint v).map A.x = _
  rw [candidateLedger_retainedPoint_map]

@[simp] theorem candidatePointLedger_earlierParent (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (candidatePointLedger D A U k).earlierParent v =
      (candidateLedger D A U k).earlierParent v := rfl

@[simp] theorem candidatePointLedger_earlierPoint (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1))
    (i : (candidatePointLedger D A U k).Earlier v) :
    (candidatePointLedger D A U k).earlierPoint v i =
      ((candidateLedger D A U k).earlierPoint v i).map A.x := rfl

/-- The actual history at the instant this retained candidate was chosen. -/
def candidatePrefix (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    List (CandidateRecord (context D A U k)) :=
  (context D A U k).levelPrefix A (context_anchor D A U k)
    (context D A U k).runTolerance_pos ((candidateLedger D A U k).retain v)

@[simp] theorem candidatePrefix_length (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (candidatePrefix D A U k v).length = ((candidateLedger D A U k).retain v).val :=
  (context D A U k).levelPrefix_length A (context_anchor D A U k)
    (context D A U k).runTolerance_pos _

/-- This equivalence only changes the proof of the same prefix length. -/
def candidatePrefixIndex (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    Fin (candidatePrefix D A U k v).length ≃
      (candidatePointLedger D A U k).Earlier v :=
  finCongr (candidatePrefix_length D A U k v)

@[simp] theorem candidatePrefixIndex_val (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1))
    (i : Fin (candidatePrefix D A U k v).length) :
    (candidatePrefixIndex D A U k v i).val = i.val := rfl

/-- Every earlier ledger entry is the record in the actual earlier history. -/
theorem candidatePrefix_record (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1))
    (i : Fin (candidatePrefix D A U k v).length) :
    (candidatePrefix D A U k v).get i =
      (candidateLedger D A U k).earlierPoint v
        (candidatePrefixIndex D A U k v i) :=
  (context D A U k).levelPrefix_get A (context_anchor D A U k)
    (context D A U k).runTolerance_pos _ i

/-- The history and the final prediction parameter use the same parent labels. -/
theorem candidatePrefix_parent (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1))
    (i : Fin (candidatePrefix D A U k v).length) :
    (context D A U k).historyParent (candidatePrefix D A U k v) i =
      (candidatePointLedger D A U k).earlierParent v
        (candidatePrefixIndex D A U k v i) := by
  change ((candidatePrefix D A U k v).get i).parent = _
  rw [candidatePrefix_record]
  exact candidateLedger_point_parent D A U k _

/-- History outputs and the prediction ledger agree at the original anchor. -/
theorem candidatePrefix_point (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1))
    (i : Fin (candidatePrefix D A U k v).length) :
    (context D A U k).historyPoint (candidatePrefix D A U k v) i =
      (candidatePointLedger D A U k).earlierPoint v
        (candidatePrefixIndex D A U k v i) := by
  change ((candidatePrefix D A U k v).get i).map (context D A U k).anchor = _
  rw [candidatePrefix_record, context_anchor]
  rfl

/-- The retained candidate's detector was proved for this exact prefix. -/
theorem candidatePrefix_legal (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (context D A U k).Legal (candidatePrefix D A U k v)
      ((candidateLedger D A U k).retainedPoint v) :=
  (context D A U k).levelPrefix_legal A (context_anchor D A U k)
    (context D A U k).runTolerance_pos _

end AnchoredCandidateContext
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_007

-- Source: OAI.Analysis.Nonexpansive.CandidateDetectors
section _Consolidated_008

/-!
# The actual retained functionals and their detector estimates

The functionals come from the legal candidate records. Their original
prefix budgets equal the global retained labels' budgets. The stored
proper-ancestor list is the actual final tree path, so the same record
also supplies the required path-displacement estimate.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

namespace ReflexiveFixedPoints.AnchoredCandidateContext

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable (D : NormalizedMinimalData (X := X))
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (U : Ultrafilter ℕ)

/-- The budget fixed before selection is the retained node's original budget. -/
theorem candidatePrefix_nextBudget (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (context D A U k).nextBudget (candidatePrefix D A U k v) =
      OrderedTree.retainedBudget (candidateLabel D A U) ⟨k, v⟩ := by
  rw [CandidateContext.nextBudget, CandidateContext.nextOrdinal, candidatePrefix_length]
  rfl

/-- The actual chosen detector has dual norm at most one. -/
theorem candidateFunctional_norm (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    ‖candidateFunctional D A U k v‖ ≤ 1 :=
  (candidatePrefix_legal D A U k v).1

/-- The original record separates its output from every point of its
actual compact prediction detector set. -/
theorem candidateFunctional_detector (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) (z : X)
    (hz : z ∈ (context D A U k).detectorSet (candidatePrefix D A U k v)) :
    1 - OrderedTree.retainedBudget (candidateLabel D A U) ⟨k, v⟩ ≤
      candidateFunctional D A U k v
        (((tower D A U).toEvaluation.map (k + 1) v A.x : X) - z) := by
  have h := (candidatePrefix_legal D A U k v).2.1 z hz
  change 1 - OrderedTree.retainedBudget (candidateLabel D A U) ⟨k, v⟩ ≤
    ((candidateLedger D A U k).retainedPoint v).functional
      (((tower D A U).toEvaluation.map (k + 1) v A.x : X) - z)
  simpa only [candidatePrefix_nextBudget, candidateLedger_retainedPoint_map,
    context_anchor] using h

/-- Every prescribed dense test point at this depth lies in the detector. -/
theorem candidateFunctional_dense_detector (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) (i : ℕ) (hi : i < k + 1) :
    1 - OrderedTree.retainedBudget (candidateLabel D A U) ⟨k, v⟩ ≤
      candidateFunctional D A U k v
        (((tower D A U).toEvaluation.map (k + 1) v A.x : X) - D.z i) := by
  apply candidateFunctional_detector D A U k v (D.z i : X)
  have hi' : i < (context D A U k).depth := by
    simpa only [context_depth] using hi
  exact Prediction.Prefix.mem_detectorSet_prefix
    (context D A U k).frontier.convex (context D A U k).frontier.map
    (context D A U k).frontier.evaluate
    ((context D A U k).historyParent (candidatePrefix D A U k v))
    ((context D A U k).historyPoint (candidatePrefix D A U k v))
    D.weak_compact (context D A U k).terminal (context D A U k).ultrafilter
    D.z (context D A U k).depth ⟨i, hi'⟩

/-- The actual record's ancestor budget controls the final tree's path sum. -/
theorem candidate_path_displacement (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (tower D A U).toEvaluation.pathDisplacement (k + 1) v
        ((tower D A U).toEvaluation.map (k + 1) v A.x) ≤
      OrderedTree.retainedBudget (candidateLabel D A U) ⟨k, v⟩ := by
  have h := (candidatePrefix_legal D A U k v).2.2
  rw [candidateLedger_retainedPoint_parent,
    candidateAncestorMap_sum_eq_pathDisplacement,
    candidateLedger_retainedPoint_map, context_anchor, candidatePrefix_nextBudget] at h
  exact h

end ReflexiveFixedPoints.AnchoredCandidateContext

end

end OAI

end

end _Consolidated_008

-- Source: OAI.Analysis.Nonexpansive.CandidatePredictions
section _Consolidated_009

/-!
# Final ideal predictions are members of their pre-map detector families

The coefficient parameter is obtained from the completed retained weights.
Reindexing identifies its earlier ledger with the literal candidate prefix.
Finite-frontier evaluation agrees with the final tree evaluation. Thus the
chosen prediction is one of the limits for which the detector was selected
before the current candidate map and before any current-level weights.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Filter
open scoped Topology

namespace ReflexiveFixedPoints.AnchoredCandidateContext

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable (D : NormalizedMinimalData (X := X))
variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (U : Ultrafilter ℕ)

/-- The final retained parameter transported to the exact pre-map prefix. -/
def candidatePrefixParameter (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    Prediction.coefficientSet
      ((context D A U k).historyParent (candidatePrefix D A U k v)) :=
  Prediction.Prefix.pullCoeff (candidatePrefixIndex D A U k v)
    (fun i => (candidatePrefix_parent D A U k v i).symm)
    ((candidatePointLedger D A U k).actualParameter (tower D A U).toWeightedTree v)

/-- This is a member of the prediction family fixed before the map at `v`. -/
def candidatePrefixPrediction (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) : D.K :=
  Prediction.Prefix.predictionWeakLimit
    (context D A U k).frontier.convex
    (context D A U k).frontier.map (context D A U k).frontier.evaluate
    ((context D A U k).historyParent (candidatePrefix D A U k v))
    ((context D A U k).historyPoint (candidatePrefix D A U k v))
    D.weak_compact (context D A U k).terminal (context D A U k).ultrafilter
    (candidatePrefixParameter D A U k v)

/-- The same point expressed through the final actual ideal-cutoff evaluator. -/
def candidatePredictionLimit (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) : D.K :=
  (candidatePointLedger D A U k).predictionLimit (tower D A U).toEvaluation
    D.weak_compact (terminalSequence D.closed D.convex D.T D.nonexpansive A.x) U v

/-- Both descriptions choose the limit of literally the same evaluated sequence. -/
theorem candidatePrefixPrediction_eq (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    candidatePrefixPrediction D A U k v = candidatePredictionLimit D A U k v := by
  let C := context D A U k
  let L := candidatePointLedger D A U k
  let θ := L.actualParameter (tower D A U).toWeightedTree v
  have hreindex := Prediction.Prefix.predictionWeakLimit_pullCoeff
    C.frontier.convex C.frontier.map C.frontier.evaluate
    (candidatePrefixIndex D A U k v)
    (fun i => (candidatePrefix_parent D A U k v i).symm)
    (C.historyPoint (candidatePrefix D A U k v)) (L.earlierPoint v)
    (fun i => (candidatePrefix_point D A U k v i).symm)
    D.weak_compact C.terminal C.ultrafilter θ
  have hevaluate := Prediction.Prefix.predictionWeakLimit_congr_evaluate
    C.frontier.convex C.frontier.map C.frontier.evaluate
    (L.earlierParent v) (L.earlierPoint v)
    (fun H => (tower D A U).evaluate_agreement k H)
    D.weak_compact C.terminal C.ultrafilter θ
  calc
    candidatePrefixPrediction D A U k v =
        Prediction.Prefix.predictionWeakLimit C.frontier.convex C.frontier.map
          C.frontier.evaluate (L.earlierParent v) (L.earlierPoint v)
          D.weak_compact C.terminal C.ultrafilter θ := hreindex
    _ = Prediction.Prefix.predictionWeakLimit C.frontier.convex C.frontier.map
        ((tower D A U).toEvaluation.evaluate k) (L.earlierParent v) (L.earlierPoint v)
        D.weak_compact C.terminal C.ultrafilter θ := hevaluate
    _ = candidatePredictionLimit D A U k v := by
      change Prediction.Prefix.predictionWeakLimit C.frontier.convex C.frontier.map
          ((tower D A U).toEvaluation.evaluate k) (L.earlierParent v) (L.earlierPoint v)
          D.weak_compact (context D A U k).terminal
          (context D A U k).ultrafilter θ = _
      rw [context_terminal, context_ultrafilter]
      rfl

/-- The actual final prediction belongs to the compact set fixed before `v`. -/
theorem candidatePredictionLimit_mem_detectorSet (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    (candidatePredictionLimit D A U k v : X) ∈
      (context D A U k).detectorSet (candidatePrefix D A U k v) := by
  have h := Prediction.Prefix.mem_detectorSet_predictionWeakLimit
    (context D A U k).frontier.convex
    (context D A U k).frontier.map (context D A U k).frontier.evaluate
    ((context D A U k).historyParent (candidatePrefix D A U k v))
    ((context D A U k).historyPoint (candidatePrefix D A U k v))
    D.weak_compact (context D A U k).terminal (context D A U k).ultrafilter
    D.z (context D A U k).depth (candidatePrefixParameter D A U k v)
  change (candidatePrefixPrediction D A U k v : X) ∈
    (context D A U k).detectorSet (candidatePrefix D A U k v) at h
  rwa [candidatePrefixPrediction_eq] at h

/-- The resulting point is an actual weak limit of the final ideal cutoffs. -/
theorem candidatePredictionLimit_tendsto (k : ℕ)
    (v : (tower D A U).toOrderedTree.Node (k + 1)) :
    Tendsto (fun j => toWeakSpace ℝ X
      ((tower D A U).toEvaluation.evaluate (k + 1)
        ((tower D A U).toEvaluation.idealCutoff (k + 1) A.x
          (terminalSequence D.closed D.convex D.T D.nonexpansive A.x j) v) : X))
      (U : Filter ℕ)
      (𝓝 (toWeakSpace ℝ X (candidatePredictionLimit D A U k v : X))) :=
  (candidatePointLedger D A U k).tendsto_predictionLimit_idealCutoff
    (tower D A U).toEvaluation D.weak_compact
    (terminalSequence D.closed D.convex D.T D.nonexpansive A.x) U A.x
    (candidatePointLedger_retainedPoint D A U k) v

end ReflexiveFixedPoints.AnchoredCandidateContext

end

end OAI

end

end _Consolidated_009

-- Source: OAI.Analysis.Nonexpansive.TreeProducer
section _Consolidated_010

/-!
# The actual adaptive ordered tree

The anchor is produced by the resolvent-tail construction. A fixed ultrafilter
refines the ordinary tail filter. Concrete finite candidate selections then
construct each level, keeping every discarded candidate in its history. The
finite-frontier recursion produces the final tree and all its detector,
weight, return, path, and ideal-prediction conclusions.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Filter

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

/-- Assemble the proved conclusions of the actual finite-stage recursion. -/
def switchingTreeDataOfAnchor
    (D : NormalizedMinimalData (X := X))
    (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
    (U : Ultrafilter ℕ) (hU : (U : Filter ℕ) ≤ atTop) : SwitchingTreeData D where
  tree := (AnchoredCandidateContext.tower D A U).toOrderedTree
  weights := (AnchoredCandidateContext.tower D A U).toWeightedTree
  evaluation := (AnchoredCandidateContext.tower D A U).toEvaluation
  anchor := A.x
  label := AnchoredCandidateContext.candidateLabel D A U
  label_injective := AnchoredCandidateContext.candidateLabel_injective D A U
  generated := AnchoredCandidateContext.tower_generated D A U
  root_map := (AnchoredCandidateContext.tower D A U).toEvaluation_map_zero _
  functional := AnchoredCandidateContext.candidateFunctional D A U
  functional_norm := AnchoredCandidateContext.candidateFunctional_norm D A U
  child_average := AnchoredCandidateContext.tower_child_average D A U
  path_displacement := AnchoredCandidateContext.candidate_path_displacement D A U
  ultrafilter := U
  ultrafilter_le_atTop := hU
  predictionLimit := AnchoredCandidateContext.candidatePredictionLimit D A U
  prediction_tendsto := AnchoredCandidateContext.candidatePredictionLimit_tendsto D A U
  prediction_detector := fun k v =>
    AnchoredCandidateContext.candidateFunctional_detector D A U k v
      (AnchoredCandidateContext.candidatePredictionLimit D A U k v : X)
      (AnchoredCandidateContext.candidatePredictionLimit_mem_detectorSet D A U k v)
  dense_detector := AnchoredCandidateContext.candidateFunctional_dense_detector D A U

/-- The tree, its anchor and all central construction laws are produced
from the actual normalized minimal invariant set. -/
theorem exists_switchingTreeData (D : NormalizedMinimalData (X := X)) :
    Nonempty (SwitchingTreeData D) := by
  let A := resolventAnchorPoint D.nonempty D.closed D.convex D.T
    D.nonexpansive D.weak_compact
  let U := Ultrafilter.of (Filter.atTop : Filter ℕ)
  exact ⟨switchingTreeDataOfAnchor D A U (Ultrafilter.of_le (Filter.atTop : Filter ℕ))⟩

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_010

-- Source: OAI.Analysis.Nonexpansive.TreeTerminal
section _Consolidated_011

/-!
# Total displacement of the actual finite tree at the terminal sequence

The displacement through depth N is `terminalDefect (N+1)`.
The transmitted-subtree estimate only needs the internal part through depth
N-1.  Both are finite sums of actual generated-map displacements.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Filter
open scoped Topology BigOperators

namespace ReflexiveFixedPoints
namespace TreeEvaluation

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

theorem terminalDefect_nonneg {X : Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    {T : OrderedTree} {W : WeightedTree T} {K : Set X}
    (E : TreeEvaluation W K) (N : ℕ) (b : K) : 0 ≤ E.terminalDefect N b :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => norm_nonneg _

/-- Including the terminal level can only increase total displacement. -/
theorem terminalDefect_le_succ {X : Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    {T : OrderedTree} {W : WeightedTree T} {K : Set X}
    (E : TreeEvaluation W K) (N : ℕ) (b : K) :
    E.terminalDefect N b ≤ E.terminalDefect (N + 1) b := by
  rw [terminalDefect, terminalDefect, Finset.sum_range_succ]
  exact le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => norm_nonneg _)

/-- The total displacement of every fixed finite actual tree tends to zero on
its one common resolvent terminal sequence. -/
theorem terminalDefect_terminalSequence_tendsto
    (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (F : K → K) (hF : LipschitzWith 1 F)
    (hdiam : ∀ a b : K, ‖(a : X) - b‖ ≤ 1)
    (hgenerated : ∀ k v, Generated hKclosed hKconvex F hF (E.map k v))
    (x : K) (N : ℕ) :
    Tendsto (fun j => E.terminalDefect N (terminalSequence hKclosed hKconvex F hF x j))
      atTop (𝓝 0) := by
  have hlim := tendsto_finsetSum (Finset.range N) fun k _ =>
    terminalSequence_finite_displacement_tendsto hKclosed hKconvex F hF hdiam
      (E.map k) (hgenerated k) x
  simpa only [terminalDefect, Finset.sum_const_zero] using hlim

end TreeEvaluation
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_011

-- Source: OAI.Analysis.Nonexpansive.TreeFiniteWitness
section _Consolidated_012

/-!
# Finite witnesses from the actual constructed tree

The construction discharges the terminal, subtree, path, detector, and weighted
budget hypotheses of the finite switching argument using the actual tree data.
It keeps the chosen vector in the entire original-norm difference ball.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Filter
open scoped Topology BigOperators Pointwise

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable {D : NormalizedMinimalData (X := X)}

namespace SwitchingTreeData

variable (A : SwitchingTreeData D)

/-- Forget the finite level bound without changing a node or its candidate label. -/
def truncationEmbedding (N : ℕ) (v : A.tree.TruncationNode N) : A.tree.NonrootNode :=
  ⟨v.1.val, v.2⟩

theorem truncationEmbedding_injective (N : ℕ) :
    Function.Injective (A.truncationEmbedding N) := by
  rintro ⟨⟨i, hi⟩, v⟩ ⟨⟨j, hj⟩, w⟩ h
  change (⟨i, v⟩ : A.tree.NonrootNode) = ⟨j, w⟩ at h
  obtain ⟨hij, hvw⟩ := Sigma.mk.inj_iff.mp h
  subst j
  have hvw' : v = w := eq_of_heq hvw
  subst w
  rfl

/-- Every finite truncation uses its original retained candidate budgets. -/
theorem finite_budget_le (N : ℕ) :
    (∑ v : A.tree.TruncationNode N, A.budget (v.1.val + 1) v.2) ≤
      (1 : ℝ) / 128 := by
  have h := OrderedTree.sum_retainedBudget_comp_le A.label A.label_injective
    (A.truncationEmbedding N) (A.truncationEmbedding_injective N)
  exact h.trans (by norm_num)

/-- One actual terminal resolvent satisfies every finite prediction detector
and the full displacement sum through the terminal level. -/
theorem exists_finite_terminal (N : ℕ) :
    ∃ j,
      (∀ v : A.tree.TruncationNode N,
        1 - 2 * A.budget (v.1.val + 1) v.2 ≤
          A.functionalAt (v.1.val + 1) v.2
            ((A.nodeLabel (v.1.val + 1) v.2 : X) -
              A.evaluation.evaluate (v.1.val + 1)
                (A.evaluation.idealCutoff (v.1.val + 1) A.anchor (A.terminal j) v.2))) ∧
      A.evaluation.terminalDefect (N + 1) (A.terminal j) ≤
        A.tree.cumulativeMinimum (OrderedTree.retainedBudget A.label) N := by
  let e : A.tree.TruncationNode N → ℝ :=
    fun v => A.budget (v.1.val + 1) v.2
  let a : A.tree.TruncationNode N → ℝ := fun v =>
    A.functional v.1.val v.2
      ((A.nodeLabel (v.1.val + 1) v.2 : X) - A.predictionLimit v.1.val v.2)
  let g : A.tree.TruncationNode N → ℕ → ℝ := fun v j =>
    A.functional v.1.val v.2
      ((A.nodeLabel (v.1.val + 1) v.2 : X) -
        A.evaluation.evaluate (v.1.val + 1)
          (A.evaluation.idealCutoff (v.1.val + 1) A.anchor (A.terminal j) v.2))
  have he : ∀ v, 0 < e v := fun v => A.budget_pos _ _
  have ha : ∀ v, 1 - e v ≤ a v := fun v => A.prediction_detector _ _
  have hg : ∀ v, Tendsto (g v) (A.ultrafilter : Filter ℕ) (𝓝 (a v)) := by
    intro v
    exact detector_tendsto_of_weak_tendsto (A.functional v.1.val v.2)
      (A.nodeLabel (v.1.val + 1) v.2) (A.predictionLimit v.1.val v.2)
      (fun j => A.evaluation.evaluate (v.1.val + 1)
        (A.evaluation.idealCutoff (v.1.val + 1) A.anchor (A.terminal j) v.2))
      (A.prediction_tendsto _ _)
  have hD : Tendsto (fun j => A.evaluation.terminalDefect (N + 1) (A.terminal j))
      atTop (𝓝 0) :=
    A.evaluation.terminalDefect_terminalSequence_tendsto D.closed D.convex D.T
      D.nonexpansive D.norm_sub_le_one A.generated A.anchor (N + 1)
  have hM : 0 < A.tree.cumulativeMinimum (OrderedTree.retainedBudget A.label) N :=
    A.tree.cumulativeMinimum_pos (OrderedTree.retainedBudget A.label)
      (OrderedTree.retainedBudget_pos A.label) N
  exact common_terminal_of_tendsto_mono A.ultrafilter_le_atTop e a g
    (fun j => A.evaluation.terminalDefect (N + 1) (A.terminal j))
    (A.tree.cumulativeMinimum (OrderedTree.retainedBudget A.label) N)
    he ha hg hD hM

/-- All of the actual finite tree's block detector inequalities hold at the
same selected terminal point. -/
theorem finite_block_detection (N j : ℕ)
    (hdet : ∀ v : A.tree.TruncationNode N,
      1 - 2 * A.budget (v.1.val + 1) v.2 ≤
        A.functionalAt (v.1.val + 1) v.2
          ((A.nodeLabel (v.1.val + 1) v.2 : X) -
            A.evaluation.evaluate (v.1.val + 1)
              (A.evaluation.idealCutoff (v.1.val + 1) A.anchor (A.terminal j) v.2)))
    (hD : A.evaluation.terminalDefect (N + 1) (A.terminal j) ≤
      A.tree.cumulativeMinimum (OrderedTree.retainedBudget A.label) N)
    (v : A.tree.TruncationNode N) :
    A.weights.pathWeight (v.1.val + 1) v.2 - 5 * A.budget (v.1.val + 1) v.2 ≤
      A.functionalAt (v.1.val + 1) v.2
        ((A.evaluation.beforeBlock v.levelBound (A.nodeLabel N) (A.terminal j) v.2 : X) -
          A.evaluation.afterBlock v.levelBound (A.nodeLabel N) (A.terminal j) v.2) := by
  have htail : (∑ d ∈ Finset.Ico (v.1.val + 1) N,
      A.tree.tolerance (OrderedTree.retainedBudget A.label) d) ≤
        A.budget (v.1.val + 1) v.2 :=
    A.tree.tolerance_tail_le_budget (OrderedTree.retainedBudget A.label)
      (OrderedTree.retainedBudget_pos A.label) (Nat.le_refl _) v.levelBound v.2
  have hterminal : A.evaluation.terminalDefect N (A.terminal j) ≤
      A.budget (v.1.val + 1) v.2 :=
    (A.evaluation.terminalDefect_le_succ N (A.terminal j)).trans
      (hD.trans (A.tree.cumulativeMinimum_le_budget
        (OrderedTree.retainedBudget A.label) v.levelBound v.2))
  exact A.evaluation.actual_block_detection D.norm_sub_le_one A.anchor (A.terminal j)
    (A.tree.tolerance (OrderedTree.retainedBudget A.label)) v.levelBound v.2
    (fun d _ p => A.child_average d p) (A.functionalAt (v.1.val + 1) v.2)
    (A.functionalAt_norm _ _) htail (A.path_displacement _ _) hterminal (hdet v)

/-- The actual normalized differences lie in the original difference span. -/
theorem difference_mem_span (_A : SwitchingTreeData D) (a b : D.K) :
    (a : X) - b ∈ differenceSpan D.K := by
  apply (Submodule.span ℝ (D.K - D.K)).le_topologicalClosure
  exact Submodule.subset_span (Set.sub_mem_sub a.property b.property)

/-- The constructed infinite tree has a whole-ball witness at every finite
depth.  Every central switching estimate has been discharged above. -/
theorem finite_witness (N : ℕ) :
    ∃ v : A.tree.Node N, ∃ d ∈ differenceBall D.K,
      A.tree.DetectsPrefix (fun k v x => A.functionalAt k v x) v d := by
  obtain ⟨j, hdet, hD⟩ := A.exists_finite_terminal N
  obtain ⟨s, hsY, hsNorm, hsDetect⟩ :=
    A.evaluation.finite_witness_of_block_detection N (A.nodeLabel N) (A.terminal j)
      (differenceSpan D.K) (A.difference_mem_span) D.norm_sub_le_one
      A.functionalAt A.functionalAt_norm
      (fun v => A.budget (v.1.val + 1) v.2) (A.finite_budget_le N)
      (A.finite_block_detection N j hdet hD)
  refine ⟨s, A.evaluation.switchVector N (A.nodeLabel N) (A.terminal j) s,
    ⟨hsY, hsNorm⟩, ?_⟩
  exact hsDetect

end SwitchingTreeData
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_012

-- Source: OAI.Analysis.Nonexpansive.NormalizedContradiction
section _Consolidated_013

/-!
# The actual tree and switching contradiction for normalized minimal data

The adaptive producer constructs the tree without an added geometric premise.
Its actual finite switching witnesses lie in the whole difference ball, and
the branch argument contradicts the produced dense-point detectors there.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

namespace SwitchingTreeData

/-- The concrete constructed tree cannot coexist with normalized minimal data. -/
theorem contradiction {D : NormalizedMinimalData (X := X)} (A : SwitchingTreeData D) :
    False := by
  apply tree_finite_witnesses_contradiction D A.tree A.functionalAt A.nodeLabel A.budget
  · intro k hk v
    exact A.functionalAt_norm k v
  · intro k hk v i hi
    cases k with
    | zero => omega
    | succ k => exact A.dense_detector k v i hi
  · exact A.summable_budget
  · intro n hn
    exact A.finite_witness n

end SwitchingTreeData

/-- No normalized minimal invariant counterexample exists. This calls the
actual adaptive-tree producer and the fully discharged finite switching proof. -/
theorem normalizedMinimalData_false (D : NormalizedMinimalData (X := X)) : False := by
  obtain ⟨A⟩ := exists_switchingTreeData D
  exact A.contradiction

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_013

-- Source: OAI.Analysis.Nonexpansive.Main
section _Consolidated_014

/-!
# Fixed points in the original norm

The counterexample reduction constructs the actual normalized minimal data.
The adaptive tree, finite switching witnesses and whole-ball branch argument
then contradict those data.  The public statements use the given norm on the
original real Banach space, including the zero and nonseparable cases.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

/-- A real reflexive Banach space has the nonexpansive fixed point property
in its given norm. Reflexivity is canonical continuous-bidual surjectivity. -/
theorem hasNonexpansiveFixedPointProperty_of_canonicallyReflexive
    (hX : CanonicallyReflexive X) : HasNonexpansiveFixedPointProperty X := by
  intro C hne hclosed hbounded hconvex F hF
  by_contra hnone
  have hno : ∀ x : C, F x ≠ x := by
    intro x hx
    exact hnone ⟨x, hx⟩
  obtain ⟨D⟩ := exists_normalizedMinimalData_of_counterexample
    hX hne hclosed hbounded hconvex F
    ((nonexpansiveOn_iff_lipschitzWith_one C F).mp hF) hno
  exact normalizedMinimalData_false D

/-- Every nonexpansive selfmap of a nonempty closed bounded convex set has
an actual fixed point, with nonexpansiveness stated in the original norm. -/
theorem exists_fixedPoint_of_canonicallyReflexive
    (hX : CanonicallyReflexive X) (C : Set X)
    (hne : C.Nonempty) (hclosed : IsClosed C)
    (hbounded : Bornology.IsBounded C) (hconvex : Convex ℝ C)
    (F : C → C)
    (hF : ∀ a b : C, ‖(F a : X) - (F b : X)‖ ≤ ‖(a : X) - (b : X)‖) :
    ∃ a : C, F a = a :=
  hasNonexpansiveFixedPointProperty_of_canonicallyReflexive hX
    C hne hclosed hbounded hconvex F hF

/-- The equivalent metric formulation has Lipschitz constant one. -/
theorem exists_fixedPoint_of_lipschitzWith_one
    (hX : CanonicallyReflexive X) (C : Set X)
    (hne : C.Nonempty) (hclosed : IsClosed C)
    (hbounded : Bornology.IsBounded C) (hconvex : Convex ℝ C)
    (F : C → C) (hF : LipschitzWith 1 F) :
    ∃ a : C, F a = a :=
  exists_fixedPoint_of_canonicallyReflexive hX C hne hclosed hbounded hconvex
    F ((nonexpansiveOn_iff_lipschitzWith_one C F).mpr hF)

/-- The ambient-map formulation asserts membership and the literal equation
for the original map. -/
theorem exists_ambient_fixedPoint_of_canonicallyReflexive
    (hX : CanonicallyReflexive X) (C : Set X)
    (hne : C.Nonempty) (hclosed : IsClosed C)
    (hbounded : Bornology.IsBounded C) (hconvex : Convex ℝ C)
    (F : X → X) (hmap : Set.MapsTo F C C)
    (hF : ∀ a ∈ C, ∀ b ∈ C, ‖F a - F b‖ ≤ ‖a - b‖) :
    ∃ a ∈ C, F a = a :=
  ambient_fixedPoint_of_property
    (hasNonexpansiveFixedPointProperty_of_canonicallyReflexive hX)
    C hne hclosed hbounded hconvex F hmap hF

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_014
