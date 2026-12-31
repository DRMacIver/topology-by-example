/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Principle
public import TopologyByExample.Forcing.SplittingLimit.Trace

/-!
# Good models give the capturing principle

Read the points of the given sequence as the rows of one matrix. A good model containing the
matrix supplies the point test at a height closed under any further given ordinal function.
For a chosen lift of the accumulation point, every basic neighbourhood of the lift contains
the entire fibre of one of the projected sequence points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H J R a b f i x y K θ D : ZFSet.{u}}

theorem subset_height (h : Model V θ K) (hx : x ∈ K) : ZFSet.omega ⊆ Model.height V K :=
  fun _ hi ↦ ZFSet.mem_inter.mpr
    ⟨h.countable_subset (h.omega_mem hx) isCountableIn_omega hi, omega_subset_aleph1In hi⟩

theorem apply_in (hm : Model V θ K) (hf : f ∈ K) (hs : ZFSet.IsFunc a b f)
    (hb : b ∈ K) (hi : i ∈ K) (hia : i ∈ a) : apply f i ∈ K := by
  obtain ⟨z, hz, _⟩ := hs.2 i hia
  obtain ⟨z', hz'K, _, hz'⟩ := hm.witness hb (P := fun y ↦ ZFSet.pair i y ∈ f)
    (PureDelta0.pair_mem 1 0 2) [i, f] (by simp [hi, hf]) (fun _ _ ↦ Iff.rfl)
      ⟨z, (ZFSet.pair_mem_prod.mp (hs.1 hz)).2, hz⟩
  exact (apply_eq_of_mem (isFunction_of_isFunc hs) hz').symm ▸ hz'K

theorem Good.matrix (h : Good V H J K {∅}) (hm : Model V θ K) (hr : R ∈ K) :
    Tested V H J (Model.height V K) {∅} (ZFSet.prod {∅} R) := by
  have h0 := (ZFSet.mem_inter.mp (subset_height hm hr ZFSet.omega_zero)).1
  have hs : ({∅} : ZFSet.{u}) ∈ K :=
    hm.finite_mem hr ((Set.finite_singleton ∅).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
      fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ h0
  exact h _ (hm.prod_mem hs hr)

theorem row_matrix (ha : a ∈ aleph1In V)
    (he : ∀ k ∈ aleph1In V, ZFSet.pair i k ∈ R ↔ k ∈ x) :
    readRow a {∅} (ZFSet.prod {∅} R) i = x ∩ a := by
  ext k
  rw [mem_readRow, bit_matrix, ZFSet.mem_inter, and_comm]
  exact and_congr_left fun hk ↦ he _ (isOrdinal_aleph1In.isTransitive _ ha hk)

theorem agree_iff : Capturing.Agree a y x ↔ y ∩ a = x ∩ a := by
  rw [← show Hits y (hood x a) ↔ Capturing.Agree a y x from hits_hood]
  unfold Hits hood
  rw [FarRelationRows.fst_pair, FarRelationRows.snd_pair]

theorem Spread.fibre (h : Spread V H a D) (ha : a ∈ aleph1In V)
    (hx : x ∈ branches V H) (hd : Derived V a D (x ∩ a)) {U}
    (hu : U ∈ basic V (aleph1In V)) (hh : Hits x U) :
    ∃ t ∈ D, t ≠ x ∩ a ∧ ∀ y ∈ branches V H, y ∩ a = t → Hits y U := by
  obtain ⟨b, hb, hab, hub⟩ := exists_basic_level hu ha
  have hs := basic_support (trans aleph1In_mem hb) hub
  obtain ⟨t, ht, hn, hc⟩ := h _ (branch_at hx ha) hd b hb hab U hub
    ⟨_, branch_at hx hb, cut_cut hab, (inter_hits hs).mpr hh⟩
  exact ⟨t, ht, hn, fun _ hy he ↦ (inter_hits hs).mp
    (hc _ (branch_at hy hb) ((cut_cut hab).trans he))⟩

/-- Capturing follows from the point tests on good models. -/
theorem Rich.capturingIn (hr : Rich V H J) (h : System V H J) : CapturingIn V := by
  have ho := aleph1In_mem (M := V)
  have hb := branches_mem h.mem
  obtain ⟨u, hu⟩ := h.nonempty
  refine ⟨branches V H, hb, h.closed_branches.1, fun e ↦ ZFSet.notMem_empty u (e ▸ hu),
    ?_, ?_, ?_⟩
  · intro x hx hh
    refine h.closed_branches.2 _ hx ?_
    intro U hU hu
    obtain ⟨y, hy, he⟩ := hh _ (mem_basic hU).2.1
    exact ⟨y, hy, hu.congr he⟩
  · intro x hx a ha
    obtain ⟨y, hy, he, hn⟩ := h.split_branch hx ha
    exact ⟨y, hy, agree_iff.mpr he, hn⟩
  intro y hy f hf
  obtain ⟨hy, hyf⟩ := (mem_funsIn ho hb).mp hy
  obtain ⟨hf, hff⟩ := (mem_funsIn ho ho).mp hf
  let R := ZFSet.pairSep (fun i k ↦ k ∈ apply y i) (aleph1In V) (aleph1In V)
  have hR : R ∈ V := pairSep_mem (by zfdef) ho ho
  obtain ⟨θ, K, hm, hl, hg⟩ := hr [R, f] (by simp [hR, hf])
  have hfK := hl f (by simp)
  let a := Model.height V K
  have ha : a ∈ aleph1In V := hm.height_mem
  have hav := trans ho ha
  let D := readPoints H a {∅} (ZFSet.prod {∅} R)
  have hD : Spread V H a D := (hg.matrix hm (hl R (by simp))).1
  have h0 : ∅ ∈ a := subset_height hm hfK ZFSet.omega_zero
  have hi {i} (h : i ∈ a) : i ∈ aleph1In V := (ZFSet.mem_inter.mp h).2
  have hr' (i) (h : i ∈ a) : readRow a {∅} (ZFSet.prod {∅} R) i = apply y i ∩ a :=
    row_matrix ha fun k hk ↦ pair_mem_pairSep.trans
      ((and_iff_right (hi h)).trans (and_iff_right hk))
  refine ⟨a, ha, fun e ↦ ZFSet.notMem_empty _ (e ▸ h0), ?_, ?_⟩
  · intro i hia
    exact ZFSet.mem_inter.mpr ⟨apply_in hm hfK hff (hm.aleph1 hfK) (ZFSet.mem_inter.mp hia).1
      (hi hia), apply_mem_codomain hff (hi hia)⟩
  intro x hx hL s hs
  have hd : Derived V a D (x ∩ a) := by
    intro U hU hu
    obtain ⟨j, hj, he, hn⟩ := hL _ (mem_basic hU).2.1
    have ht := basic_support hav hU
    exact ⟨_, mem_readPoints.mpr ⟨branch_at (apply_mem_codomain hyf (hi hj)) ha,
      j, hj, hr' j hj⟩, fun e ↦ hn (agree_iff.mpr e),
      (inter_hits ht).mpr (((inter_hits ht).mp hu).congr he)⟩
  obtain ⟨t, ht, hn, ht'⟩ := hD.fibre ha hx hd (hood_mem ho hs) hits_self
  obtain ⟨_, j, hj, he⟩ := mem_readPoints.mp ht
  have hyj := apply_mem_codomain hyf (hi hj)
  have hey := (hr' j hj).symm.trans he
  exact ⟨j, hj, hits_hood.mp (ht' _ hyj hey), fun e ↦ hn (e ▸ hey.symm)⟩

end TopologyByExample.Forcing.SplittingLimit
