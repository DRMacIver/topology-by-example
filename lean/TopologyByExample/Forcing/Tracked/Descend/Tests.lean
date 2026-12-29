/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Descend.Lower
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The two tests for the first forcing

A decision table relates pairs of points to conditions. One test asks
for a refinement deciding enough pairs for adherence at the missing
ultrafilter throughout a fibre. The other asks for enough decisions
at a single terminal point for all indices of the condition itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tracked.Descend

open TransitiveModel FarRelationRows CompactPoints

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}}
  {R k z p a D : ZFSet.{u}}

/-- The pairs decided by s, restricted to indices in the closure of r,
meet all neighbourhoods of the missing ultrafilter along the fibre at b. -/
def Witness (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (R k z p D r s b : ZFSet.{u}) : Prop :=
  ∃ E ∈ powersetIn V (ZFSet.prod T.X (aleph1In V)),
    (∀ u ∈ E, ZFSet.pair u s ∈ D) ∧
      ∀ x ∈ T.X, T.At p b x → Approaches V T R k z E x r

/-- The table admits a witness at some height below the current condition. -/
def Extendible (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (R k z p D r : ZFSet.{u}) : Prop :=
  ∃ s ∈ closers V (aleph1In V) R k z, CloserLe V R k s r ∧
    ∃ b ∈ aleph1In V, Witness V T R k z p D r s b

/-- There is a terminal point over the specified projection with a
whole vertical section in the closure of the pairs decided by s. -/
def Section (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (R k p a D s : ZFSet.{u}) : Prop :=
  ∃ x ∈ T.X, T.At p a x ∧ ∃ E ∈ powersetIn V (ZFSet.prod T.X (aleph1In V)),
    (∀ u ∈ E, ZFSet.pair u s ∈ D) ∧ ∀ ξ ∈ s, JointAdh V T R k E x ξ

theorem definable_witness (hT : T.Internal V) (S : PointList V R k)
    (hz : z ∈ V) (hp : p ∈ V) (hD : D ∈ V) : Definable3 V (Witness V T R k z p D) := by
  have := hT.b_mem
  have := hT.x_mem
  have := hT.tails_mem
  have := S.filt_mem
  have := realsIn_mem (V := V)
  have := aleph1In_mem (M := V)
  have := powersetIn_mem (prod_mem hT.x_mem aleph1In_mem)
  have dh : Definable2 V fun c ξ ↦ Adh V R k c (fun A ↦ ZFSet.pair ξ A ∈ k) := S.definable_adh
  unfold Witness Space.At Approaches In
  zfdef [dh, definable_around S.toFarRel hz]

theorem definable_extendible (hT : T.Internal V) (S : PointList V R k)
    (hz : z ∈ V) (hp : p ∈ V) (hD : D ∈ V) : Definable1 V (Extendible V T R k z p D) := by
  have := aleph1In_mem (M := V)
  have := S.closers_mem hz
  unfold Extendible
  zfdef [S.definable_condLe, definable_witness hT S hz hp hD]

theorem definable_section (hT : T.Internal V) (S : PointList V R k)
    (hp : p ∈ V) (ha : a ∈ V) (hD : D ∈ V) : Definable1 V (Section V T R k p a D) := by
  have := hT.b_mem
  have := hT.x_mem
  have := hT.tails_mem
  have := S.filt_mem
  have := realsIn_mem (V := V)
  have := aleph1In_mem (M := V)
  have := powersetIn_mem (prod_mem hT.x_mem aleph1In_mem)
  unfold Section Space.At JointAdh In
  zfdef [definable_inside S]

end TopologyByExample.Forcing.Tracked.Descend
