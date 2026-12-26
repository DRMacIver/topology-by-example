/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.Centred
public import TopologyByExample.Forcing.Capture.Frame.Rank.FanTrace
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanLabels
public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodFan
public import TopologyByExample.Forcing.Capture.Signs.Stages.ConeCross
public import TopologyByExample.Forcing.Capture.Signs.Stages.FanTransfer
public import TopologyByExample.Forcing.Capture.Signs.Stages.GoodStations
public import TopologyByExample.Forcing.Capture.Signs.Stages.NameSteps

/-!
# The fan step of the signed iteration

The stems of a fan order are finite sequences, numbered by the natural numbers.
So the guides of any elementary submodel cover the order, and the laws of the
labels hold at every guide. In a countable model at whose height the schedule is right,
the station at every stem handles the signs. Hence projection at every guide
respects the signs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CaptureTraces
open CaptureGuides (levels_flat)

variable {M V : CTM.{u}} {c : ColumnSetup M} {e i W R Z I : ZFSet.{u}}
  {F : CaptureFan.System V.carrier}

namespace FanColumn

/-- Every condition lies in a guide indexed by a natural number. -/
theorem exists_guide (p : FanColumn c F i W R) (h : Prefix M V c.X c.S) {q : ZFSet.{u}}
    (hq : q ∈ F.poset.P) : ∃ k ∈ ZFSet.omega, q ∈ apply W k := by
  obtain ⟨ht, s, hs⟩ := F.mem_poset.mp hq
  have := ht.2.1
  obtain ⟨k, hk, rfl⟩ := (c.numbering.mono h.sub).onto s (this hs.1)
  exact ⟨k, hk, (p.rows (omega_subset_aleph1In hk)).mpr ⟨hq, hs⟩⟩

/-- Sections are available in the extensions by the fan. -/
theorem later (p : FanColumn c F i W R) (h : Prefix M V c.X c.S) (y : F.poset.Generics) :
    Sections (V.extend _ y.property).carrier c.X :=
  (h.full.linked h.base.mem_X (F.linkedProjection h.base.mem_X h.full.ccc fun _ hn ↦
    CaptureRank.limits h.base h.sections hn p.limits) y.property).sections

section Model

