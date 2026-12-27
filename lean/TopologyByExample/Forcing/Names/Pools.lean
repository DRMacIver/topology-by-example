/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Definability.PurePairs
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Forces.AtomicDefinable
public import TopologyByExample.Forcing.Forces.Semantic

/-!
# Sets of names

The members of the value of a name `A` have names in one set `niceNamePool M P A` of the ground
model. The subsets of a set `A` of the ground model have names in one set `subCheckPool P A`, whose
members consist of pairs of a check name and a condition.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Canonical pool of `P`-names bounded inside `tc {A} × P`: every `P`-name forced to belong to
`A` is forced equal to a name in `niceNamePool M P A`. -/
def niceNamePool (M : Set ZFSet.{u}) [TransitiveModel M] (P A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsName P) (TransitiveModel.powersetIn M (ZFSet.prod (tc {A}) P))

theorem mem_niceNamePool {M : Set ZFSet.{u}} [TransitiveModel M] {P A τ : ZFSet.{u}}
    (hPM : P ∈ M) (hAM : A ∈ M) :
    τ ∈ niceNamePool M P A ↔ τ ∈ M ∧ τ ⊆ ZFSet.prod (tc {A}) P ∧ IsName P τ := by
  have hTcM : tc {A} ∈ M := tc_mem (TransitiveModel.singleton_mem hAM)
  unfold niceNamePool
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hTcM hPM)]
  tauto

theorem niceNamePool_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P A : ZFSet.{u}}
    (hPM : P ∈ M) (hAM : A ∈ M) : niceNamePool M P A ∈ M := by
  have hTcM : tc {A} ∈ M := tc_mem (TransitiveModel.singleton_mem hAM)
  exact TransitiveModel.sep_mem_of_definable (definable1_isName hPM)
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hTcM hPM))

