/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupports
public import TopologyByExample.Spaces.TightSigma.Sequences
public import Mathlib.Algebra.Ring.BooleanRing

/-!
# Sequences in the space of ranked supports

The characteristic functions of supports lie in the Σ-product of copies
of the two-element group, with zero at the empty support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set

namespace TopologyByExample.RankedSupports

/-- Interpreting the coordinates as elements of the two-element group. -/
theorem countable_support_code (a : Label) : (support (code a)).Countable := by
  refine (countable_supp a).mono fun i hi ↦ (code_true a i).mp ?_
  exact Bool.eq_true_of_not_eq_false hi

/-- Ranked supports form a subspace of a Σ-product of second countable groups. -/
theorem frechet : FrechetUrysohnSpace Space :=
  TightSigma.frechet_of_support fun _ ⟨a, _, h⟩ ↦ h ▸ countable_support_code a

/-- A countable family of sequences involves only countably many coordinates. -/
theorem alphaOne : Alpha.Space .one Space :=
  TightSigma.alpha_of_support fun _ ⟨a, _, h⟩ ↦ h ▸ countable_support_code a

end TopologyByExample.RankedSupports
