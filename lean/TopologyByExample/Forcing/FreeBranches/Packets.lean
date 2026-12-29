/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Reflection
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable sets of positive decisions

Suppose conditions deciding some ordinal beyond a given bound
are dense below p. A countable antichain with one such decision
per member suffices to retain density of the possible decisions.
In a countably closed extension the antichain with these labels
already belongs to the old model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

/-- Positive decisions in d above the ordinal α are predense below p. -/
@[expose] def Reaches (W B L p α d : ZFSet.{u}) : Prop :=
  ∀ q ∈ B, ZFSet.pair q p ∈ L → ∃ r ∈ B, ZFSet.pair r q ∈ L ∧
    ∃ a ∈ B, ZFSet.pair r a ∈ L ∧ ∃ x ∈ W, α ∈ x ∧ ZFSet.pair a x ∈ d

/-- A common refinement of finitely many decisions can force a
common strict upper bound for their labels in the relation read from E. -/
@[expose] def Extendible (W B L E p c : ZFSet.{u}) : Prop :=
  ∀ q ∈ B, ZFSet.pair q p ∈ L →
    (∀ a ∈ B, ∀ x ∈ W, ZFSet.pair a x ∈ c → ZFSet.pair q a ∈ L) →
    ∃ r ∈ B, ZFSet.pair r q ∈ L ∧ ∃ b ∈ W, ∀ a ∈ B, ∀ x ∈ W, ZFSet.pair a x ∈ c →
      x ∈ b ∧ ZFSet.pair r (ZFSet.pair x b) ∈ E

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {W p α D : ZFSet.{u}}

/-- One antichain suffices for one request. -/
theorem countable_decisions (hc : HasCCC V P) (hw : W ∈ V) (hα : α ∈ W) (hD : D ∈ V)
    (h : ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧
      ∃ x ∈ W, α ∈ x ∧ ZFSet.pair r x ∈ D) :
    ∃ d ∈ V, d ⊆ ZFSet.prod P.P W ∧ IsCountableIn V d ∧ d ⊆ D ∧ Reaches W P.P P.le p α d := by
  have hP := P.P_mem
  have ham := trans hw hα
  obtain ⟨A, hA, has, hmax⟩ := exists_max_antichain_in_subset P (sep_mem_of_definable
    (P := fun a ↦ ∃ x ∈ W, α ∈ x ∧ ZFSet.pair a x ∈ D) (by zfdef) hP) ZFSet.sep_subset
  obtain ⟨hA, ha⟩ := (mem_antichainsIn P).mp hA
  obtain ⟨d, hd, hf, he⟩ := exists_selector_of_definable hA hw
    (P := fun a x ↦ α ∈ x ∧ ZFSet.pair a x ∈ D) (by zfdef)
    fun a h ↦ (ZFSet.mem_sep.mp (has h)).2
  have hi := isFunction_of_isFunc hf
  have hs : d ⊆ ZFSet.prod P.P W := by
    intro z hz
    obtain ⟨a, ha', x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha.1 ha', hx⟩
  refine ⟨d, hd, hs, isCountableIn_of_injective hd hA (hc A hA ha)
    (R := fun a z ↦ ∃ x ∈ W, z = ZFSet.pair a x) (by zfdef) ?_ ?_, ?_, ?_⟩
  · exact fun z hz ↦ ZFSet.mem_prod.mp (hf.1 hz)
  · rintro a _ _ hz _ hz' ⟨x, -, rfl⟩ ⟨y, -, rfl⟩
    rw [← apply_eq_of_mem hi hz, ← apply_eq_of_mem hi hz']
  · intro z hz
    obtain ⟨a, ha', x, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    rw [← apply_eq_of_mem hi hz]
    exact (he a ha').2
  · intro q hq hqp
    obtain ⟨r, hr, hrq, hb⟩ := h q hq hqp
    obtain ⟨a, hAa, s, hs, hsr, hsa⟩ := hmax r (ZFSet.mem_sep.mpr ⟨hr, hb⟩)
    exact ⟨s, hs, hsr.trans hrq, a, ha.1 hAa, hsa, _, apply_mem_codomain hf hAa,
      (he a hAa).1, pair_apply_mem_of_isFunc hf hAa⟩

end TopologyByExample.Forcing.FreeBranches
