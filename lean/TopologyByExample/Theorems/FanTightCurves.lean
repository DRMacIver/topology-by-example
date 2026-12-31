/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanTightGraphs
public import TopologyByExample.Theorems.CurveTestsPower
import all TopologyByExample.Theorems.DispersionCompactFactor

/-!
# Compact first countable images and the curve test

Closed graphs make the compact quotient by equality of values
embed as a closed subspace. A covering dimension bound therefore
passes to the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FanTightness

universe u

variable {X : Type*} [TopologicalSpace X]
  [UniqueSequentialLimitsSpace X] [RadialMore.Pseudo X] [FanTightness .fin X]


/-- The map on the quotient by the fibres is a closed embedding. -/
theorem closed_quotient {A : Type*} [TopologicalSpace A] [FirstCountableTopology A]
    [CompactSpace A] (f : C(A, X)) :
    IsClosedEmbedding (Quotient.lift f (fun _ _ h ↦ h) : Quotient (Setoid.ker f) → X) := by
  let i : Quotient (Setoid.ker f) → X := Quotient.lift f fun _ _ h ↦ h
  have hi : Injective i := by
    intro x y
    exact Quotient.inductionOn₂ x y fun _ _ he ↦ Quotient.sound he
  have hm : IsClosedMap i := by
    intro K hk
    have he : i '' K = f '' (Quotient.mk (Setoid.ker f) ⁻¹' K) := by
      ext x
      constructor
      · rintro ⟨a, ha, rfl⟩
        obtain ⟨b, rfl⟩ := Quotient.mk_surjective a
        exact ⟨b, ha, rfl⟩
      rintro ⟨a, ha, rfl⟩
      exact ⟨_, ha, rfl⟩
    rw [he]
    exact closed_map f.continuous _ (hk.preimage continuous_quotient_mk')
  exact .of_continuous_injective_isClosedMap (f.continuous.quotient_lift _) hi hm

variable [DimAtMostOneSpace X]

/-- Compact first countable Hausdorff domains suffice in the curve test. -/
theorem graph_test : CurveHomology.CompactTest X := by
  intro A _ _ _ _ f
  let K := Quotient (Setoid.ker f)
  let g : C(A, K) := ⟨Quotient.mk (Setoid.ker f), continuous_quotient_mk'⟩
  let i : C(K, X) := ⟨Quotient.lift f fun _ _ h ↦ h, f.continuous.quotient_lift _⟩
  have : DimAtMostOneSpace K := ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (closed_quotient f) DimAtMostOneSpace.out⟩
  exact ⟨K, inferInstance, DispersionCompact.hausdorff f, inferInstance, g, i, rfl⟩

/-- The compact test gives the usual homotopy and integral homology conclusions. -/
theorem curves :
    AsphericalSpace X ∧ TorsionFreeFundamentalGroupSpace X ∧ CurveHomology.Conclusion X :=
  CurveTests.conclusion (CurveTests.of_strict graph_test)

end TopologyByExample.FanTightness
