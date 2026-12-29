/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Codes

/-!
# When a condition and its translate have a common extension

If the action fixes the factors, the two sets of positive choices are identical.
Otherwise we use a fresh flag in the block being changed. No factor used by the
condition occurs in the translate. In both cases the union extends both.

If the changed block fixes the factors and is above the indices of all promises,
the condition and its translate give the same prohibitions as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

variable {O C R X Y g h i k a b a' b' j t : ZFSet.{u}}

theorem Together.move (e : Together O C R g ∅) (h : ZFSet.{u}) :
    Together O C R (mix h g) h :=
  e.mono fun _ _ ↦ same_mix_empty_iff.mpr

theorem agree_move (hc : Blocks O C) (hj : j ∈ O) (ho : Only O j g ∅) (hi : i ∈ j)
    (h : ZFSet.{u}) : Agree i (mix h g) h := by
  intro k hk
  have hkj : k ∈ j :=
    (ZFSet.mem_insert_iff.mp hk).elim (fun he ↦ he ▸ hi) ((hc.ord.mem hj).isTransitive _ hi ·)
  exact same_mix_empty_iff.mpr (ho k (hc.ord.isTransitive _ hj hkj)
    (fun he ↦ ZFSet.mem_irrefl _ (he ▸ hkj)))

variable (hc : Blocks O C) (hg : g ∈ C) (e : Together O C R g ∅) (hj : j ∈ O)
  (ho : Only O j g ∅)
include hc hg e

theorem Move.picks (ha : Move C ZFSet.omega g a a') (hk : k ∈ ZFSet.omega) :
    Picks O C R a h k ↔ Picks O C R a' h k := by
  have forward {u v} (m : Move C ZFSet.omega g u v) (p : Picks O C R u h k) :
      Picks O C R v h k := by
    obtain ⟨r, hr, he, hp⟩ := p
    exact ⟨_, hc.add hr hg, hc.chain he (e.move r).symm, (m _ hr _ hk).mp hp⟩
  exact ⟨forward ha, forward (ha.symm hc hg)⟩

include hj ho in
theorem Move.bans (hb : Move C O g b b') (hx : Reads O C X)
    (low : ∀ u ∈ C, ∀ i ∈ O, ZFSet.pair u i ∈ b → i ∈ j) (hk : k ∈ ZFSet.omega) :
    Bans O C R X b h k ↔ Bans O C R X b' h k := by
  have forward {u v} (m : Move C O g u v)
      (l : ∀ r ∈ C, ∀ i ∈ O, ZFSet.pair r i ∈ u → i ∈ j) (p : Bans O C R X u h k) :
      Bans O C R X v h k := by
    obtain ⟨r, hr, he, i, hi, hp, hs, hb⟩ := p
    have ha := (agree_move hc hj ho (l r hr i hi hp) r).symm
    exact ⟨_, hc.add hr hg, hc.chain he (e.move r).symm, i, hi, (m _ hr _ hi).mp hp,
      ((e.move r).symm.sign hr (hc.add hr hg) hi ha).mp hs,
      (hx r hr _ (hc.add hr hg) i hi ha k hk).mp hb⟩
  refine ⟨forward hb low, forward (hb.symm hc hg) fun r hr i hi hp ↦ ?_⟩
  exact low _ (hc.add hr hg) i hi ((hb.symm hc hg _ hr _ hi).mp hp)

include hj ho in
theorem Le.fixed (ha : Move C ZFSet.omega g a a') (hb : Move C O g b b')
    (hx : Reads O C X) (low : ∀ u ∈ C, ∀ i ∈ O, ZFSet.pair u i ∈ b → i ∈ j) :
    Le O C R X a b a' b' ∧ Le O C R X a' b' a b := by
  have hp {h k} (hk : k ∈ ZFSet.omega) := ha.picks (h := h) hc hg e hk
  have hn {h k} (hk : k ∈ ZFSet.omega) := hb.bans (h := h) hc hg e hj ho hx low hk
  exact ⟨fun _ _ _ hk ↦ ⟨(hp hk).mpr, (hn hk).mpr, fun h _ ↦ (hp hk).mp h⟩,
    fun _ _ _ hk ↦ ⟨(hp hk).mp, (hn hk).mp, fun h _ ↦ (hp hk).mpr h⟩⟩

omit hc hg e in
/-- None of the changes in these entries contains the indicated flag. -/
def Fresh (t a : ZFSet.{u}) :=
  ∀ g i, ZFSet.pair g i ∈ a → t ∉ g

omit hc hg e in
private theorem overlap (ho : Only O j g ∅) (ht : ZFSet.pair j t ∈ g)
    (hw : t ∈ ZFSet.omega) (hu : ZFSet.pair j t ∉ h) {v : ZFSet.{u}}
    (hv : ZFSet.pair j t ∉ mix v g) (he : Together O C R h v) : Together O C R g ∅ := by
  refine he.mono fun i hi h ↦ ho i hi ?_
  rintro rfl
  exact hv (mem_mix.mpr fun e ↦ hu ((h _ hw).mpr (e.mpr ht)))

omit e in
include ho in
theorem Le.common (ht : ZFSet.pair j t ∈ g) (hw : t ∈ ZFSet.omega)
    (fa : Fresh (ZFSet.pair j t) a) (fb : Fresh (ZFSet.pair j t) b)
    (ha : Move C ZFSet.omega g a a') (hb : Move C O g b b') (R X : ZFSet.{u}) :
    Le O C R X (a ∪ a') (b ∪ b') a b ∧ Le O C R X (a ∪ a') (b ∪ b') a' b' := by
  refine Le.join ?_ ?_
  · intro h _ k hk hp hn
    obtain ⟨u, -, h₁, i, -, hb', -⟩ := hn
    obtain ⟨v, hv, h₂, ha'⟩ := hp
    have he := overlap ho ht hw (fb _ _ hb') (fa _ _ ((ha.symm hc hg _ hv _ hk).mp ha'))
      (hc.chain h₁.symm h₂)
    exact (ha.picks hc hg he hk).mpr ⟨_, hv, h₂, ha'⟩
  intro h _ k hk hp hn
  obtain ⟨u, hu, h₁, ha'⟩ := hp
  obtain ⟨v, hv, h₂, i, hi, hb', -⟩ := hn
  have he := overlap ho ht hw (fa _ _ ha') (fb _ _ ((hb.symm hc hg _ hv _ hi).mp hb'))
    (hc.chain h₁.symm h₂)
  exact (ha.picks hc hg he hk).mp ⟨_, hu, h₁, ha'⟩

