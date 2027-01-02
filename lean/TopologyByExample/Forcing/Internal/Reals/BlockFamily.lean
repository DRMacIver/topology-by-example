/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.BlockReal
public import TopologyByExample.Forcing.Internal.Reals.DominatingIndex
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A family of binary reals from a dominating family no larger than reaping

Index a pointwise dominating family by the least possible ordinal. At stage ξ
choose a real changing slowly for function ξ, with long blocks for all functions
through ξ. Each initial segment of these reals is Menger since its size is below
the dominating number. This supplies the exceptions in the long blocks argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel

/-- A family to which we can adjoin the eventually constant sequences in two different
ways to obtain Menger factors with non-Menger product. -/
structure BlockFamily (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : Prop where
  /-- The whole family is in the model. -/
  mem : A ∈ M
  /-- Its members are binary reals. -/
  binary : A ⊆ cantorRealsIn M
  /-- Each member takes both values arbitrarily late. -/
  both : ∀ x ∈ A, ∀ b ∈ zfNat 2, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ⊆ n ∧ apply x n = b
  /-- For each bound, outside a Menger set of exceptions all reals have long blocks. -/
  long : ∀ f ∈ omegaFunsIn M, ∃ E ∈ M, E ⊆ A ∧ Menger M E ∧
    ∀ x ∈ A, x ∉ E → LongBlocks x f
  /-- For each bound at least one of the reals changes slowly enough. -/
  slow : ∀ f ∈ omegaFunsIn M, ∃ x ∈ A, Slow x f

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ ξ : ZFSet.{u}}

private theorem at_stage (K : DominatingIndex M κ) (h : DominatingLeReaping M)
    (T : Map M κ (omegaFunsIn M)) (hξ : ξ ∈ κ) :
    ∃ x ∈ cantorRealsIn M, Slow x (apply T.graph ξ) ∧
      ∀ η ∈ insert ξ ξ, LongBlocks x (apply T.graph η) := by
  have hξM := trans K.mem hξ
  have hI := insert_mem hξM hξM
  have hsub : insert ξ ξ ⊆ κ := by
    intro η hη
    rcases ZFSet.mem_insert_iff.mp hη with rfl | h'
    · exact hξ
    · exact K.ord.isTransitive _ hξ h'
  obtain ⟨hd, hr⟩ := K.smaller h hξ
  obtain ⟨x, hx, hs, hl⟩ := exists_slow_for_family hd hr hI (restrict_mem T.mem hI)
    (isFunc_restrict_of_subset T.func hsub) (T.maps hξ)
  refine ⟨x, hx, hs, fun η hη ↦ ?_⟩
  rw [← apply_restrict (isFunction_of_isFunc T.func)
    ((dom_eq_of_isFunc T.func).symm ▸ hsub hη) hη]
  exact hl η hη

/-- Under `𝔡 ≤ 𝔯` a sequence of length `𝔡` gives a family satisfying both the
long blocks and the slow change conditions. -/
theorem exists_blockFamily (h : DominatingLeReaping M) : ∃ A, BlockFamily M A := by
  obtain ⟨κ, K⟩ := exists_dominatingIndex M
  obtain ⟨T, hT⟩ := K.exists_sequence
  obtain ⟨A, hA⟩ := Map.select K.mem cantorRealsIn_mem
    (P := fun ξ x ↦ Slow x (apply T.graph ξ) ∧ ∀ η ∈ insert ξ ξ, LongBlocks x (apply T.graph η))
    (fun _ hξ ↦ at_stage K h T hξ)
  refine ⟨_, A.ran_mem, A.ran_subset, fun x hx b hb m hm ↦ ?_,
    fun f hf ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨ξ, hξ, rfl⟩ := A.mem_ran.mp hx
    obtain ⟨n, hn, hmn, hxb, -⟩ := (hA ξ hξ).2 ξ (ZFSet.mem_insert _ _) b hb m hm
    exact ⟨n, hn, hmn, hxb⟩
  · obtain ⟨η, hη, hle⟩ := hT f hf
    have hηM := trans K.mem hη
    have hR := restrict_mem A.mem hηM
    have hRf := isFunc_restrict_of_subset A.func (K.ord.isTransitive _ hη)
    have hm := Menger.of_not_dominating (fun hd ↦ K.minimal η hη
      (hd.mono (ran_mem hR) hηM (hasInjectionIn_ran_of_func hηM hR hRf))) (ran_mem hR)
    refine ⟨_, ran_mem hR, ?_, hm, fun x hx hn ↦ ?_⟩
    · intro x hx
      obtain ⟨ξ, hξx⟩ := mem_ran.mp hx
      exact mem_ran.mpr ⟨ξ, (pair_mem_restrict.mp hξx).1⟩
    obtain ⟨ξ, hξ, rfl⟩ := A.mem_ran.mp hx
    refine ((hA ξ hξ).2 η ?_).mono hle
    rcases (K.ord.mem hη).mem_trichotomous (K.ord.mem hξ) with h | rfl | h
    · exact ZFSet.mem_insert_iff.mpr (.inr h)
    · exact ZFSet.mem_insert _ _
    · have hp := pair_apply_mem (isFunction_of_isFunc A.func) ((dom_eq_of_isFunc A.func).symm ▸ hξ)
      exact (hn (mem_ran.mpr ⟨_, pair_mem_restrict.mpr ⟨hp, h⟩⟩)).elim
  · obtain ⟨ξ, hξ, hle⟩ := hT f hf
    exact ⟨_, apply_mem_ran_of_isFunc A.func hξ, (hA ξ hξ).1.mono hle⟩

end TopologyByExample.Forcing.Internal.Mp
