/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Coupling
public import TopologyByExample.Forcing.IndependentSplitting.Quotient
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Genericity at a limit under coordinate translation

A filter on a finite-support iteration is read from a second iteration.
Assume that each proper restriction is generic and that at each coordinate
the translation of a label depends only on the earlier generic filter.
At a limit the translated filter is generic. Given a condition in the
second iteration, choose an initial segment beyond the coordinates it
uses. A dense set of the first iteration supplies a condition compatible
with the first filter up to this point. The remaining finitely many labels
can be prescribed one at a time on the second side.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel TopologyByExample.IndependentSplitting

variable {M N : CTM.{u}} {B : Book M} {C : Book N} {α β i p q : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Prescribe a label at a fresh coordinate while retaining a condition
and the generic filter on all earlier stages. -/
theorem exists_coord_through (hβ : C.Index β) (hG : IsGeneric (C.poset hβ) G) (hq : q ∈ G)
    (hi : i ∈ β) (hfree : i ∉ dom q) {η : ZFSet.{u}} (hη : η ∈ aleph1In N.carrier) :
    ∃ L, IsGeneric (C.poset hβ) L ∧ q ∈ L ∧ C.res L i = C.res G i ∧ η ∈ C.coord L i := by
  have hii := C.index_of_mem hβ hi
  have his := C.subset_of_mem hβ hi
  have hi2 := C.index_subset hβ hi
  have hs : insert i i ⊆ β := fun x hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e ▸ hi) fun h ↦ his h
  let a := insert (ZFSet.pair i η) (∅ : ZFSet.{u})
  have ha : a ∈ fsDomain N.carrier β := domain_mono hβ (C.index_succ hi2) hs
    (C.insert_mem_domain hi2 (empty_mem_fsDomain (C.index_mem hii)) hη)
  have he {z} (hz : z ∈ a) : z = ZFSet.pair i η :=
    (ZFSet.mem_insert_iff.mp hz).resolve_right (ZFSet.notMem_empty _)
  have hu := union_mem_domain hβ (hG.subset hq) ha fun j ξ ν hj hj' ↦ by
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (he hj')
    exact (hfree (mem_dom.mpr ⟨ξ, hj⟩)).elim
  have hr : restrict (q ∪ a) i = restrict q i := by
    ext z
    rw [mem_restrict, mem_restrict]
    refine ⟨fun h ↦ ⟨?_, h.2⟩, fun h ↦ ⟨ZFSet.mem_union.mpr (.inl h.1), h.2⟩⟩
    rcases ZFSet.mem_union.mp h.1 with hz | hz
    · exact hz
    obtain ⟨j, hj, ξ, hjξ⟩ := h.2
    exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp (hjξ.symm.trans (he hz))).1 ▸ hj)).elim
  obtain ⟨L, hL, hul, hres⟩ := exists_extend hβ hii his (res_generic hβ hii his hG)
    hu (hr.symm ▸ restrict_mem_res hβ hii his hG hq)
  exact ⟨L, hL, hL.upward hul (hG.subset hq)
    (le_of_subset hβ hu (hG.subset hq) fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)),
    hres, mem_coord.mpr ⟨hη, _, hul, ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))⟩⟩

/-- A finite-support filter at a limit is determined by its proper restrictions. -/
private theorem filter_limit_of_res (hα : B.Index α) (hl : IsLimitOrdinal α)
    {K : Set ZFSet.{u}} (hk : K ⊆ (B.poset hα).P)
    (hg : ∀ (i : ZFSet.{u}) (hi : i ∈ α), IsGeneric (B.poset (B.index_of_mem hα hi)) (B.res K i)) :
    IsFilter (B.poset hα) K := by
  have h0 := empty_mem_of_isOrdinal hl.1 hl.2.1
  have hpair (p q) (hp : p ∈ fsDomain M.carrier α) (hq : q ∈ fsDomain M.carrier α) :
      ∃ i ∈ α, p ∈ fsDomain M.carrier i ∧ q ∈ fsDomain M.carrier i := by
    obtain ⟨j, hj, -, hp'⟩ := exists_stage_above hα h0 hl.2.2 hp
    obtain ⟨i, hi, hji, hq'⟩ := exists_stage_above hα hj hl.2.2 hq
    exact ⟨i, hi, domain_mono (B.index_of_mem hα hi) (B.index_of_mem hα hj) hji hp', hq'⟩
  have he {i p q} (hi : i ∈ α) (hp : p ∈ fsDomain M.carrier i) (hq : q ∈ fsDomain M.carrier i) :
      (B.poset hα).Le p q ↔ (B.poset (B.index_of_mem hα hi)).Le p q :=
    fsIter_le_iff_of_mem hα (B.index_of_mem hα hi) (B.subset_of_mem hα hi) hp hq
  refine ⟨hk, (hg _ h0).one_mem.1, fun p q hp hq hpq ↦ ?_, fun p q hp hq ↦ ?_⟩
  · obtain ⟨i, hi, hp', hq'⟩ := hpair _ _ (hk hp) hq
    exact ((hg i hi).upward ⟨hp, hp'⟩ hq' ((he hi hp' hq').mp hpq)).1
  · obtain ⟨i, hi, hp', hq'⟩ := hpair _ _ (hk hp) (hk hq)
    obtain ⟨r, hr, h1, h2⟩ := (hg i hi).directed ⟨hp, hp'⟩ ⟨hq, hq'⟩
    exact ⟨r, hr.1, (he hi hr.2 hp').mpr h1, (he hi hr.2 hq').mpr h2⟩

