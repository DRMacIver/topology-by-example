/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Initial
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Cardinals.SmallSets

/-!
# Countable supports and small conditions

All conditions belong to the ground model's H(ω₂). Their restrictions
to countable sets of strips take only ℵ₁ possible values under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PartitionForcing

/-- The set of nonempty strips. -/
def strips (p : ZFSet.{u}) := dom (dom p)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {p q B b c R : ZFSet.{u}}

theorem strips_mem (hp : p ∈ V) : strips p ∈ V := dom_mem (dom_mem hp)

theorem mem_strips : c ∈ strips p ↔ ∃ y k, mark c y k ∈ p := by
  simp only [strips, mem_dom, mark]

namespace Edges

theorem Legal.sub_strips (hp : D.Legal V B b p) : strips p ⊆ b := by
  intro c hc
  obtain ⟨_, _, h⟩ := mem_strips.mp hc
  exact (hp.mark h).1

theorem Legal.count_strips (hp : D.Legal V B b p) : IsCountableIn V (strips p) :=
  hasInjectionIn_trans (strips_mem hp.mem) (dom_mem hp.mem) omega_mem
    (hasInjectionIn_domain (dom_mem hp.mem))
    (hasInjectionIn_trans (dom_mem hp.mem) hp.mem omega_mem (hasInjectionIn_domain hp.mem) hp.count)

theorem Legal.small (hp : D.Legal V B (aleph2In V) p) : p ∈ PartitionForcing.Small V := by
  refine small_of_subset hp.mem ?_ (smallIn_of_isCountableIn hp.mem hp.count)
  intro z hz
  obtain ⟨a, ha, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hp.sub hz)
  obtain ⟨c, hc, i, hi, rfl⟩ := ZFSet.mem_prod.mp ha
  have hs {x : ZFSet.{u}} (hx : x ∈ aleph2In V) : x ∈ PartitionForcing.Small V :=
    ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In hx
  exact small_pair (small_pair (hs hc) (small_trans (hs aleph1In_mem_aleph2In) hi))
    (small_trans omega_small hv)

theorem Legal.trace (hp : D.Legal V B b p) (hr : R ∈ V) :
    part V p R ∈ cntSubsetsIn V (entries V R) := by
  have hm := part_mem hp.mem hr
  refine (mem_cntSubsetsIn (entries_mem hr)).mpr
    ⟨hm, ?_, isCountableIn_of_subset hm hp.mem part_sub hp.count⟩
  intro x hx
  obtain ⟨hx', y, hy, v, rfl⟩ := mem_restrict.mp hx
  exact ZFSet.pair_mem_prod.mpr ⟨hy, (ZFSet.pair_mem_prod.mp (hp.sub hx')).2⟩

theorem Legal.agree (hp : D.Legal V B b p) (hq : D.Legal V B b q)
    (hr : strips p ∩ strips q ⊆ R) (he : part V p R = part V q R) : IsFunction (p ∪ q) := by
  refine function_union hp.fn hq.fn fun x y z hy hz ↦ ?_
  obtain ⟨c, -, a, ha, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hp.sub hy)).1
  have hc := hr (ZFSet.mem_inter.mpr
    ⟨mem_strips.mpr ⟨a, y, hy⟩, mem_strips.mpr ⟨a, z, hz⟩⟩)
  have hx := (mark_part (V := V)).mpr ⟨hy, hc, ha⟩
  rw [he] at hx
  exact hq.fn.2 _ _ _ (part_sub hx) hz

end Edges

end TopologyByExample.Forcing.VariableLadders
