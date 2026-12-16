/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Layer031

/-!
# `TopologyByExample.Forcing.Layer032`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakSecond
section _Consolidated_001

/-!
# Keeping the power at ℵ₁ below the power at ℵ₂

A poset of size at most κ satisfying the ℵ₂ chain condition has at
most κ antichains when κ^ℵ₁ = κ. Counting names via sequences of
antichains bounds the power of ℵ₁ by κ after forcing. Taking this
poset to be Add(ω₁, κ) produces equality while preserving CH and
the strict lower bound at ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- When κ^ℵ₁ = κ and κ ≥ ℵ₁, the size of Add(ω₁, κ) is at most κ. -/
theorem hasInjectionIn_addOmega1Poset_of_power {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hc : IsCardinalIn M κ) (h₁κ : aleph1In M ⊆ κ)
    (hpow : HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ) :
    HasInjectionIn M (addOmega1Poset M κ hκM).P κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h₂W : zfNat.{u} 2 ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
  have hWκ : ZFSet.omega ⊆ κ := fun _ h => h₁κ (omega_subset_alephNatIn 1 h)
  have hD := TransitiveModel.prod_mem hκM h1
  have hA := TransitiveModel.prod_mem hD h2
  have hDκ := hasInjectionIn_prod_of_bounds hκM hc hWκ hκM h1 (hasInjectionIn_refl hκM)
    (hasInjectionIn_of_subset h1 h₁κ)
  have hAκ := hasInjectionIn_prod_of_bounds hκM hc hWκ hD h2 hDκ
    (hasInjectionIn_of_subset h2 fun _ h ↦ hWκ (h₂W h))
  have hP := (addOmega1Poset M κ hκM).P_mem
  refine hasInjectionIn_trans hP (smallSubsetsIn_mem hA) hκM
    (hasInjectionIn_of_subset hP fun p hp ↦ ?_)
    (hasInjectionIn_smallSubsetsIn hκM hc hWκ hpow hA hAκ)
  obtain ⟨hpM, hsub, _, hdom⟩ := (mem_addOmega1Poset_P hκM).mp hp
  refine (mem_smallSubsetsIn hA).mpr ⟨hpM, hsub,
    hasInjectionIn_trans hpM (TransitiveModel.prod_mem (dom_mem hpM) h2) aleph1In_mem
      (hasInjectionIn_of_subset hpM ?_)
      (hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (dom_mem hpM) h2 (hasInjectionIn_trans (dom_mem hpM) hW aleph1In_mem hdom
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_of_subset h2 (fun _ h => omega_subset_alephNatIn 1 (h₂W h))))⟩
  intro z hz
  obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hy⟩


/-- A bound for the number of subsets of the old ω₁, with no GCH assumption. -/
theorem aleph2CC_powerset_aleph1_bound (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega ⊆ κ) (hP : HasInjectionIn M.carrier P.P κ)
    (hpow : HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N (aleph1In M.carrier)) κ := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hAnti : HasInjectionIn M.carrier (antichainsIn M.carrier P) κ := by
    refine hasInjectionIn_trans (antichainsIn_mem P) (smallSubsetsIn_mem P.P_mem) hκ
      (hasInjectionIn_of_subset (antichainsIn_mem P) ?_)
      (hasInjectionIn_smallSubsetsIn hκ hc hWκ hpow P.P_mem hP)
    intro A hA
    obtain ⟨hAM, hA'⟩ := (mem_antichainsIn P).mp hA
    exact (mem_smallSubsetsIn P.P_mem).mpr ⟨hAM, hA'.1, hcc A hAM hA'⟩
  have hNames := TransitiveModel.funsIn_mem h1 (antichainsIn_mem P)
  have hBound := hasInjectionIn_trans hNames (TransitiveModel.funsIn_mem h1 hκ) hκ
    (hasInjectionIn_funsIn_right h1 (antichainsIn_mem P) hκ hAnti) hpow
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN h1)) (hMN hNames) (hMN hκ)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h1) (hBound.in_larger_model hMN)

