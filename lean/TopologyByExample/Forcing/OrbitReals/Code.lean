/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.Binary

/-!
# A countable code for the trace on a fixed list

Number the trees in an Fσ representation. The pairs of a number and a
finite word in the corresponding tree code the whole representation on
the list. No restriction is needed on the trees outside the binary words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReals

open TransitiveModel

/-- The indicated family of trees cuts out the subset indexed by `b` on the list `x`. -/
def Trace (W x b C : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ W, ξ ∈ b ↔ ∃ n ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs,
    s ⊆ apply x ξ → ZFSet.pair n s ∈ C

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W X x b : ZFSet.{u}}

/-- If the fixed list forms a Q-set, each subset of its indices has a code. -/
theorem exists_trace (hx : x ∈ V) (hi : IsInjection W X x) (hb : b ∈ V)
    (hs : b ⊆ W) (hq : IsQSetIn V (ran x)) :
    ∃ C ∈ V, C ⊆ ZFSet.prod ZFSet.omega rndBinSeqs ∧ Trace W x b C := by
  let Y := ZFSet.sep (fun y ↦ ∃ ξ ∈ b, ZFSet.pair ξ y ∈ x) (ran x)
  have hy : Y ∈ V := sep_mem_of_definable (by zfdef) (ran_mem hx)
  obtain ⟨ℱ, hℱ, ⟨j, hj, hj'⟩, hh⟩ := hq.2 Y hy ZFSet.sep_subset
  let C := ZFSet.pairSep (fun n s ↦ ∃ T ∈ ℱ, apply j T = n ∧ s ∈ T) ZFSet.omega rndBinSeqs
  have hc : C ∈ V := pairSep_mem (by zfdef) omega_mem rndBinSeqs_mem
  refine ⟨C, hc, ?_, fun ξ hξ ↦ ?_⟩
  · intro u hu
    obtain ⟨n, hn, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hu
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩
  have hr := apply_mem_ran_of_isFunc hi.1 hξ
  have he : ξ ∈ b ↔ apply x ξ ∈ Y := by
    refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hr, ξ, h, pair_apply_mem_of_isFunc hi.1 hξ⟩, ?_⟩
    intro h
    obtain ⟨-, η, hη, he⟩ := ZFSet.mem_sep.mp h
    exact hi.apply_inj (hs hη) hξ (apply_eq_of_mem (isFunction_of_isFunc hi.1) he) ▸ hη
  rw [he, hh _ hr]
  constructor
  · rintro ⟨T, ht, h⟩
    exact ⟨_, apply_mem_codomain hj'.1 ht, fun s hs hsy ↦
      pair_mem_pairSep.mpr ⟨apply_mem_codomain hj'.1 ht, hs, T, ht, rfl, h s hs hsy⟩⟩
  rintro ⟨n, -, h⟩
  obtain ⟨-, -, T, ht, he, -⟩ :=
    pair_mem_pairSep.mp (h ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset _))
  refine ⟨T, ht, fun s hs hsy ↦ ?_⟩
  obtain ⟨-, -, U, hu, he', hs'⟩ := pair_mem_pairSep.mp (h s hs hsy)
  exact hj'.apply_inj hu ht (he'.trans he.symm) ▸ hs'

end TopologyByExample.Forcing.OrbitReals
