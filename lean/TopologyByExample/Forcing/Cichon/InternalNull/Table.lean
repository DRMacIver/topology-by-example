/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cichon.Families.Sections
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Internal sequences of subsets of the binary words

A sequence of trees can be flattened to its membership relation and
recovered by separation at each index. These operations are internal
to every transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open ZFSet TransitiveModel
open Reflection (in_pairSep)

/-- An internal sequence of subsets of the finite binary words. -/
def Family (N : Set ZFSet.{u}) [TransitiveModel N] (c : ZFSet.{u}) : Prop :=
  c ∈ funsIn N omega (powersetIn N rndBinSeqs)

/-- The relation d records the entries of all sets in the sequence c. -/
def Records (d c : ZFSet.{u}) : Prop :=
  ∀ k ∈ omega, ∀ s ∈ rndBinSeqs, s ∈ apply c k ↔ pair k s ∈ d

variable {N : Set ZFSet.{u}} [TransitiveModel N] {c d : ZFSet.{u}}

theorem Family.iff :
    Family N c ↔ c ∈ N ∧ IsFunc omega (powersetIn N rndBinSeqs) c :=
  mem_funsIn omega_mem (powersetIn_mem rndBinSeqs_mem)

theorem Family.subset (h : Family N c) (k : ℕ) : apply c (zfNat k) ⊆ rndBinSeqs :=
  ((mem_powersetIn rndBinSeqs_mem).mp
    (apply_mem_codomain (Family.iff.mp h).2 (zfNat_mem_omega k))).2

theorem Family.flatten (h : Family N c) : ∃ d ∈ N, Records d c := by
  obtain ⟨hc, hf⟩ := Family.iff.mp h
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  let R (k s : ZFSet.{u}) := ∃ U ∈ ran c, pair k U ∈ c ∧ s ∈ U
  have hr : Definable2 N R := (Delta0Pred.bex_const ht (ran_mem hc)
    ((Delta0Pred.pair_mem_const ht hn hc 1 0).and (Delta0Pred.mem hn 2 0))).toDefinable
  refine ⟨_, pairSep_mem hr omega_mem rndBinSeqs_mem, fun k hk s hs => ?_⟩
  rw [in_pairSep, and_iff_right hk, and_iff_right hs]
  have hp := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hk)
  refine ⟨fun h => ⟨_, mem_ran.mpr ⟨_, hp⟩, hp, h⟩, ?_⟩
  rintro ⟨U, _, he, h⟩
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) he]

theorem inflate (hd : d ∈ N) : ∃ c, Family N c ∧ Records d c := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hw : omega ∈ N := omega_mem
  have hb : rndBinSeqs ∈ N := rndBinSeqs_mem
  let P (k U : ZFSet.{u}) := ∀ s ∈ rndBinSeqs, s ∈ U ↔ pair k s ∈ d
  have hp : Definable2 N P := (Delta0Pred.ball_const ht hb
    ((Delta0Pred.mem hn 0 2).iff (Delta0Pred.pair_mem_const ht hn hd 1 0))).toDefinable
  have he (k) (hk : k ∈ omega) : ∃ U ∈ powersetIn N rndBinSeqs, P k U := by
    have hq : Definable1 N (fun s => pair k s ∈ d) :=
      ((Delta0Pred.pair_mem_const ht hn hd 0 1).spec (ht hw hk)).toDefinable
    refine ⟨_, (mem_powersetIn hb).mpr ⟨sep_mem_of_definable hq hb, sep_subset⟩,
      fun _ h => ?_⟩
    exact mem_sep.trans (and_iff_right h)
  obtain ⟨c, hc, hf, hs⟩ := exists_selector_of_definable hw (powersetIn_mem hb) hp he
  exact ⟨c, Family.iff.mpr ⟨hc, hf⟩, hs⟩

end TopologyByExample.Forcing.Reflection.NullTrees
