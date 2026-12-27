/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Thin
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
public import TopologyByExample.Forcing.Preservation.ProductCCC
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Products with a ccc poset and Souslin trees

If the product of a poset `Q` with a ccc poset `P` is ccc, then `Q` has no uncountable antichain in
the extensions by `P`. A Souslin tree with the reverse order is a ccc poset. Therefore a poset whose
product with a Souslin tree is ccc preserves this tree.

* `thinIn_of_prod_hasCCC`: the statement on antichains.
* `b3SouslinTreePoset`: the poset of a Souslin tree.
* `b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree`: the preservation of the tree.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

section Product

/-- The chain condition of a product does not depend on the order of the factors. -/
theorem CoherentTree.prod_hasCCC_comm {N : Set ZFSet.{u}} [TransitiveModel N] {P T : ForcingPoset N}
    (h : HasCCC N (b3ProdPoset P T)) : HasCCC N (b3ProdPoset T P) := by
  intro A hA ha
  let R (x y : ZFSet.{u}) := ∃ p ∈ P.P, ∃ t ∈ T.P, x = ZFSet.pair t p ∧ y = ZFSet.pair p t
  have hP := P.P_mem
  have hT := T.P_mem
  have hR : Definable2 N R := by unfold Definable2; zfdef
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hA (b3ProdPoset P T).P_mem hR
    fun x hx ↦ by
      obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hx)
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩, p, hp, t, ht, rfl, rfl⟩
  have hFF := isFunction_of_isFunc hFf
  have hs {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ F) : x ∈ A ∧ R x y :=
    have hx := (ZFSet.pair_mem_prod.mp (hFf.1 h)).1
    ⟨hx, apply_eq_of_mem hFF h ▸ hFR x hx⟩
  refine isCountableIn_of_hasInjectionIn hA (ran_mem hF) ⟨F, hF, ⟨fun z hz ↦ ?_, hFf.2⟩,
    fun x _ x' _ y _ h h' ↦ ?_⟩ (h _ (ran_mem hF) ⟨fun y hy ↦ ?_, fun y hy y' hy' hne hc ↦ ?_⟩)
  · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  · obtain ⟨-, p, -, t, -, rfl, rfl⟩ := hs h
    obtain ⟨-, q, -, s, -, rfl, he⟩ := hs h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    obtain ⟨x', hx'⟩ := mem_ran.mp hy'
    obtain ⟨hxA, p, hp, t, ht, rfl, rfl⟩ := hs hx
    obtain ⟨hxA', q, hq, s, hs, rfl, rfl⟩ := hs hx'
    refine ha.2 _ hxA _ hxA' (fun he ↦ hne ?_) ((b3ProdPoset_compat_iff ht hp hs hq).mpr
      ((b3ProdPoset_compat_iff hp ht hq hs).mp hc).symm)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl

variable {M : CTM.{u}} {Q T : ForcingPoset M.carrier}

