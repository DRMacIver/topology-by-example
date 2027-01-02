/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Ambient.Tree
public import TopologyByExample.Forcing.Random.Bounding
public import TopologyByExample.Forcing.Random.BoundingTree
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Counting
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Exhaustion
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Merge
public import TopologyByExample.Forcing.Random.Model
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Reals
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure

/-!
# Cantor space inside a model

Elements of Cantor space in a transitive model, bodies of trees, nowhere dense trees and codes for
null `G_δ` sets. With them we define the statements `cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₁`, Luzin sets
and Sierpiński sets. Every pruned tree in the model has a branch in the model.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver.
The level comparison proof is by Claude (Anthropic's AI model) under the direction of
David R. MacIver. It was moved from `FiniteSupportAlpha.SparseCodes` and applied to null
codes by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section InternalDefinitions

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Cantor space `2^ω` inside `M`: functions from `ω` to `2 = {0, 1}`. -/
def cantorRealsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M ZFSet.omega.{u} (zfNat.{u} 2)

theorem cantorRealsIn_mem : cantorRealsIn M ∈ M :=
  TransitiveModel.funsIn_mem TransitiveModel.omega_mem
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

/-- A subset `T ⊆ 2^{<ω}` is nowhere dense if every finite binary sequence has an extension
outside `T`. Its body `{x ∈ 2^ω | ∀ s ∈ 2^{<ω}, s ⊆ x → s ∈ T}` is closed nowhere dense. -/
def IsNowhereDenseTree (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs.{u} ∧ ∀ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ t ∉ T

/-- A Cantor real `x ∈ 2^ω` lies in the closed body `[T]` of `T ⊆ 2^{<ω}` iff every finite
prefix `s ∈ 2^{<ω}` of `x` belongs to `T`. -/
def InTreeBody (x T : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → s ∈ T

/-- `cov(ℳ) = ℵ₁` inside `M`: Cantor space `2^ω` is covered by `≤ ℵ₁^M` closed nowhere-dense
trees. -/
def MeagreCoveringEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ ℱ ∈ M, HasInjectionIn M ℱ (aleph1In M) ∧
    (∀ T ∈ ℱ, IsNowhereDenseTree T) ∧
    ∀ x ∈ cantorRealsIn M, ∃ T ∈ ℱ, InTreeBody x T

/-- `non(ℳ) = ℵ₁` inside `M`: there is a non-meagre subset of `2^ω` of size `≤ ℵ₁^M`. -/
def MeagreUniformityEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ X ∈ M, HasInjectionIn M X (aleph1In M) ∧ X ⊆ cantorRealsIn M ∧
    ∀ ℱ ∈ M, IsCountableIn M ℱ → (∀ T ∈ ℱ, IsNowhereDenseTree T) →
      ∃ x ∈ X, ∀ T ∈ ℱ, ¬ InTreeBody x T

/-- Existence of a Luzin set in `2^ω` inside `M`: an uncountable subset of `2^ω` meeting every
closed nowhere-dense set in a countable set. -/
def ExistsLuzinSetIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ L ∈ M, ¬ IsCountableIn M L ∧ L ⊆ cantorRealsIn M ∧
    ∀ T ∈ M, IsNowhereDenseTree T →
      IsCountableIn M (ZFSet.sep (fun x => InTreeBody x T) L)

/-- Finite binary level `n` of a subset `T ⊆ 2^{<ω}`, viewed as a `Finset (Fin n → Bool)`. -/
def cantorLevelSet (T : ZFSet.{u}) (n : ℕ) : Finset (Fin n → Bool) :=
  rndLevelSet T n

/-- The levels used by null codes are the levels used in random forcing. -/
theorem cantorLevelSet_eq_rndLevelSet (T : ZFSet.{u}) (n : ℕ) :
    cantorLevelSet T n = rndLevelSet T n := rfl

/-- A `G_δ` null code in `2^ω` inside `M`: a sequence `c : ω → 𝒫(2^{<ω})` of pruned binary trees
with level-`n` density at least `k / (k + 1) = 1 - 1 / (k + 1)` for all `k, n : ℕ`, coding the
null set `2^ω \ ⋃_k [c k]`. -/
def IsNullCodeIn (M : Set ZFSet.{u}) [TransitiveModel M] (c : ZFSet.{u}) : Prop :=
  c ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}) ∧
    ∀ k : ℕ, rndIsPrunedTree (apply c (zfNat.{u} k)) ∧
      ∀ n : ℕ, k * 2 ^ n ≤ (k + 1) * (cantorLevelSet (apply c (zfNat.{u} k)) n).card

/-- The `k`-th tree of a null code has measure at least `k / (k + 1)`. -/
theorem IsNullCodeIn.le_rndMeas {c : ZFSet.{u}} (hc : IsNullCodeIn M c) (k : ℕ) :
    (k : ℝ) / (k + 1) ≤ rndMeas (apply c (zfNat k)) := by
  refine le_rndMeas_iff.mpr fun n ↦ ?_
  rw [rndDensity, ← cantorLevelSet_eq_rndLevelSet, div_le_div_iff₀ (by positivity)
    (by positivity), mul_comm _ ((k : ℝ) + 1)]
  exact_mod_cast (hc.2 k).2 n

/-- Membership in the `G_δ` null set coded by `c`: `x` misses every closed tree `[c k]`. -/
def InNullCode (x c : ZFSet.{u}) : Prop :=
  ∀ k : ℕ, ¬ InTreeBody x (apply c (zfNat.{u} k))

/-- Existence of a Sierpiński set in `2^ω` inside `M`: an uncountable subset of `2^ω` meeting
every `G_δ` null set in a countable set. -/
def ExistsSierpinskiSetIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ S ∈ M, ¬ IsCountableIn M S ∧ S ⊆ cantorRealsIn M ∧
    ∀ c ∈ M, IsNullCodeIn M c →
      IsCountableIn M (ZFSet.sep (fun x => InNullCode x c) S)

/-! ### Elements of Cantor space and bodies of trees -/

theorem mem_cantorRealsIn {x : ZFSet.{u}} :
    x ∈ cantorRealsIn M ↔ x ∈ M ∧ ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x :=
  TransitiveModel.mem_funsIn TransitiveModel.omega_mem
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

/-- Every element of `ω` is an ordinal. -/
theorem isOrdinal_of_omega {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
    ZFSet.IsOrdinal m := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  exact isOrdinal_zfNat n

/-- `a ≤ b → zfNat a ⊆ zfNat b`. -/
theorem zfNat_subset_of_le {a b : ℕ} (h : a ≤ b) : zfNat.{u} a ⊆ zfNat.{u} b := by
  intro x hx
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hx)
  exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hx) h)

