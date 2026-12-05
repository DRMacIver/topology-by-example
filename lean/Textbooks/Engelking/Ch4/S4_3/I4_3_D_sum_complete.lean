import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_2.I4_2_1
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the metric on the topological sum `⊕_{s ∈ S} X_s` written out in the proof of
-- Engelking 4.2.1. Two points in the same summand are at the distance `ρ_s` given by that summand's
-- metric; two points in different summands are at distance `1`. The glossary has no sum metric.
open Classical in
noncomputable def sumMetric {S : Type u} {X : S → Type u} (ρ : ∀ s, X s → X s → ℝ)
    (p q : Sigma X) : ℝ :=
  if h : p.1 = q.1 then ρ p.1 p.2 (h ▸ q.2) else 1

private theorem sumMetric_same {S : Type u} {X : S → Type u} (ρ : ∀ s, X s → X s → ℝ)
    (s : S) (x y : X s) : sumMetric ρ ⟨s, x⟩ ⟨s, y⟩ = ρ s x y := by
  simp [sumMetric]

private theorem sumMetric_ne {S : Type u} {X : S → Type u} (ρ : ∀ s, X s → X s → ℝ)
    {s t : S} (x : X s) (y : X t) (h : s ≠ t) : sumMetric ρ ⟨s, x⟩ ⟨t, y⟩ = 1 := by
  simp [sumMetric, h]

