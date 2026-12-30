/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StarUltrafilters.Example
public import TopologyByExample.Theorems.StarUltrafilters.Invariants

/-!
# Compactification, dimension and sizes for the Fort space target

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

theorem strongly_zero_dimensional : StronglyZeroDimensionalSpace Example :=
  Full.strong (realize code) (inducing code) firstScale.bound_infinite
    (mk_target.le.trans firstScale.stage_le_bound)

theorem compactification :
    ∃ H : StoneCech Example ≃ₜ Target × (firstScale.Column → Bool),
      ∀ x, H (stoneCechUnit x) = eval code x :=
  Full.stone_cech (realize code) (inducing code) firstScale.bound_infinite
    (mk_target.le.trans firstScale.stage_le_bound)

theorem mk_gdelta {S : Set Example} (ho : IsGδ S) (hs : S.Nonempty) :
    #S = 2 ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ℵ₁)) := by
  obtain ⟨U, hu, rfl⟩ := isGδ_iff_eq_iInter_nat.mp ho
  exact mk_inter code (mk_le_aleph0.trans firstScale.bound_infinite) U hu hs

end

end TopologyByExample.StarUltrafilters
