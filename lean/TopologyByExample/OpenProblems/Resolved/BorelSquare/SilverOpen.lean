/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.SilverResidue
public import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Simultaneous open representatives for a Borel matrix

Read a finite prefix freely and apply the pattern constraints thereafter.
On a common residual set of inputs every entry of the matrix has an open
representative, uniformly over all finite prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SilverSelection

open TopologicalSpace

open GammaPair
open scoped MeasureTheory

open Classical in
/-- Use a prescribed prefix and a pattern on the remaining coordinates. -/
def plug (p : Pattern) (m : ℕ) (w : Fin m → Bool) (x : Bits) : Bits := fun i ↦
  if hi : i < m then w ⟨i, hi⟩ else if i ∈ p.free then x i else p.base i

theorem continuous_plug (p : Pattern) (m : ℕ) (w : Fin m → Bool) :
    Continuous (plug p m w) := by
  classical
  refine continuous_pi fun i ↦ ?_
  by_cases h : i < m
  · simp only [plug, h, ↓reduceDIte]
    exact continuous_const
  by_cases hf : i ∈ p.free
  · simpa only [plug, h, hf, ↓reduceDIte, ↓reduceIte] using
      (show Continuous (fun x : Bits ↦ x i) from continuous_apply _)
  simp only [plug, h, hf, ↓reduceDIte, ↓reduceIte]
  exact continuous_const

/-- Simultaneous open representatives for the pattern maps. -/
theorem representatives (p : Pattern) (U : ℕ → ℕ → Set Bits)
    (hb : ∀ n k, MeasurableSet[borel Bits] (U n k)) :
    ∃ V : ∀ m : ℕ, (Fin m → Bool) → ℕ → ℕ → Set Bits, (∀ m w n k, IsOpen (V m w n k)) ∧
      ∀ᶠ x in residual Bits, ∀ m w n k, plug p m w x ∈ U n k ↔ x ∈ V m w n k := by
  borelize Bits
  choose V ho he using fun m w n k ↦
    ((continuous_plug p m w).measurable (hb n k)).baireMeasurableSet.residualEq_isOpen
  exact ⟨V, ho, eventually_countable_forall.mpr fun m ↦
    eventually_countable_forall.mpr fun w ↦ eventually_countable_forall.mpr fun n ↦
    eventually_countable_forall.mpr fun k ↦ eventuallyEqSet_iff.mp (he m w n k)⟩

open Classical in
/-- Use the input only at a specified set of positions. -/
def mix (S : Set ℕ) (b x : Bits) : Bits := fun i ↦ if i ∈ S then x i else b i

theorem mix_off {S : Set ℕ} {b x : Bits} {i : ℕ} (hi : i ∉ S) : mix S b x i = b i :=
  ite_eq_right hi

theorem mix_on {S : Set ℕ} {b x : Bits} {i : ℕ} (hi : i ∈ S) : mix S b x i = x i :=
  ite_eq_left hi

/-- A pattern that reads its base from the input sequence on old free coordinates. -/
def refineBase (p : Pattern) (b : Bits) (S : Set ℕ) (hu : ∀ n, ∃ i ≥ n, i ∈ S) :
    Pattern := ⟨mix p.free p.base b, S, hu⟩

theorem refines_base {p : Pattern} {b : Bits} {S : Set ℕ} {hu : ∀ n, ∃ i ≥ n, i ∈ S}
    (hs : S ⊆ p.free) : (refineBase p b S hu).Refines p :=
  Eventually.of_forall fun _ h ↦ ⟨mt (@hs _) h, mix_off h⟩

/-- The pattern maps recover all sequences meeting the new constraints after
the prescribed prefix. -/
theorem plug_mix {p : Pattern} {b : Bits} {S : Set ℕ} (hs : S ⊆ p.free)
    (m : ℕ) (x : Bits) (hx : ∀ i ≥ m, i ∉ S → x i = mix p.free p.base b i) :
    plug p m (fun i ↦ x i) (mix S b x) = x := by
  funext i
  by_cases hi : i < m
  · exact dite_eq_left hi
  rw [plug, dite_eq_right hi]
  by_cases hf : i ∈ S
  · rw [ite_eq_left (hs hf), mix_on hf]
  rw [mix_off hf]
  exact (hx i (le_of_not_gt hi) hf).symm

end TopologyByExample.OpenProblems.Resolved.SilverSelection
