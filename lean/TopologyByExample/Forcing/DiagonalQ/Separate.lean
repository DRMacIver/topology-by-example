/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Dense
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The closed sets read from a generic filter

Take the complements of the open sets coded by positive promises in the rows
`(m,∅)`. Their union has the prescribed trace if the points of the trace are
eventually active there and the other points are never active there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel FSFrame Hechler

local notation "ω" => ZFSet.omega

/-- The traces of the identity rows on a designated set of points. -/
structure Hits (c X Z Y : ZFSet.{u}) : Prop where
  inside : ∀ x ∈ X, x ∈ Z → ∃ b ∈ ω, ∀ m ∈ ω, b ⊆ m →
    ZFSet.pair (apply c (ZFSet.pair m ∅)) x ∈ Y
  outside : ∀ x ∈ X, x ∉ Z → ∀ m ∈ ω, ZFSet.pair (apply c (ZFSet.pair m ∅)) x ∉ Y

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {Γ c π X Z e Y R H : ZFSet.{u}}

theorem separate (he : Labels V X e) (ho : Order (aleph1In V) e Y R)
    (hg : IsGenericSet V (aleph1In V) R H) (hr : Rows Γ c π) (hc : c ∈ V) (h0 : ∅ ∈ Γ)
    (hy : Y ∈ V) (hx : X ⊆ cantorRealsIn V) (hz : Hits c X Z Y) (hsub : V ⊆ N)
    (hH : H ∈ N) : ∃ ℱ ∈ N, IsCountableIn N ℱ ∧ ∀ x ∈ X, x ∈ Z ↔ ∃ T ∈ ℱ, InTreeBody x T := by
  have hm : ZFSet.omega.{u} ∈ N := omega_mem
  have hs : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have he' := hsub he.mem
  have hc' := hsub hc
  let P (m s : ZFSet.{u}) := ∀ i ∈ H, ∀ t ∈ rndBinSeqs.{u},
    ZFSet.pair (apply c (ZFSet.pair m ∅)) t ∈ pos e i → ¬ t ⊆ s
  have hp : Definable2 N P := by unfold P pos pairFst; zfdef
  obtain ⟨F, hf, hfn, hval⟩ := exists_selector_of_definable hm (powersetIn_mem hs)
    (P := fun m T ↦ ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ P m s)
    (by zfdef [hp]) fun m hmw ↦ by
      have hm' := trans hm hmw
      exact ⟨ZFSet.sep (P m) rndBinSeqs, (mem_powersetIn hs).mpr
        ⟨sep_mem_of_definable (by zfdef [hp]) hs, ZFSet.sep_subset⟩,
        fun s hst ↦ by simp [ZFSet.mem_sep, hst]⟩
  refine ⟨ran F, ran_mem hf, hasInjectionIn_ran_of_func hm hf hfn, fun x hxx ↦ ⟨?_, ?_⟩⟩
  · intro hxin
    obtain ⟨i, hi, m, hm', hix⟩ := negative he ho hg hr hc h0 hy hxx (hz.inside _ hxx hxin)
    refine ⟨_, apply_mem_ran_of_isFunc hfn hm', fun s hst hsx ↦ (hval m hm' _ hst).mpr ?_⟩
    intro j hj t ht hjt hts
    obtain ⟨l, hl, hli, hlj⟩ := hg.dir _ hi _ hj
    have hpos := ((ho.le _ (hg.sub hl) _ (hg.sub hj)).mp hlj).1 hjt
    have hneg := ((ho.le _ (hg.sub hl) _ (hg.sub hi)).mp hli).2 hix
    exact (he.parts (hg.sub hl)).2.2 _ (hr.val hm' h0) _ ht hpos _ hneg fun _ a ↦ hsx (hts a)
  · rintro ⟨T, hT, hbody⟩
    obtain ⟨m, hmT⟩ := mem_ran.mp hT
    have hm' := (ZFSet.pair_mem_prod.mp (hfn.1 hmT)).1
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hfn) hmT
    by_contra hxo
    obtain ⟨i, hi, s, hst, hsx, his⟩ := positive he ho hg hx hxx (hr.val hm' h0)
      (hz.outside _ hxx hxo _ hm')
    exact (hval m hm' _ hst).mp (hbody _ hst hsx) _ hi s hst his fun _ a ↦ a

end TopologyByExample.Forcing.DiagonalQ
