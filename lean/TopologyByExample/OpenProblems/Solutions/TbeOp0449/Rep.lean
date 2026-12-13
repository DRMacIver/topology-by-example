/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Limits
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Support
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rows

/-!
# Matrices of the two transforms

We record the exact representation of each coordinate by a finite sum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

variable {η : Bool → ℕ}

/-- A finite-row presentation of a map on pointwise function spaces. -/
structure Rep (d : Bool → R → R) (δ η : Bool → ℕ) where
  /-- The underlying function. -/
  T : CpSpace (Sky d δ) → CpSpace (Sky d η)
  /-- The coefficient rows. -/
  a : Sky d η → Sky d δ →₀ ℝ
  /-- The evaluation formula. -/
  ha : ∀ (f : CpSpace (Sky d δ)) y,
    (T f).val y = ∑ x ∈ (a y).support, a y x * f.val x

/-- All physical indices, including an unpaired leading segment. -/
def line (δ : Bool → ℕ) (b : Bool) (r : R) (m : ℕ) : Sky d δ := node b m r

theorem injective_line (b : Bool) (r : R) : Injective (line (d := d) δ b r) := by
  intro i j h
  exact (node.inj h).2.1

/-- A row has no support on the opposite branch at the specified label. -/
def Separate (T : Rep d δ η) (r : R) : Prop :=
  ∀ b n m, node (!b) m r ∉ (T.a (node b n r)).support

/-- A two-step path returning to a given branch and label stayed there throughout. -/
def Feedback (T : Rep d δ η) (S : Rep d η δ) (r : R) : Prop :=
  ∀ b n x, x ∈ (T.a (node b n r)).support →
    ∀ m, node b m r ∈ (S.a x).support → x ∈ range (line δ b r)

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
