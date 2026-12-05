import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.6.D.uniform-not-proper. The topology of uniform convergence on `C(X, ℝ)` is not
proper in general: it is not the case that it is proper for every space `X` in `Type`. The book's
witness for failure is `X = ℝ`, with a continuous `f : ℝ × ℝ → ℝ` whose curried map is not
continuous into `ℝ^ℝ` with the topology of uniform convergence. -/
theorem not_forall_isProperTopology_uniformTopology :
    ¬ ∀ (X : Type) [TopologicalSpace X], IsProperTopology (uniformTopology X) := by
  intro h
  have hP : IsProperTopology (uniformTopology ℝ) := h ℝ
  -- The witness is multiplication `f(z, x) = z * x`.
  let f : C(ℝ × ℝ, ℝ) := ⟨fun p => p.1 * p.2, by fun_prop⟩
  have hG := hP ℝ f
  have e : ∀ z x : ℝ, (ContinuousMap.curry f z) x = z * x := fun z x => rfl
  -- The points `1/(n+1)` accumulate at `0`.
  have h0 : (0 : ℝ) ∈ closure (Set.range fun n : ℕ => 1 / ((n : ℝ) + 1)) :=
    mem_closure_of_tendsto tendsto_one_div_add_atTop_nhds_zero_nat
      (Filter.Eventually.of_forall fun n => ⟨n, rfl⟩)
  -- Continuity would put `Λ(f) 0 = 0` in the uniform closure of the images of the `1/(n+1)`.
  have hmem : ContinuousMap.curry f 0 ∈ @closure _ (uniformTopology ℝ)
      ((fun z => ContinuousMap.curry f z) '' Set.range fun n : ℕ => 1 / ((n : ℝ) + 1)) :=
    @map_mem_closure _ _ _ (uniformTopology ℝ) _ _ _ _ hG h0 (mapsTo_image _ _)
  rw [closure_uniformTopology] at hmem
  obtain ⟨fi, hfi, hlim⟩ := hmem
  obtain ⟨k, hk⟩ := hlim 1 one_pos
  obtain ⟨z, ⟨m, rfl⟩, hz⟩ := hfi k
  have hz' : ∀ x : ℝ, ContinuousMap.curry f (1 / ((m : ℝ) + 1)) x = fi k x :=
    fun x => congrArg (fun g : C(ℝ, ℝ) => g x) hz
  have key := hk ((m : ℝ) + 1) k le_rfl
  beta_reduce at key
  rw [← hz' ((m : ℝ) + 1)] at key
  simp only [e] at key
  have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hone : 1 / ((m : ℝ) + 1) * ((m : ℝ) + 1) = 1 := one_div_mul_cancel hpos.ne'
  rw [zero_mul, hone] at key
  norm_num at key

end Engelking
