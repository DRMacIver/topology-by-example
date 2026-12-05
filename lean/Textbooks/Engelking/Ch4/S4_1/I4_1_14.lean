import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_2.I3_2_9
open Set Topology
namespace Engelking

universe u

/-- A finite family of positive reals has a common positive lower bound. -/
private theorem exists_pos_le_finset {ι : Type*} (t : Finset ι) (c : ι → ℝ) (hc : ∀ i, 0 < c i) :
    ∃ r > 0, ∀ i ∈ t, r ≤ c i := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert a s _ ih =>
    obtain ⟨r, hr, h⟩ := ih
    refine ⟨min r (c a), lt_min hr (hc a), fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h i hi)

/-- Engelking 4.1.14. In a metric space, a compact set `A` lies in an open set `U` only if some
ball of positive radius about `A` (the union of the balls of that radius centred at points of `A`)
lies in `U`. Stated with `IsMetric` and the topology `metricTopology ρ` induced by `ρ`. -/
theorem exists_pos_ballAbout_subset_of_isCompact_of_isOpen {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (A U : Set X)
    (hA : @IsCompact X (metricTopology ρ) A)
    (hU : @IsOpen X (metricTopology ρ) U) (hAU : A ⊆ U) :
    ∃ r > 0, ballAbout ρ A r ⊆ U := by
  -- Work with the topology `metricTopology ρ` throughout.
  let : TopologicalSpace X := metricTopology ρ
  have hA' : IsCompact A := hA
  have hU' : IsOpen U := hU
  -- Each point `x ∈ A` has a radius `R x > 0` whose ball lies in `U`.
  have hrad : ∀ x ∈ A, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U :=
    fun x hx => (isOpen_metricTopology_iff.1 hU') x (hAU hx)
  choose! R hR hRU using hrad
  -- The half-radius balls around the points of `A` are open and cover `A`.
  have hVo : ∀ x : A, IsOpen (openBall ρ x.1 (R x.1 / 2)) := by
    intro x
    refine isOpen_metricTopology_iff.2 (fun y hy => ?_)
    have hy' : ρ x.1 y < R x.1 / 2 := hy
    refine ⟨R x.1 / 2 - ρ x.1 y, by linarith, fun z hz => ?_⟩
    show ρ x.1 z < R x.1 / 2
    linarith [hρ.1.2.2.2 x.1 y z]
  have hcov : A ⊆ ⋃ i : A, openBall ρ i.1 (R i.1 / 2) := by
    intro a ha
    refine mem_iUnion.2 ⟨⟨a, ha⟩, ?_⟩
    show ρ a a < R a / 2
    rw [hρ.1.1 a]
    exact half_pos (hR a ha)
  -- Finite subcover, and a common radius `r` for its centres.
  obtain ⟨t, ht⟩ := hA'.elim_finite_subcover (fun x : A => openBall ρ x.1 (R x.1 / 2)) hVo hcov
  obtain ⟨r, hr, hrt⟩ := exists_pos_le_finset t (fun x : A => R x.1 / 2)
    (fun x => half_pos (hR x.1 x.2))
  refine ⟨r, hr, fun y hy => ?_⟩
  obtain ⟨a, ha, hay⟩ := mem_iUnion₂.1 hy
  have hay' : ρ a y < r := hay
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.1 (ht ha)
  have hai' : ρ i.1 a < R i.1 / 2 := hai
  exact hRU i.1 i.2 y (by linarith [hρ.1.2.2.2 i.1 a y, hrt i hi])

end Engelking
