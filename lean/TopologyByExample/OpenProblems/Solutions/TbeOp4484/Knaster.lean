/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.ArcLikeCharacterization
public import TopologyByExample.Theorems.IndecomposableContinua
import Mathlib.Tactic

/-!
# The three-branch Knaster continuum and its involution

Reflection of the interval commutes with its three-branch sawtooth map. The induced
involution of the inverse limit interchanges the constant endpoint sequences.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Topology unitInterval
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4484

/-- The piecewise linear fold with slopes three, minus three and three. -/
def fold (t : ℝ) := max (3 * t - 2) (min (3 * t) (2 - 3 * t))

/-- The fold preserves the unit interval. -/
theorem fold_mem (t : I) : fold t ∈ Icc (0 : ℝ) 1 := by
  have ht₀ := t.property.1
  have ht₁ := t.property.2
  simp only [mem_Icc, fold, max_def, min_def]
  split_ifs <;> constructor <;> linarith

/-- The three-branch sawtooth bonding map. -/
def bond : C(I, I) where
  toFun x := ⟨fold x, fold_mem x⟩
  continuous_toFun := by unfold fold; fun_prop

/-- The bonding map commutes with reflection. -/
theorem bond_symm (x : I) : bond (σ x) = σ (bond x) := by
  apply Subtype.ext
  change fold (1 - (x : ℝ)) = 1 - fold x
  simp only [fold, max_def, min_def]
  split_ifs <;> linarith

private def a : I := ⟨1 / 3, by constructor <;> norm_num⟩
private def b : I := ⟨2 / 3, by constructor <;> norm_num⟩

private theorem bond_zero : bond 0 = 0 := Subtype.ext (by norm_num [bond, fold])
private theorem bond_one : bond 1 = 1 := Subtype.ext (by norm_num [bond, fold])
private theorem bond_a : bond a = 1 := Subtype.ext (by norm_num [bond, fold, a])
private theorem bond_b : bond b = 0 := Subtype.ext (by norm_num [bond, fold, b])

private theorem full {K : Set I} (hK : IsPreconnected K) {x y : I}
    (hx : x ∈ K) (hy : y ∈ K) (hx' : bond x = 0) (hy' : bond y = 1) :
    bond '' K = univ := by
  have h := hK.image bond bond.continuous.continuousOn
  exact eq_univ_of_forall fun z ↦ h.Icc_subset ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩ ⟨bot_le, le_top⟩

private theorem surjective_bond : Function.Surjective bond := by
  simpa only [image_univ, range_eq_univ] using
    full isPreconnected_univ (mem_univ 0) (mem_univ 1) bond_zero bond_one

private theorem fold_cover {K L : Set I} (hK : IsPreconnected K) (hL : IsPreconnected L)
    (hcov : K ∪ L = univ) : bond '' K = univ ∨ bond '' L = univ := by
  have h₀ : (0 : I) ∈ K ∪ L := hcov ▸ mem_univ 0
  have ha : a ∈ K ∪ L := hcov ▸ mem_univ a
  have hb : b ∈ K ∪ L := hcov ▸ mem_univ b
  have hab : a ∈ Icc (0 : I) b := ⟨bot_le, by change (1 : ℝ) / 3 ≤ 2 / 3; norm_num⟩
  rcases ha with ha | ha
  · by_cases h : (0 : I) ∈ K
    · exact Or.inl (full hK h ha bond_zero bond_a)
    · by_cases h' : b ∈ K
      · exact Or.inl (full hK h' ha bond_b bond_a)
      · have hm := hL.Icc_subset (h₀.resolve_left h) (hb.resolve_left h') hab
        exact Or.inr (full hL (h₀.resolve_left h) hm bond_zero bond_a)
  · by_cases h : (0 : I) ∈ L
    · exact Or.inr (full hL h ha bond_zero bond_a)
    · by_cases h' : b ∈ L
      · exact Or.inr (full hL h' ha bond_b bond_a)
      · have hm := hK.Icc_subset (h₀.resolve_right h) (hb.resolve_right h') hab
        exact Or.inl (full hK (h₀.resolve_right h) hm bond_zero bond_a)

/-- The inverse limit of the interval under the three-branch sawtooth map. -/
abbrev Knaster := Limit (X := fun _ ↦ I) (fun _ ↦ bond)

/-- A compatible metric for the inverse-limit topology. -/
@[instance_reducible] def knasterMetric : MetricSpace Knaster :=
  TopologicalSpace.metrizableSpaceMetric Knaster

attribute [local instance] knasterMetric

private def endpoint (i : I) (h : bond i = i) : Knaster := ⟨fun _ ↦ i, fun _ ↦ h⟩

private theorem endpoints_ne : endpoint 0 bond_zero ≠ endpoint 1 bond_one :=
  fun h ↦ zero_ne_one (congrArg (fun x : Knaster ↦ x.val 0) h)

/-- The constant endpoint threads give distinct points. -/
instance : Nontrivial Knaster := ⟨⟨_, _, endpoints_ne⟩⟩

/-- The three-branch Knaster continuum is chainable. -/
theorem knaster_chainable : IsChainableContinuum Knaster := by
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩, ?_⟩
  have h := ArcLike.hasIntervalMaps_of_inverse_limit_homeomorph (fun _ ↦ bond)
    (fun _ ↦ surjective_bond) (Homeomorph.refl Knaster)
  intro ε hε
  obtain ⟨f, hf, hsmall⟩ := h ε hε
  exact ⟨f, f.continuous, hf, fun _ x y hx hy ↦ hsmall x y (hx.trans hy.symm)⟩

/-- The three-branch Knaster continuum is indecomposable. -/
theorem knaster_indecomposable : IndecomposableSpace Knaster :=
  indecomposableSpace (X := fun _ ↦ I) (fun _ ↦ bond) (fun _ ↦ surjective_bond)
    (fun _ _ _ _ hK _ hL hcov ↦ fold_cover hK hL hcov)

/-- Coordinatewise reflection through the midpoint of the interval. -/
def reflection : C(Knaster, Knaster) :=
  lift (X := fun _ ↦ I) (fun _ ↦ bond)
    (fun n ↦ unitInterval.symmHomeomorph.toContinuousMap.comp (projection _ n))
    (fun n x ↦ (bond_symm _).trans (congrArg _ (x.property n)))

/-- Applying the coordinate reflection twice fixes each point. -/
theorem reflection_involutive : Function.Involutive reflection := fun x ↦
  Subtype.ext (funext fun n ↦ unitInterval.symm_symm (x.val n))

/-- Reflection interchanges the two distinct constant endpoint sequences. -/
theorem exists_reflection_ne : ∃ x : Knaster, reflection x ≠ x := by
  refine ⟨endpoint 0 bond_zero, ?_⟩
  have h : reflection (endpoint 0 bond_zero) = endpoint 1 bond_one :=
    Subtype.ext (funext fun _ ↦ unitInterval.symm_zero)
  exact fun he ↦ endpoints_ne (he.symm.trans h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4484
