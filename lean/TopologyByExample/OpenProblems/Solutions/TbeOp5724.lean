/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# A specialization obstruction to compact-open inversion

If a homeomorphism specializes pointwise to the identity, continuity of inversion would
make its inverse specialize to the identity as well. Translation on the upper real line
has a strict specialization in just one direction at every point.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp5724

/-- Pointwise specialization to the identity in a compact-open homeomorphism group
forces reverse pointwise specialization. -/
theorem reverse_specializes {X : Type} [TopologicalSpace X] (hG : CompactOpenHomeoGroup X)
    (f : X ≃ₜ X) (hf : ∀ x, f x ⤳ x) (x : X) : x ⤳ f x := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hind : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hspec : f ⤳ Homeomorph.refl X :=
    hind.specializes_iff.1 (ContinuousMap.specializes_coe.1 (specializes_pi.2 hf))
  have hs := hspec.map (CompactOpenHomeoGroup.continuous_symm (self := hG))
  have hpt := specializes_pi.1 (ContinuousMap.specializes_coe.2 (hind.specializes_iff.2 hs)) (f x)
  simpa using hpt

private abbrev R := WithUpper ℝ
private noncomputable def shiftFn (s : ℝ) (x : R) : R :=
  WithUpper.toUpper (WithUpper.ofUpper x + s)
private theorem continuous_shift (s : ℝ) : Continuous (shiftFn s) := by
  apply IsUpper.continuous_iff_Iic.2
  intro a
  have eq : shiftFn s ⁻¹' Iic a = Iic (WithUpper.toUpper (WithUpper.ofUpper a - s)) := by
    ext x
    change WithUpper.ofUpper x + s ≤ WithUpper.ofUpper a ↔
      WithUpper.ofUpper x ≤ WithUpper.ofUpper a - s
    exact le_sub_iff_add_le.symm
  rw [eq]
  exact isClosed_Iic

private noncomputable def shift : R ≃ₜ R where
  toFun := shiftFn 1
  invFun := shiftFn (-1)
  left_inv x := by
    change WithUpper.toUpper (WithUpper.ofUpper x + 1 + -1) = x
    simp
  right_inv x := by
    change WithUpper.toUpper (WithUpper.ofUpper x + -1 + 1) = x
    simp
  continuous_toFun := continuous_shift _
  continuous_invFun := continuous_shift _

/-- Translation in the upper real-line factor violates the specialization obstruction. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchRightOrderRealsTimesDiscreteRealsHasCompactOpenHomeoGroup := by
  intro h
  let f := shift.prodCongr (Homeomorph.refl (WithDiscreteTopology ℝ))
  have hf (x : R × WithDiscreteTopology ℝ) : f x ⤳ x := by
    apply specializes_prod.2
    refine ⟨IsUpper.specializes_iff.2 ?_, specializes_rfl⟩
    change WithUpper.ofUpper x.1 ≤ WithUpper.ofUpper x.1 + 1
    linarith
  let x : R × WithDiscreteTopology ℝ := (WithUpper.toUpper 0, WithTopology.toTopology ⊥ (0 : ℝ))
  have hs := IsUpper.specializes_iff.1 (specializes_prod.1 (reverse_specializes h f hf x)).1
  change (0 : ℝ) + 1 ≤ 0 at hs
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp5724
