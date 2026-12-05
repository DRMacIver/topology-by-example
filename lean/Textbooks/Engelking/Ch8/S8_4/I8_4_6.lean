import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_4.I8_4_5
open Set Topology
namespace Engelking

universe u

/-! Helpers. `pseudoEntourage ρ i = {(x,y) : ρ(x,y) < 1/2^i}`; the entourages `pseudoEntourage ρ i` with `i ≥ 1`
generate `metricUniformity ρ`. -/

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` of a metric are entourages of the diagonal. -/
private lemma isDiag_pseudoEntourage_of_isMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- Larger index gives a smaller entourage. -/
private lemma pseudoEntourage_anti {X : Type u} (ρ : X → X → ℝ) {i j : ℕ} (hij : i ≤ j) :
    pseudoEntourage ρ j ⊆ pseudoEntourage ρ i := by
  intro p hp
  have hp' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ j := hp
  show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
  exact lt_of_lt_of_le hp'
    (one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hij))

/-- For every `ε > 0` some index `i ≥ 1` has `1/2^i < ε`. -/
private lemma exists_half_pow_lt {ε : ℝ} (hε : 0 < ε) : ∃ i : ℕ, 1 ≤ i ∧ 1 / (2 : ℝ) ^ i < ε := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  rw [one_div_pow] at hn
  refine ⟨n + 1, by omega, lt_of_le_of_lt ?_ hn⟩
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))

/-- Membership in `metricUniformity ρ`, unfolded: `V` is diagonal and contains some `pseudoEntourage ρ i`, `i ≥ 1`. -/
private lemma mem_metricUniformity_iff {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)} :
    V ∈ metricUniformity ρ ↔ IsDiagEntourage V ∧
      ∃ i : ℕ, 1 ≤ i ∧ IsDiagEntourage (pseudoEntourage ρ i) ∧ pseudoEntourage ρ i ⊆ V := by
  unfold metricUniformity uniformityOfPseudometrics
  simp only [mem_ofPred_eq, mem_singleton_iff]
  constructor
  · rintro ⟨hV, σ, rfl, i, hi, hd, hs⟩
    exact ⟨hV, i, hi, hd, hs⟩
  · rintro ⟨hV, i, hi, hd, hs⟩
    exact ⟨hV, ρ, rfl, i, hi, hd, hs⟩

/-- Engelking 8.4.6. Recalled from Section 8.1: the family of entourages `metricUniformity ρ` induced by a metric `ρ`
on `X` is a uniformity on `X`. -/
theorem isUniformity_metricUniformity {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) := by
  have hdiag : ∀ i : ℕ, IsDiagEntourage (pseudoEntourage ρ i) := fun i =>
    isDiag_pseudoEntourage_of_isMetric hρ i
  have hmem : ∀ i : ℕ, 1 ≤ i → pseudoEntourage ρ i ∈ metricUniformity ρ := fun i hi =>
    mem_metricUniformity_iff.2 ⟨hdiag i, i, hi, hdiag i, subset_rfl⟩
  refine ⟨⟨pseudoEntourage ρ 1, hmem 1 le_rfl⟩, fun V hV => (mem_metricUniformity_iff.1 hV).1, ?_, ?_, ?_, ?_⟩
  · -- (U1) upward closure inside the diagonal entourages
    intro V hV W hW hVW
    obtain ⟨_, i, hi, _, hs⟩ := mem_metricUniformity_iff.1 hV
    exact mem_metricUniformity_iff.2 ⟨hW, i, hi, hdiag i, hs.trans hVW⟩
  · -- (U2) finite intersections: take the larger index
    intro V1 hV1 V2 hV2
    obtain ⟨d1, i1, hi1, _, hs1⟩ := mem_metricUniformity_iff.1 hV1
    obtain ⟨d2, i2, hi2, _, hs2⟩ := mem_metricUniformity_iff.1 hV2
    refine mem_metricUniformity_iff.2 ⟨IsDiagEntourage.inter d1 d2, max i1 i2, by omega, hdiag _, ?_⟩
    exact subset_inter ((pseudoEntourage_anti ρ (le_max_left i1 i2)).trans hs1)
      ((pseudoEntourage_anti ρ (le_max_right i1 i2)).trans hs2)
  · -- (U3) the half-radius entourage composes into `V`, by the triangle inequality
    intro V hV
    obtain ⟨_, i, hi, _, hs⟩ := mem_metricUniformity_iff.1 hV
    refine ⟨pseudoEntourage ρ (i + 1), hmem (i + 1) (by omega), ?_⟩
    obtain ⟨⟨_, _, _, htri⟩, _⟩ := hρ
    rintro ⟨a, c⟩ ⟨y, h1, h2⟩
    have h1' : ρ a y < 1 / (2 : ℝ) ^ (i + 1) := h1
    have h2' : ρ y c < 1 / (2 : ℝ) ^ (i + 1) := h2
    have htr := htri a y c
    have key : 1 / (2 : ℝ) ^ (i + 1) + 1 / (2 : ℝ) ^ (i + 1) = 1 / (2 : ℝ) ^ i := by
      rw [pow_succ]
      ring
    apply hs
    show ρ a c < 1 / (2 : ℝ) ^ i
    linarith
  · -- (U4) the intersection of all entourages is the diagonal, by the separation condition (M1) of metrics
    ext p
    constructor
    · intro hp
      have hall : ∀ V ∈ metricUniformity ρ, p ∈ V := mem_sInter.1 hp
      obtain ⟨⟨_, hnn, _, _⟩, hsep⟩ := hρ
      have hlt : ∀ ε : ℝ, 0 < ε → ρ p.1 p.2 < ε := by
        intro ε hε
        obtain ⟨i, hi, hlt⟩ := exists_half_pow_lt hε
        have hp2 : p ∈ pseudoEntourage ρ i := hall _ (hmem i hi)
        have hp2' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ i := hp2
        exact lt_trans hp2' hlt
      have hzero : ρ p.1 p.2 = 0 := by
        by_contra hne
        have hpos : 0 < ρ p.1 p.2 := lt_of_le_of_ne (hnn _ _) (Ne.symm hne)
        exact lt_irrefl _ (hlt _ hpos)
      exact hsep _ _ hzero
    · intro hp
      exact mem_sInter.2 fun V hV => (mem_metricUniformity_iff.1 hV).1.1 hp

/-- Engelking 8.4.6. For a metric `ρ`, the proximity induced by the uniformity `metricUniformity ρ` (sets are close when
every entourage of the uniformity meets `A × B`) relates `A` and `B` exactly when `ρ(A, B) = 0`, in the
ε-form `proxOfMetric ρ`. -/
theorem proxOfUniformity_metricUniformity_iff_proxOfMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (A B : Set X) :
    proxOfUniformity (metricUniformity ρ) A B ↔ proxOfMetric ρ A B := by
  unfold proxOfUniformity proxOfMetric
  constructor
  · intro h ε hε
    obtain ⟨i, hi, hlt⟩ := exists_half_pow_lt hε
    have hd : IsDiagEntourage (pseudoEntourage ρ i) := isDiag_pseudoEntourage_of_isMetric hρ i
    obtain ⟨p, hpV, hpAB⟩ := h (pseudoEntourage ρ i) (mem_metricUniformity_iff.2 ⟨hd, i, hi, hd, subset_rfl⟩)
    have hp1 : ρ p.1 p.2 < 1 / (2 : ℝ) ^ i := hpV
    obtain ⟨ha, hb⟩ := Set.mem_prod.1 hpAB
    exact ⟨p.1, ha, p.2, hb, lt_trans hp1 hlt⟩
  · intro h V hV
    obtain ⟨_, i, hi, _, hs⟩ := mem_metricUniformity_iff.1 hV
    obtain ⟨a, ha, b, hb, hab⟩ := h (1 / (2 : ℝ) ^ i) (by positivity)
    have hmem : (a, b) ∈ pseudoEntourage ρ i := hab
    exact ⟨(a, b), hs hmem, Set.mem_prod.2 ⟨ha, hb⟩⟩

/-- Engelking 8.4.6. For a metric `ρ` on `X`, the relation `proxOfMetric ρ` (sets `A` and `B` are close when their
distance `ρ(A, B)` is zero) is a proximity on `X`. -/
theorem isProximity_proxOfMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsProximity (proxOfMetric ρ) := by
  have hfun : proxOfMetric ρ = proxOfUniformity (metricUniformity ρ) :=
    funext fun A => funext fun B =>
      propext (proxOfUniformity_metricUniformity_iff_proxOfMetric hρ A B).symm
  rw [hfun]
  exact isProximity_proxOfUniformity (isUniformity_metricUniformity hρ)

end Engelking
