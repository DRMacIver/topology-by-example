/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.MeasurableSpace.Card
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.ContinuousOn

/-!
# Codes for condensations of `C_p(X)`, `X ⊆ ℝ`

A *code* consists of a sequence `d` of reals, a sequence `W` of open subsets of `ℝ^ℕ` (each given
as a union of rational boxes), and a Borel subset `S` of the Cantor space `ℕ → Bool`. The code
encodes a point `z : ℕ → ℝ` by the sequence of truth values of `z ∈ W k`. For `A ⊆ ℝ`, the traces
of `A` are the sequences `h ∘ d` with `h` continuous on `A`; the code is *good* for `A` if the
encoding is injective on the traces of `A` and maps them onto `S`.

There are at most continuum many codes (`cardinal_code_le`). A condensation of `C_p(X)` onto a
Hausdorff `σ`-compact space yields a good code for `X`; the construction of `X` defeats every
code.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-- The open box of `ℝ^ℕ` cut out by finitely many rational constraints `p < z n < q`. -/
def ratBox (b : Finset (ℕ × ℚ × ℚ)) : Set (ℕ → ℝ) :=
  {z | ∀ t ∈ b, ((t.2.1 : ℚ) : ℝ) < z t.1 ∧ z t.1 < ((t.2.2 : ℚ) : ℝ)}

/-- A code: a sequence of reals, a sequence of unions of rational boxes, and a Borel subset of
the Cantor space. -/
structure Code where
  /-- The sequence of points at which functions are evaluated. -/
  d : ℕ → ℝ
  /-- The `k`-th open set, as a family of rational boxes. -/
  W : ℕ → Set (Finset (ℕ × ℚ × ℚ))
  /-- The target set in the Cantor space. -/
  S : Set (ℕ → Bool)
  /-- The target set is Borel. -/
  measurableSet_S : MeasurableSet S

namespace Code

/-- The `k`-th open set of a code, as a subset of `ℝ^ℕ`. -/
def set (c : Code) (k : ℕ) : Set (ℕ → ℝ) := ⋃ b ∈ c.W k, ratBox b

open Classical in
/-- The encoding of a point of `ℝ^ℕ` by the membership pattern in the sets of a code. -/
def enc (c : Code) (z : ℕ → ℝ) : ℕ → Bool := fun k ↦ decide (z ∈ c.set k)

end Code

/-- The traces on `d` of the functions continuous on `A`. -/
def traces (A : Set ℝ) (d : ℕ → ℝ) : Set (ℕ → ℝ) :=
  {z | ∃ h : ℝ → ℝ, ContinuousOn h A ∧ h ∘ d = z}

/-- A code is good for `A` if its encoding is injective on the traces of `A` and maps them onto
its target set. -/
def Good (c : Code) (A : Set ℝ) : Prop :=
  InjOn c.enc (traces A c.d) ∧ c.enc '' traces A c.d = c.S

/-- Traces are antitone in the domain. -/
theorem traces_anti {A B : Set ℝ} (h : A ⊆ B) (d : ℕ → ℝ) : traces B d ⊆ traces A d := by
  rintro z ⟨g, hg, rfl⟩
  exact ⟨g, hg.mono h, rfl⟩

/-- The Cantor space has at most continuum many Borel sets. -/
theorem cardinal_measurableSet_cantor_le :
    #{S : Set (ℕ → Bool) // MeasurableSet S} ≤ continuum := by
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis (ℕ → Bool)
  have hm : (inferInstance : MeasurableSpace (ℕ → Bool)) = MeasurableSpace.generateFrom b := by
    rw [← hb.borel_eq_generateFrom]; exact BorelSpace.measurable_eq
  have hle : #b ≤ continuum := (mk_le_aleph0_iff.mpr hbc.to_subtype).trans aleph0_le_continuum
  have h := MeasurableSpace.cardinal_measurableSet_le_continuum hle
  rw [← hm] at h
  exact h

/-- There are at most continuum many codes. -/
theorem cardinal_code_le : #Code ≤ continuum := by
  let F : Code → (ℕ → ℝ) × (ℕ → Set (Finset (ℕ × ℚ × ℚ))) ×
      {S : Set (ℕ → Bool) // MeasurableSet S} :=
    fun c ↦ (c.d, c.W, ⟨c.S, c.measurableSet_S⟩)
  have hF : Function.Injective F := by
    rintro ⟨d, W, S, hS⟩ ⟨d', W', S', hS'⟩ h
    simp only [F, Prod.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    rfl
  have h1 : #(ℕ → ℝ) = continuum := by
    simp [Cardinal.mk_real, Cardinal.continuum_power_aleph0]
  have hfin : #(Finset (ℕ × ℚ × ℚ)) = ℵ₀ := by simp
  have h2 : #(ℕ → Set (Finset (ℕ × ℚ × ℚ))) = continuum := by
    simp only [Cardinal.mk_pi, Cardinal.mk_set, hfin, Cardinal.prod_const, Cardinal.lift_id,
      Cardinal.mk_nat, Cardinal.two_power_aleph0, Cardinal.continuum_power_aleph0]
  calc #Code ≤ #((ℕ → ℝ) × (ℕ → Set (Finset (ℕ × ℚ × ℚ))) ×
        {S : Set (ℕ → Bool) // MeasurableSet S}) := mk_le_of_injective hF
    _ = #(ℕ → ℝ) * (#(ℕ → Set (Finset (ℕ × ℚ × ℚ))) *
        #{S : Set (ℕ → Bool) // MeasurableSet S}) := by simp only [Cardinal.mk_prod, lift_id]
    _ ≤ continuum * (continuum * continuum) := by
        rw [h1, h2]; gcongr; exact cardinal_measurableSet_cantor_le
    _ = continuum := by simp

end TopologyByExample.OpenProblems.Solutions.TbeOp3190
