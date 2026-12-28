/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.UniformisingRows.CodedPosets
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.QSetIteration.Model

/-!
# Consequences of a forcing axiom for reducts of posets of an inner model

Let `V` be an inner model of `N` with the same `ω₁`. We consider the forcing axiom for `ℵ₁` dense
sets and all posets of `N` which are reducts of `σ`-centred posets of size `ℵ₁` in `V`.

* `CodedMartin`: the axiom, optionally with the posets which settle all questions in a set `I`.
* `CodedMartin.not_meagreCoveringEqAleph1In`: it implies `cov(ℳ) > ℵ₁`.
* `CodedMartin.isQSetIn`: sets of `ℵ₁` reals which belong to `V` are `Q`-sets.
* `CodedMartin.not_existsBinarySouslinTreeIn`: with the settling posets there are no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The forcing axiom in `N` for `ℵ₁` dense sets and reducts of `σ`-centred posets of size `ℵ₁` in
`V`. If `s` holds, then it also applies to the ccc posets of size `ℵ₁` which settle all questions in
`I`. A set `Δ` of pairs gives a family of dense sets with indices in `J`. -/
structure CodedMartin (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N]
    (I : ZFSet.{u}) (s : Prop) : Prop where
  subset : V ⊆ N
  aleph1 : aleph1In N = aleph1In V
  filter : ∀ Q : ForcingPoset N, HasInjectionIn N Q.P (aleph1In N) → HasCCC N Q →
    ((∃ Q₀ : ForcingPoset V, IsReduct Q₀ Q ∧ HasInjectionIn V Q₀.P (aleph1In V) ∧
      IsSigmaCentredIn V Q₀) ∨ (s ∧ SettlingPoset I Q)) →
    ∀ J ∈ N, HasInjectionIn N J (aleph1In N) → ∀ Δ ∈ N,
      (∀ j ∈ J, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ ZFSet.pair j q ∈ Δ) →
      ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
        ∀ j ∈ J, ∃ q ∈ H, ZFSet.pair j q ∈ Δ

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {I : ZFSet.{u}} {s : Prop}

/-- The axiom for a definable family of dense sets. -/
theorem CodedMartin.exists_filter (h : CodedMartin V N I s) {Q : ForcingPoset N}
    (hQ : HasInjectionIn N Q.P (aleph1In N)) (hccc : HasCCC N Q)
    (hc : (∃ Q₀ : ForcingPoset V, IsReduct Q₀ Q ∧ HasInjectionIn V Q₀.P (aleph1In V) ∧
      IsSigmaCentredIn V Q₀) ∨ (s ∧ SettlingPoset I Q))
    {J : ZFSet.{u}} (hJ : J ∈ N) (hJi : HasInjectionIn N J (aleph1In N))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hdense : ∀ j ∈ J, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ R j q) :
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ j ∈ J, ∃ q ∈ H, R j q := by
  obtain ⟨H, hH, h1, h2, h3, h4, h5⟩ := h.filter Q hQ hccc hc J hJ hJi _
    (pairSep_mem hR hJ Q.P_mem) fun j hj p hp ↦ by
      obtain ⟨q, hq, hjq⟩ := hdense j hj p hp
      exact ⟨q, hq, ZFSet.mem_pairSep.mpr ⟨j, hj, q, hq.mem_left, rfl, hjq⟩⟩
  refine ⟨H, hH, h1, h2, h3, h4, fun j hj ↦ ?_⟩
  obtain ⟨q, hq, hjq⟩ := h5 j hj
  obtain ⟨a, -, b, -, he, hR⟩ := ZFSet.mem_pairSep.mp hjq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨q, hq, hR⟩

