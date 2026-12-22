/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.DominatingNumberBase
public import TopologyByExample.Forcing.Examples.ModelProfiles
public import TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import all TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.Examples.RandomModel

/-!
# Internal Cichoń Diagram and Luzin/Sierpiński Foundations

This module develops the internal `ZFSet` theory of Cichoń's diagram on Cantor space `2^ω`
(`cantorRealsIn M`) together with Luzin sets, Sierpiński sets, and their ZFC implications:

* **Internal definitions on Cantor space `2^ω`:**
  - `cantorRealsIn M`: the set of functions `ω → 2` in `M`.
  - `IsNowhereDenseTree T`, `InTreeBody x T`: closed nowhere-dense sets in `2^ω`.
  - `MeagreCoveringEqAleph1In M` (`cov(ℳ) = ℵ₁`), `MeagreUniformityEqAleph1In M` (`non(ℳ) = ℵ₁`).
  - `ExistsLuzinSetIn M`: uncountable subset of `2^ω` meeting every nowhere-dense tree countably.
  - `IsNullCodeIn M c`, `InNullCode x c`, `ExistsSierpinskiSetIn M`: `G_δ` null codes via
    pruned trees of measure `≥ 1 - 1/(k + 1)` and Sierpiński sets in `2^ω`.
* **ZFC implications inside any `[TransitiveModel M]`:**
  - `dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In` (`cov(ℳ) ≤ 𝔡`).
  - `meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In` (`𝔟 ≤ non(ℳ)`).
  - `existsLuzinSetIn_implies_meagreUniformityEqAleph1In` (Luzin `→ non(ℳ) = ℵ₁`).
  - `martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In` (`MA(ℵ₁) → cov(ℳ) > ℵ₁`).

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Part 1: Internal Cantor-Space Definitions -/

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
  open Classical in
  Finset.univ.filter fun f =>
    ZFSet.sep (fun pr => ∃ i : Fin n,
      pr = ZFSet.pair (zfNat.{u} i.val) (if f i then zfNat.{u} 1 else ∅))
      (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) ∈ T

/-- A `G_δ` null code in `2^ω` inside `M`: a sequence `c : ω → 𝒫(2^{<ω})` of pruned binary trees
with level-`n` density at least `k / (k + 1) = 1 - 1 / (k + 1)` for all `k, n : ℕ`, coding the
null set `2^ω \ ⋃_k [c k]`. -/
def IsNullCodeIn (M : Set ZFSet.{u}) [TransitiveModel M] (c : ZFSet.{u}) : Prop :=
  c ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}) ∧
    ∀ k : ℕ, rndIsPrunedTree (apply c (zfNat.{u} k)) ∧
      ∀ n : ℕ, k * 2 ^ n ≤ (k + 1) * (cantorLevelSet (apply c (zfNat.{u} k)) n).card

/-- Membership in the `G_δ` null set coded by `c`: `x` misses every closed tree `[c k]`. -/
def InNullCode (x c : ZFSet.{u}) : Prop :=
  ∀ k : ℕ, ¬ InTreeBody x (apply c (zfNat.{u} k))

/-- Existence of a Sierpiński set in `2^ω` inside `M`: an uncountable subset of `2^ω` meeting
every `G_δ` null set in a countable set. -/
def ExistsSierpinskiSetIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ S ∈ M, ¬ IsCountableIn M S ∧ S ⊆ cantorRealsIn M ∧
    ∀ c ∈ M, IsNullCodeIn M c →
      IsCountableIn M (ZFSet.sep (fun x => InNullCode x c) S)

/-! ### Basic `cantorRealsIn` and `InTreeBody` helpers -/

theorem mem_cantorRealsIn {x : ZFSet.{u}} :
    x ∈ cantorRealsIn M ↔ x ∈ M ∧ ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x :=
  TransitiveModel.mem_funsIn TransitiveModel.omega_mem
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

/-- Helper: every element of `ω` is an ordinal. -/
private theorem isOrdinal_of_omega {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
    ZFSet.IsOrdinal m := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  exact isOrdinal_zfNat n

/-- Helper: `a ≤ b → zfNat a ⊆ zfNat b`. -/
private theorem zfNat_subset_of_le {a b : ℕ} (h : a ≤ b) : zfNat.{u} a ⊆ zfNat.{u} b := by
  intro x hx
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hx)
  exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hx) h)

/-- Helper: `zfNat 0 ≠ zfNat 1`. -/
private theorem zfNat_zero_ne_one : zfNat.{u} 0 ≠ zfNat.{u} 1 := by
  change (∅ : ZFSet.{u}) ≠ insert ∅ ∅
  intro h
  have h1 : (∅ : ZFSet.{u}) ∈ insert (∅ : ZFSet.{u}) ∅ := ZFSet.mem_insert ∅ ∅
  rw [← h] at h1
  exact ZFSet.notMem_empty ∅ h1

/-- Helper: `∅ ∈ zfNat 2`. -/
private theorem zero_mem_two : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 :=
  (zfNat_mem_iff (m := 0) (n := 2)).mpr (by omega)

/-- Helper: every `b ∈ zfNat 2` is either `∅` or `zfNat 1`. -/
private theorem eq_zero_or_one_of_mem_two {b : ZFSet.{u}} (hb : b ∈ zfNat.{u} 2) :
    b = ∅ ∨ b = zfNat.{u} 1 := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)
  have hk := zfNat_mem_iff.mp hb
  rcases k with _ | _ | k
  · exact Or.inl rfl
  · exact Or.inr rfl
  · omega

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

/-- For a prefix-closed tree `T`, `InTreeBody x T` is equivalent to `restrict x (zfNat n) ∈ T`
for all `n : ℕ`. -/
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

/-- Cantor space `2^ω` has the same cardinality as `𝒫(ω)` inside `M` (bijection via indicator
functions). -/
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
            zfNat_zero_ne_one (huniq (zfNat 0) h ▸ (huniq (zfNat 1) h1).symm)⟩
        · rintro (⟨h, _⟩ | ⟨_, hnot⟩)
          · exact (zfNat_zero_ne_one h).elim
          · rcases eq_zero_or_one_of_mem_two hc2 with h0 | h1
            · exact h0 ▸ hnc
            · exact (hnot (h1 ▸ hnc)).elim
      · constructor
        · intro h; exact Or.inl ⟨rfl, h⟩
        · rintro (⟨_, h⟩ | ⟨h, _⟩)
          · exact h
          · exact (zfNat_zero_ne_one h.symm).elim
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

/-- Helper: extending any `s ∈ rndBinSeqs` with `0` or `1` gives an element of `rndBinSeqs`. -/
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
        · exact (zfNat_zero_ne_one (ZFSet.pair_inj.mp hEq).2.symm).elim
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

/-! ## Part 2: ZFC Implications on Cichoń's Diagram, Luzin Sets, and Sierpiński Sets -/

section ZFCImplications

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Zero-tail nowhere-dense tree `zeroTailTree m`: finite binary sequences with no `1` at or
after `m`. -/
private def zeroTailTree (m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) rndBinSeqs.{u}

private theorem zeroTailTree_mem {m : ZFSet.{u}} (hmW : m ∈ ZFSet.omega.{u}) :
    zeroTailTree m ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hmM : m ∈ M := TransitiveModel.trans hW hmW
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ j ∈ dom (ρ 0), ρ 1 ⊆ j → ZFSet.pair j (ρ 2) ∉ ρ 0) :=
    PureDelta0.ball_dom 0 ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 3 1).not)
  have hD1 := hRaw.toDefinable1 (M := M) [m, zfNat.{u} 1] (by simp [hmM, h1M])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) rndBinSeqs_mem

