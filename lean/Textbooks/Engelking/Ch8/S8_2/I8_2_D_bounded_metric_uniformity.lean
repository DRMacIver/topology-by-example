import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_21
open Set Topology
namespace Engelking

universe u

section Helpers

/-- The entourages `{(x,y) : σ(x,y) < 1/2^i}` of a pseudometric are entourages of the diagonal. -/
private lemma isDiag_pe_aux {Z : Type u} {σ : Z → Z → ℝ} (hσ : IsPseudometric σ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage σ i) := by
  refine ⟨?_, ?_⟩
  · intro p hp
    have hab : p.1 = p.2 := hp
    show σ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [← hab, hσ.1 p.1]
    positivity
  · ext ⟨a, b⟩
    show σ b a < 1 / (2 : ℝ) ^ i ↔ σ a b < 1 / (2 : ℝ) ^ i
    rw [hσ.2.2.1 a b]

/-- The hat of an entourage of the diagonal is an entourage of the diagonal of `Y^X`. -/
private lemma isDiag_hat_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {E : Set (Y × Y)} (hE : IsDiagEntourage E) :
    IsDiagEntourage (hatEntourage (X := X) E) := by
  constructor
  · refine fun p hp x => ?_
    have hp' : p.1 = p.2 := hp
    rw [hp']
    exact hE.1 rfl
  · ext p
    exact forall_congr' fun x => isDiag_mem_swap_iff hE (p.1 x) (p.2 x)

/-- A bounded metric is bounded above. -/
private lemma exists_bound_aux {Z : Type u} {σ : Z → Z → ℝ} (hb : IsBoundedMetric σ) :
    ∃ M : ℝ, ∀ x y, σ x y ≤ M := by
  refine ⟨(diam σ univ).toReal, fun x y => ?_⟩
  have hb' : diam σ univ < ⊤ := hb
  have key : ENNReal.ofReal (σ x y) ≤ diam σ univ := by
    unfold diam
    exact le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
  exact (ENNReal.ofReal_le_iff_le_toReal hb'.ne).1 key

/-- Each value `σ(f x, g x)` is at most the sup distance. -/
private lemma le_supMetric_aux {X Y : Type u} {σ : Y → Y → ℝ} (hb : IsBoundedMetric σ)
    (f g : X → Y) (x : X) :
    σ (f x) (g x) ≤ supMetric σ f g := by
  unfold supMetric
  have hbdd : BddAbove (Set.range fun z => σ (f z) (g z)) := by
    obtain ⟨M, hM⟩ := exists_bound_aux hb
    exact ⟨M, by rintro _ ⟨z, rfl⟩; exact hM _ _⟩
  exact le_ciSup hbdd x

/-- The sup distance of a pseudometric is nonnegative. -/
private lemma supMetric_nonneg_aux {X Y : Type u} {σ : Y → Y → ℝ} (hσ : IsPseudometric σ)
    (f g : X → Y) : 0 ≤ supMetric σ f g := by
  unfold supMetric
  exact Real.iSup_nonneg fun x => hσ.2.1 _ _

/-- The sup distance is bounded by any nonnegative bound on all values. -/
private lemma supMetric_le_aux {X Y : Type u} {σ : Y → Y → ℝ} (f g : X → Y) {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ x, σ (f x) (g x) ≤ c) : supMetric σ f g ≤ c := by
  unfold supMetric
  exact Real.iSup_le h hc

/-- The sup distance `ρ̂` of a bounded metric is a metric on `Y^X`. -/
private lemma isMetric_supMetric_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : Y → Y → ℝ) (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) :
    IsMetric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) := by
  have hp : IsPseudometric ρ := hρ.1
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro f
    show supMetric ρ (f : X → Y) (f : X → Y) = 0
    exact le_antisymm (supMetric_le_aux _ _ le_rfl fun x => (hp.1 _).le)
      (supMetric_nonneg_aux hp _ _)
  · intro f g
    show 0 ≤ supMetric ρ (f : X → Y) (g : X → Y)
    exact supMetric_nonneg_aux hp _ _
  · intro f g
    show supMetric ρ (f : X → Y) (g : X → Y) = supMetric ρ (g : X → Y) (f : X → Y)
    unfold supMetric
    congr 1
    funext x
    exact hp.2.2.1 _ _
  · intro f g h
    show supMetric ρ (f : X → Y) (h : X → Y) ≤
      supMetric ρ (f : X → Y) (g : X → Y) + supMetric ρ (g : X → Y) (h : X → Y)
    refine supMetric_le_aux _ _
      (add_nonneg (supMetric_nonneg_aux hp _ _) (supMetric_nonneg_aux hp _ _)) fun x => ?_
    calc ρ (f x) (h x) ≤ ρ (f x) (g x) + ρ (g x) (h x) := hp.2.2.2 _ _ _
      _ ≤ supMetric ρ (f : X → Y) (g : X → Y) + supMetric ρ (g : X → Y) (h : X → Y) :=
          add_le_add (le_supMetric_aux hb _ _ x) (le_supMetric_aux hb _ _ x)
  · intro f g h0
    have h0' : supMetric ρ (f : X → Y) (g : X → Y) = 0 := h0
    refine ContinuousMap.ext fun x => ?_
    by_contra hne
    have hpos : 0 < ρ (f x) (g x) :=
      lt_of_le_of_ne (hp.2.1 _ _) fun h => hne (hρ.2 _ _ h.symm)
    have hle := le_supMetric_aux hb (f : X → Y) (g : X → Y) x
    linarith

