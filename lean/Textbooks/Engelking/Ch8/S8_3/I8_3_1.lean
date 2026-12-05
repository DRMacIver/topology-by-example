import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.3.1 (auxiliary): for a pseudometric `ρ`, the entourage `{(x,y) : ρ(x,y) < 1/2^i}` is an entourage
of the diagonal. -/
private theorem isDiag_pseudoEntourage {X : Type u} {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  constructor
  · intro p hp
    have h : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [h, hρ.1 p.2]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hρ.2.2.1 p.2 p.1]

/-- Engelking 8.3.1 (auxiliary): for every `ε > 0` there is `i ≥ 1` with `1/2^i < ε`. -/
private theorem exists_one_div_two_pow_lt {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 1 ≤ i ∧ 1 / (2 : ℝ) ^ i < ε := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / ε) (by norm_num : (1 : ℝ) < 2)
  refine ⟨n + 1, by omega, ?_⟩
  rw [div_lt_iff₀ hε] at hn
  rw [div_lt_iff₀ (by positivity), pow_succ]
  have hpos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
  nlinarith

/-- Engelking 8.3.1. Let `ρ` be a metric on `X` and let `𝒰` be the uniformity induced by `ρ`. Then the uniform
space `(X, 𝒰)` is totally bounded if and only if the metric space `(X, ρ)` is totally bounded. -/
theorem isTotallyBoundedUniform_metricUniformity_iff_isTotallyBoundedMetric {X : Type u}
    (ρ : X → X → ℝ) (U : Set (Set (X × X))) (hρ : IsMetric ρ) (hU : metricUniformity ρ = U) :
    IsTotallyBoundedUniform U ↔ IsTotallyBoundedMetric ρ := by
  subst hU
  have hpm : IsPseudometric ρ := hρ.1
  -- membership in the uniformity induced by `ρ`: the entourages of the pseudoEntourages with index `≥ 1`
  have hmem : ∀ V : Set (X × X), V ∈ metricUniformity ρ ↔
      IsDiagEntourage V ∧ ∃ i : ℕ, 1 ≤ i ∧ IsDiagEntourage (pseudoEntourage ρ i) ∧
        pseudoEntourage ρ i ⊆ V := by
    intro V
    simp only [metricUniformity, uniformityOfPseudometrics, Set.mem_ofPred_eq, Set.mem_singleton_iff,
      exists_eq_left]
  constructor
  · intro hTB ε hε
    obtain ⟨i, hi, hilt⟩ := exists_one_div_two_pow_lt hε
    have hV : pseudoEntourage ρ i ∈ metricUniformity ρ :=
      (hmem _).2 ⟨isDiag_pseudoEntourage hpm i, i, hi, isDiag_pseudoEntourage hpm i, subset_rfl⟩
    obtain ⟨A, hAf, hA⟩ := hTB _ hV
    refine ⟨A, hAf, fun x => ?_⟩
    obtain ⟨x', hx', hxx'⟩ := hA x
    have hlt : ρ x x' < 1 / (2 : ℝ) ^ i := hxx'
    exact ⟨x', hx', lt_trans hlt hilt⟩
  · intro hTB V hV
    obtain ⟨_, i, hi, _, hsub⟩ := (hmem V).1 hV
    obtain ⟨A, hAf, hA⟩ := hTB (1 / (2 : ℝ) ^ i) (by positivity)
    refine ⟨A, hAf, fun x => ?_⟩
    obtain ⟨x', hx', hlt⟩ := hA x
    exact ⟨x', hx', hsub (show ρ x x' < 1 / (2 : ℝ) ^ i from hlt)⟩

end Engelking
