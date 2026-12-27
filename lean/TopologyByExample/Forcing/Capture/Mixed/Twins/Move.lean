/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Twins.Bridge
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Paths

/-!
# Transporting protection along the isomorphism

A mark threatens a path exactly when the corresponding mark threatens
the corresponding path. This gives the required correspondence of
pools and their fusion schedules.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open ProperIteration

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

namespace Twin

variable (J₀ : Twin P A θ K₁ K₂ h)
include J₀

/-- Comparison of a mark and a path is transported. -/
theorem node_le (hc : c ∈ nodes V) (hk : c ∈ K₁) (hd : Lift h d e) :
    NodeLe c d ↔ NodeLe (apply h c) e := by
  obtain ⟨T, _, x, _, rfl⟩ := mem_nodes.mp hc
  obtain ⟨S, y, rfl, hs, rfl⟩ := (lift_iff J₀.toIsoPair).mp hd
  rw [J₀.node hc hk, nodeLe_pair, nodeLe_pair]
  exact and_congr_left' ⟨congrArg (apply h), J₀.inj (J₀.model₁.unpair hk).1 hs⟩

/-- The finite protections correspond for each pair of conditions. -/
theorem clear (hp : p ∈ conditions P A) (hk : p ∈ K₁) (hb : Along h B C) :
    Clear p B ↔ Clear (apply h p) C := by
  obtain ⟨a, F, rfl⟩ := unpack hp
  have hcond := (pack_mem J₀.family).mp hp
  have hak := (J₀.model₁.unpair (J₀.model₁.unpair hk).2).1
  have hs := J₀.model₁.countable_subset hak hcond.small
  rw [J₀.map_pack hp hk, clear_pack, clear_pack]
  constructor
  · intro hf e he u hu
    obtain ⟨d, hd, hde⟩ := hb.2 _ he
    obtain ⟨c, hc, rfl⟩ := (J₀.mem_image hak hcond.small).mp hu
    exact fun h ↦ hf _ hd _ hc ((J₀.node_le (hcond.nodes hc) (hs hc) hde).mpr h)
  intro hf d hd c hc
  obtain ⟨e, he, hde⟩ := hb.1 _ hd
  exact fun h ↦ hf _ he _ ((J₀.mem_iff (hs hc) hak).mp hc)
    ((J₀.node_le (hcond.nodes hc) (hs hc) hde).mp h)

/-- Conditions and path pools of the two models correspond. -/
theorem bridge : Bridge V (conditions P A ∩ K₁) (conditions P A ∩ K₂)
    (branches V A K₁) (branches V A K₂) h := by
  have hx := branches_mem J₀.family J₀.model₁
  have hy := branches_mem J₀.family J₀.model₂
  have hv := conditions_mem P J₀.family
  refine ⟨J₀.map_mem, inter_mem hv J₀.left.1, inter_mem hv J₀.right.1, hx, hy, ?_, ?_,
    fun _ h ↦ along_image J₀.toIsoPair hx hy (fun _ hd ↦ J₀.branch hd) h,
    fun _ h ↦ along_preimage J₀.toIsoPair hx hy (fun _ hd ↦ J₀.branch_back hd) h,
    fun _ _ _ _ hb hd ↦ hb.subset hd J₀.toIsoPair, ?_, ?_⟩
  · intro p hp
    obtain ⟨hc, hk⟩ := ZFSet.mem_inter.mp hp
    exact ZFSet.mem_inter.mpr ⟨(J₀.condition hk).mpr hc, J₀.image hk⟩
  · intro q hq
    obtain ⟨hc, hk⟩ := ZFSet.mem_inter.mp hq
    obtain ⟨p, hp, rfl⟩ := J₀.preimage hk
    exact ⟨p, ZFSet.mem_inter.mpr ⟨(J₀.condition hp).mp hc, hp⟩, rfl⟩
  · intro p hp q hq
    exact J₀.further (ZFSet.mem_inter.mp hp).2 (ZFSet.mem_inter.mp hq).2
  intro p hp B C hb
  obtain ⟨hc, hk⟩ := ZFSet.mem_inter.mp hp
  exact J₀.clear hc hk hb

end Twin

end TopologyByExample.Forcing.CaptureMarks
