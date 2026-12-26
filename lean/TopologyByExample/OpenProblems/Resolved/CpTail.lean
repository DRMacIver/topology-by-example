/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.CpInterpolation
import Mathlib.Analysis.Convex.PathConnected

/-!
# Isolating the tails of an injective sequence

Restrict the dense countably compact family of functions to a countable
set of points. Its image is compact and dense in a countable cube, so the
whole family of tail indicators lifts. A cluster point of the lifts vanishes
on the sequence but stays large wherever every tail lift is large.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpConnected

variable {X : Type} [TopologicalSpace X] [T35Space X]

/-- The restriction of the family to a countable set is surjective. -/
public theorem prescribe (D : Set (CpUnitInterval X)) (hd : Dense D)
    [CountablyCompactSpace D] {I : Type} [Countable I] (e : I → X) (he : Function.Injective e)
    (u : I → unitInterval) : ∃ d : D, ∀ i, d.val.val (e i) = u i := by
  let q (f : CpUnitInterval X) (i : I) := f.val (e i)
  have hq : Continuous q :=
    continuous_pi fun i ↦ (continuous_apply (e i)).comp continuous_subtypeVal
  have hD : IsCountablyCompact D := isCountablyCompact_iff_countablyCompactSpace.mpr
    inferInstance
  have hcl := (hD.image hq).isCompact.isClosed
  have h : u ∈ closure (q '' D) := by
    rw [mem_closure_iff]
    intro U hu hx
    obtain ⟨F, V, hv, hf⟩ := isOpen_pi_iff.mp hu u hx
    let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, le_rfl, zero_le_one⟩)
    obtain ⟨w, hw⟩ := PointwiseFunctionSpace.exists_interpolant (F.finite_toSet.image e)
      (Function.extend e u (fun _ ↦ (0 : unitInterval)))
    let f : CpUnitInterval X := ⟨w.toFun, w.toContinuousMap.continuous⟩
    have hm : q f ∈ U := by
      refine hf fun i hi ↦ ?_
      have heq : q f i = u i :=
        (hw (e i) (mem_image_of_mem e hi)).trans (he.extend_apply _ _ _)
      exact heq.symm ▸ (hv i hi).2
    obtain ⟨g, hg, hgd⟩ := hd.inter_open_nonempty _ (hu.preimage hq) ⟨f, hm⟩
    exact ⟨q g, hg, mem_image_of_mem _ hgd⟩
  obtain ⟨f, hf, heq⟩ : u ∈ q '' D := hcl.closure_eq ▸ h
  exact ⟨⟨f, hf⟩, fun i ↦ congrFun heq i⟩

private theorem cluster_closed {Y : Type} [TopologicalSpace Y] {f : ℕ → Y} {a : Y}
    (ha : MapClusterPt a atTop f) {A : Set Y} (hc : IsClosed A)
    (he : ∀ᶠ n in atTop, f n ∈ A) : a ∈ A :=
  isClosed_iff_clusterPt.mp hc a (ha.clusterPt.mono (tendsto_principal.mpr he))

public theorem tail (D : Set (CpUnitInterval X)) (hd : Dense D)
    [CountablyCompactSpace D] (e : ℕ → X) (he : Function.Injective e) :
    ∃ (u : ℕ → X → ℝ) (v : X → ℝ), (∀ n, Continuous (u n)) ∧ Continuous v ∧
      (∀ i j, i ≤ j → u i (e j) = 1) ∧ (∀ i j, j < i → u i (e j) = 0) ∧
      (∀ j, v (e j) = 0) ∧ (∀ z, (∀ i, 2 / 3 ≤ u i z) → 2 / 3 ≤ v z) := by
  let b (i j : ℕ) : unitInterval := if i ≤ j then 1 else 0
  choose f hf using fun i ↦ prescribe D hd e he (b i)
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt f
    (Eventually.of_forall fun _ ↦ mem_univ _)
  let v (d : D) (z : X) : ℝ := (d.val.val z).val
  have hv (d : D) : Continuous (v d) := continuous_subtypeVal.comp d.val.property
  have ev (z : X) : Continuous (fun d : D ↦ v d z) :=
    continuous_subtypeVal.comp ((continuous_apply z).comp
      (continuous_subtypeVal.comp continuous_subtypeVal))
  have hz (i j : ℕ) (h : j < i) : v (f i) (e j) = 0 := by
    simp [v, hf, b, not_le.mpr h]
  refine ⟨fun i ↦ v (f i), v a, fun i ↦ hv _, hv _, ?_, hz, ?_, ?_⟩
  · intro i j h
    simp [v, hf, b, h]
  · intro j
    exact cluster_closed ha (isClosed_eq (ev (e j)) (continuous_const (y := (0 : ℝ))))
      ((eventually_gt_atTop j).mono fun i hi ↦ hz i j hi)
  · intro z h
    exact cluster_closed ha (isClosed_le (continuous_const (y := (2 / 3 : ℝ))) (ev z))
      (Eventually.of_forall h)

end TopologyByExample.OpenProblems.Resolved.CpConnected
