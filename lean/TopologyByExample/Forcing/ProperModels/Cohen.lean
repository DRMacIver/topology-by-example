/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Bounded
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.Sacks.Tree

/-!
# Cohen forcing as an iterand

Cohen forcing is the set of finite binary sequences ordered by end-extension. It is countable, so
it is proper and row preserving, and it satisfies the isomorphism condition. The union of a generic
filter is a real which avoids every nowhere dense tree of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel RowHitting CanjarIteration

/-- Finite sequences of natural numbers are subsets of `base`. -/
theorem subset_base_of_mem_finSeqs {s : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u}) :
    s ⊆ base := fun z hz ↦ by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.mem_union.mpr (.inl
    (ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hk⟩))

/-- The formulas for the finite binary sequences and end-extension. -/
def cohenBounded (M : CTM.{u}) : BoundedPoset M where
  env := fun _ ↦ rndBinSeqs
  env_mem := fun _ ↦ rndBinSeqs_mem
  C := fun ρ ↦ ρ 0 ∈ ρ 1
  C_def := .mem 0 1
  L := fun ρ ↦ ρ 1 ⊆ ρ 0
  L_def := .subset 1 0
  refl := fun _ _ _ _ h ↦ h
  trans := fun _ _ _ _ _ _ _ _ _ h h' _ hz ↦ h (h' hz)
  empty := empty_mem_rndBinSeqs
  le_empty := fun _ _ _ ↦ ZFSet.empty_subset _

section Poset

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)

/-- The conditions are the finite binary sequences. -/
theorem cohenBounded_P : ((cohenBounded M).poset hV).P = rndBinSeqs := by
  ext x
  rw [BoundedPoset.mem_poset]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨TransitiveModel.trans rndBinSeqs_mem h,
    subset_base_of_mem_finSeqs (rndBinSeqs_subset_finSeqs h), h⟩⟩

/-- The order is end-extension. -/
theorem cohenBounded_le {s t : ZFSet.{u}} : ((cohenBounded M).poset hV).Le s t ↔
    s ∈ rndBinSeqs.{u} ∧ t ∈ rndBinSeqs.{u} ∧ t ⊆ s := by
  constructor
  · intro h
    exact ⟨cohenBounded_P hV ▸ h.mem_left, cohenBounded_P hV ▸ h.mem_right,
      ((BoundedPoset.poset_le hV).mp h).2.2.2.2⟩
  · rintro ⟨hs, ht, h⟩
    rw [← cohenBounded_P hV] at hs ht
    have hs := (BoundedPoset.mem_poset hV).mp hs
    have ht := (BoundedPoset.mem_poset hV).mp ht
    exact (BoundedPoset.poset_le hV).mpr ⟨hs.1, ht.1, hs.2, ht.2, h⟩

/-- Cohen forcing is row preserving, because it is countable. -/
theorem rowPreserving_cohenBounded : RowPreserving V ((cohenBounded M).poset hV) :=
  rowPreserving_of_countable (cohenBounded_P hV ▸ isCountableIn_rndBinSeqs)

/-- Cohen forcing satisfies the isomorphism condition. -/
theorem isPicIn_cohenBounded : IsPicIn V ((cohenBounded M).poset hV) :=
  BoundedPoset.isPicIn_poset hV (rowPreserving_cohenBounded hV).isProperIn

end Poset

/-- Every finite binary sequence has arbitrarily long extensions. -/
private theorem exists_long {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (n : ℕ) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ zfNat.{u} n ⊆ dom t := by
  induction n with
  | zero => exact ⟨s, hs, fun _ h ↦ h, ZFSet.empty_subset _⟩
  | succ n ih =>
    obtain ⟨t, ht, hst, hn⟩ := ih
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp ht
    have hd := dom_eq_of_isFunc hf
    refine ⟨snoc t ∅, snoc_mem_rndBinSeqs ht (zfNat_mem_iff.mpr (show 0 < 2 by omega)),
      fun z hz ↦ mem_snoc.mpr (.inr (hst hz)), fun i hi ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi)
    have hj := zfNat_mem_iff.mp hi
    by_cases h : j < m
    · obtain ⟨b, hb⟩ := mem_dom.mp (hd ▸ zfNat_mem_iff.mpr h)
      exact mem_dom.mpr ⟨b, mem_snoc.mpr (.inr hb)⟩
    · have hnm : n ≤ m := by
        by_contra hlt
        exact absurd (zfNat_mem_iff.mp (hd ▸ hn (zfNat_mem_iff.mpr (by omega : m < n)))) (by omega)
      obtain rfl : j = m := by omega
      exact mem_dom.mpr ⟨∅, mem_snoc.mpr (.inl (by rw [hd]))⟩

