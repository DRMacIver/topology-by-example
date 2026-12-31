/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Recovery
public import TopologyByExample.Forcing.SplittingCompacta.Extension
public import TopologyByExample.Forcing.Preservation.GCH

/-!
# Countable subsets in the orbit extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I A C X Y : ZFSet.{u}}
  {G : Set ZFSet.{u}}

namespace Action

/-- Use a bound on the ordinal codes to reduce to the trace theorem for countable
ground sets. The coded set itself may first appear in the orbit extension. -/
theorem countable (a : Action P I A) (hc : C ∈ M.carrier) (hG : IsGeneric P G)
    (hccc : HasCCC M.carrier P) (ha : Anchored P I A C G)
    (hx : X ∈ (M.extend _ (a.sat_generic hc hG)).carrier)
    (hi : HasInjectionIn (M.extend _ (a.sat_generic hc hG)).carrier X
      (aleph1In (M.extend _ (a.sat_generic hc hG)).carrier))
    (hy : Y ∈ (M.extend _ hG).carrier) (hs : Y ⊆ X)
    (hcy : IsCountableIn (M.extend _ hG).carrier Y) :
    Y ∈ (M.extend _ (a.sat_generic hc hG)).carrier ∧
      IsCountableIn (M.extend _ (a.sat_generic hc hG)).carrier Y := by
  let V := M.extend _ (a.sat_generic hc hG)
  let W := M.extend _ hG
  have he := a.sat_sub hc hG
  have h₀ := ccc_aleph1In_eq M _ (a.ccc hc hccc) (a.sat_generic hc hG)
  have h₁ := ccc_aleph1In_eq M P hccc hG
  obtain ⟨e, hm, hi⟩ := hi
  have hmw := he hm
  obtain ⟨β, hb, h⟩ := SplittingCompacta.exists_bound (R := fun x i ↦ apply e x = i)
    (by zfdef) hy hcy fun x h ↦ ⟨_, h₁.symm ▸ h₀ ▸ apply_mem_codomain hi.1 (hs h), rfl⟩
  have hb' : β ∈ aleph1In M.carrier := h₁ ▸ hb
  have hbm := trans aleph1In_mem hb'
  let Z := ZFSet.sep (fun i ↦ ∃ y ∈ Y, apply e y = i) β
  have hbw : β ∈ W.carrier := trans aleph1In_mem hb
  have hz : Z ∈ W.carrier := sep_mem_of_definable (by zfdef) hbw
  have hz' := a.recover hc hG hccc ha hbm (isCountableIn_of_mem_aleph1In hb') hz ZFSet.sep_subset
  have hval (y) (hy : y ∈ Y) : apply e y ∈ β := by
    obtain ⟨i, hib, he⟩ := h y hy
    exact he.symm ▸ hib
  have hy' : Y ∈ V.carrier := by
    have eq : Y = ZFSet.sep (fun x ↦ apply e x ∈ Z) X := by
      refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hs hx,
        ZFSet.mem_sep.mpr ⟨hval _ hx, _, hx, rfl⟩⟩, fun h ↦ ?_⟩
      obtain ⟨hx, hz⟩ := ZFSet.mem_sep.mp h
      obtain ⟨-, y, hy, h⟩ := ZFSet.mem_sep.mp hz
      exact hi.apply_inj (hs hy) hx h ▸ hy
    rw [eq]
    exact sep_mem_of_definable (by zfdef) hx
  have hb₀ : β ∈ aleph1In V.carrier := h₀.symm ▸ hb'
  have hbv := trans aleph1In_mem hb₀
  obtain ⟨r, hr, hrf, h⟩ := exists_selector_of_definable hy' hbv
    (P := fun y i ↦ apply e y = i) (by zfdef) fun y hy ↦ ⟨_, hval y hy, rfl⟩
  refine ⟨hy', hasInjectionIn_trans hy' hbv omega_mem
    ⟨r, hr, isInjection_of_apply_inj hrf ?_⟩ (isCountableIn_of_mem_aleph1In hb₀)⟩
  intro x hx y hy hxy
  exact hi.apply_inj (hs hx) (hs hy) ((h x hx).trans (hxy.trans (h y hy).symm))

end Action

end TopologyByExample.Forcing.Orbit
