/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Order

/-!
# Translation of the specialisation stages

Translation preserves the set of blocks needed at each height. It acts
on nodes at that height by adding the corresponding restriction of the
translating element. The same move of the raw entries as at a `Q` stage
therefore transports the order on the codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

open Hechler

variable {O C f R S g a b i j n k d d' e e' : ZFSet.{u}}

/-- Two input tables agree after a change of flags. -/
structure Translation (O C f R S g : ZFSet.{u}) : Prop where
  blocks : Blocks O C
  zero : ∅ ∈ O
  index : ZFSet.IsFunc (ZFSet.prod O ZFSet.omega) O f
  mem : g ∈ C
  move : Move C (ZFSet.prod O O) g R S

namespace Translation

variable (t : Translation O C f R S g)
include t

theorem symm : Translation O C f S R g :=
  ⟨t.blocks, t.zero, t.index, t.mem, t.move.symm t.blocks t.mem⟩

theorem active {V : Set ZFSet.{u}} (h : Active V O C S) : Active V O C R := by
  intro a ha
  obtain ⟨D, hm, hd, he⟩ := h _ (t.blocks.add ha t.mem)
  exact ⟨D, hm, hd, fun z hz ↦ (he z hz).trans (t.move a ha z hz).symm⟩

private theorem edge (ha : a ∈ C) (hi : i ∈ O) (hj : j ∈ O) :
    Edge R a i j ↔ Edge S (mix a g) i j :=
  and_congr (t.move a ha _ (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩))
    (not_congr (t.move a ha _ (ZFSet.pair_mem_prod.mpr ⟨t.zero, t.zero⟩)))

private theorem needed (hi : i ∈ O) (h : Needed O C R i k) : Needed O C S i k := by
  obtain ⟨a, ha, b, hb, hs, y, hy, x, hx, hn⟩ := h
  have hy' : y ∈ O := (ZFSet.mem_insert_iff.mp hy).elim (fun e ↦ e ▸ hi)
    (t.blocks.ord.isTransitive _ hi ·)
  have hx' := t.blocks.ord.isTransitive _ hy' hx
  exact ⟨_, t.blocks.add ha t.mem, _, t.blocks.add hb t.mem,
    fun j hj he ↦ same_mix_iff.mpr (hs j hj he), y, hy, x, hx, fun h ↦
      hn ((t.edge ha hx' hy').trans (h.trans (t.edge hb hx' hy').symm))⟩

private theorem cuts (hi : i ∈ O) (a : ZFSet.{u}) : trim O C S i a = trim O C R i a :=
  ZFSet.ext fun _ ↦ by
    rw [mem_trim, mem_trim]
    exact and_congr Iff.rfl ⟨t.symm.needed hi, t.needed hi⟩

private theorem mark (m : Move C O g d d') (hi : i ∈ O) (hn : n ∈ ZFSet.omega)
    (h : Mark O C f R d a i n) : Mark O C f S d' (mix a (trim O C R i g)) i n := by
  obtain ⟨u, hu, h, rfl⟩ := h
  refine ⟨_, t.blocks.add hu t.mem, (m u hu _
    (apply_mem_codomain t.index (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩))).mp h, ?_⟩
  rw [t.cuts hi, trim_mix]

private theorem below (hb : b ∈ C) (hi : i ∈ O) (hj : j ∈ O) (h : Below O C R a i b j) :
    Below O C S (mix a (trim O C R i g)) i (mix b (trim O C R j g)) j := by
  obtain ⟨hij, he, rfl⟩ := h
  refine ⟨hij, ?_, ?_⟩
  · have hl := edge_trim (R := S) t.blocks (t.blocks.add hb t.mem) (ZFSet.mem_insert j j) hij
    have hr := edge_trim (R := S) t.blocks
      (t.blocks.add hb (trim_mem (R := R) (i := j) t.blocks t.mem)) (ZFSet.mem_insert j j) hij
    rw [t.cuts hj, trim_mix] at hl
    rw [t.cuts hj, trim_mix, trim_self] at hr
    exact hr.mpr (hl.mp ((t.edge hb hi hj).mp he))
  rw [t.cuts hi, trim_mix, trim_trim (t.blocks.ord.mem hj) hij]

private theorem safe (m : Move C O g d d') (h : Safe O C f S d') : Safe O C f R d := by
  intro a ha i hi b hb j hj n hn h₁ h₂ hh
  exact h _ (t.blocks.add ha (trim_mem t.blocks t.mem)) i hi
    _ (t.blocks.add hb (trim_mem t.blocks t.mem)) j hj n hn
    (t.mark m hi hn h₁) (t.mark m hj hn h₂) (t.below hb hi hj hh)

private theorem assign (m : Move C O g d d') (hi : i ∈ O) (hn : n ∈ ZFSet.omega)
    (h : Assign O C f R d a i n) : Assign O C f S d' (mix a (trim O C R i g)) i n :=
  ⟨t.symm.safe (m.symm t.blocks t.mem) h.1, t.mark m hi hn h.2⟩

theorem le (m : Move C O g d d') (l : Move C O g e e') (h : Le O C f R d e) :
    Le O C f S d' e' := by
  intro a ha i hi n hn he
  have h' := t.symm.assign (l.symm t.blocks t.mem) hi hn he
  have hp := h _ (t.blocks.add ha (trim_mem t.blocks t.mem)) i hi n hn h'
  simpa only [t.cuts hi, mix_cancel] using t.assign m hi hn hp

end Translation

/-- The specialised orders use exactly the same matching of codes as the
`Q`-set orders. -/
theorem Order.transport {V V' : Set ZFSet.{u}} {E W W' : ZFSet.{u}}
    (hw : Order V O C f E R W) (ht : Table O C E) (hg : g ∈ C)
    (hw' : Order V' O C f E S W') (hp : IsPre O W') (he : V = V')
    (hf : ZFSet.IsFunc (ZFSet.prod O ZFSet.omega) O f) (hr : Move C (ZFSet.prod O O) g R S) :
    Pairing.Transport O W W' (Match O C E g) := by
  subst V'
  have t : Translation O C f R S g := ⟨ht.blocks, ht.zero, hf, hg, hr⟩
  refine Pairing.Transport.of_le hp (fun _ ↦ ht.total hg)
    fun p hp q hq h r hr s hs h' hl ↦ (hw' q hq s hs).mpr fun ha ↦ ?_
  exact t.le h.2 h'.2 ((hw p hp r hr).mp hl (t.active ha))

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
