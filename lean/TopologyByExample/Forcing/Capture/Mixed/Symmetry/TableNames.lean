/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.GoodBook
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Names

/-!
# Single preparation names for the horizontal and pattern tables

Using `maximal_principle` over `R = symPrep M.carrier κ hκ` (under `PowerBase M`),
we produce single `R`-names for:
1. the even anchor family `B_even`,
2. a good prediction book `f` satisfying `GoodBookIn`,
3. the resulting real iteration poset `(P_I, L_I)` at `κ`,
4. the token map, token set, and token-indexed anchor family `(tok, tokSet, tokB)`, and
5. the horizontal and pattern order tables `E_table` and `T_table`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PureDelta0 CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan CaptureJoint

variable {M : CTM.{u}}

/-! ### Single `R`-names for the horizontal chain data -/

/-- A single `R`-name for `B_even = relabelSet (inv eBG) (restrictFamily B_all (evenSet κ))`. -/
theorem exists_bEven_name {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hκ_lim : IsLimitOrdinal κ) :
    let R := symPrep M.carrier κ hκ
    ∃ B_e_name ∈ M.carrier, IsName R.P B_e_name ∧
      ∀ G (hG : IsGeneric R G),
        let G_prep := (prodInl (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
        ∀ {hκt : κ ∈ (M.extend (tokPoset M.carrier κ hκ)
            (split_symPrep_generic hG).2.1).carrier}
          (hGp : IsGeneric (prep hκt false) G_prep),
          val G B_e_name =
            Bij.relabelSet (Bij.inv (evenBijGraph κ))
              (restrictFamily (anchors hGp) (evenSet κ)) := by
  let R := symPrep M.carrier κ hκ
  obtain ⟨B_all, hBam, hBan, hBa⟩ := exists_bAll_name hκ
  let cκ := check R.one κ
  let ce := check R.one (evenBijGraph κ)
  let cω := check R.one ZFSet.omega
  have hcκm : cκ ∈ M.carrier := check_mem R.one_mem hκ
  have hebm : evenBijGraph κ ∈ M.carrier := (evenBij hκ hκ_lim.1).mem
  have hcem : ce ∈ M.carrier := check_mem R.one_mem hebm
  have hcωm : cω ∈ M.carrier := check_mem R.one_mem omega_mem
  have h1P := R.one_mem_P
  let ρ : ℕ → ZFSet.{u} := fun | 0 => B_all | 1 => cκ | 2 => ce | _ => cω
  have hρm : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | i <;> [exact hBam; exact hcκm; exact hcem; exact hcωm]
  have hρn : ∀ i, IsName R.P (ρ i) := fun i ↦ by
    rcases i with _ | _ | _ | i
    exacts [hBan, isName_check h1P κ, isName_check h1P (evenBijGraph κ), isName_check h1P _]
  -- Under `envCons s (envCons x (envCons B_e (val G ∘ ρ)))`:
  -- `0 = s, 1 = x, 2 = B_e, 3 = B_all, 4 = κ, 5 = eBG, 6 = ω`
  have hpb : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      η 1 ⊆ ZFSet.prod (η 4) (η 6) ∧
      (∀ z ∈ η 1, ∃ α ∈ η 4, ∃ y ∈ η 6, z = ZFSet.pair α y ∧
        ∃ β ∈ η 4, ZFSet.pair α β ∈ η 5 ∧ ZFSet.pair β y ∈ η 0) ∧
      (∀ α ∈ η 4, ∀ β ∈ η 4, ∀ y ∈ η 6,
        ZFSet.pair α β ∈ η 5 → ZFSet.pair β y ∈ η 0 → ZFSet.pair α y ∈ η 1) :=
    pf_isEvenPullback.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | 3 => 5 | _ => 6)
  obtain ⟨φ, hφ⟩ := PureFormula.all
    ((PureDelta0.mem 0 1).toPureFormula.iff
      (PureDelta0.bex 2 hpb).toPureFormula)
  obtain ⟨τ, hτm, hτn, hval⟩ := maximal_principle R φ hρm hρn fun G hG ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
    have hBaW : val G B_all ∈ W := ⟨B_all, hBam, hBan, rfl⟩
    have hκW : κ ∈ W := hMW hκ
    have heW : evenBijGraph κ ∈ W := hMW hebm
    have hωW : ZFSet.omega ∈ W := hMW omega_mem
    have hBa_sub : ∀ s ∈ val G B_all, s ⊆ ZFSet.prod κ ZFSet.omega := fun s hs ↦ by
      obtain ⟨a, q, hpG, hsa⟩ := (hBa G hG s).mp hs
      have hpa := (mem_prep.mp (ZFSet.pair_mem_prod.mp (hG.subset hpG)).1).2.1 hsa
      exact ((mem_assignments hκ).mp hpa).2.1
    let S_ev := ZFSet.sep (fun t ↦ ∃ s ∈ val G B_all,
      t = Bij.relabel (Bij.inv (evenBijGraph κ)) (restrict s (evenSet κ)))
      (powersetIn W (ZFSet.prod κ ZFSet.omega))
    have hSm : S_ev ∈ W := by
      have hpb1 := (PureDelta0.bex 1 (pf_isEvenPullback.reindex
        (fun | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | _ => 5))).toDefinable1 (M := W)
        [val G B_all, κ, evenBijGraph κ, ZFSet.omega] (fun z hz ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          exacts [hBaW, hκW, heW, hωW])
      have hsep : S_ev = ZFSet.sep (fun t ↦ ∃ s ∈ val G B_all,
          t ⊆ ZFSet.prod κ ZFSet.omega ∧
          (∀ z ∈ t, ∃ α ∈ κ, ∃ y ∈ ZFSet.omega, z = ZFSet.pair α y ∧
            ∃ β ∈ κ, ZFSet.pair α β ∈ evenBijGraph κ ∧ ZFSet.pair β y ∈ s) ∧
          (∀ α ∈ κ, ∀ β ∈ κ, ∀ y ∈ ZFSet.omega,
            ZFSet.pair α β ∈ evenBijGraph κ → ZFSet.pair β y ∈ s → ZFSet.pair α y ∈ t))
          (powersetIn W (ZFSet.prod κ ZFSet.omega)) := by
        ext t; rw [ZFSet.mem_sep, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun s ↦ and_congr_right fun hs ↦
          (isEvenPullback_iff hκ_lim (hBa_sub s hs)).symm
      rw [hsep]
      exact sep_mem_of_definable (hpb1.of_iff fun _ _ ↦ by
        simp only [envOfList, List.getD_cons_zero, List.getD_cons_succ,
          envCons_zero, envCons_succ, Function.comp_apply])
        (powersetIn_mem (prod_mem hκW hωW))
    refine ⟨S_ev, hSm, ?_⟩
    have harg : ∀ i, envCons S_ev (val G ∘ ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | _ | i
      · exact hSm
      · exact hBaW
      · change val G cκ ∈ W; rw [val_check hG.one_mem κ]; exact hκW
      · change val G ce ∈ W; rw [val_check hG.one_mem]; exact heW
      · change val G cω ∈ W; rw [val_check hG.one_mem]; exact hωW
    rw [hφ W trans _ harg]
    intro t ht
    simp only [envCons_zero, envCons_succ, Function.comp_apply]
    rw [show val G (ρ 0) = val G B_all from rfl,
      show val G (ρ 1) = κ from val_check hG.one_mem κ,
      show val G (ρ 2) = evenBijGraph κ from val_check hG.one_mem _,
      show val G (ρ 3) = ZFSet.omega from val_check hG.one_mem _]
    simp only [S_ev, ZFSet.mem_sep, mem_powersetIn (prod_mem hκW hωW)]
    constructor
    · rintro ⟨-, s, hs, heq⟩
      exact ⟨s, hs, (isEvenPullback_iff hκ_lim (hBa_sub s hs)).mpr heq⟩
    · rintro ⟨s, hs, hcond⟩
      exact ⟨⟨ht, hcond.1⟩, s, hs, (isEvenPullback_iff hκ_lim (hBa_sub s hs)).mp hcond⟩
  refine ⟨τ, hτm, hτn, fun G hG {hκt} hGp ↦ ?_⟩
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
  have hBaW : val G B_all ∈ W := ⟨B_all, hBam, hBan, rfl⟩
  have hτW : val G τ ∈ W := ⟨τ, hτm, hτn, rfl⟩
  have hκW : κ ∈ W := hMW hκ
  have heW : evenBijGraph κ ∈ W := hMW hebm
  have hωW : ZFSet.omega ∈ W := hMW omega_mem
  have harg : ∀ i, envCons (val G τ) (val G ∘ ρ) i ∈ W := fun i ↦ by
    rcases i with _ | _ | _ | _ | i
    · exact hτW
    · exact hBaW
    · change val G cκ ∈ W; rw [val_check hG.one_mem κ]; exact hκW
    · change val G ce ∈ W; rw [val_check hG.one_mem]; exact heW
    · change val G cω ∈ W; rw [val_check hG.one_mem]; exact hωW
  have hreal := (hφ W trans _ harg).mp (hval G hG)
  have hBa_eq (s : ZFSet.{u}) : s ∈ val G B_all ↔ s ∈ anchors hGp := by
    rw [hBa G hG s, mem_anchors]
    obtain ⟨-, hGt, hsp⟩ := split_symPrep_generic hG
    constructor
    · rintro ⟨a, q, hpG, hsa⟩
      exact ⟨a, ((hsp a q).mp hpG).1, hsa⟩
    · rintro ⟨a, ha, hsa⟩
      exact ⟨a, (tokPoset M.carrier κ hκ).one, (hsp a _).mpr ⟨ha, hGt.one_mem⟩, hsa⟩
  ext t
  rw [Bij.mem_relabelSet]
  have hmem_t (ht : t ∈ W) : t ∈ val G τ ↔ ∃ s ∈ val G B_all,
      t = Bij.relabel (Bij.inv (evenBijGraph κ)) (restrict s (evenSet κ)) := by
    have h1 := hreal t ht
    simp only [envCons_zero, envCons_succ, Function.comp_apply] at h1
    rw [show val G (ρ 0) = val G B_all from rfl,
      show val G (ρ 1) = κ from val_check hG.one_mem κ,
      show val G (ρ 2) = evenBijGraph κ from val_check hG.one_mem _,
      show val G (ρ 3) = ZFSet.omega from val_check hG.one_mem _] at h1
    refine h1.trans (exists_congr fun s ↦ and_congr_right fun hs ↦ ?_)
    obtain ⟨a, q, hpG, hsa⟩ := (hBa G hG s).mp hs
    exact isEvenPullback_iff hκ_lim ((mem_assignments hκ).mp
      ((mem_prep.mp (ZFSet.pair_mem_prod.mp (hG.subset hpG)).1).2.1 hsa)).2.1
  constructor
  · intro ht
    obtain ⟨s, hs, rfl⟩ := (hmem_t (TransitiveModel.trans hτW ht)).mp ht
    exact ⟨restrict s (evenSet κ), mem_restrictFamily.mpr ⟨s, (hBa_eq s).mp hs, rfl⟩, rfl⟩
  · rintro ⟨s', hs', rfl⟩
    obtain ⟨s, hs, rfl⟩ := mem_restrictFamily.mp hs'
    have hsB := (hBa_eq s).mpr hs
    have heB : Bij W κ (evenSet κ) (evenBijGraph κ) := evenBij hκW hκ_lim.1
    have htW : Bij.relabel (Bij.inv (evenBijGraph κ)) (restrict s (evenSet κ)) ∈ W :=
      heB.symm.relabel_mem (restrict_mem (TransitiveModel.trans hBaW hsB) (evenSet_mem hκW))
    exact (hmem_t htW).mpr ⟨s, hsB, rfl⟩

/-- A single `R`-name `f_name` satisfying `GoodBookIn M[G] (val G f_name) (val G B_e_name) κ`
in every `symPrep`-generic extension of a `PowerBase M` ground model. -/
theorem exists_goodBook_name (hP : PowerBase M)
    {B_e_name : ZFSet.{u}}
    (hBem : B_e_name ∈ M.carrier)
    (hBen : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P B_e_name)
    (hBe_eq : ∀ G (hG : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      let κ := aleph2In M.carrier
      let G_prep := (prodInl (prep (aleph2In_mem (M := M.carrier)) false)
        (tokPoset M.carrier κ aleph2In_mem)).preimage G
      ∀ {hκt : κ ∈ (M.extend (tokPoset M.carrier κ aleph2In_mem)
          (split_symPrep_generic hG).2.1).carrier}
        (hGp : IsGeneric (prep hκt false) G_prep),
        val G B_e_name =
          Bij.relabelSet (Bij.inv (evenBijGraph κ))
            (restrictFamily (anchors hGp) (evenSet κ))) :
    let κ := aleph2In M.carrier
    let R := symPrep M.carrier κ aleph2In_mem
    ∃ f_name ∈ M.carrier, IsName R.P f_name ∧
      ∀ G (hG : IsGeneric R G),
        GoodBookIn (M.extend R hG).carrier (val G f_name) (val G B_e_name) κ := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let R := symPrep M.carrier κ hκ
  obtain ⟨ψ, hψ⟩ := exists_goodBook_formula.{u}
  let cκ := check R.one κ
  have hcκm : cκ ∈ M.carrier := check_mem R.one_mem hκ
  let ρ : ℕ → ZFSet.{u} := fun | 0 => B_e_name | 1 => cκ | _ => ∅
  have hρm : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | i <;> [exact hBem; exact hcκm; exact empty_mem M.carrier]
  have hρn : ∀ i, IsName R.P (ρ i) := fun i ↦ by
    rcases i with _ | _ | i
    exacts [hBen, isName_check R.one_mem_P κ, isName_empty R.P]
  have hρ_eq {G : Set ZFSet.{u}} (hG : IsGeneric R G) (x : ZFSet.{u}) :
      envCons x (val G ∘ ρ) =
        envCons x (envCons (val G B_e_name) (envCons κ (fun _ ↦ ∅))) := by
    funext i
    rcases i with _ | _ | _ | i
    · rfl
    · rfl
    · exact val_check hG.one_mem κ
    · exact val_empty G
  obtain ⟨f_name, hfm, hfn, hval⟩ := maximal_principle R ψ hρm hρn fun G hG ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    obtain ⟨hGt, hGp, d, hdκ, hdB, -, -, -, hprof⟩ := exists_good_book_for_generic hP hG
    have hBe_val : val G B_e_name = d.C.B := by
      have h1 := hBe_eq G hG hGp
      rw [d.C_B, hdκ, hdB]
      exact h1
    have hκδ : d.κ ∈ d.δ := ZFSet.mem_insert d.κ d.κ
    have hI_ccc : HasCCC W (d.realIter hκδ).poset := hor_left_ccc (d.hor_ccc hκδ)
    have hgb : GoodBookIn W d.f d.C.B d.κ := by
      have hhelper : ∀ (C : Plan W false) {κ' : ZFSet.{u}} (hκ' : C.κ = κ')
          (I : C.Iter d.f κ')
          (hccc : HasCCC W I.poset)
          (hp : ∀ H, ∀ hH : IsGeneric I.poset H,
            HorProfile ((M.extend R hG).extend I.poset hH).carrier),
          GoodBookIn W d.f C.B κ' := by
        intro C κ' hκ' I hccc hp
        cases C with | mk cκ cB cS cho =>
        subst hκ'
        exact exists_goodBookIn_of_horProfile I hccc hp
      exact hhelper d.C d.C_len (d.realIter hκδ) hI_ccc hprof
    rw [hdκ, ← hBe_val] at hgb
    have hBeW : val G B_e_name ∈ W := ⟨B_e_name, hBem, hBen, rfl⟩
    have hκW : κ ∈ W := subset_genericExtension R hG.one_mem hκ
    refine ⟨d.f, d.I.book, ?_⟩
    rw [hρ_eq hG d.f]
    exact (hψ W d.I.book hBeW hκW).mpr hgb
  refine ⟨f_name, hfm, hfn, fun G hG ↦ ?_⟩
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  have hv := hval G hG
  rw [hρ_eq hG (val G f_name)] at hv
  have hBeW : val G B_e_name ∈ W := ⟨B_e_name, hBem, hBen, rfl⟩
  have hκW : κ ∈ W := subset_genericExtension R hG.one_mem hκ
  have hfW : val G f_name ∈ W := ⟨f_name, hfm, hfn, rfl⟩
  exact (hψ W hfW hBeW hκW).mp hv

/-- The `Add(ω₁, κ)` sub-extension sits inside the `symPrep` extension. -/
private theorem tok_subW {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (symPrep M.carrier κ hκ) G) :
    (M.extend (tokPoset M.carrier κ hκ) (split_symPrep_generic hG).2.1).carrier ⊆
      (M.extend (symPrep M.carrier κ hκ) hG).carrier := by
  let R := symPrep M.carrier κ hκ
  obtain ⟨-, hGt, hsp⟩ := split_symPrep_generic hG
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
  have hGset := genericSet_mem_genericExtension R hG.toIsFilter
  have hGt_in_W : genericSet (tokPoset M.carrier κ hκ)
      ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) ∈ W := by
    have hP₂ := (tokPoset M.carrier κ hκ).P_mem
    have hsep : genericSet (tokPoset M.carrier κ hκ)
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) =
        ZFSet.sep (fun q ↦ ∃ p ∈ genericSet R G, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ q' ∈ v,
          p = ZFSet.pair a q' ∧ q' = q) (tokPoset M.carrier κ hκ).P := by
      ext q; rw [mem_genericSet hGt.subset, ZFSet.mem_sep]
      constructor
      · intro hq
        have hqP := hGt.subset hq
        have hpG : ZFSet.pair (prep hκ false).one q ∈ G :=
          (hsp _ q).mpr ⟨(split_symPrep_generic hG).1.one_mem, hq⟩
        exact ⟨hqP, ZFSet.pair (prep hκ false).one q, (mem_genericSet hG.subset).mpr hpG,
          {(prep hκ false).one}, ZFSet.mem_insert _ _,
          (prep hκ false).one, ZFSet.mem_singleton.mpr rfl,
          {(prep hκ false).one, q}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
          q, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, rfl⟩
      · rintro ⟨-, p, hp, _, -, a, -, _, -, q', -, rfl, rfl⟩
        exact ((hsp a q').mp ((mem_genericSet hG.subset).mp hp)).2
    rw [hsep]
    have hd := (bex 1 (bex 0 (bex 0 (bex 2 (bex 0
      ((isPair 2 0 4).and (PureDelta0.eq 0 5))))))).toDefinable1 (M := W)
      [genericSet R G] (fun _ hz ↦ by simp only [List.mem_singleton] at hz; subst hz; exact hGset)
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ by
      simp only [envOfList, List.getD_cons_zero, envCons_zero, envCons_succ]) (hMW hP₂)
  exact genericExtension_subset_of_mem _ hGt.subset hMW hGt_in_W

/-- Single `R`-name for the token bijection graph `tokGraph`. -/
theorem exists_tok_name {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) :
    let R := symPrep M.carrier κ hκ
    ∃ tok_name ∈ M.carrier, IsName R.P tok_name ∧
      ∀ G (_hG : IsGeneric R G),
        val G tok_name = tokGraph M.carrier κ
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) := by
  let R := symPrep M.carrier κ hκ
  let G_name := canonicalName R
  let cκ := check R.one κ
  let ca1 := check R.one (aleph1In M.carrier)
  let c1 := check R.one (zfNat 1)
  have hGm := canonicalName_mem R
  have hGn := canonicalName_isName R
  have hcκm := check_mem R.one_mem hκ
  have hca1m := check_mem R.one_mem (aleph1In_mem (M := M.carrier))
  have hc1m := check_mem R.one_mem
    (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega 1))
  have h1P := R.one_mem_P
  let ρ₁ : ℕ → ZFSet.{u} := fun | 0 => G_name | 1 => cκ | 2 => ca1 | _ => c1
  have hρ₁m : ∀ i, ρ₁ i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | i <;> [exact hGm; exact hcκm; exact hca1m; exact hc1m]
  have hρ₁n : ∀ i, IsName R.P (ρ₁ i) := fun i ↦ by
    rcases i with _ | _ | _ | i
    exacts [hGn, isName_check h1P κ, isName_check h1P _, isName_check h1P _]
  have htok_bit_eq {G : Set ZFSet.{u}} (hG : IsGeneric R G) {ξ t : ZFSet.{u}} :
      (t ⊆ aleph1In M.carrier ∧ ∀ γ ∈ aleph1In M.carrier,
        γ ∈ t ↔ ∃ a q, ZFSet.pair a q ∈ G ∧ ZFSet.pair (ZFSet.pair ξ γ) (zfNat 1) ∈ q) ↔
      t = tokVal M.carrier ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) ξ := by
    obtain ⟨hGp, -, hsp⟩ := split_symPrep_generic hG
    constructor
    · rintro ⟨hsub, hiff⟩
      ext γ; rw [mem_tokVal]
      constructor
      · intro hγ
        have ha := hsub hγ
        obtain ⟨a, q, hpG, hbit⟩ := (hiff γ ha).mp hγ
        exact ⟨ha, q, ((hsp a q).mp hpG).2, hbit⟩
      · rintro ⟨ha, q, hq, hbit⟩
        exact (hiff γ ha).mpr ⟨(prep hκ false).one, q, (hsp _ q).mpr ⟨hGp.one_mem, hq⟩, hbit⟩
    · rintro rfl
      refine ⟨fun γ hγ ↦ (mem_tokVal.mp hγ).1, fun γ ha ↦ ?_⟩
      rw [mem_tokVal, and_iff_right ha]
      constructor
      · rintro ⟨q, hq, hbit⟩
        exact ⟨(prep hκ false).one, q, (hsp _ q).mpr ⟨hGp.one_mem, hq⟩, hbit⟩
      · rintro ⟨a, q, hpG, hbit⟩
        exact ⟨q, ((hsp a q).mp hpG).2, hbit⟩
  let htok_inner : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      ∀ γ ∈ η 6, (γ ∈ η 0 ↔
        ∃ p ∈ η 4, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ q ∈ v, p = ZFSet.pair a q ∧
          ∃ w ∈ q, ∃ u' ∈ w, ∃ c ∈ u', ∃ v' ∈ w, ∃ d ∈ v',
            w = ZFSet.pair c d ∧ c = ZFSet.pair (η 1) γ ∧ d = η 7) :=
    PureDelta0.ball 6 ((PureDelta0.mem 0 1).iff (pf_hasTokenBit 5 2 0 8))
  obtain ⟨φt, hφt⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureFormula.bex 3 (PureFormula.ex
      ((PureDelta0.isPair 1 0 2).toPureFormula.and
        ((PureDelta0.subset 0 6).toPureFormula.and htok_inner.toPureFormula)))))
  obtain ⟨tok_name, htnm, htnn, htval⟩ := maximal_principle R φt hρ₁m hρ₁n fun G hG ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
    have hGset := genericSet_mem_genericExtension R hG.toIsFilter
    have htg : tokGraph M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) ∈ W :=
      tok_subW hκ hG (tokGraph_bij (split_symPrep_generic hG).2.1).mem
    refine ⟨_, htg, ?_⟩
    have harg : ∀ i, envCons (tokGraph M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) (val G ∘ ρ₁) i ∈ W :=
      fun i ↦ by
        rcases i with _ | _ | _ | _ | i
        · exact htg
        · change val G G_name ∈ W; rw [val_canonicalName hG]; exact hGset
        · change val G cκ ∈ W; rw [val_check hG.one_mem κ]; exact hMW hκ
        · change val G ca1 ∈ W; rw [val_check hG.one_mem]; exact hMW aleph1In_mem
        · change val G c1 ∈ W; rw [val_check hG.one_mem]
          exact hMW (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
    rw [hφt W trans _ harg]
    intro z _
    simp only [envCons_zero, envCons_succ, Function.comp_apply, hasTokenBit_iff]
    rw [show val G (ρ₁ 0) = genericSet R G from val_canonicalName hG,
      show val G (ρ₁ 1) = κ from val_check hG.one_mem κ,
      show val G (ρ₁ 2) = aleph1In M.carrier from val_check hG.one_mem _,
      show val G (ρ₁ 3) = zfNat 1 from val_check hG.one_mem _]
    simp only [mem_genericSet hG.subset]
    constructor
    · intro hz
      obtain ⟨α, t, rfl⟩ : ∃ α t, z = ZFSet.pair α t := by
        have hp := (tokGraph_bij (split_symPrep_generic hG).2.1).inj.1.1 hz
        obtain ⟨α, -, t, -, he⟩ := ZFSet.mem_prod.mp hp
        exact ⟨α, t, he⟩
      obtain ⟨hα, rfl⟩ := pair_mem_tokGraph.mp hz
      exact ⟨α, hα, _, tok_subW hκ hG (tokVal_mem (split_symPrep_generic hG).2.1 hα),
        rfl, (htok_bit_eq hG).mpr rfl⟩
    · rintro ⟨α, hα, t, -, rfl, hbit⟩
      exact pair_mem_tokGraph.mpr ⟨hα, (htok_bit_eq hG).mp hbit⟩
  refine ⟨tok_name, htnm, htnn, fun G hG ↦ ?_⟩
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
  have hGset := genericSet_mem_genericExtension R hG.toIsFilter
  have htv : val G tok_name ∈ W := ⟨tok_name, htnm, htnn, rfl⟩
  have htg : tokGraph M.carrier κ
      ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) ∈ W :=
    tok_subW hκ hG (tokGraph_bij (split_symPrep_generic hG).2.1).mem
  have harg : ∀ i, envCons (val G tok_name) (val G ∘ ρ₁) i ∈ W := fun i ↦ by
    rcases i with _ | _ | _ | _ | i
    · exact htv
    · change val G G_name ∈ W; rw [val_canonicalName hG]; exact hGset
    · change val G cκ ∈ W; rw [val_check hG.one_mem κ]; exact hMW hκ
    · change val G ca1 ∈ W; rw [val_check hG.one_mem]; exact hMW aleph1In_mem
    · change val G c1 ∈ W; rw [val_check hG.one_mem]
      exact hMW (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
  have hreal := (hφt W trans _ harg).mp (htval G hG)
  ext z
  by_cases hz : z ∈ W
  · have h1 := hreal z hz
    simp only [envCons_zero, envCons_succ, Function.comp_apply, hasTokenBit_iff] at h1
    rw [show val G (ρ₁ 0) = genericSet R G from val_canonicalName hG,
      show val G (ρ₁ 1) = κ from val_check hG.one_mem κ,
      show val G (ρ₁ 2) = aleph1In M.carrier from val_check hG.one_mem _,
      show val G (ρ₁ 3) = zfNat 1 from val_check hG.one_mem _] at h1
    rw [h1]
    constructor
    · rintro ⟨α, hα, t, -, rfl, hsub, hbit⟩
      refine pair_mem_tokGraph.mpr ⟨hα, (htok_bit_eq hG).mp ⟨hsub, fun γ hγ ↦ ?_⟩⟩
      exact (hbit γ hγ).trans (exists_congr fun a ↦ exists_congr fun q ↦
        and_congr_left fun _ ↦ mem_genericSet hG.subset)
    · intro hzt
      have hp := (tokGraph_bij (split_symPrep_generic hG).2.1).inj.1.1 hzt
      obtain ⟨α, -, t, -, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hα, rfl⟩ := pair_mem_tokGraph.mp hzt
      obtain ⟨hsub, hbit⟩ := (htok_bit_eq hG).mpr rfl
      refine ⟨α, hα, _, tok_subW hκ hG (tokVal_mem (split_symPrep_generic hG).2.1 hα),
        rfl, hsub, fun γ hγ ↦ ?_⟩
      exact (hbit γ hγ).trans (exists_congr fun a ↦ exists_congr fun q ↦
        and_congr_left fun _ ↦ (mem_genericSet hG.subset).symm)
  · exact ⟨fun h ↦ (hz (TransitiveModel.trans htv h)).elim,
      fun h ↦ (hz (TransitiveModel.trans htg h)).elim⟩

/-- Single `R`-name for the token set `tokSetOf`. -/
theorem exists_tokSet_name {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    {tok_name : ZFSet.{u}} (htnm : tok_name ∈ M.carrier)
    (htnn : IsName (symPrep M.carrier κ hκ).P tok_name)
    (htok_eq : ∀ G (_hG : IsGeneric (symPrep M.carrier κ hκ) G),
      val G tok_name = tokGraph M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) :
    let R := symPrep M.carrier κ hκ
    ∃ tokSet_name ∈ M.carrier, IsName R.P tokSet_name ∧
      ∀ G (_hG : IsGeneric R G),
        val G tokSet_name = tokSetOf M.carrier κ
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) := by
  let R := symPrep M.carrier κ hκ
  let cκ := check R.one κ
  have hcκm := check_mem R.one_mem hκ
  obtain ⟨φs, hφs⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 3)).toPureFormula)
  let ρ₂ : ℕ → ZFSet.{u} := fun | 0 => tok_name | _ => cκ
  have hρ₂m : ∀ i, ρ₂ i ∈ M.carrier := fun i ↦ by cases i <;> [exact htnm; exact hcκm]
  have hρ₂n : ∀ i, IsName R.P (ρ₂ i) := fun i ↦ by
    cases i <;> [exact htnn; exact isName_check R.one_mem_P κ]
  obtain ⟨tokSet_name, htsm, htsn, htsval⟩ := maximal_principle R φs hρ₂m hρ₂n fun G hG ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    have hGt := (split_symPrep_generic hG).2.1
    have htg_bij := bij_lift (tok_subW hκ hG) (tokGraph_bij hGt)
    have htsW : tokSetOf M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) ∈ W := by
      have heq : tokSetOf M.carrier κ
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) =
          ran (tokGraph M.carrier κ
            ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) := by
        ext t; rw [mem_tokSetOf, mem_ran]
        constructor
        · rintro ⟨ξ, hξ, rfl⟩; exact ⟨ξ, pair_mem_tokGraph.mpr ⟨hξ, rfl⟩⟩
        · rintro ⟨ξ, hξ⟩; exact ⟨ξ, (pair_mem_tokGraph.mp hξ).1, (pair_mem_tokGraph.mp hξ).2⟩
      rw [heq]; exact ran_mem htg_bij.mem
    refine ⟨_, htsW, ?_⟩
    have harg : ∀ i, envCons (tokSetOf M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) (val G ∘ ρ₂) i ∈ W :=
      fun i ↦ by
        rcases i with _ | _ | i
        · exact htsW
        · change val G tok_name ∈ W; rw [htok_eq G hG]; exact htg_bij.mem
        · change val G cκ ∈ W; rw [val_check hG.one_mem κ]
          exact subset_genericExtension R hG.one_mem hκ
    rw [hφs W trans _ harg]
    intro t _
    simp only [envCons_zero, envCons_succ, Function.comp_apply]
    rw [show val G (ρ₂ 0) = tokGraph M.carrier κ
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) from htok_eq G hG,
      show val G (ρ₂ 1) = κ from val_check hG.one_mem κ, mem_tokSetOf]
    exact exists_congr fun α ↦ by
      rw [pair_mem_tokGraph]
      exact ⟨fun ⟨hα, he⟩ ↦ ⟨hα, hα, he⟩, fun ⟨hα, _, he⟩ ↦ ⟨hα, he⟩⟩
  refine ⟨tokSet_name, htsm, htsn, fun G hG ↦ ?_⟩
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  have hGt := (split_symPrep_generic hG).2.1
  have htg_bij := bij_lift (tok_subW hκ hG) (tokGraph_bij hGt)
  have htsv : val G tokSet_name ∈ W := ⟨tokSet_name, htsm, htsn, rfl⟩
  have htsW : tokSetOf M.carrier κ
      ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) ∈ W := by
    have heq : tokSetOf M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) =
        ran (tokGraph M.carrier κ
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) := by
      ext t; rw [mem_tokSetOf, mem_ran]
      constructor
      · rintro ⟨ξ, hξ, rfl⟩; exact ⟨ξ, pair_mem_tokGraph.mpr ⟨hξ, rfl⟩⟩
      · rintro ⟨ξ, hξ⟩; exact ⟨ξ, (pair_mem_tokGraph.mp hξ).1, (pair_mem_tokGraph.mp hξ).2⟩
    rw [heq]; exact ran_mem htg_bij.mem
  have harg : ∀ i, envCons (val G tokSet_name) (val G ∘ ρ₂) i ∈ W := fun i ↦ by
    rcases i with _ | _ | i
    · exact htsv
    · change val G tok_name ∈ W; rw [htok_eq G hG]; exact htg_bij.mem
    · change val G cκ ∈ W; rw [val_check hG.one_mem κ]
      exact subset_genericExtension R hG.one_mem hκ
  have hreal := (hφs W trans _ harg).mp (htsval G hG)
  ext t
  by_cases ht : t ∈ W
  · have h1 := hreal t ht
    simp only [envCons_zero, envCons_succ, Function.comp_apply] at h1
    rw [show val G (ρ₂ 0) = tokGraph M.carrier κ
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) from htok_eq G hG,
      show val G (ρ₂ 1) = κ from val_check hG.one_mem κ] at h1
    rw [h1, mem_tokSetOf]
    exact exists_congr fun α ↦ by
      rw [pair_mem_tokGraph]
      exact ⟨fun ⟨hα, _, he⟩ ↦ ⟨hα, he⟩, fun ⟨hα, he⟩ ↦ ⟨hα, hα, he⟩⟩
  · exact ⟨fun h ↦ (ht (TransitiveModel.trans htsv h)).elim,
      fun h ↦ (ht (TransitiveModel.trans htsW h)).elim⟩

