import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_6.I2_6_11
open Set Topology
namespace Engelking

universe u

/-- A bounded set of a metric space has a uniform bound on the distances between its points. -/
private lemma exists_bound_of_isBoundedSet {Y : Type u} {ρ : Y → Y → ℝ} {A : Set Y}
    (h : IsBoundedSet ρ A) : ∃ M : ℝ, ∀ a ∈ A, ∀ b ∈ A, ρ a b ≤ M := by
  have hlt : diam ρ A < ⊤ := h
  refine ⟨(diam ρ A).toReal, fun a ha b hb => ?_⟩
  have h1 : ENNReal.ofReal (ρ a b) ≤ diam ρ A := by
    unfold diam
    exact le_iSup₂_of_le a ha (le_iSup₂_of_le b hb le_rfl)
  exact (ENNReal.ofReal_le_iff_le_toReal hlt.ne).1 h1

/-- A supremum of real numbers bounded by a nonnegative `a` is at most `a`. -/
private lemma iSup_le_of_le_nonneg {ι : Type*} (f : ι → ℝ) {a : ℝ} (h : ∀ i, f i ≤ a)
    (ha : 0 ≤ a) : ⨆ i, f i ≤ a := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · rw [Real.iSup_of_isEmpty]
    exact ha
  · exact ciSup_le h

