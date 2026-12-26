/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OpenColouringRow.NamedSlices
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Examples.OCAModel
import all TopologyByExample.Forcing.OpenColouringRow.NamedSlices

/-!
# The clique poset of an open colouring and posets with countable traces

Assume `CH`, and let `X` be a set of reals of size at most `ℵ₁` with an open symmetric colouring,
which is not a countable union of sets without pairs of the first colour. Todorčević's argument
gives a sequence `y` of `ω₁` distinct points of `X` for which the poset of finite sets with all
pairs of the first colour is ccc. We show that the product of this poset with each ccc poset of
size `ℵ₁` with countable traces is ccc (`exists_clique_poset`): the points of `y` avoid the bad
slices of all countable sets in the extension by the second poset as well, for a suitable
enumeration of these sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree HechlerSouslin

section Enumerate

variable {K : Set ZFSet.{u}} [TransitiveModel K]

/-- The countable subsets of a set `Y` of size at most `ℵ₁` are enumerated by `ω₁` such that the
place `δ` of each nonempty set in the enumeration satisfies a given monotone property. -/
private theorem exists_late_enumeration (hCH : CHIn K) {Y : ZFSet.{u}} (hY : Y ∈ K)
    (hYi : HasInjectionIn K Y (aleph1In K)) {Ok : ZFSet.{u} → ZFSet.{u} → Prop}
    (hOk : Definable2 K Ok) (hm : ∀ R δ δ', δ ⊆ δ' → Ok R δ → Ok R δ')
    (hex : ∀ R ∈ cntSubsetsIn K Y, ∃ β ∈ aleph1In K, Ok R β) :
    ∃ r ∈ K, ZFSet.IsFunc (aleph1In K) (cntSubsetsIn K Y) r ∧
      (∀ R ∈ cntSubsetsIn K Y, ∃ δ ∈ aleph1In K, apply r δ = R) ∧
      ∀ δ ∈ aleph1In K, apply r δ = ∅ ∨ Ok (apply r δ) δ := by
  have hO := aleph1In_mem (M := K)
  have ho := isOrdinal_aleph1In (M := K)
  have hC : cntSubsetsIn K Y ∈ K := cntSubsetsIn_mem hY
  have h0 := empty_mem K
  obtain ⟨c, hc, hci⟩ : HasInjectionIn K (ZFSet.prod (cntSubsetsIn K Y) (aleph1In K))
      (aleph1In K) :=
    hasInjectionIn_trans (prod_mem hC hO) (prod_mem hO hO) hO (hasInjectionIn_prod_map hC hO hO hO
      (oca_ch_cntSubsets_inj hCH hY hYi) (hasInjectionIn_of_subset hO fun _ h ↦ h))
        (hasInjectionIn_card_prod_self hO isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hcm {R η : ZFSet.{u}} (hR : R ∈ cntSubsetsIn K Y) (hη : η ∈ aleph1In K) :
      ∃ δ ∈ aleph1In K, ZFSet.pair (ZFSet.pair R η) δ ∈ c := by
    obtain ⟨δ, hδ, -⟩ := hci.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hR, hη⟩)
    exact ⟨δ, (ZFSet.pair_mem_prod.mp (hci.1.1 hδ)).2, hδ⟩
  have hcu {R η R' η' δ : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair R η) δ ∈ c)
      (h' : ZFSet.pair (ZFSet.pair R' η') δ ∈ c) : R = R' ∧ η = η' := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hci.1.1 h)
    exact ZFSet.pair_inj.mp (hci.2 _ h1 _ (ZFSet.pair_mem_prod.mp (hci.1.1 h')).1 _ h2 h h')
  generalize hOe : aleph1In K = O at *
  let Φ (δ R : ZFSet.{u}) : Prop :=
    (∃ η ∈ O, ZFSet.pair (ZFSet.pair R η) δ ∈ c ∧ Ok R δ) ∨ (R = ∅ ∧
      ∀ R' ∈ cntSubsetsIn K Y, ∀ η ∈ O, ZFSet.pair (ZFSet.pair R' η) δ ∈ c → ¬ Ok R' δ)
  have hΦ : Definable2 K Φ := by
    unfold Φ
    zfdef [hOk]
  have hem : (∅ : ZFSet.{u}) ∈ cntSubsetsIn K Y :=
    (mem_cntSubsetsIn hY).mpr ⟨h0, ZFSet.empty_subset _, isCountableIn_empty⟩
  obtain ⟨r, hr, hrf, hrΦ⟩ := exists_selector_of_definable (M := K) hO hC hΦ fun δ hδ ↦ by
    by_cases h : ∃ R ∈ cntSubsetsIn K Y, ∃ η ∈ O, ZFSet.pair (ZFSet.pair R η) δ ∈ c ∧ Ok R δ
    · obtain ⟨R, hR, h⟩ := h
      exact ⟨R, hR, .inl h⟩
    · push Not at h
      exact ⟨∅, hem, .inr ⟨rfl, h⟩⟩
  refine ⟨r, hr, hrf, fun R hR ↦ ?_, fun δ hδ ↦ ?_⟩
  · obtain ⟨β, hβ, hRβ⟩ := hex R hR
    have hβK := trans hO hβ
    have hRK := trans hC hR
    -- a late place for `R`
    obtain ⟨η, hη, δ, hδ, hc', hβδ⟩ : ∃ η ∈ O, ∃ δ ∈ O, ZFSet.pair (ZFSet.pair R η) δ ∈ c ∧
        δ ∉ β := by
      by_contra! hno
      subst hOe
      refine not_isCountableIn_aleph1In (M := K) (SouslinPair.countable_of_relation hO hβK
        (isCountableIn_of_mem_aleph1In hβ) (R := fun η δ ↦ ZFSet.pair (ZFSet.pair R η) δ ∈ c)
          (by zfdef) (fun η hη ↦ ?_) fun η _ η' _ δ _ h h' ↦ (hcu h h').2)
      obtain ⟨δ, hδ, h⟩ := hcm hR hη
      exact ⟨δ, hno η hη δ hδ h, h⟩
    have hsub : β ⊆ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hβ) (ho.mem hδ) with h | rfl | h
      exacts [(ho.mem hδ).isTransitive _ h, fun _ h ↦ h, (hβδ h).elim]
    refine ⟨δ, hδ, ?_⟩
    rcases hrΦ δ hδ with ⟨η', -, h, -⟩ | ⟨-, h⟩
    · exact (hcu h hc').1
    · exact (h R hR η hη hc' (hm _ _ _ hsub hRβ)).elim
  · rcases hrΦ δ hδ with ⟨_, _, _, h⟩ | ⟨h, -⟩
    exacts [.inr h, .inl h]

end Enumerate

/-- **The clique poset.** There are distinct points `y α` of `X` such that the poset of finite sets
of ordinals with all pairs of points of the first colour is ccc, and has a ccc product with each
ccc poset of size at most `ℵ₁` with countable traces. -/
theorem exists_clique_poset {K : CTM.{u}} (hCH : CHIn K.carrier) {X B : ZFSet.{u}}
    (hX : X ∈ K.carrier) (hB : B ∈ K.carrier) (hXs : X ⊆ omegaFunsIn K.carrier)
    (hXi : HasInjectionIn K.carrier X (aleph1In K.carrier)) (hsymm : OCABasisSymm B)
    (hnot : ¬ OCASigmaK1HomIn K.carrier X B) :
    ∃ y ∈ K.carrier, IsInjection (aleph1In K.carrier) X y ∧ ∃ Q : ForcingPoset K.carrier,
      Q.P = ZFSet.sep (fun F ↦ ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b))
        (nsvFinSubsetsIn K.carrier (aleph1In K.carrier)) ∧
      Q.le = ZFSet.sep (fun p ↦ ∃ q ∈ Q.P, ∃ r ∈ Q.P, p = ZFSet.pair q r ∧ r ⊆ q)
        (ZFSet.prod Q.P Q.P) ∧ HasCCC K.carrier Q ∧
      ∀ T : ForcingPoset K.carrier, HasInjectionIn K.carrier T.P (aleph1In K.carrier) →
        HasCCC K.carrier T → HasCountableTraces K.carrier T →
          HasCCC K.carrier (b3ProdPoset Q T) := by
  have hO := aleph1In_mem (M := K.carrier)
  have hF : finSeqs X ∈ K.carrier := finSeqs_mem_of_mem hX
  obtain ⟨e, he, hef, hes⟩ := oca_ch_enum_cntFinSeqs hCH hX hXi
  obtain ⟨y, hy, hyi, hya⟩ := oca_build_y_seq hX hB hXi he hef hnot
  obtain ⟨Q, hQP, hQl, hQc⟩ := oca_ch_Qbase_poset hX hB hy hXs hsymm hyi hes hya
  have hQl₀ : Q.le = ZFSet.sep (fun p ↦ ∃ q ∈ Q.P, ∃ r ∈ Q.P, p = ZFSet.pair q r ∧ r ⊆ q)
      (ZFSet.prod Q.P Q.P) := by
    rw [hQP]
    exact hQl
  refine ⟨y, hy, hyi, Q, hQP, hQl₀, hQc, fun T hTi hTc hTt ↦ ?_⟩
  refine prod_hasCCC_of_thinIn hTc fun H hH ↦ ?_
  let N := (K.extend T hH).carrier
  have hNT : TransitiveModel N := (K.extend T hH).model
  have hs : K.carrier ⊆ N := subset_genericExtension _ hH.one_mem
  have h1 : aleph1In N = aleph1In K.carrier := ccc_aleph1In_eq K T hTc hH
  have hTP := T.P_mem
  have hTl := T.le_mem
  have hZ := prod_mem hTP hF
  -- the names, enumerated such that the shadows of each name occur before it
  have hFi : HasInjectionIn K.carrier (finSeqs X) (aleph1In K.carrier) :=
    hasInjectionIn_trans hF (finSeqs_mem_of_mem hO) hO (hasInjectionIn_finSeqs_map hX hO hXi)
      (hasInjectionIn_finSeqs_card hO isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (finSeqs_mem_of_mem hO))
  have hZi : HasInjectionIn K.carrier (ZFSet.prod T.P (finSeqs X)) (aleph1In K.carrier) :=
    hasInjectionIn_trans hZ (prod_mem hO hO) hO (hasInjectionIn_prod_map hTP hF hO hO hTi hFi)
      (hasInjectionIn_card_prod_self hO isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hC : cntSubsetsIn K.carrier (finSeqs X) ∈ K.carrier := cntSubsetsIn_mem hF
  have hei := isFunction_of_isFunc hef
  let Ok (R δ : ZFSet.{u}) : Prop := ∀ p ∈ T.P, ∃ δ' ∈ δ, ∃ W ∈ cntSubsetsIn K.carrier (finSeqs X),
    ZFSet.pair δ' W ∈ e ∧ ∀ u ∈ finSeqs X, u ∈ W ↔ ∃ a ∈ T.P, ZFSet.pair a u ∈ R ∧ ∃ r ∈ T.P,
      ZFSet.pair r a ∈ T.le ∧ ZFSet.pair r p ∈ T.le
  have hOkd : Definable2 K.carrier Ok := by
    unfold Ok
    generalize finSeqs X = Z at *
    zfdef
  have hWs {W R p : ZFSet.{u}} (hW : W ∈ cntSubsetsIn K.carrier (finSeqs X))
      (h : ∀ u ∈ finSeqs X, u ∈ W ↔ ∃ a ∈ T.P, ZFSet.pair a u ∈ R ∧ ∃ r ∈ T.P,
        ZFSet.pair r a ∈ T.le ∧ ZFSet.pair r p ∈ T.le) : W = shadow T (finSeqs X) R p :=
    ZFSet.ext fun u ↦ ⟨fun hu ↦ by
      have huF := ((mem_cntSubsetsIn hF).mp hW).2.1 hu
      exact ZFSet.mem_sep.mpr ⟨huF, (h u huF).mp hu⟩, fun hu ↦ by
        obtain ⟨huF, hu⟩ := ZFSet.mem_sep.mp hu
        exact (h u huF).mpr hu⟩
  obtain ⟨r, hr, hrf, hrs, hrOk⟩ := exists_late_enumeration hCH hZ hZi hOkd
    (fun R δ δ' hδ h p hp ↦ let ⟨δ₁, h1, h2⟩ := h p hp; ⟨δ₁, hδ h1, h2⟩) fun R hR ↦ by
      obtain ⟨hRK, -, hRc⟩ := (mem_cntSubsetsIn hZ).mp hR
      obtain ⟨β, hβ, h⟩ := exists_shadow_bound hTt hF hRK hRc he hef hes
      refine ⟨β, hβ, fun p hp ↦ ?_⟩
      obtain ⟨δ, hδ, hW⟩ := h p hp
      have hδO := isOrdinal_aleph1In.isTransitive _ hβ hδ
      have hm := pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hδO)
      refine ⟨δ, hδ, _, (ZFSet.pair_mem_prod.mp (hef.1 hm)).2, hm, fun u hu ↦ ?_⟩
      rw [hW]
      exact ZFSet.mem_sep.trans (and_iff_right hu)
  have hri := isFunction_of_isFunc hrf
  have hrm {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In K.carrier) : ZFSet.pair δ (apply r δ) ∈ r :=
    pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hδ)
  have hrC {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In K.carrier) :=
    (mem_cntSubsetsIn hZ).mp (ZFSet.pair_mem_prod.mp (hrf.1 (hrm hδ))).2
  -- the enumeration of the values of the names
  let g := genericSet T H
  have hg : g ∈ N := genericSet_mem_genericExtension _ hH.toIsFilter
  have hgm {a : ZFSet.{u}} : a ∈ g ↔ a ∈ H := mem_genericSet hH.subset
  have hrN := hs hr
  have hFN := hs hF
  have hON := hs hO
  have hTPN := hs hTP
  have hCN : cntSubsetsIn N (finSeqs X) ∈ N := cntSubsetsIn_mem hFN
  have hCZ : cntSubsetsIn K.carrier (ZFSet.prod T.P (finSeqs X)) ∈ N := hs (cntSubsetsIn_mem hZ)
  obtain ⟨e', he', hef', hes'⟩ : ∃ e' ∈ N, ZFSet.IsFunc (aleph1In K.carrier)
      (cntSubsetsIn N (finSeqs X)) e' ∧ ∀ δ ∈ aleph1In K.carrier, ∀ u ∈ finSeqs X,
        u ∈ apply e' δ ↔ ∃ a ∈ g, ∃ R ∈ cntSubsetsIn K.carrier (ZFSet.prod T.P (finSeqs X)),
          ZFSet.pair δ R ∈ r ∧ ZFSet.pair a u ∈ R := by
    generalize cntSubsetsIn K.carrier (ZFSet.prod T.P (finSeqs X)) = C₀ at *
    refine exists_selector_of_definable (M := N) (P := fun δ W ↦ ∀ u ∈ finSeqs X,
      u ∈ W ↔ ∃ a ∈ g, ∃ R ∈ C₀, ZFSet.pair δ R ∈ r ∧ ZFSet.pair a u ∈ R) hON hCN
        (by generalize finSeqs X = Z at *; zfdef) fun δ hδ ↦ ?_
    have hδN := trans hON hδ
    have hS : ZFSet.sep (fun u ↦ ∃ a ∈ g, ∃ R ∈ C₀, ZFSet.pair δ R ∈ r ∧ ZFSet.pair a u ∈ R)
        (finSeqs X) ∈ N := sep_mem_of_definable (by generalize finSeqs X = Z at *; zfdef) hFN
    obtain ⟨hRK, hRs, hRc⟩ := hrC hδ
    have hRN := hs hRK
    refine ⟨_, (mem_cntSubsetsIn hFN).mpr ⟨hS, ZFSet.sep_subset, ?_⟩, fun u hu ↦
      ZFSet.mem_sep.trans (and_iff_right hu)⟩
    refine SouslinPair.countable_of_relation hS hRN
      (let ⟨f, hf, h⟩ := hRc; ⟨f, hs hf, h⟩) (R := fun u z ↦ ∃ a ∈ T.P, z = ZFSet.pair a u)
        (by zfdef) (fun u hu ↦ ?_) ?_
    · obtain ⟨-, a, ha, R, -, hδR, hau⟩ := ZFSet.mem_sep.mp hu
      obtain rfl := apply_eq_of_mem hri hδR
      exact ⟨_, hau, a, hH.subset (hgm.mp ha), rfl⟩
    · rintro u - u' - z - ⟨a, -, rfl⟩ ⟨a', -, he⟩
      exact (ZFSet.pair_inj.mp he).2
  have hei' := isFunction_of_isFunc hef'
  have hval {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In K.carrier) (u : ZFSet.{u}) :
      u ∈ apply e' δ ↔ u ∈ finSeqs X ∧ ∃ a ∈ H, ZFSet.pair a u ∈ apply r δ := by
    have hm := pair_apply_mem hei' ((dom_eq_of_isFunc hef').symm ▸ hδ)
    have hsub := ((mem_cntSubsetsIn hFN).mp (ZFSet.pair_mem_prod.mp (hef'.1 hm)).2).2.1
    refine ⟨fun hu ↦ ?_, fun ⟨hu, a, ha, h⟩ ↦ ?_⟩
    · obtain ⟨a, ha, R, -, hδR, hau⟩ := (hes' δ hδ u (hsub hu)).mp hu
      obtain rfl := apply_eq_of_mem hri hδR
      exact ⟨hsub hu, a, hgm.mp ha, hau⟩
    · exact (hes' δ hδ u hu).mpr ⟨a, hgm.mpr ha, _,
        (ZFSet.pair_mem_prod.mp (hrf.1 (hrm hδ))).2, hrm hδ, h⟩
  have hsurj : ∀ W ∈ cntSubsetsIn N (finSeqs X), ∃ δ ∈ aleph1In N, apply e' δ = W := by
    intro W hW
    obtain ⟨hWN, hWs', hWc⟩ := (mem_cntSubsetsIn hFN).mp hW
    obtain ⟨R, hR, hRs, hRc, hRW⟩ := exists_countable_name hTc hH hF hWN hWs' hWc
    obtain ⟨δ, hδ, hδR⟩ := hrs R ((mem_cntSubsetsIn hZ).mpr ⟨hR, hRs, hRc⟩)
    refine ⟨δ, h1.symm ▸ hδ, ZFSet.ext fun u ↦ ?_⟩
    rw [hval hδ, hδR, ← hRW]
    exact and_iff_right_of_imp fun h ↦ hWs' h
  have havoid : ∀ α ∈ aleph1In N, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
      ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
      ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
        ¬ oca_badSlicePred X B (apply e' δ) n k z V (apply y α) := by
    intro α hα δ hδ n hn k hk z hz hzf V hV hVf hbad
    rw [h1] at hα
    have hδO := isOrdinal_aleph1In.isTransitive _ hα hδ
    have hαK := trans hO hα
    have hyα := pair_apply_mem (isFunction_of_isFunc hyi.1)
      ((dom_eq_of_isFunc hyi.1).symm ▸ hα)
    have hyX := (ZFSet.pair_mem_prod.mp (hyi.1.1 hyα)).2
    have hran : ran (restrict y α) ⊆ X := fun x hx ↦ by
      obtain ⟨β, hβ⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hyi.1.1 (pair_mem_restrict.mp hβ).1)).2
    have hzX : ZFSet.IsFunc k X z := ⟨fun p hp ↦ by
      obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hzf.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hran hx⟩, hzf.2⟩
    have hkω : k ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ hn hk
    have hzK := trans hF (mem_finSeqs.mpr ⟨k, hkω, hzX⟩)
    have hVK := trans (finSeqs_mem_of_mem (M := K.carrier)
      (finSeqs_mem_of_mem omega_mem)) hV
    obtain ⟨p, hp, hbad⟩ := exists_bad_shadow hH hX hB (trans hX hyX) (hrC hδO).1 (hval hδO) hn hk
      hVK hzK hVf hzX hbad
    rcases hrOk δ hδO with h | h
    · obtain ⟨u, hu, -⟩ := hbad.1 ∅ empty_mem_finSeqs_omega (ZFSet.empty_subset _)
      obtain ⟨-, a, -, ha, -⟩ := ZFSet.mem_sep.mp hu
      exact ZFSet.notMem_empty _ (h ▸ ha)
    · obtain ⟨δ', hδ', W, hW, hδW, hWu⟩ := h p (hH.subset hp)
      have hWe := (apply_eq_of_mem hei hδW).trans (hWs hW hWu)
      exact hya α hα δ' ((isOrdinal_aleph1In.mem hα).isTransitive _ hδ hδ') n hn k hk z hz hzf V hV
        hVf (hWe.symm ▸ hbad)
  have hXN : X ⊆ omegaFunsIn N := fun x hx ↦ by
    obtain ⟨h2, h3⟩ := (mem_omegaFunsIn (M := K.carrier)).mp (hXs hx)
    exact (mem_omegaFunsIn (M := N)).mpr ⟨hs h2, h3⟩
  obtain ⟨Q', hQP', hQl', hQc'⟩ := oca_ch_Qbase_poset (M := N) (eW := e') (hs hX) (hs hB) (hs hy)
    hXN hsymm (h1.symm ▸ hyi) hsurj havoid
  -- a set without uncountable antichains for one order has none for the other
  intro A hA hAQ hanti
  have hPe : Q'.P = Q.P := by
    rw [hQP', hQP, oca_nsvFinSubsetsIn_eq (fun _ h ↦ hs h) h1]
  have hle : Q'.le = Q.le := by
    rw [hQl₀, ← hPe, hQP']
    exact hQl'
  refine hQc' A hA ⟨hPe.symm ▸ hAQ, fun p hp q hq hne ⟨t, ht, h2, h3⟩ ↦
    hanti p hp q hq hne ⟨t, hPe ▸ ht, ?_, ?_⟩⟩
  · exact hle.subset h2
  · exact hle.subset h3

end TopologyByExample.Forcing.KeptPair
