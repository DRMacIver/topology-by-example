/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Semicontinuity.Michael
import Mathlib.Topology.Semicontinuity.Hemicontinuity
import Mathlib.Topology.MetricSpace.Kuratowski
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Extendability of the domain of a refinable map

Given a map from a closed subset of the domain into a compact metric ANR, embed the ANR
in a Banach space. A sufficiently fine map to the range has small oscillation on every
fiber of the given closed subset. Convex selection gives a continuous approximation on
the range. Retracting and using extendability of the range yields a map on the domain
whose restriction to the closed subset is close to the original map. A bounded continuous
extension of their difference makes the restriction exact.

Pearl, *Problems from Topology Proceedings*, Contributed Problem O10, printed p. 40,
asks Koyama’s question for classes of ANRs. The catalogue restricts the target to compact
metrizable ANRs. Chigogidze and Valov, *Extension dimension and refinable maps*,
Proposition 3.3 and Corollary 3.5 (arXiv:math/9909134), establish general results for
CW-complex extension targets. Here we give a direct proof for the catalogue formulation.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Metric Function Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4699

noncomputable section

/-- Approximate a Banach-valued map through a map on whose fibers its oscillation is small. -/
private theorem approximate {A Y E : Type} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace Y] [T2Space Y]
    [NormalSpace Y] [ParacompactSpace Y] [NormedAddCommGroup E] [NormedSpace ℝ E]
    {q : A → Y} (hq : Continuous q) {u : A → E} (hu : Continuous u)
    {ε : ℝ} (hosc : ∀ a b, q a = q b → dist (u a) (u b) < ε) :
    ∃ v : Y → E, Continuous v ∧ ∀ a, dist (v (q a)) (u a) < ε := by
  classical
  let t (y : Y) : Set E := ⋂ (a : A) (_ : q a = y), ball (u a) ε
  have mem (v : E) (y : Y) : v ∈ t y ↔ ∀ a, q a = y → dist v (u a) < ε := by
    simp [t, mem_ball]
  have hop : HasOpenLowerSections t := by
    rw [hasOpenLowerSections_iff_isOpen]
    intro v
    have he : {y | v ∈ t y} = (q '' {a | ε ≤ dist v (u a)})ᶜ := by
      ext y
      simp only [mem_ofPred_eq, mem, mem_compl_iff, mem_image, not_exists, not_and]
      grind
    rw [he]
    exact ((isClosed_le continuous_const (continuous_const.dist hu)).isCompact.image
      hq).isClosed.isOpen_compl
  obtain ⟨v, hv, hv'⟩ := hop.exists_continuous_selection (fun y ↦ by
    by_cases h : y ∈ range q
    · obtain ⟨b, rfl⟩ := h
      exact ⟨u b, (mem ..).2 fun a ha ↦ hosc b a ha.symm⟩
    · exact ⟨0, (mem ..).2 fun a ha ↦ (h ⟨a, ha⟩).elim⟩)
    (fun y ↦ convex_iInter fun a ↦ convex_iInter fun _ ↦ convex_ball ..)
  exact ⟨v, hv, fun a ↦ (mem ..).1 (hv' _) a rfl⟩

/-- Extend a continuous map to a closed ball without increasing its norm bound. -/
private theorem extend_bounded {X E : Type} [MetricSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {F : Set X} (hF : IsClosed F) {u : F → E} (hu : Continuous u)
    {ε : ℝ} (hε : 0 ≤ ε) (hul : ∀ x, u x ∈ closedBall 0 ε) :
    ∃ v : X → E, Continuous v ∧ (∀ x, v x ∈ closedBall 0 ε) ∧ ∀ x : F, v x.val = u x := by
  classical
  let t (x : X) : Set E := if h : x ∈ F then {u ⟨x,h⟩} else closedBall 0 ε
  have lsc : LowerHemicontinuous t := by
    rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
    intro O hO
    by_cases ho : (closedBall (0 : E) ε ∩ O).Nonempty
    · have eq : {x | (t x ∩ O).Nonempty} = ((Subtype.val : F → X) '' (u ⁻¹' Oᶜ))ᶜ := by
        ext x
        by_cases hx : x ∈ F
        · simp [t, hx]
        · simp [t, hx, ho]
      rw [eq]
      exact (hF.isClosedMap_subtypeVal _ (hO.isClosed_compl.preimage hu)).isOpen_compl
    · have eq : {x | (t x ∩ O).Nonempty} = ∅ := by
        apply eq_empty_iff_forall_notMem.2
        intro x hx
        apply ho
        refine hx.mono (inter_subset_inter_left O ?_)
        dsimp [t]
        split_ifs with hm
        · exact singleton_subset_iff.2 (hul _)
        · rfl
      rw [eq]
      exact isOpen_empty
  obtain ⟨v, hv, hs⟩ := lsc.exists_continuous_selection
    (fun x ↦ by dsimp [t]; split_ifs <;> simp [hε])
    (fun x ↦ by
      dsimp [t]; split_ifs <;> first | exact convex_singleton _ | exact convex_closedBall ..)
    (fun x ↦ by
      dsimp [t]; split_ifs <;> first | exact isClosed_singleton | exact isClosed_closedBall)
  refine ⟨v, hv, fun x ↦ ?_, fun x ↦ by simpa [t, x.property] using hs x.val⟩
  by_cases hx : x ∈ F
  · have e : v x = u ⟨x,hx⟩ := by simpa [t, hx] using hs x
    exact e ▸ hul _
  · simpa [t, hx] using hs x

/-- The retraction moves points uniformly little near its compact fixed set. -/
private theorem retract_margin {K E : Type} [TopologicalSpace K] [CompactSpace K] [MetricSpace E]
    (e : K → E) (he : Continuous e) {U : Set E} (hU : IsOpen U)
    (hm : ∀ k, e k ∈ U) (r : U → K) (hr : Continuous r) (hfix : ∀ k, r ⟨e k, hm k⟩ = k)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ k z, dist z (e k) < δ → ∃ hz : z ∈ U, dist (e (r ⟨z,hz⟩)) (e k) < ε := by
  let O (k : K) : Set E := Subtype.val '' {z : U | dist z.val (e k) < ε/2 ∧
      dist (e (r z)) (e k) < ε/2}
  have ho (k : K) : IsOpen (O k) := hU.isOpenMap_subtypeVal _ <|
    (isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const).inter
      (isOpen_lt ((he.comp hr).dist continuous_const) continuous_const)
  have hc : range e ⊆ ⋃ k, O k := by
    rintro _ ⟨k, rfl⟩
    exact mem_iUnion.2 ⟨k, ⟨⟨e k, hm k⟩, by simp [hfix, half_pos hε], rfl⟩⟩
  obtain ⟨δ, hδ, hd⟩ := lebesgue_number_lemma_of_metric (isCompact_range he) ho hc
  refine ⟨δ,hδ, fun k z hz ↦ ?_⟩
  obtain ⟨j, hj⟩ := hd _ (mem_range_self k)
  obtain ⟨w, hw, hwe⟩ := hj (mem_ball_self hδ)
  obtain ⟨⟨_, hzu⟩, hzz, rfl⟩ := hj hz
  refine ⟨hzu, (dist_triangle _ (e j) _).trans_lt ?_⟩
  rw [dist_comm (e j) (e k), ← hwe]
  linarith [hzz.2, hw.1]

/-- Koyama's extension problem for refinable maps. -/
theorem proved : PearlTopologyProceedings1.PearlO10RefinableMapPreservesAnrExtendability := by
  classical
  intro X Y K _ _ _ r _ _ hK _ _ hmap hY F f hF hf
  obtain ⟨hKC, hKM, hANR⟩ := hK
  let := TopologicalSpace.metrizableSpaceMetric K
  let e := kuratowskiEmbedding K
  have hei := kuratowskiEmbedding.isometry K
  have he : Continuous e := hei.continuous
  obtain ⟨U, ρ, hKU, hU, hρ, hfix⟩ := hANR _ e inferInstance (he.isClosedEmbedding hei.injective)
  obtain ⟨ε, hε, hth⟩ := (isCompact_range he).exists_cthickening_subset_open hU hKU
  obtain ⟨δ, hδ, hd⟩ := retract_margin e he hU (fun k ↦ hKU (mem_range_self k)) ρ hρ hfix hε
  let : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  obtain ⟨η, hη, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (he.comp hf)) δ hδ
  obtain ⟨q, hq, _, _, hqosc⟩ := hmap η hη
  let qF (x : F) := q x.val
  have hqF : Continuous qF := hq.comp continuous_subtypeVal
  obtain ⟨a, ha, ha'⟩ := approximate hqF (he.comp hf)
    (fun x y h ↦ hu (hqosc _ _ _ rfl h.symm))
  let R := range qF
  have memU (y : R) : a y ∈ U := by
    obtain ⟨x, hx⟩ := y.property
    obtain ⟨hz, _⟩ := hd (f x) _ (ha' x)
    simpa [hx] using hz
  let fR (y : R) := ρ ⟨a y, memU y⟩
  have hfR : Continuous fR := hρ.comp ((ha.comp continuous_subtypeVal).subtype_mk _)
  obtain ⟨b, hb, hb'⟩ := hY R fR (isCompact_range hqF).isClosed hfR
  let v (x : X) := e (b (q x))
  have hv : Continuous v := he.comp (hb.comp hq)
  let d (x : F) := e (f x) - v x
  have hd' : Continuous d := (he.comp hf).sub (hv.comp continuous_subtypeVal)
  have hdn (x : F) : d x ∈ closedBall 0 ε := by
    obtain ⟨hz, hh⟩ := hd (f x) _ (ha' x)
    have hbx := hb' (⟨qF x, mem_range_self x⟩ : R)
    change b (q x) = ρ ⟨a (qF x), _⟩ at hbx
    simpa [d, v, mem_closedBall, dist_eq_norm, hbx, norm_sub_rev] using hh.le
  obtain ⟨D, hD, hDb, hDF⟩ := extend_bounded hF hd' hε.le hdn
  have hW (x : X) : v x + D x ∈ U := by
    apply hth (mem_cthickening_of_dist_le _ (v x) _ _ (mem_range_self _) ?_)
    simpa [mem_closedBall] using hDb x
  refine ⟨fun x ↦ ρ ⟨v x + D x, hW x⟩, hρ.comp ((hv.add hD).subtype_mk _), fun x ↦ ?_⟩
  have hh : v x.val + D x.val = e (f x) := by rw [hDF]; dsimp [d]; abel
  exact (congrArg ρ (Subtype.ext hh)).trans (hfix _)
end

end TopologyByExample.OpenProblems.Solutions.TbeOp4699
