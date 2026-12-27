/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Covering
public import TopologyByExample.Forcing.Capture.Steps.Wide.JointTest
public import TopologyByExample.Forcing.Capture.Steps.Wide.Response

/-!
# Combining ordinary graph coding with the tree requests

The stage parameter consists of the numbering, the ordinary graph
task and the generators and scales for the tree panels. The fan and
tree alternatives use the same localization statement in the prefix
extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureIteration CaptureFrame CaptureTraces CaptureFormula

variable {M V : CTM.{u}} {X S W m i Y : ZFSet.{u}}
  (D : Data M.carrier S X (seeds M.carrier X S)) (P : CreatureQSet.Params M.carrier)

/-- The code read by the current model when the task is marked. -/
def treeParameter := pack X S (seeds M.carrier X S) (ZFSet.pair D.C D.K)

theorem treeParameter_mem (hb : Base M.carrier X S) : treeParameter D ∈ M.carrier :=
  pack_mem hb.mem_X D.domain D.generators (pair_mem D.scales.widths.mem D.scales.sizes.mem)

/-- All parameters needed to choose the next family in a prefix extension. -/
def graphParameter (m : ZFSet.{u}) :=
  parameters (marker M.carrier) (ZFSet.pair m (D.token (D.graphs P))) (treeParameter D)

theorem graphParameter_mem (hb : Base M.carrier X S) (hm : Numbering M.carrier m) :
    graphParameter D P m ∈ M.carrier :=
  parameters_mem marker.mem (pair_mem hm.mem (D.token_mem (D.graphs_mem P)))
    (treeParameter_mem D hb)

theorem graph_iff (hb : Base M.carrier X S) (hm : Numbering M.carrier m)
    (h : Prefix M V X S) :
    (joint (fans graph) trees).test V.carrier W (graphParameter D P m) i Y ↔
      (marker M.carrier ∉ Y → FanTest graph V.carrier m (D.token (D.graphs P)) i Y W) ∧
      (marker M.carrier ∈ Y → TreeChoice V.carrier X S (tests V.carrier X S) D.C D.K
        (Y \ {marker M.carrier}) W) := by
  have hz := h.sub (D.token_mem (D.graphs_mem P))
  rw [graphParameter, joint_iff _ _ (h.sub marker.mem) (pair_mem (h.sub hm.mem) hz)
    (h.sub (treeParameter_mem D hb)), treeParameter, h.gen]
  simp only [fans_iff graph (h.sub hm.mem) hz, trees_iff h.base.mem_X (h.sub D.domain)
    (h.sub D.generators) (h.sub D.scales.widths.mem) (h.sub D.scales.sizes.mem)]

private theorem graph_fan (h : Prefix M V X S) (hm : Numbering V.carrier m)
    (hw : W ∈ V.carrier) (hn : marker M.carrier ∉ Y)
    (hf : FanTest graph V.carrier m (D.token (D.graphs P)) i Y W) :
    ∃ Q, Response M V X S W i Y (ConstantStage graph (D.token (D.graphs P))).task Q := by
  obtain ⟨U, hu, hh, hs, hr⟩ := hf
  have hnode := ((D.stage_iff h.sub (D.graphs_mem P) h.gen
    (h.base.algebra h.sections) hu).mp hs).1
  let F := CaptureFan.const hu hh
  exact ⟨F.poset, .ordinary (.fan F hm ((fanRows_iff hu hh hw).mp hr) (fun _ _ ↦ hnode))
    hn ⟨F, rfl, U, hu, hh, rfl, hs⟩⟩

/-- Every prefix admits a family, and every accepted family fulfils the request. -/
theorem graph_service (hb : Base M.carrier X S) (hm : Numbering M.carrier m) :
    Service M X S (graphParameter D P m) (joint (fans graph) trees)
      (ConstantStage graph (D.token (D.graphs P))).task where
  base := hb
  parameter := graphParameter_mem D P hb hm
  choose := by
    intro V h i _ Y hy
    by_cases ht : marker M.carrier ∈ Y
    · obtain ⟨W, hw, hp⟩ := treeChoice_exists h.sub h.base h.full h.ch h.localizes D.scales
        (Y \ {marker M.carrier})
      exact ⟨W, hw, (graph_iff D P hb hm h).mpr ⟨fun hn ↦ (hn ht).elim, fun _ ↦ hp⟩⟩
    obtain ⟨W, hw, hp⟩ := fanTest_exists (hm.mono h.sub)
      (D.serve_graph (j := i) h.sub h.one h.gen (h.base.frame h.sections)
        (h.base.stored h.ch) h.configurations hy (Plan.valid P h.sub h.one h.reals))
    exact ⟨W, hw, (graph_iff D P hb hm h).mpr ⟨fun _ ↦ hp, fun he ↦ (ht he).elim⟩⟩
  read := by
    intro V h i _ Y _ W hw ha
    obtain ⟨hf, ht⟩ := (graph_iff D P hb hm h).mp ha
    by_cases he : marker M.carrier ∈ Y
    · obtain ⟨Q, hg, hr⟩ := (ht he).read h.sub h.base h.full h.ch h.localizes D.scales hw
      exact ⟨Q, .marked hg he hr⟩
    exact graph_fan D P h (hm.mono h.sub) hw he (hf he)

end TopologyByExample.Forcing.CaptureWide
