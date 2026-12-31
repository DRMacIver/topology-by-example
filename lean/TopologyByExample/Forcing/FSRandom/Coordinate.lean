/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.BitNames
public import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel

/-!
# The random real at a coordinate

At stage `α` the canonical filter decides every bit in exactly one way. The resulting
real is a branch of every tree in the filter and is already in the extension at
`α + 1`.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the general stage filter lemmas
and common tree measure under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The stage-`α` generic random real read off from `GSet` via the uniform single-bit index table
`bitIdx`. -/
def fsRndReal (bitIdx GSet α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      pr = ZFSet.pair n b ∧
      ∃ p ∈ GSet, ZFSet.pair α (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) ∈ p)
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))

/-- `fsRndReal bitIdx GSet α` belongs to any transitive model containing `bitIdx`, `GSet`, `α`. -/
theorem fsRndReal_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    {bitIdx GSet α : ZFSet.{u}} (hBit : bitIdx ∈ N) (hα : α ∈ N) (hG : GSet ∈ N) :
    fsRndReal bitIdx GSet α ∈ N := by
  have hWN : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hTwoN : zfNat.{u} 2 ∈ N := TransitiveModel.trans hWN (zfNat_mem_omega 2)
  exact TransitiveModel.sep_mem_of_definable (by zfdef) (TransitiveModel.prod_mem hWN hTwoN)

/-- `fsRndReal bitIdx (genericSet P₂ G) α` already belongs to the stage-`(α + 1)` extension
`M[G_{α+1}]` because restricting any `p ∈ G` to `insert α α` preserves `(α, ξ) ∈ p`. -/
theorem fsRndReal_eq_stage_succ (M : CTM.{u}) {book bitIdx α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ (succ_mem_aleph2In hα2)
    let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
    let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
    fsRndReal bitIdx (genericSet P₂ G) α = fsRndReal bitIdx (genericSet Pα1 Gα1) α := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hα12 : insert α α ∈ aleph2In M.carrier := succ_mem_aleph2In hα2
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα12
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
  let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα12
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα12 hγ
  have hGα1 : IsGeneric Pα1 Gα1 := fsIter_generic_restrict hBookM hBookFunc hω2Ins hα1Ins hα1Sub hG
  ext pr; unfold fsRndReal; rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ => exists_congr fun n => and_congr_right fun _ =>
    exists_congr fun b => and_congr_right fun _ => and_congr_right fun _ => ?_
  constructor
  · rintro ⟨p, hpGSet, hαp⟩
    have hpG : p ∈ G := (mem_genericSet hG.toIsFilter.subset).mp hpGSet
    have hpP2 : p ∈ fsDomain M.carrier (aleph2In M.carrier) := hG.toIsFilter.subset hpG
    have hqP1 : restrict p (insert α α) ∈ fsDomain M.carrier (insert α α) :=
      restrict_mem_fsDomain aleph2In_mem hα1M hα1Sub hpP2
    have hLe : ZFSet.pair p (restrict p (insert α α)) ∈
        fsIterLe M.carrier book (aleph2In M.carrier) := by
      have hRefl := (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book)
        (aleph2In M.carrier) hω2Ins).1 p hpP2
      rw [mem_fsIterLe_iff (fun _ h => h) aleph2In_mem] at hRefl ⊢
      refine ⟨hpP2, fsDomain_mono hα1M aleph2In_mem hα1Sub hqP1, fun γ hγ => ?_,
        fun β hβq hGood => ?_⟩
      · obtain ⟨y, hγy⟩ := mem_dom.mp hγ
        exact mem_dom.mpr ⟨y, (mem_restrict.mp hγy).1⟩
      · obtain ⟨y, hβy⟩ := mem_dom.mp hβq
        have hβp : β ∈ dom p := mem_dom.mpr ⟨y, (mem_restrict.mp hβy).1⟩
        have hAppEq : apply (restrict p (insert α α)) β = apply p β := by
          have hpFn := ((mem_fsDomain aleph2In_mem).mp hpP2).2.2.1
          have hqFn := ((mem_fsDomain hα1M).mp hqP1).2.2.1
          exact (apply_eq_of_mem hqFn hβy).trans (apply_eq_of_mem hpFn (mem_restrict.mp hβy).1).symm
        rw [hAppEq]; exact hRefl.2.2.2 β hβp hGood
    have hqG : restrict p (insert α α) ∈ G :=
      hG.toIsFilter.upward hpG (fsDomain_mono hα1M aleph2In_mem hα1Sub hqP1) hLe
    refine ⟨restrict p (insert α α),
      (mem_genericSet hGα1.toIsFilter.subset).mpr ⟨hqG, hqP1⟩,
      mem_restrict.mpr ⟨hαp, α, ZFSet.mem_insert _ _, _, rfl⟩⟩
  · rintro ⟨q, hqG1, hαq⟩
    have hqG : q ∈ G := ((mem_genericSet hGα1.toIsFilter.subset).mp hqG1).1
    exact ⟨q, (mem_genericSet hG.toIsFilter.subset).mpr hqG, hαq⟩