/-- For bounded `f, g : X → (Y, ρ)` the family `x ↦ ρ(f x, g x)` is bounded above. -/
private lemma bddAbove_dist_range {X Y : Type u} {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ)
    {f g : X → Y} (hf : IsBoundedSet ρ (range f)) (hg : IsBoundedSet ρ (range g)) :
    BddAbove (range fun x => ρ (f x) (g x)) := by
  obtain ⟨-, -, -, htri⟩ := hP
  obtain ⟨Mf, hMf⟩ := exists_bound_of_isBoundedSet hf
  obtain ⟨Mg, hMg⟩ := exists_bound_of_isBoundedSet hg
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x'⟩⟩
  · exact ⟨0, by rintro _ ⟨x, -⟩; exact isEmptyElim x⟩
  · refine ⟨Mf + ρ (f x') (g x') + Mg, ?_⟩
    rintro _ ⟨x, rfl⟩
    have h1 := hMf (f x) ⟨x, rfl⟩ (f x') ⟨x', rfl⟩
    have h2 := hMg (g x') ⟨x', rfl⟩ (g x) ⟨x, rfl⟩
    have h3 := htri (f x) (f x') (g x)
    have h4 := htri (f x') (g x') (g x)
    linarith

/-- The sup distance dominates each pointwise distance. -/
private lemma dist_le_supMetric {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ) {f g : X → Y} (hf : IsBoundedSet ρ (range f))
    (hg : IsBoundedSet ρ (range g)) (x : X) : ρ (f x) (g x) ≤ supMetric ρ f g := by
  unfold supMetric
  exact le_ciSup (bddAbove_dist_range hP hf hg) x

/-- The sup distance is nonnegative. -/
private lemma supMetric_nonneg' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ) (f g : X → Y) : 0 ≤ supMetric ρ f g := by
  unfold supMetric
  exact Real.iSup_nonneg fun x => (hP.2.1 _ _)

/-- The sup distance satisfies the triangle inequality on bounded mappings. -/
private lemma supMetric_triangle {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ) {f g h : X → Y} (hf : IsBoundedSet ρ (range f))
    (hg : IsBoundedSet ρ (range g)) (hh : IsBoundedSet ρ (range h)) :
    supMetric ρ f h ≤ supMetric ρ f g + supMetric ρ g h := by
  have htri := hP.2.2.2
  show (⨆ x, ρ (f x) (h x)) ≤ supMetric ρ f g + supMetric ρ g h
  refine iSup_le_of_le_nonneg _ (fun x => ?_)
    (add_nonneg (supMetric_nonneg' hP f g) (supMetric_nonneg' hP g h))
  have h1 := dist_le_supMetric hP hf hg x
  have h2 := dist_le_supMetric hP hg hh x
  have h3 := htri (f x) (g x) (h x)
  linarith

/-- Open balls of the metric `ρ` on `Y` are open for the topology of `Y`. -/
private lemma isOpen_ball_of_metric {Y : Type u} [TopologicalSpace Y] {ρ : Y → Y → ℝ}
    (hP : IsPseudometric ρ) (hopen : metricTopology ρ = ‹TopologicalSpace Y›) (y0 : Y) (s : ℝ) :
    IsOpen {z : Y | ρ y0 z < s} := by
  obtain ⟨-, -, -, htri⟩ := hP
  have hm : IsOpen[metricTopology ρ] {z : Y | ρ y0 z < s} := by
    refine isOpen_metricTopology_iff.2 ?_
    intro z hz
    refine ⟨s - ρ y0 z, by simp only [Set.mem_ofPred_eq] at hz; linarith, fun w hw => ?_⟩
    simp only [Set.mem_ofPred_eq] at hz hw ⊢
    linarith [htri y0 z w]
  rw [hopen] at hm
  exact hm

/-- The open balls of the sup distance are open in the topology `supTopology`. -/
private lemma isOpen_supBall {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hP : IsPseudometric ρ)
    (hbd : ∀ f : C(X, Y), IsBoundedSet ρ (range (f : X → Y))) (f0 : C(X, Y)) (s : ℝ) :
    IsOpen[supTopology (X := X) (Y := Y) ρ]
      {g : C(X, Y) | supMetric ρ (f0 : X → Y) (g : X → Y) < s} := by
  unfold supTopology
  refine isOpen_metricTopology_iff.2 ?_
  intro g hg
  simp only [Set.mem_ofPred_eq] at hg
  refine ⟨s - supMetric ρ (f0 : X → Y) (g : X → Y), by linarith, fun h hh => ?_⟩
  simp only [Set.mem_ofPred_eq] at hh ⊢
  have htri := supMetric_triangle hP (hbd f0) (hbd g) (hbd h)
  linarith

/-- Engelking 4.2.15. Let `(Y, ρ)` be a metric space, so `ρ` is a metric inducing the topology of `Y`
(`IsMetricOn ρ`). If every bounded continuous mapping of `X` into `(Y, ρ)` is bounded, so that
`B(X,(Y,ρ)) = Y^X`, then the topology on `Y^X` induced by the sup metric `ρ̂` is admissible. -/
theorem isAdmissibleTopology_supTopology {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) (hB : boundedContinuousMaps (X := X) (Y := Y) ρ = Set.univ) :
    IsAdmissibleTopology (supTopology (X := X) (Y := Y) ρ) := by
  obtain ⟨⟨hP, -⟩, hopen⟩ := hρ
  let : TopologicalSpace C(X, Y) := supTopology (X := X) (Y := Y) ρ
  have hbd : ∀ f : C(X, Y), IsBoundedSet ρ (range (f : X → Y)) := by
    intro f
    have hf : f ∈ boundedContinuousMaps (X := X) (Y := Y) ρ := by
      rw [hB]
      exact mem_univ f
    exact hf
  refine (isAdmissibleTopology_iff_continuous_evaluationMap
    (supTopology (X := X) (Y := Y) ρ)).2 ?_
  refine continuous_def.2 fun V hV => ?_
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f0, x0⟩ hfx
  have hVm : IsOpen[metricTopology ρ] V := by
    rw [hopen]
    exact hV
  obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hVm (f0 x0) hfx
  have hW : IsOpen ((f0 : X → Y) ⁻¹' {z : Y | ρ (f0 x0) z < r / 2}) :=
    f0.continuous.isOpen_preimage _ (isOpen_ball_of_metric hP hopen (f0 x0) (r / 2))
  refine ⟨{g : C(X, Y) | supMetric ρ (f0 : X → Y) (g : X → Y) < r / 2} ×ˢ
    ((f0 : X → Y) ⁻¹' {z : Y | ρ (f0 x0) z < r / 2}), ?_,
    (isOpen_supBall hP hbd f0 (r / 2)).prod hW, ?_⟩
  · rintro ⟨g, x⟩ ⟨hg, hx⟩
    have hg' : supMetric ρ (f0 : X → Y) (g : X → Y) < r / 2 := hg
    have hx' : ρ (f0 x0) (f0 x) < r / 2 := hx
    show g x ∈ V
    apply hball
    have h1 : ρ (f0 x) (g x) ≤ supMetric ρ (f0 : X → Y) (g : X → Y) :=
      dist_le_supMetric hP (hbd f0) (hbd g) x
    have h2 := (hP.2.2.2 : ∀ a b c : Y, ρ a c ≤ ρ a b + ρ b c) (f0 x0) (f0 x) (g x)
    linarith
  · have hff : supMetric ρ (f0 : X → Y) (f0 : X → Y) ≤ 0 := by
      unfold supMetric
      exact iSup_le_of_le_nonneg _ (fun x => (hP.1 _).le) le_rfl
    refine ⟨lt_of_le_of_lt hff (half_pos hr), ?_⟩
    show ρ (f0 x0) (f0 x0) < r / 2
    rw [hP.1]
    exact half_pos hr

end Engelking
