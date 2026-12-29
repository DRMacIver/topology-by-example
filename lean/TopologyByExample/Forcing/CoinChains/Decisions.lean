/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoinChains.Bits
public import TopologyByExample.Forcing.CoinChains.Copy

/-!
# Free bits at the height of a countable model

At a coordinate of the empty colouring read a positive bit if the
assigned natural number is zero. Each condition decides only countably
many bits. Their set can be recovered from the table of positive bits
and the order, without putting the map to the original matrices into
the countable model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoinChains

open TransitiveModel LadderPoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {π x y θ K : ZFSet.{u}} (C : NamedOrder.IsCopy Q (matrix V) π)

private def hits (Q : ForcingPoset V) (π : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ cell ∅ y ∅ ∈ apply π x) Q.P (aleph1In V)

private theorem hit :
    ZFSet.pair x y ∈ hits Q π ↔ x ∈ Q.P ∧ y ∈ aleph1In V ∧ cell ∅ y ∅ ∈ apply π x :=
  pair_mem_pairSep

include C

private theorem undefined (hK : Model V θ K) (hP : Q.P ∈ K) (hL : Q.le ∈ K)
    (hR : hits Q π ∈ K) (hx : x ∈ Q.P) (hxK : x ∈ K) :
    ¬ Def (apply π x) ∅ (Model.height V K) := by
  let D := ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ hits Q π ∨
    ¬ ∃ z ∈ Q.P, Q.Le z x ∧ ZFSet.pair z y ∈ hits Q π) (aleph1In V)
  have hD : D ∈ K := hK.sep (hK.aleph1 hP)
    ((PureDelta0.pair_mem 1 0 2).or
      (.not (.bex 3 ((PureDelta0.pair_mem 0 2 5).and (.pair_mem 0 1 3)))))
    [x, hits Q π, Q.P, Q.le] (by simp [hxK, hR, hP, hL]) fun _ _ ↦ Iff.rfl
  have hd {y} (hy : y ∈ aleph1In V) : y ∈ D ↔ Def (apply π x) ∅ y := by
    rw [ZFSet.mem_sep, and_iff_right hy]
    refine ⟨?_, ?_⟩
    · rintro (h | h)
      · exact ⟨∅, ZFSet.omega_zero, (hit.mp h).2.2⟩
      by_contra hn
      obtain ⟨p, hp, hs, h0⟩ := assign (C.map_mem hx) hy hn ZFSet.omega_zero
      obtain ⟨z, hz, rfl⟩ := C.onto p hp
      exact h ⟨z, hz, (C.le_iff _ hz _ hx).mpr (le_iff.mpr ⟨hp, C.map_mem hx, hs⟩),
        hit.mpr ⟨hz, hy, h0⟩⟩
    rintro ⟨k, hk, h⟩
    by_cases he : k = ∅
    · exact .inl (hit.mpr ⟨hx, hy, he ▸ h⟩)
    right
    rintro ⟨z, hz, hzx, h0⟩
    have hs := (le_iff.mp ((C.le_iff _ hz _ hx).mp hzx)).2.2
    exact he (((emptySystem V).mem_conds.mp (C.map_mem hz)).2.1.uniq ∅ y hy k hk ∅
      ZFSet.omega_zero (hs h) (hit.mp h0).2.2)
  obtain ⟨b, hb, h⟩ := (emptySystem V).exists_height (C.map_mem hx)
  have hs : D ⊆ b := by
    intro y hy
    obtain ⟨k, -, hk⟩ := (hd (ZFSet.sep_subset hy)).mp hy
    exact h _ _ _ hk
  have hk := hK.countable_subset hD (isCountableIn_of_subset (hK.trans hD)
    (trans aleph1In_mem hb) hs (isCountableIn_of_mem_aleph1In hb))
  intro h
  exact ZFSet.mem_irrefl (Model.height V K)
    (ZFSet.mem_inter.mpr ⟨hk ((hd hK.height_mem).mpr h), hK.height_mem⟩)

/-- Every copy of the matrix order has a table of free bits. -/
theorem exists_bits : ∃ R, Bits Q R := by
  refine ⟨hits Q π, ?_, ?_, ?_⟩
  · have := C.mem
    exact pairSep_mem (by unfold cell; zfdef) Q.P_mem aleph1In_mem
  · intro z hz
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  intro θ K U hK hP hL hR hU hs ht
  have hx {x} (h : x ∈ U) := ZFSet.mem_inter.mp (hs h)
  have hc := isCountableIn_of_subset hU hK.elem.1 (fun _ h ↦ (hx h).2) hK.elem.2.1
  obtain ⟨a, ha, he⟩ := union_of_chain C hU hc (fun _ h ↦ (hx h).1) ht
  have hn : ¬ Def a ∅ (Model.height V K) := by
    rintro ⟨k, hk, h⟩
    obtain ⟨x, hxu, ht⟩ := (he _).mp h
    exact undefined C hK hP hL hR (hx hxu).1 (hx hxu).2 ⟨k, hk, ht⟩
  have hδ := hK.height_mem
  obtain ⟨p, hp, hpa, h0⟩ := assign ha hδ hn ZFSet.omega_zero
  obtain ⟨q, hq, hqa, h1⟩ := assign ha hδ hn (zfNat_mem_omega 1)
  obtain ⟨p', hp', rfl⟩ := C.onto p hp
  obtain ⟨q', hq', rfl⟩ := C.onto q hq
  refine ⟨p', hp', q', hq', ?_, hit.mpr ⟨hp', hδ, h0⟩, ?_⟩
  · intro x hxu
    have hx' := (hx hxu).1
    have hs : apply π x ⊆ a := fun _ h ↦ (he _).mpr ⟨x, hxu, h⟩
    exact ⟨(C.le_iff _ hp' _ hx').mpr (le_iff.mpr ⟨hp, C.map_mem hx', hs.trans hpa⟩),
      (C.le_iff _ hq' _ hx').mpr (le_iff.mpr ⟨hq, C.map_mem hx', hs.trans hqa⟩)⟩
  rintro y hy h ⟨z, hz, hzq, hzy⟩
  have hqz := (le_iff.mp ((C.le_iff _ hz _ hq').mp hzq)).2.2
  have hyz := (le_iff.mp ((C.le_iff _ hz _ hy).mp hzy)).2.2
  exact zfNat_one_ne_empty (((emptySystem V).mem_conds.mp (C.map_mem hz)).2.1.uniq
    _ _ hδ _ (zfNat_mem_omega 1) _ ZFSet.omega_zero (hqz h1) (hyz (hit.mp h).2.2))

end TopologyByExample.Forcing.CoinChains
