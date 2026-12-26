/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.ProductChain
public import TopologyByExample.Forcing.Examples.PFAModelOCA
import all TopologyByExample.Forcing.Examples.PFAModelOCA

/-!
# The chain condition of the poset for an open colouring in larger models

Under the continuum hypothesis Todorčević's poset of finite homogeneous sets for an open colouring
satisfies the countable chain condition. The argument uses only countable sets of finite sequences
of points. Hence the poset has no uncountable antichain in any larger model with the same `ω₁` and
the same countable sets of finite sequences of points, for example in an extension by a Souslin
tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The poset `Q` of the model `M` has no uncountable antichain in any larger model with the same
`ω₁` and the same countable sets of finite sequences of elements of `X`. -/
@[expose] def ThinOver {M : Set ZFSet.{u}} [TransitiveModel M] (X : ZFSet.{u})
    (Q : ForcingPoset M) : Prop :=
  ∀ K : Set ZFSet.{u}, ∀ _ : TransitiveModel K, M ⊆ K → aleph1In K = aleph1In M →
    (∀ Z ∈ cntSubsetsIn K (finSeqs X), Z ∈ cntSubsetsIn M (finSeqs X)) → ThinIn K Q

theorem ThinOver.hasCCC {M : Set ZFSet.{u}} [TransitiveModel M] {X : ZFSet.{u}}
    {Q : ForcingPoset M} (h : ThinOver X Q) : HasCCC M Q := fun A hA hanti ↦
  h M inferInstance subset_rfl rfl (fun _ hZ ↦ hZ) A hA hanti.1 hanti.2