/-- Helper: if `ξ ∈ H_α`, then `InTreeBody r_α (fsRndEffTree e_α G_α ξ)`. -/
private theorem fsRndReal_inTreeBody_aux {eBook bitIdx α GαSet H : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M)
    (hBitSpec : ∀ γ ∈ aleph2In M, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    {r Rα : ZFSet.{u}}
    (hHSub : H ⊆ aleph1In M)
    (hHDir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα)
    (hRel : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ZFSet.pair ξ η ∈ Rα ↔ fsRndEffTree (apply eBook α) GαSet ξ ⊆
        fsRndEffTree (apply eBook α) GαSet η)
    (hBitEff : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      fsRndEffTree (apply eBook α) GαSet (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) =
        rndBitTree n b)
    (hMemR : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair n b ∈ r ↔ apply bitIdx (ZFSet.pair α (ZFSet.pair n b)) ∈ H)
    {ξ : ZFSet.{u}} (hξH : ξ ∈ H) :
    InTreeBody r (fsRndEffTree (apply eBook α) GαSet ξ) := by
  intro s hsB hsr
  obtain ⟨kW, hkW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
  have hLower : ∀ m : ℕ, m ≤ k → ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧
      ∀ i : ℕ, i < m → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} i) b ∈ s →
        ZFSet.pair ζ (apply bitIdx (ZFSet.pair α (ZFSet.pair (zfNat.{u} i) b))) ∈ Rα := by
    intro m
    induction m with
    | zero =>
      intro _; exact ⟨ξ, hξH, (hRel ξ (hHSub hξH) ξ (hHSub hξH)).mpr (fun _ h => h),
        fun i hi => (Nat.not_lt_zero i hi).elim⟩
    | succ m ih =>
      intro hmk
      obtain ⟨ζ₀, hζ₀H, hζ₀ξ, hζ₀All⟩ := ih (Nat.le_of_succ_le hmk)
      obtain ⟨b₀, hmb₀, _⟩ := hsF.2 (zfNat m) (zfNat_mem_iff.mpr hmk)
      have hb₀2 : b₀ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hsF.1 hmb₀)).2
      have hBitH : apply bitIdx (ZFSet.pair α (ZFSet.pair (zfNat.{u} m) b₀)) ∈ H :=
        (hMemR _ (zfNat_mem_omega m) _ hb₀2).mp (hsr hmb₀)
      obtain ⟨ζ, hζH, hζζ₀, hζb₀⟩ := hHDir ζ₀ hζ₀H _ hBitH
      have hTrans : ∀ a ∈ aleph1In M, ∀ b ∈ aleph1In M, ∀ c ∈ aleph1In M,
          ZFSet.pair a b ∈ Rα → ZFSet.pair b c ∈ Rα → ZFSet.pair a c ∈ Rα :=
        fun a ha b hb c hc h1 h2 =>
          (hRel a ha c hc).mpr fun x hx => ((hRel b hb c hc).mp h2) (((hRel a ha b hb).mp h1) hx)
      refine ⟨ζ, hζH, hTrans _ (hHSub hζH) _ (hHSub hζ₀H) _ (hHSub hξH) hζζ₀ hζ₀ξ,
        fun i hi b hb hib => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact hTrans _ (hHSub hζH) _ (hHSub hζ₀H) _ (hBitSpec α hα2 _ (zfNat_mem_omega i) _ hb).1
          hζζ₀ (hζ₀All i hlt b hb hib)
      · exact ((isFunction_of_isFunc hsF).2 _ _ _ hib hmb₀) ▸ hζb₀
  obtain ⟨ζ, hζH, hζξ, hζBits⟩ := hLower k le_rfl
  let Tζ := fsRndEffTree (apply eBook α) GαSet ζ
  have hTζPr := fsRndEffTree_isPrunedTree (apply eBook α) GαSet ζ
  have hExLev : ∀ m : ℕ, ∃ t ∈ Tζ, dom t = zfNat.{u} m := by
    intro m
    induction m with
    | zero =>
      refine ⟨∅, hTζPr.2.1, ZFSet.ext fun x => ?_⟩
      simp only [mem_dom, ZFSet.notMem_empty, exists_false, false_iff]
      exact ZFSet.notMem_empty x
    | succ m ih =>
      obtain ⟨t, htT, hDomT⟩ := ih
      obtain ⟨b, _, hbT⟩ := hTζPr.2.2 t htT
      obtain ⟨mW, _, htF⟩ := mem_finSeqs.mp (hTζPr.1.1 htT)
      have hmEq : mW = zfNat.{u} m := (dom_eq_of_isFunc htF).symm.trans hDomT
      subst hmEq
      refine ⟨insert (ZFSet.pair (dom t) b) t, hbT, ZFSet.ext fun x => ?_⟩
      rw [mem_dom]
      constructor
      · rintro ⟨y, hy⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hyt
        · rw [(ZFSet.pair_inj.mp hp).1, hDomT]; exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mp (htF.1 hyt)).1
      · intro hx
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hxm
        · exact ⟨b, hDomT.symm ▸ ZFSet.mem_insert _ _⟩
        · obtain ⟨y, hxy, _⟩ := htF.2 x hxm; exact ⟨y, ZFSet.mem_insert_of_mem _ hxy⟩
  obtain ⟨t, htTζ, hDomT⟩ := hExLev k
  have hts : t = s := by
    obtain ⟨mW, _, htF⟩ := mem_finSeqs.mp (hTζPr.1.1 htTζ)
    have hmEq : mW = zfNat.{u} k := (dom_eq_of_isFunc htF).symm.trans hDomT
    subst hmEq
    ext z; constructor
    · intro hzt
      obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hzt)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx)
      have hik : i < k := zfNat_mem_iff.mp hx
      obtain ⟨b', hib', _⟩ := hsF.2 (zfNat i) hx
      have hb'2 : b' ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hsF.1 hib')).2
      have hSubB := (hRel ζ (hHSub hζH) _ (hBitSpec α hα2 _ (zfNat_mem_omega i) _ hb'2).1).mp
        (hζBits i hik b' hb'2 hib')
      rw [hBitEff _ (zfNat_mem_omega i) _ hb'2] at hSubB
      have hib'T : ZFSet.pair (zfNat.{u} i) b' ∈ t :=
        (ZFSet.mem_sep.mp (hSubB htTζ)).2 (hDomT.symm ▸ hx)
      exact ((isFunction_of_isFunc htF).2 _ _ _ hzt hib'T) ▸ hib'
    · intro hzs
      obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hzs)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx)
      have hik : i < k := zfNat_mem_iff.mp hx
      have hSubB := (hRel ζ (hHSub hζH) _ (hBitSpec α hα2 _ (zfNat_mem_omega i) _ hb).1).mp
        (hζBits i hik b hb hzs)
      rw [hBitEff _ (zfNat_mem_omega i) _ hb] at hSubB
      exact (ZFSet.mem_sep.mp (hSubB htTζ)).2 (hDomT.symm ▸ hx)
  exact ((hRel ζ (hHSub hζH) ξ (hHSub hξH)).mp hζξ) (hts ▸ htTζ)

/-- **Core properties of `r_α = fsRndReal bitIdx GSet α`:** `r_α ∈ cantorRealsIn MG` and for every
`ξ ∈ H_α`, `InTreeBody r_α (fsRndEffTree (apply eBook α) G_α ξ)`. -/
theorem fsRndReal_mem_cantorRealsIn (M : CTM.{u}) {book eBook bitIdx α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (_hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let r := fsRndReal bitIdx (genericSet P₂ G) α
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    r ∈ cantorRealsIn (M.extend P₂ hG).carrier ∧
    ∀ ξ ∈ H, InTreeBody r (fsRndEffTree (apply eBook α) (genericSet Pα Gα) ξ) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  let MG := (M.extend P₂ hG).carrier
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hGSetMG : genericSet P₂ G ∈ MG := genericSet_mem_genericExtension P₂ hG.toIsFilter
  have hGαSet : genericSet Pα Gα ∈ MGα := genericSet_mem_genericExtension Pα hGα.toIsFilter
  have h0Gα : (∅ : ZFSet.{u}) ∈ genericSet Pα Gα :=
    (mem_genericSet hGα.toIsFilter.subset).mpr hGα.toIsFilter.one_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have heαM : apply eBook α ∈ M.carrier :=
    TransitiveModel.trans (TransitiveModel.funsIn_mem aleph1In_mem
      (fsRndTreeNames_mem aleph2In_mem)) (apply_mem_codomain heBookFunc hα2)
  have hStage := hAllStageWith α hα2
  have heαFunc := hStage.2.2.1
  have hEval := fsRandomStageWith_eval_spec M hBookM hBookFunc hα2 heαM hStage Gα hGα
  have hRel := hEval.1
  have hSurj := hEval.2
  let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
  have hRαMGα : Rα ∈ MGα := fsEvalRel_mem_ext hSubMGα (apply_mem_codomain hBookFunc hα2) hGαSet
  let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  obtain ⟨_, hHSub, _, hHUp, hHDir, _⟩ :=
    fsIter_stage_filter_basic M hBookM hBookFunc hα2 (hAllGood α hα2) hG
  have hHDense := fsIter_stage_H_meets_dense M hBookM hBookFunc hα2 (hAllGood α hα2) hG
  let r := fsRndReal bitIdx (genericSet P₂ G) α
  have hrMG : r ∈ MG :=
    fsRndReal_mem_ext (hSubMG hBitM) (hSubMG (TransitiveModel.trans aleph2In_mem hα2)) hGSetMG
  have hBitEff : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      fsRndEffTree (apply eBook α) (genericSet Pα Gα)
        (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) = rndBitTree n b := fun n hn b hb =>
    fsRndEffTree_bitIdx hα2 hn hb hAllStageWith hBitSpec h0Gα
  have hMemR : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair n b ∈ r ↔ apply bitIdx (ZFSet.pair α (ZFSet.pair n b)) ∈ H := fun n hn b hb => by
    have hξ1 := (hBitSpec α hα2 n hn b hb).1
    simp only [r, fsRndReal, H, ZFSet.mem_sep, ZFSet.pair_mem_prod, hξ1, true_and, hn, hb]
    constructor
    · rintro ⟨n', _, b', _, hp, hEx⟩; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEx
    · intro hEx; exact ⟨n, hn, b, hb, rfl, hEx⟩
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zero_mem_two
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have hrFunc : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) r := by
    refine ⟨ZFSet.sep_subset, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    let ξ₀ := apply bitIdx (ZFSet.pair α (ZFSet.pair (zfNat.{u} n) ∅))
    let ξ₁ := apply bitIdx (ZFSet.pair α (ZFSet.pair (zfNat.{u} n) (zfNat.{u} 1)))
    have hξ₀1 : ξ₀ ∈ aleph1In M.carrier := (hBitSpec α hα2 _ hnW _ h02).1
    have hξ₁1 : ξ₁ ∈ aleph1In M.carrier := (hBitSpec α hα2 _ hnW _ h12).1
    have hUniq : ∀ b₁ b₂, ZFSet.pair (zfNat.{u} n) b₁ ∈ r →
        ZFSet.pair (zfNat.{u} n) b₂ ∈ r → b₁ = b₂ := by
      intro b₁ b₂ h1 h2
      have hb₁ : b₁ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
      have hb₂ : b₂ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).2
      by_contra hne
      have h1H := (hMemR _ hnW _ hb₁).mp h1
      have h2H := (hMemR _ hnW _ hb₂).mp h2
      obtain ⟨ζ, hζH, hζ1, hζ2⟩ := hHDir _ h1H _ h2H
      have hSub1 := (hRel ζ (hHSub hζH) _ (hHSub h1H)).mp hζ1
      have hSub2 := (hRel ζ (hHSub hζH) _ (hHSub h2H)).mp hζ2
      rw [hBitEff _ hnW _ hb₁] at hSub1
      rw [hBitEff _ hnW _ hb₂] at hSub2
      have hDisj : rndMeas (rndBitTree (zfNat.{u} n) b₁ ∩
          rndBitTree (zfNat.{u} n) b₂) = 0 := by
        rcases eq_zero_or_one_of_mem_two hb₁ with rfl | rfl <;>
          rcases eq_zero_or_one_of_mem_two hb₂ with rfl | rfl
        · exact (hne rfl).elim
        · exact rndMeas_rndBitTree_disjoint n
        · have hComm : rndBitTree (zfNat.{u} n) (zfNat.{u} 1) ∩
              rndBitTree (zfNat.{u} n) ∅ =
              rndBitTree (zfNat.{u} n) ∅ ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1) :=
            ZFSet.ext fun x => by simp only [ZFSet.mem_inter, and_comm]
          rw [hComm]; exact rndMeas_rndBitTree_disjoint n
        · exact (hne rfl).elim
      have hPos := fsRndEffTree_posMeas (apply eBook α) (genericSet Pα Gα) ζ
      have hLe : rndMeas (fsRndEffTree (apply eBook α) (genericSet Pα Gα) ζ) ≤ 0 := by
        rw [← hDisj]
        exact rndMeas_mono fun s hs => ZFSet.mem_inter.mpr ⟨hSub1 hs, hSub2 hs⟩
      linarith
    -- Show `D_n := { η ∈ ω₁^M | (η, ξ₀) ∈ Rα ∨ (η, ξ₁) ∈ Rα }` is dense in `Q_α`.
    let Dn := ZFSet.sep (fun η => ZFSet.pair η ξ₀ ∈ Rα ∨ ZFSet.pair η ξ₁ ∈ Rα)
      (aleph1In M.carrier)
    have hDnM : Dn ∈ MGα := by
      have hD1 := ((PureDelta0.pair_mem 0 1 3).or (PureDelta0.pair_mem 0 2 3)).toDefinable1
        (M := MGα) [ξ₀, ξ₁, Rα] (by
          simp [hSubMGα (TransitiveModel.trans aleph1In_mem hξ₀1),
            hSubMGα (TransitiveModel.trans aleph1In_mem hξ₁1), hRαMGα])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (hSubMGα aleph1In_mem)
    have hDnDense : ∀ ξ ∈ aleph1In M.carrier,
        ∃ η ∈ Dn, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα := by
      intro ξ hξ1
      let T := fsRndEffTree (apply eBook α) (genericSet Pα Gα) ξ
      have hTM : T ∈ MGα := fsRndEffTree_mem_ext hSubMGα hαM heαFunc hξ1 hGαSet
      have hTPr := fsRndEffTree_isPrunedTree (apply eBook α) (genericSet Pα Gα) ξ
      have hTPos := fsRndEffTree_posMeas (apply eBook α) (genericSet Pα Gα) ξ
      have hSum := rndMeas_le_add_bitTree hTPr.1 n
      have hBranch : 0 < rndMeas (T ∩ rndBitTree (zfNat.{u} n) ∅) ∨
          0 < rndMeas (T ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1)) := by
        by_contra hBoth; push Not at hBoth; linarith
      rcases hBranch with hP | hP
      · have hIT := rndIsTree_inter hTPr.1 (rndBitTree_isPrunedTree n h02).1
        let Q := rndPrune (T ∩ rndBitTree (zfNat.{u} n) ∅)
        have hQM : Q ∈ MGα := rndPrune_mem (TransitiveModel.inter_mem hTM
          (rndBitTree_mem (TransitiveModel.trans TransitiveModel.omega_mem hnW)
            (TransitiveModel.empty_mem MGα)))
        have hQPr := rndPrune_isPrunedTree_of_pos hIT hP
        have hQPos : 0 < rndMeas Q := by
          rw [rndMeas_rndPrune hIT]; exact hP
        obtain ⟨η, hη1, hηEq⟩ := hSurj Q hQM hQPr hQPos
        refine ⟨η, ZFSet.mem_sep.mpr ⟨hη1, Or.inl ((hRel η hη1 ξ₀ hξ₀1).mpr ?_)⟩, hη1,
          (hRel η hη1 ξ hξ1).mpr ?_⟩
        · rw [hηEq, hBitEff _ hnW _ h02]
          exact fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2
        · rw [hηEq]; exact fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1
      · have hIT := rndIsTree_inter hTPr.1 (rndBitTree_isPrunedTree n h12).1
        let Q := rndPrune (T ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1))
        have hQM : Q ∈ MGα := rndPrune_mem (TransitiveModel.inter_mem hTM
          (rndBitTree_mem (TransitiveModel.trans TransitiveModel.omega_mem hnW)
            (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))))
        have hQPr := rndPrune_isPrunedTree_of_pos hIT hP
        have hQPos : 0 < rndMeas Q := by
          rw [rndMeas_rndPrune hIT]; exact hP
        obtain ⟨η, hη1, hηEq⟩ := hSurj Q hQM hQPr hQPos
        refine ⟨η, ZFSet.mem_sep.mpr ⟨hη1, Or.inr ((hRel η hη1 ξ₁ hξ₁1).mpr ?_)⟩, hη1,
          (hRel η hη1 ξ hξ1).mpr ?_⟩
        · rw [hηEq, hBitEff _ hnW _ h12]
          exact fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2
        · rw [hηEq]; exact fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1
    obtain ⟨η, hηH, hηDn⟩ := hHDense Dn hDnM hDnDense
    rcases (ZFSet.mem_sep.mp hηDn).2 with h0 | h1
    · exact ⟨∅, (hMemR _ hnW _ h02).mpr (hHUp η hηH ξ₀ hξ₀1 h0), fun b' hb' => hUniq b' ∅ hb'
        ((hMemR _ hnW _ h02).mpr (hHUp η hηH ξ₀ hξ₀1 h0))⟩
    · exact ⟨zfNat 1, (hMemR _ hnW _ h12).mpr (hHUp η hηH ξ₁ hξ₁1 h1), fun b' hb' =>
        hUniq b' (zfNat 1) hb' ((hMemR _ hnW _ h12).mpr (hHUp η hηH ξ₁ hξ₁1 h1))⟩
  exact ⟨(mem_cantorRealsIn (M := MG)).mpr ⟨hrMG, hrFunc⟩, fun ξ hξH =>
    fsRndReal_inTreeBody_aux hα2 hBitSpec hHSub hHDir hRel hBitEff hMemR hξH⟩

end TopologyByExample.Forcing