/-- The metric uniformity of `ρ̂` is the uniformity of uniform convergence of `metricUniformity ρ`. -/
private lemma metricUniformity_sup_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : Y → Y → ℝ) (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) :
    metricUniformity (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) =
      uniformityOfUniformConvergence (X := X) (metricUniformity ρ) := by
  have hp : IsPseudometric ρ := hρ.1
  have hsup : IsPseudometric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) :=
    (isMetric_supMetric_aux ρ hρ hb).1
  ext V
  constructor
  · rintro ⟨hdV, σ, hσ, i, -, -, hsub⟩
    rw [Set.mem_singleton_iff] at hσ
    rw [hσ] at hsub
    refine ⟨hdV, hatEntourage (X := X) (pseudoEntourage ρ (i + 1)),
      ⟨pseudoEntourage ρ (i + 1), ⟨isDiag_pe_aux hp (i + 1), ρ, Set.mem_singleton _, i + 1,
        by omega, isDiag_pe_aux hp (i + 1), subset_rfl⟩, rfl⟩, ?_⟩
    intro p hp'
    apply hsub
    have hp'' : ∀ x, ρ (p.1 x) (p.2 x) < 1 / (2 : ℝ) ^ (i + 1) := fun x => hp' x
    have hle : supMetric ρ (p.1 : X → Y) (p.2 : X → Y) ≤ 1 / (2 : ℝ) ^ (i + 1) :=
      supMetric_le_aux _ _ (by positivity) fun x => (hp'' x).le
    have hlt : (1 : ℝ) / 2 ^ (i + 1) < 1 / 2 ^ i :=
      one_div_lt_one_div_of_lt (by positivity) (pow_lt_pow_right₀ (by norm_num) (by omega))
    show supMetric ρ (p.1 : X → Y) (p.2 : X → Y) < 1 / (2 : ℝ) ^ i
    linarith
  · rintro ⟨hdV, W, ⟨E, hE, rfl⟩, hWV⟩
    obtain ⟨-, σ, hσ, j, hj, -, hsubE⟩ := hE
    rw [Set.mem_singleton_iff] at hσ
    rw [hσ] at hsubE
    refine ⟨hdV, fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y), Set.mem_singleton _,
      j, hj, isDiag_pe_aux hsup j, ?_⟩
    intro p hp'
    have hlt : supMetric ρ (p.1 : X → Y) (p.2 : X → Y) < 1 / (2 : ℝ) ^ j := hp'
    apply hWV
    intro x
    apply hsubE
    show ρ (p.1 x) (p.2 x) < 1 / (2 : ℝ) ^ j
    have hle := le_supMetric_aux hb (p.1 : X → Y) (p.2 : X → Y) x
    linarith

end Helpers

