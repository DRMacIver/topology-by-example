/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Generic
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Preservation from the combinatorial criteria

The criteria on lists of conditions suffice in any forcing extension with unchanged first
uncountable ordinal. The proof only uses the old tuples of labels, since their lengths are finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {B H : ZFSet.{u}}

/-- The combinatorial preservation criteria imply preservation of all label tests. -/
theorem Good.lift_of_eq (h : Good M.carrier B H) (hk : Keeps P B H) (hG : IsGeneric P G)
    (ho : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier) :
    Good (M.extend _ hG).carrier B H := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension P hG.one_mem
  have hfins := finSubsetsIn_eq_of_subset hs aleph1In_mem
  refine ⟨hs h.mem, hs h.marks, fun n hn ↦ ⟨?_, ?_⟩, ?_⟩
  · intro J _ hJ hu f hf hff
    unfold IsCofinalAleph1In at hu
    rw [ho] at hJ hu
    rw [tuples_eq (hs h.mem) h.mem hn] at hff
    obtain ⟨A, hd⟩ := exists_decisions hG (funsIn_mem (trans omega_mem hn) h.mem) hJ hf hff
    obtain ⟨i, hi, ξ, hξ, hw⟩ := hd.hit hG h.mem h.marks hn hJ hu hff (by zfdef) hk.left
    refine ⟨i, hi, ?_⟩
    unfold Approx
    rw [ho, hfins]
    refine ⟨ξ, hξ, fun D hD hh ↦ ?_⟩
    obtain ⟨j, hj, hjξ, hji, hm⟩ := hw D hD hh
    exact ⟨j, ZFSet.mem_inter.mpr ⟨hj, hji⟩, hjξ, hm⟩
  · intro J _ hJ hu f hf hff
    unfold IsCofinalAleph1In at hu
    rw [ho] at hJ hu
    rw [tuples_eq (hs h.mem) h.mem hn] at hff
    obtain ⟨A, hd⟩ := exists_decisions hG (funsIn_mem (trans omega_mem hn) h.mem) hJ hf hff
    obtain ⟨i, hi, ξ, hξ, hw⟩ := hd.hit hG h.mem h.marks hn hJ hu hff (by zfdef) hk.right
    refine ⟨i, hi, ?_⟩
    unfold Approx
    rw [ho, hfins]
    refine ⟨ξ, hξ, fun D hD hh ↦ ?_⟩
    obtain ⟨j, hj, hjξ, hij, hm⟩ := hw D hD hh
    refine ⟨j, ZFSet.mem_sdiff.mpr ⟨hj, fun he ↦ ?_⟩, hjξ, hm⟩
    rcases ZFSet.mem_insert_iff.mp he with rfl | hji
    exacts [ZFSet.mem_irrefl _ hij, ZFSet.mem_asymm hij hji]
  · intro J _ hJ hu f hf hff hh
    unfold IsCofinalAleph1In at hu
    rw [ho] at hJ hu
    obtain ⟨A, hd⟩ := exists_decisions hG h.mem hJ hf hff
    unfold HasCover
    rw [ho, hfins]
    exact hd.cover hG h.mem h.marks hJ hu hff hh hk

/-- Preservation in a ccc extension. -/
theorem Good.lift (h : Good M.carrier B H) (hk : Keeps P B H)
    (hcc : HasCCC M.carrier P) (hG : IsGeneric P G) :
    Good (M.extend _ hG).carrier B H := h.lift_of_eq hk hG (ccc_aleph1In_eq M P hcc hG)

end TopologyByExample.Forcing.LabelCovers
