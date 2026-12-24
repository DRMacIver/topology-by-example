/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.PrincipalTable

/-!
# Antichain mixing for principal `BorelTable`s

We prove `exists_borel_table_principal_with_mix`: every `BorelConeName P X l B`
(with `∅ ∈ l`, `X ⊆ ω^ω`, `CHIn`, `|P| ≤ ℵ₁`) admits a complete
`BorelTable P X l B T` that supports simultaneous antichain mixing at every
guide index `n ∈ aleph1In M.carrier`, directly supplying the `hmix` hypothesis
of `PairMixGuide.PairMixes.of_borel_mix`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureIteration CapturePatterns CaptureFormula TreePoset
open RandomGuess (checks checks_mem mem_checks)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X l B : ZFSet.{u}}

private def memTestPM : Requirement.{u} where
  test := fun _ _ x a _ _ ↦ x ∈ a
  uniform := by uform

private def hasEvalPairTest : Requirement.{u} where
  test := fun V _ a b xl _ ↦
    ∃ X ∈ V, ∃ l ∈ V, xl = ZFSet.pair X l ∧ HasEval V X l a b
  uniform := by
    have hev : Uniform.{u} fun V _ ρ ↦ HasEval V (ρ 1) (ρ 0) (ρ 2) (ρ 3) :=
      (uniform_hasEval.reindex
        (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).of_iff fun _ _ _ _ ↦ Iff.rfl
    have hbody := (eq (.var 4) (Term.pair (.var 1) (.var 0))).and hev
    exact (ex (ex hbody)).of_iff fun _ _ _ _ ↦ Iff.rfl

private theorem clip_to_codeBase_pm (ho : P.one = ∅) (hl : l ∈ M.carrier)
    {c₀ : ZFSet.{u}} (hc : Name P c₀) :
    ∃ c₁ ∈ checkPool M P (codeBase l),
      ∀ H, IsGeneric P H → val H c₁ = val H c₀ ∩ codeBase l := by
  have hB := codeBase_mem (V := M.carrier) hl
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have hfdef : Definable2 M.carrier
      (fun p t ↦ memTestPM.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀) :=
    memTestPM.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.const hc.mem) (.const hc.mem) (.const hc.mem)
  let c₁ := ZFSet.sep (fun z ↦ ∃ t ∈ codeBase l, ∃ p ∈ P.P,
    z = ZFSet.pair (check ∅ t) p ∧
      memTestPM.Forced M.carrier P.P P.le p (check ∅ t) c₀ c₀ c₀)
    (ZFSet.prod (checks ∅ (codeBase l)) P.P)
  have hc₁m : c₁ ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hck, hcm, hfdef])
      (prod_mem (checks_mem (empty_mem M.carrier) hB) hPm)
  refine ⟨c₁, (mem_powersetIn (prod_mem (checks_mem (empty_mem M.carrier) hB) hPm)).mpr
    ⟨hc₁m, ZFSet.sep_subset⟩, fun H hH ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ H := ho ▸ hH.one_mem
  ext t
  rw [ZFSet.mem_inter]
  constructor
  · intro ht
    obtain ⟨c, p, hcp, hpH, heq⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, t₀, ht₀, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    have hmem := (memTestPM.forced_iff
      (check_name ho (TransitiveModel.trans hB ht₀)) hc hc hc hp₀).mp hf H hH hpH
    change val H (check ∅ t) ∈ val H c₀ at hmem
    exact ⟨by rwa [val_check h0] at hmem, ht₀⟩
  · rintro ⟨htc, htB⟩
    have hchk := check_name ho (TransitiveModel.trans hB htB)
    have hmem : val H (check ∅ t) ∈ val H c₀ := by rwa [val_check h0]
    obtain ⟨p, hpH, hf⟩ := (memTestPM.truth hchk hc hc hc hH).mp hmem
    exact Forcing.mem_val.mpr ⟨check ∅ t, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checks.mpr ⟨t, htB, rfl⟩, hH.subset hpH⟩,
        t, htB, p, hH.subset hpH, rfl, hf⟩, hpH, val_check h0 t⟩

