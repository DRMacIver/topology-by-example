/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Tags
public import TopologyByExample.Forcing.HechlerIteration.Centring
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Elements

/-!
# The orbit coding orders are σ-centred

The finite colours give directed classes, since the unions of two conditions
of the same colour have that colour again. The colour classes are definable
using the tables of signs and initial segments in the current model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open FSFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {O C E R X W g h p q : ZFSet.{u}}

theorem pos_mem (he : E ∈ V) (hp : p ∈ V) : pos E p ∈ V :=
  sUnion_mem (dom_mem (singleton_mem (apply_mem he hp)))

theorem neg_mem (he : E ∈ V) (hp : p ∈ V) : neg E p ∈ V :=
  sUnion_mem (ran_mem (singleton_mem (apply_mem he hp)))

theorem definable_picks (ho : O ∈ V) (hc : C ∈ V) (hr : R ∈ V) :
    Definable3 V (Picks O C R) := by
  have ht := definable_together ho hc hr
  unfold Picks
  zfdef [ht]

theorem definable_bans (ho : O ∈ V) (hc : C ∈ V) (hr : R ∈ V) (hx : X ∈ V) :
    Definable3 V (Bans O C R X) := by
  have ht := definable_together ho hc hr
  unfold Bans Sign Branch
  zfdef [ht]

theorem Order.centring (hw : Order O C E R X W) (ht : Table O C E)
    (ho : O = aleph1In V) (hc : C ∈ V) (he : E ∈ V) (hr : R ∈ V) (hx : X ∈ V)
    (hi : HasInjectionIn V C O) : ∃ I D, IsCentring V O W I D := by
  have hO : O ∈ V := ho.symm ▸ aleph1In_mem
  obtain ⟨L, hL, hl⟩ := exists_labels hO hc hr hi ht.blocks
  obtain ⟨x, i, A, hd⟩ := Avoid.exists_codes (N := V)
  let P (s p : ZFSet.{u}) := Paint O C R X L A s (pos E p) (neg E p)
  have hp : Definable2 V P := by
    have ha := hd.B_mem
    have h₁ := definable_picks hO hc hr
    have h₂ := definable_bans hO hc hr hx
    unfold P Paint Selects pos neg pairFst pairSnd
    zfdef [h₁, h₂]
  have hn : ZFSet.omega.{u} ∈ V := omega_mem
  have hk := prod_mem hn hn
  refine ⟨_, _, finSubsetsIn_mem hk, pairSep_mem hp (finSubsetsIn_mem hk) hO,
    isCountableIn_finSubsetsIn hk (isCountableIn_prod hn hn isCountableIn_omega
      isCountableIn_omega), fun p hp ↦ ?_, fun s hs ↦ ?_, ?_⟩
  · obtain ⟨s, hs, e⟩ := exists_paint (ht.left _ hp) (ht.right _ hp) hl ho hd X
    exact ⟨s, hs, pair_mem_pairSep.mpr ⟨hs, hp, e⟩⟩
  · refine ⟨_, ht.zero, pair_mem_pairSep.mpr ⟨hs, ht.zero, ?_⟩⟩
    unfold P
    rw [ht.first, ht.second]
    exact fun _ _ _ _ ↦ ⟨fun h ↦ (not_picks_empty h).elim, fun _ h ↦ (not_bans_empty h).elim⟩
  intro s hs p hp q hq h₁ h₂
  obtain ⟨r, hr, ha, hb⟩ := ht.all _ _
    ((ht.left _ hp).union (ht.left _ hq)) ((ht.right _ hp).union (ht.right _ hq))
  obtain ⟨hc, h₃, h₄⟩ := Paint.union (pair_mem_pairSep.mp h₁).2.2 (pair_mem_pairSep.mp h₂).2.2
  rw [← ha, ← hb] at hc h₃ h₄
  exact ⟨r, hr, pair_mem_pairSep.mpr ⟨hs, hr, hc⟩, (hw r hr p hp).mpr h₃, (hw r hr q hq).mpr h₄⟩

end TopologyByExample.Forcing.MixedTower.Orbit
