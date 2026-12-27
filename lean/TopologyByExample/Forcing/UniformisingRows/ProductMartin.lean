/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer024
public import TopologyByExample.Forcing.UniformisingRows.CodedMartin
public import TopologyByExample.Forcing.UniformisingRows.ProductClass
public import TopologyByExample.Forcing.UniformisingRows.ProductStages
import TopologyByExample.Forcing.Boolean.ChainCondition
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.HechlerSouslin.Stages
import TopologyByExample.Forcing.QSetIteration.Apply
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.UniformisingRows.CodedPosets

/-!
# A forcing axiom for coded posets with a ccc product

Let `V` be an inner model of `N` with the same `ω₁`, and let `T` be a poset of `V` which is ccc in
`N`. We consider the forcing axiom for `ℵ₁` dense sets and all posets of `N` which are reducts of
posets of size `ℵ₁` in `V` and whose product with `T` is ccc.

* `exists_productNice`: the copies on `ω₁` of these posets belong to the class `ProductNice`.
* `ProductMartin`: the axiom, optionally with the posets which settle all questions in a set `I`.
* `ProductMartin.codedMartin`: it implies the axiom for reducts of `σ`-centred posets of `V`.
* `ProductMartin.not_existsBinarySouslinTreeIn`: with the settling posets there are no Souslin
  trees, provided that their products with `T` are ccc.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

/-- Two notions of `σ`-centred posets agree. -/
theorem nsvIsSigmaCentredIn.isSigmaCentredIn {Q : ForcingPoset N} (h : nsvIsSigmaCentredIn N Q) :
    IsSigmaCentredIn N Q := by
  obtain ⟨f, hf, hff, hfc⟩ := h
  exact isSigmaCentredIn_of_colours (M := N) Q Q.P_mem hf hff fun n hn A hA ↦
    hfc n hn A (nsvFinSubsetsIn_eq Q.P_mem ▸ hA)

/-- A reduct of a `σ`-centred poset is `σ`-centred. -/
theorem IsReduct.isSigmaCentredIn (hVN : V ⊆ N) {Q₀ : ForcingPoset V} {Q : ForcingPoset N}
    (h : IsReduct Q₀ Q) (hc : nsvIsSigmaCentredIn V Q₀) : nsvIsSigmaCentredIn N Q := by
  obtain ⟨f, hf, hff, hfc⟩ := hc
  refine ⟨restrict f Q.P, restrict_mem (hVN hf) Q.P_mem, ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩,
    fun n hn F hF hFn ↦ ?_⟩
  · obtain ⟨hz, p, hp, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, (ZFSet.pair_mem_prod.mp (hff.1 hz)).2⟩
  · obtain ⟨y, hy, hu⟩ := hff.2 p (h.subset hp)
    exact ⟨y, mem_restrict.mpr ⟨hy, p, hp, y, rfl⟩, fun y' hy' ↦ hu y' (mem_restrict.mp hy').1⟩
  · rw [nsvFinSubsetsIn_eq Q.P_mem, mem_finSubsetsIn_iff Q.P_mem] at hF
    exact h.exists_le (hfc n hn) hF.2 fun p hp ↦ ⟨hF.1 hp, (mem_restrict.mp (hFn p hp)).1⟩