private theorem def_decPos_pm (cone : BorelConeName P X l B) :
    Definable2 M.carrier (fun c a ↦ c = decPos P X l B a) :=
  def_decPos cone

/-- Helper: `apply T (pair n ξ)` is definable in `(c, ξ)` for fixed `T, n`. -/
private theorem def_apply_pair_pm {T n : ZFSet.{u}} (hT : T ∈ M.carrier) (hn : n ∈ M.carrier) :
    Definable2 M.carrier fun c ξ ↦ c = apply T (ZFSet.pair n ξ) := by
  have _ := hT; have _ := hn
  zfdef [def_app, app_mem]

set_option linter.longDeclaration false in
/-- Helper: every `BorelTable` built by `exists_borel_table_of_guides_code`
supports simultaneous mixing of compatible `A : P.P → entries → Prop`
selections at any fixed guide index `n ∈ aleph1In M.carrier`. -/
private theorem table_mix_at_guide (cone : BorelConeName P X l B)
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    {T g f : ZFSet.{u}} (hT : BorelTable P X l B T)
    (_hgName : ∀ n ∈ aleph1In M.carrier, Name P (apply g n))
    (hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g n)))
    (hT_guide : ∀ G, ∀ _hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier, ∀ A,
      (∃ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair n ξ)) = A) ↔
        A ∈ val G (apply g n))
    (hT_code : ∀ n ∈ aleph1In M.carrier, ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ ξ ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
        ∀ A ∈ val G (apply g n),
          HasEval (M.extend _ hg).carrier X l (val G a) A →
            val G (apply T (ZFSet.pair n ξ)) = A)
    {n : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier)
    (hfn : Name P (apply f n))
    (hf_in : ∀ G, ∀ _hg : IsGeneric P G, val G (apply f n) ∈ val G (apply g n))
    {A : ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable2 M.carrier A)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        A p e → A q e' → e = e') :
    ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
      ∀ G, ∀ _hg : IsGeneric P G, p ∈ G →
        val G (apply T (ZFSet.pair n ξ)) = val G (apply T e) := by
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem
  have hlem := P.le_mem
  have ho : P.one = ∅ := cone.top
  have hoP : P.one ∈ P.P := P.one_mem_P
  have hnm : n ∈ M.carrier := TransitiveModel.trans hκ hn
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxl : Name P xl := ⟨opairName_mem P.one_mem (check_mem h0m cone.hx) (check_mem h0m hlv),
    opairName_isName hoP (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have h0N : Name P ∅ := ⟨h0m, by
    rw [isName_iff]; intro z hz; exact (ZFSet.notMem_empty z hz).elim⟩
  have hT_app_m : ∀ ξ ∈ M.carrier, apply T (ZFSet.pair n ξ) ∈ M.carrier :=
    fun ξ hξ ↦ app_mem _ hT.mem _ (pair_mem hnm hξ)
  have hT_app_name : ∀ ξ ∈ aleph1In M.carrier, Name P (apply T (ZFSet.pair n ξ)) :=
    fun ξ hξ ↦ hT.name ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩)
  let IsTarget (q ξ : ZFSet.{u}) : Prop :=
    ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ P.P, P.Le q p ∧ A p (ZFSet.pair n ξ)
  have hIsTarget_def : Definable2 M.carrier IsTarget := by
    unfold IsTarget; zfdef [hA, le_def P]
  have hTgt_uniq {q ξ₁ ξ₂ : ZFSet.{u}} (hq : q ∈ P.P)
      (h1 : IsTarget q ξ₁) (h2 : IsTarget q ξ₂) : ξ₁ = ξ₂ := by
    obtain ⟨hξ₁, p₁, hp₁, hle₁, hA₁⟩ := h1
    obtain ⟨hξ₂, p₂, hp₂, hle₂, hA₂⟩ := h2
    have hcomp : P.Compat p₁ p₂ := ⟨q, hq, hle₁, hle₂⟩
    exact (ZFSet.pair_inj.mp (huniq p₁ hp₁ p₂ hp₂ hcomp _
      ((mem_entries (wide := true)).mpr ⟨hn, hξ₁⟩) _
      ((mem_entries (wide := true)).mpr ⟨hn, hξ₂⟩) hA₁ hA₂)).2
  have hforc_def : Definable3 M.carrier fun q c b ↦
      hasEvalPairTest.Forced M.carrier P.P P.le q c b xl ∅ :=
    hasEvalPairTest.forced_term (.const hPm) (.const hlem) (.var 0)
      (.var 1) (.var 2) (.const hxl.mem) (.const h0m)
  have hforc_T_def : Definable3 M.carrier fun q c ξ ↦
      hasEvalPairTest.Forced M.carrier P.P P.le q c (apply T (ZFSet.pair n ξ)) xl ∅ := by
    have _ := hT.mem
    have h : Definable3 M.carrier fun q c ξ ↦
        ∃ b ∈ M.carrier, b = apply T (ZFSet.pair n ξ) ∧
          hasEvalPairTest.Forced M.carrier P.P P.le q c b xl ∅ := by
      zfdef [def_apply_pair_pm hT.mem hnm, hT_app_m, hforc_def]
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, hf⟩ ↦ by
          change _ = apply T (ZFSet.pair n (ρ 2)) at he
          rwa [← he],
       fun hf ↦ ⟨_, hT_app_m _ (hρ 2), rfl, hf⟩⟩
  let Good (q c : ZFSet.{u}) : Prop :=
    c ∈ niceCodeNames M.carrier P.P P.le l ∧
    ((∃ ξ ∈ aleph1In M.carrier, IsTarget q ξ ∧
        hasEvalPairTest.Forced M.carrier P.P P.le q c (apply T (ZFSet.pair n ξ)) xl ∅) ∨
     ((∀ q' ∈ P.P, P.Le q' q → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ) ∧
        hasEvalPairTest.Forced M.carrier P.P P.le q c (apply f n) xl ∅))
  have hGood_def : Definable2 M.carrier Good := by
    have _ := hfn.mem
    have hf_f : Definable2 M.carrier fun q c ↦
        hasEvalPairTest.Forced M.carrier P.P P.le q c (apply f n) xl ∅ :=
      hasEvalPairTest.forced_term (.const hPm) (.const hlem) (.var 0)
        (.var 1) (.const hfn.mem) (.const hxl.mem) (.const h0m)
    unfold Good
    zfdef [hIsTarget_def, hforc_T_def, hf_f, le_def P]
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
        exact ⟨q₀, hq₀, P.le_refl q₀ hq₀, .inr fun q' hq' hle ⟨ξ, hξ, htg⟩ ↦ h q' hq' hle ξ hξ htg⟩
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
    have hget_code : ∀ {b : ZFSet.{u}}, Name P b → val G b ∈ val G (apply g n) →
        ∃ q ∈ G, P.Le q q₁ ∧ ∃ c ∈ niceCodeNames M.carrier P.P P.le l,
          hasEvalPairTest.Forced M.carrier P.P P.le q c b xl ∅ := by
      intro b hb hbg
      have hbB := (mem_positives.mp ((hgFil G hG n hn).sub _ hbg).1).1
      obtain ⟨C, hCm, hCE⟩ := exists_code_of_borel (hsub cone.hx) cone.hl hl0 hreal hbB
      obtain ⟨c₀, hc₀m, hc₀n, rfl⟩ := hCm
      obtain ⟨c₁, hc₁P, hc₁_val⟩ := clip_to_codeBase_pm ho hlv ⟨hc₀m, hc₀n⟩
      have hc₁_eq : val G c₁ = val G c₀ := by
        rw [hc₁_val G hG]
        exact ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
          fun h ↦ ZFSet.mem_inter.mpr ⟨h, hCE.1 h⟩⟩
      obtain ⟨c, hc, hval_eq⟩ := niceCodeNames_represents ho hlv
        (isName_of_mem_checkPool ho (codeBase_mem hlv) hc₁P)
        (fun H hH ↦ by rw [hc₁_val H hH]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      have hcN : Name P c := niceCodeName_isName ho hlv hc
      have htest : hasEvalPairTest.test (M.extend P hG).carrier
          (val G c) (val G b) (val G xl) (val G ∅) :=
        ⟨X, hsub cone.hx, l, hsub hlv, hxlV, by rwa [hval_eq G hG, hc₁_eq]⟩
      obtain ⟨q₂, hq₂G, hf₂⟩ := (hasEvalPairTest.truth hcN hb hxl h0N hG).mp htest
      obtain ⟨q, hqG, hqq₁, hqq₂⟩ := hG.directed hq₁G hq₂G
      exact ⟨q, hqG, hqq₁, c, hc,
        (hasEvalPairTest.forced_iff hcN hb hxl h0N (hG.subset hqG)).mpr
          fun H hH hqH ↦ (hasEvalPairTest.forced_iff hcN hb hxl h0N (hG.subset hq₂G)).mp hf₂
            H hH (hH.upward hqH (hG.subset hq₂G) hqq₂)⟩
    rcases hbr with ⟨ξ, hξ, hTgt⟩ | hnone
    · have hbn := hT_app_name ξ hξ
      have hbg : val G (apply T (ZFSet.pair n ξ)) ∈ val G (apply g n) :=
        (hT_guide G hG n hn _).mp ⟨ξ, hξ, rfl⟩
      obtain ⟨q, hqG, hqq₁, c, hc, hf⟩ := hget_code hbn hbg
      have hTgt_q : IsTarget q ξ := by
        obtain ⟨hξ', p, hp, hle, hA'⟩ := hTgt; exact ⟨hξ', p, hp, hqq₁.trans hle, hA'⟩
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hc, .inl ⟨ξ, hξ, hTgt_q, hf⟩⟩,
        hqq₁.trans hq₁0⟩
    · obtain ⟨q, hqG, hqq₁, c, hc, hf⟩ := hget_code hfn (hf_in G hG)
      have hnone_q : ∀ q' ∈ P.P, P.Le q' q → ¬ ∃ ξ ∈ aleph1In M.carrier, IsTarget q' ξ :=
        fun q' hq' hle ↦ hnone q' hq' (hle.trans hqq₁)
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hG.subset hqG, c, hc, hc, .inr ⟨hnone_q, hf⟩⟩,
        hqq₁.trans hq₁0⟩
  obtain ⟨E, hE, hES, hEmax⟩ := exists_max_antichain_in_subset P hSm ZFSet.sep_subset
  have hE_predense : ∀ r ∈ P.P, ∃ q ∈ E, P.Compat r q := fun r hr ↦ by
    obtain ⟨q₀, hq₀S, hq₀r⟩ := hS_dense r hr
    obtain ⟨q, hqE, w, hw, hwk, hwq⟩ := hEmax q₀ hq₀S
    exact ⟨q, hqE, w, hw, hwk.trans hq₀r, hwq⟩
  obtain ⟨hEm, hEanti⟩ := (mem_antichainsIn P).mp hE
  have hEP : E ⊆ P.P := fun _ hq ↦ ZFSet.sep_subset (hES hq)
  obtain ⟨cfn, hcfn_m, hcfn_f, hcfn_spec⟩ :=
    exists_selector_of_definable hEm hNC hGood_def fun q hq ↦ (ZFSet.mem_sep.mp (hES hq)).2
  let c_mix := ZFSet.sep (fun z ↦ ∃ w ∈ codeBaseCk l, ∃ r ∈ P.P,
    z = ZFSet.pair w r ∧ ∃ q ∈ E, P.Le r q ∧ ∃ r' ∈ P.P, P.Le r r' ∧
      ZFSet.pair w r' ∈ apply cfn q)
    (ZFSet.prod (codeBaseCk l) P.P)
  have hc_mix_m : c_mix ∈ M.carrier := by
    have _ := hcfn_m; have _ := hEm
    exact sep_mem_of_definable (by zfdef [def_app, app_mem, le_def P]) (prod_mem hC hPm)
  have hc_mix_name : Name P c_mix := ⟨hc_mix_m, by
    rw [isName_iff]; intro z hz
    obtain ⟨-, w, hw, r, hr, rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨w₀, hw₀, rfl⟩ := mem_checks.mp hw
    exact ⟨check ∅ w₀, r, rfl, hr,
      (check_name ho (TransitiveModel.trans (codeBase_mem hlv) hw₀)).isName⟩⟩
  have hcmix_val : ∀ G, ∀ _hg : IsGeneric P G,
      ∀ q ∈ E, q ∈ G → val G c_mix = val G (apply cfn q) := by
    intro G hg q hqE hqG
    have hcq : apply cfn q ∈ niceCodeNames M.carrier P.P P.le l :=
      apply_mem_codomain hcfn_f hqE
    obtain ⟨_, hcq_sub, _⟩ := (mem_niceCodeNames hPm hlv).mp hcq
    ext x
    constructor
    · intro hx
      obtain ⟨w, r, hwr, hrG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨-, w₀, -, r₀, -, hpair, q', hq'E, hreq, r', hr'P, hrr', hmem'⟩ := ZFSet.mem_sep.mp hwr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hq'G : q' ∈ G := hg.upward hrG (hEP hq'E) hreq
      have hqq' : q' = q := by
        by_contra hne
        exact hEanti.2 q' hq'E q hqE hne
          (let ⟨z, hzG, hz1, hz2⟩ := hg.directed hq'G hqG; ⟨z, hg.subset hzG, hz1, hz2⟩)
      subst hqq'
      exact Forcing.mem_val.mpr ⟨w, r', hmem', hg.upward hrG hr'P hrr', rfl⟩
    · intro hx
      obtain ⟨w, r, hwr, hrG, rfl⟩ := Forcing.mem_val.mp hx
      obtain ⟨hwC, hrP⟩ := (ZFSet.pair_mem_prod.mp (hcq_sub hwr))
      obtain ⟨z, hzG, hzr, hzq⟩ := hg.directed hrG hqG
      have hzP := hg.subset hzG
      exact Forcing.mem_val.mpr ⟨w, z, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hwC, hzP⟩, w, hwC, z, hzP, rfl, q, hqE, hzq, r, hrP, hzr, hwr⟩,
        hzG, rfl⟩
  have hcmix_sub : ∀ G, ∀ hg : IsGeneric P G, val G c_mix ⊆ codeBase l := by
    intro G hg
    have hD_Em : ZFSet.sep (fun r ↦ ∃ q ∈ E, P.Le r q) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [le_def P]) hPm
    obtain ⟨r, hrG, hrD⟩ := hg.meets_dense _ hD_Em fun r₀ hr₀ ↦ by
      obtain ⟨q, hqE, w, hw, hwr, hwq⟩ := hE_predense r₀ hr₀
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hwr⟩
    obtain ⟨q, hqE, hrq⟩ := (ZFSet.mem_sep.mp hrD).2
    have hqG : q ∈ G := hg.upward hrG (hEP hqE) hrq
    rw [hcmix_val G hg q hqE hqG]
    have hcq := apply_mem_codomain hcfn_f hqE
    intro x hx
    obtain ⟨w, s, hws, hsG, rfl⟩ := Forcing.mem_val.mp hx
    have hwC : w ∈ codeBaseCk l :=
      (ZFSet.pair_mem_prod.mp (((mem_niceCodeNames hPm hlv).mp hcq).2.1 hws)).1
    obtain ⟨w₀, hw₀, rfl⟩ := mem_checks.mp hwC
    rwa [val_check (ho ▸ hg.one_mem)]
  obtain ⟨a_mix, ha_mix, hval_amix⟩ := niceCodeNames_represents ho hlv hc_mix_name hcmix_sub
  obtain ⟨ξ_mix, hξ_mix, hmix_eq⟩ := hT_code n hn a_mix ha_mix
  refine ⟨ξ_mix, hξ_mix, fun p hp e he hAe G hg hpG ↦ ?_⟩
  obtain ⟨ξ, hξ, rfl⟩ := hnum p hp e he hAe
  have hD_Em : ZFSet.sep (fun r ↦ ∃ q ∈ E, P.Le r q) P.P ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [le_def P]) hPm
  obtain ⟨r, hrG, hrD⟩ := hg.meets_dense _ hD_Em fun r₀ hr₀ ↦ by
    obtain ⟨q, hqE, w, hw, hwr, hwq⟩ := hE_predense r₀ hr₀
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqE, hwq⟩, hwr⟩
  obtain ⟨q, hqE, hrq⟩ := (ZFSet.mem_sep.mp hrD).2
  have hqG : q ∈ G := hg.upward hrG (hEP hqE) hrq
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
    have htest := (hasEvalPairTest.forced_iff hcN (hT_app_name ξ' hξ') hxl h0N (hEP hqE)).mp
      hforc G hg hqG
    obtain ⟨X', -, l', -, hxl', hEv⟩ := htest
    rw [hxlV] at hxl'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxl'
    have hEv' : HasEval (M.extend P hg).carrier X l (val G a_mix)
        (val G (apply T (ZFSet.pair n ξ'))) := by
      rwa [hval_amix G hg, hcmix_val G hg q hqE hqG]
    exact hmix_eq G hg _ ((hT_guide G hg n hn _).mp ⟨ξ', hξ', rfl⟩) hEv'
  · exact (hnone w (hg.subset hwG) hwq ⟨ξ, hξ, hTgt_w⟩).elim

/-- Every `BorelConeName P X l B` (with `∅ ∈ l`, `X ⊆ ω^ω`, `CHIn`, `|P| ≤ ℵ₁`)
admits a complete `BorelTable P X l B T` supporting simultaneous antichain
mixing at every guide index `n ∈ aleph1In M.carrier`. -/
theorem exists_borel_table_principal_with_mix (cone : BorelConeName P X l B)
    (hCH : CHIn M.carrier) (hsize : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u}) :
    ∃ T, BorelTable P X l B T ∧
      ∀ n ∈ aleph1In M.carrier, ∀ A : ZFSet.{u} → ZFSet.{u} → Prop,
        Definable2 M.carrier A →
        (∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
          ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ) →
        (∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q →
          ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
            A p e → A q e' → e = e') →
        ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier true, A p e →
          ∀ G, ∀ _hg : IsGeneric P G, p ∈ G →
            val G (apply T (ZFSet.pair n ξ)) = val G (apply T e) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hNC := niceCodeNames_mem hPm hlem hlv
  have hNC_size := niceCodeNames_size hCH cone.ccc hsize cone.hl
  have hBsub : ∀ G, IsGeneric P G → val G B ⊆ D := fun G hg ↦ by
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    change val G B ⊆ tuples M.carrier X l
    rw [← tuples_eq_ground cone.hx cone.hl hg]
    exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1
  obtain ⟨b₀, hb₀, hb₀_val⟩ := normalize_to_checkPool cone.top hD cone.bName hBsub
  let basePool := insert b₀
    (ZFSet.sep (fun c ↦ ∃ a ∈ niceCodeNames M.carrier P.P P.le l, c = decPos P X l B a)
      (checkPool M P D))
  have hd_dec := def_decPos_pm cone
  have hbm : b₀ ∈ M.carrier := TransitiveModel.trans hCP hb₀
  have hbp_mem : basePool ∈ M.carrier :=
    insert_mem hbm (sep_mem_of_definable (by zfdef [hd_dec]) hCP)
  have hbp_sub : basePool ⊆ checkPool M P D :=
    fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hb₀) (ZFSet.sep_subset ·)
  obtain ⟨ncInj, _, hncF, hncI⟩ := hNC_size
  let R (n c : ZFSet.{u}) : Prop :=
    (∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∈ ncInj ∧ c = decPos P X l B a) ∨
    ((∀ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∉ ncInj) ∧ c = b₀)
  have hR : Definable2 M.carrier R := by unfold R; zfdef [hd_dec]
  obtain ⟨f, _, hff, hfr⟩ := exists_selector_of_definable hκ hbp_mem hR fun n _ ↦ by
    by_cases h : ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ZFSet.pair a n ∈ ncInj
    · obtain ⟨a, ha, hap⟩ := h
      exact ⟨decPos P X l B a, ZFSet.mem_insert_of_mem b₀
        (ZFSet.mem_sep.mpr ⟨decPos_mem_checkPool cone (TransitiveModel.trans hNC ha), a, ha, rfl⟩),
        .inl ⟨a, ha, hap, rfl⟩⟩
    · push Not at h
      exact ⟨b₀, ZFSet.mem_insert b₀ _, .inr ⟨h, rfl⟩⟩
  have hf_onto : ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
      ∃ n ∈ aleph1In M.carrier, apply f n = decPos P X l B a := by
    intro a ha
    let n := apply ncInj a
    have hn : n ∈ aleph1In M.carrier := apply_mem_codomain hncF ha
    have h2 : ZFSet.pair a n ∈ ncInj := graph hncF ha
    refine ⟨n, hn, ?_⟩
    rcases hfr n hn with ⟨a', ha', hap', heq⟩ | ⟨hno, -⟩
    · rw [heq, hncI a' ha' a ha n hn hap' h2]
    · exact (hno a ha h2).elim
  have hf_pos : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      val G (apply f n) ∈ (cone.poset hg).P := by
    intro G hg n hn
    rcases hfr n hn with ⟨a, ha, -, heq⟩ | ⟨-, heq⟩
    · rw [heq]; exact val_decPos_mem cone ha hg
    · rw [heq, hb₀_val G hg]; exact mem_restrictBelow.mpr ⟨cone.pos G hg, fun _ h ↦ h⟩
  have hf_def : Definable2 M.carrier fun y b ↦ y = princFilterName P X l B b := by
    have hdec_m : ∀ x ∈ M.carrier, decPos P X l B x ∈ M.carrier :=
      fun x hx ↦ TransitiveModel.trans hCP (decPos_mem_checkPool cone hx)
    refine CaptureTraces.definable_op₁ (princFilterName P X l B)
      (fun b hb ↦ by
        have hf2 : Definable2 M.carrier fun p c ↦
            princMemTest.Forced M.carrier P.P P.le p c b b b :=
          princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
            (.const hb) (.const hb) (.const hb)
        dsimp only [princFilterName]
        exact sep_mem_of_definable (by zfdef [hd_dec, hdec_m, hf2]) (prod_mem hCP hPm)) ?_
    have hf3 : Definable3 M.carrier fun p c b ↦
        princMemTest.Forced M.carrier P.P P.le p c b b b :=
      princMemTest.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1)
        (.var 2) (.var 2) (.var 2)
    have hpr := prod_mem hCP hPm
    have h : Definable2 M.carrier fun z b ↦
        z ∈ ZFSet.prod (checkPool M P D) P.P ∧
        ∃ a ∈ niceCodeNames M.carrier P.P P.le l, ∃ p ∈ P.P,
          z = ZFSet.pair (decPos P X l B a) p ∧
            princMemTest.Forced M.carrier P.P P.le p (decPos P X l B a) b b b := by
      zfdef [hd_dec, hdec_m, hf3]
    exact h.of_iff fun _ _ ↦ by
      change (_ ∈ _ ∧ _) ↔ _ ∈ princFilterName P X l B _
      dsimp only [princFilterName]
      rw [ZFSet.mem_sep]
  let g := ZFSet.pairSep (fun n F ↦ F = princFilterName P X l B (apply f n))
    (aleph1In M.carrier) (powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P))
  have hgm : g ∈ M.carrier :=
    pairSep_mem (by zfdef [hf_def, def_app, app_mem]) hκ (powersetIn_mem (prod_mem hCP hPm))
  have hgf : ZFSet.IsFunc (aleph1In M.carrier)
      (powersetIn M.carrier (ZFSet.prod (checkPool M P D) P.P)) g := by
    refine ⟨Filling.pairSep_subset, fun n hn ↦ ?_⟩
    have hbn := hbp_sub (apply_mem_codomain hff hn)
    have hFm := (princFilterName_spec cone hl0 hreals hbn).1.mem
    exact ⟨princFilterName P X l B (apply f n),
      Filling.pair_mem_pairSep.mpr ⟨hn, (mem_powersetIn (prod_mem hCP hPm)).mpr
        ⟨hFm, by dsimp only [princFilterName]; exact ZFSet.sep_subset⟩, rfl⟩,
      fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩
  have hgapp {n : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier) :
      apply g n = princFilterName P X l B (apply f n) := by
    have hbn := hbp_sub (apply_mem_codomain hff hn)
    have hFm := (princFilterName_spec cone hl0 hreals hbn).1.mem
    exact apply_eq_of_mem (isFunction_of_isFunc hgf)
      (Filling.pair_mem_pairSep.mpr ⟨hn, (mem_powersetIn (prod_mem hCP hPm)).mpr
        ⟨hFm, by dsimp only [princFilterName]; exact ZFSet.sep_subset⟩, rfl⟩)
  have hgName : ∀ n ∈ aleph1In M.carrier, Name P (apply g n) := fun n hn ↦ by
    rw [hgapp hn]
    exact (princFilterName_spec cone hl0 hreals (hbp_sub (apply_mem_codomain hff hn))).1
  have hgFil : ∀ G, ∀ hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ hg).carrier X l (val G B) (val G (apply g n)) := fun G hg n hn ↦ by
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    rw [hgapp hn, (princFilterName_spec cone hl0 hreals
      (hbp_sub (apply_mem_codomain hff hn))).2 G hg]
    obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp (hf_pos G hg n hn)
    exact principalFilter_isBorelFilter (hsub cone.hx) (hsub hlv) (cone.pos G hg) hp hAB
  obtain ⟨T, hT, hT_guide, hT_code⟩ := exists_borel_table_of_guides_code cone hCH hsize hl0 hreals
    hgm (isFunction_of_isFunc hgf) (fun n hn ↦ (dom_eq_of_isFunc hgf).symm ▸ hn)
    hgName hgFil
    (fun G hg A hA ↦ by
      obtain ⟨a, ha, hval⟩ := exists_decPos_eq cone hl0 hreals hg hA
      obtain ⟨n, hn, hfn⟩ := hf_onto a ha
      refine ⟨n, hn, ?_⟩
      rw [hgapp hn, (princFilterName_spec cone hl0 hreals
        (hbp_sub (apply_mem_codomain hff hn))).2 G hg, hfn, hval]
      obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp hA
      exact mem_self_principalFilter hp hAB)
  refine ⟨T, hT, fun n hn A hA hnum huniq ↦ ?_⟩
  have hbn := hbp_sub (apply_mem_codomain hff hn)
  refine table_mix_at_guide cone hl0 hreals hT hgName hgFil hT_guide hT_code hn
    (isName_of_mem_checkPool cone.top hD hbn) ?_ hA hnum huniq
  intro G hg
  rw [hgapp hn, (princFilterName_spec cone hl0 hreals hbn).2 G hg]
  obtain ⟨hp, hAB⟩ := mem_restrictBelow.mp (hf_pos G hg n hn)
  exact mem_self_principalFilter hp hAB

end TopologyByExample.Forcing.CaptureBorelStep
