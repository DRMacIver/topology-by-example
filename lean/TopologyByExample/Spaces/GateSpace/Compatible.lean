/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Motion
import Mathlib.Tactic.Positivity

/-!
# Varying the base after a strict decrease of radius

A strictly smaller positive radius makes every upper bound strict.
Only finitely many positive labels occur at the centre. The inequalities
therefore persist for every sufficiently close point of the base with
the central height and labels unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval NNReal

namespace TopologyByExample.GateSpace.Motion

open Gate

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  {π : C(B, Parameters)} {x : X π} {u : I}

/-- Bases over which the given height and labels occur at the reduced radius. -/
structure Compatible (x : X π) (u : I) (b : B) : Prop where
  /-- The radius fits under the zeroth bound. -/
  bound : height x < 1 → radius x * u ≤ 1 / (1 + (π b 0 : ℝ))
  /-- Every active label has room at the reduced radius. -/
  large : 0 < height x → height x < 1 → ∀ i, 0 < (raw x).w i →
    (π b 0 : ℝ) < i ∧ radius x * u ≤ 1 / (1 + (i : ℝ) + (π b i : ℝ))
  /-- The labels still meet the pairwise conditions. -/
  pair : 0 < height x → height x < 1 → ∀ i j, i < j → 0 < (raw x).w i →
    0 < (raw x).w j → (π b i : ℝ) < j

/-- A representative with the central labels at a new base point. -/
def Compatible.target {b : B} (h : Compatible x u b) : Raw π where
  r := radius x * u
  h := height x
  b := b
  w := (raw x).w
  rad := ((raw x).scale u).rad
  ht := height_mem x
  wt := (raw x).wt
  bound := h.bound
  full := (raw x).full
  large := h.large
  pair := h.pair

theorem target_self (h : Compatible x u (base x)) : place h.target = scale x u := rfl

private theorem finite_support [Nonempty B] (hx : x ≠ apex π) (hh : 0 < height x)
    (hh' : height x < 1) : {i | 0 < (raw x).w i}.Finite := by
  obtain ⟨N, hN⟩ := locally_finite x hx
  refine (finite_lt_nat N).subset fun i hi ↦ show i < N from lt_of_not_ge fun h ↦ ?_
  exact (mul_pos (amp_pos.mpr ⟨hh, hh'⟩) hi).ne' (hN.self_of_nhds i h)

/-- The base can vary in a neighbourhood after a strict radial decrease. -/
theorem compatible_mem [Nonempty B] (hx : x ≠ apex π) (hu : (u : ℝ) < 1) :
    {b | Compatible x u b} ∈ 𝓝 (base x) := by
  have hp := mul_lt_of_lt_one_right ((radius_pos_iff x).mpr hx) hu
  have hc (i : ℕ) : Continuous (fun b ↦ (π b i : ℝ)) :=
    NNReal.continuous_coe.comp ((continuous_apply i).comp π.continuous)
  have hb : ∀ᶠ b in 𝓝 (base x), height x < 1 → radius x * u ≤ 1 / (1 + (π b 0 : ℝ)) := by
    by_cases hh : height x < 1
    · have hf : Continuous (fun b ↦ 1 / (1 + (π b 0 : ℝ))) :=
        continuous_const.div (continuous_const.add (hc 0)) (fun b ↦ by
          change (1 : ℝ) + (π b 0 : ℝ) ≠ 0
          positivity)
      filter_upwards [hf.continuousAt.eventually (lt_mem_nhds (hp.trans_le (radius_bound x hh)))]
        with _ h _
      exact le_of_lt h
    exact Eventually.of_forall fun _ h ↦ (hh h).elim
  by_cases hh : 0 < height x ∧ height x < 1
  · let A := {i | 0 < (raw x).w i}
    have hA : A.Finite := finite_support hx hh.1 hh.2
    have hl : ∀ᶠ b in 𝓝 (base x), ∀ i ∈ A, (π b 0 : ℝ) < i ∧
        radius x * u ≤ 1 / (1 + (i : ℝ) + (π b i : ℝ)) := by
      refine (eventually_all_finite hA).mpr fun i hi ↦ ?_
      obtain ⟨hi₀, hi₁⟩ := (raw x).large hh.1 hh.2 i hi
      have hf : Continuous (fun b ↦ 1 / (1 + (i : ℝ) + (π b i : ℝ))) :=
        continuous_const.div (continuous_const.add (hc i)) (fun b ↦ by
          change 1 + (i : ℝ) + (π b i : ℝ) ≠ 0
          positivity)
      filter_upwards [((hc 0).tendsto (base x)).eventually (gt_mem_nhds hi₀),
        (hf.tendsto (base x)).eventually (lt_mem_nhds (hp.trans_le hi₁))] with _ h h'
      exact ⟨h, le_of_lt h'⟩
    have hm : ∀ᶠ b in 𝓝 (base x), ∀ i ∈ A, ∀ j ∈ A, i < j → (π b i : ℝ) < j := by
      refine (eventually_all_finite hA).mpr fun i hi ↦
        (eventually_all_finite hA).mpr fun j hj ↦ ?_
      by_cases hij : i < j
      · have h := (raw x).pair hh.1 hh.2 i j hij hi hj
        filter_upwards [((hc i).tendsto (base x)).eventually (gt_mem_nhds h)] with _ h' _
        exact h'
      exact Eventually.of_forall fun _ h ↦ (hij h).elim
    filter_upwards [hb, hl, hm] with b h h' h''
    exact ⟨h, fun _ _ ↦ h', fun _ _ i j hij hi hj ↦ h'' i hi j hj hij⟩
  filter_upwards [hb] with b h
  exact ⟨h, fun h₀ h₁ ↦ (hh ⟨h₀, h₁⟩).elim, fun h₀ h₁ ↦ (hh ⟨h₀, h₁⟩).elim⟩

end TopologyByExample.GateSpace.Motion
