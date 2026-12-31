/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitSplit.Conditions
public import TopologyByExample.Forcing.OrbitShield.Guard
import TopologyByExample.Forcing.Poset.Inclusion

/-!
# A guarded order for separation

The ground labels certify compatibility. When both pairs are valid, the two
agreement tests exclude all new conflicts on the designated set, so taking the
two unions gives a common extension. An invalid pair is equivalent to the top.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitSplit

open TransitiveModel OrbitShield

variable {V M : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel M]
  {U T X Y c p q : ZFSet.{u}}

private theorem no_cross (hp : Valid X Y c p) (hq : Valid X Y c q)
    (ha : Agrees X Y c p q) {m : ZFSet.{u}} (hm : m ∈ c)
    (hx : m ∈ apply X p) (hy : m ∈ apply Y q) : False :=
  (ha m hm hx hy).elim (fun h ↦ hq m hm h hy) (hp m hm hx)

private theorem Labels.common (h : Labels V U T X Y)
    (hp : p ∈ aleph1In V) (hq : q ∈ aleph1In V)
    (hpq : Agrees X Y c p q) (hqp : Agrees X Y c q p) :
    ∃ r ∈ aleph1In V, Extends X Y c r p ∧ Extends X Y c r q := by
  by_cases vp : Valid X Y c p
  case neg => exact ⟨q, hq, .of_invalid vp, .refl⟩
  by_cases vq : Valid X Y c q
  case neg => exact ⟨p, hp, .refl, .of_invalid vq⟩
  obtain ⟨r, hr, hx, hy⟩ := h.onto _
    (h.left.union _ (apply_mem_codomain h.x_func hp) _ (apply_mem_codomain h.x_func hq)) _
    (h.right.union _ (apply_mem_codomain h.y_func hp) _ (apply_mem_codomain h.y_func hq))
  have vr : Valid X Y c r := by
    intro m hm hu hv
    rw [hx, ZFSet.mem_union] at hu
    rw [hy, ZFSet.mem_union] at hv
    rcases hu with hu | hu
    · exact hv.elim (vp m hm hu) (no_cross vp vq hpq hm hu)
    · exact hv.elim (no_cross vq vp hqp hm hu) (vq m hm hu)
  refine ⟨r, hr, vr.extends_of_sub ?_ ?_, vr.extends_of_sub ?_ ?_⟩
  · rw [hx]
    exact fun _ hm ↦ ZFSet.mem_union.mpr (.inl hm)
  · rw [hy]
    exact fun _ hm ↦ ZFSet.mem_union.mpr (.inl hm)
  · rw [hx]
    exact fun _ hm ↦ ZFSet.mem_union.mpr (.inr hm)
  · rw [hy]
    exact fun _ hm ↦ ZFSet.mem_union.mpr (.inr hm)

/-- The order is defined in the larger model, with a shield in the smaller one. -/
theorem Labels.exists_order (h : Labels V U T X Y) (hs : V ⊆ M) (hc : c ∈ M) :
    ∃ P : ForcingPoset M, P.P = aleph1In V ∧ P.one = ∅ ∧
      P.le = ZFSet.pairSep (Extends X Y c) (aleph1In V) (aleph1In V) ∧ Shield V c P := by
  have hx := hs h.x_mem
  have hy := hs h.y_mem
  have hd : Definable2 M (Extends X Y c) := by unfold Extends Claims Valid; zfdef
  have hw := aleph1In_mem (M := V)
  let P := ForcingPoset.ofRelation (hs hw) zero_mem_aleph1 hd
    (fun _ _ ↦ .refl) (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂) (fun _ _ ↦ h.top)
  refine ⟨P, rfl, rfl, rfl, Shield.single hw h.x_mem h.y_mem
    (isFunc_mono h.x_func h.left.sub) (isFunc_mono h.y_func h.right.sub) ?_ ?_⟩
  · intro p hp q hq
    exact (h.apart _ (apply_mem_codomain h.x_func hp) _ (apply_mem_codomain h.y_func hq)).finite
  · intro p hp q hq hpq hqp
    obtain ⟨r, hr, hrp, hrq⟩ := h.common hp hq hpq hqp
    exact ⟨r, hr, ForcingPoset.mem_relation.mpr ⟨hr, hp, hrp⟩,
      ForcingPoset.mem_relation.mpr ⟨hr, hq, hrq⟩⟩

end TopologyByExample.Forcing.OrbitSplit
