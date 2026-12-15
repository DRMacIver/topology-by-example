/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerPlateauModel
import TopologyByExample.Forcing.Examples.BucketDGCH
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Bounding power sets after adding subsets of ℵ₁

Over GCH let κ be regular and greater than ℵ₁. The forcing Add(ω₁, κ)
has size at most κ and satisfies the ℵ₂ chain condition. Its nonempty
antichains can be enumerated by ℵ₁-sequences. For each ordinal α below
κ there are at most κ ground-model α-sequences of antichains, bounding
the number of subsets of α in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Two sets injecting into the same infinite cardinal have product of size
at most that cardinal, with all witnesses internal to the model. -/
theorem hasInjectionIn_prod_of_bounds {κ A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hA : A ∈ M) (hB : B ∈ M)
    (ha : HasInjectionIn M A κ) (hb : HasInjectionIn M B κ) :
    HasInjectionIn M (ZFSet.prod A B) κ :=
  hasInjectionIn_trans (TransitiveModel.prod_mem hA hB) (TransitiveModel.prod_mem hκM hκM) hκM
    (hasInjectionIn_prod_map hA hB hκM hκM ha hb) (hasInjectionIn_card_prod_self hκM hκ hωκ)

/-- The graph of a condition of Add(ω₁, κ) is countable. Under GCH this
bounds the number of conditions by κ when κ is regular uncountable. -/
theorem hasInjectionIn_addOmega1Poset_of_gch_regular (hGCH : GCHIn M) {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hReg : IsRegularCardinalIn M κ) (hωκ : ZFSet.omega ∈ κ)
    (h₁κ : aleph1In M ⊆ κ) :
    HasInjectionIn M (addOmega1Poset M κ hκM).P κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h₂W : zfNat.{u} 2 ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
  have hWκ : ZFSet.omega ⊆ κ := hReg.1.1.isTransitive _ hωκ
  have hD := TransitiveModel.prod_mem hκM h1
  have hA := TransitiveModel.prod_mem hD h2
  have hDκ := hasInjectionIn_prod_of_bounds hκM hReg.1 hWκ hκM h1 (hasInjectionIn_refl hκM)
    (hasInjectionIn_of_subset h1 h₁κ)
  have hAκ := hasInjectionIn_prod_of_bounds hκM hReg.1 hWκ hD h2 hDκ
    (hasInjectionIn_of_subset h2 fun _ h ↦ hWκ (h₂W h))
  have hP := (addOmega1Poset M κ hκM).P_mem
  refine hasInjectionIn_trans hP (cntSubsetsIn_mem hA) hκM
    (hasInjectionIn_of_subset hP fun p hp ↦ ?_)
    (hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH hκM hReg hωκ hA hAκ)
  obtain ⟨hpM, hsub, _, hdom⟩ := (mem_addOmega1Poset_P hκM).mp hp
  refine (mem_cntSubsetsIn hA).mpr ⟨hpM, hsub,
    isCountableIn_of_subset hpM (TransitiveModel.prod_mem (dom_mem hpM) h2) ?_
      (isCountableIn_prod (dom_mem hpM) h2 hdom (hasInjectionIn_of_subset h2 h₂W))⟩
  intro z hz
  obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hy⟩

private theorem definable2_imageSet : Definable2 M (fun f S => S = ran f) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ran (ρ 0)) ∧ (∀ z ∈ ran (ρ 0), z ∈ ρ 1)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))
  refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ => ?_
  exact ⟨fun ⟨h, h'⟩ => ZFSet.ext fun z => ⟨h z, h' z⟩,
    fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩

/-- Under GCH an ℵ₂-cc poset of size at most a regular cardinal κ greater
than ℵ₁ has at most κ antichains. -/
theorem hasInjectionIn_antichains_of_aleph2CC (hGCH : GCHIn M) {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hReg : IsRegularCardinalIn M κ) (hωκ : ZFSet.omega ∈ κ)
    (h₁κ : aleph1In M ∈ κ) (P : ForcingPoset M) (hcc : HasAleph2CC M P)
    (hP : HasInjectionIn M P.P κ) : HasInjectionIn M (antichainsIn M P) κ := by
  have hWκ : ZFSet.omega ⊆ κ := hReg.1.1.isTransitive _ hωκ
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hF := TransitiveModel.funsIn_mem h1 P.P_mem
  have hFκ := hasInjectionIn_funsIn_of_gch_regular hGCH hκM hReg hωκ h₁κ P.P_mem hP
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_imageSet
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M (aleph1In M) P.P) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx =>
      (ZFSet.mem_singleton.mp hx) ▸ hWκ ZFSet.omega_zero
  have hSub : antichainsIn M P ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn P).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hfM, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn hAM h1 ha (hcc A hAM hAnti)
    have hr : ran f = A := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, hp⟩ := mem_ran.mp hz
        exact (ZFSet.pair_mem_prod.mp (hf.1 hp)).2
      · intro hz
        obtain ⟨x, _, hp⟩ := hs z hz
        exact mem_ran.mpr ⟨x, hp⟩
    have hfF : f ∈ TransitiveModel.funsIn M (aleph1In M) P.P := by
      refine (TransitiveModel.mem_funsIn h1 P.P_mem).mpr ⟨hfM, fun z hz => ?_, hf.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hAnti.1 hy⟩
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hfF]
    exact pair_apply_mem hFn (by rw [hDom]; exact hfF)
  exact hasInjectionIn_trans (antichainsIn_mem P) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (antichainsIn_mem P) hSub)
    (hasInjectionIn_union_of_card hκM hReg.1 hWκ hSing (ran_mem hRM) hSingκ hRκ)

/-- After adding κ subsets of ℵ₁, every smaller ground ordinal has at most
κ subsets in the extension. -/
theorem addOmega1Poset_powerset_bound (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hReg : IsRegularCardinalIn M.carrier κ)
    (hωκ : ZFSet.omega ∈ κ) (h₁κ : aleph1In M.carrier ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G)
    {α : ZFSet.{u}} (hα : α ∈ κ) :
    let N := (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N α) κ := by
  let P := addOmega1Poset M.carrier κ hκM
  have hcc : HasAleph2CC M.carrier P :=
    addOmega1Poset_aleph2_cc_of_ch (gchIn_implies_chIn hGCH) hκM
  have hP := hasInjectionIn_addOmega1Poset_of_gch_regular hGCH hκM hReg hωκ
    (hReg.1.1.isTransitive _ h₁κ)
  have hAnti := hasInjectionIn_antichains_of_aleph2CC hGCH hκM hReg hωκ h₁κ P hcc hP
  have hαM := TransitiveModel.trans hκM hα
  have hNames := TransitiveModel.funsIn_mem hαM (antichainsIn_mem P)
  have hBound := hasInjectionIn_funsIn_of_gch_regular hGCH hκM hReg hωκ hα
    (antichainsIn_mem P) hAnti
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hαM)) (hMN hNames) (hMN hκM)
    (ccc_powersetIn_injects_funsIn_antichains M P hG hαM) (hBound.in_larger_model hMN)

assert_standard_axioms addOmega1Poset_powerset_bound

end TopologyByExample.Forcing