/-- Every `b ∈ zfNat 2` is either `∅` or `zfNat 1`. -/
theorem eq_zero_or_one_of_mem_two {b : ZFSet.{u}} (hb : b ∈ zfNat.{u} 2) :
    b = ∅ ∨ b = zfNat.{u} 1 :=
  mem_zfNat_two_iff.mp hb

/-- The length-`n` prefix of `x ∈ 2^ω` belongs to `rndLevel (zfNat n) ⊆ rndBinSeqs`. -/
theorem restrict_mem_rndLevel_of_cantor {x : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x) (n : ℕ) :
    restrict x (zfNat.{u} n) ∈ rndLevel (zfNat.{u} n) := by
  rw [mem_rndLevel (zfNat_mem_omega n)]
  refine ⟨fun pr hpr => ?_, fun k hk => ?_⟩
  · obtain ⟨hprx, a, ha, b, rfl⟩ := mem_restrict.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hx.1 hprx)).2⟩
  · have hkW : k ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk
    obtain ⟨b, hkb, huniq⟩ := hx.2 k hkW
    refine ⟨b, mem_restrict.mpr ⟨hkb, k, hk, b, rfl⟩, fun b' hb' =>
      huniq b' (mem_restrict.mp hb').1⟩

theorem restrict_mem_rndBinSeqs_of_cantor {x : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x) (n : ℕ) :
    restrict x (zfNat.{u} n) ∈ rndBinSeqs.{u} :=
  ZFSet.sep_subset (restrict_mem_rndLevel_of_cantor hx n)

/-- Every finite binary sequence `s ∈ rndBinSeqs` with `s ⊆ x` (`x ∈ 2^ω`) equals
`restrict x (dom s)`. -/
theorem eq_restrict_of_subset_cantor {x s : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x)
    (hs : s ∈ rndBinSeqs.{u}) (hsub : s ⊆ x) :
    s = restrict x (dom s) := by
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
  have hdom : dom s = m := dom_eq_of_isFunc hsF
  apply ZFSet.ext
  intro pr
  constructor
  · intro hpr
    obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
    exact mem_restrict.mpr ⟨hsub hpr, a, hdom.symm ▸ ha, b, rfl⟩
  · intro hpr
    obtain ⟨hprx, a, ha, b, rfl⟩ := mem_restrict.mp hpr
    rw [hdom] at ha
    obtain ⟨b', hab', _⟩ := hsF.2 a ha
    have haW : a ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hmW ha
    have heq : b = b' := (isFunction_of_isFunc hx).2 a b b' hprx (hsub hab')
    exact heq ▸ hab'

/-- For `x ∈ 2^ω`, `InTreeBody x T` holds iff `restrict x (zfNat n) ∈ T` for all `n : ℕ`. -/
theorem inTreeBody_iff_restrict {x T : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x) :
    InTreeBody x T ↔ ∀ n : ℕ, restrict x (zfNat.{u} n) ∈ T := by
  constructor
  · intro h n
    exact h _ (restrict_mem_rndBinSeqs_of_cantor hx n) (fun _ hpr => (mem_restrict.mp hpr).1)
  · intro h s hs hsub
    obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hmW
    have hdom : dom s = zfNat.{u} n := dom_eq_of_isFunc hsF
    rw [eq_restrict_of_subset_cantor hx hs hsub, hdom]
    exact h n

/-- `InTreeBody x T` is `PureDelta0` in `(x, T)` with parameter `rndBinSeqs`. -/
theorem pureDelta0_inTreeBody :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 2, s ⊆ ρ 0 → s ∈ ρ 1) :=
  PureDelta0.ball 2 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))

