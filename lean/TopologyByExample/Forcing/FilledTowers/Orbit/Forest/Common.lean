/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Common
public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Transport

/-!
# Holding a condition fixed while changing one block

At heights where the block is not needed the change fixes every mark.
At larger heights, a fresh flag prevents a node from being comparable
with a node of the translated assignment unless the lower of the two
was fixed. The union therefore gives a common refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

variable {V V' : Set ZFSet.{u}} {O C f R S E W W' g d e a b i j k n p q t : ZFSet.{u}}

section

variable (hc : Blocks O C) (hg : g ∈ C) (ho : Only O k g ∅)
  (hf : ZFSet.IsFunc (ZFSet.prod O ZFSet.omega) O f)
include hc hg ho hf

private theorem unchanged (m : Move C O g d e) (hi : i ∈ O) (hn : n ∈ ZFSet.omega)
    (h : Mark O C f R d a i n) (hu : ¬ Needed O C R i k) : Mark O C f R e a i n := by
  obtain ⟨a, ha, he, rfl⟩ := h
  refine ⟨_, hc.add ha hg,
    (m _ ha _ (apply_mem_codomain hf (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩))).mp he, ?_⟩
  rw [trim_mix, trim_eq hc hg hc.empty ho hu, trim_empty, mix_empty]

variable {κ : ZFSet.{u}}