/-- Single `R`-name for the token-indexed anchor family `relabelSet tok B_all`. -/
theorem exists_tokB_name {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    {tok_name tokSet_name : ZFSet.{u}}
    (htnm : tok_name ∈ M.carrier) (htnn : IsName (symPrep M.carrier κ hκ).P tok_name)
    (htsm : tokSet_name ∈ M.carrier) (htsn : IsName (symPrep M.carrier κ hκ).P tokSet_name)
    (htok_eq : ∀ G (_hG : IsGeneric (symPrep M.carrier κ hκ) G),
      val G tok_name = tokGraph M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G))
    (hts_eq : ∀ G (_hG : IsGeneric (symPrep M.carrier κ hκ) G),
      val G tokSet_name = tokSetOf M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) :
    let R := symPrep M.carrier κ hκ
    ∃ tokB_name ∈ M.carrier, IsName R.P tokB_name ∧
      ∀ G (_hG : IsGeneric R G),
        val G tokB_name =
          Bij.relabelSet (tokGraph M.carrier κ
            ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G))
            (ZFSet.sep (fun s ↦ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a)
              (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (genericSet R G))))) := by
  let R := symPrep M.carrier κ hκ
  let cκ := check R.one κ
  let cω := check R.one ZFSet.omega
  have hcκm := check_mem R.one_mem hκ
  have hcωm := check_mem R.one_mem omega_mem
  have h1P := R.one_mem_P
  obtain ⟨B_all, hBam, hBan, hBa⟩ := exists_bAll_name hκ
  let ρ₃ : ℕ → ZFSet.{u} := fun
    | 0 => B_all | 1 => tok_name | 2 => cκ | 3 => tokSet_name | _ => cω
  have hρ₃m : ∀ i, ρ₃ i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | i
    exacts [hBam, htnm, hcκm, htsm, hcωm]
  have hρ₃n : ∀ i, IsName R.P (ρ₃ i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | i
    exacts [hBan, htnn, isName_check h1P κ, htsn, isName_check h1P _]
  obtain ⟨φb, hφb⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureDelta0.bex 2 (pf_isRelabel 1 0 4 5 6 7)).toPureFormula)
  obtain ⟨tokB_name, htbnm, htbnn, htbval⟩ := maximal_principle R φb hρ₃m hρ₃n fun G hG ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    let G_tok := (prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
    have hGt := (split_symPrep_generic hG).2.1
    have htg_bij := bij_lift (tok_subW hκ hG) (tokGraph_bij hGt)
    have hBaW : val G B_all ∈ W := ⟨B_all, hBam, hBan, rfl⟩
    have htbW : Bij.relabelSet (tokGraph M.carrier κ G_tok) (val G B_all) ∈ W := by
      obtain ⟨S, hSm, hSiff⟩ := replacement_of_definable htg_bij.definable_relabel hBaW
        fun s hs ↦ ⟨Bij.relabel (tokGraph M.carrier κ G_tok) s,
          ⟨htg_bij.relabel_mem (TransitiveModel.trans hBaW hs), rfl⟩, fun _ h ↦ h.2⟩
      have heq : Bij.relabelSet (tokGraph M.carrier κ G_tok) (val G B_all) = S := by
        ext t; rw [Bij.mem_relabelSet, hSiff]
        exact ⟨fun ⟨s, hs, he⟩ ↦ ⟨he ▸ htg_bij.relabel_mem (TransitiveModel.trans hBaW hs),
            s, hs, he.symm⟩, fun ⟨_, s, hs, he⟩ ↦ ⟨s, hs, he.symm⟩⟩
      rwa [heq]
    have hBa_sub : ∀ s ∈ val G B_all, s ⊆ ZFSet.prod κ ZFSet.omega := fun s hs ↦ by
      obtain ⟨a, q, hpG, hsa⟩ := (hBa G hG s).mp hs
      exact ((mem_assignments hκ).mp
        ((mem_prep.mp (ZFSet.pair_mem_prod.mp (hG.subset hpG)).1).2.1 hsa)).2.1
    refine ⟨_, htbW, ?_⟩
    have harg : ∀ i, envCons (Bij.relabelSet (tokGraph M.carrier κ G_tok) (val G B_all))
        (val G ∘ ρ₃) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | i
      · exact htbW
      · exact hBaW
      · change val G tok_name ∈ W; rw [htok_eq G hG]; exact htg_bij.mem
      · change val G cκ ∈ W; rw [val_check hG.one_mem κ]
        exact subset_genericExtension R hG.one_mem hκ
      · change val G tokSet_name ∈ W; rw [hts_eq G hG]
        have heq : tokSetOf M.carrier κ G_tok = ran (tokGraph M.carrier κ G_tok) := by
          ext t; rw [mem_tokSetOf, mem_ran]
          constructor
          · rintro ⟨ξ, hξ, rfl⟩; exact ⟨ξ, pair_mem_tokGraph.mpr ⟨hξ, rfl⟩⟩
          · rintro ⟨ξ, hξ⟩; exact ⟨ξ, (pair_mem_tokGraph.mp hξ).1, (pair_mem_tokGraph.mp hξ).2⟩
        rw [heq]; exact ran_mem htg_bij.mem
      · change val G cω ∈ W; rw [val_check hG.one_mem]
        exact subset_genericExtension R hG.one_mem omega_mem
    rw [hφb W trans _ harg]
    intro t _
    simp only [envCons_zero, envCons_succ, Function.comp_apply]
    rw [show val G (ρ₃ 0) = val G B_all from rfl,
      show val G (ρ₃ 1) = tokGraph M.carrier κ G_tok from htok_eq G hG,
      show val G (ρ₃ 2) = κ from val_check hG.one_mem κ,
      show val G (ρ₃ 3) = tokSetOf M.carrier κ G_tok from hts_eq G hG,
      show val G (ρ₃ 4) = ZFSet.omega from val_check hG.one_mem _,
      Bij.mem_relabelSet]
    exact exists_congr fun s ↦ and_congr_right fun hs ↦ by
      rw [isRelabel_iff htg_bij (hBa_sub s hs)]
      exact eq_comm
  refine ⟨tokB_name, htbnm, htbnn, fun G hG ↦ ?_⟩
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  let G_tok := (prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G
  have hGt := (split_symPrep_generic hG).2.1
  have htg_bij := bij_lift (tok_subW hκ hG) (tokGraph_bij hGt)
  have hBaW : val G B_all ∈ W := ⟨B_all, hBam, hBan, rfl⟩
  have htbv : val G tokB_name ∈ W := ⟨tokB_name, htbnm, htbnn, rfl⟩
  have hBa_eq : val G B_all = ZFSet.sep (fun s ↦ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a)
      (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (genericSet R G)))) := by
    ext s; rw [hBa G hG s, ZFSet.mem_sep]
    refine ⟨fun ⟨a, q, hpG, hsa⟩ ↦ ⟨?_, a, q, hpG, hsa⟩, And.right⟩
    exact ZFSet.mem_sUnion.mpr ⟨a, ZFSet.mem_sUnion.mpr ⟨{a},
      ZFSet.mem_sUnion.mpr ⟨ZFSet.pair a q, (mem_genericSet hG.subset).mpr hpG,
        ZFSet.mem_insert _ _⟩, ZFSet.mem_singleton.mpr rfl⟩, hsa⟩
  have htbW : Bij.relabelSet (tokGraph M.carrier κ G_tok) (val G B_all) ∈ W := by
    obtain ⟨S, hSm, hSiff⟩ := replacement_of_definable htg_bij.definable_relabel hBaW
      fun s hs ↦ ⟨Bij.relabel (tokGraph M.carrier κ G_tok) s,
        ⟨htg_bij.relabel_mem (TransitiveModel.trans hBaW hs), rfl⟩, fun _ h ↦ h.2⟩
    have heq : Bij.relabelSet (tokGraph M.carrier κ G_tok) (val G B_all) = S := by
      ext t; rw [Bij.mem_relabelSet, hSiff]
      exact ⟨fun ⟨s, hs, he⟩ ↦ ⟨he ▸ htg_bij.relabel_mem (TransitiveModel.trans hBaW hs),
          s, hs, he.symm⟩, fun ⟨_, s, hs, he⟩ ↦ ⟨s, hs, he.symm⟩⟩
    rwa [heq]
  have hBa_sub : ∀ s ∈ val G B_all, s ⊆ ZFSet.prod κ ZFSet.omega := fun s hs ↦ by
    obtain ⟨a, q, hpG, hsa⟩ := (hBa G hG s).mp hs
    exact ((mem_assignments hκ).mp
      ((mem_prep.mp (ZFSet.pair_mem_prod.mp (hG.subset hpG)).1).2.1 hsa)).2.1
  have harg : ∀ i, envCons (val G tokB_name) (val G ∘ ρ₃) i ∈ W := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | i
    · exact htbv
    · exact hBaW
    · change val G tok_name ∈ W; rw [htok_eq G hG]; exact htg_bij.mem
    · change val G cκ ∈ W; rw [val_check hG.one_mem κ]
      exact subset_genericExtension R hG.one_mem hκ
    · change val G tokSet_name ∈ W; rw [hts_eq G hG]
      have heq : tokSetOf M.carrier κ G_tok = ran (tokGraph M.carrier κ G_tok) := by
        ext t; rw [mem_tokSetOf, mem_ran]
        constructor
        · rintro ⟨ξ, hξ, rfl⟩; exact ⟨ξ, pair_mem_tokGraph.mpr ⟨hξ, rfl⟩⟩
        · rintro ⟨ξ, hξ⟩; exact ⟨ξ, (pair_mem_tokGraph.mp hξ).1, (pair_mem_tokGraph.mp hξ).2⟩
      rw [heq]; exact ran_mem htg_bij.mem
    · change val G cω ∈ W; rw [val_check hG.one_mem]
      exact subset_genericExtension R hG.one_mem omega_mem
  have hreal := (hφb W trans _ harg).mp (htbval G hG)
  rw [← hBa_eq]
  ext t
  by_cases ht : t ∈ W
  · have h1 := hreal t ht
    simp only [envCons_zero, envCons_succ, Function.comp_apply] at h1
    rw [show val G (ρ₃ 0) = val G B_all from rfl,
      show val G (ρ₃ 1) = tokGraph M.carrier κ G_tok from htok_eq G hG,
      show val G (ρ₃ 2) = κ from val_check hG.one_mem κ,
      show val G (ρ₃ 3) = tokSetOf M.carrier κ G_tok from hts_eq G hG,
      show val G (ρ₃ 4) = ZFSet.omega from val_check hG.one_mem _] at h1
    rw [h1, Bij.mem_relabelSet]
    exact exists_congr fun s ↦ and_congr_right fun hs ↦ by
      rw [isRelabel_iff htg_bij (hBa_sub s hs)]
      exact eq_comm
  · exact ⟨fun h ↦ (ht (TransitiveModel.trans htbv h)).elim,
      fun h ↦ (ht (TransitiveModel.trans htbW h)).elim⟩

end TopologyByExample.Forcing.CaptureSymmetry
