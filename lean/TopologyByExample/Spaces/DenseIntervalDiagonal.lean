/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DenseIntervalTips
public import TopologyByExample.Theorems.CrowdedLuzin
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Luzin sets control the diagonal of the interval with added points

A Luzin set approaches every added point along the cocountable
filter. In its absence we can restrict uncountably many pairs to a
closed subspace with a continuous injection into a metrizable space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.DenseIntervalTips

open Space SetTheory

theorem not_smallDiagonal (h : ExistsLuzinSet) : ¬ SmallDiagonal Space := by
  obtain ⟨L, hl, hm⟩ := (exists_luzin_iff crowded_interval).mpr h
  obtain ⟨i⟩ := nonempty_index
  let f := fun x : I ↦ (tip i, old x)
  have hi : Injective f := fun _ _ e ↦ old_injective (Prod.mk.inj e).2
  intro hs
  obtain ⟨T, ht, hu, hd⟩ := hs (f '' L)
    (fun h ↦ hl (countable_of_injective_of_countable_image hi.injOn h))
    (by rintro _ ⟨x, -, rfl⟩; simp [f])
  have hp : (tip i, tip i) ∈ (closure T)ᶜ := fun he ↦ hd _ he rfl
  obtain ⟨U, V, -, hv, hiu, hiv, hsub⟩ := isOpen_prod_iff.mp
    isClosed_closure.isOpen_compl _ _ hp
  have hn := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hv.1, hv.2 i hiv⟩).2
  refine hu (((hm _ hn.isMeagre).image f).mono fun p hp ↦ ?_)
  obtain ⟨x, hx, rfl⟩ := ht hp
  exact ⟨x, ⟨hx, fun hy ↦ hsub (a := f x) ⟨hiu, hy⟩ (subset_closure hp)⟩, rfl⟩

private def collapse : Space → I
  | old x => x
  | tip _ => 0

private def code (e : Index ↪ I) : Space → Bool × I
  | old x => (false, x)
  | tip i => (true, e i)

private theorem injective_code (e : Index ↪ I) : Injective (code e) := by
  rintro (x | i) (y | j) <;> simp [code]

private theorem closed_preimage {F : Set I} (hc : IsClosed F) (hd : IsNowhereDense F) :
    IsClosed (collapse ⁻¹' F) := by
  have h := isClosed_isNowhereDense_iff_compl.mp ⟨hc, hd⟩
  exact isOpen_compl_iff.mp ⟨h.1, fun _ _ ↦ h.2⟩

private theorem small_preimage {F : Set I} (hc : IsClosed F) (hd : IsNowhereDense F) :
    SmallDiagonal (collapse ⁻¹' F) := by
  obtain ⟨e⟩ := (show #Index ≤ #I from (mk_out _).le.trans
    (aleph_one_le_continuum.trans_eq mk_unitInterval.symm))
  let Z := collapse ⁻¹' F
  let g := (code e) ∘ (Subtype.val : Z → Space)
  have hg : Continuous g := by
    refine continuous_def.mpr fun U hu ↦ isOpen_induced_iff.mpr ?_
    let V := code e ⁻¹' U ∪ Zᶜ
    have ho : IsOpen V := by
      have ht := isClosed_isNowhereDense_iff_compl.mp ⟨hc, hd⟩
      exact ⟨(hu.preimage (continuous_const.prodMk continuous_id)).union ht.1,
        fun _ _ ↦ ht.2.mono (fun _ h ↦ .inr h)⟩
    refine ⟨V, ho, ?_⟩
    ext z
    exact or_iff_left (not_not.mpr z.property)
  exact SmallDiagonal.of_injective hg ((injective_code e).comp Subtype.val_injective)
    (SmallDiagonal.of_gdelta isClosed_diagonal.isGδ)

theorem smallDiagonal (h : ¬ ExistsLuzinSet) : SmallDiagonal Space := by
  intro S hu hs
  obtain ⟨F, hf, hd, hu'⟩ := uncountable_nowhere_dense h crowded_interval hu
    (collapse ∘ Prod.fst)
  obtain ⟨G, hg, he, hu''⟩ := uncountable_nowhere_dense h crowded_interval hu'
    (collapse ∘ Prod.snd)
  let Z := collapse ⁻¹' (F ∪ G)
  have hc : IsClosed Z := closed_preimage (hf.union hg) (hd.union he)
  have hz : SmallDiagonal Z := small_preimage (hf.union hg) (hd.union he)
  have H := (SmallDiagonal.iff_on.mp hz).image hc.isClosedEmbedding_subtypeVal
  obtain ⟨T, ht, hn, hm⟩ := H _ (by
    intro p hp
    let x : Z := ⟨p.1, .inl hp.1.2⟩
    let y : Z := ⟨p.2, .inr hp.2⟩
    exact ⟨(x, y), fun e ↦ hs p hp.1.1 (congrArg Subtype.val (show x = y from e)), rfl⟩)
    hu''
  exact ⟨T, fun p hp ↦ (ht hp).1.1, hn, fun _ hp ↦ hm hp⟩

end TopologyByExample.DenseIntervalTips