/-- If the product of `Q` and `T` is ccc then `Q` has no uncountable antichain in the
extensions by `T`. -/
theorem thinIn_of_prod_hasCCC (hT : HasCCC M.carrier T) (h : HasCCC M.carrier (b3ProdPoset Q T))
    {H : Set ZFSet.{u}} (hH : IsGeneric T H) : ThinIn (M.extend T hH).carrier Q := by
  intro A hA hAQ hanti
  by_contra hu
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨_, ⟨σ, hσ, hσn, rfl⟩, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  change IsInjection (aleph1In (M.extend T hH).carrier) A (val H σ) at hfi
  rw [ccc_aleph1In_eq M T hT hH] at hfi
  have hZ := prod_mem h1 Q.P_mem
  obtain ⟨F, hF, -, hFi⟩ := ccc_nice_antichain_map M T hZ hσ hσn
  have hAC := antichainsIn_mem T
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hZ hAC).mp hF
  -- some condition of the filter forces that different values are incompatible
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => σ
    | 1 => check T.one (aleph1In M.carrier)
    | 2 => check T.one Q.P
    | _ => check T.one Q.le
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ p ∈ ρ 2, ∀ q ∈ ρ 2,
      ZFSet.pair ξ p ∈ ρ 0 → ZFSet.pair η q ∈ ρ 0 →
        (∃ r ∈ ρ 2, ZFSet.pair r p ∈ ρ 3 ∧ ZFSet.pair r q ∈ ρ 3) → ξ = η) :=
    PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4 (PureDelta0.ball 5
      ((PureDelta0.pair_mem 3 1 4).imp ((PureDelta0.pair_mem 2 0 4).imp
        ((PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 8).and (PureDelta0.pair_mem 0 1 8))).imp
          (PureDelta0.eq 3 2)))))))
  have hv {K : Set ZFSet.{u}} (hK : IsGeneric T K) : val K ∘ ρ = fun
      | 0 => val K σ | 1 => aleph1In M.carrier | 2 => Q.P | _ => Q.le :=
    funext fun
      | 0 => rfl | 1 => val_check hK.one_mem _ | 2 => val_check hK.one_mem _
      | _ + 3 => val_check hK.one_mem _
  obtain ⟨t₀, ht₀, hf⟩ := hP.toPureFormula.exists_forcing M T hH (ρ := ρ)
    (fun
      | 0 => hσ | 1 => check_mem T.one_mem h1 | 2 => check_mem T.one_mem Q.P_mem
      | _ + 3 => check_mem T.one_mem Q.le_mem)
    (fun
      | 0 => hσn | 1 => isName_check T.one_mem_P _ | 2 => isName_check T.one_mem_P _
      | _ + 3 => isName_check T.one_mem_P _) (by
      rw [hv hH]
      intro ξ hξ η hη p hp q hq hξp hηq hc
      have hpA := (ZFSet.pair_mem_prod.mp (hfi.1.1 hξp)).2
      have hqA := (ZFSet.pair_mem_prod.mp (hfi.1.1 hηq)).2
      obtain rfl : p = q := by_contra fun hne ↦ hanti p hpA q hqA hne hc
      exact hfi.2 ξ hξ η hη p hpA hξp hηq)
  have ht₀P := hH.subset ht₀
  have ht₀M := M.model.trans T.P_mem ht₀P
  -- choose a condition deciding each value
  have hPT := (b3ProdPoset Q T).P_mem
  have hTP := T.P_mem
  have hTl := T.le_mem
  have hQP := Q.P_mem
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable h1 hPT
    (P := fun ξ x ↦ ∃ q ∈ Q.P, ∃ t ∈ T.P, x = ZFSet.pair q t ∧ ZFSet.pair t t₀ ∈ T.le ∧
      ∃ S ∈ antichainsIn M.carrier T, ZFSet.pair (ZFSet.pair ξ q) S ∈ F ∧
        ∃ s ∈ S, ZFSet.pair t s ∈ T.le) (by unfold Definable2; zfdef) fun ξ hξ ↦ by
      obtain ⟨p, hp, -⟩ := hfi.1.2 ξ hξ
      have hpQ := hAQ (ZFSet.pair_mem_prod.mp (hfi.1.1 hp)).2
      have hz : ZFSet.pair ξ p ∈ ZFSet.prod (aleph1In M.carrier) Q.P :=
        ZFSet.pair_mem_prod.mpr ⟨hξ, hpQ⟩
      obtain ⟨s, hs, hsH⟩ := (hFi _ hz H hH).mp hp
      obtain ⟨t, ht, h₀, h₁⟩ := hH.directed ht₀ hsH
      have hS := pair_apply_mem (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf ▸ hz)
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hpQ, hH.subset ht⟩, p, hpQ, t, hH.subset ht, rfl, h₀, _,
        (ZFSet.pair_mem_prod.mp (hFf.1 hS)).2, hS, s, hs, h₁⟩
  have hgn := isFunction_of_isFunc hgf
  have key {ξ η x y : ZFSet.{u}} (hx : ZFSet.pair ξ x ∈ g) (hy : ZFSet.pair η y ∈ g)
      (hc : (b3ProdPoset Q T).Compat x y) : ξ = η := by
    have hξ := (ZFSet.pair_mem_prod.mp (hgf.1 hx)).1
    have hη := (ZFSet.pair_mem_prod.mp (hgf.1 hy)).1
    obtain ⟨q, hq, t, ht, rfl, h₀, S, hS, hqS, s, hs, hts⟩ := apply_eq_of_mem hgn hx ▸ hgs ξ hξ
    obtain ⟨q', hq', t', ht', rfl, -, S', hS', hqS', s', hs', hts'⟩ :=
      apply_eq_of_mem hgn hy ▸ hgs η hη
    obtain ⟨hc, w, hw, hwt, hwt'⟩ := (b3ProdPoset_compat_iff hq ht hq' ht').mp hc
    obtain ⟨K, hK, hwK⟩ := exists_generic M T hw
    have hm {t s : ZFSet.{u}} (h : T.Le w t) (h' : T.Le t s) : s ∈ K :=
      hK.upward hwK h'.mem_right (T.le_trans h h')
    have := hf K hK (hm hwt h₀)
    rw [hv hK] at this
    refine this ξ hξ η hη q hq q' hq' ((hFi _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hq⟩) K hK).mpr
      ⟨s, ?_, hm hwt hts⟩) ((hFi _ (ZFSet.pair_mem_prod.mpr ⟨hη, hq'⟩) K hK).mpr
        ⟨s', ?_, hm hwt' hts'⟩) hc
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hqS]
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hqS']
  have hsub : ran g ⊆ (b3ProdPoset Q T).P := fun x hx ↦
    have ⟨ξ, h⟩ := mem_ran.mp hx
    (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
  refine not_isCountableIn_aleph1In (M := M.carrier) (isCountableIn_of_hasInjectionIn h1
    (ran_mem hg) ⟨g, hg, ⟨fun z hz ↦ ?_, hgf.2⟩, fun ξ _ η _ x hx h h' ↦ key h h' ?_⟩
      (h _ (ran_mem hg) ⟨hsub, fun x hx y hy hne hc ↦ hne ?_⟩))
  · obtain ⟨ξ, hξ, x, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hz⟩⟩
  · have hr := (b3ProdPoset Q T).le_refl x (hsub hx)
    exact ⟨x, hsub hx, hr, hr⟩
  · obtain ⟨ξ, hξ⟩ := mem_ran.mp hx
    obtain ⟨η, hη⟩ := mem_ran.mp hy
    exact hgn.2 _ _ _ hξ (key hξ hη hc ▸ hη)

end Product

/-- The forcing poset associated with a normal binary Souslin tree `T` inside `M`, ordered by
reverse inclusion (`s ≤ t ↔ t ⊆ s`) with top element `∅`. -/
@[expose] noncomputable def b3SouslinTreePoset {M : Set ZFSet.{u}} [TransitiveModel M]
    (T : ZFSet.{u}) (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) : ForcingPoset M where
  P := T
  le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  one := ∅
  P_mem := hTM
  le_mem := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ρ 0 = ZFSet.pair s t ∧ ∀ x ∈ t, x ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [T] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]; rfl)
      (TransitiveModel.prod_mem hTM hTM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := b2_empty_mem_souslinTree hST
  le_subset := ZFSet.sep_subset
  le_refl := fun s hs => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl,
    fun _ h => h⟩
  le_trans := fun s t u hst htu => by
    obtain ⟨_, s', hs', _, _, h1, hsub1⟩ := ZFSet.mem_sep.mp hst
    obtain ⟨_, _, _, u', hu', h2, hsub2⟩ := ZFSet.mem_sep.mp htu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs', hu'⟩, s, hs', u, hu', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun s hs => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs,
    b2_empty_mem_souslinTree hST⟩,
    s, hs, ∅, b2_empty_mem_souslinTree hST, rfl, fun _ h => (ZFSet.notMem_empty _ h).elim⟩

/-- The order of the poset of a tree is reverse inclusion. -/
theorem b3SouslinTreePoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}} :
    (b3SouslinTreePoset T hTM hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := by
  change ZFSet.pair s t ∈ (b3SouslinTreePoset T hTM hST).le ↔ _
  dsimp only [b3SouslinTreePoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hs, ht⟩, _, _, _, _, hp, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hs, ht, hsub⟩
  · rintro ⟨hs, ht, hsub⟩; exact ⟨⟨hs, ht⟩, s, hs, t, ht, rfl, hsub⟩

/-- Two nodes of a binary tree `T` that have a common extension in `T` are comparable. -/
theorem b3_souslin_compat_comparable {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}}
    (hComp : (b3SouslinTreePoset T hTM hST).Compat s t) : s ⊆ t ∨ t ⊆ s := by
  obtain ⟨u, huT, hus, hut⟩ := hComp
  obtain ⟨-, hsT, hsu⟩ := (b3SouslinTreePoset_le_iff hTM hST).mp hus
  obtain ⟨-, htT, htu⟩ := (b3SouslinTreePoset_le_iff hTM hST).mp hut
  obtain ⟨α, hα, hs⟩ := hST.1 s hsT
  obtain ⟨β, hβ, ht⟩ := hST.1 t htT
  obtain ⟨γ, -, hu⟩ := hST.1 u huT
  have key {s t α β : ZFSet.{u}} (hs : ZFSet.IsFunc α (zfNat 2) s)
      (ht : ZFSet.IsFunc β (zfNat 2) t) (h : α ⊆ β) (hsu : s ⊆ u) (htu : t ⊆ u) : s ⊆ t := by
    intro z hz
    obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
    obtain ⟨b', hb', -⟩ := ht.2 ξ (h hξ)
    exact (isFunction_of_isFunc hu).2 ξ b b' (hsu hz) (htu hb') ▸ hb'
  have hβo := isOrdinal_aleph1In.mem hβ
  have hαo := isOrdinal_aleph1In.mem hα
  rcases ZFSet.IsOrdinal.mem_trichotomous hαo hβo with h | h | h
  · exact .inl (key hs ht (hβo.isTransitive _ h) hsu htu)
  · exact .inl (key hs ht (h ▸ fun _ h ↦ h) hsu htu)
  · exact .inr (key ht hs (hαo.isTransitive _ h) htu hsu)

