/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnGuides
public import TopologyByExample.Forcing.Capture.Signs.Small.StagePools
public import TopologyByExample.Forcing.Capture.Signs.Small.StampLabel
public import TopologyByExample.Forcing.Capture.Signs.Small.SignedStation
public import TopologyByExample.Forcing.Capture.Steps.Branch.Signed
public import TopologyByExample.Forcing.FormulaMeta.Parameters
public import TopologyByExample.Forcing.Internal.Choose

/-!
# Certified tree columns

A tree step is stored as the set of its regions, the table of the regions
marked by each guide, and a table with one signed graph for every guide. One
internal formula recognises such tables. Decoding it gives the tree back,
together with the stations of every guide at all levels at once.

A name for an element of a pool is read on the nodes of one level. Its label
at a guide is the tag which the station at that level assigns to the resulting
sequence of values.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureTraces CaptureFrame CaptureIteration CaptureSmall TreePoset
open CaptureBranch CaptureGuides
open CaptureSmall.Program (Device)
open CaptureSmall.Germ (atLetter)
open CaptureFormula (Limits limits limits_of_sub)
open Capture.Trace (Large Algebra Measurable inhabited)

section Rows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B Ω π w q H i W A R U : ZFSet.{u}} {N : Device.{u}}

/-- The internal description of the guides of a tree. -/
def TreePanel (V : Set ZFSet.{u}) [TransitiveModel V] (Ω π S B U : ZFSet.{u}) : Prop :=
  (∀ η ∈ Ω, ZFSet.IsFunc Ω (powersetIn V (powersetIn V ZFSet.omega)) (guideAt Ω U η) ∧
    (∀ α ∈ Ω, Ultra V (apply (guideAt Ω U η) α) ∧ Limits S B (apply (guideAt Ω U η) α)) ∧
    ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → ∀ Y ∈ apply (guideAt Ω U η) α,
      Large (apply (guideAt Ω U η) β) fun l ↦ down π β α l ∈ Y) ∧
  (∀ η ∈ Ω, ∃ k ∈ ZFSet.omega, ({k} : ZFSet.{u}) ∈ apply (guideAt Ω U η) η) ∧
    ∀ α ∈ Ω, ∀ k ∈ ZFSet.omega, ∃ η ∈ Ω, ({k} : ZFSet.{u}) ∈ apply (guideAt Ω U η) α

/-- The same formula describes the guides in every model. -/
theorem uniform_treePanel : Uniform.{u} fun V _ ρ ↦
    TreePanel V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold TreePanel guideAt Large down
  uform_auto [Formula.levelUltra, limits]

/-- The description says that the table is a panel. -/
theorem treePanel_iff (h : Algebra S B) (ho : Ω ∈ V) (hu : U ∈ V) :
    TreePanel V Ω π S B U ↔ Panel V Ω π S B U := by
  have hl {D} (hd : Ultra V D) : Limits S B D ↔ Measurable S B D :=
    limits_of_sub h fun _ ha _ hl ↦ h.nat (((mem_powersetIn omega_mem).mp (hd.sub ha)).2 hl)
  constructor
  · rintro ⟨hf, hp, hc⟩
    refine ⟨hu, fun η hη ↦ ?_, hp, hc⟩
    obtain ⟨hg, ha, hb⟩ := hf η hη
    exact ⟨restrict_mem (apply_mem hu (trans ho hη)) ho, hg, fun _ hα ↦ (ha _ hα).1,
      fun _ hα ↦ (ha _ hα).1.witness, hb, fun _ hα ↦ (hl (ha _ hα).1).mp (ha _ hα).2⟩
  · intro p
    refine ⟨fun η hη ↦ ?_, p.principal, p.covers⟩
    have f := p.family η hη
    exact ⟨f.func, fun _ hα ↦ ⟨f.ultra _ hα, (hl (f.ultra _ hα)).mpr (f.limits _ hα)⟩, f.pull⟩

