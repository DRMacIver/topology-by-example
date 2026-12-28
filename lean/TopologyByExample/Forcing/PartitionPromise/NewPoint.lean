/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Iterand
public import TopologyByExample.Forcing.ProperIteration.Stages
public import TopologyByExample.Forcing.Sequence.Nodes
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.PartitionForcing.NewPoint
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# The generic point of the forcing with promises

The trees in a generic filter determine a point of Cantor space, which lies in none of the
closed sets promised by the conditions in the filter. In particular it is a new point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing

/-- **The generic point.** The forcing with promises adds a point which lies in none of the closed
sets promised by the conditions in the generic filter. -/
theorem exists_new_point (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (promisePoset M.carrier) G) :
    ∃ y ∈ (M.extend _ hG).carrier, IsPoint y ∧
      ∀ T F, ZFSet.pair T F ∈ G → ∀ a ∈ F, ¬Branch a y := by
  let Q := promisePoset M.carrier
  have hN := nodeSets_mem (V := M.carrier)
  have hFs := families_mem (V := M.carrier)
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hthin {T F} (h : ZFSet.pair T F ∈ G) : Thin M.carrier F T := (mem_iff.mp (hG.subset h)).2
  have meet {A : ZFSet.{u} → Prop} (hA : Definable1 M.carrier A)
      {p : ZFSet.{u}} (hp : p ∈ G)
      (h : ∀ T F, Q.Le (ZFSet.pair T F) p → ∃ t ∈ T, A (subtreeAt T t)) :
      ∃ T F, ZFSet.pair T F ∈ G ∧ A T := by
    obtain ⟨c, hc, ⟨T, -, F, -, rfl, h⟩, -⟩ := hG.meets_definable_denseBelow hp
      (Q := fun c ↦ ∃ T ∈ nodeSets M.carrier, ∃ F ∈ families M.carrier, c = ZFSet.pair T F ∧ A T)
      (by zfdef [hA]) (fun c hc hcp ↦ by
        obtain ⟨T, F, rfl⟩ := exists_pair hc
        obtain ⟨t, ht, hA⟩ := h T F hcp
        have hl := cone_le hc ht
        have hm := mem_iff.mp hl.mem_left
        exact ⟨_, hl.mem_left, hl, _, hm.2.mem_nodeSets, F, hm.1.mem_families, rfl, hA⟩)
    exact ⟨T, F, hc, h⟩
  let Good (t : ZFSet.{u}) := ∃ T F, ZFSet.pair T F ∈ G ∧ Stem T t
  have hgood {t} (h : Good t) : t ∈ rndBinSeqs.{u} := by
    obtain ⟨T, F, hT, h, -⟩ := h
    exact (hthin hT).1.2.1 h
  have hcomp {s t} (hs : Good s) (ht : Good t) (hd : dom s ⊆ dom t) : s ⊆ t := by
    have hsB := hgood hs
    have htB := hgood ht
    obtain ⟨S, F, hSG, -, hS⟩ := hs
    obtain ⟨T, F', hTG, -, hT⟩ := ht
    obtain ⟨W, hW, hWS, hWT⟩ := hG.directed hSG hTG
    obtain ⟨U, E, rfl⟩ := exists_pair (hG.subset hW)
    have hU := hthin hW
    have hUS := (le_iff.mp hWS).2.2.1
    have hUT := (le_iff.mp hWT).2.2.1
    obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs htB
    have hu₀ := hU.1.2.2.1
    obtain ⟨v, hv, -, hnv⟩ := exists_long hU.1 hu₀ (n+1)
    have hvB := hU.1.2.1 hv
    have hdt : dom t ⊆ dom v := by
      rw [hn]
      exact fun x hx ↦ hnv (ZFSet.mem_insert_of_mem _ hx)
    have h₁ := subset_of_comparable hsB hvB (hS v (hUS hv)).symm
      fun _ h ↦ hdt (hd h)
    have h₂ := subset_of_comparable htB hvB (hT v (hUT hv)).symm hdt
    obtain ⟨_, -, hf⟩ := exists_isFunc_of_mem_rndBinSeqs hvB
    exact node_subset (isFunction_of_isFunc hf) hsB h₁ h₂ hd
  have hex (n : ℕ) : ∃ t, Good t ∧ dom t = zfNat n := by
    have hn : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
    obtain ⟨T, F, hT, t, ht, hd, hst⟩ := meet (A := fun T ↦ ∃ t ∈ T, zfNat n ⊆ dom t ∧
      ∀ v ∈ T, v ⊆ t ∨ t ⊆ v) (by zfdef) hG.one_mem (fun T F hT ↦ by
        have hT := (mem_iff.mp hT.mem_left).2
        have hu₀ := hT.1.2.2.1
        obtain ⟨v, hv, -, hnv⟩ := exists_long hT.1 hu₀ n
        have h := stem_subtree hv
        exact ⟨v, hv, v, h.1, hnv, h.2⟩)
    have hTt := hthin hT
    have htB := hTt.1.2.1 ht
    obtain ⟨m, hm, hf⟩ := exists_isFunc_of_mem_rndBinSeqs htB
    obtain ⟨s, hs, hst', hds⟩ : ∃ s ∈ T, s ⊆ t ∧ dom s = zfNat n := by
      have hsub : restrict t (zfNat n) ⊆ t := fun p hp ↦ (mem_restrict.mp hp).1
      have hdv : dom (restrict t (zfNat n)) = zfNat n := dom_restrict_of_subset hd
      have hv : restrict t (zfNat n) ∈ rndBinSeqs.{u} := by
        refine node_of_isFunc (n := n) ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
        · obtain ⟨hpx, a, ha, b, rfl⟩ := mem_restrict.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hf.1 hpx)).2⟩
        · obtain ⟨b, hb⟩ := mem_dom.mp (hd ha)
          exact ⟨b, pair_mem_restrict.mpr ⟨hb, ha⟩, fun c hc ↦
            (isFunction_of_isFunc hf).2 a _ _ (pair_mem_restrict.mp hc).1 hb⟩
      exact ⟨_, hTt.1.2.2.2.1 t ht _ (node_fin hv) hsub, hsub, hdv⟩
    exact ⟨s, ⟨T, F, hT, hs, fun v hv ↦ by
      rcases hst v hv with h | h
      · exact node_comparable (isFunction_of_isFunc hf) (hTt.1.2.1 hv) (hTt.1.2.1 hs) h hst'
      · exact .inr fun _ hz ↦ h (hst' hz)⟩, hds⟩
  choose t ht hdt using hex
  let W := (M.extend _ hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hGW : genericSet Q G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet Q G ↔ t ∈ G := mem_genericSet hG.subset
  have hnode := hVW (nodeSets_mem (V := M.carrier))
  have hfam := hVW (families_mem (V := M.carrier))
  have hprod : ZFSet.prod ZFSet.omega.{u} (zfNat 2) ∈ W :=
    prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2))
  let y := ZFSet.sep (fun z ↦ ∃ T ∈ nodeSets M.carrier, ∃ F ∈ families M.carrier,
    ZFSet.pair T F ∈ genericSet Q G ∧ ∃ t ∈ T, z ∈ t ∧ ∀ v ∈ T, v ⊆ t ∨ t ⊆ v)
      (ZFSet.prod ZFSet.omega.{u} (zfNat 2))
  have hy : y ∈ W := sep_mem_of_definable (by zfdef) hprod
  have hyi {z} : z ∈ y ↔ ∃ t, Good t ∧ z ∈ t := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, T, -, F, -, hTG, t, ht, hz, h⟩
      exact ⟨t, ⟨T, F, hgs.mp hTG, ht, h⟩, hz⟩
    · rintro ⟨t, h, hz⟩
      obtain ⟨n, -, hf⟩ := exists_isFunc_of_mem_rndBinSeqs (hgood h)
      obtain ⟨T, F, hT, ht, h⟩ := h
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha, hb⟩,
        T, (hthin hT).mem_nodeSets, F, (mem_iff.mp (hG.subset hT)).1.mem_families, hgs.mpr hT,
        t, ht, hz, h⟩
  have hpt : IsPoint y := point_of_chain (t := t) (fun j ↦ hgood (ht j))
    (fun j ↦ hcomp (ht j) (ht (j+1)) (by
      rw [hdt, hdt]; exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h))
    (fun j ↦ (hdt j).symm ▸ fun _ h ↦ h) (fun p ↦ hyi.trans ⟨fun ⟨s, hs, hp⟩ ↦ by
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (hgood hs)
      exact ⟨n, hcomp hs (ht n) (by rw [hn, hdt]) hp⟩,
      fun ⟨j, hp⟩ ↦ ⟨t j, ht j, hp⟩⟩)
  refine ⟨y, hy, hpt, fun T₀ F₀ h₀ a ha hb ↦ ?_⟩
  have haM : a ∈ M.carrier := trans (mem_iff.mp (hG.subset h₀)).1.mem ha
  obtain ⟨T, F, hT, s, hs, hsa, hst⟩ := meet (p := ZFSet.pair T₀ F₀) (A := fun T ↦ ∃ t ∈ T,
    t ∉ a ∧ ∀ v ∈ T, v ⊆ t ∨ t ⊆ v) (by zfdef) h₀ (fun T F hT ↦ by
      obtain ⟨⟨-, hT'⟩, -, -, hb⟩ := le_iff.mp hT
      obtain ⟨v, hv, -, hva⟩ := (hb T (fun _ h ↦ h) hT').2 a ha _ hT'.1.2.2.1
      have h := stem_subtree hv
      exact ⟨v, hv, v, h.1, hva, h.2⟩)
  exact hsa (hb s ((hthin hT).1.2.1 hs) fun z hz ↦ hyi.mpr ⟨s, ⟨T, F, hT, hs, hst⟩, hz⟩)

/-- The family whose only member is the branch of a point. -/
theorem rows_point {V : Set ZFSet.{u}} [TransitiveModel V] {y : ZFSet.{u}} (hy : y ∈ V) :
    Rows V {ZFSet.sep (· ⊆ y) rndBinSeqs.{u}} := by
  have ha : ZFSet.sep (· ⊆ y) rndBinSeqs.{u} ∈ V :=
    sep_mem_of_definable (by zfdef) rndBinSeqs_mem
  refine ⟨singleton_mem ha, fun a h ↦ ?_, fun a h t ht s hs hst ↦ ?_, fun x hx _ ↦
    ⟨{ZFSet.pair ∅ (ZFSet.sep (· ⊆ y) rndBinSeqs.{u})},
      singleton_mem (pair_mem (empty_mem V) ha), fun a h _ ↦ ?_, fun n _ a h b h' _ _ ↦ ?_⟩⟩
  · exact ZFSet.mem_singleton.mp h ▸ ZFSet.sep_subset
  · obtain rfl := ZFSet.mem_singleton.mp h
    exact ZFSet.mem_sep.mpr ⟨hs, fun _ h ↦ (ZFSet.mem_sep.mp ht).2 (hst h)⟩
  · obtain rfl := ZFSet.mem_singleton.mp h
    exact ⟨∅, ZFSet.omega_zero, ZFSet.mem_singleton.mpr rfl⟩
  · exact (ZFSet.mem_singleton.mp h).trans (ZFSet.mem_singleton.mp h').symm

/-- A single branch is nowhere dense in every perfect tree. -/
theorem thin_point {V : Set ZFSet.{u}} {y T : ZFSet.{u}}
    (hp : IsPoint y) (hT : IsSacksTree V T) :
    Thin V {ZFSet.sep (· ⊆ y) rndBinSeqs.{u}} T := by
  refine ⟨hT, fun a h t ht ↦ ?_⟩
  obtain rfl := ZFSet.mem_singleton.mp h
  obtain ⟨v, -, htv, h₀, h₁⟩ := hT.exists_split ht
  by_cases h : snoc v ∅ ⊆ y
  · refine ⟨_, h₁, fun _ hz ↦ ZFSet.mem_insert_of_mem _ (htv hz), fun h' ↦ ?_⟩
    have := (isFunction_of_isFunc hp).2 _ _ _ (h (ZFSet.mem_insert _ _))
      ((ZFSet.mem_sep.mp h').2 (ZFSet.mem_insert _ _))
    have h₂ : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert _ _
    exact (ZFSet.eq_empty _).mp this.symm _ h₂
  · exact ⟨_, h₀, fun _ hz ↦ ZFSet.mem_insert_of_mem _ (htv hz),
      fun h' ↦ h (ZFSet.mem_sep.mp h').2⟩

open ProperIteration

/-- The forcing with promises adds a real. -/
theorem addsReal_promise (M : CTM.{u}) : AddsReal M (promisePoset M.carrier) := by
  refine addsReal_of_function fun H hH ↦ ?_
  obtain ⟨y, hy, hp, hn⟩ := exists_new_point M hH
  refine ⟨y, hy, ⟨fun z hz ↦ ?_, hp.2⟩, fun hyM ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hp.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
  let a := ZFSet.sep (· ⊆ y) rndBinSeqs.{u}
  have hr := rows_point hyM
  have ha : a ∈ M.carrier := trans hr.mem (ZFSet.mem_singleton.mpr rfl)
  have hN := nodeSets_mem (V := M.carrier)
  have hF := families_mem (V := M.carrier)
  obtain ⟨c, hc, ⟨T, -, F, -, rfl, h⟩, -⟩ := hH.meets_definable_denseBelow hH.one_mem
    (Q := fun c ↦ ∃ T ∈ nodeSets M.carrier, ∃ F ∈ families M.carrier, c = ZFSet.pair T F ∧ a ∈ F)
    (by zfdef) fun c hc _ ↦ by
      obtain ⟨T, F, rfl⟩ := exists_pair hc
      obtain ⟨hF, hT⟩ := mem_iff.mp hc
      have hF' := hF.union hr
      have hT' := hT.union (thin_point hp hT.1)
      have hl := le_of_subset hc hF' hT' (fun _ h ↦ h) fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
      exact ⟨_, hl.mem_left, hl, T, hT.mem_nodeSets, _, hF'.mem_families, rfl,
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))⟩
  exact hn T F hc a h fun t ht hty ↦ ZFSet.mem_sep.mpr ⟨ht, hty⟩

/-- The iterand adds a real. -/
theorem supplies_promise_addsReal (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (promiseSpec M hκ ho) AddsReal :=
  (supplies_promise M hκ ho).mono fun N _ h ↦ h ▸ addsReal_promise N

end TopologyByExample.Forcing.PartitionPromise
