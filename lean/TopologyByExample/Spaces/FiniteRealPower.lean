/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SigmaProduct.LargeIndex
public import TopologyByExample.Spaces.SparseTwin017
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Algebra.Notation.Support
import all TopologyByExample.Theorems.Consolidated.GeneralLayer001

/-!
# Finitely supported real families

The subspace of the real power consisting of families with finite support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

/-- The finite-support subspace of a power of the real line. -/
def FiniteRealPower (ι : Type) : Set (ι → ℝ) := {x | (Function.support x).Finite}

namespace FiniteRealPower

open Set Topology TopologicalSpace Filter

variable {ι : Type}

private def intoSigma (x : FiniteRealPower ι) : sigmaProduct ι (Multiplicative ℝ) :=
  ⟨fun i ↦ Multiplicative.ofAdd (x.val i), (show (Function.support x.val).Finite from
    x.property).countable⟩

/-- As a subspace of the countable-support product, the finite-support product
inherits the Fréchet–Urysohn property. -/
instance : FrechetUrysohnSpace (FiniteRealPower ι) := by
  have hi : IsInducing (intoSigma (ι := ι)) :=
    IsInducing.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsInducing.subtypeVal
  exact hi.frechetUrysohnSpace

/-- The net of finite truncations converges to the original family. -/
theorem dense : Dense (FiniteRealPower ι) := by
  classical
  intro x
  let u : Finset ι → ι → ℝ := fun F i ↦ if i ∈ F then x i else 0
  have hu : Tendsto u atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset ι)] with F hF
    simp [u, show i ∈ F from hF (Finset.mem_singleton_self i)]
  refine mem_closure_of_tendsto hu (Eventually.of_forall fun F ↦ ?_)
  refine F.finite_toSet.subset fun i hi ↦ ?_
  by_contra hn
  exact hi (by simp [u, show i ∉ F from hn])

private theorem dense_val : DenseRange (Subtype.val : FiniteRealPower ι → (ι → ℝ)) := by
  rw [DenseRange, Subtype.range_val]
  exact dense

/-- The countable chain condition follows by density in the full real power. -/
theorem ccc : ∀ S : Set (Set (FiniteRealPower ι)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  exact OpenProblems.Solutions.MichaelSelection.dense_inducing_ccc IsInducing.subtypeVal dense_val
    (OpenProblems.Solutions.MichaelSelection.real_power_ccc ι)

/-- A countable family of finitely supported points misses a coordinate. -/
theorem not_separable [Uncountable ι] : ¬ SeparableSpace (FiniteRealPower ι) := by
  intro h
  obtain ⟨D, hD, hd⟩ := exists_countable_dense (FiniteRealPower ι)
  have hc : (⋃ d ∈ D, Function.support d.val).Countable :=
    hD.biUnion fun d _ ↦ (show (Function.support d.val).Finite from d.property).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ d ∈ D, Function.support d.val := by
    by_contra! hf
    exact not_countable (α := ι) (countable_univ_iff.mp (hc.mono fun i _ ↦ hf i))
  have hz : ∀ d ∈ D, d.val i = 0 := by
    intro d hD'
    by_contra hn
    exact hi (mem_biUnion hD' hn)
  have hd' : Dense (Subtype.val '' D : Set (ι → ℝ)) :=
    dense_val.dense_image continuous_subtypeVal hd
  have hcl : closure (Subtype.val '' D) ⊆ {x : ι → ℝ | x i = 0} :=
    closure_minimal (by rintro _ ⟨d, h, rfl⟩; exact hz d h)
      (isClosed_eq (continuous_apply i) continuous_const)
  exact one_ne_zero (show (1 : ℝ) = 0 from hcl (hd' (fun _ ↦ 1)))

end FiniteRealPower

end TopologyByExample