/-- **Copies on `ω₁` belong to the class.** Let `π` be a map from `ω₁` onto a poset `Q` whose
product with `T` is ccc. If `Q` is a reduct of a poset of size `ℵ₁` in `V`, or if `Q` settles all
questions in `I`, then the relation on `ω₁` induced by `π` belongs to the class `ProductNice`. -/
theorem exists_productNice (hVN : V ⊆ N) {d : EscapeData.{u}} (hd : d.In N)
    (h1 : aleph1In N = aleph1In V) (hW : d.W = aleph1In N) {I : ZFSet.{u}} {s : Prop} (hI : I ∈ N)
    (T Q : ForcingPoset N) (hccc : HasCCC N (b3ProdPoset Q T))
    (hQ : (∃ Q₀ : ForcingPoset V, IsReduct Q₀ Q ∧ HasInjectionIn V Q₀.P (aleph1In V)) ∨
      (s ∧ SettlingPoset I Q)) {π l : ZFSet.{u}}
    (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In V) Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In V, apply π ξ = p) (hlN : l ∈ N)
    (hls : l ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
    (hl : ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    ∃ Y ∈ N, Y ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧
      ProductNice (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))) T.P T.le I s N
        (aleph1In V) l Y := by
  have hWV := aleph1In_mem (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hωW : ZFSet.omega ⊆ aleph1In V := omega_subset_aleph1In
  have h0 : ∅ ∈ aleph1In V := hωW ZFSet.omega_zero
  have hQc : HasCCC N Q := hasCCC_of_prod hccc
  have hdW : d.W = aleph1In V := hW.trans h1
  have hπP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : apply π ξ ∈ Q.P := apply_mem_codomain hπf hξ
  have hπp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem (isFunction_of_isFunc hπf) (dom_eq_of_isFunc hπf ▸ hξ)
  -- the product with `T`
  let L : ForcingPoset N :=
    { P := aleph1In V, le := l, one := ∅, P_mem := hVN hWV, le_mem := hlN, one_mem := empty_mem N
      one_mem_P := h0, le_subset := hls
      le_refl := fun ξ hξ ↦ (hl ξ hξ ξ hξ).mpr (Q.le_refl _ (hπP hξ))
      le_trans := fun {ξ η ζ} h h' ↦ by
        obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hls h)
        have hζ := (ZFSet.pair_mem_prod.mp (hls h')).2
        exact (hl ξ hξ ζ hζ).mpr (Q.le_trans ((hl ξ hξ η hη).mp h) ((hl η hη ζ hζ).mp h'))
      le_one := fun ξ hξ ↦ (hl ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (hπP hξ)) }
  have hcomp {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) (hη : η ∈ aleph1In V) :
      Q.Compat (apply π ξ) (apply π η) → L.Compat ξ η := by
    rintro ⟨q, hq, h1, h2⟩
    obtain ⟨ρ, hρ, rfl⟩ := hπs q hq
    exact ⟨ρ, hρ, (hl ρ hρ ξ hξ).mpr h1, (hl ρ hρ η hη).mpr h2⟩
  have hthin : ProductThin N (aleph1In V) l T.P T.le := by
    have hLP : L.P = aleph1In N := h1.symm
    have h := (productThin_iff (Q := L) (T := T) hLP).mpr ?_
    · rwa [h1] at h
    have hR : Definable2 N (fun x y ↦ ∃ ξ ∈ aleph1In V, ∃ q ∈ Q.P, ∃ a ∈ T.P,
        x = ZFSet.pair ξ a ∧ y = ZFSet.pair q a ∧ ZFSet.pair ξ q ∈ π) :=
      ((PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 2 0 3).and
        ((PureDelta0.isPair 1 0 4).and (PureDelta0.pair_mem 2 1 8)))))).toDefinable2 (M := N)
          [aleph1In V, Q.P, T.P, π] (by simp [hVN hWV, Q.P_mem, T.P_mem, hπ])).of_iff
            fun _ _ ↦ Iff.rfl
    refine HasCCC.of_relation hccc hR (fun x hx ↦ ?_) ?_
    · obtain ⟨ξ, hξ, a, ha, rfl⟩ := ZFSet.mem_prod.mp hx
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hπP hξ, ha⟩, ξ, hξ, _, hπP hξ, a, ha, rfl, rfl, hπp hξ⟩
    · rintro x - x' - y - y' - ⟨ξ, hξ, q, hq, a, ha, rfl, rfl, h⟩
        ⟨η, hη, q', hq', b, hb, rfl, rfl, h'⟩ hc
      obtain ⟨hc1, hc2⟩ := (b3ProdPoset_compat_iff hq ha hq' hb).mp hc
      have hf := isFunction_of_isFunc hπf
      rw [← apply_eq_of_mem hf h, ← apply_eq_of_mem hf h'] at hc1
      exact (b3ProdPoset_compat_iff (P := L) hξ ha hη hb).mpr ⟨hcomp hξ hη hc1, hc2⟩
  rcases hQ with ⟨Q₀, hred, i, hi, hii⟩ | ⟨hs, hS⟩
  · -- the preorder is bounded
    obtain ⟨R, -, hRs, hR, c, -, -, e, -, -, hbd, -⟩ := exists_pullback (d := d)
      (Fn := ∅) (I := ∅) (s := True) hd hW (fun A hA ↦ (ZFSet.notMem_empty _ hA).elim)
        (empty_mem N) Q hQc (.inr ⟨trivial, fun E _ _ p hp ↦
          ⟨p, Q.le_refl p hp, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩⟩) hπ (hdW ▸ hπf) hπ0
            (hdW ▸ hπs)
    rw [hdW] at hRs hR hbd
    obtain rfl : R = l := by
      ext z
      constructor
      · intro hz
        obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hRs hz)
        exact (hl ξ hξ η hη).mpr ((hR ξ hξ η hη).mp hz)
      · intro hz
        obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hls hz)
        exact (hR ξ hξ η hη).mpr ((hl ξ hξ η hη).mp hz)
    have hπ₀ : ZFSet.IsFunc (aleph1In V) Q₀.P π := ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hπf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hred.subset hb⟩, hπf.2⟩
    obtain ⟨e, he, hef, hei⟩ :=
      exists_comp (hVN hWV) (hVN Q₀.P_mem) hπ hπ₀ (hVN hWV) (hVN hi) hii.1
    obtain ⟨⟨r, hr, hrc⟩, -⟩ := exists_code_of_injection (f := ZFSet.prod Q₀.P {∅}) Q₀ hWV
      hω ZFSet.omega_zero
      hωW (prod_mem Q₀.P_mem (singleton_mem (empty_mem V))) ⟨fun z hz ↦ by
        obtain ⟨p, hp, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mp hn ▸ ZFSet.omega_zero⟩,
        fun p hp ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mpr rfl⟩, fun n hn ↦
          ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hn).2⟩⟩ hi hii
    refine ⟨e, he, hef.1, hbd, hthin, .inl ⟨hef, r, hr, fun ξ hξ η hη ↦ ?_⟩⟩
    have h := hrc _ (hred.subset (hπP hξ)) _ (hred.subset (hπP hη))
    rw [← hred.compat_iff (hπP hξ) (hπP hη)] at h
    refine Iff.trans ⟨?_, hcomp hξ hη⟩ (h.trans (exists_congr fun a ↦ and_congr_right fun _ ↦
      exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr (hei ξ hξ a).symm
        (and_congr (hei η hη b).symm Iff.rfl)))
    rintro ⟨ρ, hρ, h1, h2⟩
    exact ⟨_, hπP hρ, (hl ρ hρ ξ hξ).mp h1, (hl ρ hρ η hη).mp h2⟩
  · obtain ⟨Y, hY, hYs, hbd, h⟩ :=
      exists_codedNice hVN hd h1 hW hI Q hQc (.inr ⟨hs, hS⟩) hπ hπf hπ0 hπs hls hl
    exact ⟨Y, hY, hYs, hbd, hthin, h.imp_left fun h ↦ ⟨h.func, h.compat⟩⟩

