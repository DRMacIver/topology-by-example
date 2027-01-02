/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Series
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxColor
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SupplyCuts

/-!
# The full iteration and the individual row iterations

The two kinds of iterations share all their colouring parameters. Their
alphabets and their sets of labels may differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}


open Supported

variable {M : CTM.{u}} {I L k β : ZFSet.{u}}

/-- All the conditions used in the ground parameters. -/
abbrev master (D : Memory V) := (fullFrame D).conds (fullFrame D).L

theorem master_mem (D : Memory V) : master D ∈ V :=
  (fullFrame D).conds_mem (fullFrame D).L_mem

/-- An iteration with the common colouring rule. -/
abbrev System (D : Memory M.carrier) (hi : I ∈ M.carrier) (hl : L ∈ M.carrier) :=
  Rounds.Series hi hl Formula.θ (Formula.ξ D (master D))

/-- The iteration using all indices and all labels. -/
abbrev MainSystem (D : Memory M.carrier) := System D D.memI D.memL

variable {D : Memory M.carrier}

/-- The iteration at a single row. -/
abbrev SmallSystem (hk : k ∈ D.I) := System D (own_mem hk) (D.active_mem hk)

theorem exists_system (D : Memory M.carrier) (hi : I ∈ M.carrier) (hl : L ∈ M.carrier) :
    Nonempty (System D hi hl) :=
  Rounds.exists_series Formula.hθ (Formula.hξ D (master_mem D))
    fun β _ _ P _ _ ↦ Formula.hcol D (master_mem D) β P

theorem main_sub (J : MainSystem D) (hβ : β ∈ aleph1In M.carrier) :
    (J.cut hβ).P ⊆ master D :=
  (fullFrame D).conds_mono (trans aleph1In_mem hβ) (fullFrame D).L_mem
    (isOrdinal_aleph1In.isTransitive _ hβ)

theorem small_sub (J : MainSystem D) {hk : k ∈ D.I} (K : SmallSystem hk)
    (hβ : β ∈ aleph1In M.carrier) : (K.cut hβ).P ⊆ (J.cut hβ).P :=
  fun _ h ↦ ((mem_cutFrame_conds hk (ZFSet.mem_insert_of_mem _ hβ)).1 h).1

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
