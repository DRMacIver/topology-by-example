/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Product
public import TopologyByExample.Theorems.LineBridges.Pieces
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# The fundamental group over an arbitrary path connected root

A chart about each bridge meets the other charts only in the old
space. Thus its crossing gives one independent generator, with no
local assumptions on the fundamental group of the old space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

open HalfLineBridges.Bands
open scoped Monoid.Coprod

variable [PathConnectedSpace Y]

/-- The open cover with separate two-sided attachments. -/
def two_sided : TwoSided D.Space (I × ℕ) := by
  choose A hnew hold hs using D.pieces
  let side (i : I × ℕ) (b : Bool) := bif b then (A i).right else (A i).left
  have hsc (P : Patch D.Space) : IsSimplyConnected P.set := by
    have := P.contractible
    exact inferInstanceAs (SimplyConnectedSpace P.set)
  refine ⟨range D.base, D.open_base.isOpen_range, isPathConnected_range D.open_base.continuous,
    fun i ↦ (A i).body.set, fun i ↦ (A i).body.opened, fun i ↦ hsc (A i).body, ?_, ?_,
    fun i b ↦ (side i b).set, fun i b ↦ (side i b).opened, fun i b ↦ hsc (side i b),
    fun i ↦ (A i).disjoint, ?_⟩
  · rintro (y | i)
    · exact .inl ⟨y, rfl⟩
    exact .inr ⟨i, hnew i⟩
  · rintro i j hij x ⟨hi, hj⟩
    rcases hold i x hi with h | h
    · exact h
    exact (hold j x hj).resolve_right fun he ↦ hij (D.joint_injective (h.symm.trans he))
  intro i
  ext x
  constructor
  · rintro ⟨h, h'⟩
    exact (hs i x h).mp h'
  intro h
  have he := (A i).includes h
  exact ⟨he, (hs i x he).mpr h⟩

theorem path_connected : PathConnectedSpace D.Space :=
  pathConnectedSpace_iff_univ.mpr D.two_sided.connected

/-- The original fundamental group and a free group on the bridges. -/
theorem splitting (x : D.Space) (y : Y) :
    Nonempty (FundamentalGroup D.Space x ≃* (FundamentalGroup Y y ∗ FreeGroup (I × ℕ))) := by
  have := D.path_connected
  let e := D.open_base.isEmbedding.toHomeomorph
  obtain ⟨f⟩ := D.two_sided.product (e y)
  exact ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x (D.base y)).trans
    (f.trans ((Homeomorph.fundamentalGroupMulEquiv e y).symm.coprodCongr (MulEquiv.refl _)))⟩

end Rows

end TopologyByExample.LineBridges
