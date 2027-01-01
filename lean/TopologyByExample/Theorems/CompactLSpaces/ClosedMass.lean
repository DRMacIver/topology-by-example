/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.MeasureTheory.Measure.Portmanteau
public import Mathlib.MeasureTheory.Measure.Prokhorov
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.UrysohnsLemma

/-!
# Closed-set mass constraints in compact perfectly normal spaces

The measure branch of the compact L-space argument takes a weak limit of finitely
supported probabilities satisfying closed-set mass constraints. Perfect normality
allows use of the closed-set Portmanteau inequality even when the space is not metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

namespace TopologyByExample.CompactLSpaces

open BoundedContinuousFunction Filter MeasureTheory Set Topology
open scoped ENNReal NNReal

/-- The indicator of a closed set in a perfectly normal space admits pointwise approximation
from above by bounded continuous functions. -/
theorem hasOuterApproxClosed_of_perfectlyNormalSpace {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] : HasOuterApproxClosed X := by
  refine ⟨fun F hF ↦ ?_⟩
  obtain ⟨U, hU, hFU⟩ := hF.isGδ.eq_iInter_nat
  let V (n : ℕ) := ⋂ k ∈ Finset.range (n + 1), U k
  have hVo (n : ℕ) : IsOpen (V n) := isOpen_biInter_finset fun k _ ↦ hU k
  have hFV (n : ℕ) : F ⊆ V n := by
    rw [hFU]
    exact fun _ hx ↦ mem_iInter₂.mpr fun k _ ↦ mem_iInter.mp hx k
  have hfun (n : ℕ) : ∃ f : C(X, ℝ), EqOn f 0 (V n)ᶜ ∧ EqOn f 1 F ∧
      ∀ x, f x ∈ Icc (0 : ℝ) 1 :=
    exists_continuous_zero_one_of_isClosed (hVo n).isClosed_compl hF
      (disjoint_left.mpr fun _ hV hx ↦ hV (hFV n hx))
  choose f hf₀ hf₁ hfb using hfun
  let g (n : ℕ) : X →ᵇ ℝ≥0 := BoundedContinuousFunction.mkOfBound
    ⟨fun x ↦ Real.toNNReal (f n x), continuous_real_toNNReal.comp (f n).continuous⟩ 1 (by
      intro x y
      rw [NNReal.dist_eq]
      apply abs_le.mpr
      have hx := hfb n x
      have hy := hfb n y
      dsimp
      rw [max_eq_left hx.1, max_eq_left hy.1]
      exact ⟨by linarith [hx.1, hy.2], by linarith [hx.2, hy.1]⟩)
  have hg (n : ℕ) (x : X) : g n x = Real.toNNReal (f n x) := rfl
  have hg₀ (n : ℕ) (x : X) (hx : x ∈ (V n)ᶜ) : g n x = 0 := by
    rw [hg, hf₀ n hx]
    simp
  have hg₁ (n : ℕ) (x : X) (hx : x ∈ F) : g n x = 1 := by
    rw [hg, hf₁ n hx]
    simp
  refine ⟨g, fun n x ↦ ?_, fun n x hx ↦ (hg₁ n x hx).ge, ?_⟩
  · rw [hg]
    exact Real.toNNReal_le_iff_le_coe.mpr (hfb n x).2
  · rw [tendsto_pi_nhds]
    intro x
    by_cases hx : x ∈ F
    · simp [hx, hg₁]
    · have hnot : ¬ ∀ k, x ∈ U k := fun h ↦ hx (hFU ▸ mem_iInter.mpr h)
      obtain ⟨k, hk⟩ := not_forall.mp hnot
      have he : (fun n ↦ 0) =ᶠ[atTop] fun n ↦ g n x := eventually_atTop.mpr
        ⟨k, fun n hn ↦ (hg₀ n x (fun h ↦ hk (mem_iInter₂.mp h k
          (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))))).symm⟩
      simpa [hx] using (tendsto_const_nhds.congr' he)

/-- Uniform lower bounds on the masses of closed sets pass from finite subfamilies
to the whole family of constraints. -/
theorem exists_probabilityMeasure_of_finite_closed_mass {X ι : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X] [MeasurableSpace X] [BorelSpace X]
    (F : ι → Set X) (hF : ∀ i, IsClosed (F i)) (c : ℝ≥0∞)
    (hfinite : ∀ s : Finset ι, ∃ μ : ProbabilityMeasure X, ∀ i ∈ s, c ≤ (μ : Measure X) (F i)) :
    ∃ μ : ProbabilityMeasure X, ∀ i, c ≤ (μ : Measure X) (F i) := by
  have := hasOuterApproxClosed_of_perfectlyNormalSpace (X := X)
  let C (i : ι) := {μ : ProbabilityMeasure X | c ≤ (μ : Measure X) (F i)}
  have hC (i : ι) : IsClosed (C i) := by
    rw [isClosed_iff_ultrafilter]
    intro μ u hu hmem
    have ht : Tendsto id (↑u : Filter (ProbabilityMeasure X)) (𝓝 μ) := by
      simpa only [Filter.Tendsto, Filter.map_id] using hu
    have hl := ProbabilityMeasure.limsup_measure_closed_le_of_tendsto ht (hF i)
    have hb : ∀ᶠ ν : ProbabilityMeasure X in (u : Filter (ProbabilityMeasure X)),
        c ≤ (ν : Measure X) (F i) := hmem
    exact (by simpa only [id_eq, limsup_const] using limsup_le_limsup hb :
      c ≤ limsup (fun ν : ProbabilityMeasure X ↦ (ν : Measure X) (F i)) u).trans hl
  obtain ⟨μ, hμ⟩ := CompactSpace.iInter_nonempty hC fun s ↦ by
    obtain ⟨μ, hμ⟩ := hfinite s
    exact ⟨μ, mem_iInter₂.mpr hμ⟩
  exact ⟨μ, mem_iInter.mp hμ⟩

end TopologyByExample.CompactLSpaces