variable (p : FanColumn c F i W R) (hw : W ∈ V.carrier) (he : e ∈ M.carrier)
  (hin : IsInjection I (aleph1In M.carrier) e) (hi' : i ∈ M.carrier) (hsub : i ⊆ I) (hi : i ∈ I)
  (hz : ReadsLabels V.carrier (aleph1In M.carrier) F.poset.P c.S c.spec.w e i Z
    (FanEntry V.carrier F.poset.P c.m W c.S (tests V.carrier c.X c.S)
      (stagePool c.S c.spec.w e (insert i i)) (aleph1In V.carrier) c.spec.w e i R))
  {θ N j δ : ZFSet.{u}} (a : ReadyModel c V e i W R Z F.poset θ N j δ)

include hsub hz a in
/-- The labelling of a fan step and its table belong to the model. -/
theorem inside : (p.labelling a.here hw he hin hi' hi).Inside θ N
    (stagePool c.S c.spec.w e i) Z := by
  have h := a.here
  have hm := a.model.toElemModel
  have hold := FreshPool.anti (S := c.S) (w := c.spec.w) (e := e) (Plan.sub_succ i)
  have hv : apply c.spec.w (apply e i) ∈ N :=
    hm.lookup a.number (hm.lookup a.stages a.current)
  refine ⟨h.base, h.sections, h.full.ccc, p.later h, a.forcing, a.space, a.algebra, a.stems, hv,
    a.labels, ?_, FreshPool.naturals (h.base.algebra h.sections).nat, hold,
    fun k hk ↦ hz k (omega_subset_aleph1In hk), fun E hE s y hl ↦ ?_⟩
  · exact hm.pool_mem (X := c.X) a.space a.number a.stages a.current
      (h.one.symm ▸ c.spec.distinct.1) (h.one.symm ▸ a.inj.1) a.below
  rcases (p.labelling h hw he hin hi' hi).range hE hl with hy | ⟨t, ht, -, hh⟩
  · exact hold hy
  exact stagePool.here c.spec.distinct hin hsub hi
    ((p.labelling h hw he hin hi' hi).parts hE hl).2 hh

/-- The station at each stem handles the signs for the tests of the model. -/
theorem within (s : ZFSet.{u}) (hs : s ∈ finSeqs ZFSet.omega) :
    ((p.labelling a.here hw he hin hi' hi).node s hs).Within θ N δ
      (stagePool c.S c.spec.w e i) (apply c.signs δ) := by
  have h := a.here
  have hm := a.model.toElemModel
  have hsN : s ∈ N := by
    obtain ⟨k, hk, rfl⟩ := (c.numbering.mono h.sub).onto s hs
    exact hm.lookup a.stems (hm.omega_sub hk)
  have hR := hm.lookup a.certificates hsN
  have hsS := (h.base.algebra h.sections).toDomain.words hs
  have f := h.base.frame h.sections
  have hst := h.base.stored h.ch
  have hg := tag.mem f c.spec.distinct hin hi hsS
  have hα : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have h0 := hm.omega_sub ZFSet.omega_zero
  refine ⟨hm, a.space, a.algebra, a.primitives, ?_, fun g hg' hg'' ↦ ?_, fun g hg' hg'' ↦ ?_,
    fun Y hY hYB hω hYT ↦ ?_⟩
  · rw [(p.labelling h hw he hin hi' hi).letter s hs, p.record s hs]
    exact hm.lookup hR h0
  · exact a.available (p.tables h hs) hR f hst levels_flat (p.family hs) hα hg h0 hg' hg''
  · exact a.known (p.tables h hs) hR f hst levels_flat (p.family hs) hα hg hg' hg''
  exact a.good (p.tables h hs) hR f hst levels_flat (p.family hs) hα hg a.marked a.passing
    hsS hY hYB hω hYT

include p hw he hin hi' hsub hi hz a in
/-- Projection at a guide of a fan respects the signs. -/
theorem respects {k : ZFSet.{u}} (hk : k ∈ aleph1In M.carrier) :
    RespectsAt c e i W Z F.poset N δ k := by
  intro D A E hA hE hAE t ht r u G ⟨g⟩ n d C b hw' hv
  have h := a.here
  have hr := p.rows (h.one.symm ▸ hk)
  exact (p.inside hw he hin hi' hsub hi hz a).respects (h.base.stored h.ch) a.primitives
    (p.within hw he hin hi' hi a)
    (trans (tests_mem h.base.mem_X h.base.mem_S) a.signs_mem)
    ((c.numbering.mono h.sub).stem_at k) (fun q ↦ @hr q)
    (p.laws h hw he hin hi' hsub hi hk hz).1 (hz k hk) hA hE hAE ht g hw' hv

include p hw he hin hi' hsub hi hz in
/-- A fan step has all the properties used by the iteration. -/
theorem stepColumn (h : Prefix M V c.X c.S) : StepColumn c V e i W R Z F.poset where
  cover := p.cover h
  ccc := isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred
  law _ hk := (p.laws h hw he hin hi' hsub hi hk hz).1
  borel _ hk := (p.laws h hw he hin hi' hsub hi hk hz).2
  respects a _ hk _ := p.respects hw he hin hi' hsub hi hz a hk
  crosses a := .inr fun q hq ↦ by
    obtain ⟨k, hk, hm⟩ := p.exists_guide h hq
    exact ⟨k, a.model.toElemModel.omega_sub hk, omega_subset_aleph1In hk, hm⟩

end Model

end FanColumn

/-- The fan orders have labels read by their formula, with all the properties of a step. -/
theorem fan_solves (h : Prefix M V c.X c.S) (hw : W ∈ V.carrier) (he : e ∈ M.carrier)
    (hin : IsInjection I (aleph1In M.carrier) e) (hi' : i ∈ M.carrier) (hsub : i ⊆ I)
    (hi : i ∈ I) : (StepKind.fan c.spec.device).Solves c V e i W := by
  intro A ha R hr hc Z hz
  change FanCertificates _ c.spec.device c.m c.S (generated _ c.S (seeds M.carrier c.X c.S))
    CaptureGuides.flat c.spec.w c.spec.q c.spec.H i W A R at hc
  rw [← h.gen] at hc
  obtain ⟨F, rfl, p⟩ := c.fanColumn h hw ha hr hc
  refine ⟨_, p.stepColumn hw he hin hi' hsub hi ?_ h⟩
  rw [h.gen, h.one]
  exact hz

end TopologyByExample.Forcing.CaptureWide
