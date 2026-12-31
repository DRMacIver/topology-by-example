/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Thin.Fusion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Preservation of closure at the remainder by P-ideal forcing

To apply fusion below a given condition, allow all terminal points as
decisions at conditions incompatible with it. None of these extra entries
can supply the decisions below the resulting common bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel ThinSets SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {X I p D q : ZFSet.{u}}

theorem Thin.exists_settles (S : IsPIdeal V X I) (hT : T.Good V) (hc : T.Close V)
    (hp : p ∈ T.R) (hD : IsFamily S.poset T.X D) (hq : q ∈ S.poset.P)
    (hl : T.Reaches S.poset p D q) :
    ∃ r, S.poset.Le r q ∧ T.Settles S.poset p D r := by
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hqV := trans hP hq
  have hd := hD.mem
  let E := ZFSet.pairSep (fun s x ↦ S.poset.Incompat s q ∨ ZFSet.pair s x ∈ D) S.poset.P T.X
  have hE : E ∈ V := pairSep_mem (by
    unfold ForcingPoset.Incompat ForcingPoset.Compat
    zfdef [hL]) hP hT.x_mem
  have he : ∀ s ∈ S.poset.P, T.Reaches S.poset p E s := by
    intro _ _ r hr _ a ha
    by_cases h : S.poset.Compat r q
    · obtain ⟨s, hs, hsr, hsq⟩ := h
      obtain ⟨t, ht, hts, x, hx, hax, htx⟩ := hl s hs hsq a ha
      exact ⟨t, ht, hts.trans hsr, x, hx, hax, pair_mem_pairSep.mpr ⟨ht, hx, .inr htx⟩⟩
    obtain ⟨x, hx, hax⟩ := hT.at_nonempty p hp a ha
    exact ⟨r, hr, .refl hr, x, hx, hax, pair_mem_pairSep.mpr ⟨hr, hx, .inl h⟩⟩
  obtain ⟨θ, K, hm, hqK, hle, A, hA, hAc, hh, href⟩ :=
    Thin.exists_tasks S hT hc hp hE hq he
  obtain ⟨r, hr, hh⟩ := Thin.exists_fused S hT.toInternal hE hq hm hqK hle hA hAc hh
  have hx := inter_mem hT.x_mem hm.elem.1
  refine ⟨r, hr, _, hx, zfInter_subset_left,
    isCountableIn_of_subset hx hm.elem.1 zfInter_subset_right hm.elem.2.1,
    fun b hb hpb s hs hsr ↦ ?_⟩
  obtain ⟨U, hU, hUb⟩ := href b hb hpb
  obtain ⟨t, hrt, x, hx, hxK, hxU, htx⟩ := hh U hU
  have h := (pair_mem_pairSep.mp htx).2.2.resolve_left fun hi ↦ hi ⟨r, hr.mem_left, hrt, hr⟩
  exact ⟨s, hs, .refl hs, x, ZFSet.mem_inter.mpr ⟨hx, hxK⟩, hUb hxU,
    hD.down h (hsr.trans hrt)⟩

/-- Closure is preserved whenever the P-ideal forcing preserves the first uncountable ordinal. -/
theorem close_of_pIdeal {N : CTM.{u}} (S : IsPIdeal N.carrier X I) (hT : T.Good N.carrier)
    (hc : T.Close N.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric S.poset G)
    (ho : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier) :
    T.Close (N.extend _ hG).carrier :=
  Space.close_extend hT.toInternal hG ho fun _ hp _ hD _ hq hl ↦
    Thin.exists_settles S hT hc hp hD hq hl

end TopologyByExample.Forcing.Tracked
