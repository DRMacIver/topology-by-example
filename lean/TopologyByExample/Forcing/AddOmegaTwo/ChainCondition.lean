/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.Closed
public import TopologyByExample.Forcing.Cardinals.DefinableInjection
public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The chain condition of `Add(ω₂, κ)`

If `2^ℵ₁ = ℵ₂` in the ground model, then every antichain of `Add(ω₂, κ)` has size at most `ℵ₂`. The
proof counts antichains by codes, without a `Δ`-system. The file also counts the subsets of size at
most `ℵ₁` of a cardinal `κ` with `κ^ℵ₁ = κ`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open scoped Cardinal Ordinal

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Subsets of size at most ℵ₁, computed in M. -/
def smallSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (SmallIn M) (TransitiveModel.powersetIn M a)

theorem smallSubsetsIn_mem {a : ZFSet.{u}} (ha : a ∈ M) :
    smallSubsetsIn M a ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_smallIn (TransitiveModel.powersetIn_mem ha)

theorem mem_smallSubsetsIn {a x : ZFSet.{u}} (ha : a ∈ M) :
    x ∈ smallSubsetsIn M a ↔ x ∈ M ∧ x ⊆ a ∧ SmallIn M x := by
  unfold smallSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn ha, and_assoc]

/-- If κ^ℵ₁ = κ then the set of small subsets of a set of size ≤ κ also has size ≤ κ. -/
theorem hasInjectionIn_smallSubsetsIn {κ X : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hWκ : ZFSet.omega ⊆ κ)
    (hpow : HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ)
    (hX : X ∈ M) (hXκ : HasInjectionIn M X κ) : HasInjectionIn M (smallSubsetsIn M X) κ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hF := TransitiveModel.funsIn_mem h1 hX
  have hFκ := hasInjectionIn_trans hF (TransitiveModel.funsIn_mem h1 hκM) hκM
    (hasInjectionIn_funsIn_of_codomain h1 hX hκM hXκ) hpow
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_rangeMap
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M (aleph1In M) X) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx =>
      (ZFSet.mem_singleton.mp hx) ▸ hWκ ZFSet.omega_zero
  have hSub : smallSubsetsIn M X ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAX, hSmall⟩ := (mem_smallSubsetsIn hX).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hfM, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn hAM h1 ha hSmall
    have hr : ran f = A := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, hp⟩ := mem_ran.mp hz
        exact (ZFSet.pair_mem_prod.mp (hf.1 hp)).2
      · intro hz
        obtain ⟨x, _, hp⟩ := hs z hz
        exact mem_ran.mpr ⟨x, hp⟩
    have hfF : f ∈ TransitiveModel.funsIn M (aleph1In M) X := by
      refine (TransitiveModel.mem_funsIn h1 hX).mpr ⟨hfM, fun z hz => ?_, hf.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hAX hy⟩
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hfF]
    exact pair_apply_mem hFn (by rw [hDom]; exact hfF)
  exact hasInjectionIn_trans (smallSubsetsIn_mem hX) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (smallSubsetsIn_mem hX) hSub)
    (hasInjectionIn_union_of_card hκM hκ hWκ hSing (ran_mem hRM) hSingκ hRκ)

/-- A definable collection of codes, one or more per element of A, yields
an injection into the set B of possible codes if no code is shared. -/
theorem hasInjectionIn_of_uniqueCode {A B : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (hex : ∀ x ∈ A, ∃ y ∈ B, R x y)
    (huniq : ∀ x ∈ A, ∀ x' ∈ A, ∀ y ∈ B, R x y → R x' y → x = x') :
    HasInjectionIn M A B := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  let f := ZFSet.sep (fun z => ∃ y ∈ B, ∃ x ∈ A, z = ZFSet.pair y x ∧ R x y)
    (ZFSet.prod B A)
  have hfM : f ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.prod_mem hB hA)
    exact
      (DefinablePred.bex_const hT hB (DefinablePred.bex_const hT hA
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and hR)))
  have hf : IsFunction f := by
    refine ⟨fun z hz => ?_, fun y x x' h h' => ?_⟩
    · obtain ⟨_, a, _, b, _, he, _⟩ := ZFSet.mem_sep.mp hz
      exact ⟨a, b, he⟩
    · obtain ⟨_, _, hy, _, hx, he, hr⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, _, _, _, hx', he', hr'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact huniq x hx x' hx' y hy hr hr'
  have hr : ran f = A := by
    ext x
    constructor
    · intro hx
      obtain ⟨y, hy⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hy).1).2
    · intro hx
      obtain ⟨y, hy, hr⟩ := hex x hx
      exact mem_ran.mpr ⟨y, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hx⟩, y, hy, x, hx, rfl, hr⟩⟩
  rw [← hr]
  refine hasInjectionIn_trans (ran_mem hfM) (dom_mem hfM) hB
    (hasInjectionIn_ran_of_func (dom_mem hfM) hfM hf.isFunc_dom_ran)
    (hasInjectionIn_of_subset (dom_mem hfM) ?_)
  intro y hy
  obtain ⟨x, hx⟩ := mem_dom.mp hy
  exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).1

