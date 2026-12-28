/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Nice names

For every name `τ` and every set `a` of the ground model there is a function `F` in the ground
model which gives each `x ∈ a` an antichain such that `x` belongs to the value of `τ` if and only if
the generic filter meets `F x`. So the number of subsets of `a` in the extension is at most the
number of functions from `a` to the antichains in the ground model. If the poset has size at most
`κ` and its antichains have size at most `ν`, this number is at most `κ ^ (|a| · ν)`. In particular
a ccc poset of size at most `κ`, where `κ ^ ω = κ`, forces `𝔠 ≤ κ`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- **Nice-Antichain Representation**: for any `poset`-name `τ` in `M : CTM` and any `a ∈ M`,
there exists a function `F : a → antichainsIn M poset` in `M` assigning to each `x ∈ a` a maximal
antichain `apply F x ⊆ { q ∈ P | q ⊩ check x ∈ τ }`, so that for EVERY `M`-generic `H`,
`x ∈ val H τ ↔ ∃ q ∈ apply F x, q ∈ H`. -/
theorem ccc_nice_antichain_map (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {a τ : ZFSet.{u}} (ha : a ∈ M.carrier) (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ) :
    ∃ F ∈ TransitiveModel.funsIn M.carrier a (antichainsIn M.carrier poset),
      (∀ x ∈ a, ∀ q ∈ apply F x, ForcesMem poset q (check poset.one x) τ) ∧
      (∀ x ∈ a, ∀ H : Set ZFSet.{u}, IsGeneric poset H →
        (x ∈ val H τ ↔ ∃ q ∈ apply F x, q ∈ H)) := by
  have hP := poset.P_mem
  have hle := definable_le poset
  let FM (q τ x : ZFSet.{u}) := x ∈ a ∧ ForcesMem poset q (check poset.one x) τ
  have hFM : Definable3 M.carrier FM := definable3_forcesMem_check M poset ha
  -- `F x` is a maximal antichain in the set of the conditions which force `x ∈ τ`
  obtain ⟨F, hF, hFn, hFm⟩ := exists_selector_of_definable ha (antichainsIn_mem poset)
    (P := fun x A ↦ (∀ q ∈ A, FM q τ x) ∧
      ∀ p ∈ poset.P, FM p τ x → ∃ q ∈ A, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q)
    (by zfdef [hFM, hle]) fun x hx ↦ by
      have hxM := trans ha hx
      obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset poset
        (S := ZFSet.sep (fun q ↦ FM q τ x) poset.P)
        (sep_mem_of_definable (by zfdef [hFM]) hP) ZFSet.sep_subset
      exact ⟨A, hA, fun q hq ↦ (ZFSet.mem_sep.mp (hAS hq)).2, fun p hp h ↦
        hAm p (ZFSet.mem_sep.mpr ⟨hp, h⟩)⟩
  refine ⟨F, (mem_funsIn ha (antichainsIn_mem poset)).mpr ⟨hF, hFn⟩,
    fun x hx q hq ↦ ((hFm x hx).1 q hq).2, fun x hx H hH ↦ ?_⟩
  have hxM := trans ha hx
  have ht := truth_mem hH (check_mem poset.one_mem hxM) hτM (isName_check poset.one_mem_P x) hτName
  rw [val_check hH.one_mem] at ht
  refine ht.trans ⟨fun ⟨p, hp, h⟩ ↦ ?_, fun ⟨q, hq, h⟩ ↦ ⟨q, h, ((hFm x hx).1 q hq).2⟩⟩
  have hFx := apply_mem hF hxM
  obtain ⟨r, hr, ⟨q, hq, hrq⟩, -⟩ := hH.meets_definable_denseBelow hp
    (Q := fun r ↦ ∃ q ∈ apply F x, poset.Le r q) (by zfdef [hle]) fun r hr hrp ↦ by
      obtain ⟨q, hq, s, hs, hsr, hsq⟩ := (hFm x hx).2 r hr ⟨hx, h.mono hrp⟩
      exact ⟨s, hs, hsr, q, hq, hsq⟩
  exact ⟨q, hq, hH.upward hr hrq.mem_right hrq⟩

/-- **CCC Nice-Name Counting Bound**: for any `poset` in `M : CTM`, `M`-generic `G`, and `a ∈ M`,
`𝒫^{M[G]}(a)` injects in `M[G]` into `funsIn M a (antichainsIn M poset)`. -/
theorem ccc_powersetIn_injects_funsIn_antichains (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ M.carrier) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG a)
      (TransitiveModel.funsIn M.carrier a (antichainsIn M.carrier poset)) := by
  intro MG
  have hMN : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hA := antichainsIn_mem poset
  have hg : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have haN := hMN ha
  refine hasInjectionIn_of_selector (M := MG) (powersetIn_mem haN) (hMN (funsIn_mem ha hA))
    (P := fun X F ↦ ∀ x ∈ a, x ∈ X ↔ ∃ q ∈ apply F x, q ∈ genericSet poset G) (by zfdef)
    (fun X hX ↦ ?_) fun X hX Y hY F _ h h' ↦ ?_
  · obtain ⟨τ, hτ, hτn, rfl⟩ := ((mem_powersetIn haN).mp hX).1
    obtain ⟨F, hF, _, h⟩ := ccc_nice_antichain_map M poset ha hτ hτn
    exact ⟨F, hF, fun x hx ↦ (h x hx G hG).trans
      (exists_congr fun q ↦ and_congr_right fun _ ↦ (mem_genericSet hG.subset).symm)⟩
  · have hX := ((mem_powersetIn haN).mp hX).2
    have hY := ((mem_powersetIn haN).mp hY).2
    ext x
    exact ⟨fun hx ↦ (h' x (hX hx)).mpr ((h x (hX hx)).mp hx),
      fun hx ↦ (h x (hY hx)).mpr ((h' x (hY hx)).mp hx)⟩

/-- Let the antichains of a poset have size at most `ν`, and let the poset have size at most the
infinite cardinal `κ`. Then the extension has at most `(κ ^ (|a| · ν))^M` subsets of `a`. -/
theorem hasInjectionIn_powersetIn_extension_funsIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {a b κ ν : ZFSet.{u}} (ha : a ∈ M.carrier)
    (hb : b ∈ M.carrier) (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hν : ν ∈ M.carrier)
    (hP : HasInjectionIn M.carrier poset.P κ)
    (h : ∀ A ∈ M.carrier, poset.IsAntichain A → HasInjectionIn M.carrier A ν)
    (hab : HasInjectionIn M.carrier (ZFSet.prod a ν) b) :
    HasInjectionIn (M.extend poset hG).carrier
      (powersetIn (M.extend poset hG).carrier a) (funsIn M.carrier b κ) := by
  have hMN : M.carrier ⊆ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem
  have hA := antichainsIn_mem poset
  have hF := funsIn_mem hν hκ
  have haν := prod_mem ha hν
  refine hasInjectionIn_trans (powersetIn_mem (hMN ha)) (hMN (funsIn_mem ha hA))
    (hMN (funsIn_mem hb hκ)) (ccc_powersetIn_injects_funsIn_antichains M poset hG ha) (.mono ?_ hMN)
  exact hasInjectionIn_trans (funsIn_mem ha hA) (funsIn_mem ha hF) (funsIn_mem hb hκ)
    (hasInjectionIn_funsIn_of_codomain ha hA hF
      (hasInjectionIn_antichainsIn_funsIn hκ hωκ hν poset hP h))
    (hasInjectionIn_trans (funsIn_mem ha hF) (funsIn_mem haν hκ) (funsIn_mem hb hκ)
      (hasInjectionIn_funsIn_curry ha hν hκ)
      (hasInjectionIn_funsIn_of_domain_inj haν hb hκ (hωκ ZFSet.omega_zero) hab))

/-- If a ccc poset has size at most `κ`, and `κ ^ ω = κ`, then there are at most `κ` subsets of `ω`
in the generic extension. -/
theorem ch_ccc_powerset_omega_bound (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hCCC : HasCCC M.carrier poset) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hWκ : ZFSet.omega ⊆ κ)
    (hFunsκ : HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega κ) κ)
    (hPInj : HasInjectionIn M.carrier poset.P κ) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    HasInjectionIn (M.extend poset hG).carrier
      (powersetIn (M.extend poset hG).carrier ZFSet.omega) κ :=
  have hMN : M.carrier ⊆ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem
  hasInjectionIn_trans (powersetIn_mem omega_mem) (hMN (funsIn_mem omega_mem hκM)) (hMN hκM)
    (hasInjectionIn_powersetIn_extension_funsIn M poset hG omega_mem omega_mem hκM hWκ omega_mem
      hPInj hCCC (hasInjectionIn_card_prod_self omega_mem (isCardinalIn_alephNatIn 0) subset_rfl))
    (hFunsκ.mono hMN)

end TopologyByExample.Forcing
