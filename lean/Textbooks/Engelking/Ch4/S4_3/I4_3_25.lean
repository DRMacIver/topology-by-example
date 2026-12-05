import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_3.I4_3_22
import Engelking.Ch4.S4_3.I4_3_23
import Engelking.Ch4.S4_3.I4_3_24

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: a nonempty separable metric space embeds in `ℕ → ℝ` (product topology) by recording
its distances to a dense sequence. The coordinate `n` of the image of `y` is `dist y (u n)`. -/
private lemma i4325_isEmbedding_dist {Y : Type u} [MetricSpace Y] [Nonempty Y]
    [TopologicalSpace.SeparableSpace Y] :
    ∃ e : Y → (ℕ → ℝ), Topology.IsEmbedding e := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq Y
  have hcont : Continuous (fun y : Y => fun n : ℕ => dist y (u n)) :=
    continuous_pi fun n => continuous_id.dist continuous_const
  refine ⟨fun y n => dist y (u n), { eq_induced := ?_, injective := ?_ }⟩
  · refine le_antisymm hcont.le_induced ?_
    rw [TopologicalSpace.le_def]
    intro U hU
    rw [isOpen_induced_iff]
    -- The open set of sequences that record a point of `U` in one coordinate, with a margin.
    let S : Set (ℕ → ℝ) :=
      ⋃ (x : Y) (_ : x ∈ U) (n : ℕ) (ε : ℝ)
        (_ : 0 < ε ∧ Metric.ball x ε ⊆ U ∧ dist x (u n) < ε / 4),
        {z : ℕ → ℝ | |z n - dist x (u n)| < ε / 2}
    have hS : IsOpen S := by
      refine isOpen_iUnion fun x => isOpen_iUnion fun _ => isOpen_iUnion fun n =>
        isOpen_iUnion fun ε => isOpen_iUnion fun _ => ?_
      exact isOpen_lt (by fun_prop) continuous_const
    refine ⟨S, hS, ?_⟩
    ext y
    simp only [S, Set.mem_preimage, Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]
    constructor
    · rintro ⟨x, hxU, n, ε, ⟨hε, hball, hxn⟩, hy⟩
      apply hball
      rw [Metric.mem_ball]
      have hab := abs_lt.1 hy
      have htri := dist_triangle y (u n) x
      rw [dist_comm (u n) x] at htri
      linarith [hab.1, hab.2, htri, hxn]
    · intro hyU
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU y hyU
      obtain ⟨n, hn⟩ := hu.exists_dist_lt y (div_pos hε (by norm_num : (0 : ℝ) < 4))
      exact ⟨y, hyU, n, ε, ⟨hε, hball, hn⟩, by rw [sub_self, abs_zero]; exact half_pos hε⟩
  · intro y z hyz
    by_contra hne
    have hpos : 0 < dist y z := dist_pos.2 hne
    obtain ⟨n, hn⟩ := hu.exists_dist_lt y (div_pos hpos (by norm_num : (0 : ℝ) < 3))
    have h1 : dist y (u n) = dist z (u n) := congrFun hyz n
    have htri := dist_triangle y (u n) z
    rw [dist_comm (u n) z] at htri
    linarith

/-- Auxiliary: every separable metrizable space embeds in `ℕ → ℝ` with the product topology. -/
private lemma i4325_exists_isEmbedding_RN0 {X : Type u} [TopologicalSpace X]
    (hsep : Separable X) (hmet : IsMetrizable X) :
    ∃ e : X → (ℕ → ℝ), Topology.IsEmbedding e := by
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hmet
  have hS : TopologicalSpace.SeparableSpace X := separable_iff.1 hsep
  rcases isEmpty_or_nonempty X with hE | hNE
  · let f : X → (ℕ → ℝ) := fun x => isEmptyElim x
    exact ⟨f, Topology.IsEmbedding.of_subsingleton f⟩
  · let _ := TopologicalSpace.metrizableSpaceMetric X
    have : @TopologicalSpace.SeparableSpace X
        (TopologicalSpace.metrizableSpaceMetric X).toUniformSpace.toTopologicalSpace := hS
    have : Nonempty X := hNE
    exact i4325_isEmbedding_dist