/-- For any `T ∈ M`, `{x ∈ L | InTreeBody x T} ∈ M`. -/
theorem sep_inTreeBody_mem {L T : ZFSet.{u}} (hLM : L ∈ M) (hTM : T ∈ M) :
    ZFSet.sep (fun x => InTreeBody x T) L ∈ M := by
  have hD1 := pureDelta0_inTreeBody.toDefinable1 (M := M) [T, rndBinSeqs.{u}]
    (by simp [hTM, rndBinSeqs_mem])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [InTreeBody, envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) hLM

/-- For any `c ∈ M` with `c ∈ funsIn M ω (𝒫^M(rndBinSeqs))`, `{x ∈ S | InNullCode x c} ∈ M`. -/
theorem sep_inNullCode_mem {S c : ZFSet.{u}} (hSM : S ∈ M) (hcM : c ∈ M)
    (hcFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) c) :
    ZFSet.sep (fun x => InNullCode x c) S ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPow : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M :=
    TransitiveModel.powersetIn_mem hB
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k ∈ ρ 1, ∀ T ∈ ρ 2, ZFSet.pair k T ∈ ρ 3 →
        ∃ s ∈ ρ 4, s ⊆ ρ 0 ∧ s ∉ T) :=
    PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 6 ((PureDelta0.subset 0 3).and (PureDelta0.mem 0 1).not))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u},
      TransitiveModel.powersetIn M rndBinSeqs.{u}, c, rndBinSeqs.{u}]
    (by simp [hW, hPow, hcM, hB])
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hSM
  simp only [InNullCode, InTreeBody, envCons_zero, envCons_succ, envOfList,
    List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · intro h k hk
    have hkc : ZFSet.pair (zfNat.{u} k) (apply c (zfNat.{u} k)) ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFunc)
        ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega k)
    have hTPow := (ZFSet.pair_mem_prod.mp (hcFunc.1 hkc)).2
    obtain ⟨s, hsB, hsub, hsnot⟩ := h (zfNat k) (zfNat_mem_omega k) _ hTPow hkc
    exact hsnot (hk s hsB hsub)
  · intro h k hkW T _ hpair
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
    have hTeq : T = apply c (zfNat.{u} n) :=
      (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hpair).symm
    subst hTeq
    have hnot := h n
    push Not at hnot
    exact hnot

/-- In `M`, Cantor space `2^ω` injects into `𝒫(ω)`. -/
theorem hasInjectionIn_cantorRealsIn_powerset_omega :
    HasInjectionIn M (cantorRealsIn M) (TransitiveModel.powersetIn M ZFSet.omega.{u}) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega.{u} ∈ M :=
    TransitiveModel.powersetIn_mem hW
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let Φ := ZFSet.sep (fun pr => ∃ x ∈ cantorRealsIn M,
      ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega.{u},
      pr = ZFSet.pair x A ∧ ∀ n ∈ ZFSet.omega.{u}, (n ∈ A ↔ ZFSet.pair n (zfNat.{u} 1) ∈ x))
    (ZFSet.prod (cantorRealsIn M) (TransitiveModel.powersetIn M ZFSet.omega.{u}))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair x A ∧
          ∀ n ∈ ρ 3, (n ∈ A ↔ ZFSet.pair n (ρ 4) ∈ x)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.pair_mem 0 7 2)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [cantorRealsIn M, TransitiveModel.powersetIn M ZFSet.omega.{u}, ZFSet.omega.{u}, zfNat.{u} 1]
      (by simp [cantorRealsIn_mem, hPowW, hW, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem cantorRealsIn_mem hPowW)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ A _ h1 h2 => ?_⟩
  · have hxM := (mem_cantorRealsIn.mp hx).1
    let A := ZFSet.sep (fun n => ZFSet.pair n (zfNat.{u} 1) ∈ x) ZFSet.omega.{u}
    have hAM : A ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
        PureDelta0.pair_mem 0 1 2
      have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} 1, x] (by simp [h1M, hxM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hW
    have hAPow : A ∈ TransitiveModel.powersetIn M ZFSet.omega.{u} :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hAM, ZFSet.sep_subset⟩
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hAPow⟩, x, hx, A, hAPow, rfl,
      fun n hn => ⟨fun h => (ZFSet.mem_sep.mp h).2, fun h => ZFSet.mem_sep.mpr ⟨hn, h⟩⟩⟩,
      fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, hA'Pow, hEq, hIff⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hA'Sub := ((TransitiveModel.mem_powersetIn hW).mp hA'Pow).2
    exact ZFSet.ext fun n =>
      ⟨fun hn => ZFSet.mem_sep.mpr ⟨hA'Sub hn, (hIff n (hA'Sub hn)).mp hn⟩,
       fun hn => (hIff n (ZFSet.mem_sep.mp hn).1).mpr (ZFSet.mem_sep.mp hn).2⟩
  · obtain ⟨_, _, _, _, _, hEq1, hIff1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hEq2, hIff2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    have hF1 := (mem_cantorRealsIn.mp hx₁).2
    have hF2 := (mem_cantorRealsIn.mp hx₂).2
    apply ZFSet.ext
    intro pr
    have hBit : ∀ (y : ZFSet.{u}), ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y →
        ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
          ZFSet.pair n b ∈ y ↔ (b = zfNat.{u} 1 ∧ ZFSet.pair n (zfNat.{u} 1) ∈ y) ∨
            (b = ∅ ∧ ZFSet.pair n (zfNat.{u} 1) ∉ y) := by
      intro y hy n hn b hb
      obtain ⟨c, hnc, huniq⟩ := hy.2 n hn
      have hc2 := (ZFSet.pair_mem_prod.mp (hy.1 hnc)).2
      rcases eq_zero_or_one_of_mem_two hb with rfl | rfl
      · constructor
        · intro h
          refine Or.inr ⟨rfl, fun h1 =>
            zfNat_zero_ne_zfNat_one (huniq (zfNat 0) h ▸ (huniq (zfNat 1) h1).symm)⟩
        · rintro (⟨h, _⟩ | ⟨_, hnot⟩)
          · exact (zfNat_zero_ne_zfNat_one h).elim
          · rcases eq_zero_or_one_of_mem_two hc2 with h0 | h1
            · exact h0 ▸ hnc
            · exact (hnot (h1 ▸ hnc)).elim
      · constructor
        · intro h; exact Or.inl ⟨rfl, h⟩
        · rintro (⟨_, h⟩ | ⟨h, _⟩)
          · exact h
          · exact (zfNat_zero_ne_zfNat_one h.symm).elim
    constructor
    · intro hpr
      obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF1.1 hpr)
      rw [hBit x₂ hF2 n hn b hb]
      rw [hBit x₁ hF1 n hn b hb] at hpr
      rwa [← hIff1 n hn, hIff2 n hn] at hpr
    · intro hpr
      obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF2.1 hpr)
      rw [hBit x₁ hF1 n hn b hb]
      rw [hBit x₂ hF2 n hn b hb] at hpr
      rwa [← hIff2 n hn, hIff1 n hn] at hpr

