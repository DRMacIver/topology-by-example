import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.3.27. Every metric inducing the topology of a compact space is totally bounded. -/
theorem isTotallyBoundedMetric_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) :
    IsTotallyBoundedMetric ρ := by
  intro ε hε
  -- The open balls B(x, ε) are open in the topology of X, since ρ induces it.
  have hopen : ∀ x : X, IsOpen (openBall ρ x ε) := by
    intro x
    have : @IsOpen X (metricTopology ρ) (openBall ρ x ε) := by
      rw [isOpen_metricTopology_iff]
      intro y hy
      have hxy : ρ x y < ε := hy
      refine ⟨ε - ρ x y, sub_pos.2 hxy, fun z hz => ?_⟩
      show ρ x z < ε
      have := hρ.1.1.2.2.2 x y z
      linarith
    rw [hρ.2] at this
    exact this
  -- Compactness (the quasi-compact part of Engelking's compactness) gives a finite subcover.
  have hcomp : IsCompact (univ : Set X) := isCompact_univ_iff.mpr (isCompactSpace_iff.mp hX).2
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun x : X => openBall ρ x ε) hopen
    (fun y _ => mem_iUnion.2 ⟨y, show ρ y y < ε by rw [hρ.1.1.1 y]; exact hε⟩)
  -- The centres form a finite ε-dense set.
  refine ⟨(t : Set X), t.finite_toSet, fun y => ?_⟩
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (ht (mem_univ y))
  refine ⟨i, hi, ?_⟩
  show ρ y i < ε
  rw [hρ.1.1.2.2.1 y i]
  exact hyi

end Engelking
