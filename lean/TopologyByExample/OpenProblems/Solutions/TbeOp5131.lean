/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# TBE-OP-5131: a countable well-filtered Scott $T_0$ space that is not core-compact

The statement asks for a countable well-filtered $T_0$ space carrying the Scott topology of its
specialisation order that is not core-compact. The answer is yes: take the poset
`ManyChainsTop := Option (ℕ × ℕ)` consisting of countably many disjoint ascending chains
`{m} × ℕ` below a common top element `top`, equipped with its Scott topology (upward-closed sets
that, when containing `top`, meet every chain). Every compact set meets only finitely many chains,
so for any open neighbourhood `U` of `top` and compact `K₀`, `K₀ \ U` is finite, yielding
well-filteredness; yet no open neighbourhood `V` of `top` is way-below `univ`, refuting
core-compactness. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5131

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- Countably many disjoint ascending `ℕ`-chains below a common top element `none`. -/
def ManyChainsTop : Type := Option (ℕ × ℕ)

namespace ManyChainsTop

/-- The `k`-th point of the `m`-th chain. -/
def pt (m k : ℕ) : ManyChainsTop := some (m, k)

/-- The top element. -/
def top : ManyChainsTop := none

/-- The partial order on `ManyChainsTop`: `top` is greatest, and points on the same chain are
ordered by their second coordinate. -/
def mle : ManyChainsTop → ManyChainsTop → Prop
  | _, none => True
  | none, some _ => False
  | some (m₁, k₁), some (m₂, k₂) => m₁ = m₂ ∧ k₁ ≤ k₂

private lemma mle_antisymm {x y : ManyChainsTop} (hxy : mle x y) (hyx : mle y x) : x = y := by
  change Option (ℕ × ℕ) at x y
  rcases x with _ | ⟨m₁, k₁⟩ <;> rcases y with _ | ⟨m₂, k₂⟩
  · rfl
  · exact False.elim hxy
  · exact False.elim hyx
  · exact congrArg some (Prod.ext hxy.1 (le_antisymm hxy.2 hyx.2))

private lemma pt_or_top (x : ManyChainsTop) : x = top ∨ ∃ m k, x = pt m k := by
  change Option (ℕ × ℕ) at x
  rcases x with _ | ⟨m, k⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨m, k, rfl⟩

/-- `ManyChainsTop` is countable. -/
instance instCountable : Countable ManyChainsTop := inferInstanceAs (Countable (Option (ℕ × ℕ)))

