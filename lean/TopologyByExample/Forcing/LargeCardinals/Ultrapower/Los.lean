/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Basic

/-!
# Łoś's theorem

A formula holds in the ultrapower for the classes of some functions if and only if it holds in the
model at the values of the functions on a set of the ultrafilter.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Tarski satisfaction of a `ZFFormula` in the pre-collapsed ultrapower `(UltQuot, ultMem)`. -/
def RealizeQ {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    ZFFormula → (ℕ → UltQuot M hκM hlamM hU) → Prop
  | .mem i j, ρ => ultMem hκM hlamM hU (ρ i) (ρ j)
  | .eq i j, ρ => ρ i = ρ j
  | .not φ, ρ => ¬ RealizeQ hκM hlamM hU φ ρ
  | .and φ ψ, ρ => RealizeQ hκM hlamM hU φ ρ ∧ RealizeQ hκM hlamM hU ψ ρ
  | .ex φ, ρ => ∃ q : UltQuot M hκM hlamM hU,
      RealizeQ hκM hlamM hU φ (fun | 0 => q | n + 1 => ρ n)

/-- Definability of `y = apply c x` for a fixed constant `c ∈ M`. -/
private theorem definable2_apply_const {c : ZFSet.{u}} (hcM : c ∈ M) :
    Definable2 M (fun x y => y = apply c x) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : DefinablePred M (fun ρ =>
      (∀ z ∈ ρ 1, ∃ b ∈ ran c, ZFSet.pair (ρ 0) b ∈ c ∧ z ∈ b) ∧
      (∀ b ∈ ran c, ZFSet.pair (ρ 0) b ∈ c → b ⊆ ρ 1)) :=
    ((Delta0Pred.ball hT 1
      (Delta0Pred.bex_const hT (ran_mem hcM)
        ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).and (Delta0Pred.mem hNe 1 0)))).and
      (Delta0Pred.ball_const hT (ran_mem hcM)
        ((Delta0Pred.pair_mem_const hT hNe hcM 1 0).imp
          (Delta0Pred.subset hT hNe 0 2)))).toDefinable
  refine hDef.of_iff fun ρ _ => ?_
  unfold apply
  constructor
  · rintro ⟨h1, h2⟩
    ext z; rw [ZFSet.mem_sUnion]
    constructor
    · intro hz; obtain ⟨b, hbr, hpb, hzb⟩ := h1 z hz
      exact ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hpb⟩, hzb⟩
    · rintro ⟨b, hb, hzb⟩; obtain ⟨hbr, hpb⟩ := ZFSet.mem_sep.mp hb
      exact h2 b hbr hpb hzb
  · intro heq; rw [heq]
    refine ⟨fun z hz => ?_, fun b hbr hpb z hzb =>
      ZFSet.mem_sUnion.mpr ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hpb⟩, hzb⟩⟩
    obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨hbr, hpb⟩ := ZFSet.mem_sep.mp hb
    exact ⟨b, hbr, hpb, hzb⟩

