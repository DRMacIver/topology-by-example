/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Tail

/-!
# Refining in the tail

An old dense requirement stays dense above the generic prefix.
Refine a condition of the filter after projecting to the prefix,
meet the requirement in the ground forcing, then copy the new
prefix back into an extension of the original filter condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a p q r : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem attach (h : Run M D B) (ha : a ∈ aleph2In M.carrier) (hp : p ∈ h.order.P)
    (hq : q ∈ h.order.P) (hs : part M.carrier p a ⊆ q) :
    p ∪ part M.carrier q a ∈ h.order.P := by
  have hf := sub_function (h.legal.mp hq).fn (union_inside hs (part_sub (V := M.carrier) (a := a)))
  exact h.legal.mpr ((h.legal.mp hp).union (h.legal.mp (h.shorter ha hq))
    (compat_part (h.legal.mp hp).fn (h.prefix_legal ha hq).sub hf))

theorem refine_tail (h : Run M D B) (hG : IsGeneric h.order G) (ha : a ∈ aleph2In M.carrier)
    (hr : r ∈ h.tail G a p) {R : ZFSet.{u} → Prop} (hR : Definable1 M.carrier R)
    (hd : ∀ s ∈ h.order.P, p ⊆ s → ∃ t ∈ h.order.P, s ⊆ t ∧ R t) :
    ∃ t ∈ h.tail G a p, r ⊆ t ∧ R t := by
  obtain ⟨hrp, hpr, hrg⟩ := (h.mem_tail hG).mp hr
  have ham := trans aleph2In_mem ha
  have hpm := h.order.P_mem
  have hrm := trans hpm hrp
  obtain ⟨g, hg, t, ht, hrt, hR', htg⟩ := hG.meets_of_refinements
    (F := fun g ↦ ∃ t ∈ h.order.P, r ⊆ t ∧ R t ∧ part M.carrier t a ⊆ g)
    (by unfold part; zfdef [hR]) fun s hs ↦ by
      obtain ⟨u, hu, hsu, hru⟩ := h.combine hG hs hrg
      have hup := hG.subset hu
      obtain ⟨t, ht, hrt, hRt⟩ := hd _ (h.attach ha hrp hup hru)
        (fun _ hx ↦ left_union _ _ (hpr hx))
      have ht' := h.attach ha hup ht fun _ hx ↦ hrt (right_union _ _ hx)
      exact ⟨_, ht', h.le.mpr ⟨ht', hG.subset hs, fun _ hx ↦ left_union _ _ (hsu hx)⟩,
        t, ht, fun _ hx ↦ hrt (left_union _ _ hx), hRt, right_union _ _⟩
  have htp := h.shorter ha ht
  exact ⟨t, (h.mem_tail hG).mpr ⟨ht, fun _ hx ↦ hrt (hpr hx),
    hG.upward hg htp (h.le.mpr ⟨hG.subset hg, htp, htg⟩)⟩, hrt, hR'⟩

end Run

end TopologyByExample.Forcing.VariableLadders