omit hc hg e in
/-- The same requirement on both sides of the pairing can be met using a fresh flag. -/
theorem Order.start {E S Z W W' p : ZFSet.{u}} (ht : Table O C E) (hg : g ∈ C)
    (hw : Order O C E R X W) (hw' : Order O C E S Z W')
    (hs : Shift C O R S g) (hx : MovesRows O C X Z g)
    (ho : Only O j g ∅) (hk : k ∈ ZFSet.omega) (hf : ZFSet.pair j k ∈ g)
    (hp : p ∈ O) (ha : Fresh (ZFSet.pair j k) (pos E p)) (hb : Fresh (ZFSet.pair j k) (neg E p)) :
    ∃ q r, ZFSet.pair q p ∈ W ∧ ZFSet.pair r p ∈ W' ∧ Match O C E g q r := by
  obtain ⟨u, hu, he⟩ := ht.total hg hp
  obtain ⟨s, hs', h₁, h₂⟩ := ht.all _ _
    ((ht.left p hp).union (ht.left u hu)) ((ht.right p hp).union (ht.right u hu))
  obtain ⟨h₃, h₄⟩ := Le.common ht.blocks hg ho hf hk ha hb he.1 he.2 R X
  rw [← h₁, ← h₂] at h₃ h₄
  obtain ⟨r, hr, h₅⟩ := ht.total hg hs'
  exact ⟨s, r, (hw _ hs' _ hp).mpr h₃, (hw' _ hr _ hp).mpr
    (h₄.move ht.blocks hg hs hx h₅.1 h₅.2 (he.symm ht hg).1 (he.symm ht hg).2), h₅⟩

end TopologyByExample.Forcing.MixedTower.Orbit
