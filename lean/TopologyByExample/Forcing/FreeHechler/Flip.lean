/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Align
public import TopologyByExample.Forcing.FreeHechler.Bit
public import TopologyByExample.Forcing.HechlerSplitting.Coupling
public import TopologyByExample.Forcing.HechlerSplitting.Twin
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Changing all bits outside a countable model and a finite support

The filters agree below a prescribed initial stage and on the elementary submodel.
Every later coordinate outside that model can have opposite bits, with only finitely
many exceptions. This gives both a splitting family and an obstruction to Q-sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Hechler

variable {M : CTM.{u}} {B : Book M} {A K θ γ α β r p q : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The bit read from the filter at stage `β`. -/
@[expose] def StageBit (B : Book M) (G : Set ZFSet.{u}) (β : ZFSet.{u}) :=
  FilterBit (aleph1In M.carrier) (B.relAt β (B.res G β)) (B.coord G β)

/-- Agreement on the elementary model, with opposite bits at all free coordinates. -/
@[expose] def Flips (B : Book M) (K γ r α : ZFSet.{u}) (G H : Set ZFSet.{u}) :=
  ∀ β ∈ α, (β ∈ K → ∀ i ∈ K ∩ aleph1In M.carrier, i ∈ B.coord G β ↔ i ∈ B.coord H β) ∧
    (γ ⊆ β → β ∉ K → β ∉ dom r → ¬ (B.StageBit G β ↔ B.StageBit H β))

/-- The agreement and opposition requirements are symmetric. -/
theorem Flips.symm (h : B.Flips K γ r α G H) : B.Flips K γ r α H G :=
  fun _ hβ ↦ ⟨fun hk i hi ↦ ((h _ hβ).1 hk i hi).symm,
    fun hs hk hd hh ↦ (h _ hβ).2 hs hk hd hh.symm⟩

private theorem flips_res (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hg : IsGeneric (B.poset hα) G) (hh : IsGeneric (B.poset hα) H) :
    B.Flips K γ r β (B.res G β) (B.res H β) ↔ B.Flips K γ r β G H := by
  unfold Flips StageBit
  refine forall₂_congr fun δ hδ ↦ ?_
  have hi := B.index_of_mem hβ hδ
  have hs' := B.subset_of_mem hβ hδ
  rw [coord_res hα hβ hs hg hδ, coord_res hα hβ hs hh hδ, res_res hβ hi hs', res_res hβ hi hs']

private theorem HasPresentations.flip_step (h : B.HasPresentations A) (k : B.Submodel A θ K)
    (ha : B.Aligned A r) (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (hh : IsGeneric (B.poset (B.index_lt hβ)) H)
    (ht : B.Flips K γ r β G H)
    (hp : p ∈ fsDomain M.carrier (insert β β)) (hq : q ∈ fsDomain M.carrier (insert β β))
    (he : q = ∅ ∨ p = q ∧ p = restrict r (insert β β))
    (hpg : restrict p β ∈ G) (hqh : restrict q β ∈ H) :
    ∃ L R, IsGeneric (B.poset (B.index_succ hβ)) L ∧ IsGeneric (B.poset (B.index_succ hβ)) R ∧
      B.res L β = G ∧ B.res R β = H ∧ p ∈ L ∧ q ∈ R ∧ B.Flips K γ r (insert β β) L R := by
  let O := aleph1In M.carrier
  let i := apply p β
  have hi := B.index_lt hβ
  have hj := B.index_succ hβ
  have hio : i ∈ O := by
    by_cases hd : β ∈ dom p
    · exact (dom_apply hj hp hd).1
    rw [show i = ∅ from apply_eq_empty_of_notMem_dom hd]
    exact (rel_isPre hβ hgood hg).zero
  have both (hd : β ∈ dom q) : p = q ∧ p = restrict r (insert β β) := by
    obtain ⟨j, hj⟩ := mem_dom.mp hd
    exact he.resolve_left fun eq ↦ ZFSet.notMem_empty _ (eq ▸ hj)
  obtain ⟨g, g', h1, h2, h3, h4, h5, h6⟩ : ∃ g g',
      IsGenericSet (B.ext β G) O (B.rel hβ G) g ∧ IsGenericSet (B.ext β H) O (B.rel hβ H) g' ∧
      i ∈ g ∧ (β ∈ dom q → i ∈ g') ∧ (β ∈ K → ∀ j ∈ K ∩ O, j ∈ g ↔ j ∈ g') ∧
      (β ∉ K → β ∉ dom r → ¬ (FilterBit O (B.rel hβ G) g ↔ FilterBit O (B.rel hβ H) g')) := by
    by_cases hk : β ∈ K
    · have hm := k.transfer hi hg hh fun _ hδ h j hj ↦ ((ht _ hδ).1 h j hj).mp
      have hs (hd : β ∈ dom q) : ∃ s,
          HasStem (M.extend _ hg).carrier (val G (B.reading A β)) i s ∧
          HasStem (M.extend _ hh).carrier (val H (B.reading A β)) i s := by
        obtain ⟨heq, hp'⟩ := both hd
        have he' : restrict p β = restrict r β := by
          rw [hp', restrict_restrict_of_subset (subset_insert_self β)]
        have hpi : ZFSet.pair β i ∈ p := (dom_apply hj hp (heq.symm ▸ hd)).2
        obtain ⟨s, hs⟩ := ha β hβ i (pair_mem_restrict.mp (hp' ▸ hpi)).1
        exact ⟨s, hs G hg (he' ▸ hpg), hs H hh (by rwa [← he', heq])⟩
      obtain ⟨g, g', h1, h2, h3, h4, h5⟩ := h.step hβ hgood (k.stage _ hk hi) k.countable
        k.words (k.names _ hk hβ) hg hh hm hio (β ∈ dom q) hs
      exact ⟨g, g', h1, h2, h3, h4, fun _ ↦ h5, fun h ↦ (h hk).elim⟩
    obtain ⟨g, h1, h3⟩ := exists_genericSet_mem (N := M.extend _ hg) (subset_ext hi hg aleph1In_mem)
      (rel_mem_ext hβ hg) (rel_isPre hβ hgood hg) hio
    by_cases hd : β ∈ dom r
    · obtain ⟨g', h2, h4⟩ := exists_genericSet_mem (N := M.extend _ hh)
        (subset_ext hi hh aleph1In_mem) (rel_mem_ext hβ hh) (rel_isPre hβ hgood hh) hio
      exact ⟨g, g', h1, h2, h3, fun _ ↦ h4, fun h ↦ (hk h).elim, fun _ h ↦ (h hd).elim⟩
    have ho := B.aleph1_stage hi hh
    have pre := rel_isPre hβ hgood hh
    rw [← ho] at pre
    obtain ⟨C, hC⟩ := (h.entry β hβ).2.2
    obtain ⟨g', h2, hn⟩ := choose_bit (C.incompatible (hC H hh))
      (rel_mem_ext hβ hh) pre (¬ FilterBit O (B.rel hβ G) g)
    rw [ho] at h2 hn
    refine ⟨g, g', h1, h2, h3, fun hq ↦ ?_, fun h ↦ (hk h).elim,
      fun _ _ e ↦ iff_not_self (e.trans hn)⟩
    obtain ⟨heq, hp'⟩ := both hq
    rw [← heq, hp', dom_restrict] at hq
    exact (hd (ZFSet.mem_inter.mp hq).1).elim
  obtain ⟨L, hl, el, cl⟩ := exists_combine hβ hgood hg h1
  obtain ⟨R, hr, er, cr⟩ := exists_combine hβ hgood hh h2
  refine ⟨L, R, hl, hr, el, er, mem_of_top hβ hl hp ((el.symm ▸ hpg : _ ∈ B.res L β).1) ?_,
    mem_of_top hβ hr hq ((er.symm ▸ hqh : _ ∈ B.res R β).1) ?_, ?_⟩
  · intro j hji
    rw [cl, ← (pair_mem_condition hj hp hji).2.2.2]
    exact h3
  · intro j hji
    have hd := mem_dom.mpr ⟨j, hji⟩
    rw [cr, ← (pair_mem_condition hj hq hji).2.2.2, ← (both hd).1]
    exact h4 hd
  · intro δ hδ
    rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
    · unfold StageBit
      rw [cl, cr, el, er]
      exact ⟨h5, fun _ ↦ h6⟩
    have h' : B.Flips K γ r β (B.res L β) (B.res R β) := by rwa [el, er]
    exact (flips_res hj hi (subset_insert_self β) hl hr).mp h' _ hδ

/-- The two generic filters can be extended together while preserving their prescribed bits. -/
theorem HasPresentations.coupling (h : B.HasPresentations A) (k : B.Submodel A θ K)
    (ha : B.Aligned A r) (good : ∀ β ∈ aleph2In M.carrier, B.Good β) (γ : ZFSet.{u}) :
    B.Coupling γ (B.Flips K γ r) (fun α p q ↦ p = ∅ ∨ q = ∅ ∨ p = q ∧ p = restrict r α) where
  single _ _ _ _ := ⟨.inr (.inl rfl), .inl rfl⟩
  narrow _ β _ _ hs p q he := by
    have h0 := restrict_empty_left β
    rcases he with rfl | rfl | ⟨rfl, rfl⟩
    exacts [.inl h0, .inr (.inl h0), .inr (.inr ⟨rfl, restrict_restrict_of_subset hs⟩)]
  step β hβ _ G H hg hh ht p hp q hq he hpg hqh := by
    rcases he with rfl | he
    · obtain ⟨R, L, hr, hl, e, e', hqR, hpL, t⟩ :=
        h.flip_step k ha hβ (good _ hβ) hh hg ht.symm hq hp (.inl rfl) hqh hpg
      exact ⟨L, R, hl, hr, e', e, hpL, hqR, t.symm⟩
    exact h.flip_step k ha hβ (good _ hβ) hg hh ht hp hq he hpg hqh
  limit _ hα _ hlim _ _ hg hh ht β hβ := by
    obtain ⟨δ, hδ, hs, h⟩ := ht _ (hlim _ hβ)
    exact (flips_res hα (B.index_of_mem hα hδ) (B.subset_of_mem hα hδ) hg hh).mp h _
      (hs (ZFSet.mem_insert _ _))

/-- Find generic filters through a given condition agreeing on the initial stage and all
the tests in the submodel, with opposite bits everywhere else up to finite exceptions. -/
theorem HasPresentations.flip (h : B.HasPresentations A) (k : B.Submodel A θ K)
    (good : ∀ β ∈ aleph2In M.carrier, B.Good β) (hγ : B.Index γ)
    (hp : p ∈ fsDomain M.carrier (aleph2In M.carrier)) :
    ∃ G H, IsGeneric (B.poset B.index_top) G ∧ IsGeneric (B.poset B.index_top) H ∧
      p ∈ G ∧ p ∈ H ∧ B.res G γ = B.res H γ ∧ (∀ q ∈ K, q ∈ G ↔ q ∈ H) ∧
      ∃ D : Set ZFSet.{u}, D.Finite ∧ ∀ β ∈ aleph2In M.carrier,
        γ ⊆ β → β ∉ K → β ∉ D → ¬ (B.StageBit G β ↔ B.StageBit H β) := by
  obtain ⟨r, hr, hle, ha⟩ := h.align B.index_top hp
  have hs := B.index_subset hγ
  obtain ⟨L, hl, hm⟩ := exists_generic M (B.poset hγ) (restrict_mem_domain B.index_top hγ hs hr)
  have ht : B.Flips K γ r γ L L := fun _ hβ ↦
    ⟨fun _ _ _ ↦ Iff.rfl, fun hs ↦ (ZFSet.mem_irrefl _ (hs hβ)).elim⟩
  obtain ⟨G, H, hg, hh, e, e', hm1, hm2, t⟩ := (h.coupling k ha good γ).extend
    B.index_top hγ (fun _ h ↦ h) hs hl hl ht hr hr
    (.inr (.inr ⟨rfl, (restrict_eq_self_of_mem_fsDomain aleph2In_mem hr).symm⟩)) hm hm
  exact ⟨G, H, hg, hh, hg.upward hm1 hp hle, hh.upward hm2 hp hle, e.trans e'.symm,
    fun _ hq ↦ ⟨k.transfer B.index_top hg hh (fun _ hβ h i hi ↦ ((t _ hβ).1 h i hi).mp) _ hq,
      k.transfer B.index_top hh hg (fun _ hβ h i hi ↦ ((t _ hβ).1 h i hi).mpr) _ hq⟩,
    {x | x ∈ dom r}, IsFiniteIn.finite ((mem_fsDomain aleph2In_mem).mp hr).2.2.2,
    fun _ hβ ↦ (t _ hβ).2⟩

end TopologyByExample.Forcing.Book
