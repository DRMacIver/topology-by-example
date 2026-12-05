import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_1
import Engelking.Ch7.S7_3.I7_3_2
open Set Topology
namespace Engelking

universe u

/-- A metric on `X` that induces the topology restricts to a metric on a subspace `M` inducing its topology. -/
private theorem isMetricOn_restrict_aux {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (M : Set X) : IsMetricOn (restrictMetric ρ M) := by
  obtain ⟨hm, hτ⟩ := hρ
  refine ⟨isMetric_restrictMetric hm M, ?_⟩
  let m : MetricSpace X := hm.toMetricSpace
  have key : m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    (IsMetric.toMetricSpace_topology hm).trans hτ
  have hdist : restrictMetric ρ M = (dist : M → M → ℝ) := rfl
  rw [hdist, metricTopology_dist]
  show _ = TopologicalSpace.induced Subtype.val ‹TopologicalSpace X›
  rw [← key]
  rfl

/-- The order of a family does not increase when the family is traced on a subspace. -/
private theorem ordSet_trace_aux {X : Type u} [TopologicalSpace X] (M : Set X) (𝒜 : Set (Set X)) (n : ℕ)
    (h : ordSet 𝒜 ≤ ((n : ℤ) : WithTop ℤ)) :
    ordSet ((fun W : Set X => (Subtype.val ⁻¹' W : Set M)) '' 𝒜) ≤ ((n : ℤ) : WithTop ℤ) := by
  classical
  unfold ordSet at h ⊢
  rw [ord_le_iff] at h ⊢
  intro F hF
  have hc : ∀ s : ((fun W : Set X => (Subtype.val ⁻¹' W : Set M)) '' 𝒜),
      ∃ A : 𝒜, Subtype.val ⁻¹' (A : Set X) = (s : Set M) := by
    rintro ⟨s, A, hA, rfl⟩
    exact ⟨⟨A, hA⟩, rfl⟩
  choose g hg using hc
  have hginj : Function.Injective g := by
    intro s t hst
    apply Subtype.ext
    rw [← hg s, ← hg t, hst]
  have hcard : (n : ℤ) + 2 ≤ ((F.image g).card : ℤ) := by
    rw [Finset.card_image_of_injective _ hginj]
    exact hF
  have hempty := h (F.image g) hcard
  rw [Set.eq_empty_iff_forall_notMem]
  intro x hx
  simp only [mem_iInter] at hx
  have hmem : x.1 ∈ ⋂ s ∈ F.image g, ((s : 𝒜) : Set X) := by
    simp only [mem_iInter, Finset.mem_image]
    rintro _ ⟨s, hs, rfl⟩
    have hxs := hx s hs
    rw [← hg s] at hxs
    exact hxs
  rw [hempty] at hmem
  exact hmem

private theorem dim_ge_neg_one_aux (X : Type u) [TopologicalSpace X] : ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
  unfold dim levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    omega
  · exact le_top

/-- Dimension monotonicity along subspaces, for natural bounds. -/
private theorem dim_subspace_le_of_nat_aux {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (M : Set X) (hM : IsMetrizable M) (n : ℕ) (h : dim X ≤ ((n : ℤ) : WithTop ℤ)) :
    dim M ≤ ((n : ℤ) : WithTop ℤ) := by
  have tX := metrizable_dim_le_tfae hX n
  have tM := metrizable_dim_le_tfae hM n
  obtain ⟨ρ, hρ, 𝒲, h𝒲⟩ := (tX.out 1 3).1 h
  apply (tM.out 3 1).1
  refine ⟨restrictMetric ρ M, isMetricOn_restrict_aux hρ M,
    fun i => (fun W : Set X => (Subtype.val ⁻¹' W : Set M)) '' 𝒲 i, fun i => ?_⟩
  obtain ⟨⟨hcov, hop⟩, hord, hdiam, href⟩ := h𝒲 i
  refine ⟨⟨?_, ?_⟩, ordSet_trace_aux M (𝒲 i) n hord, ?_, ?_⟩
  · unfold IsCoverSet at hcov ⊢
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : x.1 ∈ ⋃₀ 𝒲 i := hcov ▸ mem_univ _
    obtain ⟨W, hW, hxW⟩ := hx
    exact ⟨_, ⟨W, hW, rfl⟩, hxW⟩
  · rintro _ ⟨W, hW, rfl⟩
    exact (hop W hW).preimage continuous_subtype_val
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨c, hc, hcV⟩ := hdiam V hV
    exact ⟨c, hc, fun x hx y hy => hcV _ hx _ hy⟩
  · unfold IsRefinement
    rintro ⟨_, W, hW, rfl⟩
    obtain ⟨V, hV⟩ := href ⟨W, hW⟩
    exact ⟨⟨_, V, V.2, rfl⟩, Set.preimage_mono hV⟩

/-- Engelking 7.3.4. For every subspace `M` of a metrizable space `X`, the Brouwer-Čech dimension of `M`
is at most that of `X`. -/
theorem Ind_subspace_le_Ind_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (M : Set X) :
    Ind ↥M ≤ Ind X := by
  have hM : IsMetrizable M := isMetrizable_subset hX M
  rw [Ind_eq_dim_of_isMetrizable hM, Ind_eq_dim_of_isMetrizable hX]
  rcases eq_or_ne (dim X) ⊤ with htop | htop
  · rw [htop]; exact le_top
  obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 htop
  have hk1 : -1 ≤ k := by
    have := dim_ge_neg_one_aux X
    rw [← hk] at this
    exact_mod_cast this
  rcases lt_or_ge k 0 with hneg | hnn
  · have hk' : k = -1 := by omega
    subst hk'
    rw [← hk]
    have hE : IsEmpty X := (dimLE_neg_one_iff X).1 ((dim_eq_neg_one_iff X).1 hk.symm)
    have : IsEmpty M := ⟨fun x => hE.false x.1⟩
    exact le_of_eq ((dim_eq_neg_one_iff M).2 ((dimLE_neg_one_iff M).2 inferInstance))
  · lift k to ℕ using hnn
    rw [← hk]
    exact dim_subspace_le_of_nat_aux hX M hM k hk.symm.le

end Engelking
