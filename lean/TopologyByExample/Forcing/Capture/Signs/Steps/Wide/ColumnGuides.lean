/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.ColumnSetup

/-!
# Signed guides recovered from a scheduled row

Each row presents one of three kinds of orders. For the splitting
argument we keep the guides and their certificates, independently
of the calendar request that caused the row to be selected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel


open CapturePatterns CaptureIteration CaptureStart CaptureTraces CaptureFrame

open CaptureBranch
open CaptureSmall.Rule (Signed)

variable {M V : CTM.{u}} {Ω W i Y : ZFSet.{u}} (c : ColumnSetup M)

/-- The sign schedule for one guide at one stage. -/
abbrev ColumnSetup.atGuide (c : ColumnSetup M) (i g : ZFSet.{u}) :=
  apply c.spec.H (ZFSet.pair i g)

/-- The row, retaining the signed witnesses for every guide. -/
inductive ColumnGuides (c : ColumnSetup M) (V : CTM.{u}) (Ω i W : ZFSet.{u}) : Prop
  | fan (F : CaptureFan.System V.carrier)
      (rows : GuideRows Ω W fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply c.m d))
      (nodes : ∀ t ∈ finSeqs ZFSet.omega, Capture.Trace.NodeFilter M.carrier V.carrier
        c.S (tests V.carrier c.X c.S) (F.fan t))
      (signs : ∀ t ∈ finSeqs ZFSet.omega, ∃ R ∈ V.carrier, F.fan t = apply R ∅ ∧
        Signed c.spec.device c.S (tests V.carrier c.X c.S) Ω {∅} CaptureGuides.flat
          c.spec.w c.spec.q (c.atGuide i t) R)
  | tree {U : ZFSet.{u}} (H : Data V.carrier Ω U)
      (rows : GuideRows Ω W (Valid V.carrier Ω U))
      (panel : Panel V.carrier Ω (apply U Ω) c.S (tests V.carrier c.X c.S) U)
      (signs : ∀ η ∈ Ω, ∃ R ∈ V.carrier, restrict R Ω = guideAt Ω U η ∧
        Signed c.spec.device c.S (tests V.carrier c.X c.S) Ω Ω (apply U Ω)
          c.spec.w c.spec.q (c.atGuide i (apply c.spec.w η)) R)
  | cone {n : ZFSet.{u}} (D : PositiveCone V.carrier c.X n) (panel : D.Panel M.carrier Ω W)
      (signs : ∀ η ∈ Ω, CaptureSmall.JointCheck.Signed V.carrier c.spec.device c.S
        (tests V.carrier c.X c.S) D.base Ω c.spec.w c.spec.q
          (c.atGuide i (apply c.spec.w η)) (apply W η))

namespace ColumnGuides

variable (h : Prefix M V c.X c.S) (hi : i ∈ M.carrier) (hw : W ∈ V.carrier)

include h hw in
theorem of_tree
    (a : SignedChoice V.carrier c.spec.device c.X c.S (tests V.carrier c.X c.S)
      c.spec.base.C c.spec.base.K Y c.spec.w c.spec.q c.spec.H i W) :
    ColumnGuides c V (aleph1In V.carrier) i W := by
  let L := effective_tall (V := V.carrier) (X := Y) rfl
  obtain ⟨J, -, hj, π, -, rfl, a⟩ := a
  rcases a with ⟨-, ht⟩ | hc
  · obtain ⟨U, _, e, p, _, r, s⟩ := ht.read h.sub c.spec.base.scales
      (h.base.algebra h.sections) aleph1In_mem
    refine .tree (p.data L e) r (e.symm ▸ p) ?_
    intro η hη
    obtain ⟨R, hr, ha, he⟩ := (s η hη).read
    rw [hj _ hη] at ha
    exact ⟨R, hr, he, e.symm ▸ ha⟩
  obtain ⟨n, D, s, -⟩ := hc.read h.sub h.base h.full h.ch h.localizes
    c.spec.base.scales L.sets hw
  refine .cone D s.toPanel ?_
  intro η hη
  have hs := s.signed η hη
  rw [hj _ hη] at hs
  exact hs

include h hi hw in
/-- Read the signed presentation directly from a successful request. -/
theorem of_test
    (a : (columnTask c.spec.device).test V.carrier W (columnData c.spec c.m) i Y) :
    ColumnGuides c V (aleph1In V.carrier) i W := by
  obtain ⟨hf, ht⟩ := (columnTask_iff c.spec c.base c.numbering h).mp a
  by_cases hY : marker M.carrier ∈ Y
  · exact of_tree c h hw (ht hY)
  obtain ⟨U, hu, hh, hr, ha⟩ := hf hY
  have hs (t) (ht : t ∈ finSeqs ZFSet.omega) := (signedNode_iff c.spec h
    (fanAt_mem hu (trans (finSeqs_mem_of_mem omega_mem) ht))).mp (ha t ht)
  refine .fan (familySystem hu hh) ((familyRows_iff hu hh hw).mp hr)
    (fun t ht ↦ (hs t ht).1) ?_
  intro t ht
  obtain ⟨R, hm, he, hk⟩ := (hs t ht).2
  exact ⟨R, hm, he, ((c.spec.fan_read h.sub h.one h.gen (h.sub hi)
    (trans (finSeqs_mem_of_mem omega_mem) ht)).mp hk).1⟩

end ColumnGuides


end TopologyByExample.Forcing.CaptureWide