/-- A cardinal equinumerous with the power set of ℵ₁ absorbs the ℵ₁ power. -/
theorem hasInjectionIn_power_aleph1_of_equinumerous {κ : ZFSet.{u}}
    (hκ : κ ∈ M) (hL : HasInjectionIn M κ (TransitiveModel.powersetIn M (aleph1In M)))
    (hU : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ :=
  powerSet_absorbs_aleph1 aleph1In_mem isCardinalIn_aleph1In (fun _ h ↦ h) hκ hL hU

/-- Add κ subsets of ω₁. The old power at ℵ₂ stays strictly larger,
and any property W supplied by the generic construction is retained. -/
theorem exists_ctm_peak_second_from (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ Λ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hΛ : Λ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier κ) (hc' : IsCardinalIn M.carrier Λ) (hκΛ : κ ∈ Λ)
    (hΩ : alephOmegaIn M.carrier ⊆ κ)
    (hi : HasInjectionIn M.carrier
      (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier))) κ)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ)
    (hL : HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)))
    (W : CTM.{u} → Prop)
    (hw : ∀ G, ∀ hG : IsGeneric (addOmega1Poset M.carrier κ hκ) G, W (M.extend _ hG)) :
    ∃ M : CTM.{u}, W M ∧ CHIn M.carrier ∧
      PowerAleph1GeAlephOmegaIn M.carrier ∧
      ∃ κ ∈ M.carrier, ∃ Λ ∈ M.carrier,
      IsCardinalIn M.carrier κ ∧ IsCardinalIn M.carrier Λ ∧ κ ∈ Λ ∧
      alephOmegaIn M.carrier ⊆ κ ∧
      HasInjectionIn M.carrier
        (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)))
        (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ ∧
      HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) := by
  have h₁κ : aleph1In M.carrier ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 1 h)
  have h₂κ : aleph2In M.carrier ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 2 h)
  have hωκ : ZFSet.omega ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 0 h)
  let P := addOmega1Poset M.carrier κ hκ
  have hClosed : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hκ
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hLower := addOmega1Poset_adds_kappa_subsets M hκ hG
  have hΩN : alephOmegaIn N.carrier ⊆ κ := by
    rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG]
    exact hΩ
  refine ⟨N, hw G hG, countablyClosed_preserves_chIn M P hClosed hG hCH, ?_,
    κ, hMN hκ, Λ, hMN hΛ,
    aleph2CC_preserves_cardinals_ge_aleph2 M P hcc hG hκ hc h₂κ,
    aleph2CC_preserves_cardinals_ge_aleph2 M P hcc hG hΛ hc'
      (fun _ h => hc'.1.isTransitive _ hκΛ (h₂κ h)), hκΛ, hΩN, ?_, ?_, ?_⟩
  · exact hasInjectionIn_trans alephOmegaIn_mem (hMN hκ)
      (TransitiveModel.powersetIn_mem aleph1In_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem hΩN) hLower
  · have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
    have hd : aleph1In M.carrier ⊆ cardSuccIn M.carrier (alephOmegaIn M.carrier) :=
      fun _ hx ↦ (isOrdinal_cardSuccIn hA).isTransitive _
        (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
        (alephNatIn_subset_alephOmegaIn 1 hx)
    rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG,
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hClosed hcc hG hA
        isCardinalIn_alephOmegaIn (alephNatIn_subset_alephOmegaIn 1),
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hClosed hcc hG (cardSuccIn_mem hA)
        (isCardinalIn_cardSuccIn hA) hd]
    exact hasInjectionIn_trans (hMN (cardSuccIn_mem (cardSuccIn_mem hA))) (hMN hκ)
      (TransitiveModel.powersetIn_mem aleph1In_mem) (hi.in_larger_model hMN) hLower
  · refine hasInjectionIn_power_aleph1_of_equinumerous (hMN hκ) hLower ?_
    rw [countablyClosed_aleph1In_eq M P hClosed hG]
    exact aleph2CC_powerset_aleph1_bound M P hcc hG hκ hc hωκ
      (hasInjectionIn_addOmega1Poset_of_power hκ hc h₁κ hpow) hpow
  · have h₂ : aleph2In N.carrier = aleph2In M.carrier :=
      aleph2CC_and_countablyClosed_preserves_alephNat M P hClosed hcc hG 2
    rw [h₂]
    have h₂M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
    exact hasInjectionIn_trans (hMN hΛ) (hMN (TransitiveModel.powersetIn_mem h₂M))
      (TransitiveModel.powersetIn_mem (hMN h₂M)) (hL.in_larger_model hMN)
      (hasInjectionIn_old_powerset hMN h₂M)

/-- The second extension has CH, a large power at ℵ₁, and a strictly
larger power at ℵ₂. We retain explicit bounds κ and Λ for the final forcing. -/
theorem exists_ctm_peak_second (W : CTM.{u} → Prop)
    (hw : ∀ (M : CTM.{u}), CHIn M.carrier → ∀ κ, ∀ hκ : κ ∈ M.carrier,
      alephOmegaIn M.carrier ⊆ κ → ∀ G, ∀ hG : IsGeneric (addOmega1Poset M.carrier κ hκ) G,
        W (M.extend _ hG)) :
    ∃ M : CTM.{u}, W M ∧ CHIn M.carrier ∧ Singular.OldBound M.carrier ∧
      PowerAleph1GeAlephOmegaIn M.carrier ∧
      ∃ κ ∈ M.carrier, ∃ Λ ∈ M.carrier,
      IsCardinalIn M.carrier κ ∧ IsCardinalIn M.carrier Λ ∧ κ ∈ Λ ∧
      alephOmegaIn M.carrier ⊆ κ ∧
      HasInjectionIn M.carrier
        (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)))
        (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ ∧
      HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) := by
  obtain ⟨M, hCH, ho, κ, hκ, Λ, hΛ, hc, hc', hκΛ, hΩ, hEq, hpow, hL⟩ := exists_ctm_peak_first.{u}
  have hi : HasInjectionIn M.carrier
      (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier))) κ := by
    rw [hEq]
    exact hasInjectionIn_refl hκ
  obtain ⟨N, ⟨hwN, hoN⟩, hchN, hN⟩ := exists_ctm_peak_second_from M hCH hκ hΛ hc hc' hκΛ
    hΩ hi hpow hL (fun N ↦ W N ∧ Singular.OldBound N.carrier)
    (fun G hG ↦ ⟨hw M hCH κ hκ hΩ G hG,
      Singular.oldBound_closed M _ (addOmega1Poset_isCountablyClosed hκ) hG ho⟩)
  exact ⟨N, hwN, hchN, hoN, hN⟩

