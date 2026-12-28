/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Dense
public import TopologyByExample.Forcing.CompactChains.Cells.Cluster
public import TopologyByExample.Forcing.CompactChains.Masters
public import TopologyByExample.Forcing.PointChains.Coding

/-!
# A coded compact point order

After recovering the listing and the original order, we can meet
a dense set in the coded order and at the same time constrain all
the newly mentioned points to belong to a prescribed cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals RowHitting ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K p D A t : ZFSet.{u}}

/-- The hypotheses on the list and levels for one compact point stage. -/
structure Prepared (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : Prop where
  setting : PointSetting V R k I
  points : PointList V R k
  levels : LevelClosed V R k I
  ch : CHIn V
  noFree : NoFree V R
  close : Close V R k I
  pointed : Pointed V R k I
  supplied : Supplied V R k I

/-- A coded copy of a prepared point order. -/
structure Presentation {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) where
  /-- The far relation. -/
  R : ZFSet.{u}
  /-- The list of points indexed by the countable ordinals. -/
  k : ZFSet.{u}
  /-- The decreasing family of levels, coded by pairs. -/
  I : ZFSet.{u}
  ready : Prepared V R k I
  /-- The coding of the prepared point order. -/
  coding : Coding Q ready.setting.poset

namespace Presentation

variable (U : Presentation Q)

/-- The map onto the point order. -/
abbrev π := U.coding.π

/-- The point setting of the original order. -/
abbrev S := U.ready.setting

theorem params (hK : Model V θ K) (hP : Q.P ∈ K) : Params V θ K U.R U.k U.I :=
  Cells.params hK U.S.poset.one_mem_P (U.coding.data hK hP).one

include U in
theorem chainMasters : ChainMasters Q :=
  U.coding.chainMasters
    (U.S.chainMasters U.ready.ch U.ready.noFree U.ready.close U.ready.pointed)

include U in
theorem proper : IsPicIn V Q ∧ TotallyProper V Q :=
  U.coding.proper (U.S.isPicIn U.ready.ch U.ready.close U.ready.noFree U.ready.supplied)
    (U.S.totallyProper U.ready.ch U.ready.close U.ready.noFree U.ready.supplied)

theorem move (hK : Model V θ K) (hP : Q.P ∈ K) (hp : p ∈ Q.P) (hpK : p ∈ K)
    (hD : D ∈ K) (hs : D ⊆ Q.P) (hd : Q.IsDense D)
    (hA : Usable V U.R U.k U.I K A) (ht : t ∈ labels V K) :
    ∃ q ∈ D, q ∈ K ∧ Q.Le q p ∧ ∀ η ∈ sup (apply U.π q),
      η ∉ sup (apply U.π p) → Cell V U.R U.k U.I K A t η := by
  obtain ⟨q, hq, hqK, hl, hc⟩ := (U.params hK hP).exists_dense_step U.S U.ready.ch
    (U.coding.data hK hP).order (U.coding.copy.map_mem hp) (U.coding.map_model hK hP hp hpK)
    (U.coding.image_model hK hP hD) ZFSet.sep_subset (fun q hq ↦ by
      obtain ⟨r, hr, hl⟩ := U.coding.image_dense hd q hq
      exact ⟨r, hr, (U.S.le_iff.mp hl).2.2⟩) hA ht
  obtain ⟨r, hr, hrK, rfl⟩ := U.coding.preimage hK hP hD hs hq hqK
  exact ⟨r, hr, hrK, (U.coding.copy.le_iff _ (hs hr) _ hp).mpr
    (U.S.le_iff.mpr ⟨U.coding.copy.map_mem (hs hr), U.coding.copy.map_mem hp, hl⟩), hc⟩

end Presentation

end TopologyByExample.Forcing.CompactPoints.Cells
