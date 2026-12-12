/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactAbelianFinite
import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.Effros

/-!
# Compact metrizable uniquely homogeneous spaces

In the compact case of the Barit–Renaud theorem, the Effros open mapping
theorem identifies the space with its homeomorphism group via an orbit map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.UniformlyPathConnected

private theorem admitsGroup_of_sharp_action {X : Type*} [MetricSpace X] [CompactSpace X]
    [UniquelyHomogeneousSpace X] (x : X) : AdmitsTopologicalGroupStructure X := by
  let act (g : HomeoPairs X) (z : X) := g.val.1 z
  have trans (z w : X) : ∃ g, act g z = w := by
    obtain ⟨f, hf, -⟩ := UniquelyHomogeneousSpace.out z w
    exact ⟨HomeoPairs.ofHomeomorph f, hf⟩
  have inj : Function.Injective (fun g ↦ act g x) := by
    intro g h he
    have heq : g.toHomeomorph = h.toHomeomorph :=
      (UniquelyHomogeneousSpace.out x (act h x)).unique he rfl
    exact Subtype.ext (Prod.ext (ContinuousMap.ext fun z ↦ DFunLike.congr_fun heq z)
      (ContinuousMap.ext fun z ↦ DFunLike.congr_fun (congrArg Homeomorph.symm heq) z))
  have ho : IsOpenMap (fun g ↦ act g x) := by
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro _ ⟨g, hg, rfl⟩
    have hv := hu.preimage (continuous_mul_const g)
    have hn := effros_nhds_of_transitive act continuous_homeoPairs_act
      (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) trans (act g x) hv (by simpa)
    apply Filter.mem_of_superset hn
    rintro _ ⟨f, hf, rfl⟩
    exact ⟨f * g, hf, rfl⟩
  let e := Equiv.ofBijective (fun g ↦ act g x) ⟨inj, trans x⟩
  have hc : Continuous (fun g ↦ act g x) :=
    continuous_homeoPairs_act.comp (continuous_id.prodMk continuous_const)
  exact (Homeomorph.admitsTopologicalGroupStructure_iff
    (e.toHomeomorphOfContinuousOpen hc ho)).mp ⟨inferInstance, inferInstance⟩

/-- Every compact metrizable uniquely homogeneous space is discrete. -/
theorem compact_metrizable_uniquelyHomogeneous_discrete {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [UniquelyHomogeneousSpace X] : DiscreteTopology X := by
  rcases isEmpty_or_nonempty X with h | h
  · infer_instance
  obtain ⟨x⟩ := h
  let : MetricSpace X := metrizableSpaceMetric X
  have : AdmitsTopologicalGroupStructure X := admitsGroup_of_sharp_action x
  exact compact_t2_uniquelyHomogeneous_admitsGroup_discrete

end TopologyByExample.HomeoGroups
