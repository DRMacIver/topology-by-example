/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.LastProjection
public import TopologyByExample.Forcing.Capture.Steps.Branch.Mixing
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Successor

/-!
# Reading the last region in the quotient by a generic prefix

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

/-- The last iteration row is the comparison table for a tree. -/
structure Link (I : C.Iter f (insert j j)) (U X : ZFSet.{u}) : Prop where
  /-- The table supplies a name at each index pair. -/
  table : Table I.prev.poset U X
  /-- The comparisons are those computed from these names. -/
  eq : apply f j = row M.carrier I.prev.poset.P I.prev.poset.le X true

/-- Read the last region, using the full tree for an absent coordinate. -/
def lastRegion (M : CTM.{u}) (G : Set ZFSet.{u}) (X j p : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if j ∈ dom p then val G (apply X (apply p j)) else nodes (aleph1In M.carrier)

/-- Reading a supported coordinate. -/
theorem last_of_mem (h : j ∈ dom p) :
    lastRegion M G X j p = val G (apply X (apply p j)) := by rw [lastRegion, ite_eq_left h]

/-- Reading an absent coordinate. -/
theorem last_of_notMem (h : j ∉ dom p) :
    lastRegion M G X j p = nodes (aleph1In M.carrier) := by rw [lastRegion, ite_eq_right h]

/-- Reading an explicitly given last entry. -/
theorem last_push (hp : C.Valid j p) (hj : j ∈ C.κ) (he : e ∈ entries M.carrier true) :
    lastRegion M G X j (push j p e) = val G (apply X e) := by
  rw [last_of_mem push_dom, push_apply hp hj he]

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

/-- The tree over the prefix generic. -/
abbrev system (hg : IsGeneric I.prev.poset G) := B.table.tree.system hg

/-- The system of projection maps in the prefix extension. -/
abbrev levels (hg : IsGeneric I.prev.poset G) := (B.system hg).levels

/-- The guide record at the given index in the prefix extension. -/
abbrev guide (hg : IsGeneric I.prev.poset G) (n : ZFSet.{u}) := B.table.tree.guide hg n

/-- Uniform quotient presentation specialized to this system. -/
theorem lastMap (hg : IsGeneric I.prev.poset G) : LastMap I X hg (B.system hg).poset where
  names := ⟨B.table.mem, fun _ he ↦ B.table.name he⟩
  eq := B.eq
  le _ _ := le_order (B.levels hg)
  condition _ := B.table.condition hg
  entry _ := B.table.entry hg

/-- Every iteration condition has a last region in each prefix extension. -/
theorem region_mem (hg : IsGeneric I.prev.poset G) (hp : C.Valid (insert j j) p) :
    lastRegion M G X j p ∈ (B.system hg).poset.P :=
  (B.lastMap hg).mem hp

include B

/-- A comparison belongs to the row only if the regions are included. -/
theorem test_of_mem (hg : IsGeneric I.prev.poset G) (hp : p ∈ G)
    (he : e ∈ entries M.carrier true) (he' : e' ∈ entries M.carrier true)
    (h : Test f j p e e') : val G (apply X e) ⊆ val G (apply X e') := by
  rw [Test, B.eq] at h
  exact (B.table.row_iff (hg.subset hp) he he').mp h G hg hp

/-- Inclusion is reflected at some condition of the prefix generic. -/
theorem exists_test (hg : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier true)
    (he' : e' ∈ entries M.carrier true) (h : val G (apply X e) ⊆ val G (apply X e')) :
    ∃ p ∈ G, Test f j p e e' := by
  obtain ⟨p, hp, ht⟩ := (B.table.row_truth hg he he').mp h
  exact ⟨p, hp, by rw [Test, B.eq]; exact ht⟩

/-- The map from the quotient preserves order. -/
theorem mono (hg : IsGeneric I.prev.poset G) (h : (I.quotient I.prev hg).Le p q) :
    (B.system hg).poset.Le (lastRegion M G X j p) (lastRegion M G X j q) :=
  (B.lastMap hg).mono h

end Link


end TopologyByExample.Forcing.CaptureBranch
