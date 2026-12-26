/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.FanNumbers
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanOutcome
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Rows

/-!
# The Q-set profiles with Souslin's hypothesis and small meagre covering

Any system of fans at the ordinary requests gives a large bounding
number. The other cardinal consequences follow from the Q-set and the
small covering, leaving the splitting number as a parameter. Constant
fans solving the joint formula give the large splitting number, the
Q-set and the failure of Borel's conjecture simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureFormula UniverseProfile

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {S X A : ZFSet.{u}} {R : FanTask.{u}}

/-- A large bounding number, a small cover by meagre sets, a Q-set, the failure of Borel's
conjecture and Souslin's hypothesis determine every value but that of the splitting number. -/
theorem profile_holds (hb : ¬ BoundingNumberEqAleph1In W) (s : Bool)
    (hs : s ↔ SplittingNumberEqAleph1In W) (hcov : MeagreCoveringEqAleph1In W)
    (hQ : ExistsQSetIn W) (hB : ¬ BorelIn W) (hT : ¬ ExistsBinarySouslinTreeIn W) :
    (withQSet s true true false true false false true).Holds W := by
  have hc := mt chIn_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hp := hQ.powerAleph1EqContinuumIn
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have ht := CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov
  have hm : ¬ MartinAxiomAleph1In W := fun h ↦
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In h ht
  constructor <;> simp [withQSet, withTree, *]

namespace FanRuns

/-- The common profile, allowing either value of the splitting number. -/
theorem holds (h : FanRuns V W R) (s : Bool) (hs : s ↔ SplittingNumberEqAleph1In W)
    (hcov : MeagreCoveringEqAleph1In W) (hQ : ExistsQSetIn W) (hB : ¬ BorelIn W)
    (hT : ¬ ExistsBinarySouslinTreeIn W) :
    (withQSet s true true false true false false true).Holds W :=
  profile_holds h.not_bounding s hs hcov hQ hB hT

/-- The profile with large splitting number from the ordinary constant-filter tasks. -/
theorem holds_constant (D : Data V S X A) (P : CreatureQSet.Params V)
    (h : FanRuns V W (ConstantStage graph (D.token (D.graphs P))))
    (hcov : MeagreCoveringEqAleph1In W) (hT : ¬ ExistsBinarySouslinTreeIn W) :
    (withQSet false true true false true false false true).Holds W :=
  h.holds false (by simp [h.not_splitting]) hcov (h.qset D P) (h.not_borel D) hT

end FanRuns

end TopologyByExample.Forcing.CaptureWide
