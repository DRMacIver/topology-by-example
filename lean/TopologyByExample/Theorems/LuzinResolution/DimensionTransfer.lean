/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Cubical
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.ShrinkingLemma

/-!
# Covering dimension from cubical retractions

Approximating the identity by maps factoring through a fixed space
transfers its dimension bound by the shrinking lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Products

open scoped unitInterval

variable {ι : Type*} {E : ι → Set ℝ}

/-- A normal space which can be approximated arbitrarily closely
by maps factoring through Y inherits its dimension bound. -/
theorem dimension_transfer {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [NormalSpace X] {d : ℕ} (hy : CoveringDimLe Y d)
    (ha : ∀ R : Set (X × X), IsOpen R → (∀ p, (p, p) ∈ R) →
      ∃ (f : C(X, Y)) (g : C(Y, X)), ∀ p, (p, g (f p)) ∈ R) : CoveringDimLe X d := by
  intro m U ho hu
  obtain ⟨V, hv, hv', hsub⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ toFinite _) hu
  let R (i) := {a : X × X | a.1 ∈ U i ∨ a.2 ∉ closure (V i)}
  have hr (i) : IsOpen (R i) :=
    ((ho i).preimage continuous_fst).union (isClosed_closure.isOpen_compl.preimage continuous_snd)
  have hd (p) : (p, p) ∈ ⋂ i, R i :=
    mem_iInter.mpr fun i ↦ or_iff_not_imp_right.mpr fun h ↦ hsub i (by_contra h)
  obtain ⟨f, g, hf⟩ := ha _ (isOpen_iInter_of_finite hr) hd
  have he : (⋃ i, g ⁻¹' V i) = univ := by rw [← preimage_iUnion, hv, preimage_univ]
  obtain ⟨W, hw, hs, hc, hn⟩ := hy m (fun i ↦ g ⁻¹' V i)
    (fun i ↦ (hv' i).preimage g.continuous) he
  refine ⟨fun i ↦ f ⁻¹' W i, fun i ↦ (hw i).preimage f.continuous, ?_, ?_, fun p ↦ hn _⟩
  · intro i p hp
    exact (mem_iInter.mp (hf p) i).resolve_right fun h ↦ h (subset_closure (hs i hp))
  rw [← preimage_iUnion, hc, preimage_univ]

/-- Covering dimension agrees with the dimension of the corresponding cube. -/
theorem cube_dimension (E : ι → Set ℝ) (d : ℕ) :
    CoveringDimLe (Family E) d ↔ CoveringDimLe (Cube ι) d := by
  constructor
  · intro hd
    obtain ⟨f, g, hi, -⟩ := cubical
      (isOpen_univ (X := Family E × Family E)) (fun _ ↦ mem_univ _)
    exact PolishSpaces.coveringDimLe_of_isClosedEmbedding
      (g.continuous.isClosedEmbedding hi.injective) hd
  intro hd
  refine dimension_transfer hd fun R ho hr ↦ ?_
  obtain ⟨f, g, -, h⟩ := cubical ho hr
  exact ⟨f, g, h⟩

variable [Fintype ι]

/-- A finite product has exactly the dimension of the finite cube
with three coordinates per factor. -/
theorem finite_cube_dimension (E : ι → Set ℝ) (d : ℕ) :
    CoveringDimLe (Family E) d ↔ CoveringDimLe (Fin (Fintype.card ι * 3) → I) d := by
  rw [cube_dimension]
  have h : Fintype.card (ι × Fin 3) = Fintype.card ι * 3 := by
    rw [Fintype.card_prod, Fintype.card_fin]
  let e := Homeomorph.piCongrLeft (Y := fun _ ↦ I) (Fintype.equivFinOfCardEq h)
  exact ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding e.symm.isClosedEmbedding,
    PolishSpaces.coveringDimLe_of_isClosedEmbedding e.isClosedEmbedding⟩

/-- The lower bound follows from the closed subcube. -/
theorem lower (E : ι → Set ℝ) {d : ℕ} (h : CoveringDimLe (Family E) d) :
    Fintype.card ι * 3 ≤ d := by
  have hd := (finite_cube_dimension E d).mp h
  generalize Fintype.card ι * 3 = m at *
  cases m with
  | zero => exact Nat.zero_le _
  | succ n =>
    by_contra! hn
    exact PolishSpaces.not_coveringDimLe_fin_unitInterval n (hd.mono (Nat.le_of_lt_succ hn))

end Products

end TopologyByExample.LuzinResolution