/-- Engelking 4.3.25. For a separable metrizable space, complete metrizability implies that the
space embeds in the countable product `ℝ^ℕ₀` (here `ℕ → ℝ` with the product topology) as a closed
subspace. -/
theorem exists_isClosedEmbedding_real_pi_of_isCompletelyMetrizableSpace (X : Type u) [TopologicalSpace X]
    (hsep : Engelking.Separable X) (hmet : IsMetrizable X)
    (hcm : TopologicalSpace.IsCompletelyMetrizableSpace X) :
    ∃ e : X → (ℕ → ℝ), Topology.IsClosedEmbedding e := by
  -- Every separable metrizable space embeds in `ℝ^ℕ₀`; let `T` be the homeomorphism onto the image.
  obtain ⟨e, he⟩ := i4325_exists_isEmbedding_RN0 hsep hmet
  let T : X ≃ₜ Set.range e := he.toHomeomorph
  -- The image is completely metrizable, being homeomorphic to the completely metrizable `X`.
  have hA : TopologicalSpace.IsCompletelyMetrizableSpace (Set.range e) :=
    T.symm.isClosedEmbedding.IsCompletelyMetrizableSpace
  -- `ℝ^ℕ₀` is metrizable, so by 4.3.24 the image is a `G_δ` in it.
  have hYm : IsMetrizable (ℕ → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hAG : IsGδ (Set.range e) :=
    isGδ_of_isCompletelyMetrizableSpace_subset (ℕ → ℝ) hYm (Set.range e) hA
  -- By 4.3.22 the image is homeomorphic to a closed subspace `C` of `ℝ^ℕ₀ × ℝ^ℕ₀`.
  obtain ⟨C, hC, ⟨ψ⟩⟩ := nonempty_homeomorph_closed_subspace_prod_RN0_of_isGδ hYm hAG
  -- `ℝ^ℕ₀ × ℝ^ℕ₀` is homeomorphic to `ℝ^ℕ₀`: split `ℕ ⊕ ℕ` into `ℕ` and reindex.
  let H : ((ℕ → ℝ) × (ℕ → ℝ)) ≃ₜ (ℕ → ℝ) :=
    Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ : ℕ => ℝ) Equiv.natSumNatEquivNat)
  have h1 : Topology.IsClosedEmbedding
      (fun x : X => ((ψ (T x) : C) : (ℕ → ℝ) × (ℕ → ℝ))) :=
    hC.isClosedEmbedding_subtypeVal.comp (ψ.isClosedEmbedding.comp T.isClosedEmbedding)
  exact ⟨fun x => H ((ψ (T x) : C) : (ℕ → ℝ) × (ℕ → ℝ)), H.isClosedEmbedding.comp h1⟩

/-- Engelking 4.3.25. For a separable metrizable space, an embedding into the countable product
`ℝ^ℕ₀` (`ℕ → ℝ` with the product topology) whose image is closed forces the space to be
completely metrizable. -/
theorem isCompletelyMetrizableSpace_of_exists_isClosedEmbedding_real_pi (X : Type u) [TopologicalSpace X]
    (hsep : Engelking.Separable X) (hmet : IsMetrizable X)
    (he : ∃ e : X → (ℕ → ℝ), Topology.IsClosedEmbedding e) :
    TopologicalSpace.IsCompletelyMetrizableSpace X := by
  -- `ℝ^ℕ₀` is completely metrizable, so a closed subspace of it is completely metrizable (4.3.11),
  -- and transporting along the closed embedding gives the claim. Separability and metrizability
  -- are not needed for this direction.
  have _hsep' := hsep
  have _hmet' := hmet
  obtain ⟨e, he⟩ := he
  exact he.IsCompletelyMetrizableSpace

end Engelking
