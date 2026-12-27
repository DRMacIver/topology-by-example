/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Theorems.OmegaResolvable
import Mathlib.Tactic.TypeStar

/-!
# Resolvability above the extent

SPM Bulletin 18, §2.10 asks whether a lower bound by the first omitted
successor cardinal suffices. Juhász, Soukup and Szentmiklóssy give an
affirmative answer in Theorem 3.1 of *Regular spaces of small extent are
ω-resolvable*. This is a formalisation target for the strict comparison.
The original non-strict statement is retained in `SpmAndArxivSurveys`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.StrictExtent

open Cardinals

/-- The question with the strict comparison of dispersion character and extent. -/
def omegaResolvableAboveExtent : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T3Space X],
    (∀ U : Set X, IsOpen U → U.Nonempty → extent X < #U) → OmegaResolvableSpace X

/-- A single infinite bound on closed discrete sets must lie below every nonempty open size. -/
theorem strict_iff {X : Type*} [TopologicalSpace X] :
    (∀ U : Set X, IsOpen U → U.Nonempty → extent X < #U) ↔
      ∃ κ : Cardinal, ℵ₀ ≤ κ ∧ (∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ) ∧
        ∀ U : Set X, IsOpen U → U.Nonempty → κ < #U := by
  constructor
  · exact fun h ↦ ⟨extent X, aleph0_le_extent X, fun _ hc hd ↦ mk_le_extent hc hd, h⟩
  rintro ⟨_, hk, hd, hu⟩ U ho hn
  exact ((extent_le_iff hk).mpr hd).trans_lt (hu U ho hn)

end TopologyByExample.OpenProblems.StrictExtent
