/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Random reals at different coordinates

The random reals of two different coordinates are different. So the poset for `κ` coordinates adds
`κ` reals if `κ × ω` injects into `κ` in the ground model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Diagonal-agreement counting bound: if `i, j : Fin m → ℕ` have `j` injective and disjoint from
the range of `i`, and all values are `< N`, then at most `2^(N - m)` binary strings of length `N`
satisfy `v(i r) = v(j r)` for all `r : Fin m`. -/
private theorem rnd_diag_density_le {m N : ℕ} (i j : Fin m → ℕ)
    (hiLt : ∀ r : Fin m, i r < N) (hjLt : ∀ r : Fin m, j r < N)
    (hjInj : Function.Injective j) (hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂) :
    ((Finset.univ.filter fun v : Fin N → Bool =>
        ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩).card : ℝ) / (2 : ℝ) ^ N ≤
      1 / (2 : ℝ) ^ m := by
  let EqFin := Finset.univ.filter fun v : Fin N → Bool =>
    ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
  let J : Finset (Fin N) := Finset.univ.image fun r : Fin m => (⟨j r, hjLt r⟩ : Fin N)
  have hJCard : J.card = m := by
    rw [Finset.card_image_of_injective _ (fun r₁ r₂ h => hjInj (congrArg Fin.val h)),
      Finset.card_univ, Fintype.card_fin]
  let K : Finset (Fin N) := Finset.univ \ J
  have hKAdd : K.card + m = N := by
    have h1 := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ J)
    rw [Finset.card_univ, Fintype.card_fin, hJCard] at h1
    exact h1
  let φ : (Fin N → Bool) → ({ k : Fin N // k ∈ K } → Bool) := fun v k => v k.val
  have hInjOn : Set.InjOn φ (EqFin : Set (Fin N → Bool)) := by
    intro v₁ hv₁ v₂ hv₂ hEq
    have hv₁' := (Finset.mem_filter.mp hv₁).2
    have hv₂' := (Finset.mem_filter.mp hv₂).2
    funext t
    by_cases htK : t ∈ K
    · exact congrFun hEq ⟨t, htK⟩
    · have htJ : t ∈ J := by
        by_contra hNotJ
        exact htK (Finset.mem_sdiff.mpr ⟨Finset.mem_univ t, hNotJ⟩)
      obtain ⟨r, _, rfl⟩ := Finset.mem_image.mp htJ
      have hiK : (⟨i r, hiLt r⟩ : Fin N) ∈ K := by
        refine Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, fun hMem => ?_⟩
        obtain ⟨r', _, hEq'⟩ := Finset.mem_image.mp hMem
        exact hDisj r r' (congrArg Fin.val hEq').symm
      rw [← hv₁' r, ← hv₂' r]
      exact congrFun hEq ⟨⟨i r, hiLt r⟩, hiK⟩
  have hCardLe : EqFin.card ≤ 2 ^ K.card := by
    have h1 : EqFin.card ≤ (Finset.univ : Finset ({ k : Fin N // k ∈ K } → Bool)).card :=
      Finset.card_le_card_of_injOn φ (fun _ _ => Finset.mem_univ _) hInjOn
    rw [Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_coe] at h1
    exact h1
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  calc (EqFin.card : ℝ) * (2 : ℝ) ^ m
      ≤ ((2 ^ K.card : ℕ) : ℝ) * (2 : ℝ) ^ m := by
        gcongr
    _ = (2 : ℝ) ^ (K.card + m) := by push_cast; rw [pow_add]
    _ = (2 : ℝ) ^ N := by rw [hKAdd]

/-- Extends the support injection `e₀` to an injection `e : ω ↪ κ` whose range covers `ran e₀ ∪
{π(α, n) | n ∈ ω} ∪ {π(β, n) | n ∈ ω}`. -/
private theorem rnd_diff_extend_support {κ π α β e₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) (hβκ : β ∈ κ)
    (he₀M : e₀ ∈ M) (he₀Inj : IsInjection ZFSet.omega.{u} κ e₀)
    (hCov₀ : ZFSet.omega.{u} ⊆ ran e₀) :
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e₀ ⊆ ran e ∧
      ∀ γ ∈ κ, (γ = α ∨ γ = β) → ∀ n : ℕ,
        apply π (ZFSet.pair γ (zfNat.{u} n)) ∈ ran e := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hκM hW
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  have hβM : β ∈ M := TransitiveModel.trans hκM hβκ
  let U := ZFSet.sep (fun x =>
      (∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e₀) ∨
      (∃ n ∈ ZFSet.omega.{u}, ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
        (pr = ZFSet.pair α n ∨ pr = ZFSet.pair β n) ∧ ZFSet.pair pr x ∈ π)) κ
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ ρ 2) ∨
        (∃ n ∈ ρ 1, ∃ pr ∈ ρ 3, (pr = ZFSet.pair (ρ 4) n ∨ pr = ZFSet.pair (ρ 5) n) ∧
          ZFSet.pair pr (ρ 0) ∈ ρ 6)) :=
      (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).or
        (PureDelta0.bex 1 (PureDelta0.bex 4 (((PureDelta0.isPair 6 1 0).or
          (PureDelta0.isPair 7 1 0)).and (PureDelta0.pair_mem 0 2 8))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, e₀, ZFSet.prod κ ZFSet.omega.{u}, α, β, π]
      (by simp [hW, he₀M, hκWM, hαM, hβM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  have hUCnt : IsCountableIn M U := by
    let ranE0 := ran e₀
    have hRan0M : ranE0 ∈ M := ran_mem he₀M
    have hRan0Cnt : IsCountableIn M ranE0 := by
      let invE := ZFSet.sep (fun q => ∃ x ∈ ranE0, ∃ i ∈ ZFSet.omega.{u},
        q = ZFSet.pair x i ∧ ZFSet.pair i x ∈ e₀) (ZFSet.prod ranE0 ZFSet.omega.{u})
      have hInvM : invE ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ i ∈ ρ 2, ρ 0 = ZFSet.pair x i ∧ ZFSet.pair i x ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.pair_mem 0 1 5)))
        have hD1 := hRaw.toDefinable1 (M := M) [ranE0, ZFSet.omega.{u}, e₀]
          (by simp [hRan0M, hW, he₀M])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hRan0M hW)
      refine ⟨invE, hInvM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ i _ h1 h2 => ?_⟩
      · obtain ⟨i, hix⟩ := mem_ran.mp hx
        have hiW := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1
        refine ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hiW⟩, x, hx, i, hiW, rfl, hix⟩,
          fun i' hi' => ?_⟩
        obtain ⟨_, _, _, i'', hi'', hEq, hi''x⟩ := ZFSet.mem_sep.mp hi'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact he₀Inj.2 i' hi'' i hiW x (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2 hi''x hix
      · obtain ⟨_, _, _, _, _, hEq1, h1e⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hEq2, h2e⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        exact (apply_eq_of_mem (isFunction_of_isFunc he₀Inj.1) h1e).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc he₀Inj.1) h2e)
    let ASet := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
      ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair α n ∧ ZFSet.pair pr x ∈ π) κ
    let BSet := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
      ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair β n ∧ ZFSet.pair pr x ∈ π) κ
    have hMkSet : ∀ γ ∈ κ, ∀ S, S = ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
        ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) κ →
        S ∈ M ∧ IsCountableIn M S := by
      intro γ hγκ S rfl
      have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
      have hSM : ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
          ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
            pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) κ ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ pr ∈ ρ 2, pr = ZFSet.pair (ρ 3) n ∧ ZFSet.pair pr (ρ 0) ∈ ρ 4) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
            (PureDelta0.pair_mem 0 2 6)))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, γ, π]
          (by simp [hW, hκWM, hγM, hπM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκM
      let f := ZFSet.sep (fun q => ∃ x ∈ κ, ∃ n ∈ ZFSet.omega.{u},
        q = ZFSet.pair x n ∧ ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
          pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) (ZFSet.prod κ ZFSet.omega.{u})
      have hfM : f ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair x n ∧
              ∃ pr ∈ ρ 3, pr = ZFSet.pair (ρ 4) n ∧ ZFSet.pair pr x ∈ ρ 5) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.isPair 7 1 0).and (PureDelta0.pair_mem 0 2 8)))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [κ, ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, γ, π]
          (by simp [hκM, hW, hκWM, hγM, hπM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκWM
      refine ⟨hSM, f, hfM, ⟨fun q hq => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ n _ h1 h2 => ?_⟩
      · obtain ⟨_, x, hxκ, n, hnW, rfl, pr, hpr, hprEq, hprx⟩ := ZFSet.mem_sep.mp hq
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hprEq, hprx⟩, hnW⟩
      · obtain ⟨hxκ, n, hnW, pr, hpr, rfl, hprx⟩ := ZFSet.mem_sep.mp hx
        refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxκ, hnW⟩, x, hxκ, n, hnW, rfl,
          _, hpr, rfl, hprx⟩, fun n' hn' => ?_⟩
        obtain ⟨_, _, _, n'', hn'', hEq, pr', hpr', rfl, hprx'⟩ := ZFSet.mem_sep.mp hn'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp (hπInj.2 _ hpr _ hpr' x hxκ hprx hprx')).2.symm
      · obtain ⟨_, _, _, _, _, hEq1, pr₁, hpr₁, rfl, h1π⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hEq2, pr₂, hpr₂, rfl, h2π⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) h1π).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) h2π)
    obtain ⟨hAM, hACnt⟩ := hMkSet α hακ ASet rfl
    obtain ⟨hBM, hBCnt⟩ := hMkSet β hβκ BSet rfl
    have hABCnt := isCountableIn_union hAM hBM hACnt hBCnt
    have hAllM := TransitiveModel.union_mem hRan0M (TransitiveModel.union_mem hAM hBM)
    have hAllCnt := isCountableIn_union hRan0M (TransitiveModel.union_mem hAM hBM) hRan0Cnt hABCnt
    have hUSub : U ⊆ ranE0 ∪ (ASet ∪ BSet) := fun x hx => by
      obtain ⟨hxκ, (⟨i, _, hix⟩ | ⟨n, hnW, pr, hpr, (hEq | hEq), hprx⟩)⟩ := ZFSet.mem_sep.mp hx
      · exact ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨i, hix⟩))
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hEq, hprx⟩))))
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
          (Or.inr (ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hEq, hprx⟩))))
    exact hasInjectionIn_trans hUM hAllM hW (hasInjectionIn_of_subset hUM hUSub) hAllCnt
  have hRan0SubU : ran e₀ ⊆ U := fun x hx => by
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2,
      Or.inl ⟨i, (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1, hix⟩⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => hRan0SubU (hCov₀ hx)) ZFSet.sep_subset hUCnt
  refine ⟨e, heFuns, heInj, hRanE ▸ hRan0SubU, fun γ hγκ hγ n => ?_⟩
  have hpr : ZFSet.pair γ (zfNat.{u} n) ∈ ZFSet.prod κ ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨hγκ, zfNat_mem_omega n⟩
  have hxκ : apply π (ZFSet.pair γ (zfNat.{u} n)) ∈ κ := apply_mem_codomain hπInj.1 hpr
  have hprx := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpr)
  rw [hRanE]
  exact ZFSet.mem_sep.mpr ⟨hxκ, Or.inr ⟨zfNat n, zfNat_mem_omega n, _, hpr,
    hγ.elim (fun h => Or.inl (by rw [h])) (fun h => Or.inr (by rw [h])), hprx⟩⟩

