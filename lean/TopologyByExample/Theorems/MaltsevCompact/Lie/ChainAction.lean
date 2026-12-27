/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.ChainReduction
public import TopologyByExample.Theorems.MaltsevCompact.Lie.ChainHom
public import TopologyByExample.Theorems.MaltsevCompact.Lie.MatrixAction

/-!
# The Lie action of a unit chain in a closed matrix group

A family with the chain matrix yields the required operators. The
linear assignment lands in the complexification by the spanning test,
since raising operators lie there and the complexification is stable
under brackets and adjoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

namespace Family

variable {m : ℕ} (F : Family T (Fin m)) (hc : F.Chain)

/-- The type-A operators of the given family, extended by zero outside
the indexing interval. -/
def operators (hc : F.Chain) : AChain m ι where
  e i := if h : i < m then (F.p ⟨i, h⟩).e else 0
  h i := if h : i < m then (F.h ⟨i, h⟩).val else 0
  sl i hi := by
    simp only [dite_eq_left hi]
    exact (F.p ⟨i, hi⟩).sl
  lower i hi j hj h := by
    simp only [dite_eq_left hi, dite_eq_left hj]
    exact F.lower ⟨j, hj⟩ ⟨i, hi⟩ (fun e ↦ h (congrArg Fin.val e.symm))
  weight i hi j hj := by
    simp only [dite_eq_left hi, dite_eq_left hj]
    rw [(F.p ⟨j, hj⟩).weight.bracket,← F.entry, hc, wt_single]
    have he : Diagram.chain j i = Diagram.chain i j := by
      unfold Diagram.chain
      split_ifs <;> first | omega | rfl
    rw [he]

theorem op_e (i : Fin m) : (F.operators hc).e i.val = (F.p i).e := by
  simp [operators, i.isLt]

theorem op_h (i : Fin m) : (F.operators hc).h i.val = (F.h i).val := by
  simp [operators, i.isLt]

theorem up_mem {j k : ℕ} (hj : j < k) (hk : k ≤ m) :
    (F.operators hc).up j k ∈ S.cx := by
  have he {i : ℕ} (hi : i < m) : (F.operators hc).e i ∈ S.cx := by
    rw [F.op_e hc ⟨i, hi⟩]
    exact (F.p _).weight.mem
  induction k with
  | zero => omega
  | succ k ih =>
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h
    · rw [AChain.up_short]
      exact he hk
    rw [AChain.up_succ _ h]
    exact S.cx_bracket (ih h (by omega)) (he hk)

theorem assign_mem (X : Mat (Fin (m + 1))) : (F.operators hc).assign X ∈ S.cx := by
  let R := F.operators hc
  apply Standard.span (S.cx.comap R.assign) _ _ _ _ X
  · rw [Submodule.mem_comap, R.assign_one]
    exact S.cx.zero_mem
  · intro i hi
    rw [Submodule.mem_comap, R.assign_h hi]
    change (F.operators hc).h i ∈ S.cx
    rw [F.op_h hc ⟨i, hi⟩]
    exact T.mem _
  · intro j k hj hk
    rw [Submodule.mem_comap, R.assign_up hj hk]
    exact F.up_mem hc hj hk
  · intro j k hj hk
    rw [Submodule.mem_comap, R.assign_adj, R.assign_up hj hk]
    exact S.cx_adjoint (F.up_mem hc hj hk)

/-- The corresponding matrix Lie action. -/
def action (hc : F.Chain) : Action S m where
  ρ := (F.operators hc).assign
  adj := (F.operators hc).assign_adj
  comm := (F.operators hc).assign_lie
  mem := F.assign_mem hc
  integral i hi := by
    change rotation ((F.operators hc).assign ((Standard.chain m).h i)) = 1
    rw [AChain.assign_h _ hi, F.op_h hc ⟨i, hi⟩]
    exact (F.p _).rotation_eq

theorem action_coroot (i : Fin m) :
    (F.action hc).ρ (Standard.coroot m i.val) = (F.h i).val :=
  ((F.operators hc).assign_h i.isLt).trans (F.op_h hc i)

end Family

end Cartan

end TopologyByExample.MaltsevCompact.Lie