/-- Extending any `s ∈ rndBinSeqs` with `0` or `1` gives an element of `rndBinSeqs`. -/
theorem extend_mem_rndBinSeqs {s b : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u})
    (hb : b ∈ zfNat.{u} 2) :
    insert (ZFSet.pair (dom s) b) s ∈ rndBinSeqs.{u} := by
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
  have hdom : dom s = m := dom_eq_of_isFunc hsF
  rw [hdom]
  refine mem_finSeqs.mpr ⟨insert m m, ZFSet.omega_succ hmW, ?_, ?_⟩
  · intro pr hpr
    rcases ZFSet.mem_insert_iff.mp hpr with rfl | hprs
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert m m, hb⟩
    · obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr (Or.inr ha), hc⟩
  · intro a ha
    rcases ZFSet.mem_insert_iff.mp ha with rfl | ham
    · refine ⟨b, ZFSet.mem_insert _ _, fun c hc => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hc with hEq | hcs
      · exact (ZFSet.pair_inj.mp hEq).2
      · exact (ZFSet.mem_irrefl a (ZFSet.pair_mem_prod.mp (hsF.1 hcs)).1).elim
    · obtain ⟨c, hac, huniq⟩ := hsF.2 a ham
      refine ⟨c, ZFSet.mem_insert_iff.mpr (Or.inr hac), fun c' hc' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hc' with hEq | hcs
      · exact (ZFSet.mem_irrefl m ((ZFSet.pair_inj.mp hEq).1 ▸ ham)).elim
      · exact huniq c' hcs

/-- Leftmost-valid finite prefixes of a binary tree `T`. -/
private def leftmostSet (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s =>
    ∀ k ∈ dom s, ZFSet.pair k (zfNat.{u} 1) ∈ s →
      ∀ r ∈ rndBinSeqs.{u},
        (∀ z ∈ r, z = ZFSet.pair k ∅ ∨
          (z ∈ s ∧ ∃ i ∈ k, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair i b)) →
        ZFSet.pair k ∅ ∈ r →
        (∀ i ∈ k, ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ s → ZFSet.pair i b ∈ r) →
        r ∉ T) T