/-- Extend `s ∈ rndBinSeqs` by constant bit `b ∈ 2` up to length `L : ℕ`. -/
private theorem extend_const_mem_rndBinSeqs {s b : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u})
    (hb : b ∈ zfNat.{u} 2) (L : ℕ) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ zfNat.{u} L ⊆ dom t ∧
      ∀ j ∈ dom t, j ∉ dom s → ZFSet.pair j b ∈ t := by
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨mN, rfl⟩ := mem_omega_iff.mp hmW
  have hdom : dom s = zfNat.{u} mN := dom_eq_of_isFunc hsF
  induction L with
  | zero =>
    exact ⟨s, hs, fun _ h => h, fun z hz => (ZFSet.notMem_empty z hz).elim,
      fun _ hj hnot => (hnot hj).elim⟩
  | succ L ih =>
    obtain ⟨t, htB, hst, hLt, hFill⟩ := ih
    obtain ⟨k, hkW, htF⟩ := mem_finSeqs.mp htB
    obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hkW
    have hdomt : dom t = zfNat.{u} kN := dom_eq_of_isFunc htF
    by_cases hle : L < kN
    · refine ⟨t, htB, hst, hdomt.symm ▸ zfNat_subset_of_le (Nat.succ_le_of_lt hle), hFill⟩
    · have hkL : kN = L := by
        have hLk : L ≤ kN := by
          by_contra hlt
          push Not at hlt
          have hmem : zfNat.{u} kN ∈ dom t := hLt (zfNat_mem_iff.mpr hlt)
          rw [hdomt] at hmem
          exact ZFSet.mem_irrefl (zfNat kN) hmem
        omega
      subst hkL
      let t' := insert (ZFSet.pair (dom t) b) t
      have ht'B : t' ∈ rndBinSeqs.{u} := extend_mem_rndBinSeqs htB hb
      have hdomt' : dom t' = zfNat.{u} (kN + 1) := by
        apply ZFSet.ext; intro a
        rw [mem_dom]
        constructor
        · rintro ⟨c, hc⟩
          rcases ZFSet.mem_insert_iff.mp hc with hEq | hct
          · rw [(ZFSet.pair_inj.mp hEq).1, hdomt]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_iff.mpr (Or.inr (hdomt ▸ mem_dom.mpr ⟨c, hct⟩))
        · intro ha
          rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
          · exact ⟨b, hdomt ▸ ZFSet.mem_insert _ _⟩
          · obtain ⟨c, hac⟩ := mem_dom.mp (hdomt.symm ▸ hak)
            exact ⟨c, ZFSet.mem_insert_iff.mpr (Or.inr hac)⟩
      refine ⟨t', ht'B, fun z hz => ZFSet.mem_insert_iff.mpr (Or.inr (hst hz)),
        hdomt' ▸ fun _ h => h, ?_⟩
      intro j hj hjnots
      rw [hdomt'] at hj
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hjk
      · exact hdomt ▸ ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_iff.mpr (Or.inr (hFill j (hdomt.symm ▸ hjk) hjnots))

private theorem zeroTailTree_isNowhereDense {m : ZFSet.{u}} (hmW : m ∈ ZFSet.omega.{u}) :
    IsNowhereDenseTree (zeroTailTree m) := by
  refine ⟨ZFSet.sep_subset, fun s hsB => ?_⟩
  obtain ⟨mN, rfl⟩ := mem_omega_iff.mp hmW
  obtain ⟨k, hkW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hkW
  have hdom : dom s = zfNat.{u} kN := dom_eq_of_isFunc hsF
  let L := max mN kN + 1
  obtain ⟨t, htB, hst, hLt, hFill⟩ :=
    extend_const_mem_rndBinSeqs hsB (zfNat_mem_iff.mpr (by omega) : zfNat.{u} 1 ∈ zfNat.{u} 2) L
  refine ⟨t, htB, hst, fun htZ => ?_⟩
  have hjDom : zfNat.{u} (max mN kN) ∈ dom t := hLt (zfNat_mem_iff.mpr (Nat.lt_succ_self _))
  have hjNotS : zfNat.{u} (max mN kN) ∉ dom s := by
    rw [hdom]; intro h; exact absurd (zfNat_mem_iff.mp h) (by omega)
  have hjSub : zfNat.{u} mN ⊆ zfNat.{u} (max mN kN) := zfNat_subset_of_le (le_max_left mN kN)
  exact (ZFSet.mem_sep.mp htZ).2 _ hjDom hjSub (hFill _ hjDom hjNotS)

/-- Next-one gap tree for a function `f ∈ omegaFunsIn M` and threshold `N ∈ ω`:
`s ∈ nextOneTree f N` iff for all `n ≥ N` and `k = f(n)`, if `k ∈ dom s` and `n ⊆ k`, then
some `j ∈ dom s` with `n ⊆ j ⊆ k` has `(j, 1) ∈ s`. -/
private def nextOneTree (f N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ n ∈ ZFSet.omega.{u}, N ⊆ n →
    ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
      ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) rndBinSeqs.{u}

private theorem nextOneTree_mem {f N : ZFSet.{u}} (hfM : f ∈ M) (hNW : N ∈ ZFSet.omega.{u}) :
    nextOneTree f N ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hNM : N ∈ M := TransitiveModel.trans hW hNW
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 1, ρ 2 ⊆ n → ∀ k ∈ dom (ρ 0), ZFSet.pair n k ∈ ρ 3 →
        ∃ j ∈ dom (ρ 0), n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 4) ∈ ρ 0) :=
    PureDelta0.ball 1 ((PureDelta0.subset 3 0).imp
      (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 5).imp
        (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
          (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
            (PureDelta0.pair_mem 0 7 3)))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, N, f, zfNat.{u} 1]
    (by simp [hW, hNM, hfM, h1M])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) rndBinSeqs_mem

private theorem nextOneTree_isNowhereDense {f N : ZFSet.{u}}
    (hf : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f) (hNW : N ∈ ZFSet.omega.{u}) :
    IsNowhereDenseTree (nextOneTree f N) := by
  refine ⟨ZFSet.sep_subset, fun s hsB => ?_⟩
  obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hNW
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨mN, rfl⟩ := mem_omega_iff.mp hmW
  have hdom : dom s = zfNat.{u} mN := dom_eq_of_isFunc hsF
  let n := max n₀ mN
  obtain ⟨k, hnk, _⟩ := hf.2 (zfNat n) (zfNat_mem_omega n)
  have hkW := (ZFSet.pair_mem_prod.mp (hf.1 hnk)).2
  obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hkW
  let L := max (kN + 1) (mN + 1)
  obtain ⟨t, htB, hst, hLt, hFill⟩ :=
    extend_const_mem_rndBinSeqs hsB zero_mem_two L
  obtain ⟨_, _, htF⟩ := mem_finSeqs.mp htB
  refine ⟨t, htB, hst, fun htN => ?_⟩
  have hnSub : zfNat.{u} n₀ ⊆ zfNat.{u} n := zfNat_subset_of_le (le_max_left n₀ mN)
  have hkDom : zfNat.{u} kN ∈ dom t :=
    hLt (zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (Nat.lt_succ_self kN) (le_max_left _ _)))
  obtain ⟨j, hjDom, hnj, _, hj1⟩ := (ZFSet.mem_sep.mp htN).2 (zfNat n) (zfNat_mem_omega n)
    hnSub (zfNat kN) hkDom hnk
  have hjNotS : j ∉ dom s := by
    rw [hdom]; intro hjm
    obtain ⟨jN, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega mN) hjm)
    have h1 := hnj (zfNat_mem_iff.mpr
      (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hjm) (le_max_right n₀ mN)))
    exact ZFSet.mem_irrefl (zfNat jN) h1
  have hj0 : ZFSet.pair j ∅ ∈ t := hFill j hjDom hjNotS
  have heq : (∅ : ZFSet.{u}) = zfNat.{u} 1 := (isFunction_of_isFunc htF).2 j ∅ (zfNat 1) hj0 hj1
  exact zfNat_zero_ne_one heq

