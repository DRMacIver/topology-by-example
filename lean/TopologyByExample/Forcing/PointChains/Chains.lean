/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Segments

/-!
# Total genericity along chains for one point family

The induction statement is that for a given chain and a base condition,
the family of boxes admitting no extension totally generic for the chain
belongs to the ideal. This allows one model in a longer chain to realise
the previous requirements while respecting the current neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PartitionTight PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ p q K θ T : ZFSet.{u}}

theorem Total.generic {Q : ForcingPoset V} (h : Total Q.P Q.le K q) (hq : q ∈ Q.P) :
    IsNGenericIn V Q K q := by
  refine ⟨hq, fun D hD hs hd r hr ↦ ?_⟩
  obtain ⟨d, h₁, h₂, h₃⟩ := h D hD (fun _ h ↦ hs h) hd
  exact ⟨d, ZFSet.mem_inter.mpr ⟨h₁, h₂⟩, r, hr.mem_left, .refl hr.mem_left, hr.trans h₃⟩

variable (S : Single V X τ φ J ξ)

include S

theorem chain_missed (hT : IsChain V θ T)
    (hP : ∀ K ∈ T, S.poset.P ∈ K) (hL : ∀ K ∈ T, S.poset.le ∈ K)
    (hp : p ∈ S.poset.P) (hpT : ∀ K ∈ T, p ∈ K) :
    missed V X (masters S.poset.P S.poset.le T) p ∈ J := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing T p with
  | ind ρ ih =>
  subst hρ
  by_contra hn
  obtain ⟨W, hW, hc⟩ := S.ideal.exists_compl S.fams
    (S.missed_family hp (masters_mem S.poset hT.mem)) hn
  have hU := sUnion_mem hT.mem
  have hA := inter_mem S.ideal.mem hU
  have hJ := S.ideal.sUnion S.fams hA (isCountableIn_of_subset hA hU
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (union_countable hT)) fun _ h ↦ (ZFSet.mem_inter.mp h).1
  obtain ⟨y, hy, hy'⟩ := S.ideal.exists_avoid (S.ideal.union S.fams hW hJ)
  have havoid (K) (hK : K ∈ T) : Avoids V X τ J K y :=
    ⟨hy, fun O hO hOK ⟨b, hb, h⟩ ↦ hy' ⟨b, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr
      ⟨O, ZFSet.mem_inter.mpr ⟨hO, ZFSet.mem_sUnion.mpr ⟨K, hK, hOK⟩⟩, hb⟩)), h⟩⟩
  obtain ⟨b, hb, hi⟩ := (hc y hy).resolve_right fun ⟨b, hb, hi⟩ ↦
    hy' ⟨b, ZFSet.mem_union.mpr (.inl hb), hi⟩
  obtain ⟨hb, hbad⟩ := ZFSet.mem_sep.mp hb
  by_cases hne : ∃ K, K ∈ T
  swap
  · exact hbad ⟨p, ZFSet.mem_sep.mpr ⟨hp, fun K hK ↦ (hne ⟨K, hK⟩).elim⟩,
      (S.le_iff.mp (.refl hp)).2.2, fun _ _ _ _ _ _ _ h h' ↦ (h' h).elim⟩
  obtain ⟨t, htT, ht⟩ := S.fams.exists_pick hy S.mem
  obtain ⟨m, hm, hr⟩ := S.refines htT hb ((S.boxes_iff ht).mp hi)
  suffices ∃ q ∈ masters S.poset.P S.poset.le T, S.poset.Le q p ∧ Within V ξ (row t m) p q by
    obtain ⟨q, hq, hqp, hw⟩ := this
    refine hbad ⟨q, hq, (S.le_iff.mp hqp).2.2, fun η hη A hA hAb s hs h₁ h₂ ↦ ?_⟩
    obtain rfl := S.eq hη
    exact hr s (near_row_iff.mp (hw s hs h₁ h₂)) A hA hAb
  refine S.join_masters hT hne hL havoid ht htT ?_ hp hpT hm
  intro K hK r hr hrK i hi
  let U := ZFSet.sep (fun L ↦ r ∈ L) (T ∩ K)
  have hm {L} : L ∈ U ↔ (L ∈ T ∧ L ∈ K) ∧ r ∈ L := by
    rw [ZFSet.mem_sep, ZFSet.mem_inter]
  have hM := hT.model K hK
  have hu : U ∈ K := hM.sep (hT.coherent K hK) (PureDelta0.mem 1 0) [r]
    (by simpa using hrK) fun _ _ ↦ Iff.rfl
  have hu' : IsChain V θ U := (hT.below hK).containing (trans S.poset.P_mem hr)
  have hj := ih _ (lt_of_le_of_lt (ZFSet.rank_mono fun _ h ↦ (hm.mp h).1.2)
    (ZFSet.rank_lt_of_mem hK)) hu' (fun L h ↦ hP L (hm.mp h).1.1)
    (fun L h ↦ hL L (hm.mp h).1.1) hr (fun _ h ↦ (hm.mp h).2) rfl
  obtain ⟨s, hs, hsK, hsr, hw⟩ := S.enter_row hM (hL K hK) hr hrK
    (masters_model S.poset hM (hP K hK) (hL K hK) hu) ZFSet.sep_subset hj (havoid K hK) ht htT hi
  exact ⟨s, hsK, hsr, hw, fun L hL hLK hrL ↦
    (ZFSet.mem_sep.mp hs).2 L (hm.mpr ⟨⟨hL, hLK⟩, hrL⟩)⟩

/-- **Total masters for a chain of countable models.** -/
theorem chain_master (hT : IsChain V θ T)
    (hP : ∀ K ∈ T, S.poset.P ∈ K) (hL : ∀ K ∈ T, S.poset.le ∈ K)
    (hp : p ∈ S.poset.P) (hpT : ∀ K ∈ T, p ∈ K) :
    ∃ q, S.poset.Le q p ∧ ∀ K ∈ T, Total S.poset.P S.poset.le K q := by
  obtain ⟨y, -, hy⟩ := S.ideal.exists_avoid (S.chain_missed hT hP hL hp hpT)
  have hb : ∅ ∈ bxs V X := (mem_bxs S.fams.index_mem).mpr ⟨ZFSet.empty_subset _,
    Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  by_contra hn
  refine hy ⟨∅, ZFSet.mem_sep.mpr ⟨hb, ?_⟩, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  rintro ⟨q, hq, hqp, -⟩
  obtain ⟨h, hg⟩ := ZFSet.mem_sep.mp hq
  exact hn ⟨q, S.le_iff.mpr ⟨h, hp, hqp⟩, hg⟩

end TopologyByExample.Forcing.PointProduct.Single
