/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Free
public import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.VariableLadders.Stationary

/-!
# Catching every predictor test in the iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals ProperIteration CoherentNormality CSIter

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {E Q o : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

/-- Only tests with all four entries below the first uncountable ordinal matter. -/
private theorem of_trim {V : Set ZFSet.{u}}
    (h : HasUnpredictableSet V W ZFSet.omega E
      (Q ∩ ZFSet.prod (ZFSet.prod W W) (ZFSet.prod W W))) :
    HasUnpredictableSet V W ZFSet.omega E Q := by
  obtain ⟨A, ha, has, hf⟩ := h
  refine ⟨A, ha, has, fun r hr hrf f hf' hff ↦ ?_⟩
  obtain ⟨e, he, heE, hc, hmis⟩ := hf r hr hrf f hf' hff
  refine ⟨e, he, heE, hc, ?_⟩
  have answers (m) (hm : m ∈ ZFSet.omega) :
      Answers W (Q ∩ ZFSet.prod (ZFSet.prod W W) (ZFSet.prod W W)) r e m ↔
        Answers W Q r e m := by
    constructor
    · rintro ⟨a, ha, i, hi, har, hq⟩
      exact ⟨a, ha, i, hi, har, (ZFSet.mem_inter.mp hq).1⟩
    · rintro ⟨a, ha, i, hi, har, hq⟩
      exact ⟨a, ha, i, hi, har, ZFSet.mem_inter.mpr ⟨hq, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨he, omega_subset_alephNatIn 1 hm⟩,
          ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ he ha, hi⟩⟩⟩⟩
  rcases hmis with ⟨ha, hm⟩ | ⟨ha, hm⟩
  · left
    refine ⟨ha, fun n hn ↦ ?_⟩
    obtain ⟨m, hm, hnm, hna⟩ := hm n hn
    exact ⟨m, hm, hnm, mt (answers m hm).mpr hna⟩
  · right
    refine ⟨ha, fun n hn ↦ ?_⟩
    obtain ⟨m, hm, hnm, hna⟩ := hm n hn
    exact ⟨m, hm, hnm, (answers m hm).mp hna⟩

/-- Every stationary set and test in the last model is handled by a free bit stage. -/
theorem unpredictable_last (hS : CHStages S) (h : ChainIter S o)
    (he : ∀ θ K c (hc : c ∈ κ), ExtendsAt S o θ K hc)
    (ht : Cofinally S (fun _ Q ↦ ∃ R, CoinChains.Bits Q R))
    (hG : IsGeneric (full S) G) : UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  intro E hE hEs hst Q hQ
  rw [iter_aleph1 hS.proper (ZFSet.mem_insert _ _) hG] at hEs hst ⊢
  have hw : W ∈ M.carrier := aleph1In_mem
  have hw₂ := prod_mem hw hw
  have hi := hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In
    (omega_subset_alephNatIn (M := M.carrier) 1)
  have hX := prod_mem hw₂ hw₂
  have hXi := hasInjectionIn_trans hX hw₂ hw (hasInjectionIn_prod_map hw₂ hw₂ hw hw hi hi) hi
  obtain ⟨a, ha, haE⟩ := exists_stage_of_subset hS.aleph2CC hG hw (hasInjectionIn_refl hw) hE hEs
  obtain ⟨b, hb, hbQ⟩ := exists_stage_of_subset hS.aleph2CC hG hX hXi
    (inter_mem hQ (subset_genericExtension _ hG.one_mem hX)) (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2)
  obtain ⟨d, hd, had, hbd⟩ : ∃ d ∈ κ, a ⊆ d ∧ b ⊆ d := by
    have ho := (isLimitOrdinal_aleph2In (M := M.carrier)).1
    rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem ha) (ho.mem hb) with h | rfl | h
    · exact ⟨_, hb, (ho.mem hb).isTransitive _ h, fun _ hx ↦ hx⟩
    · exact ⟨_, hb, fun _ hx ↦ hx, fun _ hx ↦ hx⟩
    · exact ⟨_, ha, fun _ hx ↦ hx, (ho.mem ha).isTransitive _ h⟩
  obtain ⟨c, hc, hdc, ht'⟩ := ht d hd
  have hw' := iter_aleph1 hS.proper (ZFSet.mem_insert_of_mem _ hc) (generic_upTo hG hc)
  apply of_trim
  refine at_stage h he hS.proper hG hc (haE c hc (had.trans hdc)) (hbQ c hc (hbd.trans hdc))
    (VariableLadders.stationary ?_ ?_) (ht' hc _ (generic_upTo hG hc))
  · rwa [hw']
  · rw [hw']
    exact fun x hx ↦ hst x (upTo_subset hG hc hx)

end TopologyByExample.Forcing.FlipPoints
