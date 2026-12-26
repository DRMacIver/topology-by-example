/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.StageModel
public import TopologyByExample.Forcing.Capture.Signs.Small.RowHeights
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# The signs are good for every station of the model

If the signs pass at a stage and the schedule predicts the tag, the tags to
avoid and the signs, then every station recorded in the countable model at
this stage handles the signs on every pool of the model without old tags.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.StageModel

open TransitiveModel Elementary CaptureFrame CaptureTraces CaptureSmall CaptureIteration
open CaptureSmall.Program CaptureSmall.Germ Capture.Trace

variable {M V : CTM.{u}} {c : ColumnSetup M} {θ N e j i δ W g R : ZFSet.{u}}
  (a : StageModel c V θ N e j i δ)
include a

/-- A pool of the model avoiding the tags of the earlier stages in the model
avoids the tags of all the earlier stages. -/
theorem fresh_of_model (hW : W ∈ N) (h : W ⊆ FreshPool c.S c.spec.w e (N ∩ i)) :
    W ⊆ stagePool c.S c.spec.w e i := by
  have hk := a.model.toElemModel
  intro z hz
  refine mem_freshPool.mpr ⟨(mem_freshPool.mp (h hz)).1, fun o ho g hg ⟨v, hv⟩ ↦ ?_⟩
  have hi := a.current
  have he := a.stages
  have hΩ := hk.first
  have hβ : apply e o ∈ aleph1In V.carrier :=
    a.here.one.symm ▸ apply_mem_codomain a.inj.1 (a.below ho)
  have hf := isFunction_of_isFunc a.inj.1
  have hf' := isFunction_of_isFunc c.spec.distinct.1
  have he' := pair_apply_mem hf ((dom_eq_of_isFunc a.inj.1).symm ▸ a.below ho)
  have hw' := pair_apply_mem hf' ((dom_eq_of_isFunc c.spec.distinct.1).symm ▸
    apply_mem_codomain a.inj.1 (a.below ho))
  have hh (S w) (hS : S ∈ N) (hw : w ∈ N) (hg : g ∈ S)
      (hw' : ZFSet.pair (apply e o) (apply w (apply e o)) ∈ w)
      (hv : z = ZFSet.pair (tag w e o g) v) :
      ∃ l ∈ N, l ∈ i ∧ ∃ z ∈ W, ∃ g ∈ S, ∃ A ∈ z, ∃ v ∈ A, ∃ k ∈ A, ∃ B ∈ k, ∃ u ∈ B,
        ∃ β ∈ aleph1In V.carrier, ZFSet.pair l β ∈ e ∧ ZFSet.pair β u ∈ w ∧ k = ZFSet.pair u g ∧
          z = ZFSet.pair k v := by
    elem_witness
    have hp {x y : ZFSet.{u}} : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y :=
      ZFSet.mem_pair.mpr (.inr rfl)
    exact ⟨o, hk.down (hk.member hi) ho, ho, z, hz, g, hg, {tag w e o g, v}, hv ▸ hp, v,
      ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inl rfl), _, hp, _,
      ZFSet.mem_pair.mpr (.inl rfl), _, hβ, he', hw', rfl, hv⟩
  obtain ⟨l, hln, hl, z, hz, g, hg, -, -, v, -, _, -, -, -, _, -, _, -, hl', hu, rfl, hv⟩ :=
    hh _ _ a.space a.number hg hw' hv
  rw [← apply_eq_of_mem hf hl'] at hu
  rw [← apply_eq_of_mem hf' hu] at hv
  exact (mem_freshPool.mp (h hz)).2 l (ZFSet.mem_inter.mpr ⟨hln, hl⟩) g hg ⟨v, hv⟩

/-- The height is a countable ordinal of the ground. -/
theorem height_mem : δ ∈ aleph1In M.carrier := by
  rw [← a.here.one, ← a.height]
  exact a.model.inter_aleph1_isOrdinal.2

/-- The signs at the height are a test. -/
theorem signs_mem : apply c.signs δ ∈ tests V.carrier c.X c.S :=
  c.base.tests_mono a.here.sub (apply_mem_codomain c.origin.func a.height_mem)

/-- Every earlier pool below the predicted one is graded. -/
theorem approved (hp : c.Passing V N e i δ) :
    Diagram.Approved c.S (tests V.carrier c.X c.S) (N ∩ tests V.carrier c.X c.S)
      (FreshPool c.S c.spec.w e (N ∩ i)) (apply c.signs δ) := by
  intro W hW _ hs v hv hb
  have := a.fresh_of_model (ZFSet.mem_inter.mp hW).1 hs
  exact hp v hv ⟨hb.toArray, hb.inj, fun t ht n ↦ this (hb.pool ht n)⟩

/-- Reading ranks at the height means belonging to the model. -/
theorem early_eq {B r : ZFSet.{u}} (h : Ranked V.carrier B r) (hr : r ∈ N) :
    early B r δ = N ∩ B := a.height ▸ h.inter a.model.toElemModel hr

variable {Ω π α : ZFSet.{u}}
  (p : Rule.Stations V.carrier c.spec.device c.S c.X (tests V.carrier c.X c.S) Ω π
    c.spec.w c.spec.q (c.atGuide i g) R)
  (hR : R ∈ N)

include hR in
/-- The components of a certificate in the model belong to the model. -/
theorem entries : p.r ∈ N ∧ p.s ∈ N ∧ p.b ∈ N := by
  have hk := a.model.toElemModel
  have h := p.stamp_eq ▸ hk.lookup hR hk.first
  obtain ⟨hl, -⟩ := hk.unpair h
  obtain ⟨h₁, h₂⟩ := hk.unpair hl
  exact ⟨(hk.unpair h₁).2, (hk.unpair h₂).1, (hk.unpair h₂).2⟩

variable (F : Frame V.carrier c.S c.X (tests V.carrier c.X c.S))
  (hs : Stored V.carrier c.S (tests V.carrier c.X c.S))
  (T : CaptureGuides.Levels V.carrier Ω π)
  (H : CaptureGuides.Family V.carrier c.S (tests V.carrier c.X c.S) Ω π inhabited
    (restrict R Ω)) (hα : α ∈ Ω) (hg : tag c.spec.w e i g ∈ c.S)

include hR in
/-- The station of a certificate in the model handles the signs on every
pool of the model without tags of earlier stages. -/
theorem good (hm : c.Marked N e i δ) (hp : c.Passing V N e i δ) (hgs : g ∈ c.S)
    (hW : W ∈ N) (hWB : W ∈ tests V.carrier c.X c.S) (hω : ZFSet.omega ⊆ W)
    (hs' : W ⊆ stagePool c.S c.spec.w e i) :
    (p.station F hs T H hα hg).Good δ W (apply c.signs δ) := by
  obtain ⟨hr, -, hb⟩ := a.entries p hR
  have he := a.early_eq p.tests hr
  have hsub : W ⊆ FreshPool c.S c.spec.w e (N ∩ i) :=
    fun _ h ↦ FreshPool.anti (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (hs' h)
  refine p.good F hs T H hα hg c.spec.accurate (a.height ▸ a.model.height_mem_club hb p.club)
    hWB a.signs_mem ⟨?_, hω, hsub⟩ (hm g hgs)
    (FreshPool.naturals fun _ h ↦ hω h |> fun h ↦ (mem_freshPool.mp (hs' h)).1) ?_
  · exact (mem_early.mp (he.symm ▸ ZFSet.mem_inter.mpr ⟨hW, hWB⟩)).2
  exact he.symm ▸ a.approved hp

include hR in
/-- Arrays of the model at levels of the model have been ranked by the height. -/
theorem available {f : ZFSet.{u}} (hα' : α ∈ N) (hf : f ∈ N)
    (hf' : Array c.S (tests V.carrier c.X c.S) f) :
    (p.station F hs T H hα hg).Available δ f := by
  have hk := a.model.toElemModel
  have h := hk.lookup (a.entries p hR).2.1 (hk.pair hα' hf)
  exact a.height ▸ ZFSet.mem_inter.mpr ⟨h, p.arrays.rank (Levels.index hα hf')⟩

include hR in
/-- Tests of the model have been ranked by the height. -/
theorem known {f : ZFSet.{u}} (hf : f ∈ N) (hf' : f ∈ tests V.carrier c.X c.S) :
    (p.station F hs T H hα hg).Known δ f := by
  change f ∈ early _ p.r δ
  rw [a.early_eq p.tests (a.entries p hR).1]
  exact ZFSet.mem_inter.mpr ⟨hf, hf'⟩

end TopologyByExample.Forcing.CaptureWide.StageModel
