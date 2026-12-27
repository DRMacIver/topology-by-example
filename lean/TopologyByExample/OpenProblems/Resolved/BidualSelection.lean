/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.CwnRefine
import TopologyByExample.OpenProblems.Resolved.ReflexiveGenerators
import Mathlib.Analysis.LocallyConvex.Separation

/-!
# Selections with values in reflexive Banach spaces, for reflexivity by the bidual

The selection theorem for lower semicontinuous maps into reflexive Banach spaces is proved in
`ReflexiveGenerators` for reflexivity in Šmulian's form: every decreasing sequence of nonempty
closed bounded convex sets has nonempty intersection. We show that a Banach space for which the
canonical map to the bidual is surjective has this property, by taking a limit along an ultrafilter
of the functionals given by a sequence of points of the sets. This answers TBE-OP-2618, the
reflexive version of the Choban–Gutev–Nedev problem recorded by Repovš and Semenov in *Recent
Progress in General Topology III*, in the affirmative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.BidualSelection

/-- A space with a surjective canonical map to the bidual is reflexive in Šmulian's form. -/
private theorem smulian {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (hE : RecentProgress3Part2.IsReflexiveBanach E) : QagtPartQ2.IsReflexiveBanach E := by
  refine ⟨hE.1, fun F hF hFn ↦ ?_⟩
  choose y hy using fun n ↦ (hFn n).1
  obtain ⟨R, hR⟩ := (hFn 0).2.2.2
  have hyR (n : ℕ) : ‖y n‖ ≤ R := hR _ (hF (Nat.zero_le n) (hy n))
  have hlim (f : E →L[ℝ] ℝ) : ∃ c ∈ Metric.closedBall (0 : ℝ) (‖f‖ * R),
      Tendsto (fun n ↦ f (y n)) (hyperfilter ℕ) (𝓝 c) := by
    refine (isCompact_closedBall (0 : ℝ) (‖f‖ * R)).ultrafilter_le_nhds
      ((hyperfilter ℕ).map fun n ↦ f (y n)) ?_
    refine le_principal_iff.2 (mem_map.2 (univ_mem' fun n ↦ mem_closedBall_zero_iff.2 ?_))
    exact (f.le_opNorm _).trans (mul_le_mul_of_nonneg_left (hyR n) (norm_nonneg _))
  choose Φ hΦ hΦl using hlim
  let L : (E →L[ℝ] ℝ) →ₗ[ℝ] ℝ :=
    { toFun := Φ
      map_add' := fun f g ↦ tendsto_nhds_unique (hΦl (f + g)) ((hΦl f).add (hΦl g))
      map_smul' := fun c f ↦ tendsto_nhds_unique (hΦl (c • f)) ((hΦl f).const_mul c) }
  obtain ⟨x, hx⟩ := hE.2 (L.mkContinuous R fun f ↦ by
    rw [mul_comm]
    exact mem_closedBall_zero_iff.1 (hΦ f))
  refine ⟨x, mem_iInter.2 fun n ↦ by_contra fun hxn ↦ ?_⟩
  have hconv : Convex ℝ (F n) := fun a ha c hc s t hs ht hst ↦ by
    have := (hFn n).2.2.1 a ha c hc s hs (by linarith)
    rwa [show 1 - s = t by linarith] at this
  obtain ⟨f, u, hfx, hfF⟩ := geometric_hahn_banach_point_closed hconv (hFn n).2.1 hxn
  have h1 : Φ f = f x := hx f
  have h2 : u ≤ Φ f := ge_of_tendsto (hΦl f) <|
    ((eventually_ge_atTop n).filter_mono Nat.hyperfilter_le_atTop).mono fun m hm ↦
      (hfF _ (hF hm (hy m))).le
  linarith

/-- Every lower semicontinuous map from a countably paracompact collectionwise normal space to the
nonempty closed convex subsets of a reflexive Banach space has a continuous selection. -/
public theorem op2618 : RecentProgress3Part2.ChobanGutevNedevReflexiveBanachSelection := by
  intro X B _ _ _ F hT hX hN hB hF hl
  have := CwnRefine.normalSpace hN
  refine ReflexiveGenerators.op0426 X B inferInstance hX hN (smulian hB) F hl fun x ↦
    ⟨(hF x).1, (hF x).2.1, fun a ha c hc t ht ht1 ↦ ?_⟩
  have := (hF x).2.2 c hc a ha t ht ht1
  rwa [add_comm] at this

end TopologyByExample.OpenProblems.Resolved.BidualSelection
