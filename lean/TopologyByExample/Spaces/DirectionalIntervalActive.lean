/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalControls
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Order.Filter.Finite

/-!
# Applying the sector tests at positive times

The tests have successive cutoffs converging to zero. Their supports are
closed and locally finite on the positive-time part of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X] {f : X → Point}

/-- Positive time together with a point of the original domain. -/
abbrev Stage (X : Type*) := Ioi (0 : ℝ) × X

namespace Control

/-- Distinct indices for the countable collection of sector constraints. -/
def number (t : Control f) : ℕ := (Countable.exists_injective_nat (Control f)).choose t

/-- Every constraint applies near the start of a homotopy. -/
def threshold (t : Control f) := 1 / (number t + 1 : ℝ)

theorem threshold_pos (t : Control f) : 0 < threshold t :=
  one_div_pos.mpr (Nat.cast_add_one_pos _)

/-- At each strictly positive time, only finitely many tests remain. -/
theorem finite_above (f : X → Point) {s : ℝ} (hs : 0 < s) :
    {t : Control f | s ≤ threshold t}.Finite := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / s)
  have hi : Function.Injective (number (f := f)) :=
    (Countable.exists_injective_nat (Control f)).choose_spec
  refine ((finite_Iio n).preimage hi.injOn).subset ?_
  intro t ht
  have h := (le_div_iff₀ (Nat.cast_add_one_pos (number t) : (0 : ℝ) < _)).mp
    (show s ≤ 1 / (number t + 1 : ℝ) from ht)
  have h' := (le_div_iff₀ hs).mpr ((mul_comm _ _).le.trans h)
  exact Nat.cast_lt (α := ℝ) |>.mp ((lt_add_one (number t : ℝ)).trans_le (h'.trans hn.le))

/-- The tests which constrain a given point at a given time. -/
def active (f : X → Point) (z : Stage X) : Set (Control f) :=
  {t | z.1.val ≤ threshold t ∧ z.2 ∈ closure t.base.val}

theorem finite_active (f : X → Point) (z : Stage X) : (active f z).Finite :=
  (finite_above f z.1.property).subset fun _ h ↦ h.1

/-- The locus where a given constraint applies is closed at positive times. -/
theorem closed_active (t : Control f) : IsClosed {z : Stage X | t ∈ active f z} :=
  (isClosed_le (continuous_subtypeVal.comp continuous_fst) continuous_const).inter
    (isClosed_closure.preimage continuous_snd)

/-- Locally, nearby points can only lose constraints. -/
theorem eventually_subset (f : X → Point) (z : Stage X) :
    ∀ᶠ w in 𝓝 z, active f w ⊆ active f z := by
  let s := z.1.val / 2
  have hs : 0 < s := half_pos z.1.property
  have h₁ : ∀ᶠ w : Stage X in 𝓝 z, s < w.1.val :=
    ((isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).eventually_mem
      (show z ∈ {w : Stage X | s < w.1.val} from half_lt_self z.1.property))
  let T := {t : Control f | s ≤ threshold t} \ active f z
  have ht : T.Finite := (finite_above f hs).sdiff
  have h₂ : ∀ᶠ w in 𝓝 z, ∀ t ∈ T, t ∉ active f w :=
    (eventually_all_finite ht).mpr fun t h ↦
      (closed_active t).isOpen_compl.eventually_mem h.2
  filter_upwards [h₁, h₂] with w hw hn
  intro t htw
  by_contra htz
  exact hn t ⟨hw.le.trans htw.1, htz⟩ htw

end Control

end TopologyByExample.DirectionalInterval
