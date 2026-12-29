/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Germ
public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
public import TopologyByExample.Theorems.FixedPointChartArc
public import TopologyByExample.Theorems.FixedPointPlacement
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A small motion with a straight fixed set

Place the endpoint fixed set on the height axis by choosing a new chart.
The isotopy itself is unchanged and every fixed germ is locally realisable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open scoped unitInterval

variable {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]

/-- An arbitrarily small starting motion and coordinates containing all
fixed points on a compact totally disconnected part of a single line. -/
theorem initial (hc : ∀ x : X, ∃ e : V 3 → X, IsOpenEmbedding e ∧ e 0 = x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (J : Isotopy X) (e : E 2 → X), IsOpenEmbedding e ∧
      (∀ t x, dist (J.map t x) x < ε) ∧
      (∀ x, J.map 1 x = x → CanLocalize (J.map 1) x) ∧
      IsTotallyDisconnected {x | J.map 1 x = x} ∧
      ∀ x, J.map 1 x = x → ∃ s : ℝ, e (0, s) = x := by
  have hd := dense_small_chart_boxes hc (f := fun _ : Unit ↦ id) (fun _ ↦ continuous_id)
  obtain ⟨J, h, hn, hl⟩ := hd.inter_nhds_nonempty
    (inter_mem (ball_mem_nhds _ hε) (localizable hc))
  have hb : HasSmallChartBoxes 3 {x | J.map 1 x = x} := h ()
  obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨a, ha, -⟩ := hc x
  let T := heightEquiv 2
  let v : V 3 := T.symm (0, 1)
  have hv : v ≠ 0 := by
    intro hv
    have h' : ((0, 1) : E 2) = 0 := by
      rw [← T.apply_symm_apply (0, 1), show T.symm (0, 1) = 0 from hv, map_zero]
    exact one_ne_zero (congrArg Prod.snd h')
  obtain ⟨ψ, hψ⟩ := hb.place_in_perfect (by decide) hc (J.isCompact_coincidences continuous_id)
    (chartArc.perfect ha hv) (range_nonempty _)
  let e := ψ.symm ∘ a ∘ T.symm
  refine ⟨J, e, ψ.symm.isOpenEmbedding.comp
    (ha.comp T.symm.toHomeomorph.isOpenEmbedding),
    ((Isotopy.dist_lt_iff hε).mp (mem_ball.mp hn)).1, hl,
    hb.isTotallySeparated.isTotallyDisconnected,
    fun y hy ↦ ?_⟩
  obtain ⟨s, hs⟩ := hψ hy
  refine ⟨s, ψ.symm_apply_eq.mpr ?_⟩
  have hT : T.symm (0, (s : ℝ)) = (s : ℝ) • v := by
    unfold v
    rw [← map_smul]
    exact congrArg T.symm (Prod.ext (smul_zero _).symm (mul_one _).symm)
  change a (T.symm (0, (s : ℝ))) = ψ y
  rw [hT]
  exact hs

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
