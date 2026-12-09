/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CoSober.SmythPower
public import TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample

/-!
# A product of co-sober spaces need not be co-sober

Xu and Zhao ask about arbitrary products in Question 9.7 of *Some open problems on
well-filtered spaces and sober spaces*. Xu and Ji, *Products of co-sober spaces need not
be co-sober* (arXiv:2610.14434), give even a two-factor counterexample.

For arbitrary products there is a direct use of the library's co-sober block space.
For each open subset of van Douwen's space use the coordinate mapping a point to its copy
in the corresponding block. Together these coordinates recover the original topology.
The compact irreducible set in van Douwen's space therefore has a homeomorphic image
in a product of co-sober T₁ spaces. In a T₁ space every subset is saturated, so any
decomposition into compact saturated subsets would pull back to one in the seed space.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3497

open CoSober CoSober.Smyth CoSober.Smyth.Carrier SpmAndArxivSurveys

variable {M : Type} [TopologicalSpace M] [T1Space M]

/-- The copy of a point in every open-set block at once. -/
private def diagonal (x : M) (U : Idx M) : Carrier M := pt U x

private theorem inducing_diagonal : IsInducing (diagonal (M := M)) := by
  refine ⟨le_antisymm (continuous_iff_le_induced.mp (continuous_pi fun U ↦ ?_)) ?_⟩
  · apply continuous_def.mpr
    intro W hW
    exact isOpen_of_dOpen U.property ((isOpen_iff.mp hW).1 U)
  · intro V hV
    let U : Idx M := ⟨V, hV⟩
    refine isOpen_induced_iff.mpr ⟨(fun g : Idx M → Carrier M ↦ g U) ⁻¹' wV U,
      (isOpen_wV U).preimage (continuous_apply U), ?_⟩
    change trace (wV U) U = V
    simp [trace_wV, U]

private theorem not_coSober_power [CompactSpace M] [Nontrivial M]
    (hM : IsKIrr (univ : Set M)) : ¬ IsCoSoberSpace (Idx M → Carrier M) := by
  let f := diagonal (M := M)
  have hi : IsInducing f := inducing_diagonal
  have inj : Function.Injective f := by
    intro x y h
    have hh := congrFun h (⟨univ, isOpen_univ⟩ : Idx M)
    exact (Carrier.pt.inj hh).2
  let K := range f
  have hpiece (B : Set (Idx M → Carrier M)) (hc : IsCompact B) (hs : B ⊆ K) :
      IsCompact (f ⁻¹' B) := by
    rw [hi.isCompact_iff, image_preimage_eq_inter_range, inter_eq_left.mpr hs]
    exact hc
  have hk : IsKIrr K := by
    intro A B _ hAc _ _ hBc _ heq
    have hA : A ⊆ K := heq ▸ subset_union_left
    have hB : B ⊆ K := heq ▸ subset_union_right
    have hh : (univ : Set M) = f ⁻¹' A ∪ f ⁻¹' B := by
      rw [← preimage_union, ← heq]
      exact (preimage_range (f := f)).symm
    rcases hM.eq_or_eq (hpiece A hAc hA) (isSaturatedSet_of_t1Space _)
      (hpiece B hBc hB) (isSaturatedSet_of_t1Space _) hh with ha | hb
    · refine Or.inl (subset_antisymm ?_ hA)
      rintro _ ⟨x, rfl⟩
      exact (Set.ext_iff.mp ha x).mp trivial
    · refine Or.inr (subset_antisymm ?_ hB)
      rintro _ ⟨x, rfl⟩
      exact (Set.ext_iff.mp hb x).mp trivial
  intro h
  obtain ⟨p, hp, -⟩ := h.2 K (range_nonempty f) (isCompact_range hi.continuous)
    (isSaturatedSet_of_t1Space _) hk
  obtain ⟨x,y,hxy⟩ := exists_pair_ne M
  have hm (z : M) : p = f z := by
    apply specLe_iff_eq.mp
    change f z ∈ {y | SpecLe p y}
    rw [← hp]
    exact mem_range_self z
  exact hxy (inj ((hm x).symm.trans (hm y)))

/-- The power indexed by the opens of van Douwen's space refutes closure under products. -/
theorem disproved : ¬ XuZhaoProductOfCoSoberIsCoSober := by
  intro h
  exact not_coSober_power (VanDouwen.isKIrr_univ TopologyByExample.MADSlicing.labelledFamily)
    (h (Idx KernelExample.Z) (fun _ ↦ Carrier KernelExample.Z) fun _ ↦ isCoSoberSpace_carrier)

end TopologyByExample.OpenProblems.Solutions.TbeOp3497
