/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KatetovGolomb
public import TopologyByExample.Theorems.SparseTwin024
import TopologyByExample.Theorems.ClosureBox
import TopologyByExample.Theorems.QuasiHClosedProducts
import TopologyByExample.Theorems.StarCoverImages

/-!
# A superconnected H-closed space containing βℕ

Take continuum many copies of the Katětov extension of the joined
Golomb sheets. The coordinates encode membership in any ultrafilter
on ℕ, and a single projection obstructs strong star-Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.KatetovGolombPower

/-- The power indexed by subsets of the natural numbers. -/
abbrev Space := Set ℕ → KatetovExtension GolombSheets.Space

theorem nontrivial : Nontrivial Space := by
  have := GolombSheets.extension_nontrivial
  infer_instance

theorem nonempty : Nonempty Space := by
  have := nontrivial
  infer_instance

/-- H-closedness passes to the whole power. -/
theorem hClosed : HClosedSpace Space :=
  ⟨inferInstance, QuasiHClosedSpace.pi fun _ ↦ KatetovExtension.quasiHClosed⟩

/-- Superconnectedness also passes to the power. -/
theorem superconnected : SuperconnectedSpace Space := by
  have : SuperconnectedSpace (KatetovExtension GolombSheets.Space) :=
    KatetovExtension.superconnected
  exact SuperconnectedSpace.pi

/-- The choice between two distinct coordinate values encodes membership. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  obtain ⟨a, b, hab⟩ := GolombSheets.extension_nontrivial.exists_pair_ne
  exact containsBetaNat_pi hab

/-- A single projection onto the factor rules out countable point selections. -/
theorem not_stronglyStarLindelof : ¬StarCover.StronglyStarLindelof Space := by
  intro h
  exact GolombSheets.extension_not_stronglyStarLindelof
    (StarCover.PointStar.image h (continuous_apply ∅) fun x ↦ ⟨fun _ ↦ x, rfl⟩)

end TopologyByExample.KatetovGolombPower
