/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Order
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Request
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Row

/-!
# The recursion step and its semantic interpretation

The relation defining the next row uses only sets of the ground model.
On a prefix satisfying the order axioms, this relation asserts exactly
that the proposed row is the comparison table for a suitable ultrafilter
name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

variable {R : Requirement.{u}}

/-- A candidate row is induced by an allowed ultrafilter name and a complete table
of tree names. The order is computed just from the earlier rows. -/
def Step (C : Plan V) (R : Requirement.{u}) (Z d m j f y : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, R.Allowed V Z d (C.pool j) (C.rel f j) j U ∧ ∃ X ∈ V,
    Indexes V m (C.pool j) (C.rel f j) U X ∧ y = row V (C.pool j) (C.rel f j) X

/-- The recursion step is definable in the ground model. -/
theorem step_def (C : Plan V) (R : Requirement.{u}) (hZ : Z ∈ V) (hd : d ∈ V) (hm : m ∈ V) :
    Definable3 V (C.Step R Z d m) := by
  unfold Step
  bookdef [C.pool_def, C.pool_internal, C.rel_def, C.rel_internal, R.allowed_def hZ hd,
    indexes_def (V := V), row_def (V := V)]
  refine ⟨fun _ hρ ↦ row_mem (C.pool_mem (hρ 2)) (C.rel_mem (hρ 3) (hρ 2)) (hρ 0), ?_⟩
  refine Def4.app (row_def (V := V)) (.var 0) ?_ ?_ (.var 1) <;>
    zfdef [C.pool_def, C.pool_internal, C.rel_def, C.rel_internal]

/-- Only agreement below this stage is required. -/
theorem step_congr (C : Plan V) (h : ∀ k ∈ j, apply f k = apply g k) :
    C.Step R Z d m j f y ↔ C.Step R Z d m j g y := by
  unfold Step
  rw [C.rel_congr h]

/-- A fixed set large enough to contain every comparison row. -/
def rows (C : Plan V) := powersetIn V (triples V C.reservoir)

/-- The range bound belongs to the ground model. -/
theorem rows_mem (C : Plan V) : C.rows ∈ V :=
  powersetIn_mem (triples_mem C.reservoir_mem)

/-- The range bound is nonempty. -/
theorem rows_empty (C : Plan V) : ∅ ∈ C.rows :=
  (mem_powersetIn (triples_mem C.reservoir_mem)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩

/-- Every comparison row lies in the fixed range bound. -/
theorem row_mem_rows (C : Plan V) (hj : j ∈ V) (hf : f ∈ V) (hX : X ∈ V) :
    row V (C.pool j) (C.rel f j) X ∈ C.rows := by
  refine (mem_powersetIn (triples_mem C.reservoir_mem)).mpr
    ⟨row_mem (C.pool_mem hj) (C.rel_mem hf hj) hX, ?_⟩
  intro z hz
  obtain ⟨p, hp, a, ha, b, hb, rfl, -⟩ := mem_row.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset hp, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩

section Semantics

variable {M : CTM.{u}} {C : Plan M.carrier}

/-- The parameters of the scheduled requests are internal and the slots are prefix names. -/
structure Schedule (C : Plan M.carrier) (Z d : ZFSet.{u}) : Prop where
  param : Z ∈ M.carrier
  slots : d ∈ M.carrier
  names : ∀ j ∈ C.κ, IsName (C.pool j) (apply d j)

/-- The scheduled name at the given coordinate. -/
theorem Schedule.name (S : C.Schedule Z d) (J : C.Iter f j) (hj : j ∈ C.κ) :
    Name J.poset (apply d j) := ⟨apply_mem S.slots J.mem, S.names j hj⟩

/-- The semantic property of the next row, relative to the prefix iteration. -/
def Iter.Next (J : C.Iter f j) (R : Requirement.{u}) (Z d m y : ZFSet.{u}) : Prop :=
  ∃ U X, R.Serves J.poset Z d j U ∧ Table J.poset m U X ∧ y = row M.carrier J.poset.P J.poset.le X

/-- The definable step and the semantic condition coincide on valid prefixes. -/
theorem Iter.step_iff (J : C.Iter f j) (S : C.Schedule Z d) (hm : Numbering M.carrier m)
    (hj : j ∈ C.κ) : C.Step R Z d m j f y ↔ J.Next R Z d m y := by
  constructor
  · rintro ⟨U, hU, hallow, X, hX, hidx, he⟩
    have hserves := (Requirement.allowed_iff (R := R) rfl S.param J.mem (S.name J hj) hU).mp hallow
    exact ⟨U, X, hserves, ⟨rfl, hm, hserves.toFanName, hX, hidx⟩, he⟩
  rintro ⟨U, X, hs, ht, he⟩
  exact ⟨U, hs.mem, (Requirement.allowed_iff rfl S.param J.mem (S.name J hj) hs.mem).mpr hs,
    X, ht.mem, ht.indexes, he⟩

end Semantics

end Plan

end TopologyByExample.Forcing.CaptureIteration