/-- A tree order, the table of its marked regions and a signed graph for every guide. -/
def TreeRows (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (S B Ω w q H i W A R : ZFSet.{u}) :=
  ∃ U ∈ V, Tall V Ω (apply U Ω) ∧ A = regions V Ω (apply U Ω) ∧
    TreePanel V Ω (apply U Ω) S B U ∧ Formula.MarkedRows V Ω W U ∧
    ∀ η ∈ Ω, restrict (apply R η) Ω = guideAt Ω U η ∧
      Rule.Signed N S B Ω Ω (apply U Ω) w q (apply H (ZFSet.pair i (apply w η))) (apply R η)

/-- The same formula recognises these tables in every model. -/
theorem uniform_treeRows (N : Device.{u}) : Uniform.{u} fun V _ ρ ↦
    TreeRows V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) := by
  unfold TreeRows
  uform_auto [Formula.tall, Formula.conditions, uniform_treePanel, Formula.markedRows,
    Formula.cut, Formula.guide, Rule.signed N 0 1 2 3 4 5 6 7 8]

/-- Choose one signed graph for every guide inside the model. -/
theorem treeRows_exists (h : Algebra S B) (ho : Ω ∈ V) (hS : S ∈ V) (hB : B ∈ V)
    (hw : w ∈ V) (hq : q ∈ V) (hh : H ∈ V) (hi : i ∈ V) (D : Data V Ω U)
    (r : GuideRows Ω W (Valid V Ω U)) (p : Panel V Ω (apply U Ω) S B U)
    (a : ∀ η ∈ Ω, ∃ R ∈ V, restrict R Ω = guideAt Ω U η ∧
      Rule.Signed N S B Ω Ω (apply U Ω) w q (apply H (ZFSet.pair i (apply w η))) R) :
    ∃ R ∈ V, TreeRows V N S B Ω w q H i W D.poset.P R := by
  have hu := D.mem
  have hd : Definable2 V fun η R ↦ restrict R Ω = guideAt Ω U η ∧
      Rule.Signed N S B Ω Ω (apply U Ω) w q (apply H (ZFSet.pair i (apply w η))) R := by
    zfparams [ho, hu, hS, hB, hw, hq, hh, hi] using
      [Formula.cut, Formula.guide, Rule.signed N 0 1 2 3 4 5 6 7 8]
  obtain ⟨R, hr, -, -, -, he⟩ := exists_selector_in_model ho hd a
  exact ⟨R, hr, U, hu, D.system, rfl, (treePanel_iff h ho hu).mpr p, r, he⟩

/-- The values of a name on the nodes of one level are listed by an array which ignores its
parameter, and the certificate at the guide gives the tag of this list. -/
def TreeEntry (V : Set ZFSet.{u}) (A S B T Ω w e i R k F y : ZFSet.{u}) :=
  y ∈ S ∧ ∃ α ∈ Ω, ∃ f ∈ B, ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S f ∧
    (∀ x ∈ S, ∀ n ∈ ZFSet.omega, atLetter f x n = atLetter f ∅ n) ∧
    (∀ n ∈ ZFSet.omega, atLetter f ∅ n ∈ T ∧
      ∃ p ∈ A, ZFSet.pair α n ∈ p ∧ ZFSet.pair p (atLetter f ∅ n) ∈ F) ∧
    Rule.StampLabel V S (apply (apply R k) Ω) w (tag w e i (apply w k)) (ZFSet.pair α f) ∅ y

/-- The same formula computes the labels in every model. -/
theorem uniform_treeEntry : Uniform.{u} fun V _ ρ ↦
    TreeEntry V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) := by
  unfold TreeEntry atLetter tag
  uform_auto [Rule.stampLabel 0 1 2 3 4 5 6]

end Rows

section Columns

variable {M V : CTM.{u}} {A i W R U : ZFSet.{u}} (c : ColumnSetup M)

/-- The tree constructor of the signed iteration admits an internal certificate. -/
theorem ColumnSetup.treeRows (h : Prefix M V c.X c.S) (hi : i ∈ M.carrier)
    (H : Data V.carrier (aleph1In V.carrier) U)
    (r : GuideRows (aleph1In V.carrier) W (Valid V.carrier (aleph1In V.carrier) U))
    (p : Panel V.carrier (aleph1In V.carrier) (apply U (aleph1In V.carrier)) c.S
      (tests V.carrier c.X c.S) U)
    (a : ∀ η ∈ aleph1In V.carrier, ∃ R ∈ V.carrier,
      restrict R (aleph1In V.carrier) = guideAt (aleph1In V.carrier) U η ∧
      Rule.Signed c.spec.device c.S (tests V.carrier c.X c.S) (aleph1In V.carrier)
        (aleph1In V.carrier) (apply U (aleph1In V.carrier)) c.spec.w c.spec.q
        (c.atGuide i (apply c.spec.w η)) R) :
    ∃ R ∈ V.carrier, TreeRows V.carrier c.spec.device c.S (tests V.carrier c.X c.S)
      (aleph1In V.carrier) c.spec.w c.spec.q c.spec.H i W H.poset.P R :=
  treeRows_exists (h.base.algebra h.sections) aleph1In_mem h.base.mem_S
    (tests_mem h.base.mem_X h.base.mem_S) (h.sub c.spec.vertices) (h.sub c.spec.num)
    (h.sub c.spec.rows) (h.sub hi) H r p a

