/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Tight
public import TopologyByExample.Forcing.Tracked.Joint
import TopologyByExample.Forcing.Definability.Choice

/-!
# Countable tightness in the product at a terminal point

Combine local bases in the first coordinate with countable
tightness of the listed ultrafilters. The target in the second coordinate
need not be one of the listed ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {E z b : ZFSet.{u}}

/-- Product adherence using an arbitrary ultrafilter as second coordinate. -/
def NearUltra (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (R k z E x : ZFSet.{u}) :
    Prop :=
  ∀ b ∈ T.B, x ∈ b → ∀ W ∈ realsIn V, Around V R z W →
    ∃ y ∈ T.X, ∃ η ∈ aleph1In V, y ∈ b ∧ In k η W ∧ ZFSet.pair y η ∈ E

/-- The listed ultrafilter at index `ξ`. -/
def filterAt (V : Set ZFSet.{u}) [TransitiveModel V] (k ξ : ZFSet.{u}) :=
  ZFSet.sep (In k ξ) (realsIn V)

theorem filterAt_mem (S : PointList V R k) (hξ : ξ ∈ aleph1In V) :
    filterAt V k ξ ∈ V := by
  have h := S.filt_mem
  have hξV := trans aleph1In_mem hξ
  exact sep_mem_of_definable (by unfold In; zfdef) realsIn_mem

theorem mem_filterAt (S : PointList V R k) :
    W ∈ filterAt V k ξ ↔ In k ξ W :=
  ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨(S.in_reals h).2, h⟩⟩

theorem ultra_filterAt (S : PointList V R k) (hξ : ξ ∈ aleph1In V) :
    IsUltra V (· ∈ filterAt V k ξ) := by
  have e : (· ∈ filterAt V k ξ) = In k ξ := funext fun _ ↦ propext (mem_filterAt S)
  rw [e]
  exact S.isUltra hξ

theorem near_iff (S : PointList V R k) :
    NearUltra V T R k (filterAt V k ξ) E x ↔ JointAdh V T R k E x ξ := by
  unfold NearUltra JointAdh Around Inside
  simp only [mem_filterAt S]

private theorem tight_box (hT : T.Good V) (S : PointList V R k) (hF : NoFree V R)
    (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) (hE : E ∈ V) (hb : b ∈ T.B)
    (h : ∀ W ∈ realsIn V, Around V R z W →
      ∃ y ∈ T.X, ∃ η ∈ aleph1In V, y ∈ b ∧ In k η W ∧ ZFSet.pair y η ∈ E) :
    ∃ d ∈ cntSubsetsIn V E, ∀ W ∈ realsIn V, Around V R z W →
      ∃ y ∈ T.X, ∃ η ∈ aleph1In V, y ∈ b ∧ In k η W ∧ ZFSet.pair y η ∈ d := by
  have hX := hT.x_mem
  have hbV := trans hT.b_mem hb
  let D := ZFSet.sep (fun η ↦ ∃ y ∈ T.X, y ∈ b ∧ ZFSet.pair y η ∈ E) (aleph1In V)
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) aleph1In_mem
  obtain ⟨c, hc, hs, hcc, ha⟩ := tight_points S hF hz hzu hD ZFSet.sep_subset
    ((adh_iff S ZFSet.sep_subset).mpr fun W hW hi ↦ by
      obtain ⟨y, hy, η, hη, hyb, hηW, hyη⟩ := h W hW hi
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, y, hy, hyb, hyη⟩, hηW⟩)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hc hE
    (P := fun η u ↦ ∃ y ∈ T.X, y ∈ b ∧ u = ZFSet.pair y η) (by zfdef) fun η hη ↦ by
      obtain ⟨-, y, hy, hyb, hyη⟩ := ZFSet.mem_sep.mp (hs hη)
      exact ⟨_, hyη, y, hy, hyb, rfl⟩
  have hr : ran f ⊆ E := by
    intro u hu
    obtain ⟨η, hηu⟩ := mem_ran.mp hu
    exact (ZFSet.pair_mem_prod.mp (hff.1 hηu)).2
  refine ⟨ran f, (mem_cntSubsetsIn hE).mpr ⟨ran_mem hf, hr, isCountableIn_ran hc hcc hf hff⟩,
    fun W hW hi ↦ ?_⟩
  obtain ⟨η, hη, hηW⟩ := S.exists_in_of_adh (fun _ hx ↦ ZFSet.sep_subset (hs hx)) ha hW hi
  obtain ⟨y, hy, hyb, he⟩ := hfs η hη
  exact ⟨y, hy, η, ZFSet.sep_subset (hs hη), hyb, hηW, he ▸ mem_ran.mpr ⟨η,
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hη)⟩⟩

/-- Countable tightness in the product at every terminal point. -/
theorem tight_near (hT : T.Good V) (S : PointList V R k) (hF : NoFree V R)
    (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) (hE : E ∈ V) (hx : x ∈ T.X)
    (ha : NearUltra V T R k z E x) :
    ∃ d ∈ V, d ⊆ E ∧ IsCountableIn V d ∧ NearUltra V T R k z d x := by
  obtain ⟨C, hc, hs, hcc, hbase⟩ := hT.first x hx
  have hxV := trans hT.x_mem hx
  let A := ZFSet.sep (fun b ↦ x ∈ b) C
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) hc
  have hX := hT.x_mem
  have hP := realsIn_mem (V := V)
  have hu := aleph1In_mem (M := V)
  have hk := S.filt_mem
  obtain ⟨d, hd, hde, hdc, hhit⟩ := Space.collect hA
    (isCountableIn_of_subset hA hc ZFSet.sep_subset hcc) hE
    (P := fun b d ↦ ∀ W ∈ realsIn V, Around V R z W →
      ∃ y ∈ T.X, ∃ η ∈ aleph1In V, y ∈ b ∧ In k η W ∧ ZFSet.pair y η ∈ d)
    (by unfold In; zfdef [definable_around S.toFarRel hz]) fun b hb ↦
      tight_box hT S hF hz hzu hE (hs (ZFSet.sep_subset hb))
        (ha b (hs (ZFSet.sep_subset hb)) (ZFSet.mem_sep.mp hb).2)
  refine ⟨d, hd, hde, hdc, fun b hb hxb W hW hi ↦ ?_⟩
  obtain ⟨c, hc, hxc, hcb⟩ := hbase b hb hxb
  obtain ⟨e, he, hh⟩ := hhit c (ZFSet.mem_sep.mpr ⟨hc, hxc⟩)
  obtain ⟨y, hy, η, hη, hyc, hηW, hyη⟩ := hh W hW hi
  exact ⟨y, hy, η, hη, hcb hyc, hηW, he hyη⟩

end TopologyByExample.Forcing.Tracked