/-- Helper: construct the function `Φ : X → ω^ω` sending each `x ∈ X` to its next-one gap
function (`g(n)` = least `j ≥ n` with `x(j) = 1`, or `0` if none). -/
private theorem exists_nextOne_map {X : ZFSet.{u}} (hXM : X ∈ M) :
    ∃ Φ ∈ M, ZFSet.IsFunc X (omegaFunsIn M) Φ ∧
      ∀ x ∈ X, ∀ g ∈ omegaFunsIn M, ZFSet.pair x g ∈ Φ →
        ∀ n ∈ ZFSet.omega.{u},
          ((∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x) →
            ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair n j ∈ g ∧ n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x ∧
              ∀ i ∈ j, n ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ x) ∧
          ((∀ j ∈ ZFSet.omega.{u}, n ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ x) →
            ZFSet.pair n ∅ ∈ g) := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let Φ := ZFSet.sep (fun pr => ∃ x ∈ X, ∃ g ∈ omegaFunsIn M, pr = ZFSet.pair x g ∧
      ∀ n ∈ ZFSet.omega.{u},
        ((∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x) →
          ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair n j ∈ g ∧ n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x ∧
            ∀ i ∈ j, n ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ x) ∧
        ((∀ j ∈ ZFSet.omega.{u}, n ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ x) →
          ZFSet.pair n ∅ ∈ g)) (ZFSet.prod X (omegaFunsIn M))
  have hΦM : Φ ∈ M := by
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair x g ∧
          ∀ n ∈ ρ 3,
            ((∃ j ∈ ρ 3, n ⊆ j ∧ ZFSet.pair j (ρ 4) ∈ x) →
              ∃ j ∈ ρ 3, ZFSet.pair n j ∈ g ∧ n ⊆ j ∧ ZFSet.pair j (ρ 4) ∈ x ∧
                ∀ i ∈ j, n ⊆ i → ZFSet.pair i (ρ 4) ∉ x) ∧
            ((∀ j ∈ ρ 3, n ⊆ j → ZFSet.pair j (ρ 4) ∉ x) → ZFSet.pair n (ρ 5) ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5
          (((PureDelta0.bex 6 ((PureDelta0.subset 1 0).and (PureDelta0.pair_mem 0 8 3))).imp
            (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 2).and ((PureDelta0.subset 1 0).and
              ((PureDelta0.pair_mem 0 8 3).and
                (PureDelta0.ball 0
                  ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 9 4).not))))))).and
           ((PureDelta0.ball 6 ((PureDelta0.subset 1 0).imp (PureDelta0.pair_mem 0 8 3).not)).imp
             (PureDelta0.pair_mem 0 8 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [X, omegaFunsIn M, ZFSet.omega.{u}, zfNat.{u} 1, ∅]
      (by simp [hXM, omegaFunsIn_mem, hW, h1M, h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hXM omegaFunsIn_mem)
  have hΦFunc : ZFSet.IsFunc X (omegaFunsIn M) Φ := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    have hxM := TransitiveModel.trans hXM hx
    let gx := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        pr = ZFSet.pair n j ∧
        ((n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x ∧
            ∀ i ∈ j, n ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ x) ∨
         (j = ∅ ∧ ∀ i ∈ ZFSet.omega.{u}, n ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ x)))
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hgxM : gx ∈ M := by
      have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ j ∈ ρ 1, ρ 0 = ZFSet.pair n j ∧
            ((n ⊆ j ∧ ZFSet.pair j (ρ 2) ∈ ρ 3 ∧ ∀ i ∈ j, n ⊆ i → ZFSet.pair i (ρ 2) ∉ ρ 3) ∨
             (j = ρ 4 ∧ ∀ i ∈ ρ 1, n ⊆ i → ZFSet.pair i (ρ 2) ∉ ρ 3))) :=
        PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.subset 1 0).and ((PureDelta0.pair_mem 0 4 5).and
              (PureDelta0.ball 0 ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 5 6).not)))).or
           ((PureDelta0.eq 0 6).and
              (PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 5 6).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, zfNat.{u} 1, x, ∅]
        (by simp [hW, h1M, hxM, h0M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW hW)
    have hgxF : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} gx := by
      refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
      by_cases hEx : ∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x
      · obtain ⟨j₀, hj₀W, hnj₀, hj₀1⟩ := hEx
        obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
        obtain ⟨jN, rfl⟩ := mem_omega_iff.mp hj₀W
        have hExNat : ∃ d : ℕ, nN ≤ d ∧ ZFSet.pair (zfNat.{u} d) (zfNat.{u} 1) ∈ x :=
          ⟨jN, by by_contra hlt; push Not at hlt
                  exact ZFSet.mem_irrefl _ (hnj₀ (zfNat_mem_iff.mpr hlt)), hj₀1⟩
        let d := Nat.find hExNat
        have hdSpec := Nat.find_spec hExNat
        have hnd : zfNat.{u} nN ⊆ zfNat.{u} d := zfNat_subset_of_le hdSpec.1
        refine ⟨zfNat d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega d⟩,
          zfNat nN, hnW, zfNat d, zfNat_mem_omega d, rfl,
          Or.inl ⟨hnd, hdSpec.2, fun i hi hni hi1 => ?_⟩⟩, fun j' hj' => ?_⟩
        · obtain ⟨iN, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega d) hi)
          have hniN : nN ≤ iN := by
            by_contra hlt; push Not at hlt
            exact ZFSet.mem_irrefl _ (hni (zfNat_mem_iff.mpr hlt))
          exact Nat.find_min hExNat (zfNat_mem_iff.mp hi) ⟨hniN, hi1⟩
        · obtain ⟨_, _, _, _, hj'W, hEq, (⟨hnj', hj'1, hMin'⟩ | ⟨_, hNone⟩)⟩ := ZFSet.mem_sep.mp hj'
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hj'W)
                (isOrdinal_zfNat d) with hlt | heq | hgt
            · obtain ⟨iN, rfl⟩ := mem_omega_iff.mp hj'W
              have hniN : nN ≤ iN := by
                by_contra h; push Not at h
                exact ZFSet.mem_irrefl _ (hnj' (zfNat_mem_iff.mpr h))
              exact (Nat.find_min hExNat (zfNat_mem_iff.mp hlt) ⟨hniN, hj'1⟩).elim
            · exact heq
            · exact (hMin' (zfNat d) hgt hnd hdSpec.2).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
            exact (hNone (zfNat d) (zfNat_mem_omega d) hnd hdSpec.2).elim
      · push Not at hEx
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.omega_zero⟩,
          n, hnW, ∅, ZFSet.omega_zero, rfl, Or.inr ⟨rfl, hEx⟩⟩, fun j' hj' => ?_⟩
        obtain ⟨_, _, _, _, hj'W, hEq, (⟨hnj', hj'1, _⟩ | ⟨rfl, _⟩)⟩ := ZFSet.mem_sep.mp hj'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact (hEx j' hj'W hnj' hj'1).elim
        · exact (ZFSet.pair_inj.mp hEq).2
    have hgxMem : gx ∈ omegaFunsIn M := mem_omegaFunsIn.mpr ⟨hgxM, hgxF⟩
    refine ⟨gx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hgxMem⟩, x, hx, gx, hgxMem, rfl,
      fun n hnW => ⟨fun hEx => ?_, fun hNone => ?_⟩⟩, fun g' hg' => ?_⟩
    · obtain ⟨j, hnj, _⟩ := hgxF.2 n hnW
      obtain ⟨_, _, _, _, hjW, hEq, (⟨hnjSub, hj1, hMin⟩ | ⟨_, hNone⟩)⟩ := ZFSet.mem_sep.mp hnj
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨j, hjW, hnj, hnjSub, hj1, hMin⟩
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨j₀, hj₀W, hnj₀, hj₀1⟩ := hEx
        exact (hNone j₀ hj₀W hnj₀ hj₀1).elim
    · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.omega_zero⟩,
        n, hnW, ∅, ZFSet.omega_zero, rfl, Or.inr ⟨rfl, hNone⟩⟩
    · obtain ⟨_, _, _, _, hg'O, hEq, hCond⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hg'F := (mem_omegaFunsIn.mp hg'O).2
      apply ZFSet.ext; intro pr
      constructor
      · intro hpr
        obtain ⟨n, hnW, j, _, rfl⟩ := ZFSet.mem_prod.mp (hg'F.1 hpr)
        by_cases hEx : ∃ k ∈ ZFSet.omega.{u}, n ⊆ k ∧ ZFSet.pair k (zfNat.{u} 1) ∈ x
        · obtain ⟨j₁, hj₁W, hnj₁, hnj₁Sub, hj₁1, hMin₁⟩ := (hCond n hnW).1 hEx
          have hjEq : j = j₁ := (isFunction_of_isFunc hg'F).2 n j j₁ hpr hnj₁
          subst hjEq
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hj₁W⟩, n, hnW, j, hj₁W, rfl,
            Or.inl ⟨hnj₁Sub, hj₁1, hMin₁⟩⟩
        · push Not at hEx
          have hn0 := (hCond n hnW).2 hEx
          have hjEq : j = ∅ := (isFunction_of_isFunc hg'F).2 n j ∅ hpr hn0
          subst hjEq
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.omega_zero⟩,
            n, hnW, ∅, ZFSet.omega_zero, rfl, Or.inr ⟨rfl, hEx⟩⟩
      · intro hpr
        obtain ⟨n, hnW, j, _, rfl⟩ := ZFSet.mem_prod.mp (hgxF.1 hpr)
        obtain ⟨_, _, _, _, hjW, hEq, (⟨hnjSub, hj1, hMin⟩ | ⟨rfl, hNone⟩)⟩ := ZFSet.mem_sep.mp hpr
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          obtain ⟨j₁, hj₁W, hnj₁, hnj₁Sub, hj₁1, hMin₁⟩ :=
            (hCond n hnW).1 ⟨j, hjW, hnjSub, hj1⟩
          have hjEq : j = j₁ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
                (isOrdinal_of_omega hj₁W) with hlt | heq | hgt
            · exact (hMin₁ j hlt hnjSub hj1).elim
            · exact heq
            · exact (hMin j₁ hgt hnj₁Sub hj₁1).elim
          exact hjEq ▸ hnj₁
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact (hCond n hnW).2 hNone
  refine ⟨Φ, hΦM, hΦFunc, fun x _ g _ hxg => ?_⟩
  obtain ⟨_, x', _, g', _, hEq, hCond⟩ := ZFSet.mem_sep.mp hxg
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact hCond

/-- Countable family of all zero-tail nowhere-dense trees `{zeroTailTree m | m ∈ ω}` inside `M`. -/
private theorem exists_zeroTailFamily :
    ∃ ℱ₀ ∈ M, IsCountableIn M ℱ₀ ∧
      ∀ T, T ∈ ℱ₀ ↔ ∃ m ∈ ZFSet.omega.{u}, T = zeroTailTree m := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let ℱ₀ := ZFSet.sep (fun T => ∃ m ∈ ZFSet.omega.{u},
      (∀ s ∈ T, ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) ∧
      (∀ s ∈ rndBinSeqs.{u}, (∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) → s ∈ T)) PowB
  have hℱ₀M : ℱ₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1,
          (∀ s ∈ ρ 0, ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (ρ 2) ∉ s) ∧
          (∀ s ∈ ρ 3, (∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (ρ 2) ∉ s) → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.ball_dom 0
        ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 5 1).not))).and
        (PureDelta0.ball 4 ((PureDelta0.ball_dom 0
          ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 5 1).not)).imp
          (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, zfNat.{u} 1, rndBinSeqs.{u}]
      (by simp [hW, h1M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowB
  have hMemℱ₀ : ∀ T, T ∈ ℱ₀ ↔ ∃ m ∈ ZFSet.omega.{u}, T = zeroTailTree m := by
    intro T; constructor
    · intro hT
      obtain ⟨hTPow, m, hmW, h1, h2⟩ := ZFSet.mem_sep.mp hT
      have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTPow).2
      refine ⟨m, hmW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨m, hmW, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr
        ⟨zeroTailTree_mem hmW, ZFSet.sep_subset⟩, m, hmW,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hℱ₀Cnt : IsCountableIn M ℱ₀ := by
    let sur := ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, ∃ T ∈ ℱ₀, pr = ZFSet.pair m T ∧
        (∀ s ∈ T, ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) ∧
        (∀ s ∈ rndBinSeqs.{u}, (∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) → s ∈ T))
      (ZFSet.prod ZFSet.omega.{u} ℱ₀)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ m ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair m T ∧
            (∀ s ∈ T, ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (ρ 3) ∉ s) ∧
            (∀ s ∈ ρ 4, (∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (ρ 3) ∉ s) → s ∈ T)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.ball_dom 0
            ((PureDelta0.subset 3 0).imp (PureDelta0.pair_mem 0 7 1).not))).and
           (PureDelta0.ball 6 ((PureDelta0.ball_dom 0
            ((PureDelta0.subset 3 0).imp (PureDelta0.pair_mem 0 7 1).not)).imp
            (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ℱ₀, zfNat.{u} 1, rndBinSeqs.{u}]
        (by simp [hW, hℱ₀M, h1M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW hℱ₀M)
    refine isCountableIn_of_hasSurjectionIn hℱ₀M hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun m hmW => ?_⟩, fun T hT => ?_⟩ isCountableIn_omega
    · refine ⟨zeroTailTree m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hmW, (hMemℱ₀ _).mpr ⟨m, hmW, rfl⟩⟩, m, hmW, _, (hMemℱ₀ _).mpr ⟨m, hmW, rfl⟩, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩,
        fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, hT'F, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hT'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hT'F).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hT'Sub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨m, hmW, rfl⟩ := (hMemℱ₀ T).mp hT
      exact ⟨m, hmW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hT⟩, m, hmW, _, hT, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩⟩
  exact ⟨ℱ₀, hℱ₀M, hℱ₀Cnt, hMemℱ₀⟩

/-- **ZFC implication (`cov(ℳ) ≤ 𝔡`)**: `DominatingNumberEqAleph1In M` implies
`MeagreCoveringEqAleph1In M`. -/
theorem dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
    (hD : DominatingNumberEqAleph1In M) : MeagreCoveringEqAleph1In M := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩ := hD
  obtain ⟨ℱ₀, hℱ₀M, hℱ₀Cnt, hMemℱ₀⟩ := exists_zeroTailFamily (M := M)
  have hℱ₀Inj : HasInjectionIn M ℱ₀ (aleph1In M) :=
    hasInjectionIn_trans hℱ₀M hW hω1M hℱ₀Cnt (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  -- Family 2: `{nextOneTree f N | (f, N) ∈ 𝒟 × ω}`, size `≤ ℵ₁`.
  let ℱ₁ := ZFSet.sep (fun T => ∃ f ∈ 𝒟, ∃ N ∈ ZFSet.omega.{u},
      (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
        ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) ∧
      (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
        ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) → s ∈ T)) PowB
  have hℱ₁M : ℱ₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ N ∈ ρ 2,
          (∀ s ∈ ρ 0, ∀ n ∈ ρ 2, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
            ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 3) ∈ s) ∧
          (∀ s ∈ ρ 4, (∀ n ∈ ρ 2, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
            ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 3) ∈ s) → s ∈ ρ 0)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.ball 2 (PureDelta0.ball 5 ((PureDelta0.subset 2 0).imp
          (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 4).imp
            (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
              (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                (PureDelta0.pair_mem 0 9 3))))))))).and
         (PureDelta0.ball 6 ((PureDelta0.ball 5 ((PureDelta0.subset 2 0).imp
          (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 4).imp
            (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
              (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                (PureDelta0.pair_mem 0 9 3)))))))).imp (PureDelta0.mem 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [𝒟, ZFSet.omega.{u}, zfNat.{u} 1, rndBinSeqs.{u}]
      (by simp [h𝒟M, hW, h1M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowB
  have hMemℱ₁ : ∀ T, T ∈ ℱ₁ ↔ ∃ f ∈ 𝒟, ∃ N ∈ ZFSet.omega.{u}, T = nextOneTree f N := by
    intro T; constructor
    · intro hT
      obtain ⟨hTPow, f, hf𝒟, N, hNW, h1, h2⟩ := ZFSet.mem_sep.mp hT
      have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTPow).2
      refine ⟨f, hf𝒟, N, hNW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨f, hf𝒟, N, hNW, rfl⟩
      have hfM := TransitiveModel.trans h𝒟M hf𝒟
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr
        ⟨nextOneTree_mem hfM hNW, ZFSet.sep_subset⟩, f, hf𝒟, N, hNW,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hℱ₁Inj : HasInjectionIn M ℱ₁ (aleph1In M) := by
    let Dom := ZFSet.prod 𝒟 ZFSet.omega.{u}
    have hDomM : Dom ∈ M := TransitiveModel.prod_mem h𝒟M hW
    let sur := ZFSet.sep (fun pr => ∃ f ∈ 𝒟, ∃ N ∈ ZFSet.omega.{u}, ∃ T ∈ ℱ₁,
        pr = ZFSet.pair (ZFSet.pair f N) T ∧
        (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
          ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) ∧
        (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
          ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) → s ∈ T))
      (ZFSet.prod Dom ℱ₁)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ f ∈ ρ 1, ∃ N ∈ ρ 2, ∃ T ∈ ρ 3,
            (∃ p ∈ ρ 4, p = ZFSet.pair f N ∧ ρ 0 = ZFSet.pair p T) ∧
            (∀ s ∈ T, ∀ n ∈ ρ 2, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
              ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 5) ∈ s) ∧
            (∀ s ∈ ρ 6, (∀ n ∈ ρ 2, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
              ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 5) ∈ s) → s ∈ T)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.bex 7 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
           ((PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.subset 3 0).imp
             (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 5).imp
               (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
                 (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                   (PureDelta0.pair_mem 0 12 3))))))))).and
            (PureDelta0.ball 9 ((PureDelta0.ball 6 ((PureDelta0.subset 3 0).imp
             (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 5).imp
               (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
                 (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                   (PureDelta0.pair_mem 0 12 3)))))))).imp (PureDelta0.mem 0 1)))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [𝒟, ZFSet.omega.{u}, ℱ₁, Dom, zfNat.{u} 1, rndBinSeqs.{u}]
        (by simp [h𝒟M, hW, hℱ₁M, hDomM, h1M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun f => and_congr_right fun hf =>
          exists_congr fun N => and_congr_right fun hN =>
            exists_congr fun T => and_congr_right fun _ => and_congr_left fun _ => ?_
        exact ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0,
          fun h0 => ⟨ZFSet.pair f N, ZFSet.pair_mem_prod.mpr ⟨hf, hN⟩, rfl, h0⟩⟩)
        (TransitiveModel.prod_mem hDomM hℱ₁M)
    have hSur : HasSurjectionIn M Dom ℱ₁ := by
      refine ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun T hT => ?_⟩
      · obtain ⟨f, hf𝒟, N, hNW, rfl⟩ := ZFSet.mem_prod.mp hpr
        refine ⟨nextOneTree f N, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hpr, (hMemℱ₁ _).mpr ⟨f, hf𝒟, N, hNW, rfl⟩⟩, f, hf𝒟, N, hNW, _,
          (hMemℱ₁ _).mpr ⟨f, hf𝒟, N, hNW, rfl⟩, rfl,
          fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩,
          fun T' hT' => ?_⟩
        obtain ⟨_, f', _, N', _, _, hT'F, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hT'
        obtain ⟨hpEq, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        have hT'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hT'F).1).2
        exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hT'Sub hs, h1 s hs⟩,
          fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
      · obtain ⟨f, hf𝒟, N, hNW, rfl⟩ := (hMemℱ₁ T).mp hT
        exact ⟨ZFSet.pair f N, ZFSet.pair_mem_prod.mpr ⟨hf𝒟, hNW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf𝒟, hNW⟩, hT⟩,
            f, hf𝒟, N, hNW, _, hT, rfl,
            fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩⟩
    have hDomInj : HasInjectionIn M Dom (aleph1In M) :=
      hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hω1M hω1M) hω1M
        (hasInjectionIn_prod_map h𝒟M hW hω1M hω1M h𝒟Inj
          (hasInjectionIn_of_subset hW omega_subset_aleph1In))
        (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    exact hasInjectionIn_trans hℱ₁M hDomM hω1M (hasInjectionIn_of_hasSurjectionIn hℱ₁M hDomM hSur)
      hDomInj
  refine ⟨ℱ₀ ∪ ℱ₁, TransitiveModel.union_mem hℱ₀M hℱ₁M,
    hasInjectionIn_union_aleph1 hℱ₀M hℱ₁M hℱ₀Inj hℱ₁Inj, ?_, ?_⟩
  · intro T hT
    rcases ZFSet.mem_union.mp hT with h0 | h1
    · obtain ⟨m, hmW, rfl⟩ := (hMemℱ₀ T).mp h0
      exact zeroTailTree_isNowhereDense hmW
    · obtain ⟨f, hf𝒟, N, hNW, rfl⟩ := (hMemℱ₁ T).mp h1
      exact nextOneTree_isNowhereDense (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2 hNW
  · intro x hx
    obtain ⟨hxM, hxF⟩ := mem_cantorRealsIn.mp hx
    by_cases hInf :
        ∀ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x
    · obtain ⟨Φ, _, hΦFunc, hΦSpec⟩ :=
        exists_nextOne_map (M := M) (TransitiveModel.singleton_mem hxM)
      obtain ⟨g, hxg, _⟩ := hΦFunc.2 x (ZFSet.mem_singleton.mpr rfl)
      have hgIn : g ∈ omegaFunsIn M := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxg)).2
      have hgF := (mem_omegaFunsIn.mp hgIn).2
      obtain ⟨f, hf𝒟, N, hNW, hLe⟩ := h𝒟Dom g hgIn
      have hfF := (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2
      refine ⟨nextOneTree f N,
        ZFSet.mem_union.mpr (Or.inr ((hMemℱ₁ _).mpr ⟨f, hf𝒟, N, hNW, rfl⟩)), ?_⟩
      intro s hsB hsub
      refine ZFSet.mem_sep.mpr ⟨hsB, fun n hnW hNn k hkDom hnk => ?_⟩
      obtain ⟨j, hjW, hnj, hSub1, hOne, _⟩ :=
        (hΦSpec x (ZFSet.mem_singleton.mpr rfl) g hgIn hxg n hnW).1 (hInf n hnW)
      have hkf : k = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hfF) hnk).symm
      have hgj : apply g n = j := apply_eq_of_mem (isFunction_of_isFunc hgF) hnj
      have hjk : j ⊆ k := hgj ▸ hkf ▸ hLe n hnW hNn
      obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
      have hdom : dom s = m := dom_eq_of_isFunc hsF
      have hjDom : j ∈ dom s := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
            (isOrdinal_of_omega (isOrdinal_omega.isTransitive _ hmW (hdom ▸ hkDom))) with
          hlt | heq | hgt
        · exact hdom.symm ▸ (isOrdinal_of_omega hmW).isTransitive k (hdom ▸ hkDom) hlt
        · exact heq ▸ hkDom
        · exact (ZFSet.mem_irrefl k (hjk hgt)).elim
      have hjOr : j ∈ k ∨ j = k := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
            (isOrdinal_of_omega (isOrdinal_omega.isTransitive _ hmW (hdom ▸ hkDom))) with
          hlt | heq | hgt
        · exact Or.inl hlt
        · exact Or.inr heq
        · exact (ZFSet.mem_irrefl k (hjk hgt)).elim
      have hInS : ZFSet.pair j (zfNat.{u} 1) ∈ s := by
        rw [eq_restrict_of_subset_cantor hxF hsB hsub]
        exact mem_restrict.mpr ⟨hOne, j, hjDom, zfNat 1, rfl⟩
      exact ⟨j, hjDom, hSub1, hjOr, hInS⟩
    · push Not at hInf
      obtain ⟨m, hmW, hmZero⟩ := hInf
      refine ⟨zeroTailTree m, ZFSet.mem_union.mpr (Or.inl ((hMemℱ₀ _).mpr ⟨m, hmW, rfl⟩)), ?_⟩
      intro s hsB hsub
      refine ZFSet.mem_sep.mpr ⟨hsB, fun j hjDom hmj hj1 => ?_⟩
      obtain ⟨k, hkW, hsF⟩ := mem_finSeqs.mp hsB
      have hjW : j ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive _ hkW (dom_eq_of_isFunc hsF ▸ hjDom)
      exact hmZero j hjW hmj (hsub hj1)

