/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Cohen forcing keeps club guessing

A countable forcing preserves GCH. Cohen forcing for any number of reals preserves the principle
`♣*`: from a name of an uncountable set we find a ladder of the ground model which meets it.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Any countable forcing poset preserves `GCHIn`. -/
theorem countable_forcing_preserves_gchIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hCnt : IsCountableIn M.carrier poset.P) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hGCH : GCHIn M.carrier) :
    GCHIn (M.extend poset hG).carrier := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hCCC : HasCCC M.carrier poset := fun A hAM hAnti =>
    isCountableIn_of_subset hAM poset.P_mem hAnti.1 hCnt
  intro κ hκMG hκCardMG hWκ
  -- Since `poset` is ccc, `κ` is an ordinal in `M` and a cardinal in `M`!
  have hκM : κ ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hκCardMG.1).mp hκMG
  have hκCardM : IsCardinalIn M.carrier κ :=
    ⟨hκCardMG.1, fun α hα ⟨f, hfM, hfInj⟩ =>
      hκCardMG.2 α hα ⟨f, hSub hfM, hfInj⟩⟩
  have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ :=
    ccc_cardSuccIn_eq M poset hCCC hG hκM hκCardM
  have hPowBound := forcing_powersetIn_bound M poset hG hκM
  have hPκInj : HasInjectionIn M.carrier (ZFSet.prod poset.P κ) κ :=
    hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hκM)
      (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_prod_map poset.P_mem hκM hκM hκM
        (hasInjectionIn_trans poset.P_mem TransitiveModel.omega_mem hκM hCnt
          (hasInjectionIn_of_subset TransitiveModel.omega_mem hWκ))
        (hasInjectionIn_refl hκM))
      (hasInjectionIn_card_prod_self hκM hκCardM hWκ)
  have hPowProdToPowκ : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P κ))
      (TransitiveModel.powersetIn M.carrier κ) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.prod_mem poset.P_mem hκM) hκM hPκInj
  have hPowκToSucc : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier κ) (cardSuccIn M.carrier κ) :=
    hGCH κ hκM hκCardM hWκ
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_trans
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM))
    (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM) hPowProdToPowκ hPowκToSucc
  rw [hSuccEq]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hκMG)
    (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM)))
    (hSub (cardSuccIn_mem hκM)) hPowBound ⟨e, hSub heM, heInj⟩

/-- Given a finite subset `d ∈ M` of `U` and a finite `R ∈ M`, `d \ R` is finite in `M`. -/
private theorem isFiniteIn_sdiff {M : Set ZFSet.{u}} [TransitiveModel M]
    {d R : ZFSet.{u}} (hdM : d ∈ M) (hRM : R ∈ M) (hdFin : IsFiniteIn M d) :
    IsFiniteIn M (d \ R) :=
  isFiniteIn_of_subset (TransitiveModel.sdiff_mem hdM hRM) hdM
    (fun _ hx => (ZFSet.mem_sdiff.mp hx).1) hdFin

/-- Given a pairwise-disjoint family indexed by an infinite set `K`, and a finite set `T`, some `γ
∈ K` has `F(γ) ∩ T = ∅`. -/
private theorem exists_disjoint_of_finite {M : Set ZFSet.{u}} [TransitiveModel M]
    {K T : ZFSet.{u}} (hKM : K ∈ M) (hTM : T ∈ M) (hTFin : IsFiniteIn M T)
    (hKInf : ¬ IsFiniteIn M K) {F : ZFSet.{u} → ZFSet.{u}}
    (hDisj : ∀ γ₁ ∈ K, ∀ γ₂ ∈ K, γ₁ ≠ γ₂ → F γ₁ ∩ F γ₂ = ∅)
    (hHitDef : ∃ hit ∈ M, ZFSet.IsFunc (ZFSet.sep (fun γ => ∃ x ∈ T, x ∈ F γ) K) T hit ∧
      ∀ γ x, ZFSet.pair γ x ∈ hit → x ∈ F γ) :
    ∃ γ ∈ K, ∀ x ∈ F γ, x ∉ T := by
  by_contra hAll; push Not at hAll
  obtain ⟨hit, hHitM, hHitFunc, hHitSpec⟩ := hHitDef
  have hSepEq : ZFSet.sep (fun γ => ∃ x ∈ T, x ∈ F γ) K = K := by
    ext γ; rw [ZFSet.mem_sep]
    exact ⟨And.left, fun hγ => let ⟨x, hxF, hxT⟩ := hAll γ hγ; ⟨hγ, x, hxT, hxF⟩⟩
  rw [hSepEq] at hHitFunc
  have hHitInj : IsInjection K T hit := by
    refine ⟨hHitFunc, fun γ₁ hγ₁ γ₂ hγ₂ x hx h1 h2 => ?_⟩
    by_contra hne
    have h1x := hHitSpec γ₁ x h1
    have h2x := hHitSpec γ₂ x h2
    have hxIn : x ∈ F γ₁ ∩ F γ₂ := ZFSet.mem_inter.mpr ⟨h1x, h2x⟩
    rw [hDisj γ₁ hγ₁ γ₂ hγ₂ hne] at hxIn
    exact ZFSet.notMem_empty x hxIn
  obtain ⟨n, e, heM, heBij⟩ := hTFin
  have hnM : zfNat.{u} n ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)
  have hKToN : HasInjectionIn M K (zfNat.{u} n) :=
    hasInjectionIn_trans hKM hTM hnM ⟨hit, hHitM, hHitInj⟩
      (let ⟨g, hgM, hgInj, _⟩ := hasBijectionIn_symm hnM hTM ⟨e, heM, heBij⟩; ⟨g, hgM, hgInj⟩)
  exact hKInf (isFiniteIn_of_hasInjectionIn_zfNat hKM hKToN)

