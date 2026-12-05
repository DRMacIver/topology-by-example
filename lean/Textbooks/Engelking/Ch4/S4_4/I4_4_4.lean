import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Helper for Engelking 4.4.4, in the metric form: a metric space has a σ-locally finite base.
Each level `n` is a locally finite open refinement of the cover by balls of radius `1 / (n + 1)`. -/
private theorem exists_isBase_isSigmaLocallyFiniteSet_of_metricSpace {α : Type u} [MetricSpace α] :
    ∃ B : Set (Set α), IsBase B ∧ IsSigmaLocallyFiniteSet B := by
  have hrefine : ∀ n : ℕ, ∃ (β : Type u) (t : β → Set α), (∀ b, IsOpen (t b)) ∧
      (⋃ b, t b = univ) ∧ LocallyFinite t ∧
      ∀ b, ∃ x : α, t b ⊆ Metric.ball x (1 / ((n : ℝ) + 1)) := by
    intro n
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    refine ParacompactSpace.locallyFinite_refinement α
      (fun x : α => Metric.ball x (1 / ((n : ℝ) + 1))) (fun x => Metric.isOpen_ball) ?_
    exact iUnion_eq_univ_iff.2 fun x => ⟨x, Metric.mem_ball_self hpos⟩
  choose β t hopen hcov hlf hsub using hrefine
  refine ⟨⋃ n, range (t n), ?_, ⟨fun n => range (t n), fun n => ?_, rfl⟩⟩
  · rw [isBase_iff_isTopologicalBasis]
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro U hU
      obtain ⟨n, hn⟩ := mem_iUnion.1 hU
      obtain ⟨b, rfl⟩ := hn
      exact hopen n b
    · intro a u ha hu
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hu a ha
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
      obtain ⟨b, hab⟩ := mem_iUnion.1 (show a ∈ ⋃ b, t n b by rw [hcov n]; exact mem_univ a)
      obtain ⟨x, hx⟩ := hsub n b
      refine ⟨t n b, mem_iUnion.2 ⟨n, b, rfl⟩, hab, fun y hy => hball ?_⟩
      have h1 : dist y x < 1 / ((n : ℝ) + 1) := hx hy
      have h2 : dist a x < 1 / ((n : ℝ) + 1) := hx hab
      have h3 := dist_triangle y x a
      have h4 : dist x a = dist a x := dist_comm x a
      rw [Metric.mem_ball]
      linarith
  · intro x
    obtain ⟨U, hU, hfin⟩ := hlf n x
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
    refine ⟨V, ⟨hVo, hxV⟩, ?_⟩
    have hfinV : {b | (t n b ∩ V).Nonempty}.Finite :=
      hfin.subset fun b hb => Set.Nonempty.mono (inter_subset_inter_right _ hVU) hb
    refine (hfinV.image (fun b => (⟨t n b, mem_range_self b⟩ : ↥(range (t n))))).subset ?_
    intro i hi
    obtain ⟨A, hA⟩ := i
    obtain ⟨b, rfl⟩ := hA
    refine ⟨b, ?_, rfl⟩
    show (t n b ∩ V).Nonempty
    rw [inter_comm]
    exact hi

/-- Engelking 4.4.4. Every metrizable space has a base that is σ-locally finite. -/
theorem exists_isBase_isSigmaLocallyFiniteSet_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) : ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B := by
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  -- Pass to a compatible metric; then the topology is the metric topology, so `subst` the instance.
  obtain ⟨m, hT⟩ : ∃ m : MetricSpace X,
      m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    ⟨TopologicalSpace.metrizableSpaceMetric X, rfl⟩
  subst hT
  exact exists_isBase_isSigmaLocallyFiniteSet_of_metricSpace

end Engelking
