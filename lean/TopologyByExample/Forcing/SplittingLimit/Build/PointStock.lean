/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Fixed

/-!
# Supplying requests from point tests

Shrink a cylinder at one lift away from finitely many other fibres. A whole-fibre
test with this smaller cylinder yields the arbitrarily many choices required for
activation. At a point whose lift is unique the original derived-set test suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H R Q x z U B D Y F : ZFSet.{u}}

theorem avoid_finite (ha : a ∈ aleph1In V) (hb : b ∈ insert a a)
    (hu : U ∈ basic V a) (hx : Hits x U) (hf : B ∈ pool V b) :
    ∃ W ∈ basic V a, Hits x W ∧
      ∀ y, Hits y W → Hits y U ∧ (y ∩ b ≠ x ∩ b → y ∩ b ∉ B) := by
  obtain ⟨e, _, he⟩ := isCountableIn_of_mem_aleph1In ha
  have hm := trans aleph1In_mem (below_small ha hb)
  have hp : Late fun k ↦ ∀ d ∈ B, d ≠ x ∩ b → ∀ y, Hits y (disc a e x k) → y ∩ b ≠ d := by
    refine late_fin (pool_finite hm hf) fun d hd ↦ ?_
    by_cases hn : d ≠ x ∩ b
    · have hd' := subset_of_mem_finSubsetsIn (powersetIn_mem hm) hf hd
      exact (disc_separates he (below_last (isOrdinal_aleph1In.mem ha) hb)
        ((mem_powersetIn hm).mp hd').2 hn.symm).mono
        fun _ _ h _ ↦ h
    exact .of_all fun _ _ h ↦ (hn h).elim
  obtain ⟨k, hk, hh, hr⟩ := (hp.and (disc_refines (trans aleph1In_mem ha) he hu hx)).exists
  exact ⟨_, disc_mem (trans aleph1In_mem ha) he hk, hits_self,
    fun y hy ↦ ⟨hr y hy, fun hn hd ↦ hh _ hd hn y hy rfl⟩⟩

theorem Frame.derived_many (h : Frame V a H) (hb : b ∈ insert a a)
    (ht : z ∈ apply H b) (hs : D ⊆ apply H b) (hd : Derived V b D z)
    (hu : U ∈ basic V b) (hz : Hits z U) (hf : B ∈ pool V b) :
    ∃ d ∈ D, d ≠ z ∧ d ∉ B ∧ Hits d U := by
  obtain ⟨W, hw, hh, he⟩ := avoid_finite (below_small h.small hb) (last b) hu hz hf
  obtain ⟨d, hd, hn, hx⟩ := hd W hw hh
  have hy := he d hx
  rw [cut_self (h.subset hb (hs hd)), cut_self (h.subset hb ht)] at hy
  exact ⟨d, hd, hn, hy.2 hn, hy.1⟩

theorem point_seed (h : Frame V a H) (hb : b ∈ insert a a) (hd : D ∈ V)
    (hs : D ⊆ apply H b) (ht : z ∈ apply H b) (hp : Derived V b D z) :
    Seed V H (focus (fixed V b Y D) z) := by
  have hz := cut_self (h.subset hb ht)
  intro n hn U hu hh
  rw [fixed_block hn (h.bound hb hd hs)]
  simp only [fixed, low_focus, centre_focus, low_pack, hz] at hu hh ⊢
  exact ⟨D, ZFSet.mem_singleton.mpr rfl, hs, fun _ hf ↦ h.derived_many hb ht hs hp hu hh hf⟩

theorem point_stock (h : Working V a H Q R) (hb : b ∈ insert a a)
    (hd : D ∈ V) (hs : D ⊆ apply H b) (ht : z ∈ apply H b) (hp : Derived V b D z)
    (htest : Fork (apply H a) b z → ∀ U ∈ basic V a, Meets (apply H a) b z U →
      ∀ F ∈ finSubsetsIn V R, ∃ d ∈ D, d ≠ z ∧ Free (focus (fixed V b Y D) z) F d ∧
        Inside (apply H a) b d U) :
    Stock V a (apply H a) R (focus (fixed V b Y D) z) := by
  have hf := h.frame
  have hz := cut_self (hf.subset hb ht)
  let t := focus (fixed V b Y D) z
  have hl : low t = b := low_focus.trans low_pack
  have hh : high t = b := high_focus.trans high_pack
  have hc : centre t = z := by rw [centre, hl, show pin t = z from pin_focus, hz]
  by_cases hk : Fork (apply H a) b z
  · intro n hn F hF C hC htouch
    refine ⟨D, ?_, ?_, fun U hu B hB ↦ ?_⟩
    · rw [fixed_block hn (hf.bound hb hd hs)]
      exact ZFSet.mem_singleton.mpr rfl
    · rw [hl]
      exact hf.visible hb hs
    rw [hl] at hB
    obtain ⟨x, hx, he, hg⟩ := htouch U hu
    rw [hh, pin_focus] at he
    obtain ⟨W, hw, hW, h'⟩ := avoid_finite hf.small hb
      (subset_of_mem_finSubsetsIn (basic_mem hf.am) hC hu) hg hB
    obtain ⟨d, hD, hne, hfree, hi⟩ := htest hk _ hw ⟨x, hx, he, hW⟩ F hF
    obtain ⟨y, hy, hy'⟩ := hf.project hb (hs hD)
    rw [hl, hc]
    have havoid := (h' _ (hi y hy hy')).2
    rw [hy', he] at havoid
    exact ⟨d, hD, hne, havoid hne, hfree, fun y hy he ↦ (h' y (hi y hy he)).1⟩
  have ht' : Present a H t := by
    rw [Present, hl, hh, show pin t = z from pin_focus]
    exact ⟨hb, hb, fun _ h ↦ h, ht⟩
  exact (point_seed hf hb hd hs ht hp).stock hf ht' h.act.mem h.engaged
    (by rw [hl, hc]; exact hk)

theorem fixed_fresh (h : Working V a H Q R) (hd : D ∈ V) (hs : D ⊆ apply H a)
    (hp : Perfect V a D) : Fresh V a H R (fixed V a D D) := by
  refine ⟨fixed_form (last a) hs D, fun z hz ↦ ?_⟩
  rw [fixed, pin_pack] at hz
  exact point_stock h (last a) hd hs (hs hz) (hp.2.2 z hz)
    fun h' ↦ (fork_self (fun _ ↦ h.frame.top_sub) h').elim

end TopologyByExample.Forcing.SplittingLimit.Build
