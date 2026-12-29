/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Joint
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# From one vertical section to an entire product

Product adherence passes to the closure of a family of points in
either coordinate. If arbitrarily late fibres have points where a
whole level adheres, choose a countable collection of such points
approaching the path. The associated levels have a common upper
bound on their indices. Saturation then gives a product in the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}}
  {R k I E F p x ξ c : ZFSet.{u}}

theorem JointAdh.mono (h : JointAdh V T R k E x ξ) (hs : E ⊆ F) :
    JointAdh V T R k F x ξ := by
  intro b hb hxb W hW hi
  obtain ⟨y, hy, η, hη, hyb, hm, he⟩ := h b hb hxb W hW hi
  exact ⟨y, hy, η, hη, hyb, hm, hs he⟩

/-- Take a limit in the second coordinate. -/
theorem jointAdh_of_adh (S : PointList V R k) (hs : c ⊆ aleph1In V)
    (h : ∀ η ∈ c, JointAdh V T R k E x η) (ha : Adh V R k c (In k ξ)) :
    JointAdh V T R k E x ξ := by
  rintro b hb hxb W hW ⟨A, hA, hi, hf⟩
  obtain ⟨U, hU, h₁, h₂⟩ := S.between (co_mem hW) hA hf
  by_contra hn
  refine ha _ (co_mem hU) (fun η hη ↦ ((S.isUltra (hs hη)).ultra hU).resolve_left
    fun hηU ↦ hn (h η hη b hb hxb W hW ⟨U, hU, hηU, h₁⟩)) A hA hi h₂

namespace Descend

theorem definable_inside (S : PointList V R k) : Definable2 V (Inside V R k) := by
  have := S.filt_mem
  have := realsIn_mem (V := V)
  unfold Inside In Far
  refine DefinablePred.bex' (.const realsIn_mem) (.and ?_ ?_)
  · zfdef
  · exact .mem' (.pair (defTerm_co (.var 2)) (.var 0)) (.const S.rel_mem)

theorem definable_jointAdh (hT : T.Internal V) (S : PointList V R k) (hE : E ∈ V) :
    Definable2 V (JointAdh V T R k E) := by
  have := S.filt_mem
  have := realsIn_mem (V := V)
  have := aleph1In_mem (M := V)
  have := hT.x_mem
  have := hT.b_mem
  unfold JointAdh In
  zfdef [definable_inside S]

/-- Points on arbitrarily late fibres with high vertical sections suffice. -/
theorem high_product (S : PointSetting V R k I) (hT : T.Good V) (hc : T.Close V)
    (hp : p ∈ T.R) (hE : E ∈ V)
    (h : ∀ a ∈ aleph1In V, ∃ x ∈ T.X, T.At p a x ∧ ∃ b ∈ aleph1In V,
      ∀ ξ ∈ aleph1In V, At I ξ b → JointAdh V T R k E x ξ) :
    ∃ b ∈ aleph1In V, ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, T.At p b x → At I ξ b →
      JointAdh V T R k E x ξ := by
  have := S.filt_mem
  have := S.seq_mem
  have := realsIn_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  have := hT.x_mem
  have := hT.b_mem
  let L (x b : ZFSet.{u}) := ∀ ξ ∈ aleph1In V, At I ξ b → JointAdh V T R k E x ξ
  have hL : Definable2 V L := by
    unfold L At JointAdh In
    zfdef [S.definable_inside]
  let A := ZFSet.sep (fun x ↦ ∃ b ∈ aleph1In V, L x b) T.X
  have hA : A ∈ V := sep_mem_of_definable (by zfdef [hL]) hT.x_mem
  obtain ⟨D, hD, hd, hdc, had⟩ := hc A hA ZFSet.sep_subset p hp fun a ha ↦ by
    obtain ⟨x, hx, he, hv⟩ := h a ha
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hv⟩, he⟩
  obtain ⟨a, ha, hs⟩ := hT.sat D hD (fun _ h ↦ ZFSet.sep_subset (hd h)) hdc p hp had
  obtain ⟨b, hb, hh⟩ := exists_countable_bound hD hdc hL fun _ hx ↦ (ZFSet.mem_sep.mp (hd hx)).2
  obtain ⟨γ, hγ, hag, hbg⟩ := exists_mem_aleph1In_above ha hb
  refine ⟨γ, hγ, fun x hx ξ hξ hxa hξa U hU hxU ↦ ?_⟩
  obtain ⟨y, hy, hyU⟩ := hs x hx (hT.at_mono hag hxa) U hU hxU
  obtain ⟨c, hc, hl⟩ := hh y hy
  exact hl ξ hξ (S.at_anti hc (S.at_anti hbg hξa)) U hU hyU

end Descend

end TopologyByExample.Forcing.Tracked
