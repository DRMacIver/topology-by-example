/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapBorelSplice

/-!
# Constructing coherent `BorelGuideLevel` sequences for Case 2 (`C_l ↾ B`)

Bundles a `TagPartition`-indexed `BorelTable` together with its maximal-guide
family `g`, top-cone fallback outside `InSliceUpTo n`, and simultaneous
antichain mixing, and proves:

1. `mem_mapName_of_checkPool` and `def_mapName_on_checkPool`: depth-1
   definability of `i.mapName` on `checkPool M Q D` (using `mapName_check_eq`).
2. `def_mapName_filter` and `mapName_mem_filterPool`: definability and
   closure of `i.mapName` on `powersetIn M (checkPool M _ D × _.P)`.
3. `BorelGuideLevel`: the level-`n` bundle for a Case 2 cone `C_l ↾ B`.
4. `build_borel_guide_base`: constructs level `0` on slice `0`.
5. `build_borel_guide_step`: extends level `n` to level `n + 1` along any
   complete embedding `i : CompleteEmbedding Q P` fixing `∅`, using
   `InSliceUpTo n` on **both** guide index `r` and entry tag `ξ`:
   - for `r` in `InSliceUpTo n`, `g_new r` extends `g_old r`,
   - for `r` in slice `n + 1`, `g_new r` is seeded fresh with `decPos`
     (so `g_new` covers **all** of `(cone₁.poset hG).P`!),
   - for `r` outside `InSliceUpTo (n + 1)`, `g_new r = g_new baseTag`,
   - for `r, ξ` in `InSliceUpTo n`, `T_new (r, ξ)` agrees **strictly** with
     `T_old (r, ξ)` (`val G (apply T_new (r, ξ)) = val (i.preimage G) (apply T_old (r, ξ))`),
   - for `ξ` outside `InSliceUpTo (n + 1)`, `T_new (r, ξ)` evaluates to `val G B₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta
open CaptureFormula TreePoset

/-! ### 1. Depth-1 definability of `i.mapName` on `checkPool` -/

/-- Exact characterization of `i.mapName c` for `c ∈ checkPool M Q D`. -/
theorem mem_mapName_of_checkPool {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {D c z : ZFSet.{u}} (hDm : D ∈ M.carrier) (hc : c ∈ checkPool M Q D) :
    z ∈ i.mapName c ↔
      ∃ t ∈ RandomGuess.checks ∅ D, ∃ q ∈ Q.P,
        ZFSet.pair t q ∈ c ∧ z = ZFSet.pair t (apply i.fn q) := by
  have hasub := ((mem_powersetIn
    (prod_mem (RandomGuess.checks_mem (empty_mem M.carrier) hDm) Q.P_mem)).mp hc).2
  rw [i.mem_mapName]
  constructor
  · rintro ⟨σ, q, hσq, hqQ, rfl⟩
    obtain ⟨hσc, _⟩ := ZFSet.pair_mem_prod.mp (hasub hσq)
    obtain ⟨t, htD, rfl⟩ := RandomGuess.mem_checks.mp hσc
    rw [mapName_check_eq i hQ0 hP0 t]
    exact ⟨check ∅ t, RandomGuess.mem_checks.mpr ⟨t, htD, rfl⟩, q, hqQ, hσq, rfl⟩
  · rintro ⟨t, htC, q, hqQ, htq, rfl⟩
    obtain ⟨t₀, _, rfl⟩ := RandomGuess.mem_checks.mp htC
    exact ⟨check ∅ t₀, q, htq, hqQ, by rw [mapName_check_eq i hQ0 hP0 t₀]⟩

/-- `y = i.mapName c` is definable on `c ∈ checkPool M Q D`. -/
theorem def_mapName_on_checkPool {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {D : ZFSet.{u}} (hDm : D ∈ M.carrier) :
    Definable2 M.carrier fun y c ↦ c ∈ checkPool M Q D ∧ y = i.mapName c := by
  have hCPQ : checkPool M Q D ∈ M.carrier := checkPool_mem hDm
  have _ : RandomGuess.checks ∅ D ∈ M.carrier := RandomGuess.checks_mem (empty_mem _) hDm
  have _ := Q.P_mem; have _ := P.P_mem; have _ := i.fn_mem
  have h : Definable2 M.carrier fun y c ↦
      c ∈ checkPool M Q D ∧
      (∀ z ∈ M.carrier, z ∈ y ↔ ∃ t ∈ RandomGuess.checks ∅ D, ∃ q ∈ Q.P,
        ZFSet.pair t q ∈ c ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ z = ZFSet.pair t r) := by
    zfdef
  exact h.of_iff fun ρ hρ ↦ and_congr_right fun hc ↦ by
    have hm1 := hρ 0
    have hm2 := i.mapName_mem (TransitiveModel.trans hCPQ hc)
    have hiff : ∀ z ∈ M.carrier,
        (∃ t ∈ RandomGuess.checks ∅ D, ∃ q ∈ Q.P, ZFSet.pair t q ∈ ρ 1 ∧
          ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ z = ZFSet.pair t r) ↔
        z ∈ i.mapName (ρ 1) := fun z _ ↦ by
      rw [mem_mapName_of_checkPool i hQ0 hP0 hDm hc]
      refine exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun q ↦ and_congr_right fun hqQ ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun ⟨r, _, hqr, hz⟩ ↦
          hz.trans (by rw [apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqr]),
        fun hz ↦ ⟨apply i.fn q, i.apply_mem_P hqQ, CaptureVertices.graph i.isFunc hqQ, hz⟩⟩
    constructor
    · intro hz
      refine ZFSet.ext fun z ↦ ?_
      by_cases hzm : z ∈ M.carrier
      · rw [hz z hzm, hiff z hzm]
      · exact ⟨fun h1 ↦ (hzm (TransitiveModel.trans hm1 h1)).elim,
          fun h1 ↦ (hzm (TransitiveModel.trans hm2 h1)).elim⟩
    · intro he z hzm; rw [he, hiff z hzm]

/-- `y = i.mapName F` is definable for a `checkPool`-filter name
`F ∈ powersetIn M (checkPool M Q D × Q.P)`. -/
theorem def_mapName_filter {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {D : ZFSet.{u}} (hDm : D ∈ M.carrier) :
    Definable2 M.carrier fun y F ↦
      F ∈ powersetIn M.carrier (ZFSet.prod (checkPool M Q D) Q.P) ∧ y = i.mapName F := by
  have hCPQ : checkPool M Q D ∈ M.carrier := checkPool_mem hDm
  have _ : checkPool M P D ∈ M.carrier := checkPool_mem hDm
  have hpowQ := powersetIn_mem (prod_mem hCPQ Q.P_mem)
  have _ := Q.P_mem; have _ := P.P_mem; have _ := i.fn_mem
  have hdm := def_mapName_on_checkPool i hQ0 hP0 hDm
  have h : Definable2 M.carrier fun y F ↦
      F ∈ powersetIn M.carrier (ZFSet.prod (checkPool M Q D) Q.P) ∧
      (∀ z ∈ M.carrier, z ∈ y ↔ ∃ c ∈ checkPool M Q D, ∃ q ∈ Q.P,
        ZFSet.pair c q ∈ F ∧ ∃ c' ∈ checkPool M P D, (c ∈ checkPool M Q D ∧ c' = i.mapName c) ∧
        ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ z = ZFSet.pair c' r) := by
    zfdef [hdm]
  exact h.of_iff fun ρ hρ ↦ and_congr_right fun hF ↦ by
    have hFsub := ((mem_powersetIn (prod_mem hCPQ Q.P_mem)).mp hF).2
    have hm1 := hρ 0
    have hm2 := i.mapName_mem (TransitiveModel.trans hpowQ hF)
    have hiff : ∀ z ∈ M.carrier,
        (∃ c ∈ checkPool M Q D, ∃ q ∈ Q.P, ZFSet.pair c q ∈ ρ 1 ∧
          ∃ c' ∈ checkPool M P D, (c ∈ checkPool M Q D ∧ c' = i.mapName c) ∧
          ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ z = ZFSet.pair c' r) ↔
        z ∈ i.mapName (ρ 1) := fun z _ ↦ by
      rw [i.mem_mapName]
      constructor
      · rintro ⟨c, _, q, hqQ, hcq, _, _, ⟨_, rfl⟩, r, _, hqr, hz⟩
        exact ⟨c, q, hcq, hqQ,
          hz.trans (by rw [apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqr])⟩
      · rintro ⟨c, q, hcq, hqQ, hz⟩
        have hc := (ZFSet.pair_mem_prod.mp (hFsub hcq)).1
        exact ⟨c, hc, q, hqQ, hcq, i.mapName c, mapName_mem_checkPool i hQ0 hP0 hDm hc,
          ⟨hc, rfl⟩, apply i.fn q, i.apply_mem_P hqQ, CaptureVertices.graph i.isFunc hqQ, hz⟩
    constructor
    · intro hz
      refine ZFSet.ext fun z ↦ ?_
      by_cases hzm : z ∈ M.carrier
      · rw [hz z hzm, hiff z hzm]
      · exact ⟨fun h1 ↦ (hzm (TransitiveModel.trans hm1 h1)).elim,
          fun h1 ↦ (hzm (TransitiveModel.trans hm2 h1)).elim⟩
    · intro he z hzm; rw [he, hiff z hzm]

/-- `i.mapName` preserves membership in `powersetIn M (checkPool M _ D × _.P)`. -/
theorem mapName_mem_filterPool {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {D F : ZFSet.{u}} (hDm : D ∈ M.carrier)
    (hF : F ∈ powersetIn M.carrier (ZFSet.prod (checkPool M Q D) Q.P)) :
    i.mapName F ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P) := by
  obtain ⟨hFm, hFsub⟩ := (mem_powersetIn (prod_mem (checkPool_mem hDm) Q.P_mem)).mp hF
  refine (mem_powersetIn (prod_mem (checkPool_mem hDm) P.P_mem)).mpr
    ⟨i.mapName_mem hFm, fun z hz ↦ ?_⟩
  obtain ⟨c, q, hcq, hqQ, rfl⟩ := i.mem_mapName.mp hz
  have hc := (ZFSet.pair_mem_prod.mp (hFsub hcq)).1
  exact ZFSet.pair_mem_prod.mpr ⟨mapName_mem_checkPool i hQ0 hP0 hDm hc, i.apply_mem_P hqQ⟩

/-! ### 2. `BorelGuideLevel` bundle and helpers -/

private def memTestRBB : Requirement.{u} where
  test := fun _ _ x a _ _ ↦ x ∈ a
  uniform := by uform

private def hasEvalPairRBB : Requirement.{u} where
  test := fun V _ a b xl _ ↦
    ∃ X ∈ V, ∃ l ∈ V, xl = ZFSet.pair X l ∧ HasEval V X l a b
  uniform := by
    have hev : Uniform.{u} fun V _ ρ ↦ HasEval V (ρ 1) (ρ 0) (ρ 2) (ρ 3) :=
      (uniform_hasEval.reindex
        (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).of_iff fun _ _ _ _ ↦ Iff.rfl
    have hbody := (eq (.var 4) (Term.pair (.var 1) (.var 0))).and hev
    exact (ex (ex hbody)).of_iff fun _ _ _ _ ↦ Iff.rfl

private def interMemRBB : Requirement.{u} where
  test := fun _ _ x a b _ ↦ x ∈ a ∧ x ∈ b
  uniform := by uform

private theorem clip_to_codeBase_rbb {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {l : ZFSet.{u}} (ho : P.one = ∅) (hl : l ∈ M.carrier)
    {c₀ : ZFSet.{u}} (hc : Name P c₀) :
    ∃ c₁ ∈ checkPool M P (codeBase l),
      ∀ H, IsGeneric P H → val H c₁ = val H c₀ ∩ codeBase l := by
  have hB := codeBase_mem (V := M.carrier) hl
  have hPm := P.P_mem; have hlem := P.le_mem
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) h0m).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ hx ↦ check_mem h0m hx
  have hfdef : Definable2 M.carrier
      (fun p t ↦ memTestRBB.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀) :=
    memTestRBB.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const hc.mem) (.const hc.mem) (.const hc.mem)
  let c₁ := ZFSet.sep (fun z ↦ ∃ t ∈ codeBase l, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      memTestRBB.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀)
    (ZFSet.prod (RandomGuess.checks ∅ (codeBase l)) P.P)
  have hc₁m : c₁ ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hck, hcm, hfdef])
      (prod_mem (RandomGuess.checks_mem h0m hB) hPm)
  refine ⟨c₁, (mem_powersetIn (prod_mem (RandomGuess.checks_mem h0m hB) hPm)).mpr
    ⟨hc₁m, ZFSet.sep_subset⟩, fun H hH ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ H := ho ▸ hH.one_mem
  ext t; rw [ZFSet.mem_inter]
  constructor
  · intro ht
    obtain ⟨c, p, hcp, hpH, heq⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, t₀, ht₀, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    have hm := (memTestRBB.forced_iff
      (check_name ho (TransitiveModel.trans hB ht₀)) hc hc hc hp₀).mp hf H hH hpH
    change val H (check ∅ t) ∈ val H c₀ at hm
    exact ⟨by rwa [val_check h0] at hm, ht₀⟩
  · rintro ⟨htc, htB⟩
    have hchk := check_name ho (TransitiveModel.trans hB htB)
    have hm : val H (check ∅ t) ∈ val H c₀ := by rwa [val_check h0]
    obtain ⟨p, hpH, hf⟩ := (memTestRBB.truth hchk hc hc hc hH).mp hm
    exact Forcing.mem_val.mpr ⟨check ∅ t, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨t, htB, rfl⟩, hH.subset hpH⟩,
        t, htB, p, hH.subset hpH, rfl, hf⟩, hpH, val_check h0 t⟩

/-- Build a `P`-name inside `checkPool M P D` evaluating to `val G a ∩ val G b`. -/
private theorem inter_checkPool_rbb {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (ho : P.one = ∅) {D a b : ZFSet.{u}} (hDm : D ∈ M.carrier)
    (ha : Name P a) (hb : Name P b)
    (ha_sub : ∀ G, IsGeneric P G → val G a ⊆ D) :
    ∃ c ∈ checkPool M P D, ∀ G, IsGeneric P G → val G c = val G a ∩ val G b := by
  have hPm := P.P_mem; have hlem := P.le_mem
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) h0m).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ hx ↦ check_mem h0m hx
  have hfdef : Definable2 M.carrier
      (fun p t ↦ interMemRBB.Forced M.carrier P.P P.le p (check ∅ t) a b ∅) :=
    interMemRBB.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const ha.mem) (.const hb.mem) (.const h0m)
  let c := ZFSet.sep (fun z ↦ ∃ t ∈ D, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      interMemRBB.Forced M.carrier P.P P.le p (check ∅ t) a b ∅)
    (ZFSet.prod (RandomGuess.checks ∅ D) P.P)
  have hcmem : c ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hck, hcm, hfdef])
      (prod_mem (RandomGuess.checks_mem h0m hDm) hPm)
  have h0N : Name P ∅ := ⟨h0m, isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  refine ⟨c, (mem_powersetIn (prod_mem (RandomGuess.checks_mem h0m hDm) hPm)).mpr
    ⟨hcmem, ZFSet.sep_subset⟩, fun G hG ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext t; rw [ZFSet.mem_inter]
  constructor
  · intro ht
    obtain ⟨w, p, hwp, hpG, heq⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, t₀, ht₀, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp hwp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    have hm := (interMemRBB.forced_iff
      (check_name ho (TransitiveModel.trans hDm ht₀)) ha hb h0N hp₀).mp hf G hG hpG
    change val G (check ∅ t) ∈ val G a ∧ val G (check ∅ t) ∈ val G b at hm
    rwa [val_check h0] at hm
  · rintro ⟨hta, htb⟩
    have htD : t ∈ D := ha_sub G hG hta
    have hchk := check_name ho (TransitiveModel.trans hDm htD)
    have hm : interMemRBB.test (M.extend P hG).carrier
        (val G (check ∅ t)) (val G a) (val G b) (val G ∅) := by
      change val G (check ∅ t) ∈ val G a ∧ val G (check ∅ t) ∈ val G b
      rw [val_check h0]; exact ⟨hta, htb⟩
    obtain ⟨p, hpG, hf⟩ := (interMemRBB.truth hchk ha hb h0N hG).mp hm
    exact Forcing.mem_val.mpr ⟨check ∅ t, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨t, htD, rfl⟩, hG.subset hpG⟩,
        t, htD, p, hG.subset hpG, rfl, hf⟩, hpG, val_check h0 t⟩

/-- Helper: `apply T (pair r η)` is definable in `(c, η)` for fixed `T, r`. -/
private theorem def_apply_pair_rbb {M : CTM.{u}} {T r : ZFSet.{u}}
    (hT : T ∈ M.carrier) (hr : r ∈ M.carrier) :
    Definable2 M.carrier fun c η ↦ c = apply T (ZFSet.pair r η) := by
  have _ := hT; have _ := hr; zfdef [def_app, app_mem]

set_option linter.longDeclaration false in
/-- Helper: a single `G`-independent tag `η` for a `P`-name `b` always inside
guide `r` of a `BorelTable` built by `exists_borel_table_of_guides_code`. -/
private theorem table_code_tag_rbb {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X l B g T b r : ZFSet.{u}} (cone : BorelConeName P X l B)
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g n)))
    (hT_code : ∀ n ∈ aleph1In M.carrier, ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ ξ ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
        ∀ A ∈ val G (apply g n),
          HasEval (M.extend _ hg).carrier X l (val G a) A →
            val G (apply T (ZFSet.pair n ξ)) = A)
    (hr : r ∈ aleph1In M.carrier) (hbN : Name P b)
    (hbg : ∀ G, ∀ _hg : IsGeneric P G, val G b ∈ val G (apply g r)) :
    ∃ η ∈ aleph1In M.carrier, ∀ G, ∀ _hg : IsGeneric P G,
      val G (apply T (ZFSet.pair r η)) = val G b := by
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hPm := P.P_mem; have hlem := P.le_mem; have ho : P.one = ∅ := cone.top
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName P.one_mem_P (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have h0N : Name P ∅ := ⟨h0m, isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  have hGood_def : Definable2 M.carrier fun q c ↦
      c ∈ niceCodeNames M.carrier P.P P.le l ∧
      hasEvalPairRBB.Forced M.carrier P.P P.le q c b xl ∅ := by
    have hf := hasEvalPairRBB.forced_term (.const hPm) (.const hlem) (.var 0)
      (.var 1) (.const hbN.mem) (.const hxl.mem) (.const h0m)
    zfdef [hf]
  let S := ZFSet.sep (fun q ↦ ∃ c ∈ niceCodeNames M.carrier P.P P.le l,
    hasEvalPairRBB.Forced M.carrier P.P P.le q c b xl ∅) P.P
  have hSm : S ∈ M.carrier := by
    have hf : Definable2 M.carrier fun c q ↦
        hasEvalPairRBB.Forced M.carrier P.P P.le q c b xl ∅ :=
      hasEvalPairRBB.forced_term (.const hPm) (.const hlem) (.var 1)
        (.var 0) (.const hbN.mem) (.const hxl.mem) (.const h0m)
    exact sep_mem_of_definable (by zfdef [hf]) hPm
  have hS_dense : ∀ q₀ ∈ P.P, ∃ q ∈ S, P.Le q q₀ := by
    intro q₀ hq₀
    obtain ⟨G, hG, hq₀G⟩ := exists_generic M P hq₀
    have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
    have hreal : ∀ t ∈ tuples (M.extend P hG).carrier X l,
        apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := fun t ht ↦ by
      have htf := (mem_tuples (hsub cone.hx) cone.hl).mp ht
      exact apply_mem_codomain (ZFSet.mem_funs.mp (hreals _ (apply_mem_codomain htf hl0)))
        (zfNat_mem_omega 0)
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hG.one_mem, val_check (ho ▸ hG.one_mem), val_check (ho ▸ hG.one_mem)]
    have hbB := (mem_positives.mp ((hgFil G hG r hr).sub _ (hbg G hG)).1).1
    obtain ⟨C, hCm, hCE⟩ := exists_code_of_borel (hsub cone.hx) cone.hl hl0 hreal hbB
    obtain ⟨c₀, hc₀m, hc₀n, rfl⟩ := hCm
    obtain ⟨c₁, hc₁P, hc₁_val⟩ := clip_to_codeBase_rbb ho hlv ⟨hc₀m, hc₀n⟩
    have hc₁_eq : val G c₁ = val G c₀ := by
      rw [hc₁_val G hG]
      exact ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
        fun h ↦ ZFSet.mem_inter.mpr ⟨h, hCE.1 h⟩⟩
    obtain ⟨c, hc, hval_eq⟩ := niceCodeNames_represents ho hlv
      (isName_of_mem_checkPool ho (codeBase_mem hlv) hc₁P)
      (fun H hH ↦ by rw [hc₁_val H hH]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    have hcN : Name P c := niceCodeName_isName ho hlv hc
    have htest : hasEvalPairRBB.test (M.extend P hG).carrier
        (val G c) (val G b) (val G xl) (val G ∅) :=
      ⟨X, hsub cone.hx, l, hsub hlv, hxlV, by rwa [hval_eq G hG, hc₁_eq]⟩
    obtain ⟨q₁, hq₁G, hf₁⟩ := (hasEvalPairRBB.truth hcN hbN hxl h0N hG).mp htest
    obtain ⟨q, hqG, hqq₀, hqq₁⟩ := hG.directed hq₀G hq₁G
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc,
      (hasEvalPairRBB.forced_iff hcN hbN hxl h0N (hG.subset hqG)).mpr
        fun H hH hqH ↦ (hasEvalPairRBB.forced_iff hcN hbN hxl h0N (hG.subset hq₁G)).mp hf₁
          H hH (hH.upward hqH (hG.subset hq₁G) hqq₁)⟩, hqq₀⟩
  obtain ⟨E, hE, hES, hEmax⟩ := exists_max_antichain_in_subset P hSm ZFSet.sep_subset
  have hE_pred : ∀ q₀ ∈ P.P, ∃ q ∈ E, P.Compat q₀ q := fun q₀ hq₀ ↦ by
    obtain ⟨q₁, hq₁S, h10⟩ := hS_dense q₀ hq₀
    obtain ⟨q, hqE, w, hw, hw1, hwq⟩ := hEmax q₁ hq₁S
    exact ⟨q, hqE, w, hw, hw1.trans h10, hwq⟩
  obtain ⟨hEm, hEanti⟩ := (mem_antichainsIn P).mp hE
  have hEP : E ⊆ P.P := fun _ hq ↦ ZFSet.sep_subset (hES hq)
  obtain ⟨cfn, hcfn_m, hcfn_f, hcfn_spec⟩ :=
    exists_selector_of_definable hEm hNC hGood_def fun q hq ↦
      let ⟨c, hc, hf⟩ := (ZFSet.mem_sep.mp (hES hq)).2; ⟨c, hc, hc, hf⟩
  let c_mix := ZFSet.sep (fun z ↦ ∃ w ∈ codeBaseCk l, ∃ s' ∈ P.P,
    z = ZFSet.pair w s' ∧ ∃ q ∈ E, P.Le s' q ∧ ∃ s'' ∈ P.P, P.Le s' s'' ∧
      ZFSet.pair w s'' ∈ apply cfn q)
    (ZFSet.prod (codeBaseCk l) P.P)
  have hc_mix_m : c_mix ∈ M.carrier := by
    have _ := hcfn_m; have _ := hEm
    exact sep_mem_of_definable (by zfdef [def_app, app_mem, CapturePatterns.le_def P])
      (prod_mem hC hPm)
  have hc_mix_name : Name P c_mix := ⟨hc_mix_m, by
    rw [isName_iff]; intro z hz
    obtain ⟨-, w, hw, s', hs', rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨w₀, hw₀, rfl⟩ := RandomGuess.mem_checks.mp hw
    exact ⟨check ∅ w₀, s', rfl, hs',
      (check_name ho (TransitiveModel.trans (codeBase_mem hlv) hw₀)).isName⟩⟩
  have hcmix_val : ∀ G, ∀ _hg : IsGeneric P G,
      ∀ q ∈ E, q ∈ G → val G c_mix = val G (apply cfn q) := by
    intro G hg q hqE hqG
    have hcq := apply_mem_codomain hcfn_f hqE
    obtain ⟨_, hcq_sub, _⟩ := (mem_niceCodeNames hPm hlv).mp hcq
    ext x; constructor
    · intro hx
      obtain ⟨w, s', hws, hsG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨-, w₀, -, s₀, -, hpair, q', hq'E, hseq, s'', hs''P, hss', hmem'⟩ :=
        ZFSet.mem_sep.mp hws
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hq'G : q' ∈ G := hg.upward hsG (hEP hq'E) hseq
      have hqq' : q' = q := by
        by_contra hne
        exact hEanti.2 q' hq'E q hqE hne
          (let ⟨z, hzG, hz1, hz2⟩ := hg.directed hq'G hqG; ⟨z, hg.subset hzG, hz1, hz2⟩)
      subst hqq'
      exact Forcing.mem_val.mpr ⟨w, s'', hmem', hg.upward hsG hs''P hss', rfl⟩
    · intro hx
      obtain ⟨w, s', hws, hsG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨hwC, hsP⟩ := ZFSet.pair_mem_prod.mp (hcq_sub hws)
      obtain ⟨z, hzG, hzs, hzq⟩ := hg.directed hsG hqG
      have hzP := hg.subset hzG
      exact Forcing.mem_val.mpr ⟨w, z, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hwC, hzP⟩, w, hwC, z, hzP, rfl,
          q, hqE, hzq, s', hsP, hzs, hws⟩, hzG, rfl⟩
  have hcmix_sub : ∀ G, ∀ hg : IsGeneric P G, val G c_mix ⊆ codeBase l := by
    intro G hg
    have hD_Em : ZFSet.sep (fun s' ↦ ∃ q ∈ E, P.Le s' q) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) hPm
    obtain ⟨s', hsG, hsD⟩ := hg.meets_dense _ hD_Em fun s₀ hs₀ ↦ by
      obtain ⟨q, hqE, w, hw, hws, hwq⟩ := hE_pred s₀ hs₀
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hws⟩
    obtain ⟨q, hqE, hsq⟩ := (ZFSet.mem_sep.mp hsD).2
    rw [hcmix_val G hg q hqE (hg.upward hsG (hEP hqE) hsq)]
    have hcq := apply_mem_codomain hcfn_f hqE
    intro x hx
    obtain ⟨w, s'', hws, _, rfl⟩ := Forcing.mem_val.mp hx
    have hwC := (ZFSet.pair_mem_prod.mp (((mem_niceCodeNames hPm hlv).mp hcq).2.1 hws)).1
    obtain ⟨w₀, _, rfl⟩ := RandomGuess.mem_checks.mp hwC
    rwa [val_check (ho ▸ hg.one_mem)]
  obtain ⟨a_mix, ha_mix, hval_amix⟩ := niceCodeNames_represents ho hlv hc_mix_name hcmix_sub
  obtain ⟨η, hη, hη_eq⟩ := hT_code r hr a_mix ha_mix
  refine ⟨η, hη, fun G hg ↦ ?_⟩
  have hD_Em : ZFSet.sep (fun s' ↦ ∃ q ∈ E, P.Le s' q) P.P ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) hPm
  obtain ⟨s', hsG, hsD⟩ := hg.meets_dense _ hD_Em fun s₀ hs₀ ↦ by
    obtain ⟨q, hqE, w, hw, hws, hwq⟩ := hE_pred s₀ hs₀
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hws⟩
  obtain ⟨q, hqE, hsq⟩ := (ZFSet.mem_sep.mp hsD).2
  have hqG : q ∈ G := hg.upward hsG (hEP hqE) hsq
  have hcN : Name P (apply cfn q) := niceCodeName_isName ho hlv (apply_mem_codomain hcfn_f hqE)
  have hxlV : val G xl = ZFSet.pair X l := by
    rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
  have htest := (hasEvalPairRBB.forced_iff hcN hbN hxl h0N (hEP hqE)).mp
    (hcfn_spec q hqE).2 G hg hqG
  obtain ⟨X', -, l', -, hxl', hEv⟩ := htest
  rw [hxlV] at hxl'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxl'
  have hEv' : HasEval (M.extend P hg).carrier X l (val G a_mix) (val G b) := by
    rwa [hval_amix G hg, hcmix_val G hg q hqE hqG]
  exact hη_eq G hg _ (hbg G hg) hEv'

set_option linter.longDeclaration false in
/-- Helper: mixing inside slice `m` of a `BorelTable` `T` agreeing with
`T_base` on slice `m`. -/
private theorem table_mix_in_slice {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X l B T g T_base : ZFSet.{u}} (P_tag : TagPartition M) (m : ℕ)
    (cone : BorelConeName P X l B) (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hT : BorelTable P X l B T)
    (hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g r)))
    (hT_in_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      ∀ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair r ξ)) ∈ val G (apply g r))
    (hTb_code : ∀ r ∈ aleph1In M.carrier, ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ η ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
        ∀ A ∈ val G (apply g r),
          HasEval (M.extend _ hg).carrier X l (val G a) A →
            val G (apply T_base (ZFSet.pair r η)) = A)
    (hT_sl : ∀ r ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      apply T (ZFSet.pair r (P_tag.sliceTag m η)) = apply T_base (ZFSet.pair r η))
    {r : ZFSet.{u}} (hr : r ∈ aleph1In M.carrier)
    {A : ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable2 M.carrier A)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        A p e → A q e' → e = e') :
    ∃ ξ ∈ aleph1In M.carrier, P_tag.InSliceUpTo m ξ ∧
      ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
        ∀ G, ∀ _hg : IsGeneric P G, p ∈ G →
          val G (apply T (ZFSet.pair r ξ)) = val G (apply T e) := by
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem; have hlem := P.le_mem; have ho : P.one = ∅ := cone.top
  have hrm : r ∈ M.carrier := TransitiveModel.trans hκ hr
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName P.one_mem_P (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have h0N : Name P ∅ := ⟨h0m, isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  have hT_app_m : ∀ ξ ∈ M.carrier, apply T (ZFSet.pair r ξ) ∈ M.carrier :=
    fun ξ hξ ↦ app_mem _ hT.mem _ (pair_mem hrm hξ)
  let IsTarget (q ξ : ZFSet.{u}) : Prop :=
    ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ P.P, P.Le q p ∧ A p (ZFSet.pair r ξ)
  have hIsTarget_def : Definable2 M.carrier IsTarget := by
    unfold IsTarget; zfdef [hA, CapturePatterns.le_def P]
  have hTgt_uniq {q ξ₁ ξ₂ : ZFSet.{u}} (hq : q ∈ P.P)
      (h1 : IsTarget q ξ₁) (h2 : IsTarget q ξ₂) : ξ₁ = ξ₂ := by
    obtain ⟨hξ₁, p₁, hp₁, hle₁, hA₁⟩ := h1
    obtain ⟨hξ₂, p₂, hp₂, hle₂, hA₂⟩ := h2
    exact (ZFSet.pair_inj.mp (huniq p₁ hp₁ p₂ hp₂ ⟨q, hq, hle₁, hle₂⟩ _
      ((mem_entries (wide := true)).mpr ⟨hr, hξ₁⟩) _
      ((mem_entries (wide := true)).mpr ⟨hr, hξ₂⟩) hA₁ hA₂)).2
  have hforc_def : Definable3 M.carrier fun q c b ↦
      hasEvalPairRBB.Forced M.carrier P.P P.le q c b xl ∅ :=
    hasEvalPairRBB.forced_term (.const hPm) (.const hlem) (.var 0)
      (.var 1) (.var 2) (.const hxl.mem) (.const h0m)
  have hforc_T_def : Definable3 M.carrier fun q c ξ ↦
      hasEvalPairRBB.Forced M.carrier P.P P.le q c (apply T (ZFSet.pair r ξ)) xl ∅ := by
    have h : Definable3 M.carrier fun q c ξ ↦
        ∃ b ∈ M.carrier, b = apply T (ZFSet.pair r ξ) ∧
          hasEvalPairRBB.Forced M.carrier P.P P.le q c b xl ∅ := by
      zfdef [def_apply_pair_rbb hT.mem hrm, hT_app_m, hforc_def]
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, hf⟩ ↦ by change _ = apply T (ZFSet.pair r (ρ 2)) at he; rwa [← he],
       fun hf ↦ ⟨_, hT_app_m _ (hρ 2), rfl, hf⟩⟩
  let Good (q c : ZFSet.{u}) : Prop :=
    c ∈ niceCodeNames M.carrier P.P P.le l ∧
    ((∃ ξ ∈ aleph1In M.carrier, IsTarget q ξ ∧
        hasEvalPairRBB.Forced M.carrier P.P P.le q c (apply T (ZFSet.pair r ξ)) xl ∅) ∨
     ((∀ q' ∈ P.P, P.Le q' q → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ) ∧
        hasEvalPairRBB.Forced M.carrier P.P P.le q c B xl ∅))
  have hGood_def : Definable2 M.carrier Good := by
    have hf_B : Definable2 M.carrier fun q c ↦
        hasEvalPairRBB.Forced M.carrier P.P P.le q c B xl ∅ :=
      hasEvalPairRBB.forced_term (.const hPm) (.const hlem) (.var 0)
        (.var 1) (.const cone.bName.mem) (.const hxl.mem) (.const h0m)
    unfold Good; zfdef [hIsTarget_def, hforc_T_def, hf_B, CapturePatterns.le_def P]
  let S := ZFSet.sep (fun q ↦ ∃ c ∈ niceCodeNames M.carrier P.P P.le l, Good q c) P.P
  have hSm : S ∈ M.carrier := sep_mem_of_definable (by zfdef [hGood_def]) hPm
  have hS_dense : ∀ q₀ ∈ P.P, ∃ q ∈ S, P.Le q q₀ := by
    intro q₀ hq₀
    have hpick : ∃ q₁ ∈ P.P, P.Le q₁ q₀ ∧
        ((∃ ξ ∈ aleph1In M.carrier, IsTarget q₁ ξ) ∨
          ∀ q' ∈ P.P, P.Le q' q₁ → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ) := by
      by_cases h : ∃ q' ∈ P.P, P.Le q' q₀ ∧ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ
      · obtain ⟨q₁, hq₁, hle, hξ⟩ := h; exact ⟨q₁, hq₁, hle, .inl hξ⟩
      · push Not at h
        exact ⟨q₀, hq₀, P.le_refl q₀ hq₀,
          .inr fun q' hq' hle ⟨ξ, hξ, htg⟩ ↦ h q' hq' hle ξ hξ htg⟩
    obtain ⟨q₁, hq₁, hq₁0, hbr⟩ := hpick
    obtain ⟨G, hG, hq₁G⟩ := exists_generic M P hq₁
    have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
    have hreal : ∀ t ∈ tuples (M.extend P hG).carrier X l,
        apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := fun t ht ↦ by
      have htf := (mem_tuples (hsub cone.hx) cone.hl).mp ht
      exact apply_mem_codomain (ZFSet.mem_funs.mp (hreals _ (apply_mem_codomain htf hl0)))
        (zfNat_mem_omega 0)
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hG.one_mem, val_check (ho ▸ hG.one_mem), val_check (ho ▸ hG.one_mem)]
    have hget_code : ∀ {b : ZFSet.{u}}, Name P b → val G b ∈ val G (apply g r) →
        ∃ q ∈ G, P.Le q q₁ ∧ ∃ c ∈ niceCodeNames M.carrier P.P P.le l,
          hasEvalPairRBB.Forced M.carrier P.P P.le q c b xl ∅ := by
      intro b hb hbg
      have hbB := (mem_positives.mp ((hgFil G hG r hr).sub _ hbg).1).1
      obtain ⟨C, hCm, hCE⟩ := exists_code_of_borel (hsub cone.hx) cone.hl hl0 hreal hbB
      obtain ⟨c₀, hc₀m, hc₀n, rfl⟩ := hCm
      obtain ⟨c₁, hc₁P, hc₁_val⟩ := clip_to_codeBase_rbb ho hlv ⟨hc₀m, hc₀n⟩
      have hc₁_eq : val G c₁ = val G c₀ := by
        rw [hc₁_val G hG]
        exact ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
          fun h ↦ ZFSet.mem_inter.mpr ⟨h, hCE.1 h⟩⟩
      obtain ⟨c, hc, hval_eq⟩ := niceCodeNames_represents ho hlv
        (isName_of_mem_checkPool ho (codeBase_mem hlv) hc₁P)
        (fun H hH ↦ by rw [hc₁_val H hH]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      have hcN : Name P c := niceCodeName_isName ho hlv hc
      have htest : hasEvalPairRBB.test (M.extend P hG).carrier
          (val G c) (val G b) (val G xl) (val G ∅) :=
        ⟨X, hsub cone.hx, l, hsub hlv, hxlV, by rwa [hval_eq G hG, hc₁_eq]⟩
      obtain ⟨q₂, hq₂G, hf₂⟩ := (hasEvalPairRBB.truth hcN hb hxl h0N hG).mp htest
      obtain ⟨q, hqG, hqq₁, hqq₂⟩ := hG.directed hq₁G hq₂G
      exact ⟨q, hqG, hqq₁, c, hc,
        (hasEvalPairRBB.forced_iff hcN hb hxl h0N (hG.subset hqG)).mpr
          fun H hH hqH ↦ (hasEvalPairRBB.forced_iff hcN hb hxl h0N (hG.subset hq₂G)).mp hf₂
            H hH (hH.upward hqH (hG.subset hq₂G) hqq₂)⟩
    rcases hbr with ⟨ξ, hξ, hTgt⟩ | hnone
    · obtain ⟨q, hqG, hqq₁, c, hc, hf⟩ :=
        hget_code (hT.name ((mem_entries (wide := true)).mpr ⟨hr, hξ⟩)) (hT_in_g G hG r hr ξ hξ)
      have hTgt_q : IsTarget q ξ :=
        let ⟨h1, p, hp, hle, hA'⟩ := hTgt; ⟨h1, p, hp, hqq₁.trans hle, hA'⟩
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hc, .inl ⟨ξ, hξ, hTgt_q, hf⟩⟩,
        hqq₁.trans hq₁0⟩
    · obtain ⟨q, hqG, hqq₁, c, hc, hf⟩ := hget_code cone.bName (hgFil G hG r hr).top_mem
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hc,
        .inr ⟨fun q' hq' hle ↦ hnone q' hq' (hle.trans hqq₁), hf⟩⟩, hqq₁.trans hq₁0⟩
  obtain ⟨E, hE, hES, hEmax⟩ := exists_max_antichain_in_subset P hSm ZFSet.sep_subset
  have hE_pred : ∀ s₀ ∈ P.P, ∃ q ∈ E, P.Compat s₀ q := fun s₀ hs₀ ↦ by
    obtain ⟨q₀, hq₀S, hq₀s⟩ := hS_dense s₀ hs₀
    obtain ⟨q, hqE, w, hw, hwk, hwq⟩ := hEmax q₀ hq₀S
    exact ⟨q, hqE, w, hw, hwk.trans hq₀s, hwq⟩
  obtain ⟨hEm, hEanti⟩ := (mem_antichainsIn P).mp hE
  have hEP : E ⊆ P.P := fun _ hq ↦ ZFSet.sep_subset (hES hq)
  obtain ⟨cfn, hcfn_m, hcfn_f, hcfn_spec⟩ :=
    exists_selector_of_definable hEm hNC hGood_def fun q hq ↦ (ZFSet.mem_sep.mp (hES hq)).2
  let c_mix := ZFSet.sep (fun z ↦ ∃ w ∈ codeBaseCk l, ∃ s' ∈ P.P,
    z = ZFSet.pair w s' ∧ ∃ q ∈ E, P.Le s' q ∧ ∃ s'' ∈ P.P, P.Le s' s'' ∧
      ZFSet.pair w s'' ∈ apply cfn q)
    (ZFSet.prod (codeBaseCk l) P.P)
  have hc_mix_m : c_mix ∈ M.carrier := by
    have _ := hcfn_m; have _ := hEm
    exact sep_mem_of_definable (by zfdef [def_app, app_mem, CapturePatterns.le_def P])
      (prod_mem hC hPm)
  have hc_mix_name : Name P c_mix := ⟨hc_mix_m, by
    rw [isName_iff]; intro z hz
    obtain ⟨-, w, hw, s', hs', rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨w₀, hw₀, rfl⟩ := RandomGuess.mem_checks.mp hw
    exact ⟨check ∅ w₀, s', rfl, hs',
      (check_name ho (TransitiveModel.trans (codeBase_mem hlv) hw₀)).isName⟩⟩
  have hcmix_val : ∀ G, ∀ _hg : IsGeneric P G,
      ∀ q ∈ E, q ∈ G → val G c_mix = val G (apply cfn q) := by
    intro G hg q hqE hqG
    have hcq := apply_mem_codomain hcfn_f hqE
    obtain ⟨_, hcq_sub, _⟩ := (mem_niceCodeNames hPm hlv).mp hcq
    ext x; constructor
    · intro hx
      obtain ⟨w, s', hws, hsG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨-, w₀, -, s₀, -, hpair, q', hq'E, hseq, s'', hs''P, hss', hmem'⟩ :=
        ZFSet.mem_sep.mp hws
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hq'G : q' ∈ G := hg.upward hsG (hEP hq'E) hseq
      have hqq' : q' = q := by
        by_contra hne
        exact hEanti.2 q' hq'E q hqE hne
          (let ⟨z, hzG, hz1, hz2⟩ := hg.directed hq'G hqG; ⟨z, hg.subset hzG, hz1, hz2⟩)
      subst hqq'
      exact Forcing.mem_val.mpr ⟨w, s'', hmem', hg.upward hsG hs''P hss', rfl⟩
    · intro hx
      obtain ⟨w, s', hws, hsG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨hwC, hsP⟩ := ZFSet.pair_mem_prod.mp (hcq_sub hws)
      obtain ⟨z, hzG, hzs, hzq⟩ := hg.directed hsG hqG
      have hzP := hg.subset hzG
      exact Forcing.mem_val.mpr ⟨w, z, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hwC, hzP⟩, w, hwC, z, hzP, rfl,
          q, hqE, hzq, s', hsP, hzs, hws⟩, hzG, rfl⟩
  have hcmix_sub : ∀ G, ∀ hg : IsGeneric P G, val G c_mix ⊆ codeBase l := by
    intro G hg
    have hD_Em : ZFSet.sep (fun s' ↦ ∃ q ∈ E, P.Le s' q) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) hPm
    obtain ⟨s', hsG, hsD⟩ := hg.meets_dense _ hD_Em fun s₀ hs₀ ↦ by
      obtain ⟨q, hqE, w, hw, hws, hwq⟩ := hE_pred s₀ hs₀
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hws⟩
    obtain ⟨q, hqE, hsq⟩ := (ZFSet.mem_sep.mp hsD).2
    rw [hcmix_val G hg q hqE (hg.upward hsG (hEP hqE) hsq)]
    have hcq := apply_mem_codomain hcfn_f hqE
    intro x hx
    obtain ⟨w, s'', hws, _, rfl⟩ := Forcing.mem_val.mp hx
    have hwC := (ZFSet.pair_mem_prod.mp (((mem_niceCodeNames hPm hlv).mp hcq).2.1 hws)).1
    obtain ⟨w₀, _, rfl⟩ := RandomGuess.mem_checks.mp hwC
    rwa [val_check (ho ▸ hg.one_mem)]
  obtain ⟨a_mix, ha_mix, hval_amix⟩ := niceCodeNames_represents ho hlv hc_mix_name hcmix_sub
  obtain ⟨η_mix, hη_mix, hmix_eq⟩ := hTb_code r hr a_mix ha_mix
  refine ⟨P_tag.sliceTag m η_mix, P_tag.sliceTag_mem m hη_mix,
    ⟨m, le_rfl, η_mix, hη_mix, rfl⟩, fun p hp e he hAe G hg hpG ↦ ?_⟩
  obtain ⟨ξ, hξ, rfl⟩ := hnum p hp e he hAe
  have hD_Em : ZFSet.sep (fun s' ↦ ∃ q ∈ E, P.Le s' q) P.P ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) hPm
  obtain ⟨s', hsG, hsD⟩ := hg.meets_dense _ hD_Em fun s₀ hs₀ ↦ by
    obtain ⟨q, hqE, w, hw, hws, hwq⟩ := hE_pred s₀ hs₀
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hws⟩
  obtain ⟨q, hqE, hsq⟩ := (ZFSet.mem_sep.mp hsD).2
  have hqG : q ∈ G := hg.upward hsG (hEP hqE) hsq
  have hcN : Name P (apply cfn q) := niceCodeName_isName ho hlv (apply_mem_codomain hcfn_f hqE)
  have hxlV : val G xl = ZFSet.pair X l := by
    rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
  obtain ⟨w, hwG, hwp, hwq⟩ := hg.directed hpG hqG
  have hTgt_w : IsTarget w ξ := ⟨hξ, p, hp, hwp, hAe⟩
  rcases (hcfn_spec q hqE).2 with ⟨ξ', hξ', hTgt_q, hforc⟩ | ⟨hnone, -⟩
  · have hξeq : ξ' = ξ :=
      hTgt_uniq (hg.subset hwG)
        (let ⟨h1, p', hp', hle', hA'⟩ := hTgt_q; ⟨h1, p', hp', hwq.trans hle', hA'⟩)
        hTgt_w
    subst hξeq
    have htest := (hasEvalPairRBB.forced_iff hcN
      (hT.name ((mem_entries (wide := true)).mpr ⟨hr, hξ'⟩)) hxl h0N (hEP hqE)).mp
      hforc G hg hqG
    obtain ⟨X', -, l', -, hxl', hEv⟩ := htest
    rw [hxlV] at hxl'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxl'
    have hEv' : HasEval (M.extend P hg).carrier X l (val G a_mix)
        (val G (apply T (ZFSet.pair r ξ'))) := by
      rwa [hval_amix G hg, hcmix_val G hg q hqE hqG]
    rw [hT_sl r hr η_mix hη_mix]
    exact hmix_eq G hg _ (hT_in_g G hg r hr ξ' hξ') hEv'
  · exact (hnone w (hg.subset hwG) hwq ⟨ξ, hξ, hTgt_w⟩).elim

/-- A single level `n` of a coherent `TagPartition`-indexed Case 2
`BorelTable` tower. -/
structure BorelGuideLevel {M : CTM.{u}} (P_tag : TagPartition M)
    (P : ForcingPoset M.carrier) (X l B : ZFSet.{u}) (n : ℕ) where
  /-- The underlying `BorelConeName`. -/
  cone : BorelConeName P X l B
  /-- The spliced `BorelTable`. -/
  T : ZFSet.{u}
  /-- The maximal-guide family (`aleph1In M → powersetIn M (checkPool M P D × P.P)`). -/
  g : ZFSet.{u}
  /-- `T` is a valid `BorelTable`. -/
  tbl : BorelTable P X l B T
  /-- `T` is defined at every entry in `entries M.carrier true`. -/
  T_dom : ∀ e ∈ entries M.carrier true, ZFSet.pair e (apply T e) ∈ T
  /-- `g` belongs to `M.carrier`. -/
  g_mem : g ∈ M.carrier
  /-- `g` is a function from `aleph1In M.carrier` to `powersetIn M (checkPool M P D × P.P)`. -/
  g_func : ZFSet.IsFunc (aleph1In M.carrier)
    (powersetIn M.carrier (ZFSet.prod (checkPool M P (tuples M.carrier X l)) P.P)) g
  /-- Every fiber `apply g r` is a maximal Borel filter in `M[G]`. -/
  g_ultra : ∀ G, ∀ hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
    IsBorelUltra (M.extend _ hg).carrier X l (val G B) (val G (apply g r))
  /-- Every entry of `T` evaluates inside its guide fiber `apply g r`. -/
  T_in_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
    ∀ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair r ξ)) ∈ val G (apply g r)
  /-- Guide fiber completeness: every `A ∈ val G (apply g r)` is realized by `T`. -/
  T_covers_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier, ∀ A ∈ val G (apply g r),
    ∃ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair r ξ)) = A
  /-- Tags outside `InSliceUpTo n` evaluate to the full cone `val G B`. -/
  T_top_out : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
    ¬ P_tag.InSliceUpTo n ξ → ∀ G, IsGeneric P G →
      val G (apply T (ZFSet.pair r ξ)) = val G B
  /-- Simultaneous antichain mixing at every guide index `r ∈ aleph1In M.carrier`. -/
  T_mix : ∀ r ∈ aleph1In M.carrier, ∀ A : ZFSet.{u} → ZFSet.{u} → Prop,
    Definable2 M.carrier A →
    (∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ) →
    (∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        A p e → A q e' → e = e') →
    ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∀ G, ∀ _hg : IsGeneric P G, p ∈ G →
        val G (apply T (ZFSet.pair r ξ)) = val G (apply T e)

set_option linter.longDeclaration false in
/-- Helper: extend a `BorelFilter`-name `F₀` to a normalized `IsBorelUltra`-name
in `powersetIn M (checkPool M P D × P.P)`. -/
private theorem exists_ultra_pool_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X l B F₀ : ZFSet.{u}} (cone : BorelConeName P X l B)
    (hCH : CHIn M.carrier) (hsize : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hF₀N : Name P F₀)
    (hF₀_fil : ∀ G, ∀ hg : IsGeneric P G,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G F₀)) :
    ∃ u' ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P (tuples M.carrier X l)) P.P),
      let xl := opairName P.one (check ∅ X) (check ∅ l)
      isBorelUltraReq.Forced M.carrier P.P P.le P.one u' F₀ B xl := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hPm := P.P_mem; have hlem := P.le_mem; have ho : P.one = ∅ := cone.top
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hNC := niceCodeNames_mem hPm hlem hlv
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName P.one_mem_P (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  obtain ⟨u, huN, hu_test⟩ := isBorelUltraReq.maximum hF₀N cone.bName hxl fun G hg ↦ by
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    have hCH_ext := ccc_small_preserves_chIn P cone.ccc hsize hCH hg
    have hinj_ext := positives_size_aleph1 hCH_ext (hsub cone.hx) cone.hl
    obtain ⟨F, hFm, hFsub, hFu⟩ := exists_borelUltra_extending
      (hsub cone.hx) (hsub hlv) (cone.pos G hg) hinj_ext (hF₀N.value hg) (hF₀_fil G hg)
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
    refine ⟨F, hFm, ?_⟩
    rw [hxlV]
    exact (isBorelUltraReq_iff (hsub cone.hx) cone.hl hl0 hreals hFm).mpr ⟨hFsub, hFu⟩
  let u' := ZFSet.sep (fun z ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
    z = ZFSet.pair (decPos P X l B a) p ∧
      memTestRBB.Forced M.carrier P.P P.le p (decPos P X l B a) u u u)
    (ZFSet.prod (checkPool M P D) P.P)
  have hu'm : u' ∈ M.carrier := by
    have hd_dec := def_decPos cone
    have hdec_m : ∀ x ∈ M.carrier, decPos P X l B x ∈ M.carrier :=
      fun x hx ↦ TransitiveModel.trans hCP (decPos_mem_checkPool cone hx)
    have hf2 : Definable2 M.carrier fun p c ↦
        memTestRBB.Forced M.carrier P.P P.le p c u u u :=
      memTestRBB.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
        (.const huN.mem) (.const huN.mem) (.const huN.mem)
    exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCP hPm)
  have hu'pow : u' ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P) :=
    (mem_powersetIn (prod_mem hCP hPm)).mpr ⟨hu'm, ZFSet.sep_subset⟩
  have hu'N : Name P u' := ⟨hu'm, isName_iff.mpr fun z hz ↦ by
    obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool ho hD hc).isName⟩⟩
  have hu'_val : ∀ G, ∀ hg : IsGeneric P G, val G u' = val G u := fun G hg ↦ by
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
    have hUu : IsBorelUltra (M.extend P hg).carrier X l (val G B) (val G u) :=
      ((isBorelUltraReq_iff (hsub cone.hx) cone.hl hl0 hreals (huN.value hg)).mp
        (by rw [← hxlV]; exact hu_test G hg)).2
    ext A; constructor
    · intro hA
      obtain ⟨c, p, hcp, hpG, rfl⟩ := Forcing.mem_val.mp hA
      obtain ⟨-, a, ha, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp hcp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hcN := isName_of_mem_checkPool ho hD
        (decPos_mem_checkPool cone (TransitiveModel.trans hNC ha))
      exact (memTestRBB.forced_iff hcN huN huN huN hp₀).mp hf G hg hpG
    · intro hA
      obtain ⟨hAp, hAB⟩ := hUu.sub A hA
      obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone hl0 hreals hg
        (mem_restrictBelow.mpr ⟨hAp, hAB⟩)
      have hcCP := decPos_mem_checkPool cone (TransitiveModel.trans hNC ha)
      have hcN := isName_of_mem_checkPool ho hD hcCP
      obtain ⟨p, hpG, hf⟩ := (memTestRBB.truth hcN huN huN huN hg).mp
        (show val G (decPos P X l B a) ∈ val G u by rwa [hval])
      exact Forcing.mem_val.mpr ⟨decPos P X l B a, p, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hcCP, hg.subset hpG⟩, a, ha, p, hg.subset hpG, rfl, hf⟩,
        hpG, hval⟩
  refine ⟨u', hu'pow,
    (isBorelUltraReq.forced_iff hu'N hF₀N cone.bName hxl P.one_mem_P).mpr fun G hg _ ↦ ?_⟩
  rw [hu'_val G hg]; exact hu_test G hg

set_option linter.longDeclaration false in
/-- Helper: construct level `0` of a `BorelGuideLevel` sequence on slice `0`. -/
theorem build_borel_guide_base {M : CTM.{u}} (P_tag : TagPartition M)
    {P : ForcingPoset M.carrier} {X l B : ZFSet.{u}}
    (cone : BorelConeName P X l B)
    (hCH : CHIn M.carrier) (hsize : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u}) :
    Nonempty (BorelGuideLevel P_tag P X l B 0) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem; have hlem := P.le_mem; have ho : P.one = ∅ := cone.top
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hBsub : ∀ G, IsGeneric P G → val G B ⊆ D := fun G hg ↦ by
    have hsub := subset_genericExtension P hg.one_mem
    change val G B ⊆ tuples M.carrier X l
    rw [← tuples_eq_ground cone.hx cone.hl hg]
    exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1
  obtain ⟨b₀, hb₀, hb₀_val⟩ := normalize_to_checkPool ho hD cone.bName hBsub
  have hb₀m : b₀ ∈ M.carrier := TransitiveModel.trans hCP hb₀
  let basePool := insert b₀
    (ZFSet.sep (fun c ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l, c = decPos P X l B a)
      (checkPool M P D))
  have hd_dec := def_decPos cone
  have hbp_mem : basePool ∈ M.carrier :=
    insert_mem hb₀m (sep_mem_of_definable (by zfdef [hd_dec]) hCP)
  have hbp_sub : basePool ⊆ checkPool M P D :=
    fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hb₀) (ZFSet.sep_subset ·)
  obtain ⟨ncInj, _, hncF, hncI⟩ := niceCodeNames_size hCH cone.ccc hsize cone.hl
  let R (n c : ZFSet.{u}) : Prop :=
    (∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∈ ncInj ∧ c = decPos P X l B a) ∨
    ((∀ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∉ ncInj) ∧ c = b₀)
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hκ hbp_mem
    (show Definable2 M.carrier R from by unfold R; zfdef [hd_dec])
    fun n _ ↦ by
      by_cases h : ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∈ ncInj
      · obtain ⟨a, ha, hap⟩ := h
        exact ⟨decPos P X l B a, ZFSet.mem_insert_of_mem b₀
          (ZFSet.mem_sep.mpr
            ⟨decPos_mem_checkPool cone (TransitiveModel.trans hNC ha), a, ha, rfl⟩),
          .inl ⟨a, ha, hap, rfl⟩⟩
      · push Not at h
        exact ⟨b₀, ZFSet.mem_insert b₀ _, .inr ⟨h, rfl⟩⟩
  have hf_onto : ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ n ∈ aleph1In M.carrier, apply f n = decPos P X l B a := fun a ha ↦ by
    refine ⟨apply ncInj a, apply_mem_codomain hncF ha, ?_⟩
    rcases hfr _ (apply_mem_codomain hncF ha) with ⟨a', ha', hap', heq⟩ | ⟨hno, -⟩
    · rw [heq, hncI a' ha' a ha _ (apply_mem_codomain hncF ha) hap' (graph hncF ha)]
    · exact (hno a ha (graph hncF ha)).elim
  have hf_pos : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      val G (apply f n) ∈ (cone.poset hg).P := fun G hg n hn ↦ by
    rcases hfr n hn with ⟨a, ha, -, heq⟩ | ⟨-, heq⟩
    · rw [heq]; exact val_decPos_mem cone ha hg
    · rw [heq, hb₀_val G hg]; exact mem_restrictBelow.mpr ⟨cone.pos G hg, fun _ h ↦ h⟩
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName P.one_mem_P (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have hdec_m : ∀ x ∈ M.carrier, decPos P X l B x ∈ M.carrier :=
    fun x hx ↦ TransitiveModel.trans hCP (decPos_mem_checkPool cone hx)
  have hprinc_m : ∀ b ∈ M.carrier, princFilterName P X l B b ∈ M.carrier := fun b hb ↦ by
    have hf2 : Definable2 M.carrier fun p c ↦
        princMemTest.Forced M.carrier P.P P.le p c b b b :=
      princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
        (.const hb) (.const hb) (.const hb)
    dsimp only [princFilterName]
    exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCP hPm)
  have hprinc_def : Definable2 M.carrier fun y b ↦ y = princFilterName P X l B b := by
    refine CaptureTraces.definable_op₁ (princFilterName P X l B) hprinc_m ?_
    have hf3 : Definable3 M.carrier fun p c b ↦
        princMemTest.Forced M.carrier P.P P.le p c b b b :=
      princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
        (.var 2) (.var 2) (.var 2)
    have _ := hCP; have _ := hPm; have _ := hNC; have _ := prod_mem hCP hPm
    have h : Definable2 M.carrier fun z b ↦
        z ∈ ZFSet.prod (checkPool M P D) P.P ∧
        ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
          z = ZFSet.pair (decPos P X l B a) p ∧
            princMemTest.Forced M.carrier P.P P.le p (decPos P X l B a) b b b := by
      zfdef [hd_dec, hdec_m, hf3]
    exact h.of_iff fun _ _ ↦ by
      change (_ ∈ _ ∧ _) ↔ _ ∈ princFilterName P X l B _
      dsimp only [princFilterName]; rw [ZFSet.mem_sep]
  let UR (n u' : ZFSet.{u}) : Prop :=
    ∃ b ∈ basePool, ZFSet.pair n b ∈ f ∧
      isBorelUltraReq.Forced M.carrier P.P P.le P.one u'
        (princFilterName P X l B b) B xl
  have hUR_def : Definable2 M.carrier UR := by
    have _ := hfm; have _ := hbp_mem
    have hfp : Definable2 M.carrier fun u' p₀ ↦
        isBorelUltraReq.Forced M.carrier P.P P.le P.one u' p₀ B xl :=
      isBorelUltraReq.forced_term (.const hPm) (.const hlem) (.const P.one_mem)
        (.var 0) (.var 1) (.const cone.bName.mem) (.const hxl.mem)
    have h : Definable2 M.carrier fun n u' ↦
        ∃ b ∈ basePool, ZFSet.pair n b ∈ f ∧
          ∃ p₀ ∈ M.carrier, p₀ = princFilterName P X l B b ∧
            isBorelUltraReq.Forced M.carrier P.P P.le P.one u' p₀ B xl := by
      zfdef [hprinc_def, hprinc_m, hfp]
    exact h.of_iff fun _ _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦
      and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
         fun hf ↦ ⟨_, hprinc_m b (TransitiveModel.trans hbp_mem hb), rfl, hf⟩⟩
  obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hκ
    (powersetIn_mem (prod_mem hCP hPm)) hUR_def fun n hn ↦ by
      have hbn := hbp_sub (apply_mem_codomain hff hn)
      have hspec := princFilterName_spec cone hl0 hreals hbn
      obtain ⟨u', hu'pow, hf⟩ := exists_ultra_pool_name cone hCH hsize hl0 hreals hspec.1
        fun G hg ↦ by
          rw [hspec.2 G hg]
          obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp (hf_pos G hg n hn)
          exact principalFilter_isBorelFilter
            (subset_genericExtension P hg.one_mem cone.hx)
            (subset_genericExtension P hg.one_mem hlv) (cone.pos G hg) hp hAB
      exact ⟨u', hu'pow, apply f n, apply_mem_codomain hff hn, graph hff hn, hf⟩
  have hgName : ∀ n ∈ aleph1In M.carrier, Name P (apply g n) := fun n hn ↦ by
    obtain ⟨hm, hsub⟩ := (mem_powersetIn (prod_mem hCP hPm)).mp (apply_mem_codomain hgf hn)
    exact ⟨hm, isName_iff.mpr fun z hz ↦ by
      obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool ho hD hc).isName⟩⟩
  have hgUltra : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      val G (princFilterName P X l B (apply f n)) ⊆ val G (apply g n) ∧
      IsBorelUltra (M.extend _ hg).carrier X l (val G B) (val G (apply g n)) := by
    intro G hg n hn
    obtain ⟨b, -, hnb, hf⟩ := hgr n hn
    have hbeq : b = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hff) hnb).symm
    subst hbeq
    have hbn := hbp_sub (apply_mem_codomain hff hn)
    have htest := (isBorelUltraReq.forced_iff (hgName n hn)
      (princFilterName_spec cone hl0 hreals hbn).1 cone.bName hxl P.one_mem_P).mp
      hf G hg hg.one_mem
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hg.one_mem, val_check (ho ▸ hg.one_mem), val_check (ho ▸ hg.one_mem)]
    rw [hxlV] at htest
    exact (isBorelUltraReq_iff (V := (M.extend P hg).carrier)
      (subset_genericExtension P hg.one_mem cone.hx) cone.hl hl0 hreals
      ((hgName n hn).value hg)).mp htest
  have hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g n)) :=
    fun G hg n hn ↦ (hgUltra G hg n hn).2.toBorelFilter
  obtain ⟨T_base, hTb, hTb_guide, hTb_code⟩ := exists_borel_table_of_guides_code
    cone hCH hsize hl0 hreals hgm (isFunction_of_isFunc hgf)
    (fun n hn ↦ (dom_eq_of_isFunc hgf).symm ▸ hn) hgName hgFil
    (fun G hg A hA ↦ by
      obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone hl0 hreals hg hA
      obtain ⟨n, hn, hfn⟩ := hf_onto a ha
      refine ⟨n, hn, (hgUltra G hg n hn).1 ?_⟩
      rw [(princFilterName_spec cone hl0 hreals (hbp_sub (apply_mem_codomain hff hn))).2 G hg,
        hfn, hval]
      exact mem_self_principalFilter (mem_restrictBelow.mp hA).1 (mem_restrictBelow.mp hA).2)
  obtain ⟨T, hT, hTf, -, hT_sl, hT_top⟩ := splice_borel_core P_tag cone hl0 hreals hb₀ hb₀_val
    hgFil hTb hTb_guide hTb_code 0 (fun _ ↦ False) (by zfdef) (fun _ ↦ b₀)
    (fun _ _ ↦ hb₀) (by zfdef) (fun _ _ _ _ _ _ hf ↦ hf.elim) (fun _ _ hf ↦ hf)
  have hT_in_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      ∀ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair r ξ)) ∈ val G (apply g r) := by
    intro G hg r hr ξ hξ
    by_cases h2 : ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag 0 η
    · obtain ⟨η, hη, rfl⟩ := h2
      rw [hT_sl r hr η hη]; exact (hTb_guide G hg r hr _).mp ⟨η, hη, rfl⟩
    · rw [hT_top r hr ξ hξ id h2, hb₀_val G hg]; exact (hgFil G hg r hr).top_mem
  refine ⟨⟨cone, T, g, hT,
    fun e he ↦ pair_apply_mem (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸ he),
    hgm, hgf, fun G hg r hr ↦ (hgUltra G hg r hr).2, hT_in_g,
    fun G hg r hr A hA ↦ by
      obtain ⟨η, hη, heq⟩ := (hTb_guide G hg r hr A).mpr hA
      exact ⟨P_tag.sliceTag 0 η, P_tag.sliceTag_mem 0 hη, by rw [hT_sl r hr η hη, heq]⟩,
    fun r hr ξ hξ hnot G hg ↦ by
      have h2 : ¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag 0 η :=
        fun ⟨η, hη, he⟩ ↦ hnot ⟨0, le_rfl, η, hη, he⟩
      rw [hT_top r hr ξ hξ id h2, hb₀_val G hg],
    fun r hr A hA hnum huniq ↦ by
      obtain ⟨ξ, hξ, -, hm⟩ := table_mix_in_slice P_tag 0 cone hl0 hreals hT hgFil hT_in_g
        hTb_code hT_sl hr hA hnum huniq
      exact ⟨ξ, hξ, hm⟩⟩⟩

set_option linter.longDeclaration false in
/-- Extend a `BorelGuideLevel` from level `n` to level `n + 1` along any
complete embedding `i : CompleteEmbedding Q P` fixing `∅`, using `InSliceUpTo n`
on both guide indices `r` and entry tags `ξ`. -/
theorem build_borel_guide_step {M : CTM.{u}} (P_tag : TagPartition M)
    {Q P : ForcingPoset M.carrier} (i : CompleteEmbedding Q P)
    (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {X l B₀ : ZFSet.{u}} {n : ℕ}
    (L : BorelGuideLevel P_tag Q X l B₀ n)
    (cone₁ : BorelConeName P X l (i.mapName B₀))
    (hCH : CHIn M.carrier) (hsize : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u}) :
    ∃ L' : BorelGuideLevel P_tag P X l (i.mapName B₀) (n + 1),
      (∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier, P_tag.InSliceUpTo n r →
        val (i.preimage G) (apply L.g r) ⊆ val G (apply L'.g r)) ∧
      (∀ r ∈ aleph1In M.carrier, P_tag.InSliceUpTo n r →
        ∀ ξ ∈ aleph1In M.carrier, P_tag.InSliceUpTo n ξ →
        ∀ G, ∀ _hg : IsGeneric P G,
          val G (apply L'.T (ZFSet.pair r ξ)) =
            val (i.preimage G) (apply L.T (ZFSet.pair r ξ))) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone₁.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone₁.hx _ hlv
  have hCPQ := checkPool_mem (M := M) (P := Q) hD
  have hCPP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem; have hlem := P.le_mem
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hB₁_val : ∀ G, IsGeneric P G → val G (i.mapName B₀) = val (i.preimage G) B₀ :=
    fun _ _ ↦ i.val_mapName L.cone.bName.isName
  have hBsub : ∀ G, IsGeneric P G → val G (i.mapName B₀) ⊆ D := fun G hg ↦ by
    have hsub := subset_genericExtension P hg.one_mem
    change val G (i.mapName B₀) ⊆ tuples M.carrier X l
    rw [← tuples_eq_ground cone₁.hx cone₁.hl hg]
    exact borel_sub (hsub cone₁.hx) (hsub hlv) (mem_positives.mp (cone₁.pos G hg)).1
  obtain ⟨b₀, hb₀, hb₀_val⟩ := normalize_to_checkPool hP0 hD cone₁.bName hBsub
  have hb₀m : b₀ ∈ M.carrier := TransitiveModel.trans hCPP hb₀
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone₁.hx) (check_mem h0m hlv),
    opairName_isName P.one_mem_P (check_name hP0 cone₁.hx).isName (check_name hP0 hlv).isName⟩
  -- Enumerate `niceCodeNames` into `basePool` for fresh guides on slice `n + 1`.
  let basePool := insert b₀
    (ZFSet.sep (fun c ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l,
      c = decPos P X l (i.mapName B₀) a) (checkPool M P D))
  have hd_dec := def_decPos cone₁
  have hbp_mem : basePool ∈ M.carrier :=
    insert_mem hb₀m (sep_mem_of_definable (by zfdef [hd_dec]) hCPP)
  have hbp_sub : basePool ⊆ checkPool M P D :=
    fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hb₀) (ZFSet.sep_subset ·)
  obtain ⟨ncInj, _, hncF, hncI⟩ := niceCodeNames_size hCH cone₁.ccc hsize cone₁.hl
  let Rdec (s' c : ZFSet.{u}) : Prop :=
    (∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a s' ∈ ncInj ∧
      c = decPos P X l (i.mapName B₀) a) ∨
    ((∀ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a s' ∉ ncInj) ∧ c = b₀)
  obtain ⟨fdec, hfdec_m, hfdec_f, hfdec_r⟩ :=
    exists_selector_of_definable hκ hbp_mem
      (show Definable2 M.carrier Rdec from by unfold Rdec; zfdef [hd_dec]) fun s' _ ↦ by
      by_cases h : ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a s' ∈ ncInj
      · obtain ⟨a, ha, hap⟩ := h
        exact ⟨decPos P X l (i.mapName B₀) a, ZFSet.mem_insert_of_mem b₀
          (ZFSet.mem_sep.mpr ⟨decPos_mem_checkPool cone₁ (TransitiveModel.trans hNC ha),
            a, ha, rfl⟩), .inl ⟨a, ha, hap, rfl⟩⟩
      · push Not at h
        exact ⟨b₀, ZFSet.mem_insert b₀ _, .inr ⟨h, rfl⟩⟩
  have hfdec_onto : ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ s' ∈ aleph1In M.carrier, apply fdec s' = decPos P X l (i.mapName B₀) a := fun a ha ↦ by
    refine ⟨apply ncInj a, apply_mem_codomain hncF ha, ?_⟩
    rcases hfdec_r _ (apply_mem_codomain hncF ha) with ⟨a', ha', hap', heq⟩ | ⟨hno, -⟩
    · rw [heq, hncI a' ha' a ha _ (apply_mem_codomain hncF ha) hap' (graph hncF ha)]
    · exact (hno a ha (graph hncF ha)).elim
  have hfdec_pos : ∀ G, ∀ hg : IsGeneric P G, ∀ s' ∈ aleph1In M.carrier,
      val G (apply fdec s') ∈ (cone₁.poset hg).P := fun G hg s' hs' ↦ by
    rcases hfdec_r s' hs' with ⟨a, ha, -, heq⟩ | ⟨-, heq⟩
    · rw [heq]; exact val_decPos_mem cone₁ ha hg
    · rw [heq, hb₀_val G hg]; exact mem_restrictBelow.mpr ⟨cone₁.pos G hg, fun _ h ↦ h⟩
  have hg₀_name : ∀ r ∈ aleph1In M.carrier, Name Q (apply L.g r) := fun r hr ↦ by
    obtain ⟨hm, hsub⟩ :=
      (mem_powersetIn (prod_mem hCPQ Q.P_mem)).mp (apply_mem_codomain L.g_func hr)
    exact ⟨hm, isName_iff.mpr fun z hz ↦ by
      obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨c, q, rfl, hq, (isName_of_mem_checkPool hQ0 hD hc).isName⟩⟩
  have hdec_m : ∀ x ∈ M.carrier, decPos P X l (i.mapName B₀) x ∈ M.carrier :=
    fun x hx ↦ TransitiveModel.trans hCPP (decPos_mem_checkPool cone₁ hx)
  have hprinc_m : ∀ b ∈ M.carrier,
      princFilterName P X l (i.mapName B₀) b ∈ M.carrier := fun b hb ↦ by
    have hf2 : Definable2 M.carrier fun p c ↦
        princMemTest.Forced M.carrier P.P P.le p c b b b :=
      princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
        (.const hb) (.const hb) (.const hb)
    dsimp only [princFilterName]
    exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCPP hPm)
  have hprinc_def : Definable2 M.carrier fun y b ↦
      y = princFilterName P X l (i.mapName B₀) b := by
    refine CaptureTraces.definable_op₁ (princFilterName P X l (i.mapName B₀)) hprinc_m ?_
    have hf3 : Definable3 M.carrier fun p c b ↦
        princMemTest.Forced M.carrier P.P P.le p c b b b :=
      princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
        (.var 2) (.var 2) (.var 2)
    have _ := hCPP; have _ := hPm; have _ := hNC; have _ := prod_mem hCPP hPm
    have h : Definable2 M.carrier fun z b ↦
        z ∈ ZFSet.prod (checkPool M P D) P.P ∧
        ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
          z = ZFSet.pair (decPos P X l (i.mapName B₀) a) p ∧
            princMemTest.Forced M.carrier P.P P.le p (decPos P X l (i.mapName B₀) a) b b b := by
      zfdef [hd_dec, hdec_m, hf3]
    exact h.of_iff fun _ _ ↦ by
      change (_ ∈ _ ∧ _) ↔ _ ∈ princFilterName P X l (i.mapName B₀) _
      dsimp only [princFilterName]; rw [ZFSet.mem_sep]
  -- Define `g₁ r` on three disjoint regions:
  --  (1) `InSliceUpTo n r`: extend `L.g r`;
  --  (2) `sliceTag (n + 1) s'`: seed fresh with `fdec s'`;
  --  (3) otherwise: seed with `b₀`.
  let UR (r u' : ZFSet.{u}) : Prop :=
    (P_tag.InSliceUpTo n r ∧
      ∃ F₀ ∈ powersetIn M.carrier (ZFSet.prod (checkPool M Q D) Q.P),
        ZFSet.pair r F₀ ∈ L.g ∧
        ∃ F₁ ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P),
          (F₀ ∈ powersetIn M.carrier (ZFSet.prod (checkPool M Q D) Q.P) ∧ F₁ = i.mapName F₀) ∧
          isBorelUltraReq.Forced M.carrier P.P P.le P.one u' F₁ (i.mapName B₀) xl) ∨
    (¬ P_tag.InSliceUpTo n r ∧
      (∃ s' ∈ aleph1In M.carrier,
        ZFSet.pair (ZFSet.pair (zfNat (n + 1)) s') r ∈ P_tag.enc ∧
        ∃ b ∈ basePool, ZFSet.pair s' b ∈ fdec ∧
          ∃ p₀ ∈ M.carrier, p₀ = princFilterName P X l (i.mapName B₀) b ∧
            isBorelUltraReq.Forced M.carrier P.P P.le P.one u' p₀ (i.mapName B₀) xl)) ∨
    (¬ P_tag.InSliceUpTo n r ∧
      (¬ ∃ s' ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair (zfNat (n + 1)) s') r ∈ P_tag.enc) ∧
      ∃ p₀ ∈ M.carrier, p₀ = princFilterName P X l (i.mapName B₀) b₀ ∧
        isBorelUltraReq.Forced M.carrier P.P P.le P.one u' p₀ (i.mapName B₀) xl)
  have hUR_def : Definable2 M.carrier UR := by
    have _ := L.g_mem; have _ := hfdec_m; have _ := hbp_mem; have _ := hb₀m
    have _ := P_tag.enc_mem
    have _ := powersetIn_mem (prod_mem hCPQ Q.P_mem)
    have _ := powersetIn_mem (prod_mem hCPP P.P_mem)
    have _ : zfNat.{u} (n + 1) ∈ M.carrier := M.model.trans omega_mem (zfNat_mem_omega _)
    have hdmf := def_mapName_filter i hQ0 hP0 hD
    have hdin := P_tag.def_inSliceUpTo n
    have hfp : Definable2 M.carrier fun u' p₀ ↦
        isBorelUltraReq.Forced M.carrier P.P P.le P.one u' p₀ (i.mapName B₀) xl :=
      isBorelUltraReq.forced_term (.const hPm) (.const hlem) (.const P.one_mem)
        (.var 0) (.var 1) (.const cone₁.bName.mem) (.const hxl.mem)
    unfold UR; zfdef [hdin, hdmf, hprinc_def, hfp]
  have htag_iff : ∀ {r s' : ZFSet.{u}}, s' ∈ aleph1In M.carrier →
      (ZFSet.pair (ZFSet.pair (zfNat (n + 1)) s') r ∈ P_tag.enc ↔ r = P_tag.sliceTag (n + 1) s') :=
    fun {r s'} hs' ↦
      ⟨fun hp ↦ (apply_eq_of_mem (isFunction_of_isFunc P_tag.enc_inj.1) hp).symm,
       fun he ↦ he ▸ CaptureVertices.graph P_tag.enc_inj.1
         (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega (n + 1), hs'⟩)⟩
  have hnot_old_of_sl : ∀ {s' : ZFSet.{u}}, s' ∈ aleph1In M.carrier →
      ¬ P_tag.InSliceUpTo n (P_tag.sliceTag (n + 1) s') := fun hs' ⟨k, hk, η, hη, he⟩ ↦ by
    have := (P_tag.sliceTag_inj hs' hη he).1; omega
  obtain ⟨g₁, hg₁m, hg₁f, hg₁r⟩ := exists_selector_of_definable hκ
    (powersetIn_mem (prod_mem hCPP P.P_mem)) hUR_def fun r hr ↦ by
      by_cases h1 : P_tag.InSliceUpTo n r
      · let F₀ := apply L.g r
        have hF₀pow := apply_mem_codomain L.g_func hr
        have hF₁pow := mapName_mem_filterPool i hQ0 hP0 hD hF₀pow
        have hF₁N : Name P (i.mapName F₀) :=
          ⟨i.mapName_mem (hg₀_name r hr).mem, i.isName_mapName (hg₀_name r hr).isName⟩
        let upF (G : Set ZFSet.{u}) (hg : IsGeneric P G) : ZFSet.{u} :=
          ZFSet.sep (fun A ↦ ∃ C ∈ val (i.preimage G) F₀, C ⊆ A) (cone₁.poset hg).P
        have hF₁_fil : ∀ G, ∀ hg : IsGeneric P G,
            ∃ F ∈ (M.extend P hg).carrier, val G (i.mapName F₀) ⊆ F ∧
              IsBorelUltra (M.extend P hg).carrier X l (val G (i.mapName B₀)) F := fun G hg ↦ by
          have hG₀ := i.preimage_isGeneric hg
          have hsub := subset_genericExtension P hg.one_mem
          have hU₀ := L.g_ultra (i.preimage G) hG₀ r hr
          have hpos_up : ∀ C ∈ val (i.preimage G) F₀, C ∈ (cone₁.poset hg).P := fun C hC ↦ by
            obtain ⟨hCp, hCB⟩ := hU₀.sub C hC
            exact mem_restrictBelow.mpr
              ⟨positives_upward_of_ccc i cone₁.ccc hg cone₁.hx cone₁.hl hl0 hreals hCp,
               by rw [hB₁_val G hg]; exact hCB⟩
          have hup_m : upF G hg ∈ (M.extend P hg).carrier := by
            let _ : TransitiveModel (genericExtension M.carrier P.P G) := (M.extend P hg).model
            have _ : (cone₁.poset hg).P ∈ (M.extend P hg).carrier := (cone₁.poset hg).P_mem
            have _ : val (i.preimage G) F₀ ∈ (M.extend P hg).carrier :=
              i.genericExtension_subset G ((hg₀_name r hr).value hG₀)
            exact sep_mem_of_definable (by zfdef) (cone₁.poset hg).P_mem
          have hup_fil : BorelFilter (M.extend P hg).carrier X l (val G (i.mapName B₀))
              (upF G hg) := by
            let _ : TransitiveModel (genericExtension M.carrier P.P G) := (M.extend P hg).model
            refine ⟨fun A hA ↦ mem_restrictBelow.mp (ZFSet.mem_sep.mp hA).1,
              ZFSet.mem_sep.mpr ⟨mem_restrictBelow.mpr ⟨cone₁.pos G hg, fun _ h ↦ h⟩,
                val (i.preimage G) B₀, hU₀.top_mem, by rw [hB₁_val G hg]⟩, ?_, ?_⟩
            · intro A₁ h₁ A₂ h₂
              obtain ⟨h1P, C₁, hC₁, h1sub⟩ := ZFSet.mem_sep.mp h₁
              obtain ⟨h2P, C₂, hC₂, h2sub⟩ := ZFSet.mem_sep.mp h₂
              have hC12 : C₁ ∩ C₂ ∈ val (i.preimage G) F₀ := hU₀.inter_mem C₁ hC₁ C₂ hC₂
              have hC12p := mem_restrictBelow.mp (hpos_up _ hC12)
              have h12b := borel_inter (hsub cone₁.hx) (hsub hlv)
                (mem_positives.mp (mem_restrictBelow.mp h1P).1).1
                (mem_positives.mp (mem_restrictBelow.mp h2P).1).1
              have h12sub : C₁ ∩ C₂ ⊆ A₁ ∩ A₂ := fun z hz ↦
                ZFSet.mem_inter.mpr ⟨h1sub (ZFSet.mem_inter.mp hz).1,
                  h2sub (ZFSet.mem_inter.mp hz).2⟩
              exact ZFSet.mem_sep.mpr ⟨mem_restrictBelow.mpr
                ⟨mem_positives.mpr ⟨h12b, positive_mono (mem_positives.mp hC12p.1).2 h12sub⟩,
                 fun _ hz ↦ (mem_restrictBelow.mp h1P).2 (ZFSet.mem_inter.mp hz).1⟩,
                C₁ ∩ C₂, hC12, h12sub⟩
            · intro A₁ h₁ A₂ h2p h2B h12
              obtain ⟨-, C, hC, hC1⟩ := ZFSet.mem_sep.mp h₁
              exact ZFSet.mem_sep.mpr ⟨mem_restrictBelow.mpr ⟨h2p, h2B⟩, C, hC, hC1.trans h12⟩
          have hCH_ext := ccc_small_preserves_chIn P cone₁.ccc hsize hCH hg
          have hinj_ext := positives_size_aleph1 hCH_ext (hsub cone₁.hx) cone₁.hl
          let _ : TransitiveModel (genericExtension M.carrier P.P G) := (M.extend P hg).model
          obtain ⟨F, hFm, hFsub, hFu⟩ := exists_borelUltra_extending
            (hsub cone₁.hx) (hsub hlv) (cone₁.pos G hg) hinj_ext hup_m hup_fil
          exact ⟨F, hFm, fun C hC ↦ hFsub (by
            rw [i.val_mapName (hg₀_name r hr).isName] at hC
            exact ZFSet.mem_sep.mpr ⟨hpos_up C hC, C, hC, fun _ h ↦ h⟩), hFu⟩
        -- Build normalized `u'` extending `i.mapName F₀` using `exists_ultra_pool_name` pattern.
        obtain ⟨u, huN, hu_test⟩ := isBorelUltraReq.maximum hF₁N cone₁.bName hxl fun G hg ↦ by
          obtain ⟨F, hFm, hFsub, hFu⟩ := hF₁_fil G hg
          have hxlV : val G xl = ZFSet.pair X l := by
            rw [val_opairName hg.one_mem, val_check (hP0 ▸ hg.one_mem),
              val_check (hP0 ▸ hg.one_mem)]
          exact ⟨F, hFm, (by
            rw [hxlV]
            exact (isBorelUltraReq_iff (V := (M.extend P hg).carrier)
              (subset_genericExtension P hg.one_mem cone₁.hx) cone₁.hl hl0 hreals hFm).mpr
              ⟨hFsub, hFu⟩)⟩
        let u' := ZFSet.sep (fun z ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
          z = ZFSet.pair (decPos P X l (i.mapName B₀) a) p ∧
            memTestRBB.Forced M.carrier P.P P.le p (decPos P X l (i.mapName B₀) a) u u u)
          (ZFSet.prod (checkPool M P D) P.P)
        have hu'm : u' ∈ M.carrier := by
          have hf2 : Definable2 M.carrier fun p c ↦
              memTestRBB.Forced M.carrier P.P P.le p c u u u :=
            memTestRBB.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
              (.const huN.mem) (.const huN.mem) (.const huN.mem)
          exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCPP hPm)
        have hu'pow : u' ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P) :=
          (mem_powersetIn (prod_mem hCPP hPm)).mpr ⟨hu'm, ZFSet.sep_subset⟩
        have hu'N : Name P u' := ⟨hu'm, isName_iff.mpr fun z hz ↦ by
          obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
          exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool hP0 hD hc).isName⟩⟩
        have hu'_val : ∀ G, ∀ hg : IsGeneric P G, val G u' = val G u := fun G hg ↦ by
          have hxlV : val G xl = ZFSet.pair X l := by
            rw [val_opairName hg.one_mem, val_check (hP0 ▸ hg.one_mem),
              val_check (hP0 ▸ hg.one_mem)]
          have hUu := ((isBorelUltraReq_iff (V := (M.extend P hg).carrier)
            (subset_genericExtension P hg.one_mem cone₁.hx)
            cone₁.hl hl0 hreals (huN.value hg)).mp (by rw [← hxlV]; exact hu_test G hg)).2
          ext A; constructor
          · intro hA
            obtain ⟨c, p, hcp, hpG, rfl⟩ := Forcing.mem_val.mp hA
            obtain ⟨-, a, ha, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp hcp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
            exact (memTestRBB.forced_iff (isName_of_mem_checkPool hP0 hD
              (decPos_mem_checkPool cone₁ (TransitiveModel.trans hNC ha)))
              huN huN huN hp₀).mp hf G hg hpG
          · intro hA
            obtain ⟨hAp, hAB⟩ := hUu.sub A hA
            obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone₁ hl0 hreals hg
              (mem_restrictBelow.mpr ⟨hAp, hAB⟩)
            have hcCP := decPos_mem_checkPool cone₁ (TransitiveModel.trans hNC ha)
            obtain ⟨p, hpG, hf⟩ := (memTestRBB.truth (isName_of_mem_checkPool hP0 hD hcCP)
              huN huN huN hg).mp
              (show val G (decPos P X l (i.mapName B₀) a) ∈ val G u by rwa [hval])
            exact Forcing.mem_val.mpr ⟨decPos P X l (i.mapName B₀) a, p, ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hcCP, hg.subset hpG⟩, a, ha, p, hg.subset hpG, rfl, hf⟩,
              hpG, hval⟩
        exact ⟨u', hu'pow, .inl ⟨h1, F₀, hF₀pow, graph L.g_func hr, i.mapName F₀, hF₁pow,
          ⟨hF₀pow, rfl⟩,
          (isBorelUltraReq.forced_iff hu'N hF₁N cone₁.bName hxl P.one_mem_P).mpr fun G hg _ ↦ by
            rw [hu'_val G hg]; exact hu_test G hg⟩⟩
      · by_cases h2 : ∃ s' ∈ aleph1In M.carrier,
            ZFSet.pair (ZFSet.pair (zfNat (n + 1)) s') r ∈ P_tag.enc
        · obtain ⟨s', hs', hsr⟩ := h2
          have hbn := hbp_sub (apply_mem_codomain hfdec_f hs')
          have hspec := princFilterName_spec cone₁ hl0 hreals hbn
          obtain ⟨u', hu'pow, hf⟩ := exists_ultra_pool_name cone₁ hCH hsize hl0 hreals hspec.1
            fun G hg ↦ by
              rw [hspec.2 G hg]
              obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp (hfdec_pos G hg s' hs')
              exact principalFilter_isBorelFilter
                (subset_genericExtension P hg.one_mem cone₁.hx)
                (subset_genericExtension P hg.one_mem hlv) (cone₁.pos G hg) hp hAB
          exact ⟨u', hu'pow, .inr (.inl ⟨h1, s', hs', hsr, apply fdec s',
            apply_mem_codomain hfdec_f hs', graph hfdec_f hs',
            princFilterName P X l (i.mapName B₀) (apply fdec s'), hspec.1.mem, rfl, hf⟩)⟩
        · have hspec := princFilterName_spec cone₁ hl0 hreals hb₀
          obtain ⟨u', hu'pow, hf⟩ := exists_ultra_pool_name cone₁ hCH hsize hl0 hreals hspec.1
            fun G hg ↦ by
              rw [hspec.2 G hg, hb₀_val G hg]
              exact principalFilter_isBorelFilter
                (subset_genericExtension P hg.one_mem cone₁.hx)
                (subset_genericExtension P hg.one_mem hlv) (cone₁.pos G hg)
                (cone₁.pos G hg) (fun _ h ↦ h)
          exact ⟨u', hu'pow, .inr (.inr ⟨h1, h2,
            princFilterName P X l (i.mapName B₀) b₀, hspec.1.mem, rfl, hf⟩)⟩
  have hg₁Name : ∀ r ∈ aleph1In M.carrier, Name P (apply g₁ r) := fun r hr ↦ by
    obtain ⟨hm, hsub⟩ := (mem_powersetIn (prod_mem hCPP P.P_mem)).mp (apply_mem_codomain hg₁f hr)
    exact ⟨hm, isName_iff.mpr fun z hz ↦ by
      obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨c, p, rfl, hp, (isName_of_mem_checkPool hP0 hD hc).isName⟩⟩
  have hg₁_spec : ∀ G, ∀ hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      IsBorelUltra (M.extend _ hg).carrier X l (val G (i.mapName B₀)) (val G (apply g₁ r)) := by
    intro G hg r hr
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hg.one_mem, val_check (hP0 ▸ hg.one_mem), val_check (hP0 ▸ hg.one_mem)]
    rcases hg₁r r hr with ⟨-, F₀, -, hrF₀, F₁, -, ⟨_, rfl⟩, hf⟩ |
      ⟨-, s', hs', -, b, -, hsb, p₀, -, rfl, hf⟩ | ⟨-, -, p₀, -, rfl, hf⟩
    · have hF₀eq : F₀ = apply L.g r := (apply_eq_of_mem (isFunction_of_isFunc L.g_func) hrF₀).symm
      subst hF₀eq
      have hF₁N : Name P (i.mapName (apply L.g r)) :=
        ⟨i.mapName_mem (hg₀_name r hr).mem, i.isName_mapName (hg₀_name r hr).isName⟩
      have ht := (isBorelUltraReq.forced_iff (hg₁Name r hr) hF₁N cone₁.bName hxl P.one_mem_P).mp
        hf G hg hg.one_mem
      rw [hxlV] at ht
      exact ((isBorelUltraReq_iff (V := (M.extend P hg).carrier)
        (subset_genericExtension P hg.one_mem cone₁.hx)
        cone₁.hl hl0 hreals ((hg₁Name r hr).value hg)).mp ht).2
    · have hbeq : b = apply fdec s' := (apply_eq_of_mem (isFunction_of_isFunc hfdec_f) hsb).symm
      subst hbeq
      have ht := (isBorelUltraReq.forced_iff (hg₁Name r hr)
        (princFilterName_spec cone₁ hl0 hreals (hbp_sub (apply_mem_codomain hfdec_f hs'))).1
        cone₁.bName hxl P.one_mem_P).mp hf G hg hg.one_mem
      rw [hxlV] at ht
      exact ((isBorelUltraReq_iff (V := (M.extend P hg).carrier)
        (subset_genericExtension P hg.one_mem cone₁.hx)
        cone₁.hl hl0 hreals ((hg₁Name r hr).value hg)).mp ht).2
    · have ht := (isBorelUltraReq.forced_iff (hg₁Name r hr)
        (princFilterName_spec cone₁ hl0 hreals hb₀).1 cone₁.bName hxl P.one_mem_P).mp
        hf G hg hg.one_mem
      rw [hxlV] at ht
      exact ((isBorelUltraReq_iff (V := (M.extend P hg).carrier)
        (subset_genericExtension P hg.one_mem cone₁.hx)
        cone₁.hl hl0 hreals ((hg₁Name r hr).value hg)).mp ht).2
  have hg₁_ext : ∀ G, ∀ hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier, P_tag.InSliceUpTo n r →
      val (i.preimage G) (apply L.g r) ⊆ val G (apply g₁ r) := by
    intro G hg r hr hro
    have hxlV : val G xl = ZFSet.pair X l := by
      rw [val_opairName hg.one_mem, val_check (hP0 ▸ hg.one_mem), val_check (hP0 ▸ hg.one_mem)]
    rcases hg₁r r hr with ⟨-, F₀, -, hrF₀, F₁, -, ⟨_, rfl⟩, hf⟩ |
      ⟨hno, -⟩ | ⟨hno, -⟩
    · have hF₀eq : F₀ = apply L.g r := (apply_eq_of_mem (isFunction_of_isFunc L.g_func) hrF₀).symm
      subst hF₀eq
      have hF₁N : Name P (i.mapName (apply L.g r)) :=
        ⟨i.mapName_mem (hg₀_name r hr).mem, i.isName_mapName (hg₀_name r hr).isName⟩
      have ht := (isBorelUltraReq.forced_iff (hg₁Name r hr) hF₁N cone₁.bName hxl P.one_mem_P).mp
        hf G hg hg.one_mem
      rw [hxlV] at ht
      have hsub := ((isBorelUltraReq_iff (V := (M.extend P hg).carrier)
        (subset_genericExtension P hg.one_mem cone₁.hx)
        cone₁.hl hl0 hreals ((hg₁Name r hr).value hg)).mp ht).1
      rwa [i.val_mapName (hg₀_name r hr).isName] at hsub
    · exact (hno hro).elim
    · exact (hno hro).elim
  have hg₁Fil : ∀ G, ∀ hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G (i.mapName B₀)) (val G (apply g₁ r)) :=
    fun G hg r hr ↦ (hg₁_spec G hg r hr).toBorelFilter
  have hg₁Cover : ∀ G, ∀ hg : IsGeneric P G, ∀ A ∈ (cone₁.poset hg).P,
      ∃ r ∈ aleph1In M.carrier, A ∈ val G (apply g₁ r) := by
    intro G hg A hA
    obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone₁ hl0 hreals hg hA
    obtain ⟨s', hs', hfs'⟩ := hfdec_onto a ha
    let r := P_tag.sliceTag (n + 1) s'
    have hr : r ∈ aleph1In M.carrier := P_tag.sliceTag_mem (n + 1) hs'
    refine ⟨r, hr, ?_⟩
    rcases hg₁r r hr with ⟨ho, -⟩ |
      ⟨-, s₂, hs₂, hsr₂, b, -, hsb, p₀, -, rfl, hf⟩ | ⟨-, hns, -⟩
    · exact (hnot_old_of_sl hs' ho).elim
    · have hs_eq : s₂ = s' :=
        (P_tag.sliceTag_inj hs₂ hs' ((htag_iff hs₂).mp hsr₂).symm).2
      subst hs_eq
      have hbeq : b = apply fdec s₂ := (apply_eq_of_mem (isFunction_of_isFunc hfdec_f) hsb).symm
      subst hbeq
      have hxlV : val G xl = ZFSet.pair X l := by
        rw [val_opairName hg.one_mem, val_check (hP0 ▸ hg.one_mem), val_check (hP0 ▸ hg.one_mem)]
      have ht := (isBorelUltraReq.forced_iff (hg₁Name r hr)
        (princFilterName_spec cone₁ hl0 hreals (hbp_sub (apply_mem_codomain hfdec_f hs₂))).1
        cone₁.bName hxl P.one_mem_P).mp hf G hg hg.one_mem
      rw [hxlV] at ht
      apply ((isBorelUltraReq_iff (V := (M.extend P hg).carrier)
        (subset_genericExtension P hg.one_mem cone₁.hx)
        cone₁.hl hl0 hreals ((hg₁Name r hr).value hg)).mp ht).1
      rw [(princFilterName_spec cone₁ hl0 hreals (hbp_sub (apply_mem_codomain hfdec_f hs₂))).2 G hg,
        hfs', hval]
      exact mem_self_principalFilter (mem_restrictBelow.mp hA).1 (mem_restrictBelow.mp hA).2
    · exact (hns ⟨s', hs', (htag_iff hs').mpr rfl⟩).elim
  obtain ⟨T_base, hTb, hTb_guide, hTb_code⟩ := exists_borel_table_of_guides_code
    cone₁ hCH hsize hl0 hreals hg₁m (isFunction_of_isFunc hg₁f)
    (fun r hr ↦ (dom_eq_of_isFunc hg₁f).symm ▸ hr) hg₁Name hg₁Fil hg₁Cover
  -- Splice `T_new`: old (`i.mapName ∘ L.T`) on `InSliceUpTo n × InSliceUpTo n`,
  -- `T_base` on `sliceTag (n + 1)`, and `b₀` elsewhere.
  let R (e y : ZFSet.{u}) : Prop :=
    ∃ r ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ ∧
      ((P_tag.InSliceUpTo n r ∧ P_tag.InSliceUpTo n ξ ∧
          ∃ c ∈ checkPool M Q D, ZFSet.pair e c ∈ L.T ∧
            (c ∈ checkPool M Q D ∧ y = i.mapName c)) ∨
       ((¬ (P_tag.InSliceUpTo n r ∧ P_tag.InSliceUpTo n ξ)) ∧
          ∃ η ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc ∧
            ∃ y' ∈ M.carrier, y' = apply T_base (ZFSet.pair r η) ∧ y = y') ∨
       ((¬ (P_tag.InSliceUpTo n r ∧ P_tag.InSliceUpTo n ξ)) ∧
          (¬ ∃ η ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc) ∧
          y = b₀))
  have hR_def : Definable2 M.carrier R := by
    have _ := L.tbl.mem; have _ := hTb.mem; have _ := hb₀m; have _ := P_tag.enc_mem
    have _ : zfNat.{u} (n + 1) ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega _)
    have hdin := P_tag.def_inSliceUpTo n
    have hdmc := def_mapName_on_checkPool i hQ0 hP0 hD
    have hTapp : Definable3 M.carrier fun y r η ↦ y = apply T_base (ZFSet.pair r η) := by
      zfdef [def_app, app_mem]
    have hTb_m : ∀ r ∈ M.carrier, ∀ η ∈ M.carrier, apply T_base (ZFSet.pair r η) ∈ M.carrier :=
      fun r hr η hη ↦ app_mem _ hTb.mem _ (pair_mem hr hη)
    unfold R; zfdef [hdin, hdmc, hTapp, hTb_m]
  have hR_tot : ∀ e ∈ entries M.carrier true, ∃ y ∈ checkPool M P D, R e y := by
    intro e he
    obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    by_cases h1 : P_tag.InSliceUpTo n r ∧ P_tag.InSliceUpTo n ξ
    · have hc := L.tbl.in_checks he
      exact ⟨i.mapName (apply L.T (ZFSet.pair r ξ)),
        mapName_mem_checkPool i hQ0 hP0 hD hc,
        r, hr, ξ, hξ, rfl, .inl ⟨h1.1, h1.2, _, hc, L.T_dom _ he, hc, rfl⟩⟩
    · by_cases h2 : ∃ η ∈ aleph1In M.carrier,
          ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc
      · obtain ⟨η, hη, hsr⟩ := h2
        exact ⟨apply T_base (ZFSet.pair r η),
          hTb.in_checks ((mem_entries (wide := true)).mpr ⟨hr, hη⟩),
          r, hr, ξ, hξ, rfl, .inr (.inl ⟨h1, η, hη, hsr, _,
            app_mem _ hTb.mem _ (pair_mem (TransitiveModel.trans hκ hr)
              (TransitiveModel.trans hκ hη)), rfl, rfl⟩)⟩
      · exact ⟨b₀, hb₀, r, hr, ξ, hξ, rfl, .inr (.inr ⟨h1, h2, rfl⟩)⟩
  have hE := entries_mem (V := M.carrier) true
  let T_new := ZFSet.pairSep R (entries M.carrier true) (checkPool M P D)
  have hTm : T_new ∈ M.carrier := pairSep_mem hR_def hE hCPP
  have hTf : ZFSet.IsFunc (entries M.carrier true) (checkPool M P D) T_new := by
    refine ⟨Filling.pairSep_subset, fun e he ↦ ?_⟩
    obtain ⟨y, hyCP, hR⟩ := hR_tot e he
    refine ⟨y, Filling.pair_mem_pairSep.mpr ⟨he, hyCP, hR⟩, fun y' hy' ↦ ?_⟩
    obtain ⟨r, hr, ξ, hξ, rfl, h1⟩ := hR
    obtain ⟨r', hr', ξ', hξ', heq, h2⟩ := (Filling.pair_mem_pairSep.mp hy').2.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rcases h1 with ⟨h1r, h1x, c₁, _, hc₁T, -, rfl⟩ |
      ⟨hno1, η₁, hη₁, hξ₁, y₁, -, rfl, rfl⟩ | ⟨hno1, hns1, rfl⟩ <;>
    rcases h2 with ⟨h2r, h2x, c₂, _, hc₂T, -, rfl⟩ |
      ⟨hno2, η₂, hη₂, hξ₂, y₂, -, rfl, rfl⟩ | ⟨hno2, hns2, rfl⟩
    · have hc₁e : c₁ = apply L.T (ZFSet.pair r ξ) :=
        (apply_eq_of_mem L.tbl.func hc₁T).symm
      have hc₂e : c₂ = apply L.T (ZFSet.pair r ξ) :=
        (apply_eq_of_mem L.tbl.func hc₂T).symm
      rw [hc₁e, hc₂e]
    · exact (hno2 ⟨h1r, h1x⟩).elim
    · exact (hno2 ⟨h1r, h1x⟩).elim
    · exact (hno1 ⟨h2r, h2x⟩).elim
    · have hηeq := (P_tag.sliceTag_inj hη₁ hη₂
        (((htag_iff hη₁).mp hξ₁).symm.trans ((htag_iff hη₂).mp hξ₂))).2
      rw [hηeq]
    · exact (hns2 ⟨η₁, hη₁, hξ₁⟩).elim
    · exact (hno1 ⟨h2r, h2x⟩).elim
    · exact (hns1 ⟨η₂, hη₂, hξ₂⟩).elim
    · rfl
  have hT_old : ∀ r ∈ aleph1In M.carrier, P_tag.InSliceUpTo n r →
      ∀ ξ ∈ aleph1In M.carrier, P_tag.InSliceUpTo n ξ →
      apply T_new (ZFSet.pair r ξ) = i.mapName (apply L.T (ZFSet.pair r ξ)) :=
    fun r hr hro ξ hξ hxo ↦ by
      have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
      have hc := L.tbl.in_checks he
      exact apply_eq_of_mem (isFunction_of_isFunc hTf)
        (Filling.pair_mem_pairSep.mpr ⟨he, mapName_mem_checkPool i hQ0 hP0 hD hc,
          r, hr, ξ, hξ, rfl, .inl ⟨hro, hxo, _, hc, L.T_dom _ he, hc, rfl⟩⟩)
  have hT_sl : ∀ r ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      apply T_new (ZFSet.pair r (P_tag.sliceTag (n + 1) η)) = apply T_base (ZFSet.pair r η) :=
    fun r hr η hη ↦ by
      have he := (mem_entries (wide := true)).mpr ⟨hr, P_tag.sliceTag_mem (n + 1) hη⟩
      have hno : ¬ (P_tag.InSliceUpTo n r ∧ P_tag.InSliceUpTo n (P_tag.sliceTag (n + 1) η)) :=
        fun h ↦ hnot_old_of_sl hη h.2
      exact apply_eq_of_mem (isFunction_of_isFunc hTf)
        (Filling.pair_mem_pairSep.mpr ⟨he,
          hTb.in_checks ((mem_entries (wide := true)).mpr ⟨hr, hη⟩),
          r, hr, _, P_tag.sliceTag_mem (n + 1) hη, rfl,
          .inr (.inl ⟨hno, η, hη, (htag_iff hη).mpr rfl, _,
            app_mem _ hTb.mem _ (pair_mem (TransitiveModel.trans hκ hr)
              (TransitiveModel.trans hκ hη)), rfl, rfl⟩)⟩)
  have hT_top : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      ¬ (P_tag.InSliceUpTo n r ∧ P_tag.InSliceUpTo n ξ) →
      (¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 1) η) →
      apply T_new (ZFSet.pair r ξ) = b₀ := fun r hr ξ hξ hno hns ↦ by
    have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hTf)
      (Filling.pair_mem_pairSep.mpr ⟨he, hb₀, r, hr, ξ, hξ, rfl,
        .inr (.inr ⟨hno, fun ⟨η, hη, hp⟩ ↦ hns ⟨η, hη, (htag_iff hη).mp hp⟩, rfl⟩)⟩)
  have hT_in_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      ∀ ξ ∈ aleph1In M.carrier, val G (apply T_new (ZFSet.pair r ξ)) ∈ val G (apply g₁ r) := by
    intro G hg r hr ξ hξ
    by_cases h1 : P_tag.InSliceUpTo n r ∧ P_tag.InSliceUpTo n ξ
    · have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
      rw [hT_old r hr h1.1 ξ hξ h1.2, i.val_mapName (L.tbl.name he).isName]
      exact hg₁_ext G hg r hr h1.1 (L.T_in_g (i.preimage G) (i.preimage_isGeneric hg) r hr ξ hξ)
    · by_cases h2 : ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 1) η
      · obtain ⟨η, hη, rfl⟩ := h2
        rw [hT_sl r hr η hη]
        exact (hTb_guide G hg r hr _).mp ⟨η, hη, rfl⟩
      · rw [hT_top r hr ξ hξ h1 h2, hb₀_val G hg]
        exact (hg₁Fil G hg r hr).top_mem
  have hT_in_checks : ∀ ⦃e⦄, e ∈ entries M.carrier true → apply T_new e ∈ checkPool M P D :=
    fun _ he ↦ apply_mem_codomain hTf he
  have hT_name : ∀ ⦃e⦄, e ∈ entries M.carrier true → Name P (apply T_new e) :=
    fun _ he ↦ isName_of_mem_checkPool hP0 hD (hT_in_checks he)
  have hT_cond : ∀ G, ∀ hg : IsGeneric P G, ∀ ⦃e⦄, e ∈ entries M.carrier true →
      val G (apply T_new e) ∈ (cone₁.poset hg).P := fun G hg e he ↦ by
    obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    exact mem_restrictBelow.mpr ((hg₁Fil G hg r hr).sub _ (hT_in_g G hg r hr ξ hξ))
  have hT_entry : ∀ G, ∀ hg : IsGeneric P G, ∀ A ∈ (cone₁.poset hg).P,
      ∃ e ∈ entries M.carrier true, val G (apply T_new e) = A := fun G hg A hA ↦ by
    obtain ⟨e, he, hval⟩ := hTb.entry G hg A hA
    obtain ⟨r, hr, η, hη, rfl⟩ := ZFSet.mem_prod.mp he
    refine ⟨ZFSet.pair r (P_tag.sliceTag (n + 1) η),
      (mem_entries (wide := true)).mpr ⟨hr, P_tag.sliceTag_mem (n + 1) hη⟩, ?_⟩
    rw [hT_sl r hr η hη, hval]
  have hT_meet : ∀ ⦃r ξ η⦄, r ∈ letters M.carrier true →
      ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      ∃ ζ ∈ aleph1In M.carrier, ∀ G, IsGeneric P G →
        val G (apply T_new (ZFSet.pair r ζ)) =
          val G (apply T_new (ZFSet.pair r ξ)) ∩ val G (apply T_new (ZFSet.pair r η)) := by
    intro r ξ η hr hξ hη
    have hre : r ∈ aleph1In M.carrier := hr
    have h1N := hT_name ((mem_entries (wide := true)).mpr ⟨hre, hξ⟩)
    have h2N := hT_name ((mem_entries (wide := true)).mpr ⟨hre, hη⟩)
    have hTsub : ∀ G, IsGeneric P G → val G (apply T_new (ZFSet.pair r ξ)) ⊆ D := fun G hg ↦
      (mem_restrictBelow.mp
        (hT_cond G hg ((mem_entries (wide := true)).mpr ⟨hre, hξ⟩))).2.trans (hBsub G hg)
    obtain ⟨c, hcCP, hc_val⟩ := inter_checkPool_rbb hP0 hD h1N h2N hTsub
    have hcN := isName_of_mem_checkPool hP0 hD hcCP
    have hcg : ∀ G, ∀ hg : IsGeneric P G, val G c ∈ val G (apply g₁ r) := fun G hg ↦ by
      rw [hc_val G hg]
      exact (hg₁Fil G hg r hre).inter_mem _ (hT_in_g G hg r hre ξ hξ) _
        (hT_in_g G hg r hre η hη)
    obtain ⟨ζ₀, hζ₀, hζ₀_eq⟩ := table_code_tag_rbb cone₁ hl0 hreals hg₁Fil hTb_code hre hcN hcg
    refine ⟨P_tag.sliceTag (n + 1) ζ₀, P_tag.sliceTag_mem (n + 1) hζ₀, fun G hg ↦ ?_⟩
    rw [hT_sl r hre ζ₀ hζ₀, hζ₀_eq G hg, hc_val G hg]
  have hTbl : BorelTable P X l (i.mapName B₀) T_new :=
    ⟨cone₁, hTm, isFunction_of_isFunc hTf, hT_in_checks, hT_name, hT_cond, hT_entry, hT_meet⟩
  refine ⟨⟨cone₁, T_new, g₁, hTbl,
    fun e he ↦ pair_apply_mem (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸ he),
    hg₁m, hg₁f, hg₁_spec, hT_in_g,
    fun G hg r hr A hA ↦ by
      obtain ⟨η, hη, heq⟩ := (hTb_guide G hg r hr A).mpr hA
      exact ⟨P_tag.sliceTag (n + 1) η, P_tag.sliceTag_mem (n + 1) hη,
        by rw [hT_sl r hr η hη, heq]⟩,
    fun r hr ξ hξ hnot G hg ↦ by
      have hno : ¬ (P_tag.InSliceUpTo n r ∧ P_tag.InSliceUpTo n ξ) :=
        fun h ↦ hnot (let ⟨k, hk, η, hη, he⟩ := h.2; ⟨k, hk.trans (Nat.le_succ n), η, hη, he⟩)
      have hns : ¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 1) η :=
        fun ⟨η, hη, he⟩ ↦ hnot ⟨n + 1, le_rfl, η, hη, he⟩
      rw [hT_top r hr ξ hξ hno hns, hb₀_val G hg],
    fun r hr A hA hnum huniq ↦ by
      obtain ⟨ξ, hξ, -, hm⟩ := table_mix_in_slice P_tag (n + 1) cone₁ hl0 hreals hTbl
        hg₁Fil hT_in_g hTb_code hT_sl hr hA hnum huniq
      exact ⟨ξ, hξ, hm⟩⟩,
    hg₁_ext,
    fun r hr hro ξ hξ hxo G hg ↦ by
      have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
      rw [hT_old r hr hro ξ hξ hxo, i.val_mapName (L.tbl.name he).isName]⟩

end TopologyByExample.Forcing.CaptureWideModels