/-- The following set of conditions belongs to `M`: those `r` for which there is a club `C` of limit
ordinals `α` such that, for all `β ∈ α` and `t ≤ r`, some `u ≤ t` lies below a member of `F(ξ)` for
a point `ξ > β` of the ladder at `α`. -/
private theorem cohen_clubStar_dok_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {L F : ZFSet.{u}} (hLM : L ∈ M)
    (hLLad : ∀ α ∈ aleph1In M, IsLimitOrdinal α → IsLadder α (apply L α))
    (hFM : F ∈ M) :
    ZFSet.sep (fun r =>
      ∃ C ∈ clubsIn M, ∀ α ∈ C, IsLimitOrdinal α ∧
        ∀ β ∈ α, ∀ t ∈ poset.P, poset.Le t r →
          ∃ u ∈ poset.P, poset.Le u t ∧ ∃ n ∈ ZFSet.omega,
            β ∈ apply (apply L α) n ∧
            ∃ q ∈ apply F (apply (apply L α) n), poset.Le u q) poset.P ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hClubsM : clubsIn M ∈ M := clubsIn_mem
  -- Express `∃ n ∈ ω, ∃ ξ ∈ ω₁, ξ = apply (apply L α) n ∧ β ∈ ξ ∧ ∃ q ∈ apply F ξ, u ≤ q`.
  have hAppDef : Definable3 M (fun f x y => y = apply f x) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 2, ∃ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 ∧ z ∈ y) ∧
        (∀ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 → ∀ z ∈ y, z ∈ ρ 2)) :=
      (PureDelta0.ball 2 (PureDelta0.bex_ran 1
        ((PureDelta0.pair_mem 3 0 2).and (PureDelta0.mem 1 0)))).and
      (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 2 0 1).imp
        (PureDelta0.ball 0 (PureDelta0.mem 0 4))))
    exact (hRaw.toDefinable3 (M := M) [] (fun _ h => nomatch h)).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [apply, ZFSet.mem_sUnion]; constructor
        · intro hz; obtain ⟨y, hyr, hxy, hzy⟩ := h1 z hz
          exact ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hxy⟩, hzy⟩
        · rintro ⟨y, hys, hzy⟩
          exact h2 y (ZFSet.mem_sep.mp hys).1 (ZFSet.mem_sep.mp hys).2 z hzy
      · intro heq; rw [heq]; refine ⟨fun z hz => ?_, fun y hyr hxy z hzy => ?_⟩
        · obtain ⟨y, hys, hzy⟩ := ZFSet.mem_sUnion.mp hz
          exact ⟨y, (ZFSet.mem_sep.mp hys).1, (ZFSet.mem_sep.mp hys).2, hzy⟩
        · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hxy⟩, hzy⟩
  have hIsLim : Definable1 M (fun α => IsLimitOrdinal α) :=
    ((Delta0Pred.isOrdinal hTrans hNe 0).and
      ((Delta0Pred.isEmpty hTrans hNe 0).not.and
        (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 1
          (Delta0Pred.isSucc hTrans hNe 1 0))))).toDefinable.of_iff fun ρ _ => by
      unfold IsLimitOrdinal; simp only [envCons_zero, envCons_succ]
      refine and_congr_right fun hOrd => and_congr_right fun _ =>
        forall_congr' fun β => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨γ, hγ, hE⟩ => hE ▸ hγ, fun h => ⟨insert β β, h, rfl⟩⟩
  -- Build `Definable1 M` for `D_ok` membership!
  have hInnerN : DefinablePred M (fun ρ =>
      -- 0=u, 1=t, 2=β, 3=α, 4=C, 5=r
      ∃ n ∈ ZFSet.omega, ∃ lα ∈ M, lα = apply L (ρ 3) ∧
        ∃ ξ ∈ aleph1In M, ξ = apply lα n ∧ ρ 2 ∈ ξ ∧
          ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le (ρ 0) q) := by
    -- env inside `∃ n ∈ ω, ∃ lα, ∃ ξ ∈ ω₁, ∃ S, ∃ q ∈ S`:
    -- at q: 0=q, 1=S, 2=ξ, 3=lα, 4=n, 5=u, 6=t, 7=β, 8=α, 9=C, 10=r
    have hQ : DefinablePred M (fun ρ =>
        ∃ q ∈ ρ 0, poset.Le (ρ 4) q) :=
      DefinablePred.bex hTrans 0 (poset.delta0_le 5 0).toDefinable
    have hS : DefinablePred M (fun ρ =>
        ∃ S ∈ M, S = apply F (ρ 0) ∧ ∃ q ∈ S, poset.Le (ρ 3) q) :=
      DefinablePred.ex
        (((hAppDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec hFM).and hQ)
    have hXi : DefinablePred M (fun ρ =>
        ∃ ξ ∈ aleph1In M, ξ = apply (ρ 0) (ρ 1) ∧ ρ 4 ∈ ξ ∧
          ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le (ρ 2) q) :=
      DefinablePred.bex_const hTrans h1M
        ((hAppDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
          ((Delta0Pred.mem hNe 5 0).toDefinable.and hS))
    have hLα : DefinablePred M (fun ρ =>
        ∃ lα ∈ M, lα = apply L (ρ 4) ∧
          ∃ ξ ∈ aleph1In M, ξ = apply lα (ρ 0) ∧ ρ 3 ∈ ξ ∧
            ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le (ρ 1) q) :=
      DefinablePred.ex
        (((hAppDef.reindex (fun | 0 => 0 | 1 => 6 | 2 => 1 | n => n)).spec hLM).and hXi)
    exact DefinablePred.bex_const hTrans hW hLα
  have hU : DefinablePred M (fun ρ =>
      ∃ u ∈ poset.P, poset.Le u (ρ 0) ∧
        ∃ n ∈ ZFSet.omega, ∃ lα ∈ M, lα = apply L (ρ 2) ∧
          ∃ ξ ∈ aleph1In M, ξ = apply lα n ∧ ρ 1 ∈ ξ ∧
            ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le u q) :=
    DefinablePred.bex_const hTrans poset.P_mem ((poset.delta0_le 0 1).toDefinable.and hInnerN)
  have hT : DefinablePred M (fun ρ =>
      ∀ t ∈ poset.P, poset.Le t (ρ 3) →
        ∃ u ∈ poset.P, poset.Le u t ∧
          ∃ n ∈ ZFSet.omega, ∃ lα ∈ M, lα = apply L (ρ 1) ∧
            ∃ ξ ∈ aleph1In M, ξ = apply lα n ∧ ρ 0 ∈ ξ ∧
              ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le u q) :=
    DefinablePred.ball_const hTrans poset.P_mem ((poset.delta0_le 0 4).toDefinable.imp hU)
  have hD1 : Definable1 M (fun r =>
      ∃ C ∈ clubsIn M, ∀ α ∈ C, IsLimitOrdinal α ∧
        ∀ β ∈ α, ∀ t ∈ poset.P, poset.Le t r →
          ∃ u ∈ poset.P, poset.Le u t ∧
            ∃ n ∈ ZFSet.omega, ∃ lα ∈ M, lα = apply L α ∧
              ∃ ξ ∈ aleph1In M, ξ = apply lα n ∧ β ∈ ξ ∧
                ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le u q) :=
    DefinablePred.bex_const hTrans hClubsM
      (DefinablePred.ball hTrans 0
        ((hIsLim.reindex (fun | 0 => 0 | n => n)).and (DefinablePred.ball hTrans 0 hT)))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    refine exists_congr fun C => and_congr_right fun hC =>
      forall_congr' fun α => imp_congr_right fun hαC => and_congr_right fun hLim =>
      forall_congr' fun β => imp_congr_right fun _ =>
      forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun u => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun n => and_congr_right fun hn => ?_
    have hα1 : α ∈ aleph1In M := (mem_clubsIn.mp hC).2.1 hαC
    have hαM : α ∈ M := hTrans h1M hα1
    have hLad := hLLad α hα1 hLim
    have hξ1 : apply (apply L α) n ∈ aleph1In M :=
      isOrdinal_aleph1In.isTransitive _ hα1 (apply_mem_codomain hLad.2.1 hn)
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, hβξ, _, _, rfl, q, hq, huq⟩
      exact ⟨hβξ, q, hq, huq⟩
    · rintro ⟨hβξ, q, hq, huq⟩
      exact ⟨apply L α, apply_mem hLM hαM, rfl, apply (apply L α) n, hξ1, rfl, hβξ,
        apply F (apply (apply L α) n), apply_mem hFM (hTrans h1M hξ1), rfl, q, hq, huq⟩)
    poset.P_mem

/-- In `M` there is a function which sends every `γ ∈ ω₁` to a pair `(r, ξ)` such that `γ ∈ ξ`,
`r ≤ p` and `r` lies below a member of `F(ξ)`. -/
private theorem cohen_clubStar_sel {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {F p : ZFSet.{u}} (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc (aleph1In M) (antichainsIn M poset) F) (hpM : p ∈ M)
    (hStep : ∀ γ ∈ aleph1In M, ∃ pr ∈ ZFSet.prod poset.P (aleph1In M),
      ∃ r ∈ poset.P, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair r ξ ∧
        poset.Le r p ∧ γ ∈ ξ ∧ ∃ q ∈ apply F ξ, poset.Le r q) :
    ∃ sel ∈ M, ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P (aleph1In M)) sel ∧
      ∀ γ ∈ aleph1In M, ∀ r ∈ poset.P, ∀ ξ ∈ aleph1In M,
        ZFSet.pair γ (ZFSet.pair r ξ) ∈ sel →
        poset.Le r p ∧ γ ∈ ξ ∧ ∃ q ∈ apply F ξ, poset.Le r q := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let P1 := ZFSet.prod poset.P (aleph1In M)
  have hP1M : P1 ∈ M := TransitiveModel.prod_mem poset.P_mem h1M
  obtain ⟨δ, hδM, hδOrd, eWO, heWOM, heWOBij⟩ := exists_hasBijectionIn_ordinal (M := M) hP1M
  -- Define `GoodPair γ pr`: `pr = (r, ξ)` satisfies `r ≤ p`, `γ ∈ ξ`, `∃ q ∈ F(ξ), r ≤ q`.
  let Good := ZFSet.sep (fun z =>
      ∃ γ ∈ aleph1In M, ∃ pr ∈ P1, z = ZFSet.pair γ pr ∧
        ∃ r ∈ poset.P, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair r ξ ∧
          poset.Le r p ∧ γ ∈ ξ ∧ ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ ∃ q ∈ S, poset.Le r q)
    (ZFSet.prod (aleph1In M) P1)
  have hGoodM : Good ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair γ pr ∧
          ∃ r ∈ ρ 3, ∃ ξ ∈ ρ 1, pr = ZFSet.pair r ξ ∧
            ZFSet.pair r (ρ 4) ∈ ρ 5 ∧ γ ∈ ξ ∧
            ∃ S ∈ ran (ρ 6), ZFSet.pair ξ S ∈ ρ 6 ∧ ∃ q ∈ S, ZFSet.pair r q ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 8 9).and ((PureDelta0.mem 3 0).and
            (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
              (PureDelta0.bex 0 (PureDelta0.pair_mem 3 0 11)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, P1, poset.P, p, poset.le, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hP1M
        · exact poset.P_mem
        · exact hpM
        · exact poset.le_mem
        · exact hFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le])
      (TransitiveModel.prod_mem h1M hP1M)
  -- Pick for each `γ ∈ ω₁` the `δ`-least `i ∈ δ` with `(γ, eWO(i)) ∈ Good`!
  let sel := ZFSet.sep (fun z =>
      ∃ γ ∈ aleph1In M, ∃ pr ∈ P1, z = ZFSet.pair γ pr ∧
        ∃ i ∈ δ, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair γ pr ∈ Good ∧
          ∀ j ∈ i, ∀ pr' ∈ P1, ZFSet.pair j pr' ∈ eWO → ZFSet.pair γ pr' ∉ Good)
    (ZFSet.prod (aleph1In M) P1)
  have hSelM : sel ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair γ pr ∧
          ∃ i ∈ ρ 3, ZFSet.pair i pr ∈ ρ 4 ∧ ZFSet.pair γ pr ∈ ρ 5 ∧
            ∀ j ∈ i, ∀ pr' ∈ ρ 2, ZFSet.pair j pr' ∈ ρ 4 → ZFSet.pair γ pr' ∉ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((PureDelta0.pair_mem 2 1 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.pair_mem 4 0 10).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, P1, δ, eWO, Good] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hP1M
        · exact hδM
        · exact heWOM
        · exact hGoodM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hP1M)
  have hSelFunc : ZFSet.IsFunc (aleph1In M) P1 sel := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    obtain ⟨pr₀, hpr₀, r₀, hr₀P, ξ₀, hξ₀1, hpr₀Eq, hr₀p, hγξ₀, q₀, hq₀F, hr₀q₀⟩ := hStep γ hγ
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hξ₀1)
    have hGood0 : ZFSet.pair γ pr₀ ∈ Good := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hpr₀⟩, γ, hγ, pr₀, hpr₀, rfl, r₀, hr₀P, ξ₀, hξ₀1, hpr₀Eq,
        hr₀p, hγξ₀, apply F ξ₀, mem_ran.mpr ⟨ξ₀, hFapp⟩, hFapp, q₀, hq₀F, hr₀q₀⟩
    obtain ⟨i₀, hi₀δ, hi₀pr₀⟩ := heWOBij.2.2 pr₀ hpr₀
    let S : Set Ordinal.{u} :=
      { rk | ∃ i ∈ δ, rk = i.rank ∧ ∃ pr ∈ P1, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair γ pr ∈ Good }
    obtain ⟨i, hiδ, hirk, pr, hprP1, hipr, hγpr⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨i₀.rank, i₀, hi₀δ, rfl, pr₀, hpr₀, hi₀pr₀, hGood0⟩
    have hMin : ∀ j ∈ i, ∀ pr' ∈ P1, ZFSet.pair j pr' ∈ eWO → ZFSet.pair γ pr' ∉ Good :=
      fun j hj pr' hpr' hjpr' hγpr' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨j, hδOrd.isTransitive _ hiδ hj, rfl, pr', hpr', hjpr', hγpr'⟩
          (hirk ▸ ZFSet.rank_lt_of_mem hj)
    refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hprP1⟩, γ, hγ, pr, hprP1, rfl,
      i, hiδ, hipr, hγpr, hMin⟩, fun pr' hpr' => ?_⟩
    obtain ⟨_, _, _, _, hpr'P1, hp, i', hi'δ, hi'pr', hγpr', hMin'⟩ := ZFSet.mem_sep.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hi'δ) (hδOrd.mem hiδ) with hlt | heq | hgt
    · exact (hMin i' hlt pr' hpr'P1 hi'pr' hγpr').elim
    · exact (isFunction_of_isFunc heWOBij.1.1).2 i pr' pr (heq ▸ hi'pr') hipr
    · exact (hMin' i hgt pr hprP1 hipr hγpr).elim
  refine ⟨sel, hSelM, hSelFunc, fun γ _ r _ ξ _ hγpr => ?_⟩
  obtain ⟨_, _, _, _, _, hp, _, _, _, hGoodγ, _⟩ := ZFSet.mem_sep.mp hγpr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨_, _, _, _, _, hp2, r', _, ξ', _, hEq, hrp, hγξ, S, _, hFS, q, hqS, hrq⟩ :=
    ZFSet.mem_sep.mp hGoodγ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hSApp : S = apply F ξ := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
  exact ⟨hrp, hγξ, q, hSApp ▸ hqS, hrq⟩

/-- The two coordinates `pMap` and `ξMap` of `sel` belong to `M`. -/
private theorem cohen_clubStar_extract_maps {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {F p sel : ZFSet.{u}}
    (hSelM : sel ∈ M)
    (hSelFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P (aleph1In M)) sel)
    (hSelSpec : ∀ γ ∈ aleph1In M, ∀ r ∈ poset.P, ∀ ξ ∈ aleph1In M,
      ZFSet.pair γ (ZFSet.pair r ξ) ∈ sel →
      poset.Le r p ∧ γ ∈ ξ ∧ ∃ q ∈ apply F ξ, poset.Le r q) :
    ∃ pMap ∈ M, ∃ ξMap ∈ M,
      ZFSet.IsFunc (aleph1In M) poset.P pMap ∧
      ZFSet.IsFunc (aleph1In M) (aleph1In M) ξMap ∧
      ∀ γ ∈ aleph1In M,
        poset.Le (apply pMap γ) p ∧ γ ∈ apply ξMap γ ∧
        ∃ q ∈ apply F (apply ξMap γ), poset.Le (apply pMap γ) q := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let P1 := ZFSet.prod poset.P (aleph1In M)
  have hP1M : P1 ∈ M := TransitiveModel.prod_mem poset.P_mem h1M
  let pMap := ZFSet.sep (fun z => ∃ γ ∈ aleph1In M, ∃ r ∈ poset.P, z = ZFSet.pair γ r ∧
      ∃ ξ ∈ aleph1In M, ZFSet.pair γ (ZFSet.pair r ξ) ∈ sel)
    (ZFSet.prod (aleph1In M) poset.P)
  let ξMap := ZFSet.sep (fun z => ∃ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M,
      z = ZFSet.pair γ ξ ∧ ∃ r ∈ poset.P, ZFSet.pair γ (ZFSet.pair r ξ) ∈ sel)
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hpMapM : pMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair γ r ∧
          ∃ ξ ∈ ρ 1, ∃ pr ∈ ρ 3, pr = ZFSet.pair r ξ ∧ ZFSet.pair γ pr ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 6 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 8))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, poset.P, P1, sel] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact hP1M
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun hr => and_congr_right fun _ =>
        exists_congr fun ξ => and_congr_right fun hξ =>
        ⟨fun ⟨_, _, hEq, hM⟩ => hEq ▸ hM, fun hM =>
          ⟨ZFSet.pair r ξ, ZFSet.pair_mem_prod.mpr ⟨hr, hξ⟩, rfl, hM⟩⟩)
      (TransitiveModel.prod_mem h1M poset.P_mem)
  have hξMapM : ξMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ρ 0 = ZFSet.pair γ ξ ∧
          ∃ r ∈ ρ 2, ∃ pr ∈ ρ 3, pr = ZFSet.pair r ξ ∧ ZFSet.pair γ pr ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 8))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, poset.P, P1, sel] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact hP1M
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun _ =>
        exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun hr =>
        ⟨fun ⟨_, _, hEq, hM⟩ => hEq ▸ hM, fun hM =>
          ⟨ZFSet.pair r ξ, ZFSet.pair_mem_prod.mpr ⟨hr, hξ⟩, rfl, hM⟩⟩)
      (TransitiveModel.prod_mem h1M h1M)
  have hpMapFunc : ZFSet.IsFunc (aleph1In M) poset.P pMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    obtain ⟨pr, hγpr, hU⟩ := hSelFunc.2 γ hγ
    obtain ⟨r, hrP, ξ, hξ1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hγpr)).2
    refine ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hrP⟩, γ, hγ, r, hrP, rfl,
      ξ, hξ1, hγpr⟩, fun r' hr' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, ξ', _, hγpr'⟩ := ZFSet.mem_sep.mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (ZFSet.pair_inj.mp (hU _ hγpr')).1
  have hξMapFunc : ZFSet.IsFunc (aleph1In M) (aleph1In M) ξMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    obtain ⟨pr, hγpr, hU⟩ := hSelFunc.2 γ hγ
    obtain ⟨r, hrP, ξ, hξ1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hγpr)).2
    refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hξ1⟩, γ, hγ, ξ, hξ1, rfl,
      r, hrP, hγpr⟩, fun ξ' hξ' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, r', _, hγpr'⟩ := ZFSet.mem_sep.mp hξ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (ZFSet.pair_inj.mp (hU _ hγpr')).2
  refine ⟨pMap, hpMapM, ξMap, hξMapM, hpMapFunc, hξMapFunc, fun γ hγ => ?_⟩
  obtain ⟨pr, hγpr, _⟩ := hSelFunc.2 γ hγ
  obtain ⟨r, hrP, ξ, hξ1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hγpr)).2
  have hp1 : apply pMap γ = r := apply_eq_of_mem (isFunction_of_isFunc hpMapFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hrP⟩, γ, hγ, r, hrP, rfl, ξ, hξ1, hγpr⟩)
  have hξ2 : apply ξMap γ = ξ := apply_eq_of_mem (isFunction_of_isFunc hξMapFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hξ1⟩, γ, hγ, ξ, hξ1, rfl, r, hrP, hγpr⟩)
  rw [hp1, hξ2]; exact hSelSpec γ hγ r hrP ξ hξ1 hγpr

