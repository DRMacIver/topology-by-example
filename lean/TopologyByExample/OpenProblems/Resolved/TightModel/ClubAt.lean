/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.ClosureOrdinals
public import TopologyByExample.Forcing.Combinatorics.ClubRegular
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous closure at regular cardinals

The closure ordinal lemma from the Miller iteration gives a club of cuts
closed under any given definable relation, simultaneously in a small set
of parameters. This is used for transfer of diamond by small forcing.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond

open TransitiveModel MillerReflect

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ μ P : ZFSet.{u}}

omit [TransitiveModel V] in
/-- The regularity convention for the closure lemma includes ω. -/
theorem regular (hr : IsRegularUncountableIn V κ) : IsRegularCardinalIn V κ :=
  ⟨hr.1, hr.1.1.isTransitive _ hr.2.1, hr.2.2⟩

private theorem bound (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (hp : P ∈ V) (hm : μ ∈ κ) (hs : HasInjectionIn V P μ)
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 V Q)
    {a : ZFSet.{u}} (ha : a ∈ κ) :
    ∃ b ∈ κ, ∀ x ∈ a, ∀ p ∈ P, (∃ z ∈ κ, Q x p z) → ∃ y ∈ b, Q x p y := by
  let R (x b : ZFSet.{u}) := ∀ p ∈ P, (∃ z ∈ κ, Q x p z) → ∃ y ∈ b, Q x p y
  have hR : Definable2 V R := by unfold R; zfdef [hd]
  have h (x) (hx : x ∈ a) : ∃ b ∈ κ, R x b := by
    have hxV := trans (trans hk ha) hx
    let T (p y : ZFSet.{u}) := (∃ z ∈ κ, Q x p z) → Q x p y
    have ht : Definable2 V T := by unfold T; zfdef [hd]
    have htotal (p) (_ : p ∈ P) : ∃ y ∈ κ, T p y := by
      by_cases hh : ∃ z ∈ κ, Q x p z
      · obtain ⟨z, hz, hq⟩ := hh
        exact ⟨z, hz, fun _ ↦ hq⟩
      exact ⟨_, hm, fun h ↦ (hh h).elim⟩
    obtain ⟨b, hb, hb'⟩ := regular_bound hk (regular hr) hm hp hs ht htotal
    refine ⟨b, hb, fun p hpp h ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := hb' p hpp
    exact ⟨y, hy, hy' h⟩
  obtain ⟨b, hb, hb'⟩ := regular_bound hk (regular hr) ha (trans hk ha)
    (hasInjectionIn_refl (trans hk ha)) hR h
  refine ⟨b, hb, fun x hx p hpp h ↦ ?_⟩
  obtain ⟨d, hd, hd'⟩ := hb' x hx
  obtain ⟨y, hy, hy'⟩ := hd' p hpp h
  exact ⟨y, (hr.1.1.mem hb).isTransitive _ hd hy, hy'⟩

/-- Simultaneous closure under witnesses for a small family of binary relations. -/
theorem club_witnesses (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (h1 : aleph1In V ∈ κ) (hp : P ∈ V) (hm : μ ∈ κ) (hs : HasInjectionIn V P μ)
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 V Q) :
    ∃ C ∈ V, IsClubInAt κ C ∧ ∀ a ∈ C, a ≠ ∅ ∧
      ∀ x ∈ a, ∀ p ∈ P, (∃ z ∈ κ, Q x p z) → ∃ y ∈ a, Q x p y := by
  let R (a b : ZFSet.{u}) := ∀ x ∈ a, ∀ p ∈ P, (∃ z ∈ κ, Q x p z) → ∃ y ∈ b, Q x p y
  have hR : Definable2 V R := by unfold R; zfdef [hd]
  let C := ZFSet.sep (fun a ↦ a ≠ ∅ ∧ R a a) κ
  have hc : C ∈ V := sep_mem_of_definable (by zfdef [hR]) hk
  have ho := hr.1.1
  refine ⟨C, hc, ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, ?_, ?_⟩,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  · intro ξ hξ
    have hξV := trans hk hξ
    let S (a b : ZFSet.{u}) := ξ ∈ b ∧ R a b
    have hS : Definable2 V S := by unfold S; zfdef [hR]
    have hlim := isLimitOrdinal_of_isCardinalIn hk hr.1 (regular hr).2.1
    have step (a) (ha : a ∈ κ) : ∃ b ∈ κ, a ∈ b ∧ S a b := by
      obtain ⟨b, hb, hh⟩ := bound hk hr hp hm hs hd ha
      refine ⟨_, union_mem_of_isOrdinal ho (hlim.2.2 a ha)
        (union_mem_of_isOrdinal ho (hlim.2.2 ξ hξ) hb),
        ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _)),
        ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _)))),
        fun x hx p hpp ht ↦ ?_⟩
      obtain ⟨y, hy, hq⟩ := hh x hx p hpp ht
      exact ⟨_, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr hy))), hq⟩
    have mono (x) (_ : x ∈ κ) (y) (_ : y ∈ κ) (z) (hz : z ∈ κ) (hy : y ∈ z)
        (h : S x y) : S x z := by
      refine ⟨(ho.mem hz).isTransitive _ hy h.1, fun t ht p hpp hh ↦ ?_⟩
      obtain ⟨v, hv, hq⟩ := h.2 t ht p hpp hh
      exact ⟨_, (ho.mem hz).isTransitive _ hy hv, hq⟩
    obtain ⟨a, ha, hcb, h⟩ := exists_closure hk (regular hr) h1 hS step mono
    have hne : a ≠ ∅ := by
      intro he
      obtain ⟨b, hb, -⟩ := hcb ∅ (empty_mem V)
        (fun z hz ↦ (ZFSet.notMem_empty _ hz).elim) isCountableIn_empty
      exact ZFSet.notMem_empty b (he ▸ hb)
    obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty a).resolve_left hne
    obtain ⟨_, -, -, hξa, -⟩ := h x hx
    refine ⟨a, ZFSet.mem_sep.mpr ⟨ha, hne, fun y hy ↦ ?_⟩, hξa⟩
    obtain ⟨_, -, hy', -, hq⟩ := h y hy
    exact hq y hy'
  · intro a ha hn h
    refine ZFSet.mem_sep.mpr ⟨ha, hn, fun x hx p hpp hh ↦ ?_⟩
    obtain ⟨b, hb, hxb, hba⟩ := h x hx
    obtain ⟨y, hy, hq⟩ := (ZFSet.mem_sep.mp hb).2.2 x hxb p hpp hh
    exact ⟨_, (ho.mem ha).isTransitive _ hba hy, hq⟩

end TopologyByExample.Forcing.HighDiamond