/-- The forcing axiom in `N` for `ℵ₁` dense sets and reducts of posets of size `ℵ₁` in `V` whose
product with `T` is ccc. If `s` holds, then it also applies to the posets of size `ℵ₁` which
settle all questions in `I`, if their product with `T` is ccc. -/
structure ProductMartin (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N]
    (T : ForcingPoset V) (I : ZFSet.{u}) (s : Prop) : Prop where
  subset : V ⊆ N
  aleph1 : aleph1In N = aleph1In V
  thin : HasCCC N (T.lift subset)
  filter : ∀ Q : ForcingPoset N, HasInjectionIn N Q.P (aleph1In N) →
    HasCCC N (b3ProdPoset Q (T.lift subset)) →
    ((∃ Q₀ : ForcingPoset V, IsReduct Q₀ Q ∧ HasInjectionIn V Q₀.P (aleph1In V)) ∨
      (s ∧ SettlingPoset I Q)) →
    ∀ J ∈ N, HasInjectionIn N J (aleph1In N) → ∀ Δ ∈ N,
      (∀ j ∈ J, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ ZFSet.pair j q ∈ Δ) →
      ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
        ∀ j ∈ J, ∃ q ∈ H, ZFSet.pair j q ∈ Δ

namespace ProductMartin

variable {T : ForcingPoset V} {I : ZFSet.{u}} {s : Prop}

