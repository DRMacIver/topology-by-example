/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Equations.Coordinates
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Compactifying countably many families of equations

Use one-point compactification on the level index and bounded
relative coordinates of the equations in a second factor. At the
finite levels require the equation to be exactly the one specified
by the level and parameter. At infinity retain the homogeneous
relations on pairs of test vectors. These describe a single kernel
of codimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped OnePoint

namespace TopologyByExample.Banach.EquationField

variable {E T ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Levels with one limiting level, a parameter and the relative data. -/
abbrev Parameter (T ι : Type*) := OnePoint ℕ × T × Directions ι

/-- Positive cutoffs on finite levels, vanishing at infinity. -/
def cutoff : C(OnePoint ℕ, ℝ) :=
  OnePoint.continuousMapMkDiscrete (fun n ↦ 1 / ((n : ℝ) + 1)) 0
    (by rw [Nat.cofinite_eq_atTop]; exact tendsto_one_div_add_atTop_nhds_zero_nat)

/-- The cutoff at a finite level is nonzero. -/
theorem cutoff_pos (n : ℕ) : 0 < cutoff n := by
  change 0 < 1 / ((n : ℝ) + 1)
  positivity

/-- The equations allowed at each parameter. -/
def extension (S : ι → E) (F : ℕ → T → StrongDual ℝ E)
    (p : Parameter T ι) : Set (WeakDual ℝ E) :=
  {L | agrees S (cutoff p.1) p.2.2 L ∧ ∀ n : ℕ, p.1 = n →
    L = StrongDual.toWeakDual (F n p.2.1)}

/-- Lift the prescribed family at a finite level to the full parameter
space by recording its relative coordinates. -/
def liftLevel (S : ι → E) (F : ℕ → T → StrongDual ℝ E) (n : ℕ) (t : T) : Parameter T ι :=
  (n, t, record S (cutoff_pos n) (F n t))

variable {S : ι → E} {F : ℕ → T → StrongDual ℝ E}

/-- On the lifted copy at a finite level, the original equation is recovered. -/
theorem kernel_liftLevel (S : ι → E) (F : ℕ → T → StrongDual ℝ E) (n : ℕ) (t : T) :
    kernel (extension S F) (liftLevel S F n t) = {y | F n t y = 0} := by
  ext y
  constructor
  · intro h
    exact h (StrongDual.toWeakDual (F n t))
      ⟨agrees_record S (cutoff_pos n) (F n t), fun i hi ↦ by
        rw [← OnePoint.coe_injective hi]; rfl⟩
  · intro h L hL
    rw [hL.2 n rfl]
    exact h

/-- Unit equations at the finite levels give a single normalized
equation at every proper kernel in the extended field. -/
theorem hasUnitEquation_extension
    (hs : ∀ f : WeakDual ℝ E, (∀ i, f (S i) = 0) → f = 0)
    (hn : ∀ n t, ‖F n t‖ = 1) : HasUnitEquation (extension S F) := by
  rintro ⟨n, t, a⟩
  cases n with
  | infty =>
    obtain ⟨L, hL, he⟩ := exists_equation_of_agrees hs a
    have h (M : WeakDual ℝ E) :
        M ∈ extension S F (∞, t, a) ↔ agrees S 0 a M :=
      ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun i hi ↦ (OnePoint.infty_ne_coe i hi).elim⟩⟩
    refine ⟨L, hL.imp_right (fun z ↦ ⟨z.1, (h _).mpr z.2⟩), ?_⟩
    ext y
    simp only [kernel, mem_ofPred_eq, h, he]
  | coe n =>
    by_cases h : StrongDual.toWeakDual (F n t) ∈ extension S F (n, t, a)
    · exact ⟨F n t, Or.inr ⟨hn n t, h⟩, Set.ext fun y ↦ ⟨fun hv ↦ hv _ h,
        fun hv M hm ↦ by rw [hm.2 n rfl]; exact hv⟩⟩
    · refine ⟨0, Or.inl rfl, Set.ext fun y ↦ ⟨fun _ ↦ rfl, fun _ M hm ↦ ?_⟩⟩
      exact (h ((hm.2 n rfl) ▸ hm)).elim

variable [TopologicalSpace T]

/-- Each lifted family is continuous. -/
theorem continuous_liftLevel (S : ι → E) (hF : ∀ n, Continuous (F n)) (n : ℕ) :
    Continuous (liftLevel S F n) :=
  continuous_const.prodMk (continuous_id.prodMk
    ((continuous_record S (cutoff_pos n)).comp (hF n)))

/-- The relation of admissible equations is weak-star closed. -/
theorem isClosed_extension (S : ι → E) (hF : ∀ n, Continuous (F n)) :
    IsClosed {p : Parameter T ι × WeakDual ℝ E | p.2 ∈ extension S F p.1} := by
  have ha : IsClosed {p : Parameter T ι × WeakDual ℝ E |
      agrees S (cutoff p.1.1) p.1.2.2 p.2} :=
    isClosed_agrees S (cutoff.continuous.comp continuous_fst.fst)
      continuous_fst.snd.snd continuous_snd
  change IsClosed ({p : Parameter T ι × WeakDual ℝ E |
    agrees S (cutoff p.1.1) p.1.2.2 p.2} ∩
    {p | ∀ n : ℕ, p.1.1 = n → p.2 = StrongDual.toWeakDual (F n p.1.2.1)})
  apply ha.inter
  rw [ofPred_forall]
  apply isClosed_iInter
  intro n
  have ho : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    simpa using OnePoint.isOpenMap_coe ({n} : Set ℕ) (isOpen_discrete _)
  have hc : Continuous (fun p : Parameter T ι × WeakDual ℝ E ↦
      StrongDual.toWeakDual (F n p.1.2.1)) :=
    NormedSpace.Dual.toWeakDual_continuous.comp ((hF n).comp continuous_fst.snd.fst)
  simp only [imp_iff_not_or, ofPred_or]
  exact (ho.isClosed_compl.preimage (continuous_fst.fst :
    Continuous (fun p : Parameter T ι × WeakDual ℝ E ↦ p.1.1))).union
      (isClosed_eq continuous_snd hc)

/-- The extension is a lower hemicontinuous field of kernels. -/
theorem lowerHemicontinuous_extension
    (hs : ∀ f : WeakDual ℝ E, (∀ i, f (S i) = 0) → f = 0)
    (hF : ∀ n, Continuous (F n)) (hn : ∀ n t, ‖F n t‖ = 1) :
    LowerHemicontinuous (kernel (extension S F)) :=
  (hasUnitEquation_extension hs hn).lowerHemicontinuous (isClosed_extension S hF)

end TopologyByExample.Banach.EquationField