/-- Every `P`-name `σ` forced by `r` to belong to `A` is forced by `r` to equal a name in
`niceNamePool M.carrier P.P A`. -/
theorem niceNamePool_full (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {A : ZFSet.{u}} (hAM : A ∈ M.carrier) (hAName : IsName P.P A) :
    ∀ r ∈ P.P, ∀ σ ∈ M.carrier, IsName P.P σ → ForcesMem P r σ A →
      ∃ τ ∈ niceNamePool M.carrier P.P A, ForcesEq P r τ σ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hTcM : tc {A} ∈ M.carrier := tc_mem (TransitiveModel.singleton_mem hAM)
  have hdAM : dom A ∈ M.carrier := dom_mem hAM
  intro r hrP σ hσM hσName hrMem
  have hrM : r ∈ M.carrier := hTrans P.P_mem hrP
  let τ := ZFSet.sep (fun pr => ∃ π ∈ tc {A}, ∃ w ∈ P.P, pr = ZFSet.pair π w ∧
      P.Le w r ∧ ∃ η ∈ dom A, π ∈ dom η ∧ ForcesEq P w σ η ∧ ForcesMem P w π η)
    (ZFSet.prod (tc {A}) P.P)
  have hτM : τ ∈ M.carrier := by
    have hEq := definable3_forcesEq P
    have hMem := definable3_forcesMem P
    -- Inner at `η`: `0=η, 1=w, 2=π, 3=pr`
    have hEq' : DefinablePred M.carrier (fun ρ => ForcesEq P (ρ 1) σ (ρ 0)) :=
      ((hEq.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hσM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hMem' : DefinablePred M.carrier (fun ρ => ForcesMem P (ρ 1) (ρ 2) (ρ 0)) :=
      (hMem.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ => by
        simp only [Function.comp_apply]
    have hLeR : DefinablePred M.carrier (fun ρ => P.Le (ρ 0) r) :=
      (((P.delta0_le 1 0).spec hrM).toDefinable).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hD1 : Definable1 M.carrier (fun pr => ∃ π ∈ tc {A}, ∃ w ∈ P.P, pr = ZFSet.pair π w ∧
        P.Le w r ∧ ∃ η ∈ dom A, π ∈ dom η ∧ ForcesEq P w σ η ∧ ForcesMem P w π η) :=
      (DefinablePred.bex_const hTrans hTcM (DefinablePred.bex_const hTrans P.P_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hLeR.and (DefinablePred.bex_const hTrans hdAM
            ((PureDelta0.mem_dom 2 0).toDefinablePred.and (hEq'.and hMem'))))))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hTcM P.P_mem)
  have hτName : IsName P.P τ := isName_iff.mpr fun z hz => by
    obtain ⟨_, π, _, w, hwP, rfl, _, η, hη, hπ, _, _⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨t, hηt⟩ := mem_dom.mp hη
    obtain ⟨s, hπs⟩ := mem_dom.mp hπ
    exact ⟨π, w, rfl, hwP, ((hAName.of_pair_mem hηt).1.of_pair_mem hπs).1⟩
  have hτPool : τ ∈ niceNamePool M.carrier P.P A :=
    (mem_niceNamePool P.P_mem hAM).mpr ⟨hτM, ZFSet.sep_subset, hτName⟩
  refine ⟨τ, hτPool, ?_⟩
  rw [forcesEq_iff_forall_generic M P hrP hτM hσM hτName hσName]
  intro G hG hrG
  ext x
  constructor
  · intro hx
    obtain ⟨π, w, hπw, hwG, rfl⟩ := mem_val.mp hx
    obtain ⟨_, _, _, _, _, hpq, _, η, hη, hπ, hEq, hMem⟩ := ZFSet.mem_sep.mp hπw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    obtain ⟨t, hηt⟩ := mem_dom.mp hη
    obtain ⟨s, hπs⟩ := mem_dom.mp hπ
    have hηName := (hAName.of_pair_mem hηt).1
    have hπName := (hηName.of_pair_mem hπs).1
    have hηM := hTrans hdAM hη
    have hπM := hTrans (dom_mem hηM) hπ
    have h1 := (truth_eq hG hσM hηM hσName hηName).mpr ⟨w, hwG, hEq⟩
    have h2 := (truth_mem hG hπM hηM hπName hηName).mpr ⟨w, hwG, hMem⟩
    exact h1.symm ▸ h2
  · intro hx
    have hσValMem : val G σ ∈ val G A :=
      (truth_mem hG hσM hAM hσName hAName).mpr ⟨r, hrG, hrMem⟩
    obtain ⟨η, t, hηt, htG, hEqVal⟩ := mem_val.mp hσValMem
    have hη : η ∈ dom A := mem_dom.mpr ⟨t, hηt⟩
    have hηName := (hAName.of_pair_mem hηt).1
    have hηM := hTrans hdAM hη
    obtain ⟨π, s, hπs, hsG, rfl⟩ := mem_val.mp (hEqVal ▸ hx)
    have hπ : π ∈ dom η := mem_dom.mpr ⟨s, hπs⟩
    have hπName := (hηName.of_pair_mem hπs).1
    have hπM := hTrans (dom_mem hηM) hπ
    have hπTc : π ∈ tc {A} := by
      have hA_tc : A ∈ tc {A} := subset_tc {A} (ZFSet.mem_singleton.mpr rfl)
      have hη_tc : η ∈ tc {A} :=
        (isTransitive_tc {A}).mem_trans (ZFSet.mem_singleton.mpr rfl)
          ((isTransitive_tc {A}).mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl))
            ((isTransitive_tc {A}).mem_trans hηt hA_tc))
      exact (isTransitive_tc {A}).mem_trans (ZFSet.mem_singleton.mpr rfl)
        ((isTransitive_tc {A}).mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl))
          ((isTransitive_tc {A}).mem_trans hπs hη_tc))
    obtain ⟨w₁, hw₁G, hw₁Eq⟩ := (truth_eq hG hσM hηM hσName hηName).mp hEqVal.symm
    obtain ⟨w₂, hw₂G, hw₂Mem⟩ := (truth_mem hG hπM hηM hπName hηName).mp
      (mem_val.mpr ⟨π, s, hπs, hsG, rfl⟩)
    obtain ⟨w₃, hw₃G, hw₃r, hw₃1⟩ := hG.directed hrG hw₁G
    obtain ⟨w, hwG, hw3, hw2⟩ := hG.directed hw₃G hw₂G
    have hwP := hG.subset hwG
    have hπw : ZFSet.pair π w ∈ τ := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hπTc, hwP⟩, π, hπTc, w, hwP, rfl,
        hw3.trans hw₃r, η, hη, hπ, hw₁Eq.mono (hw3.trans hw₃1), hw₂Mem.mono hw2⟩
    exact mem_val.mpr ⟨π, w, hπw, hwG, rfl⟩

/-- Canonical pool of nice `P`-names for subsets of a ground-model set `A ∈ M`. -/
def subCheckPool {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (A : ZFSet.{u}) : ZFSet.{u} :=
  TransitiveModel.powersetIn M (ZFSet.prod (dom (check poset.one A)) poset.P)

theorem subCheckPool_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A : ZFSet.{u}} (hAM : A ∈ M) :
    subCheckPool poset A ∈ M :=
  TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem
    (dom_mem (check_mem poset.one_mem hAM)) poset.P_mem)

theorem mem_dom_check_iff {one A π : ZFSet.{u}} :
    π ∈ dom (check one A) ↔ ∃ a ∈ A, π = check one a := by
  rw [mem_dom]
  constructor
  · rintro ⟨p, hp⟩
    obtain ⟨a, ha, hEq⟩ := mem_check.mp hp
    exact ⟨a, ha, (ZFSet.pair_inj.mp hEq).1⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨one, mem_check.mpr ⟨a, ha, rfl⟩⟩

