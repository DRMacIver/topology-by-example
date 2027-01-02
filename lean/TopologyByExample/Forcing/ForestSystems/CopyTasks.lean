/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.CommonPoints
public import TopologyByExample.Forcing.ForestSystems.Good
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Copies for the tasks of the system forcing

An object passing through the height of a submodel has an approximating copy in that submodel.
Taking more copies than there are points in the outside finite set gives a copy whose finite set
is incomparable with the outside set.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S T R b : ZFSet.{u}}

/-- The submodels containing the copy parameters have approximating copies of objects passing
through their height, with the incomparability required by the master condition theorem. -/
theorem IsCopyData.exists_hasCopies (hD : IsCopyData V S T R) (hb : b ∈ aleph1In V) :
    ∃ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ V) ∧ ∀ θ K, Model V θ K → (∀ x ∈ l, x ∈ K) →
      ∀ o t, Tr (rights V S b) o (Model.height V K) t →
        HasCopies V T R (objects V S b) K
          (fun o' ↦ Tr (lefts V S b) o' (Model.height V K) t) o := by
  obtain ⟨l, hl, copies⟩ := hD.exists_copies hb
  refine ⟨l, hl, fun θ K hK hlK o t ht X hX hXs ρ hρ hρK ↦ ?_⟩
  have finite {a r : ZFSet.{u}} (hr : ZFSet.pair a r ∈ X) : r ∈ V ∧ r ⊆ T ∧ IsFiniteIn V r :=
    (mem_finSubsetsIn hD.tree.mem).mp (ZFSet.pair_mem_prod.mp (hXs hr)).2
  have hXp : X ⊆ ZFSet.prod (objects V S b) (powersetIn V T) := by
    intro z hz
    obtain ⟨a, ha, r, _, rfl⟩ := ZFSet.mem_prod.mp (hXs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn hD.tree.mem).mpr
      ⟨(finite hz).1, (finite hz).2.1⟩⟩
  obtain ⟨n, hn⟩ := (finite hρ).2.2.finite.exists_encard_eq_coe
  obtain ⟨objects', sets', hcopies, _, hincomparable⟩ :=
    copies θ K hK hlK X hX hXp (fun _ _ h ↦ (finite h).2.2.finite) o ρ hρ hρK t ht (n + 1)
  have hcard : {x | x ∈ ρ}.encard < ((n + 1 : ℕ) : ℕ∞) := by
    rw [hn]
    exact_mod_cast Nat.lt_succ_self n
  obtain ⟨j, hj⟩ := hincomparable hcard
  exact ⟨objects' j, sets' j, (hcopies j).1, (hcopies j).2.1, (hcopies j).2.2, hj⟩

assert_standard_axioms IsCopyData.exists_hasCopies

end TopologyByExample.Forcing.CompactLSpaces
