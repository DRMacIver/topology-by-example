/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Labelling
public import TopologyByExample.Forcing.DowCompacta.Stages
public import TopologyByExample.Forcing.OrbitProduct.Action

/-!
# Shift-invariant labels for neighbourhood orders

Replace a label by the union of the ordinals in its finite array of
values. Every ordinal below the width occurs already on an array with
one entry. The new labelling covers the same conditions and gives the
same value on all translates of a label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitDow

open TransitiveModel DowCompacta Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W
local notation "κ" => aleph2In V

private theorem exists_array_values (h : OrbitProduct.Codes V e) :
    ∃ w ∈ V, apply w ∅ = ∅ ∧ (∀ i ∈ W, ∃ j ∈ W, apply w j = i) ∧
      ∀ g ∈ Γ, ∀ i ∈ W, apply w (apply (OrbitProduct.shift W Γ e g) i) = apply w i := by
  classical
  have hw := aleph1In_mem (M := V)
  have hΓ := finSubsetsIn_mem hw
  have h₀ := omega_subset_aleph1In (M := V) ZFSet.omega_zero
  let P (i t : ZFSet.{u}) := ∀ a ∈ W, a ∈ t ↔ ∃ d ∈ Γ, a ∈ apply (apply e i) d
  have he := h.mem
  obtain ⟨w, hm, hf, hp⟩ := exists_selector_of_definable hw (powersetIn_mem hw)
    (P := P) (by unfold P; zfdef) fun i hi ↦ by
      have hi' := trans hw hi
      let t := ZFSet.sep (fun a ↦ ∃ d ∈ Γ, a ∈ apply (apply e i) d) W
      have ht : t ∈ V := sep_mem_of_definable (by zfdef) hw
      exact ⟨t, (mem_powersetIn hw).mpr ⟨ht, ZFSet.sep_subset⟩,
        fun a ha ↦ ZFSet.mem_sep.trans (and_iff_right ha)⟩
  have iff (i) (hi : i ∈ W) (a) : a ∈ apply w i ↔ ∃ d ∈ Γ, a ∈ apply (apply e i) d := by
    by_cases ha : a ∈ W
    · exact hp i hi a ha
    refine iff_of_false (fun hh ↦ ha (((mem_powersetIn hw).mp (apply_mem_codomain hf hi)).2 hh)) ?_
    rintro ⟨d, -, hd⟩
    exact ha (isOrdinal_aleph1In.isTransitive _ (h.value hi d) hd)
  refine ⟨w, hm, ?_, ?_, ?_⟩
  · refine ZFSet.ext fun a ↦ iff_of_false ?_ (ZFSet.notMem_empty _)
    intro ha
    obtain ⟨d, -, hd⟩ := (iff _ h₀ a).mp ha
    rw [h.zero, apply_eq_empty_of_notMem_dom (by simp)] at hd
    exact ZFSet.notMem_empty _ hd
  · intro i hi
    let f (d : ZFSet.{u}) := if d = ∅ then i else ∅
    obtain ⟨j, hj, hv⟩ := h.exists_values (Set.finite_singleton ∅)
      (by rintro _ rfl; exact empty_mem_finSubsetsIn hw) f
      (by rintro _ rfl; simpa [f] using hi) (fun d hd ↦ ite_eq_right hd)
    refine ⟨j, hj, ZFSet.ext fun a ↦ (iff j hj a).trans ⟨?_, fun ha ↦
      ⟨∅, empty_mem_finSubsetsIn hw, by simpa [hv, f] using ha⟩⟩⟩
    rintro ⟨d, -, hd⟩
    rw [hv] at hd
    unfold f at hd
    split at hd
    · exact hd
    exact (ZFSet.notMem_empty _ hd).elim
  intro g hg i hi
  ext a
  rw [iff _ (apply_mem_codomain (h.func hg) hi), iff _ hi]
  constructor
  · rintro ⟨d, hd, ha⟩
    rw [h.shift_value hg hi hd] at ha
    exact ⟨_, add_fin hw hd hg, ha⟩
  rintro ⟨d, hd, ha⟩
  refine ⟨_, add_fin hw hd hg, ?_⟩
  rwa [h.shift_value hg hi (add_fin hw hd hg), Orbit.add_right_cancel]

/-- The entire table is invariant, including the codes used to read the history. -/
@[expose] def Stable (V : Set ZFSet.{u}) [TransitiveModel V] (e v : ZFSet.{u}) : Prop :=
  ∀ d ∈ aleph2In V, ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ i ∈ aleph1In V,
    apply (apply v d)
      (apply (OrbitProduct.shift (aleph1In V) (finSubsetsIn V (aleph1In V)) e g) i) =
      apply (apply v d) i

theorem exists_stable (h : OrbitProduct.Codes V e) :
    ∃ v ∈ V, (∀ d ∈ κ, Labels V d W (apply v d)) ∧ Stable V e v := by
  have hw := aleph1In_mem (M := V)
  have hκ := aleph2In_mem (M := V)
  have hc := codes_mem hκ
  have h₀ := omega_subset_aleph1In (M := V) ZFSet.omega_zero
  obtain ⟨w, hw', h0, ho, hs⟩ := exists_array_values h
  obtain ⟨u, hu, he⟩ := exists_labels V
  let P (d f : ZFSet.{u}) := ∀ i ∈ W,
    Decodes (codes V κ) ∅ (apply u d) (apply w i) (apply f i)
  obtain ⟨v, hv, -, hp⟩ := exists_selector_of_definable hκ (funsIn_mem hw hc)
    (P := P) (by unfold P Decodes; zfdef) fun d hd ↦ by
      have hd' := trans hκ hd
      obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hw hc
        (P := fun i ↦ Decodes (codes V κ) ∅ (apply u d) (apply w i))
        (by unfold Decodes; zfdef) fun i _ ↦ by
          by_cases hx : apply (apply u d) (apply w i) ∈ codes V κ
          · exact ⟨_, hx, .inl ⟨hx, rfl⟩⟩
          exact ⟨_, codes_zero hκ, .inr ⟨hx, rfl⟩⟩
      exact ⟨f, (mem_funsIn hw hc).mpr ⟨hf, hff⟩, hh⟩
  refine ⟨v, hv, fun d hd ↦ ⟨hw, apply_mem hv (trans hκ hd), ?_, ?_⟩,
    fun d hd g hg i hi ↦ ?_⟩
  · have hz := hp d hd _ h₀
    rw [h0] at hz
    exact hz.unique (.inl ⟨(he d hd).1.symm ▸ codes_zero hκ, (he d hd).1⟩)
  · intro p hp'
    obtain ⟨i, hi, hei⟩ := (he d hd).2 p hp'
    obtain ⟨j, hj, hew⟩ := ho i hi
    have hj' := hp d hd j hj
    rw [hew] at hj'
    exact ⟨j, hj, hj'.unique (.inl ⟨hei.symm ▸ codes_mono (trans hκ hd) hκ
      (isOrdinal_aleph2In.isTransitive _ hd) hp', hei⟩)⟩
  have hh := hp d hd _ (apply_mem_codomain (h.func hg) hi)
  rw [hs g hg i hi] at hh
  exact hh.unique (hp d hd i hi)

end TopologyByExample.Forcing.OrbitDow
