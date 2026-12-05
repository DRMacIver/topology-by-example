import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_4.I5_4_2
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

private theorem i549_refl {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) : ρ x x = 0 :=
  hρ.1.1.1 x

private theorem i549_symm {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y : X) : ρ x y = ρ y x :=
  hρ.1.1.2.2.1 x y

private theorem i549_tri {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y z : X) :
    ρ x z ≤ ρ x y + ρ y z :=
  hρ.1.1.2.2.2 x y z

private theorem i549_isOpen_iff {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {U : Set X} :
    IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
  rw [← hρ.2]
  exact Iff.rfl

private theorem i549_isOpen_ball {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) (r : ℝ) :
    IsOpen (openBall ρ x r) := by
  rw [i549_isOpen_iff hρ]
  intro y hy
  have hy' : ρ x y < r := hy
  refine ⟨r - ρ x y, sub_pos.2 hy', fun z hz => ?_⟩
  have htri := i549_tri hρ x y z
  show ρ x z < r
  linarith

end Helpers

/-- Engelking 5.4.9 (proof, first part). For a metric `ρ` that induces the topology of `X`, the families of
open balls of radii `1 / 2 ^ (j + 1)`, indexed by `j` from 0, form a development of `X` with the union property:
two balls of the next radius that meet lie inside one ball of the previous radius. -/
theorem isDevelopment_metricBalls_union {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ)
    (W : ℕ → Set (Set X)) (hW : ∀ j : ℕ, W j = Set.range (fun x : X => openBall ρ x (1 / 2 ^ (j + 1)))) :
    IsDevelopment W ∧
      ∀ i : ℕ, ∀ W₁ ∈ W (i + 1), ∀ W₂ ∈ W (i + 1), (W₁ ∩ W₂).Nonempty → ∃ W' ∈ W i, W₁ ∪ W₂ ⊆ W' := by
  -- Covers: every point is the centre of a ball of each radius, and balls are open.
  have hcover : ∀ j, IsOpenCoverSet (W j) := by
    intro j
    refine ⟨?_, ?_⟩
    · apply eq_univ_of_forall
      intro x
      rw [mem_sUnion]
      refine ⟨openBall ρ x (1 / 2 ^ (j + 1)), ?_, ?_⟩
      · rw [hW j]
        exact ⟨x, rfl⟩
      · show ρ x x < 1 / 2 ^ (j + 1)
        rw [i549_refl hρ]
        positivity
    · intro A hA
      rw [hW j] at hA
      obtain ⟨x, rfl⟩ := hA
      exact i549_isOpen_ball hρ x _
  -- Stars: a small enough radius gives a star inside any neighbourhood.
  have hstar : ∀ (x : X) (U : Set X), IsNbhd x U → ∃ i, starOfPointSet (W i) x ⊆ U := by
    intro x U hU
    obtain ⟨r, hr, hball⟩ := (i549_isOpen_iff hρ).1 hU.1 x hU.2
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hr (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨n, ?_⟩
    have e : 2 * ((1:ℝ) / 2 ^ (n + 1)) = (1 / 2 : ℝ) ^ n := by
      rw [pow_succ, one_div_pow]
      field_simp
    have key : 2 * ((1:ℝ) / 2 ^ (n + 1)) < r := by
      rw [e]
      exact hn
    intro y hy
    obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
    rw [hW n] at hA
    obtain ⟨z, rfl⟩ := hA
    apply hball y
    have h1 : ρ z x < 1 / 2 ^ (n + 1) := hxA
    have h2 : ρ z y < 1 / 2 ^ (n + 1) := hyA
    have h3 := i549_tri hρ x z y
    have h4 := i549_symm hρ x z
    linarith
  -- Union property: the ball of the previous radius centred at a common point contains both balls.
  have hunion : ∀ i : ℕ, ∀ W₁ ∈ W (i + 1), ∀ W₂ ∈ W (i + 1), (W₁ ∩ W₂).Nonempty → ∃ W' ∈ W i, W₁ ∪ W₂ ⊆ W' := by
    rintro i W₁ h₁ W₂ h₂ ⟨p, hp1, hp2⟩
    rw [hW (i + 1)] at h₁ h₂
    obtain ⟨z₁, rfl⟩ := h₁
    obtain ⟨z₂, rfl⟩ := h₂
    refine ⟨openBall ρ p (1 / 2 ^ (i + 1)), ?_, ?_⟩
    · rw [hW i]
      exact ⟨p, rfl⟩
    · have hp1' : ρ z₁ p < 1 / 2 ^ (i + 1 + 1) := hp1
      have hp2' : ρ z₂ p < 1 / 2 ^ (i + 1 + 1) := hp2
      have e : (1:ℝ) / 2 ^ (i + 1) = 2 * (1 / 2 ^ (i + 1 + 1)) := by
        rw [pow_succ (2:ℝ) (i + 1)]
        field_simp
      intro y hy
      obtain hy | hy := hy
      · show ρ p y < 1 / 2 ^ (i + 1)
        have hy' : ρ z₁ y < 1 / 2 ^ (i + 1 + 1) := hy
        have h3 := i549_tri hρ p z₁ y
        have h4 := i549_symm hρ p z₁
        linarith
      · show ρ p y < 1 / 2 ^ (i + 1)
        have hy' : ρ z₂ y < 1 / 2 ^ (i + 1 + 1) := hy
        have h3 := i549_tri hρ p z₂ y
        have h4 := i549_symm hρ p z₂
        linarith
  refine ⟨?_, hunion⟩
  unfold IsDevelopment
  exact ⟨hcover, hstar⟩

/-- Engelking 5.4.9 (proof, middle step). If a development of a `T₀`-space has the union property, then it is a
strong development: a neighbourhood `V` of a point, taken from the next level, has its star inside any given
neighbourhood `U`. -/
theorem isStrongDevelopment_of_isDevelopment_union {X : Type u} [TopologicalSpace X] (hT0 : T0Space X)
    {W : ℕ → Set (Set X)} (hW : IsDevelopment W)
    (hunion : ∀ i : ℕ, ∀ W₁ ∈ W (i + 1), ∀ W₂ ∈ W (i + 1), (W₁ ∩ W₂).Nonempty → ∃ W' ∈ W i, W₁ ∪ W₂ ⊆ W') :
    IsStrongDevelopment W := by
  have _hT0' := hT0
  unfold IsDevelopment at hW
  obtain ⟨hcov, hD⟩ := hW
  unfold IsStrongDevelopment
  refine ⟨hcov, ?_⟩
  intro x U hU
  obtain ⟨i, hi⟩ := hD x U hU
  have hx : x ∈ ⋃₀ W (i + 1) := by
    rw [(hcov (i + 1)).1]
    exact mem_univ x
  obtain ⟨V, hVW, hxV⟩ := hx
  have hVo : IsOpen V := (hcov (i + 1)).2 V hVW
  refine ⟨V, ⟨hVo, hxV⟩, i + 1, ?_⟩
  intro y hy
  obtain ⟨W₁, hW₁, hmeet, hyW₁⟩ := mem_starOfSetSet_iff.1 hy
  obtain ⟨p, hpV, hpW₁⟩ := hmeet
  obtain ⟨W', hW', hsub⟩ := hunion i V hVW W₁ hW₁ ⟨p, hpV, hpW₁⟩
  have hxW' : x ∈ W' := hsub (Or.inl hxV)
  have hyW' : y ∈ W' := hsub (Or.inr hyW₁)
  exact hi (mem_starOfPointSet_iff.2 ⟨W', hW', hxW', hyW'⟩)

/-- Engelking 5.4.9 (Alexandroff-Urysohn metrization theorem). A topological space is metrizable if and only if it
is a `T₀`-space and has a development `W 0, W 1, …` such that for every index `i` and any two members `W₁, W₂` of
`W (i + 1)` with non-empty intersection there is a member `W'` of `W i` containing `W₁ ∪ W₂`. -/
theorem isMetrizable_iff_t0_and_exists_development_union (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔
      (T0Space X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W ∧
        ∀ i : ℕ, ∀ W₁ ∈ W (i + 1), ∀ W₂ ∈ W (i + 1), (W₁ ∩ W₂).Nonempty → ∃ W' ∈ W i, W₁ ∪ W₂ ⊆ W') := by
  constructor
  · rintro ⟨ρ, hρ⟩
    have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 ⟨ρ, hρ⟩
    have key := isDevelopment_metricBalls_union hρ
      (fun j => Set.range (fun x : X => openBall ρ x (1 / 2 ^ (j + 1)))) (fun j => rfl)
    exact ⟨inferInstance, _, key.1, key.2⟩
  · rintro ⟨hT0, W, hD, hunion⟩
    have hS := isStrongDevelopment_of_isDevelopment_union hT0 hD hunion
    exact (isMetrizable_iff_t0_and_exists_isStrongDevelopment X).2 ⟨hT0, W, hS⟩

end Engelking