/-- The axiom for a reduct and a definable family of dense sets. -/
theorem CodedMartin.exists_filter_reduct (h : CodedMartin V N I s) {Q₀ : ForcingPoset V}
    {Q : ForcingPoset N} (hr : IsReduct Q₀ Q) (hi : HasInjectionIn V Q₀.P (aleph1In V))
    (hc : IsSigmaCentredIn V Q₀)
    {J : ZFSet.{u}} (hJ : J ∈ N) (hJi : HasInjectionIn N J (aleph1In N))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hdense : ∀ j ∈ J, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ R j q) :
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ j ∈ J, ∃ q ∈ H, R j q :=
  h.exists_filter (hasInjectionIn_trans Q.P_mem (h.subset Q₀.P_mem) aleph1In_mem
    (hasInjectionIn_of_subset Q.P_mem hr.subset) (h.aleph1 ▸ hi.in_larger_model h.subset))
      (isSigmaCentredIn_implies_hasCCC Q (hr.isSigmaCentredIn h.subset hc)) (.inl ⟨Q₀, hr, hi, hc⟩)
      hJ hJi hR hdense

/-- The axiom implies `cov(ℳ) > ℵ₁`. -/
theorem CodedMartin.not_meagreCoveringEqAleph1In (h : CodedMartin V N I s) :
    ¬ MeagreCoveringEqAleph1In N := by
  rintro ⟨ℱ, hℱ, hℱi, hℱn, hℱc⟩
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hr : IsReduct (cohenOnePoset V) (cohenOnePoset N) := ⟨fun _ h ↦ h, fun _ _ h ↦ h,
    fun r hr ↦ ⟨r, hr, fun _ _ h ↦ h⟩⟩
  have hR : Definable2 N (fun j t ↦ (j ∈ ZFSet.omega → j ∈ dom t) ∧ (j ∈ ℱ → t ∉ j)) :=
    ((((PureDelta0.mem 0 2).imp (PureDelta0.mem_dom 0 1)).and ((PureDelta0.mem 0 3).imp
      (PureDelta0.mem 1 0).not)).toDefinable2 (M := N) [ZFSet.omega, ℱ]
        (by simp [hω, hℱ])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := h.exists_filter_reduct hr
    (hasInjectionIn_trans (cohenOnePoset V).P_mem hωV aleph1In_mem isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset hωV omega_subset_aleph1In))
    (isSigmaCentredIn_of_isCountableIn _ isCountableIn_rndBinSeqs)
    (union_mem hℱ hω) (hasInjectionIn_union_aleph1 hℱ hω hℱi
      (hasInjectionIn_of_subset hω omega_subset_aleph1In)) hR fun j hj p hp ↦ by
    have hp : p ∈ rndBinSeqs.{u} := hp
    obtain ⟨q, hq, hpq, hjq⟩ : ∃ q ∈ rndBinSeqs.{u}, p ⊆ q ∧ (j ∈ ZFSet.omega → j ∈ dom q) := by
      by_cases hjω : j ∈ ZFSet.omega
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hjω
        obtain ⟨t, ht, hpt, hd, -⟩ := extend_const_mem_rndBinSeqs hp zero_mem_two (n + 1)
        exact ⟨t, ht, hpt, fun _ ↦ hd (zfNat_mem_iff.mpr n.lt_succ_self)⟩
      · exact ⟨p, hp, fun _ h ↦ h, fun h ↦ (hjω h).elim⟩
    obtain ⟨t, ht, hqt, hjt⟩ : ∃ t ∈ rndBinSeqs.{u}, q ⊆ t ∧ (j ∈ ℱ → t ∉ j) := by
      by_cases hjℱ : j ∈ ℱ
      · obtain ⟨t, ht, hqt, h⟩ := (hℱn j hjℱ).2 q hq
        exact ⟨t, ht, hqt, fun _ ↦ h⟩
      · exact ⟨q, hq, fun _ h ↦ h, fun h ↦ (hjℱ h).elim⟩
    exact ⟨t, cohenOnePoset_le_iff.mpr ⟨ht, hp, fun _ h ↦ hqt (hpq h)⟩, fun hj ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp (hjq hj)
      exact mem_dom.mpr ⟨b, hqt hb⟩, hjt⟩
  have hHB : H ⊆ rndBinSeqs.{u} := hHP
  have hx : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) (ZFSet.sUnion H) := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨t, ht, hzt⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp (hHB ht)
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hzt)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hm ha, hb⟩
    · obtain ⟨t, ht, htn, -⟩ := hHm n (ZFSet.mem_union.mpr (.inr hn))
      obtain ⟨b, hb⟩ := mem_dom.mp (htn hn)
      refine ⟨b, ZFSet.mem_sUnion.mpr ⟨t, ht, hb⟩, fun b' hb' ↦ ?_⟩
      obtain ⟨t', ht', hb'⟩ := ZFSet.mem_sUnion.mp hb'
      obtain ⟨r, hr, h1, h2⟩ := hHd t ht t' ht'
      obtain ⟨_, _, hrf⟩ := mem_finSeqs.mp (hHB hr)
      exact (isFunction_of_isFunc hrf).2 n b' b ((cohenOnePoset_le_iff.mp h2).2.2 hb')
        ((cohenOnePoset_le_iff.mp h1).2.2 hb)
  obtain ⟨T, hT, hxT⟩ := hℱc _ (mem_cantorRealsIn.mpr ⟨sUnion_mem hH, hx⟩)
  obtain ⟨t, ht, -, htT⟩ := hHm T (ZFSet.mem_union.mpr (.inl hT))
  exact htT hT (hxT t (hHP ht) fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨t, ht, hz⟩)

