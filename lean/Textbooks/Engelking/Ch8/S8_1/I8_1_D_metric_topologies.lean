import Engelking.Glossary.Ch8
import Engelking.Ch4.S4_1.I4_1_11
import Engelking.Ch4.S4_2.I4_2_6
open Set Topology
namespace Engelking

universe u

/-- Helper: the entourages `{(x,y) : ρ(x,y) < 1/2^i}` of a metric are entourages of the diagonal. -/
private theorem isDiagEntourage_pseudoEntourage_of_isMetric {X : Type u} {ρ : X → X → ℝ}
    (hρ : IsMetric ρ) (i : ℕ) : IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- Engelking 8.1.D.metric-topologies. For a metric `ρ` on `X`, the topology induced by the
uniformity `metricUniformity ρ` is the topology of `ρ`: every `ρ`-open set is open by balls of the
uniformity, and conversely. -/
theorem inducedBy_metricUniformity_metricTopology {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    InducedBy (metricUniformity ρ) (metricTopology ρ) := by
  intro G
  rw [isOpen_metricTopology_iff]
  constructor
  · intro hG x hx
    obtain ⟨r, hr, hball⟩ := hG x hx
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hr (by norm_num : (1 / 2 : ℝ) < 1)
    rw [one_div_pow] at hn
    have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
      one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
    refine ⟨pseudoEntourage ρ (n + 1),
      ⟨isDiagEntourage_pseudoEntourage_of_isMetric hρ (n + 1), ρ, Set.mem_singleton ρ, n + 1,
        by omega, isDiagEntourage_pseudoEntourage_of_isMetric hρ (n + 1), subset_rfl⟩, ?_⟩
    intro y hy
    apply hball y
    have hy' : ρ x y < 1 / (2 : ℝ) ^ (n + 1) := hy
    linarith
  · intro h x hx
    obtain ⟨V, hVU, hball⟩ := h x hx
    obtain ⟨_, ρ', hρ', i, _, _, hsub⟩ := hVU
    rw [Set.mem_singleton_iff.1 hρ'] at hsub
    refine ⟨1 / (2 : ℝ) ^ i, by positivity, fun y hy => hball (mem_ballOf.2 (hsub hy))⟩

/-- Engelking 8.1.D.metric-topologies. For a metric `ρ` on `X`, any topology on `X` that is induced
by the uniformity `metricUniformity ρ` coincides with the topology of `ρ`. -/
theorem eq_metricTopology_of_inducedBy_metricUniformity {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (T : TopologicalSpace X) (hT : InducedBy (metricUniformity ρ) T) :
    T = metricTopology ρ :=
  TopologicalSpace.ext (funext fun G =>
    propext ((hT G).trans (inducedBy_metricUniformity_metricTopology ρ hρ G).symm))

end Engelking