/-- Measure pigeonhole for `rnd_diff_dense`: if `S` is a tree with `1 / 2^m < rndMeas S` (`m > 0`)
and `i, j : Fin m → ℕ` have `j` injective and disjoint from the range of `i`, then for some `r`,
either the subtree forbidding `(i r, 0), (j r, 1)` or the subtree forbidding `(i r, 1), (j r, 0)`
has strictly positive measure. -/
private theorem rnd_exists_disagree_tree_pos {S : ZFSet.{u}} {m : ℕ} (hmPos : 0 < m)
    (hSPr : rndIsPrunedTree S) (hPowLt : 1 / (2 : ℝ) ^ m < rndMeas S)
    (i j : Fin m → ℕ) (hjInj : Function.Injective j) (hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂) :
    ∃ r : Fin m,
      0 < rndMeas (ZFSet.sep (fun s =>
            ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
            ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S) ∨
      0 < rndMeas (ZFSet.sep (fun s =>
            ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
            ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S) := by
  let D10 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S
  let D01 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S
  have hDTree : ∀ k₁ k₂ b₁ b₂ : ℕ, rndIsTree (ZFSet.sep (fun s =>
      ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
      ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S) := fun k₁ k₂ b₁ b₂ =>
    ⟨fun s hs => hSPr.1.1 (ZFSet.sep_subset hs), fun s hs len hlen hSub => by
      obtain ⟨hsS, h1, h2⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨hSPr.1.2 s hsS len hlen hSub,
        fun h => h1 (ZFSet.sep_subset h), fun h => h2 (ZFSet.sep_subset h)⟩⟩
  by_contra hAllZero
  push Not at hAllZero
  have hZero : ∀ r : Fin m, rndMeas (D10 r) = 0 ∧ rndMeas (D01 r) = 0 := fun r =>
    ⟨le_antisymm (hAllZero r).1 (rndMeas_nonneg _),
     le_antisymm (hAllZero r).2 (rndMeas_nonneg _)⟩
  let ε := (rndMeas S - 1 / (2 : ℝ) ^ m) / (2 * (m : ℝ))
  have hεPos : 0 < ε := by
    have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
    have hNum : 0 < rndMeas S - 1 / (2 : ℝ) ^ m := by linarith
    positivity
  have hN1 : ∀ r : Fin m, ∃ N1, rndDensity (D10 r) N1 < ε := fun r =>
    exists_rndDensity_lt ((hZero r).1.symm ▸ hεPos)
  have hN2 : ∀ r : Fin m, ∃ N2, rndDensity (D01 r) N2 < ε := fun r =>
    exists_rndDensity_lt ((hZero r).2.symm ▸ hεPos)
  let N1 : Fin m → ℕ := fun r => Classical.choose (hN1 r)
  let N2 : Fin m → ℕ := fun r => Classical.choose (hN2 r)
  let N := max (Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1)
    (max (Finset.univ.sup N1) (Finset.univ.sup N2))
  have hiLt : ∀ r : Fin m, i r < N := fun r => by
    have h1 : i r ≤ max (i r) (j r) := le_max_left _ _
    have h2 : max (i r) (j r) ≤ Finset.univ.sup (fun r : Fin m => max (i r) (j r)) :=
      Finset.le_sup (f := fun r : Fin m => max (i r) (j r)) (Finset.mem_univ r)
    have h3 : Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1 ≤ N := le_max_left _ _
    omega
  have hjLt : ∀ r : Fin m, j r < N := fun r => by
    have h1 : j r ≤ max (i r) (j r) := le_max_right _ _
    have h2 : max (i r) (j r) ≤ Finset.univ.sup (fun r : Fin m => max (i r) (j r)) :=
      Finset.le_sup (f := fun r : Fin m => max (i r) (j r)) (Finset.mem_univ r)
    have h3 : Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1 ≤ N := le_max_left _ _
    omega
  let EqFin := Finset.univ.filter fun v : Fin N → Bool =>
    ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
  have hCov : rndLevelSet S N ⊆ EqFin ∪
      Finset.univ.biUnion (fun r : Fin m => rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N) := by
    intro v hv
    by_cases hEqAll : ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨Finset.mem_univ v, hEqAll⟩)
    · push Not at hEqAll
      obtain ⟨r, hrNe⟩ := hEqAll
      refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨r, Finset.mem_univ r, ?_⟩)
      have hNotPair : ∀ (k : Fin N) (b : Bool), v k ≠ b →
          ZFSet.pair (zfNat.{u} k.val) (if b then zfNat.{u} 1 else zfNat.{u} 0) ∉
            rndOfFinBool.{u} v := by
        intro k b hNeB hMem
        obtain ⟨k', hkEq, hbEq⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hMem
        have hkSame : k' = k := Fin.ext (zfNat_injective hkEq).symm
        subst hkSame
        cases hvk : v k' <;> cases hb : b
        · exact hNeB (hvk.trans hb.symm)
        · rw [hvk, hb] at hbEq; exact Nat.one_ne_zero (zfNat_injective hbEq)
        · rw [hvk, hb] at hbEq; exact Nat.zero_ne_one (zfNat_injective hbEq)
        · exact hNeB (hvk.trans hb.symm)
      cases hvi : v ⟨i r, hiLt r⟩ <;> cases hvj : v ⟨j r, hjLt r⟩
      · exact (hrNe (hvi.trans hvj.symm)).elim
      · refine Finset.mem_union_right _ (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr
          ⟨mem_rndLevelSet.mp hv, ?_, ?_⟩))
        · simpa only [↓reduceIte] using hNotPair ⟨i r, hiLt r⟩ true (by rw [hvi]; decide)
        · simpa using hNotPair ⟨j r, hjLt r⟩ false (by rw [hvj]; decide)
      · refine Finset.mem_union_left _ (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr
          ⟨mem_rndLevelSet.mp hv, ?_, ?_⟩))
        · simpa using hNotPair ⟨i r, hiLt r⟩ false (by rw [hvi]; decide)
        · simpa only [↓reduceIte] using hNotPair ⟨j r, hjLt r⟩ true (by rw [hvj]; decide)
      · exact (hrNe (hvi.trans hvj.symm)).elim
  have hCard : (rndLevelSet S N).card ≤ EqFin.card +
      ∑ r : Fin m, ((rndLevelSet (D10 r) N).card + (rndLevelSet (D01 r) N).card) := by
    calc (rndLevelSet S N).card
        ≤ (EqFin ∪ Finset.univ.biUnion fun r : Fin m =>
            rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card := Finset.card_le_card hCov
      _ ≤ EqFin.card + (Finset.univ.biUnion fun r : Fin m =>
            rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card := Finset.card_union_le _ _
      _ ≤ EqFin.card + ∑ r : Fin m, (rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card :=
            Nat.add_le_add_left Finset.card_biUnion_le _
      _ ≤ EqFin.card + ∑ r : Fin m, ((rndLevelSet (D10 r) N).card +
            (rndLevelSet (D01 r) N).card) :=
            Nat.add_le_add_left (Finset.sum_le_sum fun r _ => Finset.card_union_le _ _) _
  have hCast : ((rndLevelSet S N).card : ℝ) ≤ (EqFin.card : ℝ) +
      ∑ r : Fin m, (((rndLevelSet (D10 r) N).card : ℝ) + ((rndLevelSet (D01 r) N).card : ℝ)) := by
    have hC := (Nat.cast_le (α := ℝ)).mpr hCard; push_cast at hC; exact hC
  have hDens : rndDensity S N ≤ (EqFin.card : ℝ) / (2 : ℝ) ^ N +
      ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N) := by
    have hDiv := div_le_div_of_nonneg_right hCast (by positivity : (0 : ℝ) ≤ (2 : ℝ) ^ N)
    rw [add_div, Finset.sum_div] at hDiv
    refine le_trans hDiv (add_le_add (le_refl _) (le_of_eq (Finset.sum_congr rfl fun r _ => ?_)))
    unfold rndDensity; rw [add_div]
  have hSumLt : ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N) <
      rndMeas S - 1 / (2 : ℝ) ^ m := by
    have hTerm : ∀ r : Fin m, rndDensity (D10 r) N + rndDensity (D01 r) N < 2 * ε := fun r => by
      have h1 : rndDensity (D10 r) N < ε := lt_of_le_of_lt
        (rndDensity_antitone (hDTree (i r) (j r) 0 1)
          (le_trans (Finset.le_sup (Finset.mem_univ r))
            (le_trans (le_max_left _ _) (le_max_right _ _))))
        (Classical.choose_spec (hN1 r))
      have h2 : rndDensity (D01 r) N < ε := lt_of_le_of_lt
        (rndDensity_antitone (hDTree (i r) (j r) 1 0)
          (le_trans (Finset.le_sup (Finset.mem_univ r))
            (le_trans (le_max_right _ _) (le_max_right _ _))))
        (Classical.choose_spec (hN2 r))
      linarith
    have hNonempty : (Finset.univ : Finset (Fin m)).Nonempty := ⟨⟨0, hmPos⟩, Finset.mem_univ _⟩
    calc ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N)
        < ∑ _r : Fin m, (2 * ε) := Finset.sum_lt_sum_of_nonempty hNonempty fun r _ => hTerm r
      _ = (m : ℝ) * (2 * ε) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      _ = rndMeas S - 1 / (2 : ℝ) ^ m := by
        dsimp only [ε]; have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
        field_simp
  have hDiag := rnd_diag_density_le i j hiLt hjLt hjInj hDisj
  have hSM_le := rndMeas_le_density S N
  linarith

