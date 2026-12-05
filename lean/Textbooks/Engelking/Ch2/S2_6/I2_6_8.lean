import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 2.6.8. The set `A` of the example: continuous real functions on `ℕ` (discrete) that take
only the values `0` and `1` and vanish at only finitely many points. -/
def zeroOneFiniteZeroSet : Set C(ℕ, ℝ) :=
  {f | (∀ n, f n = 0 ∨ f n = 1) ∧ {n | f n = 0}.Finite}

/-- Auxiliary: the function that is `0` on the finite set `I` and `1` elsewhere. -/
private def indicatorCM (I : Finset ℕ) : C(ℕ, ℝ) :=
  ⟨fun n => if n ∈ I then 0 else 1, continuous_of_discreteTopology⟩

private lemma indicatorCM_apply (I : Finset ℕ) (n : ℕ) :
    indicatorCM I n = if n ∈ I then 0 else 1 := rfl

private lemma indicatorCM_mem (I : Finset ℕ) : indicatorCM I ∈ zeroOneFiniteZeroSet := by
  refine ⟨fun n => ?_, ?_⟩
  · rw [indicatorCM_apply]
    split_ifs
    · exact Or.inl rfl
    · exact Or.inr rfl
  · have h : {n | indicatorCM I n = 0} = ↑I := by
      ext n
      simp only [Set.mem_ofPred_eq, Finset.mem_coe, indicatorCM_apply]
      split_ifs with hn
      · simp [hn]
      · simp [hn]
    rw [h]
    exact I.finite_toSet

/-- Engelking 2.6.8. The zero function on `ℕ` lies in the closure of `zeroOneFiniteZeroSet` with respect
to the topology of pointwise convergence. -/
theorem zero_mem_closure_zeroOneFiniteZeroSet_pointwise :
    (0 : C(ℕ, ℝ)) ∈ @closure C(ℕ, ℝ) (pointwiseTopology ℕ ℝ) zeroOneFiniteZeroSet := by
  change (0 : C(ℕ, ℝ)) ∈ @closure _ (TopologicalSpace.induced (fun f : C(ℕ, ℝ) => (f : ℕ → ℝ))
    Pi.topologicalSpace) zeroOneFiniteZeroSet
  rw [@mem_closure_iff_nhds _ (TopologicalSpace.induced (fun f : C(ℕ, ℝ) => (f : ℕ → ℝ))
    Pi.topologicalSpace)]
  intro t ht
  rw [nhds_induced, Filter.mem_comap] at ht
  obtain ⟨s, hs, hst⟩ := ht
  rw [nhds_pi, Filter.mem_pi'] at hs
  obtain ⟨I, t', ht', hsub⟩ := hs
  refine ⟨indicatorCM I, hst ?_, indicatorCM_mem I⟩
  show ((indicatorCM I : C(ℕ, ℝ)) : ℕ → ℝ) ∈ s
  apply hsub
  intro i hi
  have hi' : i ∈ I := Finset.mem_coe.1 hi
  show indicatorCM I i ∈ t' i
  simp only [indicatorCM_apply, hi', ite_true]
  exact mem_of_mem_nhds (ht' i)

/-- Engelking 2.6.8. The zero function on `ℕ` does not lie in the closure of
`zeroOneFiniteZeroSet` with respect to the topology of uniform convergence. -/
theorem zero_notMem_closure_zeroOneFiniteZeroSet_uniform :
    (0 : C(ℕ, ℝ)) ∉ @closure C(ℕ, ℝ) (uniformTopology ℕ) zeroOneFiniteZeroSet := by
  intro h
  rw [closure_uniformTopology] at h
  obtain ⟨fi, hfi, hlim⟩ := h
  obtain ⟨k, hk⟩ := hlim (1 / 2) (by norm_num)
  obtain ⟨hA1, hA2⟩ : (∀ n, fi k n = 0 ∨ fi k n = 1) ∧ {n | fi k n = 0}.Finite := hfi k
  obtain ⟨M, hM⟩ := hA2.bddAbove
  have hn : M + 1 ∉ {n | fi k n = 0} := fun h' => by
    have := mem_upperBounds.1 hM _ h'
    omega
  have h1 : fi k (M + 1) = 1 := (hA1 (M + 1)).resolve_left hn
  have h2 := hk (M + 1) k le_rfl
  simp [h1] at h2
  norm_num at h2

/-- Engelking 2.6.8. On `ℝ^ℕ` the topology of uniform convergence is different from the topology of
pointwise convergence. -/
theorem uniformTopology_ne_pointwiseTopology_nat :
    uniformTopology ℕ ≠ pointwiseTopology ℕ ℝ := by
  intro h
  apply zero_notMem_closure_zeroOneFiniteZeroSet_uniform
  rw [h]
  exact zero_mem_closure_zeroOneFiniteZeroSet_pointwise

end Engelking
