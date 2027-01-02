/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.StageUnion
public import TopologyByExample.Forcing.Internal.Map
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Closing a small set under countable operations

A stage may use the entire union of the preceding stages. It need not
repeat that union. In the final union every countable set of inputs is
already available before one stage. The hypothesis on the operation asks
for a small set of outputs and an internal definition of the step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D A r α X τ : ZFSet.{u}}

/-- One run of the construction, recording only the bound common to all rules. -/
structure Stages (M : Set ZFSet.{u}) [TransitiveModel M] (D : ZFSet.{u}) where
  /-- The internal sequence of sets. -/
  sets : Map M (aleph1In M) (powersetIn M D)
  /-- The ambient set in which the rule takes values. -/
  mem : D ∈ M
  /-- Each stage has size at most the continuum. -/
  small : ∀ α ∈ aleph1In M, Small M (apply sets.graph α)

namespace Stages

variable (s : Stages M D)

/-- All outputs. -/
def total := ZFSet.sUnion (ran s.sets.graph)

/-- All outputs before a given stage. -/
def before (α : ZFSet.{u}) := ZFSet.sUnion (ran (restrict s.sets.graph α))

theorem mem_total {x : ZFSet.{u}} :
    x ∈ s.total ↔ ∃ α ∈ aleph1In M, x ∈ apply s.sets.graph α := mem_sUnion_ran s.sets.func

theorem mem_before (ha : α ∈ aleph1In M) {x : ZFSet.{u}} :
    x ∈ s.before α ↔ ∃ β ∈ α, x ∈ apply s.sets.graph β :=
  mem_sUnion_ran_restrict s.sets.func (isOrdinal_aleph1In.subset_of_mem ha)

theorem total_mem : s.total ∈ M := sUnion_mem s.sets.ran_mem

theorem part : s.total ∈ powersetIn M D := by
  refine (mem_powersetIn s.mem).mpr ⟨s.total_mem, fun _ hx ↦ ?_⟩
  obtain ⟨α, ha, hx⟩ := s.mem_total.mp hx
  exact ((mem_powersetIn s.mem).mp (s.sets.maps ha)).2 hx

theorem small_total : Small M s.total :=
  (small_alephOne M).sUnion_ran aleph1In_mem s.sets.mem s.sets.func s.small

theorem seqClosed (h : ∀ α ∈ aleph1In M, limits M X τ (s.before α) ⊆ apply s.sets.graph α) :
    SeqClosed M X τ s.total := seqClosed_sUnion_ran s.sets.mem s.sets.func h

theorem bounded (ha : A ∈ M) (hs : A ⊆ s.total) (hc : IsCountableIn M A) :
    ∃ α ∈ aleph1In M, A ⊆ s.before α := by
  obtain ⟨α, hα, he⟩ := exists_countable_bound ha hc
    (R := fun x β ↦ x ∈ apply s.sets.graph β) (by in_model [s.sets.mem])
    (fun _ hx ↦ s.mem_total.mp (hs hx))
  exact ⟨α, hα, fun _ hx ↦ (s.mem_before hα).mpr (he _ hx)⟩

theorem run (hd : D ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (step : ∀ C ∈ powersetIn M D, Small M C → ∃ Y ∈ powersetIn M D, Small M Y ∧ R C Y)
    (definable : Definable2 M R := by in_model) :
    ∃ s : Stages M D, ∀ α ∈ aleph1In M, R (s.before α) (apply s.sets.graph α) := by
  have hp := powersetIn_mem hd
  have h0 := (mem_powersetIn hd).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  let P (_ r Y : ZFSet.{u}) := Small M Y ∧ R (ZFSet.sUnion (ran r)) Y
  have ds : Definable1 M (Small M) := by in_model
  have de : Definable3 M P := by unfold P; zfdef [ds, definable]
  have pick : ∀ α ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc α (powersetIn M D) r →
      (∀ β ∈ α, P β (restrict r β) (apply r β)) → ∃ Y ∈ powersetIn M D, P α r Y := by
    intro α hα r hr hf ih
    have hm := trans aleph1In_mem hα
    refine step _ ((mem_powersetIn hd).mpr ⟨sUnion_mem (ran_mem hr), ?_⟩)
      ((small_of_countable hm (isCountableIn_of_mem_aleph1In hα)).sUnion_ran hm hr hf
        fun β hb ↦ (ih β hb).1)
    intro x hx
    obtain ⟨i, hi, hx⟩ := (mem_sUnion_ran hf).mp hx
    exact ((mem_powersetIn hd).mp (apply_mem_codomain hf hi)).2 hx
  obtain ⟨r, hr, h⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In hp h0 de pick
  exact ⟨⟨Map.of_mem aleph1In_mem hp hr, hd, fun i hi ↦ (h i hi).1⟩, fun i hi ↦ (h i hi).2⟩

end Stages

end TopologyByExample.Forcing.Internal
