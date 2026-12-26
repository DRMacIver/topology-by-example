/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.ConeRows
public import TopologyByExample.Forcing.Capture.Steps.Cone.LabelLaw
public import TopologyByExample.Forcing.Capture.Signs.Small.StagePools
public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnGuides

/-!
# Certified cone columns at a proper cut

Read the table of station certificates with the ground numbering of the
guides. The tag of a guide is the selected stage vertex paired with its
index vertex. The corresponding labels can be computed by a single formula.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureTraces CaptureFrame CaptureIteration CaptureSmall TreePoset
open PositiveCone (Labelled SignedStation)

variable {M V : CTM.{u}} {n A i W R : ZFSet.{u}} (c : ColumnSetup M)

/-- Label the input graph at the indicated guide in a cone column. -/
def ConeEntry (V : Set ZFSet.{u}) (A S B T R w e i η F y : ZFSet.{u}) :=
  Labelled V A S B T (apply R η) w (tag w e i (apply w η)) F y

theorem uniform_coneEntry : Uniform.{u} fun V _ ρ ↦
    ConeEntry V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) := by
  unfold ConeEntry tag
  uform_auto [PositiveCone.labelled_formula 0 1 2 3 4 5 6 7 8]

/-- The cone constructor of the signed iteration admits an internal certificate. -/
theorem ColumnSetup.coneRows (h : Prefix M V c.X c.S) (hi : i ∈ M.carrier)
    (D : PositiveCone V.carrier c.X n) (p : D.Panel M.carrier (aleph1In V.carrier) W)
    (a : ∀ η ∈ aleph1In V.carrier, JointCheck.Signed V.carrier c.spec.device c.S
      (tests V.carrier c.X c.S) D.base (aleph1In V.carrier) c.spec.w c.spec.q
        (c.atGuide i (apply c.spec.w η)) (apply W η)) :
    ∃ R ∈ V.carrier, ConeRows V.carrier c.spec.device c.X c.S (tests V.carrier c.X c.S)
      (aleph1In V.carrier) c.spec.w c.spec.q c.spec.H i W D.poset.P R :=
  coneRows_exists h.base h.sections aleph1In_mem (h.sub c.spec.vertices)
    (h.sub c.spec.num) (h.sub c.spec.rows) (h.sub hi) D p a

/-- The data needed for labels and sign transfer, on the actual index set. -/
structure ConeColumn (D : PositiveCone V.carrier c.X n) (i W R : ZFSet.{u}) : Prop where
  /-- The table of certificates belongs to the prefix model. -/
  mem : R ∈ V.carrier
  /-- The guides form a cover in the sense of the iteration. -/
  cover : GuideCover D.poset (aleph1In M.carrier) W
  /-- Each row is a guide on the cone. -/
  guide : ∀ η ∈ aleph1In M.carrier, D.Guide (apply W η)
  /-- Each row carries a station for the prescribed sign schedule. -/
  station : ∀ η, ∀ hη : η ∈ aleph1In M.carrier, Nonempty
    (SignedStation (guide η hη) c.spec.device c.S c.spec.w c.spec.q
      (c.atGuide i (apply c.spec.w η)) (apply R η))

/-- Decode the table once in the given prefix. -/
theorem ColumnSetup.coneColumn (h : Prefix M V c.X c.S) (hw : W ∈ V.carrier)
    (ha : A ∈ V.carrier) (hr : R ∈ V.carrier)
    (a : ConeRows V.carrier c.spec.device c.X c.S (tests V.carrier c.X c.S)
      (aleph1In V.carrier) c.spec.w c.spec.q c.spec.H i W A R) :
    ∃ n, ∃ D : PositiveCone V.carrier c.X n, A = D.poset.P ∧ ConeColumn c D i W R := by
  obtain ⟨n, D, e, hc, hs⟩ := a.read h.base h.sections aleph1In_mem hw ha
  have he : IsInjection (aleph1In V.carrier) c.X c.spec.w := h.one.symm ▸ c.spec.distinct
  have ηV {η} (hη : η ∈ aleph1In M.carrier) : η ∈ aleph1In V.carrier := h.one.symm ▸ hη
  refine ⟨n, D, e, hr, h.one ▸ hc, fun η hη ↦ (hs η (ηV hη)).1, fun η hη ↦ ?_⟩
  exact (hs η (ηV hη)).1.signedStation h.base h.sections h.ch (h.sub c.spec.vertices)
    he (hs η (ηV hη)).2

namespace ConeColumn

variable {c} {D : PositiveCone V.carrier c.X n} {I e η Z : ZFSet.{u}}

/-- The label computation at a cone guide gives the exact comparison
law between consecutive pools in the final sign argument. -/
theorem labelLaw (p : ConeColumn c D i W R) (h : Prefix M V c.X c.S)
    (he : e ∈ M.carrier) (hin : IsInjection I (aleph1In M.carrier) e)
    (hi' : i ∈ M.carrier) (hsub : i ⊆ I) (hi : i ∈ I) (hη : η ∈ aleph1In M.carrier)
    (hz : ∀ F ∈ V.carrier, F ⊆ ZFSet.prod D.poset.P
      (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
        LabelAt Z η F y ↔ ConeEntry V.carrier D.poset.P c.S (tests V.carrier c.X c.S)
          (stagePool c.S c.spec.w e (insert i i)) R c.spec.w e i η F y) :
    LabelLaw D.poset (stagePool c.S c.spec.w e (insert i i))
      (stagePool c.S c.spec.w e i) (apply W η) Z η := by
  obtain ⟨a⟩ := p.station η hη
  have f := h.base.frame h.sections
  have hg := f.vertex (apply_mem_codomain c.spec.distinct.1 hη)
  have hk := tag.mem f c.spec.distinct hin hi hg
  have ht := h.sub (FreshPool.mem c.base.mem_S c.spec.vertices he (insert_mem hi' hi'))
  exact a.labelLaw hk h.base (apply_mem p.mem (h.sub (trans aleph1In_mem hη)))
    h.sections h.full.ccc h.ch ht (fun _ ht ↦ (mem_freshPool.mp ht).1)
    (fun _ ↦ stagePool.fresh hg)
    (FreshPool.anti (Plan.sub_succ i))
    (fun _ ↦ stagePool.here c.spec.distinct hin hsub hi) hz

end ConeColumn

end TopologyByExample.Forcing.CaptureWide
