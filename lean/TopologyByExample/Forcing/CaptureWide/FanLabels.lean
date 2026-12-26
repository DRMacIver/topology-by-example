/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWide.FanStations
public import TopologyByExample.Forcing.CaptureSmall.StagePools
public import TopologyByExample.Forcing.CaptureFan.LabelRanks
public import TopologyByExample.Forcing.CaptureIteration.BorelLabels
public import TopologyByExample.Forcing.Capture.Cylinders

/-!
# Labelling all guides in a fan column

Each stage uses its own vertex and each stem contributes a distinct
tag. The input pool has none of these tags. The new pool admits all of
them, including tags inherited from a proper extension of the stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel


open CapturePatterns CaptureIteration CaptureStart CaptureTraces CaptureFrame

open CaptureSmall TreePoset
open CaptureGuides (flat levels_flat)
open Capture.Trace (Measurable)
open CaptureFan (Labelling)

variable {M V : CTM.{u}} {A i W R : ZFSet.{u}} (c : ColumnSetup M)

/-- The formula used on the fan part of the prefix. -/
def FanEntry (V : Set ZFSet.{u}) (A m W S B T Ω w e i R k F y : ZFSet.{u}) :=
  CaptureFan.LabelRule.Labelled V A m W S B T Ω w (apply w (apply e i)) R F (apply m k) y

theorem uniform_fanEntry : Uniform.{u} fun V _ ρ ↦
    FanEntry V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8)
      (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 13) := by
  unfold FanEntry
  uform_auto [CaptureFan.LabelRule.labelled]

namespace FanColumn

variable {c} {F : CaptureFan.System V.carrier} {I e η Z : ZFSet.{u}}
  (p : FanColumn c F i W R) (h : Prefix M V c.X c.S) (hw : W ∈ V.carrier)
  (he : e ∈ M.carrier) (hin : IsInjection I (aleph1In M.carrier) e)
  (ha : A ∈ M.carrier) (hsub : A ⊆ I) (hi : i ∈ A)

/-- The station at each stem uses only the signed table stored at that stem. -/
def labelling : Labelling F c.S c.X (tests V.carrier c.X c.S)
    (stagePool c.S c.spec.w e A (insert i i)) where
  alphabet := h.sub (stagePool.mem c.base.mem_S c.spec.vertices he ha
    (insert_mem (trans ha hi) (trans ha hi)))
  empty := TagPool.naturals (h.base.algebra h.sections).nat ZFSet.omega_zero
  sub := fun _ hz ↦ (mem_tagPool.mp hz).1
  m := c.m
  numbers := c.numbering.mono h.sub
  W := W
  guides := hw
  rows := p.rows
  w := c.spec.w
  vertices := h.sub c.spec.vertices
  b := apply c.spec.w (apply e i)
  vertex := h.sub (apply_mem c.spec.vertices (apply_mem he (trans ha hi)))
  fresh _ _ _ := stagePool.fresh c.spec.distinct hin hsub (hsub hi)
  R := R
  certs := p.mem
  node _ ht := (p.tables h ht).station (h.base.frame h.sections) (h.base.stored h.ch)
    levels_flat (p.family ht) (ZFSet.mem_singleton.mpr rfl)
    (tag.mem (h.base.frame h.sections) c.spec.distinct hin (hsub hi)
      ((h.base.algebra h.sections).toDomain.words ht))
  tag _ _ := rfl
  letter t ht := (CaptureTraces.read_restrict (p.signed t ht).1
    (fun _ ha ↦ ZFSet.mem_insert_of_mem _ ha) (ZFSet.mem_singleton.mpr rfl)).trans
    (p.record t ht).symm
  record t ht := (p.record t ht).symm
  read _ ht _ _ _ := Rule.stampLabel_iff (apply_mem
    (apply_mem p.mem (trans (finSeqs_mem_of_mem omega_mem) ht)) aleph1In_mem)
    (p.tables h ht).stamp_eq

include p h hw he hin ha hsub hi in
/-- The local law between the two stage pools. -/
theorem laws (hη : η ∈ aleph1In M.carrier)
    (hz : ∀ E ∈ V.carrier, E ⊆ ZFSet.prod F.poset.P
      (stagePool c.S c.spec.w e A (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e A i,
        LabelAt Z η E y ↔ FanEntry V.carrier F.poset.P c.m W c.S (tests V.carrier c.X c.S)
          (stagePool c.S c.spec.w e A (insert i i)) (aleph1In V.carrier) c.spec.w e i R η E y) :
    LabelLaw F.poset (stagePool c.S c.spec.w e A (insert i i))
      (stagePool c.S c.spec.w e A i) (apply W η) Z η ∧
    BorelLabels F.poset c.X c.S (stagePool c.S c.spec.w e A (insert i i))
      (stagePool c.S c.spec.w e A i) Z η := by
  let u := p.labelling h hw he hin ha hsub hi
  refine ⟨u.labelLaw (h.one.symm ▸ hη) (stagePool.anti (Plan.sub_succ i))
    (fun _ ht _ ↦ stagePool.here hi ((h.base.algebra h.sections).toDomain.words ht)) hz, ?_⟩
  intro v E hE hv hb l hl
  obtain ⟨f, hf⟩ := u.parameters h.base h.sections h.full.ccc hE hv hb
  have hs := u.numbers.stem_at η
  obtain ⟨g, hg, he⟩ := hf.graph hs
  refine ⟨g, hg, fun t ht z hzt ↦ ?_⟩
  have hcd := (hv _ ht).code
  have hv' := (hz _ hcd.mem hcd.sub _ (hl _ ht).1).mp (hl _ ht).2
  rw [he _ ht _ hzt, (hf.computes hs ht).mp hv']

end FanColumn

end TopologyByExample.Forcing.CaptureWide
