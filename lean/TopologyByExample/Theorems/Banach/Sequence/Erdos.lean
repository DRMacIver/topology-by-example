/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.DenseCoordinates
public import TopologyByExample.Theorems.Banach.Sequence.Interleave
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Spaces.TinyBundle010

/-!
# Applications to Erdős spaces

Countable dense real coordinate sets in any finite-exponent sequence
space give copies of Erdős space. Interleaving coordinates also proves
finite-power stability of the rational, dyadic and reciprocal models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped lp ENNReal

namespace TopologyByExample.Banach

variable {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- A countable dense choice of allowed real values in each coordinate
gives a copy of Erdős space, with the inherited ℓᵖ topology. -/
def erdosOfDenseCoordinates (hp : p ≠ ∞) {D : ℕ → Set ℝ}
    (hc : ∀ i, (D i).Countable) (hd : ∀ i, Dense (D i)) :
    {x : ℓ^p(ℕ, ℝ) // ∀ i, x i ∈ D i} ≃ₜ ErdosSpace := by
  let Q := Set.range (fun q : ℚ ↦ (q : ℝ))
  have hQ : Dense Q := Rat.denseRange_cast
  let e := lpDenseCoordinates (E := fun _ ↦ Q) hp (q := 2) (by norm_num)
    hc hd (fun _ ↦ countable_range _) (fun _ ↦ hQ)
  let b : {x : ℓ²(ℕ, ℝ) // ∀ i, x i ∈ Q} ≃ₜ rationalHilbertSubgroup :=
    (Homeomorph.refl _).subtype fun x ↦ by
      change (∀ i, ∃ q : ℚ, (q : ℝ) = x i) ↔ ∀ i, ∃ q : ℚ, x i = (q : ℝ)
      exact forall_congr' fun i ↦ exists_congr fun q ↦ eq_comm
  exact e.trans b

/-- Rational-coordinate ℓᵖ sequences give Erdős space for every finite exponent. -/
def rationalLpErdos (hp : p ≠ ∞) :
    {x : ℓ^p(ℕ, ℝ) // ∀ i, ∃ q : ℚ, x i = (q : ℝ)} ≃ₜ ErdosSpace := by
  let D := {t : ℝ | ∃ q : ℚ, t = (q : ℝ)}
  have he : D = range (fun q : ℚ ↦ (q : ℝ)) := by
    ext x
    exact exists_congr fun _ ↦ eq_comm
  exact erdosOfDenseCoordinates hp (D := fun _ ↦ D) (fun _ ↦ he ▸ countable_range _)
    (fun _ ↦ he ▸ Rat.denseRange_cast)

variable (κ : Type*) [Finite κ] [Nonempty κ]

/-- Interleaving shows that any fixed coordinate set in ℓᵖ over the
natural numbers gives a space homeomorphic to all its nonempty finite powers. -/
def restrictedSequenceCube (hp : p ≠ ∞) (s : Set ℝ) :
    {x : ℓ^p(ℕ, ℝ) // ∀ i, x i ∈ s} ≃ₜ (κ → {x : ℓ^p(ℕ, ℝ) // ∀ i, x i ∈ s}) :=
  lpCoordinatePower hp (Classical.choice nonempty_equiv_of_countable) s

/-- Erdős space is homeomorphic to each nonempty finite power. -/
def erdosCube : ErdosSpace ≃ₜ (κ → ErdosSpace) :=
  restrictedSequenceCube κ (p := 2) (by norm_num) {t : ℝ | ∃ q : ℚ, t = (q : ℝ)}

/-- The same finite-power law for the dyadic model of complete Erdős space. -/
def dyadicErdosCube : CompleteErdosSpace ≃ₜ (κ → CompleteErdosSpace) :=
  restrictedSequenceCube κ (p := 2) (by norm_num) dyadicValues

/-- The same finite-power law for the reciprocal model of complete Erdős space. -/
def reciprocalErdosCube : CompleteErdos ≃ₜ (κ → CompleteErdos) :=
  restrictedSequenceCube κ (p := 2) (by norm_num) CompleteErdos.coordinates

end TopologyByExample.Banach
