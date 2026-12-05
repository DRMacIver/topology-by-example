import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_3.I4_3_22
import Engelking.Ch4.S4_3.I4_3_23
import Engelking.Ch4.S4_3.I4_3_24
import Engelking.Ch4.S4_3.I4_3_25
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a metric space that is separable embeds into `ℕ → ℝ` with the product topology.
The coordinates are the functions `x ↦ max 0 (q - dist x (u j))` for a dense sequence `u` and
rational `q`; these separate points from open sets, which gives an embedding. -/
private lemma exists_isEmbedding_nat_real_of_metric (Y : Type*) [MetricSpace Y] [TopologicalSpace.SeparableSpace Y] :
    ∃ e : Y → (ℕ → ℝ), IsEmbedding e := by
  rcases isEmpty_or_nonempty Y with hY | hY
  · exact ⟨fun y => isEmptyElim y, IsEmbedding.of_subsingleton _⟩
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq Y
  obtain ⟨σ, hσ⟩ := exists_surjective_nat (ℕ × ℚ)
  let F : Y → ℕ → ℝ := fun y k => max 0 (((σ k).2 : ℝ) - dist y (u (σ k).1))
  have hFc : ∀ k, Continuous fun y => F y k := fun k => by
    unfold F
    fun_prop
  -- Separation: for each open `V` and `x ∈ V` some coordinate is positive at `x` and positive
  -- only on `V`.
  have key : ∀ (x : Y) (V : Set Y), IsOpen V → x ∈ V →
      ∃ k, 0 < F x k ∧ ∀ y, 0 < F y k → y ∈ V := by
    intro x V hV hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV x hx
    have hdense : Dense (Set.range u) := hu
    have hex := hdense.exists_dist_lt x (show 0 < ε / 3 by positivity)
    obtain ⟨y0, hy0, hj⟩ := hex
    obtain ⟨j, rfl⟩ := hy0
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show dist x (u j) < ε / 2 by linarith)
    obtain ⟨k, hk⟩ := hσ (j, q)
    refine ⟨k, ?_, ?_⟩
    · show 0 < max 0 (((σ k).2 : ℝ) - dist x (u (σ k).1))
      rw [hk]
      exact lt_max_of_lt_right (by linarith)
    · intro y hy
      have hy' : 0 < ((q : ℝ)) - dist y (u j) := by
        have h1 : 0 < max 0 (((σ k).2 : ℝ) - dist y (u (σ k).1)) := hy
        rw [hk] at h1
        exact (lt_max_iff.1 h1).resolve_left (lt_irrefl 0)
      apply hball
      rw [Metric.mem_ball]
      have := dist_triangle y (u j) x
      rw [dist_comm (u j) x] at this
      linarith
  have hF : Continuous F := continuous_pi hFc
  have hinj : Function.Injective F := by
    intro x y hxy
    by_contra hne
    have hd : 0 < dist x y := dist_pos.2 hne
    obtain ⟨k, hk1, hk2⟩ := key x (Metric.ball x (dist x y / 2)) Metric.isOpen_ball
      (Metric.mem_ball_self (by linarith))
    have hk1' : 0 < F y k := by rw [← congrFun hxy k]; exact hk1
    have hy := hk2 y hk1'
    rw [Metric.mem_ball, dist_comm] at hy
    linarith
  have hind : IsInducing F := by
    refine ⟨le_antisymm (continuous_iff_le_induced.1 hF) ?_⟩
    intro V hV
    have hkey : ∀ x ∈ V, ∃ k, 0 < F x k ∧ ∀ y, 0 < F y k → y ∈ V :=
      fun x hx => key x V hV hx
    choose! κ hκ1 hκ2 using hkey
    refine isOpen_induced_iff.2 ⟨⋃ x ∈ V, {z : ℕ → ℝ | 0 < z (κ x)}, ?_, ?_⟩
    · exact isOpen_biUnion fun x _ => isOpen_lt continuous_const (continuous_apply _)
    · ext y
      simp only [mem_preimage, mem_iUnion, Set.mem_ofPred_eq, exists_prop]
      constructor
      · rintro ⟨x, hx, hpos⟩
        exact hκ2 x hx y hpos
      · intro hy
        exact ⟨y, hy, hκ1 y hy⟩
  exact ⟨F, ⟨hind, hinj⟩⟩

