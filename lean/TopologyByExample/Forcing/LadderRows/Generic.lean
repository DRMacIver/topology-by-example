/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Poset
public import TopologyByExample.Forcing.Layer014
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The generic uniformising functions

Let `H` be a generic filter of the poset uniformising a ladder system. For each colouring `f` of
the ground model the values which the conditions in `H` give at `f` form a function from `ω₁` to
`ω`, which agrees with `f` at almost all points of each ladder.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel

/-- The function `u` on `ω₁` agrees with the colouring `f` at almost all points of each ladder. -/
def Agrees (E L f u : ZFSet.{u}) : Prop :=
  ∀ d ∈ E, ∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ y ∈ d, tri d n y ∈ L →
    ∀ k ∈ ZFSet.omega.{u}, tri d n k ∈ f → ZFSet.pair y k ∈ u

variable {N : CTM.{u}} {E L f : ZFSet.{u}}

/-- **The generic uniformising function** for a colouring of the ground model. -/
theorem System.exists_agrees (S : System N.carrier E L) (hf : f ∈ N.carrier)
    (hfc : Colour (aleph1In N.carrier) f) {H : Set ZFSet.{u}}
    (hH : IsGeneric (ladderPoset N.carrier (param (aleph1In N.carrier) E L)) H) :
    ∃ u ∈ (N.extend _ hH).carrier, ZFSet.IsFunc (aleph1In N.carrier) ZFSet.omega u ∧
      Agrees E L f u := by
  let P := ladderPoset N.carrier (param (aleph1In N.carrier) E L)
  have : TransitiveModel (N.extend _ hH).carrier := (N.extend _ hH).model
  have hs : N.carrier ⊆ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have hw : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  let g := genericSet P H
  have hg : g ∈ (N.extend _ hH).carrier := genericSet_mem_genericExtension P hH.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ H := mem_genericSet hH.subset
  -- every initial segment is in the domain of a condition
  have hdef {β : ZFSet.{u}} (hβ : β ∈ aleph1In N.carrier) : ∃ p ∈ H, ∀ y ∈ β, Def p f y := by
    have hD : ZFSet.sep (fun r ↦ ∀ y ∈ β, Def r f y) P.P ∈ N.carrier :=
      sep_mem_of_definable (((PureDelta0.ball 1 (pureDelta0_def 4 1 3 0)).toDefinable1
        (M := N.carrier) [β, f, ZFSet.omega] (by
          simp [trans hw hβ, hf, omega_mem (M := N.carrier)])).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
    obtain ⟨p, hp, hpD⟩ := hH.meets_dense _ hD fun r hr ↦ by
      obtain ⟨q, hq, hd⟩ := S.exists_le (Φ := {f}) hr (singleton_mem hf)
        (CccPrecaliber.isCountableIn_of_finite (singleton_mem hf) (by simp))
        (fun g hg ↦ ZFSet.mem_singleton.mp hg ▸ hfc) hβ
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, hd f (ZFSet.mem_singleton.mpr rfl)⟩, hq⟩
    exact ⟨p, hp, (ZFSet.mem_sep.mp hpD).2⟩
  let u := ZFSet.sep (fun z ↦ ∃ p ∈ g, ZFSet.pair f z ∈ p)
    (ZFSet.prod (aleph1In N.carrier) ZFSet.omega)
  have hu : u ∈ (N.extend _ hH).carrier := sep_mem_of_definable
    (((PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)).toDefinable1 (M := (N.extend _ hH).carrier)
      [g, f] (by simp [hg, hs hf])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem (hs hw) omega_mem)
  have hum {y k : ZFSet.{u}} : ZFSet.pair y k ∈ u ↔ (y ∈ aleph1In N.carrier ∧ k ∈ ZFSet.omega) ∧
      ∃ p ∈ H, cell f y k ∈ p := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact and_congr_right fun _ ↦ exists_congr fun p ↦ and_congr_left fun _ ↦ hgm
  have hgood {p : ZFSet.{u}} (hp : p ∈ H) := (S.mem_conds.mp (hH.subset hp)).2.1
  refine ⟨u, hu, ⟨ZFSet.sep_subset, fun y hy ↦ ?_⟩, fun d hd ↦ ?_⟩
  · obtain ⟨p, hp, h⟩ := hdef (IndependentSplitting.succ_mem_aleph1 hy)
    obtain ⟨k, hk, hc⟩ := h y (ZFSet.mem_insert _ _)
    refine ⟨k, hum.mpr ⟨⟨hy, hk⟩, p, hp, hc⟩, fun k' h' ↦ ?_⟩
    obtain ⟨⟨-, hk'⟩, p', hp', hc'⟩ := hum.mp h'
    obtain ⟨r, hr, hrp, hrp'⟩ := hH.directed hp hp'
    exact (hgood hr).uniq f y hy k' hk' k hk ((le_iff.mp hrp').2.2 hc') ((le_iff.mp hrp).2.2 hc)
  · have hd1 := S.sub hd
    obtain ⟨p, hp, h⟩ := hdef hd1
    obtain ⟨y₀, hy₀, -⟩ := S.total d hd 0
    obtain ⟨m, hm, hh⟩ := (hgood hp).guess f d hd ⟨y₀, hy₀, h y₀ hy₀⟩ h
    exact ⟨m, hm, fun n hn hmn y hy hyL k hk hfk ↦ hum.mpr
      ⟨⟨isOrdinal_aleph1In.isTransitive _ hd1 hy, hk⟩, p, hp, hh n hn hmn y hy hyL k hk hfk⟩⟩

end TopologyByExample.Forcing.LadderPoset
