/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.SupercompactCardinals

/-!
# The ultrapower by a normal fine ultrafilter

The quotient of the functions on `P_κ(λ)` in a transitive model `M` by equality on a set of the
ultrafilter, with its membership relation. On the functions with values in a fixed set the relation
is an element of `M`, and nonempty subsets in `M` have minimal elements.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Functions modulo the ultrafilter -/

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Constant function on domain `P` taking value `c`. -/
def mkConstFunc (P c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ P, p = ZFSet.pair x c) (ZFSet.prod P {c})

theorem pair_mem_mkConstFunc {P c x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ mkConstFunc P c ↔ x ∈ P ∧ y = c := by
  unfold mkConstFunc
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  constructor
  · rintro ⟨⟨hx, rfl⟩, _⟩; exact ⟨hx, rfl⟩
  · rintro ⟨hx, rfl⟩; exact ⟨⟨hx, rfl⟩, x, hx, rfl⟩

theorem mkConstFunc_mem {P c : ZFSet.{u}} (hPM : P ∈ M) (hcM : c ∈ M) :
    mkConstFunc P c ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ρ 0 = ZFSet.pair x (ρ 2)) :=
    PureDelta0.bex 1 (PureDelta0.isPair 0 3 1)
  have hD1 := hRaw.toDefinable1 (M := M) [P, c] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.prod_mem hPM (TransitiveModel.singleton_mem hcM))

theorem isFunc_mkConstFunc {P c V : ZFSet.{u}} (hcV : c ∈ V) :
    ZFSet.IsFunc P V (mkConstFunc P c) := by
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.mem_singleton.mp hy) ▸ hcV⟩
  · exact ⟨c, pair_mem_mkConstFunc.mpr ⟨hx, rfl⟩, fun y hy => (pair_mem_mkConstFunc.mp hy).2⟩

theorem isFunction_mkConstFunc (P c : ZFSet.{u}) : IsFunction (mkConstFunc P c) :=
  isFunction_of_isFunc (isFunc_mkConstFunc (ZFSet.mem_singleton.mpr rfl))

theorem dom_mkConstFunc (P c : ZFSet.{u}) : dom (mkConstFunc P c) = P :=
  dom_eq_of_isFunc (isFunc_mkConstFunc (ZFSet.mem_singleton.mpr rfl))

theorem apply_mkConstFunc {P c x : ZFSet.{u}} (hx : x ∈ P) :
    apply (mkConstFunc P c) x = c :=
  apply_eq_of_mem (isFunction_mkConstFunc P c) (pair_mem_mkConstFunc.mpr ⟨hx, rfl⟩)