assert_standard_axioms exists_ctm_peak_second_from
assert_standard_axioms exists_ctm_peak_second

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularEncode
section _Consolidated_002

/-!
# Constructing countable codes

For a labelled tuple take the union of all coordinates occurring in the
tuple graph and in the domains of its two partial functions. Record every
relation over that countable support, with a fresh tag for each relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod omega)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B K : ZFSet.{u}}

/-- All possible coordinates of an entry of a record. -/
def ambient (A K H : ZFSet.{u}) : ZFSet.{u} := (A ∪ K) ∪ H

theorem ambient_mem (ha : A ∈ M) (hk : K ∈ M) : ambient A K (aleph1In M) ∈ M :=
  TransitiveModel.union_mem (TransitiveModel.union_mem ha hk) aleph1In_mem

theorem labels_mem (hb : B ∈ M) : labels B ∈ M :=
  TransitiveModel.prod_mem TransitiveModel.omega_mem (TransitiveModel.prod_mem hb hb)

private theorem support_pair {s a b : ZFSet.{u}} (hs : s ∈ M) (hsub : s ⊆ prod a b)
    (ha : a ⊆ B) (hb : b ⊆ B) (hc : IsCountableIn M (dom s))
    (hr : IsCountableIn M (ran s)) :
    ∃ W ∈ M, W ⊆ B ∧ IsCountableIn M W ∧ s ⊆ prod W W := by
  refine ⟨_, TransitiveModel.union_mem (dom_mem hs) (ran_mem hs), ?_,
    isCountableIn_union (dom_mem hs) (ran_mem hs) hc hr, ?_⟩
  · intro z hz
    rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨y, hy⟩ := mem_dom.mp hz
      exact ha (ZFSet.pair_mem_prod.mp (hsub hy)).1
    · obtain ⟨x, hx⟩ := mem_ran.mp hz
      exact hb (ZFSet.pair_mem_prod.mp (hsub hx)).2
  · intro z hz
    obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (.inl (mem_dom.mpr ⟨y, hz⟩)),
      ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨x, hz⟩))⟩

