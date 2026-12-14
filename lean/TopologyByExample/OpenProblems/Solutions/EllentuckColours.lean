/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.Nat
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Algebra.Group.Units.Equiv

/-!
# Nonmeagre colours invariant under finite changes

Identify each coordinate with an integer. Group sequences together if their difference
is eventually constant. Choose a representative of each class and colour each sequence
by its eventual difference from that representative. Translating every coordinate by
the same integer permutes the colours transitively, so Baire's theorem makes each
colour nonmeagre.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.EllentuckColours

private def code : ℕ ≃ ℤ := Equiv.intEquivNat.symm

private def offsets : Setoid (ℕ → ℕ) where
  r f g := ∃ k : ℤ, ∀ᶠ i in atTop, code (f i) = code (g i) + k
  iseqv := by
    constructor
    · exact fun _ ↦ ⟨0, Eventually.of_forall fun _ ↦ (add_zero _).symm⟩
    · rintro f g ⟨k, hk⟩
      refine ⟨-k, ?_⟩
      filter_upwards [hk] with i hi
      omega
    · rintro f g h ⟨k, hk⟩ ⟨l, hl⟩
      refine ⟨l + k, ?_⟩
      filter_upwards [hk, hl] with i hi hj
      omega

private noncomputable def rep (f : ℕ → ℕ) := (Quotient.mk offsets f).out

private theorem rep_eq {f g : ℕ → ℕ} (k : ℤ)
    (h : ∀ᶠ i in atTop, code (f i) = code (g i) + k) : rep f = rep g :=
  congrArg Quotient.out (Quotient.sound (s := offsets) ⟨k, h⟩)

private def colour (k : ℤ) : Set (ℕ → ℕ) :=
  {f | ∀ᶠ i in atTop, code (f i) = code (rep f i) + k}

private noncomputable def shift (k : ℤ) : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) :=
  Homeomorph.piCongrRight fun _ ↦
    Homeomorph.ofDiscrete ((code.trans (Equiv.addRight k)).trans code.symm)

private theorem nonmeagre (k : ℤ) : ¬ IsMeagre (colour k) := by
  intro hk
  have hall (j : ℤ) : IsMeagre (colour j) := by
    let e := shift (k - j)
    refine (hk.preimage_of_isOpenMap e.continuous e.isOpenMap).mono ?_
    intro f hf
    have he : ∀ᶠ i in atTop, code (e f i) = code (f i) + (k - j) :=
      Eventually.of_forall fun i ↦ code.apply_symm_apply (code (f i) + (k - j))
    change ∀ᶠ i in atTop, code (e f i) = code (rep (e f) i) + k
    rw [rep_eq _ he]
    change ∀ᶠ i in atTop, code (f i) = code (rep f i) + j at hf
    filter_upwards [he, hf] with i hi hj
    omega
  apply not_isMeagre_of_isOpen (isOpen_univ (X := ℕ → ℕ)) univ_nonempty
  refine (isMeagre_iUnion hall).mono fun f _ ↦ mem_iUnion.mpr ?_
  exact Quotient.exact (Quotient.out_eq (Quotient.mk offsets f)).symm

/-- Baire space has countably many nonmeagre colours separated by eventual equality. -/
public theorem exists_colours :
    ∃ C : ℕ → Set (ℕ → ℕ), (∀ n, ¬ IsMeagre (C n)) ∧
      (∀ n m f g, f ∈ C n → g ∈ C m → (∀ᶠ i in atTop, f i = g i) → n = m) := by
  refine ⟨fun n ↦ colour (code n), fun n ↦ nonmeagre _, ?_⟩
  intro n m f g hf hg h
  have hr : rep f = rep g := rep_eq 0 (h.mono fun _ hi ↦ by simp [hi])
  change ∀ᶠ i in atTop, code (f i) = code (rep f i) + code n at hf
  change ∀ᶠ i in atTop, code (g i) = code (rep g i) + code m at hg
  obtain ⟨i, hi, hj, he⟩ := (hf.and (hg.and h)).exists
  rw [he, hr, hj] at hi
  exact code.injective (add_left_cancel hi.symm)

end TopologyByExample.OpenProblems.Solutions.EllentuckColours