/-- Density lemma for separating two generic random reals `α ≠ β`: below any condition `p₀ ∈ P`,
there is an extension `(e, Q) ≤ p₀` that forces opposite bits at `π(α, n)` and `π(β, n)` for some
`n ∈ ω`. -/
theorem rnd_diff_dense {κ π α β p₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) (hβκ : β ∈ κ) (hNe : α ≠ β)
    (hp₀ : p₀ ∈ (randomPoset M κ hκM hωκ).P) :
    let poset := randomPoset M κ hκM hωκ
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      ∃ Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair e Q ∈ poset.P ∧ poset.Le (ZFSet.pair e Q) p₀ ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
          ZFSet.pair i (apply π (ZFSet.pair α n)) ∈ e ∧
          ZFSet.pair j (apply π (ZFSet.pair β n)) ∈ e ∧
          ((∀ s ∈ Q, ZFSet.pair i (zfNat.{u} 0) ∉ s ∧ ZFSet.pair j (zfNat.{u} 1) ∉ s) ∨
           (∀ s ∈ Q, ZFSet.pair i (zfNat.{u} 1) ∉ s ∧ ZFSet.pair j (zfNat.{u} 0) ∉ s)) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  obtain ⟨e, heFuns, heInj, hRan0Sub, hCovAB⟩ :=
    rnd_diff_extend_support hκM hπM hπInj hακ hβκ he₀M he₀Inj hCov₀
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  let S := rndPullbackTree e₀ e T₀
  have hSM : S ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hSPr : rndIsPrunedTree S := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  have hSPos : 0 < rndMeas S := by
    rw [rndMeas_rndPullbackTree he₀Inj heInj hRan0Sub hPr₀]; exact hPos₀
  obtain ⟨m, hmGt⟩ := exists_nat_gt (1 / rndMeas S)
  have hmPos : 0 < m := by
    by_contra hm0; push Not at hm0
    have hmEq : m = 0 := Nat.eq_zero_of_le_zero hm0
    rw [hmEq, Nat.cast_zero] at hmGt
    have : (0 : ℝ) < 1 / rndMeas S := by positivity
    linarith
  have hPowLt : 1 / (2 : ℝ) ^ m < rndMeas S := by
    have h2m : (m : ℝ) < (2 : ℝ) ^ m := by exact_mod_cast Nat.lt_two_pow_self
    have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
    have h1 : 1 / (2 : ℝ) ^ m < 1 / (m : ℝ) :=
      div_lt_div_of_pos_left one_pos hmRPos h2m
    have h2 : 1 / (m : ℝ) < rndMeas S := (div_lt_iff₀ hmRPos).mpr (by
      have := (div_lt_iff₀ hSPos).mp hmGt; linarith)
    exact lt_trans h1 h2
  have hExIdx : ∀ γ ∈ κ, (γ = α ∨ γ = β) → ∀ r : Fin m,
      ∃ k : ℕ, ZFSet.pair (zfNat.{u} k) (apply π (ZFSet.pair γ (zfNat.{u} r.val))) ∈ e := by
    intro γ hγκ hγ r
    obtain ⟨kW, hkW⟩ := mem_ran.mp (hCovAB γ hγκ hγ r.val)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heInj.1.1 hkW)).1
    exact ⟨k, hkW⟩
  let i : Fin m → ℕ := fun r => Classical.choose (hExIdx α hακ (Or.inl rfl) r)
  let j : Fin m → ℕ := fun r => Classical.choose (hExIdx β hβκ (Or.inr rfl) r)
  have hiSpec : ∀ r, ZFSet.pair (zfNat.{u} (i r)) (apply π (ZFSet.pair α (zfNat.{u} r.val))) ∈ e :=
    fun r => Classical.choose_spec (hExIdx α hακ (Or.inl rfl) r)
  have hjSpec : ∀ r, ZFSet.pair (zfNat.{u} (j r)) (apply π (ZFSet.pair β (zfNat.{u} r.val))) ∈ e :=
    fun r => Classical.choose_spec (hExIdx β hβκ (Or.inr rfl) r)
  have hjInj : Function.Injective j := fun r₁ r₂ hEq => by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₁)
    have h2 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₂)
    have hVal : apply π (ZFSet.pair β (zfNat.{u} r₁.val)) =
        apply π (ZFSet.pair β (zfNat.{u} r₂.val)) := by rw [← h1, hEq, h2]
    have hPair := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₁.val⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₂.val⟩) hVal
    exact Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hPair).2)
  have hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂ := fun r₁ r₂ hEq => by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hiSpec r₁)
    have h2 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₂)
    have hVal : apply π (ZFSet.pair α (zfNat.{u} r₁.val)) =
        apply π (ZFSet.pair β (zfNat.{u} r₂.val)) := by rw [← h1, hEq, h2]
    have hPair := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r₁.val⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₂.val⟩) hVal
    exact hNe (ZFSet.pair_inj.mp hPair).1
  let D10 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S
  let D01 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S
  have hDMem : ∀ k₁ k₂ b₁ b₂ : ℕ,
      ZFSet.sep (fun s => ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
        ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S ∈ M := fun k₁ k₂ b₁ b₂ => by
    have hk₁M : zfNat.{u} k₁ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k₁)
    have hk₂M : zfNat.{u} k₂ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k₂)
    have hb₁M : zfNat.{u} b₁ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega b₁)
    have hb₂M : zfNat.{u} b₂ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega b₂)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ¬ (ZFSet.pair (ρ 1) (ρ 2) ∈ ρ 0) ∧ ¬ (ZFSet.pair (ρ 3) (ρ 4) ∈ ρ 0)) :=
      (PureDelta0.pair_mem 1 2 0).not.and (PureDelta0.pair_mem 3 4 0).not
    have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k₁, zfNat.{u} b₁, zfNat.{u} k₂, zfNat.{u} b₂]
      (by simp [hk₁M, hb₁M, hk₂M, hb₂M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hSM
  have hDTree : ∀ k₁ k₂ b₁ b₂ : ℕ, rndIsTree (ZFSet.sep (fun s =>
      ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
      ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S) := fun k₁ k₂ b₁ b₂ =>
    ⟨fun s hs => hSPr.1.1 (ZFSet.sep_subset hs), fun s hs len hlen hSub => by
      obtain ⟨hsS, h1, h2⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨hSPr.1.2 s hsS len hlen hSub,
        fun h => h1 (ZFSet.sep_subset h), fun h => h2 (ZFSet.sep_subset h)⟩⟩
  obtain ⟨r, hPos⟩ := rnd_exists_disagree_tree_pos hmPos hSPr hPowLt i j hjInj hDisj
  rcases hPos with hPos10 | hPos01
  · let Q := rndPrune (D10 r)
    have hQM : Q ∈ M := rndPrune_mem (hDMem (i r) (j r) 0 1)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos (hDTree (i r) (j r) 0 1) hPos10
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune (hDTree (i r) (j r) 0 1)]; exact hPos10
    have hQPow : Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩
    have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, Q, hQPow, rfl, heInj, fun x hx => hRan0Sub (hCov₀ hx), hQPr, hQPos⟩
    have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0Sub, fun s hs =>
        ZFSet.sep_subset (ZFSet.sep_subset hs)⟩
    exact ⟨e, heFuns, Q, hQPow, hQP, hQLe, zfNat r.val, zfNat_mem_omega r.val,
      zfNat (i r), zfNat_mem_omega (i r), zfNat (j r), zfNat_mem_omega (j r),
      hiSpec r, hjSpec r, Or.inl fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩
  · let Q := rndPrune (D01 r)
    have hQM : Q ∈ M := rndPrune_mem (hDMem (i r) (j r) 1 0)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos (hDTree (i r) (j r) 1 0) hPos01
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune (hDTree (i r) (j r) 1 0)]; exact hPos01
    have hQPow : Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩
    have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, Q, hQPow, rfl, heInj, fun x hx => hRan0Sub (hCov₀ hx), hQPr, hQPos⟩
    have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0Sub, fun s hs =>
        ZFSet.sep_subset (ZFSet.sep_subset hs)⟩
    exact ⟨e, heFuns, Q, hQPow, hQP, hQLe, zfNat r.val, zfNat_mem_omega r.val,
      zfNat (i r), zfNat_mem_omega (i r), zfNat (j r), zfNat_mem_omega (j r),
      hiSpec r, hjSpec r, Or.inr fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩

/-- Two compatible conditions in `randomPoset M κ` cannot force opposite bits at the same
coordinate `x ∈ κ`. -/
theorem rnd_forces_bit_consistent {κ e₁ T₁ e₂ T₂ i j x : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hCompat : (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e₁ T₁) (ZFSet.pair e₂ T₂))
    (hi : i ∈ ZFSet.omega.{u}) (hj : j ∈ ZFSet.omega.{u})
    (hix : ZFSet.pair i x ∈ e₁) (hjx : ZFSet.pair j x ∈ e₂)
    (hForb0 : ∀ s ∈ T₁, ZFSet.pair i (zfNat.{u} 0) ∉ s)
    (hForb1 : ∀ s ∈ T₂, ZFSet.pair j (zfNat.{u} 1) ∉ s) : False := by
  obtain ⟨u, huP, huLe1, huLe2⟩ := hCompat
  obtain ⟨eu, _, Tu, _, rfl, heuInj, _, hPru, hPosu⟩ := (mem_randomPoset_P hκM hωκ).mp huP
  obtain ⟨_, _, hRan1, hSub1⟩ := (randomPoset_le_iff hκM hωκ).mp huLe1
  obtain ⟨_, _, hRan2, hSub2⟩ := (randomPoset_le_iff hκM hωκ).mp huLe2
  have hxRan1 : x ∈ ran e₁ := mem_ran.mpr ⟨i, hix⟩
  have hxRan2 : x ∈ ran e₂ := mem_ran.mpr ⟨j, hjx⟩
  obtain ⟨lW, hlx⟩ := mem_ran.mp (hRan1 hxRan1)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heuInj.1.1 hlx)).1
  have hDensPos : 0 < rndDensity Tu (l + 1) := lt_of_lt_of_le hPosu (rndMeas_le_density Tu (l + 1))
  have hCardPos : 0 < (rndLevelSet Tu (l + 1)).card := by
    by_contra h0; push Not at h0
    have hEq0 : (rndLevelSet Tu (l + 1)).card = 0 := Nat.eq_zero_of_le_zero h0
    unfold rndDensity at hDensPos; rw [hEq0, Nat.cast_zero, zero_div] at hDensPos
    exact lt_irrefl 0 hDensPos
  obtain ⟨v, hv⟩ := Finset.card_pos.mp hCardPos
  let t := rndOfFinBool.{u} v
  have htTu : t ∈ Tu := mem_rndLevelSet.mp hv
  have hDomT : dom t = zfNat.{u} (l + 1) := (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).2
  have hlDom : zfNat.{u} l ∈ dom t := hDomT.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self l)
  obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hj
  have hMemBit : ∀ b : Bool, v ⟨l, Nat.lt_succ_self l⟩ = b →
      ZFSet.pair (zfNat.{u} l) (if b then zfNat.{u} 1 else zfNat.{u} 0) ∈ t := fun b hb =>
    (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨l, Nat.lt_succ_self l⟩, rfl, by rw [hb]; rfl⟩
  cases hvl : v ⟨l, Nat.lt_succ_self l⟩
  · have ht0 : ZFSet.pair (zfNat.{u} l) (zfNat.{u} 0) ∈ t := by simpa using hMemBit false hvl
    obtain ⟨s₁, hs₁T, _, hs₁Rel⟩ :=
      (ZFSet.mem_sep.mp (hSub1 htTu)).2 (zfNat (iv + 1)) (zfNat_mem_omega (iv + 1))
    exact hForb0 s₁ hs₁T (hs₁Rel (zfNat l) hlDom (zfNat iv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self iv))
      x hxRan1 hlx hix (zfNat 0) (zfNat_mem_iff.mpr (by omega)) ht0)
  · have ht1 : ZFSet.pair (zfNat.{u} l) (zfNat.{u} 1) ∈ t := by simpa using hMemBit true hvl
    obtain ⟨s₂, hs₂T, _, hs₂Rel⟩ :=
      (ZFSet.mem_sep.mp (hSub2 htTu)).2 (zfNat (jv + 1)) (zfNat_mem_omega (jv + 1))
    exact hForb1 s₂ hs₂T (hs₂Rel (zfNat l) hlDom (zfNat jv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self jv))
      x hxRan2 hlx hjx (zfNat 1) (zfNat_mem_iff.mpr (by omega)) ht1)