/-- Todorčević's poset of finite homogeneous subsets of an avoiding sequence is thin in larger
models. -/
theorem exists_homogeneousPoset_thinOver {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ R X B enum seq eX : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (h1θ : aleph1In M ∈ θ)
    (hXM : X ∈ M) (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M) (hBSymm : OCABasisSymm B)
    (henumSurj : ∀ W₀ ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, ZFSet.pair δ W₀ ∈ enum)
    (hseqM : seq ∈ M) (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    (hseqInj : ∀ α ∈ aleph1In M, ∀ β ∈ α, apply seq α ≠ apply seq β)
    (hNProps : ∀ α ∈ aleph1In M,
      let seed := ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum α) ∪ ran (restrict seq α))
      let Nα := skolemHull (heredCardLtIn M θ) R seed
      IsCountableElemSubmodel M Nα (heredCardLtIn M θ) ∧
      seed ⊆ Nα ∧
      ∀ A ∈ Nα, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → apply seq α ∉ A) :
    ∃ Q₀ : ForcingPoset M,
      Q₀.P = ZFSet.sep (fun F => ∀ x ∈ F, ∀ y ∈ F, x ≠ y → OCAOpenPair B x y)
        (ocaFinSubsetsIn M (ran seq)) ∧
      Q₀.le = ZFSet.sep (fun pr => ∃ q₁ ∈ Q₀.P, ∃ q₂ ∈ Q₀.P, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
        (ZFSet.prod Q₀.P Q₀.P) ∧
      Q₀.one = ∅ ∧ ThinOver X Q₀ := by
  have hTrans := TransitiveModel.trans (M := M)
  let Y := ran seq
  have hYM : Y ∈ M := ran_mem hseqM
  let Q₀P := ZFSet.sep (fun F => ∀ x ∈ F, ∀ y ∈ F, x ≠ y → OCAOpenPair B x y) (ocaFinSubsetsIn M Y)
  have hQ₀PM : Q₀P ∈ M := by
    have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
    have hRawK0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
          ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ZFSet.pair s t ∈ ρ 2 ∧ s ⊆ x ∧ t ⊆ y) :=
      PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and
          ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2)))))))
    have hD := hRawK0.toDefinable1 (M := M) [finSeqs ZFSet.omega.{u}, B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]) (ocaFinSubsetsIn_mem hYM)
  let Q₀le := ZFSet.sep (fun pr => ∃ q₁ ∈ Q₀P, ∃ q₂ ∈ Q₀P, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
    (ZFSet.prod Q₀P Q₀P)
  have hQ₀leM : Q₀le ∈ M := by
    have hRawLe : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q₁ ∈ ρ 1, ∃ q₂ ∈ ρ 1, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hDL := hRawLe.toDefinable1 (M := M) [Q₀P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hQ₀PM)
    exact TransitiveModel.sep_mem_of_definable (hDL.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQ₀PM hQ₀PM)
  have h0P : (∅ : ZFSet.{u}) ∈ Q₀P := ZFSet.mem_sep.mpr
    ⟨(mem_ocaFinSubsetsIn hYM).mpr ⟨TransitiveModel.empty_mem M,
       fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩,
     fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hRaw : IsRawForcingPoset Q₀P Q₀le ∅ :=
    ⟨h0P, ZFSet.sep_subset,
     fun p hp => ZFSet.mem_sep.mpr
       ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩,
     fun p hp q _ r hr h1 h2 => by
       obtain ⟨_, _, _, _, _, hp1, hqp⟩ := ZFSet.mem_sep.mp h1
       obtain ⟨_, _, _, _, _, hp2, hrq⟩ := ZFSet.mem_sep.mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
       exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, p, hp, r, hr, rfl,
         fun _ hz => hqp (hrq hz)⟩,
     fun p hp => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0P⟩, p, hp, ∅, h0P, rfl,
       fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
  let Q₀ := mkForcingPosetOfRaw hQ₀PM hQ₀leM (TransitiveModel.empty_mem M) hRaw
  refine ⟨Q₀, rfl, rfl, rfl, fun K _ hMK h1K hcnt A hAM hASub hAAnti => ?_⟩
  have h1 : ∀ {α}, α ∈ aleph1In K → α ∈ aleph1In M := fun h ↦ h1K ▸ h
  have hseqFuncK : ZFSet.IsFunc (aleph1In K) X seq := h1K.symm ▸ hseqFunc
  have hseqInjK : ∀ α ∈ aleph1In K, ∀ β ∈ α, apply seq α ≠ apply seq β :=
    fun α hα ↦ hseqInj α (h1 hα)
  have hTransK := TransitiveModel.trans (M := K)
  have hXK := hMK hXM
  have hseqK := hMK hseqM
  by_contra hAUnc
  have hASub' : A ⊆ Q₀P := hASub
  have hAFin : ∀ p ∈ A, IsFiniteIn K p := fun p hp =>
    let ⟨n, f, hf, hb⟩ := ((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp (hASub' hp)).1).2.2
    ⟨n, f, hMK hf, hb⟩
  obtain ⟨A₁, hA₁M, hA₁SubA, hA₁Unc, r, hrM, hDelta⟩ := delta_system_lemma hAM hAUnc hAFin
  have hA₁Props : ∀ p ∈ A₁, p ⊆ Y ∧ IsFiniteIn K p := fun p hp =>
    ⟨((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp (hASub' (hA₁SubA hp))).1).2.1,
      hAFin p (hA₁SubA hp)⟩
  obtain ⟨m, hmPos, A₂, hA₂M, hA₂SubA₁, hA₂Unc, W, hWM, hWSub, hWFunc, hA₂ToW, hWToA₂⟩ :=
    oca_delta_to_sorted_tuples hXK hseqK hseqFuncK hseqInjK hA₁M hA₁Unc hrM hA₁Props hDelta
  obtain ⟨W₀, hW₀CntK, hW₀SubW, hW₀Dense⟩ := oca_exists_dense_cnt_subset hXK hWM hWSub hWFunc
  have hW₀Cnt := hcnt W₀ hW₀CntK
  obtain ⟨δ, hδ1, hδW₀⟩ := henumSurj W₀ hW₀Cnt
  have hW₀K : W₀ ∈ K := ((mem_cntSubsetsIn (finSeqs_mem_of_mem hXK)).mp hW₀CntK).1
  have hW₀IsCnt : IsCountableIn K W₀ :=
    ((mem_cntSubsetsIn (finSeqs_mem_of_mem hXK)).mp hW₀CntK).2.2
  obtain ⟨δ', hδ'1, hδLt, hδ'Bound, p, hpA₂, hpNotHit⟩ := oca_bound_W0_and_pick_p hXK hseqK
    hseqFuncK hseqInjK hA₂M hA₂Unc hrM (fun p₁ h1 p₂ h2 => hDelta p₁ (hA₂SubA₁ h1) p₂ (hA₂SubA₁ h2))
    hW₀K hW₀IsCnt (fun t ht => hWFunc t (hW₀SubW ht)) (h1K.symm ▸ hδ1)
  replace hδ'1 := h1 hδ'1
  obtain ⟨e, he1K, heInc, s, hsW, hsEq, hsRan⟩ := hA₂ToW p hpA₂
  have he1 := fun i hi ↦ h1 (he1K i hi)
  have he0Gt : δ' ⊆ e 0 := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hδ'1)
        (isOrdinal_aleph1In.mem (he1 0 hmPos)) with hlt | rfl | hgt
    · exact fun z hz => (isOrdinal_aleph1In.mem (he1 0 hmPos)).isTransitive.mem_trans hz hlt
    · exact fun _ h => h
    · exfalso
      have hyIn : apply seq (e 0) ∈ p \ r := by
        rw [← hsRan, ← hsEq 0 hmPos]
        exact mem_ran.mpr ⟨zfNat 0, pair_apply_mem (isFunction_of_isFunc (hWFunc s hsW))
          ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hmPos)⟩
      exact hpNotHit (e 0) hgt (apply seq (e 0)) (ZFSet.mem_sdiff.mp hyIn).1
        (ZFSet.mem_sdiff.mp hyIn).2 (pair_apply_mem (isFunction_of_isFunc hseqFunc)
          ((dom_eq_of_isFunc hseqFunc).symm ▸ he1 0 hmPos))
  have hW₀InN : W₀ ∈ skolemHull (heredCardLtIn M θ) R
      (({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum (e 0)) ∪ ran (restrict seq (e 0)))) :=
    (hNProps (e 0) (he1 0 hmPos)).2.1 (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
      (Or.inl (mem_ran.mpr ⟨δ, pair_mem_restrict.mpr ⟨hδW₀, he0Gt hδLt⟩⟩)))))
  have hsClique : ∀ i < m, ∀ j < m, i ≠ j →
      OCAOpenPair B (apply s (zfNat.{u} i)) (apply s (zfNat.{u} j)) := by
    intro i hi j hj hij
    have hpQ := hASub' (hA₁SubA (hA₂SubA₁ hpA₂))
    have hsiP : apply s (zfNat.{u} i) ∈ p :=
      (ZFSet.mem_sdiff.mp (hsRan ▸ mem_ran.mpr ⟨zfNat i, pair_apply_mem
        (isFunction_of_isFunc (hWFunc s hsW))
        ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hi)⟩)).1
    have hsjP : apply s (zfNat.{u} j) ∈ p :=
      (ZFSet.mem_sdiff.mp (hsRan ▸ mem_ran.mpr ⟨zfNat j, pair_apply_mem
        (isFunction_of_isFunc (hWFunc s hsW))
        ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hj)⟩)).1
    have hNe : apply s (zfNat.{u} i) ≠ apply s (zfNat.{u} j) := by
      rw [hsEq i hi, hsEq j hj]
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact (hseqInj (e j) (he1 j hj) (e i) (heInc i j hlt hj)).symm
      · exact hseqInj (e i) (he1 i hi) (e j) (heInc j i hgt hi)
    exact (ZFSet.mem_sep.mp hpQ).2 _ hsiP _ hsjP hNe
  obtain ⟨t, htW₀, htCompat⟩ := oca_find_compat_in_W0 hθM hθReg h1θ hXSub hNProps hseqFunc hmPos
    he1 heInc (hWFunc s hsW) hsEq hsClique hW₀InN (fun t ht => hWFunc t (hW₀SubW ht))
    (fun u hu => hW₀Dense s hsW u hu)
  obtain ⟨q, hqA₂, htRan⟩ := hWToA₂ t (hW₀SubW htW₀)
  have hqpNe : q ≠ p := by
    intro hEq
    have ht0 : apply t (zfNat.{u} 0) ∈ p \ r := hEq ▸ htRan ▸ mem_ran.mpr ⟨zfNat 0, pair_apply_mem
      (isFunction_of_isFunc (hWFunc t (hW₀SubW htW₀)))
      ((dom_eq_of_isFunc (hWFunc t (hW₀SubW htW₀))).symm ▸ zfNat_mem_iff.mpr hmPos)⟩
    obtain ⟨α, hαt0⟩ := mem_ran.mp ((hA₁Props p (hA₂SubA₁ hpA₂)).1 (ZFSet.mem_sdiff.mp ht0).1)
    have hα1 := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαt0)).1
    exact hpNotHit α (hδ'Bound t htW₀ _ (htRan.symm ▸ hEq.symm ▸ ht0) α (h1K.symm ▸ hα1) hαt0) _
      (ZFSet.mem_sdiff.mp ht0).1 (ZFSet.mem_sdiff.mp ht0).2 hαt0
  have hpQ : p ∈ Q₀P := hASub' (hA₁SubA (hA₂SubA₁ hpA₂))
  have hqQ : q ∈ Q₀P := hASub' (hA₁SubA (hA₂SubA₁ hqA₂))
  have hpqQ : p ∪ q ∈ Q₀P := by
    refine ZFSet.mem_sep.mpr ⟨(mem_ocaFinSubsetsIn hYM).mpr
      ⟨TransitiveModel.union_mem (hTrans hQ₀PM hpQ) (hTrans hQ₀PM hqQ),
       fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => (hA₁Props p (hA₂SubA₁ hpA₂)).1 h)
         (fun h => (hA₁Props q (hA₂SubA₁ hqA₂)).1 h),
       isFiniteIn_union (hTrans hQ₀PM hpQ) (hTrans hQ₀PM hqQ)
         ((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp hpQ).1).2.2
         ((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp hqQ).1).2.2⟩, fun x hx y hy hxy => ?_⟩
    have hCross : ∀ u ∈ q \ r, ∀ v ∈ p \ r, OCAOpenPair B u v := fun u hu v hv => by
      obtain ⟨i, hiu⟩ := mem_ran.mp (htRan.symm ▸ hu)
      obtain ⟨j, hjv⟩ := mem_ran.mp (hsRan.symm ▸ hv)
      have hi := (ZFSet.pair_mem_prod.mp ((hWFunc t (hW₀SubW htW₀)).1 hiu)).1
      have hj := (ZFSet.pair_mem_prod.mp ((hWFunc s hsW).1 hjv)).1
      obtain ⟨in_, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega m))
      obtain ⟨jn, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega m))
      rw [← apply_eq_of_mem (isFunction_of_isFunc (hWFunc t (hW₀SubW htW₀))) hiu,
        ← apply_eq_of_mem (isFunction_of_isFunc (hWFunc s hsW)) hjv]
      exact htCompat in_ (zfNat_mem_iff.mp hi) jn (zfNat_mem_iff.mp hj)
    rcases ZFSet.mem_union.mp hx with hxp | hxq <;> rcases ZFSet.mem_union.mp hy with hyp | hyq
    · exact (ZFSet.mem_sep.mp hpQ).2 x hxp y hyp hxy
    · by_cases hxr : x ∈ r
      · exact (ZFSet.mem_sep.mp hqQ).2 x (ZFSet.mem_inter.mp
          ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hxr)).1 y hyq hxy
      · by_cases hyr : y ∈ r
        · exact (ZFSet.mem_sep.mp hpQ).2 x hxp y (ZFSet.mem_inter.mp
            ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hyr)).2 hxy
        · exact oca_openPair_symm hBSymm
            (hCross y (ZFSet.mem_sdiff.mpr ⟨hyq, hyr⟩) x (ZFSet.mem_sdiff.mpr ⟨hxp, hxr⟩))
    · by_cases hyr : y ∈ r
      · exact (ZFSet.mem_sep.mp hqQ).2 x hxq y (ZFSet.mem_inter.mp
          ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hyr)).1 hxy
      · by_cases hxr : x ∈ r
        · exact (ZFSet.mem_sep.mp hpQ).2 x (ZFSet.mem_inter.mp
            ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hxr)).2 y hyp hxy
        · exact hCross x (ZFSet.mem_sdiff.mpr ⟨hxq, hxr⟩) y (ZFSet.mem_sdiff.mpr ⟨hyp, hyr⟩)
    · exact (ZFSet.mem_sep.mp hqQ).2 x hxq y hyq hxy
  exact hAAnti q (hA₁SubA (hA₂SubA₁ hqA₂)) p (hA₁SubA (hA₂SubA₁ hpA₂)) hqpNe
    ⟨p ∪ q, hpqQ,
     show ZFSet.pair (p ∪ q) q ∈ Q₀le from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpqQ, hqQ⟩,
       p ∪ q, hpqQ, q, hqQ, rfl, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩,
     show ZFSet.pair (p ∪ q) p ∈ Q₀le from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpqQ, hpQ⟩,
       p ∪ q, hpqQ, p, hpQ, rfl, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩⟩

