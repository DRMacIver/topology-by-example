/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Decisions.Antichains

/-!
# Countably many exceptions at every level

Discard the countable fibres on each level, together with those points which cannot
answer the next question. Among the remaining points every decision record continues
through any prescribed countable ordinal, including limit ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree.SouslinOrder

open TransitiveModel SouslinPair

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X D B r t s i x α β : ZFSet.{u}}

/-- The tree of binary decisions with uncountable fibres. -/
def decisionTree (V : Set ZFSet.{u}) [TransitiveModel V] (X D B : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ Many V X (Follows D B t)) (binSeqsIn V)

/-- A point drops out if its fibre is countable or if it has no further answer. -/
private def Lost (V : Set ZFSet.{u}) (X D B t x : ZFSet.{u}) :=
  Follows D B t x ∧ (¬ Many V X (Follows D B t) ∨
    ¬ ∃ b ∈ zfNat 2, Answer D (test B (dom t) x) x b)

private def Discard (V : Set ZFSet.{u}) [TransitiveModel V] (X D B i x : ZFSet.{u}) :=
  ∃ t ∈ binSeqsIn V, dom t = i ∧ Lost V X D B t x

namespace History

variable (H : History V X D r B)
include H

theorem tree_mem : decisionTree V X D B ∈ V := by
  have hx := H.points
  exact sep_mem_of_definable (by unfold Many; zfdef [definable1_isCountableIn (M := V),
    H.def_follows]) binSeqsIn_mem

theorem many_fibre (ht : t ∈ V) :
    Many V X (Follows D B t) ↔ ¬ IsCountableIn V (fibre X D B t) :=
  many_iff H.points (by zfdef [H.def_follows])

private theorem def_lost : Definable2 V (Lost V X D B) := by
  have hx := H.points
  have hd := H.order
  have hb := H.assignments
  have h₂ := zfNat_mem (M := V) 2
  unfold Lost Many Answer Apart test
  zfdef [definable1_isCountableIn (M := V), H.def_follows]

private theorem def_discard : Definable2 V (Discard V X D B) := by
  have hs := binSeqsIn_mem (M := V)
  unfold Discard
  zfdef [H.def_lost]

/-- The discarded part of any one realized record is countable. -/
private theorem lost_countable (ht : t ∈ binSeqsIn V) :
    IsCountableIn V (ZFSet.sep (Lost V X D B t) X) := by
  obtain ⟨ht, α, hα, hf⟩ := mem_binSeqsIn.mp ht
  have hc : ZFSet.sep (Lost V X D B t) X ∈ V :=
    sep_mem_of_definable (by zfdef [H.def_lost]) H.points
  by_cases hm : Many V X (Follows D B t)
  swap
  · refine isCountableIn_of_subset hc (H.fibre_mem ht) (fun x hx ↦ ?_)
      (not_not.mp (mt (H.many_fibre ht).mpr hm))
    obtain ⟨hx, ha, -⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ⟨hx, ha⟩
  let z := apply r (fibre X D B t)
  have hz : z ∈ X := apply_mem_codomain H.selector_func (H.fibre_pow ht)
  have hX := H.points
  have hD := H.order
  have hzv := trans hX hz
  have hp : ZFSet.sep (fun x ↦ ZFSet.pair x z ∈ D) X ∈ V :=
    sep_mem_of_definable (by zfdef) hX
  refine isCountableIn_of_subset hc (insert_mem hzv hp) ?_ (isCountableIn_insert hzv hp
    (H.preds z hz))
  intro x hx
  obtain ⟨hx, hq, hl⟩ := ZFSet.mem_sep.mp hx
  have hn := hl.resolve_left (not_not_intro hm)
  rw [hf.dom_eq, H.same _ hα _ hf x (ZFSet.mem_sep.mpr ⟨hx, hq⟩)] at hn
  rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
  by_contra h
  have h₁ : ZFSet.pair z x ∉ D := fun he ↦ hn ⟨_, mem_zfNat_two_iff.mpr (.inr rfl), .inr ⟨rfl, he⟩⟩
  exact hn ⟨_, mem_zfNat_two_iff.mpr (.inl rfl), .inl ⟨rfl,
    fun e ↦ h (.inl e.symm), h₁, fun e ↦ h (.inr ⟨hx, e⟩)⟩⟩