/-- Data for reading coordinates of a limit filter. The map on labels
can depend on the generic filter before the corresponding coordinate. -/
structure LimitReading (B : Book M) (C : Book N) {α β : ZFSet.{u}} (hα : B.Index α)
    (hβ : C.Index β) (e : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u} → Set ZFSet.{u}) : Prop where
  maps : ∀ i ∈ α, e i ∈ β
  inj : Set.InjOn e {i | i ∈ α}
  read : ∃ T ∈ N.carrier, ∀ G, IsGeneric (C.poset hβ) G → ∀ p,
    p ∈ H G ↔ p ∈ fsDomain M.carrier α ∧ ∃ q ∈ G, ZFSet.pair p q ∈ T
  generic : ∀ G, IsGeneric (C.poset hβ) G → ∀ i, ∀ hi : i ∈ α,
    IsGeneric (B.poset (B.index_of_mem hα hi)) (B.res (H G) i)
  prior : ∀ G L, IsGeneric (C.poset hβ) G → IsGeneric (C.poset hβ) L → ∀ i ∈ α,
    C.res L (e i) = C.res G (e i) → B.res (H L) i = B.res (H G) i
  label : ∀ G, IsGeneric (C.poset hβ) G → ∀ i ∈ α, ∀ ξ ∈ aleph1In M.carrier,
    ∃ η ∈ aleph1In N.carrier, ∀ L, IsGeneric (C.poset hβ) L → C.res L (e i) = C.res G (e i) →
      η ∈ C.coord L (e i) → ξ ∈ B.coord (H L) i

namespace LimitReading

variable {hα : B.Index α} {hβ : C.Index β} {e : ZFSet.{u} → ZFSet.{u}}
  {H : Set ZFSet.{u} → Set ZFSet.{u}} (h : LimitReading B C hα hβ e H)

include h

private theorem step (hl : IsLimitOrdinal α) (hi : i ∈ α) (hfree : e i ∉ dom q)
    (hp : p ∈ fsDomain M.carrier α) (hG : IsGeneric (C.poset hβ) G) (hq : q ∈ G)
    (hprev : restrict p i ∈ H G) :
    ∃ L, IsGeneric (C.poset hβ) L ∧ q ∈ L ∧ restrict p (insert i i) ∈ H L := by
  have hj := hl.2.2 i hi
  have he : ∃ L, IsGeneric (C.poset hβ) L ∧ q ∈ L ∧ C.res L (e i) = C.res G (e i) ∧
      ∀ ξ, ZFSet.pair i ξ ∈ p → ξ ∈ B.coord (H L) i := by
    by_cases hmem : i ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp hmem
      obtain ⟨η, hη, ht⟩ := h.label G hG i hi ξ (pair_mem_condition hα hp hξ).2.1
      obtain ⟨L, hL, hqL, hr, hc⟩ := exists_coord_through hβ hG hq (h.maps i hi) hfree hη
      refine ⟨L, hL, hqL, hr, fun ζ hζ ↦ ?_⟩
      rw [((mem_fsDomain (B.index_mem hα)).mp hp).2.2.1.2 _ _ _ hζ hξ]
      exact ht L hL hr hc
    exact ⟨G, hG, hq, rfl, fun ξ hξ ↦ (hmem (mem_dom.mpr ⟨ξ, hξ⟩)).elim⟩
  obtain ⟨L, hL, hqL, hr, hc⟩ := he
  have hpre : restrict p i ∈ B.res (H L) i := by
    rw [h.prior G L hG hL i hi hr]
    exact ⟨hprev, restrict_mem_domain hα (B.index_of_mem hα hi) (B.subset_of_mem hα hi) hp⟩
  have hg := h.generic L hL _ hj
  have hi2 := B.index_subset hα hi
  refine ⟨L, hL, hqL, (mem_of_top hi2 hg
    (restrict_mem_domain hα (B.index_succ hi2) (B.subset_of_mem hα hj) hp) ?_ ?_).1⟩
  · rw [restrict_restrict_of_subset (subset_insert_self i)]
    exact ⟨hpre.1, domain_mono (B.index_succ hi2) (B.index_lt hi2) (subset_insert_self i) hpre.2⟩
  · intro ξ hξ
    obtain ⟨hξ1, r, hrL, hξr⟩ := mem_coord.mp (hc ξ (pair_mem_restrict.mp hξ).1)
    obtain ⟨T, -, hT⟩ := h.read
    have hflt := filter_limit_of_res hα hl (K := H L) (fun r hr ↦ ((hT L hL r).mp hr).1)
      (h.generic L hL)
    have hrP := hflt.subset hrL
    have hjα := B.subset_of_mem hα hj
    have hrd := restrict_mem_domain hα (B.index_succ hi2) hjα hrP
    have hr' := hflt.upward hrL (domain_mono hα (B.index_succ hi2) hjα hrd)
      (le_restrict hα (B.index_succ hi2) hjα hrP)
    exact mem_coord.mpr ⟨hξ1, _, ⟨hr', hrd⟩, pair_mem_restrict.mpr ⟨hξr, ZFSet.mem_insert _ _⟩⟩

