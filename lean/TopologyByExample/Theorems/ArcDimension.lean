/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcHeight
public import TopologyByExample.Theorems.ArcLevels
public import TopologyByExample.Theorems.PolishNoCircle
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.PathToArc

/-!
# Dimension of locally connected Polish spaces with unique arcs

For a root r and a neighbourhood U of x, the part of [r,x] outside U lies strictly
below x in height. Enlarge U by that lower region to contain the whole rooted arc.
A point y outside this enlargement must have gained a fixed amount of height since
its last common predecessor with x. The predecessor belongs to [x,y]. Thus no
connected set in a sufficiently narrow height strip can join x to such a y.
Splitting into rational and irrational heights gives the dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Topology unitInterval

namespace TopologyByExample.DendriteTheory

section Arcs

variable {X : Type*} [MetricSpace X] [LocallyPathConnectedSpace X]
  [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)

include hX in
private theorem not_mem_prefix {r x y : X} (hy : y ∈ arcHull r x) (hne : y ≠ x) :
    x ∉ arcHull r y := by
  have hr : r ≠ x := by
    rintro rfl
    exact hne (by simpa [arcHull_self] using hy)
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path r x hr
  rw [← range_eq_arcHull hX p hp] at hy
  obtain ⟨t, rfl⟩ := hy
  have ht : t < 1 := lt_of_le_of_ne t.property.2 (fun e ↦ hne (by rw [e, p.target]))
  have hsub : arcHull r (p t) ⊆ p '' Icc 0 t :=
    arcHull_subset (isPreconnected_Icc.image p p.continuous.continuousOn)
      ⟨0, ⟨le_rfl, bot_le⟩, p.source⟩ ⟨t, ⟨bot_le, le_rfl⟩, rfl⟩
  intro hx
  obtain ⟨u, hu, hu'⟩ := hsub hx
  have he := hp (hu'.trans p.target.symm)
  exact ht.not_ge (he ▸ hu.2)

include hX in
private theorem exists_common_predecessor (r x y : X) :
    ∃ w ∈ arcHull x y, w ∈ arcHull r x ∧ w ∈ arcHull r y := by
  have hsub := arcHull_triangle_subset hX x r y
  rw [arcHull_comm x r] at hsub
  exact isPreconnected_closed_iff.mp (isPreconnected_arcHull hX x y) _ _
    (isCompact_arcHull hX r x).isClosed (isCompact_arcHull hX r y).isClosed hsub
    ⟨x, left_mem_arcHull x y, right_mem_arcHull r x⟩
    ⟨y, right_mem_arcHull x y, right_mem_arcHull r y⟩

include hX in
/-- A second countable locally path connected metric space joined by arcs and containing
no simple closed curve has covering dimension at most one. -/
theorem dimAtMostOne_of_noSimpleClosedCurve [LocallyConnectedSpace X]
    [SecondCountableTopology X] (r : X) : DimAtMostOneSpace X := by
  obtain ⟨h, hc, cost⟩ := exists_arc_height r hX
  apply dimAtMostOne_of_level_basis h hc
  intro x U ho hx
  have low : ∃ t < h x, ∀ z ∈ arcHull r x, z ∉ U → h z ≤ t := by
    by_cases hn : (arcHull r x \ U).Nonempty
    · obtain ⟨z, ⟨hz, hz'⟩, hmax⟩ :=
        ((isCompact_arcHull hX r x).diff ho).exists_isMaxOn hn hc.continuousOn
      have hnz := not_mem_prefix hX hz (show z ≠ x from fun e ↦ hz' (e ▸ hx))
      obtain ⟨δ, hδ, gap⟩ := cost z {x}ᶜ isClosed_singleton.isOpen_compl
        (subset_compl_comm.mp (singleton_subset_iff.mpr hnz))
      have g := gap z x (right_mem_arcHull r z) hz (by simp)
      exact ⟨h z, by linarith, fun _ ha hb ↦ hmax ⟨ha, hb⟩⟩
    · exact ⟨h x - 1, by linarith, fun z ha hb ↦ (hn ⟨z, ha, hb⟩).elim⟩
  obtain ⟨t, ht, hlow⟩ := low
  obtain ⟨δ, hδ, gap⟩ := cost x (U ∪ {z | h z < (t + h x) / 2})
    (ho.union (isOpen_lt hc continuous_const)) (by
      intro z hz
      by_cases hu : z ∈ U
      · exact Or.inl hu
      · exact Or.inr (show h z < (t + h x) / 2 by linarith [hlow z hz hu]))
  let ε := min (δ / 3) ((h x - t) / 2)
  have he : 0 < ε := lt_min (by positivity) (by linarith)
  refine ⟨ε, he, ?_⟩
  let S := {z | h x - ε < h z ∧ h z < h x + ε}
  intro y hy
  have hxS : x ∈ S := ⟨by linarith, by linarith⟩
  obtain ⟨w, hw, hwx, hwy⟩ := exists_common_predecessor hX r x y
  have hwS : w ∈ S := connectedComponentIn_subset S x
    (arcHull_subset isPreconnected_connectedComponentIn (mem_connectedComponentIn hxS) hy hw)
  have hyS : y ∈ S := connectedComponentIn_subset S x hy
  by_contra hny
  have e₁ : ε ≤ δ / 3 := min_le_left _ _
  have e₂ : ε ≤ (h x - t) / 2 := min_le_right _ _
  have g := gap w y hwx hwy (by
    rintro (hu | hl)
    · exact hny hu
    · change h y < (t + h x) / 2 at hl
      linarith [hyS.1])
  linarith [hwS.1, hyS.2]

end Arcs

/-- In a locally connected contractible Polish space, countable dispersion bounds
the covering dimension by one. -/
theorem dimAtMostOne_of_contractible_cds {X : Type*} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [LocallyConnectedSpace X]
    [ContractibleSpace X] [HasCountableDispersionSet X] : DimAtMostOneSpace X := by
  let := upgradeIsCompletelyMetrizable X
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨r⟩ := (inferInstance : Nonempty X)
  exact dimAtMostOne_of_noSimpleClosedCurve noSimpleClosedCurve_of_contractible_cds r

end TopologyByExample.DendriteTheory
