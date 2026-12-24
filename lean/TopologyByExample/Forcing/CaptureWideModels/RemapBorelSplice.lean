/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapBorelTower

/-!
# Splicing coherent `TagPartition`-indexed `BorelTable`s for Case 2 (`C_l ↾ B`)

Constructs the coherent `BorelTable` sequence `T_0, T_1, T_2, …` across
extra-vertex arities `n = 0, 1, 2, …` for any Case 2 Borel cone `C_l ↾ B`:

1. `mapName_check_eq` and `mapName_mem_checkPool`: for any complete embedding
   `i : CompleteEmbedding Q P` with `Q.one = ∅` and `P.one = ∅`, `i.mapName`
   fixes all `check ∅ x` names and preserves `checkPool M _ D`.
2. `filterUpwardName`: builds a `P`-name for the upward closure in
   `(cone₁.poset hG).P` of a `Q`-filter `val (i.preimage G) F₀` (valid by
   `positives_upward_of_ccc`).
3. `spliceBorelTable_base` and `spliceBorelTable_step`: produce a complete
   `BorelTable` `T` together with a maximal-guide family `g` such that:
   - at step `n`, `T` agrees **strictly** with `T_old` on `InSliceUpTo n`
     (`val G (apply T (r, ξ)) = val (i.preimage G) (apply T_old (r, ξ))`),
   - outside `InSliceUpTo (n + 1)`, `T` evaluates to the full cone `val G B`,
   - `g` extends `g_old` at every guide index `r ∈ aleph1In M.carrier`,
   - `T` supports simultaneous antichain mixing at every guide index `r`
     returning a tag inside `InSliceUpTo (n + 1)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta
open CaptureFormula TreePoset

/-! ### 1. `mapName` on `check ∅ x` and `checkPool` -/

/-- Any complete embedding preserving `∅` fixes all canonical check names `check ∅ x`. -/
theorem mapName_check_eq {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅) (x : ZFSet.{u}) :
    i.mapName (check ∅ x) = check ∅ x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    ext z
    rw [i.mem_mapName, mem_check]
    constructor
    · rintro ⟨σ, q, hσq, -, rfl⟩
      obtain ⟨y, hyx, hpair⟩ := mem_check.mp hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih y.rank (hr ▸ ZFSet.rank_lt_of_mem hyx) y rfl
      refine ⟨y, hyx, ?_⟩
      rw [hih, ← hQ0, i.map_one, hP0, hQ0]
    · rintro ⟨y, hyx, rfl⟩
      have hih := ih y.rank (hr ▸ ZFSet.rank_lt_of_mem hyx) y rfl
      refine ⟨check ∅ y, ∅, mem_check.mpr ⟨y, hyx, rfl⟩, hQ0 ▸ Q.one_mem_P, ?_⟩
      rw [hih, ← hQ0, i.map_one, hP0, hQ0]

/-- Any complete embedding preserving `∅` pushes `checkPool M Q D` into `checkPool M P D`. -/
theorem mapName_mem_checkPool {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {D a : ZFSet.{u}} (hDm : D ∈ M.carrier) (ha : a ∈ checkPool M Q D) :
    i.mapName a ∈ checkPool M P D := by
  obtain ⟨ham, hasub⟩ := (mem_powersetIn
    (prod_mem (RandomGuess.checks_mem (empty_mem M.carrier) hDm) Q.P_mem)).mp ha
  refine (mem_powersetIn
    (prod_mem (RandomGuess.checks_mem (empty_mem M.carrier) hDm) P.P_mem)).mpr
    ⟨i.mapName_mem ham, fun z hz ↦ ?_⟩
  obtain ⟨σ, q, hσq, hqQ, rfl⟩ := i.mem_mapName.mp hz
  obtain ⟨hσc, _⟩ := ZFSet.pair_mem_prod.mp (hasub hσq)
  obtain ⟨t, htD, rfl⟩ := RandomGuess.mem_checks.mp hσc
  rw [mapName_check_eq i hQ0 hP0 t]
  exact ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨t, htD, rfl⟩, i.apply_mem_P hqQ⟩

/-! ### 2. `P`-name for a binary intersection and `table_inter_tag` -/

private def memTestRBS : Requirement.{u} where
  test := fun _ _ x a _ _ ↦ x ∈ a
  uniform := by uform

private def hasEvalPairRBS : Requirement.{u} where
  test := fun V _ a b xl _ ↦
    ∃ X ∈ V, ∃ l ∈ V, xl = ZFSet.pair X l ∧ HasEval V X l a b
  uniform := by
    have hev : Uniform.{u} fun V _ ρ ↦ HasEval V (ρ 1) (ρ 0) (ρ 2) (ρ 3) :=
      (uniform_hasEval.reindex
        (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).of_iff fun _ _ _ _ ↦ Iff.rfl
    have hbody := (eq (.var 4) (Term.pair (.var 1) (.var 0))).and hev
    exact (ex (ex hbody)).of_iff fun _ _ _ _ ↦ Iff.rfl

private def interMemReq : Requirement.{u} where
  test := fun _ _ x a b _ ↦ x ∈ a ∧ x ∈ b
  uniform := by uform

private theorem clip_to_codeBase_rbs {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {l : ZFSet.{u}} (ho : P.one = ∅) (hl : l ∈ M.carrier)
    {c₀ : ZFSet.{u}} (hc : Name P c₀) :
    ∃ c₁ ∈ checkPool M P (codeBase l),
      ∀ H, IsGeneric P H → val H c₁ = val H c₀ ∩ codeBase l := by
  have hB := codeBase_mem (V := M.carrier) hl
  have hPm := P.P_mem
  have hlem := P.le_mem
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) h0m).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ hx ↦ check_mem h0m hx
  have hfdef : Definable2 M.carrier
      (fun p t ↦ memTestRBS.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀) :=
    memTestRBS.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const hc.mem) (.const hc.mem) (.const hc.mem)
  let c₁ := ZFSet.sep (fun z ↦ ∃ t ∈ codeBase l, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      memTestRBS.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀)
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
    have hmem := (memTestRBS.forced_iff
      (check_name ho (TransitiveModel.trans hB ht₀)) hc hc hc hp₀).mp hf H hH hpH
    change val H (check ∅ t) ∈ val H c₀ at hmem
    exact ⟨by rwa [val_check h0] at hmem, ht₀⟩
  · rintro ⟨htc, htB⟩
    have hchk := check_name ho (TransitiveModel.trans hB htB)
    have hmem : val H (check ∅ t) ∈ val H c₀ := by rwa [val_check h0]
    obtain ⟨p, hpH, hf⟩ := (memTestRBS.truth hchk hc hc hc hH).mp hmem
    exact Forcing.mem_val.mpr ⟨check ∅ t, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨t, htB, rfl⟩, hH.subset hpH⟩,
        t, htB, p, hH.subset hpH, rfl, hf⟩, hpH, val_check h0 t⟩

/-- Build a `P`-name inside `checkPool M P D` evaluating to `val G a ∩ val G b`. -/
private theorem inter_checkPool_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (ho : P.one = ∅) {D a b : ZFSet.{u}} (hDm : D ∈ M.carrier)
    (ha : Name P a) (hb : Name P b)
    (ha_sub : ∀ G, IsGeneric P G → val G a ⊆ D) :
    ∃ c ∈ checkPool M P D, ∀ G, IsGeneric P G → val G c = val G a ∩ val G b := by
  have hPm := P.P_mem
  have hlem := P.le_mem
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) h0m).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ hx ↦ check_mem h0m hx
  have hfdef : Definable2 M.carrier
      (fun p t ↦ interMemReq.Forced M.carrier P.P P.le p (check ∅ t) a b ∅) :=
    interMemReq.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const ha.mem) (.const hb.mem) (.const h0m)
  let c := ZFSet.sep (fun z ↦ ∃ t ∈ D, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      interMemReq.Forced M.carrier P.P P.le p (check ∅ t) a b ∅)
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
    have hm := (interMemReq.forced_iff
      (check_name ho (TransitiveModel.trans hDm ht₀)) ha hb h0N hp₀).mp hf G hG hpG
    change val G (check ∅ t) ∈ val G a ∧ val G (check ∅ t) ∈ val G b at hm
    rwa [val_check h0] at hm
  · rintro ⟨hta, htb⟩
    have htD : t ∈ D := ha_sub G hG hta
    have hchk := check_name ho (TransitiveModel.trans hDm htD)
    have hm : interMemReq.test (M.extend P hG).carrier
        (val G (check ∅ t)) (val G a) (val G b) (val G ∅) := by
      change val G (check ∅ t) ∈ val G a ∧ val G (check ∅ t) ∈ val G b
      rw [val_check h0]; exact ⟨hta, htb⟩
    obtain ⟨p, hpG, hf⟩ := (interMemReq.truth hchk ha hb h0N hG).mp hm
    exact Forcing.mem_val.mpr ⟨check ∅ t, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨t, htD, rfl⟩, hG.subset hpG⟩,
        t, htD, p, hG.subset hpG, rfl, hf⟩, hpG, val_check h0 t⟩

set_option linter.longDeclaration false in
/-- Helper: any `P`-name `b` whose value always lies in guide `r` of a
`BorelTable` built with `exists_borel_table_of_guides_code` is realized at a
single `G`-independent index `η ∈ aleph1In M.carrier`. -/
private theorem table_code_tag {M : CTM.{u}} {P : ForcingPoset M.carrier}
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
    (hr : r ∈ aleph1In M.carrier)
    (hbN : Name P b)
    (hbg : ∀ G, ∀ _hg : IsGeneric P G, val G b ∈ val G (apply g r)) :
    ∃ η ∈ aleph1In M.carrier, ∀ G, ∀ _hg : IsGeneric P G,
      val G (apply T (ZFSet.pair r η)) = val G b := by
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hPm := P.P_mem
  have hlem := P.le_mem
  have ho : P.one = ∅ := cone.top
  have hoP : P.one ∈ P.P := P.one_mem_P
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName hoP (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have h0N : Name P ∅ := ⟨h0m, isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  have hGood_def : Definable2 M.carrier fun q c ↦
      c ∈ niceCodeNames M.carrier P.P P.le l ∧
      hasEvalPairRBS.Forced M.carrier P.P P.le q c b xl ∅ := by
    have hf := hasEvalPairRBS.forced_term (.const hPm) (.const hlem) (.var 0)
      (.var 1) (.const hbN.mem) (.const hxl.mem) (.const h0m)
    zfdef [hf]
  let S := ZFSet.sep (fun q ↦ ∃ c ∈ niceCodeNames M.carrier P.P P.le l,
    hasEvalPairRBS.Forced M.carrier P.P P.le q c b xl ∅) P.P
  have hSm : S ∈ M.carrier := by
    have hf : Definable2 M.carrier fun c q ↦
        hasEvalPairRBS.Forced M.carrier P.P P.le q c b xl ∅ :=
      hasEvalPairRBS.forced_term (.const hPm) (.const hlem) (.var 1)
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
    obtain ⟨c₁, hc₁P, hc₁_val⟩ := clip_to_codeBase_rbs ho hlv ⟨hc₀m, hc₀n⟩
    have hc₁_eq : val G c₁ = val G c₀ := by
      rw [hc₁_val G hG]
      exact ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
        fun h ↦ ZFSet.mem_inter.mpr ⟨h, hCE.1 h⟩⟩
    obtain ⟨c, hc, hval_eq⟩ := niceCodeNames_represents ho hlv
      (isName_of_mem_checkPool ho (codeBase_mem hlv) hc₁P)
      (fun H hH ↦ by rw [hc₁_val H hH]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    have hcN : Name P c := niceCodeName_isName ho hlv hc
    have htest : hasEvalPairRBS.test (M.extend P hG).carrier
        (val G c) (val G b) (val G xl) (val G ∅) :=
      ⟨X, hsub cone.hx, l, hsub hlv, hxlV, by rwa [hval_eq G hG, hc₁_eq]⟩
    obtain ⟨q₁, hq₁G, hf₁⟩ := (hasEvalPairRBS.truth hcN hbN hxl h0N hG).mp htest
    obtain ⟨q, hqG, hqq₀, hqq₁⟩ := hG.directed hq₀G hq₁G
    have hfq : hasEvalPairRBS.Forced M.carrier P.P P.le q c b xl ∅ :=
      (hasEvalPairRBS.forced_iff hcN hbN hxl h0N (hG.subset hqG)).mpr
        fun H hH hqH ↦ (hasEvalPairRBS.forced_iff hcN hbN hxl h0N (hG.subset hq₁G)).mp hf₁
          H hH (hH.upward hqH (hG.subset hq₁G) hqq₁)
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hfq⟩, hqq₀⟩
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
  have htest := (hasEvalPairRBS.forced_iff hcN hbN hxl h0N (hEP hqE)).mp
    (hcfn_spec q hqE).2 G hg hqG
  obtain ⟨X', -, l', -, hxl', hEv⟩ := htest
  rw [hxlV] at hxl'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxl'
  have hEv' : HasEval (M.extend P hg).carrier X l (val G a_mix) (val G b) := by
    rwa [hval_amix G hg, hcmix_val G hg q hqE hqG]
  exact hη_eq G hg _ (hbg G hg) hEv'

/-! ### 3. Splicing a `BorelTable` onto `InSliceUpTo n` + slice `n + 1` -/

/-- Helper: `definable` extraction of `η` from `ξ = P_tag.sliceTag m η`. -/
private theorem def_slice_inv {M : CTM.{u}} (P_tag : TagPartition M) (m : ℕ) :
    Definable2 M.carrier fun η ξ ↦ η ∈ aleph1In M.carrier ∧ ξ = P_tag.sliceTag m η := by
  have _ := P_tag.enc_mem
  have _ : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have _ : zfNat.{u} m ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have hd : Definable2 M.carrier fun η ξ ↦
      η ∈ aleph1In M.carrier ∧ ZFSet.pair (ZFSet.pair (zfNat m) η) ξ ∈ P_tag.enc := by zfdef
  exact hd.of_iff fun ρ _ ↦ and_congr_right fun hη ↦ by
    have hp := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hη⟩
    exact ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc P_tag.enc_inj.1) h).symm,
      fun h ↦ h ▸ CaptureVertices.graph P_tag.enc_inj.1 hp⟩

set_option linter.longDeclaration false in
/-- Helper: splice an optional old `BorelTable` (on `InSliceUpTo n`), a fresh
`BorelTable` `T_base` (on slice `m`), and a top-cone check-pool name `b₀`
(outside both) into a single `BorelTable` on `entries M.carrier true`. -/
theorem splice_borel_core {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X l B g T_base b₀ : ZFSet.{u}} (P_tag : TagPartition M)
    (cone : BorelConeName P X l B)
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hb₀ : b₀ ∈ checkPool M P (tuples M.carrier X l))
    (hb₀_val : ∀ G, IsGeneric P G → val G b₀ = val G B)
    (hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g r)))
    (hTb : BorelTable P X l B T_base)
    (hTb_guide : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier, ∀ A,
      (∃ η ∈ aleph1In M.carrier, val G (apply T_base (ZFSet.pair r η)) = A) ↔
        A ∈ val G (apply g r))
    (hTb_code : ∀ r ∈ aleph1In M.carrier, ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ η ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
        ∀ A ∈ val G (apply g r),
          HasEval (M.extend _ hg).carrier X l (val G a) A →
            val G (apply T_base (ZFSet.pair r η)) = A)
    (m : ℕ) (useOld : ZFSet.{u} → Prop) (hOld_def : Definable1 M.carrier useOld)
    (oldMap : ZFSet.{u} → ZFSet.{u}) (hOld_mem : ∀ e ∈ entries M.carrier true,
      oldMap e ∈ checkPool M P (tuples M.carrier X l))
    (hOld_def2 : Definable2 M.carrier fun y e ↦ y = oldMap e)
    (hOld_in_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      ∀ ξ ∈ aleph1In M.carrier, useOld ξ →
        val G (oldMap (ZFSet.pair r ξ)) ∈ val G (apply g r))
    (hdisj : ∀ η ∈ aleph1In M.carrier, ¬ useOld (P_tag.sliceTag m η)) :
    ∃ T, BorelTable P X l B T ∧
      ZFSet.IsFunc (entries M.carrier true) (checkPool M P (tuples M.carrier X l)) T ∧
      (∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, useOld ξ →
        apply T (ZFSet.pair r ξ) = oldMap (ZFSet.pair r ξ)) ∧
      (∀ r ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        apply T (ZFSet.pair r (P_tag.sliceTag m η)) = apply T_base (ZFSet.pair r η)) ∧
      (∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
        ¬ useOld ξ → (¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag m η) →
        apply T (ZFSet.pair r ξ) = b₀) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hE := entries_mem (V := M.carrier) true
  have hb₀m : b₀ ∈ M.carrier := TransitiveModel.trans hCP hb₀
  let R (e y : ZFSet.{u}) : Prop :=
    ∃ r ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ ∧
      ((useOld ξ ∧ y = oldMap e) ∨
       (¬ useOld ξ ∧ (∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag m η ∧
          y = apply T_base (ZFSet.pair r η))) ∨
       (¬ useOld ξ ∧ (¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag m η) ∧ y = b₀))
  have hR_def : Definable2 M.carrier R := by
    have _ := hTb.mem; have _ := hb₀m
    have _ := P_tag.enc_mem
    have _ : zfNat.{u} m ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
    have hTapp : Definable3 M.carrier fun y r η ↦ y = apply T_base (ZFSet.pair r η) := by
      zfdef [def_app, app_mem]
    have hTb_m : ∀ r ∈ M.carrier, ∀ η ∈ M.carrier, apply T_base (ZFSet.pair r η) ∈ M.carrier :=
      fun r hr η hη ↦ app_mem _ hTb.mem _ (pair_mem hr hη)
    have h : Definable2 M.carrier fun e y ↦
        ∃ r ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ ∧
          ((useOld ξ ∧ y = oldMap e) ∨
           (¬ useOld ξ ∧ (∃ η ∈ aleph1In M.carrier,
              ZFSet.pair (ZFSet.pair (zfNat m) η) ξ ∈ P_tag.enc ∧
              ∃ y' ∈ M.carrier, y' = apply T_base (ZFSet.pair r η) ∧ y = y')) ∨
           (¬ useOld ξ ∧
              (¬ ∃ η ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair (zfNat m) η) ξ ∈ P_tag.enc) ∧
              y = b₀)) := by
      zfdef [hOld_def, hOld_def2, hTapp, hTb_m]
    exact h.of_iff fun _ _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
      exists_congr fun ξ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
      have htag : ∀ η ∈ aleph1In M.carrier,
          ZFSet.pair (ZFSet.pair (zfNat m) η) ξ ∈ P_tag.enc ↔ ξ = P_tag.sliceTag m η :=
        fun η hη ↦
          ⟨fun hp ↦ (apply_eq_of_mem (isFunction_of_isFunc P_tag.enc_inj.1) hp).symm,
           fun he ↦ he ▸ CaptureVertices.graph P_tag.enc_inj.1
             (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hη⟩)⟩
      exact or_congr_right (or_congr
        (and_congr_right fun _ ↦ exists_congr fun η ↦ and_congr_right fun hη ↦
          and_congr (htag η hη)
            ⟨fun ⟨_, _, he, hye⟩ ↦ hye.trans he,
             fun hy ↦ ⟨_, hTb_m r (TransitiveModel.trans hκ hr) η (TransitiveModel.trans hκ hη),
               rfl, hy⟩⟩)
        (and_congr_right fun _ ↦ and_congr_left fun _ ↦
          not_congr (exists_congr fun η ↦ and_congr_right (htag η))))
  have hR_tot : ∀ e ∈ entries M.carrier true, ∃ y ∈ checkPool M P D, R e y := by
    intro e he
    obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    by_cases h1 : useOld ξ
    · exact ⟨oldMap (ZFSet.pair r ξ), hOld_mem _ he, r, hr, ξ, hξ, rfl, .inl ⟨h1, rfl⟩⟩
    · by_cases h2 : ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag m η
      · obtain ⟨η, hη, rfl⟩ := h2
        exact ⟨apply T_base (ZFSet.pair r η),
          hTb.in_checks ((mem_entries (wide := true)).mpr ⟨hr, hη⟩),
          r, hr, _, hξ, rfl, .inr (.inl ⟨h1, η, hη, rfl, rfl⟩)⟩
      · exact ⟨b₀, hb₀, r, hr, ξ, hξ, rfl, .inr (.inr ⟨h1, h2, rfl⟩)⟩
  let T := ZFSet.pairSep R (entries M.carrier true) (checkPool M P D)
  have hTm : T ∈ M.carrier := pairSep_mem hR_def hE hCP
  have hTf : ZFSet.IsFunc (entries M.carrier true) (checkPool M P D) T := by
    refine ⟨Filling.pairSep_subset, fun e he ↦ ?_⟩
    obtain ⟨y, hyCP, hR⟩ := hR_tot e he
    refine ⟨y, Filling.pair_mem_pairSep.mpr ⟨he, hyCP, hR⟩, fun y' hy' ↦ ?_⟩
    obtain ⟨r, hr, ξ, hξ, rfl, h1⟩ := hR
    obtain ⟨r', hr', ξ', hξ', heq, h2⟩ := (Filling.pair_mem_pairSep.mp hy').2.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rcases h1 with ⟨ho1, rfl⟩ | ⟨hno1, η₁, hη₁, hξ₁, rfl⟩ | ⟨hno1, hns1, rfl⟩ <;>
    rcases h2 with ⟨ho2, rfl⟩ | ⟨hno2, η₂, hη₂, hξ₂, rfl⟩ | ⟨hno2, hns2, rfl⟩
    · rfl
    · exact (hno2 ho1).elim
    · exact (hno2 ho1).elim
    · exact (hno1 ho2).elim
    · have hηeq := (P_tag.sliceTag_inj hη₁ hη₂ (hξ₁.symm.trans hξ₂)).2
      rw [hηeq]
    · exact (hns2 ⟨η₁, hη₁, hξ₁⟩).elim
    · exact (hno1 ho2).elim
    · exact (hns1 ⟨η₂, hη₂, hξ₂⟩).elim
    · rfl
  have hT_old : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, useOld ξ →
      apply T (ZFSet.pair r ξ) = oldMap (ZFSet.pair r ξ) := fun r hr ξ hξ ho ↦ by
    have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hTf)
      (Filling.pair_mem_pairSep.mpr ⟨he, hOld_mem _ he, r, hr, ξ, hξ, rfl, .inl ⟨ho, rfl⟩⟩)
  have hT_sl : ∀ r ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      apply T (ZFSet.pair r (P_tag.sliceTag m η)) = apply T_base (ZFSet.pair r η) :=
    fun r hr η hη ↦ by
      have he := (mem_entries (wide := true)).mpr ⟨hr, P_tag.sliceTag_mem m hη⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hTf)
        (Filling.pair_mem_pairSep.mpr ⟨he,
          hTb.in_checks ((mem_entries (wide := true)).mpr ⟨hr, hη⟩),
          r, hr, _, P_tag.sliceTag_mem m hη, rfl, .inr (.inl ⟨hdisj η hη, η, hη, rfl, rfl⟩)⟩)
  have hT_top : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      ¬ useOld ξ → (¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag m η) →
      apply T (ZFSet.pair r ξ) = b₀ := fun r hr ξ hξ hno hns ↦ by
    have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hTf)
      (Filling.pair_mem_pairSep.mpr ⟨he, hb₀, r, hr, ξ, hξ, rfl, .inr (.inr ⟨hno, hns, rfl⟩)⟩)
  have hT_in_g : ∀ G, ∀ _hg : IsGeneric P G, ∀ r ∈ aleph1In M.carrier,
      ∀ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair r ξ)) ∈ val G (apply g r) := by
    intro G hg r hr ξ hξ
    by_cases h1 : useOld ξ
    · rw [hT_old r hr ξ hξ h1]; exact hOld_in_g G hg r hr ξ hξ h1
    · by_cases h2 : ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag m η
      · obtain ⟨η, hη, rfl⟩ := h2
        rw [hT_sl r hr η hη]
        exact (hTb_guide G hg r hr _).mp ⟨η, hη, rfl⟩
      · rw [hT_top r hr ξ hξ h1 h2, hb₀_val G hg]
        exact (hgFil G hg r hr).top_mem
  have hT_in_checks : ∀ ⦃e⦄, e ∈ entries M.carrier true → apply T e ∈ checkPool M P D :=
    fun _ he ↦ apply_mem_codomain hTf he
  have hT_name : ∀ ⦃e⦄, e ∈ entries M.carrier true → Name P (apply T e) :=
    fun _ he ↦ isName_of_mem_checkPool cone.top hD (hT_in_checks he)
  have hT_cond : ∀ G, ∀ hg : IsGeneric P G, ∀ ⦃e⦄, e ∈ entries M.carrier true →
      val G (apply T e) ∈ (cone.poset hg).P := fun G hg e he ↦ by
    obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    exact mem_restrictBelow.mpr ((hgFil G hg r hr).sub _ (hT_in_g G hg r hr ξ hξ))
  have hT_entry : ∀ G, ∀ hg : IsGeneric P G, ∀ A ∈ (cone.poset hg).P,
      ∃ e ∈ entries M.carrier true, val G (apply T e) = A := fun G hg A hA ↦ by
    obtain ⟨e, he, hval⟩ := hTb.entry G hg A hA
    obtain ⟨r, hr, η, hη, rfl⟩ := ZFSet.mem_prod.mp he
    refine ⟨ZFSet.pair r (P_tag.sliceTag m η),
      (mem_entries (wide := true)).mpr ⟨hr, P_tag.sliceTag_mem m hη⟩, ?_⟩
    rw [hT_sl r hr η hη, hval]
  have hT_meet : ∀ ⦃r ξ η⦄, r ∈ letters M.carrier true →
      ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      ∃ ζ ∈ aleph1In M.carrier, ∀ G, IsGeneric P G →
        val G (apply T (ZFSet.pair r ζ)) =
          val G (apply T (ZFSet.pair r ξ)) ∩ val G (apply T (ZFSet.pair r η)) := by
    intro r ξ η hr hξ hη
    have hre : r ∈ aleph1In M.carrier := hr
    have h1N := hT_name ((mem_entries (wide := true)).mpr ⟨hre, hξ⟩)
    have h2N := hT_name ((mem_entries (wide := true)).mpr ⟨hre, hη⟩)
    have hBsub : ∀ G, IsGeneric P G → val G (apply T (ZFSet.pair r ξ)) ⊆ D := fun G hg ↦ by
      have hsub := subset_genericExtension P hg.one_mem
      have hsubB : val G B ⊆ D := by
        change val G B ⊆ tuples M.carrier X l
        rw [← tuples_eq_ground cone.hx cone.hl hg]
        exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1
      exact (mem_restrictBelow.mp
        (hT_cond G hg ((mem_entries (wide := true)).mpr ⟨hre, hξ⟩))).2.trans hsubB
    obtain ⟨c, hcCP, hc_val⟩ := inter_checkPool_name cone.top hD h1N h2N hBsub
    have hcN := isName_of_mem_checkPool cone.top hD hcCP
    have hcg : ∀ G, ∀ hg : IsGeneric P G, val G c ∈ val G (apply g r) := fun G hg ↦ by
      rw [hc_val G hg]
      exact (hgFil G hg r hre).inter_mem _ (hT_in_g G hg r hre ξ hξ) _ (hT_in_g G hg r hre η hη)
    obtain ⟨ζ₀, hζ₀, hζ₀_eq⟩ := table_code_tag cone hl0 hreals hgFil hTb_code hre hcN hcg
    refine ⟨P_tag.sliceTag m ζ₀, P_tag.sliceTag_mem m hζ₀, fun G hg ↦ ?_⟩
    rw [hT_sl r hre ζ₀ hζ₀, hζ₀_eq G hg, hc_val G hg]
  exact ⟨T, ⟨cone, hTm, isFunction_of_isFunc hTf, hT_in_checks, hT_name,
    hT_cond, hT_entry, hT_meet⟩, hTf, hT_old, hT_sl, hT_top⟩

end TopologyByExample.Forcing.CaptureWideModels
