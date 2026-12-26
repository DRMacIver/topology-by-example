/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.GoodStations
public import TopologyByExample.Forcing.Capture.Signs.Stages.ModelArithmetic
public import TopologyByExample.Forcing.Capture.Steps.Cone.Stamp

/-!
# The signs are good for every cone station of the model

The certificate of a guide on a positive cone belongs to the countable model,
so its club contains the height, and the scheme of that row answers the
requests of all tests in the model. The only closure property of these tests
that is needed is that a numerical column of a table is a table again.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Elementary CaptureFrame CaptureTraces CaptureSmall CaptureIteration
open CaptureSmall.Program CaptureSmall.Germ CaptureSmall.JointCheck Capture.Trace Filter

/-- One scheme realized in the guide gives both row laws, when the columns of
the available tables are available. -/
theorem CaptureSmall.JointStation.good_of_column {V : Set ZFSet.{u}} [TransitiveModel V]
    {S X B D U k L W Y Z q : ZFSet.{u}} {N : Device.{u}} (p : JointStation V S X B U k)
    (hn : N.Correct q) (hu : TestFilter B D U)
    (ho : ∀ n ∈ ZFSet.omega, RowPull S L fun x ↦ ZFSet.pair x n)
    (ha : Answer N S B D L (arraysOn S B S) p.s p.w q k Y Z U p.E p.Q p.c)
    (hZ : Z ∈ B) (hw : W ∈ L) (hω : ZFSet.omega ⊆ W) (hy : W ⊆ Y) : p.Good L W Z := by
  obtain ⟨b, _, hb, hh⟩ := ha
  have hr {R : ZFSet.{u} → Prop} (h : Requires S b R D) :=
    (p.letters.large R).mp (h.large hu.sub hb)
  constructor
  · intro v hv hv' t ht f hf hf' x hx hs y hy' he
    rcases he with h | ⟨hm, he⟩
    · have hl := (p.letters.large _).mp ((p.tables.fix hf' hx hy').mp h)
      exact hl.mono fun _ h ↦ by rw [h]
    have hw' : Levels.Wanted S (arraysOn S B S) p.E p.Q p.s p.w p.c k Z f x ↔ y ∈ Z := by
      have hl : p.Label f x y := .inr ⟨hm, he⟩
      refine ⟨?_, fun h ↦ ⟨y, h, hl⟩⟩
      rintro ⟨z, hz, h⟩
      exact (p.unique hf' hx).unique ⟨p.frame.alg.sub hZ hz, h⟩ ⟨hy', hl⟩ ▸ hz
    have hl := hr ((hh W hw hω hy v hv (Check.basis_iff.mpr hv')).1 f hf hf'
      _ (p.frame.alg.pair ht hx))
    simp only [Literal, unpack_pair] at hl
    exact hl.mono fun _ h ↦ (h (supported_iff.mpr hs) hm).trans hw'
  intro v hv hv' e he t ht n d C hw' hd
  obtain ⟨g, hg, heq⟩ := (ho _ (zfNat_mem_omega n)).series p.frame he
  refine p.evaluates_small (e := g) hn (fun _ hz ↦ heq _ (p.frame.alg.pair ht hz))
    hw' hd fun d hd n hn ↦ ?_
  exact Requires.large ((hh W hw hω hy v hv (Check.basis_iff.mpr hv')).2 g hg d hd n hn t ht)
    hu.sub hb

/-- A numerical column of a table in an elementary submodel belongs to the submodel. -/
theorem CaptureSmall.column_mem {V : Set ZFSet.{u}} [TransitiveModel V] {θ N S B : ZFSet.{u}}
    (hk : ElemModel V θ N) (hS : S ∈ N) (hB : B ∈ N) (a : Algebra S B) {n : ZFSet.{u}}
    (hn : n ∈ ZFSet.omega) : RowPull S (N ∩ B) fun x ↦ ZFSet.pair x n := by
  intro g hg
  obtain ⟨hg, hgB⟩ := ZFSet.mem_inter.mp hg
  have hn' := hk.omega_sub hn
  have : ∃ h ∈ N, h ∈ B ∧ ∀ t ∈ S, ∀ z ∈ S,
      ZFSet.pair t z ∈ h ↔ ZFSet.pair (ZFSet.pair t n) z ∈ g := by
    elem_witness [pure_left]
    obtain ⟨h, hh, he⟩ := row_pull a (.pair .var (.const (a.nat hn))) hgB
    exact ⟨h, hk.down (hk.member hB) hh, hh, he⟩
  obtain ⟨h, hh, hhB, he⟩ := this
  exact ⟨h, ZFSet.mem_inter.mpr ⟨hh, hhB⟩, he⟩

namespace CaptureWide.StageModel

variable {M V : CTM.{u}} {c : ColumnSetup M} {θ N e j i δ W g m U T : ZFSet.{u}}
  (a : StageModel c V θ N e j i δ) {C : PositiveCone V.carrier c.X m} {G : C.Guide U}
  (s : PositiveCone.SignedStation G c.spec.device c.S c.spec.w c.spec.q (c.atGuide i g) T)
  (hT : T ∈ N)

include a hT

/-- The components of a cone certificate in the model belong to the model. -/
theorem cone_entries : (s.r ∈ N ∧ s.b ∈ N) ∧ s.station.s ∈ N ∧ s.station.E ∈ N ∧
    s.station.Q ∈ N ∧ s.station.c ∈ N := by
  have hk := a.model.toElemModel
  obtain ⟨h₁, h₂⟩ := hk.unpair (s.stamp ▸ hT)
  obtain ⟨h₃, h₄⟩ := hk.unpair h₁
  obtain ⟨h₅, h₆⟩ := hk.unpair h₂
  exact ⟨⟨(hk.unpair h₃).2, (hk.unpair h₄).2⟩, (hk.unpair h₄).1, (hk.unpair h₅).1,
    (hk.unpair h₅).2, (hk.unpair h₆).1⟩

/-- The station of a cone certificate in the model handles the signs, for all tests in
the model and every pool of the model without tags of earlier stages. -/
theorem cone_good (hm : c.Marked N e i δ) (hp : c.Passing V N e i δ) (hg : g ∈ c.S)
    (ht : tag c.spec.w e i g ∈ c.S) (hW : W ∈ N) (hWB : W ∈ tests V.carrier c.X c.S)
    (hω : ZFSet.omega ⊆ W) (hs : W ⊆ stagePool c.S c.spec.w e i) :
    (s.station.retag ht).Good (N ∩ tests V.carrier c.X c.S) W (apply c.signs δ) := by
  have hk := a.model.toElemModel
  obtain ⟨⟨hr, hb⟩, -⟩ := a.cone_entries s hT
  have he := a.early_eq s.ranked hr
  have hδ : δ ∈ s.b := a.height ▸ a.model.height_mem_club hb s.club
  have hω' : ZFSet.omega ⊆ FreshPool c.S c.spec.w e (N ∩ i) :=
    FreshPool.naturals fun _ h ↦ s.station.frame.alg.nat h
  have hJ : c.atGuide i g ∈ V.carrier := apply_mem (hk.inside a.schedule)
    (pair_mem (hk.inside a.current) (trans (hk.inside a.space) hg))
  have ha := s.rows δ hδ _ ht _ a.signs_mem _
    (Levels.row_pool hJ (s.club.1 hδ) (hm g hg)) (hm g hg) hω'
    ((Rule.grading_iff c.spec.accurate).mpr (he.symm ▸ a.approved hp))
  rw [he] at ha
  exact (s.station.retag ht).good_of_column c.spec.accurate s.filter
    (fun n hn ↦ column_mem hk a.space a.algebra s.station.frame.alg hn) ha a.signs_mem
    (ZFSet.mem_inter.mpr ⟨hW, hWB⟩) hω
    (hs.trans (FreshPool.anti fun _ h ↦ (ZFSet.mem_inter.mp h).2))

end CaptureWide.StageModel

end TopologyByExample.Forcing
