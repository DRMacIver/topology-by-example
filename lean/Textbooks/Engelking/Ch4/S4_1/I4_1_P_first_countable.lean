import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.first-countable. In a metric space `(X, ρ)`, the open balls of radii `1/i`
(for `i = 1, 2, …`) about a point `x₀` form a base at `x₀` for the topology induced by `ρ`. -/
theorem isBaseAt_range_one_div_openBall {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) (x₀ : X) :
    @IsBaseAt X (metricTopology ρ) x₀
      (Set.range fun i : ℕ+ => openBall ρ x₀ (1 / (i : ℝ))) := by
  refine ⟨?_, fun V hV => ?_⟩
  · -- Each ball is open (triangle inequality) and contains `x₀`.
    rintro _ ⟨i, rfl⟩
    have hpos : (0 : ℝ) < 1 / (i : ℝ) := by
      have : (0 : ℝ) < (i : ℝ) := by exact_mod_cast i.pos
      positivity
    refine ⟨?_, ?_⟩
    · refine isOpen_metricTopology_iff.2 fun y hy => ?_
      have hy' : ρ x₀ y < 1 / (i : ℝ) := hy
      refine ⟨1 / (i : ℝ) - ρ x₀ y, by linarith, fun z hz => ?_⟩
      show ρ x₀ z < 1 / (i : ℝ)
      have htri := hρ.1.2.2.2 x₀ y z
      linarith
    · show ρ x₀ x₀ < 1 / (i : ℝ)
      rw [hρ.1.1 x₀]
      exact hpos
  · -- Every neighbourhood `V` of `x₀` contains a ball of radius `1/i`.
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hVo x₀ hxV
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    set i : ℕ+ := Nat.succPNat n with hi
    have hcoe : ((i : ℕ) : ℝ) = (n : ℝ) + 1 := by
      simp [hi]
    have hlt : 1 / (i : ℝ) < r := by
      rw [show (i : ℝ) = ((i : ℕ) : ℝ) from rfl, hcoe]
      exact hn
    refine ⟨openBall ρ x₀ (1 / (i : ℝ)), ⟨i, rfl⟩, ?_, ?_⟩
    · show ρ x₀ x₀ < 1 / (i : ℝ)
      rw [hρ.1.1 x₀]
      have : (0 : ℝ) < (i : ℝ) := by exact_mod_cast i.pos
      positivity
    · intro y hy
      exact hball y (lt_trans hy hlt)

/-- Engelking 4.1.P.first-countable. The topology induced by a metric is first-countable,
being the consequence of the existence of the balls of radii `1/i` as a base at each point. -/
theorem firstCountable_metricTopology {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    @FirstCountable X (metricTopology ρ) := by
  let _inst : TopologicalSpace X := metricTopology ρ
  show character X ≤ Cardinal.aleph0
  refine character_le_iff.2 fun x => ?_
  refine charAt_le_iff.2
    ⟨Set.range fun i : ℕ+ => openBall ρ x (1 / (i : ℝ)),
      isBaseAt_range_one_div_openBall ρ hρ x, ?_⟩
  exact Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (Set.countable_range _))

end Engelking
