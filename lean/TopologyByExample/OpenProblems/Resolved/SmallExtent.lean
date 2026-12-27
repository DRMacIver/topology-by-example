/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.StrictExtent
import TopologyByExample.Spaces.IrresolvableRationals
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.TypeStar

/-!
# The closed discrete bound in the catalogue version of TBE-OP-2993

The catalogue compares the size of each closed discrete subset with
each nonempty open set by a non-strict inequality. Countable crowded
regular irresolvable spaces witness failure of this assertion. The
question in SPM Bulletin 18, Section 2.10, uses the least successor
cardinal omitted by closed discrete subsets, which is a stronger
hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SmallExtent

open SpmAndArxivSurveys IrresolvableRationals Cardinals

/-- The original condition is exactly the non-strict inequality with the floored extent. -/
theorem non_strict_iff {X : Type} [TopologicalSpace X] :
    (∀ U : Set X, IsOpen U → U.Nonempty →
      ℵ₀ ≤ #U ∧ (∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ #U)) ↔
    (∀ U : Set X, IsOpen U → U.Nonempty → extent X ≤ #U) := by
  constructor
  · intro h U ho hn
    obtain ⟨hk, hd⟩ := h U ho hn
    exact (extent_le_iff hk).mpr hd
  intro h U ho hn
  exact ⟨(aleph0_le_extent X).trans (h U ho hn), fun _ hc hd ↦
    (mk_le_extent hc hd).trans (h U ho hn)⟩

/-- The non-strict version would imply the published version. -/
theorem strict_of_non_strict (h : SpmJuhaszSoukupSzentmiklossyRegularOmegaResolvable) :
    StrictExtent.omegaResolvableAboveExtent :=
  fun X _ _ hu ↦ h X (non_strict_iff.mpr fun U ho hn ↦ (hu U ho hn).le)

/-- The non-strict cardinal comparisons in TBE-OP-2993 hold in a countable
crowded regular irresolvable space. -/
theorem not_op2993 : ¬ SpmJuhaszSoukupSzentmiklossyRegularOmegaResolvable := by
  intro h
  have he (U : Set Space) (ho : IsOpen U) (hn : U.Nonempty) :
      ℵ₀ ≤ #U ∧ (∀ D : Set Space, IsClosed D → IsDiscrete D → #D ≤ #U) := by
    have : Infinite U := (infinite_open U ho hn).to_subtype
    exact ⟨aleph0_le_mk U, fun D _ _ ↦ mk_le_aleph0.trans (aleph0_le_mk U)⟩
  obtain ⟨D, hd, hp⟩ := h Space he
  exact not_resolvable ⟨D 0, D 1, hd 0, hd 1, hp zero_ne_one⟩

assert_standard_axioms not_op2993

end TopologyByExample.OpenProblems.Resolved.SmallExtent
