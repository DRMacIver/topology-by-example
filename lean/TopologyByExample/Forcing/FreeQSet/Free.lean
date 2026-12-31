/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Free

/-!
# Simultaneous extension of finitely many free stems

For each of the other orders, collect its promises and the predecessors of the points
already in its stem. Their union is a finite family of obstructions to adding points
below the common ordinal. A dense extension avoiding all these obstructions can be
matched in every order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel FreePoset

/-- Meet a dense set on the first side keeping the stems matched below `δ`. -/
theorem meet_free {ι : Type v} [Finite ι] {V : Set ZFSet.{u}} [TransitiveModel V]
    {W : ι → Set ZFSet.{u}} [∀ i, TransitiveModel (W i)]
    {R O e p δ D S : ZFSet.{u}} {R' e' q T : ι → ZFSet.{u}}
    (h : IsCopy (freeParts V S) (promises V S) R O e)
    (h' : ∀ i, IsCopy (freeParts (W i) (T i)) (promises (W i) (T i)) (R' i) O (e' i))
    (he : e ∈ V) (hr : R ∈ V) (ho : O ∈ V) (pre : Hechler.IsPre O R)
    (ha : ∀ i, Agree V (W i) S (T i) δ) (hs : Thin V S) (ht : ∀ i, Thin (W i) (T i))
    (hp : p ∈ O) (hq : ∀ i, q i ∈ O)
    (hm : ∀ i, Match V (W i) S (T i) e (e' i) δ p (q i))
    (hd : D ∈ V) (dense : ∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R) :
    ∃ r ∈ D, ZFSet.pair r p ∈ R ∧ ∀ i, ∃ z, ZFSet.pair z (q i) ∈ R' i ∧
      Match V (W i) S (T i) e (e' i) δ r z := by
  by_cases hi : Nonempty ι
  case neg =>
    obtain ⟨r, hrd, hrp⟩ := dense _ hp
    exact ⟨r, hrd, hrp, fun i ↦ (hi ⟨i⟩).elim⟩
  obtain ⟨j⟩ := hi
  obtain ⟨s, hsf, F, hf, hce⟩ := h.total _ hp
  have hc : Code V S e p s F := ⟨hsf, hf, hce⟩
  choose U hfin hb hext using fun i ↦
    obstacles h (h' i) pre hp (hq i) hc (hm i) (ha i) (ht i)
  obtain ⟨r, hrd, hrp, a, A, hca, hav⟩ := meet_avoiding h he hr ho hp hc hd dense pre
    (ha j).left (ha j).nonempty hs (Set.finite_iUnion hfin) fun z hz ↦ by
      obtain ⟨i, hzi⟩ := Set.mem_iUnion.mp hz
      exact hb i z hzi
  exact ⟨r, hrd, hrp, fun i ↦ hext i r a A hrp hca fun x hx hxd hxs z hz ↦
    hav x hx hxd hxs z (Set.mem_iUnion.mpr ⟨i, hz⟩)⟩

end TopologyByExample.Forcing.FreeQSet