private theorem leftmostSet_mem {T : ZFSet.{u}} (hTM : T ∈ M) : leftmostSet T ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  -- Params: ρ 0 = s, ρ 1 = 1, ρ 2 = rndBinSeqs, ρ 3 = ∅, ρ 4 = 2, ρ 5 = T
  -- After ball_dom 0 (k): 0=k, 1=s, 2=1, 3=rndBinSeqs, 4=∅, 5=2, 6=T
  -- After ball 3 (r): 0=r, 1=k, 2=s, 3=1, 4=rndBinSeqs, 5=∅, 6=2, 7=T
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k ∈ dom (ρ 0), ZFSet.pair k (ρ 1) ∈ ρ 0 →
        ∀ r ∈ ρ 2,
          (∀ z ∈ r, z = ZFSet.pair k (ρ 3) ∨
            (z ∈ ρ 0 ∧ ∃ i ∈ k, ∃ b ∈ ρ 4, z = ZFSet.pair i b)) →
          ZFSet.pair k (ρ 3) ∈ r →
          (∀ i ∈ k, ∀ b ∈ ρ 4, ZFSet.pair i b ∈ ρ 0 → ZFSet.pair i b ∈ r) →
          r ∉ ρ 5) :=
    PureDelta0.ball_dom 0 ((PureDelta0.pair_mem 0 2 1).imp
      (PureDelta0.ball 3
        ((PureDelta0.ball 0 ((PureDelta0.isPair 2 6 0).or
          ((PureDelta0.mem 0 3).and
            (PureDelta0.bex 2 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2)))))).imp
          ((PureDelta0.pair_mem 1 5 0).imp
            ((PureDelta0.ball 1 (PureDelta0.ball 7
              ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.pair_mem 1 0 2)))).imp
              (PureDelta0.mem 0 7).not)))))
  have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} 1, rndBinSeqs.{u}, ∅, zfNat.{u} 2, T]
    (by simp [h1M, hB, h0M, h2M, hTM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) hTM

private theorem mem_leftmostSet_iff {T s : ZFSet.{u}} (hPr : rndIsPrunedTree T) (hsT : s ∈ T) :
    s ∈ leftmostSet T ↔ ∀ k ∈ dom s, ZFSet.pair k (zfNat.{u} 1) ∈ s →
      insert (ZFSet.pair k ∅) (restrict s k) ∉ T := by
  constructor
  · intro hsL k hk h1
    have hsB := hPr.1.1 hsT
    obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
    have hdom : dom s = m := dom_eq_of_isFunc hsF
    have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hmW (hdom ▸ hk)
    have hResB : restrict s k ∈ rndBinSeqs.{u} := by
      refine mem_finSeqs.mpr ⟨k, hkW, fun pr hpr => ?_, fun i hi => ?_⟩
      · obtain ⟨hprs, a, ha, b, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hsF.1 hprs)).2⟩
      · have him : i ∈ m := (isOrdinal_of_omega hmW).isTransitive k (hdom ▸ hk) hi
        obtain ⟨b, hib, huniq⟩ := hsF.2 i him
        exact ⟨b, mem_restrict.mpr ⟨hib, i, hi, b, rfl⟩, fun b' hb' =>
          huniq b' (mem_restrict.mp hb').1⟩
    have hDomRes : dom (restrict s k) = k := by
      apply ZFSet.ext; intro a
      constructor
      · intro ha
        obtain ⟨b, hab⟩ := mem_dom.mp ha
        obtain ⟨_, i, hi, _, hEq⟩ := mem_restrict.mp hab
        exact (ZFSet.pair_inj.mp hEq).1 ▸ hi
      · intro ha
        have ham : a ∈ m := (isOrdinal_of_omega hmW).isTransitive k (hdom ▸ hk) ha
        obtain ⟨b, hab, _⟩ := hsF.2 a ham
        exact mem_dom.mpr ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩⟩
    have hInsB : insert (ZFSet.pair k ∅) (restrict s k) ∈ rndBinSeqs.{u} := by
      simpa [hDomRes] using extend_mem_rndBinSeqs hResB zero_mem_two
    refine (ZFSet.mem_sep.mp hsL).2 k hk h1 _ hInsB ?_ (ZFSet.mem_insert _ _) ?_
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzR
      · exact Or.inl rfl
      · obtain ⟨hzs, i, hi, b, rfl⟩ := mem_restrict.mp hzR
        exact Or.inr ⟨hzs, i, hi, b, (ZFSet.pair_mem_prod.mp (hsF.1 hzs)).2, rfl⟩
    · intro i hi b _ hib
      exact ZFSet.mem_insert_iff.mpr (Or.inr (mem_restrict.mpr ⟨hib, i, hi, b, rfl⟩))
  · intro h
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hPr.1.1 hsT)
    refine ZFSet.mem_sep.mpr ⟨hsT, fun k hk h1 r _ hSub h0in hSup => ?_⟩
    have hrEq : r = insert (ZFSet.pair k ∅) (restrict s k) := by
      apply ZFSet.ext; intro z
      constructor
      · intro hz
        rcases hSub z hz with rfl | ⟨hzs, i, hi, b, _, rfl⟩
        · exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_iff.mpr (Or.inr (mem_restrict.mpr ⟨hzs, i, hi, b, rfl⟩))
      · intro hz
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hzR
        · exact h0in
        · obtain ⟨hzs, i, hi, b, rfl⟩ := mem_restrict.mp hzR
          exact hSup i hi b (ZFSet.pair_mem_prod.mp (hsF.1 hzs)).2 hzs
    rw [hrEq]
    exact h k hk h1

