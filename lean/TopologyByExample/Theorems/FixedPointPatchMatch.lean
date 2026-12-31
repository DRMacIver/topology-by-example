/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPatchDensity
public import TopologyByExample.Theorems.FixedPointAmbientClosure
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Exact matching of arcs within an open patch

The two arcs agree on their protected parameters and the remaining
parameters lie inside the patch. The target arc lies in one chart
where the patch is locally convex at its departures. One initial
approximation brings the first arc inside that chart. Local density
on both sides then gives exact matching by a supported isotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Match two arcs by an ambient isotopy fixing the complement of O.
Local convexity is required only at the boundary parameters between
the fixed and moving parts of the target arc. -/
theorem OnChartLines.match_in_patch (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {O : Set X} (ho : IsOpen O) {e : V → X} (he : IsOpenEmbedding e)
    {b c : I → X} (hb : OnChartLines m b) (hc : OnChartLines m c)
    (ht : range c ⊆ range e) {S : Set I} (hfix : EqOn b c S)
    (hb' : ∀ s, b s ∈ O ↔ s ∉ S) (hc' : ∀ s, c s ∈ O ↔ s ∉ S)
    (hcv : ∀ s ∈ frontier S, ∃ T : Set V, IsOpen T ∧ c s ∈ e '' T ∧ Convex ℝ (T ∩ e ⁻¹' O))
    (hlimit : AmbientLimit O b c) :
    ∃ H ∈ Isotopy.supportedIn O, ∀ s, H.map 1 (b s) = c s := by
  let U := range e ∩ O
  let d : C(I, X) := ⟨c, hc.embedding.continuous⟩
  have hd : MeetsAt (range e) Oᶜ S c d :=
    ⟨ht, fun s ↦ (not_congr (hc' s)).trans not_not, fun _ _ ↦ rfl⟩
  have hd' := hc.patch_dense hm hX ho he hd hcv
  let p : Isotopy.supportedIn U := ⟨.refl X, Isotopy.refl_mem_supportedIn U⟩
  obtain ⟨δ, hδ, hclose⟩ := Metric.mem_nhds_iff.mp (hd' p 1 one_pos)
  obtain ⟨ρ, hρ, hchart⟩ := (isCompact_range hc.embedding.continuous).exists_cthickening_subset_open
    he.isOpen_range ht
  obtain ⟨J, hj, hnear⟩ := hlimit _ (lt_min hδ hρ)
  have hJ : J ∈ Isotopy.supportedIn O := hj
  let a : C(I, X) := ⟨J.map 1 ∘ b, (J.map 1).continuous.comp hb.embedding.continuous⟩
  have hb₀ : MeetsAt univ Oᶜ S c b :=
    ⟨subset_univ _, fun s ↦ (not_congr (hb' s)).trans not_not, hfix⟩
  have ha₀ := hb₀.move_in_patch (F := J) (by rwa [univ_inter])
  have ha : MeetsAt (range e) Oᶜ S c a :=
    ⟨range_subset_iff.mpr fun s ↦ hchart (mem_cthickening_of_dist_le _ _ _ _
      (mem_range_self s) (lt_min_iff.mp (hnear s)).2.le), ha₀.2⟩
  have ha' := (hb.move (J.map 1)).patch_dense hm hX ho he ha hcv
  have h : ha.patchEvaluation p ∈ ball (hd.patchEvaluation p) δ := by
    change dist (ha.patchEvaluation p).val (hd.patchEvaluation p).val < δ
    exact (ContinuousMap.dist_lt_iff hδ).mpr fun s ↦ (lt_min_iff.mp (hnear s)).1
  have := Isotopy.isClosed_supportedIn U
  obtain ⟨F, G, -, -, heq⟩ := hd'.matching ha' hd.continuous_patchEvaluation
    ha.continuous_patchEvaluation one_pos (hclose h)
  have hH := Isotopy.trans_mem_supportedIn G.property (Isotopy.inverse_mem_supportedIn F.property)
  refine ⟨J.trans (G.val.trans F.val.inverse), Isotopy.trans_mem_supportedIn hJ
    (fun t y hy ↦ hH t y fun h' ↦ hy h'.2), fun s ↦ ?_⟩
  exact (F.val.map 1).symm_apply_eq.mpr
    (DFunLike.congr_fun (congrArg Subtype.val heq.symm) s)

assert_standard_axioms OnChartLines.patch_nearby
assert_standard_axioms OnChartLines.match_in_patch

end TopologyByExample.FixedPointIndex