/-- Free coordinates beyond a given stage permit a prescribed condition of the
projected filter while retaining an existing condition of the original filter. -/
theorem realize_extension (hl : IsLimitOrdinal α) (hi : i ∈ α)
    (hfree : ∀ j ∈ α, i ⊆ j → e j ∉ dom q)
    (hp : p ∈ fsDomain M.carrier α) (hG : IsGeneric (C.poset hβ) G) (hq : q ∈ G)
    (hprev : restrict p i ∈ H G) :
    ∃ L, IsGeneric (C.poset hβ) L ∧ q ∈ L ∧ p ∈ H L := by
  suffices hall : ∀ δ, B.Index δ → δ ⊆ α → i ⊆ δ →
      ∃ L, IsGeneric (C.poset hβ) L ∧ q ∈ L ∧ restrict p δ ∈ H L by
    simpa only [restrict_eq_self_of_mem_fsDomain (B.index_mem hα) hp] using
      hall α hα (fun _ h ↦ h) (B.subset_of_mem hα hi)
  intro δ
  induction δ using ZFSet.inductionOn with
  | h δ ih =>
    intro hδ hδα hiδ
    have ho := B.index_ordinal hδ
    rcases (hl.1.mem hi).mem_trichotomous ho with hm | hm | hm
    · by_cases hlim : ∀ γ ∈ δ, insert γ γ ∈ δ
      · obtain ⟨γ, hγ, hiγ, hpγ⟩ := exists_stage_above hδ hm hlim
          (restrict_mem_domain hα hδ hδα hp)
        have hγδ := B.subset_of_mem hδ hγ
        have he := restrict_eq_self_of_mem_fsDomain (B.index_mem (B.index_of_mem hδ hγ)) hpγ
        rw [restrict_restrict_of_subset hγδ] at he
        rw [← he]
        exact ih γ hγ (B.index_of_mem hδ hγ) (hγδ.trans hδα) hiγ
      push Not at hlim
      obtain ⟨γ, hγ, hn⟩ := hlim
      have he := eq_succ_of_notMem ho hγ hn
      have hiγ : i ⊆ γ := (ZFSet.mem_insert_iff.mp (show i ∈ insert γ γ from he.symm ▸ hm)).elim
        (fun h ↦ h ▸ fun _ hx ↦ hx) fun h ↦ (ho.mem hγ).isTransitive _ h
      obtain ⟨L, hL, hqL, hr⟩ := ih γ hγ (B.index_of_mem hδ hγ)
        ((B.subset_of_mem hδ hγ).trans hδα) hiγ
      rw [← he]
      exact h.step hl (hδα hγ) (hfree γ (hδα hγ) hiγ) hp hL hqL hr
    · rw [← hm]
      exact ⟨G, hG, hq, hprev⟩
    exact (ZFSet.mem_irrefl _ (hiδ hm)).elim

