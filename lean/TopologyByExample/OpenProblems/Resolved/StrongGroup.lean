/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.StrongSCpNetwork
import TopologyByExample.OpenProblems.Resolved.StrongCube

/-!
# A separable countably compact group with a hereditarily Lindelöf function space

Under the Continuum Hypothesis we construct a countably compact subgroup `G` of the power of the
two-element group with exponent `ω₁`, which is not compact and all of whose finite powers are
hereditarily separable. Since `G` is countably compact and not compact, it is not metrizable. By a
theorem of Velichko and Zenor the space of continuous real functions on `G` with the topology of
pointwise convergence is hereditarily Lindelöf, so it is Lindelöf and normal.

This gives a negative answer, under the Continuum Hypothesis, to Open Problem 9.8.6 in the book
*Topological Groups and Related Structures* by A. V. Arhangel'skii and M. G. Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.StrongGroup

open FinallyDense GenericCube StrongCube

/-- Under the Continuum Hypothesis there is a countably compact Hausdorff group which is not compact
and whose finite powers are hereditarily separable. -/
public theorem exists_group (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧ T2Space G ∧
      (∀ n : ℕ, HereditarilySeparableSpace (Fin n → G)) ∧ CountablyCompactSpace G ∧
      ¬ CompactSpace G := by
  obtain ⟨y, hy⟩ := exists_book hCH
  obtain ⟨x, hx, -, hH⟩ := exists_generic hCH (splits_indep (J := Unit)) fun ξ ν _ ↦ y ξ ν
  have hG : Generic x := hH
  have hD : HFD ((totalHom x).range : Set Cube) := hfd_range fun w hw ↦ hH 1 w (indep_one hw)
  have hp (β : OmegaOne) (u : Cube) : ∃ z ∈ (totalHom x).range, ∀ ν < β, z ν = u ν := by
    obtain ⟨ξ, hβ, hξ⟩ := hy β u
    refine ⟨_, ⟨Finsupp.single ξ (Pi.single () 1), rfl⟩, fun ν hν ↦ ?_⟩
    change total x _ ν = _
    rw [total_single, hx ξ ν (hν.le.trans hβ), ← hξ ν hν]
  exact ⟨Multiplicative (totalHom x).range, inferInstance, inferInstance, inferInstance,
    inferInstance, hG.hereditarilySeparable, hD.countablyCompact hp, hD.not_compact hp⟩

/-- A group as above, together with the properties of its function space. -/
theorem exists_group_cp (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧ T2Space G ∧
      SeparableSpace G ∧ CountablyCompactSpace G ∧ ¬ MetrizableSpace G ∧
      LindelofSpace (CpSpace G) ∧ NormalSpace (CpSpace G) := by
  obtain ⟨G, _, _, hG, h2, hs, hcc, hn⟩ := exists_group hCH
  have hl : HereditarilyLindelofSpace (CpSpace G) := StrongSCpNetwork.cp_hl hs
  have hL : LindelofSpace (CpSpace G) := inferInstance
  have : RegularSpace (CpSpace G) := inferInstanceAs (RegularSpace {f : G → ℝ // Continuous f})
  have hsep : SeparableSpace G := by
    have h1 := (hs 1).out univ
    have h3 : Function.Surjective fun z : (univ : Set (Fin 1 → G)) ↦ z.val 0 :=
      fun g ↦ ⟨⟨fun _ ↦ g, mem_univ _⟩, rfl⟩
    exact h3.denseRange.separableSpace ((continuous_apply 0).comp continuous_subtypeVal)
  refine ⟨G, inferInstance, inferInstance, hG, h2, hsep, hcc, fun hM ↦ hn ?_, hL, inferInstance⟩
  let _ : MetricSpace G := metrizableSpaceMetric G
  have := UniformSpace.secondCountable_of_separable G
  exact LindelofSpace.compactSpace

/-- Under the Continuum Hypothesis a separable countably compact Hausdorff group whose function
space is Lindelöf need not be metrizable. -/
public theorem op2379_not (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiTkachenkoGroups2.SeparableCountablyCompactGroupLindelofCpMetrizable := by
  obtain ⟨G, _, _, hG, h2, hs, hcc, hn, hL, -⟩ := exists_group_cp hCH
  exact fun h ↦ hn (h G hG h2 hs hcc hL)

/-- Under the Continuum Hypothesis a separable countably compact Hausdorff group whose function
space is normal need not be metrizable. -/
public theorem op2380_not (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiTkachenkoGroups2.SeparableCountablyCompactGroupNormalCpMetrizable := by
  obtain ⟨G, _, _, hG, h2, hs, hcc, hn, -, hN⟩ := exists_group_cp hCH
  exact fun h ↦ hn (h G hG h2 hs hcc hN)

end TopologyByExample.OpenProblems.Resolved.StrongGroup