private def firstDifference (β X Y : ZFSet.{u}) : Prop :=
  ¬ (β ∈ X ↔ β ∈ Y) ∧ ∀ α ∈ β, α ∈ X ↔ α ∈ Y

private theorem firstDifference_def (i j k : ℕ) :
    DefinablePred M (fun ρ => firstDifference (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  exact (((Delta0Pred.mem hN i j).iff (Delta0Pred.mem hN i k)).not.and
    (Delta0Pred.ball hT i
      ((Delta0Pred.mem hN 0 (j+1)).iff (Delta0Pred.mem hN 0 (k+1))))).toDefinable

/-- A single cutoff distinguishes all members of a small family of subsets of ω₂. -/
theorem exists_cutoff_small {A : ZFSet.{u}}
    (hA : A ∈ M) (hsmall : SmallIn M A) (hsub : ∀ X ∈ A, X ⊆ aleph2In M) :
    ∃ δ ∈ aleph2In M, ∀ X ∈ A, ∀ Y ∈ A, X ∩ δ = Y ∩ δ → X = Y := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h2ord := isOrdinal_aleph2In (M := M)
  let D := ZFSet.sep (fun β => ∃ X ∈ A, ∃ Y ∈ A, firstDifference β X Y) (aleph2In M)
  have hD : D ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ h2
    exact
      (DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hA (firstDifference_def 2 1 0)))
  let R := fun β z => ∃ X ∈ A, ∃ Y ∈ A, z = ZFSet.pair X Y ∧ firstDifference β X Y
  have hR : Definable2 M R :=
    DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hA
      ((Delta0Pred.isPair hT hN 1 0 3).toDefinable.and (firstDifference_def 2 1 0)))
  have hDA : HasInjectionIn M D (ZFSet.prod A A) := by
    refine hasInjectionIn_of_selector hD (TransitiveModel.prod_mem hA hA) hR ?_ ?_
    · intro β hβ
      obtain ⟨_, X, hX, Y, hY, hd⟩ := ZFSet.mem_sep.mp hβ
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩, X, hX, Y, hY, rfl, hd⟩
    · rintro α hα β hβ _ _ ⟨X, _, Y, _, rfl, hd⟩ ⟨_, _, _, _, he, hd'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rcases ZFSet.IsOrdinal.mem_trichotomous (h2ord.mem (ZFSet.mem_sep.mp hα).1)
        (h2ord.mem (ZFSet.mem_sep.mp hβ).1) with hlt | heq | hgt
      · exact (hd.1 (hd'.2 _ hlt)).elim
      · exact heq
      · exact (hd'.1 (hd.2 _ hgt)).elim
  have h11 := hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
    hA hA hsmall hsmall
  obtain ⟨hreg, hω⟩ := isRegularCardinalIn_cardSuccIn h1 isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)
  obtain ⟨δ, hδ, hbound⟩ := exists_bound_lt_of_regular h2 hreg hω hD ZFSet.sep_subset
    ⟨_, mem_cardSuccIn_of_isOrdinal h1 isOrdinal_aleph1In,
      hasInjectionIn_trans hD (TransitiveModel.prod_mem hA hA) h1 hDA h11⟩
  refine ⟨δ, hδ, fun X hX Y hY he => ?_⟩
  by_contra hne
  let S : Set ZFSet.{u} := {β | ¬ (β ∈ X ↔ β ∈ Y)}
  have hS : S.Nonempty := by
    by_contra hh
    exact hne (ZFSet.ext fun β => not_not.mp (fun hn => hh ⟨β, hn⟩))
  let β := ZFSet.mem_wf.min S hS
  have hd : firstDifference β X Y :=
    ⟨ZFSet.mem_wf.min_mem S hS,
      fun α hα => not_not.mp (fun hn => ZFSet.mem_wf.not_lt_min S hn hα)⟩
  have hβ : β ∈ aleph2In M := by
    by_contra hn
    exact hd.1 ⟨fun h => (hn (hsub X hX h)).elim, fun h => (hn (hsub Y hY h)).elim⟩
  have hβδ := hbound β (ZFSet.mem_sep.mpr ⟨hβ, X, hX, Y, hY, hd⟩)
  apply hd.1
  have he' : β ∈ X ∩ δ ↔ β ∈ Y ∩ δ := by rw [he]
  simpa [hβδ] using he'

assert_standard_axioms exists_cutoff_small

private theorem isTrace (i j k : ℕ) :
    Delta0Pred M (fun ρ => ρ i = ρ j ∩ ρ k) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  refine ((Delta0Pred.subset hT hN i j).and ((Delta0Pred.subset hT hN i k).and
    (Delta0Pred.ball hT j
      ((Delta0Pred.mem hN 0 (k+1)).imp (Delta0Pred.mem hN 0 (i+1)))))).of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨a, b, c⟩ => ZFSet.ext fun z =>
    ⟨fun hz => ZFSet.mem_inter.mpr ⟨a hz, b hz⟩, fun hz =>
      (ZFSet.mem_inter.mp hz).elim (c z)⟩, fun h => by
        rw [h]
        exact ⟨fun _ hz => (ZFSet.mem_inter.mp hz).1, fun _ hz => (ZFSet.mem_inter.mp hz).2,
          fun _ hz hz' => ZFSet.mem_inter.mpr ⟨hz, hz'⟩⟩⟩

private def Codes (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (aleph2In M) (smallSubsetsIn M (smallSubsetsIn M (aleph2In M)))

private theorem codes_mem : Codes M ∈ M :=
  TransitiveModel.prod_mem aleph2In_mem (smallSubsetsIn_mem (smallSubsetsIn_mem aleph2In_mem))

/-- The power of ℵ₁ is at most ℵ₂, inside the model. -/
abbrev PowerOneLeTwoIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)

theorem powerOneLeTwoIn_of_gch (hGCH : GCHIn M) : PowerOneLeTwoIn M :=
  hGCH _ aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)

/-- A power set of any infinite cardinal at least ℵ₁ absorbs the ℵ₁ power. -/
theorem powerSet_absorbs_aleph1 {δ κ : ZFSet.{u}}
    (hδ : δ ∈ M) (hc : IsCardinalIn M δ) (h1δ : aleph1In M ⊆ δ)
    (hκ : κ ∈ M) (hL : HasInjectionIn M κ (TransitiveModel.powersetIn M δ))
    (hU : HasInjectionIn M (TransitiveModel.powersetIn M δ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem hδ
  have hD := TransitiveModel.prod_mem h1 hδ
  have hProd := hasInjectionIn_prod_of_bounds hδ hc
    (fun _ h ↦ h1δ (omega_subset_alephNatIn 1 h)) h1 hδ
    (hasInjectionIn_of_subset h1 h1δ) (hasInjectionIn_refl hδ)
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hκ)
    (TransitiveModel.funsIn_mem h1 hP) hκ (hasInjectionIn_funsIn_of_codomain h1 hκ hP hL)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hP)
      (TransitiveModel.powersetIn_mem hD) hκ (hasInjectionIn_funsIn_powersetIn h1 hδ)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hD) hP hκ
        (hasInjectionIn_powersetIn_of_hasInjectionIn hD hδ hProd) hU))