/-- For any formula `φ`, `n : ℕ`, and sequence `G : ℕ → ZFSet.{u}` in `M`, the predicate
`Realize M φ (fun k => if k < n then τ k else apply (G (k - n)) (τ n))` is `DefinablePred M`. -/
theorem definable_realize_apply (φ : ZFFormula) :
    ∀ (n : ℕ) (G : ℕ → ZFSet.{u}), (∀ i, G i ∈ M) →
      DefinablePred M (fun τ =>
        Realize M φ (fun k => if k < n then τ k else apply (G (k - n)) (τ n))) := by
  have hNe := TransitiveModel.nonempty (M := M)
  have hTerm (n : ℕ) (G : ℕ → ZFSet.{u}) (hG : ∀ i, G i ∈ M) (k : ℕ) :
      DefinablePred M (fun τ =>
        τ 0 = if k < n then τ (k + 1) else apply (G (k - n)) (τ (n + 1))) := by
    by_cases hk : k < n
    · simp only [hk, ↓reduceIte]
      exact (Delta0Pred.eq hNe 0 (k + 1)).toDefinable
    · simp only [hk, ↓reduceIte]
      exact (definable2_apply_const (hG (k - n))).reindex (fun | 0 => n + 1 | 1 => 0 | m => m)
  induction φ with
  | mem i j =>
    intro n G hG
    have hD : DefinablePred M (fun τ =>
        ∃ u ∈ M, u = (if i < n then τ i else apply (G (i - n)) (τ n)) ∧
        ∃ v ∈ M, v = (if j < n then τ j else apply (G (j - n)) (τ n)) ∧ u ∈ v) :=
      DefinablePred.ex ((hTerm n G hG i).and
        (DefinablePred.ex (((hTerm n G hG j).reindex (fun | 0 => 0 | m + 1 => m + 2)).and
          (Delta0Pred.mem hNe 1 0).toDefinable)))
    refine hD.of_iff fun τ hτ => ?_
    simp only [realize_mem]
    constructor
    · rintro ⟨u, _, rfl, v, _, rfl, huv⟩; exact huv
    · intro hmem
      have huM : (if i < n then τ i else apply (G (i - n)) (τ n)) ∈ M := by
        split_ifs
        · exact hτ i
        · exact apply_mem (hG _) (hτ n)
      have hvM : (if j < n then τ j else apply (G (j - n)) (τ n)) ∈ M := by
        split_ifs
        · exact hτ j
        · exact apply_mem (hG _) (hτ n)
      exact ⟨_, huM, rfl, _, hvM, rfl, hmem⟩
  | eq i j =>
    intro n G hG
    have hD : DefinablePred M (fun τ =>
        ∃ u ∈ M, u = (if i < n then τ i else apply (G (i - n)) (τ n)) ∧
        ∃ v ∈ M, v = (if j < n then τ j else apply (G (j - n)) (τ n)) ∧ u = v) :=
      DefinablePred.ex ((hTerm n G hG i).and
        (DefinablePred.ex (((hTerm n G hG j).reindex (fun | 0 => 0 | m + 1 => m + 2)).and
          (Delta0Pred.eq hNe 1 0).toDefinable)))
    refine hD.of_iff fun τ hτ => ?_
    simp only [realize_eq]
    constructor
    · rintro ⟨u, _, rfl, v, _, rfl, huv⟩; exact huv
    · intro heq
      have huM : (if i < n then τ i else apply (G (i - n)) (τ n)) ∈ M := by
        split_ifs
        · exact hτ i
        · exact apply_mem (hG _) (hτ n)
      have hvM : (if j < n then τ j else apply (G (j - n)) (τ n)) ∈ M := by
        split_ifs
        · exact hτ j
        · exact apply_mem (hG _) (hτ n)
      exact ⟨_, huM, rfl, _, hvM, rfl, heq⟩
  | not φ ih =>
    intro n G hG
    exact (ih n G hG).not
  | and φ ψ ih₁ ih₂ =>
    intro n G hG
    exact (ih₁ n G hG).and (ih₂ n G hG)
  | ex φ ih =>
    intro n G hG
    refine (ih (n + 1) G hG).ex.of_iff fun τ _ => ?_
    simp only [realize_ex]
    refine exists_congr fun y => and_congr_right fun _ => realize_congr fun k _ => ?_
    cases k with
    | zero => simp only [lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le, ↓reduceIte,
        envCons_zero]
    | succ k =>
      simp only [envCons_succ, Nat.add_lt_add_iff_right, Nat.add_sub_add_right]

