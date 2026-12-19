/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import TopologyByExample.Theorems.EmbeddedArcs
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A noncoherent line with two negative rays

Glue two copies of the real line by the identity on the positive open ray.
Each chart is open. A bounded open interval in one chart is regular open in
the whole space, since its trace in the other chart is the intersection of
two regular open sets. But the two compact unit intervals intersect in a
half-open interval, so coherence fails.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.BranchedLine

open FrontierMined

private structure Point where
  coord : ℝ
  side : Bool
  common : 0 < coord → side = false

private noncomputable def chart (i : Bool) (x : ℝ) : Point :=
  ⟨x, if 0 < x then false else i, by intro h; simp [h]⟩

private theorem cover (p : Point) : ∃ i x, chart i x = p := by
  obtain ⟨x, i, h⟩ := p
  refine ⟨i, x, ?_⟩
  by_cases hx : 0 < x
  · simp [chart, hx, h hx]
  · simp [chart, hx]

private theorem overlap {i j : Bool} (hne : i ≠ j) (U : Set ℝ) :
    chart i ⁻¹' (chart j '' U) = U ∩ Ioi 0 := by
  ext x
  constructor
  · rintro ⟨y, hy, he⟩
    have e : y = x := congrArg Point.coord he
    subst y
    refine ⟨hy, ?_⟩
    by_contra hn
    change ¬ 0 < x at hn
    exact hne (by simpa [chart, hn] using congrArg Point.side he.symm)
  · rintro ⟨hx, hp⟩
    exact ⟨x, hx, by simp [chart, show 0 < x from hp]⟩

private instance : TopologicalSpace Point where
  IsOpen U := ∀ i, IsOpen (chart i ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hu hv i := (hu i).inter (hv i)
  isOpen_sUnion _ hs i := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hs U hu i

private theorem embedding (i : Bool) : IsOpenEmbedding (chart i) := by
  have hi : Function.Injective (chart i) := fun _ _ he ↦ congrArg Point.coord he
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ hu ↦ hu i) hi ?_
  intro U hu j
  by_cases he : j = i
  · rwa [he, preimage_image_eq _ hi]
  · rw [overlap he]
    exact hu.inter isOpen_Ioi

private theorem regular_chart (i : Bool) {U : Set ℝ} (hu : IsRegularOpen U) :
    IsRegularOpen (chart i '' U) := by
  apply isRegularOpen_iff.mpr
  ext p
  obtain ⟨j, x, rfl⟩ := cover p
  have hj := embedding j
  have ht : IsRegularOpen (chart j ⁻¹' (chart i '' U)) := by
    by_cases he : j = i
    · rwa [he, preimage_image_eq _ (embedding i).injective]
    · rw [overlap he]
      exact hu.inter (by rw [IsRegularOpen, closure_Ioi, interior_Ici])
  change x ∈ chart j ⁻¹' interior (closure (chart i '' U)) ↔ x ∈ chart j ⁻¹' (chart i '' U)
  rw [hj.isOpenMap.preimage_interior_eq_interior_preimage hj.continuous,
    hj.isOpenMap.preimage_closure_eq_closure_preimage hj.continuous, ht]

private theorem neighbourhood (x : Point) {W : Set Point} (hw : IsOpen W) (hx : x ∈ W) :
    ∃ V : Set Point, IsRegularOpen V ∧ x ∈ V ∧ V ⊆ W ∧ ArcConnectedSpace V := by
  obtain ⟨i, y, rfl⟩ := cover x
  obtain ⟨a, b, hy, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp ((hw i).mem_nhds hx)
  have hr : IsRegularOpen (Ioo a b) := by
    rw [IsRegularOpen, closure_Ioo (hy.1.trans hy.2).ne, interior_Icc]
  have : PathConnectedSpace (Ioo a b) := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Ioo a b).isPathConnected ⟨_, hy⟩)
  have : InjectivelyPathConnectedSpace (Ioo a b) :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact ⟨_, regular_chart i hr, mem_image_of_mem _ hy, image_subset_iff.mpr hs,
    (Homeomorph.arcConnectedSpace_iff ((embedding i).isEmbedding.homeomorphImage _)).mp
      inferInstance⟩

private theorem semiregular : SemiregularSpace Point := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs) ?_⟩
  intro x W hx hw
  obtain ⟨V, hv, hxv, hs, _⟩ := neighbourhood x hw hx
  exact ⟨V, hv, hxv, hs⟩

private theorem local_arcs : LocallyArcConnectedSpace Point := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, ha⟩ := neighbourhood x hw hx
  exact ⟨V, hv.isOpen, hxv, hs, ha⟩

private theorem noncoherent : ¬ CoherentSpace Point := by
  intro h
  have := local_arcs
  have : T1Space Point := EmbeddedArcs.local_t1
  have hk (i : Bool) : IsCompact (chart i '' Icc 0 1) :=
    isCompact_Icc.image (embedding i).continuous
  have hm := h.isCompact_inter _ _ (hk false) (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    (hk true) (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have hc := ((embedding false).isInducing.isCompact_preimage' hm
    (inter_subset_left.trans (image_subset_range _ _))).isClosed
  rw [preimage_inter, preimage_image_eq _ (embedding false).injective,
    overlap (by decide : false ≠ true)] at hc
  have e : Icc (0 : ℝ) 1 ∩ (Icc 0 1 ∩ Ioi 0) = Ioc 0 1 := by
    ext x
    exact ⟨fun h ↦ ⟨h.2.2, h.1.2⟩, fun h ↦
      ⟨⟨h.1.le, h.2⟩, ⟨h.1.le, h.2⟩, h.1⟩⟩
  rw [e] at hc
  have hm : (0 : ℝ) ∈ Ioc 0 1 := by
    rw [← hc.closure_eq, closure_Ioc zero_ne_one]
    exact ⟨le_rfl, zero_le_one⟩
  exact lt_irrefl _ hm.1

/-- TBE-OP-11221. Two open charts glued along a regular open ray. -/
public theorem op11221 : Curated100Frontier11221 :=
  ⟨Point, inferInstance, local_arcs, semiregular, noncoherent⟩

assert_standard_axioms op11221

end TopologyByExample.OpenProblems.Solutions.BranchedLine