/-- If settling posets are used, then there are no Souslin trees. -/
theorem CodedMartin.not_existsBinarySouslinTreeIn (h : CodedMartin V N I s) (hs : s) (hI : I ∈ N)
    (hIc : IsCountableIn N I) : ¬ ExistsBinarySouslinTreeIn N := by
  rintro ⟨T, hT, hST⟩
  have h1 := aleph1In_mem (M := N)
  have hle {s t : ZFSet.{u}} : (souslinTreePoset T hT hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
    souslinTreePoset_le_iff hT hST
  have hR : Definable2 N (fun α t ↦ α ∈ dom t) :=
    ((PureDelta0.mem_dom 0 1).toDefinable2 (M := N) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := h.exists_filter (Q := souslinTreePoset T hT hST)
    (souslinTree_empty_and_inj hT hST).2 (souslinTreePoset_hasCCC T hT hST)
    (.inr ⟨hs, settlingPoset_souslinTree hT hST hI hIc⟩) h1 (hasInjectionIn_of_subset h1 fun _ h ↦
    h)
    hR fun α hα t ht ↦ by
      have hα1 := isLimitOrdinal_aleph1In.2.2 α hα
      obtain ⟨γ, hγ, htf⟩ := hST.1 t ht
      obtain ⟨β, hβ, hαβ, hγβ⟩ : ∃ β ∈ aleph1In N, α ∈ β ∧ γ ⊆ β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
          (isOrdinal_aleph1In.mem hγ) with h | h | h
        · exact ⟨γ, hγ, (isOrdinal_aleph1In.mem hγ).isTransitive _ h (ZFSet.mem_insert _ _),
            fun _ h ↦ h⟩
        · exact ⟨γ, hγ, h ▸ ZFSet.mem_insert _ _, fun _ h ↦ h⟩
        · exact ⟨_, hα1, ZFSet.mem_insert _ _, (isOrdinal_aleph1In.mem hα1).isTransitive _ h⟩
      obtain ⟨r, hr, hrd, htr⟩ := hST.2.2.2.2.1 t ht β hβ (dom_eq_of_isFunc htf ▸ hγβ)
      exact ⟨r, hle.mpr ⟨hr, ht, htr⟩, hrd ▸ hαβ⟩
  refine souslinTree_no_filter hT hST hH hHP (fun s hs t ht ↦ ?_) hHm
  obtain ⟨r, hr, h, h'⟩ := hHd s hs t ht
  exact ⟨r, hr, (hle.mp h).2.2, (hle.mp h').2.2⟩

/-- The poset which separates subsets of `X` is `σ`-centred. -/
private theorem isSigmaCentredIn_sepPoset {X : ZFSet.{u}} (hX : X ∈ V) :
    IsSigmaCentredIn V (sepPoset V X hX) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hWS := prod_mem hω (rndBinSeqs_mem (M := V))
  have hWX := prod_mem hω hX
  have hB := sepB_mem hX
  refine isSigmaCentredIn_of_directed_stems (sepA_mem (N := V))
    (hasInjectionIn_finSubsetsIn hWS hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_prod hω rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs))
    (R := fun a p ↦ ∃ E ∈ sepB V X, p = ZFSet.pair a E) (by zfdef) (fun p hp ↦ ?_) ?_
  · obtain ⟨a, ha, E, hE, rfl, -⟩ := exists_of_mem_sepP hp
    exact ⟨a, ha, E, hE, rfl⟩
  · rintro a ha _ hp _ hq ⟨E, hE, rfl⟩ ⟨D, hD, rfl⟩
    obtain ⟨-, -, h1⟩ := mem_sepP.mp hp
    obtain ⟨-, -, h2⟩ := mem_sepP.mp hq
    rw [mem_finSubsetsIn_iff hWX] at hE hD
    have hED : E ∪ D ∈ sepB V X := (mem_finSubsetsIn_iff hWX).mpr
      ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (@hE.1 z) (@hD.1 z), finite_union hE.2 hD.2⟩
    have hr : ZFSet.pair a (E ∪ D) ∈ sepP V X := mem_sepP.mpr ⟨ha, hED, fun n hn s hs hns x hx ↦
      (ZFSet.mem_union.mp hx).elim (h1 n hn s hs hns x) (h2 n hn s hs hns x)⟩
    exact ⟨_, hr, ⟨_, hED, rfl⟩,
      sepLe_iff.mpr ⟨hr, hp, subset_rfl, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      sepLe_iff.mpr ⟨hr, hq, subset_rfl, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- The poset for a subset is a reduct of the poset for the whole set. -/
private theorem isReduct_sepPoset {X Y : ZFSet.{u}} (hX : X ∈ V) (hY : Y ∈ N)
    (hYX : Y ⊆ X) : IsReduct (sepPoset V X hX) (sepPoset N Y hY) := by
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hWX := prod_mem hωV hX
  have hWY := prod_mem hω hY
  have hA : sepA N = sepA V := ZFSet.ext fun a ↦ by
    rw [mem_finSubsetsIn_iff (prod_mem hω rndBinSeqs_mem),
      mem_finSubsetsIn_iff (prod_mem hωV rndBinSeqs_mem)]
  have hsub : sepP N Y ⊆ sepP V X := fun p hp ↦ by
    obtain ⟨a, ha, E, hE, rfl, h⟩ := exists_of_mem_sepP hp
    obtain ⟨hE1, hE2⟩ := (mem_finSubsetsIn_iff hWY).mp hE
    refine mem_sepP.mpr ⟨hA ▸ ha, (mem_finSubsetsIn_iff hWX).mpr ⟨fun z hz ↦ ?_, hE2⟩, h⟩
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hE1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hYX hx⟩
  refine ⟨hsub, fun p q hpq ↦ ?_, fun r hr ↦ ?_⟩
  · obtain ⟨a, -, E, -, rfl, -⟩ := exists_of_mem_sepP hpq.mem_left
    obtain ⟨b, -, D, -, rfl, -⟩ := exists_of_mem_sepP hpq.mem_right
    obtain ⟨h1, h2, h⟩ := sepLe_iff.mp hpq
    exact sepLe_iff.mpr ⟨hsub h1, hsub h2, h⟩
  · obtain ⟨a, ha, E, hE, rfl, h⟩ := exists_of_mem_sepP hr
    have hEf := ((mem_finSubsetsIn_iff hWX).mp hE).2
    have hr' : ZFSet.pair a (ZFSet.sep (· ∈ E) (ZFSet.prod ZFSet.omega Y)) ∈ sepP N Y :=
      mem_sepP.mpr ⟨hA.symm ▸ ha, (mem_finSubsetsIn_iff hWY).mpr ⟨ZFSet.sep_subset,
        hEf.subset fun z hz ↦ (ZFSet.mem_sep.mp hz).2⟩,
          fun n hn t ht hnt x hx ↦ h n hn t ht hnt x (ZFSet.mem_sep.mp hx).2⟩
    refine ⟨_, hr', fun p hp hrp ↦ ?_⟩
    obtain ⟨b, -, D, hD, rfl, -⟩ := exists_of_mem_sepP hp
    obtain ⟨-, -, h1, h2⟩ := sepLe_iff.mp hrp
    exact sepLe_iff.mpr ⟨hr', hp, h1, fun z hz ↦
      ZFSet.mem_sep.mpr ⟨((mem_finSubsetsIn_iff hWY).mp hD).1 hz, h2 hz⟩⟩

private theorem definable2_pair_mem {Δ : ZFSet.{u}} (hΔ : Δ ∈ N) :
    Definable2 N (fun j q ↦ ZFSet.pair j q ∈ Δ) :=
  ((PureDelta0.pair_mem 0 1 2).toDefinable2 (M := N) [Δ] (by simp [hΔ])).of_iff fun _ _ ↦ Iff.rfl

/-- A set of at most `ℵ₁` reals in `V` is a `Q`-set in `N`. -/
theorem CodedMartin.isQSetIn (h : CodedMartin V N I s) {X : ZFSet.{u}} (hX : X ∈ V)
    (hXC : X ⊆ cantorRealsIn V) (hX1 : HasInjectionIn V X (aleph1In V)) : IsQSetIn N X := by
  have hXC' : X ⊆ cantorRealsIn N := fun x hx ↦
    let h' := mem_cantorRealsIn.mp (hXC hx); mem_cantorRealsIn.mpr ⟨h.subset h'.1, h'.2⟩
  refine ⟨hXC', fun Y hY hYX ↦ ?_⟩
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 := aleph1In_mem (M := V)
  have h1c := isCardinalIn_aleph1In (M := V)
  have hω1 : ZFSet.omega ⊆ aleph1In V := omega_subset_aleph1In
  have hω1i := hasInjectionIn_of_subset hωV hω1
  have hXN := h.subset hX
  have hP : HasInjectionIn V (sepPoset V X hX).P (aleph1In V) :=
    hasInjectionIn_trans (sepP_mem hX) (prod_mem sepA_mem (sepB_mem hX)) h1
      (hasInjectionIn_of_subset (sepP_mem hX) fun z hz ↦ by
        obtain ⟨a, ha, E, hE, rfl, -⟩ := exists_of_mem_sepP hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hE⟩)
      (hasInjectionIn_prod_of_bounds h1 h1c hω1 sepA_mem (sepB_mem hX)
        (hasInjectionIn_finSubsetsIn (prod_mem hωV rndBinSeqs_mem) h1 h1c hω1
          (hasInjectionIn_prod_of_bounds h1 h1c hω1 hωV rndBinSeqs_mem hω1i
            (hasInjectionIn_trans rndBinSeqs_mem hωV h1 isCountableIn_rndBinSeqs hω1i)))
        (hasInjectionIn_finSubsetsIn (prod_mem hωV hX) h1 h1c hω1
          (hasInjectionIn_prod_of_bounds h1 h1c hω1 hωV hX hω1i hX1)))
  have hWX1 := (hasInjectionIn_prod_of_bounds h1 h1c hω1 hωV hX hω1i hX1).in_larger_model h.subset
  have hJP := prod_mem (prod_mem hω hXN) (sepP_mem hY)
  have hΔ := sep_mem_of_definable (definable1_sepDense hXN hY) hJP
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := h.exists_filter_reduct
    (R := fun j q ↦ ZFSet.pair j q ∈ ZFSet.sep (SepDense X Y (sepA N) (sepB N Y) (sepP N Y))
      (ZFSet.prod (ZFSet.prod ZFSet.omega X) (sepP N Y))) (isReduct_sepPoset hX hY hYX) hP
        (isSigmaCentredIn_sepPoset hX) (prod_mem hω hXN)
    (h.aleph1 ▸ hWX1) (definable2_pair_mem hΔ) (by
        intro j hj p hp
        obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp hj
        obtain ⟨q, hq, h⟩ := exists_sepDense hY hYX hXC' hn hx hp
        exact ⟨q, hq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hq.mem_left⟩, h⟩⟩)
  refine exists_closed_sets hY hH hHP hHd fun n hn x hx ↦ ?_
  obtain ⟨q, hq, h⟩ := hHm _ (ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩)
  exact ⟨q, hq, (ZFSet.mem_sep.mp h).2⟩

end TopologyByExample.Forcing
