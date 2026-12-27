/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recursion
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Order
public import TopologyByExample.Forcing.Capture.Mixed.Targets.Check

/-!
# The family of surviving trees

Take all the ground-model binary Souslin trees forced to remain
Souslin by the pattern order. This is an internal set given by a
single uniform formula, with no definability assumptions on the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel TreePoset CaptureFormula CaptureIteration
open CaptureCanonical (definable)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n o p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The canonical target set of a pattern order. -/
def targets (P : ForcingPoset V) :=
  ZFSet.sep (Survives V P.P P.le P.one) (trees V)

/-- The target set belongs to the model. -/
theorem targets_mem (P : ForcingPoset V) : targets P ∈ V := by
  have hd := definable (V := V) uniform_survives
  exact sep_mem_of_definable
    ((((hd.spec P.P_mem).spec P.le_mem).spec P.one_mem).of_iff fun _ _ ↦ Iff.rfl) trees_mem

/-- The formula for the collection of all targets. -/
def Target (V : Set ZFSet.{u}) [TransitiveModel V] (A B L o : ZFSet.{u}) :=
  ∀ T ∈ V, T ∈ A ↔ IsBinarySouslinTreeIn V T ∧ Survives V B L o T

/-- The target formula is uniform. -/
theorem uniform_target : Uniform.{u} fun V _ ρ ↦ Target V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Target
  refine all ((CaptureFormula.mem (.var 0) (.var 1)).iff
    (uniform_tree.and (uniform_survives.reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | _ => 0))))

/-- The formula characterizes the target set in its model. -/
theorem target_iff (ha : A ∈ V) : Target V A P.P P.le P.one ↔ A = targets P := by
  rw [internal_ext ha (targets_mem P)]
  exact forall_congr' fun _ ↦ forall_congr' fun ht ↦ iff_congr Iff.rfl (by
    rw [targets, ZFSet.mem_sep, mem_trees, and_iff_right ht])

/-- The canonical simultaneous marking order at the given pattern order. -/
def marking (P : ForcingPoset V) : ForcingPoset V := poset P (targets_mem P)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Exact characterization of the designated trees by survival in all pattern extensions. -/
theorem mem_targets : T ∈ targets P ↔ T ∈ trees M.carrier ∧
    ∀ G, ∀ hg : IsGeneric P G, T ∈ trees (M.extend _ hg).carrier := by
  rw [targets, ZFSet.mem_sep]
  refine and_congr_right fun ht ↦ ?_
  have hv := (mem_trees.mp ht).1
  have hn : Name P (check P.one T) :=
    ⟨check_mem P.one_mem hv, isName_check P.one_mem_P _⟩
  rw [Survives, souslinTest.forced_iff hn hn hn hn P.one_mem_P]
  refine forall₂_congr fun G hg ↦ ?_
  have ht' : T ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem hv
  rw [mem_trees, and_iff_right ht', val_check hg.one_mem, imp_iff_right hg.one_mem]
  exact Iff.rfl

/-- The canonical target family satisfies the hypotheses for simultaneous marking. -/
theorem sound (hc : HasCCC M.carrier P) : Sound P (targets P) :=
  ⟨targets_mem P, ZFSet.sep_subset, hc, fun _ hg _ h ↦ (mem_targets.mp h).2 _ hg⟩

end TopologyByExample.Forcing.CaptureMarks