/-- Engelking 4.3.D.separable-embeds-RN0. Every separable metrizable space admits a topological
embedding into the Cartesian product `ℝ^ℕ₀`, which is `ℕ → ℝ` with the product topology. This is the
fact the item takes as known before it applies 4.3.22–4.3.24. -/
theorem exists_isEmbedding_RN0_of_separable_metrizable (X : Type u) [TopologicalSpace X]
    (hsep : Separable X) (hmet : IsMetrizable X) :
    ∃ e : X → (ℕ → ℝ), IsEmbedding e := by
  obtain ⟨ρ, hρ, hτ⟩ := hmet
  subst hτ
  let _ : MetricSpace X := hρ.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology hρ] at hsep ⊢
  have : TopologicalSpace.SeparableSpace X := separable_iff.1 hsep
  exact exists_isEmbedding_nat_real_of_metric X

/-- Engelking 4.3.D.separable-embeds-RN0. For a separable metrizable space `X`, `X` is completely
metrizable if and only if it embeds in `ℝ^ℕ₀` with closed image. This is the consequence drawn from
4.3.22–4.3.24 together with the embedding fact above. -/
theorem isCompletelyMetrizableSpace_iff_closed_embedding_RN0 (X : Type u) [TopologicalSpace X]
    (hsep : Separable X) (hmet : IsMetrizable X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X ↔
      ∃ e : X → (ℕ → ℝ), IsEmbedding e ∧ IsClosed (Set.range e) := by
  constructor
  · intro hcm
    have := hcm
    obtain ⟨e, he⟩ := exists_isEmbedding_RN0_of_separable_metrizable X hsep hmet
    -- Work in the metrizable space `ULift (ℕ → ℝ)`, which lives in the universe of `X`.
    have : TopologicalSpace.MetrizableSpace (ULift.{u} (ℕ → ℝ)) := Homeomorph.ulift.isEmbedding.metrizableSpace
    have hMU : IsMetrizable (ULift.{u} (ℕ → ℝ)) := isMetrizable_iff_metrizableSpace.2 inferInstance
    -- The embedding into the ambient space, and its image `A`.
    let ι : X → ULift.{u} (ℕ → ℝ) := fun x => ULift.up (e x)
    have hι : IsEmbedding ι := Homeomorph.ulift.symm.isEmbedding.comp he
    let h : X ≃ₜ Set.range ι := hι.toHomeomorph
    have hAcm : TopologicalSpace.IsCompletelyMetrizableSpace (Set.range ι) :=
      h.symm.isClosedEmbedding.IsCompletelyMetrizableSpace
    -- 4.3.24: the image is a `G_δ` in the ambient space.
    have hGδ : IsGδ (Set.range ι) :=
      isGδ_of_isCompletelyMetrizableSpace_subset (ULift.{u} (ℕ → ℝ)) hMU (Set.range ι) hAcm
    -- 4.3.22: the `G_δ` set is homeomorphic to a closed subspace `C` of the product.
    obtain ⟨C, hCc, ⟨φ⟩⟩ :=
      nonempty_homeomorph_closed_subspace_prod_RN0_of_isGδ hMU hGδ
    -- The product `ULift (ℕ → ℝ) × (ℕ → ℝ)` is homeomorphic to `ℕ → ℝ`.
    let T : ULift.{u} (ℕ → ℝ) × (ℕ → ℝ) ≃ₜ (ℕ → ℝ) :=
      (Homeomorph.prodCongr Homeomorph.ulift (Homeomorph.refl _)).trans
        (Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
          (Homeomorph.piCongrLeft (Y := fun _ : ℕ => ℝ) Equiv.natSumNatEquivNat))
    let Θ : X ≃ₜ C := h.trans φ
    let F : X → (ℕ → ℝ) := fun x => T (Θ x : ULift.{u} (ℕ → ℝ) × (ℕ → ℝ))
    have hF : IsClosedEmbedding F :=
      T.isClosedEmbedding.comp (hCc.isClosedEmbedding_subtypeVal.comp Θ.isClosedEmbedding)
    exact ⟨F, hF.isEmbedding, hF.isClosed_range⟩
  · rintro ⟨e, he, hc⟩
    exact (show IsClosedEmbedding e from ⟨he, hc⟩).IsCompletelyMetrizableSpace

end Engelking
