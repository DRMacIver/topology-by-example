/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Capture
import TopologyByExample.Forcing.Souslin.Submodel
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# The lower limit of a sequence from a family

A good model containing the family reads exactly the entries of the family with rank below
its height. If a point lies in the closure of the union of the family, the lower limit test
then produces a sequence whose lower limit contains the whole fibre above the restriction
of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows PPointLimit

/-- Adherence to the union of the designated sets. -/
def NearFamily (V : Set ZFSet.{u}) [TransitiveModel V] (H A x : ZFSet.{u}) : Prop :=
  ∀ U ∈ basic V (aleph1In V), Hits x U → ∃ j ∈ A, Meets V H j U

/-- Every clopen set meeting the given fibre eventually meets the designated sets. -/
def Reaches (V : Set ZFSet.{u}) [TransitiveModel V] (H a t f : ZFSet.{u}) : Prop :=
  ∀ U ∈ basic V (aleph1In V), (∃ y ∈ fibre V H a t, Hits y U) →
    ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → Meets V H (apply f n) U

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H J K θ A j a x t : ZFSet.{u}}

theorem System.entry_in (h : System V H J) (hm : Model V θ K) (hA : A ∈ K)
    (hs : A ⊆ J) (hj : j ∈ A) : j ∈ K ↔ fst j ∈ Model.height V K := by
  have he := (h.plate j (hs hj)).1
  constructor
  · intro hjK
    have hK : ZFSet.pair (fst j) (snd j) ∈ K := he ▸ hjK
    exact ZFSet.mem_inter.mpr ⟨(hm.unpair hK).1, h.rank_mem (hs hj)⟩
  intro hf
  have hfk := (ZFSet.mem_inter.mp hf).1
  obtain ⟨i, hiK, hi, he⟩ := hm.witness hA (P := fun i ↦ fst i = fst j)
    (PureDelta0.bex_pair 0 (.eq 1 3)) [fst j] (by simp [hfk]) (fun i hi ↦ by
      change (∃ p q, i = ZFSet.pair p q ∧ p = fst j) ↔ _
      constructor
      · rintro ⟨p, q, rfl, h⟩
        rwa [fst_pair]
      exact fun h' ↦ ⟨_, _, (h.plate i (hs hi)).1, h'⟩) ⟨j, hj, rfl⟩
  exact h.unique i (hs hi) j (hs hj) he ▸ hiK

/-- The lower limit test on the part of the family in the good model. -/
theorem Good.lower (hg : Good V H J K {∅}) (h : System V H J) (hm : Model V θ K)
    (hA : A ∈ K) (hs : A ⊆ J) : Lower V H (Model.height V K) (A ∩ K) := by
  let R := ZFSet.prod (dom A) ZFSet.omega
  have hR : R ∈ K := hm.prod_mem (elemSubmodel_dom_mem hm hA) (hm.omega_mem hA)
  have he : readPlates J (Model.height V K) {∅} (ZFSet.prod {∅} R) = A ∩ K := by
    ext j
    unfold R
    rw [mem_readPlates, bit_matrix, ZFSet.pair_mem_prod, and_iff_left ZFSet.omega_zero]
    refine Iff.trans ?_ ZFSet.mem_inter.symm
    constructor
    · rintro ⟨hj, ha, hdom⟩
      obtain ⟨x, hx⟩ := mem_dom.mp hdom
      have hh := h.unique _ (hs hx) _ hj fst_pair
      have hjA : j ∈ A := hh ▸ hx
      exact ⟨hjA, (h.entry_in hm hA hs hjA).mpr ha⟩
    rintro ⟨hj, hjK⟩
    exact ⟨hs hj, (h.entry_in hm hA hs hj).mp hjK,
      mem_dom.mpr ⟨snd j, (h.plate j (hs hj)).1 ▸ hj⟩⟩
  exact he ▸ (hg.matrix hm hR).2