/-- The axiom for a definable family of dense sets. -/
theorem exists_filter (h : ProductMartin V N T I s) {Q : ForcingPoset N}
    (hQ : HasInjectionIn N Q.P (aleph1In N)) (hccc : HasCCC N (b3ProdPoset Q (T.lift h.subset)))
    (hc : (∃ Q₀ : ForcingPoset V, IsReduct Q₀ Q ∧ HasInjectionIn V Q₀.P (aleph1In V)) ∨
      (s ∧ SettlingPoset I Q))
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

/-- The axiom for a `σ`-centred reduct. -/
theorem exists_filter_centred (h : ProductMartin V N T I s) {Q₀ : ForcingPoset V}
    {Q : ForcingPoset N} (hr : IsReduct Q₀ Q) (hi : HasInjectionIn V Q₀.P (aleph1In V))
    (hc : nsvIsSigmaCentredIn N Q)
    {J : ZFSet.{u}} (hJ : J ∈ N) (hJi : HasInjectionIn N J (aleph1In N))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hdense : ∀ j ∈ J, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ R j q) :
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ j ∈ J, ∃ q ∈ H, R j q :=
  h.exists_filter (hasInjectionIn_trans Q.P_mem (h.subset Q₀.P_mem) aleph1In_mem
    (hasInjectionIn_of_subset Q.P_mem hr.subset) (h.aleph1 ▸ hi.in_larger_model h.subset))
      (b3_prod_hasCCC_of_sigmaCentred _ _ hc.isSigmaCentredIn h.thin) (.inl ⟨Q₀, hr, hi⟩) hJ hJi hR
        hdense

/-- The axiom applies to all reducts of `σ`-centred posets of size `ℵ₁` in `V`. -/
theorem codedMartin (h : ProductMartin V N T I s) : CodedMartin V N I False where
  subset := h.subset
  aleph1 := h.aleph1
  filter Q hQ _ hc := by
    obtain ⟨Q₀, hr, hi, hc⟩ := hc.resolve_right fun h ↦ h.1
    exact h.filter Q hQ (b3_prod_hasCCC_of_sigmaCentred _ _
      (hr.isSigmaCentredIn h.subset hc).isSigmaCentredIn h.thin) (.inl ⟨Q₀, hr, hi⟩)