private theorem support_bits {p a b : ZFSet.{u}} (hp : p ∈ M)
    (hsub : p ⊆ prod (prod a b) (zfNat 2)) (ha : a ⊆ B) (hb : b ⊆ B)
    (hc : IsCountableIn M (dom p)) :
    ∃ W ∈ M, W ⊆ B ∧ IsCountableIn M W ∧ dom p ⊆ prod W W := by
  have hd : dom p ⊆ prod a b := fun _ hz ↦
    (ZFSet.pair_mem_prod.mp (hsub (mem_dom.mp hz).choose_spec)).1
  obtain ⟨h1, h2⟩ := isCountableIn_fields (dom_mem hp) hd hc
  exact support_pair (dom_mem hp) hd ha hb h1 h2

private theorem enclose {X Y s : ZFSet.{u}} (hs : s ⊆ prod X X) (h : X ⊆ Y) :
    s ⊆ prod Y Y := by
  intro z hz
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨h hi, h hj⟩

private theorem support {n x p q : ZFSet.{u}} (ha : A ∈ M) (hk : K ∈ M)
    (hn : n ∈ omega) (hx : x ∈ TransitiveModel.funsIn M n A)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (cohenPoset M K hk).P) :
    ∃ W ∈ M, W ⊆ ambient A K (aleph1In M) ∧ IsCountableIn M W ∧
      x ⊆ prod W W ∧ dom p ⊆ prod W W ∧ dom q ⊆ prod W W := by
  let B := ambient A K (aleph1In M)
  have hab : A ⊆ B := fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h)))
  have hkb : K ⊆ B := fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))
  have hhb : aleph1In M ⊆ B := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hwb : omega ⊆ B := fun _ h ↦ hhb (omega_subset_aleph1In h)
  have hnb : n ⊆ B := fun _ h ↦ hwb (isOrdinal_omega.isTransitive.mem_trans h hn)
  obtain ⟨hxm, hf⟩ := (TransitiveModel.mem_funsIn
    (TransitiveModel.trans TransitiveModel.omega_mem hn) ha).mp hx
  obtain ⟨X, hX, hxB, hxc, hxX⟩ := support_pair hxm hf.1 hnb hab
    (by rw [dom_eq_of_isFunc hf]; exact isCountableIn_of_mem_aleph1In (omega_subset_aleph1In hn))
    (isCountableIn_ran_of_tuple hn ha hx)
  obtain ⟨hpm, hps, _, hpc⟩ := (mem_addOmega1Poset_P ha).mp hp
  obtain ⟨P, hP, hpB, hpc', hpP⟩ := support_bits hpm hps hab hhb hpc
  obtain ⟨hqm, hqs, _, hqc⟩ := (mem_cohenPoset_P hk).mp hq
  obtain ⟨Q, hQ, hqB, hqc', hqQ⟩ := support_bits hqm hqs hkb hwb
    (isCountableIn_of_isFiniteIn (dom_mem hqm) hqc)
  have hu := TransitiveModel.union_mem hP hQ
  refine ⟨_, TransitiveModel.union_mem hX hu, ?_,
    isCountableIn_union hX hu hxc (isCountableIn_union hP hQ hpc' hqc'),
    enclose hxX (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
    enclose hpP (fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))),
    enclose hqQ (fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h))))⟩
  intro z hz
  rcases ZFSet.mem_union.mp hz with h | h
  · exact hxB h
  · exact (ZFSet.mem_union.mp h).elim (fun h ↦ hpB h) (fun h ↦ hqB h)