/-- A family approaching a projected point through all the low clopen sets meets the
hypothesis of the lower limit test. -/
theorem adh_combined (h : System V H J) (hm : Model V θ K) (hA : A ∈ K)
    (hC : contacts V H J ∈ K) (hs : A ⊆ J)
    (hh : ∀ U ∈ basic V (Model.height V K), Hits t U → ∃ j ∈ A, Meets V H j U) :
    Adh V (Model.height V K) (combined H (Model.height V K) (A ∩ K)) t := by
  intro U hu ht
  have hU := (basic_mem_model hm hA hu).2.2
  obtain ⟨j, hj, hj'⟩ := hh U hu ht
  obtain ⟨i, hiK, hi, hic⟩ := hm.witness hA
    (P := fun i ↦ ZFSet.pair i U ∈ contacts V H J) (PureDelta0.pair_mem 0 1 2)
    [U, contacts V H J] (by simp [hU, hC]) (fun _ _ ↦ Iff.rfl)
    ⟨j, hj, mem_contacts.mpr ⟨hs hj, basic_of_level hm.height_mem hu, hj'⟩⟩
  have ha := (h.entry_in hm hA hs hi).mp hiK
  have hi' := (isOrdinal_aleph1In.mem hm.height_mem).isTransitive _ ha
  obtain ⟨d, hd, hd'⟩ := (h.meets_iff hm.height_mem hi' hu).mp (mem_contacts.mp hic).2.2
  exact ⟨d, mem_combined.mpr ⟨(mem_lift.mp hd).1, i, ZFSet.mem_inter.mpr ⟨hi, hiK⟩, hd⟩, hd'⟩

/-- Extract a sequence with a prescribed fibre in its lower limit. -/
theorem Rich.reaches (hr : Rich V H J) (h : System V H J) (hA : A ∈ V)
    (hs : A ⊆ J) (hx : x ∈ branches V H) (hh : NearFamily V H A x) :
    ∃ a ∈ aleph1In V, ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega A f ∧ Reaches V H a (x ∩ a) f := by
  have hc := contacts_mem h.mem h.reg
  obtain ⟨θ, K, hm, hl, hg⟩ := hr [A, contacts V H J] (by simp [hA, hc])
  let a := Model.height V K
  have ha : a ∈ aleph1In V := hm.height_mem
  have hak := hl A (by simp)
  have ht := hg.lower h hm hak hs
  have hAd : Adh V a (combined H a (A ∩ K)) (x ∩ a) := by
    refine adh_combined h hm hak (hl _ (by simp)) hs ?_
    intro U hU hu
    exact hh U (basic_of_level ha hU) ((inter_hits (basic_support
      (trans aleph1In_mem ha) hU)).mp hu)
  obtain ⟨f, hf, he⟩ := ht _ (branch_at hx ha) hAd
  obtain ⟨hf, hff⟩ := (mem_funsIn omega_mem (inter_mem hA hm.elem.1)).mp hf
  refine ⟨a, ha, f, hf, ⟨?_, hff.2⟩, ?_⟩
  · intro z hz
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.mem_inter.mp hj).1⟩
  rintro U hU ⟨y, hy, hu⟩
  obtain ⟨hy, hey⟩ := mem_fibre.mp hy
  obtain ⟨b, hb, hab, hub⟩ := exists_basic_level hU ha
  have ht := basic_support (trans aleph1In_mem hb) hub
  obtain ⟨k, hk, h'⟩ := he b hb hab U hub
    ⟨_, branch_at hy hb, (cut_cut hab).trans hey, (inter_hits ht).mpr hu⟩
  refine ⟨k, hk, ?_⟩
  intro n hn hkn
  obtain ⟨d, hd, _, hdu⟩ := h' n hn hkn
  obtain ⟨z, hz⟩ := h.branch ha (mem_lift.mp hd).1
  obtain ⟨hj, hjK⟩ := ZFSet.mem_inter.mp (apply_mem_codomain hff hn)
  have hja := (isOrdinal_aleph1In.mem ha).isTransitive _ ((h.entry_in hm hak hs hj).mp hjK)
  obtain ⟨hz', hez⟩ := mem_fibre.mp hz
  exact ⟨z, fibre_into_plate hd hja hz, (inter_hits ht).mp
    (hdu _ (branch_at hz' hb) ((cut_cut hab).trans hez))⟩

end TopologyByExample.Forcing.SplittingLimit