private theorem leftmostSet_exists_level {T : ZFSet.{u}} (hPr : rndIsPrunedTree T) (n : ℕ) :
    ∃ s ∈ leftmostSet T, dom s = zfNat.{u} n := by
  induction n with
  | zero =>
    refine ⟨∅, (mem_leftmostSet_iff hPr hPr.2.1).mpr fun k hk => ?_, by
      apply ZFSet.ext; intro a
      simp only [mem_dom, ZFSet.notMem_empty, exists_const, false_iff]
      exact ZFSet.notMem_empty a⟩
    obtain ⟨_, h⟩ := mem_dom.mp hk; exact (ZFSet.notMem_empty _ h).elim
  | succ n ih =>
    obtain ⟨s, hsL, hdom⟩ := ih
    have hsT : s ∈ T := ZFSet.sep_subset hsL
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hPr.1.1 hsT)
    have hres_lt : ∀ k ∈ dom s, ∀ b ∈ zfNat.{u} 2,
        restrict (insert (ZFSet.pair (dom s) b) s) k = restrict s k := by
      intro k hk b _
      apply ZFSet.ext; intro z
      rw [mem_restrict, mem_restrict]
      constructor
      · rintro ⟨hz, a, ha, c, rfl⟩
        rcases ZFSet.mem_insert_iff.mp hz with hEq | hzs
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          have hOrd : ZFSet.IsOrdinal (dom s) := hdom ▸ isOrdinal_zfNat n
          exact (ZFSet.mem_irrefl (dom s) (hOrd.isTransitive k hk ha)).elim
        · exact ⟨hzs, a, ha, c, rfl⟩
      · rintro ⟨hzs, a, ha, c, rfl⟩
        exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzs), a, ha, c, rfl⟩
    have hres_eq : ∀ b ∈ zfNat.{u} 2,
        restrict (insert (ZFSet.pair (dom s) b) s) (dom s) = s := by
      intro b _
      apply ZFSet.ext; intro z
      rw [mem_restrict]
      constructor
      · rintro ⟨hz, a, ha, c, rfl⟩
        rcases ZFSet.mem_insert_iff.mp hz with hEq | hzs
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          exact (ZFSet.mem_irrefl _ ha).elim
        · exact hzs
      · intro hzs
        obtain ⟨a, _, c, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hzs)
        exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzs), a, mem_dom.mpr ⟨c, hzs⟩, c, rfl⟩
    have hdom_ins : ∀ b ∈ zfNat.{u} 2,
        dom (insert (ZFSet.pair (dom s) b) s) = zfNat.{u} (n + 1) := by
      intro b _
      apply ZFSet.ext; intro a
      rw [mem_dom]
      constructor
      · rintro ⟨c, hc⟩
        rcases ZFSet.mem_insert_iff.mp hc with hEq | hcs
        · rw [(ZFSet.pair_inj.mp hEq).1, hdom]; exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_iff.mpr (Or.inr (hdom ▸ mem_dom.mpr ⟨c, hcs⟩))
      · intro ha
        rcases ZFSet.mem_insert_iff.mp ha with rfl | han
        · exact ⟨b, hdom ▸ ZFSet.mem_insert _ _⟩
        · obtain ⟨c, hac⟩ := mem_dom.mp (hdom.symm ▸ han)
          exact ⟨c, ZFSet.mem_insert_iff.mpr (Or.inr hac)⟩
    have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zero_mem_two
    by_cases h0 : insert (ZFSet.pair (dom s) ∅) s ∈ T
    · refine ⟨insert (ZFSet.pair (dom s) ∅) s, (mem_leftmostSet_iff hPr h0).mpr ?_, hdom_ins ∅ h02⟩
      intro k hk h1
      rw [hdom_ins ∅ h02] at hk
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hkn
      · rcases ZFSet.mem_insert_iff.mp h1 with hEq | h1s
        · exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp hEq).2.symm).elim
        · exact (ZFSet.mem_irrefl (dom s) (hdom ▸ mem_dom.mpr ⟨zfNat 1, h1s⟩)).elim
      · have hkdom : k ∈ dom s := hdom.symm ▸ hkn
        rcases ZFSet.mem_insert_iff.mp h1 with hEq | h1s
        · exact (ZFSet.mem_irrefl (dom s) ((ZFSet.pair_inj.mp hEq).1 ▸ hkdom)).elim
        · rw [hres_lt k hkdom ∅ h02]
          exact ((mem_leftmostSet_iff hPr hsT).mp hsL) k hkdom h1s
    · obtain ⟨b, hb2, hbT⟩ := hPr.2.2 s hsT
      rcases eq_zero_or_one_of_mem_two hb2 with rfl | rfl
      · exact (h0 hbT).elim
      · refine ⟨insert (ZFSet.pair (dom s) (zfNat.{u} 1)) s, (mem_leftmostSet_iff hPr hbT).mpr ?_,
          hdom_ins (zfNat 1) hb2⟩
        intro k hk h1
        rw [hdom_ins (zfNat 1) hb2] at hk
        rcases ZFSet.mem_insert_iff.mp hk with rfl | hkn
        · rw [← hdom, hres_eq (zfNat 1) hb2]
          exact h0
        · have hkdom : k ∈ dom s := hdom.symm ▸ hkn
          rcases ZFSet.mem_insert_iff.mp h1 with hEq | h1s
          · exact (ZFSet.mem_irrefl (dom s) ((ZFSet.pair_inj.mp hEq).1 ▸ hkdom)).elim
          · rw [hres_lt k hkdom (zfNat 1) hb2]
            exact ((mem_leftmostSet_iff hPr hsT).mp hsL) k hkdom h1s

