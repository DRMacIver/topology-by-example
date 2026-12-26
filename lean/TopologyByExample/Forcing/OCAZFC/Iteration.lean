/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OCAZFC.Books
import all TopologyByExample.Forcing.Examples.OCAModel

/-!
# The iteration for given bookkeeping, and its good stages

The finite-support iteration of length `ω₂` is built by recursion from three functions of the
ground model. At a stage of tag `0` it uses the listed preorder name. At a stage of tag `1` a
condition `p₁`, a name for `ω₁` reals and a name for a basis are listed. If the reals named are
not `σ`-`K₁`-homogeneous in any extension by a generic filter for the stage containing `p₁`,
the iteration adds an uncountable homogeneous subset of them.

* `exists_iteration`: the iteration, with these two properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel

/-- The value of a nice name `τ` for a subset of `D`, for the generic set `g`. -/
def ocaVal (D τ g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun k => ∃ t ∈ apply τ k, t ∈ g) D

theorem mem_ocaVal {D τ g k : ZFSet.{u}} : k ∈ ocaVal D τ g ↔ k ∈ D ∧ ∃ t ∈ apply τ k, t ∈ g :=
  ZFSet.mem_sep

/-- The recursion building the iteration, for given data: at tag `0` it uses `maBook`, at tag `1` a
good pair for the triple listed by `ocaBook` when there is one. -/
private theorem exists_book {M : Set ZFSet.{u}} [TransitiveModel M]
    {eFin enumPair tag maBook ocaBook : ZFSet.{u}} (heFinM : eFin ∈ M)
    (heFinF : ZFSet.IsFunc (aleph1In M) (nsvFinSubsetsIn M (aleph1In M)) eFin)
    (hEnumPairM : enumPair ∈ M)
    (hEnumPairF : ZFSet.IsFunc (aleph2In M) (ZFSet.prod (fsCntFuns M) (fsNicePreorders M)) enumPair)
    (hEnumPairSurj : ∀ pr ∈ ZFSet.prod (fsCntFuns M) (fsNicePreorders M),
      ∃ γ ∈ aleph2In M, apply enumPair γ = pr)
    (hTagM : tag ∈ M) (hTagF : ZFSet.IsFunc (aleph2In M) (zfNat.{u} 2) tag)
    (hMaBookM : maBook ∈ M) (hMaBookF : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) maBook)
    (hOcaBookM : ocaBook ∈ M) (hOcaBookF : ZFSet.IsFunc (aleph2In M) (ocaInstSpace M) ocaBook) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ α ∈ aleph2In M, apply tag α = zfNat 0 → apply book α = apply maBook α) ∧
      ∀ α ∈ aleph2In M, apply tag α = zfNat 1 → ∀ p₁ ∈ fsDomain M (aleph2In M),
        ∀ τX ∈ ocaNiceX M, ∀ τB ∈ ocaNiceB M,
          apply ocaBook α = ZFSet.pair p₁ (ZFSet.pair τX τB) → p₁ ∈ fsDomain M α →
          (∃ gU ∈ fsCntFuns M, ∃ F ∈ fsNicePreorders M,
            OCAGoodPair M eFin α (fsIterLe M book α) p₁ τX τB gU F) →
          ∃ gU ∈ fsCntFuns M,
            OCAGoodPair M eFin α (fsIterLe M book α) p₁ τX τB gU (apply book α) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M := fsDomain_mem (M := M) h2M
  have hPreM := fsNicePreorders_mem (M := M)
  let trivF := ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ({∅} : ZFSet.{u})
  have hTrivFM : trivF ∈ fsNicePreorders M :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M) (cntSubsetsIn_mem hP2M)).mpr
      ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M)
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun p hp => let ⟨k, hk, v, hv, hE⟩ := ZFSet.mem_prod.mp hp
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hk, (ZFSet.mem_singleton.mp hv) ▸
           (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.empty_mem M,
             fun _ h => (ZFSet.notMem_empty _ h).elim,
             ⟨∅, TransitiveModel.empty_mem M,
               ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
               fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩⟩,
       fun k hk => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.mem_singleton.mpr rfl⟩,
         fun v hv => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hv).2⟩⟩
  have hExUniqF := oca_book_exUniqF (eFin := eFin) (ocaBook := ocaBook)
    hEnumPairF hTagF hMaBookF hTrivFM
  classical
  let G (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.pair (oca_book_stepLe M α r)
      (if h : α ∈
        aleph2In M then Classical.choose (hExUniqF α h (oca_book_stepLe M α r)).exists else trivF)
  have hGM : ∀ α ∈ M, ∀ r ∈ M, G α r ∈ M := fun α hαM r hrM => by
    refine TransitiveModel.pair_mem (oca_book_stepLe_mem hαM hrM) ?_
    by_cases h : α ∈ aleph2In M
    · rw [dite_eq_left h]; exact hT hPreM (Classical.choose_spec (hExUniqF α h
        (oca_book_stepLe M α r)).exists).1
    · rw [dite_eq_right h]; exact hT hPreM hTrivFM
  have hGDef : Definable3 M (fun α r y => y = G α r) :=
    oca_book_G_def heFinM hEnumPairM hTagM hMaBookM hOcaBookM hTrivFM hExUniqF
  let graph := wfRecGraph G (aleph2In M)
  have hGraphM : graph ∈ M := wfRecGraph_mem hGM hGDef h2M
  let book := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M, ∃ F ∈ fsNicePreorders M, pr = ZFSet.pair α F ∧
      ∃ pairα ∈ ran graph, ZFSet.pair α pairα ∈ graph ∧
        ∃ leα ∈ ZFSet.sUnion pairα, pairα = ZFSet.pair leα F)
    (ZFSet.prod (aleph2In M) (fsNicePreorders M))
  have hBookM : book ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair α F ∧
          ∃ pairα ∈ ran (ρ 3), ZFSet.pair α pairα ∈ ρ 3 ∧
            ∃ leα ∈ ZFSet.sUnion pairα, pairα = ZFSet.pair leα F) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          (oca_pd_bex_sUnion 0 (PureDelta0.isPair 0 2 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, fsNicePreorders M, graph] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2M hPreM)
  have hGraphVal : ∀ α (hα : α ∈ aleph2In M),
      wfRec G α = ZFSet.pair (oca_book_stepLe M α (wfRecGraph G α))
        (Classical.choose (hExUniqF α hα (oca_book_stepLe M α (wfRecGraph G α))).exists) := by
    intro α hα; rw [wfRec_eq]; dsimp only [G]; rw [dite_eq_left hα]
  have hBookF : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    set leα := oca_book_stepLe M α (wfRecGraph G α)
    set F := Classical.choose (hExUniqF α hα leα).exists
    have hFN : F ∈ fsNicePreorders M := (Classical.choose_spec (hExUniqF α hα leα).exists).1
    have hGpr : ZFSet.pair α (ZFSet.pair leα F) ∈ graph :=
      (hGraphVal α hα) ▸ mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
    have hLeIn : leα ∈ ZFSet.sUnion (ZFSet.pair leα F) :=
      ZFSet.mem_sUnion.mpr ⟨{leα}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.mem_singleton.mpr rfl⟩
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩, α, hα, F, hFN, rfl,
      ZFSet.pair leα F, mem_ran.mpr ⟨α, hGpr⟩, hGpr, leα, hLeIn, rfl⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, pairα, _, hpr', leα', _, hPairEq⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨α', _, hEqG⟩ := mem_wfRecGraph.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqG
    rw [hGraphVal α hα] at hPairEq
    exact (ZFSet.pair_inj.mp hPairEq).2.symm
  have hBookApp : ∀ α (hα : α ∈ aleph2In M),
      apply book α =
        Classical.choose (hExUniqF α hα (oca_book_stepLe M α (wfRecGraph G α))).exists := by
    intro α hα
    set leα := oca_book_stepLe M α (wfRecGraph G α)
    set F := Classical.choose (hExUniqF α hα leα).exists
    have hFN : F ∈ fsNicePreorders M := (Classical.choose_spec (hExUniqF α hα leα).exists).1
    have hGpr : ZFSet.pair α (ZFSet.pair leα F) ∈ graph :=
      (hGraphVal α hα) ▸ mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
    have hLeIn : leα ∈ ZFSet.sUnion (ZFSet.pair leα F) :=
      ZFSet.mem_sUnion.mpr ⟨{leα}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.mem_singleton.mpr rfl⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hBookF)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩, α, hα, F, hFN, rfl,
        ZFSet.pair leα F, mem_ran.mpr ⟨α, hGpr⟩, hGpr, leα, hLeIn, rfl⟩)
  have hLeSync := oca_book_leSync hBookF fun α hα => (hGraphVal α hα).trans (by rw [hBookApp α hα])
  refine ⟨book, hBookM, hBookF, ?_, ?_⟩
  · intro α hα2 hTag0
    have hSpec :=
        (Classical.choose_spec (hExUniqF α hα2 (oca_book_stepLe M α (wfRecGraph G α))).exists).2
    rw [hBookApp α hα2]
    have hTag0p : ZFSet.pair α (zfNat 0) ∈ tag :=
      hTag0 ▸ pair_apply_mem (isFunction_of_isFunc hTagF) ((dom_eq_of_isFunc hTagF).symm ▸ hα2)
    rcases hSpec with ⟨_, hMaP'⟩ | ⟨hTag1p, _⟩
    · exact (apply_eq_of_mem (isFunction_of_isFunc hMaBookF) hMaP').symm
    · exact (Nat.zero_ne_one (zfNat_injective
        ((isFunction_of_isFunc hTagF).2 α _ _ hTag0p hTag1p))).elim
  · intro α hα2 hTag1 p₁ hp₁ τX hτX τB hτB hOcaEq hp₁α ⟨gU₀, hgU₀, F₀, hF₀, hGood₀⟩
    have hαM : α ∈ M := hT h2M hα2
    have hαSub : α ⊆ aleph2In M := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
    have hdomP₁ : dom p₁ ⊆ α := ((mem_fsDomain_iff_dom_subset hαM h2M hαSub).mp hp₁α).2
    have hTag1p : ZFSet.pair α (zfNat 1) ∈ tag :=
      hTag1 ▸ pair_apply_mem (isFunction_of_isFunc hTagF) ((dom_eq_of_isFunc hTagF).symm ▸ hα2)
    have hOcaP : ZFSet.pair α (ZFSet.pair p₁ (ZFSet.pair τX τB)) ∈ ocaBook :=
      hOcaEq ▸ pair_apply_mem (isFunction_of_isFunc hOcaBookF) ((dom_eq_of_isFunc hOcaBookF).symm ▸
        hα2)
    obtain ⟨γ₀, hγ₀2, hEnum0⟩ := hEnumPairSurj (ZFSet.pair gU₀ F₀)
      (ZFSet.pair_mem_prod.mpr ⟨hgU₀, hF₀⟩)
    have hEnum0p : ZFSet.pair γ₀ (ZFSet.pair gU₀ F₀) ∈ enumPair :=
      hEnum0 ▸
        pair_apply_mem (isFunction_of_isFunc hEnumPairF) ((dom_eq_of_isFunc hEnumPairF).symm ▸ hγ₀2)
    have hWit0 : oca_book_hasOcaWit M eFin enumPair ocaBook α (oca_book_stepLe M α
        (wfRecGraph G α)) γ₀ gU₀ F₀ :=
      ⟨p₁, hp₁, ZFSet.pair τX τB, ZFSet.pair_mem_prod.mpr ⟨hτX, hτB⟩, hOcaP,
       τX, hτX, τB, hτB, rfl, hdomP₁, hEnum0p,
       (hLeSync α hα2).symm ▸ (oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hgU₀ hF₀).mpr hGood₀⟩
    have hSpec :=
        Classical.choose_spec (hExUniqF α hα2 (oca_book_stepLe M α (wfRecGraph G α))).exists
    rw [hBookApp α hα2]
    rcases hSpec.2 with ⟨hTag0p, _⟩ | ⟨_, hC1⟩
    · exact (Nat.zero_ne_one (zfNat_injective
        ((isFunction_of_isFunc hTagF).2 α _ _ hTag0p hTag1p))).elim
    · rcases hC1 with ⟨γ, _, gU, hgU, hW, _⟩ | ⟨_, hNone⟩
      · obtain ⟨p₁', _, tb', _, hOcaP', τX', _, τB', _, htb', _, _, hRawG⟩ := hW
        have hEqInst := (isFunction_of_isFunc hOcaBookF).2 α _ _ hOcaP' hOcaP
        obtain ⟨rfl, htbEq⟩ := ZFSet.pair_inj.mp hEqInst
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (htb'.symm.trans htbEq)
        exact ⟨gU, hgU, (oca_goodPairRaw_iff hαM hαSub heFinF hτX hτB hgU hSpec.1).mp
          ((hLeSync α hα2) ▸ hRawG)⟩
      · exact (hNone γ₀ hγ₀2 gU₀ hgU₀ F₀ hF₀ hWit0).elim

/-- **From a good stage to an uncountable homogeneous set.** If the iteration uses at the stage `α`
a good pair for `p₁`, `τX` and `τB`, then the extension has an uncountable homogeneous subset of
the set of reals named by `τX`. -/
private theorem exists_homogeneous_of_goodPair (M : CTM.{u})
    {eFin book α p₁ τXAnt τBAnt gU : ZFSet.{u}}
    (heFinM : eFin ∈ M.carrier)
    (heFinF : ZFSet.IsFunc (aleph1In M.carrier) (nsvFinSubsetsIn M.carrier
      (aleph1In M.carrier)) eFin)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hτX : τXAnt ∈ ocaNiceX M.carrier) (hτB : τBAnt ∈ ocaNiceB M.carrier)
    (hp₁Pα : p₁ ∈ fsDomain M.carrier α)
    (hτXInα : ∀ k ∈ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      ∀ t ∈ apply τXAnt k, t ∈ fsDomain M.carrier α)
    (hτBInα : ∀ k ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}),
      ∀ t ∈ apply τBAnt k, t ∈ fsDomain M.carrier α)
    (hgUIn : gU ∈ fsCntFuns M.carrier)
    (hGoodα : OCAGoodPair M.carrier eFin α (fsIterLe M.carrier book α) p₁ τXAnt τBAnt gU
      (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) (hp₁G : p₁ ∈ G) :
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)
    let MG := (M.extend P₂ hG).carrier
    let EX := oca_evalNice (ZFSet.prod (aleph1In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τXAnt (genericSet P₂ G)
    let B := oca_evalNice (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
      τBAnt (genericSet P₂ G)
    ∀ xEnum ∈ MG, ZFSet.IsFunc (aleph1In M.carrier) (omegaFunsIn MG) xEnum →
      (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) →
      ∃ H ∈ MG, H ⊆ ran xEnum ∧ ¬ IsCountableIn MG H ∧
        ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hP2M := fsDomain_mem (M := M.carrier) h2M
  have hCnt2M := cntSubsetsIn_mem hP2M
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h2I : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) h2I
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) h2I
  let MG := (M.extend P₂ hG).carrier
  have hSubG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.one_mem
  have h1EqG : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  let DX := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  let DB := ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})
  have hDXM : DX ∈ M.carrier := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hDBM : DB ∈ M.carrier := TransitiveModel.prod_mem hFS hFS
  let EX := oca_evalNice DX τXAnt (genericSet P₂ G)
  let B := oca_evalNice DB τBAnt (genericSet P₂ G)
  change ∀ xEnum ∈ MG, _
  intro xEnum hxM hxFunc hEXIff
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hEXEqG : oca_evalNice DX τXAnt (genericSet P₂ G) = EX := rfl
  have hBEqG : oca_evalNice DB τBAnt (genericSet P₂ G) = B := rfl
  have hαM : α ∈ M.carrier := hT h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun _ h => isOrdinal_aleph2In.isTransitive _ hα2 h
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαI
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαI
  have hp₁P2 : p₁ ∈ fsDomain M.carrier (aleph2In M.carrier) := hG.subset hp₁G
  have hRestrP₁ : restrict p₁ α = p₁ := by
    ext z; rw [mem_restrict]; constructor
    · exact fun h => h.1
    · intro hz
      obtain ⟨β, hβα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (((mem_fsDomain hαM).mp hp₁Pα).2.1 hz)
      exact ⟨hz, β, hβα, ζ, rfl⟩
  -- Step 5: Extract uncountable `K₀`-homogeneous `H ⊆ X` in `MG` from coordinate `α` of `G`!
  let K : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hK : IsGeneric Pα K := fsIter_generic_restrict hBookM hBookFunc h2I hαI hαSub hG
  have hp₁K : p₁ ∈ K := ⟨hp₁G, hp₁Pα⟩
  obtain ⟨hRestrMemK, hH'Dir⟩ := oca_final_H'_dir M hBookM hBookFunc hα2 hGoodα.1 hG
  have hGK_MG : genericSet Pα K ∈ MG := by
    have hEq : genericSet Pα K = genericSet P₂ G ∩ Pα.P := by
      ext p; rw [mem_genericSet hK.subset, ZFSet.mem_inter, mem_genericSet hG.subset]; rfl
    rw [hEq]
    exact TransitiveModel.inter_mem (genericSet_mem_genericExtension P₂ hG.toIsFilter)
      (hSubG Pα.P_mem)
  let H' := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  have hH'MG : H' ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
    have hD1 := hRaw.toDefinable1 (M := MG) [genericSet P₂ G, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact genericSet_mem_genericExtension P₂ hG.toIsFilter
      · exact hSubG hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (hSubG h1M)
  let U_idx := fsEvalSet M.carrier gU (genericSet Pα K)
  have hUidxMG : U_idx ∈ MG := fsEvalSet_mem_ext (N := MG) hSubG hgUIn hGK_MG
  let J := ZFSet.sep (fun δ => ∃ ξ ∈ H', ξ ∈ U_idx ∧ ∃ S ∈ ran eFin, ZFSet.pair ξ S ∈ eFin ∧ δ ∈ S)
    (aleph1In M.carrier)
  have hJMG : J ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ξ ∈ ρ 2 ∧ ∃ S ∈ ran (ρ 3), ZFSet.pair ξ S ∈ ρ 3 ∧ ρ 0 ∈ S) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 3).and
        (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.mem 2 0))))
    have hD1 := hRaw.toDefinable1 (M := MG) [H', U_idx, eFin] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hH'MG
      · exact hUidxMG
      · exact hSubG heFinM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (hSubG h1M)
  have hJIff : ∀ δ, δ ∈ J ↔ δ ∈ aleph1In M.carrier ∧ ∃ ξ ∈ H', ξ ∈ U_idx ∧ δ ∈ apply eFin ξ := by
    intro δ; rw [ZFSet.mem_sep]; refine and_congr_right fun _ => exists_congr fun ξ =>
      and_congr_right fun hξH' => and_congr_right fun _ => ?_
    have hξ1 := (ZFSet.mem_sep.mp hξH').1
    have hξp := pair_apply_mem (isFunction_of_isFunc heFinF) ((dom_eq_of_isFunc heFinF).symm ▸ hξ1)
    exact ⟨fun ⟨S, _, hξS, hδS⟩ => (apply_eq_of_mem (isFunction_of_isFunc heFinF) hξS) ▸ hδS,
      fun hδ => ⟨apply eFin ξ, mem_ran.mpr ⟨ξ, hξp⟩, hξp, hδ⟩⟩
  have hJUnb : ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ J, γ ∈ δ := fun γ hγ1 => by
    obtain ⟨δ, hδ1, hEx, hγδ⟩ :=
      oca_final_J_unb M heFinM heFinF hBookM hBookFunc hα2 hp₁P2 hRestrP₁ hgUIn hGoodα.2.2.2
        hG hp₁G hRestrMemK γ hγ1
    exact ⟨δ, (hJIff δ).mpr ⟨hδ1, hEx⟩, hγδ⟩
  have hEXEqK : oca_evalNice DX τXAnt (genericSet Pα K) = EX := by
    rw [← hEXEqG]; ext k; rw [mem_oca_evalNice, mem_oca_evalNice]
    refine and_congr_right fun hk => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hK.subset, mem_genericSet hG.subset]
    exact ⟨fun h => h.1, fun h => ⟨h, hτXInα k hk t ht⟩⟩
  have hBEqK : oca_evalNice DB τBAnt (genericSet Pα K) = B := by
    rw [← hBEqG]; ext k; rw [mem_oca_evalNice, mem_oca_evalNice]
    refine and_congr_right fun hk => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hK.subset, mem_genericSet hG.subset]
    exact ⟨fun h => h.1, fun h => ⟨h, hτBInα k hk t ht⟩⟩
  have hJClique : ∀ δ₁ ∈ J, ∀ δ₂ ∈ J, δ₁ ≠ δ₂ →
      apply xEnum δ₁ ≠ apply xEnum δ₂ ∧ OCAOpenPair B (apply xEnum δ₁) (apply xEnum δ₂) := by
    intro δ₁ hδ₁ δ₂ hδ₂ hNe
    obtain ⟨hδ₁1, ξ₁, hξ₁H', hξ₁U, hδ₁S⟩ := (hJIff δ₁).mp hδ₁
    obtain ⟨hδ₂1, ξ₂, hξ₂H', hξ₂U, hδ₂S⟩ := (hJIff δ₂).mp hδ₂
    exact oca_final_J_clique M hBookM hBookFunc hα2 hτX hτB hgUIn hGoodα hK hp₁K hxFunc hEXIff
      hEXEqK hBEqK ZFSet.sep_subset hH'Dir hδ₁1 hδ₂1 hNe hξ₁H' hξ₂H' hξ₁U hξ₂U hδ₁S hδ₂S
  exact oca_final_build_H h1EqG (ran_mem hxM) hxM hxFunc rfl hJMG ZFSet.sep_subset hJUnb hJClique

