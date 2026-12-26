/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Interpolate
public import TopologyByExample.OpenProblems.Resolved.TightModel.ListPreserve

/-!
# Infinite sets of indices inside the ground model

We record unboundedness as the elementary test for infinitude
and use finite differences for diagonal thinning.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead

namespace Indices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y L U W T R I f g a b x y z k m n p q r s t α β δ θ K : ZFSet.{u}}

/-- A set of natural numbers usable for taking a subsequence. -/
def Long (A : ZFSet.{u}) : Prop :=
  A ⊆ ZFSet.omega ∧ ∀ n ∈ ZFSet.omega, ∃ m ∈ A, n ∈ m

/-- The collection of such sets in a model. -/
def pool (V : Set ZFSet.{u}) [TransitiveModel V] := ZFSet.sep Long (powersetIn V ZFSet.omega)

/-- The membership criterion for the pool. -/
theorem mem_pool : A ∈ pool V ↔ A ∈ V ∧ Long A := by
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  rw [pool, ZFSet.mem_sep, mem_powersetIn ho]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.1⟩, h.2⟩⟩

/-- The pool belongs to the ground model. -/
theorem pool_mem : pool V ∈ V :=
  sep_mem_of_definable (by unfold Long; zfdef) (powersetIn_mem omega_mem)

/-- The whole sequence is an allowed initial choice. -/
theorem omega_long : Long ZFSet.omega.{u} :=
  ⟨fun _ h ↦ h, fun n hn ↦ ⟨insert n n, isLimitOrdinal_omega.2.2 _ hn,
    ZFSet.mem_insert_iff.mpr (.inl rfl)⟩⟩

/-- A finite set of natural numbers has a natural bound. -/
theorem finite_bound {S : Set ZFSet.{u}} (hs : S.Finite) (h : ∀ x ∈ S, x ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, ∀ x ∈ S, x ∈ m := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, zfNat_mem_omega 0, fun _ h ↦ (Set.notMem_empty _ h).elim⟩
  | @insert y S _ _ ih =>
    have hy := h y (Set.mem_insert _ _)
    obtain ⟨m, hm, hb⟩ := ih (fun x hx ↦ h x (Set.mem_insert_of_mem _ hx))
    rcases (isOrdinal_omega.mem hy).mem_trichotomous (isOrdinal_omega.mem hm) with h | h | h
    · exact ⟨m, hm, Set.forall_mem_insert.mpr ⟨h, hb⟩⟩
    · subst y
      exact ⟨_, isLimitOrdinal_omega.2.2 _ hm, Set.forall_mem_insert.mpr
        ⟨ZFSet.mem_insert_iff.mpr (.inl rfl), fun x hx ↦ ZFSet.mem_insert_of_mem _ (hb x hx)⟩⟩
    exact ⟨_, isLimitOrdinal_omega.2.2 _ hy, Set.forall_mem_insert.mpr
      ⟨ZFSet.mem_insert_iff.mpr (.inl rfl), fun x hx ↦ ZFSet.mem_insert_of_mem _
        ((isOrdinal_omega.mem hy).isTransitive _ h (hb x hx))⟩⟩

/-- A mod-finite refinement is literally a refinement above a threshold. -/
theorem beyond (ha : Long A) (h : AlmostSub A B) :
    ∃ n ∈ ZFSet.omega, ∀ m ∈ A, n ∈ m → m ∈ B := by
  obtain ⟨n, hn, hb⟩ := finite_bound h (fun _ hx ↦ ha.1 hx.1)
  exact ⟨n, hn, fun x hx hnx ↦ by
    by_contra he
    exact ZFSet.mem_irrefl _ ((isOrdinal_omega.mem hn).isTransitive _ (hb x ⟨hx, he⟩) hnx)⟩

/-- Passing to an actual subset retains almost inclusion. -/
theorem almost_mono (h : A ⊆ B) (h' : AlmostSub B X) : AlmostSub A X :=
  h'.subset fun _ hi ↦ ⟨h hi.1, hi.2⟩

end Indices

end TopologyByExample.Forcing.LevelSelection
