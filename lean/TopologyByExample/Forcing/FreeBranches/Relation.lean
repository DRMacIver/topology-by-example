/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Tags
public import TopologyByExample.Forcing.FreeBranches.Copies

/-!
# The common relation on the labels

An edge is witnessed by two marks on one branch. All branches
through the higher mark have the same past and the same target
tag. Thus on any such branch one can recover the lower mark and
the corresponding edge in the original relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J W F R S i j x y z w a b : ZFSet.{u}} {test : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The tag at a label on a branch. -/
@[expose] def At (R i z y : ZFSet.{u}) : Prop := ZFSet.pair i (ZFSet.pair z y) ∈ R

/-- The partial map sending ranks on branch `i` to their labels. -/
@[expose] def graph (W R i : ZFSet.{u}) :=
  ZFSet.pairSep (fun x y ↦ ∃ z ∈ i, fst z = x ∧ At R i z y) W W

/-- Two labels are related if they witness an edge on some branch. -/
@[expose] def rel (test : ZFSet.{u} → ZFSet.{u} → Prop) (W I R : ZFSet.{u}) :=
  ZFSet.pairSep (fun x y ↦ x ∈ y ∧ ∃ i ∈ I, ∃ z ∈ i, ∃ w ∈ i,
    At R i z x ∧ At R i w y ∧ test (fst z) (fst (snd w))) W W

theorem graph_mem (hw : W ∈ V) (hr : R ∈ V) (hi : i ∈ V) : graph W R i ∈ V := by
  refine pairSep_mem ?_ hw hw
  unfold At
  zfdef [definable_fst (V := V)]
  exact fun _ h ↦ fst_mem h

theorem rel_mem (ht : Definable2 V test) (hw : W ∈ V) (hI : I ∈ V) (hr : R ∈ V) :
    rel test W I R ∈ V := by
  refine pairSep_mem ?_ hw hw
  unfold At
  zfdef [ht, definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

theorem rel_sub (h : a ∈ rel test W I R) :
    ∃ x ∈ W, ∃ y ∈ W, a = ZFSet.pair x y ∧ x ∈ y := by
  obtain ⟨x, hx, y, hy, rfl, h, -⟩ := ZFSet.mem_pairSep.mp h
  exact ⟨x, hx, y, hy, rfl, h⟩

theorem graph_sub : graph W R i ⊆ ZFSet.prod W W := by
  intro a h
  obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp h
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

theorem At.parts (h : At R i z y) (hs : R ⊆ records I W) : i ∈ I ∧ z ∈ i ∧ y ∈ W := by
  obtain ⟨hi, hv, hz⟩ := pair_mem_records.mp (hs h)
  exact ⟨hi, by rwa [fst_pair] at hz, (ZFSet.pair_mem_prod.mp hv).2⟩

theorem at_of_record (hs : R ⊆ records I W) (ha : a ∈ R) :
    At R (fst a) (fst (snd a)) (snd (snd a)) := by
  obtain ⟨-, hv, -, he⟩ := parts (hs ha)
  unfold At
  rwa [← (mark_parts hv).2.2, ← he]

theorem At.graph (h : At R i z y) (hs : R ⊆ records I W) (hc : Codes test W F S i) :
    ZFSet.pair (fst z) y ∈ graph W R i := by
  obtain ⟨-, hz, hy⟩ := h.parts hs
  exact pair_mem_pairSep.mpr ⟨(hc.1 _ hz).1, hy, z, hz, rfl, h⟩

theorem At.before (ha : At R i z x) (hb : At R i w y) (hc : Coherent R) (hl : x ∈ y) :
    fst z ∈ fst w := by
  simpa only [ord, fst_pair] using
    (hc.atMarks ha hb).1 rfl (by rwa [snd_pair, snd_pair])

theorem At.same (ha : At R i z y) (hb : At R j w y) (hc : Coherent R) : z = w :=
  (ZFSet.pair_inj.mp ((hc.atMarks ha hb).2 (by rw [snd_pair, snd_pair])).1).1

theorem At.copy (ha : At R i z x) (hb : At R i w y) (hb' : At R j b y)
    (hc : Coherent R) (hl : x ∈ y) : At R j z x :=
  ((hc.atMarks hb hb').2 (by rw [snd_pair, snd_pair])).2 _ ha (by rwa [snd_pair, snd_pair])

/-- Pull an edge back to any branch through its target. -/
theorem pull (hs : R ⊆ records I W) (hc : Coherent R) (hd : Codes test W F S i)
    (hb : At R i w y) (he : ZFSet.pair x y ∈ rel test W J R) :
    ∃ z ∈ i, At R i z x ∧ ZFSet.pair (fst z) (fst w) ∈ S := by
  obtain ⟨-, -, hxy, j, -, z, -, b, -, hz, h, hzb⟩ := pair_mem_pairSep.mp he
  obtain rfl := h.same hb hc
  have ha := hz.copy h hb hc hxy
  have hzi := (ha.parts hs).2.1
  exact ⟨z, hzi, ha, ((hd.1 _ (hb.parts hs).2.1).2.1 _ (hd.1 _ hzi).1).mp hzb⟩

theorem graph_func (hw : W.IsOrdinal) (hc : Coherent R) : IsFunction (graph W R i) := by
  constructor
  · intro a ha
    obtain ⟨x, -, y, -, h, -⟩ := ZFSet.mem_pairSep.mp ha
    exact ⟨_, _, h⟩
  intro a x y h₁ h₂
  obtain ⟨-, hx, z, -, hza, h⟩ := pair_mem_pairSep.mp h₁
  obtain ⟨-, hy, w, -, hwa, h'⟩ := pair_mem_pairSep.mp h₂
  rcases (hw.mem hx).mem_trichotomous (hw.mem hy) with hl | hl | hl
  · exact (ZFSet.mem_irrefl a (by simpa only [hza, hwa] using h.before h' hc hl)).elim
  · exact hl
  exact (ZFSet.mem_irrefl a (by simpa only [hza, hwa] using h'.before h hc hl)).elim

theorem graph_step (hw : W.IsOrdinal) (hc : Coherent R) (hd : Codes test W F S i)
    (hi : i ∈ I) (ha : ZFSet.pair a x ∈ graph W R i) (hb : ZFSet.pair b y ∈ graph W R i)
    (hl : a ∈ b) : x ∈ y ∧ (ZFSet.pair a b ∈ S → ZFSet.pair x y ∈ rel test W I R) := by
  obtain ⟨ha, hx, z, hz, rfl, h⟩ := pair_mem_pairSep.mp ha
  obtain ⟨-, hy, w, hw', rfl, h'⟩ := pair_mem_pairSep.mp hb
  have hxy : x ∈ y := by
    rcases (hw.mem hx).mem_trichotomous (hw.mem hy) with hxy | rfl | hyx
    · exact hxy
    · obtain rfl := h.same h' hc
      exact (ZFSet.mem_irrefl _ hl).elim
    exact (ZFSet.mem_asymm hl (h'.before h hc hyx)).elim
  exact ⟨hxy, fun he ↦ pair_mem_pairSep.mpr ⟨hx, hy, hxy, i, hi, z, hz, w, hw', h, h',
    ((hd.1 _ hw').2.1 _ ha).mpr he⟩⟩

end TopologyByExample.Forcing.FreeBranches