/-- **The iteration.** For given bookkeeping there is an iteration using the preorder names listed
at the stages of tag `0`, and adding an uncountable homogeneous subset at each stage of tag `1`
where the listed set of reals is certain not to be `σ`-`K₁`-homogeneous. -/
theorem exists_iteration (M : CTM.{u}) (hGCH : GCHIn M.carrier) {tag maBook ocaBook : ZFSet.{u}}
    (htag : tag ∈ M.carrier) (htagf : ZFSet.IsFunc (aleph2In M.carrier) (zfNat.{u} 2) tag)
    (hma : maBook ∈ M.carrier)
    (hmaf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) maBook)
    (hoca : ocaBook ∈ M.carrier)
    (hocaf : ZFSet.IsFunc (aleph2In M.carrier) (ocaInstances M.carrier) ocaBook) :
    ∃ (book : ZFSet.{u}) (hBookM : book ∈ M.carrier)
      (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ α ∈ aleph2In M.carrier, apply tag α = zfNat 0 → apply book α = apply maBook α) ∧
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier), apply tag α = zfNat 1 →
        ∀ p₁ ∈ fsDomain M.carrier α, ∀ τX ∈ ocaNamesX M.carrier, ∀ τB ∈ ocaNamesB M.carrier,
        apply ocaBook α = ZFSet.pair p₁ (ZFSet.pair τX τB) →
        (∀ k ∈ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
          ∀ t ∈ apply τX k, t ∈ fsDomain M.carrier α) →
        (∀ k ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}),
          ∀ t ∈ apply τB k, t ∈ fsDomain M.carrier α) →
        (∀ K : Set ZFSet.{u},
          ∀ (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K), p₁ ∈ K →
          let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
          let MK := (M.extend Pα hK).carrier
          let EX := ocaVal (ZFSet.prod (aleph1In M.carrier)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet Pα K)
          let B := ocaVal (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
            τB (genericSet Pα K)
          ∃ xEnum ∈ MK, ZFSet.IsFunc (aleph1In MK) (omegaFunsIn MK) xEnum ∧
            (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
              ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) ∧
            OCABasisSymm B ∧ ¬ OCASigmaK1HomIn MK (ran xEnum) B) →
        ∀ (G : Set ZFSet.{u})
          (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) G), p₁ ∈ G →
          let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)
          let MG := (M.extend P₂ hG).carrier
          let EX := ocaVal (ZFSet.prod (aleph1In M.carrier)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet P₂ G)
          let B := ocaVal (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
            τB (genericSet P₂ G)
          ∀ xEnum ∈ MG, ZFSet.IsFunc (aleph1In M.carrier) (omegaFunsIn MG) xEnum →
            (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
              ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) →
            ∃ H ∈ MG, H ⊆ ran xEnum ∧ ¬ IsCountableIn MG H ∧
              ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y := by
  have hαs {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
      fsDomain M.carrier α ⊆ fsDomain M.carrier (aleph2In M.carrier) := fun _ h ↦
    ((mem_fsDomain_iff_dom_subset (TransitiveModel.trans aleph2In_mem hα) aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ hα)).mp h).1
  obtain ⟨eFin, heM, heF, he0, heS⟩ := oca_book_eFin (M := M.carrier)
  obtain ⟨⟨enumPair, hpM, hpF, hpS⟩, -, -⟩ := oca_book_surjections hGCH
  obtain ⟨book, hBM, hBF, hB0, hB1⟩ :=
    exists_book heM heF hpM hpF hpS htag htagf hma hmaf hoca hocaf
  refine ⟨book, hBM, hBF, hB0, fun α hα ht p₁ hp₁ τX hτX τB hτB ho hXα hBα hall G hG hpG ↦ ?_⟩
  obtain ⟨gU₀, hgU₀, F₀, hF₀, hgood⟩ :=
    oca_stage_witness_exists M hGCH heM heF he0 heS hBM hBF hα hτX hτB hp₁ hall
  obtain ⟨gU, hgU, hgood⟩ :=
    hB1 α hα ht p₁ (hαs hα hp₁) τX hτX τB hτB ho hp₁ ⟨gU₀, hgU₀, F₀, hF₀, hgood⟩
  exact exists_homogeneous_of_goodPair M heM heF hBM hBF hα hτX hτB hp₁ hXα hBα hgU hgood hG hpG

end TopologyByExample.Forcing.OCAZFC