/-- There are an uncountable `B₀ ⊆ ω₁` and a function `pOf` on `B₀` which sends `ξ` to a condition
below `p` and below a member of `F(ξ)`. The function `domOf`, which sends `ξ` to the domain of this
condition, also belongs to `M`. -/
private theorem cohen_clubStar_build_domOf {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ F p pMap ξMap : ZFSet.{u}} (hκM : κ ∈ M)
    (hpMapM : pMap ∈ M) (hξMapM : ξMap ∈ M)
    (hpMapFunc : ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P pMap)
    (hξMapFunc : ZFSet.IsFunc (aleph1In M) (aleph1In M) ξMap)
    (hPickSpec : ∀ γ ∈ aleph1In M,
      (cohenPoset M κ hκM).Le (apply pMap γ) p ∧ γ ∈ apply ξMap γ ∧
      ∃ q ∈ apply F (apply ξMap γ), (cohenPoset M κ hκM).Le (apply pMap γ) q) :
    let poset := cohenPoset M κ hκM
    ∃ B₀ ∈ M, B₀ ⊆ aleph1In M ∧ ¬ IsCountableIn M B₀ ∧
      ∃ pOf ∈ M, ZFSet.IsFunc B₀ poset.P pOf ∧
        (∀ ξ ∈ B₀, poset.Le (apply pOf ξ) p ∧ ∃ q ∈ apply F ξ, poset.Le (apply pOf ξ) q) ∧
        ∃ domOf ∈ M,
          ZFSet.IsFunc B₀ (finSubsetsIn M (ZFSet.prod κ ZFSet.omega)) domOf ∧
          ∀ ξ ∈ B₀, apply domOf ξ = dom (apply pOf ξ) := by
  let poset := cohenPoset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega ∈ M := TransitiveModel.prod_mem hκM hW
  let B₀ := ran ξMap
  have hB₀M : B₀ ∈ M := ran_mem hξMapM
  have hB₀Sub : B₀ ⊆ aleph1In M := fun ξ hξ => by
    obtain ⟨γ, hγξ⟩ := mem_ran.mp hξ
    exact (ZFSet.pair_mem_prod.mp (hξMapFunc.1 hγξ)).2
  have hB₀Unc : ¬ IsCountableIn M B₀ := by
    intro hCnt
    obtain ⟨δ₀, hδ₀1, hδ₀B⟩ := exists_bound_of_isCountableIn_aleph1 hB₀M hB₀Sub hCnt
    have hξIn : apply ξMap δ₀ ∈ B₀ := mem_ran.mpr ⟨δ₀,
      pair_apply_mem (isFunction_of_isFunc hξMapFunc)
      ((dom_eq_of_isFunc hξMapFunc).symm ▸ hδ₀1)⟩
    exact ZFSet.mem_asymm (hPickSpec δ₀ hδ₀1).2.1 (hδ₀B _ hξIn)
  -- Map each `ξ ∈ B₀` to the least `γ ∈ ω₁` with `ξMap(γ) = ξ`, then take `dom(pMap(γ))`.
  let invξ := ZFSet.sep (fun z => ∃ ξ ∈ B₀, ∃ γ ∈ aleph1In M, z = ZFSet.pair ξ γ ∧
      ZFSet.pair γ ξ ∈ ξMap ∧ ∀ γ' ∈ γ, ZFSet.pair γ' ξ ∉ ξMap)
    (ZFSet.prod B₀ (aleph1In M))
  have hInvM : invξ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair ξ γ ∧
          ZFSet.pair γ ξ ∈ ρ 3 ∧ ∀ γ' ∈ γ, ZFSet.pair γ' ξ ∉ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [B₀, aleph1In M, ξMap] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hB₀M h1M)
  have hInvFunc : ZFSet.IsFunc B₀ (aleph1In M) invξ := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨γ₀, hγ₀ξ⟩ := mem_ran.mp hξ
    have hγ₀1 := (ZFSet.pair_mem_prod.mp (hξMapFunc.1 hγ₀ξ)).1
    let S : Set Ordinal.{u} :=
      { rk | ∃ γ ∈ aleph1In M, rk = γ.rank ∧ ZFSet.pair γ ξ ∈ ξMap }
    obtain ⟨γ, hγ1, hγrk, hγξ⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
      ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀ξ⟩
    have hMin : ∀ γ' ∈ γ, ZFSet.pair γ' ξ ∉ ξMap := fun γ' hγ' hγ'ξ =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', rfl, hγ'ξ⟩
        (hγrk ▸ ZFSet.rank_lt_of_mem hγ')
    refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hγ1⟩, ξ, hξ, γ, hγ1, rfl,
      hγξ, hMin⟩, fun γ' hγ' => ?_⟩
    obtain ⟨_, _, _, _, hγ'1, hp, hγ'ξ, hMin'⟩ := ZFSet.mem_sep.mp hγ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ'1)
        (isOrdinal_aleph1In.mem hγ1) with hlt | heq | hgt
    · exact (hMin γ' hlt hγ'ξ).elim
    · exact heq
    · exact (hMin' γ hgt hγξ).elim
  -- Now `pOf : B₀ → poset.P` sends `ξ ∈ B₀` to `pMap(invξ(ξ))`, and `domOf : B₀ → Fin(κ × ω)`.
  let pOf := compFunc B₀ (aleph1In M) poset.P invξ pMap
  have hpOfM : pOf ∈ M := compFunc_mem hB₀M h1M poset.P_mem hInvM hpMapM
  have hpOfFunc : ZFSet.IsFunc B₀ poset.P pOf := isFunc_compFunc hInvFunc hpMapFunc
  have hpOfSpec : ∀ ξ ∈ B₀, poset.Le (apply pOf ξ) p ∧
      ∃ q ∈ apply F ξ, poset.Le (apply pOf ξ) q := by
    intro ξ hξ
    have hγ1 : apply invξ ξ ∈ aleph1In M := apply_mem_codomain hInvFunc hξ
    have hγPair := pair_apply_mem (isFunction_of_isFunc hInvFunc)
      ((dom_eq_of_isFunc hInvFunc).symm ▸ hξ)
    have hξEq : apply ξMap (apply invξ ξ) = ξ := by
      obtain ⟨_, _, _, _, _, hp, hγξ, _⟩ := ZFSet.mem_sep.mp hγPair
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact apply_eq_of_mem (isFunction_of_isFunc hξMapFunc) hγξ
    have hAppEq : apply pOf ξ = apply pMap (apply invξ ξ) := by
      have hpPair : ZFSet.pair ξ (apply pMap (apply invξ ξ)) ∈ pOf :=
        pair_mem_compFunc.mpr ⟨hξ, apply_mem_codomain hpMapFunc hγ1, apply invξ ξ, hγ1, hγPair,
          pair_apply_mem (isFunction_of_isFunc hpMapFunc)
            ((dom_eq_of_isFunc hpMapFunc).symm ▸ hγ1)⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hpOfFunc) hpPair
    rw [hAppEq]
    have hSp := hPickSpec (apply invξ ξ) hγ1
    rw [hξEq] at hSp
    exact ⟨hSp.1, hSp.2.2⟩
  let domOf := ZFSet.sep (fun z => ∃ ξ ∈ B₀, ∃ d ∈ finSubsetsIn M (ZFSet.prod κ ZFSet.omega),
      z = ZFSet.pair ξ d ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ pOf ∧
        (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d)
    (ZFSet.prod B₀ (finSubsetsIn M (ZFSet.prod κ ZFSet.omega)))
  have hDomOfM : domOf ∈ M := by
    have hFinM := finSubsetsIn_mem (M := M) hκWM
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair ξ d ∧
          ∃ q ∈ ρ 3, ZFSet.pair ξ q ∈ ρ 4 ∧
            (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [B₀, finSubsetsIn M (ZFSet.prod κ ZFSet.omega), poset.P, pOf] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hB₀M
        · exact hFinM
        · exact poset.P_mem
        · exact hpOfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hB₀M hFinM)
  have hDomOfFunc : ZFSet.IsFunc B₀ (finSubsetsIn M (ZFSet.prod κ ZFSet.omega)) domOf := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hqP : apply pOf ξ ∈ poset.P := apply_mem_codomain hpOfFunc hξ
    have hqPair :=
      pair_apply_mem (isFunction_of_isFunc hpOfFunc) ((dom_eq_of_isFunc hpOfFunc).symm ▸ hξ)
    obtain ⟨hqM, hqSub, _, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
    have hDomSub : dom (apply pOf ξ) ⊆ ZFSet.prod κ ZFSet.omega := fun x hx => by
      obtain ⟨y, hxy⟩ := mem_dom.mp hx; exact (ZFSet.pair_mem_prod.mp (hqSub hxy)).1
    have hdIn : dom (apply pOf ξ) ∈ finSubsetsIn M (ZFSet.prod κ ZFSet.omega) :=
      (mem_finSubsetsIn hκWM).mpr ⟨dom_mem hqM, hDomSub, hqFin⟩
    refine ⟨dom (apply pOf ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hdIn⟩,
      ξ, hξ, dom (apply pOf ξ), hdIn, rfl, apply pOf ξ, hqP, hqPair, fun _ h => h, fun _ h => h⟩,
      fun d' hd' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, q', _, hξq', h1, h2⟩ := ZFSet.mem_sep.mp hd'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hqEq : q' = apply pOf ξ := (isFunction_of_isFunc hpOfFunc).2 ξ q' _ hξq' hqPair
    subst hqEq; exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
  have hDomOfApp : ∀ ξ ∈ B₀, apply domOf ξ = dom (apply pOf ξ) := by
    intro ξ hξ
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hDomOfFunc) ((dom_eq_of_isFunc hDomOfFunc).symm ▸ hξ)
    obtain ⟨_, _, _, _, _, hpq, q, _, hξq, h1, h2⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hqEq : q = apply pOf ξ := (apply_eq_of_mem (isFunction_of_isFunc hpOfFunc) hξq).symm
    subst hqEq; exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
  exact ⟨B₀, hB₀M, hB₀Sub, hB₀Unc, pOf, hpOfM, hpOfFunc, hpOfSpec, domOf, hDomOfM, hDomOfFunc,
    hDomOfApp⟩

/-- There is an uncountable `J ⊆ B₀` such that the domains of the conditions `pOf ξ` with `ξ ∈ J`
form a `Δ`-system with root `R` and all these conditions have the same restriction `r₀` to `R`. The
union `p ∪ r₀` is a condition below `p`. -/
private theorem cohen_clubStar_pigeonhole {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ F p B₀ pOf domOf : ZFSet.{u}} (hκM : κ ∈ M)
    (hpP : p ∈ (cohenPoset M κ hκM).P) (hB₀M : B₀ ∈ M) (hB₀Sub : B₀ ⊆ aleph1In M)
    (hB₀Unc : ¬ IsCountableIn M B₀) (hpOfM : pOf ∈ M)
    (hpOfFunc : ZFSet.IsFunc B₀ (cohenPoset M κ hκM).P pOf)
    (hpOfSpec : ∀ ξ ∈ B₀, (cohenPoset M κ hκM).Le (apply pOf ξ) p ∧
      ∃ q ∈ apply F ξ, (cohenPoset M κ hκM).Le (apply pOf ξ) q)
    (hDomOfM : domOf ∈ M)
    (hDomOfFunc : ZFSet.IsFunc B₀ (finSubsetsIn M (ZFSet.prod κ ZFSet.omega)) domOf)
    (hDomOfApp : ∀ ξ ∈ B₀, apply domOf ξ = dom (apply pOf ξ)) :
    let poset := cohenPoset M κ hκM
    ∃ I ∈ M, I ⊆ B₀ ∧ ∃ R ∈ M,
      (∀ ξ₁ ∈ I, ∀ ξ₂ ∈ I, ξ₁ ≠ ξ₂ → apply domOf ξ₁ ∩ apply domOf ξ₂ = R) ∧
      ∃ r₀ ∈ M, ∃ J ∈ M, J ⊆ I ∧ J ⊆ aleph1In M ∧ ¬ IsCountableIn M J ∧
        (∀ ξ ∈ J, r₀ ⊆ apply pOf ξ ∧ restrict (apply pOf ξ) R = r₀) ∧
        p ∪ r₀ ∈ poset.P ∧ poset.Le (p ∪ r₀) p := by
  let poset := cohenPoset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega ∈ M := TransitiveModel.prod_mem hκM hW
  have hpM : p ∈ M := TransitiveModel.trans poset.P_mem hpP
  obtain ⟨I, hIM, hISub, hIUnc, R, hRM, hRFin, hRSub, hDelta⟩ :=
    exists_uncountable_delta_subset hB₀M hκWM hDomOfM hB₀Unc hDomOfFunc
  -- Pigeonhole on the finite set `funsIn M R 2` (mapping `ξ ∈ I` to `restrict (apply pOf ξ) R`)!
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hFR2M := TransitiveModel.funsIn_mem (M := M) hRM h2M
  have hFR2Cnt : IsCountableIn M (TransitiveModel.funsIn M R (zfNat.{u} 2)) :=
    isCountableIn_funsIn_of_isFiniteIn hRM h2M hRFin
      (isCountableIn_of_isFiniteIn h2M (isFiniteIn_zfNat 2))
  let restMap := ZFSet.sep (fun z => ∃ ξ ∈ I,
      ∃ g ∈ TransitiveModel.funsIn M R (zfNat.{u} 2), z = ZFSet.pair ξ g ∧
        ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ pOf ∧
          (∀ x ∈ g, x ∈ q ∧ ∃ a ∈ R, ∃ b ∈ zfNat.{u} 2, x = ZFSet.pair a b) ∧
          (∀ x ∈ q, (∃ a ∈ R, ∃ b ∈ zfNat.{u} 2, x = ZFSet.pair a b) → x ∈ g))
    (ZFSet.prod I (TransitiveModel.funsIn M R (zfNat.{u} 2)))
  have hRestM : restMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair ξ g ∧
          ∃ q ∈ ρ 3, ZFSet.pair ξ q ∈ ρ 4 ∧
            (∀ x ∈ g, x ∈ q ∧ ∃ a ∈ ρ 5, ∃ b ∈ ρ 6, x = ZFSet.pair a b) ∧
            (∀ x ∈ q, (∃ a ∈ ρ 5, ∃ b ∈ ρ 6, x = ZFSet.pair a b) → x ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
            (PureDelta0.bex 9 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 0 ((PureDelta0.bex 9 (PureDelta0.bex 11
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [I, TransitiveModel.funsIn M R (zfNat.{u} 2), poset.P, pOf, R, zfNat.{u} 2]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hIM
        · exact hFR2M
        · exact poset.P_mem
        · exact hpOfM
        · exact hRM
        · exact h2M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hIM hFR2M)
  -- Note: `R ⊆ dom (pOf ξ)` for every `ξ ∈ I` (since `I` has ≥ 2 elements — in fact is
  -- uncountable!).
  have hRSubDom : ∀ ξ ∈ I, R ⊆ dom (apply pOf ξ) := by
    intro ξ hξ
    have hExOther : ∃ η ∈ I, η ≠ ξ := by
      by_contra hNo; push Not at hNo
      have hISubS : I ⊆ {ξ} := fun η hη => ZFSet.mem_singleton.mpr (hNo η hη)
      exact hIUnc (isCountableIn_of_subset hIM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hIM hξ)) hISubS
        (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (TransitiveModel.trans hIM hξ))
          (isFiniteIn_insert (TransitiveModel.trans hIM hξ) (TransitiveModel.empty_mem M)
            isFiniteIn_empty)))
    obtain ⟨η, hη, hne⟩ := hExOther
    have hEq := hDelta ξ hξ η hη hne.symm
    rw [hDomOfApp ξ (hISub hξ), hDomOfApp η (hISub hη)] at hEq
    intro x hx; exact (ZFSet.mem_inter.mp (hEq.symm ▸ hx)).1
  have hRestFunc : ZFSet.IsFunc I (TransitiveModel.funsIn M R (zfNat.{u} 2)) restMap := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hqP := apply_mem_codomain hpOfFunc (hISub hξ)
    have hqPair :=
      pair_apply_mem (isFunction_of_isFunc hpOfFunc) ((dom_eq_of_isFunc hpOfFunc).symm ▸ hISub hξ)
    obtain ⟨hqM, hqSub, hqFn, _⟩ := (mem_cohenPoset_P hκM).mp hqP
    let g := restrict (apply pOf ξ) R
    have hgM : g ∈ M := restrict_mem hqM hRM
    have hgFunc : ZFSet.IsFunc R (zfNat.{u} 2) g := by
      refine ⟨fun z hz => ?_, fun a ha => ?_⟩
      · obtain ⟨hzq, a, haR, b, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨haR, (ZFSet.pair_mem_prod.mp (hqSub hzq)).2⟩
      · obtain ⟨b, hab⟩ := mem_dom.mp (hRSubDom ξ hξ ha)
        exact ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩,
          fun b' hb' => hqFn.2 a b' b (mem_restrict.mp hb').1 hab⟩
    have hgIn : g ∈ TransitiveModel.funsIn M R (zfNat.{u} 2) :=
      (TransitiveModel.mem_funsIn hRM h2M).mpr ⟨hgM, hgFunc⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hgIn⟩, ξ, hξ, g, hgIn, rfl,
      apply pOf ξ, hqP, hqPair,
      fun x hx => let ⟨hxq, a, haR, b, hEq⟩ := mem_restrict.mp hx
        ⟨hxq, a, haR, b, (ZFSet.pair_mem_prod.mp (hqSub (hEq ▸ hxq))).2, hEq⟩,
      fun x hxq ⟨a, haR, b, _, hEq⟩ => mem_restrict.mpr ⟨hxq, a, haR, b, hEq⟩⟩, fun g' hg' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, q', _, hξq', h1, h2⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hqEq : q' = apply pOf ξ := (isFunction_of_isFunc hpOfFunc).2 ξ q' _ hξq' hqPair
    subst hqEq
    ext x; constructor
    · intro hx; obtain ⟨hxq, a, haR, b, _, rfl⟩ := h1 x hx
      exact mem_restrict.mpr ⟨hxq, a, haR, b, rfl⟩
    · intro hx; obtain ⟨hxq, a, haR, b, rfl⟩ := mem_restrict.mp hx
      exact h2 _ hxq ⟨a, haR, b, (ZFSet.pair_mem_prod.mp (hqSub hxq)).2, rfl⟩
  obtain ⟨r₀, hr₀In, hJUnc⟩ :=
    pigeonhole_uncountable_to_countable hIM hFR2M hRestM hIUnc hFR2Cnt hRestFunc
  let J := ZFSet.sep (fun ξ => ZFSet.pair ξ r₀ ∈ restMap) I
  have hJM : J ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [r₀, restMap]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact TransitiveModel.trans hFR2M hr₀In
        · exact hRestM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hIM
  have hJSub : J ⊆ aleph1In M := fun ξ hξ => hB₀Sub (hISub (ZFSet.mem_sep.mp hξ).1)
  have hr₀SubOf : ∀ ξ ∈ J, r₀ ⊆ apply pOf ξ ∧ restrict (apply pOf ξ) R = r₀ := by
    intro ξ hξ
    obtain ⟨hξI, hξr₀⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨_, _, _, _, _, hpq, q, hqP, hξq, h1, h2⟩ := ZFSet.mem_sep.mp hξr₀
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hqEq : q = apply pOf ξ := (apply_eq_of_mem (isFunction_of_isFunc hpOfFunc) hξq).symm
    subst hqEq
    have hqSub := ((mem_cohenPoset_P hκM).mp hqP).2.1
    refine ⟨fun x hx => (h1 x hx).1, ZFSet.ext fun x => ?_⟩
    constructor
    · intro hx; obtain ⟨hxq, a, haR, b, rfl⟩ := mem_restrict.mp hx
      exact h2 _ hxq ⟨a, haR, b, (ZFSet.pair_mem_prod.mp (hqSub hxq)).2, rfl⟩
    · intro hx; obtain ⟨hxq, a, haR, b, _, rfl⟩ := h1 x hx
      exact mem_restrict.mpr ⟨hxq, a, haR, b, rfl⟩
  -- Notice `r := p ∪ r₀ ∈ poset.P` extends `p`, and for every `ξ ∈ J`, `p ∪ r₀ ⊆ apply pOf ξ`!
  -- Wait: pick ANY `ξ₀ ∈ J` — since `p ⊆ apply pOf ξ₀` and `r₀ ⊆ apply pOf ξ₀`, `r := p ∪ r₀ ⊆
  -- apply pOf ξ` for ALL `ξ ∈ J`!!
  have hJNe : ∃ ξ₀ ∈ J, True := by
    by_contra hNo; push Not at hNo
    have hJE : J = ∅ := ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    have hJCnt : IsCountableIn M J := hJE.symm ▸ isCountableIn_empty
    exact hJUnc hJCnt
  obtain ⟨ξ₀, hξ₀J, _⟩ := hJNe
  have hrP : p ∪ r₀ ∈ poset.P := by
    have hpOf0P := apply_mem_codomain hpOfFunc (hISub (ZFSet.mem_sep.mp hξ₀J).1)
    have hSub0 : p ∪ r₀ ⊆ apply pOf ξ₀ := fun x hx =>
      (ZFSet.mem_union.mp hx).elim
        (fun hxp =>
          ((cohenPoset_le_iff hκM).mp (hpOfSpec ξ₀ (hISub (ZFSet.mem_sep.mp hξ₀J).1)).1).2.2 hxp)
        (fun hxr => (hr₀SubOf ξ₀ hξ₀J).1 hxr)
    obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hpOf0P
    have hrM : p ∪ r₀ ∈ M := TransitiveModel.union_mem hpM (TransitiveModel.trans hFR2M hr₀In)
    refine (mem_cohenPoset_P hκM).mpr ⟨hrM, fun x hx => hqSub (hSub0 hx),
      ⟨fun x hx => hqFn.1 x (hSub0 hx), fun a b₁ b₂ h1 h2 => hqFn.2 a b₁ b₂ (hSub0 h1) (hSub0 h2)⟩,
      isFiniteIn_of_subset (dom_mem hrM) (dom_mem hqM) (fun a ha => by
        obtain ⟨b, hab⟩ := mem_dom.mp ha; exact mem_dom.mpr ⟨b, hSub0 hab⟩) hqFin⟩
  have hrLeP : poset.Le (p ∪ r₀) p :=
    (cohenPoset_le_iff hκM).mpr ⟨hrP, hpP, fun x hx => ZFSet.mem_union.mpr (Or.inl hx)⟩
  -- Notice: for EVERY `ξ ∈ J`, `p ⊆ apply pOf ξ`, so `dom p ⊆ dom (apply pOf ξ)`!
  -- Since `J` is uncountable, for distinct `ξ₁, ξ₂ ∈ J`, `dom p ⊆ dom (pOf ξ₁) ∩ dom (pOf ξ₂) = R`!
  -- Hence `r = p ∪ r₀` satisfies `dom r ⊆ R` (in fact `r = r₀`)!!
  -- Even better: `r ⊆ apply pOf ξ` for EVERY `ξ ∈ J`!
  have hrSubOf : ∀ ξ ∈ J, p ∪ r₀ ⊆ apply pOf ξ := fun ξ hξ x hx =>
    (ZFSet.mem_union.mp hx).elim
      (fun hxp =>
        ((cohenPoset_le_iff hκM).mp (hpOfSpec ξ (hISub (ZFSet.mem_sep.mp hξ).1)).1).2.2 hxp)
      (fun hxr => (hr₀SubOf ξ hξ).1 hxr)
  exact ⟨I, hIM, hISub, R, hRM, hDelta, r₀, TransitiveModel.trans hFR2M hr₀In,
    J, hJM, fun _ hx => (ZFSet.mem_sep.mp hx).1, hJSub, hJUnc, hr₀SubOf, hrP, hrLeP⟩

/-- If the points of the ladder at `α` which lie in `J` are cofinal in `α`, then infinitely many of
them lie above `β`. -/
private theorem cohen_clubStar_k_inf {M : Set ZFSet.{u}} [TransitiveModel M]
    {L α β J : ZFSet.{u}} (hLM : L ∈ M) (hα1 : α ∈ aleph1In M) (hαLim : IsLimitOrdinal α)
    (hLad : IsLadder α (apply L α)) (hβα : β ∈ α) (hJM : J ∈ M)
    (hαHit : ∀ γ ∈ α, ∃ n ∈ ZFSet.omega, γ ∈ apply (apply L α) n ∧ apply (apply L α) n ∈ J) :
    let K := ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
        ZFSet.pair n ξ ∈ apply L α) J
    K ∈ M ∧ ¬ IsFiniteIn M K := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hLαM : apply L α ∈ M := apply_mem hLM (TransitiveModel.trans h1M hα1)
  let K := ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
      ZFSet.pair n ξ ∈ apply L α) J
  have hKM : K ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ZFSet.pair n (ρ 0) ∈ ρ 2 ∧ ρ 3 ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.mem 4 1))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, apply L α, β] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hW
      · exact hLαM
      · exact TransitiveModel.trans (TransitiveModel.trans h1M hα1) hβα)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun hn => ?_
      constructor
      · rintro ⟨hnξ, hβξ⟩
        rw [apply_eq_of_mem (isFunction_of_isFunc hLad.2.1) hnξ]; exact ⟨hβξ, hnξ⟩
      · rintro ⟨hβl, hnξ⟩
        rw [apply_eq_of_mem (isFunction_of_isFunc hLad.2.1) hnξ] at hβl; exact ⟨hnξ, hβl⟩) hJM
  have hKInf : ¬ IsFiniteIn M K := by
    intro hKFin
    -- Any finite subset `K` of ordinals `< α` has a maximum `μ < α`, contradicting cofinality!
    have hKSubα : K ⊆ α := fun ξ hξ => by
      obtain ⟨_, n, hn, _, hnξ⟩ := ZFSet.mem_sep.mp hξ
      exact (ZFSet.pair_mem_prod.mp (hLad.2.1.1 hnξ)).2
    obtain ⟨k, e, heM, heBij⟩ := hKFin
    -- Prove by induction on `k` that `∃ γ ∈ α, ∀ ξ ∈ K, ξ ∈ γ ∨ ξ = γ`.
    have hBound : ∃ γ ∈ α, β ∈ γ ∧ ∀ ξ ∈ K, ξ ∈ γ ∨ ξ = γ := by
      have hAux : ∀ (n : ℕ) (S : ZFSet.{u}), S ∈ M → S ⊆ α →
          (∃ f ∈ M, IsBijection (zfNat.{u} n) S f) →
          ∃ γ ∈ α, β ∈ γ ∧ ∀ ξ ∈ S, ξ ∈ γ ∨ ξ = γ := by
        intro n; induction n with
        | zero =>
          intro S _ _ ⟨f, _, hfBij⟩
          refine ⟨insert β β, hαLim.2.2 β hβα, ZFSet.mem_insert _ _, fun ξ hξ => ?_⟩
          obtain ⟨i, hi, _⟩ := hfBij.2.2 ξ hξ; exact (ZFSet.notMem_empty _ hi).elim
        | succ m ih =>
          intro S hSM hSSub ⟨f, hfM, hfBij⟩
          have hmM : zfNat.{u} m ∈ M := TransitiveModel.trans hW (zfNat_mem_omega m)
          have hmMem : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
          obtain ⟨y₀, hmY₀, _⟩ := hfBij.1.1.2 (zfNat m) hmMem
          have hy₀S : y₀ ∈ S := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hmY₀)).2
          let S' := S \ {y₀}
          have hS'M : S' ∈ M :=
            TransitiveModel.sdiff_mem hSM (TransitiveModel.singleton_mem
              (TransitiveModel.trans hSM hy₀S))
          let f' := restrict f (zfNat.{u} m)
          have hf'M : f' ∈ M := restrict_mem hfM hmM
          have hf'Bij : IsBijection (zfNat.{u} m) S' f' := by
            have hf'F : ZFSet.IsFunc (zfNat.{u} m) S' f' :=
              ⟨fun z hz => by
                obtain ⟨hzf, i, hi, y, rfl⟩ := mem_restrict.mp hz
                have hyS := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hzf)).2
                refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyS, fun hSing => ?_⟩⟩
                rw [ZFSet.mem_singleton.mp hSing] at hzf
                exact ZFSet.mem_irrefl i (hfBij.1.2 i (ZFSet.mem_insert_of_mem _ hi)
                  (zfNat m) hmMem y₀ hy₀S hzf hmY₀ ▸ hi),
               fun i hi => let ⟨y, hiy, hu⟩ := hfBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
                ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' =>
                  hu y' (mem_restrict.mp hy').1⟩⟩
            refine ⟨⟨hf'F, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
              hfBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
                (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
              hf'F, fun y hy => ?_⟩
            obtain ⟨hyS, hyne⟩ := ZFSet.mem_sdiff.mp hy
            obtain ⟨i, hi, hiy⟩ := hfBij.2.2 y hyS
            rcases ZFSet.mem_insert_iff.mp hi with rfl | him
            · exact (hyne (ZFSet.mem_singleton.mpr
                ((isFunction_of_isFunc hfBij.1.1).2 (zfNat m) y y₀ hiy hmY₀))).elim
            · exact ⟨i, him, mem_restrict.mpr ⟨hiy, i, him, y, rfl⟩⟩
          obtain ⟨γ₁, hγ₁α, hβγ₁, hγ₁Bound⟩ := ih S' hS'M (fun x hx =>
            hSSub (ZFSet.mem_sdiff.mp hx).1)
            ⟨f', hf'M, hf'Bij⟩
          rcases ZFSet.IsOrdinal.mem_trichotomous (hαLim.1.mem (hSSub hy₀S))
              (hαLim.1.mem hγ₁α) with hlt | heq | hgt
          · refine ⟨γ₁, hγ₁α, hβγ₁, fun ξ hξ => ?_⟩
            by_cases hEq : ξ = y₀
            · exact Or.inl (hEq ▸ hlt)
            · exact hγ₁Bound ξ (ZFSet.mem_sdiff.mpr ⟨hξ, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
          · refine ⟨γ₁, hγ₁α, hβγ₁, fun ξ hξ => ?_⟩
            by_cases hEq : ξ = y₀
            · exact Or.inr (hEq.trans heq)
            · exact hγ₁Bound ξ (ZFSet.mem_sdiff.mpr ⟨hξ, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
          · refine ⟨y₀, hSSub hy₀S, (hαLim.1.mem (hSSub hy₀S)).isTransitive _ hgt hβγ₁, fun ξ hξ =>
              ?_⟩
            by_cases hEq : ξ = y₀
            · exact Or.inr hEq
            · rcases hγ₁Bound ξ (ZFSet.mem_sdiff.mpr ⟨hξ, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
                with h1 | h2
              · exact Or.inl ((hαLim.1.mem (hSSub hy₀S)).isTransitive _ hgt h1)
              · exact Or.inl (h2 ▸ hgt)
      exact hAux k K hKM hKSubα ⟨e, heM, heBij⟩
    obtain ⟨γ, hγα, hβγ, hBoundK⟩ := hBound
    obtain ⟨n, hnW, hγln, hlnJ⟩ := hαHit γ hγα
    have hlnK : apply (apply L α) n ∈ K := by
      refine ZFSet.mem_sep.mpr ⟨hlnJ, n, hnW,
        (hαLim.1.mem (apply_mem_codomain hLad.2.1 hnW)).isTransitive _ hγln hβγ,
        pair_apply_mem (isFunction_of_isFunc hLad.2.1) ((dom_eq_of_isFunc hLad.2.1).symm ▸ hnW)⟩
    rcases hBoundK _ hlnK with hlt | heq
    · exact ZFSet.mem_asymm hγln hlt
    · exact ZFSet.mem_irrefl γ (heq ▸ hγln)
  exact ⟨hKM, hKInf⟩

/-- Every condition `t ≤ p ∪ r₀` has an extension below a member of `F(ξ)` for some point `ξ` of the
ladder at `α` above `β`. The proof takes `ξ ∈ J` such that `dom (pOf ξ)` is disjoint from
`dom t \ R`. -/
private theorem cohen_clubStar_disjoint_hit {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ L F p B₀ I R pOf domOf r₀ J α β t : ZFSet.{u}} (hκM : κ ∈ M)
    (hISub : I ⊆ B₀) (hRM : R ∈ M)
    (hDelta : ∀ ξ₁ ∈ I, ∀ ξ₂ ∈ I, ξ₁ ≠ ξ₂ → apply domOf ξ₁ ∩ apply domOf ξ₂ = R)
    (hpOfFunc : ZFSet.IsFunc B₀ (cohenPoset M κ hκM).P pOf)
    (hpOfSpec : ∀ ξ ∈ B₀, (cohenPoset M κ hκM).Le (apply pOf ξ) p ∧
      ∃ q ∈ apply F ξ, (cohenPoset M κ hκM).Le (apply pOf ξ) q)
    (hDomOfM : domOf ∈ M)
    (hDomOfFunc : ZFSet.IsFunc B₀ (finSubsetsIn M (ZFSet.prod κ ZFSet.omega)) domOf)
    (hDomOfApp : ∀ ξ ∈ B₀, apply domOf ξ = dom (apply pOf ξ))
    (hJSubI : J ⊆ I)
    (hr₀SubOf : ∀ ξ ∈ J, r₀ ⊆ apply pOf ξ ∧ restrict (apply pOf ξ) R = r₀)
    (hLad : IsLadder α (apply L α))
    (htP : t ∈ (cohenPoset M κ hκM).P)
    (htr : (cohenPoset M κ hκM).Le t (p ∪ r₀))
    (hKM : ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
      ZFSet.pair n ξ ∈ apply L α) J ∈ M)
    (hKInf : ¬ IsFiniteIn M (ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
      ZFSet.pair n ξ ∈ apply L α) J)) :
    let poset := cohenPoset M κ hκM
    ∃ u ∈ poset.P, poset.Le u t ∧ ∃ n ∈ ZFSet.omega,
      β ∈ apply (apply L α) n ∧ ∃ q ∈ apply F (apply (apply L α) n), poset.Le u q := by
  let poset := cohenPoset M κ hκM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega ∈ M := TransitiveModel.prod_mem hκM hW
  let K := ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
      ZFSet.pair n ξ ∈ apply L α) J
  obtain ⟨htM, htSub, _, htFin⟩ := (mem_cohenPoset_P hκM).mp htP
  let T := dom t \ R
  have hTM : T ∈ M := TransitiveModel.sdiff_mem (dom_mem htM) hRM
  have hTFin : IsFiniteIn M T := isFiniteIn_sdiff (dom_mem htM) hRM htFin
  -- Build `hit : { ξ ∈ K | ∃ x ∈ T, x ∈ dom(pOf ξ) \ R } → T` by picking the `≤`-least `x ∈ T`!
  obtain ⟨δT, hδTM, hδTOrd, eT, heTM, heTBij⟩ := exists_hasBijectionIn_ordinal (M := M) hTM
  let hit := ZFSet.sep (fun z => ∃ ξ ∈ K, ∃ x ∈ T, z = ZFSet.pair ξ x ∧
      ∃ d ∈ finSubsetsIn M (ZFSet.prod κ ZFSet.omega), ZFSet.pair ξ d ∈ domOf ∧
        x ∈ d ∧ ∃ i ∈ δT, ZFSet.pair i x ∈ eT ∧
          ∀ j ∈ i, ∀ x' ∈ T, ZFSet.pair j x' ∈ eT → x' ∉ d)
    (ZFSet.prod K T)
  have hHitM : hit ∈ M := by
    have hFinM := finSubsetsIn_mem (M := M) hκWM
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair ξ x ∧
          ∃ d ∈ ρ 3, ZFSet.pair ξ d ∈ ρ 4 ∧ x ∈ d ∧
            ∃ i ∈ ρ 5, ZFSet.pair i x ∈ ρ 6 ∧
              ∀ j ∈ i, ∀ x' ∈ ρ 2, ZFSet.pair j x' ∈ ρ 6 → x' ∉ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and ((PureDelta0.mem 1 0).and
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 2 10).and
            (PureDelta0.ball 0 (PureDelta0.ball 7
              ((PureDelta0.pair_mem 1 0 12).imp (PureDelta0.mem 0 3).not))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [K, T, finSubsetsIn M (ZFSet.prod κ ZFSet.omega), domOf, δT, eT]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hKM
        · exact hTM
        · exact hFinM
        · exact hDomOfM
        · exact hδTM
        · exact heTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hKM hTM)
  have hHitFunc : ZFSet.IsFunc (ZFSet.sep (fun ξ => ∃ x ∈ T, x ∈ dom (apply pOf ξ) \ R) K) T hit ∧
      ∀ ξ x, ZFSet.pair ξ x ∈ hit → x ∈ dom (apply pOf ξ) \ R := by
    refine ⟨⟨fun z hz => ?_, fun ξ hξ => ?_⟩, fun ξ x hzx => ?_⟩
    · obtain ⟨_, ξ, hξK, x, hxT, rfl, d, _, hξd, hxd, _⟩ := ZFSet.mem_sep.mp hz
      have hξB₀ := hISub (hJSubI (ZFSet.mem_sep.mp hξK).1)
      have hdEq : d = dom (apply pOf ξ) :=
        (apply_eq_of_mem (isFunction_of_isFunc hDomOfFunc) hξd).symm.trans (hDomOfApp ξ hξB₀)
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sep.mpr ⟨hξK, x, hxT, ZFSet.mem_sdiff.mpr ⟨hdEq ▸ hxd,
          (ZFSet.mem_sdiff.mp hxT).2⟩⟩, hxT⟩
    · obtain ⟨hξK, x₀, hx₀T, hx₀D⟩ := ZFSet.mem_sep.mp hξ
      have hξB₀ := hISub (hJSubI (ZFSet.mem_sep.mp hξK).1)
      have hdPair := pair_apply_mem (isFunction_of_isFunc hDomOfFunc)
        ((dom_eq_of_isFunc hDomOfFunc).symm ▸ hξB₀)
      have hdIn := (ZFSet.pair_mem_prod.mp (hDomOfFunc.1 hdPair)).2
      have hdEq := hDomOfApp ξ hξB₀
      obtain ⟨i₀, hi₀, hi₀x₀⟩ := heTBij.2.2 x₀ hx₀T
      let S : Set Ordinal.{u} :=
        { rk | ∃ i ∈ δT, rk = i.rank ∧ ∃ x ∈ T, ZFSet.pair i x ∈ eT ∧ x ∈ dom (apply pOf ξ) }
      obtain ⟨i, hiδ, hirk, x, hxT, hix, hxd⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨i₀.rank, i₀, hi₀, rfl, x₀, hx₀T, hi₀x₀, (ZFSet.mem_sdiff.mp hx₀D).1⟩
      have hMin : ∀ j ∈ i, ∀ x' ∈ T, ZFSet.pair j x' ∈ eT → x' ∉ dom (apply pOf ξ) :=
        fun j hj x' hx' hjx' hx'd =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨j, hδTOrd.isTransitive _ hiδ hj, rfl, x', hx', hjx', hx'd⟩
            (hirk ▸ ZFSet.rank_lt_of_mem hj)
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξK, hxT⟩, ξ, hξK, x, hxT, rfl,
        apply domOf ξ, hdIn, hdPair, hdEq.symm ▸ hxd, i, hiδ, hix, fun j hj x' hx' hjx' hmem =>
          hMin j hj x' hx' hjx' (hdEq ▸ hmem)⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, hx'T, hpq, d', _, hξd', hx'd', i', hi'δ, hi'x',
        hMin'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hd'Eq : d' = dom (apply pOf ξ) :=
        (apply_eq_of_mem (isFunction_of_isFunc hDomOfFunc) hξd').symm.trans hdEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδTOrd.mem hi'δ) (hδTOrd.mem hiδ) with hlt | heq |
        hgt
      · exact (hMin i' hlt x' hx'T hi'x' (hd'Eq ▸ hx'd')).elim
      · exact (isFunction_of_isFunc heTBij.1.1).2 i x' x (heq ▸ hi'x') hix
      · exact (hMin' i hgt x hxT hix (hd'Eq.symm ▸ hxd)).elim
    · obtain ⟨_, _, hξK, _, hxT, hpq, d, _, hξd, hxd, _⟩ := ZFSet.mem_sep.mp hzx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hξB₀ := hISub (hJSubI (ZFSet.mem_sep.mp hξK).1)
      have hdEq : d = dom (apply pOf ξ) :=
        (apply_eq_of_mem (isFunction_of_isFunc hDomOfFunc) hξd).symm.trans (hDomOfApp ξ hξB₀)
      exact ZFSet.mem_sdiff.mpr ⟨hdEq ▸ hxd, (ZFSet.mem_sdiff.mp hxT).2⟩
  obtain ⟨ξ, hξK, hξDisj⟩ := exists_disjoint_of_finite hKM hTM hTFin hKInf
    (F := fun ξ => dom (apply pOf ξ) \ R)
    (fun ξ₁ hξ₁ ξ₂ hξ₂ hne => by
      have h1I := hJSubI (ZFSet.mem_sep.mp hξ₁).1
      have h2I := hJSubI (ZFSet.mem_sep.mp hξ₂).1
      have hEq := hDelta ξ₁ h1I ξ₂ h2I hne
      rw [hDomOfApp ξ₁ (hISub h1I), hDomOfApp ξ₂ (hISub h2I)] at hEq
      ext x; simp only [ZFSet.mem_inter, ZFSet.mem_sdiff]
      exact ⟨fun ⟨⟨h1, hnotR⟩, ⟨h2, _⟩⟩ => (hnotR (hEq ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)).elim,
        fun h => (ZFSet.notMem_empty _ h).elim⟩)
    ⟨hit, hHitM, hHitFunc⟩
  -- Now `t` and `apply pOf ξ` agree on `dom t ∩ dom (apply pOf ξ) ⊆ R` (where both equal `r₀`)!
  obtain ⟨hξJ, n, hnW, hβln, hnξ⟩ := ZFSet.mem_sep.mp hξK
  have hξI := hJSubI hξJ
  have hξB₀ := hISub hξI
  have hpOfξP := apply_mem_codomain hpOfFunc hξB₀
  have hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ t → ZFSet.pair x y₂ ∈ apply pOf ξ → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    have hxDom : x ∈ dom (apply pOf ξ) := mem_dom.mpr ⟨y₂, h2⟩
    have hxDomT : x ∈ dom t := mem_dom.mpr ⟨y₁, h1⟩
    have hxR : x ∈ R := by
      by_contra hxNotR
      exact hξDisj x (ZFSet.mem_sdiff.mpr ⟨hxDom, hxNotR⟩) (ZFSet.mem_sdiff.mpr ⟨hxDomT, hxNotR⟩)
    have hxy₂R : ZFSet.pair x y₂ ∈ r₀ := by
      rw [← (hr₀SubOf ξ hξJ).2]; exact mem_restrict.mpr ⟨h2, x, hxR, y₂, rfl⟩
    have hxy₂T : ZFSet.pair x y₂ ∈ t :=
      ((cohenPoset_le_iff hκM).mp htr).2.2 (ZFSet.mem_union.mpr (Or.inr hxy₂R))
    exact ((mem_cohenPoset_P hκM).mp htP).2.2.1.2 x y₁ y₂ h1 hxy₂T
  obtain ⟨u, huP, hut, hupOf⟩ := cohenPoset_union_compat hκM htP hpOfξP hAgree
  obtain ⟨_, q, hqF, hqLe⟩ := hpOfSpec ξ hξB₀
  have hlnEq : apply (apply L α) n = ξ := apply_eq_of_mem (isFunction_of_isFunc hLad.2.1) hnξ
  exact ⟨u, huP, hut, n, hnW, hβln, q, hlnEq.symm ▸ hqF, poset.le_trans hupOf hqLe⟩

