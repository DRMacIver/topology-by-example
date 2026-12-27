/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeightedSubsetConeDimension
public import TopologyByExample.Spaces.WeightedSubsetConeEndpoints
public import TopologyByExample.Spaces.WeightedSubsetConeFixed
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.PseudoUnstableLocus
import Mathlib.Tactic.NormNum

/-!
# Two weighted subset cones of the pseudo-arc

The two contractible metric continua have the fixed-point property and
dimension greater than one. They agree on the open region of strictly
positive heights. Adding the interval changes pseudo-instability there
even though it preserves homotopic instability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.PseudoArcSubsetCone

open WeightedSubsetCone UnstablePoint

attribute [local instance] PseudoArcConstruction.totallyPathDisconnectedSpace

/-- The same basepoint is used in both spaces. -/
def base : PseudoArcConstruction.Space := Classical.arbitrary _

/-- The weighted subset cone of the pseudo-arc. -/
abbrev Bare := Space base 0

/-- The same cone with a unit interval attached below the basepoint. -/
abbrev Extended := Space base (-1)

private theorem neg : (-1 : ℝ) < 0 := by norm_num

namespace Bare

theorem nonempty : Nonempty Bare := ⟨spine base 0 ⟨le_rfl, zero_le_one⟩⟩

theorem nontrivial : Nontrivial Bare := WeightedSubsetCone.nontrivial base zero_lt_one

theorem compact : CompactSpace Bare := compactSpace base _

theorem metrizable : MetrizableSpace Bare := inferInstance

theorem contractible : ContractibleSpace Bare := WeightedSubsetCone.contractible base zero_le_one

theorem not_locallyConnected : ¬ LocallyConnectedSpace Bare :=
  WeightedSubsetCone.not_locallyConnected base le_rfl

theorem not_dimAtMostOne : ¬ DimAtMostOneSpace Bare :=
  WeightedSubsetCone.not_dimAtMostOne base le_rfl

theorem fixedPointProperty : FixedPointProperty Bare :=
  WeightedSubsetCone.fixedPointProperty base zero_le_one

/-- The pseudo-unstable locus is exactly the open complement of the apex. -/
theorem pseudoLocus : {x : Bare | PseudoAvoids {x}} = {x | height x < 1} :=
  Set.ext fun _ ↦ pseudoAvoids_iff

theorem isGδ_pseudoLocus : IsGδ {x : Bare | PseudoAvoids {x}} := by
  rw [pseudoLocus]
  exact (isOpen_lt continuous_height continuous_const).isGδ

/-- Interior spine points are pseudo-unstable but cannot be omitted by small homotopies. -/
theorem spine_contrast {s : ℝ} (hs : 0 < s) (ht : s < 1) :
    PseudoAvoids {spine base s ⟨hs.le, ht.le⟩} ∧ ¬ SmallPushes (spine base s ⟨hs.le, ht.le⟩) :=
  ⟨pseudoAvoids_point base hs.le ht, not_smallPushes base hs ht⟩

theorem homotopyLocus : {x : Bare | SmallPushes x} = {x | IsInitial x} :=
  Set.ext fun _ ↦ smallPushes_iff le_rfl

end Bare

namespace Extended

theorem nonempty : Nonempty Extended := ⟨spine base 0 ⟨neg.le, zero_le_one⟩⟩

theorem nontrivial : Nontrivial Extended :=
  WeightedSubsetCone.nontrivial base (neg.trans zero_lt_one)

theorem compact : CompactSpace Extended := compactSpace base _

theorem metrizable : MetrizableSpace Extended := inferInstance

theorem contractible : ContractibleSpace Extended :=
  WeightedSubsetCone.contractible base (neg.le.trans zero_le_one)

theorem not_locallyConnected : ¬ LocallyConnectedSpace Extended :=
  WeightedSubsetCone.not_locallyConnected base neg.le

theorem not_dimAtMostOne : ¬ DimAtMostOneSpace Extended :=
  WeightedSubsetCone.not_dimAtMostOne base neg.le

theorem fixedPointProperty : FixedPointProperty Extended :=
  WeightedSubsetCone.fixedPointProperty base (neg.le.trans zero_le_one)

theorem isGδ_pseudoLocus : IsGδ {x : Extended | PseudoAvoids {x}} := by
  have := compact
  exact isGδ_pseudoAvoids _

/-- On the extended spine the only pseudo-unstable point is its lower endpoint. -/
theorem pseudoSpine {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) :
    PseudoAvoids {spine base s hs} ↔ s = -1 :=
  pseudoAvoids_spine_iff base neg hs

theorem homotopyLocus : {x : Extended | SmallPushes x} = {x | IsInitial x} :=
  Set.ext fun _ ↦ smallPushes_iff neg.le

end Extended

/-- The two positive parts agree as open subspaces, with opposite
pseudo-instability behaviour at each interior point of the positive spine. -/
theorem contrast {s : ℝ} (hs : 0 < s) (ht : s < 1) :
    ∃ e : upper base 0 ≃ₜ upper base (-1), IsOpen (upper base 0) ∧
      IsOpen (upper base (-1)) ∧ PseudoAvoids {spine base s ⟨hs.le, ht.le⟩} ∧
      ¬ PseudoAvoids {(e ⟨spine base s ⟨hs.le, ht.le⟩, hs⟩).val} :=
  ⟨upperHomeomorph base le_rfl neg.le, isOpen_upper base _, isOpen_upper base _,
    pseudoAvoids_point base hs.le ht, not_pseudoAvoids base neg (neg.trans hs) ht⟩

end TopologyByExample.PseudoArcSubsetCone