theorem isName_of_mem_subCheckPool {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A τ : ZFSet.{u}} (hAM : A ∈ M) (hτ : τ ∈ subCheckPool poset A) :
    IsName poset.P τ := by
  have hSub : τ ⊆ ZFSet.prod (dom (check poset.one A)) poset.P :=
    ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem
      (dom_mem (check_mem poset.one_mem hAM)) poset.P_mem)).mp hτ).2
  rw [isName_iff]
  intro pr hpr
  obtain ⟨π, hπD, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hSub hpr)
  obtain ⟨a, _, rfl⟩ := mem_dom_check_iff.mp hπD
  exact ⟨check poset.one a, p, rfl, hpP, isName_check poset.one_mem_P a⟩

/-- Every subset of `A` in an extension has a name in `subCheckPool P A`, and one name serves for
all extensions. -/
theorem exists_mem_subCheckPool {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    {A σ : ZFSet.{u}} (hA : A ∈ M) (hσ : σ ∈ M) (hσn : IsName P.P σ) :
    ∃ τ ∈ subCheckPool P A, ∀ G, IsGeneric P G → ∀ x, x ∈ val G τ ↔ x ∈ A ∧ x ∈ val G σ := by
  have hD := dom_mem (check_mem P.one_mem hA)
  let τ := ZFSet.pairSep (fun π p ↦ ForcesMem P p π σ) (dom (check P.one A)) P.P
  have hdef : Definable2 M fun π p ↦ ForcesMem P p π σ :=
    ((definable3_forcesMem P).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).spec hσ
  have hτ : τ ∈ subCheckPool P A := (TransitiveModel.mem_powersetIn
    (TransitiveModel.prod_mem hD P.P_mem)).mpr ⟨TransitiveModel.pairSep_mem hdef hD P.P_mem,
      fun z hz ↦ let ⟨_, hπ, _, hp, he, _⟩ := ZFSet.mem_pairSep.mp hz
        he ▸ ZFSet.pair_mem_prod.mpr ⟨hπ, hp⟩⟩
  refine ⟨τ, hτ, fun G hG x ↦ ?_⟩
  have key {x : ZFSet.{u}} (hx : x ∈ A) :=
    truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hA hx)) hσ
      (isName_check P.one_mem_P x) hσn
  simp only [val_check hG.one_mem] at key
  rw [mem_val]
  constructor
  · rintro ⟨π, p, hπp, hpG, rfl⟩
    obtain ⟨π', hπ', p', -, he, hf⟩ := ZFSet.mem_pairSep.mp hπp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨a, ha, rfl⟩ := mem_dom_check_iff.mp hπ'
    rw [val_check hG.one_mem]
    exact ⟨ha, (key ha).mpr ⟨p, hpG, hf⟩⟩
  · rintro ⟨hx, h⟩
    obtain ⟨p, hpG, hf⟩ := (key hx).mp h
    exact ⟨_, p, ZFSet.mem_pairSep.mpr ⟨_, mem_dom_check_iff.mpr ⟨x, hx, rfl⟩, p, hG.subset hpG,
      rfl, hf⟩, hpG, val_check hG.one_mem x⟩

/-- Every `P`-name `σ` forced by `r` to be a subset of `check P.one A` is forced by `r` to equal
some nice name `τ ∈ subCheckPool P A`. -/
theorem exists_subCheckPool_eq (M : CTM.{u}) (P : ForcingPoset M.carrier) {A r σ : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hr : r ∈ P.P) (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ)
    (hs : ∀ G : Set ZFSet.{u}, IsGeneric P G → r ∈ G → val G σ ⊆ A) :
    ∃ τ ∈ subCheckPool P A, ForcesEq P r τ σ := by
  obtain ⟨τ, hτ, h⟩ := exists_mem_subCheckPool P hA hσ hσn
  refine ⟨τ, hτ, (forcesEq_iff_forall_generic M P hr (TransitiveModel.trans
    (subCheckPool_mem P hA) hτ) hσ (isName_of_mem_subCheckPool P hA hτ) hσn).mpr fun G hG hrG ↦ ?_⟩
  exact ZFSet.ext fun x ↦ (h G hG x).trans (and_iff_right_of_imp (hs G hG hrG ·))

/-- Definability of "`x ∈ X` and `p` forces `x̌ ∈ τ`". -/
theorem definable3_forcesMem_check (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {X : ZFSet.{u}} (hXM : X ∈ M.carrier) :
    Definable3 M.carrier (fun p τ x => x ∈ X ∧ ForcesMem P p (check P.one x) τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  refine ((Delta0Pred.mem_const hXM 2).toDefinable.and
    (DefinablePred.bex_const hTrans (dom_mem (check_mem P.one_mem hXM))
      (((definable2_check P.one_mem).reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
        ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n))))).of_iff
    fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine and_congr_right fun hxX => ?_
  exact ⟨fun ⟨_, _, hEq, hF⟩ => hEq ▸ hF,
    fun hF => ⟨check P.one (ρ 2), mem_dom_check_iff.mpr ⟨ρ 2, hxX, rfl⟩, rfl, hF⟩⟩

end TopologyByExample.Forcing
