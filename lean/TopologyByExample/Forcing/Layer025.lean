/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.BucketDGCH
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
public import TopologyByExample.Forcing.Layer024

/-!
# `TopologyByExample.Forcing.Layer025`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.JointDecision
section _Consolidated_001

/-!
# Approximating an ω₂-sequence along the higher Souslin forcing

For a name for a function on ω₂, a ground-model function can agree with
the name on every bounded prefix, allowing a different generic filter
for each prefix. We do not require a bound for the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A name forced to be a function on ω₂ has a ground-model approximation
on each bounded prefix, with the generic filter allowed to vary. -/
theorem exists_ground_func_approx (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) {A τ p₀ : ZFSet.{u}}
    (hAM : A ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P τ)
    (hp₀P : p₀ ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hf : ∀ {G : Set ZFSet.{u}}, IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) G → p₀ ∈ G →
      ZFSet.IsFunc (aleph2In M.carrier) A (val G τ)) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) A g ∧
      ∀ δ ∈ aleph2In M.carrier, ∃ G : Set ZFSet.{u},
        IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
          (hκReg.1.1.isTransitive _ hWκLt)) G ∧ p₀ ∈ G ∧
          ∀ ξ ∈ δ, apply (val G τ) ξ = apply g ξ := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let Ω := aleph2In M.carrier
  have hΩ : Ω ∈ M.carrier := aleph2In_mem
  let Decides (q ξ y : ZFSet.{u}) := ForcesMem P q (check P.one (ZFSet.pair ξ y)) τ
  have hDec : Definable3 M.carrier Decides := definable3_forcesCheckPairMem P hτM
  let Good (ξ q : ZFSet.{u}) := ∃ y ∈ A, Decides q ξ y
  have hGood : Definable2 M.carrier Good :=
    (DefinablePred.bex_const hT hAM
      (hDec.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
  have hdense : ∀ ξ ∈ Ω, ∀ p ∈ P.P, P.Le p p₀ → ∃ q ∈ P.P, P.Le q p ∧ Good ξ q := by
    intro ξ hξ p hp hle
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    have hval := hf hG (hG.upward hpG hp₀P hle)
    obtain ⟨y, hξy, _⟩ := hval.2 ξ hξ
    have hy := (ZFSet.pair_mem_prod.mp (hval.1 hξy)).2
    have hpair := TransitiveModel.pair_mem (hT hΩ hξ) (hT hAM hy)
    have hev : val G (check P.one (ZFSet.pair ξ y)) ∈ val G τ := by
      rw [val_check hG.one_mem]
      exact hξy
    obtain ⟨r, hrG, hr⟩ := (truth_mem hG (check_mem P.one_mem hpair) hτM
      (isName_check P.one_mem_P _) hτName).mp hev
    obtain ⟨q, hq, hqr, hqp⟩ := hG.compat hrG hpG
    exact ⟨q, hq, hqp, y, hy, hr.mono hqr⟩
  obtain ⟨c, hc, hcGood⟩ := exists_aleph2_chain hGCH hκM hκReg hWκLt hp₀P hGood hdense
  -- Read the values decided along the chain as a graph in the ground model.
  let g := ZFSet.sep (fun z =>
    ∃ ξ ∈ Ω, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
      ∃ q ∈ P.P, ZFSet.pair ξ q ∈ c ∧ Decides q ξ y) (ZFSet.prod Ω A)
  have hgM : g ∈ M.carrier := by
    have hD : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ Ω, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ∃ q ∈ P.P, ZFSet.pair ξ q ∈ c ∧ Decides q ξ y) :=
      (DefinablePred.bex_const hT hΩ (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hT P.P_mem
            ((Delta0Pred.pair_mem_const hT hNe hc.1 2 0).toDefinable.and
              (hDec.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hΩ hAM)
  have hmem {ξ y} (h : ZFSet.pair ξ y ∈ g) {G : Set ZFSet.{u}}
      (hG : IsGeneric P G) (hξG : apply c ξ ∈ G) : ZFSet.pair ξ y ∈ val G τ := by
    obtain ⟨_, x, hx, z, hz, he, q, _, hxq, hdec⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hqG := apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hxq ▸ hξG
    have hpair := TransitiveModel.pair_mem (hT hΩ hx) (hT hAM hz)
    rw [← val_check hG.one_mem (x := ZFSet.pair ξ y)]
    exact (truth_mem hG (check_mem P.one_mem hpair) hτM
      (isName_check P.one_mem_P _) hτName).mpr ⟨q, hqG, hdec⟩
  have hg : ZFSet.IsFunc Ω A g := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨hle, y, hy, hdec⟩ := hcGood ξ hξ
    have hq := apply_mem_codomain hc.2.1 hξ
    have hξy : ZFSet.pair ξ y ∈ g := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩,
      ξ, hξ, y, hy, rfl, _, hq, pair_apply_mem (isFunction_of_isFunc hc.2.1)
        ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ), hdec⟩
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
    have hfun := isFunction_of_isFunc (hf hG (hG.upward hqG hp₀P hle))
    exact ⟨y, hξy, fun y' hy' => hfun.2 ξ y' y (hmem hy' hG hqG) (hmem hξy hG hqG)⟩
  refine ⟨g, hgM, hg, fun δ hδ => ?_⟩
  obtain ⟨G, hG, hδG⟩ := exists_generic M P (apply_mem_codomain hc.2.1 hδ)
  have hp₀G := hG.upward hδG hp₀P (hcGood δ hδ).1
  refine ⟨G, hG, hp₀G, fun ξ hξ => ?_⟩
  have hξΩ := isOrdinal_aleph2In.isTransitive.mem_trans hξ hδ
  have hξG := hG.upward hδG (apply_mem_codomain hc.2.1 hξΩ) (hc.2.2 _ hξΩ _ hδ hξ)
  exact apply_eq_of_mem (isFunction_of_isFunc (hf hG hp₀G))
    (hmem (pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hξΩ)) hG hξG)

assert_standard_axioms exists_ground_func_approx

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerPlateauBounds
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBound
section _Consolidated_003

/-!
# Preservation of the countable power bound under countably closed forcing

In the ground and intermediate models we bound the countable power of
every uncountable cardinal by its successor. The bound survives countably
closed forcing since it adds no countable sequences of old elements.
The argument also applies when the extension collapses some cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

/-- In the intermediate models the power bound holds at every uncountable cardinal. -/
def OldBound (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) (cardSuccIn M κ)

/-- In the final model restrict the bound to cardinals above the continuum. -/
def Bound (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ¬ HasInjectionIn M κ (TransitiveModel.powersetIn M ZFSet.omega) →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) (cardSuccIn M κ)

theorem oldBound_of_gch (h : GCHIn M) : OldBound M := by
  intro κ hκ hc hω
  obtain ⟨hr, hs⟩ := isRegularCardinalIn_cardSuccIn hκ hc (hc.1.isTransitive _ hω)
  exact hasInjectionIn_funsIn_of_gch_regular h (cardSuccIn_mem hκ) hr hs hs hκ
    (hasInjectionIn_of_subset hκ
      (hr.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hc.1)))

