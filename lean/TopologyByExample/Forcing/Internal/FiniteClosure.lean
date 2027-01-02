/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Separation
public import TopologyByExample.Forcing.Internal.Sequences
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Subsets with no countably infinite part

In either a sequential or a countably tight T₁ space, a subset with only
finite countable subsets is closed. Finiteness can be tested externally,
whereas countability must be witnessed in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M} {A B x : ZFSet.{u}}

/-- A separation property that does not use choice of neighbourhoods. -/
theorem Hausdorff.t1 {X τ : ZFSet.{u}} (h : Hausdorff X τ) : T1 X τ := by
  intro x hx y hy hne
  obtain ⟨U, hU, hxU, _, _, hyV, h⟩ := h x hx y hy hne
  exact ⟨U, hU, hxU, fun hyU ↦ h y hyU hyV⟩

/-- A finite subset of a T₁ space contains all of its adherent points. -/
theorem T1.mem_of_finite (h : T1 S.carrier S.opens) (hx : x ∈ S.carrier)
    (hb : B ⊆ S.carrier) (hf : {y | y ∈ B}.Finite) (ha : Adherent S.opens B x) : x ∈ B := by
  have avoid : ∀ D ∈ finSubsetsIn M S.carrier, x ∉ D →
      ∃ U ∈ S.opens, x ∈ U ∧ ∀ y ∈ D, y ∉ U := by
    apply finSubsetsIn_induction S.carrier_mem
    · exact fun _ ↦ ⟨_, S.topology.univ_open, hx, fun y hy ↦ (ZFSet.notMem_empty y hy).elim⟩
    · intro D _ y hy ih hn
      obtain ⟨U, hu, hxU, hD⟩ := ih fun he ↦ hn (ZFSet.mem_insert_of_mem _ he)
      obtain ⟨V, hv, hxV, hyV⟩ := h _ hx _ hy fun e ↦ hn (ZFSet.mem_insert_iff.mpr (.inl e))
      refine ⟨_, S.topology.inter hu hv, ZFSet.mem_inter.mpr ⟨hxU, hxV⟩, fun z hz h ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hyV (ZFSet.mem_inter.mp h).2
      exact hD _ hz (ZFSet.mem_inter.mp h).1
  by_contra hn
  obtain ⟨U, hu, hxu, h⟩ := avoid B (mem_finSubsetsIn_of_finite S.carrier_mem hf hb) hn
  obtain ⟨y, hy, hyU⟩ := ha U hu hxu
  exact h y hy hyU

/-- Every internally countable subset is finite. -/
def OnlyFiniteCountable (M : Set ZFSet.{u}) [TransitiveZF M] (A : ZFSet.{u}) : Prop :=
  ∀ B ∈ powersetIn M A, IsCountableIn M B → {y | y ∈ B}.Finite

theorem OnlyFiniteCountable.closed_of_tight (h : OnlyFiniteCountable M A)
    (ha : A ∈ powersetIn M S.carrier) (ht : T1 S.carrier S.opens)
    (hc : CountablyTight M S.carrier S.opens) : S.carrier \ A ∈ S.opens := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.carrier_mem).mp ha
  refine S.open_of_nhds (sdiff_mem S.carrier_mem hm) fun x hx ↦ ?_
  obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
  have hna : ¬ Adherent S.opens A x := by
    intro had
    obtain ⟨B, hb, hc, ha'⟩ := hc A ha x hx had
    have hsub := ((mem_powersetIn hm).mp hb).2
    exact hn (hsub (ht.mem_of_finite (S := S) hx (fun _ hy ↦ hs (hsub hy)) (h B hb hc) ha'))
  unfold Adherent at hna
  push Not at hna
  obtain ⟨U, hu, hxu, hmiss⟩ := hna
  exact ⟨U, hu, hxu, fun y hy ↦ ZFSet.mem_sdiff.mpr
    ⟨S.topology.subset hu hy, fun h ↦ hmiss y h hy⟩⟩

theorem OnlyFiniteCountable.closed_of_sequential (h : OnlyFiniteCountable M A)
    (ha : A ∈ powersetIn M S.carrier) (ht : T1 S.carrier S.opens)
    (hs : Sequential M S.carrier S.opens) : S.carrier \ A ∈ S.opens := by
  obtain ⟨hm, hs'⟩ := (mem_powersetIn S.carrier_mem).mp ha
  refine hs A ha fun f hf y hy hc ↦ ?_
  obtain ⟨hfm, hff⟩ := (mem_funsIn omega_mem hm).mp hf
  have hr := ran_subset_of_isFunc hff
  have hf' := h _ ((mem_powersetIn hm).mpr ⟨ran_mem hfm, hr⟩)
    (isCountableIn_ran_of_isFunc_omega hfm hff)
  apply hr
  refine ht.mem_of_finite (S := S) hy (fun _ h ↦ hs' (hr h)) hf' ?_
  intro U hu hyU
  obtain ⟨k, hk, hk'⟩ := hc U hu hyU
  have hn := ZFSet.omega_succ hk
  exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hn)⟩, hk' _ hn (ZFSet.mem_insert _ _)⟩

end TopologyByExample.Forcing.Internal
