/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Covering
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Serve
public import TopologyByExample.Forcing.Capture.Signs.Steps.Wide.FanColumns
public import TopologyByExample.Forcing.Capture.Interface.NodeTask
public import TopologyByExample.Forcing.Capture.Interface.GuideOrders
public import TopologyByExample.Forcing.Capture.Interface.Service

/-!
# Column coding with a signed filter at each stem

The common filter requirements and one signed answer are requested
at each node. The sign record supplies prediction or column coding
according to the contents of the slot.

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

/-- The part of the parameters concerning the filter at a node. -/
def signParameter := ZFSet.pair (pack S (seeds M.carrier X S) s.base.C s.base.K) s.key

theorem signParameter_mem : signParameter s ∈ M.carrier :=
  pair_mem (pack_mem s.base.domain s.base.generators s.base.scales.widths.mem
    s.base.scales.sizes.mem) s.key_mem

/-- The node filter must be the one named in a signed certificate. -/
def signedNode (N : CaptureSmall.Program.Device.{u}) : NodeTask.{u} where
  test V _ U Z i Y t := ∃ a ∈ V, ∃ b ∈ V, Z = ZFSet.pair a b ∧ Common V U a ∧
    ∃ R ∈ V, U = apply R ∅ ∧ CaptureSmall.Rule.fanAux N V R b i Y t
  uniform := by uform_auto [common, Term.value, CaptureSmall.Rule.fan_uniform N]

theorem signedNode_iff (h : Prefix M V X S) (hu : U ∈ V.carrier) :
    (signedNode s.device).test V.carrier U (signParameter s) i Y t ↔
      Capture.Trace.NodeFilter M.carrier V.carrier S (tests V.carrier X S) U ∧
      ∃ R ∈ V.carrier, U = apply R ∅ ∧
        CaptureSmall.Rule.fanAux s.device V.carrier R s.key i Y t := by
  have hc := common_iff h.sub s.base.domain s.base.generators s.base.scales h.gen
    (h.base.algebra h.sections) hu
  constructor
  · rintro ⟨a, -, b, -, he, hU, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hc.mp hU, hr⟩
  rintro ⟨hU, hr⟩
  exact ⟨_, h.sub (pack_mem s.base.domain s.base.generators s.base.scales.widths.mem
    s.base.scales.sizes.mem), _, h.sub s.key_mem, rfl, hc.mpr hU, hr⟩

/-- The prediction and column requirements that persist at every node. -/
def columnParameter := s.base.token (CaptureSmall.token M.carrier s.L s.params.x)

theorem columnParameter_mem : columnParameter s ∈ M.carrier :=
  s.base.token_mem (CaptureSmall.token_mem s.letters s.params.family.mem)

theorem column_stage (h : Prefix M V X S) (hi : i ∈ M.carrier) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : U ∈ V.carrier) (ha : (signedNode s.device).test V.carrier U (signParameter s) i Y t) :
    Stage CaptureSmall.auxiliary V.carrier U (columnParameter s) i Y := by
  obtain ⟨hn, R, _, rfl, hr⟩ := (signedNode_iff s h hu).mp ha
  obtain ⟨-, hp, hc⟩ := (s.fan_read h.sub h.one h.gen (h.sub hi)
    (trans (finSeqs_mem_of_mem omega_mem) ht)).mp hr
  exact (s.base.stage_iff h.sub (CaptureSmall.token_mem s.letters s.params.family.mem) h.gen
    (h.base.algebra h.sections) hu).mpr ⟨hn, hp, fun hy ↦
      (CaptureSmall.extra_iff h.sub h.one s.letters s.params.family.mem).mpr (hc hy)⟩

/-- The signed construction can be carried out independently at every stem. -/
theorem choose_columns (h : Prefix M V X S) (hm : Numbering V.carrier m)
    (hi : i ∈ M.carrier) (hy : Y ∈ V.carrier) :
    ∃ W ∈ V.carrier, (signedNode s.device).Presents V.carrier m (signParameter s) i Y W := by
  apply NodeTask.choose _ hm (h.sub (signParameter_mem s)) (h.sub hi) hy
  intro t ht
  obtain ⟨R, hr, hn, ha⟩ := s.serve_fan h.base (h.base.frame h.sections) (h.base.stored h.ch)
    h.full.ccc h.sub h.one h.gen h.configurations (h.sub hi)
    (Plan.valid s.params h.sub h.one h.reals) hy (trans (finSeqs_mem_of_mem omega_mem) ht)
  exact ⟨_, hn.mem, hn.ultra, (signedNode_iff s h hn.mem).mpr ⟨hn, R, hr, rfl, ha⟩⟩

/-- Forgetting the extra certificates recovers the required coding and prediction. -/
theorem column_response (h : Prefix M V X S) (hm : Numbering V.carrier m) (hi : i ∈ M.carrier)
    (hw : W ∈ V.carrier) (hn : marker M.carrier ∉ Y)
    (ha : (signedNode s.device).Presents V.carrier m (signParameter s) i Y W) :
    ∃ Q, Response M V X S W i Y (NodeStage CaptureSmall.auxiliary (columnParameter s)).task Q := by
  obtain ⟨U, hu, hh, hr, ht⟩ := ha
  let F := familySystem hu hh
  have hv (t) (ht : t ∈ finSeqs ZFSet.omega) :=
    fanAt_mem hu (trans (finSeqs_mem_of_mem omega_mem) ht)
  exact ⟨F.poset, .ordinary (.fan F hm ((familyRows_iff hu hh hw).mp hr)
    (fun t hs ↦ ((signedNode_iff s h (hv t hs)).mp (ht t hs)).1)) hn ⟨F, rfl,
      fun t hs ↦ column_stage s h hi hs (hv t hs) (ht t hs)⟩⟩

end TopologyByExample.Forcing.CaptureWide
