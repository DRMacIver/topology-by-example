/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Records
public import TopologyByExample.Forcing.Cardinals.ClosureOrdinals
public import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Model.Elements

/-!
# Ordinal bounds for runs of partial automorphisms

The recorded bounds form a strictly increasing sequence. At a limit of
uncountable cofinality its supremum has uncountable cofinality too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T H F f α β δ i j : ZFSet.{u}} {full : Prop}
variable {J : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

local notation "κ" => aleph2In V

/-- No countable set is cofinal. -/
def Tall (V : Set ZFSet.{u}) (δ : ZFSet.{u}) : Prop :=
  ¬ ∃ I ∈ V, IsCountableIn V I ∧ I ⊆ δ ∧ ∀ β ∈ δ, ∃ γ ∈ I, β ∈ γ

theorem tall_aleph1 : Tall V (aleph1In V) := by
  rintro ⟨I, hi, hc, hs, hu⟩
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hi hs hc
  obtain ⟨γ, hγ, hβγ⟩ := hu β hβ
  exact ZFSet.mem_asymm hβγ (hb _ hγ)

theorem sub_mem (ho : α.IsOrdinal) (h : α ⊆ β) (hβ : β ∈ δ) (hd : δ.IsOrdinal) : α ∈ δ :=
  (ho.mem_or_subset hd).resolve_right fun hs ↦ ZFSet.mem_irrefl _ (h (hs hβ))

theorem Run.bound_elim (h : Run V T H full J δ f) (ha : α ∈ bounds f) :
    ∃ i ∈ δ, ∃ F, Entry f i α F := by
  obtain ⟨F, hf⟩ := mem_dom.mp ha
  obtain ⟨i, hi⟩ := mem_ran.mp hf
  exact ⟨i, h.index hi, F, hi⟩

theorem Run.bound_mem (h : Run V T H full J δ f) : bounds f ⊆ κ := by
  intro α ha
  obtain ⟨_, -, _, he⟩ := h.bound_elim ha
  exact (h.read he).1

theorem Run.bounded (h : Run V T H full J δ f) (hd : δ ∈ κ) : ∃ β ∈ κ, bounds f ⊆ β := by
  have hk := aleph2In_mem (M := V)
  have hr := (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_alephNatIn (M := V) 1)).1
  have hfm := h.mem
  obtain ⟨β, hβ, hb⟩ := MillerReflect.regular_bound hk hr aleph1In_mem_aleph2In (trans hk hd)
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hd)
    (P := fun i α ↦ ∃ F ∈ V, Entry f i α F) (by unfold Entry; zfdef)
    (fun i hi ↦ by
      obtain ⟨α, F, he⟩ := h.entry hi
      exact ⟨α, (h.read he).1, F, (h.read he).2.1.mem, he⟩)
  refine ⟨β, hβ, fun α ha ↦ ?_⟩
  obtain ⟨i, hi, F, he⟩ := h.bound_elim ha
  obtain ⟨γ, hγ, G, -, hg⟩ := hb i hi
  exact (h.unique hg he).1 ▸ hγ

theorem Run.bound_strict (h : Run V T H full J δ f) (hd : IsLimitOrdinal δ)
    (he : Entry f i α F) : α ∈ ZFSet.sUnion (bounds f) := by
  obtain ⟨β, G, hg⟩ := h.entry (hd.2.2 _ (h.index he))
  exact ZFSet.mem_sUnion.mpr ⟨β, hg.in_bounds, (h.inc he hg (ZFSet.mem_insert _ _)).1⟩

theorem Run.sup_ordinal (h : Run V T H full J δ f) :
    (ZFSet.sUnion (bounds f)).IsOrdinal :=
  isOrdinal_sUnion fun _ ha ↦ isOrdinal_aleph2In.mem (h.bound_mem ha)

theorem Run.sup_mem (h : Run V T H full J δ f) (hd : δ ∈ κ) :
    ZFSet.sUnion (bounds f) ∈ κ := by
  obtain ⟨β, hb, hs⟩ := h.bounded hd
  apply sub_mem h.sup_ordinal _ hb isOrdinal_aleph2In
  intro x hx
  obtain ⟨α, ha, hx⟩ := ZFSet.mem_sUnion.mp hx
  exact (isOrdinal_aleph2In.mem hb).isTransitive α (hs ha) hx

theorem Run.sup_limit (h : Run V T H full J δ f) (hd : IsLimitOrdinal δ) :
    IsLimitOrdinal (ZFSet.sUnion (bounds f)) := by
  refine ⟨h.sup_ordinal, fun he ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨α, F, hf⟩ := h.entry (empty_mem_of_isOrdinal hd.1 hd.2.1)
    exact ZFSet.notMem_empty α (he ▸ h.bound_strict hd hf)
  obtain ⟨α, ha, hx⟩ := ZFSet.mem_sUnion.mp hx
  obtain ⟨i, -, F, hi⟩ := h.bound_elim ha
  have ho := isOrdinal_aleph2In.mem (h.bound_mem ha)
  refine sub_mem (isOrdinal_insert_self (ho.mem hx)) ?_ (h.bound_strict hd hi) h.sup_ordinal
  intro y hy
  rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
  · exact hx
  exact ho.isTransitive _ hx hy

theorem Run.sup_tall (h : Run V T H full J δ f) (hd : δ ∈ V)
    (hl : IsLimitOrdinal δ) (ht : Tall V δ) : Tall V (ZFSet.sUnion (bounds f)) := by
  rintro ⟨I, hi, hc, hs, hu⟩
  have hf := h.mem
  have hk := aleph2In_mem (M := V)
  let P (x i : ZFSet.{u}) := ∃ α ∈ κ, x ∈ α ∧ ∃ F ∈ V, Entry f i α F
  have hp : Definable2 V P := by unfold P Entry; zfdef
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hi hd hp
    (fun x hx ↦ by
      obtain ⟨α, ha, hxa⟩ := ZFSet.mem_sUnion.mp (hs hx)
      obtain ⟨i, hi, F, he⟩ := h.bound_elim ha
      exact ⟨i, hi, α, h.bound_mem ha, hxa, F, (h.read he).2.1.mem, he⟩)
  refine ht ⟨_, ran_mem hg, countable_ran hg hi hgf hc, ran_subset_of_isFunc hgf, fun i hi ↦ ?_⟩
  obtain ⟨α, F, he⟩ := h.entry hi
  obtain ⟨x, hx, hax⟩ := hu α (h.bound_strict hl he)
  obtain ⟨β, hb, hxb, G, -, he'⟩ := hgs _ hx
  have hab := (isOrdinal_aleph2In.mem hb).mem_trans hax hxb
  have ho := hl.1
  refine ⟨_, apply_mem_ran_of_isFunc hgf hx, ?_⟩
  rcases (ho.mem hi).mem_trichotomous (ho.mem (h.index he')) with h' | h' | h'
  · exact h'
  · rw [← h'] at he'
    exact (ZFSet.mem_irrefl _ ((h.unique he he').1 ▸ hab)).elim
  exact (ZFSet.mem_asymm hab (h.inc he' he h').1).elim

end TopologyByExample.Forcing.TraceAut
