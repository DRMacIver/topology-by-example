/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSBinaryBasis
public import TopologyByExample.Theorems.TodorcevicStrongSBinaryMeeting
public import TopologyByExample.Theorems.TodorcevicStrongSHereditarySeparability
public import TopologyByExample.Theorems.TodorcevicStrongSPerfectNormality
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Refining arbitrary real sets of cardinality aleph one

A countable open basis codes a second-countable T0 space by binary sequences.
The actual unbounded scale and this independent code define the meeting sets
and recursive topology. Transport along the enumeration gives a topology on
the original carrier which is finer than its original topology, locally
countable and locally compact, with every finite power hereditarily separable
and perfectly normal. Real subspaces are a direct specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicStrongS

/-- The topological conclusions, including the full finite-power requirements. -/
def StrongRefinementProperties (X : Type*) [TopologicalSpace X] : Prop :=
  FirstCountableTopology X ∧ LocallyCompactSpace X ∧ T2Space X ∧ ZeroDimensionalSpace X ∧
    (∀ x : X, ∃ U : Set X, U.Countable ∧ IsOpen U ∧ x ∈ U) ∧
      ∀ n : ℕ, PerfectlyNormalSpace (Fin n → X) ∧
        ∀ S : Set (Fin n → X), SeparableSpace S

/-- An actual omega-one unbounded scale refines any second-countable T0 space of size aleph one. -/
theorem exists_strong_refinement_of_scale (X : Type) [tX : TopologicalSpace X]
    [SecondCountableTopology X] [T0Space X] (hX : Cardinal.mk X = Cardinal.aleph 1)
    (g : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (g a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, g a n < g b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range g)) :
    ∃ t : TopologicalSpace X, t ≤ tX ∧ @StrongRefinementProperties X t := by
  classical
  let B := Classical.choice (nonempty_binaryBasis X)
  let e : OmegaOne ≃ X := Classical.choice
    (Cardinal.eq.1 (OrdinalCardinalities.omegaOne.trans hX.symm))
  let u : OmegaOne → ℕ → Bool := B.code ∘ e
  have hu : Function.Injective u := B.injective_code.comp e.injective
  let Z := Space (binaryCode u) g
  have hcode : Continuous (fun z : Z ↦ fun n ↦ (B.code (e z) n).toNat) :=
    Space.continuous_code (binaryCode u) g
  have hEold : Continuous (show Z → X from e) := B.continuous_of_code hcode
  let t : TopologicalSpace X :=
    TopologicalSpace.induced (show X → Z from e.symm) inferInstance
  let E : @Homeomorph X Z t inferInstance :=
    (show X ≃ Z from e.symm).toHomeomorphOfIsInducing ⟨rfl⟩
  have hfiner : t ≤ tX := by
    apply continuous_id_iff_le.1
    have heq : (show Z → X from e) ∘ (E : X → Z) = id := by
      funext x
      exact e.apply_symm_apply x
    rw [← heq]
    exact @Continuous.comp X Z X t _ tX _ _ hEold E.continuous
  refine ⟨t, hfiner, ?_⟩
  let : TopologicalSpace X := t
  let : T2Space Z := Space.t2Space (binaryCode u) g (injective_binaryCode hu)
  let : LocallyCompactSpace Z := Space.locallyCompactSpace (binaryCode u) g
    (injective_binaryCode hu)
  let : ZeroDimensionalSpace Z := Space.zeroDimensionalSpace (binaryCode u) g
    (injective_binaryCode hu)
  have hstrip := closureStripControl_binary u hu g hmono hinc hunbounded
  refine ⟨E.isEmbedding.firstCountableTopology, E.isOpenEmbedding.locallyCompactSpace,
    E.isEmbedding.t2Space, zeroDimensionalSpace_of_isInducing E.isInducing, ?_, ?_⟩
  · intro x
    obtain ⟨U, hUc, hUo, hx⟩ := Space.exists_countable_open_nhds (binaryCode u) g (E x)
    exact ⟨E ⁻¹' U, hUc.preimage E.injective, hUo.preimage E.continuous, hx⟩
  · intro n
    let EP : (Fin n → X) ≃ₜ (Fin n → Z) := Homeomorph.piCongrRight (fun _ ↦ E)
    let : PerfectlyNormalSpace (Fin n → Z) := perfectlyNormalSpace_of_sigmaClopen_opens
      (Space.sigmaClopen_finite_power_aux (binaryCode u) g (injective_binaryCode hu)
        hstrip (Fintype.card (Fin n)) (Fin n) rfl)
    refine ⟨EP.isInducing.perfectlyNormalSpace, ?_⟩
    intro S
    obtain ⟨D, hDS, hDc, hD⟩ := exists_countable_dense_subset_of_continuous_image
      (Space.exists_countable_dense_finite_power_aux (binaryCode u) g (injective_binaryCode hu)
        hstrip (Fintype.card (Fin n)) (Fin n) rfl) EP.symm.continuous S
      (fun x _ ↦ ⟨EP x, EP.symm_apply_apply x⟩)
    exact separableSpace_of_countable_dense_subset hDc hDS hD

/-- The bounding-number hypothesis supplies the actual scale for the refinement theorem. -/
theorem exists_strong_refinement (X : Type) [tX : TopologicalSpace X]
    [SecondCountableTopology X] [T0Space X] (hX : Cardinal.mk X = Cardinal.aleph 1)
    (hb : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    ∃ t : TopologicalSpace X, t ≤ tX ∧ @StrongRefinementProperties X t := by
  obtain ⟨g, hm, hi, hu⟩ := CardinalCharacteristics.exists_omegaOne_bounding_scale hb
  exact exists_strong_refinement_of_scale X hX g hm hi hu

/-- Every real set of size aleph one admits the stated finer topology when b is aleph one. -/
theorem exists_strong_refinement_real (A : Set ℝ) (hA : Cardinal.mk A = Cardinal.aleph 1)
    (hb : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    ∃ t : TopologicalSpace A,
      t ≤ TopologicalSpace.induced (Subtype.val : A → ℝ) inferInstance ∧
      @StrongRefinementProperties A t :=
  exists_strong_refinement A hA hb

end TopologyByExample.TodorcevicStrongS
