/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphDraft
public import TopologyByExample.Spaces.JonesGraphAxisFamilies

/-!
# Joint evaluation of drafts

All four coefficients depend continuously on the parameter and input.
In particular skew evaluation is continuous jointly in both variables.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Draft

theorem data_continuous : Continuous (fun d : Draft ↦ d.val.val) :=
  continuous_subtypeVal.comp continuous_subtypeVal

theorem varies : AxisMap.Varies Draft.axis := by
  have hc := data_continuous.comp (continuous_fst (Y := ℝ))
  refine ⟨?_, ?_⟩
  · exact continuous_snd.add (hc.fst.fst.eval continuous_snd)
  exact continuous_const.add (hc.fst.snd.eval continuous_snd)

theorem scale_continuous : Continuous (fun z : Draft × ℝ ↦ (z.1.skew.over z.2).scale) :=
  continuous_const.add ((data_continuous.comp continuous_fst).snd.fst.eval continuous_snd)

theorem bias_continuous : Continuous (fun z : Draft × ℝ ↦ (z.1.skew.over z.2).bias) :=
  (data_continuous.comp continuous_fst).snd.snd.eval continuous_snd

theorem continuous_action : Continuous (fun z : Draft × Plane ↦ z.1.skew z.2) := by
  have h : Continuous (fun z : Draft × Plane ↦ (z.1, z.2.1)) :=
    continuous_fst.prodMk continuous_snd.fst
  have hh := varies.eval.comp h
  have hs := scale_continuous.comp h
  have hb := bias_continuous.comp h
  have hy : Continuous (fun z : Draft × Plane ↦ z.2.2) := continuous_snd.snd
  have hm := hh.prodMk ((hs.mul hy).add hb)
  exact hm

end Draft

end TopologyByExample.JonesGraph