/-- Good's `♣*` is preserved by Cohen forcing `Add(ω, κ)` (Δ-system + pigeonhole argument). -/
theorem cohenPoset_preserves_clubGuessingStarIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hClubStar : ClubGuessingStarIn M.carrier) :
    ClubGuessingStarIn (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hCCC : HasCCC M.carrier poset := cohenPoset_hasCCC hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hCCC hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega ∈ M.carrier := TransitiveModel.prod_mem hκM hW
  obtain ⟨L, hLM, hLLad, hLGuess⟩ := hClubStar
  refine ⟨L, hSub hLM, fun α hα hLim => hLLad α (h1Eq ▸ hα) hLim, fun A hAMG hAUnc => ?_⟩
  obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn (aleph1In_mem (M := MG))).mp hAMG
  obtain ⟨σ, hσM, hσName, hAeq⟩ := hAM
  -- `A` is uncountable in `MG`, hence unbounded in `ω₁^M`.
  have hAUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ξ ∈ A := by
    intro γ hγ
    obtain ⟨ξ, hξA, hγξ⟩ := unbounded_of_uncountable_aleph1 (M := MG)
      (hAeq ▸ ⟨σ, hσM, hσName, rfl⟩) hASub hAUnc γ (h1Eq.symm ▸ hγ)
    exact ⟨ξ, h1Eq ▸ hASub hξA, hγξ, hξA⟩
  -- Build a formula `φUnb` saying `∀ γ ∈ ω₁, ∃ ξ ∈ ω₁, γ ∈ ξ ∧ ξ ∈ σ` with env `[ω₁, σ]`.
  let φUnb : ZFFormula :=
    ZFFormula.ball 0 (ZFFormula.bex 1 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 3)))
  let ρ : ℕ → ZFSet.{u} :=
    envCons (check poset.one (aleph1In M.carrier)) (envCons σ (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem h1M
    | 1 => hσM
    | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => isName_check poset.one_mem_P _
    | 1 => hσName
    | _ + 2 => isName_empty poset.P
  have hRealUnb : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φUnb (val H ∘ ρ) ↔
        ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ξ ∈ val H σ) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have h1H : aleph1In M.carrier ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem h1M
    dsimp only [φUnb]
    rw [realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using h1H)]
    simp only [Function.comp_apply, ρ, envCons_zero, val_check hH.one_mem]
    refine forall_congr' fun γ => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hTransH (by simpa [val_check hH.one_mem] using h1H)]
    simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem,
      realize_and, realize_mem]
  have hRealG : Realize MG φUnb (val G ∘ ρ) := (hRealUnb G hG).mpr (hAeq.symm ▸ hAUnb)
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φUnb hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  -- Define `D_club` in `M`: conditions `r ≤ p₀` that force `L_α ∩ σ` cofinal in `α` on some ground
  -- club `C`.
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset h1M hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1M (antichainsIn_mem poset)).mp hFFuns
  -- Dense below `p₀`: `∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C, IsLimitOrdinal α ∧ ∀ β ∈ α, ...`
  -- Specifically, `r ∈ D_ok` iff `∃ C ∈ clubsIn M, ∀ α ∈ C, IsLimitOrdinal α ∧ ∀ β ∈ α, ∀ t ≤ r,
  --   ∃ u ≤ t, ∃ n ∈ ω, β ∈ L(α)(n) ∧ ∃ q ∈ F(L(α)(n)), u ≤ q`.
  let D_ok := ZFSet.sep (fun r =>
      ∃ C ∈ clubsIn M.carrier, ∀ α ∈ C, IsLimitOrdinal α ∧
        ∀ β ∈ α, ∀ t ∈ poset.P, poset.Le t r →
          ∃ u ∈ poset.P, poset.Le u t ∧ ∃ n ∈ ZFSet.omega,
            β ∈ apply (apply L α) n ∧
            ∃ q ∈ apply F (apply (apply L α) n), poset.Le u q) poset.P
  have hDOkM : D_ok ∈ M.carrier := cohen_clubStar_dok_mem poset hLM hLLad hFM
  have hDOkDense : ∀ p ∈ poset.P, poset.Le p p₀ → ∃ r ∈ poset.P, poset.Le r p ∧ r ∈ D_ok := by
    intro p hpP hpp₀
    have hpM : p ∈ M.carrier := TransitiveModel.trans poset.P_mem hpP
    have hStep : ∀ γ ∈ aleph1In M.carrier, ∃ pr ∈ ZFSet.prod poset.P (aleph1In M.carrier),
        ∃ r ∈ poset.P, ∃ ξ ∈ aleph1In M.carrier, pr = ZFSet.pair r ξ ∧
          poset.Le r p ∧ γ ∈ ξ ∧ ∃ q ∈ apply F ξ, poset.Le r q := by
      intro γ hγ
      obtain ⟨H, hH, hpH⟩ := exists_generic M poset hpP
      have hp₀H := hH.upward hpH hp₀P hpp₀
      have hRH := (hRealUnb H hH).mp ((truth_lemma hH φUnb hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
      obtain ⟨ξ, hξ1, hγξ, hξH⟩ := hRH γ hγ
      obtain ⟨q, hqF, hqH⟩ := (hFIff ξ hξ1 H hH).mp hξH
      obtain ⟨r, hrH, hrp, hrq⟩ := hH.directed hpH hqH
      exact ⟨ZFSet.pair r ξ, ZFSet.pair_mem_prod.mpr ⟨hH.subset hrH, hξ1⟩,
        r, hH.subset hrH, ξ, hξ1, rfl, hrp, hγξ, q, hqF, hrq⟩
    obtain ⟨sel, hSelM, hSelFunc, hSelSpec⟩ := cohen_clubStar_sel poset hFM hFFunc hpM hStep
    obtain ⟨pMap, hpMapM, ξMap, hξMapM, hpMapFunc, hξMapFunc, hPickSpec⟩ :=
      cohen_clubStar_extract_maps poset hSelM hSelFunc hSelSpec
    obtain ⟨B₀, hB₀M, hB₀Sub, hB₀Unc, pOf, hpOfM, hpOfFunc, hpOfSpec, domOf, hDomOfM, hDomOfFunc,
      hDomOfApp⟩ := cohen_clubStar_build_domOf hκM hpMapM hξMapM hpMapFunc hξMapFunc hPickSpec
    obtain ⟨I, _, hISub, R, hRM, hDelta, r₀, _, J, hJM, hJSubI, hJSub, hJUnc, hr₀SubOf, hrP,
      hrLeP⟩ := cohen_clubStar_pigeonhole hκM hpP hB₀M hB₀Sub hB₀Unc hpOfM hpOfFunc hpOfSpec
        hDomOfM hDomOfFunc hDomOfApp
    obtain ⟨C, hCM, hCClub, hCGuess⟩ := hLGuess J
      ((TransitiveModel.mem_powersetIn h1M).mpr ⟨hJM, hJSub⟩) hJUnc
    refine ⟨p ∪ r₀, hrP, hrLeP, ZFSet.mem_sep.mpr ⟨hrP, C, mem_clubsIn.mpr ⟨hCM, hCClub⟩,
      fun α hαC => ?_⟩⟩
    obtain ⟨hαLim, hαHit⟩ := hCGuess α hαC
    have hα1 : α ∈ aleph1In M.carrier := hCClub.1 hαC
    have hLad := hLLad α hα1 hαLim
    refine ⟨hαLim, fun β hβα t htP htr => ?_⟩
    obtain ⟨hKM, hKInf⟩ := cohen_clubStar_k_inf hLM hα1 hαLim hLad hβα hJM hαHit
    exact cohen_clubStar_disjoint_hit hκM hISub hRM hDelta hpOfFunc hpOfSpec hDomOfM
      hDomOfFunc hDomOfApp hJSubI hr₀SubOf hLad htP htr hKM hKInf
  -- Since `D_ok` is dense below `p₀ ∈ G`, pick `r ∈ G ∩ D_ok`!
  obtain ⟨r, hrG, hrDOk, _⟩ := hG.meets_denseBelow hp₀G hDOkM (fun p hpP hpp₀ =>
    let ⟨r, _, hrp, hrD⟩ := hDOkDense p hpP hpp₀; ⟨r, hrD, hrp⟩)
  obtain ⟨_, C, hCIn, hCProp⟩ := ZFSet.mem_sep.mp hrDOk
  obtain ⟨hCM, hCClub⟩ := mem_clubsIn.mp hCIn
  -- `C ∈ M ⊆ MG` is STILL a club in `MG` (since `ω₁^{MG} = ω₁^M`)!
  have hCClubMG : IsClubIn MG C := ⟨h1Eq.symm ▸ hCClub.1, h1Eq.symm ▸ hCClub.2.1,
    h1Eq.symm ▸ hCClub.2.2⟩
  refine ⟨C, hSub hCM, hCClubMG, fun α hαC => ?_⟩
  obtain ⟨hαLim, hαDense⟩ := hCProp α hαC
  refine ⟨hαLim, fun β hβα => ?_⟩
  -- In `M`, `{ u ∈ poset.P | ∃ n ∈ ω, β ∈ L(α)(n) ∧ ∃ q ∈ F(L(α)(n)), u ≤ q }` is dense below `r ∈
  -- G`!
  have hα1 : α ∈ aleph1In M.carrier := hCClub.1 hαC
  have hLad := hLLad α hα1 hαLim
  have hLαM : apply L α ∈ M.carrier := apply_mem hLM (TransitiveModel.trans h1M hα1)
  let D_hit := ZFSet.sep (fun u =>
      ∃ n ∈ ZFSet.omega, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair n ξ ∈ apply L α ∧ β ∈ ξ ∧
        ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ ∃ q ∈ S, poset.Le u q) poset.P
  have hDHitM : D_hit ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ ξ ∈ ρ 2, ZFSet.pair n ξ ∈ ρ 3 ∧ ρ 4 ∈ ξ ∧
          ∃ S ∈ ran (ρ 5), ZFSet.pair ξ S ∈ ρ 5 ∧ ∃ q ∈ S, ZFSet.pair (ρ 0) q ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        ((PureDelta0.mem 6 0).and (PureDelta0.bex_ran 7
          ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 10)))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega, aleph1In M.carrier, apply L α, β, F, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact h1M
        · exact hLαM
        · exact TransitiveModel.trans (TransitiveModel.trans h1M hα1) hβα
        · exact hFM
        · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  have hDHitDense : ∀ t ∈ poset.P, poset.Le t r → ∃ u ∈ poset.P, poset.Le u t ∧ u ∈ D_hit := by
    intro t htP htr
    obtain ⟨u, huP, hut, n, hnW, hβl, q, hqF, huq⟩ := hαDense β hβα t htP htr
    have hξ1 : apply (apply L α) n ∈ aleph1In M.carrier :=
      isOrdinal_aleph1In.isTransitive _ hα1 (apply_mem_codomain hLad.2.1 hnW)
    have hFapp :=
      pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hξ1)
    exact ⟨u, huP, hut, ZFSet.mem_sep.mpr ⟨huP, n, hnW, apply (apply L α) n, hξ1,
      pair_apply_mem (isFunction_of_isFunc hLad.2.1) ((dom_eq_of_isFunc hLad.2.1).symm ▸ hnW),
      hβl, apply F (apply (apply L α) n), mem_ran.mpr ⟨_, hFapp⟩, hFapp, q, hqF, huq⟩⟩
  obtain ⟨u, huG, huD, _⟩ := hG.meets_denseBelow hrG hDHitM (fun t htP htr =>
    let ⟨u, _, hut, huD⟩ := hDHitDense t htP htr; ⟨u, huD, hut⟩)
  obtain ⟨_, n, hnW, ξ, hξ1, hnξ, hβξ, S, _, hFS, q, hqS, huq⟩ := ZFSet.mem_sep.mp huD
  have hξEq : apply (apply L α) n = ξ := apply_eq_of_mem (isFunction_of_isFunc hLad.2.1) hnξ
  have hSEq : S = apply F ξ := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
  have hqP : q ∈ poset.P :=
    ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hξ1)).2.1 (hSEq ▸ hqS)
  have hqG : q ∈ G := hG.upward huG hqP huq
  have hξA : ξ ∈ A := by
    rw [← hAeq]; exact (hFIff ξ hξ1 G hG).mpr ⟨q, hSEq ▸ hqS, hqG⟩
  exact ⟨n, hnW, hξEq.symm ▸ hβξ, hξEq.symm ▸ hξA⟩

end

end TopologyByExample.Forcing