/-- If `κ × ω` injects into `κ` in `M`, then `κ` injects into `𝒫^{M[G]}(ω)` in any generic
extension `M[G]` by `randomPoset M κ`. -/
theorem randomPoset_adds_kappa_reals (M : CTM.{u}) {κ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let MG := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  dsimp only
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hFunsM : TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ ∈ M.carrier :=
    TransitiveModel.funsIn_mem (M := M.carrier) hWM hκM
  have hPowBM : TransitiveModel.powersetIn M.carrier rndBinSeqs.{u} ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (M := M.carrier) hBM
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem (M := M.carrier) hκM hWM
  have h0M : zfNat.{u} 0 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  obtain ⟨π, hπM, hπInj⟩ := hProdInj
  let GSet := genericSet poset G
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hMemGSet : ∀ p, p ∈ GSet ↔ p ∈ G := fun _ => mem_genericSet hG.subset
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem (M := MG)
  have hPowWMG : TransitiveModel.powersetIn MG ZFSet.omega.{u} ∈ MG :=
    TransitiveModel.powersetIn_mem (M := MG) hWMG
  let realOf (α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n =>
    ∃ p ∈ GSet, ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
            ∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s)) ZFSet.omega.{u}
  have hRealPow : ∀ α ∈ κ, realOf α ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u} := by
    intro α hακ
    have hαMG : α ∈ MG := hSubMG (TransitiveModel.trans (M := M.carrier) hκM hακ)
    have hRealMG : realOf α ∈ MG := by
      have : TransitiveModel MG := (M.extend poset hG).model
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ e ∈ ρ 2, ∃ T ∈ ρ 3, p = ZFSet.pair e T ∧
            ∃ i ∈ ρ 4, ∃ pa ∈ ρ 5, pa = ZFSet.pair (ρ 6) (ρ 0) ∧
              ∃ x ∈ ρ 7, ZFSet.pair pa x ∈ ρ 8 ∧ ZFSet.pair i x ∈ e ∧
                ∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 11 5 0).and
            (PureDelta0.bex 12 ((PureDelta0.pair_mem 1 0 14).and ((PureDelta0.pair_mem 2 0 4).and
              (PureDelta0.ball 3 (PureDelta0.pair_mem 3 16 0).not))))))))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [GSet, TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
          TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
          ZFSet.prod κ ZFSet.omega.{u}, α, κ, π, zfNat.{u} 0]
        (by simp [hGSetMG, hSubMG hFunsM, hSubMG hPowBM, hWMG, hSubMG hκWM, hαMG, hSubMG hκM,
          hSubMG hπM, hSubMG h0M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hWMG
    exact (TransitiveModel.mem_powersetIn (M := MG) hWMG).mpr ⟨hRealMG, ZFSet.sep_subset⟩
  let R := ZFSet.sep (fun pr =>
    ∃ α ∈ κ, ∃ r ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u}, pr = ZFSet.pair α r ∧
      ∀ n ∈ ZFSet.omega.{u}, (n ∈ r ↔
        ∃ p ∈ GSet, ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
          ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
            ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
              ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
                ∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s)))
    (ZFSet.prod κ (TransitiveModel.powersetIn MG ZFSet.omega.{u}))
  have hRMG : R ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair α r ∧
          ∀ n ∈ ρ 3, (n ∈ r ↔
            ∃ p ∈ ρ 4, ∃ e ∈ ρ 5, ∃ T ∈ ρ 6, p = ZFSet.pair e T ∧
              ∃ i ∈ ρ 3, ∃ pa ∈ ρ 7, pa = ZFSet.pair α n ∧
                ∃ x ∈ ρ 1, ZFSet.pair pa x ∈ ρ 8 ∧ ZFSet.pair i x ∈ e ∧
                  ∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 7 (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 9 (PureDelta0.bex 14 ((PureDelta0.isPair 7 5 0).and
              (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 17).and ((PureDelta0.pair_mem 2 0 4).and
                (PureDelta0.ball 3 (PureDelta0.pair_mem 3 19 0).not)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [κ, TransitiveModel.powersetIn MG ZFSet.omega.{u}, ZFSet.omega.{u}, GSet,
        TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u},
        ZFSet.prod κ ZFSet.omega.{u}, π, zfNat.{u} 0]
      (by simp [hSubMG hκM, hPowWMG, hWMG, hGSetMG, hSubMG hFunsM, hSubMG hPowBM, hSubMG hκWM,
        hSubMG hπM, hSubMG h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem (hSubMG hκM) hPowWMG)
  have hRChar : ∀ α ∈ κ, ∀ r, ZFSet.pair α r ∈ R ↔ r = realOf α := by
    intro α hακ r
    constructor
    · intro hMem
      obtain ⟨_, α', _, r', hr'Pow, hEq, hIff⟩ := ZFSet.mem_sep.mp hMem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hr'Sub : r ⊆ ZFSet.omega.{u} :=
        ((TransitiveModel.mem_powersetIn (M := MG) hWMG).mp hr'Pow).2
      ext n
      rw [ZFSet.mem_sep]
      exact ⟨fun hn => ⟨hr'Sub hn, (hIff n (hr'Sub hn)).mp hn⟩, fun ⟨hnW, h⟩ => (hIff n hnW).mpr h⟩
    · rintro rfl
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hακ, hRealPow α hακ⟩,
        α, hακ, realOf α, hRealPow α hακ, rfl, fun n hnW => ?_⟩
      simp only [realOf, ZFSet.mem_sep, hnW, true_and]
  refine ⟨R, hRMG, ⟨ZFSet.sep_subset, fun α hακ => ⟨realOf α, (hRChar α hακ _).mpr rfl,
    fun r hr => (hRChar α hακ r).mp hr⟩⟩, fun α hακ β hβκ r _ hαr hβr => ?_⟩
  have hRealEq : realOf α = realOf β :=
    ((hRChar α hακ r).mp hαr).symm.trans ((hRChar β hβκ r).mp hβr)
  by_contra hNe
  -- Meet the dense separating set `D_{α,β} ∈ M.carrier`.
  let D := ZFSet.sep (fun p =>
    ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
          ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ pb ∈ ZFSet.prod κ ZFSet.omega.{u}, pb = ZFSet.pair β n ∧
          ∃ xa ∈ κ, ZFSet.pair pa xa ∈ π ∧ ZFSet.pair i xa ∈ e ∧
          ∃ xb ∈ κ, ZFSet.pair pb xb ∈ π ∧ ZFSet.pair j xb ∈ e ∧
          ((∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s) ∧ ¬ (ZFSet.pair j (zfNat.{u} 1) ∈ s)) ∨
           (∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 1) ∈ s) ∧ ¬ (ZFSet.pair j (zfNat.{u} 0) ∈ s))))
    poset.P
  have hDM : D ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hακ
    have hβM : β ∈ M.carrier := TransitiveModel.trans hκM hβκ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∃ n ∈ ρ 3, ∃ i ∈ ρ 3, ∃ j ∈ ρ 3,
            ∃ pa ∈ ρ 4, pa = ZFSet.pair (ρ 5) n ∧
            ∃ pb ∈ ρ 4, pb = ZFSet.pair (ρ 6) n ∧
            ∃ xa ∈ ρ 7, ZFSet.pair pa xa ∈ ρ 8 ∧ ZFSet.pair i xa ∈ e ∧
            ∃ xb ∈ ρ 7, ZFSet.pair pb xb ∈ ρ 8 ∧ ZFSet.pair j xb ∈ e ∧
            ((∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s) ∧ ¬ (ZFSet.pair j (ρ 10) ∈ s)) ∨
             (∀ s ∈ T, ¬ (ZFSet.pair i (ρ 10) ∈ s) ∧ ¬ (ZFSet.pair j (ρ 9) ∈ s)))) :=
      let pDisj :=
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 19 0).not.and
          (PureDelta0.pair_mem 5 20 0).not)).or
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 20 0).not.and
          (PureDelta0.pair_mem 5 19 0).not))
      let pXb := PureDelta0.bex 15 ((PureDelta0.pair_mem 2 0 17).and
        ((PureDelta0.pair_mem 4 0 8).and pDisj))
      let pXa := PureDelta0.bex 14 ((PureDelta0.pair_mem 2 0 16).and
        ((PureDelta0.pair_mem 4 0 7).and pXb))
      let pPb := PureDelta0.bex 10 ((PureDelta0.isPair 13 4 0).and pXa)
      let pPa := PureDelta0.bex 9 ((PureDelta0.isPair 11 3 0).and pPb)
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 7 pPa)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
        ZFSet.prod κ ZFSet.omega.{u}, α, β, κ, π, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hFunsM, hPowBM, hWM, hκWM, hαM, hβM, hκM, hπM, h0M, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDDense : poset.IsDense D := by
    intro p₀ hp₀
    have : TransitiveModel M.carrier := M.model
    obtain ⟨e, heF, Q, hQPow, hQP, hQLe, n, hnW, i, hiW, j, hjW, hix, hjx, hDisj⟩ :=
      rnd_diff_dense hκM hωκ hπM hπInj hακ hβκ hNe hp₀
    have hpa : ZFSet.pair α n ∈ ZFSet.prod κ ZFSet.omega.{u} := ZFSet.pair_mem_prod.mpr ⟨hακ, hnW⟩
    have hpb : ZFSet.pair β n ∈ ZFSet.prod κ ZFSet.omega.{u} := ZFSet.pair_mem_prod.mpr ⟨hβκ, hnW⟩
    refine ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, n, hnW, i, hiW, j, hjW,
      _, hpa, rfl, _, hpb, rfl,
      _, apply_mem_codomain hπInj.1 hpa,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa), hix,
      _, apply_mem_codomain hπInj.1 hpb,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpb), hjx,
      hDisj⟩, hQLe⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨_, e, heF, T, hTPow, rfl, n, hnW, i, hiW, j, hjW, pa, hpa, hpaEq, pb, hpb, hpbEq,
    xa, hxaκ, hpaπ, hix, xb, hxbκ, hpbπ, hjx, hCase⟩ := ZFSet.mem_sep.mp hpD
  rcases hCase with h10 | h01
  · have hnInA : n ∈ realOf α := ZFSet.mem_sep.mpr ⟨hnW, ZFSet.pair e T, (hMemGSet _).mpr hpG,
      e, heF, T, hTPow, rfl, i, hiW, pa, hpa, hpaEq, xa, hxaκ, hpaπ, hix, fun s hs => (h10 s hs).1⟩
    have hnInB : n ∈ realOf β := hRealEq ▸ hnInA
    obtain ⟨_, q, hqGSet, eq, _, Tq, _, rfl, iq, hiqW, pb', _, hpb'Eq, xb', _, hpb'π, hiqx,
        hForb0⟩ := ZFSet.mem_sep.mp hnInB
    have hxbEq : xb' = xb := by
      have hSame : pb' = pb := hpb'Eq.trans hpbEq.symm
      exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) (hSame ▸ hpb'π)).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hpbπ)
    exact rnd_forces_bit_consistent (M := M.carrier) hκM hωκ
      (hG.toIsFilter.compat ((hMemGSet _).mp hqGSet) hpG) hiqW hjW (hxbEq ▸ hiqx) hjx
      hForb0 (fun s hs => (h10 s hs).2)
  · have hnInB : n ∈ realOf β := ZFSet.mem_sep.mpr ⟨hnW, ZFSet.pair e T, (hMemGSet _).mpr hpG,
      e, heF, T, hTPow, rfl, j, hjW, pb, hpb, hpbEq, xb, hxbκ, hpbπ, hjx, fun s hs => (h01 s hs).2⟩
    have hnInA : n ∈ realOf α := hRealEq.symm ▸ hnInB
    obtain ⟨_, q, hqGSet, eq, _, Tq, _, rfl, iq, hiqW, pa', _, hpa'Eq, xa', _, hpa'π, hiqx,
        hForb0⟩ := ZFSet.mem_sep.mp hnInA
    have hxaEq : xa' = xa := by
      have hSame : pa' = pa := hpa'Eq.trans hpaEq.symm
      exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) (hSame ▸ hpa'π)).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hpaπ)
    exact rnd_forces_bit_consistent (M := M.carrier) hκM hωκ
      (hG.toIsFilter.compat ((hMemGSet _).mp hqGSet) hpG) hiqW hiW (hxaEq ▸ hiqx) hix
      hForb0 (fun s hs => (h01 s hs).1)

end RandomForcingTrees

end TopologyByExample.Forcing
