import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.9. If a pseudometric `ρ` on `X` is uniform with respect to a uniformity `𝒰` on `X`,
then `ρ`, viewed as a function on `X × X` carrying the topology induced by `𝒰` on the product, is
continuous. -/
theorem isUniformPseudometric_continuous_uniformProductTopology {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (ρ : X → X → ℝ)
    (hρ : IsUniformPseudometric U ρ) :
    @Continuous (X × X) ℝ (uniformProductTopology U hU) _ (fun p : X × X => ρ p.1 p.2) := by
  -- Equip `X` with the topology induced by `𝒰`; the product topology is then the one in the goal.
  let T : TopologicalSpace X := topOfUniformity U hU
  have hon : IsUniformityOnSpace X U := ⟨hU, inducedBy_topOfUniformity hU⟩
  unfold IsUniformPseudometric at hρ
  obtain ⟨hpm, hVρ⟩ := hρ
  unfold IsPseudometric at hpm
  obtain ⟨-, -, hsymm, htri⟩ := hpm
  rw [continuous_iff_continuousAt]
  rintro ⟨x0, y0⟩
  refine (Metric.tendsto_nhds).2 fun ε hε => ?_
  obtain ⟨V, hV, hVε⟩ := hVρ (ε / 2) (by linarith)
  -- Balls about a point with radius `V` contain an open neighbourhood of that point (Cor. 8.1.3).
  have hN1 := isNbhd_interior_ballOf_of_isUniformityOnSpace U hon x0 V hV
  have hN2 := isNbhd_interior_ballOf_of_isUniformityOnSpace U hon y0 V hV
  unfold IsNbhd at hN1 hN2
  have hP : interior (ballOf x0 V) ×ˢ interior (ballOf y0 V) ∈ nhds (x0, y0) :=
    prod_mem_nhds (hN1.1.mem_nhds hN1.2) (hN2.1.mem_nhds hN2.2)
  filter_upwards [hP] with ⟨x, y⟩ hq
  obtain ⟨hx, hy⟩ := hq
  have hx1 : ρ x0 x < ε / 2 := hVε x0 x (mem_ballOf.1 (interior_subset hx))
  have hy1 : ρ y0 y < ε / 2 := hVε y0 y (mem_ballOf.1 (interior_subset hy))
  have a1 := htri x x0 y
  have a2 := htri x0 y0 y
  have a3 := hsymm x x0
  have b1 := htri x0 x y0
  have b2 := htri x y y0
  have b3 := hsymm y y0
  rw [Real.dist_eq, abs_sub_lt_iff]
  constructor <;> linarith

end Engelking