/-- **ZFC implication (`𝔟 ≤ non(ℳ)`)**: `MeagreUniformityEqAleph1In M` implies
`BoundingNumberEqAleph1In M`. -/
theorem meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In
    (hNon : MeagreUniformityEqAleph1In M) : BoundingNumberEqAleph1In M := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨X, hXM, hXInj, hXSub, hXNonMeag⟩ := hNon
  obtain ⟨Φ, hΦM, hΦFunc, hΦSpec⟩ := exists_nextOne_map hXM
  let B := ran Φ
  have hBM : B ∈ M := ran_mem hΦM
  have hBSub : B ⊆ omegaFunsIn M := fun g hg => by
    obtain ⟨x, hxg⟩ := mem_ran.mp hg
    exact (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxg)).2
  have hBInj : HasInjectionIn M B (aleph1In M) :=
    hasInjectionIn_trans hBM hXM hω1M
      (hasInjectionIn_of_hasSurjectionIn hBM hXM
        ⟨Φ, hΦM, ⟨fun pr hpr => by
          obtain ⟨x, hx, g, _, rfl⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hpr⟩⟩, hΦFunc.2⟩,
         fun g hg => let ⟨x, hxg⟩ := mem_ran.mp hg
          ⟨x, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxg)).1, hxg⟩⟩) hXInj
  refine ⟨B, hBM, hBInj, hBSub, fun h hh => ?_⟩
  -- Suppose for contradiction that `h ∈ omegaFunsIn M` eventually bounds every `g ∈ B`.
  -- Then `X` is covered by the countable family `{zeroTailTree m} ∪ {nextOneTree h N}`!
  by_contra hAllLe
  push Not at hAllLe
  have hhM := (mem_omegaFunsIn.mp hh).1
  have hhF := (mem_omegaFunsIn.mp hh).2
  -- Build the countable family `ℱ = ℱ₀ ∪ {nextOneTree h N | N ∈ ω}`.
  obtain ⟨ℱ₀, hℱ₀M, hℱ₀Cnt, hMemℱ₀⟩ := exists_zeroTailFamily (M := M)
  let ℱ₁ := ZFSet.sep (fun T => ∃ N ∈ ZFSet.omega.{u},
      (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ h →
        ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) ∧
      (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ h →
        ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) → s ∈ T)) PowB
  have hℱ₁M : ℱ₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ N ∈ ρ 1,
          (∀ s ∈ ρ 0, ∀ n ∈ ρ 1, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ ρ 2 →
            ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 3) ∈ s) ∧
          (∀ s ∈ ρ 4, (∀ n ∈ ρ 1, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ ρ 2 →
            ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 3) ∈ s) → s ∈ ρ 0)) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
          (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 6).imp
            (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
              (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                (PureDelta0.pair_mem 0 8 3))))))))).and
         (PureDelta0.ball 5 ((PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
          (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 6).imp
            (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
              (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                (PureDelta0.pair_mem 0 8 3)))))))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, h, zfNat.{u} 1, rndBinSeqs.{u}]
      (by simp [hW, hhM, h1M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowB
  have hMemℱ₁ : ∀ T, T ∈ ℱ₁ ↔ ∃ N ∈ ZFSet.omega.{u}, T = nextOneTree h N := by
    intro T; constructor
    · intro hT
      obtain ⟨hTPow, N, hNW, h1, h2⟩ := ZFSet.mem_sep.mp hT
      have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTPow).2
      refine ⟨N, hNW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨N, hNW, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr
        ⟨nextOneTree_mem hhM hNW, ZFSet.sep_subset⟩, N, hNW,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hℱ₁Cnt : IsCountableIn M ℱ₁ := by
    let sur := ZFSet.sep (fun pr => ∃ N ∈ ZFSet.omega.{u}, ∃ T ∈ ℱ₁, pr = ZFSet.pair N T ∧
        (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ h →
          ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) ∧
        (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ h →
          ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) → s ∈ T))
      (ZFSet.prod ZFSet.omega.{u} ℱ₁)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ N ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair N T ∧
            (∀ s ∈ T, ∀ n ∈ ρ 1, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ ρ 3 →
              ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 4) ∈ s) ∧
            (∀ s ∈ ρ 5, (∀ n ∈ ρ 1, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ ρ 3 →
              ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 4) ∈ s) → s ∈ T)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.subset 3 0).imp
            (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 8).imp
              (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
                (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                  (PureDelta0.pair_mem 0 10 3))))))))).and
           (PureDelta0.ball 7 ((PureDelta0.ball 4 ((PureDelta0.subset 3 0).imp
            (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 8).imp
              (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
                (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                  (PureDelta0.pair_mem 0 10 3)))))))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ℱ₁, h, zfNat.{u} 1, rndBinSeqs.{u}]
        (by simp [hW, hℱ₁M, hhM, h1M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW hℱ₁M)
    refine isCountableIn_of_hasSurjectionIn hℱ₁M hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun N hNW => ?_⟩, fun T hT => ?_⟩ isCountableIn_omega
    · refine ⟨nextOneTree h N, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hNW, (hMemℱ₁ _).mpr ⟨N, hNW, rfl⟩⟩, N, hNW, _, (hMemℱ₁ _).mpr ⟨N, hNW, rfl⟩, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h' => ZFSet.mem_sep.mpr ⟨hsB, h'⟩⟩,
        fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, hT'F, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hT'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hT'F).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hT'Sub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨N, hNW, rfl⟩ := (hMemℱ₁ T).mp hT
      exact ⟨N, hNW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hNW, hT⟩, N, hNW, _, hT, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h' => ZFSet.mem_sep.mpr ⟨hsB, h'⟩⟩⟩
  obtain ⟨x, hxX, hxAvoid⟩ := hXNonMeag (ℱ₀ ∪ ℱ₁) (TransitiveModel.union_mem hℱ₀M hℱ₁M)
    (isCountableIn_union hℱ₀M hℱ₁M hℱ₀Cnt hℱ₁Cnt) (fun T hT => by
      rcases ZFSet.mem_union.mp hT with h0 | h1
      · obtain ⟨m, hmW, rfl⟩ := (hMemℱ₀ T).mp h0; exact zeroTailTree_isNowhereDense hmW
      · obtain ⟨N, hNW, rfl⟩ := (hMemℱ₁ T).mp h1; exact nextOneTree_isNowhereDense hhF hNW)
  have hxF := (mem_cantorRealsIn.mp (hXSub hxX)).2
  by_cases hInf :
      ∀ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x
  · obtain ⟨g, hxg, _⟩ := hΦFunc.2 x hxX
    have hgB : g ∈ B := mem_ran.mpr ⟨x, hxg⟩
    obtain ⟨N, hNW, hLe⟩ := hAllLe g hgB
    have hCond := hΦSpec x hxX g (hBSub hgB) hxg
    apply hxAvoid (nextOneTree h N)
      (ZFSet.mem_union.mpr (Or.inr ((hMemℱ₁ _).mpr ⟨N, hNW, rfl⟩)))
    intro s hsB hsub
    refine ZFSet.mem_sep.mpr ⟨hsB, fun n hnW hNn k hkDom hnk => ?_⟩
    obtain ⟨j, hjW, hnj, hnjSub, hj1, _⟩ := (hCond n hnW).1 (hInf n hnW)
    have hgj : apply g n = j :=
      apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp (hBSub hgB)).2) hnj
    have hhk : apply h n = k := apply_eq_of_mem (isFunction_of_isFunc hhF) hnk
    have hjk : j ⊆ k := hgj ▸ hhk ▸ hLe n hnW hNn
    obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
    have hdom : dom s = m := dom_eq_of_isFunc hsF
    have hjDom : j ∈ dom s := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
          (isOrdinal_of_omega (isOrdinal_omega.isTransitive _ hmW (hdom ▸ hkDom))) with
        hlt | heq | hgt
      · exact hdom.symm ▸ (isOrdinal_of_omega hmW).isTransitive k (hdom ▸ hkDom) hlt
      · exact heq ▸ hkDom
      · exact (ZFSet.mem_irrefl k (hjk hgt)).elim
    have hjOr : j ∈ k ∨ j = k := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
          (isOrdinal_of_omega (isOrdinal_omega.isTransitive _ hmW (hdom ▸ hkDom))) with
        hlt | heq | hgt
      · exact Or.inl hlt
      · exact Or.inr heq
      · exact (ZFSet.mem_irrefl k (hjk hgt)).elim
    have hInS : ZFSet.pair j (zfNat.{u} 1) ∈ s := by
      rw [eq_restrict_of_subset_cantor hxF hsB hsub]
      exact mem_restrict.mpr ⟨hj1, j, hjDom, zfNat 1, rfl⟩
    exact ⟨j, hjDom, hnjSub, hjOr, hInS⟩
  · push Not at hInf
    obtain ⟨m, hmW, hmZero⟩ := hInf
    apply hxAvoid (zeroTailTree m)
      (ZFSet.mem_union.mpr (Or.inl ((hMemℱ₀ _).mpr ⟨m, hmW, rfl⟩)))
    intro s hsB hsub
    refine ZFSet.mem_sep.mpr ⟨hsB, fun j hjDom hmj hj1 => ?_⟩
    obtain ⟨k, hkW, hsF⟩ := mem_finSeqs.mp hsB
    have hjW : j ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ hkW (dom_eq_of_isFunc hsF ▸ hjDom)
    exact hmZero j hjW hmj (hsub hj1)