/-- **Łoś's Theorem** for `(UltQuot, ultMem)`: a formula holds in the ultrapower iff the set of
coordinates where it holds in `M` belongs to `U`. -/
theorem los_theorem {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → UltFun M κ lam) :
    RealizeQ hκM hlamM hU φ (fun i => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ i)) ↔
      ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x))
        (pKappaLambdaIn M κ lam) ∈ U := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hSepMem : ∀ (ψ : ZFFormula) (σ : ℕ → UltFun M κ lam),
      ZFSet.sep (fun x => Realize M ψ (fun i => apply (σ i).val x)) P ∈ M := fun ψ σ => by
    have hD := definable_realize_apply (M := M) ψ 0 (fun i => (σ i).val) (fun i => (σ i).property.1)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]) hPM
  induction φ generalizing ρ with
  | mem i j => rfl
  | eq i j =>
    change Quotient.mk (ultSetoid M hκM hlamM hU) (ρ i) =
      Quotient.mk (ultSetoid M hκM hlamM hU) (ρ j) ↔ _
    exact Quotient.eq (r := ultSetoid M hκM hlamM hU)
  | not φ ih =>
    have hSdiff : ZFSet.sep (fun x => Realize M (.not φ) (fun i => apply (ρ i).val x)) P =
        P \ ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x)) P := by
      ext x; simp only [ZFSet.mem_sep, ZFSet.mem_sdiff, realize_not]; tauto
    rw [RealizeQ, hSdiff, hU.sdiff_mem_iff hκM hlamM (hSepMem φ ρ) ZFSet.sep_subset]
    exact not_congr (ih ρ)
  | and φ ψ ih₁ ih₂ =>
    have hInter : ZFSet.sep (fun x => Realize M (.and φ ψ) (fun i => apply (ρ i).val x)) P =
        ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x)) P ∩
        ZFSet.sep (fun x => Realize M ψ (fun i => apply (ρ i).val x)) P := by
      ext x; simp only [ZFSet.mem_sep, ZFSet.mem_inter, realize_and]; tauto
    rw [RealizeQ, hInter]
    refine (and_congr (ih₁ ρ) (ih₂ ρ)).trans ?_
    exact ⟨fun ⟨h1, h2⟩ => hU.inter_mem _ h1 _ h2, fun h12 =>
      ⟨hU.mem_of_superset hκM hlamM h12 (hSepMem φ ρ) ZFSet.sep_subset
         (fun _ h => (ZFSet.mem_inter.mp h).1),
       hU.mem_of_superset hκM hlamM h12 (hSepMem ψ ρ) ZFSet.sep_subset
         (fun _ h => (ZFSet.mem_inter.mp h).2)⟩⟩
  | ex φ ih =>
    rw [RealizeQ]
    constructor
    · rintro ⟨q, hq⟩
      induction q using Quotient.inductionOn with
      | _ g =>
        let ρ' : ℕ → UltFun M κ lam := fun | 0 => g | n + 1 => ρ n
        have hcomp : (fun i => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ' i)) =
            (fun | 0 => Quotient.mk (ultSetoid M hκM hlamM hU) g
                 | n + 1 => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ n)) := by
          funext i; cases i <;> rfl
        have hq' := (ih ρ').mp (hcomp ▸ hq)
        refine hU.mem_of_superset hκM hlamM hq' (hSepMem (.ex φ) ρ) ZFSet.sep_subset
          fun x hx => ?_
        obtain ⟨hxP, hxφ⟩ := ZFSet.mem_sep.mp hx
        refine ZFSet.mem_sep.mpr ⟨hxP, apply g.val x,
          apply_mem g.property.1 (TransitiveModel.trans hPM hxP), ?_⟩
        refine (realize_congr fun k _ => ?_).mp hxφ
        cases k <;> rfl
    · intro hExU
      let A := ZFSet.sep (fun x => Realize M (.ex φ) (fun i => apply (ρ i).val x)) P
      have hAM : A ∈ M := hSepMem (.ex φ) ρ
      -- Use Collection + Choice in `M` to pick a witness `g(x)` for each `x ∈ A`!
      have hQDef : Definable2 M
          (fun x y => Realize M φ (envCons y (fun i => apply (ρ i).val x))) := by
        have hD := definable_realize_apply (M := M) φ 1 (fun i => (ρ i).val)
          (fun i => (ρ i).property.1)
        refine (hD.reindex (fun | 0 => 1 | 1 => 0 | n => n)).of_iff fun τ _ => ?_
        refine realize_congr fun k _ => ?_
        cases k with
        | zero => simp only [Order.lt_one_iff, ↓reduceIte, Function.comp_apply, envCons_zero]
        | succ k => simp only [Order.lt_one_iff, Nat.add_eq_zero_iff, one_ne_zero, and_false,
            ↓reduceIte, add_tsub_cancel_right, Function.comp_apply, envCons_succ]
      have hColHex : ∀ x ∈ A, ∃ y ∈ M,
          Realize M φ (envCons y (fun i => apply (ρ i).val x)) := fun x hx =>
        (ZFSet.mem_sep.mp hx).2
      obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hQDef hAM hColHex
      let B' := insert ∅ B
      have hB'M : B' ∈ M := TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hBM
      obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hBM
      let g := ZFSet.sep (fun p => ∃ x ∈ P, ∃ y ∈ B', p = ZFSet.pair x y ∧
          ((x ∈ A ∧ ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧
              Realize M φ (envCons y (fun i => apply (ρ i).val x)) ∧
              ∀ η ∈ ξ, ∀ y' ∈ B, ZFSet.pair η y' ∈ e →
                ¬ Realize M φ (envCons y' (fun i => apply (ρ i).val x))) ∨
           (x ∉ A ∧ y = ∅))) (ZFSet.prod P B')
      have hgM : g ∈ M := by
        have hT := TransitiveModel.trans (M := M)
        have hNe := TransitiveModel.nonempty (M := M)
        have hMin : DefinablePred M (fun τ =>
            -- `0=ξ, 1=y, 2=x, 3=p`
            ZFSet.pair (τ 0) (τ 1) ∈ e ∧
            Realize M φ (envCons (τ 1) (fun i => apply (ρ i).val (τ 2))) ∧
            ∀ η ∈ τ 0, ∀ y' ∈ B, ZFSet.pair η y' ∈ e →
              ¬ Realize M φ (envCons y' (fun i => apply (ρ i).val (τ 2)))) :=
          (Delta0Pred.pair_mem_const hT hNe heM 0 1).toDefinable.and
            ((hQDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.ball hT 0
                (DefinablePred.ball_const hT hBM
                  ((Delta0Pred.pair_mem_const hT hNe heM 1 0).toDefinable.imp
                    (hQDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))
        have hP1 : Definable1 M (fun p => ∃ x ∈ P, ∃ y ∈ B', p = ZFSet.pair x y ∧
            ((x ∈ A ∧ ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧
                Realize M φ (envCons y (fun i => apply (ρ i).val x)) ∧
                ∀ η ∈ ξ, ∀ y' ∈ B, ZFSet.pair η y' ∈ e →
                  ¬ Realize M φ (envCons y' (fun i => apply (ρ i).val x))) ∨
             (x ∉ A ∧ y = ∅))) :=
          (DefinablePred.bex_const hT hPM
            (DefinablePred.bex_const hT hB'M
              ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
                (((Delta0Pred.mem_const hAM 1).toDefinable.and
                  (DefinablePred.bex_const hT hγM hMin)).or
                  (((Delta0Pred.mem_const hAM 1).not.and
                    (Delta0Pred.isEmpty hT hNe 0)).toDefinable))))).of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]; rfl
        exact TransitiveModel.sep_mem_of_definable hP1 (TransitiveModel.prod_mem hPM hB'M)
      have hgFunc : ZFSet.IsFunc P B' g := by
        refine ⟨ZFSet.sep_subset, fun x hxP => ?_⟩
        by_cases hxA : x ∈ A
        · obtain ⟨y₀, hy₀B, hy₀φ⟩ := hB x hxA
          obtain ⟨ξ₀, hξ₀γ, hξ₀y₀⟩ := heSurj y₀ hy₀B
          let E : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ y ∈ B,
            ZFSet.pair ξ y ∈ e ∧ Realize M φ (envCons y (fun i => apply (ρ i).val x)) }
          obtain ⟨ξ, hξγ, hξr, y, hyB, hξy, hyφ⟩ :=
            WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E
              ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, y₀, hy₀B, hξ₀y₀, hy₀φ⟩
          have hMin : ∀ η ∈ ξ, ∀ y' ∈ B, ZFSet.pair η y' ∈ e →
              ¬ Realize M φ (envCons y' (fun i => apply (ρ i).val x)) :=
            fun η hη y' hy' hηy' hy'φ =>
              WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
                ⟨η, hγOrd.isTransitive.mem_trans hη hξγ, rfl, y', hy', hηy', hy'φ⟩
                (hξr ▸ ZFSet.rank_lt_of_mem hη)
          have hyB' : y ∈ B' := ZFSet.mem_insert_of_mem ∅ hyB
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hyB'⟩,
            x, hxP, y, hyB', rfl, Or.inl ⟨hxA, ξ, hξγ, hξy, hyφ, hMin⟩⟩, fun y₁ hy₁ => ?_⟩
          obtain ⟨_, _, _, _, _, hp, ⟨_, ξ₁, hξ₁γ, hξ₁y₁, hy₁φ, hMin₁⟩ | ⟨hnot, _⟩⟩ :=
            ZFSet.mem_sep.mp hy₁
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            have hy₁B : y₁ ∈ B := (ZFSet.pair_mem_prod.mp (heFunc.1 hξ₁y₁)).2
            have hξEq : ξ₁ = ξ := by
              rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξγ) with
                hlt | heq | hgt
              · exact (hMin ξ₁ hlt y₁ hy₁B hξ₁y₁ hy₁φ).elim
              · exact heq
              · exact (hMin₁ ξ hgt y hyB hξy hyφ).elim
            subst hξEq
            exact (isFunction_of_isFunc heFunc).2 ξ₁ y₁ y hξ₁y₁ hξy
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            exact (hnot hxA).elim
        · have h0B' : (∅ : ZFSet.{u}) ∈ B' := ZFSet.mem_insert _ _
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, h0B'⟩,
            x, hxP, ∅, h0B', rfl, Or.inr ⟨hxA, rfl⟩⟩, fun y₁ hy₁ => ?_⟩
          obtain ⟨_, _, _, _, _, hp, ⟨hxA', _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hy₁
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            exact (hxA hxA').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            rfl
      let gf : UltFun M κ lam := ⟨g, hgM, isFunction_of_isFunc hgFunc, dom_eq_of_isFunc hgFunc⟩
      let ρ' : ℕ → UltFun M κ lam := fun | 0 => gf | n + 1 => ρ n
      refine ⟨Quotient.mk (ultSetoid M hκM hlamM hU) gf, ?_⟩
      have hcomp : (fun | 0 => Quotient.mk (ultSetoid M hκM hlamM hU) gf
                        | n + 1 => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ n)) =
          (fun i => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ' i)) := by
        funext i; cases i <;> rfl
      rw [hcomp]
      refine (ih ρ').mpr ?_
      refine hU.mem_of_superset hκM hlamM hExU (hSepMem φ ρ') ZFSet.sep_subset fun x hxA => ?_
      have hxP : x ∈ P := (ZFSet.mem_sep.mp hxA).1
      have hpg : ZFSet.pair x (apply g x) ∈ g :=
        pair_apply_mem (isFunction_of_isFunc hgFunc) (by rw [dom_eq_of_isFunc hgFunc]; exact hxP)
      obtain ⟨_, _, _, _, _, hp, ⟨_, _, _, _, hyφ, _⟩ | ⟨hnot, _⟩⟩ := ZFSet.mem_sep.mp hpg
      · obtain ⟨rfl, hyeq⟩ := ZFSet.pair_inj.mp hp
        refine ZFSet.mem_sep.mpr ⟨hxP, (realize_congr fun k _ => ?_).mp (hyeq ▸ hyφ)⟩
        cases k <;> rfl
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        exact (hnot hxA).elim

/-- Extensionality of `(UltQuot, ultMem)`, deduced directly from Łoś's Theorem. -/
theorem ext_ultMem {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {q₁ q₂ : UltQuot M hκM hlamM hU}
    (hext : ∀ z : UltQuot M hκM hlamM hU, ultMem hκM hlamM hU z q₁ ↔ ultMem hκM hlamM hU z q₂) :
    q₁ = q₂ := by
  induction q₁ using Quotient.inductionOn with
  | _ g₁ =>
    induction q₂ using Quotient.inductionOn with
    | _ g₂ =>
      let extF : ZFFormula :=
        (ZFFormula.all ((ZFFormula.mem 0 1).iff (.mem 0 2))).imp (.eq 0 1)
      let ρ : ℕ → UltFun M κ lam := fun | 0 => g₁ | 1 => g₂ | _ => g₁
      have hAll : ZFSet.sep (fun x => Realize M extF (fun i => apply (ρ i).val x))
          (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam := by
        ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]
        intro hxP
        simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
          envCons_zero, envCons_succ]
        intro h
        have hg₁M :=
          apply_mem g₁.property.1 (TransitiveModel.trans (pKappaLambdaIn_mem hκM hlamM) hxP)
        have hg₂M :=
          apply_mem g₂.property.1 (TransitiveModel.trans (pKappaLambdaIn_mem hκM hlamM) hxP)
        exact ZFSet.ext fun z =>
          ⟨fun hz => (h z (TransitiveModel.trans hg₁M hz)).mp hz,
           fun hz => (h z (TransitiveModel.trans hg₂M hz)).mpr hz⟩
      have hQ := (los_theorem hκM hlamM hU extF ρ).mpr (by rw [hAll]; exact hU.top_mem)
      simp only [extF, ZFFormula.imp, ZFFormula.all, ZFFormula.iff, RealizeQ, not_exists,
        not_and, not_not] at hQ
      exact hQ (fun z => by
        have hz := hext z
        tauto)

end TopologyByExample.Forcing