/-- A real distance below a bound `1` on the whole space. -/
private theorem lt_one_of_bounded {X : Type u} {ρ : X → X → ℝ} (h : IsBoundedByReal ρ 1)
    (x y : X) : ρ x y < 1 := by
  have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ univ :=
    le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
  exact (ENNReal.ofReal_lt_ofReal_iff'.1 (lt_of_le_of_lt h1 h)).1

/-- Engelking 4.3.D.sum-complete. For a family of metric spaces `(X_s, ρ_s)` with every `ρ_s`
bounded by `1`, the metric on the sum defined as in the proof of Engelking 4.2.1 is a metric.
This is the implicit claim that the sum metric is well defined. -/
theorem isMetric_sumMetric {S : Type u} {X : S → Type u}
    (ρ : ∀ s, X s → X s → ℝ)
    (hρ : ∀ s, IsMetric (ρ s))
    (hbd : ∀ s, IsBoundedByReal (ρ s) 1) :
    IsMetric (sumMetric ρ) := by
  have hP : ∀ s, (∀ x, ρ s x x = 0) ∧ (∀ x y, 0 ≤ ρ s x y) ∧
      (∀ x y, ρ s x y = ρ s y x) ∧ (∀ x y z, ρ s x z ≤ ρ s x y + ρ s y z) :=
    fun s => (hρ s).1
  have hZ : ∀ s (x y : X s), ρ s x y = 0 → x = y := fun s => (hρ s).2
  have hnn : ∀ p q : Sigma X, 0 ≤ sumMetric ρ p q := by
    rintro ⟨s, x⟩ ⟨t, y⟩
    by_cases h : s = t
    · subst h
      rw [sumMetric_same]
      exact (hP s).2.1 x y
    · rw [sumMetric_ne ρ x y h]
      norm_num
  refine ⟨⟨?_, hnn, ?_, ?_⟩, ?_⟩
  · rintro ⟨s, x⟩
    rw [sumMetric_same]
    exact (hP s).1 x
  · rintro ⟨s, x⟩ ⟨t, y⟩
    by_cases h : s = t
    · subst h
      rw [sumMetric_same, sumMetric_same]
      exact (hP s).2.2.1 x y
    · rw [sumMetric_ne ρ x y h, sumMetric_ne ρ y x (Ne.symm h)]
  · rintro ⟨s1, x⟩ ⟨s2, y⟩ ⟨s3, z⟩
    by_cases h13 : s1 = s3
    · subst h13
      by_cases h12 : s1 = s2
      · subst h12
        rw [sumMetric_same, sumMetric_same, sumMetric_same]
        exact (hP s1).2.2.2 x y z
      · rw [sumMetric_ne ρ x y h12, sumMetric_ne ρ y z (Ne.symm h12), sumMetric_same]
        linarith [lt_one_of_bounded (hbd s1) x z]
    · rw [sumMetric_ne ρ x z h13]
      have h1 := hnn ⟨s1, x⟩ ⟨s2, y⟩
      have h2 := hnn ⟨s2, y⟩ ⟨s3, z⟩
      by_cases h12 : s1 = s2
      · subst h12
        rw [sumMetric_ne ρ y z h13]
        linarith
      · rw [sumMetric_ne ρ x y h12]
        linarith
  · rintro ⟨s, x⟩ ⟨t, y⟩ h0
    by_cases h : s = t
    · subst h
      rw [sumMetric_same] at h0
      rw [hZ s x y h0]
    · rw [sumMetric_ne ρ x y h] at h0
      norm_num at h0

/-- A Cauchy sequence for the sum metric is eventually within any `ε > 0` of itself. -/
private theorem cauchy_small_tail {S : Type u} {X : S → Type u} (ρ : ∀ s, X s → X s → ℝ)
    (hρ : ∀ s, IsMetric (ρ s)) (hbd : ∀ s, IsBoundedByReal (ρ s) 1)
    (u : ℕ → Sigma X) (hu : IsCauchySeqMetric (sumMetric ρ) u) :
    ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ i j : ℕ, K ≤ i → K ≤ j → sumMetric ρ (u i) (u j) ≤ ε := by
  intro ε hε
  obtain ⟨⟨_, _, hsymm, htri⟩, _⟩ := isMetric_sumMetric ρ hρ hbd
  obtain ⟨K, hK⟩ := hu (ε / 2) (half_pos hε)
  refine ⟨K, fun i j hi hj => ?_⟩
  have h1 := hK i hi
  have h2 := hK j hj
  have h3 := htri (u i) (u K) (u j)
  have h4 := hsymm (u K) (u j)
  linarith

/-- Engelking 4.3.D.sum-complete. For a family of metric spaces `(X_s, ρ_s)` with every `ρ_s`
bounded by `1`, the sum `⊕_{s ∈ S} X_s` with the sum metric is complete if and only if every
`(X_s, ρ_s)` is complete. -/
theorem isCompleteMetric_sumMetric_iff {S : Type u} {X : S → Type u}
    (ρ : ∀ s, X s → X s → ℝ)
    (hρ : ∀ s, IsMetric (ρ s))
    (hbd : ∀ s, IsBoundedByReal (ρ s) 1) :
    IsCompleteMetric (sumMetric ρ) ↔ ∀ s, IsCompleteMetric (ρ s) := by
  constructor
  · intro hC s t ht
    obtain ⟨p, hp⟩ := hC (fun i => ⟨s, t i⟩) (by
      intro ε hε
      obtain ⟨k, hk⟩ := ht ε hε
      exact ⟨k, fun i hi => by
        show sumMetric ρ ⟨s, t i⟩ ⟨s, t k⟩ ≤ ε
        rw [sumMetric_same]
        exact hk i hi⟩)
    obtain ⟨r, q⟩ := p
    have hr : r = s := by
      by_contra hne
      have h1 : ∀ i, sumMetric ρ ⟨r, q⟩ ⟨s, t i⟩ = 1 :=
        fun i => sumMetric_ne ρ q (t i) hne
      unfold ConvergesTo at hp
      have hp1 : Filter.Tendsto (fun _ : ℕ => (1 : ℝ)) Filter.atTop (nhds 0) :=
        Filter.Tendsto.congr (fun i => h1 i) hp
      have := tendsto_nhds_unique hp1 tendsto_const_nhds
      norm_num at this
    subst hr
    refine ⟨q, ?_⟩
    unfold ConvergesTo at hp ⊢
    exact Filter.Tendsto.congr (fun i => sumMetric_same ρ _ q (t i)) hp
  · intro hall u hu
    obtain ⟨k, hk⟩ := hu (1 / 2) (by norm_num)
    have hsame : ∀ i, (u (i + k)).1 = (u k).1 := by
      intro i
      by_contra hne
      have h1 : sumMetric ρ (u (i + k)) (u k) = 1 :=
        sumMetric_ne ρ (u (i + k)).2 (u k).2 hne
      have h2 := hk (i + k) (Nat.le_add_left k i)
      rw [h1] at h2
      norm_num at h2
    obtain ⟨s, t, ht⟩ : ∃ (s : _) (t : ℕ → X s), ∀ i, u (i + k) = ⟨s, t i⟩ :=
      ⟨(u k).1, fun i => cast (congrArg X (hsame i)) (u (i + k)).2,
        fun i => Sigma.ext (hsame i) (cast_heq _ _).symm⟩
    have hcs : IsCauchySeqMetric (ρ s) t := by
      intro ε hε
      obtain ⟨K, hK⟩ := cauchy_small_tail ρ hρ hbd u hu ε hε
      refine ⟨K, fun i hi => ?_⟩
      have h := hK (i + k) (K + k) (by omega) (by omega)
      rw [ht i, ht K, sumMetric_same] at h
      exact h
    obtain ⟨q, hq⟩ := hall s t hcs
    refine ⟨⟨s, q⟩, ?_⟩
    unfold ConvergesTo at hq ⊢
    have hshift : Filter.Tendsto (fun i => sumMetric ρ ⟨s, q⟩ (u (i + k))) Filter.atTop
        (nhds 0) :=
      Filter.Tendsto.congr (fun i => by rw [ht i, sumMetric_same]) hq
    exact (Filter.tendsto_add_atTop_iff_nat k).1 hshift

/-- Engelking 4.3.D.sum-complete. A topological sum of completely metrizable spaces is
completely metrizable. -/
theorem isCompletelyMetrizableSpace_sigma {S : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, TopologicalSpace.IsCompletelyMetrizableSpace (X s)) :
    TopologicalSpace.IsCompletelyMetrizableSpace (Sigma X) := by
  exact @TopologicalSpace.IsCompletelyMetrizableSpace.sigma S X _ hX

end Engelking
