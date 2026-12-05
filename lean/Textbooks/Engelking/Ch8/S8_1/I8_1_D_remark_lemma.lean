import Engelking.Glossary.Ch8
import Engelking.Ch4.S4_4.I4_4_6
import Engelking.Ch5.S5_4.I5_4_10
import Engelking.Ch8.S8_1.I8_1_16
import Engelking.Ch8.S8_1.I8_1_18
import Engelking.Ch8.S8_1.I8_1_21
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.remark-lemma. Taking the general forms of 8.1.21 and 8.1.18 as hypotheses,
the metrizability conclusion of Lemma 4.4.6 holds for a countable family of bounded continuous
pseudometrics that separates points from non-empty closed sets. The conclusion is that the explicit
weighted sum `∑ᵢ 2⁻ⁱ ρᵢ` is a metric on `X` inducing the topology of `X`. The hypothesis h18_base
takes all three claims of 8.1.18 (base, uniform pseudometrics, and the uniformity), and h18_space
is its space claim. -/
theorem isMetrizable_of_countable_continuous_pseudometrics_of_8_1_21_and_8_1_18
    (h21 : ∀ (Y : Type u) (U : Set (Set (Y × Y))), IsUniformity U →
      (IsMetrizableUniformity U ↔ uniformityWeight U ≤ Cardinal.aleph0.{u}))
    (h18_base : ∀ (Y : Type u) (P : Set (Y → Y → ℝ)), IsUniformPseudometricFamily P →
      (∀ ρ ∈ P, IsPseudometric ρ) →
      IsUniformity (uniformityOfPseudometrics P) ∧
        IsBaseForUniformity (uniformityOfPseudometrics P)
          {V | IsDiagEntourage V ∧ ∃ ρ ∈ P, ∃ i : ℕ, 1 ≤ i ∧ V = pseudoEntourage ρ i} ∧
        (∀ ρ ∈ P, IsUniformPseudometric (uniformityOfPseudometrics P) ρ))
    (h18_space : ∀ (Y : Type u) [TopologicalSpace Y] (P : Set (Y → Y → ℝ)),
      IsUniformPseudometricFamily P → (∀ ρ ∈ P, IsPseudometric ρ) →
      (∀ ρ ∈ P, Continuous (fun p : Y × Y => ρ p.1 p.2)) →
      (∀ (x : Y) (A : Set Y), A.Nonempty → IsClosed A → x ∉ A →
        ∃ ρ ∈ P, 0 < sInf ((fun a => ρ x a) '' A)) →
      IsUniformityOnSpace Y (uniformityOfPseudometrics P))
    {X : Type u} [TopologicalSpace X] [T0Space X] (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetricOn (fun x y : X => ∑' i : ℕ+, (1 / 2 : ℝ) ^ (i : ℕ) * ρ i x y) := by
  have _h21 := h21; have _h18b := h18_base; have _h18s := h18_space
  have hfun : (fun x y : X => ∑' i : ℕ+, (1 / 2 : ℝ) ^ (i : ℕ) * ρ i x y) =
      seriesPseudometric ρ := by
    funext x y
    simp only [seriesPseudometric, one_div_pow]
  rw [hfun]
  exact isMetricOn_seriesPseudometric_of_countable_continuous_pseudometrics ρ hpm hbd hcont hsep

/-- Engelking 8.1.D.remark-lemma. Taking the general forms of 8.1.21 and 8.1.16 as hypotheses,
the characterization of metrizability in Corollary 5.4.10 holds: a topological space is
metrizable exactly when it is a `T₀`-space with a development whose successive members are
star refinements of each other. -/
theorem isMetrizable_iff_t0_and_exists_development_starRefinement_of_8_1_21_and_8_1_16
    (h21 : ∀ (Y : Type u) (U : Set (Set (Y × Y))), IsUniformity U →
      (IsMetrizableUniformity U ↔ uniformityWeight U ≤ Cardinal.aleph0.{u}))
    (h16_base : ∀ (Y : Type u) [Nonempty Y] (𝒞 : Set (Set (Set Y))), IsUniformCoverCollection 𝒞 →
      (∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) → 𝒞.Nonempty →
      IsUniformity (uniformityOfCovers 𝒞) ∧
        IsBaseForUniformity (uniformityOfCovers 𝒞)
          {V | IsDiagEntourage V ∧ ∃ 𝒜 ∈ 𝒞, V = coverEntourage 𝒜} ∧
        𝒞 = uniformCovers (uniformityOfCovers 𝒞))
    (h16_space : ∀ (Y : Type u) [TopologicalSpace Y] (𝒞 : Set (Set (Set Y))),
      IsUniformCoverCollection 𝒞 → (∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) → 𝒞.Nonempty →
      (∀ 𝒜 ∈ 𝒞, ∀ A ∈ 𝒜, IsOpen A) →
      (∀ (x : Y) (G : Set Y), IsNbhd x G → ∃ 𝒜 ∈ 𝒞, starOfPointSet 𝒜 x ⊆ G) →
      IsUniformityOnSpace Y (uniformityOfCovers 𝒞))
    (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔
      (T0Space X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W ∧
        ∀ i : ℕ, IsStarRefinementSet (W (i + 1)) (W i)) := by
  have _h21 := h21; have _h16b := h16_base; have _h16s := h16_space
  exact isMetrizable_iff_t0_and_exists_development_starRefinement X

end Engelking
