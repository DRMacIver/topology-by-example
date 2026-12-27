/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermCollectionwise
public import TopologyByExample.Spaces.PointwisePermCountableCovers
public import TopologyByExample.Spaces.PointwisePermDetermining
public import TopologyByExample.Spaces.PointwisePermEquivalences
public import TopologyByExample.Spaces.PointwisePermIdentifications
public import TopologyByExample.Spaces.PointwisePermMeta
public import TopologyByExample.Spaces.PointwisePermProfiles
public import TopologyByExample.Spaces.PointwisePermUltranormal

/-!
# Pointwise permutation group examples

The groups with finite support, countable support and unrestricted
support give concrete examples on the natural numbers and reals.
The ground sets are used with their discrete topologies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal

theorem finite_naturals : Countable (finitary ℕ).I :=
  inferInstanceAs (Countable ℕ)

theorem full_naturals : Countable (symmetric ℕ).I :=
  inferInstanceAs (Countable ℕ)

theorem finite_reals : #(finitary ℝ).I = 𝔠 := mk_real

theorem restricted_reals : #(restricted ℝ).I = 𝔠 := mk_real

theorem full_reals : #(symmetric ℝ).I = 𝔠 := mk_real

end TopologyByExample.PointwisePerm
