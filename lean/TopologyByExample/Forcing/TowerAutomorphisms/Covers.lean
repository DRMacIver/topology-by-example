/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Limit
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TowerAutomorphisms.Amalgam
import TopologyByExample.Forcing.TowerAutomorphisms.Dense
import TopologyByExample.Forcing.TowerAutomorphisms.Extend
import TopologyByExample.Forcing.TowerAutomorphisms.Good
import TopologyByExample.Forcing.TowerAutomorphisms.Names

/-!
# Cluster points of sequences of conditions of the iteration of tower forcings

Let `A` be a set of normal conditions of the stage `η + 1` with the same last stem, such that any
two of their supports have only `η` and coordinates below `β` in common, where `β` is `0` or the
successor of a common member of the supports. Consider a sequence `p_j` of members of `A` in the
extension by the stage `β`, whose restrictions to `β` are in the generic filter. Suppose that for
each `i ∈ e` almost all `p_j` force that `i` belongs to a certain set. Then below each member `p` of
`A` whose restriction is in the generic filter some condition forces that `e` is a subset of this
set.

If `p_j = a` for almost all `j` along an ultrafilter, then a common extension of `a` and `p` is as
required. Otherwise the condition is `p` with the limits of the promises of the `p_j` with levels
below `β` as additional promises of level `μ`, where `β = μ + 1`. Each condition `r` below it is
compatible with some `p_j` for a large `j`: the supports of `r` and `p_j` have only `η` and
coordinates below `β` in common, and up to the height of `r` the promises of `p_j` agree with the
limits.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel IndependentSplitting

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}} {β η A T e f : ZFSet.{u}}
  {k : ℕ}

/-- The condition `q` forces the members of `e` into the set given by the table `T`. -/
@[expose] def Covers (P : ForcingPoset N.carrier) (T e q : ZFSet.{u}) : Prop :=
  ∀ i ∈ e, ∀ s ∈ P.P, P.Le s q → ∃ s' ∈ P.P, P.Le s' s ∧ ZFSet.pair s' i ∈ T

private theorem succ_inj {x y : ZFSet.{u}} (h : insert x x = insert y y) : x = y := by
  by_contra hne
  have h1 := (ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert x x)).resolve_left hne
  have h2 := (ZFSet.mem_insert_iff.mp (h.symm ▸ ZFSet.mem_insert y y)).resolve_left (Ne.symm hne)
  exact ZFSet.mem_asymm h1 h2

section

variable (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier)
  (hβ : B.Index β) (hβη : β ⊆ η)

include ok ht hη hβ hβη

