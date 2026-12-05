import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_19
import Engelking.Ch2.S2_1.I2_1_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.6. A subspace of a `T₀`-space is a `T₀`-space. -/
theorem t0Space_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : T0Space X) : T0Space M := by
  have := h
  infer_instance

/-- Engelking 2.1.6. A subspace of a `T₁`-space is a `T₁`-space. -/
theorem t1Space_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : T1Space X) : T1Space M := by
  have := h
  infer_instance

/-- Engelking 2.1.6. A subspace of a `T₂`-space is a `T₂`-space. -/
theorem t2Space_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : T2Space X) : T2Space M := by
  have := h
  infer_instance

/-- Engelking 2.1.6. A subspace of a regular (`T₃`) space is a regular space. -/
theorem isRegularSpace_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : IsRegularSpace X) : IsRegularSpace M := by
  obtain ⟨h1, hr⟩ := Engelking.isRegularSpace_iff.1 h
  have : T1Space M := t1Space_of_subspace h1
  have := hr
  exact Engelking.isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 2.1.6. A subspace of a Tychonoff (`T₃½`) space is a Tychonoff space. -/
theorem isTychonoff_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : IsTychonoff X) : IsTychonoff M := by
  obtain ⟨h1, hc⟩ := Engelking.isTychonoff_iff.1 h
  have : T1Space M := t1Space_of_subspace h1
  have := hc
  exact Engelking.isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 2.1.6. A closed subspace of a normal space is normal. -/
theorem isNormalSpace_of_isClosed_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : IsNormalSpace X) (hM : IsClosed M) : IsNormalSpace M := by
  obtain ⟨h1, hn⟩ := Engelking.isNormalSpace_iff.1 h
  have : T1Space M := t1Space_of_subspace h1
  have := hn
  have hc : Topology.IsClosedEmbedding ((↑) : M → X) := hM.isClosedEmbedding_subtypeVal
  exact Engelking.isNormalSpace_iff.2 ⟨inferInstance, hc.normalSpace⟩

/-- Engelking 2.1.6. Every subspace of a perfectly normal space is perfectly normal. -/
theorem isPerfectlyNormal_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : IsPerfectlyNormal X) : IsPerfectlyNormal M := by
  have := Engelking.isPerfectlyNormal_iff_t6Space.1 h
  exact Engelking.isPerfectlyNormal_iff_t6Space.2 inferInstance

end Engelking
