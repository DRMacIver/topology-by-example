import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Helper: a finite family of positive reals has a common positive lower bound on any finite index set. -/
private theorem exists_pos_le_finset {ι : Type*} (f : ι → ℝ) (hf : ∀ i, 0 < f i) (t : Finset ι) :
    ∃ δ > 0, ∀ i ∈ t, δ ≤ f i := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨1, one_pos, fun i hi => by simp at hi⟩
  | insert a s _ ih =>
    obtain ⟨δ, hδ, h⟩ := ih
    refine ⟨min δ (f a), lt_min hδ (hf a), fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h i hi)

/-- Helper: the Lebesgue covering argument in a metric space (Engelking's proof of 4.3.31). -/
private theorem lebesgue_aux {Y : Type u} [MetricSpace Y] (𝒜 : Set (Set Y)) (hcov : ⋃₀ 𝒜 = univ)
    (hopen : ∀ U ∈ 𝒜, IsOpen U) (hcompact : IsCompact (univ : Set Y)) :
    ∃ δ > 0, ∀ x : Y, ∃ U ∈ 𝒜, ∀ z : Y, dist x z < δ → z ∈ U := by
  -- For each point `x`, a member of the cover contains a ball of double radius about `x`.
  have hA : ∀ x : Y, ∃ r : ℝ, 0 < r ∧ ∃ U ∈ 𝒜, ∀ z : Y, dist x z < 2 * r → z ∈ U := by
    intro x
    have hx : x ∈ ⋃₀ 𝒜 := by rw [hcov]; exact mem_univ x
    obtain ⟨V, hV, hxV⟩ := hx
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.1 (hopen V hV) x hxV
    refine ⟨ε / 2, by positivity, V, hV, fun z hz => hsub (Metric.mem_ball.2 ?_)⟩
    rw [dist_comm]
    linarith [hz]
  choose r hr U hU hsub using hA
  -- Finitely many balls `B(x, r x)` cover `Y`.
  obtain ⟨t, ht⟩ := hcompact.elim_finite_subcover (fun x => Metric.ball x (r x))
    (fun x => Metric.isOpen_ball) (fun x _ => mem_iUnion.2 ⟨x, Metric.mem_ball_self (hr x)⟩)
  obtain ⟨δ, hδ, hle⟩ := exists_pos_le_finset r hr t
  refine ⟨δ, hδ, fun x => ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  refine ⟨U y, hU y, fun z hz => hsub y z ?_⟩
  have hxy' : dist x y < r y := Metric.mem_ball.1 hxy
  have hδy : δ ≤ r y := hle y hy
  have htri := dist_triangle y x z
  rw [dist_comm y x] at htri
  linarith

/-- Engelking 4.3.31 (Lebesgue covering theorem). For every open cover `𝒜` of a compact metric space
`(X, ρ)` there is a radius `ε > 0` such that the family of open balls `{B(x, ε)}_{x ∈ X}` refines `𝒜`,
that is, each ball lies in some member of `𝒜`. -/
theorem exists_ball_refinement_of_isOpenCoverSet_of_compactSpace {X : Type u} [TopologicalSpace X]
    [CompactSpace X] (ρ : X → X → ℝ) (hρ : IsMetricOn ρ) (𝒜 : Set (Set X)) (h𝒜 : IsOpenCoverSet 𝒜) :
    ∃ ε : ℝ, 0 < ε ∧ IsRefinement (fun x : X => openBall ρ x ε) (fun U : 𝒜 => (U : Set X)) := by
  -- Put the metric `ρ` on `X` as a `MetricSpace` whose topology is the given one.
  obtain ⟨m, hd, hm⟩ : ∃ m : MetricSpace X, (∀ x y : X, @dist X m.toDist x y = ρ x y) ∧
      m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    ⟨hρ.1.toMetricSpace, fun x y => rfl, (IsMetric.toMetricSpace_topology hρ.1).trans hρ.2⟩
  have hopen : ∀ U ∈ 𝒜, @IsOpen X m.toUniformSpace.toTopologicalSpace U := fun U hU => by
    rw [hm]; exact h𝒜.2 U hU
  have hcompact : @IsCompact X m.toUniformSpace.toTopologicalSpace univ := by
    rw [hm]; exact isCompact_univ
  obtain ⟨δ, hδ, hball⟩ := @lebesgue_aux X m 𝒜 h𝒜.1 hopen hcompact
  refine ⟨δ, hδ, fun x => ?_⟩
  obtain ⟨U, hU, hsub⟩ := hball x
  refine ⟨⟨U, hU⟩, fun z hz => ?_⟩
  have hz' : ρ x z < δ := hz
  exact hsub z ((hd x z).trans_lt hz')

end Engelking
