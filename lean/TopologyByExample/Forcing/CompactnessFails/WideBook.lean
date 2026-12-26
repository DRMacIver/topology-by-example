/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideChain
public import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.CompactnessFails.WideRecursion
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.HechlerIteration.Book

/-!
# Iterations of definable forcing with large iterands

Let `Φ` be a first-order property of binary relations on `W`, which may depend on a parameter and on
the stage. Suppose that each stage with ccc iterands has a relation with property `Φ`, and that
iterands with property `Φ` are ccc. Then there is an iteration in which the iterand at every stage
has property `Φ`.

* `Frame.exists_name_of_subset`: relations on `W` in the extension by a stage have nice names.
* `Frame.exists_book`: the iteration with prescribed properties of the iterands.

The definitions and proofs are adapted from `TopologyByExample.Forcing.HechlerIteration.Book` and
`TopologyByExample.Forcing.Examples.SigmaCentredModel7b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace Frame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : Frame M)

/-- Helper for `b3_exists_stage7b_nicePreorder`: glue `pick : W → I.names` over maximal
antichain `W`. -/
theorem glue_antichain
    {book α W pick : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα2 : α ∈ I.L)
    (hCCC : HasCCC M (I.poset book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)))
    (hWM : W ∈ M) (hPickM : pick ∈ M) (hPickFn : ZFSet.IsFunc W (I.names) pick) :
    let Pα := I.poset book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    ∃ F ∈ I.names,
      ∀ z ∈ ZFSet.prod I.W I.W,
        apply F z ∈ antichainsIn M Pα ∧
        (∀ r ∈ apply F z, ∃ q ∈ W, Pα.Le r q ∧ ∃ t ∈ apply (apply pick q) z, t ∈ Pα.P ∧ Pα.Le r t) ∧
        (∀ r ∈ Pα.P, (∃ q ∈ W, Pα.Le r q ∧ ∃ t ∈ apply (apply pick q) z, t ∈ Pα.P ∧ Pα.Le r t) →
          ∃ a ∈ apply F z, Pα.Compat r a) := by
  let hα := ZFSet.mem_insert_of_mem I.L hα2
  let Pα := I.poset book hBookM hBookFunc α hα
  have h1M : I.W ∈ M := I.W_mem
  have h2M : I.L ∈ M := I.L_mem
  have hP2M : I.conds I.L ∈ M := I.conds_mem h2M
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ I.L := I.L_ord.isTransitive _ hα2
  obtain ⟨η₀, hη₀M, hη₀Ord, enumA, hEnumAM, hEnumAFn,
    hEnumASurj⟩ := TransitiveModel.choice (antichainsIn_mem Pα)
  let IsMaxInU (z A : ZFSet.{u}) : Prop :=
    A ∈ antichainsIn M Pα ∧
    (∀ r ∈ A, ∃ q ∈ W, ZFSet.pair r q ∈ Pα.le ∧ ∃ Fq ∈ ran pick, ZFSet.pair q Fq ∈ pick ∧
      ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∧
    ∀ u ∈ Pα.P, (∃ q ∈ W, ZFSet.pair u q ∈ Pα.le ∧ ∃ Fq ∈ ran pick, ZFSet.pair q Fq ∈ pick ∧
      ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ Pα.P ∧ ZFSet.pair u t ∈ Pα.le) →
      ∃ a ∈ A, ∃ v ∈ Pα.P, ZFSet.pair v u ∈ Pα.le ∧ ZFSet.pair v a ∈ Pα.le
  let F := ZFSet.sep (fun pr => ∃ z ∈ ZFSet.prod I.W I.W,
      ∃ A ∈ antichainsIn M Pα, pr = ZFSet.pair z A ∧
        ∃ γ ∈ η₀, ZFSet.pair γ A ∈ enumA ∧ IsMaxInU z A ∧
        ∀ γ' ∈ γ, ∀ A' ∈ antichainsIn M Pα, ZFSet.pair γ' A' ∈ enumA → ¬ IsMaxInU z A')
    (ZFSet.prod (ZFSet.prod I.W I.W) (antichainsIn M Pα))
  have hFM : F ∈ M := by
    -- `IsMaxInU z A` is `PureDelta0`!
    -- env for `hIsMax`: `0=z, 1=A, 2=Ant, 3=W, 4=leα, 5=pick, 6=Pα`
    have hInU : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- 0=r, 1=z, 2=A, 3=Ant, 4=W, 5=leα, 6=pick, 7=Pα
        ∃ q ∈ ρ 4, ZFSet.pair (ρ 0) q ∈ ρ 5 ∧ ∃ Fq ∈ ran (ρ 6), ZFSet.pair q Fq ∈ ρ 6 ∧
          ∃ B ∈ ran Fq, ZFSet.pair (ρ 1) B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 7 ∧ ZFSet.pair (ρ 0) t ∈ ρ 5) :=
      PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and
        (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 1 0 8).and
          (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 4 0 1).and
            (PureDelta0.bex 0 ((PureDelta0.mem 0 11).and (PureDelta0.pair_mem 4 0 9))))))))
    have hMaxRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 1 ∈ ρ 2 ∧
        (∀ r ∈ ρ 1, ∃ q ∈ ρ 3, ZFSet.pair r q ∈ ρ 4 ∧ ∃ Fq ∈ ran (ρ 5), ZFSet.pair q Fq ∈ ρ 5 ∧
          ∃ B ∈ ran Fq, ZFSet.pair (ρ 0) B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 6 ∧ ZFSet.pair r t ∈ ρ 4) ∧
        ∀ u ∈ ρ 6, (∃ q ∈ ρ 3, ZFSet.pair u q ∈ ρ 4 ∧ ∃ Fq ∈ ran (ρ 5), ZFSet.pair q Fq ∈ ρ 5 ∧
          ∃ B ∈ ran Fq, ZFSet.pair (ρ 0) B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 6 ∧ ZFSet.pair u t ∈ ρ 4) →
          ∃ a ∈ ρ 1, ∃ v ∈ ρ 6, ZFSet.pair v u ∈ ρ 4 ∧ ZFSet.pair v a ∈ ρ 4) :=
      (PureDelta0.mem 1 2).and ((PureDelta0.ball 1 hInU).and
        (PureDelta0.ball 6 (hInU.imp (PureDelta0.bex 2 (PureDelta0.bex 8
          ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 7)))))))
    -- Now wrap `pr = pair z A ∧ ∃ γ ∈ η₀, (γ, A) ∈ enumA ∧ IsMaxInU z A ∧ ∀ γ' ∈ γ, ∀ A' ∈ Ant,
    -- ...`:
    -- env: `0=pr, 1=ω₁×ω₁, 2=Ant, 3=η₀, 4=enumA, 5=W, 6=leα, 7=pick, 8=Pα`
    let shM1 : ℕ → ℕ | 0 => 2 | 1 => 1 | 2 => 5 | 3 => 8 | 4 => 9 | 5 => 10 | _ => 11
    let shM2 : ℕ → ℕ | 0 => 4 | 1 => 0 | 2 => 7 | 3 => 10 | 4 => 11 | 5 => 12 | _ => 13
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair z A ∧ ∃ γ ∈ ρ 3, ZFSet.pair γ A ∈ ρ 4 ∧
          (A ∈ ρ 2 ∧ (∀ r ∈ A, ∃ q ∈ ρ 5, ZFSet.pair r q ∈ ρ 6 ∧ ∃ Fq ∈ ran (ρ 7),
            ZFSet.pair q Fq ∈ ρ 7 ∧
              ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 8 ∧ ZFSet.pair r t ∈ ρ 6) ∧
            ∀ u ∈ ρ 8, (∃ q ∈ ρ 5, ZFSet.pair u q ∈ ρ 6 ∧ ∃ Fq ∈ ran (ρ 7), ZFSet.pair q Fq ∈ ρ 7 ∧
              ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 8 ∧ ZFSet.pair u t ∈ ρ 6) →
              ∃ a ∈ A, ∃ v ∈ ρ 8, ZFSet.pair v u ∈ ρ 6 ∧ ZFSet.pair v a ∈ ρ 6) ∧
          ∀ γ' ∈ γ, ∀ A' ∈ ρ 2, ZFSet.pair γ' A' ∈ ρ 4 →
            ¬ (A' ∈ ρ 2 ∧ (∀ r ∈ A', ∃ q ∈ ρ 5, ZFSet.pair r q ∈ ρ 6 ∧ ∃ Fq ∈ ran (ρ 7),
              ZFSet.pair q Fq ∈ ρ 7 ∧
                ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 8 ∧ ZFSet.pair r t ∈ ρ 6) ∧
              ∀ u ∈ ρ 8, (∃ q ∈ ρ 5, ZFSet.pair u q ∈ ρ 6 ∧ ∃ Fq ∈ ran (ρ 7),
                ZFSet.pair q Fq ∈ ρ 7 ∧
                ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 8 ∧ ZFSet.pair u t ∈ ρ 6) →
                ∃ a ∈ A', ∃ v ∈ ρ 8, ZFSet.pair v u ∈ ρ 6 ∧ ZFSet.pair v a ∈ ρ 6)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((hMaxRaw.reindex shM1).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 9).imp
            ((hMaxRaw.reindex shM2).not)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod I.W I.W, antichainsIn M Pα,
       η₀, enumA, W, Pα.le, pick, Pα.P] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem h1M h1M
        · exact antichainsIn_mem Pα
        · exact hη₀M
        · exact hEnumAM
        · exact hWM
        · exact Pα.le_mem
        · exact hPickM
        · exact Pα.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) (antichainsIn_mem Pα))
  have hFFn : ZFSet.IsFunc (ZFSet.prod I.W I.W) (antichainsIn M Pα) F :=
    ⟨ZFSet.sep_subset, fun z hz => by
      let U := ZFSet.sep (fun r => ∃ q ∈ W, ZFSet.pair r q ∈ Pα.le ∧ ∃ Fq ∈ ran pick,
        ZFSet.pair q Fq ∈ pick ∧
          ∃ B ∈ ran Fq, ZFSet.pair z B ∈ Fq ∧ ∃ t ∈ B, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) Pα.P
      have hUM : U ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2 ∧ ∃ Fq ∈ ran (ρ 3), ZFSet.pair q Fq ∈ ρ 3 ∧
              ∃ B ∈ ran Fq, ZFSet.pair (ρ 4) B ∈ Fq ∧ ∃ t ∈ B, t ∈ ρ 5 ∧
                ZFSet.pair (ρ 0) t ∈ ρ 2) :=
          PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 1 0 5).and
              (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 7 0 1).and
                (PureDelta0.bex 0 ((PureDelta0.mem 0 9).and (PureDelta0.pair_mem 4 0 6))))))))
        have hD1 := hRaw.toDefinable1 (M := M) [W, Pα.le, pick, z, Pα.P] (fun x hx => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl | rfl
          · exact hWM
          · exact Pα.le_mem
          · exact hPickM
          · exact TransitiveModel.trans (TransitiveModel.prod_mem h1M h1M) hz
          · exact Pα.P_mem)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) Pα.P_mem
      obtain ⟨A₀, hA₀In, hA₀U, hA₀Max⟩ := exists_max_antichain_in_subset Pα hUM ZFSet.sep_subset
      have hMax0 : IsMaxInU z A₀ := ⟨hA₀In, fun r hr => (ZFSet.mem_sep.mp (hA₀U hr)).2,
        fun u huP huIn => hA₀Max u (ZFSet.mem_sep.mpr ⟨huP, huIn⟩)⟩
      obtain ⟨γ₀, hγ₀η, hγ₀A₀⟩ := hEnumASurj A₀ hA₀In
      let S_ord : Set Ordinal.{u} := { rk | ∃ γ ∈ η₀, rk = γ.rank ∧ ∃ A ∈ antichainsIn M Pα,
        ZFSet.pair γ A ∈ enumA ∧ IsMaxInU z A }
      obtain ⟨γ, hγη, hγrk, A, hAIn, hγA,
        hMax⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S_ord
        ⟨γ₀.rank, γ₀, hγ₀η, rfl, A₀, hA₀In, hγ₀A₀, hMax0⟩
      have hMin : ∀ γ' ∈ γ, ∀ A' ∈ antichainsIn M Pα, ZFSet.pair γ' A' ∈ enumA → ¬ IsMaxInU z A' :=
        fun γ' hγ'γ A' hA'In hγ'A' hMax' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S_ord
          ⟨γ', hη₀Ord.isTransitive _ hγη hγ'γ, rfl, A', hA'In, hγ'A',
            hMax'⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hγ'γ)
      refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hAIn⟩, z, hz, A, hAIn, rfl,
        γ, hγη, hγA, hMax, hMin⟩, fun A' hA' => ?_⟩
      obtain ⟨_, _, _, _, hA'In, hp, γ', hγ'η, hγ'A', hMax', hMin'⟩ := ZFSet.mem_sep.mp hA'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases ZFSet.IsOrdinal.mem_trichotomous (hη₀Ord.mem hγ'η) (hη₀Ord.mem hγη) with hlt | heq |
        hgt
      · exact (hMin γ' hlt A' hA'In hγ'A' hMax').elim
      · exact (isFunction_of_isFunc hEnumAFn).2 γ A' A (heq ▸ hγ'A') hγA
      · exact (hMin' γ hgt A hAIn hγA hMax).elim⟩
  have hFN : F ∈ I.names := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => by
      obtain ⟨z, hz, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFFn.1 hpr)
      obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn Pα).mp hA
      exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr ⟨hAM,
        fun t ht => I.conds_mono hαM h2M hαSub (hAAnti.1 ht), hCCC A hAM hAAnti⟩⟩, hFFn.2⟩
  refine ⟨F, hFN, fun z hz => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hFFn) ((dom_eq_of_isFunc hFFn).symm ▸ hz)
  obtain ⟨_, _, _, _, hAIn, hp, _, _, _, hMax, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  refine ⟨hAIn, fun r hr => ?_, fun r hrP ⟨q, hqW, hrq, t, ht, htP, hrt⟩ => ?_⟩
  · obtain ⟨q, hqW, hrq, Fq, _, hqFq, B, _, hzB, t, htB, htP, hrt⟩ := hMax.2.1 r hr
    have hFqEq : Fq = apply pick q := (apply_eq_of_mem (isFunction_of_isFunc hPickFn) hqFq).symm
    subst hFqEq
    have hFqFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp (apply_mem_codomain hPickFn hqW)).2
    have hBEq : B = apply (apply pick q) z :=
      (apply_eq_of_mem (isFunction_of_isFunc hFqFn) hzB).symm
    exact ⟨q, hqW, hrq, t, hBEq ▸ htB, htP, hrt⟩
  · have hPickApp :=
      pair_apply_mem (isFunction_of_isFunc hPickFn) ((dom_eq_of_isFunc hPickFn).symm ▸ hqW)
    have hFqFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp (apply_mem_codomain hPickFn hqW)).2
    have hBApp := pair_apply_mem (isFunction_of_isFunc hFqFn) ((dom_eq_of_isFunc hFqFn).symm ▸ hz)
    exact hMax.2.2 r hrP ⟨q, hqW, hrq, apply pick q, mem_ran.mpr ⟨q, hPickApp⟩, hPickApp,
      apply (apply pick q) z, mem_ran.mpr ⟨z, hBApp⟩, hBApp, t, ht, htP, hrt⟩


/-- The assignment `R, W, p, α, α, …`. -/
def env (R O p a : ZFSet.{u}) : ℕ → ZFSet.{u} := envCons R (envCons O (envCons p fun _ ↦ a))

/-- The assignment `F, G, W, p, α, α, …`. -/
def env' (F G O p a : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons F (envCons G (envCons O (envCons p fun _ ↦ a)))

theorem env'_mem {T : Set ZFSet.{u}} {F G O p a : ZFSet.{u}} (hF : F ∈ T) (hG : G ∈ T)
    (hO : O ∈ T) (hp : p ∈ T) (ha : a ∈ T) : ∀ i, env' F G O p a i ∈ T
  | 0 => hF
  | 1 => hG
  | 2 => hO
  | 3 => hp
  | _ + 4 => ha

/-- The formula `φ` expresses the property `Φ` of the evaluation of the name `F` by `G`. -/
def Expresses (φ : ZFFormula) (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∀ T : Set ZFSet.{u}, IsTransitiveClass T →
      ∀ F ∈ T, ∀ G ∈ T, ∀ O ∈ T, ∀ p ∈ T, ∀ a ∈ T, ∀ R ∈ T,
        (∀ z, z ∈ R ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) →
        (Realize T φ (env' F G O p a) ↔ Φ T (env R O p a))

theorem exists_formula {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) : ∃ φ : ZFFormula, Expresses φ Φ := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a ∈ ρ 4, ∃ b ∈ ρ 4, ρ 0 = ZFSet.pair a b) :=
    PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2))
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ A ∈ ran (ρ 2), ZFSet.pair (ρ 0) A ∈ ρ 2 ∧
      ∃ t ∈ A, t ∈ ρ 3) :=
    PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 0 (PureDelta0.mem 0 5)))
  have h3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 0,
      (∃ a ∈ ρ 3, ∃ b ∈ ρ 3, z = ZFSet.pair a b) ∧
        ∃ A ∈ ran (ρ 1), ZFSet.pair z A ∈ ρ 1 ∧ ∃ t ∈ A, t ∈ ρ 2) :=
    PureDelta0.ball 0 (h1.and h2)
  have h4 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ dom (ρ 1),
      (∃ a ∈ ρ 3, ∃ b ∈ ρ 3, z = ZFSet.pair a b) →
        (∃ A ∈ ran (ρ 1), ZFSet.pair z A ∈ ρ 1 ∧ ∃ t ∈ A, t ∈ ρ 2) → z ∈ ρ 0) :=
    PureDelta0.ball_dom 1 (h1.imp (h2.imp (PureDelta0.mem 0 1)))
  obtain ⟨φ, h⟩ := ((h3.and h4).toPureFormula.and
    (hΦ.reindex (fun | 0 => 0 | 1 => 3 | 2 => 4 | _ => 5))).ex
  refine ⟨φ, fun T hT F hF G hG O hO p hp a ha R hR hs ↦ ?_⟩
  rw [h T hT _ (env'_mem hF hG hO hp ha)]
  have he (S : ZFSet.{u}) :
      (envCons S (env' F G O p a)) ∘ (fun | 0 => 0 | 1 => 3 | 2 => 4 | _ => 5) =
      env S O p a := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl
  constructor
  · rintro ⟨S, -, ⟨h1, h2⟩, hc⟩
    rw [he] at hc
    have : S = R := by
      ext z
      rw [hs]
      exact ⟨h1 z, fun ⟨h3, A, hA, h4, h5⟩ ↦ h2 z (mem_dom.mpr ⟨A, h4⟩) h3 ⟨A, hA, h4, h5⟩⟩
    exact this ▸ hc
  · intro hc
    exact ⟨R, hR, ⟨fun z hz ↦ (hs z).mp hz, fun z _ h1 h2 ↦ (hs z).mpr ⟨h1, h2⟩⟩, by rwa [he]⟩

theorem mem_evalRel_iff {F G : ZFSet.{u}}
    (hF : F ∈ I.names) (z : ZFSet.{u}) : z ∈ I.eval F G ↔
      (∃ a ∈ I.W, ∃ b ∈ I.W, z = ZFSet.pair a b) ∧
        ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G := by
  have hf := ((mem_funsIn (prod_mem I.W_mem I.W_mem)
    (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp hF).2
  have ha {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod I.W I.W) :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hz)
  constructor
  · intro h
    obtain ⟨hz, t, ht, hG⟩ := ZFSet.mem_sep.mp h
    exact ⟨by simpa only [ZFSet.mem_prod] using hz, _, mem_ran.mpr ⟨z, ha hz⟩, ha hz, t, ht, hG⟩
  · rintro ⟨⟨a, h1, b, h2, rfl⟩, A, -, hA, t, ht, hG⟩
    have hz := ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩
    exact ZFSet.mem_sep.mpr ⟨hz, t, (isFunction_of_isFunc hf).2 _ _ _ hA (ha hz) ▸ ht, hG⟩

/-- The names for the assignment `F, G, W, p, α, α, …`. -/
def fnames (P F O p a : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  env' (check ∅ F) (gDot P ∅) (check ∅ O) (check ∅ p) (check ∅ a)

theorem definable_forces_names (φ : ZFFormula) {p : ZFSet.{u}} (hp : p ∈ M)
    (a l q F : ℕ) : DefinablePred M (fun ρ ↦ ρ a ∈ I.L ∧
      UniformForces M (I.conds (ρ a)) (ρ l) φ (ρ q)
        (fnames (I.conds (ρ a)) (ρ F) I.W p (ρ a))) := by
  have h0 := empty_mem M
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hP2 : I.conds I.L ∈ M := I.conds_mem I.L_mem
  have hck := definable2_check h0
  have hD : DefinablePred M (fun ρ ↦ ρ (a + 1) ∈ I.L ∧ ρ 0 = I.conds (ρ (a + 1))) := by
    have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ dom (ρ 0), x ∈ ρ (a + 2)) :=
      PureDelta0.ball_dom 0 (PureDelta0.mem 0 (a + 3))
    refine ((DefinablePred.mem_const I.L_mem (a + 1)).and
      ((DefinablePred.ball ht 0 ((DefinablePred.mem_const hP2 0).and h1.toDefinablePred)).and
        (DefinablePred.ball_const ht hP2 (h1.toDefinablePred.imp
          (DefinablePred.mem hn 0 1))))).of_iff fun ρ hρ ↦ and_congr_right fun hα ↦ ?_
    have hiff (x : ZFSet.{u}) := I.mem_conds_iff (p := x) (hρ (a + 1)) I.L_mem
      (I.L_ord.isTransitive _ hα)
    constructor
    · rintro ⟨h1, h2⟩
      ext x
      exact ⟨fun hx ↦ (hiff x).mpr ⟨(h1 x hx).1, (h1 x hx).2⟩,
        fun hx ↦ h2 x ((hiff x).mp hx).1 ((hiff x).mp hx).2⟩
    · intro h
      simp only [envCons_zero, envCons_succ, h]
      exact ⟨fun x hx ↦ (hiff x).mp hx, fun x hx h' ↦ (hiff x).mpr ⟨hx, h'⟩⟩
  have hΓ : DefinablePred M (fun ρ ↦ ρ 0 = gDot (ρ 1) ∅) := by
    refine ((DefinablePred.ball ht 0 (DefinablePred.bex ht 2 (DefinablePred.ex
      ((hck.reindex (fun | 0 => 1 | _ => 0)).and (PureDelta0.isPair 0 1 2).toDefinablePred)))).and
      (DefinablePred.ball ht 1 (DefinablePred.ex ((hck.reindex (fun | 0 => 1 | _ => 0)).and
        (PureDelta0.pair_mem 0 1 2).toDefinablePred)))).of_iff fun ρ hρ ↦ ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩
      ext z
      rw [mem_gDot]
      constructor
      · intro hz
        obtain ⟨p, hp, c, -, rfl, h⟩ := h1 z hz
        exact ⟨p, hp, h⟩
      · rintro ⟨p, hp, rfl⟩
        obtain ⟨c, -, rfl, h⟩ := h2 p hp
        exact h
    · intro h
      rw [h]
      refine ⟨fun z hz ↦ ?_, fun p hp ↦ ⟨_, check_mem h0 (ht (hρ 1) hp), rfl,
        mem_gDot.mpr ⟨p, hp, rfl⟩⟩⟩
      obtain ⟨p, hp, rfl⟩ := mem_gDot.mp hz
      exact ⟨p, hp, _, check_mem h0 (ht (hρ 1) hp), rfl, rfl⟩
  have hU := DefinablePred.uniformForces (M := M) φ 1 (l + 6) (q + 6)
    (fun | 0 => 2 | 1 => 0 | 2 => 3 | 3 => 4 | _ => 5)
  have h1 : DefinablePred M (fun ρ ↦ ρ 5 = check ∅ (ρ (a + 6)) ∧ ρ 4 = check ∅ p ∧
      ρ 3 = check ∅ I.W ∧
      ρ 2 = check ∅ (ρ (F + 6)) ∧ (ρ (a + 6) ∈ I.L ∧ ρ 1 = I.conds (ρ (a + 6))) ∧
      ρ 0 = gDot (ρ 1) ∅ ∧ UniformForces M (ρ 1) (ρ (l + 6)) φ (ρ (q + 6))
        (env' (ρ 2) (ρ 0) (ρ 3) (ρ 4) (ρ 5))) := by
    refine (hck.reindex (fun | 0 => a + 6 | _ => 5)).and
      ((DefinablePred.eq_const (check_mem h0 hp) 4).and
      ((DefinablePred.eq_const (check_mem h0 I.W_mem) 3).and
      ((hck.reindex (fun | 0 => F + 6 | _ => 2)).and
      ((hD.reindex (fun | 0 => 1 | i + 1 => i + 6)).and (hΓ.and (hU.of_iff fun ρ _ ↦ ?_))))))
    have : (ρ ∘ (fun | 0 => 2 | 1 => 0 | 2 => 3 | 3 => 4 | _ => 5 : ℕ → ℕ)) =
        env' (ρ 2) (ρ 0) (ρ 3) (ρ 4) (ρ 5) := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | 2 => rfl
      | 3 => rfl
      | _ + 4 => rfl
    rw [this]
  refine h1.ex.ex.ex.ex.ex.ex.of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, rfl, rfl, rfl, rfl, ⟨hα, rfl⟩, rfl, h⟩
    exact ⟨hα, h⟩
  · rintro ⟨hα, h⟩
    have hDM : I.conds (ρ a) ∈ M := I.conds_mem (hρ a)
    let P : ForcingPoset M := {
      P := I.conds (ρ a)
      le := ZFSet.prod (I.conds (ρ a)) (I.conds (ρ a))
      one := ∅
      P_mem := hDM
      le_mem := prod_mem hDM hDM
      one_mem := h0
      one_mem_P := I.empty_mem_conds (hρ a)
      le_subset := fun _ h ↦ h
      le_refl := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩
      le_trans := fun _ _ _ h h' ↦ ZFSet.pair_mem_prod.mpr
        ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
      le_one := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, I.empty_mem_conds (hρ a)⟩ }
    exact ⟨_, check_mem h0 (hρ a), _, check_mem h0 hp, _, check_mem h0 I.W_mem, _,
      check_mem h0 (hρ F), _, hDM, _,
      gDot_mem P, rfl, rfl, rfl, rfl, ⟨hα, rfl⟩, rfl, h⟩

theorem empty_nice : ZFSet.prod (ZFSet.prod I.W I.W) {∅} ∈
    I.names := by
  have h1 := prod_mem (I.W_mem) I.W_mem
  have hP2 : I.conds I.L ∈ M := I.conds_mem I.L_mem
  have h0 := empty_mem M
  refine (mem_funsIn h1 (cntSubsetsIn_mem hP2)).mpr
    ⟨prod_mem h1 (singleton_mem h0), fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton.mp hA]
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hP2).mpr ⟨h0,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, isCountableIn_of_isFiniteIn h0 isFiniteIn_empty⟩⟩
  · exact ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩,
      fun A hA ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hA).2⟩

/-- The condition `q` forces the relation named by `F` to have the property. -/
def Loc (φ : ZFFormula) (p α le q F : ZFSet.{u}) : Prop :=
  α ∈ I.L ∧ UniformForces M (I.conds α) le φ q (fnames (I.conds α) F I.W p α)

theorem definable_loc (φ : ZFFormula) {p : ZFSet.{u}} (hp : p ∈ M) (a l q F : ℕ) :
    DefinablePred M (fun ρ ↦ I.Loc φ p (ρ a) (ρ l) (ρ q) (ρ F)) :=
  I.definable_forces_names φ hp a l q F

end

section CTM

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

section Names

/-- Any subset `R ∈ M[G]` of `W × W` is represented by some `F ∈ I.names`
whose antichains lie in `P_α`. -/
theorem exists_name_of_subset {α : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L)
    (hCCC : HasCCC M.carrier (I.poset book hb hbf α hα))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    {R : ZFSet.{u}} (hRMG : R ∈ (M.extend
      (I.poset book hb hbf α hα) hG).carrier)
    (hRSub : R ⊆ ZFSet.prod I.W I.W) :
    ∃ F ∈ I.names,
      (∀ z ∈ ZFSet.prod I.W I.W,
        apply F z ⊆ I.conds α) ∧
      I.eval F (genericSet (I.poset book hb hbf α hα) G) =
        R := by
  have : TransitiveModel M.carrier := M.model
  let Pα := I.poset book hb hbf α hα
  have h1M : I.W ∈ M.carrier := I.W_mem
  have h2M : I.L ∈ M.carrier := I.L_mem
  have hP2M : I.conds I.L ∈ M.carrier := I.conds_mem h2M
  have hαM : α ∈ M.carrier :=
    (ZFSet.mem_insert_iff.mp hα).elim (· ▸ h2M) (TransitiveModel.trans h2M)
  have hαSub : α ⊆ I.L := (ZFSet.mem_insert_iff.mp hα).elim (· ▸ fun _ h => h)
    (I.L_ord.isTransitive _)
  obtain ⟨τ, hτM, hτName, hREq⟩ := hRMG
  obtain ⟨F, hFFuns, _,
    hFIff⟩ := ccc_nice_antichain_map M Pα (TransitiveModel.prod_mem h1M h1M) hτM hτName
  obtain ⟨hFM, hFFn⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (antichainsIn_mem Pα)).mp hFFuns
  have hFN : F ∈ I.names :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => by
      obtain ⟨z, hz, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFFn.1 hpr)
      obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn Pα).mp hA
      exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr ⟨hAM,
        fun t ht => I.conds_mono hαM h2M hαSub (hAAnti.1 ht), hCCC A hAM hAAnti⟩⟩, hFFn.2⟩
  refine ⟨F, hFN, fun z hz => ((mem_antichainsIn Pα).mp (apply_mem_codomain hFFn hz)).2.1,
    ZFSet.ext fun z => ?_⟩
  constructor
  · intro hz
    obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    obtain ⟨_, _, t, htF, htG⟩ := I.mem_eval.mp hz
    rw [← hREq]
    exact (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩) G hG).mpr ⟨t, htF,
      (mem_genericSet hG.subset).mp htG⟩
  · intro hz
    obtain ⟨ξ', hξ', ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hRSub hz)
    obtain ⟨t, htF, htG⟩ := (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hξ', hξ⟩) G hG).mp (hREq.symm ▸ hz)
    exact I.mem_eval.mpr ⟨hξ', hξ, t, htF, (mem_genericSet hG.subset).mpr htG⟩
variable {α p : ZFSet.{u}} (hα : α ∈ I.L)

include hb hbf hα in
theorem fnames_mem {F : ZFSet.{u}} (hF : F ∈ M.carrier) (hp : p ∈ M.carrier) (i : ℕ) :
    fnames (I.conds α) F I.W p α i ∈ M.carrier :=
  have h0 := empty_mem M.carrier
  env'_mem (check_mem h0 hF) (gDot_mem (I.before hb hbf hα)) (check_mem h0 I.W_mem)
    (check_mem h0 hp) (check_mem h0 (trans I.L_mem hα)) i

include hb hbf hα in
theorem fnames_isName {F : ZFSet.{u}} : ∀ i, IsName (I.conds α)
    (fnames (I.conds α) F I.W p α i)
  | 0 => isName_check (I.before hb hbf hα).one_mem_P _
  | 1 => isName_gDot (I.before hb hbf hα).one_mem_P
  | 2 => isName_check (I.before hb hbf hα).one_mem_P _
  | 3 => isName_check (I.before hb hbf hα).one_mem_P _
  | _ + 4 => isName_check (I.before hb hbf hα).one_mem_P _

theorem val_fnames {F : ZFSet.{u}} {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.before hb hbf hα) K) :
    val K ∘ fnames (I.conds α) F I.W p α =
      env' F (genericSet (I.before hb hbf hα) K) I.W p α := by
  funext i
  match i with
  | 0 => exact val_check hK.one_mem _
  | 1 => exact val_gDot hK.toIsFilter
  | 2 => exact val_check hK.one_mem _
  | 3 => exact val_check hK.one_mem _
  | _ + 4 => exact val_check hK.one_mem _

theorem truth {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {φ : ZFFormula}
    (hφ : Expresses φ Φ)
    (hp : p ∈ M.carrier) {F : ZFSet.{u}} (hF : F ∈ I.names) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.before hb hbf hα) K) :
    Φ (M.extend _ hK).carrier (env (I.eval F (genericSet (I.before hb hbf hα) K))
        I.W p α) ↔
      ∃ q ∈ K, UniformForces M.carrier (I.conds α) (I.le book α) φ q
        (fnames (I.conds α) F I.W p α) := by
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hFM := trans I.names_mem hF
  have hG : genericSet (I.before hb hbf hα) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hnm := I.fnames_mem hb hbf hα hFM hp
  rw [← hφ _ (trans (M := (M.extend _ hK).carrier)) F (hs hFM) _ hG _ (hs I.W_mem) p (hs hp) α
    (hs (trans I.L_mem hα)) _
    (I.eval_mem_ext (N := (M.extend _ hK).carrier) hs hF hG) (fun z ↦ I.mem_evalRel_iff hF z),
    ← I.val_fnames hb hbf hα hK]
  refine (truth_lemma hK φ hnm (I.fnames_isName hb hbf hα)).trans ?_
  exact exists_congr fun q ↦ and_congr_right fun hq ↦ (uniformForces_iff_forces
    (I.before hb hbf hα) φ (trans (I.before hb hbf hα).P_mem (hK.subset hq)) hnm).symm

theorem mono {φ : ZFFormula} {F q r : ZFSet.{u}} (hF : F ∈ M.carrier) (hp : p ∈ M.carrier)
    (hrq : (I.before hb hbf hα).Le r q)
    (h : UniformForces M.carrier (I.conds α) (I.le book α) φ q
      (fnames (I.conds α) F I.W p α)) :
    UniformForces M.carrier (I.conds α) (I.le book α) φ r
      (fnames (I.conds α) F I.W p α) := by
  have hnm := I.fnames_mem hb hbf hα hF hp
  have hP := (I.before hb hbf hα).P_mem
  exact (uniformForces_iff_forces (I.before hb hbf hα) φ (trans hP hrq.mem_left) hnm).mpr
    (((uniformForces_iff_forces (I.before hb hbf hα) φ (trans hP hrq.mem_right) hnm).mp h).mono hrq)

theorem of_all_generic {φ : ZFFormula} {F : ZFSet.{u}} (hF : F ∈ M.carrier)
    (hp : p ∈ M.carrier) (h : ∀ K, IsGeneric (I.before hb hbf hα) K → ∃ q ∈ K,
      UniformForces M.carrier (I.conds α) (I.le book α) φ q
        (fnames (I.conds α) F I.W p α)) :
    UniformForces M.carrier (I.conds α) (I.le book α) φ ∅
      (fnames (I.conds α) F I.W p α) := by
  have hnm := I.fnames_mem hb hbf hα hF hp
  refine (uniformForces_iff_forces (I.before hb hbf hα) φ (empty_mem M.carrier) hnm).mpr ?_
  refine Forces.of_dense (I.before hb hbf hα).one_mem_P fun r hr _ ↦ ?_
  obtain ⟨K, hK, hrK⟩ := exists_generic M _ hr
  obtain ⟨q, hqK, hq⟩ := h K hK
  obtain ⟨s, hs, hsr, hsq⟩ := hK.directed hrK hqK
  exact ⟨s, hK.subset hs, hsr, (uniformForces_iff_forces (I.before hb hbf hα) φ
    (trans (I.before hb hbf hα).P_mem (hK.subset hs)) hnm).mp (I.mono hb hbf hα hF hp hsq hq)⟩

theorem glue {A f : ZFSet.{u}} (hc : HasCCC M.carrier (I.before hb hbf hα))
    (hA : A ∈ antichainsIn M.carrier (I.before hb hbf hα))
    (hm : ∀ u ∈ (I.before hb hbf hα).P, ∃ q ∈ A, (I.before hb hbf hα).Compat u q)
    (hf : f ∈ M.carrier) (hff : ZFSet.IsFunc A (I.names) f) :
    ∃ F ∈ I.names, ∀ K, IsGeneric (I.before hb hbf hα) K → ∃ q ∈ K, q ∈ A ∧
      I.eval F (genericSet (I.before hb hbf hα) K) =
        I.eval (apply f q) (genericSet (I.before hb hbf hα) K) := by
  let P := I.before hb hbf hα
  obtain ⟨hAM, hAa⟩ := (mem_antichainsIn P).mp hA
  obtain ⟨F, hF, hg⟩ := I.glue_antichain hb hbf hα hc hAM hf hff
  refine ⟨F, hF, fun K hK ↦ ?_⟩
  obtain ⟨w, hw, q, hq, hwq⟩ := FSBook.meets hK hK.one_mem hAM fun v hv _ ↦ hm v hv
  have hqK : q ∈ K := hK.upward hw (hAa.1 hq) hwq
  refine ⟨q, hqK, hq, ZFSet.ext fun z ↦ ?_⟩
  simp only [eval, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ?_
  obtain ⟨hFz, h1, h2⟩ := hg z hz
  constructor
  · rintro ⟨r, hr, hrK⟩
    have hrK := (mem_genericSet hK.subset).mp hrK
    obtain ⟨q', hq', hrq, t, ht, htP, hrt⟩ := h1 r hr
    have hqq : q' = q := by
      by_contra hne
      obtain ⟨v, hv, h3, h4⟩ := hK.directed (hK.upward hrK (hAa.1 hq') hrq) hqK
      exact hAa.2 q' hq' q hq hne ⟨v, hK.subset hv, h3, h4⟩
    exact ⟨t, hqq ▸ ht, (mem_genericSet hK.subset).mpr (hK.upward hrK htP hrt)⟩
  · rintro ⟨t, ht, htK⟩
    have htK := (mem_genericSet hK.subset).mp htK
    obtain ⟨v, hv, hvq, hvt⟩ := hK.directed hqK htK
    obtain ⟨w, hw, a, ha, hwa⟩ := FSBook.meets hK hv ((mem_antichainsIn P).mp hFz).1 fun u hu huv ↦
      h2 u hu ⟨q, hq, P.le_trans huv hvq, t, ht, hK.subset htK, P.le_trans huv hvt⟩
    exact ⟨a, ha, (mem_genericSet hK.subset).mpr
      (hK.upward hw (((mem_antichainsIn P).mp hFz).2.1 ha) hwa)⟩

theorem exists_loc {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    {φ : ZFFormula}
    (hφ : Expresses φ Φ)
    (hc : HasCCC M.carrier (I.before hb hbf hα)) (hp : p ∈ M.carrier)
    (hex : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
      ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧
        Φ (M.extend _ hK).carrier (env R I.W p α)) :
    ∃ F ∈ I.names, I.Loc φ p α (I.le book α) ∅ F := by
  let P := I.before hb hbf hα
  have hPM : P.P ∈ M.carrier := P.P_mem
  let D := ZFSet.sep (fun q ↦ ∃ F ∈ I.names,
    I.Loc φ p α (I.le book α) q F) P.P
  have hq (F : ℕ) (q : ℕ) : DefinablePred M.carrier (fun ρ ↦
      I.Loc φ p α (I.le book α) (ρ q) (ρ F)) :=
    (((I.definable_loc φ hp 0 1 (q + 2) (F + 2)).spec (trans I.L_mem hα)).spec P.le_mem).of_iff
      fun _ _ ↦ Iff.rfl
  have hD : D ∈ M.carrier := sep_mem_of_definable (DefinablePred.of_iff
    (DefinablePred.bex_const trans I.names_mem (hq 0 1)) fun _ _ ↦ Iff.rfl) hPM
  have hDd : P.IsDense D := by
    intro v hv
    obtain ⟨K, hK, hvK⟩ := exists_generic M P hv
    obtain ⟨R, hR, hRs, hΦR⟩ := hex K hK
    obtain ⟨F, hF, -, hFR⟩ := I.exists_name_of_subset hb hbf
      (ZFSet.mem_insert_of_mem _ hα) hc hK hR hRs
    obtain ⟨q, hqK, h⟩ := (I.truth hb hbf hα hφ hp hF hK).mp (hFR.symm ▸ hΦR)
    obtain ⟨r, hr, hrv, hrq⟩ := hK.directed hvK hqK
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hK.subset hr, F, hF, hα,
      I.mono hb hbf hα (trans I.names_mem hF) hp hrq h⟩, hrv⟩
  obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable ((mem_antichainsIn P).mp hA).1
    I.names_mem
    (P := fun q F ↦ I.Loc φ p α (I.le book α) q F) (hq 1 0)
    fun q hq ↦ (ZFSet.mem_sep.mp (hAD hq)).2
  obtain ⟨F, hF, hg⟩ := I.glue hb hbf hα hc hA (fun v hv ↦ by
    obtain ⟨d, hd, hdv⟩ := hDd v hv
    obtain ⟨q, hqA, w, hw, hwd, hwq⟩ := hAm d hd
    exact ⟨q, hqA, w, hw, P.le_trans hwd hdv, hwq⟩) hf hff
  refine ⟨F, hF, hα, I.of_all_generic hb hbf hα (trans I.names_mem hF) hp fun K hK ↦ ?_⟩
  obtain ⟨q, hqK, hqA, he⟩ := hg K hK
  refine (I.truth hb hbf hα hφ hp hF hK).mp ?_
  rw [he]
  exact (I.truth hb hbf hα hφ hp (apply_mem_codomain hff hqA) hK).mpr ⟨q, hqK, (hfs q hqA).2⟩

end Names

/-- If every stage with ccc iterands has a relation on `W` with the first-order property `Φ`, and
iterands with the property `Φ` are ccc, then some iteration has iterands with property `Φ`
throughout. -/
theorem exists_book {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ)
    {p : ZFSet.{u}} (hp : p ∈ M.carrier)
    (hccc : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L),
      (∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        Φ (M.extend _ hK).carrier (env (I.eval (apply book α)
          (genericSet (I.before hb hbf hα) K)) I.W p α)) →
      I.StageCCC hb hbf (pointPoset M.carrier) hα)
    (hex : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧
          Φ (M.extend _ hK).carrier (env R I.W p α)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) ∧
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
          Φ (M.extend _ hK).carrier (env (I.eval (apply book α)
            (genericSet (I.before hb hbf hα) K)) I.W p α) := by
  obtain ⟨φ, hφ⟩ := exists_formula hΦ
  have hGood : Definable3 M.carrier (fun α le F ↦ I.Loc φ p α le ∅ F) :=
    ((I.definable_loc φ hp 1 2 0 3).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) I.names_mem I.empty_nice hGood
  obtain ⟨book, hb, hbf, hbC⟩ := I.exists_dynamic_book I.empty_nice hC
    fun α hα l hl ↦ hu α (trans I.L_mem hα) l hl
  refine ⟨book, hb, hbf, fun α ↦ ?_⟩
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro hα
  have hc : HasCCC M.carrier (I.before hb hbf hα) :=
    I.ccc hb hbf α _ fun β hβ hβα ↦ hccc book hb hbf β hβ (ih β hβα hβ).2
  refine ⟨hc, fun K hK ↦ ?_⟩
  have hbα := apply_mem_codomain hbf hα
  exact (I.truth hb hbf hα hφ hp hbα hK).mpr ⟨∅, hK.one_mem,
    (hs _ _ _ (hbC α hα) (I.exists_loc hb hbf hα hφ hc hp (hex book hb hbf α hα hc))).2⟩

end CTM

end Frame

end TopologyByExample.Forcing