/-- Functions `g ∈ M` with `IsFunction g` and `dom g = P_κ(λ)^M`. -/
abbrev UltFun (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam : ZFSet.{u}) : Type (u + 1) :=
  { g : ZFSet.{u} // g ∈ M ∧ IsFunction g ∧ dom g = pKappaLambdaIn M κ lam }

/-- Agreement set `{ x ∈ P_κ(λ)^M | apply g₁ x = apply g₂ x }`. -/
def ultEqSet (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam g₁ g₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => apply g₁ x = apply g₂ x) (pKappaLambdaIn M κ lam)

/-- Membership set `{ x ∈ P_κ(λ)^M | apply g₁ x ∈ apply g₂ x }`. -/
def ultMemSet (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam g₁ g₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => apply g₁ x ∈ apply g₂ x) (pKappaLambdaIn M κ lam)

theorem ultEqSet_mem {κ lam g₁ g₂ : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hg₁ : g₁ ∈ M) (hg₁Fn : IsFunction g₁) (hg₁Dom : dom g₁ = pKappaLambdaIn M κ lam)
    (hg₂ : g₂ ∈ M) (hg₂Fn : IsFunction g₂) (hg₂Dom : dom g₂ = pKappaLambdaIn M κ lam) :
    ultEqSet M κ lam g₁ g₂ ∈ M := by
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ y ∈ ran (ρ 1), ZFSet.pair (ρ 0) y ∈ ρ 1 ∧ ZFSet.pair (ρ 0) y ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.pair_mem 1 0 3))
  have hD1 := hRaw.toDefinable1 (M := M) [g₁, g₂] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have heq : ultEqSet M κ lam g₁ g₂ = ZFSet.sep (fun x =>
      ∃ y ∈ ran g₁, ZFSet.pair x y ∈ g₁ ∧ ZFSet.pair x y ∈ g₂) (pKappaLambdaIn M κ lam) := by
    ext x; rw [ultEqSet, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hx => ?_
    constructor
    · intro happ
      have h1 := pair_apply_mem hg₁Fn (hg₁Dom.symm ▸ hx)
      have h2 := happ ▸ pair_apply_mem hg₂Fn (hg₂Dom.symm ▸ hx)
      exact ⟨apply g₁ x, mem_ran.mpr ⟨x, h1⟩, h1, h2⟩
    · rintro ⟨y, _, h1, h2⟩
      exact (apply_eq_of_mem hg₁Fn h1).trans (apply_eq_of_mem hg₂Fn h2).symm
  rw [heq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    hPM

theorem ultMemSet_mem {κ lam g₁ g₂ : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hg₁ : g₁ ∈ M) (hg₁Fn : IsFunction g₁) (hg₁Dom : dom g₁ = pKappaLambdaIn M κ lam)
    (hg₂ : g₂ ∈ M) (hg₂Fn : IsFunction g₂) (hg₂Dom : dom g₂ = pKappaLambdaIn M κ lam) :
    ultMemSet M κ lam g₁ g₂ ∈ M := by
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ y₁ ∈ ran (ρ 1), ∃ y₂ ∈ ran (ρ 2),
        ZFSet.pair (ρ 0) y₁ ∈ ρ 1 ∧ ZFSet.pair (ρ 0) y₂ ∈ ρ 2 ∧ y₁ ∈ y₂) :=
    PureDelta0.bex_ran 1 (PureDelta0.bex_ran 3
      ((PureDelta0.pair_mem 2 1 3).and ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0))))
  have hD1 := hRaw.toDefinable1 (M := M) [g₁, g₂] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have heq : ultMemSet M κ lam g₁ g₂ = ZFSet.sep (fun x =>
      ∃ y₁ ∈ ran g₁, ∃ y₂ ∈ ran g₂,
        ZFSet.pair x y₁ ∈ g₁ ∧ ZFSet.pair x y₂ ∈ g₂ ∧ y₁ ∈ y₂) (pKappaLambdaIn M κ lam) := by
    ext x; rw [ultMemSet, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hx => ?_
    constructor
    · intro hmem
      have h1 := pair_apply_mem hg₁Fn (hg₁Dom.symm ▸ hx)
      have h2 := pair_apply_mem hg₂Fn (hg₂Dom.symm ▸ hx)
      exact ⟨apply g₁ x, mem_ran.mpr ⟨x, h1⟩, apply g₂ x, mem_ran.mpr ⟨x, h2⟩, h1, h2, hmem⟩
    · rintro ⟨y₁, _, y₂, _, h1, h2, h12⟩
      rw [apply_eq_of_mem hg₁Fn h1, apply_eq_of_mem hg₂Fn h2]
      exact h12
  rw [heq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    hPM

/-- Equivalence relation `g₁ =_U g₂` on `UltFun M κ lam`. -/
def ultSetoid (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) : Setoid (UltFun M κ lam) where
  r g₁ g₂ := ultEqSet M κ lam g₁.val g₂.val ∈ U
  iseqv :=
    { refl := fun g => by
        have heq : ultEqSet M κ lam g.val g.val = pKappaLambdaIn M κ lam := by
          ext x; simp only [ultEqSet, ZFSet.mem_sep, and_true]
        rw [heq]; exact hU.top_mem
      symm := fun {g₁ g₂} h => by
        have heq : ultEqSet M κ lam g₂.val g₁.val = ultEqSet M κ lam g₁.val g₂.val := by
          ext x; simp only [ultEqSet, ZFSet.mem_sep, eq_comm]
        exact heq ▸ h
      trans := fun {g₁ g₂ g₃} h₁₂ h₂₃ => by
        refine hU.mem_of_superset hκM hlamM (hU.inter_mem _ h₁₂ _ h₂₃)
          (ultEqSet_mem hκM hlamM g₁.property.1 g₁.property.2.1 g₁.property.2.2
            g₃.property.1 g₃.property.2.1 g₃.property.2.2) ZFSet.sep_subset fun x hx => ?_
        obtain ⟨hx1, hx2⟩ := ZFSet.mem_inter.mp hx
        obtain ⟨hxP, h1⟩ := ZFSet.mem_sep.mp hx1
        obtain ⟨_, h2⟩ := ZFSet.mem_sep.mp hx2
        exact ZFSet.mem_sep.mpr ⟨hxP, h1.trans h2⟩ }

/-- Quotient of `UltFun M κ lam` by `=_U`. -/
abbrev UltQuot (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) : Type (u + 1) :=
  Quotient (ultSetoid M hκM hlamM hU)

/-- The membership relation `∈_U` on `UltQuot`. -/
def ultMem {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    UltQuot M hκM hlamM hU → UltQuot M hκM hlamM hU → Prop :=
  Quotient.lift₂ (fun g₁ g₂ => ultMemSet M κ lam g₁.val g₂.val ∈ U) fun a₁ a₂ b₁ b₂ h₁ h₂ => by
    apply propext
    constructor
    · intro hmem
      refine hU.mem_of_superset hκM hlamM (hU.inter_mem _ (hU.inter_mem _ h₁ _ h₂) _ hmem)
        (ultMemSet_mem hκM hlamM b₁.property.1 b₁.property.2.1 b₁.property.2.2
          b₂.property.1 b₂.property.2.1 b₂.property.2.2) ZFSet.sep_subset fun x hx => ?_
      obtain ⟨h12, hm⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨h1x, h2x⟩ := ZFSet.mem_inter.mp h12
      refine ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hm).1, ?_⟩
      rw [← (ZFSet.mem_sep.mp h1x).2, ← (ZFSet.mem_sep.mp h2x).2]
      exact (ZFSet.mem_sep.mp hm).2
    · intro hmem
      refine hU.mem_of_superset hκM hlamM (hU.inter_mem _ (hU.inter_mem _ h₁ _ h₂) _ hmem)
        (ultMemSet_mem hκM hlamM a₁.property.1 a₁.property.2.1 a₁.property.2.2
          a₂.property.1 a₂.property.2.1 a₂.property.2.2) ZFSet.sep_subset fun x hx => ?_
      obtain ⟨h12, hm⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨h1x, h2x⟩ := ZFSet.mem_inter.mp h12
      refine ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hm).1, ?_⟩
      rw [(ZFSet.mem_sep.mp h1x).2, (ZFSet.mem_sep.mp h2x).2]
      exact (ZFSet.mem_sep.mp hm).2

/-- Constant element of `UltFun M κ lam`. -/
def constUltFun {κ lam : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    {c : ZFSet.{u}} (hcM : c ∈ M) : UltFun M κ lam :=
  ⟨mkConstFunc (pKappaLambdaIn M κ lam) c,
   mkConstFunc_mem (pKappaLambdaIn_mem hκM hlamM) hcM,
   isFunction_mkConstFunc _ _, dom_mkConstFunc _ _⟩

/-! ### Functions with values in a fixed set -/

/-- `π` satisfies the Mostowski collapse equation on `D = funsIn M P V` with respect to `U`. -/
def IsUltCollapseApprox (P U D π : ZFSet.{u}) : Prop :=
  IsFunction π ∧ dom π = D ∧
  ∀ g ∈ D, ∀ w, w ∈ apply π g ↔
    ∃ h ∈ D, ZFSet.sep (fun x => apply h x ∈ apply g x) P ∈ U ∧ w = apply π h

/-- The internal relation `R = { (h, g) ∈ D × D | { x ∈ P | apply h x ∈ apply g x } ∈ U }`. -/
def ultRelOn (P U D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ h ∈ D, ∃ g ∈ D, p = ZFSet.pair h g ∧
    ZFSet.sep (fun x => apply h x ∈ apply g x) P ∈ U) (ZFSet.prod D D)

theorem pair_mem_ultRelOn {P U D h g : ZFSet.{u}} :
    ZFSet.pair h g ∈ ultRelOn P U D ↔
      h ∈ D ∧ g ∈ D ∧ ZFSet.sep (fun x => apply h x ∈ apply g x) P ∈ U := by
  unfold ultRelOn
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hh, hg⟩, h', _, g', _, hp, hU⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨hh, hg, hU⟩
  · rintro ⟨hh, hg, hU⟩
    exact ⟨⟨hh, hg⟩, h, hh, g, hg, rfl, hU⟩

theorem ultRelOn_mem {κ lam U V : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M) :
    ultRelOn (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) ∈ M := by
  let P := pKappaLambdaIn M κ lam
  let D := TransitiveModel.funsIn M P V
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=D, 2=U, 3=P`
      ∃ h ∈ ρ 1, ∃ g ∈ ρ 1, ρ 0 = ZFSet.pair h g ∧
        ∃ A ∈ ρ 2, ∀ x ∈ ρ 3, x ∈ A ↔
          ∃ y₁ ∈ ran h, ∃ y₂ ∈ ran g, ZFSet.pair x y₁ ∈ h ∧ ZFSet.pair x y₂ ∈ g ∧ y₁ ∈ y₂) :=
    PureDelta0.bex 1 (PureDelta0.bex 2
      ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.ball 6
          ((PureDelta0.mem 0 1).iff
            (PureDelta0.bex_ran 3 (PureDelta0.bex_ran 3
              ((PureDelta0.pair_mem 2 1 5).and
                ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [D, U, P] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact hDM
    · exact hU.mem
    · exact hPM)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hDM hDM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun h => and_congr_right fun hh =>
    exists_congr fun g => and_congr_right fun hg => and_congr_right fun _ => ?_
  have hhF := ((TransitiveModel.mem_funsIn hPM hVM).mp hh).2
  have hgF := ((TransitiveModel.mem_funsIn hPM hVM).mp hg).2
  have hhFn := isFunction_of_isFunc hhF
  have hgFn := isFunction_of_isFunc hgF
  have hhDom := dom_eq_of_isFunc hhF
  have hgDom := dom_eq_of_isFunc hgF
  have hChar : ∀ x ∈ P,
      (∃ y₁ ∈ ran h, ∃ y₂ ∈ ran g, ZFSet.pair x y₁ ∈ h ∧ ZFSet.pair x y₂ ∈ g ∧ y₁ ∈ y₂) ↔
      apply h x ∈ apply g x := fun x hx => by
    constructor
    · rintro ⟨y₁, _, y₂, _, h1, h2, h12⟩
      rwa [apply_eq_of_mem hhFn h1, apply_eq_of_mem hgFn h2]
    · intro hmem
      have hx' : x ∈ pKappaLambdaIn M κ lam := hx
      have h1 := pair_apply_mem hhFn (hhDom.symm ▸ hx')
      have h2 := pair_apply_mem hgFn (hgDom.symm ▸ hx')
      exact ⟨apply h x, mem_ran.mpr ⟨x, h1⟩, apply g x, mem_ran.mpr ⟨x, h2⟩, h1, h2, hmem⟩
  constructor
  · rintro ⟨A, hAU, hAiff⟩
    have hAEq : A = ZFSet.sep (fun x => apply h x ∈ apply g x) P := by
      have hAsub := (hU.mem_subset_pKappaLambda hκM hlamM hAU).2
      ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hxA => ⟨hAsub hxA, (hChar x (hAsub hxA)).mp ((hAiff x (hAsub hxA)).mp hxA)⟩,
        fun ⟨hxP, hmem⟩ => (hAiff x hxP).mpr ((hChar x hxP).mpr hmem)⟩
    exact hAEq ▸ hAU
  · intro hMemU
    exact ⟨ZFSet.sep (fun x => apply h x ∈ apply g x) P, hMemU, fun x hx => by
      rw [ZFSet.mem_sep, and_iff_right hx, hChar x hx]⟩

open Classical in
/-- Internal `ω`-iteration step: `g₀` at `x = ∅`, and `⋃₀ { y ∈ X | ∃ n ∈ x, x = n+1 ∧
∃ u ∈ ran r, (n, u) ∈ r ∧ (u, y) ∈ sel }` otherwise. -/
private def omegaIterStep (g₀ sel X x r : ZFSet.{u}) : ZFSet.{u} :=
  if x = ∅ then g₀
  else ZFSet.sUnion (ZFSet.sep (fun y =>
    ∃ n ∈ x, x = insert n n ∧ ∃ u ∈ ran r, ZFSet.pair n u ∈ r ∧ ZFSet.pair u y ∈ sel) X)

private theorem omegaIterStep_mem {g₀ sel X x r : ZFSet.{u}}
    (hg₀ : g₀ ∈ M) (hsel : sel ∈ M) (hX : X ∈ M) (hx : x ∈ M) (hr : r ∈ M) :
    omegaIterStep g₀ sel X x r ∈ M := by
  unfold omegaIterStep
  split_ifs
  · exact hg₀
  · have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 1 = insert n n ∧
          ∃ u ∈ ran (ρ 2), ZFSet.pair n u ∈ ρ 2 ∧ ZFSet.pair u (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.pair_mem 0 2 5))))
    have hD1 := hRaw.toDefinable1 (M := M) [x, r, sel] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hX)

private theorem definable3_omegaIterStep {g₀ sel X : ZFSet.{u}}
    (hg₀ : g₀ ∈ M) (hsel : sel ∈ M) (hX : X ∈ M) :
    Definable3 M (fun x r z => z = omegaIterStep g₀ sel X x r) := by
  -- `0=x, 1=r, 2=z, 3=g₀, 4=sel, 5=X`
  have hZero : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ∅ ∧ ρ 2 = ρ 3) :=
    (PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)
  have hCond (yIdx xIdx rIdx selIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ xIdx, ρ xIdx = insert n n ∧
        ∃ u ∈ ran (ρ rIdx), ZFSet.pair n u ∈ ρ rIdx ∧ ZFSet.pair u (ρ yIdx) ∈ ρ selIdx) :=
    PureDelta0.bex xIdx ((PureDelta0.isSucc 0 (xIdx + 1)).and
      (PureDelta0.bex_ran (rIdx + 1)
        ((PureDelta0.pair_mem 1 0 (rIdx + 2)).and (PureDelta0.pair_mem 0 (yIdx + 2) (selIdx + 2)))))
  have hNonZero : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ≠ ∅ ∧
      (∀ w ∈ ρ 2, ∃ y ∈ ρ 5,
        (∃ n ∈ ρ 0, ρ 0 = insert n n ∧
          ∃ u ∈ ran (ρ 1), ZFSet.pair n u ∈ ρ 1 ∧ ZFSet.pair u y ∈ ρ 4) ∧ w ∈ y) ∧
      (∀ y ∈ ρ 5,
        (∃ n ∈ ρ 0, ρ 0 = insert n n ∧
          ∃ u ∈ ran (ρ 1), ZFSet.pair n u ∈ ρ 1 ∧ ZFSet.pair u y ∈ ρ 4) → y ⊆ ρ 2)) :=
    (PureDelta0.isEmpty 0).not.and
      ((PureDelta0.ball 2 (PureDelta0.bex 6 ((hCond 0 2 3 6).and (PureDelta0.mem 1 0)))).and
        (PureDelta0.ball 5 ((hCond 0 1 2 5).imp (PureDelta0.subset 0 3))))
  have hRaw := hZero.or hNonZero
  have hD := (((((hRaw.toDefinablePred (M := M)).reindex
    (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | 5 => 2 | n => n)).spec hg₀).spec
    hsel).spec hX)
  refine hD.of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, omegaIterStep]
  split_ifs with hx0
  · simp only [hx0, true_and, ne_eq, not_true_eq_false, ZFSet.notMem_empty, mem_ran, false_and,
      exists_const, and_false, imp_false, IsEmpty.forall_iff, implies_true, and_true, or_false]
  · simp only [hx0, false_and, false_or, true_and, ne_eq, not_false_eq_true]
    constructor
    · rintro ⟨h1, h2⟩
      ext w; rw [ZFSet.mem_sUnion]
      constructor
      · intro hw; obtain ⟨y, hyX, hcond, hwy⟩ := h1 w hw
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hyX, hcond⟩, hwy⟩
      · rintro ⟨y, hySep, hwy⟩
        obtain ⟨hyX, hcond⟩ := ZFSet.mem_sep.mp hySep
        exact h2 y hyX hcond hwy
    · intro heq; rw [heq]
      exact ⟨fun w hw => by
        obtain ⟨y, hySep, hwy⟩ := ZFSet.mem_sUnion.mp hw
        obtain ⟨hyX, hcond⟩ := ZFSet.mem_sep.mp hySep
        exact ⟨y, hyX, hcond, hwy⟩,
        fun y hyX hcond w hwy => ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyX, hcond⟩, hwy⟩⟩

private theorem omegaIter_zfNat {g₀ sel X : ZFSet.{u}}
    (hg₀X : g₀ ∈ X) (hselFunc : ZFSet.IsFunc X X sel) (k : ℕ) :
    wfRec (omegaIterStep g₀ sel X) (zfNat.{u} k) ∈ X ∧
    (k = 0 → wfRec (omegaIterStep g₀ sel X) (zfNat.{u} 0) = g₀) ∧
    (∀ m, k = m + 1 →
      wfRec (omegaIterStep g₀ sel X) (zfNat.{u} (m + 1)) =
        apply sel (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m))) := by
  induction k with
  | zero =>
    have h0 : wfRec (omegaIterStep g₀ sel X) (zfNat.{u} 0) = g₀ := by
      classical
      rw [wfRec_eq, omegaIterStep, ite_eq_left_iff]
      intro h; exact (h rfl).elim
    exact ⟨by rw [h0]; exact hg₀X, fun _ => h0, fun _ h => (Nat.succ_ne_zero _ h.symm).elim⟩
  | succ m ih =>
    have hmX : wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m) ∈ X := ih.1
    have hne : zfNat.{u} (m + 1) ≠ ∅ := fun h =>
      ZFSet.notMem_empty (zfNat.{u} m) (h ▸ ZFSet.mem_insert _ _)
    have hStepEq : wfRec (omegaIterStep g₀ sel X) (zfNat.{u} (m + 1)) =
        apply sel (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m)) := by
      classical
      rw [wfRec_eq, omegaIterStep, ite_eq_right_iff.mpr fun h => (hne h).elim]
      have hfn := isFunction_of_isFunc hselFunc
      have hdom := dom_eq_of_isFunc hselFunc
      have hSepEq : ZFSet.sep (fun y => ∃ n ∈ zfNat.{u} (m + 1), zfNat.{u} (m + 1) = insert n n ∧
          ∃ u ∈ ran (wfRecGraph (omegaIterStep g₀ sel X) (zfNat.{u} (m + 1))),
            ZFSet.pair n u ∈ wfRecGraph (omegaIterStep g₀ sel X) (zfNat.{u} (m + 1)) ∧
            ZFSet.pair u y ∈ sel) X =
          {apply sel (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m))} := by
        ext y; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        constructor
        · rintro ⟨_, n, hn, hEq, u, _, hnu, huy⟩
          have hnW : n ∈ ZFSet.omega :=
            isOrdinal_omega.isTransitive.mem_trans hn (zfNat_mem_omega (m + 1))
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp hnW
          have hjm : j = m := Nat.succ.inj (zfNat_injective (show zfNat (j + 1) = zfNat (m + 1)
            from hEq.symm))
          subst hjm
          obtain ⟨n', _, hp⟩ := mem_wfRecGraph.mp hnu
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (apply_eq_of_mem hfn huy).symm
        · rintro rfl
          have hMem : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
          have hpair := (mem_wfRecGraph (G := omegaIterStep g₀ sel X)).mpr ⟨zfNat.{u} m, hMem, rfl⟩
          exact ⟨apply_mem_codomain hselFunc hmX, zfNat.{u} m, hMem, rfl,
            wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m), mem_ran.mpr ⟨_, hpair⟩, hpair,
            pair_apply_mem hfn (hdom.symm ▸ hmX)⟩
      rw [hSepEq, ZFSet.sUnion_singleton]
    refine ⟨hStepEq ▸ apply_mem_codomain hselFunc hmX, fun h => (Nat.succ_ne_zero _ h).elim,
      fun m' hm' => ?_⟩
    cases Nat.succ.inj hm'
    exact hStepEq

/-- Every nonempty `X ⊆ D` (`X ∈ M`) has a `ultRelOn`-minimal element in `X` (using Choice and
`κ`-completeness of `U` inside `M`). -/
theorem exists_minimal_ultRelOn {κ lam U V X : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M)
    (hXM : X ∈ M) (hXSub : X ⊆ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V)
    {g₀ : ZFSet.{u}} (hg₀ : g₀ ∈ X) :
    ∃ g ∈ X, ∀ h ∈ X,
      ZFSet.pair h g ∉ ultRelOn (pKappaLambdaIn M κ lam) U
        (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) := by
  by_contra hno
  push Not at hno
  let P := pKappaLambdaIn M κ lam
  let D := TransitiveModel.funsIn M P V
  let R := ultRelOn P U D
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  have hRM := ultRelOn_mem hκM hlamM hU hVM
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hXM
  -- Selector `sel : X → X` picking the `e`-least `h ∈ X` with `(h, g) ∈ R`.
  let sel := ZFSet.sep (fun p => ∃ g ∈ X, ∃ h ∈ X, p = ZFSet.pair g h ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ h ∈ e ∧ ZFSet.pair h g ∈ R ∧
      ∀ η ∈ ξ, ∀ h' ∈ X, ZFSet.pair η h' ∈ e → ZFSet.pair h' g ∉ R) (ZFSet.prod X X)
  have hselM : sel ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=X, 2=γ, 3=e, 4=R`
        ∃ g ∈ ρ 1, ∃ h ∈ ρ 1, ρ 0 = ZFSet.pair g h ∧
          ∃ ξ ∈ ρ 2, ZFSet.pair ξ h ∈ ρ 3 ∧ ZFSet.pair h g ∈ ρ 4 ∧
          ∀ η ∈ ξ, ∀ h' ∈ ρ 1, ZFSet.pair η h' ∈ ρ 3 → ZFSet.pair h' g ∉ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 1 6).and
              ((PureDelta0.pair_mem 1 2 7).and
                (PureDelta0.ball 0 (PureDelta0.ball 5
                  ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.pair_mem 0 4 9).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [X, γ, e, R] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hXM hXM)
  have hselFunc : ZFSet.IsFunc X X sel := by
    refine ⟨ZFSet.sep_subset, fun g hg => ?_⟩
    obtain ⟨h₀, hh₀X, hh₀g⟩ := hno g hg
    obtain ⟨ξ₀, hξ₀γ, hξ₀h₀⟩ := heSurj h₀ hh₀X
    let E : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ h ∈ X, ZFSet.pair ξ h ∈ e ∧ ZFSet.pair h g ∈ R }
    obtain ⟨ξ, hξγ, hξr, h, hhX, hξh, hhg⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E
        ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, h₀, hh₀X, hξ₀h₀, hh₀g⟩
    have hMin : ∀ η ∈ ξ, ∀ h' ∈ X, ZFSet.pair η h' ∈ e → ZFSet.pair h' g ∉ R :=
      fun η hη h' hh' hηh' hh'g =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
          ⟨η, hγOrd.isTransitive.mem_trans hη hξγ, rfl, h', hh', hηh', hh'g⟩
          (hξr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨h, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hg, hhX⟩,
      g, hg, h, hhX, rfl, ξ, hξγ, hξh, hhg, hMin⟩, fun h₁ hh₁ => ?_⟩
    obtain ⟨_, _, _, _, _, hp, ξ₁, hξ₁γ, hξ₁h₁, hh₁g, hMin₁⟩ := ZFSet.mem_sep.mp hh₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξEq : ξ₁ = ξ := by
      have hh₁X : h₁ ∈ X := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hh₁)).2
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξγ) with
        hlt | heq | hgt
      · exact (hMin ξ₁ hlt h₁ hh₁X hξ₁h₁ hh₁g).elim
      · exact heq
      · exact (hMin₁ ξ hgt h hhX hξh hhg).elim
    subst hξEq
    exact (isFunction_of_isFunc heFunc).2 ξ₁ h₁ h hξ₁h₁ hξh
  have hselRel : ∀ g ∈ X, ZFSet.pair (apply sel g) g ∈ R := fun g hg => by
    have hp := pair_apply_mem (isFunction_of_isFunc hselFunc)
      ((dom_eq_of_isFunc hselFunc).symm ▸ hg)
    obtain ⟨_, _, _, _, _, hpeq, _, _, _, hhg, _⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact hhg
  -- Build the `ω`-sequence `s = wfRecGraph (omegaIterStep g₀ sel X) ω ∈ M`.
  have hg₀M := TransitiveModel.trans hXM hg₀
  let s := wfRecGraph (omegaIterStep g₀ sel X) ZFSet.omega.{u}
  have hsM : s ∈ M := wfRecGraph_mem (fun _ hx _ hr => omegaIterStep_mem hg₀M hselM hXM hx hr)
    (definable3_omegaIterStep hg₀M hselM hXM) TransitiveModel.omega_mem
  -- Map `n ∈ ω` to `B(n) = { x ∈ P | apply (s (n+1)) x ∈ apply (s n) x } ∈ U`.
  let b := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega.{u}, ∃ A ∈ U, p = ZFSet.pair n A ∧
      ∃ g₁ ∈ X, ∃ g₂ ∈ X, ZFSet.pair n g₁ ∈ s ∧ ZFSet.pair (insert n n) g₂ ∈ s ∧
      ∀ x ∈ P, x ∈ A ↔ apply g₂ x ∈ apply g₁ x) (ZFSet.prod ZFSet.omega.{u} U)
  have hbM : b ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=ω, 2=U, 3=X, 4=s, 5=P`
        ∃ n ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair n A ∧
          ∃ g₁ ∈ ρ 3, ∃ g₂ ∈ ρ 3, ZFSet.pair n g₁ ∈ ρ 4 ∧
          (∃ ns ∈ ρ 1, ns = insert n n ∧ ZFSet.pair ns g₂ ∈ ρ 4) ∧
          ∀ x ∈ ρ 5, x ∈ A ↔
            ∃ y₂ ∈ ran g₂, ∃ y₁ ∈ ran g₁,
              ZFSet.pair x y₂ ∈ g₂ ∧ ZFSet.pair x y₁ ∈ g₁ ∧ y₂ ∈ y₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 6
            ((PureDelta0.pair_mem 3 1 8).and
              ((PureDelta0.bex 5 ((PureDelta0.isSucc 4 0).and (PureDelta0.pair_mem 0 1 9))).and
                (PureDelta0.ball 9
                  ((PureDelta0.mem 0 3).iff
                    (PureDelta0.bex_ran 1 (PureDelta0.bex_ran 3
                      ((PureDelta0.pair_mem 2 1 3).and
                        ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0)))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, U, X, s, P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact TransitiveModel.omega_mem
      · exact hU.mem
      · exact hXM
      · exact hsM
      · exact hPM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem TransitiveModel.omega_mem hU.mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun A => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun g₁ => and_congr_right fun hg₁ =>
      exists_congr fun g₂ => and_congr_right fun hg₂ => and_congr_right fun _ => ?_
    have hns : (∃ ns ∈ ZFSet.omega.{u}, ns = insert n n ∧ ZFSet.pair ns g₂ ∈ s) ↔
        ZFSet.pair (insert n n) g₂ ∈ s :=
      ⟨fun ⟨_, _, hEq, h⟩ => hEq ▸ h, fun h => ⟨insert n n, ZFSet.omega_succ hn, rfl, h⟩⟩
    have hg₁F := ((TransitiveModel.mem_funsIn hPM hVM).mp (hXSub hg₁)).2
    have hg₂F := ((TransitiveModel.mem_funsIn hPM hVM).mp (hXSub hg₂)).2
    refine and_congr hns (forall_congr' fun x => imp_congr_right fun hx => iff_congr Iff.rfl ?_)
    constructor
    · rintro ⟨y₂, _, y₁, _, h2, h1, h21⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hg₂F) h2,
           apply_eq_of_mem (isFunction_of_isFunc hg₁F) h1]
    · intro hmem
      have hx' : x ∈ pKappaLambdaIn M κ lam := hx
      have h2 := pair_apply_mem (isFunction_of_isFunc hg₂F) ((dom_eq_of_isFunc hg₂F).symm ▸ hx')
      have h1 := pair_apply_mem (isFunction_of_isFunc hg₁F) ((dom_eq_of_isFunc hg₁F).symm ▸ hx')
      exact ⟨_, mem_ran.mpr ⟨x, h2⟩, _, mem_ran.mpr ⟨x, h1⟩, h2, h1, hmem⟩
  have hbFunc : ZFSet.IsFunc ZFSet.omega.{u} U b := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    let g₁ := wfRec (omegaIterStep g₀ sel X) (zfNat.{u} k)
    let g₂ := wfRec (omegaIterStep g₀ sel X) (zfNat.{u} (k + 1))
    have hg₁X : g₁ ∈ X := (omegaIter_zfNat hg₀ hselFunc k).1
    have hg₂Eq : g₂ = apply sel g₁ := (omegaIter_zfNat hg₀ hselFunc (k + 1)).2.2 k rfl
    have hg₂X : g₂ ∈ X := (omegaIter_zfNat hg₀ hselFunc (k + 1)).1
    have hRel : ZFSet.pair g₂ g₁ ∈ R := hg₂Eq ▸ hselRel g₁ hg₁X
    have hAU : ZFSet.sep (fun x => apply g₂ x ∈ apply g₁ x) P ∈ U := (pair_mem_ultRelOn.mp hRel).2.2
    have hp1 : ZFSet.pair (zfNat.{u} k) g₁ ∈ s := mem_wfRecGraph.mpr ⟨zfNat.{u} k, hn, rfl⟩
    have hp2 : ZFSet.pair (zfNat.{u} (k + 1)) g₂ ∈ s :=
      mem_wfRecGraph.mpr ⟨zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), rfl⟩
    refine ⟨ZFSet.sep (fun x => apply g₂ x ∈ apply g₁ x) P,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hAU⟩, zfNat.{u} k, hn, _, hAU, rfl,
        g₁, hg₁X, g₂, hg₂X, hp1, hp2, fun x hx => by simp [hx]⟩, fun A' hA' => ?_⟩
    obtain ⟨_, _, _, A'', hA''U, hp, g₁', _, g₂', _, hp1', hp2', hiff⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, _, hpe1⟩ := mem_wfRecGraph.mp hp1'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe1
    obtain ⟨_, _, hpe2⟩ := mem_wfRecGraph.mp hp2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe2
    have hAsub := (hU.mem_subset_pKappaLambda hκM hlamM hA''U).2
    ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hx => ⟨hAsub hx, (hiff x (hAsub hx)).mp hx⟩, fun ⟨hxP, hm⟩ => (hiff x hxP).mpr hm⟩
  obtain ⟨x, hxInter⟩ := hU.nonempty_of_mem (hU.kappa_complete ZFSet.omega.{u} hWκ b hbM hbFunc)
  obtain ⟨hxP, hxAll⟩ := ZFSet.mem_sep.mp hxInter
  let T : Set Ordinal.{u} :=
    { rk | ∃ k : ℕ, rk = (apply (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} k)) x).rank }
  obtain ⟨k, hkr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T ⟨_, 0, rfl⟩
  have hMem : apply (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} (k + 1))) x ∈
      apply (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} k)) x := by
    have hxB := hxAll (zfNat.{u} k) (zfNat_mem_omega k)
    have hpb := pair_apply_mem (isFunction_of_isFunc hbFunc)
      ((dom_eq_of_isFunc hbFunc).symm ▸ zfNat_mem_omega k)
    obtain ⟨_, _, _, _, _, hp, g₁, _, g₂, _, hp1, hp2, hiff⟩ := ZFSet.mem_sep.mp hpb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, _, hpe1⟩ := mem_wfRecGraph.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe1
    obtain ⟨_, _, hpe2⟩ := mem_wfRecGraph.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe2
    exact (hiff x hxP).mp hxB
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T ⟨k + 1, rfl⟩
    (hkr ▸ ZFSet.rank_lt_of_mem hMem)

end TopologyByExample.Forcing
