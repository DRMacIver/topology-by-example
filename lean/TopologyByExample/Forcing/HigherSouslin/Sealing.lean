/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# Sealing maximal antichains

Let GCH hold in the ground model and let `κ` be regular and uncountable. Let `p₀` force that `τ`
names a maximal antichain of the generic tree. Then below `p₀` the conditions are dense in which
every node of the top level extends a node forced into the antichain.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-- Suppose that the value of `τ` for `G` is a set of nodes of the generic tree such that every node
is comparable with one of them. Then some `p₀ ∈ G` forces this. -/
lemma exists_p0_forces_max_antichain (M : CTM.{u})
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκCard hWκ) G)
    {τ : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκCard hWκ).P τ)
    (hMax : val G τ ⊆ genericHigherTree hκM hκCard hWκ G ∧
      (∀ u ∈ genericHigherTree hκM hκCard hWκ G, ∃ a ∈ val G τ, u ⊆ a ∨ a ⊆ u)) :
    let poset := higherSouslinPoset M.carrier hκM hκCard hWκ
    ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      val G' τ ⊆ genericHigherTree hκM hκCard hWκ G' ∧
      (∀ u ∈ genericHigherTree hκM hκCard hWκ G', ∃ a ∈ val G' τ, u ⊆ a ∨ a ⊆ u) := by
  let poset := higherSouslinPoset M.carrier hκM hκCard hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  let Bin := binSeqsLtIn M.carrier κp
  have hBinM : Bin ∈ M.carrier := binSeqsLtIn_mem hκpM
  let PowBin := TransitiveModel.powersetIn M.carrier Bin
  have hPowBinM : PowBin ∈ M.carrier := TransitiveModel.powersetIn_mem hBinM
  -- Free variables: 0 = κp, 1 = PowBin, 2 = Bin, 3 = GSet, 4 = τ.
  -- `inTreeF u` (when `u` is bound at index 0, shifting 0..4 to 1..5):
  let inTreeF : ZFFormula :=
    ZFFormula.and (.mem 0 3)
      (bex 4 (bex 2 (bex 4 (ZFFormula.and (isPair 1 0 2) (.mem 3 0)))))
  let φ : ZFFormula :=
    ZFFormula.and
      (ball 4 inTreeF)
      (ball 2 (inTreeF.imp (bex 5 (ZFFormula.or (subset 1 0) (subset 0 1)))))
  have hReal : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G'),
      let N := (M.extend poset hG').carrier
      have : TransitiveModel N := (M.extend poset hG').model
      let ρ : ℕ → ZFSet.{u} := fun
        | 0 => κp | 1 => PowBin | 2 => Bin | 3 => genericSet poset G' | 4 => val G' τ | _ => ∅
      Realize N φ ρ ↔
        val G' τ ⊆ genericHigherTree hκM hκCard hWκ G' ∧
        ∀ u ∈ genericHigherTree hκM hκCard hWκ G', ∃ a ∈ val G' τ, u ⊆ a ∨ a ⊆ u := by
    intro G' hG'
    let N := (M.extend poset hG').carrier
    have : TransitiveModel N := (M.extend poset hG').model
    have hTN := TransitiveModel.trans (M := N)
    have hSub' : M.carrier ⊆ N := subset_genericExtension poset hG'.one_mem
    have hGSetN : genericSet poset G' ∈ N := genericSet_mem_genericExtension poset hG'.toIsFilter
    have hτN : val G' τ ∈ N := ⟨τ, hτM, hτName, rfl⟩
    let ρ : ℕ → ZFSet.{u} := fun
      | 0 => κp | 1 => PowBin | 2 => Bin | 3 => genericSet poset G' | 4 => val G' τ | _ => ∅
    have hInTree : ∀ u ∈ N, Realize N inTreeF (envCons u ρ) ↔
        u ∈ genericHigherTree hκM hκCard hWκ G' := by
      intro u huN
      dsimp only [inTreeF]
      rw [realize_and, realize_mem, realize_bex_of_transitive hTN (by simpa [ρ] using hGSetN)]
      simp only [envCons_zero, envCons_succ, ρ, genericHigherTree, ZFSet.mem_sep]
      refine and_congr_right fun _ => exists_congr fun p => and_congr_right fun hp => ?_
      rw [realize_bex_of_transitive hTN (by simpa only [envCons_succ] using hSub' hκpM)]
      refine exists_congr fun α => and_congr_right fun hα => ?_
      rw [realize_bex_of_transitive hTN (by simpa only [envCons_succ] using hSub' hPowBinM)]
      refine exists_congr fun t => and_congr_right fun ht => ?_
      rw [realize_and, realize_isPair hTN (by simpa [ρ] using hTN hGSetN hp), realize_mem]
      simp only [envCons_zero, envCons_succ]
    dsimp only [φ]
    rw [realize_and, realize_ball_of_transitive hTN (by simpa only using hτN),
      realize_ball_of_transitive hTN (by simpa only using hSub' hBinM)]
    refine and_congr ?_ ?_
    · refine forall_congr' fun a => imp_congr_right fun ha =>
        hInTree a (hTN hτN ha)
    · constructor
      · intro h u hu
        have huBin : u ∈ Bin := ZFSet.sep_subset hu
        have huN : u ∈ N := hTN (hSub' hBinM) huBin
        have hImp := h u huBin
        rw [realize_imp, hInTree u huN,
          realize_bex_of_transitive hTN (by simpa only [envCons_succ] using hτN)] at hImp
        obtain ⟨a, ha, hOr⟩ := hImp hu
        rw [realize_or, realize_subset hTN (by simpa only [envCons_succ, envCons_zero] using huN),
          realize_subset hTN (by simpa only [envCons_zero] using hTN hτN ha)] at hOr
        exact ⟨a, ha, by simpa only [envCons_succ, envCons_zero] using hOr⟩
      · intro h u huBin
        have huN : u ∈ N := hTN (hSub' hBinM) huBin
        rw [realize_imp, hInTree u huN,
          realize_bex_of_transitive hTN (by simpa only [envCons_succ] using hτN)]
        intro hu
        obtain ⟨a, ha, hOr⟩ := h u hu
        refine ⟨a, ha, ?_⟩
        rw [realize_or, realize_subset hTN (by simpa only [envCons_succ, envCons_zero] using huN),
          realize_subset hTN (by simpa only [envCons_zero] using hTN hτN ha)]
        simpa only [envCons_succ, envCons_zero] using hOr
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => check poset.one κp | 1 => check poset.one PowBin | 2 => check poset.one Bin
    | 3 => gDot poset.P poset.one | 4 => τ | _ => ∅
  have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _ | _ | _ | _ <;>
      first | exact check_mem poset.one_mem hκpM | exact check_mem poset.one_mem hPowBinM
            | exact check_mem poset.one_mem hBinM | exact gDot_mem poset
            | exact hτM | exact TransitiveModel.empty_mem M.carrier
  have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
    rcases i with _ | _ | _ | _ | _ | _ <;>
      first | exact isName_check poset.one_mem_P _ | exact isName_gDot poset.one_mem_P
            | exact hτName | exact isName_empty poset.P
  have hValEq : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G'),
      val G' ∘ σ = (fun
        | 0 => κp | 1 => PowBin | 2 => Bin
        | 3 => genericSet poset G' | 4 => val G' τ | _ => ∅) := by
    intro G' hG'; funext i
    rcases i with _ | _ | _ | _ | _ | _ <;>
      simp [σ, val_check hG'.one_mem, val_gDot hG'.toIsFilter, val_empty]
  have hEval : Realize MG φ (val G ∘ σ) := by
    rw [hValEq hG]; exact (hReal hG).mpr hMax
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
  refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
  have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
    (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
  rw [hValEq hG'] at hEval'
  exact (hReal hG').mp hEval'

/-- Let `p₀` force that `τ` names a set of nodes of the generic tree such that every node is
comparable with one of them, and let `r ≤ p₀`. Then below `r` there is a decreasing chain `c` of
length `κ` with strictly increasing heights such that every node of `chainTree M κ c` lies on a
cofinal branch which extends some `a` forced into the set by some `c(ξ)`. -/
private lemma higherSouslinPoset_seal_chain (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {τ p₀ r : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P τ)
    (hp₀P : p₀ ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hp₀Spec : ∀ {G' : Set ZFSet.{u}},
      IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) G' → p₀ ∈ G' →
      val G' τ ⊆ genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G' ∧
      ∀ u ∈ genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G',
        ∃ a ∈ val G' τ, u ⊆ a ∨ a ⊆ u)
    (hrP : r ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hrp₀ : (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).Le r p₀)
    (hFM : Definable2 M.carrier (fun q a =>
      ForcesMem (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) q
        (check (higherSouslinPoset M.carrier hκM hκReg.1
          (hκReg.1.1.isTransitive _ hWκLt)).one a) τ)) :
    let hWκ := hκReg.1.1.isTransitive _ hWκLt
    let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
    ∃ c, IsDecreasingChain hκM hκReg.1 hWκ κ c ∧
      (∀ ξ ∈ κ, poset.Le (apply c ξ) r) ∧
      (∀ ξ ∈ κ, ∀ α1 t1 α2 t2, apply c ξ = ZFSet.pair α1 t1 →
        apply c (zfSucc ξ) = ZFSet.pair α2 t2 → α1 ∈ α2) ∧
      ∀ u ∈ chainTree M.carrier κ c,
        ∃ b ∈ cofinalBranchesIn M.carrier κ (chainHeight M.carrier κ c)
            (chainTree M.carrier κ c),
          u ⊆ b ∧ ∃ ξ ∈ κ, ∃ a ∈ chainTree M.carrier κ c, a ⊆ b ∧
            ForcesMem poset (apply c ξ) (check poset.one a) τ := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  obtain ⟨π, hπM, hπFunc, hπHit⟩ := exists_bookkeeping_kappa hκM hκReg.1 hWκ
  obtain ⟨E, hEM, hEFunc, hESpec⟩ := exists_cond_tree_enum hκM hκReg.1 hWκ
  let Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ c q =>
    ∀ η ∈ ξ, ∀ ι ∈ κ, ZFSet.pair ξ (ZFSet.pair η ι) ∈ π →
      ∀ pη ∈ poset.P, ZFSet.pair η pη ∈ c →
      ∀ eη ∈ TransitiveModel.funsIn M.carrier κ (binSeqsLtIn M.carrier κp),
        ZFSet.pair pη eη ∈ E →
      ∀ u ∈ binSeqsLtIn M.carrier κp, ZFSet.pair ι u ∈ eη →
        ∃ αq ∈ κp, ∃ tq ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
          q = ZFSet.pair αq tq ∧ ∃ a ∈ tq, (u ⊆ a ∨ a ⊆ u) ∧
            ForcesMem poset q (check poset.one a) τ
  have hGoodDef : Definable3 M.carrier Good := by
    have hFκBM := TransitiveModel.funsIn_mem hκM hBinM
    have hSub : Delta0Pred M.carrier (fun ρ => ρ 0 ⊆ ρ 1) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    have hPiPair : Delta0Pred M.carrier
        (fun ρ => ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) ∈ π) :=
      (Delta0Pred.bex_const hT (TransitiveModel.prod_mem hκM hκM)
        ((Delta0Pred.isPair hT hNe 2 1 0).and
          (Delta0Pred.pair_mem_const hT hNe hπM 3 0))).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hm⟩ => hpr ▸ hm, fun h =>
          ⟨ZFSet.pair (ρ 1) (ρ 0), (ZFSet.pair_mem_prod.mp (hπFunc.1 h)).2, rfl, h⟩⟩
    exact (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hκM
      (hPiPair.toDefinable.imp
        (DefinablePred.ball_const hT poset.P_mem
          ((Delta0Pred.pair_mem hT hNe 2 0 4).toDefinable.imp
            (DefinablePred.ball_const hT hFκBM
              ((Delta0Pred.pair_mem_const hT hNe hEM 1 0).toDefinable.imp
                (DefinablePred.ball_const hT hBinM
                  ((Delta0Pred.pair_mem hT hNe 3 0 1).toDefinable.imp
                    (DefinablePred.bex_const hT hκpM (DefinablePred.bex_const hT hPowBinM
                      ((Delta0Pred.isPair hT hNe 1 0 9).toDefinable.and
                        (DefinablePred.bex hT 0
                          (((hSub.reindex (fun | 0 => 3 | 1 => 0 | n => n)).or
                            (hSub.reindex
                              (fun | 0 => 0 | 1 => 3 | n => n))).toDefinable.and
                            (hFM.reindex
                              (fun | 0 => 10 | 1 => 0 | n => n)))))))))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, Good, poset]
  have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M.carrier, IsDecreasingChain hκM hκReg.1 hWκ ξ c →
      (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
      (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q := by
    intro ξ hξ c _ hcDec _ p hpP hpr hpLe
    have hπVal : apply π ξ ∈ ZFSet.prod κ κ := apply_mem_codomain hπFunc hξ
    obtain ⟨η, hηκ, ι, hικ, hπEq⟩ := ZFSet.mem_prod.mp hπVal
    by_cases hηξ : η ∈ ξ
    · have hpηP : apply c η ∈ poset.P := apply_mem_codomain hcDec.2.1 hηξ
      obtain ⟨αη, tη, hEqη, _⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hpηP
      have hEηIn : apply E (apply c η) ∈
          TransitiveModel.funsIn M.carrier κ (binSeqsLtIn M.carrier κp) :=
        apply_mem_codomain hEFunc hpηP
      obtain ⟨_, hEηFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hEηIn
      let u := apply (apply E (apply c η)) ι
      have huRan : u ∈ ran (apply E (apply c η)) :=
        mem_ran.mpr ⟨ι, pair_apply_mem (isFunction_of_isFunc hEηFunc)
          ((dom_eq_of_isFunc hEηFunc).symm ▸ hικ)⟩
      have hutη : u ∈ tη := hESpec (apply c η) hpηP αη tη hEqη ▸ huRan
      obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
      have hp₀G' : p₀ ∈ G' := hG'.upward hpG' hp₀P (poset.le_trans hpr hrp₀)
      have hpηG' : apply c η ∈ G' := hG'.upward hpG' hpηP (hpLe η hηξ)
      have huGen : u ∈ genericHigherTree hκM hκReg.1 hWκ G' :=
        (mem_genericHigherTree_iff hκM hκReg.1 hWκ hG'.toIsFilter).mpr
          ⟨αη, tη, hEqη ▸ hpηG', hutη⟩
      obtain ⟨a, haτ, hcomp⟩ := (hp₀Spec hG' hp₀G').2 u huGen
      have haGen : a ∈ genericHigherTree hκM hκReg.1 hWκ G' := (hp₀Spec hG' hp₀G').1 haτ
      obtain ⟨α1, t1, hp1G', hat1⟩ :=
        (mem_genericHigherTree_iff hκM hκReg.1 hWκ hG'.toIsFilter).mp haGen
      have haM : a ∈ M.carrier := hT hBinM (ZFSet.sep_subset haGen)
      have haVal : val G' (check poset.one a) ∈ val G' τ := by
        rw [val_check hG'.one_mem]; exact haτ
      obtain ⟨q₂, hq₂G', hq₂F⟩ := (truth_mem hG' (check_mem poset.one_mem haM) hτM
        (isName_check poset.one_mem_P _) hτName).mp haVal
      obtain ⟨q₁, hq₁G', hq₁p, hq₁p1⟩ := hG'.directed hpG' hp1G'
      obtain ⟨q, hqG', hqq₁, hqq₂⟩ := hG'.directed hq₁G' hq₂G'
      have hqP : q ∈ poset.P := hG'.subset hqG'
      obtain ⟨αq, tq, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
      have hLe1 : poset.Le (ZFSet.pair αq tq) (ZFSet.pair α1 t1) :=
        poset.le_trans hqq₁ hq₁p1
      rw [le_higherSouslinPoset_iff] at hLe1
      have hatq : a ∈ tq := hLe1.2.2.2.1 hat1
      have htqIn : tq ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp) :=
        (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩
      refine ⟨ZFSet.pair αq tq, hqP, poset.le_trans hqq₁ hq₁p,
        fun η' hη' ι' hι' hπ' pη' _ hη'c eη' _ hpη'E u' _ hι'u' => ?_⟩
      have hπEq' : ZFSet.pair η' ι' = ZFSet.pair η ι :=
        ((apply_eq_of_mem (isFunction_of_isFunc hπFunc) hπ').symm).trans hπEq
      obtain ⟨hηEq, hιEq⟩ := ZFSet.pair_inj.mp hπEq'
      subst hηEq; subst hιEq
      have hpηEq : pη' = apply c η' :=
        (apply_eq_of_mem (isFunction_of_isFunc hcDec.2.1) hη'c).symm
      have heηEq : eη' = apply E (apply c η') :=
        (apply_eq_of_mem (isFunction_of_isFunc hEFunc) (hpηEq ▸ hpη'E)).symm
      have hu'Eq : u' = u :=
        (apply_eq_of_mem (isFunction_of_isFunc hEηFunc) (heηEq ▸ hι'u')).symm
      exact ⟨αq, hCq.1, tq, htqIn, rfl, a, hatq, hu'Eq.symm ▸ hcomp, hq₂F.mono hqq₂⟩
    · refine ⟨p, hpP, poset.le_refl p hpP, fun η' hη' ι' _ hπ' => ?_⟩
      have hπEq' : ZFSet.pair η' ι' = ZFSet.pair η ι :=
        ((apply_eq_of_mem (isFunction_of_isFunc hπFunc) hπ').symm).trans hπEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hπEq'
      exact (hηξ hη').elim
  obtain ⟨c, hcDec, hcLeR, hcStrict, hcGood⟩ :=
    exists_strict_kappa_chain hGCH hκM hκReg hWκLt hrP hGoodDef hGoodEx
  have ⟨_, _, hBasic⟩ :=
    chain_basic_props hκM hκReg.1 hWκ hκM hκReg.1.1 (fun _ h => h) hcDec
  have hκLim : IsLimitOrd κ :=
    ⟨hκReg.1.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hWκ (zfNat_mem_omega 0)),
      fun ξ hξ => zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ⟩
  obtain ⟨hCof, _⟩ :=
    not_hasSmallCofinalityIn_of_strict_kappa_chain hκM hκReg hWκ hcDec hcStrict
  refine ⟨c, hcDec, hcLeR, hcStrict, fun u huT => ?_⟩
  obtain ⟨_, pη, hpηRan, αη, _, tη, _, rfl, hutη⟩ := ZFSet.mem_sep.mp huT
  obtain ⟨η, hηp⟩ := mem_ran.mp hpηRan
  have hηκ : η ∈ κ := (ZFSet.pair_mem_prod.mp (hcDec.2.1.1 hηp)).1
  have hEqη : apply c η = ZFSet.pair αη tη :=
    apply_eq_of_mem (isFunction_of_isFunc hcDec.2.1) hηp
  have hpηP : apply c η ∈ poset.P := apply_mem_codomain hcDec.2.1 hηκ
  have hEηIn := apply_mem_codomain hEFunc hpηP
  obtain ⟨_, hEηFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hEηIn
  have huRan : u ∈ ran (apply E (apply c η)) := hESpec _ hpηP αη tη hEqη ▸ hutη
  obtain ⟨ι, hιu⟩ := mem_ran.mp huRan
  have hικ : ι ∈ κ := (ZFSet.pair_mem_prod.mp (hEηFunc.1 hιu)).1
  obtain ⟨ξ, hξκ, hηξ, hπξ⟩ := hπHit η hηκ ι hικ
  have hπPair : ZFSet.pair ξ (ZFSet.pair η ι) ∈ π :=
    hπξ ▸ pair_apply_mem (isFunction_of_isFunc hπFunc)
      ((dom_eq_of_isFunc hπFunc).symm ▸ hξκ)
  have hηRes : ZFSet.pair η (apply c η) ∈ restrict c ξ :=
    pair_mem_restrict.mpr ⟨hEqη.symm ▸ hηp, hηξ⟩
  have hpηE : ZFSet.pair (apply c η) (apply E (apply c η)) ∈ E :=
    pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hpηP)
  obtain ⟨αξ, _, tξ, _, hEqξ, a, hatξ, hcomp, hForce⟩ :=
    hcGood ξ hξκ η hηξ ι hικ hπPair (apply c η) hpηP hηRes (apply E (apply c η)) hEηIn hpηE
      u (ZFSet.sep_subset huT) hιu
  have haT : a ∈ chainTree M.carrier κ c := (hBasic ξ hξκ αξ tξ hEqξ).2.1 hatξ
  have hBase : ∃ w ∈ chainTree M.carrier κ c, u ⊆ w ∧ a ⊆ w := by
    rcases hcomp with hua | hau
    · exact ⟨a, haT, hua, fun _ h => h⟩
    · exact ⟨u, huT, fun _ h => h, hau⟩
  obtain ⟨w, hwT, huw, haw⟩ := hBase
  obtain ⟨b, hbBall, hwb⟩ :=
    exists_cofinal_branch_extending hκM hκReg.1 hWκ hκM hκLim (fun _ h => h) hcDec hCof hwT
  exact ⟨b, hbBall, fun z hz => hwb (huw hz), ξ, hξκ, a, haT,
    fun z hz => hwb (haw hz), hForce⟩

/-- Let `p₀` force that `τ` names a set of nodes of the generic tree such that every node is
comparable with one of them. The conditions incompatible with `p₀`, together with the conditions
below `p₀` in which every node of the top level extends some `a` forced into this set, form a dense
set. -/
lemma higherSouslinPoset_dseal_dense (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {τ p₀ : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P τ)
    (hp₀P : p₀ ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hp₀Spec : ∀ {G' : Set ZFSet.{u}},
      IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) G' → p₀ ∈ G' →
      val G' τ ⊆ genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G' ∧
      ∀ u ∈ genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G',
        ∃ a ∈ val G' τ, u ⊆ a ∨ a ⊆ u)
    (hFM : Definable2 M.carrier (fun q a =>
      ForcesMem (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) q
        (check (higherSouslinPoset M.carrier hκM hκReg.1
          (hκReg.1.1.isTransitive _ hWκLt)).one a) τ)) :
    let hWκ := hκReg.1.1.isTransitive _ hWκLt
    let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
    let κp := cardSuccIn M.carrier κ
    poset.IsDense (ZFSet.sep (fun q =>
      (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
      (poset.Le q p₀ ∧ ∃ α ∈ κp,
        ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
          q = ZFSet.pair α t ∧
          ∀ b ∈ t, dom b = α → ∃ a ∈ t, a ⊆ b ∧ ForcesMem poset q (check poset.one a) τ))
      poset.P) := by
  dsimp only
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  intro s hsP
  by_cases hCompat : ∃ r ∈ poset.P, poset.Le r s ∧ poset.Le r p₀
  · obtain ⟨r, hrP, hrs, hrp₀⟩ := hCompat
    obtain ⟨c, hcDec, hcLeR, hcStrict, hHasSealedBranch⟩ :=
      higherSouslinPoset_seal_chain M hGCH hκM hκReg hWκLt hτM hτName hp₀P hp₀Spec hrP hrp₀ hFM
    let α := chainHeight M.carrier κ c
    let T := chainTree M.carrier κ c
    have hTM : T ∈ M.carrier := chainTree_mem hκM hcDec.1
    have ⟨hακp, hTInj, _⟩ :=
      chain_basic_props hκM hκReg.1 hWκ hκM hκReg.1.1 (fun _ h => h) hcDec
    have hαM : α ∈ M.carrier := hT hκpM hακp
    obtain ⟨hCof, _⟩ :=
      not_hasSmallCofinalityIn_of_strict_kappa_chain hκM hκReg hWκ hcDec hcStrict
    let Ball := cofinalBranchesIn M.carrier κ α T
    have hBallM : Ball ∈ M.carrier := cofinalBranchesIn_mem hκM hαM hTM
    obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hBallM
    let Sealed : ZFSet.{u} → ZFSet.{u} → Prop := fun u b =>
      u ⊆ b ∧ ∃ ξ ∈ κ, ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ c ∧
        ∃ a ∈ T, a ⊆ b ∧ ForcesMem poset p (check poset.one a) τ
    have hSealedDef : Definable2 M.carrier Sealed := by
      have hSub : Delta0Pred M.carrier (fun ρ => ρ 0 ⊆ ρ 1) :=
        (Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
      exact (hSub.toDefinable.and
        (DefinablePred.bex_const hT hκM (DefinablePred.bex_const hT poset.P_mem
          ((Delta0Pred.pair_mem_const hT hNe hcDec.1 1 0).toDefinable.and
            (DefinablePred.bex_const hT hTM
              ((hSub.reindex (fun | 0 => 0 | 1 => 4 | n => n)).toDefinable.and
                (hFM.reindex (fun | 0 => 1 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, Sealed, poset]
    let ch := ZFSet.sep (fun z => ∃ u ∈ T, ∃ b ∈ Ball, z = ZFSet.pair u b ∧
        ∃ ι ∈ θ, ZFSet.pair ι b ∈ W ∧ Sealed u b ∧
          ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ Sealed u b') (ZFSet.prod T Ball)
    have hchM : ch ∈ M.carrier := by
      have hD1 : Definable1 M.carrier (fun z => ∃ u ∈ T, ∃ b ∈ Ball, z = ZFSet.pair u b ∧
          ∃ ι ∈ θ, ZFSet.pair ι b ∈ W ∧ Sealed u b ∧
            ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ Sealed u b') :=
        (DefinablePred.bex_const hT hTM (DefinablePred.bex_const hT hBallM
          ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hT hθM
              ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).toDefinable.and
                ((hSealedDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
                  (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hBallM
                    ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                      (hSealedDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hTM hBallM)
    have hchFunc : ZFSet.IsFunc T Ball ch := by
      refine ⟨ZFSet.sep_subset, fun u hu => ?_⟩
      obtain ⟨b₀, hb₀Ball, hub₀, ξ₀, hξ₀κ, a₀, ha₀T, ha₀b₀, hF₀⟩ := hHasSealedBranch u hu
      have hS₀ : Sealed u b₀ := ⟨hub₀, ξ₀, hξ₀κ, apply c ξ₀, apply_mem_codomain hcDec.2.1 hξ₀κ,
        pair_apply_mem (isFunction_of_isFunc hcDec.2.1)
          ((dom_eq_of_isFunc hcDec.2.1).symm ▸ hξ₀κ), a₀, ha₀T, ha₀b₀, hF₀⟩
      obtain ⟨ι₀, hι₀θ, hι₀b₀⟩ := hWSurj b₀ hb₀Ball
      let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ b ∈ Ball, ZFSet.pair ι b ∈ W ∧ Sealed u b}
      have hSne : S.Nonempty := ⟨ι₀, hι₀θ, b₀, hb₀Ball, hι₀b₀, hS₀⟩
      let ι := ZFSet.mem_wf.min S hSne
      obtain ⟨hιθ, b, hbBall, hιb, hSb⟩ := ZFSet.mem_wf.min_mem S hSne
      have hMin : ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ Sealed u b' :=
        fun ι' hι' b' hb' hW' hSb' =>
          ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', b', hb', hW', hSb'⟩ hι'
      refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hbBall⟩,
        u, hu, b, hbBall, rfl, ι, hιθ, hιb, hSb, hMin⟩, fun b' hb' => ?_⟩
      obtain ⟨_, _, _, _, hb'Ball, hp', ι', hι'θ, hι'b', hSb', hMin'⟩ := ZFSet.mem_sep.mp hb'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have hιEq : ι' = ι := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with
          hlt | heq | hgt
        · exact (hMin ι' hlt b' hb'Ball hι'b' hSb').elim
        · exact heq
        · exact (hMin' ι hgt b hbBall hιb hSb).elim
      exact (isFunction_of_isFunc hWFunc).2 ι b' b (hιEq ▸ hι'b') hιb
    let B := ran ch
    have hBM : B ∈ M.carrier := ran_mem hchM
    have hBSub : B ⊆ Ball := fun b hb => by
      obtain ⟨u, hub⟩ := mem_ran.mp hb
      exact (ZFSet.pair_mem_prod.mp (hchFunc.1 hub)).2
    have hBInj : HasInjectionIn M.carrier B κ := by
      have hSurj : HasSurjectionIn M.carrier T B :=
        ⟨ch, hchM, ⟨fun z hz => by
          obtain ⟨u, hu, _, _, rfl⟩ := ZFSet.mem_prod.mp (hchFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hz⟩⟩, hchFunc.2⟩,
         fun b hb => let ⟨u, hub⟩ := mem_ran.mp hb
           ⟨u, (ZFSet.pair_mem_prod.mp (hchFunc.1 hub)).1, hub⟩⟩
      exact hasInjectionIn_trans hBM hTM hκM
        (hasInjectionIn_of_hasSurjectionIn hBM hTM hSurj) hTInj
    have hBNorm : ∀ u ∈ T, ∃ b ∈ B, u ⊆ b := fun u hu => by
      obtain ⟨b, hub, _⟩ := hchFunc.2 u hu
      obtain ⟨_, _, _, _, _, hp', _, _, _, hSb, _⟩ := ZFSet.mem_sep.mp hub
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact ⟨b, mem_ran.mpr ⟨u, hub⟩, hSb.1⟩
    have hRes := isHigherSouslinCond_of_kappa_branches hκM hκReg hWκ hcDec hcStrict
      hBM hBSub hBInj hBNorm
    let q := ZFSet.pair α (T ∪ B)
    have hqP : q ∈ poset.P :=
      (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨α, T ∪ B, rfl, hRes.1⟩
    have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
    have hqr : poset.Le q r := poset.le_trans (hRes.2 ∅ h0κ) (hcLeR ∅ h0κ)
    have hTBIn : T ∪ B ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp) :=
      (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hRes.1.2.1, hRes.1.2.2.1⟩
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨poset.le_trans hqr hrp₀,
      α, hRes.1.1, T ∪ B, hTBIn, rfl, fun b hb hdb => ?_⟩⟩, poset.le_trans hqr hrs⟩
    have hbB : b ∈ B := by
      rcases ZFSet.mem_union.mp hb with hbT | hbB
      · exfalso
        obtain ⟨_, p', hp'Ran, α', _, t', _, rfl, hbt'⟩ := ZFSet.mem_sep.mp hbT
        obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (hcDec.2.1.1 hξp')).1
        have hApp := apply_eq_of_mem (isFunction_of_isFunc hcDec.2.1) hξp'
        obtain ⟨_, _, hpEq, hCξ⟩ :=
          (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hcDec.2.1 hξκ)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp.symm.trans hpEq)
        exact ZFSet.mem_irrefl α' (hCξ.2.2.2.1 b hbt' (hdb.symm ▸ hCof ξ hξκ α' t' hApp))
      · exact hbB
    obtain ⟨u, hub⟩ := mem_ran.mp hbB
    obtain ⟨_, _, _, _, _, hp', _, _, _, ⟨_, ξ, hξκ, p, _, hξp, a, haT, hab, hFp⟩, _⟩ :=
      ZFSet.mem_sep.mp hub
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hpEq : p = apply c ξ := (apply_eq_of_mem (isFunction_of_isFunc hcDec.2.1) hξp).symm
    exact ⟨a, ZFSet.mem_union.mpr (Or.inl haT), hab, hFp.mono (hpEq.symm ▸ hRes.2 ξ hξκ)⟩
  · push Not at hCompat
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hCompat⟩, poset.le_refl s hsP⟩

end HigherSouslinPoset

end TopologyByExample.Forcing
