/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionSequences
public import TopologyByExample.Theorems.RayResolutionCharts

/-!
# Separation of rays

With no strict comparabilities the rays form an ordinary disjoint sum.
A single strict comparison gives a sequence whose limits include an
entire ray.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P]

/-- A sequence on the higher ray converges to every point of the lower ray. -/
theorem exists_sequence_of_lt {p q : P} (h : p < q) :
    ∃ s : ℕ → Space P, ∀ r : Ioi (0 : ℝ), Tendsto s atTop (𝓝 (ray p r)) := by
  refine ⟨fun n ↦ ⟨q, 1 / (n + 1 : ℝ), by positivity⟩, fun r ↦ ?_⟩
  exact tendsto_of_higher (Eventually.of_forall fun _ ↦ h) tendsto_one_div_add_atTop_nhds_zero_nat

/-- When all labels are incomparable, the space is a disjoint sum of rays. -/
def homeomorphProd [TopologicalSpace P] [DiscreteTopology P] (h : ∀ p q : P, ¬ p < q) :
    Space P ≃ₜ P × Ioi (0 : ℝ) where
  toFun x := (x.label, ⟨x.height, x.pos⟩)
  invFun z := ray z.1 z.2
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    have hl : Continuous (label : Space P → P) := by
      rw [continuous_def]
      intro U _
      refine isOpen_iff.mpr (fun x hx ↦ ⟨univ, 1, isOpen_univ, trivial, zero_lt_one, ?_⟩)
      rintro y (⟨hy, -⟩ | ⟨hy, -⟩)
      · exact show y.label ∈ U from hy.symm ▸ hx
      exact (h _ _ hy).elim
    have ht : Continuous (height : Space P → ℝ) := by
      rw [continuous_def]
      intro V hv
      refine isOpen_iff.mpr (fun x hx ↦ ⟨V, 1, hv, hx, zero_lt_one, ?_⟩)
      rintro y (⟨-, hy⟩ | ⟨hy, -⟩)
      · exact hy
      exact (h _ _ hy).elim
    exact hl.prodMk (ht.subtype_mk _)
  continuous_invFun := by
    rw [continuous_iff_continuousAt]
    intro z
    refine ((isEmbedding_ray z.1).continuous.comp continuous_snd).continuousAt.congr ?_
    filter_upwards [continuous_fst.continuousAt.preimage_mem_nhds
      ((isOpen_discrete {z.1}).mem_nhds (mem_singleton z.1))] with w hw
    exact congrArg (fun p ↦ ray p w.2) (show w.1 = z.1 from hw).symm

/-- A ray space is Hausdorff exactly when its labels form an antichain. -/
theorem t2_iff : T2Space (Space P) ↔ ∀ p q : P, ¬ p < q := by
  constructor
  · intro _ p q h
    obtain ⟨s, hs⟩ := exists_sequence_of_lt h
    have he := (isEmbedding_ray p).injective
      (tendsto_nhds_unique (hs ⟨1, zero_lt_one⟩) (hs ⟨2, zero_lt_two⟩))
    exact (by norm_num : (1 : ℝ) ≠ 2) (congrArg Subtype.val he)
  intro h
  let : TopologicalSpace P := ⊥
  have : DiscreteTopology P := ⟨rfl⟩
  exact (homeomorphProd h).symm.t2Space

end TopologyByExample.RayResolution