/-- If settling posets are used and the products of Souslin trees with `T` are ccc, then there are
no Souslin trees. -/
theorem not_existsBinarySouslinTreeIn (h : ProductMartin V N T I s) (hs : s) (hI : I ∈ N)
    (hIc : IsCountableIn N I) (hT : ∀ S, ∀ hS : S ∈ N, ∀ hST : IsBinarySouslinTreeIn N S,
      HasCCC N (b3ProdPoset (b3SouslinTreePoset S hS hST) (T.lift h.subset))) :
    ¬ ExistsBinarySouslinTreeIn N := by
  rintro ⟨S, hS, hST⟩
  have h1 := aleph1In_mem (M := N)
  have hle {s t : ZFSet.{u}} : (b3SouslinTreePoset S hS hST).Le s t ↔ s ∈ S ∧ t ∈ S ∧ t ⊆ s :=
    b3SouslinTreePoset_le_iff hS hST
  have hR : Definable2 N (fun α t ↦ α ∈ dom t) :=
    ((PureDelta0.mem_dom 0 1).toDefinable2 (M := N) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := h.exists_filter (Q := b3SouslinTreePoset S hS hST)
    (souslinTree_empty_and_inj hS hST).2 (hT S hS hST)
    (.inr ⟨hs, souslinTree_settling hS hST hI hIc⟩) h1 (hasInjectionIn_of_subset h1 fun _ h ↦ h)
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
  refine souslinTree_no_filter hS hST hH hHP (fun s hs t ht ↦ ?_) hHm
  obtain ⟨r, hr, h, h'⟩ := hHd s hs t ht
  exact ⟨r, hr, (hle.mp h).2.2, (hle.mp h').2.2⟩

end ProductMartin

/-- A Souslin tree of `V` whose poset is ccc in a larger model with the same `ω₁` is a Souslin tree
of the larger model. -/
theorem isBinarySouslinTreeIn_of_hasCCC (hVN : V ⊆ N) (h1 : aleph1In N = aleph1In V) {S : ZFSet.{u}}
    (hS : S ∈ V) (hST : IsBinarySouslinTreeIn V S)
    (hc : HasCCC N ((b3SouslinTreePoset S hS hST).lift hVN)) : IsBinarySouslinTreeIn N S := by
  rw [SouslinPair.isBinarySouslinTreeIn_iff] at hST ⊢
  rw [h1]
  -- two members of `S` below a common member are comparable
  have key {r s t α β γ : ZFSet.{u}} (hr : SouslinPair.Bin γ r) (hs : SouslinPair.Bin α s)
      (ht : SouslinPair.Bin β t) (hsr : s ⊆ r) (htr : t ⊆ r) (h : α ⊆ β) : s ⊆ t := fun z hz ↦ by
    obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
    obtain ⟨b', hb', -⟩ := ht.2 a (h ha)
    obtain rfl := (isFunction_of_isFunc hr).2 _ _ _ (hsr hz) (htr hb')
    exact hb'
  refine ⟨hST.1, fun A hA hAS hanti ↦ hc A hA ⟨hAS, fun s hs t ht hne hst ↦ ?_⟩⟩
  obtain ⟨r, hr, h, h'⟩ := hst
  have hle {s t : ZFSet.{u}} := b3SouslinTreePoset_le_iff (s := s) (t := t) hS
    (SouslinPair.isBinarySouslinTreeIn_iff.mpr hST)
  have hsr := (hle.mp h).2.2
  have htr := (hle.mp h').2.2
  obtain ⟨α, hα, hαs⟩ := hST.1.1 s (hAS hs)
  obtain ⟨β, hβ, hβt⟩ := hST.1.1 t (hAS ht)
  obtain ⟨γ, -, hγr⟩ := hST.1.1 r hr
  have hαo := isOrdinal_aleph1In.mem hα
  have hβo := isOrdinal_aleph1In.mem hβ
  rcases ZFSet.IsOrdinal.mem_trichotomous hαo hβo with h | rfl | h
  · exact hanti s hs t ht hne (key hγr hαs hβt hsr htr (hβo.isTransitive _ h))
  · exact hanti s hs t ht hne (key hγr hαs hβt hsr htr fun _ h ↦ h)
  · exact hanti t ht s hs hne.symm (key hγr hβt hαs htr hsr (hαo.isTransitive _ h))

end TopologyByExample.Forcing