theorem exists_records {n x p q : ZFSet.{u}} (ha : A ∈ M) (hk : K ∈ M)
    (hn : n ∈ omega) (hx : x ∈ TransitiveModel.funsIn M n A)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (cohenPoset M K hk).P) :
    let B := ambient A K (aleph1In M)
    ∃ d ∈ (addOmega1Poset M (labels B) (labels_mem (ambient_mem ha hk))).P,
      ∃ W ∈ M, Records A W x p q d := by
  obtain ⟨W, hw, hwb, hwc, hxw, hpw, hqw⟩ := support ha hk hn hx hp hq
  have ht := TransitiveModel.trans (M := M)
  have hwM := TransitiveModel.omega_mem (M := M)
  have hxM := ht (TransitiveModel.funsIn_mem (ht hwM hn) ha) hx
  have hpM := ht (addOmega1Poset M A ha).P_mem hp
  have hqM := ht (cohenPoset M K hk).P_mem hq
  let T := prod (labels W) {∅}
  have h0 := TransitiveModel.empty_mem M
  have hT : T ∈ M := TransitiveModel.prod_mem (labels_mem hw) (TransitiveModel.singleton_mem h0)
  have hTs : T ⊆ prod (labels (ambient A K (aleph1In M))) (aleph1In M) := by
    intro z hz
    obtain ⟨w, h, e, he, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨t, htt, v, hv, rfl⟩ := ZFSet.mem_prod.mp h
    rw [ZFSet.mem_singleton] at he
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨htt, enclose (s := prod W W) (fun _ h ↦ h) hwb hv⟩,
      he.symm ▸ omega_subset_aleph1In ZFSet.omega_zero⟩
  have hTc : IsCountableIn M T := isCountableIn_prod (labels_mem hw)
    (TransitiveModel.singleton_mem h0) (isCountableIn_prod hwM (TransitiveModel.prod_mem hw hw)
      isCountableIn_omega (isCountableIn_prod hw hw hwc hwc)) (isCountableIn_singleton h0)
  let f (z : ZFSet.{u}) := ∃ t ∈ omega, ∃ i ∈ W, ∃ j ∈ W, z = loc t i j ∧ fact A x p q t i j
  have hd : Definable1 M f :=
    DefinablePred.bex_const ht hwM (DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hw
      ((loc_def 3 2 1 0).and ((((fact_def ha 2 1 0 5 4 3).spec hqM).spec hpM).spec hxM))))
  obtain ⟨d, hd, he, hbits⟩ := exists_bits (labels_mem (ambient_mem ha hk)) hT hTs hTc hd
  refine ⟨_, hd, _, hw, hxw, hpw, hqw, fun t ht i hi j hj ↦ ?_⟩
  have hz : loc t i j ∈ T := ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩, ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨b, hb⟩ := mem_dom.mp (he.symm ▸ hz : loc t i j ∈ dom d)
  have hb2 := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P _).mp hd).2.1 hb)).2
  refine ⟨b, hb2, hb, ((hbits _ hz _ hb2).mp hb).trans ⟨?_, fun h ↦ ⟨_, ht, _, hi, _, hj, rfl, h⟩⟩⟩
  rintro ⟨t', _, i', _, j', _, heq, h⟩
  obtain ⟨ht', hij⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heq).1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hij
  exact ht'.symm ▸ h

end TopologyByExample.Forcing.Singular

end
end _Consolidated_002