/-- The genericity and coordinate translations at proper stages imply
genericity at the limit. The smaller ground model may have different
cardinals, and the map on coordinates need only be injective. -/
theorem generic_limit (hl : IsLimitOrdinal α) (hMN : M.carrier ⊆ N.carrier)
    (hG : IsGeneric (C.poset hβ) G) : IsGeneric (B.poset hα) (H G) := by
  obtain ⟨T, hT, ht⟩ := h.read
  refine ⟨filter_limit_of_res hα hl (fun p hp ↦ ((ht G hG p).mp hp).1) (h.generic G hG),
    fun D hD hd ↦ ?_⟩
  have hp := hMN (fsDomain_mem (B.index_mem hα))
  have hD' := hMN hD
  have hP := (C.poset hβ).P_mem
  have hR := (C.poset hβ).le_mem
  let Y := ZFSet.sep (fun s ↦ ∃ p ∈ D, p ∈ fsDomain M.carrier α ∧ ∃ r ∈ (C.poset hβ).P,
    ZFSet.pair p r ∈ T ∧ ZFSet.pair s r ∈ (C.poset hβ).le) (C.poset hβ).P
  have hY : Y ∈ N.carrier := sep_mem_of_definable (by zfdef) hP
  have hy : (C.poset hβ).IsDense Y := by
    intro q hq
    have hfin : {i | i ∈ α ∧ e i ∈ dom q}.Finite :=
      Set.Finite.of_injOn (f := e) (fun _ hi ↦ hi.2) (fun _ hi _ hj ↦ h.inj hi.1 hj.1)
        (dom_finite hβ hq)
    obtain ⟨i, hi, hbound⟩ := exists_bound_finite hl.1 (empty_mem_of_isOrdinal hl.1 hl.2.1)
      (fun j hj ↦ ⟨_, hl.2.2 j hj, ZFSet.mem_insert _ _⟩) hfin fun _ hj ↦ hj.1
    have hfree : ∀ j ∈ α, i ⊆ j → e j ∉ dom q :=
      fun j hj hij hm ↦ ZFSet.mem_irrefl _ (hij (hbound j ⟨hj, hm⟩))
    obtain ⟨K, hK, hqK⟩ := exists_generic N _ hq
    have hprev := h.generic K hK i hi
    have hi' := B.index_of_mem hα hi
    have his := B.subset_of_mem hα hi
    obtain ⟨F, hF, -, hf⟩ := exists_extend hα hi' his hprev (empty_mem_fsDomain (B.index_mem hα))
      (by rw [restrict_empty_left]; exact hprev.one_mem)
    obtain ⟨p, hpF, hpD⟩ := hF.meets_dense D hD hd
    have hpi := restrict_mem_res hα hi' his hF hpF
    rw [hf] at hpi
    obtain ⟨L, hL, hqL, hpL⟩ := h.realize_extension hl hi hfree (hF.subset hpF) hK hqK hpi.1
    obtain ⟨hpp, r, hrL, hpr⟩ := (ht L hL p).mp hpL
    obtain ⟨s, hs, hsq, hsr⟩ := hL.directed hqL hrL
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hL.subset hs, p, hpD, hpp, r, hL.subset hrL, hpr, hsr⟩, hsq⟩
  obtain ⟨s, hs, hsY⟩ := hG.meets_dense Y hY hy
  obtain ⟨-, p, hpD, hpp, r, hr, hpr, hsr⟩ := ZFSet.mem_sep.mp hsY
  exact ⟨p, (ht G hG p).mpr ⟨hpp, r, hG.upward hs hr hsr, hpr⟩, hpD⟩

/-- The projected extension is a submodel of the original extension. -/
theorem ext_subset_limit (hl : IsLimitOrdinal α) (hMN : M.carrier ⊆ N.carrier)
    (hG : IsGeneric (C.poset hβ) G) : B.ext α (H G) ⊆ C.ext β G := by
  have := ext_model hβ hG
  have hK := h.generic_limit hl hMN hG
  have hV := subset_ext hβ hG
  obtain ⟨T, hT, ht⟩ := h.read
  have hTV := hV hT
  have hg := gset_mem_ext hβ hG
  refine ext_subset hα hK (hMN.trans hV) ?_
  have he : B.gset α (H G) = ZFSet.sep (fun p ↦ ∃ q ∈ C.gset β G,
      ZFSet.pair p q ∈ T) (fsDomain M.carrier α) := by
    ext p
    simp only [mem_gset hα hK, ht G hG, ZFSet.mem_sep, mem_gset hβ hG]
  rw [he]
  exact sep_mem_of_definable (by zfdef) (hV (hMN (fsDomain_mem (B.index_mem hα))))

end LimitReading

end TopologyByExample.Forcing.Book