private theorem fixed_marks (m : Move C O g d e)
    (hl : ∀ a ∈ C, ∀ y ∈ O, ZFSet.pair a y ∈ d → y ∈ κ)
    (hr : ∀ i ∈ O, ∀ n ∈ ZFSet.omega, apply f (ZFSet.pair i n) ∈ κ → i ∈ κ)
    (hu : ∀ i ∈ κ, ¬ Needed O C R i k)
    (hi : i ∈ O) (hn : n ∈ ZFSet.omega) :
    Mark O C f R d a i n ↔ Mark O C f R e a i n := by
  have hy := apply_mem_codomain hf (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)
  constructor
  · intro h
    obtain ⟨x, hx, he, -⟩ := id h
    exact unchanged hc hg ho hf m hi hn h (hu i (hr i hi n hn (hl x hx _ hy he)))
  intro h
  obtain ⟨x, hx, he, -⟩ := id h
  have m' := m.symm hc hg
  exact unchanged hc hg ho hf m' hi hn h
    (hu i (hr i hi n hn (hl _ (hc.add hx hg) _ hy ((m' _ hx _ hy).mp he))))

omit hc in
theorem Order.fixed (h : Order V O C f E R W) (ht : Table O C E)
    (hp : p ∈ O) (hq : q ∈ O) (m : Match O C E g p q)
    (hl : ∀ a ∈ C, ∀ y ∈ O, ZFSet.pair a y ∈ neg E p → y ∈ κ)
    (hr : ∀ i ∈ O, ∀ n ∈ ZFSet.omega, apply f (ZFSet.pair i n) ∈ κ → i ∈ κ)
    (hu : ∀ i ∈ κ, ¬ Needed O C R i k) :
    ZFSet.pair p q ∈ W ∧ ZFSet.pair q p ∈ W := by
  have hm {a i n} (hi : i ∈ O) (hn : n ∈ ZFSet.omega) :=
    fixed_marks (a := a) ht.blocks hg ho hf m.2 hl hr hu hi hn
  have hs : Safe O C f R (neg E p) ↔ Safe O C f R (neg E q) := by
    unfold Safe
    exact forall₂_congr fun _ _ ↦ forall₂_congr fun _ hi ↦ forall₂_congr fun _ _ ↦
      forall₂_congr fun _ hj ↦ forall₂_congr fun _ hn ↦
        imp_congr (hm hi hn) (imp_congr (hm hj hn) Iff.rfl)
  exact ⟨(h _ hp _ hq).mpr fun _ _ _ _ hi _ hn ↦ (and_congr hs (hm hi hn)).mpr,
    (h _ hq _ hp).mpr fun _ _ _ _ hi _ hn ↦ (and_congr hs (hm hi hn)).mp⟩

omit hg ho in
private theorem lower_fixed (h : Mark O C f R d a i n) (h' : Mark O C f R e b j n)
    (hi : i ∈ O) (hj : j ∈ O) (hn : n ∈ ZFSet.omega)
    (hd : ∀ x ∈ C, ∀ y ∈ O, ZFSet.pair x y ∈ d →
      ∀ z ∈ C, ∀ w ∈ O, ZFSet.pair z w ∈ e → ¬ (ZFSet.pair k t ∈ x ↔ ZFSet.pair k t ∈ z))
    (hb : Below O C R a i b j) : ¬ Needed O C R i k := by
  obtain ⟨x, hx, h₁, rfl⟩ := h
  obtain ⟨z, hz, h₂, rfl⟩ := h'
  obtain ⟨hij, -, he⟩ := hb
  rw [trim_trim (hc.ord.mem hj) hij] at he
  intro hu
  refine hd _ hx _ (apply_mem_codomain hf (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)) h₁
    _ hz _ (apply_mem_codomain hf (ZFSet.pair_mem_prod.mpr ⟨hj, hn⟩)) h₂ ?_
  have e : ZFSet.pair k t ∈ trim O C R i x ↔ ZFSet.pair k t ∈ trim O C R i z := by rw [he]
  simpa only [mem_trim, FSFrame.pairFst_pair, hu, and_true] using e

end

/-- Paired filters can both obey the prescribed condition, even when the
block affects the name being specialised. -/
theorem Order.start (h : Order V O C f E R W) (ht : Table O C E)
    (hg : g ∈ C) (h' : Order V' O C f E S W') (he : V = V')
    (hf : ZFSet.IsFunc (ZFSet.prod O ZFSet.omega) O f) (hs : Move C (ZFSet.prod O O) g R S)
    (ho : Only O k g ∅) (htg : ZFSet.pair k t ∈ g) (hp : p ∈ O)
    (hfr : Fresh (ZFSet.pair k t) (neg E p)) :
    ∃ q r, ZFSet.pair q p ∈ W ∧ ZFSet.pair r p ∈ W' ∧ Match O C E g q r := by
  subst V'
  have hc := ht.blocks
  have ht' : Translation O C f R S g := ⟨hc, ht.zero, hf, hg, hs⟩
  obtain ⟨u, hu, hm⟩ := ht.total hg hp
  have hm' := hm.symm ht hg
  have hd (x) (_ : x ∈ C) (y) (_ : y ∈ O) (hx : ZFSet.pair x y ∈ neg E p)
      (z) (hz : z ∈ C) (w) (hw : w ∈ O) (hz' : ZFSet.pair z w ∈ neg E u) :
      ¬ (ZFSet.pair k t ∈ x ↔ ZFSet.pair k t ∈ z) := fun e ↦
    hfr _ _ ((hm'.2 z hz w hw).mp hz') (mem_mix.mpr fun he ↦ hfr _ _ hx (e.mpr (he.mpr htg)))
  have join : ∃ s ∈ O, ZFSet.pair s p ∈ W ∧ ZFSet.pair s u ∈ W := by
    refine h.join ht hp hu ?_
    intro a ha i hi b hb j hj n hn ha' hb'
    constructor
    · intro hlt
      have hf' := lower_fixed hc hf ha'.2 hb'.2 hi hj hn hd hlt
      exact hb'.1 a ha i hi b hb j hj n hn
        (unchanged hc hg ho hf hm.2 hi hn ha'.2 hf') hb'.2 hlt
    intro hlt
    have hf' := lower_fixed hc hf hb'.2 ha'.2 hj hi hn
      (fun z hz w hw hh x hx y hy hh' e ↦ hd x hx y hy hh' z hz w hw hh e.symm) hlt
    exact ha'.1 b hb j hj a ha i hi n hn
      (unchanged hc hg ho hf hm'.2 hj hn hb'.2 hf') ha'.2 hlt
  obtain ⟨s, hs, h₁, h₂⟩ := join
  obtain ⟨r, hr, hm''⟩ := ht.total hg hs
  exact ⟨s, r, h₁, (h' _ hr _ hp).mpr fun ha ↦
    ht'.le hm''.2 hm'.2 ((h _ hs _ hu).mp h₂ (ht'.active ha)), hm''⟩

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