theorem old_successor_subset (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    cardSuccIn M κ ⊆ cardSuccIn N κ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hκ)
      (isOrdinal_cardSuccIn (hMN hκ)) with h | he | h
  · exact (isOrdinal_cardSuccIn (hMN hκ)).isTransitive _ h
  · exact fun _ hx ↦ he ▸ hx
  exact (not_hasInjectionIn_cardSuccIn (hMN hκ)
    ((hasInjectionIn_of_mem_cardSuccIn hκ h).in_larger_model hMN)).elim

/-- An old bound still counts the old sequences in the extension. -/
theorem oldBound_extension (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (ho : OldBound M.carrier)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hc : IsCardinalIn (M.extend P hG).carrier κ)
    (hω : ZFSet.omega ∈ κ) :
    HasInjectionIn (M.extend P hG).carrier (TransitiveModel.funsIn M.carrier ZFSet.omega κ)
      (cardSuccIn (M.extend P hG).carrier κ) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hc' : IsCardinalIn M.carrier κ :=
    ⟨hc.1, fun α ha hi ↦ hc.2 α ha (hi.in_larger_model hMN)⟩
  exact hasInjectionIn_trans (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ))
    (hMN (cardSuccIn_mem hκ)) (cardSuccIn_mem (hMN hκ))
    ((ho κ hκ hc' hω).in_larger_model hMN)
    (hasInjectionIn_of_subset (hMN (cardSuccIn_mem hκ)) (old_successor_subset hMN hκ))

theorem oldBound_closed (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (ho : OldBound M.carrier) : OldBound (M.extend P hG).carrier := by
  intro κ hκ hcard hω
  have hκM := (isOrdinal_mem_genericExtension_iff hG hcard.1).mp hκ
  have hF := TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  refine hasInjectionIn_trans hF
    (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκM)) (cardSuccIn_mem hκ)
    (hasInjectionIn_of_subset hF ?_) (oldBound_extension M P hG ho hκM hcard hω)
  intro f hf
  exact (TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκM).mpr
    ⟨countablyClosed_no_new_funs_omega M P hc hG hκM _ hf,
      ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκ).mp hf).2⟩