private theorem discard_countable (hi : i ∈ V) :
    IsCountableIn V (ZFSet.sep (Discard V X D B i) X) := by
  have hx := H.points
  let A := ZFSet.sep (fun t ↦ dom t = i ∧ ∃ x ∈ X, Follows D B t x) (binSeqsIn V)
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [H.def_follows]) binSeqsIn_mem
  have hac : IsCountableIn V A := by
    refine H.countable_antichain ha ZFSet.sep_subset (fun t ht ↦ ?_) fun t ht s hs hn hle ↦ ?_
    · obtain ⟨_, _, _, hx, he⟩ := ZFSet.mem_sep.mp ht
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hx, he⟩⟩
    obtain ⟨ht, hdt, -⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨hs, hds, -⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨-, _, -, htf⟩ := mem_binSeqsIn.mp ht
    obtain ⟨-, _, -, hsf⟩ := mem_binSeqsIn.mp hs
    exact hn (ZFSet.ext fun p ↦ ⟨fun hp ↦ hle hp, fun hp ↦
      subset_of_dom_subset (isFunction_of_isFunc hsf) (fun _ h ↦ h) hle
        (fun _ h ↦ (hds.trans hdt.symm) ▸ h) hp⟩)
  have hE : ZFSet.sep (Discard V X D B i) X ∈ V :=
    sep_mem_of_definable (by zfdef [H.def_discard]) hx
  refine isCountableIn_of_cover ha hE hac H.def_lost (fun t ht ↦ ?_) fun x he ↦ ?_
  · have hv := trans ha ht
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef [H.def_lost]) hE)
      (sep_mem_of_definable (by zfdef [H.def_lost]) hx)
      (fun _ he ↦ by
        obtain ⟨he, hh⟩ := ZFSet.mem_sep.mp he
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp he).1, hh⟩)
      (H.lost_countable (ZFSet.mem_sep.mp ht).1)
  obtain ⟨hx, t, ht, hd, he⟩ := ZFSet.mem_sep.mp he
  exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, hd, _, hx, he.1⟩, he⟩

private theorem record (hi : i ∈ aleph1In V) (hx : x ∈ X)
    (ha : ∀ j ∈ i, ∃ b ∈ zfNat 2, Answer D (test B j x) x b) :
    ∃ t ∈ binSeqsIn V, dom t = i ∧ Follows D B t x := by
  have hd := H.order
  have hb := H.assignments
  have hv := trans H.points hx
  obtain ⟨t, ht, hf, hh⟩ := exists_selector_of_definable (trans aleph1In_mem hi) (zfNat_mem 2)
    (P := fun j b ↦ Answer D (test B j x) x b) (by unfold Answer Apart test; zfdef) ha
  exact ⟨_, mem_binSeqsIn.mpr ⟨ht, _, hi, hf⟩, dom_eq_of_isFunc hf,
    by unfold Follows; rwa [dom_eq_of_isFunc hf]⟩

/-- Every uncountable fibre has a point giving a record in the tree at the desired height. -/
theorem reaches (ht : t ∈ decisionTree V X D B) (hα : α ∈ aleph1In V) :
    ∃ x ∈ fibre X D B t, ∃ s ∈ decisionTree V X D B, dom s = α ∧ x ∈ fibre X D B s := by
  have hv := trans aleph1In_mem hα
  have hα' := insert_mem hv hv
  have hX := H.points
  have hd := H.def_discard
  have hc := isCountableIn_biUnion hα' hX
    (isCountableIn_insert hv hv (isCountableIn_of_mem_aleph1In hα)) hd
    fun _ hi ↦ H.discard_countable (trans hα' hi)
  obtain ⟨x, hx, hn, hf⟩ := (ZFSet.mem_sep.mp ht).2 _
    (sep_mem_of_definable (by zfdef [hd]) hX) hc
  have hno {i} (hi : i ∈ insert α α) : ¬ Discard V X D B i x :=
    fun h ↦ hn (ZFSet.mem_sep.mpr ⟨hx, _, hi, h⟩)
  have ha (i) (hi : i ∈ α) : ∃ b ∈ zfNat 2, Answer D (test B i x) x b := by
    induction i using ZFSet.inductionOn with
    | h i ih =>
      obtain ⟨s, hs, hsi, hfs⟩ := H.record (isOrdinal_aleph1In.mem_trans hi hα) hx
        fun j hj ↦ ih _ hj ((isOrdinal_aleph1In.mem hα).mem_trans hj hi)
      by_contra he
      exact hno (ZFSet.mem_insert_of_mem _ hi) ⟨_, hs, hsi, hfs, .inr (hsi.symm ▸ he)⟩
  obtain ⟨s, hs, he, hfs⟩ := H.record hα hx ha
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hx, hf⟩, _, ZFSet.mem_sep.mpr ⟨hs, ?_⟩, he,
    ZFSet.mem_sep.mpr ⟨hx, hfs⟩⟩
  exact by_contra fun hh ↦ hno (ZFSet.mem_insert _ _) ⟨_, hs, he, hfs, .inl hh⟩

end History

end TopologyByExample.Forcing.CoherentTree.SouslinOrder
