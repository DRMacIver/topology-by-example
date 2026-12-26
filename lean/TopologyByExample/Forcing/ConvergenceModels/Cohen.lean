/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.CohenReflect
import all TopologyByExample.Forcing.SplittingCompacta.Cohen
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CohenSymmetry.Names
import TopologyByExample.Forcing.Layer018

/-!
# Splitting columns in Cohen extensions

Let `V` be the extension of a model `M` of CH by `κ` Cohen reals, with `𝔠 > ℵ₁` and
`2 ^ κ ≤ 𝔠` for `κ < 𝔠` in `V`. Then the splitting columns condition holds in `V`. For a free
filter and a dense family take the set of indices `e` given by reflection, and let `C` be the set of
all sets of naturals in the submodel `N` given by `e`. Two further sets of naturals belong to an
extension of `N` by countably many of the remaining Cohen reals, so the result on countable forcing
applies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel CohenSymmetry SplittingCompacta

section Product

variable {M : CTM.{u}} {κ d e : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The finite conditions are the same in every larger model. -/
private theorem poset_iff {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M.carrier ⊆ N)
    (hd : d ∈ M.carrier) {p : ZFSet.{u}} :
    p ∈ (cohenPoset N d (hMN hd)).P ↔ p ∈ (cohenPoset M.carrier d hd).P := by
  constructor
  · intro hp
    have h := (mem_cohenPoset_P (hMN hd)).mp hp
    have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have h2 : zfNat.{u} 2 ∈ M.carrier := trans hω (zfNat_mem_omega 2)
    have hB : ZFSet.prod (ZFSet.prod d ZFSet.omega) (zfNat 2) ∈ M.carrier :=
      prod_mem (prod_mem hd hω) h2
    have hsub : {x | x ∈ p} ⊆ M.carrier := fun x hx ↦ trans hB (h.2.1 hx)
    obtain ⟨a, ha, -, hap⟩ := realise_finite (finite_bits (hMN hd) hp) hsub
    obtain rfl : a = p := ZFSet.ext hap
    exact (mem_cohenPoset_P hd).mpr ⟨ha, h.2.1, h.2.2.1,
      finite_in (dom_mem ha) (finite_out h.2.2.2)⟩
  · intro hp
    have h := (mem_cohenPoset_P hd).mp hp
    exact (mem_cohenPoset_P (hMN hd)).mpr ⟨hMN h.1, h.2.1, h.2.2.1,
      finite_in (dom_mem (hMN h.1)) (finite_out h.2.2.2)⟩

/-- For disjoint sets of indices `d` and `e` the part of the generic filter given by `d` is generic
over the submodel given by `e`. -/
theorem part_isGeneric_part (hκ : κ ∈ M.carrier) (he : e ∈ M.carrier) (heκ : e ⊆ κ)
    (hd : d ∈ M.carrier) (hdκ : d ⊆ κ) (hde : ∀ i ∈ d, i ∉ e)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    IsGeneric (cohenPoset (M.extend _ (part_isGeneric hκ he heκ hG)).carrier d
      (subset_genericExtension _ (part_isGeneric hκ he heκ hG).one_mem hd)) (part d G) := by
  let P := cohenPoset M.carrier κ hκ
  let Q := cohenPoset M.carrier e he
  let D := cohenPoset M.carrier d hd
  have hH := part_isGeneric hκ he heκ hG
  have hK := part_isGeneric hκ hd hdκ hG
  let N := (M.extend Q hH).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension Q hH.one_mem
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hD := D.P_mem
  have hle {p q : ZFSet.{u}} : (cohenPoset N d (hMN hd)).Le p q ↔ D.Le p q := by
    rw [cohenPoset_le_iff, cohenPoset_le_iff, poset_iff hMN hd, poset_iff hMN hd]
  refine
    { subset := fun p hp ↦ (poset_iff hMN hd).mpr (hK.subset hp)
      one_mem := hK.one_mem
      upward := fun _ _ hp hq h ↦ hK.upward hp ((poset_iff hMN hd).mp hq) (hle.mp h)
      directed := fun _ _ hp hq ↦ ?_
      meets_dense := ?_ }
  · obtain ⟨r, hr, h, h'⟩ := hK.directed hp hq
    exact ⟨r, hr, hle.mpr h, hle.mpr h'⟩
  rintro _ ⟨δ, hδ, hδn, rfl⟩ hdense
  have h1 := Q.one_mem
  have hc : ∀ {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}, DefTerm M.carrier t →
      DefTerm M.carrier (fun ρ ↦ check Q.one (t ρ)) := fun ht ↦
    .app1 (F := check Q.one) (((definable2_check h1).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl) (fun _ hx ↦ check_mem h1 hx) ht
  have hf : Definable2 M.carrier (fun a σ ↦ ForcesMem Q a σ δ) :=
    ((definable3_forcesMem Q).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hδ
  have htruth {q : ZFSet.{u}} (hq : q ∈ D.P) :
      q ∈ val (part e G) δ ↔ ∃ a ∈ part e G, ForcesMem Q a (check Q.one q) δ := by
    have := truth_mem hH (check_mem h1 (trans hD hq)) hδ (isName_check Q.one_mem_P q) hδn
    rwa [val_check hH.one_mem] at this
  obtain ⟨r, hr, a, ha, q, hq, har, hqr, h⟩ := meets_of_cofinal hG
    (Q := fun r ↦ ∃ a ∈ Q.P, ∃ q ∈ D.P, a ⊆ r ∧ q ⊆ r ∧ ForcesMem Q a (check Q.one q) δ)
    (by zfdef [hf.app (.var _) (hc (.var _))]) (by
      intro p hp
      have hpP := hG.subset hp
      have hpM := trans hP hpP
      have hdω : ZFSet.prod d ZFSet.omega ∈ M.carrier := prod_mem hd omega_mem
      have hrp : restrict p (ZFSet.prod d ZFSet.omega) ⊆ p := fun z hz ↦ (mem_restrict.mp hz).1
      have hpd : restrict p (ZFSet.prod d ZFSet.omega) ∈ D.P := (sub_poset hκ hd hdκ).mpr
        ⟨mem_of_subset hκ hpP (restrict_mem hpM hdω) hrp, fun i hi ↦ by
          obtain ⟨n, hn⟩ := mem_dom.mp hi
          obtain ⟨b, hb⟩ := mem_dom.mp hn
          exact (ZFSet.pair_mem_prod.mp (pair_mem_restrict.mp hb).2).1⟩
      obtain ⟨q, hq, hqp⟩ := hdense _ ((poset_iff hMN hd).mpr hpd)
      have hqD : q ∈ D.P := (poset_iff hMN hd).mp hqp.mem_left
      have hqp := ((cohenPoset_le_iff hd).mp (hle.mp hqp)).2.2
      obtain ⟨a, haG, h⟩ := (htruth hqD).mp hq
      have haQ := hH.subset haG
      obtain ⟨haP, hae⟩ := (sub_poset hκ he heκ).mp haQ
      obtain ⟨hqP, hqd⟩ := (sub_poset hκ hd hdκ).mp hqD
      obtain ⟨t, ht, htp, hta⟩ := hG.directed hp haG.1
      have hu : p ∪ a ∈ P.P := mem_of_subset hκ (hG.subset ht) (union_mem hpM (trans hP haP))
        fun z hz ↦ (ZFSet.mem_union.mp hz).elim (((cohenPoset_le_iff hκ).mp htp).2.2 ·)
          (((cohenPoset_le_iff hκ).mp hta).2.2 ·)
      have hqf := (mem_cohenPoset_P hκ).mp hqP
      obtain ⟨r, hr, hru, hrq⟩ := cohenPoset_union_compat hκ hu hqP fun x y y' hy hy' ↦ by
        obtain ⟨i, -, n, hn, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hqf.2.1 hy')).1
        have hi : i ∈ d := hqd (mem_dom.mpr ⟨n, mem_dom.mpr ⟨_, hy'⟩⟩)
        rcases ZFSet.mem_union.mp hy with hy | hy
        · exact hqf.2.2.1.2 _ _ _
            (hqp (pair_mem_restrict.mpr ⟨hy, ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩⟩)) hy'
        · exact (hde i hi (hae (mem_dom.mpr ⟨n, mem_dom.mpr ⟨_, hy⟩⟩))).elim
      have hru := ((cohenPoset_le_iff hκ).mp hru).2.2
      exact ⟨r, hr, (cohenPoset_le_iff hκ).mpr ⟨hr, hpP, fun z hz ↦
        hru (ZFSet.mem_union.mpr (.inl hz))⟩, a, haQ, q, hqD, fun z hz ↦
          hru (ZFSet.mem_union.mpr (.inr hz)), ((cohenPoset_le_iff hκ).mp hrq).2.2, h⟩)
  obtain ⟨haP, hae⟩ := (sub_poset hκ he heκ).mp ha
  obtain ⟨hqP, hqd⟩ := (sub_poset hκ hd hdκ).mp hq
  have hrP := hG.subset hr
  exact ⟨q, ⟨hG.upward hr hqP ((cohenPoset_le_iff hκ).mpr ⟨hrP, hqP, hqr⟩), hqd⟩,
    (htruth hq).mpr ⟨a, ⟨hG.upward hr haP ((cohenPoset_le_iff hκ).mpr ⟨hrP, haP, har⟩), hae⟩, h⟩⟩

end Product

section Main

variable {M : CTM.{u}} {κ : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A set read by a code all of whose conditions have support in `e ∪ d` belongs to every model
containing the parts of the generic filter given by `e` and `d`. -/
private theorem mem_of_reads (hκ : κ ∈ M.carrier)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) {d e s x g h : ZFSet.{u}}
    {N : Set ZFSet.{u}} [TransitiveModel N] (hd : d ∈ M.carrier) (he : e ∈ M.carrier)
    (hMN : M.carrier ⊆ N) (hg : g ∈ N) (hge : ∀ p, p ∈ g ↔ p ∈ part e G) (hh : h ∈ N)
    (hhd : ∀ p, p ∈ h ↔ p ∈ part d G) (hs : s ∈ M.carrier)
    (hsub : ∀ n p, ZFSet.pair n p ∈ s → p ∈ (cohenPoset M.carrier κ hκ).P ∧
      ∀ i ∈ dom (dom p), i ∈ e ∨ i ∈ d) (hx : Reads G s x) : x ∈ N := by
  let P := cohenPoset M.carrier κ hκ
  have hP := hMN P.P_mem
  have hsN := hMN hs
  have heq : x = ZFSet.sep (fun n ↦ ∃ p ∈ P.P, ZFSet.pair n p ∈ s ∧ ∃ a ∈ g, ∃ b ∈ h,
      ∀ z ∈ p, z ∈ a ∨ z ∈ b) ZFSet.omega := by
    ext n
    rw [ZFSet.mem_sep]
    constructor
    · intro hn
      obtain ⟨p, hp, hps⟩ := (hx.2 n (hx.1 hn)).mp hn
      have hpP := hG.subset hp
      have hpM := trans P.P_mem hpP
      have key {c : ZFSet.{u}} (hc : c ∈ M.carrier) :
          restrict p (ZFSet.prod c ZFSet.omega) ∈ part c G := by
        have hsub : restrict p (ZFSet.prod c ZFSet.omega) ⊆ p :=
          fun z hz ↦ (mem_restrict.mp hz).1
        have hP := mem_of_subset hκ hpP (restrict_mem hpM (prod_mem hc omega_mem)) hsub
        refine ⟨hG.upward hp hP ((cohenPoset_le_iff hκ).mpr ⟨hpP, hP, hsub⟩), fun i hi ↦ ?_⟩
        obtain ⟨n, hn⟩ := mem_dom.mp hi
        obtain ⟨b, hb⟩ := mem_dom.mp hn
        exact (ZFSet.pair_mem_prod.mp (pair_mem_restrict.mp hb).2).1
      refine ⟨hx.1 hn, p, hpP, hps, _, (hge _).mpr (key he), _, (hhd _).mpr (key hd),
        fun z hz ↦ ?_⟩
      obtain ⟨u, hu, b, -, rfl⟩ := ZFSet.mem_prod.mp (((mem_cohenPoset_P hκ).mp hpP).2.1 hz)
      obtain ⟨i, -, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
      exact ((hsub n p hps).2 i (mem_dom.mpr ⟨m, mem_dom.mpr ⟨b, hz⟩⟩)).imp
        (fun hi ↦ pair_mem_restrict.mpr ⟨hz, ZFSet.pair_mem_prod.mpr ⟨hi, hm⟩⟩)
        fun hi ↦ pair_mem_restrict.mpr ⟨hz, ZFSet.pair_mem_prod.mpr ⟨hi, hm⟩⟩
    · rintro ⟨hn, p, hpP, hps, a, ha, b, hb, h⟩
      obtain ⟨t, ht, hta, htb⟩ := hG.directed ((hge a).mp ha).1 ((hhd b).mp hb).1
      refine (hx.2 n hn).mpr ⟨p, hG.upward ht hpP ((cohenPoset_le_iff hκ).mpr
        ⟨hG.subset ht, hpP, fun z hz ↦ ?_⟩), hps⟩
      exact (h z hz).elim (((cohenPoset_le_iff hκ).mp hta).2.2 ·)
        (((cohenPoset_le_iff hκ).mp htb).2.2 ·)
  rw [heq]
  exact sep_mem_of_definable (by zfdef) omega_mem

/-- **Splitting columns in Cohen extensions.** After adding Cohen reals to a model of CH, the
splitting columns condition holds if CH fails and every cardinal below the continuum has at most
continuum many subsets. -/
theorem splittingColumnsIn_cohen (hCH : CHIn M.carrier) (hκ : κ ∈ M.carrier)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) (hn : ¬ CHIn (M.extend _ hG).carrier)
    (hpow : ∀ S ∈ (M.extend _ hG).carrier,
      S ⊆ powersetIn (M.extend _ hG).carrier ZFSet.omega →
      ¬ HasInjectionIn (M.extend _ hG).carrier
        (powersetIn (M.extend _ hG).carrier ZFSet.omega) S →
      HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier S)
        (powersetIn (M.extend _ hG).carrier ZFSet.omega)) :
    SplittingColumnsIn (M.extend _ hG).carrier := by
  refine ⟨hpow, fun F hF K hK hFF hKs hKd ↦ ?_⟩
  let P := cohenPoset M.carrier κ hκ
  let V := (M.extend P hG).carrier
  have hP := P.P_mem
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨e, he, heκ, hC1, ⟨F', hF', hFm⟩, K', hK', hKK, hKd'⟩ :=
    exists_reflection hCH hκ hG hF hK hKd
  have hH := part_isGeneric hκ he heκ hG
  let N := M.extend _ hH
  have hNV : N.carrier ⊆ V := part_subset hκ he heκ hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ hH.one_mem
  have hCV : powersetIn N.carrier ZFSet.omega ∈ V := hNV (powersetIn_mem omega_mem)
  have hFm' (x : ZFSet.{u}) : x ∈ F' ↔ x ∈ F ∧ x ∈ N.carrier :=
    (hFm x).trans (and_congr_left fun _ ↦ and_iff_left_of_imp fun h ↦ hFF.sub h)
  have hFF' : FreeFilterIn N.carrier F' := hFF.trace hF hNV hFm'
  refine ⟨_, hCV, fun x hx ↦ ?_, fun h ↦ hn ?_, fun A hA B hB hBω hBF ↦ ?_⟩
  · obtain ⟨hx, hxω⟩ := (mem_powersetIn omega_mem).mp hx
    exact (mem_powersetIn omega_mem).mpr ⟨hNV hx, hxω⟩
  · have h1 : aleph1In V = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
    have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    change HasInjectionIn V (powersetIn V ZFSet.omega) (aleph1In V)
    rw [h1]
    exact hasInjectionIn_trans (powersetIn_mem omega_mem) hCV
      (subset_genericExtension P hG.one_mem h1M) h hC1
  · have hAω := hFF.sub hA
    obtain ⟨s, hs, hsA⟩ := exists_reads M P hccc hG (trans hF hA) hAω
    obtain ⟨t, ht, htB⟩ := exists_reads M P hccc hG hB hBω
    have hsM := ((mem_cntSubsetsIn (prod_mem hω hP)).mp hs).1
    have htM := ((mem_cntSubsetsIn (prod_mem hω hP)).mp ht).1
    obtain ⟨hrs, hrsP, hrsc⟩ := (mem_cntSubsetsIn hP).mp (ran_code_mem hP hs)
    obtain ⟨hrt, hrtP, hrtc⟩ := (mem_cntSubsetsIn hP).mp (ran_code_mem hP ht)
    let W := ran s ∪ ran t
    have hW : W ∈ M.carrier := union_mem hrs hrt
    have hc := (mem_cntSubsetsIn hκ).mp (coordinates_countable hκ hW
      (isCountableIn_union hrs hrt hrsc hrtc) fun p hp ↦
        (ZFSet.mem_union.mp hp).elim (hrsP ·) (hrtP ·))
    -- The remaining indices occurring in the codes.
    let d := ZFSet.sep (fun i ↦ i ∉ e) (coordinates W)
    have hcM := hc.1
    have hd : d ∈ M.carrier := sep_mem_of_definable (by zfdef) hcM
    have hdκ : d ⊆ κ := fun i hi ↦ hc.2.1 (ZFSet.mem_sep.mp hi).1
    have hde : ∀ i ∈ d, i ∉ e := fun i hi ↦ (ZFSet.mem_sep.mp hi).2
    have hdc : IsCountableIn M.carrier d := isCountableIn_of_subset hd hcM ZFSet.sep_subset hc.2.2
    have hJ := part_isGeneric_part hκ he heκ hd hdκ hde hG
    let Q := cohenPoset N.carrier d (hMN hd)
    let L := (N.extend Q hJ).carrier
    have hNL : N.carrier ⊆ L := subset_genericExtension Q hJ.one_mem
    have hQc : IsCountableIn N.carrier Q.P := isCountableIn_cohenPoset_of_isCountableIn (hMN hd) (by
      obtain ⟨f, hf, hfi⟩ := hdc
      exact ⟨f, hMN hf, hfi⟩)
    have hmem {r x : ZFSet.{u}} (hr : r ∈ M.carrier) (hrW : ran r ⊆ W) (hrP : ran r ⊆ P.P)
        (hx : Reads G r x) : x ∈ L := by
      refine mem_of_reads hκ hG hd he (hMN.trans hNL)
        (hNL (genericSet_mem_genericExtension _ hH.toIsFilter))
        (fun _ ↦ mem_genericSet hH.subset) (genericSet_mem_genericExtension Q hJ.toIsFilter)
        (fun _ ↦ mem_genericSet hJ.subset) hr (fun n p hp ↦ ?_) hx
      have hp := mem_ran.mpr ⟨n, hp⟩
      refine ⟨hrP hp, fun i hi ↦ or_iff_not_imp_left.mpr fun hie ↦ ZFSet.mem_sep.mpr ⟨?_, hie⟩⟩
      obtain ⟨m, hm⟩ := mem_dom.mp hi
      obtain ⟨b, hb⟩ := mem_dom.mp hm
      exact mem_coordinates.mpr ⟨p, hrW hp, m, b, hb⟩
    obtain ⟨T, hT, h⟩ := exists_meetsBoth hQc hJ hF' hFF' hKd' hK'
      (hmem hsM (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hrsP hsA) hAω
      (fun E hE hEω hAE ↦ (hFm' E).mpr ⟨hFF.superset hA (hNV hE) hEω hAE, hE⟩)
      (hmem htM (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hrtP htB) hBω
      fun E hE hEω hBE ↦ (hFm' E).mpr
        ⟨hBF E ((mem_powersetIn omega_mem).mpr ⟨hE, hEω⟩) hBE, hE⟩
    exact ⟨T, hKK T hT, h⟩

/-- If `𝔠 = ℵ₂` and `2 ^ ℵ₁ = 𝔠` then every cardinal below the continuum has at most continuum many
subsets. -/
theorem power_le_continuum {V : Set ZFSet.{u}} [TransitiveModel V]
    (hc : ContinuumEqAleph2In V) (hp : PowerAleph1EqContinuumIn V) : ∀ S ∈ V,
      S ⊆ powersetIn V ZFSet.omega → ¬ HasInjectionIn V (powersetIn V ZFSet.omega) S →
      HasInjectionIn V (powersetIn V S) (powersetIn V ZFSet.omega) := by
  intro S hS _ hn
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hS1 : HasInjectionIn V S (aleph1In V) := by
    by_contra h
    exact hn (hasInjectionIn_trans (powersetIn_mem omega_mem) aleph2In_mem hS hc.2
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hS h1 h))
  exact hasInjectionIn_trans (powersetIn_mem hS) (powersetIn_mem h1) (powersetIn_mem omega_mem)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hS h1 hS1) hp

end Main

end TopologyByExample.Forcing.SplittingColumns
