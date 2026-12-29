/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Courses

/-!
# Keeping the row system at limits

Reflect an escaping family to a limit stage. If this is an earlier
stage, the approximation read there already escapes. Its countable
reduction at that stage still escapes by preservation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {N : ZFSet.{u} → CTM.{u}} {H : ZFSet.{u} → ZFSet.{u}} {d b : ZFSet.{u}}

private theorem larger (hl : IsLimitOrdinal b) {x y : ZFSet.{u}} (hx : x ∈ b) (hy : y ∈ b) :
    ∃ a ∈ b, x ∈ a ∧ y ∈ a := by
  rcases (hl.1.mem hx).mem_trichotomous (hl.1.mem hy) with h | rfl | h
  · exact ⟨_, hl.2.2 y hy, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
  · exact ⟨_, hl.2.2 x hx, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
  exact ⟨_, hl.2.2 x hx, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩

namespace Course

variable (h : Course N H d) (hb : b ∈ insert d d) (hl : IsLimitOrdinal b)
  (ih : ∀ x ∈ b, Holds N H x)

include h hb hl ih

private theorem limit_rows : Rows (N b).carrier b (H b) := by
  refine rows_limit (h.low _ hb) fun x hx y hy ↦ ?_
  obtain ⟨a, ha, hxa, hya⟩ := larger hl hx hy
  exact ⟨a, hl.1.mem ha, hl.1.isTransitive _ ha, hxa, hya,
    (h.same _ hb _ ha).rows (hl.1.mem ha) (h.mono _ hb _ ha) (ih a ha).rows⟩

private theorem limit_keep (a) (ha : a ∈ b) (A) (hA : A ∈ (N a).carrier)
    (hpet : Petals a A) (he : Escapes a (H a) A) : Escapes b (H b) A := by
  intro F hf hfin
  have hfm := mem_of_mem_finSubsetsIn (h.stage _ hb)
    (mem_finSubsetsIn_of_finite (h.stage _ hb) hfin hf)
  obtain ⟨x, hx, hfx⟩ := exists_bound_finite_subset_limit hl.1 hl.2.1 hl.2.2 hf
    (isFiniteIn_of_finite hfm hfin)
  obtain ⟨y, hy, hxy, hay⟩ := larger hl hx ha
  have hv := (ih y hy).keep a hay A hA hpet he
  exact (h.same _ hb _ hy).escapes (hpet.mono ((hl.1.mem hy).isTransitive _ hay))
    hv F (hfx.trans ((hl.1.mem hy).isTransitive _ hxy)) hfin

private theorem special_before (x) (hx : x ∈ b) : ∃ c ∈ (N b).carrier, Special x (H b) c := by
  have hi := hl.2.2 x hx
  obtain ⟨c, hc, hs⟩ := (ih _ hi).special fun h ↦ ZFSet.mem_irrefl _
    (h.2.2 _ (ZFSet.mem_insert x x))
  have ht : Same x (H (insert x x)) (H b) :=
    fun _ hy _ hz ↦ h.same _ hb _ hi _ (ZFSet.mem_insert_of_mem _ hy) _
      (ZFSet.mem_insert_of_mem _ hz)
  exact ⟨c, h.mono _ hb _ hi hc, ht.special (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hs⟩

private theorem limit_tight : Tight (N b).carrier b (H b) := by
  intro A hA hpet he
  obtain ⟨R, hr, ha, hread⟩ := h.traces b hb hl A hA hpet
  obtain ⟨a, hal, hab, B, hB, hba, hc, hbe, ht⟩ := reflect (h.stage _ hb) (h.mem _ hb)
    hl (h.low _ hb) (h.special_before hb hl ih) hA hpet he hr ha
  rcases hal.1.mem_trichotomous hl.1 with hlt | rfl | hgt
  · obtain ⟨C, hm, hp, hs, hin⟩ := hread a hlt hal
    have he' : Escapes a (H b) C := by
      intro F hf hfin
      obtain ⟨p, hp, hmiss⟩ := hbe F hf hfin
      obtain ⟨x, hx, hpx⟩ := ht _ hp
      exact ⟨p, hin _ (hba hp) x hx hpx, hmiss⟩
    obtain ⟨D, hd, hdc, hcnt, hde⟩ := (ih a hlt).tight C hm hp
      ((h.same _ hb a hlt).symm.escapes hp he')
    have hsub := h.mono _ hb _ hlt
    exact ⟨D, hsub hd, hdc.trans hs, hcnt.mono hsub, h.limit_keep hb hl ih a hlt D hd
      (fun _ h ↦ hp _ (hdc h)) hde⟩
  · exact ⟨B, hB, hba, hc, hbe⟩
  exact (ZFSet.mem_irrefl _ (hab hgt)).elim

omit hl ih in
/-- The construction up to any stage of a course is sound and preserves escape. -/
theorem holds : Holds N H b := by
  induction b using ZFSet.inductionOn with
  | _ b ih =>
  by_cases h0 : b = ∅
  · subst b
    exact Holds.zero _ _
  by_cases hs : ∀ x ∈ b, insert x x ∈ b
  · have hl : IsLimitOrdinal b := ⟨h.ordinal hb, h0, hs⟩
    have hprev : ∀ x ∈ b, Holds N H x := fun x hx ↦
      ih x hx (ZFSet.mem_insert_of_mem _ (h.before hb hx))
    exact ⟨⟨h.limit_rows hb hl hprev, h.limit_tight hb hl hprev, fun hn ↦ (hn hl).elim⟩,
      h.limit_keep hb hl hprev⟩
  push Not at hs
  obtain ⟨x, hx, hn⟩ := hs
  have hprev := ih x hx (ZFSet.mem_insert_of_mem _ (h.before hb hx))
  obtain rfl := eq_succ_of_notMem (h.ordinal hb) hx hn
  exact h.successor hb hprev

end Course

end TopologyByExample.Forcing.DowCompacta