/-- **ZFC implication**: `ExistsLuzinSetIn M` implies `MeagreUniformityEqAleph1In M`. -/
theorem existsLuzinSetIn_implies_meagreUniformityEqAleph1In
    (hL : ExistsLuzinSetIn M) : MeagreUniformityEqAleph1In M := by
  obtain ⟨L, hLM, hLUnc, hLSub, hLLuz⟩ := hL
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hLM hLUnc
  let X := ran f
  have hXM : X ∈ M := ran_mem hfM
  have hXSubL : X ⊆ L := fun x hx => by
    obtain ⟨α, hαx⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hfInj.1.1 hαx)).2
  have hXInj : HasInjectionIn M X (aleph1In M) := by
    have hω1M : aleph1In M ∈ M := aleph1In_mem
    refine hasInjectionIn_of_hasSurjectionIn hXM hω1M
      ⟨f, hfM, ⟨fun pr hpr => by
        obtain ⟨α, hα, x, _, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hpr⟩⟩, hfInj.1.2⟩,
       fun x hx => let ⟨α, hαx⟩ := mem_ran.mp hx
        ⟨α, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hαx)).1, hαx⟩⟩
  have hXUnc : ¬ IsCountableIn M X := fun hXCnt => by
    have hω1Cnt : IsCountableIn M (aleph1In M) :=
      hasInjectionIn_trans aleph1In_mem hXM TransitiveModel.omega_mem
        ⟨f, hfM, ⟨fun pr hpr => by
          obtain ⟨α, hα, x, _, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hpr⟩⟩, hfInj.1.2⟩,
         fun α₁ hα₁ α₂ hα₂ x hx h1 h2 => hfInj.2 α₁ hα₁ α₂ hα₂ x (hXSubL hx) h1 h2⟩ hXCnt
    exact not_hasInjectionIn_cardSuccIn (M := M) TransitiveModel.omega_mem hω1Cnt
  refine ⟨X, hXM, hXInj, fun x hx => hLSub (hXSubL hx), fun ℱ hℱM hℱCnt hℱNwd => ?_⟩
  by_contra hAll
  push Not at hAll
  -- For each `T ∈ ℱ`, `X ∩ [T]` is countable; hence `X = ⋃_{T ∈ ℱ} (X ∩ [T])` is countable!
  let Fam := ZFSet.sep (fun S => ∃ T ∈ ℱ,
      (∀ x ∈ S, InTreeBody x T) ∧ (∀ x ∈ X, InTreeBody x T → x ∈ S))
    (TransitiveModel.powersetIn M X)
  have hPowXM : TransitiveModel.powersetIn M X ∈ M := TransitiveModel.powersetIn_mem hXM
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hFamM : Fam ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ T ∈ ρ 1,
          (∀ x ∈ ρ 0, ∀ s ∈ ρ 2, s ⊆ x → s ∈ T) ∧
          (∀ x ∈ ρ 3, (∀ s ∈ ρ 2, s ⊆ x → s ∈ T) → x ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.ball 4
        ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2)))).and
        (PureDelta0.ball 4 ((PureDelta0.ball 4
          ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, rndBinSeqs.{u}, X] (by simp [hℱM, hB, hXM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [InTreeBody, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hPowXM
  have hMemFam : ∀ S, S ∈ Fam ↔ ∃ T ∈ ℱ, S = ZFSet.sep (fun x => InTreeBody x T) X := by
    intro S; constructor
    · intro hS
      obtain ⟨hSPow, T, hTℱ, h1, h2⟩ := ZFSet.mem_sep.mp hS
      have hSSub := ((TransitiveModel.mem_powersetIn hXM).mp hSPow).2
      exact ⟨T, hTℱ, ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_sep.mpr ⟨hSSub hx, h1 x hx⟩,
        fun hx => h2 x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩⟩
    · rintro ⟨T, hTℱ, rfl⟩
      have hTM := TransitiveModel.trans hℱM hTℱ
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hXM).mpr
        ⟨sep_inTreeBody_mem hXM hTM, ZFSet.sep_subset⟩, T, hTℱ,
        fun x hx => (ZFSet.mem_sep.mp hx).2, fun x hxX h => ZFSet.mem_sep.mpr ⟨hxX, h⟩⟩
  have hFamCnt : IsCountableIn M Fam := by
    let sur := ZFSet.sep (fun pr => ∃ T ∈ ℱ, ∃ S ∈ Fam, pr = ZFSet.pair T S ∧
        (∀ x ∈ S, ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → s ∈ T) ∧
        (∀ x ∈ X, (∀ s ∈ rndBinSeqs.{u}, s ⊆ x → s ∈ T) → x ∈ S)) (ZFSet.prod ℱ Fam)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ T ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair T S ∧
            (∀ x ∈ S, ∀ s ∈ ρ 3, s ⊆ x → s ∈ T) ∧
            (∀ x ∈ ρ 4, (∀ s ∈ ρ 3, s ⊆ x → s ∈ T) → x ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 3)))).and
           (PureDelta0.ball 6 ((PureDelta0.ball 6
            ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 3))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ℱ, Fam, rndBinSeqs.{u}, X]
        (by simp [hℱM, hFamM, hB, hXM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hℱM hFamM)
    refine isCountableIn_of_hasSurjectionIn hFamM hℱM
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun T hTℱ => ?_⟩, fun S hS => ?_⟩ hℱCnt
    · refine ⟨ZFSet.sep (fun x => InTreeBody x T) X, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hTℱ, (hMemFam _).mpr ⟨T, hTℱ, rfl⟩⟩, T, hTℱ, _, (hMemFam _).mpr ⟨T, hTℱ, rfl⟩, rfl,
        fun x hx => (ZFSet.mem_sep.mp hx).2, fun x hxX h => ZFSet.mem_sep.mpr ⟨hxX, h⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, hS'F, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hS'Sub := ((TransitiveModel.mem_powersetIn hXM).mp (ZFSet.mem_sep.mp hS'F).1).2
      exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_sep.mpr ⟨hS'Sub hx, h1 x hx⟩,
        fun hx => h2 x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩
    · obtain ⟨T, hTℱ, rfl⟩ := (hMemFam S).mp hS
      exact ⟨T, hTℱ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hTℱ, hS⟩, T, hTℱ, _, hS, rfl,
        fun x hx => (ZFSet.mem_sep.mp hx).2, fun x hxX h => ZFSet.mem_sep.mpr ⟨hxX, h⟩⟩⟩
  have hEachCnt : ∀ S ∈ Fam, IsCountableIn M S := by
    intro S hS
    obtain ⟨T, hTℱ, rfl⟩ := (hMemFam S).mp hS
    have hTM := TransitiveModel.trans hℱM hTℱ
    exact hasInjectionIn_trans (sep_inTreeBody_mem hXM hTM) (sep_inTreeBody_mem hLM hTM)
      TransitiveModel.omega_mem (hasInjectionIn_of_subset (sep_inTreeBody_mem hXM hTM)
        fun x hx => ZFSet.mem_sep.mpr ⟨hXSubL (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩)
      (hLLuz T hTM (hℱNwd T hTℱ))
  have hUniCnt := isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt hEachCnt
  have hXSubUni : X ⊆ ZFSet.sUnion Fam := fun x hx => by
    obtain ⟨T, hTℱ, hxT⟩ := hAll x hx
    exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun y => InTreeBody y T) X,
      (hMemFam _).mpr ⟨T, hTℱ, rfl⟩, ZFSet.mem_sep.mpr ⟨hx, hxT⟩⟩
  exact hXUnc (hasInjectionIn_trans hXM (TransitiveModel.sUnion_mem hFamM)
    TransitiveModel.omega_mem (hasInjectionIn_of_subset hXM hXSubUni) hUniCnt)

/-- Single-Cohen-real forcing poset `(2^{<ω}, ⊇, ∅)` inside `M`. -/
private def cohenOnePoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := rndBinSeqs.{u}
  le := ZFSet.sep (fun pr => ∃ t ∈ rndBinSeqs.{u}, ∃ s ∈ rndBinSeqs.{u},
      pr = ZFSet.pair t s ∧ s ⊆ t) (ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u})
  one := ∅
  P_mem := rndBinSeqs_mem
  le_mem := by
    have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ s ∈ ρ 1, ρ 0 = ZFSet.pair t s ∧ s ⊆ t) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [rndBinSeqs.{u}] (by simp [hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hB hB)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
    fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun s hs => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', hq', hEq1, hqp⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨_, q'', _, r', hr', hEq2, hrq⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun z hz => hqp (hrq hz)⟩
  le_one := fun s hs => by
    have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0B⟩,
      s, hs, ∅, h0B, rfl, fun _ h => (ZFSet.notMem_empty _ h).elim⟩

private theorem cohenOnePoset_le_iff {t s : ZFSet.{u}} :
    (cohenOnePoset M).Le t s ↔ t ∈ rndBinSeqs.{u} ∧ s ∈ rndBinSeqs.{u} ∧ s ⊆ t := by
  unfold ForcingPoset.Le cohenOnePoset
  dsimp only
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, t', ht', s', hs', hEq, hst⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨ht', hs', hst⟩
  · rintro ⟨ht, hs, hst⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, t, ht, s, hs, rfl, hst⟩

/-- Meeting ℵ₁ dense sets just for countable forcing posets suffices for cov(ℳ) > ℵ₁.
Use the poset of finite binary strings and meet one dense set per tree and length. -/
theorem not_meagreCoveringEqAleph1In_of_countable_forcing
    (hMA : ∀ (P : ForcingPoset M), IsCountableIn M P.P →
      ∀ D ∈ M, HasInjectionIn M D (aleph1In M) → (∀ d ∈ D, P.IsDense d) →
        ∃ H ∈ M, H ⊆ P.P ∧ P.one ∈ H ∧
          (∀ p ∈ H, ∀ q ∈ P.P, P.Le p q → q ∈ H) ∧
          (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, P.Le r p ∧ P.Le r q) ∧
          (∀ d ∈ D, ∃ p ∈ H, p ∈ d)) :
    ¬ MeagreCoveringEqAleph1In M := by
  intro hCov
  obtain ⟨ℱ, hℱM, hℱInj, hℱNwd, hℱCov⟩ := hCov
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  let P1 := cohenOnePoset M
  have hP1Cnt : IsCountableIn M P1.P := isCountableIn_rndBinSeqs
  -- Dense sets: `D_T = {s | s ∉ T}` for `T ∈ ℱ`, and `E_n = {s | n ∈ dom s}`.
  let hPowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowBM : hPowB ∈ M := TransitiveModel.powersetIn_mem hB
  let 𝒟₀ := ZFSet.sep (fun D => ∃ T ∈ ℱ,
      (∀ s ∈ D, s ∉ T) ∧ (∀ s ∈ rndBinSeqs.{u}, s ∉ T → s ∈ D)) hPowB
  let 𝒟₁ := ZFSet.sep (fun D => ∃ n ∈ ZFSet.omega.{u},
      (∀ s ∈ D, n ∈ dom s) ∧ (∀ s ∈ rndBinSeqs.{u}, n ∈ dom s → s ∈ D)) hPowB
  have h𝒟₀M : 𝒟₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ T ∈ ρ 1, (∀ s ∈ ρ 0, s ∉ T) ∧ (∀ s ∈ ρ 2, s ∉ T → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem 0 1).not).and
        (PureDelta0.ball 3 ((PureDelta0.mem 0 1).not.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, rndBinSeqs.{u}] (by simp [hℱM, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowBM
  have h𝒟₁M : 𝒟₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, (∀ s ∈ ρ 0, n ∈ dom s) ∧ (∀ s ∈ ρ 2, n ∈ dom s → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 1 0)).and
        (PureDelta0.ball 3 ((PureDelta0.mem_dom 1 0).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, rndBinSeqs.{u}] (by simp [hW, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowBM
  have hMem𝒟₀ : ∀ D, D ∈ 𝒟₀ ↔ ∃ T ∈ ℱ, D = ZFSet.sep (fun s => s ∉ T) rndBinSeqs.{u} := by
    intro D; constructor
    · intro hD
      obtain ⟨hDPow, T, hTℱ, h1, h2⟩ := ZFSet.mem_sep.mp hD
      have hDSub := ((TransitiveModel.mem_powersetIn hB).mp hDPow).2
      exact ⟨T, hTℱ, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hDSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨T, hTℱ, rfl⟩
      have hTM := TransitiveModel.trans hℱM hTℱ
      have hSepM : ZFSet.sep (fun s => s ∉ T) rndBinSeqs.{u} ∈ M := by
        have hD1 := (PureDelta0.mem 0 1).not.toDefinable1 (M := M) [T] (by simp [hTM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hB
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr ⟨hSepM, ZFSet.sep_subset⟩,
        T, hTℱ, fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hMem𝒟₁ : ∀ D, D ∈ 𝒟₁ ↔
      ∃ n ∈ ZFSet.omega.{u}, D = ZFSet.sep (fun s => n ∈ dom s) rndBinSeqs.{u} := by
    intro D; constructor
    · intro hD
      obtain ⟨hDPow, n, hnW, h1, h2⟩ := ZFSet.mem_sep.mp hD
      have hDSub := ((TransitiveModel.mem_powersetIn hB).mp hDPow).2
      exact ⟨n, hnW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hDSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨n, hnW, rfl⟩
      have hnM := TransitiveModel.trans hW hnW
      have hSepM : ZFSet.sep (fun s => n ∈ dom s) rndBinSeqs.{u} ∈ M := by
        have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M) [n] (by simp [hnM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hB
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr ⟨hSepM, ZFSet.sep_subset⟩,
        n, hnW, fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have h𝒟₀Inj : HasInjectionIn M 𝒟₀ (aleph1In M) := by
    let sur := ZFSet.sep (fun pr => ∃ T ∈ ℱ, ∃ D ∈ 𝒟₀, pr = ZFSet.pair T D ∧
        (∀ s ∈ D, s ∉ T) ∧ (∀ s ∈ rndBinSeqs.{u}, s ∉ T → s ∈ D)) (ZFSet.prod ℱ 𝒟₀)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ T ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair T D ∧
            (∀ s ∈ D, s ∉ T) ∧ (∀ s ∈ ρ 3, s ∉ T → s ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.mem 0 2).not).and
           (PureDelta0.ball 5 ((PureDelta0.mem 0 2).not.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ℱ, 𝒟₀, rndBinSeqs.{u}] (by simp [hℱM, h𝒟₀M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hℱM h𝒟₀M)
    refine hasInjectionIn_trans h𝒟₀M hℱM hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₀M hℱM
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun T hTℱ => ?_⟩, fun D hD => ?_⟩) hℱInj
    · refine ⟨ZFSet.sep (fun s => s ∉ T) rndBinSeqs.{u}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hTℱ, (hMem𝒟₀ _).mpr ⟨T, hTℱ, rfl⟩⟩, T, hTℱ, _, (hMem𝒟₀ _).mpr ⟨T, hTℱ, rfl⟩, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'0, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hD'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hD'0).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hD'Sub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨T, hTℱ, rfl⟩ := (hMem𝒟₀ D).mp hD
      exact ⟨T, hTℱ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hTℱ, hD⟩, T, hTℱ, _, hD, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩⟩
  have h𝒟₁Inj : HasInjectionIn M 𝒟₁ (aleph1In M) := by
    let sur := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ D ∈ 𝒟₁, pr = ZFSet.pair n D ∧
        (∀ s ∈ D, n ∈ dom s) ∧ (∀ s ∈ rndBinSeqs.{u}, n ∈ dom s → s ∈ D))
      (ZFSet.prod ZFSet.omega.{u} 𝒟₁)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair n D ∧
            (∀ s ∈ D, n ∈ dom s) ∧ (∀ s ∈ ρ 3, n ∈ dom s → s ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 2 0)).and
           (PureDelta0.ball 5 ((PureDelta0.mem_dom 2 0).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, 𝒟₁, rndBinSeqs.{u}]
        (by simp [hW, h𝒟₁M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW h𝒟₁M)
    exact hasInjectionIn_trans h𝒟₁M hW hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₁M hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun n hnW => by
        refine ⟨ZFSet.sep (fun s => n ∈ dom s) rndBinSeqs.{u}, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, (hMem𝒟₁ _).mpr ⟨n, hnW, rfl⟩⟩, n, hnW, _,
            (hMem𝒟₁ _).mpr ⟨n, hnW, rfl⟩, rfl,
            fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩,
          fun D' hD' => ?_⟩
        obtain ⟨_, _, _, _, hD'1, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hD'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hD'1).1).2
        exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hD'Sub hs, h1 s hs⟩,
          fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩,
      fun D hD => by
        obtain ⟨n, hnW, rfl⟩ := (hMem𝒟₁ D).mp hD
        exact ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hD⟩, n, hnW, _, hD, rfl,
          fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩⟩⟩)
      (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA P1 hP1Cnt (𝒟₀ ∪ 𝒟₁)
    (TransitiveModel.union_mem h𝒟₀M h𝒟₁M) (hasInjectionIn_union_aleph1 h𝒟₀M h𝒟₁M h𝒟₀Inj h𝒟₁Inj)
    (fun D hD => by
      rcases ZFSet.mem_union.mp hD with h0 | h1
      · obtain ⟨T, hTℱ, rfl⟩ := (hMem𝒟₀ D).mp h0
        intro s hsB
        have hsB' : s ∈ rndBinSeqs.{u} := hsB
        obtain ⟨t, htB, hst, htnot⟩ := (hℱNwd T hTℱ).2 s hsB'
        exact ⟨t, ZFSet.mem_sep.mpr ⟨htB, htnot⟩, cohenOnePoset_le_iff.mpr ⟨htB, hsB', hst⟩⟩
      · obtain ⟨n, hnW, rfl⟩ := (hMem𝒟₁ D).mp h1
        obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
        intro s hsB
        have hsB' : s ∈ rndBinSeqs.{u} := hsB
        obtain ⟨t, htB, hst, hLt, _⟩ := extend_const_mem_rndBinSeqs hsB' zero_mem_two (nN + 1)
        exact ⟨t, ZFSet.mem_sep.mpr ⟨htB, hLt (zfNat_mem_iff.mpr (Nat.lt_succ_self nN))⟩,
          cohenOnePoset_le_iff.mpr ⟨htB, hsB', hst⟩⟩)
  let x := ZFSet.sUnion H
  have hxM : x ∈ M := TransitiveModel.sUnion_mem hHM
  have hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x := by
    refine ⟨fun pr hpr => ?_, fun n hnW => ?_⟩
    · obtain ⟨s, hsH, hprs⟩ := ZFSet.mem_sUnion.mp hpr
      have hsB : s ∈ rndBinSeqs.{u} := hHSub hsH
      obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hmW ha, hb⟩
    · obtain ⟨s, hsH, hsD⟩ := hHMeet _ (ZFSet.mem_union.mpr (Or.inr ((hMem𝒟₁ _).mpr ⟨n, hnW, rfl⟩)))
      obtain ⟨b, hnb⟩ := mem_dom.mp (ZFSet.mem_sep.mp hsD).2
      refine ⟨b, ZFSet.mem_sUnion.mpr ⟨s, hsH, hnb⟩, fun b' hb' => ?_⟩
      obtain ⟨s', hs'H, hnb'⟩ := ZFSet.mem_sUnion.mp hb'
      obtain ⟨r, hrH, hrs, hrs'⟩ := hHDir s hsH s' hs'H
      have hsr : s ⊆ r := (cohenOnePoset_le_iff.mp hrs).2.2
      have hs'r : s' ⊆ r := (cohenOnePoset_le_iff.mp hrs').2.2
      have hrB : r ∈ rndBinSeqs.{u} := hHSub hrH
      obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp hrB
      exact (isFunction_of_isFunc hrF).2 n b' b (hs'r hnb') (hsr hnb)
  obtain ⟨T, hTℱ, hxT⟩ := hℱCov x (mem_cantorRealsIn.mpr ⟨hxM, hxF⟩)
  obtain ⟨s, hsH, hsD⟩ := hHMeet _ (ZFSet.mem_union.mpr (Or.inl ((hMem𝒟₀ _).mpr ⟨T, hTℱ, rfl⟩)))
  exact (ZFSet.mem_sep.mp hsD).2 (hxT s (hHSub hsH) fun z hz => ZFSet.mem_sUnion.mpr ⟨s, hsH, hz⟩)

/-- Martin's axiom at ℵ₁ implies cov(ℳ) > ℵ₁ internally. -/
theorem martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ MeagreCoveringEqAleph1In M := by
  apply not_meagreCoveringEqAleph1In_of_countable_forcing
  intro P hP
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  exact hMA P (fun _ ha h ↦
    hasInjectionIn_trans ha P.P_mem hw (hasInjectionIn_of_subset ha h.1) hP)
    (hasInjectionIn_trans P.P_mem hw aleph1In_mem hP
      (hasInjectionIn_of_subset hw omega_subset_aleph1In))

end ZFCImplications

end TopologyByExample.Forcing
