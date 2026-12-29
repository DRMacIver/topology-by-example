/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Kernel

/-!
# Restriction of the attainable limits by a closed set

A closed set meeting every closure at an ultrafilter meets their
intersection. When this fails, the same avoidance holds throughout
a neighbourhood of the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Decisions

variable (h : Decisions V T R k I δ L) (S : PointSetting V R k I)
  (hT : T.Good V) (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ)
  {C : ZFSet.{u}}

include h S hT hδ h0

/-- Every closed set meeting the closure of the values for each test at `ξ`
meets the kernel there. -/
theorem meet (hξ : ξ ∈ aleph1In V) (hC : C ∈ V) (hc : T.Closed C)
    (hm : ∀ α ∈ δ, ∀ W ∈ realsIn V, Inside V R k ξ W → ∃ x ∈ C, Approaches T L α W x) :
    ∃ x ∈ C, x ∈ kernel V T R k δ L ξ := by
  have hK := hT.k_mem
  have hd := trans aleph1In_mem hδ
  have hξV := trans aleph1In_mem hξ
  have hw := realsIn_mem (V := V)
  let F := ZFSet.sep (fun D ↦ ∃ α ∈ δ, ∃ W ∈ realsIn V, Inside V R k ξ W ∧
    ∀ x ∈ T.K, x ∈ D ↔ Approaches T L α W x) (powersetIn V T.K)
  have hF : F ∈ V := sep_mem_of_definable
    (by zfdef [S.definable_inside, h.def_approaches hT]) (powersetIn_mem hK)
  have hf (α) (hα : α ∈ δ) (W) (hW : W ∈ realsIn V) (hi : Inside V R k ξ W) :
      T.closure (values T L α W) ∈ F := by
    have hv := h.values_mem hT (trans hd hα) hW
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hK).mpr
      ⟨Space.closure_mem hT.toInternal hv, ZFSet.sep_subset⟩, α, hα, W, hW, hi,
      fun x hx ↦ by rw [Space.mem_closure, and_iff_right hx, approaches_iff]⟩
  have rep D (hD : D ∈ F) : ∃ α ∈ δ, ∃ W ∈ realsIn V, Inside V R k ξ W ∧
      D = T.closure (values T L α W) := by
    obtain ⟨hs, α, hα, W, hW, hi, he⟩ := ZFSet.mem_sep.mp hD
    refine ⟨α, hα, W, hW, hi, ?_⟩
    ext x
    rw [Space.mem_closure, ← approaches_iff]
    exact ⟨fun hx ↦ ⟨((mem_powersetIn hK).mp hs).2 hx,
      (he x (((mem_powersetIn hK).mp hs).2 hx)).mp hx⟩,
      fun ⟨hx, hh⟩ ↦ (he x hx).mpr hh⟩
  have mono {a b U W : ZFSet.{u}} (ha : a ∈ δ) (hb : b ∈ δ) (hab : a ⊆ b)
      (hU : U ∈ realsIn V) (hW : W ∈ realsIn V) (hs : U ⊆ W) :
      T.closure (values T L b U) ⊆ T.closure (values T L a W) := by
    intro t ht
    obtain ⟨ht, had⟩ := Space.mem_closure.mp ht
    refine Space.mem_closure.mpr ⟨ht, had.mono fun y hy ↦ ?_⟩
    obtain ⟨hy, hL⟩ := ZFSet.mem_sep.mp hy
    exact ZFSet.mem_sep.mpr ⟨hy, h.mono a ha b hb hab U hU W hW
      (fun η _ _ hη ↦ S.up hη hW hs) y hy hL⟩
  have hclosed D (hD : D ∈ F) : T.Closed D := by
    obtain ⟨_, _, _, _, _, rfl⟩ := rep D hD
    exact Space.closed_closure _ _
  have hdir D (hD : D ∈ F) E (hE : E ∈ F) : ∃ J ∈ F, J ⊆ D ∧ J ⊆ E := by
    obtain ⟨a, ha, W, hW, hi, rfl⟩ := rep D hD
    obtain ⟨b, hb, U, hU, hj, rfl⟩ := rep E hE
    have ho := isOrdinal_aleph1In.mem hδ
    obtain ⟨c, hc, hac, hbc⟩ : ∃ c ∈ δ, a ⊆ c ∧ b ⊆ c := by
      rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with h | rfl | h
      exacts [⟨b, hb, (ho.mem hb).isTransitive _ h, subset_rfl⟩,
        ⟨a, ha, subset_rfl, subset_rfl⟩, ⟨a, ha, subset_rfl, (ho.mem ha).isTransitive _ h⟩]
    have hi' := inter_reals hW hU
    exact ⟨_, hf c hc _ hi' (S.inside_inter hW hU hi hj),
      mono ha hc hac hi' hW fun _ hx ↦ (ZFSet.mem_inter.mp hx).1,
      mono hb hc hbc hi' hU fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩
  obtain ⟨t, ht, hh⟩ := Space.directed_compact hT hC hc hF hclosed
    ⟨_, hf ∅ h0 _ omega_reals (inside_omega S hξ)⟩ hdir fun D hD ↦ by
      obtain ⟨α, hα, W, hW, hi, rfl⟩ := rep D hD
      obtain ⟨x, hx, had⟩ := hm α hα W hW hi
      exact ⟨x, hx, Space.mem_closure.mpr ⟨hc.1 hx, approaches_iff.mp had⟩⟩
  exact ⟨t, ht, mem_kernel.mpr ⟨hc.1 ht, fun α hα W hW hi ↦ approaches_iff.mpr
    (Space.mem_closure.mp (hh _ (hf α hα W hW hi))).2⟩⟩

/-- The attainable limits form a nonempty compact set at each point in the
intersection of the initial levels. -/
theorem nonempty (hξ : ξ ∈ aleph1In V) (he : Early I δ ξ) :
    ∃ t, t ∈ kernel V T R k δ L ξ := by
  obtain ⟨t, -, ht⟩ := h.meet S hT hδ h0 hξ hT.k_mem T.closed_K fun α hα W hW hi ↦ by
    obtain ⟨x, hx, hL⟩ := h.available α hα ξ hξ he W hW hi
    exact ⟨x, hT.x_sub hx, fun b _ hxb ↦ ⟨x, hx, hxb, hL⟩⟩
  exact ⟨t, ht⟩

/-- Missing a closed set persists on a neighbourhood. -/
theorem miss (hξ : ξ ∈ aleph1In V) (hC : C ∈ V) (hc : T.Closed C)
    (hm : ∀ x ∈ kernel V T R k δ L ξ, x ∉ C) :
    ∃ U ∈ realsIn V, Inside V R k ξ U ∧
      ∀ η, In k η U → ∀ x ∈ kernel V T R k δ L η, x ∉ C := by
  have hn : ¬ ∀ α ∈ δ, ∀ W ∈ realsIn V, Inside V R k ξ W →
      ∃ x ∈ C, Approaches T L α W x := by
    intro hh
    obtain ⟨x, hx, h⟩ := h.meet S hT hδ h0 hξ hC hc hh
    exact hm x h hx
  push Not at hn
  obtain ⟨α, hα, W, hW, hi, hh⟩ := hn
  obtain ⟨U, hU, hu, hm⟩ := shrink_inside S hW hi
  exact ⟨U, hU, hu, fun η hη x hx hxc ↦ hh x hxc ((mem_kernel.mp hx).2 α hα W hW (hm η hη))⟩

end Decisions

end TopologyByExample.Forcing.Tracked
