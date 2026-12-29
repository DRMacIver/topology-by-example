/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Task

/-!
# Filling a larger level of the filtration

Use a run of length `ω₁` to make a bounded partial automorphism full at a
level above a prescribed bound. All proper initial segments have countable
length. At the final union every real of every earlier level has been handled
in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T E S H f i β : ZFSet.{u}}
variable {full : Prop} {J : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V

theorem Run.next_bound (h : Run V T H full J i f) (hi : i ∈ κ) :
    ∃ α ∈ κ, i ∈ α ∧ bounds f ⊆ α := by
  obtain ⟨β, hβ, hb⟩ := h.bounded hi
  obtain ⟨α, hα, hiα, hβα⟩ := above hi hβ
  exact ⟨_, hα, hiα, fun _ ha ↦ (isOrdinal_aleph2In.mem hα).isTransitive _ hβα (hb ha)⟩

private def Starts (V : Set ZFSet.{u}) [TransitiveModel V] (β u : ZFSet.{u}) : Prop :=
  ∃ α ∈ aleph2In V, β ∈ α ∧ ∃ F ∈ V, u = ZFSet.pair α F

private theorem inner_step (hT : Filtration V T) (hI : Interpolates V)
    (hS : Slots V S) (hH : State V T H) (hβ : β ∈ κ) (hi : i ∈ W)
    (h : Run V T H False (Task V S E) i f) :
    ∃ y ∈ records V, Step V T H False (Task V S E) i f y ∧ Starts V β y := by
  have hi' := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi
  have hp := h.short hT hH hi'
    (short_of_countable (trans aleph1In_mem hi) (isCountableIn_of_mem_aleph1In hi))
  obtain ⟨G, hg, hsub, htask⟩ := hp.fulfil hT hI hS E hi (isFunction_of_isFunc h.func)
  obtain ⟨γ, hγ, hw⟩ := hg.bounded
  obtain ⟨δ, hδ, hiδ, hd⟩ := h.next_bound hi'
  obtain ⟨ε, hε, hγε, hδε⟩ := above hγ hδ
  obtain ⟨α, hα, hεα, hβα⟩ := above hε hβ
  have ho := isOrdinal_aleph2In.mem hα
  have hδα := ho.mem_trans hδε hεα
  exact ⟨_, hg.record hα, ⟨_, hα, G, hg.mem, rfl, hg,
    hw.mono (hT.mono _ hγ _ hα (ho.mem_trans hγε hεα)), False.elim,
    ho.mem_trans hiδ hδα, fun _ hz ↦ ho.mem_trans (hd hz) hδα, hsub, htask⟩,
    _, hα, hβα, G, hg.mem, rfl⟩

private theorem inner_run (hT : Filtration V T) (hI : Interpolates V)
    (hS : Slots V S) (hE : Levels V T E) (hH : State V T H) (hβ : β ∈ κ) :
    ∃ f, Run V T H False (Task V S E) W f ∧ β ∈ ZFSet.sUnion (bounds f) := by
  have hk := aleph2In_mem (M := V)
  have hb := trans hk hβ
  have hd := definable_step hT.mem hH.mem False (definable_task hS.mem hE.mem)
  have he : Definable3 V fun i f y ↦ Step V T H False (Task V S E) i f y ∧ Starts V β y := by
    unfold Starts
    zfdef [hd]
  obtain ⟨f, hf, hs⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In records_mem
    (hH.record hβ) he fun i hi f hf hff hstep ↦
      inner_step hT hI hS hH hβ hi ⟨hf, hff, fun j hj ↦ (hstep j hj).1⟩
  obtain ⟨hm, hff⟩ := (mem_funsIn aleph1In_mem records_mem).mp hf
  have h0 : ∅ ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨α, -, hβα, G, -, he⟩ := (hs _ h0).2
  have ha : Entry f ∅ α G := (pair_mem_iff_apply_eq hff h0).mpr he
  exact ⟨f, ⟨hm, hff, fun i hi ↦ (hs i hi).1⟩, ZFSet.mem_sUnion.mpr ⟨α, ha.in_bounds, hβα⟩⟩

/-- Extend to an automorphism on a level strictly above `β`. -/
theorem State.fill (hT : Filtration V T) (hI : Interpolates V) (hH : State V T H)
    (hβ : β ∈ κ) :
    ∃ α ∈ κ, β ∈ α ∧ ∃ G, State V T G ∧ H ⊆ G ∧ dom G = apply T α ∧ ran G = apply T α := by
  obtain ⟨S, hs⟩ := exists_slots V
  obtain ⟨E, he⟩ := hT.levels
  obtain ⟨f, h, hb⟩ := inner_run hT hI hs he hH hβ
  obtain ⟨hg, hd, hr⟩ := h.limit hT hH aleph1In_mem_aleph2In isLimitOrdinal_aleph1In
    tall_aleph1 fun _ _ _ hi _ hx ↦ h.fulfils hT hs he hi hx
  exact ⟨_, h.sup_mem aleph1In_mem_aleph2In, hb, _, hg, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    hd, hr⟩

end TopologyByExample.Forcing.TraceAut