/-- Every normal binary Souslin tree `T` is a ccc forcing poset in `M`. -/
theorem b3SouslinTreePoset_hasCCC {M : Set ZFSet.{u}} [TransitiveModel M]
    (T : ZFSet.{u}) (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) :
    HasCCC M (b3SouslinTreePoset T hTM hST) := by
  intro A hAM hAnti
  refine hST.2.2.2.2.2 A hAM hAnti.1 fun s hs t ht hne hst => ?_
  exact hAnti.2 s hs t ht hne ⟨t, hAnti.1 ht,
    (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨hAnti.1 ht, hAnti.1 hs, hst⟩,
    (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨hAnti.1 ht, hAnti.1 ht, fun _ h => h⟩⟩

/-- If the product of a poset with the poset of a Souslin tree `T` is ccc, then `T` remains a
Souslin tree in the extensions. -/
theorem b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree (M : CTM.{u})
    (poset : ForcingPoset M.carrier) {T : ZFSet.{u}} (hTM : T ∈ M.carrier)
    (hST : IsBinarySouslinTreeIn M.carrier T)
    (hProdCCC : HasCCC M.carrier (b3ProdPoset poset (b3SouslinTreePoset T hTM hST)))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    IsBinarySouslinTreeIn (M.extend poset hG).carrier T := by
  have hc := hasCCC_of_prod hProdCCC
  have h1 := ccc_aleph1In_eq M poset hc hG
  have ⟨hLevels, hNe, hInit, hSplit, hNorm, _⟩ := hST
  refine ⟨h1.symm ▸ hLevels, hNe, hInit, hSplit, h1.symm ▸ hNorm, fun A hA hAT h ↦
    thinIn_of_prod_hasCCC hc (CoherentTree.prod_hasCCC_comm hProdCCC) hG A hA hAT
      fun s hs t ht hne hst ↦ ?_⟩
  exact (b3_souslin_compat_comparable hTM hST hst).elim (h s hs t ht hne) (h t ht s hs hne.symm)

end TopologyByExample.Forcing