/-- Cohen forcing adds a real which avoids the nowhere dense trees of the ground model. -/
theorem addsCohen_cohenBounded {M N : CTM.{u}} (hN : M.carrier ⊆ N.carrier) :
    AddsCohen N ((cohenBounded M).poset hN) := by
  intro H hH
  let Q := (cohenBounded M).poset hN
  let S := genericSet Q H
  have hSK : S ∈ (N.extend Q hH).carrier := genericSet_mem_genericExtension Q hH.toIsFilter
  have hS {s : ZFSet.{u}} : s ∈ S ↔ s ∈ H := mem_genericSet hH.subset
  have hB {s : ZFSet.{u}} (hs : s ∈ H) : s ∈ rndBinSeqs.{u} := cohenBounded_P hN ▸ hH.subset hs
  have hBN : rndBinSeqs.{u} ∈ N.carrier := rndBinSeqs_mem
  have hc : ZFSet.IsFunc ZFSet.omega (zfNat 2) (ZFSet.sUnion S) := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨s, hs, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp (hB (hS.mp hs))
      obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hm hi, hb⟩
    · have hnN : n ∈ N.carrier := TransitiveModel.trans omega_mem hn
      have hD : ZFSet.sep (fun s ↦ n ∈ dom s) rndBinSeqs ∈ N.carrier :=
        sep_mem' hBN (by definable_terms)
      obtain ⟨s, hs, hsD⟩ := hH.meets_dense _ hD fun s hs ↦ by
        have hs' : s ∈ rndBinSeqs.{u} := cohenBounded_P hN ▸ hs
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨t, ht, hst, hm⟩ := exists_long hs' (m + 1)
        exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, hm (zfNat_mem_iff.mpr (by omega))⟩,
          (cohenBounded_le hN).mpr ⟨ht, hs', hst⟩⟩
      obtain ⟨b, hb⟩ := mem_dom.mp (ZFSet.mem_sep.mp hsD).2
      refine ⟨b, ZFSet.mem_sUnion.mpr ⟨s, hS.mpr hs, hb⟩, fun d hd ↦ ?_⟩
      obtain ⟨t, ht, hd⟩ := ZFSet.mem_sUnion.mp hd
      obtain ⟨r, hr, hrs, hrt⟩ := hH.directed hs (hS.mp ht)
      obtain ⟨_, _, hf⟩ := mem_finSeqs.mp (hB hr)
      exact (isFunction_of_isFunc hf).2 _ _ _ (((cohenBounded_le hN).mp hrt).2.2 hd)
        (((cohenBounded_le hN).mp hrs).2.2 hb)
  refine ⟨ZFSet.sUnion S, mem_cantorRealsIn.mpr ⟨sUnion_mem hSK, hc⟩, fun T hT hTn hbody ↦ ?_⟩
  have hD : ZFSet.sep (fun s ↦ s ∉ T) rndBinSeqs ∈ N.carrier :=
    sep_mem' hBN (by definable_terms)
  obtain ⟨s, hs, hsD⟩ := hH.meets_dense _ hD fun s hs ↦ by
    have hs' : s ∈ rndBinSeqs.{u} := cohenBounded_P hN ▸ hs
    obtain ⟨t, ht, hst, htT⟩ := hTn.2 s hs'
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, htT⟩, (cohenBounded_le hN).mpr ⟨ht, hs', hst⟩⟩
  exact (ZFSet.mem_sep.mp hsD).2 (hbody s (hB hs) fun z hz ↦
    ZFSet.mem_sUnion.mpr ⟨s, hS.mpr hs, hz⟩)

/-- A Cohen real is a new real. -/
theorem AddsCohen.addsReal {N : CTM.{u}} {Q : ForcingPoset N.carrier} (h : AddsCohen N Q) :
    AddsReal N Q := by
  refine addsReal_of_function fun H hH ↦ ?_
  obtain ⟨c, hc, hT⟩ := h H hH
  obtain ⟨hcK, hf⟩ := mem_cantorRealsIn.mp hc
  refine ⟨c, hcK, ⟨fun z hz ↦ ?_, hf.2⟩, fun hcN ↦ ?_⟩
  · obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
  -- The initial segments of a real form a nowhere dense tree.
  · have hBN : rndBinSeqs.{u} ∈ N.carrier := rndBinSeqs_mem
    refine hT (ZFSet.sep (fun s ↦ s ⊆ c) rndBinSeqs) (sep_mem' hBN (by definable_terms))
      ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩ fun s hs hsc ↦ ZFSet.mem_sep.mpr ⟨hs, hsc⟩
    obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
    have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (show 0 < 2 by omega)
    have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
    have hsub (b : ZFSet.{u}) : s ⊆ snoc s b := fun z hz ↦ mem_snoc.mpr (.inr hz)
    by_cases hb : ZFSet.pair (dom s) ∅ ∈ c
    · refine ⟨_, snoc_mem_rndBinSeqs hs h1, hsub _, fun ht ↦ ?_⟩
      have he := (isFunction_of_isFunc hf).2 _ _ _ hb
        ((ZFSet.mem_sep.mp ht).2 (mem_snoc.mpr (.inl rfl)))
      exact absurd (zfNat_injective (a₁ := 0) (a₂ := 1) he) (by omega)
    · exact ⟨_, snoc_mem_rndBinSeqs hs h0, hsub _, fun ht ↦
        hb ((ZFSet.mem_sep.mp ht).2 (mem_snoc.mpr (.inl rfl)))⟩

section Spec

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- **Cohen forcing as an iterand.** -/
def cohenSpec : CSIterSpec M κ := (cohenBounded M).spec hκ ho

/-- The Cohen iterands satisfy the isomorphism condition. -/
theorem supplies_cohen_isPicIn : Supplies (cohenSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (cohenBounded M).supplies hκ ho fun _ hN ↦ isPicIn_cohenBounded hN

/-- The Cohen iterands are row preserving. -/
theorem supplies_cohen_rowPreserving :
    Supplies (cohenSpec M hκ ho) fun N Q ↦ RowPreserving N.carrier Q :=
  (cohenBounded M).supplies hκ ho fun _ hN ↦ rowPreserving_cohenBounded hN

/-- The Cohen iterands add Cohen reals. -/
theorem supplies_cohen_addsCohen : Supplies (cohenSpec M hκ ho) AddsCohen :=
  (cohenBounded M).supplies hκ ho fun _ hN ↦ addsCohen_cohenBounded hN

/-- The Cohen iterands add reals. -/
theorem supplies_cohen_addsReal : Supplies (cohenSpec M hκ ho) AddsReal :=
  (supplies_cohen_addsCohen M hκ ho).mono fun _ _ h ↦ h.addsReal

end Spec

end TopologyByExample.Forcing.ProperIteration
