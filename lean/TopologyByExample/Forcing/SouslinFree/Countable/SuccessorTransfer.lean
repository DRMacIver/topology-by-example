/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.SuccessorQuotient
public import TopologyByExample.Forcing.SouslinFree.Countable.SuccessorMix
import all TopologyByExample.Forcing.LaverHitting.SuccessorTransfer

/-!
# Pulling a hit back to the two-step order

Predensity gives compatible conditions in the iterand and a table index
belonging to the hitting set. Strengthen the first coordinate to witness all
three facts together, including membership of the index in the hitting set.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowHitting.Successor

open TransitiveModel PPointLimit
open LaverHitting (positive pair_positive)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {θ N q S T H E ε F u d : ZFSet.{u}}
/-- Densely below the chosen two-step condition one can witness a hit. -/
theorem transfer (h : Model M.carrier θ N) (ho : P.one ∈ N) (ha : twoStepP M P Q ∈ N)
    (hP : P.P ∈ N) (hl : P.le ∈ N) (hE : E ∈ N)
    (hε : ∀ K, IsGeneric P K → ∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      ZFSet.pair m i ∈ val K ε ↔ ∃ c ∈ K, ZFSet.pair c (ZFSet.pair m i) ∈ E)
    (hf : F ∈ N) (hs : F ⊆ ZFSet.prod (twoStepP M P Q) ZFSet.omega)
    (hu : TwoTable Q E F) (hh : H ∈ M.carrier) (hn : IsName P.P H)
    (hg : ∀ K (hk : IsGeneric P K), q ∈ K →
      Good (Q.eval hk) (genericSubmodel P N K) (val K S) (val K T) (val K H) (val K ε))
    (hle : (twoStepPoset M P Q).Le (ZFSet.pair u d) (ZFSet.pair q S)) :
    ∃ p σ a b i, (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair u d) ∧
      (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair a b) ∧
      ZFSet.pair (ZFSet.pair a b) i ∈ F ∧ ZFSet.pair p i ∈ positive P H := by
  obtain ⟨hud, hqs, huq, hds⟩ := twoStepPoset_le_iff.mp hle
  obtain ⟨K, hk, huk⟩ := exists_generic M P huq.mem_left
  have hqk := hk.upward huk huq.mem_right huq
  have hd := (mem_twoStepP.mp hud).2.1
  have hS := (mem_twoStepP.mp hqs).2.1
  have hval : (Q.eval hk).Le (val K d) (val K S) := by
    change ZFSet.pair _ _ ∈ (Q.eval hk).le
    rw [Q.eval_le hk, ← val_opairName hk.one_mem]
    exact (truth_mem hk (opairName_mem P.one_mem (trans Q.B_mem hd) (trans Q.B_mem hS))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names _ hd) (Q.B_names _ hS))
      Q.Q_le_name).mpr ⟨u, huk, hds⟩
  obtain ⟨Z, he, heu, heq⟩ := quotient Q h ho ha hP hl hE hf hs hu hk (hε K hk)
  obtain ⟨x, hx, hc⟩ := (hg K hk hqk).2.2 Z he heu _ hval
  obtain ⟨-, i, hi, hxi⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨a, hak, b, hfi, rfl⟩ := heq x i hxi
  obtain ⟨hab, hi'⟩ := ZFSet.pair_mem_prod.mp (hs hfi)
  obtain ⟨p, σ, hp, hpa, hpos⟩ := LaverHitting.Successor.common Q hk huk hak hud hab hc hh hn hi' hi
  exact ⟨p, σ, a, b, i, hp, hpa, hfi,
    pair_positive.mpr ⟨(mem_twoStepP.mp hp.mem_left).1, hi', hpos⟩⟩

end TopologyByExample.Forcing.RowHitting.Successor