/-- The condition `r` is compatible with `p` if the promises of `p` with levels below `β` agree up
to the height of `r` with promises of level `μ` kept by the last stem of `r`. -/
private theorem exists_common_below {p q r E L L' Lr : ZFSet.{u}} {n : ℕ}
    (hβ0 : β = ∅ ∨ ∃ μ, β = insert μ μ ∧ μ ∈ dom p ∧ μ ∈ dom r)
    (hK : IsGeneric (B.poset hβ) K)
    (hp : p ∈ fsDomain N.carrier (insert η η)) (hq : q ∈ fsDomain N.carrier (insert η η))
    (hr : r ∈ fsDomain N.carrier (insert η η)) (hnp : NormalAt D k L p) (hnq : NormalAt D k L' q)
    (hnr : NormalAt D n Lr r) (hηp : η ∈ dom p) (hηq : η ∈ dom q)
    (hst : D.st η (apply p η) = D.st η (apply q η)) (hrq : (B.poset (B.index_succ hη)).Le r q)
    (hpK : restrict p β ∈ K) (hrK : restrict r β ∈ K)
    (hcom : ∀ γ ∈ dom p, γ ∈ dom r → γ ∈ β ∨ γ = η) (hE : E ∈ D.X) (hEL : E ⊆ L')
    (hEβ : ∀ ζ ν, ZFSet.pair ζ ν ∈ E → β = insert ζ ζ)
    (hlim : ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ β → ∃ ζ' ν', ZFSet.pair ζ' ν' ∈ E ∧
      ∀ i < n, i ∈ ev K ν' ↔ i ∈ ev K ν) :
    ∃ t ∈ fsDomain N.carrier (insert η η), (B.poset (B.index_succ hη)).Le t p ∧
      (B.poset (B.index_succ hη)).Le t r := by
  have hα := B.index_succ hη
  have hηα : η ∈ insert η η := ZFSet.mem_insert _ _
  have hβα : β ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβη h)
  have hgα : ∀ γ ∈ insert η η, B.Good γ := fun γ hγ ↦ good ok ht (B.index_subset hα hγ)
  have hgβ : ∀ γ ∈ β, B.Good γ := fun γ hγ ↦ hgα γ (hβα hγ)
  have hηβ : η ∉ β := fun h ↦ ZFSet.mem_irrefl _ (hβη h)
  have hηr : η ∈ dom r := dom_of_le hα hrq hηq
  have hq0 : restrict q (insert η η) = q := restrict_of_mem hα hq fun _ h ↦ h
  -- a normal condition in the filter which decides the promises
  obtain ⟨u, hu, huv⟩ := exists_agree ok hβ hK hE n
  obtain ⟨u', hu', huv'⟩ := exists_agree ok hβ hK (ok.low L hnp.mem β hβ) n
  obtain ⟨z₁, hz₁, h1u, h1u'⟩ := hK.directed hu hu'
  obtain ⟨z₂, hz₂, h2p, h2r⟩ := hK.directed hpK hrK
  obtain ⟨z₀, hz₀, h01, h02⟩ := hK.directed hz₁ hz₂
  obtain ⟨z, hz, hz0, m, hnm, Lz, hnz⟩ := exists_normal_mem ok ht hβ hK hz₀ n
  have hzd := hK.subset hz
  have hle {x y : ZFSet.{u}} (h1 : (B.poset hβ).Le z₀ x) (h2 : (B.poset hβ).Le x y) :
      (B.poset hβ).Le z y := (B.poset hβ).le_trans hz0 ((B.poset hβ).le_trans h1 h2)
  have hzp := hle h02 h2p
  have hzr := hle h02 h2r
  have hzu := hle h01 h1u
  have hzu' := hle h01 h1u'
  have hdz : dom z ⊆ β := (cond_spec hβ hzd).2.2.1
  -- the stem which continues the stems of `r`
  obtain ⟨G, hG, hGc, hGf, hGt⟩ : ∃ G, IsStem m G ∧ Cut G n ∧
      (∀ ζ ν, ZFSet.pair ζ ν ∈ Lr → ζ ∈ β → ∀ K, IsGeneric (B.poset hβ) K → z ∈ K →
        Follows n G (tow D K ζ) (ev K ν)) ∧ ∀ μ, β = insert μ μ → ∀ K,
          IsGeneric (B.poset hβ) K → z ∈ K → ∀ i j, G i j → tow D K μ i j := by
    rcases hβ0 with h0 | ⟨μ, hμ, -, hμr⟩
    · refine ⟨_, isStem_id m, cut_id hnm, fun ζ ν _ h ↦ (ZFSet.notMem_empty _ (h0 ▸ h)).elim,
        fun μ h ↦ (ZFSet.notMem_empty μ (h0 ▸ h ▸ ZFSet.mem_insert _ _)).elim⟩
    have hμβ : μ ∈ β := hμ ▸ ZFSet.mem_insert _ _
    have hμz : μ ∈ dom z := dom_of_le hβ hzr (mem_dom_restrict.mpr ⟨hμr, hμβ⟩)
    refine ⟨_, hnz.stem μ hμz, (hnr.stem μ hμr).cut.mono
      (stem_sub ok ht hβ hgβ hα hβα hzd hr hnr hzr hμr hμβ), fun ζ ν hx hζ K hK hzK ↦ ?_,
      fun μ' hμ' K hK hzK ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp (hμ ▸ hζ) with rfl | hζ
      · exact follows_of_sub (inj_tow ok ht hβ hgβ hK hμβ) (hnz.sub_tow hzK hμz)
      · exact (ext_of_le ok ht hβ hgβ hα hβα hr hnr hzr hμr hμβ hK hzK).2 ζ ν hx hζ
    · obtain rfl := succ_inj (hμ.symm.trans hμ')
      exact hnz.sub_tow hzK hμz
  have hg' : ∀ γ ∈ insert η η, ∀ β ∈ γ, B.Good β := fun γ hγ β hβ ↦
    hgα β ((B.index_ordinal hα).isTransitive _ hγ hβ)
  obtain ⟨r₁, hr₁, hnr₁, hdr₁, hr₁r, hr₁z, -, hr₁s⟩ := raise ok ht hβ hgβ hα hβα hg' hzd hnz hr hnr
    hzr hG hGc hGf
  have hzα := Book.domain_mono hα hβ hβα hzd
  have hp0 := Book.restrict_mem_domain hα hβ hβα hp
  have hle₁r := hr₁r.le ht hα hr₁ hr
  have hle₁z := hr₁z.le ht hα hr₁ hzα
  have hle₁p : (B.poset hα).Le r₁ (restrict p β) := (B.poset hα).le_trans hle₁z
    ((fsIter_le_iff_of_mem hα hβ hβα hzd hp0).mpr hzp)
  have hr₁η := hr₁s η hηr fun h ↦ hηβ (hdz h)
  have hext {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) (hrK : r ∈ K) :=
    ext_of_le ok ht hα hgα hα (fun _ h ↦ h) hq hnq (hq0.symm ▸ hrq) hηq hηα hK hrK
  have hstr (i j : ℕ) (h : D.st η (apply p η) i j) : D.st η (apply r η) i j := by
    obtain ⟨K, hK, hrK⟩ := exists_generic N (B.poset hα) hr
    exact (hext hK hrK).1 i j (hst ▸ h)
  obtain ⟨t, htd, htp, htr⟩ := merge_top ok ht hη hβ hβη hp hr₁ hnp hnr₁ hηp
    ((hdr₁ η).mpr (.inl hηr))
    (fun γ hγ hγr ↦ ((hdr₁ γ).mp hγr).elim (hcom γ hγ) fun h ↦ .inl (hdz h)) hle₁p
    (fun i j h ↦ hr₁η ▸ .inl (hstr i j h)) fun K' hK' hrK' ζ ν hx hζ ↦ by
      rcases hβ0 with h0 | ⟨μ, hμ, hμp, -⟩
      · exact (ZFSet.notMem_empty _ (h0 ▸ hζ)).elim
      have hμβ : μ ∈ β := hμ ▸ ZFSet.mem_insert _ _
      have hμη := hβη hμβ
      have hres := Book.res_generic hα hβ hβα hK'
      have hagr := agree_res hα ok hK' hβ hβα
      have hzK : z ∈ B.res K' β := ⟨hK'.upward hrK' hzα hle₁z, hzd⟩
      have hxl : ZFSet.pair ζ ν ∈ low L β := pair_mem_low.mpr ⟨hx, hζ⟩
      obtain ⟨ζ', ν', hx', hν⟩ := hlim ζ ν hx hζ
      obtain rfl := succ_inj ((hEβ ζ' ν' hx').symm.trans hμ)
      have hn0 := normal_restrict hα ok hnp hp hβ
      have hp0K := hK'.upward hrK' (Book.domain_mono hα hβ hβα hp0) hle₁p
      have hμ0 := mem_dom_restrict.mpr ⟨hμp, hμβ⟩
      rw [hr₁η]
      refine follows_glue_tow ok ht hα hK' (ν' := ν') (hβα hμβ) (hnr.stem η hηr) hG hGc
        ((hnp.stem η hηp).cut.mono hstr) (fun i j h ↦ ?_)
        ((hext hK' (hK'.upward hrK' hr hle₁r)).2 ζ' ν' (hEL hx') hμη) (fun i hi ↦ ?_)
        (hn0.cut_tow hp0K hμ0) (hn0.follows ok ht hα hgα hK' hp0K hμ0 hxl
          (ZFSet.mem_insert_iff.mp (hμ ▸ hζ)).symm)
      · rw [← hagr.tow _ hμβ]
        exact hGt _ hμ _ hres hzK i j h
      · rw [← hagr.ev E hE _ hμβ ν' hx', ← hagr.ev _ (ok.low L hnp.mem β hβ) ζ hζ ν hxl,
          huv _ hres (hres.upward hzK (hK.subset hu) hzu) _ ν' hx' i hi,
          huv' _ hres (hres.upward hzK (hK.subset hu') hzu') ζ ν hxl i hi]
        exact hν i hi
  exact ⟨t, htd, htp, (B.poset hα).le_trans htr hle₁r⟩

/-- A sequence of members of `A` whose restrictions are in the generic filter has a condition below
a given member of `A` which forces what almost all of its terms force. -/
theorem exists_covers (hF : D.Full N.carrier)
    (hβ0 : β = ∅ ∨ ∃ μ ∈ aleph2In N.carrier, β = insert μ μ ∧ ∀ q ∈ A, μ ∈ dom q)
    (hA : A ∈ N.carrier) (hAd : A ⊆ fsDomain N.carrier (insert η η))
    (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ L, NormalAt D k L q)
    (hAs : ∀ q ∈ A, ∀ q' ∈ A, D.st η (apply q η) = D.st η (apply q' η))
    (hAc : ∀ q ∈ A, ∀ q' ∈ A, q ≠ q' → ∀ γ ∈ dom q, γ ∈ dom q' → γ ∈ β ∨ γ = η)
    {J : ℕ} (hAJ : ∀ q ∈ A, ∃ g ∈ N.carrier, Lists D η β J q g)
    (hT : T ∈ N.carrier) (he : e ∈ N.carrier) (hK : IsGeneric (B.poset hβ) K)
    {p : ZFSet.{u}} (hpA : p ∈ A) (hpK : restrict p β ∈ K)
    (hf : f ∈ (N.extend _ hK).carrier) (hff : ZFSet.IsFunc ZFSet.omega A f)
    (hfK : ∀ j ∈ ZFSet.omega, restrict (apply f j) β ∈ K)
    (hfe : ∀ i ∈ e, ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, m ⊆ j →
      ∀ s ∈ fsDomain N.carrier (insert η η), (B.poset (B.index_succ hη)).Le s (apply f j) →
        ∃ s' ∈ fsDomain N.carrier (insert η η), (B.poset (B.index_succ hη)).Le s' s ∧
          ZFSet.pair s' i ∈ T) :
    ∃ q ∈ fsDomain N.carrier (insert η η), (B.poset (B.index_succ hη)).Le q p ∧
      Covers (B.poset (B.index_succ hη)) T e q := by
  have hα := B.index_succ hη
  have hβα : β ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβη h)
  have hgα : ∀ γ ∈ insert η η, B.Good γ := fun γ hγ ↦ good ok ht (B.index_subset hα hγ)
  have hNV : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hω : ZFSet.omega.{u} ∈ (N.extend _ hK).carrier := omega_mem
  have hfF := isFunction_of_isFunc hff
  have hfA {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : apply f j ∈ A := apply_mem_codomain hff hj
  have hfp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply f j) ∈ f :=
    pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hj)
  obtain ⟨U, hU⟩ := exists_isUltrafilterIn (N := (N.extend _ hK).carrier)
  let S (q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun j ↦ ZFSet.pair j q ∈ f) ZFSet.omega
  have hS {q : ZFSet.{u}} (hq : q ∈ A) : S q ∈ (N.extend _ hK).carrier := by
    have hqV := hNV (trans hA hq)
    exact sep_mem_of_definable (by zfdef) hω
  -- the condition with the limits of the promises
  obtain ⟨E, hE, hEβ, hlim⟩ := exists_limit_promises ok hF hβ
    (hβ0.imp id fun ⟨μ, h1, h2, _⟩ ↦ ⟨μ, h1, h2⟩) hK hU hA hη hAd (fun q hq ↦ (hAn q hq).1) hAJ
    hf hff
  obtain ⟨hηp, L, hnp⟩ := hAn p hpA
  have hpd := hAd hpA
  obtain ⟨q, hq, hnq, hqp, hdq', hst, hqr⟩ := exists_promises ok ht hα hpd hnp hE fun ζ ν h ↦ by
    have h1 := hEβ ζ ν h
    rcases hβ0 with h0 | ⟨μ, -, hμ, hμd⟩
    · exact (ZFSet.notMem_empty ζ (h0 ▸ h1 ▸ ZFSet.mem_insert _ _)).elim
    · exact succ_inj (hμ.symm.trans h1) ▸ hμd p hpA
  have hdq : dom p ⊆ dom q := fun x hx ↦ (hdq' x).mpr hx
  have hq0 := Book.restrict_mem_domain hα hβ hβα hq
  have hqK : restrict q β ∈ K := hK.upward hpK hq0 <| hqr β hβ hβα fun ζ ν h γ hγ hζ ↦ by
    rcases ZFSet.mem_insert_iff.mp (hEβ ζ ν h ▸ hγ) with rfl | h'
    · exact ZFSet.mem_irrefl _ hζ
    · exact ZFSet.mem_asymm hζ h'
  have hlim' {n : ℕ} {j : ZFSet.{u}} {Z L : ZFSet.{u}} (hj : j ∈ ZFSet.omega) (hjZ : j ∈ Z)
      (hZ : ∀ j ∈ Z, j ∈ ZFSet.omega → ∀ ζ ν,
        ZFSet.pair ζ ν ∈ low (D.pr η (apply (apply f j) η)) β →
          ∃ ζ' ν', ZFSet.pair ζ' ν' ∈ E ∧ ∀ i < n, i ∈ ev K ν' ↔ i ∈ ev K ν)
      (hnj : NormalAt D k L (apply f j)) (ζ ν : ZFSet.{u}) (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ β) :
      ∃ ζ' ν', ZFSet.pair ζ' ν' ∈ E ∧ ∀ i < n, i ∈ ev K ν' ↔ i ∈ ev K ν :=
    hZ j hjZ hj ζ ν <| pair_mem_low.mpr
      ⟨hnj.prom η (hAn _ (hfA hj)).1 ▸ pair_mem_low.mpr ⟨hx, hβη hζ⟩, hζ⟩
  have hμr {a r : ZFSet.{u}} (ha : a ∈ A) (hr : dom p ⊆ dom r) :
      β = ∅ ∨ ∃ μ, β = insert μ μ ∧ μ ∈ dom a ∧ μ ∈ dom r :=
    hβ0.imp id fun ⟨μ, _, h1, h2⟩ ↦ ⟨μ, h1, h2 a ha, hr (h2 p hpA)⟩
  by_cases hc : ∃ q ∈ A, S q ∈ U
  · -- one condition is the value of almost all terms
    obtain ⟨a, ha, haU⟩ := hc
    obtain ⟨Z, hZ, hZl⟩ := hlim k
    obtain ⟨j, hj, -, hjm⟩ := hU.often _ (hU.inter _ haU _ hZ) ∅ ZFSet.omega_zero
    obtain ⟨hjS, hjZ⟩ := ZFSet.mem_inter.mp hjm
    obtain rfl := apply_eq_of_mem hfF (ZFSet.mem_sep.mp hjS).2
    obtain ⟨hηj, Lj, hnj⟩ := hAn _ ha
    obtain ⟨t, htd, hta, htq⟩ : ∃ t ∈ fsDomain N.carrier (insert η η),
        (B.poset hα).Le t (apply f j) ∧ (B.poset hα).Le t p := by
      by_cases hne : apply f j = p
      · exact ⟨p, hpd, hne ▸ (B.poset hα).le_refl p hpd, (B.poset hα).le_refl p hpd⟩
      obtain ⟨t, htd, h1, h2⟩ := exists_common_below ok ht hη hβ hβη (hμr ha hdq) hK
        (hAd ha) hq hq hnj hnq hnq hηj (hdq hηp) ((hAs _ ha p hpA).trans (hst η hηp).symm)
        ((B.poset hα).le_refl q hq) (hfK j hj) hqK
        (fun γ h1 h2 ↦ hAc _ ha p hpA hne γ h1 ((hdq' γ).mp h2)) hE
        (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hEβ (hlim' hj hjZ hZl hnj)
      exact ⟨t, htd, h1, (B.poset hα).le_trans h2 hqp⟩
    refine ⟨t, htd, htq, fun i hi s hs hst ↦ ?_⟩
    obtain ⟨m, hm, h⟩ := hfe i hi
    obtain ⟨j', hj', hmj, hjS'⟩ := hU.often _ haU m hm
    refine h j' hj' ((isOrdinal_omega.mem hj').isTransitive _ hmj) s hs ?_
    rw [apply_eq_of_mem hfF (ZFSet.mem_sep.mp hjS').2]
    exact (B.poset hα).le_trans hst hta
  push Not at hc
  have hcU {q : ZFSet.{u}} (hq : q ∈ A) : ZFSet.omega \ S q ∈ U :=
    (hU.ultra _ (hS hq) ZFSet.sep_subset).resolve_left (hc q hq)
  by_contra! hno
  -- a bad condition whose restriction is in the filter
  obtain ⟨Q, hQ, hQn⟩ := definable_normal ok hα 0
  have hle := (B.poset hα).le_mem
  have hP := fsDomain_mem (M := N.carrier) (B.index_mem hα)
  have hqN := trans hP hq
  have hβN := B.index_mem hβ
  obtain ⟨x, hxK, ⟨r, hr, rfl, hrq, hrQ, i, hi, hbad⟩, -⟩ := hK.meets_definable_denseBelow hqK
    (Q := fun x ↦ ∃ r ∈ fsDomain N.carrier (insert η η), x = restrict r β ∧
      ZFSet.pair r q ∈ (B.poset hα).le ∧ Q r ∧ ∃ i ∈ e, ∀ s ∈ fsDomain N.carrier (insert η η),
        ZFSet.pair s r ∈ (B.poset hα).le → ZFSet.pair s i ∉ T) (by zfdef [hQ]) fun v hv hvq ↦ by
      obtain ⟨hcd, hcv', -, hcq⟩ := fsIter_compat_of_le_restrict (book := B.f) hα hβ hβα hq hv hvq
      have h1 := hno _ hcd ((B.poset hα).le_trans hcq hqp)
      unfold Covers at h1
      push Not at h1
      obtain ⟨i, hi, s, hs, hsc, hbad⟩ := h1
      obtain ⟨r, hr, hrs, -, hrn⟩ := exists_normal_le ok ht hα hgα 0 hs
      have hrc := (B.poset hα).le_trans hrs hsc
      refine ⟨_, Book.restrict_mem_domain hα hβ hβα hr,
        hcv' ▸ fsIter_le_restrict hα hβ hβα hrc, r, hr, rfl,
        (B.poset hα).le_trans hrc hcq, (hQn r hr).mpr hrn, i, hi, fun s' hs' h ↦
          hbad s' hs' ((B.poset hα).le_trans h hrs)⟩
  obtain ⟨n, -, Lr, hnr⟩ := (hQn r hr).mp hrQ
  -- a term of the sequence compatible with the bad condition
  have hfin : {a | a ∈ A ∧ ∃ γ ∈ dom a, γ ∈ dom r ∧ γ ∉ β ∧ γ ≠ η}.Finite := by
    refine (Set.Finite.biUnion (cond_spec hα hr).2.1
      (t := fun γ ↦ {a | a ∈ A ∧ γ ∈ dom a ∧ γ ∉ β ∧ γ ≠ η})
      fun γ _ ↦ Set.Subsingleton.finite ?_).subset ?_
    · rintro a ⟨ha, h1, h2, h3⟩ b ⟨hb, h4, -, -⟩
      by_contra hne
      exact (hAc a ha b hb hne γ h1 h4).elim h2 h3
    · rintro a ⟨ha, γ, h1, h2, h3, h4⟩
      exact Set.mem_biUnion (show γ ∈ {γ | γ ∈ dom r} from h2) ⟨ha, h1, h3, h4⟩
  obtain ⟨X, hX, hXs⟩ := hU.exists_subset hfin (Y := fun a ↦ ZFSet.omega \ S a)
    fun a ha ↦ hcU ha.1
  obtain ⟨Z, hZ, hZl⟩ := hlim n
  obtain ⟨m, hm, hmi⟩ := hfe i hi
  obtain ⟨j, hj, hmj, hjm⟩ := hU.often _ (hU.inter _ hX _ hZ) m hm
  obtain ⟨hjX, hjZ⟩ := ZFSet.mem_inter.mp hjm
  have hjA := hfA hj
  obtain ⟨hηj, Lj, hnj⟩ := hAn _ hjA
  obtain ⟨t, htd, htp, htr⟩ := exists_common_below ok ht hη hβ hβη
    (hμr hjA fun x hx ↦ dom_of_le hα hrq (hdq hx)) hK
    (hAd hjA) hq hr hnj hnq hnr hηj (hdq hηp) ((hAs _ hjA p hpA).trans (hst η hηp).symm) hrq
    (hfK j hj) hxK (fun γ h1 h2 ↦ by
      by_contra! h3
      exact (ZFSet.mem_sdiff.mp (hXs _ ⟨hjA, γ, h1, h2, h3.1, h3.2⟩ hjX)).2
        (ZFSet.mem_sep.mpr ⟨hj, hfp hj⟩)) hE (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hEβ
    (hlim' hj hjZ hZl hnj)
  obtain ⟨s, hs, hst', hsT⟩ := hmi j hj ((isOrdinal_omega.mem hj).isTransitive _ hmj) t htd htp
  exact hbad s hs ((B.poset hα).le_trans hst' htr) hsT

end

end TopologyByExample.Forcing.Tower
