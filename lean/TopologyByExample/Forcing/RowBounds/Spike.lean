/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Preparation

/-!
# Assigning an arbitrarily large test after a decision

Keep only the original table, the deciding table and the delays in a
common extension. All old excuses remain valid and no new upper bounds
outside the list survive.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

variable {κ e p q v r i n s k : ZFSet.{u}}

/-- A comparison remains justified if all delays are retained. -/
theorem Excused.retain (h : Excused e q i n s k)
    (hd : ∀ ⦃x y w⦄, cell x y (zfNat 2) w ∈ q → cell x y (zfNat 2) w ∈ r) :
    Excused e r i n s k := by
  rcases h with ⟨w, hw, hm, hn⟩ | ⟨hne, w, hw, hm, hn⟩
  · exact .inl ⟨w, hw, hd hm, hn⟩
  exact .inr ⟨hne, w, hw, hd hm, hn⟩

theorem Body.retain (hq : Body κ e q) (hr : r ⊆ q)
    (hd : ∀ ⦃x y w⦄, cell x y (zfNat 2) w ∈ q → cell x y (zfNat 2) w ∈ r) :
    Body κ e r := by
  refine ⟨fun _ hz ↦ hq.sub (hr hz), hq.finite.subset fun _ hz ↦ hr hz, ?_, ?_, ?_⟩
  · intro _ _ _ _ _ _ _ _ _ _ ha hb
    exact hq.agree (hr ha) (hr hb)
  · intro x hx y hy w hw h
    exact hq.delayed x hx y hy w hw (hr h)
  intro i hi n hn s hs k hk a ha c hc ht hg hlt hout
  exact (hq.compare i hi n hn s hs k hk a ha c hc (hr ht) (hr hg) hlt hout).retain hd

/-- A decision using only listed indices can be kept while setting the
prepared test to any value. -/
theorem Prepared.spike (h : Prepared e i n p q)
    (hr : Body κ e r) (hpq : p ⊆ q) (hqr : q ⊆ r) (hv : v ⊆ r)
    (hi : i ∈ κ) (hn : n ∈ κ)
    (hvi : i ∉ supp v) (hvs : ∀ s ∈ supp v, ¬ Outside e i s)
    {a : ZFSet.{u}} (ha : a ∈ ZFSet.omega) :
    ∃ t, Body κ e t ∧ p ⊆ t ∧ v ⊆ t ∧ cell i n (zfNat 0) a ∈ t := by
  let D := ZFSet.sep (fun z ↦ ∃ x y w, z = cell x y (zfNat 2) w) r
  let b := (p ∪ v) ∪ D
  have hpb : p ⊆ b := fun _ hz ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hz)))
  have hvb : v ⊆ b := fun _ hz ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hz)))
  have hbr : b ⊆ r := by
    intro z hz
    rcases ZFSet.mem_union.mp hz with hm | hm
    · exact (ZFSet.mem_union.mp hm).elim (fun h ↦ hqr (hpq h)) fun h ↦ hv h
    exact (ZFSet.mem_sep.mp hm).1
  have hd : ∀ ⦃x y w⦄, cell x y (zfNat 2) w ∈ r → cell x y (zfNat 2) w ∈ b :=
    fun x y w hh ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hh, x, y, w, rfl⟩))
  have hb := hr.retain hbr hd
  have hcases {x y w : ZFSet.{u}} {l : ℕ} (hl : l ≠ 2) (hz : cell x y (zfNat l) w ∈ b) :
      cell x y (zfNat l) w ∈ p ∨ cell x y (zfNat l) w ∈ v := by
    rcases ZFSet.mem_union.mp hz with hh | hh
    · exact ZFSet.mem_union.mp hh
    obtain ⟨_, x', y', w', he⟩ := ZFSet.mem_sep.mp hh
    exact (hl (zfNat_injective (cell_inj.mp he).2.2.1)).elim
  have hfree : ∀ w, cell i n (zfNat 0) w ∉ b := by
    intro w hw
    exact (hcases (by decide) hw).elim (h.1 w) (fun hm ↦ hvi (supp_cell hm).1)
  have hg : ∀ ⦃s k c⦄, k ∈ ZFSet.omega → cell s k (zfNat 1) c ∈ b → c ∈ a →
      Outside e i s → Excused e b i n s k := by
    intro s k c hk hc _ ho
    have hc' := (hcases (by decide) hc).resolve_right (fun hm ↦ hvs _ (supp_cell hm).1 ho)
    exact ((h.2 hc' hk).mono hqr).retain hd
  have ht := hb.adjoin (cell_mem.mpr ⟨hi, hn, zfNat_mem_omega 0, ha⟩) hfree
    (fun _ ↦ hg) (fun he ↦ (by have := zfNat_injective he; omega))
    (fun he ↦ (by have := zfNat_injective he; omega))
  exact ⟨_, ht, fun _ hz ↦ ZFSet.mem_insert_iff.mpr (.inr (hpb hz)),
    fun _ hz ↦ ZFSet.mem_insert_iff.mpr (.inr (hvb hz)), ZFSet.mem_insert _ _⟩

end TopologyByExample.Forcing.RowBounds

end