/-- **The poset for an open colouring**: under `CH`, if `X ⊆ ω^ω` has size `≤ ℵ₁` (via
`eX : X ↪ ω₁`) and the symmetric `B` is not `σ`-`K₁`-homogeneous on `X`, then there is a poset
`Q` in `M` which is thin in larger models, whose conditions are finite `K₀`-homogeneous subsets of
`X` ordered by `⊇`, and in which
`{ q ∈ Q.P | ∃ x ∈ q, ∀ β ∈ γ, (x, β) ∉ eX }` is dense for every `γ ∈ ω₁`. -/
theorem exists_thinOver_poset_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {X eX B : ZFSet.{u}} (hXM : X ∈ M)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M) (heXInj : IsInjection X (aleph1In M) eX)
    (hBM : B ∈ M) (hBSymm : OCABasisSymm B) (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ Q : ForcingPoset M, ThinOver X Q ∧
      Q.P ⊆ ocaFinSubsetsIn M X ∧
      (∀ q ∈ Q.P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
      ∀ γ ∈ aleph1In M, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧
        ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨θ, hθM, hθReg, h1θ, R, _, _, enum, _, _, henumSurj, seq, hseqM, hseqFunc,
    hseqProps, hNProps⟩ := oca_ch_exists_avoiding_seq hCH hXM heXM heXInj hBM hNot
  obtain ⟨Q₀, hQ₀P, hQ₀le, _, hQ₀Thin⟩ := exists_homogeneousPoset_thinOver hθM hθReg h1θ hXM
    hXSub hBM hBSymm henumSurj hseqM hseqFunc (fun α hα β hβα => (hseqProps α hα β hβα).1) hNProps
  have hQ₀CCC := hQ₀Thin.hasCCC
  have hYSubX : ran seq ⊆ X := fun y hy => by
    obtain ⟨α, hαy⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).2
  -- Find master condition `p₀ = {apply seq α*} ∈ Q₀.P` avoiding `Bad`!
  let Bad := ZFSet.sep (fun p => ∃ γ ∈ aleph1In M,
      ∀ q ∈ Q₀.P, p ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX) Q₀.P
  have hBadM : Bad ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ q ∈ ρ 2, ρ 0 ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
        (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 7)))))
    have hD := hRaw.toDefinable1 (M := M) [aleph1In M, Q₀.P, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact h1M
      · exact Q₀.P_mem
      · exact heXM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Q₀.P_mem
  obtain ⟨Abad, hAbadIn, hAbadSub, hAbadMax⟩ :=
    exists_max_antichain_in_subset Q₀ hBadM ZFSet.sep_subset
  obtain ⟨hAbadM, hAbadAnti⟩ := (mem_antichainsIn Q₀).mp hAbadIn
  have hAbadCnt : IsCountableIn M Abad := hQ₀CCC Abad hAbadM hAbadAnti
  -- For each `b ∈ Abad`, pick least `γ_b ∈ ω₁` witnessing `b ∈ Bad`; bound all `γ_b` below `α*`.
  let GSet := ZFSet.sep (fun pr => ∃ b ∈ Abad, ∃ γ ∈ aleph1In M, pr = ZFSet.pair b γ ∧
      (∀ q ∈ Q₀.P, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX) ∧
      ∀ γ' ∈ γ, ∃ q ∈ Q₀.P, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ eX)
    (ZFSet.prod Abad (aleph1In M))
  have hGSetM : GSet ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ b ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair b γ ∧
          (∀ q ∈ ρ 3, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ ρ 4) ∧
          ∀ γ' ∈ γ, ∃ q ∈ ρ 3, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 5 ((PureDelta0.subset 2 0).imp
            (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 9))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 6 ((PureDelta0.subset 3 0).and
            (PureDelta0.bex 0 (PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 10).not))))))))
    have hD := hRaw.toDefinable1 (M := M) [Abad, aleph1In M, Q₀.P, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hAbadM
      · exact h1M
      · exact Q₀.P_mem
      · exact heXM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAbadM h1M)
  have hGSetFunc : ZFSet.IsFunc Abad (aleph1In M) GSet := by
    refine ⟨ZFSet.sep_subset, fun b hb => ?_⟩
    obtain ⟨_, γ₁, hγ₁, hWit₁⟩ := ZFSet.mem_sep.mp (hAbadSub hb)
    let S : Set Ordinal.{u} :=
      { rk | ∃ γ ∈ aleph1In M, rk = γ.rank ∧
          ∀ q ∈ Q₀.P, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX }
    obtain ⟨γ₀, hγ₀, hγ₀rk, hWit₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨γ₁.rank, γ₁, hγ₁, rfl, hWit₁⟩
    have hMin₀ : ∀ γ' ∈ γ₀, ∃ q ∈ Q₀.P, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ eX := by
      intro γ' hγ'; by_contra hNo; push Not at hNo
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ', isOrdinal_aleph1In.isTransitive.mem_trans hγ' hγ₀, rfl, hNo⟩
        (hγ₀rk ▸ ZFSet.rank_lt_of_mem hγ')
    refine ⟨γ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hγ₀⟩, b, hb, γ₀, hγ₀, rfl,
      hWit₀, hMin₀⟩, fun γ' hγ' => ?_⟩
    obtain ⟨_, _, _, _, hγ'1, hpq, hWit', hMin'⟩ := ZFSet.mem_sep.mp hγ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ'1)
        (isOrdinal_aleph1In.mem hγ₀) with hlt | hEq | hgt
    · obtain ⟨q, hqP, hbq, x, hxq, hxNo⟩ := hMin₀ γ' hlt
      obtain ⟨β, hβ, hxβ⟩ := hWit' q hqP hbq x hxq; exact (hxNo β hβ hxβ).elim
    · exact hEq
    · obtain ⟨q, hqP, hbq, x, hxq, hxNo⟩ := hMin' γ₀ hgt
      obtain ⟨β, hβ, hxβ⟩ := hWit₀ q hqP hbq x hxq; exact (hxNo β hβ hxβ).elim
  have hRanCnt : IsCountableIn M (ran GSet) := by
    have hGSub : ran GSet ⊆ aleph1In M := fun γ hγ => by
      obtain ⟨b, hbγ⟩ := mem_ran.mp hγ; exact (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).2
    have hSurj : HasSurjectionIn M Abad (ran GSet) :=
      ⟨GSet, hGSetM, ⟨fun z hz => let ⟨b, hb, γ, _, hE⟩ := ZFSet.mem_prod.mp (hGSetFunc.1 hz)
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hb, mem_ran.mpr ⟨b, hE ▸ hz⟩⟩, hGSetFunc.2⟩,
       fun γ hγ => let ⟨b, hbγ⟩ := mem_ran.mp hγ
         ⟨b, (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).1, hbγ⟩⟩
    exact isCountableIn_of_hasInjectionIn (ran_mem hGSetM) hAbadM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hGSetM) hAbadM hSurj) hAbadCnt
  obtain ⟨αStar, hαStar1, hαStarGt⟩ := oca_countable_subset_aleph1_bounded (ran_mem hGSetM)
    (fun γ hγ => let ⟨b, hbγ⟩ := mem_ran.mp hγ
      (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).2) hRanCnt
  let yStar := apply seq αStar
  have hyStarY : yStar ∈ ran seq := mem_ran.mpr ⟨αStar, pair_apply_mem
    (isFunction_of_isFunc hseqFunc) ((dom_eq_of_isFunc hseqFunc).symm ▸ hαStar1)⟩
  let p₀ : ZFSet.{u} := {yStar}
  have hp₀M : p₀ ∈ M := TransitiveModel.singleton_mem (hTrans (ran_mem hseqM) hyStarY)
  have hp₀Q₀ : p₀ ∈ Q₀.P := by
    rw [hQ₀P]; refine ZFSet.mem_sep.mpr ⟨(mem_ocaFinSubsetsIn (ran_mem hseqM)).mpr ⟨hp₀M,
      fun _ hz => (ZFSet.mem_singleton.mp hz) ▸ hyStarY,
      by have : p₀ = insert yStar ∅ := by ext z; simp only [ZFSet.mem_singleton, insert_empty_eq,
          p₀]
         rw [this]; exact isFiniteIn_insert (hTrans (ran_mem hseqM) hyStarY)
           (TransitiveModel.empty_mem M) isFiniteIn_empty⟩,
      fun x hx y hy hxy =>
        (hxy ((ZFSet.mem_singleton.mp hx).trans (ZFSet.mem_singleton.mp hy).symm)).elim⟩
  let QP := ZFSet.sep (fun q => p₀ ⊆ q) Q₀.P
  have hQPM : QP ∈ M := TransitiveModel.sep_mem_of_definable
    (((PureDelta0.subset 1 0).toDefinable1 [p₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hp₀M)).of_iff
      fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) Q₀.P_mem
  let Qle := ZFSet.sep (fun pr => ∃ q₁ ∈ QP, ∃ q₂ ∈ QP, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
    (ZFSet.prod QP QP)
  have hQleM : Qle ∈ M := by
    have hRawLe : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q₁ ∈ ρ 1, ∃ q₂ ∈ ρ 1, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hDL := hRawLe.toDefinable1 (M := M) [QP] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hQPM)
    exact TransitiveModel.sep_mem_of_definable (hDL.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQPM hQPM)
  have hp₀QP : p₀ ∈ QP := ZFSet.mem_sep.mpr ⟨hp₀Q₀, fun _ h => h⟩
  have hRawQ : IsRawForcingPoset QP Qle p₀ :=
    ⟨hp₀QP, ZFSet.sep_subset,
     fun p hp => ZFSet.mem_sep.mpr
       ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩,
     fun p hp q _ r hr h1 h2 => by
       obtain ⟨_, _, _, _, _, hp1, hqp⟩ := ZFSet.mem_sep.mp h1
       obtain ⟨_, _, _, _, _, hp2, hrq⟩ := ZFSet.mem_sep.mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
       exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, p, hp, r, hr, rfl,
         fun _ hz => hqp (hrq hz)⟩,
     fun p hp => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp₀QP⟩, p, hp, p₀, hp₀QP, rfl,
       (ZFSet.mem_sep.mp hp).2⟩⟩
  let Q := mkForcingPosetOfRaw hQPM hQleM hp₀M hRawQ
  have hQLeIff : ∀ q₁ ∈ QP, ∀ q₂ ∈ QP, Q.Le q₁ q₂ ↔ q₂ ⊆ q₁ := fun q₁ h1 q₂ h2 => by
    change ZFSet.pair q₁ q₂ ∈ Qle ↔ q₂ ⊆ q₁; rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, _, _, _, _, hp, hSub⟩ => let ⟨hA, hB⟩ := ZFSet.pair_inj.mp hp; hA ▸ hB ▸ hSub,
      fun hSub => ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, q₁, h1, q₂, h2, rfl, hSub⟩⟩
  have hQ₀LeIff : ∀ q₁ ∈ Q₀.P, ∀ q₂ ∈ Q₀.P, Q₀.Le q₁ q₂ ↔ q₂ ⊆ q₁ := fun q₁ h1 q₂ h2 => by
    change ZFSet.pair q₁ q₂ ∈ Q₀.le ↔ q₂ ⊆ q₁; rw [hQ₀le, ZFSet.mem_sep]
    exact ⟨fun ⟨_, _, _, _, _, hp, hSub⟩ => let ⟨hA, hB⟩ := ZFSet.pair_inj.mp hp; hA ▸ hB ▸ hSub,
      fun hSub => ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, q₁, h1, q₂, h2, rfl, hSub⟩⟩
  refine ⟨Q, fun K hK hMK h1K hcnt A hAM hASub hAAnti => ?_, fun q hq => ?_,
    fun q hq => ?_, hQLeIff, fun γ hγ p hp => ?_⟩
  · refine hQ₀Thin K hK hMK h1K hcnt A hAM (fun q hq => (ZFSet.mem_sep.mp (hASub hq)).1)
      fun q₁ h1 q₂ h2 hne ⟨w, hwQ₀, hw1, hw2⟩ => ?_
    have hq₁QP := hASub h1
    have hq₂QP := hASub h2
    have hwQP : w ∈ QP := ZFSet.mem_sep.mpr ⟨hwQ₀, fun z hz =>
      (hQ₀LeIff w hwQ₀ q₁ (ZFSet.mem_sep.mp hq₁QP).1).mp hw1 ((ZFSet.mem_sep.mp hq₁QP).2 hz)⟩
    exact hAAnti q₁ h1 q₂ h2 hne ⟨w, hwQP,
      (hQLeIff w hwQP q₁ hq₁QP).mpr ((hQ₀LeIff w hwQ₀ q₁ (ZFSet.mem_sep.mp hq₁QP).1).mp hw1),
      (hQLeIff w hwQP q₂ hq₂QP).mpr ((hQ₀LeIff w hwQ₀ q₂ (ZFSet.mem_sep.mp hq₂QP).1).mp hw2)⟩
  · have hqQ₀ : q ∈ Q₀.P := (ZFSet.mem_sep.mp hq).1
    rw [hQ₀P] at hqQ₀
    obtain ⟨hqM, hqSubY, hqFin⟩ :=
      (mem_ocaFinSubsetsIn (ran_mem hseqM)).mp (ZFSet.mem_sep.mp hqQ₀).1
    exact (mem_ocaFinSubsetsIn hXM).mpr ⟨hqM, fun _ hz => hYSubX (hqSubY hz), hqFin⟩
  · have hqQ₀ : q ∈ Q₀.P := (ZFSet.mem_sep.mp hq).1
    rw [hQ₀P] at hqQ₀; exact (ZFSet.mem_sep.mp hqQ₀).2
  · obtain ⟨hpQ₀, hp₀p⟩ := ZFSet.mem_sep.mp hp
    have hpNotBad : p ∉ Bad := by
      intro hpBad
      obtain ⟨b, hbAbad, w, hwQ₀, hwp, hwb⟩ := hAbadMax p hpBad
      obtain ⟨γb, hbγb, _⟩ := hGSetFunc.2 b hbAbad
      have hγbLt : γb ∈ αStar := hαStarGt γb (mem_ran.mpr ⟨b, hbγb⟩)
      obtain ⟨_, _, _, _, _, hpq, hWitb, _⟩ := ZFSet.mem_sep.mp hbγb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hbw : b ⊆ w := (hQ₀LeIff w hwQ₀ b (ZFSet.mem_sep.mp (hAbadSub hbAbad)).1).mp hwb
      have hpw : p ⊆ w := (hQ₀LeIff w hwQ₀ p hpQ₀).mp hwp
      have hyStarW : yStar ∈ w := hpw (hp₀p (ZFSet.mem_singleton.mpr rfl))
      obtain ⟨β, hβγb, hyβ⟩ := hWitb w hwQ₀ hbw yStar hyStarW
      exact (hseqProps αStar hαStar1 β
        ((isOrdinal_aleph1In.mem hαStar1).isTransitive.mem_trans hβγb hγbLt)).2 hyβ
    have hEx : ∃ q ∈ Q₀.P, p ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX := by
      by_contra hNo; push Not at hNo
      exact hpNotBad (ZFSet.mem_sep.mpr ⟨hpQ₀, γ, hγ, hNo⟩)
    obtain ⟨q, hqQ₀, hpq, x, hxq, hxNo⟩ := hEx
    have hqQP : q ∈ QP := ZFSet.mem_sep.mpr ⟨hqQ₀, fun _ hz => hpq (hp₀p hz)⟩
    exact ⟨q, hqQP, (hQLeIff q hqQP p hp).mpr hpq, x, hxq, hxNo⟩


end TopologyByExample.Forcing
