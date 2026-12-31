/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Relation
public import TopologyByExample.Forcing.HereditaryRows.FreePoset

/-!
# Preimages of bounded sets

A finite collection of labels bounded by one label pulls back to a
bounded collection of ranks. Use the branch through the upper bound
first. Its tag at the largest of the original labels then transfers
the finite test to any other branch carrying those labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J W F D R S E i Y c y : ZFSet.{u}} {test : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Ranks whose labels belong to a specified set. -/
@[expose] def pre (W E Y : ZFSet.{u}) :=
  ZFSet.sep (fun a ↦ ∃ x ∈ Y, ZFSet.pair a x ∈ E) W

theorem pre_mem (hw : W ∈ V) (he : E ∈ V) (hy : Y ∈ V) : pre W E Y ∈ V :=
  sep_mem_of_definable (by zfdef) hw

theorem pre_finite (hw : W.IsOrdinal) (hc : Coherent R) (hy : {x | x ∈ Y}.Finite) :
    {a | a ∈ pre W (graph W R i) Y}.Finite := by
  have hf := graph_func (i := i) hw hc
  refine hy.of_injOn (f := apply (graph W R i)) ?_ ?_
  · intro a ha
    obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp ha
    exact (apply_eq_of_mem hf h).symm ▸ hx
  intro a ha b hb he
  obtain ⟨-, x, -, h₁⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨-, y, -, h₂⟩ := ZFSet.mem_sep.mp hb
  rw [apply_eq_of_mem hf h₁, apply_eq_of_mem hf h₂] at he
  subst y
  obtain ⟨-, -, z, -, rfl, hz⟩ := pair_mem_pairSep.mp h₁
  obtain ⟨-, -, w, -, rfl, hw⟩ := pair_mem_pairSep.mp h₂
  exact congrArg fst (hz.same hw hc)

theorem countable_of_pre (he : E ∈ V) (hy : Y ∈ V) (hw : W ∈ V) (hf : IsFunction E)
    (ht : ∀ x ∈ Y, ∃ a ∈ W, ZFSet.pair a x ∈ E) (h : IsCountableIn V (pre W E Y)) :
    IsCountableIn V Y := by
  refine SouslinPair.countable_of_relation hy (pre_mem hw he hy) h
    (R := fun x a ↦ ZFSet.pair a x ∈ E) (by zfdef) (fun x hx ↦ ?_)
    fun x _ y _ a _ ↦ hf.2 a x y
  obtain ⟨a, ha, h⟩ := ht x hx
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, x, hx, h⟩, h⟩

/-- A common upper bound for labels yields one for the corresponding ranks. -/
private theorem ranks_bound (hs : R ⊆ records I W) (hc : Coherent R)
    (hd : Indexed test W F D J) (hD : Codes test W F S i) (hf : c ∈ F)
    (hma : ∃ a ∈ c, ∀ b ∈ c, b ∈ a ∨ b = a)
    (hb : ∀ a ∈ c, ∃ x, ZFSet.pair a x ∈ graph W R i ∧ ZFSet.pair x y ∈ rel test W J R) :
    Bound W S c := by
  obtain ⟨a, ha, hmax⟩ := hma
  obtain ⟨x, hg, he⟩ := hb a ha
  obtain ⟨-, -, z, hz, rfl, hzx⟩ := pair_mem_pairSep.mp hg
  obtain ⟨-, -, -, j, hj, u, hu, w, -, hux, hwy, -⟩ := pair_mem_pairSep.mp he
  obtain rfl := hzx.same hux hc
  obtain ⟨T, -, hT⟩ := hd.2 j hj
  apply ((hD.1 _ hz).2.2 _ hf hmax).mp
  apply ((hT.1 _ hu).2.2 _ hf hmax).mpr
  refine ⟨_, (hT.1 _ (hwy.parts hs).2.1).1, fun b hb' ↦ ?_⟩
  obtain ⟨t, hg', he'⟩ := hb b hb'
  obtain ⟨-, -, v, -, rfl, hvt⟩ := pair_mem_pairSep.mp hg'
  obtain ⟨q, -, hqt, hqw⟩ := pull hs hc hT hwy he'
  obtain rfl := hvt.same hqt hc
  exact ⟨hqt.before hwy hc (pair_mem_pairSep.mp he').2.2.1, hqw⟩

/-- Finite boundedness descends along each branch. -/
theorem pre_bounded (hw : W ∈ V) (ho : W.IsOrdinal) (hne : ∅ ∈ W) (hs : R ⊆ records I W)
    (hc : Coherent R) (hd : Indexed test W (finSubsetsIn V W) D J)
    (hD : Codes test W (finSubsetsIn V W) S i) (hY : Y ∈ V)
    (hb : BoundedSetIn V W (rel test W J R) Y) :
    BoundedSetIn V W S (pre W (graph W R i) Y) := by
  intro c hm hf
  obtain ⟨hsub, hfin⟩ := (finitePartIn_iff hm).mp hf
  have hcw : c ⊆ W := fun _ h ↦ (ZFSet.mem_sep.mp (hsub h)).1
  by_cases hon : ∃ a, a ∈ c
  · obtain ⟨a, ha, hmax⟩ := Set.exists_max_image _ ZFSet.rank hfin hon
    have hma (b) (h : b ∈ c) : b ∈ a ∨ b = a := by
      rcases (ho.mem (hcw h)).mem_trichotomous (ho.mem (hcw ha)) with h' | h' | h'
      · exact .inl h'
      · exact .inr h'
      exact ((hmax b h).not_gt (ZFSet.rank_lt_of_mem h')).elim
    have hh (b) (h : b ∈ c) : apply (graph W R i) b ∈ Y ∧
        ZFSet.pair b (apply (graph W R i) b) ∈ graph W R i := by
      obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp (hsub h)
      rw [apply_eq_of_mem (graph_func ho hc) h]
      exact ⟨hx, h⟩
    obtain ⟨d, hd', he⟩ := exists_mem_finSubsetsIn hY (hfin.image (apply (graph W R i)))
      fun _ ⟨b, h, e⟩ ↦ e ▸ (hh b h).1
    obtain ⟨hdm, hds, hdf⟩ := (mem_finSubsetsIn hY).mp hd'
    obtain ⟨y, -, hy'⟩ := hb d hdm ((finitePartIn_iff hdm).mpr ⟨hds, hdf.finite⟩)
    exact ranks_bound hs hc hd hD (mem_finSubsetsIn_of_finite hw hfin hcw) ⟨a, ha, hma⟩
      (y := y) fun b h ↦ ⟨_, (hh b h).2, (hy' _ ((he _).mpr ⟨b, h, rfl⟩)).2⟩
  exact ⟨_, hne, fun x hx ↦ (hon ⟨x, hx⟩).elim⟩

end TopologyByExample.Forcing.FreeBranches