private theorem leftmostSet_compat {T : ZFSet.{u}} (hPr : rndIsPrunedTree T)
    {s₁ s₂ : ZFSet.{u}} (hs₁L : s₁ ∈ leftmostSet T) (hs₂L : s₂ ∈ leftmostSet T) :
    ∀ k ∈ dom s₁, k ∈ dom s₂ → ∀ b₁ b₂, ZFSet.pair k b₁ ∈ s₁ → ZFSet.pair k b₂ ∈ s₂ → b₁ = b₂ := by
  have hs₁T : s₁ ∈ T := ZFSet.sep_subset hs₁L
  have hs₂T : s₂ ∈ T := ZFSet.sep_subset hs₂L
  obtain ⟨m₁, hm₁W, hs₁F⟩ := mem_finSeqs.mp (hPr.1.1 hs₁T)
  obtain ⟨m₂, hm₂W, hs₂F⟩ := mem_finSeqs.mp (hPr.1.1 hs₂T)
  have hdom₁ : dom s₁ = m₁ := dom_eq_of_isFunc hs₁F
  have hdom₂ : dom s₂ = m₂ := dom_eq_of_isFunc hs₂F
  intro k hk₁
  have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hm₁W (hdom₁ ▸ hk₁)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkW
  clear hkW
  revert hk₁
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hk₁ hk₂ b₁ b₂ hb₁ hb₂
    have hResEq : restrict s₁ (zfNat.{u} j) = restrict s₂ (zfNat.{u} j) := by
      apply ZFSet.ext; intro pr
      rw [mem_restrict, mem_restrict]
      constructor
      · rintro ⟨h1, a, ha, c, rfl⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) ha)
        have hi₁ : zfNat.{u} i ∈ dom s₁ :=
          hdom₁.symm ▸ (isOrdinal_of_omega hm₁W).isTransitive _ (hdom₁ ▸ hk₁) ha
        have hi₂ : zfNat.{u} i ∈ dom s₂ :=
          hdom₂.symm ▸ (isOrdinal_of_omega hm₂W).isTransitive _ (hdom₂ ▸ hk₂) ha
        obtain ⟨c', hic', _⟩ := hs₂F.2 (zfNat i) (hdom₂ ▸ hi₂)
        have hcc' := ih i (zfNat_mem_iff.mp ha) hi₁ hi₂ c c' h1 hic'
        exact ⟨hcc' ▸ hic', zfNat i, ha, c, rfl⟩
      · rintro ⟨h2, a, ha, c, rfl⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) ha)
        have hi₁ : zfNat.{u} i ∈ dom s₁ :=
          hdom₁.symm ▸ (isOrdinal_of_omega hm₁W).isTransitive _ (hdom₁ ▸ hk₁) ha
        have hi₂ : zfNat.{u} i ∈ dom s₂ :=
          hdom₂.symm ▸ (isOrdinal_of_omega hm₂W).isTransitive _ (hdom₂ ▸ hk₂) ha
        obtain ⟨c', hic', _⟩ := hs₁F.2 (zfNat i) (hdom₁ ▸ hi₁)
        have hcc' := ih i (zfNat_mem_iff.mp ha) hi₁ hi₂ c' c hic' h2
        exact ⟨hcc'.symm ▸ hic', zfNat i, ha, c, rfl⟩
    have hb₁2 := (ZFSet.pair_mem_prod.mp (hs₁F.1 hb₁)).2
    have hb₂2 := (ZFSet.pair_mem_prod.mp (hs₂F.1 hb₂)).2
    rcases eq_zero_or_one_of_mem_two hb₁2 with rfl | rfl <;>
      rcases eq_zero_or_one_of_mem_two hb₂2 with rfl | rfl
    · rfl
    · exfalso
      have hSub : zfNat.{u} (j + 1) ⊆ dom s₁ := fun a ha => by
        rcases ZFSet.mem_insert_iff.mp ha with rfl | haj
        · exact hk₁
        · exact hdom₁.symm ▸ (isOrdinal_of_omega hm₁W).isTransitive _ (hdom₁ ▸ hk₁) haj
      have hResT : restrict s₁ (zfNat.{u} (j + 1)) ∈ T :=
        hPr.1.2 s₁ hs₁T (zfNat (j + 1)) (zfNat_mem_omega (j + 1)) hSub
      have hResEq' : restrict s₁ (zfNat.{u} (j + 1)) =
          insert (ZFSet.pair (zfNat.{u} j) ∅) (restrict s₂ (zfNat.{u} j)) := by
        rw [← hResEq]; apply ZFSet.ext; intro pr
        rw [mem_restrict, ZFSet.mem_insert_iff, mem_restrict]
        constructor
        · rintro ⟨h1, a, ha, c, rfl⟩
          rcases ZFSet.mem_insert_iff.mp ha with rfl | haj
          · left; congr 1; exact (isFunction_of_isFunc hs₁F).2 (zfNat j) c ∅ h1 hb₁
          · exact Or.inr ⟨h1, a, haj, c, rfl⟩
        · rintro (rfl | ⟨h1, a, ha, c, rfl⟩)
          · exact ⟨hb₁, zfNat j, ZFSet.mem_insert _ _, ∅, rfl⟩
          · exact ⟨h1, a, ZFSet.mem_insert_iff.mpr (Or.inr ha), c, rfl⟩
      exact ((mem_leftmostSet_iff hPr hs₂T).mp hs₂L) (zfNat j) hk₂ hb₂ (hResEq' ▸ hResT)
    · exfalso
      have hSub : zfNat.{u} (j + 1) ⊆ dom s₂ := fun a ha => by
        rcases ZFSet.mem_insert_iff.mp ha with rfl | haj
        · exact hk₂
        · exact hdom₂.symm ▸ (isOrdinal_of_omega hm₂W).isTransitive _ (hdom₂ ▸ hk₂) haj
      have hResT : restrict s₂ (zfNat.{u} (j + 1)) ∈ T :=
        hPr.1.2 s₂ hs₂T (zfNat (j + 1)) (zfNat_mem_omega (j + 1)) hSub
      have hResEq' : restrict s₂ (zfNat.{u} (j + 1)) =
          insert (ZFSet.pair (zfNat.{u} j) ∅) (restrict s₁ (zfNat.{u} j)) := by
        rw [hResEq]; apply ZFSet.ext; intro pr
        rw [mem_restrict, ZFSet.mem_insert_iff, mem_restrict]
        constructor
        · rintro ⟨h2, a, ha, c, rfl⟩
          rcases ZFSet.mem_insert_iff.mp ha with rfl | haj
          · left; congr 1; exact (isFunction_of_isFunc hs₂F).2 (zfNat j) c ∅ h2 hb₂
          · exact Or.inr ⟨h2, a, haj, c, rfl⟩
        · rintro (rfl | ⟨h2, a, ha, c, rfl⟩)
          · exact ⟨hb₂, zfNat j, ZFSet.mem_insert _ _, ∅, rfl⟩
          · exact ⟨h2, a, ZFSet.mem_insert_iff.mpr (Or.inr ha), c, rfl⟩
      exact ((mem_leftmostSet_iff hPr hs₁T).mp hs₁L) (zfNat j) hk₁ hb₁ (hResEq' ▸ hResT)
    · rfl

/-- Every pruned binary tree `T` has a branch `x ∈ cantorRealsIn M` (leftmost branch). -/
theorem exists_branch_of_rndIsPrunedTree {T : ZFSet.{u}} (hTM : T ∈ M) (hPr : rndIsPrunedTree T) :
    ∃ x ∈ cantorRealsIn M, InTreeBody x T := by
  let x := ZFSet.sUnion (leftmostSet T)
  have hxM : x ∈ M := TransitiveModel.sUnion_mem (leftmostSet_mem hTM)
  have hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x := by
    refine ⟨fun pr hpr => ?_, fun k hkW => ?_⟩
    · obtain ⟨s, hsL, hprs⟩ := ZFSet.mem_sUnion.mp hpr
      obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp (hPr.1.1 (ZFSet.sep_subset hsL))
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hmW ha, hb⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
      obtain ⟨s, hsL, hdom⟩ := leftmostSet_exists_level hPr (n + 1)
      have hnDom : zfNat.{u} n ∈ dom s := hdom.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self n)
      obtain ⟨b, hnb⟩ := mem_dom.mp hnDom
      refine ⟨b, ZFSet.mem_sUnion.mpr ⟨s, hsL, hnb⟩, fun b' hb' => ?_⟩
      obtain ⟨s', hs'L, hnb'⟩ := ZFSet.mem_sUnion.mp hb'
      exact leftmostSet_compat hPr hs'L hsL (zfNat n) (mem_dom.mpr ⟨b', hnb'⟩) hnDom b' b hnb' hnb
  refine ⟨x, mem_cantorRealsIn.mpr ⟨hxM, hxF⟩, (inTreeBody_iff_restrict hxF).mpr fun n => ?_⟩
  obtain ⟨s, hsL, hdom⟩ := leftmostSet_exists_level hPr n
  have hsEq : restrict x (zfNat.{u} n) = s := by
    have hsub : s ⊆ x := fun pr hpr => ZFSet.mem_sUnion.mpr ⟨s, hsL, hpr⟩
    rw [← hdom]
    exact (eq_restrict_of_subset_cantor hxF (hPr.1.1 (ZFSet.sep_subset hsL)) hsub).symm
  rw [hsEq]
  exact ZFSet.sep_subset hsL

end InternalDefinitions

end TopologyByExample.Forcing
