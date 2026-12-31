/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParacompactRealcompactness
public import TopologyByExample.Theorems.EngelkingIntegration
import all TopologyByExample.Theorems.MetricRealcompactness
import Mathlib.Topology.TietzeExtension

/-!
# Realcompactness over a space with Gδ points

For a map into a realcompact target with Gδ points, an ultrafilter
convergent on every continuous real-valued function has its evaluation
limit in the closure of the image of one fibre. Normality then reduces
realcompactness to a condition on the individual fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem evaluation_limit {F : Ultrafilter X} (hF : RealConvergent (F : Filter X))
    {S : Set X} {z : C(X, ℝ) → ℝ} (ht : Tendsto realEvaluation (F : Filter X) (𝓝 z))
    (h : ∃ p : X → ℕ → ℝ, Continuous p ∧ Tendsto p (F : Filter X) (𝓝 0) ∧
      ∀ x, p x = 0 → x ∈ S) : z ∈ closure (realEvaluation '' S) := by
  obtain ⟨p, hp, hp', hs⟩ := h
  by_contra hn
  obtain ⟨g, hg, hz, he⟩ := CompletelyRegularSpace.completely_regular_isOpen z _
    isClosed_closure.isOpen_compl hn
  obtain ⟨x, hx⟩ := hF.mem_range_of_tendsto
    (hp.prodMk (hg.comp continuous_realEvaluation)) (hp'.prodMk_nhds ((hg.tendsto z).comp ht))
  have hm : x ∈ S := hs x (congrArg Prod.fst hx)
  have hh : g (realEvaluation x) = g z := congrArg Prod.snd hx
  have hh' := he (show realEvaluation x ∈ (closure (realEvaluation '' S))ᶜᶜ from
    fun hn ↦ hn (subset_closure (mem_image_of_mem realEvaluation hm)))
  exact zero_ne_one (hz.symm.trans (hh.symm.trans hh'))

/-- Realcompactness follows if the fibres have closed images under the
ambient evaluation map. -/
theorem realcompact_of_closed_images [T35Space X] [RealcompactSpace Y]
    {f : X → Y} (hf : Continuous f) (hg : ∀ y : Y, IsGδ ({y} : Set Y))
    (hc : ∀ y, IsClosed (realEvaluation '' (f ⁻¹' {y}))) : RealcompactSpace X := by
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  obtain ⟨y, hy⟩ := hF.exists_tendsto_of_realcompactSpace hf
  choose z hz using fun g ↦ hF g
  have ht : Tendsto realEvaluation (F : Filter X) (𝓝 z) := tendsto_pi_nhds.mpr hz
  suffices z ∈ closure (realEvaluation '' (f ⁻¹' {y})) by
    rw [(hc y).closure_eq] at this
    obtain ⟨x, _, rfl⟩ := this
    exact ⟨x, isEmbedding_realEvaluation.isInducing.tendsto_nhds_iff.mpr ht⟩
  obtain ⟨U, ho, hu⟩ := (hg y).eq_iInter_nat
  have hu' : y ∈ ⋂ n, U n := hu ▸ mem_singleton y
  choose g cg eg hu'' using fun n ↦ CompletelyRegularSpace.completely_regular_isOpen y (U n)
    (ho n) (mem_iInter.mp hu' n)
  let p (a : Y) (n : ℕ) := (g n a : ℝ)
  have hp : Continuous p := continuous_pi fun n ↦ continuous_subtypeVal.comp (cg n)
  have he : p y = 0 := funext fun n ↦ congrArg Subtype.val (eg n)
  refine evaluation_limit hF ht ⟨p ∘ f, hp.comp hf, he ▸ (hp.tendsto y).comp hy, fun x hx ↦ ?_⟩
  rw [mem_preimage, hu]
  refine mem_iInter.mpr fun n ↦ of_not_not fun h ↦ ?_
  have h₁ : (g n (f x) : ℝ) = 0 := congrFun hx n
  have h₂ : (g n (f x) : ℝ) = 1 := congrArg Subtype.val (hu'' n h)
  exact zero_ne_one (h₁.symm.trans h₂)

/-- A closed realcompact subspace of a normal space is closed even
under evaluation by the real-valued functions on the ambient space. -/
theorem closed_image [NormalSpace X] {S : Set X} (hs : IsClosed S)
    [RealcompactSpace S] : IsClosed (realEvaluation '' S) := by
  choose g hg using fun u : C(S, ℝ) ↦ ContinuousMap.exists_restrict_eq hs u
  let e : S → C(X, ℝ) → ℝ := realEvaluation ∘ Subtype.val
  let p : (C(X, ℝ) → ℝ) → C(S, ℝ) → ℝ := fun z u ↦ z (g u)
  have he : Continuous e := continuous_realEvaluation.comp continuous_subtypeVal
  have hp : Continuous p := continuous_pi fun u ↦ continuous_apply (g u)
  have hpe : p ∘ e = realEvaluation := by
    ext x u
    exact congr($(hg u) x)
  have hh : IsProperMap (p ∘ e) := hpe.symm ▸
    RealcompactSpace.isClosedEmbedding_realEvaluation.isProperMap
  have hc := (isProperMap_of_comp_of_t2 he hp hh).isClosedMap _ isClosed_univ
  rwa [image_univ, show e = realEvaluation ∘ Subtype.val from rfl, range_comp,
    Subtype.range_val] at hc

/-- For a normal Hausdorff domain and realcompact target with Gδ points,
realcompactness is equivalent to realcompactness of each fibre. -/
theorem realcompact_iff_fibres [NormalSpace X] [T2Space X] [RealcompactSpace Y]
    {f : X → Y} (hf : Continuous f) (hg : ∀ y : Y, IsGδ ({y} : Set Y)) :
    RealcompactSpace X ↔ ∀ y, RealcompactSpace (f ⁻¹' {y}) := by
  constructor
  · intro h y
    exact RealcompactSpace.of_closedEmbedding
      (isClosed_singleton.preimage hf).isClosedEmbedding_subtypeVal
  intro h
  exact realcompact_of_closed_images hf hg fun y ↦ closed_image (isClosed_singleton.preimage hf)

end TopologyByExample.RudinDiagonal
