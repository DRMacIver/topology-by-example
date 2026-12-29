/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Tests
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Ultrafilter limits in a Boolean cube

Take the product of copies of the two-element field indexed by all labellings
of a base set. Each base point determines an evaluation vector.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

/-- The ambient compact Boolean group. -/
abbrev Cube (B : Type) := (B → Bit) → Bit

variable {B : Type}

/-- Evaluation at a base point, regarded as an element of the cube. -/
def ev (b : B) : Cube B := fun a ↦ a b

/-- The limit at an ultrafilter exists by compactness. -/
def ulim (p : Ultrafilter ℕ) (s : ℕ → Cube B) : Cube B :=
  (p.map s).lim

theorem tendsto_ulim (p : Ultrafilter ℕ) (s : ℕ → Cube B) :
    Tendsto s (p : Filter ℕ) (𝓝 (ulim p s)) :=
  (p.map s).le_nhds_lim

/-- Eventual equality at a single coordinate. -/
theorem ulim_coord (p : Ultrafilter ℕ) (s : ℕ → Cube B) (a : B → Bit) :
    ∀ᶠ n in (p : Filter ℕ), s n a = ulim p s a := by
  have ht := tendsto_pi_nhds.mp (tendsto_ulim p s) a
  rw [nhds_discrete] at ht
  exact tendsto_pure.mp ht

theorem ulim_of_eq {p : Ultrafilter ℕ} {s : ℕ → Cube B} {x : Cube B}
    (h : ∀ᶠ n in (p : Filter ℕ), s n = x) : ulim p s = x :=
  tendsto_nhds_unique (tendsto_ulim p s) (tendsto_const_nhds.congr' (h.mono fun _ hn ↦ hn.symm))

theorem ulim_add (p : Ultrafilter ℕ) (s t : ℕ → Cube B) :
    ulim p (s + t) = ulim p s + ulim p t := by
  funext a
  obtain ⟨n, hn, hs, ht⟩ :=
    ((ulim_coord p (s + t) a).and ((ulim_coord p s a).and (ulim_coord p t a))).exists
  rw [← hn, Pi.add_apply, Pi.add_apply, Pi.add_apply, hs, ht]

theorem ulim_smul (p : Ultrafilter ℕ) (s : ℕ → Cube B) (c : Bit) :
    ulim p (c • s) = c • ulim p s := by
  funext a
  obtain ⟨n, hn, hs⟩ := ((ulim_coord p (c • s) a).and (ulim_coord p s a)).exists
  rw [← hn, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, hs]

/-- A sequence in the cube with coordinatewise limit zero. -/
def Null (p : Ultrafilter ℕ) (s : ℕ → Cube B) : Prop :=
  ∀ a, ∀ᶠ n in (p : Filter ℕ), s n a = 0

open Submodule

theorem null_span {p : Ultrafilter ℕ} {S : Set (ℕ → Cube B)}
    (h : ∀ s ∈ S, Null p s) {s : ℕ → Cube B} (hs : s ∈ span Bit S) :
    Null p s := by
  induction hs using span_induction with
  | mem x hx => exact h x hx
  | zero => exact fun _ ↦ .of_forall fun _ ↦ rfl
  | add s t _ _ hs ht =>
    intro a
    filter_upwards [hs a, ht a] with n hsn htn
    simp [hsn, htn]
  | smul c s _ hs =>
    intro a
    filter_upwards [hs a] with n hsn
    simp [hsn]

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