private theorem codes_bound (hp : PowerOneLeTwoIn M) :
    HasInjectionIn M (Codes M) (aleph2In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hpow := powerSet_absorbs_aleph1 h1 isCardinalIn_aleph1In (fun _ h ↦ h) h2
    (hasInjectionIn_cardSuccIn_powersetIn h1) hp
  have hω₂ : ZFSet.omega.{u} ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hs := hasInjectionIn_smallSubsetsIn h2 isCardinalIn_aleph2In hω₂ hpow
    h2 (hasInjectionIn_refl h2)
  have hss := hasInjectionIn_smallSubsetsIn h2 isCardinalIn_aleph2In hω₂ hpow
    (smallSubsetsIn_mem h2) hs
  exact hasInjectionIn_prod_of_bounds h2 isCardinalIn_aleph2In hω₂ h2
    (smallSubsetsIn_mem (smallSubsetsIn_mem h2)) (hasInjectionIn_refl h2) hss

private def Encodes (M : Set ZFSet.{u}) [TransitiveModel M] (D e p c : ZFSet.{u}) : Prop :=
  ∃ δ ∈ aleph2In M, ∃ E ∈ smallSubsetsIn M (smallSubsetsIn M (aleph2In M)),
    c = ZFSet.pair δ E ∧ ∀ x ∈ D, ∀ X ∈ ran e, ZFSet.pair x X ∈ e →
      ∀ b ∈ zfNat.{u} 2, ZFSet.pair x b ∈ p → (b = ∅ ↔ ∃ Z ∈ E, Z = X ∩ δ)

private theorem encodes_def {D e : ZFSet.{u}} (hD : D ∈ M) (heM : e ∈ M) :
    Definable2 M (Encodes M D e) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hb : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  exact (Delta0Pred.bex_const hT h2
    (Delta0Pred.bex_const hT (smallSubsetsIn_mem (smallSubsetsIn_mem h2))
      ((Delta0Pred.isPair hT hN 1 0 3).and (Delta0Pred.ball_const hT hD
        (Delta0Pred.ball_const hT (ran_mem heM)
          ((Delta0Pred.pair_mem_const hT hN heM 1 0).imp (Delta0Pred.ball_const hT hb
            ((Delta0Pred.pair_mem hT hN 2 0 5).imp ((Delta0Pred.isEmpty hT hN 0).iff
              (Delta0Pred.bex hT 3 (isTrace 0 2 5))))))))))).toDefinable

private theorem exists_code {D e p : ZFSet.{u}} (heM : e ∈ M)
    (he : IsInjection D (TransitiveModel.powersetIn M (aleph2In M)) e)
    (hpM : p ∈ M) (hpD : dom p ⊆ D) (hpSmall : SmallIn M (dom p)) (hp : IsFunction p) :
    ∃ c ∈ Codes M, Encodes M D e p c := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hd := dom_mem hpM
  have heFn := isFunction_of_isFunc he.1
  have hsub : ∀ X ∈ ran e, X ⊆ aleph2In M := by
    intro X hX
    obtain ⟨x, hx⟩ := mem_ran.mp hX
    exact ((TransitiveModel.mem_powersetIn h2).mp (ZFSet.pair_mem_prod.mp (he.1.1 hx)).2).2
  let r := restrict e (dom p)
  have hrM : r ∈ M := restrict_mem heM hd
  have hrD : dom r = dom p := by
    rw [show dom r = dom e ∩ dom p from dom_restrict, dom_eq_of_isFunc he.1]
    exact ZFSet.ext fun x =>
      ⟨fun hx => (ZFSet.mem_inter.mp hx).2, fun hx => ZFSet.mem_inter.mpr ⟨hpD hx, hx⟩⟩
  have hrS := hasInjectionIn_ran_of_func (dom_mem hrM) hrM
    (isFunction_restrict (a := dom p) heFn).isFunc_dom_ran
  change HasInjectionIn M (ran r) (dom r) at hrS
  rw [hrD] at hrS
  have hrSub : ran r ⊆ ran e := fun X hX => by
    obtain ⟨x, hx⟩ := mem_ran.mp hX
    exact mem_ran.mpr ⟨x, (pair_mem_restrict.mp hx).1⟩
  obtain ⟨δ, hδ, hdist⟩ := exists_cutoff_small (ran_mem hrM)
    (hasInjectionIn_trans (ran_mem hrM) hd aleph1In_mem hrS hpSmall) (fun X hX => hsub X (hrSub hX))
  have hδM := hT h2 hδ
  let R := fun Z x => ∃ X ∈ ran e, ZFSet.pair x X ∈ e ∧ Z = X ∩ δ
  have hR : Definable2 M R :=
    (Delta0Pred.bex_const hT (ran_mem heM)
      ((Delta0Pred.pair_mem_const hT hN heM 2 0).and ((isTrace 2 1 0).spec hδM))).toDefinable
  let E := ZFSet.sep (fun Z => ∃ x ∈ dom p, ZFSet.pair x ∅ ∈ p ∧ R Z x)
    (smallSubsetsIn M (aleph2In M))
  have hEM : E ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (smallSubsetsIn_mem h2)
    exact DefinablePred.bex_const hT hd
      (((Delta0Pred.pair_mem_const hT hN hpM 1 0).spec
        (TransitiveModel.empty_mem M)).toDefinable.and
        (DefinablePred.reindex hR (fun | 0 => 1 | _ => 0)))
  have hEd : HasInjectionIn M E (dom p) := by
    refine hasInjectionIn_of_selector hEM hd hR ?_ ?_
    · intro Z hZ
      obtain ⟨_, x, hx, _, hr⟩ := ZFSet.mem_sep.mp hZ
      exact ⟨x, hx, hr⟩
    · rintro _ _ _ _ x _ ⟨X, _, hx, rfl⟩ ⟨Y, _, hy, rfl⟩
      rw [heFn.2 _ _ _ hx hy]
  have hE : E ∈ smallSubsetsIn M (smallSubsetsIn M (aleph2In M)) :=
    (mem_smallSubsetsIn (smallSubsetsIn_mem h2)).mpr
      ⟨hEM, ZFSet.sep_subset, hasInjectionIn_trans hEM hd aleph1In_mem hEd hpSmall⟩
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hδ, hE⟩, δ, hδ, E, hE, rfl,
    fun x hx X hX hxX b _ hxb => ?_⟩
  have hxd := mem_dom.mpr ⟨b, hxb⟩
  constructor
  · rintro rfl
    have hXM := hT (ran_mem heM) hX
    have hZM := TransitiveModel.inter_mem hXM hδM
    have hZ : X ∩ δ ∈ smallSubsetsIn M (aleph2In M) :=
      (mem_smallSubsetsIn h2).mpr ⟨hZM, fun _ hz => hsub X hX (ZFSet.mem_inter.mp hz).1,
        smallIn_of_subset hZM hδM (fun _ hz => (ZFSet.mem_inter.mp hz).2)
          (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hδ)⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hZ, x, hxd, hxb, X, hX, hxX, rfl⟩, rfl⟩
  · rintro ⟨Z, hZ, hZX⟩
    obtain ⟨_, y, hyd, hy0, Y, _, hyY, hZY⟩ := ZFSet.mem_sep.mp hZ
    have heq := hdist X (mem_ran.mpr ⟨x, pair_mem_restrict.mpr ⟨hxX, hxd⟩⟩)
      Y (mem_ran.mpr ⟨y, pair_mem_restrict.mpr ⟨hyY, hyd⟩⟩) (hZX.symm.trans hZY)
    subst Y
    have hxy := he.2 x hx y (hpD hyd) X (ZFSet.pair_mem_prod.mp (he.1.1 hxX)).2 hxX hyY
    subst y
    exact hp.2 _ _ _ hxb hy0

private theorem eq_bit {b b' : ZFSet.{u}} (hb : b ∈ zfNat 2) (hb' : b' ∈ zfNat 2)
    (he : b = ∅ ↔ b' = ∅) : b = b' := by
  have h : ∀ x ∈ zfNat.{u} 2, x = ∅ ∨ x = zfNat 1 := by
    intro x hx
    change x ∈ insert (zfNat.{u} 1) (insert (∅ : ZFSet.{u}) ∅) at hx
    simp only [ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false] at hx
    exact hx.symm
  rcases h b hb with h₀ | h₁
  · exact h₀.trans (he.mp h₀).symm
  rcases h b' hb' with h₀ | h₁'
  · exact (he.mpr h₀).trans h₀.symm
  exact h₁.trans h₁'.symm

/-- Under 2^ℵ₁ = ℵ₂ any antichain of Add(ω₂, κ) has size at most ℵ₂. -/
theorem addOmega2Poset_hasKappaCC_of_power (hpower : PowerOneLeTwoIn M)
    {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasKappaCC M (addOmega2Poset M κ hκM) (cardSuccIn M (aleph2In M)) := by
  have hT := TransitiveModel.trans (M := M)
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h3 := cardSuccIn_mem h2
  have h23 := mem_cardSuccIn_of_isOrdinal h2 isOrdinal_aleph2In
  intro A hA hAnti
  refine ⟨_, h23, ?_⟩
  by_contra hno
  obtain ⟨f, hfM, hf⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA h2 hno
  let B := ran f
  have hBM : B ∈ M := ran_mem hfM
  have hBA : B ⊆ A := fun p hp => by
    obtain ⟨x, hx⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hf.1.1 hx)).2
  let D := dom (ZFSet.sUnion B)
  have hDM : D ∈ M := dom_mem (TransitiveModel.sUnion_mem hBM)
  have h3C := isCardinalIn_cardSuccIn h2
  have h13 : aleph1In M ⊆ cardSuccIn M (aleph2In M) :=
    fun _ hx => h3C.1.isTransitive _ h23
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx)
  have hD3 : HasInjectionIn M D (cardSuccIn M (aleph2In M)) :=
    hasInjectionIn_dom_sUnion h3 h3C (omega_subset_alephNatIn 3) hBM
      (hasInjectionIn_ran_of_func h3 hfM hf.1) (fun p hp =>
        hasInjectionIn_trans (dom_mem (hT hBM hp)) h1 h3
          ((mem_addOmega2Poset_P hκM).mp (hAnti.1 (hBA hp))).2.2.2
          (hasInjectionIn_of_subset h1 h13))
  obtain ⟨e, heM, he⟩ := hasInjectionIn_trans hDM h3 (TransitiveModel.powersetIn_mem h2) hD3
    (hasInjectionIn_cardSuccIn_powersetIn h2)
  have hsub : ∀ p ∈ B, dom p ⊆ D := by
    intro p hp x hx
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨p, hp, hb⟩⟩
  have hBC : HasInjectionIn M B (Codes M) := by
    refine hasInjectionIn_of_selector hBM codes_mem (encodes_def hDM heM) ?_ ?_
    · intro p hp
      obtain ⟨hpM, _, hfn, hs⟩ := (mem_addOmega2Poset_P hκM).mp (hAnti.1 (hBA hp))
      exact exists_code heM he hpM (hsub p hp) hs hfn
    · rintro p hp q hq _ _ ⟨δ, _, E, _, rfl, hpc⟩ ⟨_, _, _, _, heq, hqc⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      by_contra hpq
      have hpP := hAnti.1 (hBA hp)
      have hqP := hAnti.1 (hBA hq)
      refine hAnti.2 p (hBA hp) q (hBA hq) hpq
        (addOmega2Poset_union_compat hκM hpP hqP (fun x b b' hxb hxb' => ?_))
      have hx := hsub p hp (mem_dom.mpr ⟨b, hxb⟩)
      obtain ⟨X, hxX, _⟩ := he.1.2 x hx
      have hX := mem_ran.mpr ⟨x, hxX⟩
      have hb := (ZFSet.pair_mem_prod.mp (((mem_addOmega2Poset_P hκM).mp hpP).2.1 hxb)).2
      have hb' := (ZFSet.pair_mem_prod.mp (((mem_addOmega2Poset_P hκM).mp hqP).2.1 hxb')).2
      exact eq_bit hb hb'
        ((hpc x hx X hX hxX b hb hxb).trans (hqc x hx X hX hxX b' hb' hxb').symm)
  have hf' : IsInjection (cardSuccIn M (aleph2In M)) B f := by
    refine ⟨⟨?_, hf.1.2⟩, fun x hx y hy z hz => hf.2 x hx y hy z (hBA hz)⟩
    intro pr hpr
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1.1 hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hpr⟩⟩
  exact not_hasInjectionIn_cardSuccIn h2 (hasInjectionIn_trans h3 hBM h2 ⟨f, hfM, hf'⟩
    (hasInjectionIn_trans hBM codes_mem h2 hBC (codes_bound hpower)))

assert_standard_axioms addOmega2Poset_hasKappaCC_of_power

end TopologyByExample.Forcing