assert_standard_axioms oldBound_of_gch
assert_standard_axioms oldBound_closed

end TopologyByExample.Forcing.Singular

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularPredicate
section _Consolidated_004

/-!
# Internal high-splitting families on ω₁

Index the branches by the first singular cardinal. Bits are coded by
membership in a binary relation. A second relation lists the thresholds
admitted at each level, bounded by a finite number depending on the level.
The two requirements on families are small prefix sets and simultaneous
high splits on finite tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- At each level the admitted thresholds are bounded. -/
def BoundedColors (H C : ZFSet.{u}) : Prop :=
  ∀ i ∈ H, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ C → n ∈ m

/-- The branches coded by distinct indices differ at some coordinate. -/
def Separated (A H R : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, ∀ b ∈ A, (∀ i ∈ H, ZFSet.pair a i ∈ R ↔ ZFSet.pair b i ∈ R) → a = b

/-- A small family lists all initial segments below each level. -/
def SmallLevels (M : Set ZFSet.{u}) (A H R : ZFSet.{u}) : Prop :=
  ∀ β ∈ H, ∃ P ∈ M, HasInjectionIn M P H ∧
    ∀ a ∈ A, ∃ s ∈ P, ∀ i ∈ β, i ∈ s ↔ ZFSet.pair a i ∈ R

/-- If there is a first split, it occurs at a level supporting the threshold N. -/
def High (H R C N a b : ZFSet.{u}) : Prop :=
  ∀ i ∈ H, (∀ j ∈ i, ZFSet.pair a j ∈ R ↔ ZFSet.pair b j ∈ R) →
    ¬ (ZFSet.pair a i ∈ R ↔ ZFSet.pair b i ∈ R) → ZFSet.pair i N ∈ C

/-- A high split in every differing position. -/
def Match (H R C N n x y : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, High H R C N (apply x i) (apply y i)

/-- Families of tuples without simultaneous high splits have size at most ℵ₁. -/
def Rich (M : Set ZFSet.{u}) (A H R C : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ N ∈ ZFSet.omega, ∀ S ∈ M,
    (∀ x ∈ S, ZFSet.IsFunc n A x) →
    (∀ x ∈ S, ∀ y ∈ S, Match H R C N n x y → x = y) →
    HasInjectionIn M S H

/-- A family of ℵ_ω branches with the required properties. -/
def ExistsFamilyIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  let A := alephOmegaIn M
  let H := aleph1In M
  ∃ R ∈ M, ∃ C ∈ M, BoundedColors H C ∧ Separated A H R ∧
    SmallLevels M A H R ∧ Rich M A H R C

end TopologyByExample.Forcing.Singular

end
end _Consolidated_004

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Closure
section _Consolidated_005

/-!
# Basic lemmas on the conditions, and the canonical bound of a descending chain

For the poset `sqPoset M` of initial segments of a closure-free square sequence on `ω₂^M`, this
file proves the basic lemmas about conditions (agreement of extensions, comparability, the
one-point extension) and the *canonical bound* lemma: a descending sequence of conditions indexed
by a nonzero limit ordinal `ζ ∈ ω₂^M` has a lower bound, provided that the tops have no largest
element, that at every nonzero limit `η ∈ ζ` the condition at `η` records the set of earlier tops
as its value at their supremum, and that the sets of earlier tops are countable in `M`. The bound
puts the set of all tops as the value at the supremum of the tops.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Basic

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem ord_subset_or_subset {a b : ZFSet.{u}} (ha : ZFSet.IsOrdinal a) (hb : ZFSet.IsOrdinal b) :
    a ⊆ b ∨ b ⊆ a := by
  rcases ZFSet.IsOrdinal.mem_trichotomous ha hb with h | rfl | h
  · exact Or.inl (hb.subset_of_mem h)
  · exact Or.inl fun _ h => h
  · exact Or.inr (ha.subset_of_mem h)

theorem IsSqCond.exists_top {p : ZFSet.{u}} (h : IsSqCond M p) :
    ∃ δ ∈ aleph2In M, ZFSet.IsOrdinal δ ∧ dom p = zfSucc δ ∧ sqTop p = δ := by
  obtain ⟨_, ⟨δ, hδ, hd⟩, _⟩ := h
  have ho : ZFSet.IsOrdinal δ := (isOrdinal_aleph2In (M := M)).mem hδ
  exact ⟨δ, hδ, ho, hd, sqTop_eq ho hd⟩

theorem IsSqCond.isOrdinal_top {p : ZFSet.{u}} (h : IsSqCond M p) : ZFSet.IsOrdinal (sqTop p) := by
  obtain ⟨δ, _, ho, _, he⟩ := h.exists_top
  rw [he]; exact ho

theorem IsSqCond.top_mem {p : ZFSet.{u}} (h : IsSqCond M p) : sqTop p ∈ aleph2In M := by
  obtain ⟨δ, hδ, _, _, he⟩ := h.exists_top
  rw [he]; exact hδ

theorem IsSqCond.dom_eq {p : ZFSet.{u}} (h : IsSqCond M p) : dom p = zfSucc (sqTop p) := by
  obtain ⟨δ, _, _, hd, he⟩ := h.exists_top
  rw [he]; exact hd

theorem IsSqCond.mem_dom_iff {p a : ZFSet.{u}} (h : IsSqCond M p) :
    a ∈ dom p ↔ a = sqTop p ∨ a ∈ sqTop p := by
  rw [h.dom_eq, mem_zfSucc]

theorem IsSqCond.zfSucc_subset_dom {p β : ZFSet.{u}} (h : IsSqCond M p) (hβ : β ∈ dom p) :
    zfSucc β ⊆ dom p := by
  intro z hz
  rw [h.dom_eq] at hβ ⊢
  rw [mem_zfSucc] at hz hβ ⊢
  have ho := (isOrdinal_zfSucc h.isOrdinal_top)
  rcases hz with rfl | hz
  · exact hβ
  · rcases hβ with rfl | hβ
    · exact Or.inr hz
    · exact Or.inr (h.isOrdinal_top.isTransitive _ hβ hz)

theorem IsSqCond.ordinal_of_mem_dom {p β : ZFSet.{u}} (h : IsSqCond M p) (hβ : β ∈ dom p) :
    ZFSet.IsOrdinal β := by
  have ho := isOrdinal_zfSucc h.isOrdinal_top
  rw [h.dom_eq] at hβ
  exact ho.mem hβ

/-- Values of an extension agree on the domain of the smaller function. -/
theorem apply_eq_of_subset {p q a : ZFSet.{u}} (hp : IsFunction p) (hq : IsFunction q)
    (hpq : p ⊆ q) (ha : a ∈ dom p) : apply q a = apply p a :=
  apply_eq_of_mem hq (hpq (pair_apply_mem hp ha))

theorem dom_subset_of_subset {p q : ZFSet.{u}} (hpq : p ⊆ q) : dom p ⊆ dom q := fun a ha => by
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  exact mem_dom.mpr ⟨b, hpq hb⟩

theorem IsSqCond.top_subset_of_subset {p q : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpq : p ⊆ q) : sqTop p ⊆ sqTop q := by
  have h1 : sqTop p ∈ dom q := dom_subset_of_subset hpq (hp.mem_dom_iff.mpr (Or.inl rfl))
  rcases hq.mem_dom_iff.mp h1 with h | h
  · rw [h]
  · exact hq.isOrdinal_top.subset_of_mem h

/-- The clause at `β` only depends on the values on `zfSucc β`. -/
theorem IsSqCond.sqClause_of_subset {p q β : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsFunction q)
    (hpq : p ⊆ q) (hβ : β ∈ dom p) : SqClause M q β := by
  refine (sqClause_congr (fun μ hμ => ?_)).mpr (hp.2.2 β hβ)
  exact apply_eq_of_subset hp.1 hq hpq (hp.zfSucc_subset_dom hβ hμ)

/-- Two conditions with a common extension are comparable. -/
theorem IsSqCond.subset_or_subset {p q r : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpr : p ⊆ r) (hqr : q ⊆ r) (hr : IsFunction r) : p ⊆ q ∨ q ⊆ p := by
  have hsub : ∀ {p q : ZFSet.{u}}, IsSqCond M p → IsSqCond M q → p ⊆ r → q ⊆ r →
      dom p ⊆ dom q → p ⊆ q := by
    intro p q hp hq hpr hqr hd z hz
    obtain ⟨a, b, rfl⟩ := hp.1.1 z hz
    have ha : a ∈ dom p := mem_dom.mpr ⟨b, hz⟩
    have h1 : apply r a = b := apply_eq_of_mem hr (hpr hz)
    have h3 := pair_apply_mem hq.1 (hd ha)
    have : apply q a = b := by
      have := apply_eq_of_subset hq.1 hr hqr (hd ha)
      rw [← this, h1]
    rwa [this] at h3
  rcases ord_subset_or_subset (isOrdinal_zfSucc hp.isOrdinal_top)
    (isOrdinal_zfSucc hq.isOrdinal_top) with h | h
  · exact Or.inl (hsub hp hq hpr hqr (by rw [hp.dom_eq, hq.dom_eq]; exact h))
  · exact Or.inr (hsub hq hp hqr hpr (by rw [hp.dom_eq, hq.dom_eq]; exact h))

theorem zfSucc_notMem_self (x : ZFSet.{u}) : zfSucc x ∉ x := fun h =>
  ZFSet.mem_asymm (mem_zfSucc_self x) h

theorem zfSucc_ne_self (x : ZFSet.{u}) : zfSucc x ≠ x := fun h =>
  ZFSet.mem_irrefl x (by have := mem_zfSucc_self x; rwa [h] at this)

/-- Adding one point `(a, b)` with a new key to a function. -/
theorem isFunction_insert_pair {p a b : ZFSet.{u}} (hp : IsFunction p) (ha : a ∉ dom p) :
    IsFunction (insert (ZFSet.pair a b) p) := by
  refine ⟨fun z hz => ?_, fun x b₁ b₂ h₁ h₂ => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ⟨a, b, rfl⟩
    · exact hp.1 z hz
  · rcases ZFSet.mem_insert_iff.mp h₁ with e1 | h₁ <;>
      rcases ZFSet.mem_insert_iff.mp h₂ with e2 | h₂
    · rw [(ZFSet.pair_inj.mp e1).2, (ZFSet.pair_inj.mp e2).2]
    · exact (ha ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨b₂, h₂⟩)).elim
    · exact (ha ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨b₁, h₁⟩)).elim
    · exact hp.2 x b₁ b₂ h₁ h₂

theorem dom_insert_pair {p a b : ZFSet.{u}} :
    dom (insert (ZFSet.pair a b) p) = insert a (dom p) := by
  ext x
  rw [mem_dom, ZFSet.mem_insert_iff, mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    rcases ZFSet.mem_insert_iff.mp hy with e | h
    · exact Or.inl (ZFSet.pair_inj.mp e).1
    · exact Or.inr ⟨y, h⟩
  · rintro (rfl | ⟨y, hy⟩)
    · exact ⟨b, ZFSet.mem_insert _ _⟩
    · exact ⟨y, ZFSet.mem_insert_of_mem _ hy⟩

theorem apply_insert_pair_self {p a b : ZFSet.{u}} (hp : IsFunction p) (ha : a ∉ dom p) :
    apply (insert (ZFSet.pair a b) p) a = b :=
  apply_eq_of_mem (isFunction_insert_pair hp ha) (ZFSet.mem_insert _ _)

/-- The one-point extension of a condition: the new value at `top p + 1` is `{top p}`. -/
def sqExt (p : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfSucc (sqTop p)) {sqTop p}) p

theorem isSqCond_sqExt {p : ZFSet.{u}} (h : IsSqCond M p) (hpM : p ∈ M) :
    IsSqCond M (sqExt p) ∧ sqExt p ∈ M ∧ p ⊆ sqExt p ∧ sqTop (sqExt p) = zfSucc (sqTop p) := by
  obtain ⟨δ, hδ, hδo, hd, hδe⟩ := h.exists_top
  have hnot : zfSucc δ ∉ dom p := by
    rw [hd, mem_zfSucc]
    rintro (e | e)
    · exact zfSucc_ne_self δ e
    · exact zfSucc_notMem_self δ e
  have hδM : δ ∈ M := TransitiveModel.trans aleph2In_mem hδ
  have hsM : zfSucc δ ∈ M := TransitiveModel.insert_mem hδM hδM
  have hsδ : zfSucc δ ∈ aleph2In M := zfSucc_mem_aleph2In hδ
  have hM : sqExt p ∈ M := by
    unfold sqExt
    rw [hδe]
    exact TransitiveModel.insert_mem
      (TransitiveModel.pair_mem hsM (TransitiveModel.singleton_mem hδM)) hpM
  have hF : IsFunction (sqExt p) := by
    unfold sqExt; rw [hδe]; exact isFunction_insert_pair h.1 hnot
  have hdom : dom (sqExt p) = zfSucc (zfSucc δ) := by
    unfold sqExt; rw [hδe, dom_insert_pair, hd]; rfl
  have hsub : p ⊆ sqExt p := by
    intro z hz; unfold sqExt; exact ZFSet.mem_insert_of_mem _ hz
  have hap : apply (sqExt p) (zfSucc δ) = {δ} := by
    unfold sqExt; rw [hδe]; exact apply_insert_pair_self h.1 hnot
  have hcond : IsSqCond M (sqExt p) := by
    refine ⟨hF, ⟨zfSucc δ, hsδ, hdom⟩, fun β hβ => ?_⟩
    rw [hdom, mem_zfSucc] at hβ
    rcases hβ with rfl | hβ
    · rw [SqClause, hap]
      refine ⟨fun x hx => ?_, fun ξ hξ => ⟨δ, ZFSet.mem_singleton.mpr rfl, ?_⟩, fun c hc => ?_,
        fun μ hμ hacc => ?_⟩
      · rw [ZFSet.mem_singleton.mp hx]; exact mem_zfSucc_self δ
      · rcases mem_zfSucc.mp hξ with rfl | hξ
        · exact fun _ h => h
        · exact hδo.subset_of_mem hξ
      · rw [ZFSet.mem_singleton.mp hc]
        have : ({δ} : ZFSet.{u}) ∩ δ = ∅ := by
          ext z
          simp only [ZFSet.mem_inter, ZFSet.mem_singleton, ZFSet.notMem_empty, iff_false,
            not_and]
          rintro rfl
          exact ZFSet.mem_irrefl _
        rw [this]; exact isCountableIn_empty
      · have hμ0 : μ = ∅ := by
          rw [ZFSet.eq_empty]
          intro ν hν
          obtain ⟨c, hc, hνc, hcμ⟩ := hacc ν hν
          rw [ZFSet.mem_singleton.mp hc] at hcμ
          rcases mem_zfSucc.mp hμ with e | hμδ
          · rw [e] at hcμ; exact (ZFSet.mem_irrefl _ hcμ).elim
          · exact (ZFSet.mem_asymm hμδ hcμ).elim
        have h0 := apply_eq_of_subset h.1 hF hsub h.empty_mem_dom
        rw [hμ0, h0, h.apply_empty]
        ext z
        simp
    · exact h.sqClause_of_subset hF hsub (by rw [hd]; exact hβ)
  exact ⟨hcond, hM, hsub, by rw [hδe]; exact sqTop_eq (isOrdinal_zfSucc hδo) hdom⟩

end Basic

end TopologyByExample.Forcing

end
end _Consolidated_005
