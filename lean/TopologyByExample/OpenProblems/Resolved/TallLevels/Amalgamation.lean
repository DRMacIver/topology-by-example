/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Glue

/-!
# Amalgamation of two labelled orders

For points both in the second copy, the meet in the second
copy is also a meet in the union. When either point belongs
to the first copy, all common predecessors lie in that copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {K p q A k x y z : ZFSet.{u}}

namespace Copies

variable (h : Copies K p q A k)
include h

theorem glb (e : Rel (glue p q A k) z x) (f : Rel (glue p q A k) z y) :
    ∃ b ∈ K, Rel (glue p q A k) b x ∧ Rel (glue p q A k) b y ∧ ∀ w ∈ K,
      Rel (glue p q A k) w x → Rel (glue p q A k) w y → Rel (glue p q A k) w b := by
  have hx := (glue_iff.mp e).2.1
  have hy := (glue_iff.mp f).2.1
  by_cases hxy : x ∈ dom q ∧ y ∈ dom q
  · have hq := h.end_right
    obtain ⟨d, _, hd, hd', _⟩ := hq.2 _ hxy.1 _ hxy.2 z (h.sub (glue_iff.mp e).1) e f
    obtain ⟨b, hb, hb', hu⟩ := h.second.glb hd hd'
    refine ⟨b, (h.second.ends hb).1, hq.up hb, hq.up hb', fun w hw hwx hwy ↦ ?_⟩
    obtain ⟨a, _, ha, ha', hv⟩ := hq.2 _ hxy.1 _ hxy.2 w hw hwx hwy
    exact h.chain hv (hq.up (hu a ha ha'))
  obtain ⟨a, ha, ea⟩ := h.get hx
  obtain ⟨b, hb, eb⟩ := h.get hy
  have iff_left {w} : Rel (glue p q A k) w x ∧ Rel (glue p q A k) w y ↔
      Rel p w a ∧ Rel p w b := by
    constructor
    · rintro ⟨h₁, h₂⟩
      have hw : w ∈ dom p := by
        by_contra hn
        exact hxy ⟨(mem_union.mp hx).resolve_left (mt (glue_iff.mp h₁).2.2.2 hn),
          (mem_union.mp hy).resolve_left (mt (glue_iff.mp h₂).2.2.2 hn)⟩
      rw [← h.left w hw a ha, ← h.left w hw b hb, ea, eb]
      exact ⟨(glue_iff.mp h₁).2.2.1, (glue_iff.mp h₂).2.2.1⟩
    rintro ⟨h₁, h₂⟩
    have hw := h₁.mem
    rw [← h.left w hw a ha, ea] at h₁
    rw [← h.left w hw b hb, eb] at h₂
    exact ⟨glue_iff.mpr ⟨mem_union.mpr (.inl hw), hx, h₁, fun _ ↦ hw⟩,
      glue_iff.mpr ⟨mem_union.mpr (.inl hw), hy, h₂, fun _ ↦ hw⟩⟩
  obtain ⟨hz, hz'⟩ := iff_left.mp ⟨e, f⟩
  obtain ⟨t, ht, ht', hu⟩ := h.first.glb hz hz'
  obtain ⟨h₁, h₂⟩ := iff_left.mpr ⟨ht, ht'⟩
  refine ⟨t, (h.first.ends ht).1, h₁, h₂, fun w _ hwx hwy ↦ ?_⟩
  obtain ⟨hw, hw'⟩ := iff_left.mp ⟨hwx, hwy⟩
  exact h.end_left.up (hu w hw hw')

theorem shape (ho : K.IsOrdinal) : Shape K (glue p q A k) := by
  refine ⟨?_, fun x _ y _ e ↦ ⟨h.ordered ho e, h.loop (glue_iff.mp e).1,
    h.loop (glue_iff.mp e).2.1⟩, fun _ _ _ _ _ _ ↦ h.chain, fun _ _ _ _ _ _ ↦ h.glb⟩
  intro t ht
  obtain ⟨a, ha, b, hb, rfl, _⟩ := mem_pairSep.mp ht
  exact pair_mem_prod.mpr ⟨h.sub ha, h.sub hb⟩

end Copies

theorem Params.compat (c : Params M) (hp : p ∈ c.pool) (hq : q ∈ c.pool)
    (ha : A ∈ M) (hk : k ∈ M) (h : Copies c.K p q A k) : c.poset.Compat p q := by
  have hr := glue_mem (c.obj hp) (c.obj hq) ha hk
  have hd := dom_mem (c.obj hp)
  have he := dom_mem (c.obj hq)
  have hu := c.small_union hd he (c.size hp) (c.size hq)
  have hm := c.mem_pool.mpr ⟨hr, h.shape c.ord,
    c.small_sub (dom_mem hr) (union_mem hd he) dom_glue hu⟩
  exact ⟨_, hm, c.le_iff.mpr ⟨hm, hp, h.end_left⟩, c.le_iff.mpr ⟨hm, hq, h.end_right⟩⟩

end TopologyByExample.Forcing.TallOrder