/-- The Scott topology on `ManyChainsTop`. -/
instance instTopologicalSpace : TopologicalSpace ManyChainsTop where
  IsOpen U :=
    (∀ x ∈ U, ∀ y, mle x y → y ∈ U) ∧ (top ∈ U → ∀ m : ℕ, ∃ k : ℕ, pt m k ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun x hx y hxy ↦ ⟨hU.1 x hx.1 y hxy, hV.1 x hx.2 y hxy⟩, fun htop m ↦ ?_⟩
    obtain ⟨k₁, hk₁⟩ := hU.2 htop.1 m
    obtain ⟨k₂, hk₂⟩ := hV.2 htop.2 m
    exact ⟨max k₁ k₂, hU.1 _ hk₁ _ ⟨rfl, le_max_left _ _⟩, hV.1 _ hk₂ _ ⟨rfl, le_max_right _ _⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun x ⟨U, hUS, hxU⟩ y hxy ↦ ⟨U, hUS, (hS U hUS).1 x hxU y hxy⟩,
      fun ⟨U, hUS, htop⟩ m ↦ ?_⟩
    obtain ⟨k, hk⟩ := (hS U hUS).2 htop m
    exact ⟨k, U, hUS, hk⟩

private lemma isOpen_iff {U : Set ManyChainsTop} :
    IsOpen U ↔ (∀ x ∈ U, ∀ y, mle x y → y ∈ U) ∧ (top ∈ U → ∀ m : ℕ, ∃ k : ℕ, pt m k ∈ U) :=
  Iff.rfl

private lemma specLE_iff {x y : ManyChainsTop} : SpecLE x y ↔ mle x y := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    by_contra hnot
    change Option (ℕ × ℕ) at x y
    rcases y with _ | ⟨m₂, k₂⟩
    · exact hnot trivial
    · let U : Set ManyChainsTop :=
        {z | z = top ∨ ∃ m k, z = pt m k ∧ (m ≠ m₂ ∨ k₂ < k)}
      have hUo : IsOpen U := by
        refine ⟨fun a ha b hab ↦ ?_, fun _ m ↦ ⟨k₂ + 1, Or.inr ⟨m, k₂ + 1, rfl, Or.inr
          (Nat.lt_succ_self k₂)⟩⟩⟩
        rcases pt_or_top b with rfl | ⟨m', k', rfl⟩
        · exact Or.inl rfl
        · rcases ha with rfl | ⟨m, k, rfl, hmk⟩
          · exact False.elim hab
          · rcases hab with ⟨rfl, hkk'⟩
            refine Or.inr ⟨m, k', rfl, ?_⟩
            rcases hmk with hne | hlt
            · exact Or.inl hne
            · exact Or.inr (lt_of_lt_of_le hlt hkk')
      have hxU : x ∈ U := by
        rcases x with _ | ⟨m₁, k₁⟩
        · exact Or.inl rfl
        · refine Or.inr ⟨m₁, k₁, rfl, ?_⟩
          by_cases hm : m₁ = m₂
          · subst hm
            exact Or.inr (lt_of_not_ge fun hle ↦ hnot ⟨rfl, hle⟩)
          · exact Or.inl hm
      rcases h U hUo hxU with htop | ⟨m, k, hEq, hmk⟩
      · exact Option.some_ne_none (m₂, k₂) htop
      · have hpair := Option.some.inj hEq
        have hmEq : m₂ = m := congrArg Prod.fst hpair
        have hkEq : k₂ = k := congrArg Prod.snd hpair
        subst hmEq; subst hkEq
        rcases hmk with hne | hlt
        · exact hne rfl
        · exact lt_irrefl _ hlt
  · intro hxy U hU hxU
    exact hU.1 x hxU y hxy

/-- `ManyChainsTop` is $T_0$. -/
instance instT0Space : T0Space ManyChainsTop :=
  (t0Space_iff_inseparable _).2 fun _ _ h ↦
    mle_antisymm (specLE_iff.1 (specLE_iff_specializes.2 h.symm.specializes))
      (specLE_iff.1 (specLE_iff_specializes.2 h.specializes))

/-- `ManyChainsTop` carries the Scott topology of its specialisation order. -/
theorem scottTopologySpace : ScottTopologySpace ManyChainsTop where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hU
      refine ⟨IsOpen.isSaturated hU, fun D hDne hDdir s hs hsU ↦ ?_⟩
      rcases pt_or_top s with rfl | ⟨m, k, rfl⟩
      · by_cases htop : top ∈ D
        · exact ⟨top, htop, hsU⟩
        · obtain ⟨d₀, hd₀⟩ := hDne
          rcases pt_or_top d₀ with rfl | ⟨m₀, k₀, rfl⟩
          · exact (htop hd₀).elim
          · obtain ⟨kU, hkU⟩ := hU.2 hsU m₀
            have hnotbdd : ¬∀ d ∈ D, mle d (pt m₀ kU) := fun hbdd ↦
              specLE_iff.1 (hs.2 (pt m₀ kU) fun d hd ↦ specLE_iff.2 (hbdd d hd))
            push Not at hnotbdd
            obtain ⟨d, hdD, hdm⟩ := hnotbdd
            obtain ⟨c, hcD, hd₀c, hdc⟩ := hDdir _ hd₀ _ hdD
            rcases pt_or_top c with rfl | ⟨mc, kc, rfl⟩
            · exact (htop hcD).elim
            · have hmEq : m₀ = mc := (specLE_iff.1 hd₀c).1
              have hd_ne_top : d ≠ top := fun h ↦ htop (h ▸ hdD)
              rcases pt_or_top d with rfl | ⟨md, kd, rfl⟩
              · exact (hd_ne_top rfl).elim
              · have hmd : md = m₀ := (specLE_iff.1 hdc).1.trans hmEq.symm
                subst hmd
                have hgt : kU < kd := Nat.lt_of_not_ge fun hle ↦ hdm ⟨rfl, hle⟩
                exact ⟨pt md kd, hdD, hU.1 _ hkU _ ⟨rfl, le_of_lt hgt⟩⟩
      · by_cases hsD : pt m k ∈ D
        · exact ⟨pt m k, hsD, hsU⟩
        · exfalso
          cases k with
          | zero =>
            obtain ⟨d, hdD⟩ := hDne
            have hle : mle d (pt m 0) := specLE_iff.1 (hs.1 d hdD)
            rcases pt_or_top d with rfl | ⟨md, kd, rfl⟩
            · exact hle
            · have hmd : md = m := hle.1
              have hkd : kd = 0 := Nat.eq_zero_of_le_zero hle.2
              subst hmd; subst hkd
              exact hsD hdD
          | succ k' =>
            have hbdd : ∀ d ∈ D, SpecLE d (pt m k') := fun d hdD ↦ by
              have hle : mle d (pt m (k' + 1)) := specLE_iff.1 (hs.1 d hdD)
              rcases pt_or_top d with rfl | ⟨md, kd, rfl⟩
              · exact False.elim hle
              · have hmd : md = m := hle.1
                subst hmd
                have hne : kd ≠ k' + 1 := fun h ↦ hsD (h ▸ hdD)
                exact specLE_iff.2 ⟨rfl, Nat.lt_succ_iff.1 (lt_of_le_of_ne hle.2 hne)⟩
            have htop_le : mle (pt m (k' + 1)) (pt m k') := specLE_iff.1 (hs.2 _ hbdd)
            exact Nat.not_succ_le_self k' htop_le.2
    · rintro ⟨hsat, hdir⟩
      refine isOpen_iff.2 ⟨fun x hx y hxy ↦
        isSaturated_iff_forall_specLE.1 hsat x hx y (specLE_iff.2 hxy), fun htop m ↦ ?_⟩
      let D : Set ManyChainsTop := range (pt m)
      have hDne : D.Nonempty := ⟨pt m 0, 0, rfl⟩
      have hDdir : DirectedOn SpecLE D := by
        rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
        exact ⟨pt m (max a b), ⟨max a b, rfl⟩,
          specLE_iff.2 ⟨rfl, le_max_left a b⟩, specLE_iff.2 ⟨rfl, le_max_right a b⟩⟩
      have hDlub : IsSpecLUB D top := by
        refine ⟨fun d _ ↦ specLE_iff.2 trivial, fun u hu ↦ specLE_iff.2 ?_⟩
        rcases pt_or_top u with rfl | ⟨mu, ku, rfl⟩
        · trivial
        · have h := specLE_iff.1 (hu (pt m (ku + 1)) ⟨ku + 1, rfl⟩)
          exact False.elim (Nat.not_succ_le_self ku h.2)
      obtain ⟨_, ⟨k, rfl⟩, hkU⟩ := hdir D hDne hDdir top hDlub htop
      exact ⟨k, hkU⟩

private def sliceOpen (f : ℕ → ℕ) (N : ℕ) : Set ManyChainsTop :=
  {z | z = top ∨ ∃ m k, z = pt m k ∧ (m < N ∨ f m < k)}

private lemma isOpen_sliceOpen (f : ℕ → ℕ) (N : ℕ) : IsOpen (sliceOpen f N) := by
  refine isOpen_iff.2 ⟨fun a ha b hab ↦ ?_, fun _ m ↦
    ⟨f m + 1, Or.inr ⟨m, f m + 1, rfl, Or.inr (Nat.lt_succ_self _)⟩⟩⟩
  rcases pt_or_top b with rfl | ⟨m', k', rfl⟩
  · exact Or.inl rfl
  · rcases ha with rfl | ⟨m, k, rfl, hmk⟩
    · exact False.elim hab
    · rcases hab with ⟨rfl, hkk'⟩
      refine Or.inr ⟨m, k', rfl, ?_⟩
      rcases hmk with hmN | hfk
      · exact Or.inl hmN
      · exact Or.inr (lt_of_lt_of_le hfk hkk')

private lemma not_mem_sliceOpen (f : ℕ → ℕ) {N m : ℕ} (hNm : N ≤ m) :
    pt m (f m) ∉ sliceOpen f N := by
  rintro (h | ⟨m', k', hEq, hcond⟩)
  · exact Option.some_ne_none _ h
  · have hpair := Option.some.inj hEq
    have hm : m = m' := congrArg Prod.fst hpair
    have hk : f m = k' := congrArg Prod.snd hpair
    subst hm; subst hk
    rcases hcond with hlt | hlt
    · exact not_lt_of_ge hNm hlt
    · exact lt_irrefl _ hlt

private lemma univ_subset_iUnion_sliceOpen (f : ℕ → ℕ) :
    (univ : Set ManyChainsTop) ⊆ ⋃ N : ℕ, sliceOpen f N := by
  intro x _
  rcases pt_or_top x with rfl | ⟨m, k, rfl⟩
  · exact mem_iUnion.2 ⟨0, Or.inl rfl⟩
  · exact mem_iUnion.2 ⟨m + 1, Or.inr ⟨m, k, rfl, Or.inl (Nat.lt_succ_self m)⟩⟩

/-- `ManyChainsTop` is not core-compact: no open neighbourhood of `top` is way-below `univ`. -/
theorem not_coreCompactSpace : ¬CoreCompactSpace ManyChainsTop := by
  intro hcc
  obtain ⟨V, hVo, htopV, -, hwb⟩ := hcc.exists_wayBelowOpen univ isOpen_univ top trivial
  choose f hf using hVo.2 htopV
  let 𝒰 : Set (Set ManyChainsTop) := range (sliceOpen f)
  have h𝒰o : ∀ W ∈ 𝒰, IsOpen W := by
    rintro _ ⟨N, rfl⟩
    exact isOpen_sliceOpen f N
  have hcov : (univ : Set ManyChainsTop) ⊆ ⋃₀ 𝒰 := by
    rw [sUnion_range]
    exact univ_subset_iUnion_sliceOpen f
  obtain ⟨ℱ, hℱ𝒰, hℱfin, hVℱ⟩ := hwb 𝒰 h𝒰o hcov
  have hNfin : {N : ℕ | sliceOpen f N ∈ ℱ}.Finite := by
    classical
    refine (hℱfin.image fun W : Set ManyChainsTop ↦
      if h : ∃ N, sliceOpen f N = W then h.choose else 0).subset ?_
    intro N hN
    have hex : ∃ M, sliceOpen f M = sliceOpen f N := ⟨N, rfl⟩
    refine ⟨sliceOpen f N, hN, ?_⟩
    dsimp only
    rw [dite_eq_left hex]
    by_contra hne
    set M := hex.choose
    have hEq := hex.choose_spec
    rcases lt_or_gt_of_ne hne with hMN | hNM
    · have hmem : pt M (f M) ∈ sliceOpen f N := Or.inr ⟨M, f M, rfl, Or.inl hMN⟩
      rw [← hEq] at hmem
      exact not_mem_sliceOpen f le_rfl hmem
    · have hmem : pt N (f N) ∈ sliceOpen f M := Or.inr ⟨N, f N, rfl, Or.inl hNM⟩
      rw [hEq] at hmem
      exact not_mem_sliceOpen f le_rfl hmem
  classical
  let M : ℕ := hNfin.toFinset.sup id + 1
  obtain ⟨W, hWℱ, hMW⟩ := mem_sUnion.1 (hVℱ (hf M))
  obtain ⟨N, rfl⟩ := hℱ𝒰 hWℱ
  have hNM : N ≤ M := le_trans (Finset.le_sup (f := id) (hNfin.mem_toFinset.2 hWℱ))
    (Nat.le_succ _)
  exact not_mem_sliceOpen f hNM hMW

private lemma finite_chains_of_isCompact {K : Set ManyChainsTop} (hK : IsCompact K) :
    {m : ℕ | ∃ k, pt m k ∈ K}.Finite := by
  classical
  let S : Set ℕ := {m : ℕ | ∃ k, pt m k ∈ K}
  by_contra hSinf
  let f : ℕ → ℕ := fun m ↦ if h : ∃ k, pt m k ∈ K then h.choose else 0
  have hf : ∀ m ∈ S, pt m (f m) ∈ K := fun m hm ↦ by
    have hm' : ∃ k, pt m k ∈ K := hm
    dsimp only [f]
    rw [dite_eq_left hm']
    exact hm'.choose_spec
  have hcov : K ⊆ ⋃ N : ℕ, sliceOpen f N := (subset_univ K).trans (univ_subset_iUnion_sliceOpen f)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (sliceOpen f) (isOpen_sliceOpen f) hcov
  let M : ℕ := t.sup id
  have hfin : {m : ℕ | m < M}.Finite := finite_lt_nat M
  obtain ⟨m, hmS, hge⟩ := (Set.Infinite.sdiff hSinf hfin).nonempty
  have hMm : M ≤ m := not_lt.1 hge
  obtain ⟨N, hNt, hmN⟩ := mem_iUnion₂.1 (ht (hf m hmS))
  have hNm : N ≤ m := (Finset.le_sup (f := id) hNt).trans hMm
  exact not_mem_sliceOpen f hNm hmN

/-- `ManyChainsTop` is well-filtered. -/
instance instWellFilteredSpace : WellFilteredSpace ManyChainsTop where
  exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦 U hU hsub := by
    by_cases htopU : top ∈ U
    · obtain ⟨K₀, hK₀⟩ := h𝒦ne
      have hFfin : {m : ℕ | ∃ k, pt m k ∈ K₀}.Finite := finite_chains_of_isCompact (h𝒦 K₀ hK₀).1
      choose g hg using hU.2 htopU
      have hdiff_fin : (K₀ \ U).Finite := by
        refine (hFfin.biUnion fun m _ ↦ (finite_lt_nat (g m)).image (pt m)).subset ?_
        rintro x ⟨hxK₀, hxU⟩
        rcases pt_or_top x with rfl | ⟨m, k, rfl⟩
        · exact (hxU htopU).elim
        · refine mem_biUnion ⟨k, hxK₀⟩ ⟨k, ?_, rfl⟩
          exact Nat.lt_of_not_ge fun hle ↦ hxU (hU.1 _ (hg m) _ ⟨rfl, hle⟩)
      suffices H : ∀ F : Set ManyChainsTop, F.Finite → ∀ K ∈ 𝒦, K \ U ⊆ F → ∃ K' ∈ 𝒦, K' ⊆ U from
        H _ hdiff_fin K₀ hK₀ subset_rfl
      intro F hF
      induction F, hF using Set.Finite.induction_on with
      | empty =>
        intro K hK hKU
        exact ⟨K, hK, fun y hy ↦ by_contra fun h ↦ hKU ⟨hy, h⟩⟩
      | @insert y F _ _ ih =>
        intro K hK hKU
        by_cases hyU : y ∈ U
        · exact ih K hK fun z hz ↦ (hKU hz).resolve_left fun h ↦ hz.2 (h ▸ hyU)
        · have hy : y ∉ ⋂₀ 𝒦 := fun h ↦ hyU (hsub h)
          obtain ⟨Ky, hKy, hyKy⟩ : ∃ Ky ∈ 𝒦, y ∉ Ky := by simpa [mem_sInter] using hy
          obtain ⟨K', hK', hKK', hKyK'⟩ := h𝒦dir K hK Ky hKy
          refine ih K' hK' fun z hz ↦ (hKU ⟨hKK' hz.1, hz.2⟩).resolve_left ?_
          rintro rfl
          exact hyKy (hKyK' hz.1)
    · have htop : top ∉ ⋂₀ 𝒦 := fun h ↦ htopU (hsub h)
      obtain ⟨K, hK, htopK⟩ : ∃ K ∈ 𝒦, top ∉ K := by simpa [mem_sInter] using htop
      refine ⟨K, hK, fun y hy ↦ ?_⟩
      exact (htopK (isSaturated_iff_forall_specLE.1 (h𝒦 K hK).2 y hy top
        (specLE_iff.2 trivial))).elim

end ManyChainsTop

/-- TBE-OP-5131: `ManyChainsTop` is a countable well-filtered Scott $T_0$ space that is not
core-compact. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x013WellFilteredAndScottAndNotCoreCompactAH99D4CB :=
  ⟨ManyChainsTop, inferInstance,
    ManyChainsTop.not_coreCompactSpace,
    inferInstance,
    ManyChainsTop.scottTopologySpace,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5131
