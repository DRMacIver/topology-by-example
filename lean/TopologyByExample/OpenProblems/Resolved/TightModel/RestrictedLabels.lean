/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealTests

/-!
# Recovering the domain and ideal labels in the intermediate model

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace IdealRead StationaryIdeal
namespace IdealCase
variable {J v s F Z : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- The ingredients for reading a restriction, with no reference to
a specific iteration. -/
structure Restriction (V : Set ZFSet.{u}) [TransitiveModel V] (E : Data W)
    (n : Numbers W) (δ x : ZFSet.{u}) : Prop where
  /-- Stationary preservation between the two models. -/
  lift : Lift V W
  /-- The tree was already present. -/
  tree : E.T ∈ V
  /-- It is Souslin in the smaller model. -/
  souslin : IsBinarySouslinTreeIn V E.T
  /-- The ordinal cut. -/
  cut : δ ∈ V
  /-- The table value. -/
  mem : x ∈ V
  /-- The header. -/
  tag : Marked x E.T
  /-- The bits. -/
  reads : n.Reads E δ x
  /-- Every earlier countable set has a retained column. -/
  before : ∀ A ∈ pool V, n.num A ∈ δ

namespace Restriction

variable {E : Data W} {n : Numbers W} (d : Restriction V E n δ x)

include d

/-- A column below the cut represents a set already in the smaller model. -/
theorem retained (ha : A ∈ pool W) (h : n.num A ∈ δ) : A ∈ pool V := by
  obtain ⟨_, hs, hc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp ha
  have ho : aleph1In W ∈ V := d.lift.one.symm ▸ aleph1In_mem
  have hx := d.mem
  have ht := d.tree
  have hn := trans d.cut h
  have he : A = ZFSet.sep (fun i ↦ bit x (n.num A) i E.T) (aleph1In W) :=
    ZFSet.ext fun i ↦ by
      rw [ZFSet.mem_sep]
      exact ⟨fun hi ↦ ⟨hs hi, (Numbers.column d.reads ha h i (hs hi)).mpr hi⟩,
        fun hi ↦ (Numbers.column d.reads ha h i hi.1).mp hi.2⟩
  have hm : A ∈ V := by
    rw [he]
    refine sep_mem_of_definable ?_ ho
    unfold bit letter
    zfdef
  exact (mem_cntSubsetsIn aleph1In_mem).mpr ⟨hm, d.lift.one ▸ hs, d.lift.countable hm hc⟩

/-- The domain labels are already in the smaller model. -/
theorem domain_mem : E.X ∈ V := by
  have ho : aleph1In W ∈ V := d.lift.one.symm ▸ aleph1In_mem
  have hx := d.mem
  have he : E.X = ZFSet.pairSep (fun t i ↦ bit x ∅ i t) E.T (aleph1In W) := by
    ext z
    constructor
    · intro hz
      obtain ⟨t, ht, i, hi, rfl⟩ := ZFSet.mem_prod.mp (E.sub hz)
      exact TreePoset.pair_mem_sep.mpr ⟨ht, hi, (Numbers.domain d.reads hi ht).mpr hz⟩
    intro hz
    obtain ⟨t, ht, i, hi, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
    exact (Numbers.domain d.reads hi ht).mp h
  rw [he]
  refine pairSep_mem ?_ d.tree ho
  unfold bit letter
  zfdef

/-- The smaller model can recover the label corresponding to a column. -/
theorem identifies (ha : A ∈ pool V) (ht : t ∈ E.T) :
    bit x a (aleph1In V) t ∧ Column x E.T (aleph1In V) a A ↔
      n.num A = a ∧ ZFSet.pair t A ∈ E.Y := by
  rw [← d.lift.one, Numbers.assignment d.reads ht]
  have ha' := Numbers.incl d.lift ha
  constructor
  · rintro ⟨⟨hd, B, hb, rfl, h⟩, he⟩
    have hb' := Numbers.column d.reads hb hd
    have heq : A = B := ZFSet.ext fun i ↦ ⟨fun hi ↦ by
        have ho := ((mem_cntSubsetsIn aleph1In_mem).mp ha').2.1 hi
        exact (hb' _ ho).mp ((he _ ho).mpr hi), fun hi ↦ by
        have ho := ((mem_cntSubsetsIn aleph1In_mem).mp hb).2.1 hi
        exact (he _ ho).mp ((hb' _ ho).mpr hi)⟩
    rw [heq]
    exact ⟨rfl, h⟩
  rintro ⟨rfl, h⟩
  exact ⟨⟨d.before A ha, _, ha', rfl, h⟩, Numbers.column d.reads ha' (d.before A ha)⟩

/-- The precise restriction of the assignment relation also belongs to the smaller model. -/
theorem sets_mem : E.Y ∩ ZFSet.prod E.T (pool V) ∈ V := by
  have hx := d.mem
  have ht := d.tree
  have hd := d.cut
  have ho : aleph1In V ∈ V := aleph1In_mem
  let R (t A : ZFSet.{u}) := ∃ a ∈ δ, bit x a (aleph1In V) t ∧ Column x E.T (aleph1In V) a A
  have hr : Definable2 V R := by unfold R Column bit letter; zfdef
  suffices he : E.Y ∩ ZFSet.prod E.T (pool V) = ZFSet.pairSep R E.T (pool V) by
    rw [he]
    exact pairSep_mem hr d.tree pool_mem
  ext z
  rw [ZFSet.mem_inter]
  constructor
  · rintro ⟨h, hz⟩
    obtain ⟨t, ht, A, ha, rfl⟩ := ZFSet.mem_prod.mp hz
    exact TreePoset.pair_mem_sep.mpr ⟨ht, ha, _, d.before _ ha,
      (d.identifies ha ht).mpr ⟨rfl, h⟩⟩
  intro hz
  obtain ⟨t, ht, A, ha, rfl, _, _, he⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨((d.identifies ha ht).mp he).2, ZFSet.pair_mem_prod.mpr ⟨ht, ha⟩⟩

end Restriction

end IdealCase

end TopologyByExample.Forcing.TightIteration