/-- A decoded tree column: the guides, and a common table of stations for each of them. -/
structure TreeColumn (H : Data V.carrier (aleph1In V.carrier) U) (i W R : ZFSet.{u}) :
    Prop where
  /-- The table of certificates belongs to the prefix model. -/
  mem : R ∈ V.carrier
  /-- The guides form a cover in the sense of the iteration. -/
  cover : GuideCover H.poset (aleph1In M.carrier) W
  /-- Each row lists the regions marked by its guide. -/
  rows : GuideRows (aleph1In V.carrier) W (Valid V.carrier (aleph1In V.carrier) U)
  /-- The records are guides for the tests of this column. -/
  panel : Panel V.carrier (aleph1In V.carrier) (apply U (aleph1In V.carrier)) c.S
    (tests V.carrier c.X c.S) U
  /-- The filters of a guide are recorded in its certificate. -/
  record : ∀ η ∈ aleph1In M.carrier,
    restrict (apply R η) (aleph1In V.carrier) = guideAt (aleph1In V.carrier) U η
  /-- Each row carries stations at all levels for the prescribed sign schedule. -/
  stations : ∀ η ∈ aleph1In M.carrier, Nonempty (Rule.Stations V.carrier c.spec.device c.S c.X
    (tests V.carrier c.X c.S) (aleph1In V.carrier) (apply U (aleph1In V.carrier))
    c.spec.w c.spec.q (c.atGuide i (apply c.spec.w η)) (apply R η))

/-- Decode the table once in the given prefix. -/
theorem ColumnSetup.treeColumn (h : Prefix M V c.X c.S) (hr : R ∈ V.carrier)
    (a : TreeRows V.carrier c.spec.device c.S (tests V.carrier c.X c.S)
      (aleph1In V.carrier) c.spec.w c.spec.q c.spec.H i W A R) :
    ∃ U, ∃ H : Data V.carrier (aleph1In V.carrier) U,
      A = H.poset.P ∧ TreeColumn c H i W R := by
  have ho := aleph1In_mem (M := V.carrier)
  obtain ⟨U, hu, ht, rfl, hp, r, hs⟩ := a
  have p := (treePanel_iff (h.base.algebra h.sections) ho hu).mp hp
  let H : Data V.carrier (aleph1In V.carrier) U := ⟨hu, ht, _, _, p⟩
  have ηV {η} (hη : η ∈ aleph1In M.carrier) : η ∈ aleph1In V.carrier := h.one.symm ▸ hη
  refine ⟨U, H, rfl, hr, h.one ▸ H.cover r, r, p, fun η hη ↦ (hs η (ηV hη)).1, fun η hη ↦ ?_⟩
  obtain ⟨he, hh⟩ := hs η (ηV hη)
  exact hh.stations (apply_mem hr (trans ho (ηV hη))) c.spec.accurate (h.sub c.spec.vertices)
    (h.one.symm ▸ c.spec.distinct) (h.base.frame h.sections) (h.base.stored h.ch) ht.levels
    (he.symm ▸ p.family η (ηV hη))

namespace TreeColumn

variable {c} {H : Data V.carrier (aleph1In V.carrier) U} {η : ZFSet.{u}}

/-- The filters stored in the certificate of a guide form a coherent family. -/
theorem family (p : TreeColumn c H i W R) (h : Prefix M V c.X c.S)
    (hη : η ∈ aleph1In M.carrier) :
    Family V.carrier c.S (tests V.carrier c.X c.S) (aleph1In V.carrier)
      (apply U (aleph1In V.carrier)) inhabited
      (restrict (apply R η) (aleph1In V.carrier)) :=
  (p.record η hη).symm ▸ p.panel.family η (h.one.symm ▸ hη)

end TreeColumn

end Columns

end TopologyByExample.Forcing.CaptureWide
