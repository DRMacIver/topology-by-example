import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_9.I3_9_1
import Engelking.Ch3.S3_9.I3_9_2
import Engelking.Ch4.S4_3.I4_3_10
import Engelking.Ch4.S4_3.I4_3_23

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.3.26. A topological space is completely metrizable if and only if it is a
metrizable space that is Čech-complete. -/
theorem isCompletelyMetrizableSpace_iff_isMetrizable_and_isCechComplete (X : Type u) [TopologicalSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X ↔ (IsMetrizable X ∧ IsCechComplete X) := by
  constructor
  · intro hX
    -- Replace the topology of `X` by the one of a complete metric `m`.
    obtain ⟨m, hm, hcomp⟩ := hX.complete
    subst hm
    let _inst : MetricSpace X := m
    refine ⟨isMetrizable_iff_metrizableSpace.2 inferInstance, ?_⟩
    have hTych : IsTychonoff X := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    -- The covers `{B(x, 1/(i+1))}_{x ∈ X}`, which are open.
    let A : ℕ → X → Set X := fun i s => openBall (dist : X → X → ℝ) s (1 / ((i : ℝ) + 1))
    have hA : ∀ i, IsOpenCover (A i) := by
      intro i
      refine ⟨Set.eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, ?_⟩, fun s => ?_⟩
      · simp only [A, openBall, Set.mem_ofPred_eq, dist_self]
        positivity
      · simp only [A]
        rw [openBall_dist_eq]
        exact Metric.isOpen_ball
    -- The completeness of the metric gives the covering property (via 4.3.10).
    have hcompl : IsCompleteMetric (dist : X → X → ℝ) := (isCompleteMetric_dist_iff).2 hcomp
    have hprop : ∀ 𝓕 : Set (Set X), (∀ F ∈ 𝓕, IsClosed F) → FiniteIntersectionPropertySet 𝓕 →
        (∀ i, ∃ F ∈ 𝓕, DiamLessThanCover F (A i)) → (⋂₀ 𝓕).Nonempty := by
      intro 𝓕 hcl hfip hsmall
      have hfip' : FiniteIntersectionProperty (fun s : 𝓕 => (s : Set X)) := hfip
      have key := (isCompleteMetric_iff_nonempty_iInter_of_fip_of_small_diam
        (dist : X → X → ℝ) isMetric_dist).1 hcompl (↥𝓕) (fun s : 𝓕 => (s : Set X))
        (fun s => by
          rw [metricTopology_dist]
          exact hcl _ s.2) hfip' ?_
      · rw [sInter_eq_iInter]
        exact key
      · intro ε hε
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
        obtain ⟨F, hF, hdl⟩ := hsmall n
        unfold DiamLessThanCover at hdl
        obtain ⟨s, hFs⟩ := hdl
        refine ⟨⟨F, hF⟩, ?_⟩
        show diam (dist : X → X → ℝ) F < ENNReal.ofReal ε
        rw [diam_dist]
        have hball : ∀ x ∈ F, dist s x < 1 / ((n : ℝ) + 1) := fun x hx => hFs hx
        have hdist : ∀ x ∈ F, ∀ y ∈ F, dist x y ≤ 2 * (1 / ((n : ℝ) + 1)) := by
          intro x hx y hy
          have h1 := hball x hx
          have h2 := hball y hy
          linarith [dist_triangle_right x y s, dist_comm s x, dist_comm s y]
        exact lt_of_le_of_lt (Metric.ediam_le_of_forall_dist_le hdist)
          ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith))
    exact (isCechComplete_iff_exists_countable_open_covers hTych).2
      ⟨fun _ => X, A, hA, hprop⟩
  · rintro ⟨hM, hC⟩
    obtain ⟨ρ, ⟨hρ, hτ⟩⟩ := hM
    -- Replace the topology of `X` by the one of the metric `ρ`.
    obtain ⟨m, rfl⟩ : ∃ m : MetricSpace X,
        m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
      ⟨hρ.toMetricSpace, (IsMetric.toMetricSpace_topology hρ).trans hτ⟩
    let _inst : MetricSpace X := m
    -- The completion `X̃` of `X` is completely metrizable and Tychonoff.
    have hYm : TopologicalSpace.IsCompletelyMetrizableSpace (UniformSpace.Completion X) :=
      ⟨⟨inferInstance, rfl, inferInstance⟩⟩
    have hYT : IsTychonoff (UniformSpace.Completion X) :=
      isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    -- A compactification `β` of `X̃`, and the induced compactification `K` of `X`.
    let β := betaCompactification (UniformSpace.Completion X) hYT
    have hcoe : IsEmbedding (fun x : X => (x : UniformSpace.Completion X)) :=
      (UniformSpace.Completion.isUniformEmbedding_coe X).isEmbedding
    let K : Compactification X :=
      { Y := β.Y
        c := fun x => β.c (x : UniformSpace.Completion X)
        isEmbedding := β.isEmbedding.comp hcoe
        dense := β.dense.comp UniformSpace.Completion.denseRange_coe β.isEmbedding.continuous }
    -- `X` is `G_δ` in `β`, since its remainder is `F_σ`.
    have hG : IsGδ (Set.range K.c) := isGδ_iff_isFsigma_compl.2 (hC.2 K)
    -- Hence `X` is a `G_δ` in `X̃`.
    have hpre : Set.range (fun x : X => (x : UniformSpace.Completion X)) =
        β.c ⁻¹' Set.range K.c := by
      ext y
      constructor
      · rintro ⟨x, rfl⟩
        exact ⟨x, rfl⟩
      · intro hy
        obtain ⟨x, hx⟩ := hy
        exact ⟨x, β.isEmbedding.injective hx⟩
    have hGδ : IsGδ (Set.range (fun x : X => (x : UniformSpace.Completion X))) := by
      rw [hpre]
      exact IsGδ.preimage β.isEmbedding.continuous hG
    -- By 4.3.23, `X` is completely metrizable, being homeomorphic to that `G_δ`-set.
    have hM' := isCompletelyMetrizableSpace_of_isGδ hYm hGδ
    have := hM'
    exact (hcoe.toHomeomorph).isClosedEmbedding.IsCompletelyMetrizableSpace

end Engelking
