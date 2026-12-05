import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_7
import Engelking.Ch8.S8_1.I8_1_21
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a topology in which every singleton is open is metrizable, by the discrete metric. -/
private lemma isMetrizable_of_singletons_open {X : Type u} (T : TopologicalSpace X)
    (hT : ∀ x : X, IsOpen[T] ({x} : Set X)) : @IsMetrizable X T :=
  ⟨discreteMetric X, isMetric_discreteMetric X,
    (metricTopology_discreteMetric X).trans (eq_bot_of_singletons_open hT).symm⟩

/-- Auxiliary: the uncountable type `ULift ℝ` lives in universe `u`. -/
private lemma aleph0_lt_mk_uLift_real :
    Cardinal.aleph0.{u} < Cardinal.mk (ULift.{u} ℝ) := by
  rw [Cardinal.mk_uLift, Cardinal.mk_real]
  have h := Cardinal.lift_lt.{0, u}.2 Cardinal.aleph0_lt_continuum
  rwa [Cardinal.lift_aleph0] at h

/-- Engelking 8.1.D.remark-metrizable. A metrizable topology can be induced by a uniformity that is
not induced by any metric: there exist a set `X`, a uniformity `U` on `X` and a metrizable topology `T`
on `X` such that `U` induces `T` but `U` is not the uniformity of any metric on `X`. -/
theorem exists_metrizable_topology_induced_not_isMetrizableUniformity :
    ∃ (X : Type u) (U : Set (Set (X × X))), IsUniformity U ∧
      ∃ T : TopologicalSpace X, InducedBy U T ∧ @IsMetrizable X T ∧ ¬ IsMetrizableUniformity U := by
  have hU := isUniformity_seqUniformity (ULift.{u} ℝ)
  refine ⟨ULift.{u} ℝ, seqUniformity (ULift.{u} ℝ), hU, topOfUniformity (seqUniformity (ULift.{u} ℝ)) hU,
    inducedBy_topOfUniformity hU, ?_, ?_⟩
  · exact isMetrizable_of_singletons_open _ fun x =>
      isOpen_topOfUniformity_seqUniformity (ULift.{u} ℝ) hU {x}
  · intro hM
    have h21 := (isMetrizableUniformity_iff_uniformityWeight_le_aleph0 hU).1 hM
    rw [uniformityWeight_seqUniformity _ aleph0_lt_mk_uLift_real.le] at h21
    exact (not_le.2 aleph0_lt_mk_uLift_real) h21

/-- Engelking 8.1.D.remark-metrizable (Example 8.1.7). The topology induced by the uniformity `𝒰` of
Example 8.1.7 is metrizable; in fact it is discrete. -/
theorem isMetrizable_topOfUniformity_seqUniformity (X : Type u)
    (hU : IsUniformity (seqUniformity X)) :
    @IsMetrizable X (topOfUniformity (seqUniformity X) hU) :=
  isMetrizable_of_singletons_open _ fun x => isOpen_topOfUniformity_seqUniformity X hU {x}

/-- Engelking 8.1.D.remark-metrizable (Example 8.1.7 with Theorem 8.1.21). If `X` is uncountable, the
uniformity `𝒰` of Example 8.1.7 is not induced by any metric on `X`, since its weight exceeds `ℵ₀`. -/
theorem not_isMetrizableUniformity_seqUniformity (X : Type u)
    (hX : Cardinal.aleph0 < Cardinal.mk X) :
    ¬ IsMetrizableUniformity (seqUniformity X) := by
  intro hM
  have h21 := (isMetrizableUniformity_iff_uniformityWeight_le_aleph0 (isUniformity_seqUniformity X)).1 hM
  rw [uniformityWeight_seqUniformity X hX.le] at h21
  exact (not_le.2 hX) h21

end Engelking
