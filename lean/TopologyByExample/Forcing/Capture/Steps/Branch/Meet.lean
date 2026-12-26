/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Order

/-!
# Intersections of tree regions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ k l a b n B C D E X Y U R S T p q r : ZFSet.{u}}

variable (L : Levels V Ω π)
include L

/-- The intersection is generated at the later of the two initial levels. -/
theorem inter_from (ha : α ∈ Ω) (hp : From Ω π p α) (hb : β ∈ Ω)
    (hq : From Ω π q β) (hab : α ⊆ β) : From Ω π (p ∩ q) β := by
  intro γ hγ l hl
  rw [ZFSet.mem_inter, ZFSet.mem_inter, hq _ hγ _ hl]
  constructor
  · rintro ⟨h, hbg, h'⟩
    exact ⟨hbg, (later L ha hp hb hab hγ hbg hl).mp h, h'⟩
  rintro ⟨hbg, h, h'⟩
  exact ⟨(later L ha hp hb hab hγ hbg hl).mpr h, hbg, h'⟩

/-- Every nonempty intersection is a region. -/
theorem inter_mem (hp : p ∈ (order L).P) (hq : q ∈ (order L).P)
    (hu : n ∈ p) (hv : n ∈ q) : p ∩ q ∈ (order L).P := by
  obtain ⟨hp', hs, α, ha, -, hf⟩ := (mem_order L).mp hp
  obtain ⟨hq', -, β, hb, -, hg⟩ := (mem_order L).mp hq
  have hd : ∃ δ ∈ Ω, From Ω π (p ∩ q) δ := by
    rcases L.total ha hb with he | he
    · exact ⟨_, hb, inter_from L ha hf hb hg he⟩
    rw [show p ∩ q = q ∩ p by ext; rw [ZFSet.mem_inter, ZFSet.mem_inter, and_comm]]
    exact ⟨_, ha, inter_from L hb hg ha hf he⟩
  obtain ⟨δ, hd, ht⟩ := hd
  obtain ⟨γ, hγ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (hs hu)
  obtain ⟨hdg, h⟩ := (ht _ hγ _ hl).mp (ZFSet.mem_inter.mpr ⟨hu, hv⟩)
  exact (mem_order L).mpr ⟨TransitiveModel.inter_mem hp' hq', fun _ hz ↦
    hs (ZFSet.mem_inter.mp hz).1, _, hd, ⟨_, L.letter hγ hd hdg hl, h⟩, ht⟩

/-- Compatibility means that the regions meet in a node. -/
theorem compatible (hp : p ∈ (order L).P) (hq : q ∈ (order L).P) :
    (order L).Compat p q ↔ ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega,
      ZFSet.pair α k ∈ p ∧ ZFSet.pair α k ∈ q := by
  constructor
  · rintro ⟨r, hr, hx, hy⟩
    obtain ⟨-, -, α, ha, ⟨k, hk, h⟩, -⟩ := (mem_order L).mp hr
    exact ⟨_, ha, _, hk, ((le_order L).mp hx).2.2 h, ((le_order L).mp hy).2.2 h⟩
  rintro ⟨α, ha, k, hk, h, h'⟩
  have hr := inter_mem L hp hq h h'
  exact ⟨_, hr, (le_order L).mpr ⟨hr, hp, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩,
    (le_order L).mpr ⟨hr, hq, fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩⟩

/-- A node in a region gives a stronger condition. -/
theorem cone_le (hp : p ∈ (order L).P) (hn : ZFSet.pair β k ∈ p) :
    (order L).Le (cone Ω π β k) p := by
  obtain ⟨hb, hk⟩ := node_iff.mp (((mem_order L).mp hp).2.1 hn)
  exact (le_order L).mpr ⟨mem_cones L hb hk, hp, cone_sub L hp hn⟩

/-- Compatibility with a cone at a high level already implies that its
node belongs to the original region. -/
theorem compat_cone (hp : p ∈ (order L).P) (ha : α ∈ Ω) (hf : From Ω π p α)
    (hb : β ∈ Ω) (hab : α ⊆ β) (hk : k ∈ ZFSet.omega)
    (hc : (order L).Compat (cone Ω π β k) p) : ZFSet.pair β k ∈ p := by
  obtain ⟨γ, hγ, l, hl, h, h'⟩ := (compatible L (mem_cones L hb hk) hp).mp hc
  obtain ⟨-, -, hbg, rfl⟩ := mem_cone.mp h
  exact (later L ha hf hb hab hγ hbg hl).mp h'

/-- Every high enough cone decides the region. -/
theorem cone_decides (hp : p ∈ (order L).P) (ha : α ∈ Ω) (hf : From Ω π p α)
    (hb : β ∈ Ω) (hab : α ⊆ β) (hk : k ∈ ZFSet.omega) :
    (order L).Le (cone Ω π β k) p ∨ (order L).Incompat (cone Ω π β k) p := by
  by_cases hc : (order L).Compat (cone Ω π β k) p
  · exact .inl (cone_le L hp (compat_cone L hp ha hf hb hab hk hc))
  exact .inr hc


end TopologyByExample.Forcing.CaptureBranch
