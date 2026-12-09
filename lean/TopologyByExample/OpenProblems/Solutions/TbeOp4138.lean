/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3865

/-!
# A pointwise function space into a strong `d`-space that is not a strong `d`-space

Problem TBE-OP-4138 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 8.11) asks whether, for a `T₀` space `X` and a strong `d`-space `Y`, the space `C(X, Y)`
of continuous maps with the topology of pointwise convergence is a strong `d`-space.

It is not. Jin, Miao and Li (arXiv:2109.11299, preprint, Example 3.2) give a strong `d`-space `L`
whose square `L × L` is not a strong `d`-space; that example is formalized in
`TbeOp3865`. Take `X` to be the two-point discrete space. Every map out of a discrete space is
continuous, and the topology of pointwise convergence is the product topology, so `C(X, L)` is
homeomorphic to `L × L`. Being a strong `d`-space is invariant under homeomorphisms, which is
proved here, so `C(X, L)` is not a strong `d`-space.

Xu and Zhao pose the question for every `T₀` space `X`, so the two-point discrete space is an
admissible instance. The reduction from the function space to the square is a short argument
from Jin, Miao and Li's example; no published reference stating this answer was found. Jin, Miao
and Li answer the product and reflectivity questions for strong `d`-spaces (Xu and Zhao's
Questions 8.10 and 8.12) but do not discuss the function-space question. The arXiv versions of
both papers were read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4138

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- The specialization preorder is preserved and reflected by a homeomorphism. -/
theorem specLe_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y)
    {x y : X} : SpecLe (e x) (e y) ↔ SpecLe x y := by
  simp only [SpecLe, ← specializes_iff_mem_closure]
  exact e.isInducing.specializes_iff

/-- Being a strong `d`-space is invariant under homeomorphisms. -/
theorem IsStrongDSpace.of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsStrongDSpace X) : IsStrongDSpace Y := by
  obtain ⟨hT0, h⟩ := hX
  refine ⟨e.symm.isEmbedding.t0Space, fun D y U hD hdir hU hsub ↦ ?_⟩
  have h1 : ∀ (a : Y) (z : X), SpecLe (e.symm a) z ↔ SpecLe a (e z) := fun a z ↦ by
    rw [← specLe_homeomorph e, e.apply_symm_apply]
  have h2 : ∀ (z : X) (a : Y), SpecLe z (e.symm a) ↔ SpecLe (e z) a := fun z a ↦ by
    rw [← specLe_homeomorph e, e.apply_symm_apply]
  obtain ⟨d, hd, hdU⟩ := h (e ⁻¹' D) (e.symm y) (e ⁻¹' U)
    (by obtain ⟨d, hd⟩ := hD; exact ⟨e.symm d, by simpa using hd⟩)
    (by
      intro a ha b hb
      obtain ⟨c, hc, hac, hbc⟩ := hdir _ ha _ hb
      refine ⟨e.symm c, by simpa using hc, ?_, ?_⟩
      · rwa [h2]
      · rwa [h2])
    (hU.preimage e.continuous)
    (by
      rintro z ⟨hzD, hzy⟩
      refine hsub ⟨fun d hd ↦ ?_, (h1 y z).1 hzy⟩
      exact (h1 d z).1 (hzD (e.symm d) (by simpa using hd)))
  refine ⟨e d, hd, ?_⟩
  rintro z ⟨hdz, hyz⟩
  have : e.symm z ∈ e ⁻¹' U :=
    hdU ⟨(h2 d z).2 (by simpa using hdz), (h1 y (e.symm z)).2 (by simpa using hyz)⟩
  simpa using this

/-- The topology of pointwise convergence on `C(X, Y)`. -/
abbrev pointwise (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace C(X, Y) :=
  TopologicalSpace.induced (fun f : C(X, Y) ↦ (f : X → Y)) inferInstance

/-- Out of a discrete space, `C(X, Y)` with the pointwise topology is homeomorphic to the
product `X → Y`. -/
noncomputable def homeomorphFn (X Y : Type) [TopologicalSpace X] [DiscreteTopology X]
    [TopologicalSpace Y] : @Homeomorph C(X, Y) (X → Y) (pointwise X Y) _ :=
  letI := pointwise X Y
  (ContinuousMap.equivFnOfDiscrete (α := X) (β := Y)).toHomeomorphOfIsInducing ⟨rfl⟩

/-- **TBE-OP-4138** fails: for the strong `d`-space `L` of Jin–Miao–Li's Example 3.2, the space
`C(Bool, L)` with the topology of pointwise convergence is not a strong `d`-space. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoPointwiseFunctionSpaceStrongDSpace := by
  intro h
  have hC := h Bool TbeOp3865.L StrongD.Pt.isStrongDSpace
  exact TbeOp3865.not_isStrongDSpace_sq
    (@IsStrongDSpace.of_homeomorph _ _ (pointwise Bool TbeOp3865.L) _ (homeomorphFn _ _) hC)

end TopologyByExample.OpenProblems.Solutions.TbeOp4138
