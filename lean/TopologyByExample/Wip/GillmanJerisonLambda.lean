/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Compactness
public import Mathlib.Topology.Connected.Basic

/-!
# The deleted Stone–Čech space Λ

The carrier removes the closure of the natural numbers except for the natural numbers
themselves. This expresses the deletion inside the actual Stone–Čech compactification of ℝ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The natural-number points inside the Stone–Čech compactification of the real line. -/
noncomputable def lambdaNat (n : ℕ) : StoneCech ℝ := stoneCechUnit (n : ℝ)

/-- Delete the natural-number remainder from the Stone–Čech compactification of the real line. -/
def GillmanJerisonLambda :=
  {p : StoneCech ℝ // p ∉ closure (range lambdaNat) \ range lambdaNat}

namespace GillmanJerisonLambda

instance : TopologicalSpace GillmanJerisonLambda := inferInstanceAs (TopologicalSpace (Subtype _))

instance : T2Space GillmanJerisonLambda := inferInstanceAs (T2Space (Subtype _))

instance : T35Space GillmanJerisonLambda := inferInstanceAs (T35Space (Subtype _))

/-- The real trace of the closed natural-number hull consists exactly of the naturals. -/
theorem real_preimage_closure_naturals :
    (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' closure (range lambdaNat) =
      range (Nat.cast : ℕ → ℝ) := by
  have h := (isEmbedding_stoneCechUnit (X := ℝ)).closure_eq_preimage_closure_image
    (range (Nat.cast : ℕ → ℝ))
  rw [Nat.isClosedEmbedding_coe_real.isClosed_range.closure_eq] at h
  rw [← range_comp] at h
  exact h.symm

/-- No real point is removed by the deletion. -/
theorem real_mem (x : ℝ) : stoneCechUnit x ∉ closure (range lambdaNat) \ range lambdaNat := by
  rintro ⟨hx, hn⟩
  have hx' : x ∈ (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' closure (range lambdaNat) := hx
  rw [real_preimage_closure_naturals] at hx'
  obtain ⟨n, rfl⟩ := hx'
  exact hn ⟨n, rfl⟩

/-- The canonical inclusion of the real line into Λ. -/
noncomputable def real (x : ℝ) : GillmanJerisonLambda := ⟨stoneCechUnit x, real_mem x⟩

/-- The real inclusion retains the usual topology. -/
theorem isEmbedding_real : IsEmbedding real := by
  exact isEmbedding_stoneCechUnit.codRestrict
    (closure (range lambdaNat) \ range lambdaNat)ᶜ real_mem

/-- The real inclusion is continuous. -/
theorem continuous_real : Continuous real := isEmbedding_real.continuous

instance : Nonempty GillmanJerisonLambda := ⟨real 0⟩

/-- The ambient inclusion into the Stone–Čech compactification. -/
def inclusion (p : GillmanJerisonLambda) : StoneCech ℝ := p.val

/-- The ambient inclusion is an embedding. -/
theorem isEmbedding_inclusion : IsEmbedding inclusion := IsEmbedding.subtypeVal

/-- The real line is dense in Λ. -/
theorem denseRange_real : DenseRange real := by
  apply dense_iff_closure_eq.2
  rw [isEmbedding_inclusion.closure_eq_preimage_closure_image (range real), ← range_comp]
  change inclusion ⁻¹' closure (range (stoneCechUnit : ℝ → StoneCech ℝ)) = univ
  rw [denseRange_stoneCechUnit.closure_eq, preimage_univ]

instance : PreconnectedSpace GillmanJerisonLambda :=
  denseRange_real.preconnectedSpace continuous_real

instance : ConnectedSpace GillmanJerisonLambda := ⟨⟨real 0⟩⟩

instance : SeparableSpace GillmanJerisonLambda :=
  denseRange_real.separableSpace continuous_real

/-- The natural-number sequence in Λ. -/
noncomputable def natural (n : ℕ) : GillmanJerisonLambda := real (n : ℝ)

/-- The natural-number sequence has the discrete subspace topology. -/
theorem isEmbedding_natural : IsEmbedding natural :=
  isEmbedding_real.comp Nat.isClosedEmbedding_coe_real.isEmbedding

/-- The natural numbers form a closed subset of Λ. -/
theorem isClosed_range_natural : IsClosed (range natural) := by
  have heq : range natural = (Subtype.val : GillmanJerisonLambda → StoneCech ℝ) ⁻¹'
      closure (range lambdaNat) := by
    ext x
    constructor
    · rintro ⟨n, rfl⟩
      exact subset_closure ⟨n, rfl⟩
    · intro hx
      have hm : x.val ∈ range lambdaNat := by
        by_contra hn
        exact x.property ⟨hx, hn⟩
      obtain ⟨n, hn⟩ := hm
      exact ⟨n, Subtype.ext hn⟩
  rw [heq]
  exact isClosed_closure.preimage continuous_subtypeVal

/-- The natural-number inclusion is a closed embedding. -/
theorem isClosedEmbedding_natural : IsClosedEmbedding natural :=
  ⟨isEmbedding_natural, isClosed_range_natural⟩

/-- The closed discrete copy of the naturals prevents countable compactness. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace GillmanJerisonLambda := by
  intro h
  let := h
  let : CountablyCompactSpace ℕ := isClosedEmbedding_natural.countablyCompactSpace
  let : Finite ℕ := PSpace.finite_of_countablyCompactSpace
  exact not_finite ℕ

end GillmanJerisonLambda
end TopologyByExample
