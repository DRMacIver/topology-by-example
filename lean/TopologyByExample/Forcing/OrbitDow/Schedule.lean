/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitList.Schedule
public import TopologyByExample.Forcing.OrbitDow.Slots

/-!
# Reserving the fifth tag for the neighbourhood orders

Reindex both tables of names simultaneously and keep the original
product tags on the reserved stages. Every pair of names still occurs
cofinally with each product tag.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitDow

open TransitiveModel

variable {M : CTM.{u}} {m r raw A : ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "N" => fsNicePreorders M.carrier

theorem Slots.lists (s : Slots M.carrier m r raw) (hg : GCHIn M.carrier)
    (hA : A ∈ M.carrier) (ha : ∀ d ∈ κ, ¬ IsLimitOrdinal d → apply m d = ∅ → d ∈ A) :
    ∃ F U k c, OrbitList.Lists M F U k c ∧ ∀ d ∈ κ, d ∈ A ↔ apply k d ∈ zfNat 4 := by
  have hκ := aleph2In_mem (M := M.carrier)
  have h₀ := omega_subset_alephNatIn (M := M.carrier) 2 ZFSet.omega_zero
  have hr := s.index_mem
  obtain ⟨X, Y, t, c, h, ht⟩ := OrbitList.exists_four hg
  have pull {x} (hx : x ∈ M.carrier) (hf : ZFSet.IsFunc κ N x) :
      ∃ f ∈ M.carrier, ZFSet.IsFunc κ N f ∧ ∀ d ∈ κ, apply f d = apply x (apply r d) :=
    exists_selector_of_definable hκ fsNicePreorders_mem
      (P := fun d i ↦ i = apply x (apply r d)) (by zfdef)
      fun _ hd ↦ ⟨_, apply_mem_codomain hf (apply_mem_codomain s.index hd), rfl⟩
  obtain ⟨F, hF, hf, hx⟩ := pull h.mem h.func
  obtain ⟨U, hU, hu, hy⟩ := pull h.upper_mem h.upper
  have h4 := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega 4)
  have ht' := h.tag_mem
  obtain ⟨k, hk, hkf, hk'⟩ := exists_selector_of_definable hκ (zfNat_mem 5)
    (P := fun d i ↦ (d ∈ A → i = apply t (apply r d)) ∧ (d ∉ A → i = zfNat 4))
    (by zfdef) fun d hd ↦ by
      by_cases hd' : d ∈ A
      · exact ⟨_, apply_mem_codomain h.tag (apply_mem_codomain s.index hd),
          fun _ ↦ rfl, fun hn ↦ (hn hd').elim⟩
      exact ⟨_, zfNat_mem_iff.mpr (by decide : 4 < 5), fun hh ↦ (hd' hh).elim, fun _ ↦ rfl⟩
  refine ⟨F, U, k, c, ⟨hF, hU, hk, h.code_mem, hf, hu, hkf, h.code, ?_⟩, ?_⟩
  · intro f hf u hu j hj b hb
    obtain ⟨i, hi, -, hfi, hui, htj⟩ := h.late _ hf _ hu _ hj b hb
    obtain ⟨d, hd, hbd, hn, hri, hmd, -⟩ := s.late _ (empty_mem M.carrier)
      (ZFSet.empty_subset _) i hi _ h₀ b hb
    refine ⟨d, hd, hbd, ?_, ?_, ?_⟩
    · rwa [hx d hd, hri]
    · rwa [hy d hd, hri]
    rwa [(hk' d hd).1 (ha d hd hn hmd), hri]
  intro d hd
  constructor
  · intro hda
    rw [(hk' d hd).1 hda]
    exact apply_mem_codomain ht (apply_mem_codomain s.index hd)
  intro hdk
  by_contra hn
  rw [(hk' d hd).2 hn] at hdk
  exact ZFSet.mem_irrefl _ hdk

end TopologyByExample.Forcing.OrbitDow