/-- Engelking 8.2.D.bounded-metric-uniformity. If the uniformity `𝒰` on `Y` is induced by a bounded metric `ρ`,
then the uniformity of uniform convergence `Û` on `Y^X = C(X, Y)` has weight at most `ℵ₀`. -/
theorem uniformityWeight_uniformityOfUniformConvergence_le_aleph0 {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) (U : Set (Set (Y × Y)))
    (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) (hU : metricUniformity ρ = U)
    (hτ : InducedBy U ‹TopologicalSpace Y›) :
    uniformityWeight (uniformityOfUniformConvergence (X := X) U) ≤ Cardinal.aleph0 := by
  have _ := hb
  have _ := hτ
  subst hU
  have hp : IsPseudometric ρ := hρ.1
  -- The entourages `{ (f,g) : |f x - g x| < 1/2^(n+1) for all x }` form a countable base.
  have hbase : IsBaseForUniformity (uniformityOfUniformConvergence (X := X) (metricUniformity ρ))
      (Set.range fun n : ℕ => hatEntourage (X := X) (pseudoEntourage ρ (n + 1))) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨isDiag_hat_aux (X := X) (isDiag_pe_aux hp (n + 1)),
        hatEntourage (X := X) (pseudoEntourage ρ (n + 1)),
        ⟨pseudoEntourage ρ (n + 1), ⟨isDiag_pe_aux hp (n + 1), ρ, Set.mem_singleton _, n + 1,
          by omega, isDiag_pe_aux hp (n + 1), subset_rfl⟩, rfl⟩, subset_rfl⟩
    · rintro V ⟨hdV, W, ⟨E, hE, rfl⟩, hWV⟩
      obtain ⟨-, σ, hσ, j, hj, -, hsubE⟩ := hE
      rw [Set.mem_singleton_iff] at hσ
      rw [hσ] at hsubE
      obtain ⟨n, rfl⟩ : ∃ n, j = n + 1 := ⟨j - 1, by omega⟩
      refine ⟨hatEntourage (X := X) (pseudoEntourage ρ (n + 1)), ⟨n, rfl⟩, ?_⟩
      intro p hp'
      apply hWV
      intro x
      exact hsubE (hp' x)
  have hmem : Cardinal.mk (Set.range fun n : ℕ => hatEntourage (X := X) (pseudoEntourage ρ (n + 1)))
      ∈ {κ : Cardinal.{u} | ∃ B : Set (Set (C(X, Y) × C(X, Y))),
          IsBaseForUniformity (uniformityOfUniformConvergence (X := X) (metricUniformity ρ)) B ∧
            κ = Cardinal.mk B} :=
    ⟨_, hbase, rfl⟩
  unfold uniformityWeight
  exact le_trans (csInf_le' hmem)
    (Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (Set.countable_range _)))

/-- Engelking 8.2.D.bounded-metric-uniformity. Under the same hypotheses, the uniformity of uniform convergence `Û`
on `Y^X` is induced by a metric on `Y^X`. This is the consequence of the weight bound via Theorem 8.1.21. -/
theorem isMetrizableUniformity_uniformityOfUniformConvergence {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) (U : Set (Set (Y × Y)))
    (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) (hU : metricUniformity ρ = U)
    (hτ : InducedBy U ‹TopologicalSpace Y›) :
    IsMetrizableUniformity (uniformityOfUniformConvergence (X := X) U) := by
  have _ := hτ
  subst hU
  exact ⟨fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y),
    isMetric_supMetric_aux ρ hρ hb, metricUniformity_sup_aux ρ hρ hb⟩

/-- Engelking 8.2.D.bounded-metric-uniformity. For a bounded metric `ρ` on `Y`, the sup distance
`ρ̂(f, g) = sup_x ρ(f x, g x)` (formula (7)) is a metric on `Y^X = C(X, Y)`. -/
theorem isMetric_supMetric_continuousMaps {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ)
    (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) :
    IsMetric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) :=
  isMetric_supMetric_aux ρ hρ hb

/-- Engelking 8.2.D.bounded-metric-uniformity. For a bounded metric `ρ` on `Y` inducing the uniformity `𝒰`, the
metric `ρ̂` of formula (7) induces the uniformity of uniform convergence `Û` on `Y^X = C(X, Y)`. -/
theorem metricUniformity_supMetric_eq_uniformityOfUniformConvergence {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) (U : Set (Set (Y × Y)))
    (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) (hU : metricUniformity ρ = U)
    (hτ : InducedBy U ‹TopologicalSpace Y›) :
    metricUniformity (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) =
      uniformityOfUniformConvergence (X := X) U := by
  have _ := hτ
  subst hU
  exact metricUniformity_sup_aux ρ hρ hb

end Engelking
