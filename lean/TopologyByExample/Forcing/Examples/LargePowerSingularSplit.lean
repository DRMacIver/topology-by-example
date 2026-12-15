/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularCopy
public import TopologyByExample.Forcing.Examples.LargePowerSingularSupport
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A common extension splitting all changed coordinates

First take the union of the two old conditions. Choose a level δ admitting
the desired threshold and strictly above every level used in that union.
The new condition covers the old domain and every tuple vertex through
level δ. Below δ it copies prescribed bits between corresponding vertices.
At δ it gives different bits to every changed pair. The generic branches
therefore match at the required threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A C N n x y p q s δ : ZFSet.{u}}

private theorem union_mem (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (addOmega1Poset M A ha).P)
    (h : Agree p q) : p ∪ q ∈ (addOmega1Poset M A ha).P := by
  obtain ⟨r, hr, hp', hq'⟩ := addOmega1Poset_union_compat ha hp hq h
  have hs : p ∪ q ⊆ r := fun _ hu ↦ (ZFSet.mem_union.mp hu).elim
    (fun h ↦ ((addOmega1Poset_le_iff ha).mp hp').2.2 h)
    (fun h ↦ ((addOmega1Poset_le_iff ha).mp hq').2.2 h)
  obtain ⟨hrm, hrsub, hrf, hrc⟩ := (mem_addOmega1Poset_P ha).mp hr
  have hm := TransitiveModel.union_mem ((mem_addOmega1Poset_P ha).mp hp).1
    ((mem_addOmega1Poset_P ha).mp hq).1
  refine (mem_addOmega1Poset_P ha).mpr
    ⟨hm, fun _ h ↦ hrsub (hs h), ⟨fun _ h ↦ hrf.1 _ (hs h),
      fun _ _ _ h h' ↦ hrf.2 _ _ _ (hs h) (hs h')⟩,
      isCountableIn_of_subset (dom_mem hm) (dom_mem hrm) ?_ hrc⟩
  intro z hz
  obtain ⟨b, hb⟩ := mem_dom.mp hz
  exact mem_dom.mpr ⟨b, hs hb⟩

private theorem fresh (ha : A ∈ M) (hs : s ∈ (addOmega1Poset M A ha).P)
    (hcof : ∀ β ∈ aleph1In M, ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C) :
    ∃ δ ∈ aleph1In M, δ ∉ ran (dom s) ∧ ZFSet.pair δ N ∈ C := by
  obtain ⟨hm, hsub, _, hc⟩ := (mem_addOmega1Poset_P ha).mp hs
  have hd : dom s ⊆ ZFSet.prod A (aleph1In M) := by
    intro z hz
    obtain ⟨b, hb⟩ := mem_dom.mp hz
    exact (ZFSet.pair_mem_prod.mp (hsub hb)).1
  have hr : ran (dom s) ⊆ aleph1In M := by
    intro γ hγ
    obtain ⟨a, ha⟩ := mem_ran.mp hγ
    exact (ZFSet.pair_mem_prod.mp (hd ha)).2
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem (dom_mem hm)) hr
    (isCountableIn_fields (dom_mem hm) hd hc).2
  obtain ⟨δ, hδ, hlt, hh⟩ := hcof β hβ
  exact ⟨δ, hδ, fun he ↦ ZFSet.mem_irrefl δ
    ((isOrdinal_aleph1In.mem hδ).isTransitive.mem_trans (hb _ he) hlt), hh⟩

private theorem range_sub (hf : ZFSet.IsFunc n A x) : ran x ⊆ A := by
  intro a ha
  obtain ⟨i, hi⟩ := mem_ran.mp ha
  exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2

private theorem assign (ha : A ∈ M) (hn : n ∈ ZFSet.omega)
    (hx : x ∈ TransitiveModel.funsIn M n A) (hy : y ∈ TransitiveModel.funsIn M n A)
    (hs : s ∈ (addOmega1Poset M A ha).P) (h : AgreesOnSlots n x y s)
    (hδ : δ ∈ aleph1In M) (hd : δ ∉ ran (dom s)) :
    let D := addOmega1Poset M A ha
    ∃ r ∈ D.P, s ⊆ r ∧ ∀ G : Set ZFSet.{u}, IsGeneric D G → r ∈ G →
      ∀ a ∈ ran x ∪ ran y, ∀ γ ∈ insert δ δ,
        ZFSet.pair a γ ∈ val G (bitsName D (ZFSet.prod A (aleph1In M))) ↔
        MarkBit n x y s δ (ZFSet.pair a γ) := by
  have ht := TransitiveModel.trans (M := M)
  have hm := ht TransitiveModel.omega_mem hn
  obtain ⟨hxm, fx⟩ := (TransitiveModel.mem_funsIn hm ha).mp hx
  obtain ⟨hym, fy⟩ := (TransitiveModel.mem_funsIn hm ha).mp hy
  obtain ⟨hsm, hsub, hf, hc⟩ := (mem_addOmega1Poset_P ha).mp hs
  have hv := TransitiveModel.union_mem (ran_mem hxm) (ran_mem hym)
  have hdm := ht aleph1In_mem hδ
  have hdm' := TransitiveModel.insert_mem hdm hdm
  let T := dom s ∪ ZFSet.prod (ran x ∪ ran y) (insert δ δ)
  have htm : T ∈ M := TransitiveModel.union_mem (dom_mem hsm)
    (TransitiveModel.prod_mem hv hdm')
  have htc : IsCountableIn M T := isCountableIn_union (dom_mem hsm)
    (TransitiveModel.prod_mem hv hdm') hc (isCountableIn_prod hv hdm'
      (isCountableIn_union (ran_mem hxm) (ran_mem hym)
        (isCountableIn_ran_of_tuple hn ha hx) (isCountableIn_ran_of_tuple hn ha hy))
      (isCountableIn_insert hdm hdm (isCountableIn_of_mem_aleph1In hδ)))
  have hts : T ⊆ ZFSet.prod A (aleph1In M) := by
    intro z hz
    rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨b, hb⟩ := mem_dom.mp hz
      exact (ZFSet.pair_mem_prod.mp (hsub hb)).1
    obtain ⟨a, hA, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hz
    refine ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.mem_union.mp hA).elim (fun h ↦ range_sub fx h) (fun h ↦ range_sub fy h), ?_⟩
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    · exact hδ
    exact isOrdinal_aleph1In.isTransitive.mem_trans hγ hδ
  obtain ⟨r, hr, hdr, hbit⟩ := exists_bits ha htm hts htc
    (definable_markBit hm hxm hym hsm hdm fx fy)
  refine ⟨r, hr, ?_, fun G hg hrg a hA γ hγ ↦ ?_⟩
  · intro z hz
    obtain ⟨u, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    have hu : u ∈ T := ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨b, hz⟩))
    exact (hbit u hu b hb).mpr (markBit_preserves hf h hd hz)
  have hz : ZFSet.pair a γ ∈ T := ZFSet.mem_union.mpr
    (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hA, hγ⟩))
  obtain ⟨b, hb⟩ := mem_dom.mp (hdr.symm ▸ hz : ZFSet.pair a γ ∈ dom r)
  have hb' := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P ha).mp hr).2.1 hb)).2
  exact (mem_bitsName_iff hg hrg hb).trans ((hbit _ hz b hb').mp hb)

/-- A common extension producing simultaneous high splits in all differing slots. -/
theorem split_aligned (ha : A ∈ M)
    (hcof : ∀ β ∈ aleph1In M, ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C)
    (hn : n ∈ ZFSet.omega) (hx : x ∈ TransitiveModel.funsIn M n A)
    (hy : y ∈ TransitiveModel.funsIn M n A)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (addOmega1Poset M A ha).P)
    (h : Aligned n x y p q) :
    let D := addOmega1Poset M A ha
    ∃ r ∈ D.P, D.Le r p ∧ D.Le r q ∧ ∀ G : Set ZFSet.{u}, IsGeneric D G → r ∈ G →
      Match (aleph1In M) (val G (bitsName D (ZFSet.prod A (aleph1In M)))) C N n x y := by
  have hs := union_mem ha hp hq h.agree
  obtain ⟨δ, hδ, hd, hh⟩ := fresh ha hs hcof
  have hf := ((mem_addOmega1Poset_P ha).mp hs).2.2.1
  obtain ⟨r, hr, hsr, hbit⟩ := assign ha hn hx hy hs (h.agreesOnSlots hf) hδ hd
  refine ⟨r, hr, (addOmega1Poset_le_iff ha).mpr
    ⟨hr, hp, fun _ h ↦ hsr (ZFSet.mem_union.mpr (Or.inl h))⟩,
    (addOmega1Poset_le_iff ha).mpr ⟨hr, hq, fun _ h ↦ hsr (ZFSet.mem_union.mpr (Or.inr h))⟩,
    fun G hg hrg i hi γ hγ he hn' ↦ ?_⟩
  have hne : apply x i ≠ apply y i := fun he ↦ hn' (he ▸ Iff.rfl)
  have hm := TransitiveModel.trans (M := M) TransitiveModel.omega_mem hn
  have fx := ((TransitiveModel.mem_funsIn hm ha).mp hx).2
  have fy := ((TransitiveModel.mem_funsIn hm ha).mp hy).2
  have hb := hbit G hg hrg
  have h₁ := hb _ (ZFSet.mem_union.mpr (Or.inl (tuple_mem_ran fx hi)))
  have h₂ := hb _ (ZFSet.mem_union.mpr (Or.inr (tuple_mem_ran fy hi)))
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ)
      (isOrdinal_aleph1In.mem hδ) with hlt | rfl | hgt
  · have hγ' : γ ∈ insert δ δ := ZFSet.mem_insert_of_mem _ hlt
    exact (hn' ((h₁ γ hγ').trans
      ((h.markBit_below fx fy hi hne hlt).trans (h₂ γ hγ').symm))).elim
  · exact hh
  · have hδ' : δ ∈ insert δ δ := ZFSet.mem_insert _ _
    exact (h.markBit_split fy hi hne hd ((h₁ δ hδ').symm.trans
      ((he δ hgt).trans (h₂ δ hδ')))).elim

assert_standard_axioms split_aligned

end TopologyByExample.Forcing.Singular
