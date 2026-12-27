/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.ColumnNode
public import TopologyByExample.Forcing.Capture.Interface.JointTest
public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.SignedChoice

/-!
# A joint requirement for prediction, coding and signed panels

A marked slot asks for a signed presentation of an order acting on a
tree. An ordinary slot asks for one signed filter at each finite word.
Read both tests using the parameters from the same ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureIteration CaptureFormula CaptureTraces CaptureFrame

variable {M V : CTM.{u}} {X S W U t i m Y : ZFSet.{u}}
  (s : CaptureSmall.Rule.Spec M.carrier S X (seeds M.carrier X S))

/-- Read all the data for the signed tree choice from a single parameter. -/
def signedTrees (N : CaptureSmall.Program.Device.{u}) : Requirement.{u} where
  test V _ W Z i T := With4 V Z fun a b w q ↦ With4 V a fun X S A H ↦
    ∃ C ∈ V, ∃ K ∈ V, b = ZFSet.pair C K ∧
      SignedChoice V N X S (generated V S A) C K T w q H i W
  uniform := by
    unfold With4 pack
    uform_auto [uniform_signedChoice N, Term.generated]

/-- The formula for every row, including requests to rule out a tree. -/
def columnTask (N : CaptureSmall.Program.Device.{u}) : Requirement.{u} :=
  joint (signedNode N).request (signedTrees N)

/-- Data for the tests at marked stages. -/
def panelData :=
  pack (pack X S (seeds M.carrier X S) s.H) (ZFSet.pair s.base.C s.base.K) s.w s.q

theorem panelData_mem (hb : Base M.carrier X S) : panelData s ∈ M.carrier :=
  pack_mem (pack_mem hb.mem_X s.base.domain s.base.generators s.rows)
    (pair_mem s.base.scales.widths.mem s.base.scales.sizes.mem) s.vertices s.num

theorem signedTrees_iff (h : Prefix M V X S) :
    (signedTrees s.device).test V.carrier W (panelData s) i Y ↔
      SignedChoice V.carrier s.device X S (tests V.carrier X S) s.base.C s.base.K
        Y s.w s.q s.H i W := by
  have ha := pack_mem h.base.mem_X (h.sub s.base.domain) (h.sub s.base.generators) (h.sub s.rows)
  have hc := h.sub s.base.scales.widths.mem
  have hk := h.sub s.base.scales.sizes.mem
  simp only [signedTrees, panelData, with4_iff ha (pair_mem hc hk) (h.sub s.vertices)
    (h.sub s.num), with4_iff h.base.mem_X (h.sub s.base.domain) (h.sub s.base.generators)
    (h.sub s.rows), h.gen]
  constructor
  · rintro ⟨C, -, K, -, he, hh⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hh
  exact fun hh ↦ ⟨_, hc, _, hk, rfl, hh⟩

/-- Constant parameter of the joint requirement. -/
def columnData (m : ZFSet.{u}) :=
  parameters (marker M.carrier) (ZFSet.pair m (signParameter s)) (panelData s)

theorem columnData_mem (hb : Base M.carrier X S) (hm : Numbering M.carrier m) :
    columnData s m ∈ M.carrier :=
  parameters_mem marker.mem (pair_mem hm.mem (signParameter_mem s)) (panelData_mem s hb)

theorem columnTask_iff (hb : Base M.carrier X S) (hm : Numbering M.carrier m)
    (h : Prefix M V X S) :
    (columnTask s.device).test V.carrier W (columnData s m) i Y ↔
      (marker M.carrier ∉ Y →
        (signedNode s.device).Presents V.carrier m (signParameter s) i Y W) ∧
      (marker M.carrier ∈ Y → SignedChoice V.carrier s.device X S (tests V.carrier X S)
        s.base.C s.base.K (Y \ {marker M.carrier}) s.w s.q s.H i W) := by
  have hz := h.sub (signParameter_mem s)
  rw [columnTask, columnData, joint_iff _ _ (h.sub marker.mem) (pair_mem (h.sub hm.mem) hz)
    (h.sub (panelData_mem s hb))]
  simp only [NodeTask.request_iff _ (h.sub hm.mem) hz, signedTrees_iff s h]

/-- The same recursion handles both kinds of request, regardless of the
choice of schedules for the signs. -/
theorem column_service (hb : Base M.carrier X S) (hm : Numbering M.carrier m) :
    Service M X S (columnData s m) (columnTask s.device)
      (NodeStage CaptureSmall.auxiliary (columnParameter s)).task where
  base := hb
  parameter := columnData_mem s hb hm
  choose := by
    intro V h i hi Y hy
    by_cases ht : marker M.carrier ∈ Y
    · have hw : IsInjection (aleph1In V.carrier) X s.w := h.one.symm ▸ s.distinct
      obtain ⟨W, hW, hp⟩ := signedChoice_exists h.sub h.base h.full h.ch h.localizes
        s.base.scales (h.sub s.vertices) hw s.accurate (h.sub s.num) (h.sub s.rows)
        (h.sub hi) (Y \ {marker M.carrier})
      exact ⟨W, hW, (columnTask_iff s hb hm h).mpr ⟨fun hn ↦ (hn ht).elim, fun _ ↦ hp⟩⟩
    obtain ⟨W, hw, hp⟩ := choose_columns s h (hm.mono h.sub) hi hy
    exact ⟨W, hw, (columnTask_iff s hb hm h).mpr ⟨fun _ ↦ hp, fun he ↦ (ht he).elim⟩⟩
  read := by
    intro V h i hi Y _ W hw ha
    obtain ⟨hf, ht⟩ := (columnTask_iff s hb hm h).mp ha
    by_cases he : marker M.carrier ∈ Y
    · obtain ⟨Q, hg, hr⟩ := (ht he).ordinary.read h.sub h.base h.full h.ch h.localizes
        s.base.scales hw
      exact ⟨Q, .marked hg he hr⟩
    exact column_response s h (hm.mono h.sub) hi hw he (hf he)


end TopologyByExample.Forcing.CaptureWide
