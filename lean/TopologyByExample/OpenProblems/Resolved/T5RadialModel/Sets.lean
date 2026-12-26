/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Terms
public import TopologyByExample.Forcing.CohenSymmetry.Finite
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Set operations on uniform terms

Internal products and power sets give terms, as does the family of
finite subsets. Finiteness of an external separation is uniform if
its defining predicate is uniform.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

open TreePoset

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
  {P Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
  {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

open CohenSymmetry

/-- A term can be specified by membership, tested only inside the model. -/
theorem Term.of_mem (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
    (∀ i, ρ i ∈ V) → t V ρ ∈ V)
    (h : Uniform fun V _ ρ ↦ ρ 0 ∈ t V (fun i ↦ ρ (i + 1))) : Term t := by
  have hu : Uniform fun V _ ρ ↦
      ∀ x ∈ V, x ∈ ρ 0 ↔ x ∈ t V (fun i ↦ ρ (i + 1)) := by
    refine forallIn ?_
    exact ((Term.var 0).member (Term.var 1)).iff
      (h.reindex (fun | 0 => 0 | i + 1 => i + 2))
  refine ⟨hm, hu.of_iff fun V _ ρ hρ ↦ ⟨fun hh ↦ ?_, fun he x _ ↦ by rw [he]⟩⟩
  have ht := hm V _ fun i ↦ hρ (i + 1)
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (hh x (trans (hρ 0) hx)).mp hx,
    fun hx ↦ (hh x (trans ht hx)).mpr hx⟩

/-- Cartesian products of terms. -/
theorem Term.prod (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ ZFSet.prod (t V ρ) (s V ρ) := by
  refine of_mem (fun V _ ρ h ↦ prod_mem (ht.mem V ρ h) (hs.mem V ρ h)) ?_
  have h : Uniform fun V _ ρ ↦ ∃ x ∈ t V (fun i ↦ ρ (i + 1)),
      ∃ y ∈ s V (fun i ↦ ρ (i + 1)), ρ 0 = ZFSet.pair x y := by
    refine existsMem ht.shift ?_
    refine existsMem hs.shift.shift ?_
    exact .bounded (.isPair 1 0 2)
  exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_prod.symm

/-- Power sets computed in the model. -/
theorem Term.power (ht : Term t) : Term fun V _ ρ ↦ powersetIn V (t V ρ) := by
  refine of_mem (fun V _ ρ h ↦ powersetIn_mem (ht.mem V ρ h)) ?_
  refine ((Term.var 0).subset ht.shift).of_iff fun V _ ρ hρ ↦ ?_
  rw [mem_powersetIn (ht.mem V _ fun i ↦ hρ (i + 1)), and_iff_right (hρ 0)]

/-- Finite subsets computed in the model. -/
theorem Term.fins (ht : Term t) : Term fun V _ ρ ↦ b3FinSubsetsIn V (t V ρ) := by
  refine of_mem (fun V _ ρ h ↦ b3FinSubsetsIn_mem (ht.mem V ρ h)) ?_
  refine (((Term.var 0).subset ht.shift).and (Term.var 0).finite).of_iff fun V _ ρ hρ ↦ ?_
  rw [mem_b3FinSubsetsIn (ht.mem V _ fun i ↦ hρ (i + 1)), and_iff_right (hρ 0)]

/-- The empty set as a uniform term. -/
theorem Term.empty : Term.{u} fun _ _ _ ↦ ∅ :=
  ⟨fun _ _ _ _ ↦ empty_mem _, .bounded (.isEmpty 0)⟩

/-- The natural numbers as a uniform term. -/
theorem Term.omega : Term.{u} fun _ _ _ ↦ ZFSet.omega :=
  ⟨fun _ _ _ _ ↦ omega_mem, .bounded (.isOmega 0)⟩

/-- The function relation on terms. -/
theorem Term.func {r : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) (hs : Term s) (hr : Term r) :
    Uniform fun V _ ρ ↦ ZFSet.IsFunc (t V ρ) (s V ρ) (r V ρ) :=
  hr.bind (hs.shift.bind (ht.shift.shift.bind (.bounded (.isFunc 0 1 2))))

/-- External infinitude of an internal set. -/
theorem Term.infinite (ht : Term t) :
    Uniform fun V _ ρ ↦ Set.Infinite {x | x ∈ t V ρ} :=
  ht.finite.not.of_iff fun V _ ρ hρ ↦ not_congr ⟨finite_out, finite_in (ht.mem V ρ hρ)⟩

/-- Finiteness of a definable subset can be expressed by an internal finite bound. -/
theorem finiteSep (ht : Term t) (h : Uniform fun V _ ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Uniform fun V _ ρ ↦ Set.Finite {x | x ∈ t V ρ ∧ R V x ρ} := by
  have hu : Uniform fun V _ ρ ↦ ∃ E ∈ V, IsFiniteIn V E ∧ ∀ x ∈ t V ρ, R V x ρ → x ∈ E := by
    refine existsIn ?_
    refine Uniform.and (Term.var 0).finite ?_
    refine forallMem ht.shift ?_
    exact implication (h.reindex (fun | 0 => 0 | i + 1 => i + 2)) (.bounded (.mem 0 1))
  refine hu.of_iff fun V _ ρ hρ ↦ ⟨?_, fun hh ↦ ?_⟩
  · rintro ⟨_, _, he, hs⟩
    exact (finite_out he).subset fun x hx ↦ hs x hx.1 hx.2
  obtain ⟨E, hm, he, hs⟩ := realise_finite (M := V) hh fun _ hx ↦ trans (ht.mem V ρ hρ) hx.1
  exact ⟨E, hm, he, fun x hx hr ↦ (hs x).mpr ⟨hx, hr⟩⟩

end TopologyByExample.Forcing.StageChoice
