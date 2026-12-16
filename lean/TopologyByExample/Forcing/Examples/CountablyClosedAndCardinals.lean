/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.ConsolidatedPart06

/-!
# Cardinal Characteristics (`𝔰`, `𝔭`), Martin's Axiom (`MA(σ-centred)`, `MA(ℵ₁)`),
Countably Closed Forcing, and Models 5a & 5b

This file completes the remaining four set-theoretic axiom predicates from `content/axioms/` and
develops countably closed forcing (`Add(ω₁, κ)`) to construct Models 5a and 5b:

* **Part 1 — Four Remaining Axioms, ZFC Implications, Cohen Preservation, and ZFC Independence:**
  - Internal predicates: `SplittingNumberEqAleph1In` (`𝔰 = ℵ₁`),
    `PseudoIntersectionNumberEqContinuumIn` (`𝔭 = 𝔠`), `MartinAxiomSigmaCentredIn`
    (`MA(σ-centred)`), alongside `MartinAxiomAleph1In` (`MA(ℵ₁)` from `MartinAxiom.lean`).
  - ZFC implications: `CH → 𝔰 = ℵ₁`, `CH → 𝔭 = 𝔠`, `CH → MA(σ-centred)`, `CH → ¬ MA(ℵ₁)`,
    `𝔭 = 𝔠 → 𝔱 = 𝔠`, `MA(σ-centred) → 𝔭 = 𝔠`, `MA(ℵ₁) ∧ 𝔠 = ℵ₂ → MA(σ-centred)`,
    `𝔰 = ℵ₁ → 𝔱 = ℵ₁`, and `MA(ℵ₁) → ¬ (𝔰 = ℵ₁)`.
  - Cohen preservation: `cohenPoset_preserves_splitting_aleph1` (`M ⊨ CH → M[Add(ω, κ)] ⊨ 𝔰 = ℵ₁`).
  - Closed first-order sentences and full syntactic independence from `zfcTheory` for all four.
* **Part 2 — Countably Closed Forcing, `Add(ω₁, κ)`, and Models 5a & 5b:**
  - `IsCountablyClosedIn`, `countablyClosed_no_new_funs_omega`,
    `countablyClosed_powersetIn_omega_eq`, `countablyClosed_aleph1In_eq`,
    `countablyClosed_preserves_chIn`, and `countablyClosed_preserves_souslin_tree`.
  - `addOmega1Poset M κ` (`Add(ω₁, κ)`), countable closure, `ℵ₂`-cc under `CH`, cardinal
    preservation, and adding `κ`-many subsets of `ω₁`.
  - **Model 5a** (`exists_ctm_model5a_ch_large_power`): `L[Add(ω₁, ℵ_{ω+1})]` with `CH`,
    `ℵ_ω ≤ 2^𝔠`, and a Souslin tree.
  - **Model 5b** (`exists_ctm_model5b_st_s1_large_2aleph1`): `L[Add(ω₁, ℵ₃)][Add(ω, ℵ₂)]` with
    a Souslin tree, `𝔰 = ℵ₁`, `𝔠 = ℵ₂`, and `¬ (2^{ℵ₁} = 𝔠)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Part 1: Four Remaining Axiom Predicates and ZFC Implications -/

section Part1DefsAndHelpers

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `𝔰 = ℵ₁` inside `M`: there exists a family `𝒮 ∈ M` of infinite subsets of `ω` of size
`≤ ℵ₁^M` such that every infinite `A ∈ 𝒫^M(ω)` is split by some `S ∈ 𝒮` (both `A ∩ S` and
`A \ S` are infinite). -/
def SplittingNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ 𝒮 ∈ M, (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧ HasInjectionIn M 𝒮 (aleph1In M) ∧
    ∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ S ∈ 𝒮, IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S)

/-- `ℱ ⊆ 𝒫^M(ω)` has the strong finite intersection property (SFIP) inside `M`: `ℱ` is nonempty
and every nonempty finite subset `F ⊆ ℱ` in `M` has infinite intersection. -/
def HasSFIPIn (M : Set ZFSet.{u}) [TransitiveModel M] (ℱ : ZFSet.{u}) : Prop :=
  ℱ ⊆ TransitiveModel.powersetIn M ZFSet.omega ∧ ℱ ≠ ∅ ∧
  ∀ F ∈ M, F ⊆ ℱ → F ≠ ∅ → IsFiniteIn M F →
    ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ∈ n ∧ ∀ X ∈ F, n ∈ X

/-- `𝔭 = 𝔠` inside `M`: every nonempty family `ℱ ∈ M` of subsets of `ω` of size `< 𝔠` with the
strong finite intersection property has an infinite pseudo-intersection in `M`. -/
def PseudoIntersectionNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, ZFSet.IsOrdinal κ →
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ∀ ℱ ∈ M, HasInjectionIn M ℱ κ → HasSFIPIn M ℱ →
      ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega,
        IsInfiniteSubOmega P ∧ ∀ X ∈ ℱ, AlmostSubset P X

/-- A subset `C ⊆ poset.P` is centred in `M` if every finite subset `F ⊆ C` in `M` has a common
lower bound in `poset.P`. -/
def IsCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (C : ZFSet.{u}) : Prop :=
  C ⊆ poset.P ∧ ∀ F ∈ M, F ⊆ C → IsFiniteIn M F →
    ∃ q ∈ poset.P, ∀ p ∈ F, poset.Le q p

/-- A forcing poset `poset` is `σ`-centred in `M` if `poset.P` is covered by a countable family
`𝒞 ∈ M` of centred subsets of `poset.P`. -/
def IsSigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∃ 𝒞 ∈ M, IsCountableIn M 𝒞 ∧ (∀ C ∈ 𝒞, IsCentredIn M poset C) ∧
    ∀ p ∈ poset.P, ∃ C ∈ 𝒞, p ∈ C

/-- Martin's Axiom for `σ`-centred forcing posets (`MA(σ-centred)`) inside `M`: for every
`σ`-centred forcing poset `poset` in `M` and every family `𝒟 ∈ M` of `< 𝔠`-many dense sets,
there exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
def MartinAxiomSigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsSigmaCentredIn M poset →
    ∀ 𝒟 ∈ M, ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) 𝒟 →
      (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-! ### Elementary Helpers for Finite Sets, `ω`, and `σ`-Centredness -/

/-- The set of finite subsets of `A` inside `M`. -/
private def b2FinSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => IsFiniteIn M s) (TransitiveModel.powersetIn M A)

private theorem mem_b2FinSubsetsIn {A s : ZFSet.{u}} (hA : A ∈ M) :
    s ∈ b2FinSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold b2FinSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hA]; tauto

private theorem b2FinSubsetsIn_mem {A : ZFSet.{u}} (hA : A ∈ M) : b2FinSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hA)

/-- Removing the top element `f(k)` from a bijection `f : zfNat (k + 1) ↔ S`. -/
private theorem b2_isBijection_sdiff_singleton {S f : ZFSet.{u}} {k : ℕ}
    (hSM : S ∈ M) (hfM : f ∈ M) (hfBij : IsBijection (zfNat.{u} (k + 1)) S f) :
    ∃ y₀ ∈ S, S \ {y₀} ∈ M ∧ restrict f (zfNat.{u} k) ∈ M ∧
      IsBijection (zfNat.{u} k) (S \ {y₀}) (restrict f (zfNat.{u} k)) := by
  have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
  obtain ⟨y₀, hkY₀, _⟩ := hfBij.1.1.2 (zfNat.{u} k) hkMem
  have hy₀S : y₀ ∈ S := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkY₀)).2
  let S' := S \ {y₀}
  have hS'M : S' ∈ M := TransitiveModel.sdiff_mem hSM
    (TransitiveModel.singleton_mem (TransitiveModel.trans hSM hy₀S))
  let f' := restrict f (zfNat.{u} k)
  have hf'M : f' ∈ M := restrict_mem hfM
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k))
  have hf'Sub : f' ⊆ ZFSet.prod (zfNat.{u} k) S' := fun pr hpr => by
    obtain ⟨hprF, i, hi, y, rfl⟩ := mem_restrict.mp hpr
    have hyS := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hprF)).2
    refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyS, fun hSing => ?_⟩⟩
    rw [ZFSet.mem_singleton.mp hSing] at hprF
    exact ZFSet.mem_irrefl i (hfBij.1.2 i (ZFSet.mem_insert_of_mem _ hi) (zfNat k) hkMem
      y₀ hy₀S hprF hkY₀ ▸ hi)
  have hf'Func : ZFSet.IsFunc (zfNat.{u} k) S' f' := ⟨hf'Sub, fun i hi => by
    obtain ⟨y, hiy, hu⟩ := hfBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
    exact ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
  refine ⟨y₀, hy₀S, hS'M, hf'M, ⟨hf'Func, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
    hfBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
      (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
    hf'Func, fun y hy => ?_⟩
  obtain ⟨hyS, hyne⟩ := ZFSet.mem_sdiff.mp hy
  obtain ⟨i, hi, hiy⟩ := hfBij.2.2 y hyS
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
  · exact (hyne (ZFSet.mem_singleton.mpr
      ((isFunction_of_isFunc hfBij.1.1).2 (zfNat k) y y₀ hiy hkY₀))).elim
  · exact ⟨i, hik, mem_restrict.mpr ⟨hiy, i, hik, y, rfl⟩⟩

private theorem isFiniteIn_ran_of_finSeq' {A s : ZFSet.{u}} {k : ℕ} (hA : A ∈ M)
    (hsM : s ∈ M) (hsF : ZFSet.IsFunc (zfNat.{u} k) A s) : IsFiniteIn M (ran s) := by
  induction k generalizing s with
  | zero =>
    have hR0 : ran s = ∅ := ZFSet.ext fun x => ⟨fun hx => by
      obtain ⟨i, hix⟩ := mem_ran.mp hx
      exact (ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp (hsF.1 hix)).1).elim,
      fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    rw [hR0]; exact isFiniteIn_empty
  | succ k ih =>
    have hkM : zfNat.{u} k ∈ M :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
    let s' := restrict s (zfNat.{u} k)
    have hs'M : s' ∈ M := restrict_mem hsM hkM
    have hs'F : ZFSet.IsFunc (zfNat.{u} k) A s' :=
      ⟨fun pr hpr => let ⟨hprs, i, hi, y, hE⟩ := mem_restrict.mp hpr
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hsF.1 (hE ▸ hprs))).2⟩,
       fun i hi => let ⟨y, hiy, hu⟩ := hsF.2 i (ZFSet.mem_insert_of_mem _ hi)
        ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
    obtain ⟨y₀, hy₀s, _⟩ := hsF.2 (zfNat k) (ZFSet.mem_insert _ _)
    have hEq : ran s = insert y₀ (ran s') := by
      ext x; simp only [mem_ran, ZFSet.mem_insert_iff]
      constructor
      · rintro ⟨i, hix⟩
        rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (hsF.1 hix)).1 with rfl | hik
        · exact Or.inl ((isFunction_of_isFunc hsF).2 _ x y₀ hix hy₀s)
        · exact Or.inr ⟨i, mem_restrict.mpr ⟨hix, i, hik, x, rfl⟩⟩
      · rintro (rfl | ⟨i, hix'⟩)
        · exact ⟨zfNat k, hy₀s⟩
        · exact ⟨i, (mem_restrict.mp hix').1⟩
    rw [hEq]
    exact isFiniteIn_insert (TransitiveModel.trans hA (ZFSet.pair_mem_prod.mp (hsF.1 hy₀s)).2)
      (ran_mem hs'M) (ih hs'M hs'F)

private theorem isCountableIn_b2FinSubsetsIn_omega :
    IsCountableIn M (b2FinSubsetsIn M ZFSet.omega) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM := finSeqs_mem_of_mem (M := M) hW
  have hSM := b2FinSubsetsIn_mem (M := M) hW
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega, ∃ F ∈ b2FinSubsetsIn M ZFSet.omega,
      pr = ZFSet.pair s F ∧ (∀ x ∈ F, x ∈ ran s) ∧ (∀ x ∈ ran s, x ∈ F))
    (ZFSet.prod (finSeqs ZFSet.omega) (b2FinSubsetsIn M ZFSet.omega))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧
          (∀ x ∈ F, x ∈ ran s) ∧ (∀ x ∈ ran s, x ∈ F)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
          (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, b2FinSubsetsIn M ZFSet.omega]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFM hSM)
  have hSurj : HasSurjectionIn M (finSeqs ZFSet.omega) (b2FinSubsetsIn M ZFSet.omega) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun F hF => ?_⟩
    · obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
      have hsM : s ∈ M := TransitiveModel.trans hFM hs
      have hRanSub : ran s ⊆ ZFSet.omega := fun x hx =>
        let ⟨i, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hsF.1 hix)).2
      have hRanIn : ran s ∈ b2FinSubsetsIn M ZFSet.omega :=
        (mem_b2FinSubsetsIn hW).mpr ⟨ran_mem hsM, hRanSub, isFiniteIn_ran_of_finSeq' hW hsM hsF⟩
      refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hRanIn⟩,
        s, hs, ran s, hRanIn, rfl, fun _ h => h, fun _ h => h⟩, fun F' hF' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hF'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
    · obtain ⟨_, hFSub, n, f, _, hfBij⟩ := (mem_b2FinSubsetsIn hW).mp hF
      have hfIn : f ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n,
        ⟨fun pr hpr => let ⟨i, hi, x, hx, hE⟩ := ZFSet.mem_prod.mp (hfBij.1.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hFSub hx⟩, hfBij.1.1.2⟩⟩
      exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hF⟩,
        f, hfIn, F, hF, rfl,
        fun x hx => let ⟨i, _, hix⟩ := hfBij.2.2 x hx; mem_ran.mpr ⟨i, hix⟩,
        fun x hx => let ⟨_, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hix)).2⟩⟩
  exact hasInjectionIn_trans hSM hFM hW
    (hasInjectionIn_of_hasSurjectionIn hSM hFM hSurj)
    (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFM)

private theorem b2_sUnion_finSubset_omega_mem {S : ZFSet.{u}}
    (hS : S ∈ b2FinSubsetsIn M ZFSet.omega) : ZFSet.sUnion S ∈ ZFSet.omega := by
  obtain ⟨hSM, hSSub, n, f, hfM, hfBij⟩ := (mem_b2FinSubsetsIn TransitiveModel.omega_mem).mp hS
  clear hS
  induction n generalizing S f with
  | zero =>
    have hS0 : S = ∅ := ZFSet.ext fun x => ⟨fun hx => by
      obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim,
      fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    rw [hS0, ZFSet.sUnion_empty]; exact ZFSet.omega_zero
  | succ k ih =>
    obtain ⟨y₀, hy₀S, hS'M, hf'M, hf'Bij⟩ := b2_isBijection_sdiff_singleton hSM hfM hfBij
    have hy₀W : y₀ ∈ ZFSet.omega := hSSub hy₀S
    have hU' : ZFSet.sUnion (S \ {y₀}) ∈ ZFSet.omega :=
      ih hS'M (fun x hx => hSSub (ZFSet.mem_sdiff.mp hx).1) _ hf'M hf'Bij
    have hEq : ZFSet.sUnion S = y₀ ∪ ZFSet.sUnion (S \ {y₀}) := by
      ext z; simp only [ZFSet.mem_sUnion, ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_singleton]
      constructor
      · rintro ⟨a, haS, hza⟩
        by_cases hay : a = y₀
        · exact Or.inl (hay ▸ hza)
        · exact Or.inr ⟨a, ⟨haS, hay⟩, hza⟩
      · rintro (hzy | ⟨a, ⟨haS, _⟩, hza⟩)
        · exact ⟨y₀, hy₀S, hzy⟩
        · exact ⟨a, haS, hza⟩
    rw [hEq]
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hy₀W)
        (isOrdinal_omega.mem hU') with hlt | heq | hgt
    · have : y₀ ∪ ZFSet.sUnion (S \ {y₀}) = ZFSet.sUnion (S \ {y₀}) := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => (isOrdinal_omega.mem hU').isTransitive _ hlt hz) id,
          Or.inr⟩
      rw [this]; exact hU'
    · have : y₀ ∪ ZFSet.sUnion (S \ {y₀}) = y₀ := ZFSet.ext fun z => by
        rw [ZFSet.mem_union, ← heq]; exact ⟨fun h => h.elim id id, Or.inl⟩
      rw [this]; exact hy₀W
    · have : y₀ ∪ ZFSet.sUnion (S \ {y₀}) = y₀ := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (isOrdinal_omega.mem hy₀W).isTransitive _ hgt hz),
          Or.inl⟩
      rw [this]; exact hy₀W

private theorem isFiniteIn_sUnion_of_isFiniteIn {E : ZFSet.{u}} (hEM : E ∈ M)
    (hEFin : IsFiniteIn M E) (hMemFin : ∀ F ∈ E, IsFiniteIn M F) :
    IsFiniteIn M (ZFSet.sUnion E) := by
  obtain ⟨n, f, hfM, hfBij⟩ := hEFin
  induction n generalizing E f with
  | zero =>
    have hE0 : E = ∅ := ZFSet.ext fun x => ⟨fun hx => by
      obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim,
      fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    rw [hE0, ZFSet.sUnion_empty]; exact isFiniteIn_empty
  | succ k ih =>
    obtain ⟨F₀, hF₀E, hE'M, hf'M, hf'Bij⟩ := b2_isBijection_sdiff_singleton hEM hfM hfBij
    have hU' : IsFiniteIn M (ZFSet.sUnion (E \ {F₀})) :=
      ih hE'M (fun F hF => hMemFin F (ZFSet.mem_sdiff.mp hF).1) _ hf'M hf'Bij
    have hEq : ZFSet.sUnion E = F₀ ∪ ZFSet.sUnion (E \ {F₀}) := by
      ext z; simp only [ZFSet.mem_sUnion, ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_singleton]
      constructor
      · rintro ⟨F, hFE, hzF⟩
        by_cases hEq' : F = F₀
        · exact Or.inl (hEq' ▸ hzF)
        · exact Or.inr ⟨F, ⟨hFE, hEq'⟩, hzF⟩
      · rintro (hz | ⟨F, ⟨hFE, _⟩, hzF⟩)
        · exact ⟨F₀, hF₀E, hz⟩
        · exact ⟨F, hFE, hzF⟩
    rw [hEq]
    exact isFiniteIn_union (TransitiveModel.trans hEM hF₀E) (TransitiveModel.sUnion_mem hE'M)
      (hMemFin F₀ hF₀E) hU'

/-- Every `σ`-centred forcing poset has the countable chain condition in `M`. -/
theorem isSigmaCentredIn_implies_hasCCC (poset : ForcingPoset M)
    (hSC : IsSigmaCentredIn M poset) : HasCCC M poset := by
  obtain ⟨𝒞, h𝒞M, ⟨e, heM, heInj⟩, hCentred, hCov⟩ := hSC
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  intro A hAM ⟨hASub, hAAnti⟩
  -- Map each `p ∈ A` to the least `n ∈ ω` such that `∃ C ∈ 𝒞, (C, n) ∈ e ∧ p ∈ C`.
  let g := ZFSet.sep (fun pr => ∃ p ∈ A, ∃ n ∈ ZFSet.omega.{u}, pr = ZFSet.pair p n ∧
      (∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ p ∈ C) ∧
      ∀ m ∈ n, ∀ C ∈ 𝒞, ZFSet.pair C m ∈ e → p ∉ C) (ZFSet.prod A ZFSet.omega.{u})
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair p n ∧
          (∃ C ∈ ρ 3, ZFSet.pair C n ∈ ρ 4 ∧ p ∈ C) ∧
          ∀ m ∈ n, ∀ C ∈ ρ 3, ZFSet.pair C m ∈ ρ 4 → p ∉ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.mem 2 0))).and
         (PureDelta0.ball 0 (PureDelta0.ball 6
           ((PureDelta0.pair_mem 0 1 8).imp (PureDelta0.mem 3 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, ZFSet.omega, 𝒞, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hW)
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ n hn h1 h2 => ?_⟩
  · obtain ⟨C₀, hC₀𝒞, hpC₀⟩ := hCov p (hASub hp)
    obtain ⟨n₀, hC₀n₀, _⟩ := heInj.1.2 C₀ hC₀𝒞
    have hn₀W := (ZFSet.pair_mem_prod.mp (heInj.1.1 hC₀n₀)).2
    let S : Set Ordinal.{u} :=
      { rk | ∃ n ∈ ZFSet.omega.{u}, rk = n.rank ∧ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ p ∈ C }
    obtain ⟨n, hnW, hnrk, C, hC𝒞, hCn, hpC⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨n₀.rank, n₀, hn₀W, rfl, C₀, hC₀𝒞, hC₀n₀, hpC₀⟩
    have hMin : ∀ m ∈ n, ∀ C' ∈ 𝒞, ZFSet.pair C' m ∈ e → p ∉ C' := fun m hm C' hC' hC'm hpC' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨m, isOrdinal_omega.isTransitive _ hnW hm, rfl, C', hC', hC'm, hpC'⟩
        (hnrk ▸ ZFSet.rank_lt_of_mem hm)
    refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hnW⟩, p, hp, n, hnW, rfl,
      ⟨C, hC𝒞, hCn, hpC⟩, hMin⟩, fun n' hn' => ?_⟩
    obtain ⟨_, _, _, _, hn'W, hpq, ⟨C', hC', hC'n', hpC'⟩, hMin'⟩ := ZFSet.mem_sep.mp hn'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn'W)
        (isOrdinal_omega.mem hnW) with hlt | heq | hgt
    · exact (hMin n' hlt C' hC' hC'n' hpC').elim
    · exact heq
    · exact (hMin' n hgt C hC𝒞 hCn hpC).elim
  · obtain ⟨_, _, _, _, _, hpq1, ⟨C₁, hC₁, hC₁n, hp₁C₁⟩, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hpq2, ⟨C₂, hC₂, hC₂n, hp₂C₂⟩, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
    have hCEq : C₁ = C₂ := heInj.2 C₁ hC₁ C₂ hC₂ n hn hC₁n hC₂n
    subst hCEq
    by_contra hne
    have hPairM : ({p₁, p₂} : ZFSet.{u}) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.trans hAM hp₁) (TransitiveModel.trans hAM hp₂)
    have hPairFin : IsFiniteIn M ({p₁, p₂} : ZFSet.{u}) := by
      have h1 : ({p₁, p₂} : ZFSet.{u}) = insert p₁ (insert p₂ ∅) := by
        ext z; simp [ZFSet.mem_insert_iff]
      rw [h1]
      exact isFiniteIn_insert (TransitiveModel.trans hAM hp₁)
        (TransitiveModel.insert_mem (TransitiveModel.trans hAM hp₂) (TransitiveModel.empty_mem M))
        (isFiniteIn_insert (TransitiveModel.trans hAM hp₂) (TransitiveModel.empty_mem M)
          isFiniteIn_empty)
    obtain ⟨q, hqP, hqLe⟩ := (hCentred C₁ hC₁).2 {p₁, p₂} hPairM
      (fun z hz => (ZFSet.mem_pair.mp hz).elim (· ▸ hp₁C₁) (· ▸ hp₂C₂)) hPairFin
    exact hAAnti p₁ hp₁ p₂ hp₂ hne ⟨q, hqP, hqLe p₁ (ZFSet.mem_pair.mpr (Or.inl rfl)),
      hqLe p₂ (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

/-- Parity function `par : ω → {0, 1}` in `M` with `par(n) = 0` for even `n` and `1` for odd `n`. -/
private theorem b2_exists_omega_parity :
    ∃ par ∈ M, IsFunction par ∧ dom par = ZFSet.omega ∧
      ∀ n : ℕ, apply par (zfNat.{u} n) = if n % 2 = 0 then ∅ else zfNat.{u} 1 := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let parStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if ∃ k ∈ n, n = insert k k ∧ ZFSet.pair k ∅ ∈ r then zfNat.{u} 1 else ∅
  have hParDef : Definable3 M (fun n r y => y = parStep n r) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ZFSet.pair k (ρ 3) ∈ ρ 1) ∧ ρ 2 = ρ 4) ∨
        ((∀ k ∈ ρ 0, ¬ (ρ 0 = insert k k ∧ ZFSet.pair k (ρ 3) ∈ ρ 1)) ∧
          ρ 2 = ρ 3)) :=
      (((PureDelta0.bex 0 ((PureDelta0.isSucc 0 1).and (PureDelta0.pair_mem 0 4 2))).and
        (PureDelta0.eq 2 4)).or
       ((PureDelta0.ball 0 (((PureDelta0.isSucc 0 1).and (PureDelta0.pair_mem 0 4 2)).not)).and
        (PureDelta0.eq 2 3)))
    have hD := hRaw.toDefinable3 (M := M) [∅, zfNat.{u} 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact TransitiveModel.empty_mem M
      · exact TransitiveModel.trans hW (zfNat_mem_omega 1))
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    dsimp only [parStep]; split_ifs with h
    · exact ⟨fun h' => h'.elim And.right (fun ⟨hno, _⟩ =>
        let ⟨k, hk, h1, h2⟩ := h; (hno k hk ⟨h1, h2⟩).elim),
        fun hEq => Or.inl ⟨h, hEq⟩⟩
    · exact ⟨fun h' => h'.elim (fun ⟨hex, _⟩ => (h hex).elim) And.right,
        fun hEq => Or.inr ⟨fun k hk ⟨h1, h2⟩ => h ⟨k, hk, h1, h2⟩, hEq⟩⟩
  have hParMem : ∀ n ∈ M, ∀ r ∈ M, parStep n r ∈ M := fun _ _ _ _ => by
    dsimp only [parStep]; split_ifs
    · exact TransitiveModel.trans hW (zfNat_mem_omega 1)
    · exact TransitiveModel.empty_mem M
  let par := wfRecGraph parStep ZFSet.omega
  have hParM : par ∈ M := wfRecGraph_mem hParMem hParDef hW
  have hParFn : IsFunction par := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl
  have hParDom : dom par = ZFSet.omega := by
    ext n; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      obtain ⟨n', hn', hp⟩ := mem_wfRecGraph.mp hy
      exact (ZFSet.pair_inj.mp hp).1 ▸ hn'
    · intro hn; exact ⟨wfRec parStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩
  refine ⟨par, hParM, hParFn, hParDom, fun n => ?_⟩
  induction n with
  | zero =>
    have hApp := apply_eq_of_mem hParFn (mem_wfRecGraph.mpr ⟨∅, ZFSet.omega_zero, rfl⟩)
    change apply par ∅ = _
    rw [hApp, wfRec_eq]; dsimp only [parStep]; simp
  | succ n ih =>
    have hApp := apply_eq_of_mem hParFn
      (mem_wfRecGraph.mpr ⟨zfNat (n + 1), zfNat_mem_omega (n + 1), rfl⟩)
    rw [hApp, wfRec_eq]; dsimp only [parStep]
    have hIff : (∃ k ∈ zfNat.{u} (n + 1), zfNat.{u} (n + 1) = insert k k ∧
        ZFSet.pair k ∅ ∈ wfRecGraph parStep (zfNat.{u} (n + 1))) ↔ n % 2 = 0 := by
      constructor
      · rintro ⟨k, hk, hEq, hMem⟩
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hk)
        have hjn : j = n := Nat.succ.inj (zfNat_injective hEq.symm)
        subst hjn
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hMem
        obtain ⟨rfl, h0⟩ := ZFSet.pair_inj.mp hp
        have hVal := (apply_eq_of_mem hParFn (mem_wfRecGraph.mpr
          ⟨zfNat j, zfNat_mem_omega j, rfl⟩)).trans h0.symm
        rw [ih] at hVal; split_ifs at hVal with hm
        · exact hm
        · exact (ZFSet.notMem_empty (zfNat.{u} 0)
            (hVal ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      · intro hm
        refine ⟨zfNat n, ZFSet.mem_insert _ _, rfl, ?_⟩
        have hVal : wfRec parStep (zfNat n) = ∅ := by
          rw [← apply_eq_of_mem hParFn
            (mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩), ih]
          simp [hm]
        exact mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, hVal ▸ rfl⟩
    have hModSucc : (n + 1) % 2 = 0 ↔ n % 2 ≠ 0 := by omega
    split_ifs with h1 h2 h2
    · exact (hModSucc.mp h2 (hIff.mp h1)).elim
    · rfl
    · rfl
    · exact (h1 (hIff.mpr (Classical.not_not.mp (mt hModSucc.mpr h2)))).elim

/-- Every infinite subset `A ⊆ ω` in `M` can be split into two disjoint infinite subsets in `M`
(its even- and odd-indexed elements in increasing order). -/
private theorem exists_split_of_isInfiniteSubOmega {A : ZFSet.{u}}
    (hAM : A ∈ M) (hAInf : IsInfiniteSubOmega A) :
    ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
      S ⊆ A ∧ IsInfiniteSubOmega S ∧ IsInfiniteSubOmega (A \ S) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  -- Enumerate `A` in strictly increasing order `g : ω → A` via `wfRec`.
  let stepA : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun _ r =>
    open Classical in
    let P (x : ZFSet.{u}) : Prop := x ∈ A ∧ ∀ y ∈ ran r, y ∈ x
    if h : ∃ x, P x then
      let S : Set Ordinal.{u} := { γ | ∃ x, P x ∧ γ = x.rank }
      (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S
        (let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩)).toZFSet
    else ∅
  have hStepDef : Definable3 M (fun _ r y => y = stepA ∅ r) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((ρ 2 ∈ ρ 3 ∧ (∀ z ∈ ran (ρ 1), z ∈ ρ 2)) ∧
          ∀ x ∈ ρ 2, ¬ (x ∈ ρ 3 ∧ ∀ z ∈ ran (ρ 1), z ∈ x)) ∨
        ((∀ x ∈ ρ 3, ¬ ∀ z ∈ ran (ρ 1), z ∈ x) ∧ ρ 2 = ∅)) :=
      ((((PureDelta0.mem 2 3).and (PureDelta0.ball_ran 1 (PureDelta0.mem 0 3))).and
        (PureDelta0.ball 2 (((PureDelta0.mem 0 4).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not))).or
       ((PureDelta0.ball 3 ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).not)).and
        (PureDelta0.isEmpty 2)))
    have hD := hRaw.toDefinable3 (M := M) [A] (by simp [hAM])
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    dsimp only [stepA]
    split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ A ∧ ∀ z ∈ ran (ρ 1), z ∈ x) ∧ γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem (hAInf.1 hx₀P.1)).toZFSet_rank_eq]
      rw [hMinEq]
      constructor
      · rintro (⟨hP2, hlt2⟩ | ⟨hno, _⟩)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (hAInf.1 hP2.1))
            (isOrdinal_omega.mem (hAInf.1 hx₀P.1)) with hlt | heq | hgt
          · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨ρ 2, hP2, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
          · exact heq
          · exact (hlt2 x₀ hgt hx₀P).elim
        · exact (hno x₀ hx₀P.1 hx₀P.2).elim
      · rintro rfl
        exact Or.inl ⟨hx₀P, fun x hx hPx =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u}))
            S ⟨x, hPx, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hx)⟩
    · constructor
      · rintro (⟨hP2, _⟩ | ⟨_, h0⟩)
        · exact (h ⟨ρ 2, hP2⟩).elim
        · exact h0
      · intro h0; exact Or.inr ⟨fun x hx hall => h ⟨x, hx, hall⟩, h0⟩
  have hStepMem : ∀ n ∈ M, ∀ r ∈ M, stepA n r ∈ M := fun _ _ r _ => by
    dsimp only [stepA]
    split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ A ∧ ∀ z ∈ ran r, z ∈ x) ∧ γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem (hAInf.1 hx₀P.1)).toZFSet_rank_eq]
      exact hMinEq ▸ TransitiveModel.trans hAM hx₀P.1
    · exact TransitiveModel.empty_mem M
  have hStepDef' : Definable3 M (fun n r y => y = stepA n r) := hStepDef
  let g := wfRecGraph stepA ZFSet.omega
  have hgM : g ∈ M := wfRecGraph_mem hStepMem hStepDef' hW
  have hgFn : IsFunction g := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl
  have hgApp : ∀ n : ℕ, apply g (zfNat.{u} n) = wfRec stepA (zfNat.{u} n) := fun n =>
    apply_eq_of_mem hgFn (mem_wfRecGraph.mpr ⟨zfNat.{u} n, zfNat_mem_omega n, rfl⟩)
  have hgProps : ∀ n : ℕ, apply g (zfNat.{u} n) ∈ A ∧
      ∀ k < n, apply g (zfNat.{u} k) ∈ apply g (zfNat.{u} n) := by
    intro n; induction n using Nat.strongRecOn with
    | ind n ih =>
      have hB : ∃ B ∈ ZFSet.omega, ∀ y ∈ ran (wfRecGraph stepA (zfNat.{u} n)), y ∈ B := by
        cases n with
        | zero =>
          refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy; obtain ⟨_, hk, _⟩ := mem_wfRecGraph.mp hky
          exact (ZFSet.notMem_empty _ hk).elim
        | succ m =>
          have hm := ih m (Nat.lt_succ_self m)
          refine ⟨insert (apply g (zfNat.{u} m)) (apply g (zfNat.{u} m)),
            ZFSet.omega_succ (hAInf.1 hm.1), fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy; obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hky
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hk')
          rw [← hgApp j]
          rcases Nat.lt_succ_iff_lt_or_eq.mp (zfNat_mem_iff.mp hk') with hlt | rfl
          · exact ZFSet.mem_insert_of_mem _ (hm.2 j hlt)
          · exact ZFSet.mem_insert _ _
      obtain ⟨B, hBW, hBgt⟩ := hB
      obtain ⟨x₁, hx₁A, hx₁B⟩ := hAInf.2 B hBW
      have hex : ∃ x, x ∈ A ∧ ∀ y ∈ ran (wfRecGraph stepA (zfNat.{u} n)), y ∈ x :=
        ⟨x₁, hx₁A, fun y hy =>
          (isOrdinal_omega.mem (hAInf.1 hx₁A)).isTransitive _ hx₁B (hBgt y hy)⟩
      rw [hgApp n, wfRec_eq]; dsimp only [stepA]; split_ifs with hcond
      swap; · exact (hcond hex).elim
      let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ A ∧
            ∀ y ∈ ran (wfRecGraph stepA (zfNat.{u} n)), y ∈ x) ∧ γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := hcond; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem (hAInf.1 hx₀P.1)).toZFSet_rank_eq]
      rw [hMinEq]
      exact ⟨hx₀P.1, fun k hkn => hgApp k ▸ hx₀P.2 _ (mem_ran.mpr ⟨zfNat k,
        mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_iff.mpr hkn, rfl⟩⟩)⟩
  obtain ⟨par, hParM, hParFn, hParDom, hParVal⟩ := b2_exists_omega_parity (M := M)
  -- Let `S = { x ∈ A | ∃ n ∈ ω, (n, x) ∈ g ∧ (n, 1) ∈ par }`.
  let S := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ g ∧
      ZFSet.pair n (zfNat.{u} 1) ∈ par) A
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ZFSet.pair n (ρ 0) ∈ ρ 2 ∧ ZFSet.pair n (ρ 3) ∈ ρ 4) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 5))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, g, zfNat.{u} 1, par] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact hgM
      · exact TransitiveModel.trans hW (zfNat_mem_omega 1)
      · exact hParM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hAM
  have hGge : ∀ n : ℕ, zfNat.{u} n ⊆ apply g (zfNat.{u} n) := by
    intro n; induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      have hlt := (hgProps (n + 1)).2 n (Nat.lt_succ_self n)
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · have hord := isOrdinal_omega.mem (hAInf.1 (hgProps (n + 1)).1)
        have hordn := isOrdinal_omega.mem (hAInf.1 (hgProps n).1)
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega n)) hordn
          with h1 | heq | h2
        · exact hord.isTransitive _ hlt h1
        · rwa [heq]
        · exact (ZFSet.mem_irrefl _ (ih h2)).elim
      · exact (isOrdinal_omega.mem (hAInf.1 (hgProps (n + 1)).1)).isTransitive _ hlt (ih hzn)
  have h1ne0 : zfNat.{u} 1 ≠ ∅ := fun h =>
    ZFSet.notMem_empty (zfNat.{u} 0) (h ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))
  refine ⟨S,
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, fun x hx => hAInf.1 (ZFSet.sep_subset hx)⟩,
    ZFSet.sep_subset, ⟨fun x hx => hAInf.1 (ZFSet.sep_subset hx), fun N hNW => ?_⟩,
    ⟨fun x hx => hAInf.1 (ZFSet.mem_sdiff.mp hx).1, fun N hNW => ?_⟩⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
    let m := 2 * k + 1
    have hMemG : ZFSet.pair (zfNat m) (apply g (zfNat m)) ∈ g :=
      hgApp m ▸ mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩
    have hMemPar : ZFSet.pair (zfNat m) (zfNat 1) ∈ par := by
      have h := pair_apply_mem hParFn (hParDom.symm ▸ zfNat_mem_omega m)
      rw [hParVal m] at h; simpa [m] using h
    refine ⟨apply g (zfNat m), ZFSet.mem_sep.mpr ⟨(hgProps m).1, zfNat m, zfNat_mem_omega m,
      hMemG, hMemPar⟩, hGge m (zfNat_mem_iff.mpr (by omega))⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
    let m := 2 * k + 2
    refine ⟨apply g (zfNat m), ZFSet.mem_sdiff.mpr ⟨(hgProps m).1, fun hInS => ?_⟩,
      hGge m (zfNat_mem_iff.mpr (by omega))⟩
    obtain ⟨_, nW, hnW, hng, hnPar⟩ := ZFSet.mem_sep.mp hInS
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hnW
    have hgj : apply g (zfNat j) = apply g (zfNat m) := apply_eq_of_mem hgFn hng
    have hjm : j = m := by
      rcases Nat.lt_trichotomy j m with hlt | heq | hgt
      · exact (ZFSet.mem_irrefl _ (hgj ▸ (hgProps m).2 j hlt)).elim
      · exact heq
      · exact (ZFSet.mem_irrefl _ (hgj.symm ▸ (hgProps j).2 m hgt)).elim
    subst hjm
    have hPar0 := (apply_eq_of_mem hParFn hnPar).symm.trans (hParVal m)
    have hMod : m % 2 = 0 := by omega
    simp only [hMod, ↓reduceIte] at hPar0
    exact h1ne0 hPar0

/-! ### Pure ZFC Implications Between the Cardinal Characteristics and Martin's Axioms -/

/-- `CH` implies `𝔰 = ℵ₁` (the family of all infinite subsets of `ω` has size `ℵ₁` and splits
every infinite subset of `ω`). -/
theorem chIn_implies_splittingNumberEqAleph1In (hCH : CHIn M) : SplittingNumberEqAleph1In M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  let 𝒮 := ZFSet.sep IsInfiniteSubOmega (TransitiveModel.powersetIn M ZFSet.omega)
  have h𝒮M : 𝒮 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∧ ∀ N ∈ ρ 1, ∃ n ∈ ρ 0, N ∈ n) :=
      (PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega] (by simp [hW])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]; rfl) hPW
  refine ⟨𝒮, h𝒮M, fun S hS => (ZFSet.mem_sep.mp hS).2,
    hasInjectionIn_trans h𝒮M hPW aleph1In_mem (hasInjectionIn_of_subset h𝒮M ZFSet.sep_subset) hCH,
    fun A hAP hAInf => ?_⟩
  obtain ⟨S, hSP, hSA, hSInf, hASInf⟩ :=
    exists_split_of_isInfiniteSubOmega (TransitiveModel.trans hPW hAP) hAInf
  have hInter : A ∩ S = S := ZFSet.ext fun z =>
    ⟨fun hz => (ZFSet.mem_inter.mp hz).2, fun hz => ZFSet.mem_inter.mpr ⟨hSA hz, hz⟩⟩
  exact ⟨S, ZFSet.mem_sep.mpr ⟨hSP, hSInf⟩, by rw [hInter]; exact hSInf, hASInf⟩

/-- Diagonal sequence `seq : ω → ω` for a countably enumerated SFIP family `ℱ`. -/
private theorem b2_diag_sfip_seq {ℱ e : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hSFIP : HasSFIPIn M ℱ) (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc ZFSet.omega ℱ e) :
    ∃ seq ∈ M, IsFunction seq ∧ dom seq = ZFSet.omega ∧
      ∀ n : ℕ, apply seq (zfNat.{u} n) ∈ ZFSet.omega ∧
        (∀ k < n, apply seq (zfNat.{u} k) ∈ apply seq (zfNat.{u} n)) ∧
        (∀ k ≤ n, apply seq (zfNat.{u} n) ∈ apply e (zfNat.{u} k)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let pickStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    let P (x : ZFSet.{u}) : Prop := x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
      ∀ k ∈ ZFSet.omega, k ⊆ n → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X
    if h : ∃ x, P x then
      let S : Set Ordinal.{u} := { γ | ∃ x, P x ∧ γ = x.rank }
      (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S
        (let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩)).toZFSet
    else ∅
  have hStepDef : Definable3 M (fun n r x => x = pickStep n r) := by
    let Ppred (ix in_ ir iw iF ie : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ ix ∈ ρ iw ∧ (∀ y ∈ ran (ρ ir), y ∈ ρ ix) ∧
        ∀ k ∈ ρ iw, k ⊆ ρ in_ → ∀ X ∈ ρ iF, ZFSet.pair k X ∈ ρ ie →
          ρ ix ∈ X) :=
      (PureDelta0.mem ix iw).and ((PureDelta0.ball_ran ir (PureDelta0.mem 0 (ix + 1))).and
        (PureDelta0.ball iw ((PureDelta0.subset 0 (in_ + 1)).imp
          (PureDelta0.ball (iF + 1) ((PureDelta0.pair_mem 1 0 (ie + 2)).imp
            (PureDelta0.mem (ix + 2) 0))))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((ρ 2 ∈ ρ 3 ∧ (∀ y ∈ ran (ρ 1), y ∈ ρ 2) ∧
          ∀ k ∈ ρ 3, k ⊆ ρ 0 → ∀ X ∈ ρ 4, ZFSet.pair k X ∈ ρ 5 → ρ 2 ∈ X) ∧
          ∀ z ∈ ρ 2, ¬ (z ∈ ρ 3 ∧ (∀ y ∈ ran (ρ 1), y ∈ z) ∧
            ∀ k ∈ ρ 3, k ⊆ ρ 0 → ∀ X ∈ ρ 4, ZFSet.pair k X ∈ ρ 5 → z ∈ X)) ∨
        ((∀ z ∈ ρ 3, ¬ (z ∈ ρ 3 ∧ (∀ y ∈ ran (ρ 1), y ∈ z) ∧
            ∀ k ∈ ρ 3, k ⊆ ρ 0 → ∀ X ∈ ρ 4, ZFSet.pair k X ∈ ρ 5 → z ∈ X)) ∧
          ρ 2 = ∅)) :=
      ((Ppred 2 0 1 3 4 5).and (PureDelta0.ball 2 (Ppred 0 1 2 4 5 6).not)).or
        ((PureDelta0.ball 3 (Ppred 0 1 2 4 5 6).not).and (PureDelta0.isEmpty 2))
    have hD := hRaw.toDefinable3 (M := M) [ZFSet.omega, ℱ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    dsimp only [pickStep]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (ρ 1), y ∈ x) ∧
          ∀ k ∈ ZFSet.omega, k ⊆ ρ 0 → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
      rw [hMinEq]
      constructor
      · rintro (⟨hP2, hlt2⟩ | ⟨hno, _⟩)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hP2.1)
            (isOrdinal_omega.mem hx₀P.1) with hlt | heq | hgt
          · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨ρ 2, hP2, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
          · exact heq
          · exact (hlt2 x₀ hgt hx₀P).elim
        · exact (hno x₀ hx₀P.1 hx₀P).elim
      · rintro rfl
        exact Or.inl ⟨hx₀P, fun z hz hPz =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u}))
            S ⟨z, hPz, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hz)⟩
    · constructor
      · rintro (⟨hP2, _⟩ | ⟨_, h0⟩)
        · exact (h ⟨ρ 2, hP2⟩).elim
        · exact h0
      · intro h0; exact Or.inr ⟨fun z _ hPz => h ⟨z, hPz⟩, h0⟩
  have hStepMem : ∀ n ∈ M, ∀ r ∈ M, pickStep n r ∈ M := fun n _ r _ => by
    dsimp only [pickStep]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
          ∀ k ∈ ZFSet.omega, k ⊆ n → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
      exact hMinEq ▸ TransitiveModel.trans hW hx₀P.1
    · exact TransitiveModel.empty_mem M
  let seq := wfRecGraph pickStep ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hStepMem hStepDef hW
  have hSeqFn : IsFunction seq := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl
  have hSeqDom : dom seq = ZFSet.omega := by
    ext n; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      obtain ⟨n', hn', hp⟩ := mem_wfRecGraph.mp hy
      exact (ZFSet.pair_inj.mp hp).1 ▸ hn'
    · intro hn; exact ⟨wfRec pickStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩
  have hSeqApp : ∀ n : ℕ, apply seq (zfNat.{u} n) = wfRec pickStep (zfNat.{u} n) := fun n =>
    apply_eq_of_mem hSeqFn (mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩)
  refine ⟨seq, hSeqM, hSeqFn, hSeqDom, fun n => ?_⟩
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have hB : ∃ B ∈ ZFSet.omega, ∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ B := by
      cases n with
      | zero =>
        refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
        obtain ⟨k, hky⟩ := mem_ran.mp hy; obtain ⟨_, hk, _⟩ := mem_wfRecGraph.mp hky
        exact (ZFSet.notMem_empty _ hk).elim
      | succ m =>
        have hm := ih m (Nat.lt_succ_self m)
        refine ⟨insert (apply seq (zfNat m)) (apply seq (zfNat m)), ZFSet.omega_succ hm.1,
          fun y hy => ?_⟩
        obtain ⟨k, hky⟩ := mem_ran.mp hy; obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hky
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hk')
        rw [← hSeqApp j]
        rcases Nat.lt_succ_iff_lt_or_eq.mp (zfNat_mem_iff.mp hk') with hlt | rfl
        · exact ZFSet.mem_insert_of_mem _ (hm.2.1 j hlt)
        · exact ZFSet.mem_insert _ _
    obtain ⟨B, hBW, hBgt⟩ := hB
    have hn1M : zfNat.{u} (n + 1) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (n + 1))
    let en := restrict e (zfNat.{u} (n + 1))
    have henM : en ∈ M := restrict_mem heM hn1M
    have henFunc : ZFSet.IsFunc (zfNat.{u} (n + 1)) ℱ en := by
      refine ⟨fun pr hpr => ?_, fun i hi => ?_⟩
      · obtain ⟨hpre, i, hi, X, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (heFunc.1 hpre)).2⟩
      · obtain ⟨X, hiX, hu⟩ := heFunc.2 i
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hi)
        exact ⟨X, mem_restrict.mpr ⟨hiX, i, hi, X, rfl⟩,
          fun X' hX' => hu X' (mem_restrict.mp hX').1⟩
    let Fn := ran en
    have hFnM : Fn ∈ M := ran_mem henM
    have hFnSub : Fn ⊆ ℱ := fun X hX =>
      let ⟨i, hiX⟩ := mem_ran.mp hX; (ZFSet.pair_mem_prod.mp (henFunc.1 hiX)).2
    have hFnNe : Fn ≠ ∅ := fun h0 => by
      obtain ⟨X, h0X, _⟩ := henFunc.2 (zfNat 0) (zfNat_mem_iff.mpr (by omega))
      exact ZFSet.notMem_empty X (h0 ▸ mem_ran.mpr ⟨zfNat 0, h0X⟩)
    have hFnFin : IsFiniteIn M Fn := isFiniteIn_ran_of_finSeq' hℱM henM henFunc
    obtain ⟨x₁, hx₁W, hx₁B, hx₁Fn⟩ := hSFIP.2.2 Fn hFnM hFnSub hFnNe hFnFin B hBW
    have hex : ∃ x, x ∈ ZFSet.omega ∧
        (∀ y ∈ ran (wfRecGraph pickStep (zfNat n)), y ∈ x) ∧
        ∀ k ∈ ZFSet.omega, k ⊆ zfNat n → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X := by
      refine ⟨x₁, hx₁W,
        fun y hy => (isOrdinal_omega.mem hx₁W).isTransitive _ hx₁B (hBgt y hy),
        fun k hkW hkn X _ hkX => ?_⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkW
      have hjn : j ≤ n := by
        by_contra hgt
        exact ZFSet.mem_irrefl _ (hkn (zfNat_mem_iff.mpr (by omega : n < j)))
      have hXFn : X ∈ Fn := mem_ran.mpr ⟨zfNat j, mem_restrict.mpr
        ⟨hkX, zfNat j, zfNat_mem_iff.mpr (by omega), X, rfl⟩⟩
      exact hx₁Fn X hXFn
    rw [hSeqApp n, wfRec_eq]; dsimp only [pickStep]; split_ifs with hcond
    swap; · exact (hcond hex).elim
    let S : Set Ordinal.{u} :=
      { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (wfRecGraph pickStep (zfNat n)), y ∈ x) ∧
        ∀ k ∈ ZFSet.omega, k ⊆ zfNat n → ∀ X ∈ ℱ, ZFSet.pair k X ∈ e → x ∈ X) ∧
        γ = x.rank }
    have hSne : S.Nonempty := let ⟨x, hx⟩ := hcond; ⟨x.rank, x, hx, rfl⟩
    obtain ⟨x₀, hx₀P, hx₀r⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMinEq :
        (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
      rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
    rw [hMinEq]
    refine ⟨hx₀P.1, fun k hkn => hSeqApp k ▸ hx₀P.2.1 _ (mem_ran.mpr ⟨zfNat k,
        mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_iff.mpr hkn, rfl⟩⟩),
      fun k hkn => hx₀P.2.2 (zfNat k) (zfNat_mem_omega k) (fun z hz => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hz)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hkn))
        (apply e (zfNat k)) (apply_mem_codomain heFunc (zfNat_mem_omega k))
        (pair_apply_mem (isFunction_of_isFunc heFunc)
          ((dom_eq_of_isFunc heFunc).symm ▸ zfNat_mem_omega k))⟩

/-- `CH` implies `𝔭 = 𝔠` (every family of size `< 𝔠 = ℵ₁` is countable, and any countable
SFIP family has an infinite pseudo-intersection by diagonalization). -/
theorem chIn_implies_pseudoIntersectionNumberEqContinuumIn (hCH : CHIn M) :
    PseudoIntersectionNumberEqContinuumIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  intro κ hκM hκOrd hκLt ℱ hℱM hℱκ hSFIP
  have hκ1 : κ ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_aleph1In (M := M)) with
      hlt | rfl | hgt
    · exact hlt
    · exact (hκLt hCH).elim
    · exact (hκLt (hasInjectionIn_trans hPW aleph1In_mem hκM hCH
        (hasInjectionIn_of_subset aleph1In_mem (hκOrd.isTransitive _ hgt)))).elim
  have hℱCnt : IsCountableIn M ℱ :=
    isCountableIn_of_hasInjectionIn hℱM hκM hℱκ (isCountableIn_of_mem_aleph1In hκ1)
  obtain ⟨X₀, hX₀ℱ⟩ : ∃ X₀, X₀ ∈ ℱ := by
    by_contra hNo; push Not at hNo
    exact hSFIP.2.1 (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨e, heFuns, heRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hℱM hℱM (fun _ h => h) hℱCnt hX₀ℱ
  obtain ⟨heM, heFunc⟩ := (TransitiveModel.mem_funsIn hW hℱM).mp heFuns
  obtain ⟨seq, hSeqM, hSeqFn, hSeqDom, hSeqProps⟩ :=
    b2_diag_sfip_seq hℱM hSFIP heM heFunc
  have hRanSub : ran seq ⊆ ZFSet.omega := fun x hx => by
    obtain ⟨w, hwx⟩ := mem_ran.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hSeqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
    rw [← apply_eq_of_mem hSeqFn hwx]; exact (hSeqProps n).1
  have hGe : ∀ n : ℕ, zfNat.{u} n ⊆ apply seq (zfNat.{u} n) := by
    intro n; induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      have hlt := (hSeqProps (n + 1)).2.1 n (Nat.lt_succ_self n)
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · have hord := isOrdinal_omega.mem (hSeqProps (n + 1)).1
        have hordn := isOrdinal_omega.mem (hSeqProps n).1
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega n)) hordn
          with h1 | heq | h2
        · exact hord.isTransitive _ hlt h1
        · rwa [heq]
        · exact (ZFSet.mem_irrefl _ (ih h2)).elim
      · exact (isOrdinal_omega.mem (hSeqProps (n + 1)).1).isTransitive _ hlt (ih hzn)
  refine ⟨ran seq, (TransitiveModel.mem_powersetIn hW).mpr ⟨ran_mem hSeqM, hRanSub⟩,
    ⟨hRanSub, fun N hNW => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
      exact ⟨apply seq (zfNat (k + 1)),
        mem_ran.mpr ⟨zfNat (k + 1),
          pair_apply_mem hSeqFn (hSeqDom ▸ zfNat_mem_omega (k + 1))⟩,
        hGe (k + 1) (ZFSet.mem_insert _ _)⟩⟩,
    fun X hXℱ => ?_⟩
  obtain ⟨mW, hmX⟩ := mem_ran.mp (heRan.symm ▸ hXℱ)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heFunc.1 hmX)).1
  have hXEq : apply e (zfNat m) = X := apply_eq_of_mem (isFunction_of_isFunc heFunc) hmX
  refine ⟨apply seq (zfNat m), (hSeqProps m).1, fun x hx hgt => ?_⟩
  obtain ⟨w, hwx⟩ := mem_ran.mp hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hSeqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
  have hxeq : x = apply seq (zfNat n) := (apply_eq_of_mem hSeqFn hwx).symm
  rw [hxeq] at hgt ⊢
  have hmn : m < n := by
    by_contra hle
    rcases Nat.lt_or_eq_of_le (Nat.not_lt.mp hle) with hlt | rfl
    · exact ZFSet.mem_asymm hgt ((hSeqProps m).2.1 n hlt)
    · exact ZFSet.mem_irrefl _ hgt
  exact hXEq ▸ (hSeqProps n).2.2 m (Nat.le_of_lt hmn)

/-- Generic definable transfinite recursion with choice inside `M`: given an ordinal `κ ∈ M`,
a nonempty target set `A ∈ M` (`a₀ ∈ A`), and a `Definable3 M` step predicate `Step α r y`,
if every valid partial sequence `r : α → A` admits some `y ∈ A` with `Step α r y`, then there
exists `f ∈ funsIn M κ A` such that `Step α (restrict f α) (apply f α)` for all `α ∈ κ`. -/
theorem exists_ord_seq_of_step {κ A a₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ A, Step α r y) :
    ∃ f ∈ TransitiveModel.funsIn M κ A, ∀ α ∈ κ, Step α (restrict f α) (apply f α) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have ha₀M : a₀ ∈ M := hTrans hAM ha₀
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hAM
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun α r =>
    open Classical in
    if h : ∃ ξ ∈ θ, ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y then
      let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y }
      apply W (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S
        (let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩)).toZFSet
    else a₀
  have hGMemA : ∀ α r, G α r ∈ A := fun α r => by
    dsimp only [G]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y }
      have hSne : S.Nonempty :=
        let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩
      obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, hy₀A, hξ₀y₀, _⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
        apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
      exact hy₀A
    · exact ha₀
  have hGMem : ∀ α ∈ M, ∀ r ∈ M, G α r ∈ M := fun α _ r _ => hTrans hAM (hGMemA α r)
  have hGDef : Definable3 M (fun α r y => y = G α r) := by
    -- Branch 1: `∃ ξ ∈ θ, (ξ, y) ∈ W ∧ y ∈ A ∧ Step α r y ∧` minimality of `ξ`
    have hB1 : DefinablePred M (fun ρ =>
        ∃ ξ ∈ θ, ZFSet.pair ξ (ρ 2) ∈ W ∧ ρ 2 ∈ A ∧ Step (ρ 0) (ρ 1) (ρ 2) ∧
          ∀ η ∈ ξ, ∀ z ∈ A, ZFSet.pair η z ∈ W → ¬ Step (ρ 0) (ρ 1) z) :=
      (DefinablePred.bex_const hTrans hθM
        ((Delta0Pred.pair_mem_const hTrans hNe hWM 0 3).toDefinable.and
          ((Delta0Pred.mem_const hAM 3).toDefinable.and
            ((hStepDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | n => n)).and
              (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hAM
                ((Delta0Pred.pair_mem_const hTrans hNe hWM 1 0).toDefinable.imp
                  (hStepDef.reindex (fun | 0 => 3 | 1 => 4 | 2 => 0 | n => n)).not))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    -- Branch 2: `(∀ ξ ∈ θ, ∀ z ∈ A, (ξ, z) ∈ W → ¬ Step α r z) ∧ y = a₀`
    have hB2 : DefinablePred M (fun ρ =>
        (∀ ξ ∈ θ, ∀ z ∈ A, ZFSet.pair ξ z ∈ W → ¬ Step (ρ 0) (ρ 1) z) ∧ ρ 2 = a₀) :=
      ((DefinablePred.ball_const hTrans hθM (DefinablePred.ball_const hTrans hAM
          ((Delta0Pred.pair_mem_const hTrans hNe hWM 1 0).toDefinable.imp
            (hStepDef.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | n => n)).not))).and
        ((Delta0Pred.eq hNe 3 0).spec ha₀M).toDefinable).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (hB1.or hB2).of_iff fun ρ _ => ?_
    dsimp only [G]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step (ρ 0) (ρ 1) y }
      have hSne : S.Nonempty :=
        let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩
      obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, hy₀A, hξ₀y₀, hSt₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
        apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
      constructor
      · rintro (⟨ξ, hξθ, hξy, hyA, hSty, hMin⟩ | ⟨hNo, _⟩)
        · have hξEq : ξ = ξ₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξθ) (hθOrd.mem hξ₀θ) with
              hlt | heq | hgt
            · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
                ⟨ξ, hξθ, rfl, ρ 2, hyA, hξy, hSty⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
            · exact heq
            · exact (hMin ξ₀ hgt y₀ hy₀A hξ₀y₀ hSt₀).elim
          exact (isFunction_of_isFunc hWFunc).2 ξ₀ (ρ 2) y₀ (hξEq ▸ hξy) hξ₀y₀
        · exact (hNo ξ₀ hξ₀θ y₀ hy₀A hξ₀y₀ hSt₀).elim
      · rintro rfl
        exact Or.inl ⟨ξ₀, hξ₀θ, hξ₀y₀, hy₀A, hSt₀, fun η hη z hz hηz hStz =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξ₀θ hη, rfl, z, hz, hηz, hStz⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)⟩
    · constructor
      · rintro (⟨ξ, hξθ, hξy, hyA, hSty, _⟩ | ⟨_, hEq⟩)
        · exact (h ⟨ξ, hξθ, ρ 2, hyA, hξy, hSty⟩).elim
        · exact hEq
      · rintro rfl
        exact Or.inr ⟨fun ξ hξ z hz hξz hStz => h ⟨ξ, hξ, z, hz, hξz, hStz⟩, rfl⟩
  let f := wfRecGraph G κ
  have hfM : f ∈ M := wfRecGraph_mem hGMem hGDef hκM
  have hfFunc : ZFSet.IsFunc κ A f := by
    refine ⟨fun p hp => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hα, by rw [wfRec_eq]; exact hGMemA _ _⟩
    · refine ⟨wfRec G α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩, fun y hy => ?_⟩
      obtain ⟨α', _, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  have hfApp : ∀ α ∈ κ, apply f α = wfRec G α := fun α hα =>
    apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  have hfRestr : ∀ α ∈ κ, restrict f α = wfRecGraph G α := fun α hα => by
    ext p; rw [mem_restrict]; constructor
    · rintro ⟨hp, β, hβα, y, rfl⟩
      obtain ⟨β', _, hp'⟩ := mem_wfRecGraph.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
    · intro hp
      obtain ⟨β, hβα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ⟨mem_wfRecGraph.mpr ⟨β, hκOrd.isTransitive _ hα hβα, rfl⟩, β, hβα, wfRec G β, rfl⟩
  refine ⟨f, (TransitiveModel.mem_funsIn hκM hAM).mpr ⟨hfM, hfFunc⟩, fun α hα => ?_⟩
  refine ZFSet.mem_wf.induction (C := fun α => α ∈ κ → Step α (restrict f α) (apply f α)) α
    (fun α ih hα => ?_) hα
  have hrM : restrict f α ∈ M := restrict_mem hfM (hTrans hκM hα)
  have hrFunc : ZFSet.IsFunc α A (restrict f α) :=
    ⟨fun p hp => let ⟨hpf, β, hβα, y, hE⟩ := mem_restrict.mp hp
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨hβα, (ZFSet.pair_mem_prod.mp (hfFunc.1 (hE ▸ hpf))).2⟩,
     fun β hβα => let ⟨y, hβy, hu⟩ := hfFunc.2 β (hκOrd.isTransitive _ hα hβα)
      ⟨y, mem_restrict.mpr ⟨hβy, β, hβα, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
  have hrPrev : ∀ β ∈ α, Step β (restrict (restrict f α) β) (apply (restrict f α) β) := by
    intro β hβα
    have hβκ : β ∈ κ := hκOrd.isTransitive _ hα hβα
    have hRestrEq : restrict (restrict f α) β = restrict f β := by
      ext p; simp only [mem_restrict]
      exact ⟨fun ⟨⟨hpf, _⟩, γ, hγβ, y, hE⟩ => ⟨hpf, γ, hγβ, y, hE⟩,
        fun ⟨hpf, γ, hγβ, y, hE⟩ => ⟨⟨hpf, γ, (hκOrd.mem hα).isTransitive _ hβα hγβ, y, hE⟩,
          γ, hγβ, y, hE⟩⟩
    have hAppEq : apply (restrict f α) β = apply f β :=
      apply_eq_of_mem (isFunction_of_isFunc hrFunc)
        (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfFunc)
          ((dom_eq_of_isFunc hfFunc).symm ▸ hβκ), β, hβα, apply f β, rfl⟩)
    rw [hRestrEq, hAppEq]
    exact ih β hβα hβκ
  obtain ⟨y₁, hy₁A, hSty₁⟩ := hStepEx α hα (restrict f α) hrM hrFunc hrPrev
  obtain ⟨ξ₁, hξ₁θ, hξ₁y₁⟩ := hWSurj y₁ hy₁A
  rw [hfApp α hα, wfRec_eq, ← hfRestr α hα]
  dsimp only [G]
  have hEx : ∃ ξ ∈ θ, ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α (restrict f α) y :=
    ⟨ξ₁, hξ₁θ, y₁, hy₁A, hξ₁y₁, hSty₁⟩
  simp only [hEx, ↓reduceDIte]
  let S : Set Ordinal.{u} :=
    { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α (restrict f α) y }
  have hSne : S.Nonempty := ⟨ξ₁.rank, ξ₁, hξ₁θ, rfl, y₁, hy₁A, hξ₁y₁, hSty₁⟩
  obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, _, hξ₀y₀, hSt₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
  rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
    apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
  exact hSt₀

/-- Specialized `ω`-chain recursion inside `M`: given `A ∈ M`, `a₀ ∈ A`, and a `Definable3 M`
transition predicate `Step n prev y` such that every `(n, prev) ∈ ω × A` has some `y ∈ A` with
`Step n prev y`, there exists `f ∈ funsIn M ω A` with `f(0) = a₀` and `Step n (f n) (f (n+1))`. -/
theorem exists_omega_chain_of_step {A a₀ : ZFSet.{u}} (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ n ∈ ZFSet.omega, ∀ prev ∈ A, ∃ y ∈ A, Step n prev y) :
    ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega A,
      apply f ∅ = a₀ ∧ ∀ n : ℕ, Step (zfNat.{u} n) (apply f (zfNat.{u} n))
        (apply f (zfNat.{u} (n + 1))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have ha₀M : a₀ ∈ M := hTrans hAM ha₀
  let StepOrd : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n r y =>
    (n = ∅ ∧ y = a₀) ∨ (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ A, ZFSet.pair k prev ∈ r ∧ Step k prev y)
  have hStepOrdDef : Definable3 M StepOrd :=
    (((Delta0Pred.isEmpty hTrans hNe 0).and ((Delta0Pred.eq hNe 3 0).spec ha₀M)).toDefinable.or
      (DefinablePred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).toDefinable.and
        (DefinablePred.bex_const hTrans hAM
          ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.and
            (hStepDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | n => n))))))).of_iff fun _ _ => by
      simp only [StepOrd, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨f, hfFuns, hfSpec⟩ := exists_ord_seq_of_step hW isOrdinal_omega hAM ha₀ hStepOrdDef
    (fun n hnW r _ hrFunc _ => by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      cases m with
      | zero => exact ⟨a₀, ha₀, Or.inl ⟨rfl, rfl⟩⟩
      | succ k =>
        obtain ⟨prev, hkp, _⟩ := hrFunc.2 (zfNat k) (ZFSet.mem_insert _ _)
        have hprevA : prev ∈ A := (ZFSet.pair_mem_prod.mp (hrFunc.1 hkp)).2
        obtain ⟨y, hyA, hSty⟩ := hStepEx (zfNat k) (zfNat_mem_omega k) prev hprevA
        exact ⟨y, hyA, Or.inr ⟨zfNat k, ZFSet.mem_insert _ _, rfl, prev, hprevA, hkp, hSty⟩⟩)
  have hfFunc := ((TransitiveModel.mem_funsIn hW hAM).mp hfFuns).2
  refine ⟨f, hfFuns, ?_, fun n => ?_⟩
  · rcases hfSpec ∅ ZFSet.omega_zero with ⟨_, h0⟩ | ⟨k, hk, _⟩
    · exact h0
    · exact (ZFSet.notMem_empty k hk).elim
  · rcases hfSpec (zfNat (n + 1)) (zfNat_mem_omega (n + 1)) with
      ⟨h0, _⟩ | ⟨k, hk, hEq, prev, _, hkp, hSt⟩
    · exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert _ _)).elim
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hk)
      have hjn : j = n := Nat.succ.inj (zfNat_injective hEq.symm)
      subst hjn
      have hprevEq : prev = apply f (zfNat j) :=
        (apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_restrict.mp hkp).1).symm
      exact hprevEq ▸ hSt

/-- Internal Rasiowa–Sikorski lemma inside `M`: for any forcing poset `poset` and any countable
family `𝒟 ∈ M` of dense sets, there exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
theorem exists_filter_of_isCountableIn (poset : ForcingPoset M) {𝒟 : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Cnt : IsCountableIn M 𝒟) (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
      (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  by_cases h𝒟Empty : 𝒟 = ∅
  · let H0 := ZFSet.sep (fun q => poset.Le poset.one q) poset.P
    have hH0M : H0 ∈ M := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M) [poset.one, poset.le]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact poset.one_mem
          · exact poset.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
    exact ⟨H0, hH0M, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
      fun p hp q hq hle => ZFSet.mem_sep.mpr ⟨hq, poset.le_trans (ZFSet.mem_sep.mp hp).2 hle⟩,
      fun p hp q hq => ⟨poset.one,
        ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp).2, (ZFSet.mem_sep.mp hq).2⟩,
      fun D hD => (ZFSet.notMem_empty D (h𝒟Empty ▸ hD)).elim⟩
  obtain ⟨D₀, hD₀⟩ : ∃ D₀, D₀ ∈ 𝒟 := by
    by_contra hNo; push Not at hNo
    exact h𝒟Empty (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨e, heFuns, heRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn h𝒟M h𝒟M (fun _ h => h) h𝒟Cnt hD₀
  obtain ⟨heM, heFunc⟩ := (TransitiveModel.mem_funsIn hW h𝒟M).mp heFuns
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n prev y =>
    poset.Le y prev ∧ ∃ D ∈ 𝒟, ZFSet.pair n D ∈ e ∧ y ∈ D
  have hStepDef : Definable3 M Step :=
    ((poset.delta0_le 2 1).and (Delta0Pred.bex_const hTrans h𝒟M
      ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and (Delta0Pred.mem hNe 3 0)))).toDefinable
  obtain ⟨f, hfFuns, hf0, hfStep⟩ := exists_omega_chain_of_step poset.P_mem poset.one_mem_P hStepDef
    (fun n hnW prev hprevP => by
      have hnD := pair_apply_mem (isFunction_of_isFunc heFunc)
        ((dom_eq_of_isFunc heFunc).symm ▸ hnW)
      have hD𝒟 : apply e n ∈ 𝒟 := apply_mem_codomain heFunc hnW
      obtain ⟨y, hyD, hyLe⟩ := h𝒟Dense _ hD𝒟 prev hprevP
      exact ⟨y, hyLe.mem_left, hyLe, apply e n, hD𝒟, hnD, hyD⟩)
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW poset.P_mem).mp hfFuns
  have hfMono : ∀ m n : ℕ, n ≤ m → poset.Le (apply f (zfNat.{u} m)) (apply f (zfNat.{u} n)) := by
    intro m; induction m with
    | zero =>
      intro n hn; have h0 : n = 0 := by omega
      subst h0; exact poset.le_refl _ (apply_mem_codomain hfFunc (zfNat_mem_omega 0))
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact poset.le_refl _ (apply_mem_codomain hfFunc (zfNat_mem_omega (m + 1)))
      · exact poset.le_trans (hfStep m).1 (ih n (Nat.lt_succ_iff.mp hlt))
  let H := ZFSet.sep (fun q => ∃ p ∈ ran f, poset.Le p q) poset.P
  have hHM : H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ran (ρ 1), ZFSet.pair p (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex_ran 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [f, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hfM
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  refine ⟨H, hHM, ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.one,
      mem_ran.mpr ⟨∅, hf0 ▸ pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ ZFSet.omega_zero)⟩, poset.le_refl _ poset.one_mem_P⟩,
    fun p hp q hq hle => let ⟨_, p', hp', hp'p⟩ := ZFSet.mem_sep.mp hp
      ZFSet.mem_sep.mpr ⟨hq, p', hp', poset.le_trans hp'p hle⟩,
    fun p hp q hq => ?_, fun D hD𝒟 => ?_⟩
  · obtain ⟨_, p₁, hp₁Ran, hp₁p⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨_, p₂, hp₂Ran, hp₂q⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨n₁W, hn₁⟩ := mem_ran.mp hp₁Ran
    obtain ⟨n₂W, hn₂⟩ := mem_ran.mp hp₂Ran
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfFunc.1 hn₁)).1
    obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfFunc.1 hn₂)).1
    have hp₁Eq : p₁ = apply f (zfNat n₁) := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hn₁).symm
    have hp₂Eq : p₂ = apply f (zfNat n₂) := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hn₂).symm
    let m := max n₁ n₂
    have hmP := apply_mem_codomain hfFunc (zfNat_mem_omega m)
    have hmRan : apply f (zfNat m) ∈ ran f := mem_ran.mpr ⟨zfNat m,
      pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ zfNat_mem_omega m)⟩
    exact ⟨apply f (zfNat m),
      ZFSet.mem_sep.mpr ⟨hmP, apply f (zfNat m), hmRan, poset.le_refl _ hmP⟩,
      poset.le_trans (hfMono m n₁ (le_max_left _ _)) (hp₁Eq ▸ hp₁p),
      poset.le_trans (hfMono m n₂ (le_max_right _ _)) (hp₂Eq ▸ hp₂q)⟩
  · obtain ⟨nW, hnD⟩ := mem_ran.mp (heRan.symm ▸ hD𝒟)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heFunc.1 hnD)).1
    obtain ⟨_, D', _, hnD', hfn1D'⟩ := hfStep n
    have hDEq : D' = D := (isFunction_of_isFunc heFunc).2 (zfNat n) D' D hnD' hnD
    have hpP := apply_mem_codomain hfFunc (zfNat_mem_omega (n + 1))
    have hpRan : apply f (zfNat (n + 1)) ∈ ran f := mem_ran.mpr ⟨zfNat (n + 1),
      pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ zfNat_mem_omega (n + 1))⟩
    exact ⟨apply f (zfNat (n + 1)),
      ZFSet.mem_sep.mpr ⟨hpP, apply f (zfNat (n + 1)), hpRan, poset.le_refl _ hpP⟩,
      hDEq ▸ hfn1D'⟩

/-- `CH` implies `MA(σ-centred)` (in fact, `MA(countable)` holds in ZFC, and under `CH` every
family of size `< 𝔠 = ℵ₁` is countable). -/
theorem chIn_implies_martinAxiomSigmaCentredIn (hCH : CHIn M) : MartinAxiomSigmaCentredIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  intro poset _ 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  have h𝒟Cnt : IsCountableIn M 𝒟 := by
    by_contra hUnc
    have h1Inj : HasInjectionIn M (aleph1In M) 𝒟 :=
      hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟M hW hUnc
    exact h𝒟Lt (hasInjectionIn_trans hPW aleph1In_mem h𝒟M hCH h1Inj)
  exact exists_filter_of_isCountableIn poset h𝒟M h𝒟Cnt h𝒟Dense

/-- `CH` implies `¬ MA(ℵ₁)`. -/
theorem chIn_implies_not_martinAxiomAleph1In (hCH : CHIn M) : ¬ MartinAxiomAleph1In M :=
  fun hMA => martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
    (chIn_implies_towerNumberEqAleph1In hCH)

private theorem tower_fin_almostBound {κ T : ZFSet.{u}} (hT : IsTowerIn M κ T)
    (m : ℕ) (S g : ZFSet.{u}) (hSM : S ∈ M) (hSSub : S ⊆ ran T) (hSNe : S ≠ ∅)
    (hgM : g ∈ M) (hgBij : IsBijection (zfNat.{u} m) S g) :
    ∃ α ∈ κ, ∃ N₀ ∈ ZFSet.omega, ∀ x ∈ apply T α, N₀ ∈ x → ∀ X ∈ S, x ∈ X := by
  induction m generalizing S g with
  | zero =>
    exfalso; apply hSNe; ext X; simp only [ZFSet.notMem_empty, iff_false]
    intro hX; obtain ⟨i, hi, _⟩ := hgBij.2.2 X hX; exact ZFSet.notMem_empty _ hi
  | succ k ih =>
    obtain ⟨X₀, hX₀S, hS'M, hg'M, hg'Bij⟩ := b2_isBijection_sdiff_singleton hSM hgM hgBij
    obtain ⟨α₀, hα₀X₀⟩ := mem_ran.mp (hSSub hX₀S)
    have hα₀κ : α₀ ∈ κ := (ZFSet.pair_mem_prod.mp (hT.2.1.1 hα₀X₀)).1
    have hX₀Eq : apply T α₀ = X₀ := apply_eq_of_mem (isFunction_of_isFunc hT.2.1) hα₀X₀
    by_cases hS'0 : S \ {X₀} = ∅
    · refine ⟨α₀, hα₀κ, ∅, ZFSet.omega_zero, fun x hx _ X hXS => ?_⟩
      have hXEq : X = X₀ := by
        by_contra hne
        exact ZFSet.notMem_empty X
          (hS'0 ▸ ZFSet.mem_sdiff.mpr ⟨hXS, fun h => hne (ZFSet.mem_singleton.mp h)⟩)
      rw [hXEq, ← hX₀Eq]; exact hx
    · obtain ⟨α₁, hα₁κ, N₁, hN₁W, hN₁⟩ :=
        ih (S \ {X₀}) (restrict g (zfNat k)) hS'M (fun X hX => hSSub (ZFSet.mem_sdiff.mp hX).1)
          hS'0 hg'M hg'Bij
      obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hN₁W
      rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem hα₀κ) (hT.1.mem hα₁κ) with
        hlt | rfl | hgt
      · obtain ⟨N₂, hN₂W, hAS⟩ := (hT.2.2.2.1 α₀ hα₀κ α₁ hα₁κ hlt).1
        obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hN₂W
        refine ⟨α₁, hα₁κ, zfNat (max k₁ k₂), zfNat_mem_omega _, fun x hx hMax X hXS => ?_⟩
        obtain ⟨kx, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₁ hα₁κ).1 hx)
        have hkx : max k₁ k₂ < kx := zfNat_mem_iff.mp hMax
        by_cases hXEq : X = X₀
        · rw [hXEq, ← hX₀Eq]; exact hAS (zfNat kx) hx (zfNat_mem_iff.mpr (by omega))
        · exact hN₁ (zfNat kx) hx (zfNat_mem_iff.mpr (by omega)) X
            (ZFSet.mem_sdiff.mpr ⟨hXS, fun h => hXEq (ZFSet.mem_singleton.mp h)⟩)
      · refine ⟨α₀, hα₀κ, zfNat k₁, zfNat_mem_omega k₁, fun x hx hgt X hXS => ?_⟩
        by_cases hXEq : X = X₀
        · rw [hXEq, ← hX₀Eq]; exact hx
        · exact hN₁ x hx hgt X
            (ZFSet.mem_sdiff.mpr ⟨hXS, fun h => hXEq (ZFSet.mem_singleton.mp h)⟩)
      · obtain ⟨N₂, hN₂W, hAS⟩ := (hT.2.2.2.1 α₁ hα₁κ α₀ hα₀κ hgt).1
        obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hN₂W
        refine ⟨α₀, hα₀κ, zfNat (max k₁ k₂), zfNat_mem_omega _, fun x hx hMax X hXS => ?_⟩
        obtain ⟨kx, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀κ).1 hx)
        have hkx : max k₁ k₂ < kx := zfNat_mem_iff.mp hMax
        by_cases hXEq : X = X₀
        · rw [hXEq, ← hX₀Eq]; exact hx
        · exact hN₁ (zfNat kx) (hAS (zfNat kx) hx (zfNat_mem_iff.mpr (by omega)))
            (zfNat_mem_iff.mpr (by omega)) X
            (ZFSet.mem_sdiff.mpr ⟨hXS, fun h => hXEq (ZFSet.mem_singleton.mp h)⟩)

/-- `𝔭 = 𝔠` implies `𝔱 = 𝔠`: any tower has the strong finite intersection property, so if its
length were `< 𝔠` it would admit an infinite pseudo-intersection, contradicting maximality. -/
theorem pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
    (hP : PseudoIntersectionNumberEqContinuumIn M) : TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  by_contra hκLt
  have hℱM : ran T ∈ M := ran_mem hTM
  have hℱSub : ran T ⊆ TransitiveModel.powersetIn M ZFSet.omega := fun X hX =>
    let ⟨α, hαX⟩ := mem_ran.mp hX; (ZFSet.pair_mem_prod.mp (hT.2.1.1 hαX)).2
  have hκNe : κ ≠ ∅ := by
    intro h0
    have hCnt : IsCountableIn M κ := by rw [h0]; exact isCountableIn_empty
    exact not_isCountableIn_of_isTowerIn hκM hTM hT hCnt
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hκOrd with h | h | h
    · exact h
    · exact (hκNe h.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  have h0Dom : (∅ : ZFSet.{u}) ∈ dom T := by rw [dom_eq_of_isFunc hT.2.1]; exact h0κ
  have hℱNe : ran T ≠ ∅ := by
    intro h0
    have hMem : apply T ∅ ∈ ran T :=
      mem_ran.mpr ⟨∅, pair_apply_mem (isFunction_of_isFunc hT.2.1) h0Dom⟩
    rw [h0] at hMem
    exact ZFSet.notMem_empty _ hMem
  have hℱInjκ : HasInjectionIn M (ran T) κ := by
    refine hasInjectionIn_of_hasSurjectionIn hℱM hκM ⟨T, hTM, ⟨fun p hp => ?_, hT.2.1.2⟩,
      fun X hX => let ⟨α, hαX⟩ := mem_ran.mp hX
        ⟨α, (ZFSet.pair_mem_prod.mp (hT.2.1.1 hαX)).1, hαX⟩⟩
    obtain ⟨α, hα, X, _, rfl⟩ := ZFSet.mem_prod.mp (hT.2.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hp⟩⟩
  have hSFIP : HasSFIPIn M (ran T) := by
    refine ⟨hℱSub, hℱNe, fun F hFM hFSub hFNe ⟨n, f, hfM, hfBij⟩ N hNW => ?_⟩
    obtain ⟨α, hακ, N₀, hN₀W, hN₀⟩ := tower_fin_almostBound hT n F f hFM hFSub hFNe hfM hfBij
    obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hN₀W
    obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW
    obtain ⟨x, hxT, hxGt⟩ := (hT.2.2.1 α hακ).2 (zfNat (max k₀ kN)) (zfNat_mem_omega _)
    obtain ⟨kx, rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α hακ).1 hxT)
    have hkx : max k₀ kN < kx := zfNat_mem_iff.mp hxGt
    exact ⟨zfNat kx, zfNat_mem_omega kx, zfNat_mem_iff.mpr (by omega),
      hN₀ (zfNat kx) hxT (zfNat_mem_iff.mpr (by omega))⟩
  obtain ⟨P, hPP, hPInf, hPAS⟩ := hP κ hκM hκOrd hκLt (ran T) hℱM hℱInjκ hSFIP
  obtain ⟨α, hακ, hNotAS⟩ := hT.2.2.2.2 P hPP hPInf
  have hαDom : α ∈ dom T := by rw [dom_eq_of_isFunc hT.2.1]; exact hακ
  exact hNotAS (hPAS (apply T α) (mem_ran.mpr ⟨α,
    pair_apply_mem (isFunction_of_isFunc hT.2.1) hαDom⟩))

/-- The Mathias–Prikry forcing poset `M(ℱ)` for a family `ℱ ∈ M` of subsets of `ω`. -/
private def b2MathiasPrikryPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    (ℱ : ZFSet.{u}) (hℱM : ℱ ∈ M) : ForcingPoset M :=
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let FinW := b2FinSubsetsIn M ZFSet.omega
  let FinF := b2FinSubsetsIn M ℱ
  have hFinWM : FinW ∈ M := b2FinSubsetsIn_mem hW
  have hFinFM : FinF ∈ M := b2FinSubsetsIn_mem hℱM
  let Pset := ZFSet.prod FinW FinF
  have hPM : Pset ∈ M := TransitiveModel.prod_mem hFinWM hFinFM
  have h0FW : (∅ : ZFSet.{u}) ∈ FinW := (mem_b2FinSubsetsIn hW).mpr
    ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
  have h0FF : (∅ : ZFSet.{u}) ∈ FinF := (mem_b2FinSubsetsIn hℱM).mpr
    ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
  let leSet := ZFSet.sep (fun pr => ∃ s₁ ∈ FinW, ∃ F₁ ∈ FinF, ∃ s₂ ∈ FinW, ∃ F₂ ∈ FinF,
      pr = ZFSet.pair (ZFSet.pair s₁ F₁) (ZFSet.pair s₂ F₂) ∧
      s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X) (ZFSet.prod Pset Pset)
  have hLeM : leSet ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p q, ρ 0 = ZFSet.pair p q ∧ p ∈ ρ 3 ∧ q ∈ ρ 3 ∧
          ∃ s₁ ∈ ρ 1, ∃ F₁ ∈ ρ 2, p = ZFSet.pair s₁ F₁ ∧
          ∃ s₂ ∈ ρ 1, ∃ F₂ ∈ ρ 2, q = ZFSet.pair s₂ F₂ ∧
          s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and ((PureDelta0.mem 0 5).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.subset 1 3).and ((PureDelta0.subset 0 2).and
              (PureDelta0.ball 3 ((PureDelta0.mem 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.mem 1 0))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [FinW, FinF, Pset] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    have hEq : leSet = ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧
        p ∈ Pset ∧ q ∈ Pset ∧
        ∃ s₁ ∈ FinW, ∃ F₁ ∈ FinF, p = ZFSet.pair s₁ F₁ ∧
        ∃ s₂ ∈ FinW, ∃ F₂ ∈ FinF, q = ZFSet.pair s₂ F₂ ∧
        s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X)
        (ZFSet.prod Pset Pset) := by
      ext pr; simp only [leSet, ZFSet.mem_sep]; refine and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨s₁, hs₁, F₁, hF₁, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩
        exact ⟨ZFSet.pair s₁ F₁, ZFSet.pair s₂ F₂, rfl,
          ZFSet.pair_mem_prod.mpr ⟨hs₁, hF₁⟩, ZFSet.pair_mem_prod.mpr ⟨hs₂, hF₂⟩,
          s₁, hs₁, F₁, hF₁, rfl, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩
      · rintro ⟨_, _, rfl, _, _, s₁, hs₁, F₁, hF₁, rfl, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩
        exact ⟨s₁, hs₁, F₁, hF₁, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPM hPM)
  { P := Pset
    le := leSet
    one := ZFSet.pair ∅ ∅
    P_mem := hPM
    le_mem := hLeM
    one_mem := TransitiveModel.pair_mem
      (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
    one_mem_P := ZFSet.pair_mem_prod.mpr ⟨h0FW, h0FF⟩
    le_subset := ZFSet.sep_subset
    le_refl := fun p hp => by
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩,
        s, hs, F, hF, s, hs, F, hF, rfl, fun _ h => h, fun _ h => h,
        fun _ h hno => (hno h).elim⟩
    le_trans := fun p q r hpq hqr => by
      obtain ⟨_, s₁, hs₁, F₁, hF₁, s₂, hs₂, F₂, hF₂, h1, hs21, hF21, hOut1⟩ :=
        ZFSet.mem_sep.mp hpq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨_, s₂', _, F₂', _, s₃, hs₃, F₃, hF₃, h2, hs32, hF32, hOut2⟩ :=
        ZFSet.mem_sep.mp hqr
      obtain ⟨h2a, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2a
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs₁, hF₁⟩, ZFSet.pair_mem_prod.mpr ⟨hs₃, hF₃⟩⟩,
        s₁, hs₁, F₁, hF₁, s₃, hs₃, F₃, hF₃, rfl, fun _ h => hs21 (hs32 h),
        fun _ h => hF21 (hF32 h), fun n hn1 hn3 X hX3 => ?_⟩
      by_cases hn2 : n ∈ s₂
      · exact hOut2 n hn2 hn3 X hX3
      · exact hOut1 n hn1 hn2 X (hF32 hX3)
    le_one := fun p hp => by
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h0FW, h0FF⟩⟩,
        s, hs, F, hF, ∅, h0FW, ∅, h0FF, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _,
        fun _ _ _ X hX => (ZFSet.notMem_empty X hX).elim⟩ }

private theorem b2MathiasPrikryPoset_le_iff {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M)
    (s₁ F₁ s₂ F₂ : ZFSet.{u}) :
    (b2MathiasPrikryPoset M ℱ hℱM).Le (ZFSet.pair s₁ F₁) (ZFSet.pair s₂ F₂) ↔
      s₁ ∈ b2FinSubsetsIn M ZFSet.omega ∧ F₁ ∈ b2FinSubsetsIn M ℱ ∧
      s₂ ∈ b2FinSubsetsIn M ZFSet.omega ∧ F₂ ∈ b2FinSubsetsIn M ℱ ∧
      s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X := by
  change ZFSet.pair (ZFSet.pair s₁ F₁) (ZFSet.pair s₂ F₂) ∈
    (b2MathiasPrikryPoset M ℱ hℱM).le ↔ _
  simp only [b2MathiasPrikryPoset, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
  · rintro ⟨⟨⟨hs₁, hF₁⟩, ⟨hs₂, hF₂⟩⟩, s₁', _, F₁', _, s₂', _, F₂', _, hp, h1, h2, h3⟩
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ⟨hs₁, hF₁, hs₂, hF₂, h1, h2, h3⟩
  · rintro ⟨hs₁, hF₁, hs₂, hF₂, h1, h2, h3⟩
    exact ⟨⟨⟨hs₁, hF₁⟩, ⟨hs₂, hF₂⟩⟩, s₁, hs₁, F₁, hF₁, s₂, hs₂, F₂, hF₂, rfl, h1, h2, h3⟩

/-- `b2MathiasPrikryPoset M ℱ hℱM` is `σ`-centred via pieces `C_s = { (s, F) | F ∈ FinF }`. -/
private theorem b2MathiasPrikryPoset_isSigmaCentred {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M) :
    IsSigmaCentredIn M (b2MathiasPrikryPoset M ℱ hℱM) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let poset := b2MathiasPrikryPoset M ℱ hℱM
  let FinW := b2FinSubsetsIn M ZFSet.omega
  let FinF := b2FinSubsetsIn M ℱ
  have hFinWM : FinW ∈ M := b2FinSubsetsIn_mem hW
  have hFinFM : FinF ∈ M := b2FinSubsetsIn_mem hℱM
  let Pset := poset.P
  have hPM : Pset ∈ M := poset.P_mem
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ FinW, ∃ C ∈ TransitiveModel.powersetIn M Pset,
      pr = ZFSet.pair s C ∧ (∀ p ∈ C, ∃ F ∈ FinF, p = ZFSet.pair s F) ∧
      ∀ F ∈ FinF, ZFSet.pair s F ∈ C) (ZFSet.prod FinW (TransitiveModel.powersetIn M Pset))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ C ∈ ρ 2, ρ 0 = ZFSet.pair s C ∧
          (∀ p ∈ C, ∃ F ∈ ρ 3, p = ZFSet.pair s F) ∧ ∀ F ∈ ρ 3, ZFSet.pair s F ∈ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.isPair 3 0 1))).and
         (PureDelta0.ball 5 (PureDelta0.pair_mem 2 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [FinW, TransitiveModel.powersetIn M Pset, FinF]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hFinWM
        · exact TransitiveModel.powersetIn_mem hPM
        · exact hFinFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFinWM (TransitiveModel.powersetIn_mem hPM))
  have hΦFunc : ZFSet.IsFunc FinW (ran Φ) Φ := by
    refine ⟨fun pr hpr => by
        obtain ⟨s, hs, C, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hpr⟩⟩,
      fun s hs => ?_⟩
    let Cs := ZFSet.prod {s} FinF
    have hCsM : Cs ∈ M := TransitiveModel.prod_mem
      (TransitiveModel.singleton_mem (hTrans hFinWM hs)) hFinFM
    have hCsSub : Cs ⊆ Pset := fun p hp => by
      obtain ⟨s', hs', F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_singleton.mp hs') ▸ hs, hF⟩
    have hCsP : Cs ∈ TransitiveModel.powersetIn M Pset :=
      (TransitiveModel.mem_powersetIn hPM).mpr ⟨hCsM, hCsSub⟩
    refine ⟨Cs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hCsP⟩, s, hs, Cs, hCsP, rfl,
      fun p hp => let ⟨s', hs', F, hF, hE⟩ := ZFSet.mem_prod.mp hp
        ⟨F, hF, (ZFSet.mem_singleton.mp hs') ▸ hE⟩,
      fun F hF => ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hF⟩⟩,
      fun C' hC' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hC'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext p; constructor
    · intro hp; obtain ⟨F, hF, rfl⟩ := h1 p hp
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hF⟩
    · intro hp; obtain ⟨s', hs', F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      rw [ZFSet.mem_singleton.mp hs']; exact h2 F hF
  have h𝒞Cnt : IsCountableIn M (ran Φ) :=
    isCountableIn_of_hasInjectionIn (ran_mem hΦM) hFinWM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hΦM) hFinWM ⟨Φ, hΦM, hΦFunc, fun C hC =>
        let ⟨s, hsC⟩ := mem_ran.mp hC
        ⟨s, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hsC)).1, hsC⟩⟩)
      isCountableIn_b2FinSubsetsIn_omega
  refine ⟨ran Φ, ran_mem hΦM, h𝒞Cnt, fun C hC => ?_, fun p hp => ?_⟩
  · obtain ⟨s, hsC⟩ := mem_ran.mp hC
    obtain ⟨_, _, hsFW, _, hCP, hpq, h1, _⟩ := ZFSet.mem_sep.mp hsC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    refine ⟨((TransitiveModel.mem_powersetIn hPM).mp hCP).2, fun E hEM hEC hEFin => ?_⟩
    let Fcol := ran E
    have hFcolM : Fcol ∈ M := ran_mem hEM
    have hFcolSub : Fcol ⊆ FinF := fun F hF => by
      obtain ⟨s', hs'F⟩ := mem_ran.mp hF
      obtain ⟨F', hF', hEq⟩ := h1 _ (hEC hs'F)
      exact (ZFSet.pair_inj.mp hEq).2 ▸ hF'
    have hFcolFin : IsFiniteIn M Fcol := by
      obtain ⟨n, f, hfM, hfBij⟩ := hEFin
      let g := ZFSet.sep (fun pr => ∃ i ∈ zfNat n, ∃ F ∈ Fcol, pr = ZFSet.pair i F ∧
          ∃ p ∈ E, ZFSet.pair i p ∈ f ∧ p = ZFSet.pair s F) (ZFSet.prod (zfNat n) Fcol)
      have hnM : zfNat.{u} n ∈ M := hTrans hW (zfNat_mem_omega n)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ i ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair i F ∧
              ∃ p ∈ ρ 3, ZFSet.pair i p ∈ ρ 4 ∧ p = ZFSet.pair (ρ 5) F) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 8 1 0)))))
        have hD1 := hRaw.toDefinable1 (M := M) [zfNat n, Fcol, E, f, s] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hnM
          · exact hFcolM
          · exact hEM
          · exact hfM
          · exact hTrans hFinWM hsFW)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hnM hFcolM)
      have hgFunc : ZFSet.IsFunc (zfNat.{u} n) Fcol g := by
        refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
        obtain ⟨p, hip, _⟩ := hfBij.1.1.2 i hi
        have hpE : p ∈ E := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hip)).2
        obtain ⟨F, hF, rfl⟩ := h1 p (hEC hpE)
        have hFFcol : F ∈ Fcol := mem_ran.mpr ⟨s, hpE⟩
        refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hFFcol⟩, i, hi, F, hFFcol,
          rfl, ZFSet.pair s F, hpE, hip, rfl⟩, fun F' hF' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, p', _, hip', hp'Eq⟩ := ZFSet.mem_sep.mp hF'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact (ZFSet.pair_inj.mp (hp'Eq.symm.trans
          ((isFunction_of_isFunc hfBij.1.1).2 i p' _ hip' hip))).2
      have hRanEq : ran g = Fcol := by
        ext F; rw [mem_ran]; constructor
        · rintro ⟨i, hiF⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hiF)).2
        · intro hF
          obtain ⟨s', hs'F⟩ := mem_ran.mp hF
          obtain ⟨F', _, hEq⟩ := h1 _ (hEC hs'F)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          obtain ⟨i, hi, hip⟩ := hfBij.2.2 _ hs'F
          exact ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hF⟩, i, hi, F, hF, rfl,
            ZFSet.pair s' F, hs'F, hip, rfl⟩⟩
      exact hRanEq ▸ isFiniteIn_ran_of_finSeq' hFcolM hgM hgFunc
    let Fstar := ZFSet.sUnion Fcol
    have hFstarIn : Fstar ∈ FinF := (mem_b2FinSubsetsIn hℱM).mpr
      ⟨TransitiveModel.sUnion_mem hFcolM,
       fun X hX => let ⟨F, hFF, hXF⟩ := ZFSet.mem_sUnion.mp hX
        ((mem_b2FinSubsetsIn hℱM).mp (hFcolSub hFF)).2.1 hXF,
       isFiniteIn_sUnion_of_isFiniteIn hFcolM hFcolFin fun F hF =>
        ((mem_b2FinSubsetsIn hℱM).mp (hFcolSub hF)).2.2⟩
    refine ⟨ZFSet.pair s Fstar, ZFSet.pair_mem_prod.mpr ⟨hsFW, hFstarIn⟩, fun p hpE => ?_⟩
    obtain ⟨F, hF, rfl⟩ := h1 p (hEC hpE)
    exact (b2MathiasPrikryPoset_le_iff hℱM s Fstar s F).mpr ⟨hsFW, hFstarIn, hsFW, hF,
      fun _ h => h, fun X hXF => ZFSet.mem_sUnion.mpr ⟨F, mem_ran.mpr ⟨s, hpE⟩, hXF⟩,
      fun _ h hno => (hno h).elim⟩
  · obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    have hsΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      (by rw [dom_eq_of_isFunc hΦFunc]; exact hs)
    obtain ⟨_, _, _, _, _, hpq, _, h2⟩ := ZFSet.mem_sep.mp hsΦ
    obtain ⟨rfl, hCEq⟩ := ZFSet.pair_inj.mp hpq
    exact ⟨apply Φ s, mem_ran.mpr ⟨s, hsΦ⟩, hCEq ▸ h2 F hF⟩

/-- If `A` is countable and `B` injects into an ordinal `κ < 𝔠`, then `A ∪ B` has size `< 𝔠`. -/
private theorem b2_union_lt_continuum {κ A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hκLt : ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ)
    (hAM : A ∈ M) (hBM : B ∈ M)
    (hAInj : HasInjectionIn M A ZFSet.omega) (hBInj : HasInjectionIn M B κ) :
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (A ∪ B) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hABM : A ∪ B ∈ M := TransitiveModel.union_mem hAM hBM
  by_cases hκFin : κ ∈ ZFSet.omega
  · have hκCnt : IsCountableIn M κ :=
      hasInjectionIn_of_subset hκM (isOrdinal_omega.isTransitive _ hκFin)
    have hABCnt : IsCountableIn M (A ∪ B) := isCountableIn_union hAM hBM
      hAInj (isCountableIn_of_hasInjectionIn hBM hκM hBInj hκCnt)
    intro hPowAB
    exact not_hasSurjectionIn_powersetIn hW (hasSurjectionIn_of_hasInjectionIn hPW hW
      ((TransitiveModel.mem_powersetIn hW).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩)
      (hasInjectionIn_trans hPW hABM hW hPowAB hABCnt))
  · have hWκ : ZFSet.omega ⊆ κ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hκOrd with hlt | rfl | hgt
      · exact hκOrd.isTransitive _ hlt
      · exact fun _ h => h
      · exact (hκFin hgt).elim
    obtain ⟨e₁, he₁M, he₁Inj⟩ := hasInjectionIn_trans hAM hW hκM hAInj
      (hasInjectionIn_of_subset hW hWκ)
    obtain ⟨e₂, he₂M, he₂Inj⟩ := hBInj
    let 𝒟 := A ∪ B
    let g := ZFSet.sep (fun pr => ∃ x ∈ 𝒟, ∃ q ∈ ZFSet.prod κ ZFSet.omega,
        pr = ZFSet.pair x q ∧
        ((x ∈ A ∧ ∃ α ∈ κ, ZFSet.pair x α ∈ e₁ ∧ q = ZFSet.pair α (zfNat 0)) ∨
         (x ∉ A ∧ ∃ α ∈ κ, ZFSet.pair x α ∈ e₂ ∧ q = ZFSet.pair α (zfNat 1))))
      (ZFSet.prod 𝒟 (ZFSet.prod κ ZFSet.omega))
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair x q ∧
            ((x ∈ ρ 3 ∧ ∃ α ∈ ρ 4, ZFSet.pair x α ∈ ρ 5 ∧ q = ZFSet.pair α (ρ 7)) ∨
             (x ∉ ρ 3 ∧ ∃ α ∈ ρ 4, ZFSet.pair x α ∈ ρ 6 ∧ q = ZFSet.pair α (ρ 8)))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.mem 1 5).and (PureDelta0.bex 6
            ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 0 10 1)))).or
           ((PureDelta0.mem 1 5).not.and (PureDelta0.bex 6
            ((PureDelta0.pair_mem 2 0 9).and (PureDelta0.isPair 0 11 1)))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [𝒟, ZFSet.prod κ ZFSet.omega, A, κ, e₁, e₂, zfNat.{u} 0, zfNat.{u} 1] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hABM
          · exact TransitiveModel.prod_mem hκM hW
          · exact hAM
          · exact hκM
          · exact he₁M
          · exact he₂M
          · exact hTrans hW (zfNat_mem_omega 0)
          · exact hTrans hW (zfNat_mem_omega 1))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hABM (TransitiveModel.prod_mem hκM hW))
    have h𝒟Injκ : HasInjectionIn M 𝒟 κ := by
      refine hasInjectionIn_trans hABM (TransitiveModel.prod_mem hκM hW) hκM
        ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ q _ h1 h2 => ?_⟩
        (hasInjectionIn_infinite_ord_prod_omega hκM hκOrd hWκ)
      · by_cases hxA : x ∈ A
        · obtain ⟨α, hxα, _⟩ := he₁Inj.1.2 x hxA
          have hακ := (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hxα)).2
          have hqP := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega 0⟩
          refine ⟨ZFSet.pair α (zfNat 0), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
            x, hx, _, hqP, rfl, Or.inl ⟨hxA, α, hακ, hxα, rfl⟩⟩, fun q' hq' => ?_⟩
          obtain ⟨_, _, _, _, _, hpq, ⟨_, α', _, hxα', rfl⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hq'
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
            rw [(isFunction_of_isFunc he₁Inj.1).2 x α' α hxα' hxα]
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNo hxA).elim
        · have hxB : x ∈ B := (ZFSet.mem_union.mp hx).resolve_left hxA
          obtain ⟨α, hxα, _⟩ := he₂Inj.1.2 x hxB
          have hακ := (ZFSet.pair_mem_prod.mp (he₂Inj.1.1 hxα)).2
          have hqP := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega 1⟩
          refine ⟨ZFSet.pair α (zfNat 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
            x, hx, _, hqP, rfl, Or.inr ⟨hxA, α, hακ, hxα, rfl⟩⟩, fun q' hq' => ?_⟩
          obtain ⟨_, _, _, _, _, hpq, ⟨hYes, _⟩ | ⟨_, α', _, hxα', rfl⟩⟩ := ZFSet.mem_sep.mp hq'
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hxA hYes).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
            rw [(isFunction_of_isFunc he₂Inj.1).2 x α' α hxα' hxα]
      · obtain ⟨_, _, _, _, _, hpq1,
            ⟨hx1A, α₁, hα₁, hx1α, hq1⟩ | ⟨hx1N, α₁, hα₁, hx1α, hq1⟩⟩ := ZFSet.mem_sep.mp h1 <;>
        obtain ⟨_, _, _, _, _, hpq2,
            ⟨hx2A, α₂, hα₂, hx2α, hq2⟩ | ⟨hx2N, α₂, hα₂, hx2α, hq2⟩⟩ := ZFSet.mem_sep.mp h2
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
          exact he₁Inj.2 x₁ hx1A x₂ hx2A α₁ hα₁ hx1α hx2α
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
          have := zfNat_injective (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).2; omega
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
          have := zfNat_injective (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).2; omega
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
          have hx1B :=
            (ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1).resolve_left hx1N
          have hx2B :=
            (ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1).resolve_left hx2N
          exact he₂Inj.2 x₁ hx1B x₂ hx2B α₁ hα₁ hx1α hx2α
    exact fun hPow𝒟 => hκLt (hasInjectionIn_trans hPW hABM hκM hPow𝒟 h𝒟Injκ)

/-- `MA(σ-centred)` implies `𝔭 = 𝔠` via the `σ`-centred Mathias–Prikry poset `M(ℱ)`. -/
theorem martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn
    (hMA : MartinAxiomSigmaCentredIn M) : PseudoIntersectionNumberEqContinuumIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  intro κ hκM hκOrd hκLt ℱ hℱM hℱκ ⟨hℱSub, hℱNe, hSFIP⟩
  let poset := b2MathiasPrikryPoset M ℱ hℱM
  let FinW := b2FinSubsetsIn M ZFSet.omega
  let FinF := b2FinSubsetsIn M ℱ
  let Pset := poset.P
  have hPM : Pset ∈ M := poset.P_mem
  have hSC : IsSigmaCentredIn M poset := b2MathiasPrikryPoset_isSigmaCentred hℱM
  let fD := ZFSet.sep (fun pr => ∃ N ∈ ZFSet.omega, ∃ D ∈ TransitiveModel.powersetIn M Pset,
      pr = ZFSet.pair N D ∧ (∀ p ∈ D, ∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) ∧
      ∀ p ∈ Pset, (∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) → p ∈ D)
    (ZFSet.prod ZFSet.omega (TransitiveModel.powersetIn M Pset))
  let fE := ZFSet.sep (fun pr => ∃ X ∈ ℱ, ∃ E ∈ TransitiveModel.powersetIn M Pset,
      pr = ZFSet.pair X E ∧ (∀ p ∈ E, ∃ s F, p = ZFSet.pair s F ∧ X ∈ F) ∧
      ∀ p ∈ Pset, (∃ s F, p = ZFSet.pair s F ∧ X ∈ F) → p ∈ E)
    (ZFSet.prod ℱ (TransitiveModel.powersetIn M Pset))
  have hfDM : fD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ N ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair N D ∧
          (∀ p ∈ D, ∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) ∧
          ∀ p ∈ ρ 3, (∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) → p ∈ D) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 5 0)))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 5 0))).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, TransitiveModel.powersetIn M Pset, Pset]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hW
        · exact TransitiveModel.powersetIn_mem hPM
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW (TransitiveModel.powersetIn_mem hPM))
  have hfEM : fE ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ X ∈ ρ 1, ∃ E ∈ ρ 2, ρ 0 = ZFSet.pair X E ∧
          (∀ p ∈ E, ∃ s F, p = ZFSet.pair s F ∧ X ∈ F) ∧
          ∀ p ∈ ρ 3, (∃ s F, p = ZFSet.pair s F ∧ X ∈ F) → p ∈ E) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_pair 0 (PureDelta0.mem 4 0)).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, TransitiveModel.powersetIn M Pset, Pset]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hℱM
        · exact TransitiveModel.powersetIn_mem hPM
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hℱM (TransitiveModel.powersetIn_mem hPM))
  have hfDFunc : ZFSet.IsFunc ZFSet.omega (ran fD) fD := by
    refine ⟨fun pr hpr => by
        obtain ⟨N, hN, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hN, mem_ran.mpr ⟨N, hpr⟩⟩,
      fun N hN => ?_⟩
    let DN := ZFSet.sep (fun p => ∃ s F, p = ZFSet.pair s F ∧ ∃ n ∈ s, N ∈ n) Pset
    have hDNM : DN ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s F, ρ 0 = ZFSet.pair s F ∧ ∃ n ∈ s, ρ 1 ∈ n) :=
        PureDelta0.bex_pair 0 (PureDelta0.bex 1 (PureDelta0.mem 4 0))
      have hD1 := hRaw.toDefinable1 (M := M) [N] (by simp [hTrans hW hN])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPM
    have hDNP : DN ∈ TransitiveModel.powersetIn M Pset :=
      (TransitiveModel.mem_powersetIn hPM).mpr ⟨hDNM, ZFSet.sep_subset⟩
    refine ⟨DN, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hN, hDNP⟩, N, hN, DN, hDNP, rfl,
      fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩,
      fun D' hD' => ?_⟩
    obtain ⟨_, _, _, _, hD'P, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext p; rw [ZFSet.mem_sep]
    exact ⟨fun hp => ⟨((TransitiveModel.mem_powersetIn hPM).mp hD'P).2 hp, h1 p hp⟩,
      fun ⟨hp, h⟩ => h2 p hp h⟩
  have hfEFunc : ZFSet.IsFunc ℱ (ran fE) fE := by
    refine ⟨fun pr hpr => by
        obtain ⟨X, hX, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hX, mem_ran.mpr ⟨X, hpr⟩⟩,
      fun X hX => ?_⟩
    let EX := ZFSet.sep (fun p => ∃ s F, p = ZFSet.pair s F ∧ X ∈ F) Pset
    have hEXM : EX ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s F, ρ 0 = ZFSet.pair s F ∧ ρ 1 ∈ F) :=
        PureDelta0.bex_pair 0 (PureDelta0.mem 3 0)
      have hD1 := hRaw.toDefinable1 (M := M) [X] (by simp [hTrans hℱM hX])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPM
    have hEXP : EX ∈ TransitiveModel.powersetIn M Pset :=
      (TransitiveModel.mem_powersetIn hPM).mpr ⟨hEXM, ZFSet.sep_subset⟩
    refine ⟨EX, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hEXP⟩, X, hX, EX, hEXP, rfl,
      fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩,
      fun E' hE' => ?_⟩
    obtain ⟨_, _, _, _, hE'P, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hE'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext p; rw [ZFSet.mem_sep]
    exact ⟨fun hp => ⟨((TransitiveModel.mem_powersetIn hPM).mp hE'P).2 hp, h1 p hp⟩,
      fun ⟨hp, h⟩ => h2 p hp h⟩
  let 𝒟 := ran fD ∪ ran fE
  have h𝒟M : 𝒟 ∈ M := TransitiveModel.union_mem (ran_mem hfDM) (ran_mem hfEM)
  have hRanDInj : HasInjectionIn M (ran fD) ZFSet.omega :=
    hasInjectionIn_of_hasSurjectionIn (ran_mem hfDM) hW ⟨fD, hfDM, hfDFunc, fun D hD =>
      let ⟨N, hND⟩ := mem_ran.mp hD
      ⟨N, (ZFSet.pair_mem_prod.mp (hfDFunc.1 hND)).1, hND⟩⟩
  have hRanEInj : HasInjectionIn M (ran fE) κ :=
    hasInjectionIn_trans (ran_mem hfEM) hℱM hκM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfEM) hℱM ⟨fE, hfEM, hfEFunc, fun E hE =>
        let ⟨X, hXE⟩ := mem_ran.mp hE
        ⟨X, (ZFSet.pair_mem_prod.mp (hfEFunc.1 hXE)).1, hXE⟩⟩) hℱκ
  have h𝒟Lt : ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) 𝒟 :=
    b2_union_lt_continuum hκM hκOrd hκLt (ran_mem hfDM) (ran_mem hfEM) hRanDInj hRanEInj
  have h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D := by
    intro D hD𝒟
    rcases ZFSet.mem_union.mp hD𝒟 with hD | hE
    · obtain ⟨N, hND⟩ := mem_ran.mp hD
      obtain ⟨_, _, hNW, _, _, hpq, _, h2⟩ := ZFSet.mem_sep.mp hND
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      intro p hp
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hsM, hsW, hsFin⟩ := (mem_b2FinSubsetsIn hW).mp hs
      obtain ⟨hFM, hFF, hFFin⟩ := (mem_b2FinSubsetsIn hℱM).mp hF
      have hExn : ∃ n ∈ ZFSet.omega, N ∈ n ∧ ∀ X ∈ F, n ∈ X := by
        by_cases hF0 : F = ∅
        · exact ⟨insert N N, ZFSet.omega_succ hNW, ZFSet.mem_insert _ _,
            fun X hX => (ZFSet.notMem_empty X (hF0 ▸ hX)).elim⟩
        · exact hSFIP F hFM hFF hF0 hFFin N hNW
      obtain ⟨n, hnW, hNn, hnF⟩ := hExn
      have hs'In : insert n s ∈ FinW := (mem_b2FinSubsetsIn hW).mpr
        ⟨TransitiveModel.insert_mem (hTrans hW hnW) hsM,
         fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hnW) (fun h => hsW h),
         isFiniteIn_insert (hTrans hW hnW) hsM hsFin⟩
      refine ⟨ZFSet.pair (insert n s) F, h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs'In, hF⟩)
        ⟨insert n s, F, rfl, n, ZFSet.mem_insert _ _, hNn⟩,
        (b2MathiasPrikryPoset_le_iff hℱM _ _ _ _).mpr ⟨hs'In, hF, hs, hF,
          fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h => h, fun m hm hms X hXF =>
            (ZFSet.mem_insert_iff.mp hm).elim (· ▸ hnF X hXF) (fun h => (hms h).elim)⟩⟩
    · obtain ⟨X, hXE⟩ := mem_ran.mp hE
      obtain ⟨_, _, hXℱ, _, _, hpq, _, h2⟩ := ZFSet.mem_sep.mp hXE
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      intro p hp
      obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hFM, hFF, hFFin⟩ := (mem_b2FinSubsetsIn hℱM).mp hF
      have hF'In : insert X F ∈ FinF := (mem_b2FinSubsetsIn hℱM).mpr
        ⟨TransitiveModel.insert_mem (hTrans hℱM hXℱ) hFM,
         fun Y hY => (ZFSet.mem_insert_iff.mp hY).elim (· ▸ hXℱ) (fun h => hFF h),
         isFiniteIn_insert (hTrans hℱM hXℱ) hFM hFFin⟩
      exact ⟨ZFSet.pair s (insert X F), h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hF'In⟩)
        ⟨s, insert X F, rfl, ZFSet.mem_insert _ _⟩,
        (b2MathiasPrikryPoset_le_iff hℱM _ _ _ _).mpr ⟨hs, hF'In, hs, hF, fun _ h => h,
          fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h hno => (hno h).elim⟩⟩
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hSC 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  let P := ZFSet.sep (fun n => ∃ s F, ZFSet.pair s F ∈ H ∧ n ∈ s) ZFSet.omega
  have hPM' : P ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ s F, p = ZFSet.pair s F ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 1))
    have hD1 := hRaw.toDefinable1 (M := M) [H] (by simp [hHM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨p, hp, s, F, hEq, hn⟩ => ⟨s, F, hEq ▸ hp, hn⟩,
        fun ⟨s, F, hp, hn⟩ => ⟨ZFSet.pair s F, hp, s, F, rfl, hn⟩⟩) hW
  refine ⟨P, (TransitiveModel.mem_powersetIn hW).mpr ⟨hPM', ZFSet.sep_subset⟩,
    ⟨ZFSet.sep_subset, fun N hNW => ?_⟩, fun X hXℱ => ?_⟩
  · have hND := pair_apply_mem (isFunction_of_isFunc hfDFunc)
      ((dom_eq_of_isFunc hfDFunc).symm ▸ hNW)
    obtain ⟨p, hpH, hpD⟩ := hHMeet _ (ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨N, hND⟩)))
    obtain ⟨_, _, _, _, _, hpq, h1, _⟩ := ZFSet.mem_sep.mp hND
    obtain ⟨rfl, hDEq⟩ := ZFSet.pair_inj.mp hpq
    obtain ⟨s, F, rfl, n, hns, hNn⟩ := h1 p (hDEq ▸ hpD)
    have hnW : n ∈ ZFSet.omega :=
      ((mem_b2FinSubsetsIn hW).mp (ZFSet.pair_mem_prod.mp (hHSub hpH)).1).2.1 hns
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hnW, s, F, hpH, hns⟩, hNn⟩
  · have hXE := pair_apply_mem (isFunction_of_isFunc hfEFunc)
      ((dom_eq_of_isFunc hfEFunc).symm ▸ hXℱ)
    obtain ⟨p₀, hp₀H, hp₀E⟩ := hHMeet _ (ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨X, hXE⟩)))
    obtain ⟨_, _, _, _, _, hpq, h1, _⟩ := ZFSet.mem_sep.mp hXE
    obtain ⟨rfl, hEEq⟩ := ZFSet.pair_inj.mp hpq
    obtain ⟨s₀, F₀, rfl, hXF₀⟩ := h1 p₀ (hEEq ▸ hp₀E)
    obtain ⟨hs₀, _⟩ := ZFSet.pair_mem_prod.mp (hHSub hp₀H)
    let N₀ := ZFSet.sUnion s₀
    have hN₀W : N₀ ∈ ZFSet.omega := b2_sUnion_finSubset_omega_mem hs₀
    refine ⟨N₀, hN₀W, fun n hnP hN₀n => ?_⟩
    obtain ⟨_, s₁, F₁, hp₁H, hns₁⟩ := ZFSet.mem_sep.mp hnP
    obtain ⟨p₂, hp₂H, hp₂p₀, hp₂p₁⟩ := hHDir _ hp₀H _ hp₁H
    obtain ⟨s₂, _, F₂, _, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
    have hLe0 := (b2MathiasPrikryPoset_le_iff hℱM _ _ _ _).mp hp₂p₀
    have hLe1 := (b2MathiasPrikryPoset_le_iff hℱM _ _ _ _).mp hp₂p₁
    have hnNotS₀ : n ∉ s₀ := fun hns₀ =>
      ZFSet.mem_irrefl N₀ (ZFSet.mem_sUnion.mpr ⟨n, hns₀, hN₀n⟩)
    exact hLe0.2.2.2.2.2.2 n (hLe1.2.2.2.2.1 hns₁) hnNotS₀ X hXF₀

/-- The set of `W`-least dense witnesses for `(p, D) ∈ Qk × 𝒟` lies in `M` and has size `≤ ℵ₁^M`. -/
private theorem b2_closure_W1_inj (poset : ForcingPoset M) {𝒟 θ W Qk : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D)
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W) (hWSurj : ∀ y ∈ poset.P, ∃ ξ ∈ θ, ZFSet.pair ξ y ∈ W)
    (hQkM : Qk ∈ M) (hQkSub : Qk ⊆ poset.P) (hQkInj : HasInjectionIn M Qk (aleph1In M)) :
    let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
    W1 ∈ M ∧ HasInjectionIn M W1 (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro W1
  have hW1M : W1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 3 ∧
          ∃ ξ ∈ ρ 4, ZFSet.pair ξ (ρ 0) ∈ ρ 5 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 6, ZFSet.pair η z' ∈ ρ 5 →
              ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 3)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 2 0).and ((PureDelta0.pair_mem 2 1 5).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 3 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 10).imp
            ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 8)).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, 𝒟, poset.le, θ, W, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact h𝒟M
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  refine ⟨hW1M, ?_⟩
  by_cases hW10 : W1 = ∅
  · exact hW10 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  let sur1 := ZFSet.sep (fun pr => ∃ p ∈ Qk, ∃ D ∈ 𝒟, ∃ z ∈ W1,
      pr = ZFSet.pair (ZFSet.pair p D) z ∧ z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p))
    (ZFSet.prod (ZFSet.prod Qk 𝒟) W1)
  have hSur1M : sur1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u z, ρ 0 = ZFSet.pair u z ∧ z ∈ ρ 3 ∧
          ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, u = ZFSet.pair p D ∧ z ∈ D ∧ ZFSet.pair z p ∈ ρ 4 ∧
            ∃ ξ ∈ ρ 5, ZFSet.pair ξ z ∈ ρ 6 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 7, ZFSet.pair η z' ∈ ρ 6 →
                ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 4)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 0 5).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.mem 2 0).and ((PureDelta0.pair_mem 2 1 8).and
            (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and
              (PureDelta0.ball 0 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 13).imp
                ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 11)).not)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, 𝒟, W1, poset.le, θ, W, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact h𝒟M
      · exact hW1M
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact poset.P_mem)
    have hEq : sur1 = ZFSet.sep (fun pr => ∃ u z, pr = ZFSet.pair u z ∧ z ∈ W1 ∧
        ∃ p ∈ Qk, ∃ D ∈ 𝒟, u = ZFSet.pair p D ∧ z ∈ D ∧ poset.Le z p ∧
          ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
            ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p))
        (ZFSet.prod (ZFSet.prod Qk 𝒟) W1) := by
      ext pr; simp only [sur1, ZFSet.mem_sep]; refine and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨p, hp, D, hD, z, hz, rfl, h1, h2, h3⟩
        exact ⟨ZFSet.pair p D, z, rfl, hz, p, hp, D, hD, rfl, h1, h2, h3⟩
      · rintro ⟨_, z, rfl, hz, p, hp, D, hD, rfl, h1, h2, h3⟩
        exact ⟨p, hp, D, hD, z, hz, rfl, h1, h2, h3⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hQkM h𝒟M) hW1M)
  have hSur1 : HasSurjectionIn M (ZFSet.prod Qk 𝒟) W1 := by
    refine ⟨sur1, hSur1M, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun z hz => ?_⟩
    · obtain ⟨p, hp, D, hD, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD p (hQkSub hp)
      obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀p.mem_left
      let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
      obtain ⟨ξ, hξθ, hξr, z, hzP, hξz, hzD, hzp⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀p.mem_left, hξ₀z₀, hz₀D, hz₀p⟩
      have hMin : ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (z' ∈ D ∧ poset.Le z' p) := fun η hη z' hz' hηz' hGood =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hGood⟩
          (hξr ▸ ZFSet.rank_lt_of_mem hη)
      have hzW1 : z ∈ W1 := ZFSet.mem_sep.mpr ⟨hzP, p, hp, D, hD, hzD, hzp, ξ, hξθ, hξz, hMin⟩
      refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hzW1⟩,
        p, hp, D, hD, z, hzW1, rfl, hzD, hzp, ξ, hξθ, hξz, hMin⟩, fun z' hz' => ?_⟩
      obtain ⟨_, _, _, _, _, _, hz'W1, hpq, hz'D, hz'p, ξ', hξ'θ, hξ'z', hMin'⟩ :=
        ZFSet.mem_sep.mp hz'
      obtain ⟨hEq1, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      have hξEq : ξ' = ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with
          hlt | heq | hgt
        · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W1) hξ'z' ⟨hz'D, hz'p⟩).elim
        · exact heq
        · exact (hMin' ξ hgt z hzP hξz ⟨hzD, hzp⟩).elim
      exact (isFunction_of_isFunc hWFunc).2 ξ z' z (hξEq ▸ hξ'z') hξz
    · obtain ⟨_, p, hp, D, hD, hzD, hzp, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hz
      exact ⟨ZFSet.pair p D, ZFSet.pair_mem_prod.mpr ⟨hp, hD⟩, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hD⟩, hz⟩,
         p, hp, D, hD, z, hz, rfl, hzD, hzp, ξ, hξθ, hξz, hMin⟩⟩
  exact hasInjectionIn_trans hW1M (TransitiveModel.prod_mem hQkM h𝒟M) h1M
    (hasInjectionIn_of_hasSurjectionIn hW1M (TransitiveModel.prod_mem hQkM h𝒟M) hSur1)
    (hasInjectionIn_trans (TransitiveModel.prod_mem hQkM h𝒟M)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hQkM h𝒟M h1M h1M hQkInj h𝒟Inj1)
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))

/-- The set of `W`-least common lower bounds for compatible pairs `(p, q) ∈ Qk × Qk` lies in `M`
and has size `≤ ℵ₁^M`. -/
private theorem b2_closure_W2_inj (poset : ForcingPoset M) {θ W Qk : ZFSet.{u}}
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W) (hWSurj : ∀ y ∈ poset.P, ∃ ξ ∈ θ, ZFSet.pair ξ y ∈ W)
    (hQkM : Qk ∈ M) (hQkInj : HasInjectionIn M Qk (aleph1In M)) :
    let W2 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ q ∈ Qk, poset.Le z p ∧ poset.Le z q ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (poset.Le z' p ∧ poset.Le z' q)) poset.P
    W2 ∈ M ∧ HasInjectionIn M W2 (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro W2
  have hW2M : W2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) p ∈ ρ 2 ∧ ZFSet.pair (ρ 0) q ∈ ρ 2 ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ (ρ 0) ∈ ρ 4 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 5, ZFSet.pair η z' ∈ ρ 4 →
              ¬ (ZFSet.pair z' p ∈ ρ 2 ∧ ZFSet.pair z' q ∈ ρ 2)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.pair_mem 2 1 4).and
        ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 3 7).and
          (PureDelta0.ball 0 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 9).imp
            ((PureDelta0.pair_mem 0 4 7).and (PureDelta0.pair_mem 0 3 7)).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, poset.le, θ, W, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  refine ⟨hW2M, ?_⟩
  by_cases hW20 : W2 = ∅
  · exact hW20 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  obtain ⟨z₀, hz₀W2⟩ : ∃ z₀, z₀ ∈ W2 := by
    by_contra hNo; push Not at hNo
    exact hW20 (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  have hz₀M : z₀ ∈ M := hTrans hW2M hz₀W2
  let sur2 := ZFSet.sep (fun pr => ∃ u z, pr = ZFSet.pair u z ∧ z ∈ W2 ∧
      ∃ p ∈ Qk, ∃ q ∈ Qk, u = ZFSet.pair p q ∧
        ((poset.Le z p ∧ poset.Le z q ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
            ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
              ¬ (poset.Le z' p ∧ poset.Le z' q)) ∨
         ((∀ z' ∈ poset.P, ¬ (poset.Le z' p ∧ poset.Le z' q)) ∧ z = z₀)))
    (ZFSet.prod (ZFSet.prod Qk Qk) W2)
  have hSur2M : sur2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u z, ρ 0 = ZFSet.pair u z ∧ z ∈ ρ 2 ∧
          ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, u = ZFSet.pair p q ∧
            ((ZFSet.pair z p ∈ ρ 3 ∧ ZFSet.pair z q ∈ ρ 3 ∧
              ∃ ξ ∈ ρ 4, ZFSet.pair ξ z ∈ ρ 5 ∧
                ∀ η ∈ ξ, ∀ z' ∈ ρ 6, ZFSet.pair η z' ∈ ρ 5 →
                  ¬ (ZFSet.pair z' p ∈ ρ 3 ∧ ZFSet.pair z' q ∈ ρ 3)) ∨
             ((∀ z' ∈ ρ 6, ¬ (ZFSet.pair z' p ∈ ρ 3 ∧ ZFSet.pair z' q ∈ ρ 3)) ∧
                z = ρ 7))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 3).and
          (((PureDelta0.pair_mem 2 1 7).and ((PureDelta0.pair_mem 2 0 7).and
            (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 3 10).and
              (PureDelta0.ball 0 (PureDelta0.ball 12 ((PureDelta0.pair_mem 1 0 12).imp
                ((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 3 10)).not))))))).or
           ((PureDelta0.ball 10 ((PureDelta0.pair_mem 0 2 8).and
              (PureDelta0.pair_mem 0 1 8)).not).and (PureDelta0.eq 2 11)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, W2, poset.le, θ, W, poset.P, z₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact hW2M
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact poset.P_mem
      · exact hz₀M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hQkM hQkM) hW2M)
  have hSur2 : HasSurjectionIn M (ZFSet.prod Qk Qk) W2 := by
    refine ⟨sur2, hSur2M, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun z hz => ?_⟩
    · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hu
      by_cases hComp : ∃ z' ∈ poset.P, poset.Le z' p ∧ poset.Le z' q
      · obtain ⟨z₁, hz₁P, hz₁p, hz₁q⟩ := hComp
        obtain ⟨ξ₁, hξ₁θ, hξ₁z₁⟩ := hWSurj z₁ hz₁P
        let S : Set Ordinal.{u} :=
          { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧
            poset.Le z p ∧ poset.Le z q }
        obtain ⟨ξ, hξθ, hξr, z, hzP, hξz, hzp, hzq⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ₁.rank, ξ₁, hξ₁θ, rfl, z₁, hz₁P, hξ₁z₁, hz₁p, hz₁q⟩
        have hMin : ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
            ¬ (poset.Le z' p ∧ poset.Le z' q) := fun η hη z' hz' hηz' hGood =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hGood⟩
            (hξr ▸ ZFSet.rank_lt_of_mem hη)
        have hzW2 : z ∈ W2 :=
          ZFSet.mem_sep.mpr ⟨hzP, p, hp, q, hq, hzp, hzq, ξ, hξθ, hξz, hMin⟩
        refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hzW2⟩,
          ZFSet.pair p q, z, rfl, hzW2, p, hp, q, hq, rfl,
          Or.inl ⟨hzp, hzq, ξ, hξθ, hξz, hMin⟩⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, hpq, hz'W2, _, _, _, _, huEq,
          ⟨hz'p, hz'q, ξ', hξ'θ, hξ'z', hMin'⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hz'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp huEq
          have hξEq : ξ' = ξ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with
              hlt | heq | hgt
            · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W2) hξ'z' ⟨hz'p, hz'q⟩).elim
            · exact heq
            · exact (hMin' ξ hgt z hzP hξz ⟨hzp, hzq⟩).elim
          exact (isFunction_of_isFunc hWFunc).2 ξ z' z (hξEq ▸ hξ'z') hξz
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp huEq
          exact (hNo z hzP ⟨hzp, hzq⟩).elim
      · push Not at hComp
        refine ⟨z₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hz₀W2⟩,
          ZFSet.pair p q, z₀, rfl, hz₀W2, p, hp, q, hq, rfl,
          Or.inr ⟨fun z' hz' ⟨h1, h2⟩ => hComp z' hz' h1 h2, rfl⟩⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, hpq, hz'W2, _, _, _, _, huEq,
          ⟨hz'p, hz'q, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hz'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp huEq
          exact (hComp z' (ZFSet.sep_subset hz'W2) hz'p hz'q).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
    · obtain ⟨_, p, hp, q, hq, hzp, hzq, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hz
      exact ⟨ZFSet.pair p q, ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, hz⟩,
         ZFSet.pair p q, z, rfl, hz, p, hp, q, hq, rfl,
         Or.inl ⟨hzp, hzq, ξ, hξθ, hξz, hMin⟩⟩⟩
  exact hasInjectionIn_trans hW2M (TransitiveModel.prod_mem hQkM hQkM) h1M
    (hasInjectionIn_of_hasSurjectionIn hW2M (TransitiveModel.prod_mem hQkM hQkM) hSur2)
    (hasInjectionIn_trans (TransitiveModel.prod_mem hQkM hQkM)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hQkM hQkM h1M h1M hQkInj hQkInj)
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))

/-- Close `{poset.one}` under `≤ ℵ₁`-many dense witnesses and common lower bounds to obtain a
subposet `P' ⊆ poset.P` of size `≤ ℵ₁^M`. -/
private theorem b2_subposet_of_aleph1_dense (poset : ForcingPoset M) {𝒟 : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ P' ∈ M, P' ⊆ poset.P ∧ poset.one ∈ P' ∧ HasInjectionIn M P' (aleph1In M) ∧
      (∀ D ∈ 𝒟, ∀ p ∈ P', ∃ z ∈ P', z ∈ D ∧ poset.Le z p) ∧
      (∀ p ∈ P', ∀ q ∈ P', poset.Compat p q → ∃ r ∈ P', poset.Le r p ∧ poset.Le r q) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice poset.P_mem
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun _ r =>
    ZFSet.sep (fun z => z = poset.one ∨ (∃ Q ∈ ran r, z ∈ Q) ∨
      (∃ Q ∈ ran r, ∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
      (∃ Q ∈ ran r, ∃ p ∈ Q, ∃ q ∈ Q, poset.Le z p ∧ poset.Le z q ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (poset.Le z' p ∧ poset.Le z' q))) poset.P
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 = ρ 3 ∨ (∃ Q ∈ ran (ρ 2), ρ 0 ∈ Q) ∨
      (∃ Q ∈ ran (ρ 2), ∃ p ∈ Q, ∃ D ∈ ρ 4, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 5 ∧
        ∃ ξ ∈ ρ 6, ZFSet.pair ξ (ρ 0) ∈ ρ 7 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 8, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) ∨
      (∃ Q ∈ ran (ρ 2), ∃ p ∈ Q, ∃ q ∈ Q, ZFSet.pair (ρ 0) p ∈ ρ 5 ∧ ZFSet.pair (ρ 0) q ∈ ρ 5 ∧
        ∃ ξ ∈ ρ 6, ZFSet.pair ξ (ρ 0) ∈ ρ 7 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 8, ZFSet.pair η z' ∈ ρ 7 →
            ¬ (ZFSet.pair z' p ∈ ρ 5 ∧ ZFSet.pair z' q ∈ ρ 5))) :=
    (PureDelta0.eq 0 3).or ((PureDelta0.bex_ran 2 (PureDelta0.mem 1 0)).or
      ((PureDelta0.bex_ran 2 (PureDelta0.bex 0 (PureDelta0.bex 6
        ((PureDelta0.mem 3 0).and ((PureDelta0.pair_mem 3 1 8).and
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 4 11).and
            (PureDelta0.ball 0 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 13).imp
              ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 11)).not)))))))))).or
       (PureDelta0.bex_ran 2 (PureDelta0.bex 0 (PureDelta0.bex 1
        ((PureDelta0.pair_mem 3 1 8).and ((PureDelta0.pair_mem 3 0 8).and
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 4 11).and
            (PureDelta0.ball 0 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 13).imp
              ((PureDelta0.pair_mem 0 4 11).and (PureDelta0.pair_mem 0 3 11)).not))))))))))))
  let l := [poset.one, 𝒟, poset.le, θ, W, poset.P]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
    · exact poset.one_mem
    · exact h𝒟M
    · exact poset.le_mem
    · exact hθM
    · exact hWM
    · exact poset.P_mem
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw poset.P_mem l hl
  let seq := wfRecGraph G ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  let P' := ZFSet.sUnion (ran seq)
  have hP'M : P' ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hP'Mem : ∀ z, z ∈ P' ↔ ∃ n : ℕ, z ∈ wfRec G (zfNat.{u} n) := fun z => by
    simp only [P', seq, ZFSet.mem_sUnion, mem_ran]; constructor
    · rintro ⟨Q, ⟨w, hwQ⟩, hzQ⟩
      obtain ⟨w', hw'W, hp⟩ := mem_wfRecGraph.mp hwQ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw'W; exact ⟨n, hzQ⟩
    · rintro ⟨n, hzn⟩
      exact ⟨wfRec G (zfNat n),
        ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩, hzn⟩
  have hStageSubP : ∀ n : ℕ, wfRec G (zfNat.{u} n) ⊆ poset.P := fun n z hz => by
    rw [wfRec_eq] at hz; exact (ZFSet.mem_sep.mp hz).1
  have hP'SubP : P' ⊆ poset.P := fun z hz => let ⟨n, hzn⟩ := (hP'Mem z).mp hz; hStageSubP n hzn
  have hStageM : ∀ n : ℕ, wfRec G (zfNat.{u} n) ∈ M := fun n =>
    hTrans (ran_mem hSeqM)
      (mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩)
  have hStageMono : ∀ m n : ℕ, m ≤ n → wfRec G (zfNat.{u} m) ⊆ wfRec G (zfNat.{u} n) := by
    intro m n hmn; induction n with
    | zero => have hm0 : m = 0 := by omega
              subst hm0; exact fun _ h => h
    | succ k ih =>
      rcases Nat.eq_or_lt_of_le hmn with rfl | hlt
      · exact fun _ h => h
      · intro z hz; have hzk := ih (Nat.lt_succ_iff.mp hlt) hz
        rw [wfRec_eq]; refine ZFSet.mem_sep.mpr ⟨hStageSubP k hzk, Or.inr (Or.inl ?_)⟩
        exact ⟨wfRec G (zfNat k), mem_ran.mpr ⟨zfNat k,
          mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩⟩, hzk⟩
  have hStageInj : ∀ n : ℕ, HasInjectionIn M (wfRec G (zfNat.{u} n)) (aleph1In M) := by
    intro n; induction n with
    | zero =>
      have hQ0Eq : wfRec G (zfNat.{u} 0) = {poset.one} := by
        ext z; rw [wfRec_eq, ZFSet.mem_sep, ZFSet.mem_singleton]; constructor
        · rintro ⟨_, rfl | ⟨Q, hQ, _⟩ | ⟨Q, hQ, _⟩ | ⟨Q, hQ, _⟩⟩
          · rfl
          all_goals
            obtain ⟨w, hwQ⟩ := mem_ran.mp hQ; obtain ⟨w', hw0, _⟩ := mem_wfRecGraph.mp hwQ
            exact (ZFSet.notMem_empty w' hw0).elim
        · rintro rfl; exact ⟨poset.one_mem_P, Or.inl rfl⟩
      rw [hQ0Eq]
      exact hasInjectionIn_trans (TransitiveModel.singleton_mem poset.one_mem) hW h1M
        (isCountableIn_singleton poset.one_mem) (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    | succ k ih =>
      let Qk := wfRec G (zfNat.{u} k)
      have hQkM : Qk ∈ M := hStageM k
      have hRanSubQk : ∀ Q ∈ ran (wfRecGraph G (zfNat.{u} (k + 1))), Q ⊆ Qk := by
        intro Q hQ
        obtain ⟨w, hwQ⟩ := mem_ran.mp hQ
        obtain ⟨w', hw', hp⟩ := mem_wfRecGraph.mp hwQ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hw')
        exact hStageMono j k (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hw'))
      obtain ⟨hW1M, hW1Inj⟩ := b2_closure_W1_inj poset h𝒟M h𝒟Inj1 h𝒟Dense hθM hθOrd hWM hWFunc
        hWSurj hQkM (hStageSubP k) ih
      obtain ⟨hW2M, hW2Inj⟩ :=
        b2_closure_W2_inj poset hθM hθOrd hWM hWFunc hWSurj hQkM ih
      have hSub : wfRec G (zfNat.{u} (k + 1)) ⊆
          (Qk ∪ ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
            ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
              ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P) ∪
          ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ q ∈ Qk, poset.Le z p ∧ poset.Le z q ∧
            ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
              ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
                ¬ (poset.Le z' p ∧ poset.Le z' q)) poset.P := by
        intro z hz; rw [wfRec_eq] at hz
        obtain ⟨hzP, rfl | ⟨Q, hQ, hzQ⟩ | ⟨Q, hQ, p, hpQ, D, hD, h1⟩ |
            ⟨Q, hQ, p, hpQ, q, hqQ, h1⟩⟩ := ZFSet.mem_sep.mp hz
        · have h1k : poset.one ∈ Qk := hStageMono 0 k (Nat.zero_le k) (by
            rw [wfRec_eq]; exact ZFSet.mem_sep.mpr ⟨poset.one_mem_P, Or.inl rfl⟩)
          exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl h1k)))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (hRanSubQk Q hQ hzQ))))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr
            (ZFSet.mem_sep.mpr ⟨hzP, p, hRanSubQk Q hQ hpQ, D, hD, h1⟩))))
        · exact ZFSet.mem_union.mpr (Or.inr
            (ZFSet.mem_sep.mpr ⟨hzP, p, hRanSubQk Q hQ hpQ, q, hRanSubQk Q hQ hqQ, h1⟩))
      exact hasInjectionIn_trans (hStageM (k + 1))
        (TransitiveModel.union_mem (TransitiveModel.union_mem hQkM hW1M) hW2M) h1M
        (hasInjectionIn_of_subset (hStageM (k + 1)) hSub)
        (hasInjectionIn_union_aleph1 (TransitiveModel.union_mem hQkM hW1M) hW2M
          (hasInjectionIn_union_aleph1 hQkM hW1M ih hW1Inj) hW2Inj)
  have hP'Inj1 : HasInjectionIn M P' (aleph1In M) := by
    have hRanInj : HasInjectionIn M (ran seq) (aleph1In M) := by
      have hSeqFunc : ZFSet.IsFunc ZFSet.omega (ran seq) seq :=
        ⟨fun pr hpr => by
            obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hpr
            exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hpr⟩⟩,
         fun n hn => ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => by
          obtain ⟨n', _, hp⟩ := mem_wfRecGraph.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩⟩
      exact hasInjectionIn_trans (ran_mem hSeqM) hW h1M
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hSeqM) hW ⟨seq, hSeqM, hSeqFunc, fun Q hQ =>
          let ⟨n, hnQ⟩ := mem_ran.mp hQ
          ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnQ)).1, hnQ⟩⟩)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    exact hasInjectionIn_sUnion_of_aleph1 (ran_mem hSeqM) hRanInj fun Q hQ => by
      obtain ⟨w, hwQ⟩ := mem_ran.mp hQ; obtain ⟨w', hw', hp⟩ := mem_wfRecGraph.mp hwQ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw'
      exact hStageInj n
  refine ⟨P', hP'M, hP'SubP, (hP'Mem _).mpr ⟨0, by
      rw [wfRec_eq]; exact ZFSet.mem_sep.mpr ⟨poset.one_mem_P, Or.inl rfl⟩⟩, hP'Inj1,
    fun D hD𝒟 p hpP' => ?_, fun p hpP' q hqP' ⟨r₀, hr₀P, hr₀p, hr₀q⟩ => ?_⟩
  · obtain ⟨n, hpn⟩ := (hP'Mem p).mp hpP'
    obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD𝒟 p (hP'SubP hpP')
    obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀p.mem_left
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
    obtain ⟨ξ, hξθ, hξr, z, hzP, hξz, hzD, hzp⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀p.mem_left, hξ₀z₀, hz₀D, hz₀p⟩
    refine ⟨z, (hP'Mem z).mpr ⟨n + 1, by
      rw [wfRec_eq]; refine ZFSet.mem_sep.mpr ⟨hzP, Or.inr (Or.inr (Or.inl ?_))⟩
      exact ⟨wfRec G (zfNat n), mem_ran.mpr ⟨zfNat n,
        mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩, p, hpn, D, hD𝒟, hzD, hzp,
        ξ, hξθ, hξz, fun η hη z' hz' hηz' hGood =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hGood⟩
            (hξr ▸ ZFSet.rank_lt_of_mem hη)⟩⟩, hzD, hzp⟩
  · obtain ⟨n₁, hp1⟩ := (hP'Mem p).mp hpP'
    obtain ⟨n₂, hq2⟩ := (hP'Mem q).mp hqP'
    let m := max n₁ n₂
    have hpm := hStageMono n₁ m (le_max_left _ _) hp1
    have hqm := hStageMono n₂ m (le_max_right _ _) hq2
    obtain ⟨ξ₀, hξ₀θ, hξ₀r₀⟩ := hWSurj r₀ hr₀P
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧
        poset.Le z p ∧ poset.Le z q }
    obtain ⟨ξ, hξθ, hξr, r, hrP, hξrW, hrp, hrq⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, r₀, hr₀P, hξ₀r₀, hr₀p, hr₀q⟩
    exact ⟨r, (hP'Mem r).mpr ⟨m + 1, by
      rw [wfRec_eq]; refine ZFSet.mem_sep.mpr ⟨hrP, Or.inr (Or.inr (Or.inr ?_))⟩
      exact ⟨wfRec G (zfNat m), mem_ran.mpr ⟨zfNat m,
        mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩⟩, p, hpm, q, hqm, hrp, hrq,
        ξ, hξθ, hξrW, fun η hη z' hz' hηz' hGood =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hGood⟩
            (hξr ▸ ZFSet.rank_lt_of_mem hη)⟩⟩, hrp, hrq⟩

/-- `MA(ℵ₁) ∧ 𝔠 = ℵ₂` implies `MA(σ-centred)` (in fact full `MA` for arbitrary ccc posets, by
closing `{poset.one}` under `≤ ℵ₁`-many dense witnesses and common lower bounds). -/
theorem martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn
    (hMA1 : MartinAxiomAleph1In M) (hC2 : ContinuumEqAleph2In M) :
    MartinAxiomSigmaCentredIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro poset hSC 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  have hCCC : HasCCC M poset := isSigmaCentredIn_implies_hasCCC poset hSC
  have h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M) := by
    by_contra hNo
    have h2𝒟 : HasInjectionIn M (aleph2In M) 𝒟 :=
      hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟M h1M hNo
    exact h𝒟Lt (hasInjectionIn_trans hPW aleph2In_mem h𝒟M hC2.2 h2𝒟)
  obtain ⟨P', hP'M, hP'SubP, hOneP', hP'Inj1, hP'Dense, hP'Compat⟩ :=
    b2_subposet_of_aleph1_dense poset h𝒟M h𝒟Inj1 h𝒟Dense
  let le' := poset.le ∩ ZFSet.prod P' P'
  let poset' : ForcingPoset M := {
    P := P'
    le := le'
    one := poset.one
    P_mem := hP'M
    le_mem := TransitiveModel.inter_mem poset.le_mem (TransitiveModel.prod_mem hP'M hP'M)
    one_mem := poset.one_mem
    one_mem_P := hOneP'
    le_subset := fun _ h => (ZFSet.mem_inter.mp h).2
    le_refl := fun p hp => ZFSet.mem_inter.mpr ⟨poset.le_refl p (hP'SubP hp),
      ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩⟩
    le_trans := fun p q r h1 h2 => ZFSet.mem_inter.mpr
      ⟨poset.le_trans (ZFSet.mem_inter.mp h1).1 (ZFSet.mem_inter.mp h2).1,
       ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h1).2).1,
         (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h2).2).2⟩⟩
    le_one := fun p hp => ZFSet.mem_inter.mpr ⟨poset.le_one p (hP'SubP hp),
      ZFSet.pair_mem_prod.mpr ⟨hp, hOneP'⟩⟩
  }
  have hCCC' : HasCCC M poset' := by
    intro A hAM ⟨hASub, hAAnti⟩
    refine hCCC A hAM ⟨fun p hp => hP'SubP (hASub hp), fun p hp q hq hne hComp => ?_⟩
    obtain ⟨r, hrP', hrp, hrq⟩ := hP'Compat p (hASub hp) q (hASub hq) hComp
    exact hAAnti p hp q hq hne
      ⟨r, hrP', ZFSet.mem_inter.mpr ⟨hrp, ZFSet.pair_mem_prod.mpr ⟨hrP', hASub hp⟩⟩,
       ZFSet.mem_inter.mpr ⟨hrq, ZFSet.pair_mem_prod.mpr ⟨hrP', hASub hq⟩⟩⟩
  let fR := ZFSet.sep (fun pr => ∃ D ∈ 𝒟, ∃ D' ∈ TransitiveModel.powersetIn M P',
      pr = ZFSet.pair D D' ∧ (∀ x ∈ D', x ∈ D ∧ x ∈ P') ∧ ∀ x ∈ P', x ∈ D → x ∈ D')
    (ZFSet.prod 𝒟 (TransitiveModel.powersetIn M P'))
  have hfRM : fR ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ D ∈ ρ 1, ∃ D' ∈ ρ 2, ρ 0 = ZFSet.pair D D' ∧
          (∀ x ∈ D', x ∈ D ∧ x ∈ ρ 3) ∧ ∀ x ∈ ρ 3, x ∈ D → x ∈ D') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
         (PureDelta0.ball 5 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [𝒟, TransitiveModel.powersetIn M P', P'] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact h𝒟M
      · exact TransitiveModel.powersetIn_mem hP'M
      · exact hP'M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h𝒟M (TransitiveModel.powersetIn_mem hP'M))
  have hfRFunc : ZFSet.IsFunc 𝒟 (ran fR) fR := by
    refine ⟨fun pr hpr => by
        obtain ⟨D, hD, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hD, mem_ran.mpr ⟨D, hpr⟩⟩,
      fun D hD => ?_⟩
    have hDP : D ∩ P' ∈ TransitiveModel.powersetIn M P' :=
      (TransitiveModel.mem_powersetIn hP'M).mpr
        ⟨TransitiveModel.inter_mem (hTrans h𝒟M hD) hP'M, fun _ h => (ZFSet.mem_inter.mp h).2⟩
    refine ⟨D ∩ P', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hD, hDP⟩, D, hD, D ∩ P', hDP, rfl,
      fun x hx => ZFSet.mem_inter.mp hx, fun x hxP hxD => ZFSet.mem_inter.mpr ⟨hxD, hxP⟩⟩,
      fun D' hD' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext x; rw [ZFSet.mem_inter]; exact ⟨h1 x, fun ⟨hxD, hxP⟩ => h2 x hxP hxD⟩
  have h𝒟'Inj1 : HasInjectionIn M (ran fR) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hfRM) h𝒟M h1M
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfRM) h𝒟M ⟨fR, hfRM, hfRFunc, fun D' hD' =>
        let ⟨D, hDD'⟩ := mem_ran.mp hD'
        ⟨D, (ZFSet.pair_mem_prod.mp (hfRFunc.1 hDD')).1, hDD'⟩⟩)
      h𝒟Inj1
  have h𝒟'Dense : ∀ D' ∈ ran fR, poset'.IsDense D' := by
    intro D' hD'
    obtain ⟨D, hDD'⟩ := mem_ran.mp hD'
    obtain ⟨_, _, hD𝒟, _, _, hpq, _, h2⟩ := ZFSet.mem_sep.mp hDD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    intro p hpP'
    obtain ⟨z, hzP', hzD, hzp⟩ := hP'Dense D hD𝒟 p hpP'
    exact ⟨z, h2 z hzP' hzD, ZFSet.mem_inter.mpr ⟨hzp, ZFSet.pair_mem_prod.mpr ⟨hzP', hpP'⟩⟩⟩
  obtain ⟨H', hH'M, hH'Sub, hOneH', _, hH'Dir, hH'Meet⟩ :=
    hMA1 poset' hCCC' hP'Inj1 (ran fR) (ran_mem hfRM) h𝒟'Inj1 h𝒟'Dense
  let H := ZFSet.sep (fun q => ∃ p ∈ H', poset.Le p q) poset.P
  have hHM : H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [H', poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hH'M
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  refine ⟨H, hHM, ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.one, hOneH', poset.le_refl _ poset.one_mem_P⟩,
    fun p hp q hq hle => let ⟨_, p', hp', hp'p⟩ := ZFSet.mem_sep.mp hp
      ZFSet.mem_sep.mpr ⟨hq, p', hp', poset.le_trans hp'p hle⟩,
    fun p hp q hq => ?_, fun D hD𝒟 => ?_⟩
  · obtain ⟨_, p', hp', hp'p⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨_, q', hq', hq'q⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨r', hr', hr'p', hr'q'⟩ := hH'Dir p' hp' q' hq'
    exact ⟨r', ZFSet.mem_sep.mpr ⟨hP'SubP (hH'Sub hr'), r', hr',
        poset.le_refl _ (hP'SubP (hH'Sub hr'))⟩,
      poset.le_trans (ZFSet.mem_inter.mp hr'p').1 hp'p,
      poset.le_trans (ZFSet.mem_inter.mp hr'q').1 hq'q⟩
  · have hDR := pair_apply_mem (isFunction_of_isFunc hfRFunc)
      ((dom_eq_of_isFunc hfRFunc).symm ▸ hD𝒟)
    obtain ⟨p, hpH', hpD'⟩ := hH'Meet _ (mem_ran.mpr ⟨D, hDR⟩)
    obtain ⟨_, _, _, _, _, hpq, h1, _⟩ := ZFSet.mem_sep.mp hDR
    obtain ⟨rfl, hD'Eq⟩ := ZFSet.pair_inj.mp hpq
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hP'SubP (hH'Sub hpH'), p, hpH',
      poset.le_refl _ (hP'SubP (hH'Sub hpH'))⟩, (h1 p (hD'Eq ▸ hpD')).1⟩

/-- Transfinite recursion step relation for constructing a length-`ω₁` tower from a splitting
family `𝒮` enumerated by `e : ω₁^M → 𝒮`. -/
private def b2S1TowerStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (𝒮 e α r P : ZFSet.{u}) : Prop :=
  (α = ∅ ∧ P = ZFSet.omega) ∨
  (∃ β ∈ α, α = insert β β ∧ IsInfiniteSubOmega P ∧
    ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair β A ∈ r ∧
      AlmostSubset P A ∧ ¬ AlmostSubset A P ∧
    ∃ S ∈ 𝒮, ZFSet.pair β S ∈ e ∧ (P ⊆ S ∨ ∀ n ∈ P, n ∉ S)) ∨
  (α ≠ ∅ ∧ (∀ β ∈ α, α ≠ insert β β) ∧ IsInfiniteSubOmega P ∧
    ∀ β ∈ α, ∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair β A ∈ r →
      AlmostSubset P A)

private theorem b2S1TowerStep_definable {𝒮 e : ZFSet.{u}} (h𝒮M : 𝒮 ∈ M) (heM : e ∈ M) :
    Definable3 M (b2S1TowerStep M 𝒮 e) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  let infRaw (ia iw : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ ia ⊆ ρ iw ∧ ∀ N ∈ ρ iw, ∃ n ∈ ρ ia, N ∈ n) :=
    (PureDelta0.subset ia iw).and
      (PureDelta0.ball iw (PureDelta0.bex (ia + 1) (PureDelta0.mem 1 0)))
  let asRaw (ia ib iw : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N ∈ ρ iw, ∀ n ∈ ρ ia, N ∈ n → n ∈ ρ ib) :=
    PureDelta0.bex iw
      (PureDelta0.ball (ia + 1) ((PureDelta0.mem 1 0).imp (PureDelta0.mem 0 (ib + 2))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 0 = ∅ ∧ ρ 2 = ρ 3) ∨
      (∃ β ∈ ρ 0, ρ 0 = insert β β ∧ (ρ 2 ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ ρ 2, N ∈ n) ∧
        ∃ A ∈ ρ 4, ZFSet.pair β A ∈ ρ 1 ∧
          (∃ N ∈ ρ 3, ∀ n ∈ ρ 2, N ∈ n → n ∈ A) ∧
          ¬ (∃ N ∈ ρ 3, ∀ n ∈ A, N ∈ n → n ∈ ρ 2) ∧
        ∃ S ∈ ρ 5, ZFSet.pair β S ∈ ρ 6 ∧ (ρ 2 ⊆ S ∨ ∀ n ∈ ρ 2, n ∉ S)) ∨
      (ρ 0 ≠ ∅ ∧ (∀ β ∈ ρ 0, ρ 0 ≠ insert β β) ∧
        (ρ 2 ⊆ ρ 3 ∧ ∀ N ∈ ρ 3, ∃ n ∈ ρ 2, N ∈ n) ∧
        ∀ β ∈ ρ 0, ∀ A ∈ ρ 4, ZFSet.pair β A ∈ ρ 1 →
          ∃ N ∈ ρ 3, ∀ n ∈ ρ 2, N ∈ n → n ∈ A)) :=
    ((PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)).or
      ((PureDelta0.bex 0 ((PureDelta0.isSucc 0 1).and ((infRaw 3 4).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 3).and ((asRaw 4 0 5).and
          ((asRaw 0 4 5).not.and (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 9).and
            ((PureDelta0.subset 5 0).or (PureDelta0.ball 5 (PureDelta0.mem 0 1).not))))))))))).or
       ((PureDelta0.isEmpty 0).not.and ((PureDelta0.ball 0 (PureDelta0.isSucc 0 1).not).and
        ((infRaw 2 3).and (PureDelta0.ball 0 (PureDelta0.ball 5
          ((PureDelta0.pair_mem 1 0 3).imp (asRaw 4 0 5))))))))
  have hD := hRaw.toDefinable3 (M := M)
    [ZFSet.omega, TransitiveModel.powersetIn M ZFSet.omega, 𝒮, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
  exact hD.of_iff fun _ _ => by
    simp only [b2S1TowerStep, IsInfiniteSubOmega, AlmostSubset, envCons_zero, envCons_succ,
      envOfList, List.getD_cons_zero, List.getD_cons_succ]

private theorem b2S1TowerStep_partial_props {𝒮 e α r : ZFSet.{u}}
    (hα1 : α ∈ aleph1In M)
    (hrFunc : ZFSet.IsFunc α (TransitiveModel.powersetIn M ZFSet.omega) r)
    (hrStep : ∀ β ∈ α, b2S1TowerStep M 𝒮 e β (restrict r β) (apply r β)) :
    (∀ β ∈ α, IsInfiniteSubOmega (apply r β)) ∧
    (∀ β ∈ α, ∀ γ ∈ α, β ∈ γ →
      AlmostSubset (apply r γ) (apply r β) ∧ ¬ AlmostSubset (apply r β) (apply r γ)) := by
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  have hWInf : IsInfiniteSubOmega ZFSet.omega :=
    ⟨fun _ h => h, fun N hN => ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  have hASTrans : ∀ a b c, a ⊆ ZFSet.omega → AlmostSubset a b → AlmostSubset b c →
      AlmostSubset a c := by
    rintro a b c haW ⟨N₁, hN₁, h1⟩ ⟨N₂, hN₂, h2⟩
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hN₁; obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hN₂
    refine ⟨zfNat (max k₁ k₂), zfNat_mem_omega _, fun n hna hgt => ?_⟩
    obtain ⟨kn, rfl⟩ := mem_omega_iff.mp (haW hna)
    have hkn : max k₁ k₂ < kn := zfNat_mem_iff.mp hgt
    exact h2 (zfNat kn) (h1 (zfNat kn) hna (zfNat_mem_iff.mpr (by omega)))
      (zfNat_mem_iff.mpr (by omega))
  have hαOrd : ZFSet.IsOrdinal α := h1Ord.mem hα1
  have hInf : ∀ β ∈ α, IsInfiniteSubOmega (apply r β) := by
    intro β hβα
    rcases hrStep β hβα with ⟨_, hW'⟩ | ⟨_, _, _, hI, _⟩ | ⟨_, _, hI, _⟩
    · exact hW' ▸ hWInf
    · exact hI
    · exact hI
  refine ⟨hInf, fun β hβα γ hγα hβγ => ?_⟩
  refine ZFSet.mem_wf.induction (C := fun γ => γ ∈ α → ∀ β ∈ γ,
      AlmostSubset (apply r γ) (apply r β) ∧ ¬ AlmostSubset (apply r β) (apply r γ)) γ
    (fun γ ih hγα β hβγ => ?_) hγα β hβγ
  have hβα : β ∈ α := hαOrd.isTransitive _ hγα hβγ
  rcases hrStep γ hγα with ⟨rfl, _⟩ | ⟨δ, hδγ, hγEq, hγInf, A, hAP, hδA, hAS1, hNotAS1, _⟩ |
      ⟨hγ0, hγLim, hγInf, hAllAS⟩
  · exact (ZFSet.notMem_empty β hβγ).elim
  · have hδα : δ ∈ α := hαOrd.isTransitive _ hγα hδγ
    have hAEq : A = apply r δ :=
      (apply_eq_of_mem (isFunction_of_isFunc hrFunc) (mem_restrict.mp hδA).1).symm
    rw [hAEq] at hAS1 hNotAS1
    rcases ZFSet.mem_insert_iff.mp (hγEq ▸ hβγ) with rfl | hβδ
    · exact ⟨hAS1, hNotAS1⟩
    · obtain ⟨hδβ, hNotβδ⟩ := ih δ hδγ hδα β hβδ
      exact ⟨hASTrans _ _ _ (hInf γ hγα).1 hAS1 hδβ, fun hβγ' =>
        hNotβδ (hASTrans _ _ _ (hInf β hβα).1 hβγ' hAS1)⟩
  · have hβP : apply r β ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      apply_mem_codomain hrFunc hβα
    have hβPair : ZFSet.pair β (apply r β) ∈ restrict r γ :=
      mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hrFunc)
        ((dom_eq_of_isFunc hrFunc).symm ▸ hβα), β, hβγ, apply r β, rfl⟩
    have hγβ : AlmostSubset (apply r γ) (apply r β) := hAllAS β hβγ _ hβP hβPair
    have hSuccIn : insert β β ∈ γ := by
      have hSuccOrd : ZFSet.IsOrdinal (insert β β) := by
        have hβOrd := hαOrd.mem hβα
        rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
        refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxβ
          · exact ZFSet.mem_insert_of_mem _ hy
          · exact ZFSet.mem_insert_of_mem _ (hβOrd.isTransitive _ hxβ hy)
        · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxβ
          · exact hβOrd
          · exact hβOrd.mem hxβ
      rcases ZFSet.IsOrdinal.mem_trichotomous hSuccOrd (hαOrd.mem hγα) with hlt | heq | hgt
      · exact hlt
      · exact (hγLim β hβγ heq.symm).elim
      · rcases ZFSet.mem_insert_iff.mp hgt with rfl | h
        · exact (ZFSet.mem_irrefl γ hβγ).elim
        · exact (ZFSet.mem_asymm hβγ h).elim
    have hSuccα : insert β β ∈ α := hαOrd.isTransitive _ hγα hSuccIn
    have hγS : AlmostSubset (apply r γ) (apply r (insert β β)) :=
      hAllAS (insert β β) hSuccIn _ (apply_mem_codomain hrFunc hSuccα)
        (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hrFunc)
          ((dom_eq_of_isFunc hrFunc).symm ▸ hSuccα), insert β β, hSuccIn, _, rfl⟩)
    have hNotβS : ¬ AlmostSubset (apply r β) (apply r (insert β β)) :=
      (ih (insert β β) hSuccIn hSuccα β (ZFSet.mem_insert _ _)).2
    exact ⟨hγβ, fun hβγ' => hNotβS (hASTrans _ _ _ (hInf β hβα).1 hβγ' hγS)⟩

/-- `𝔰 = ℵ₁` implies `𝔱 = ℵ₁` in ZFC: given a splitting family `𝒮` of size `≤ ℵ₁`, build a
strictly almost-decreasing `ω₁`-sequence `⟨T_α : α < ω₁⟩` via transfinite recursion where
`T_{α+1}` is unsplit by `e(α)` (either `T_{α+1} ⊆ e(α)` or `T_{α+1} ∩ e(α) = ∅`); at countable
limit stages a pseudo-intersection exists by `not_isCountableIn_of_isTowerIn`. -/
theorem splittingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (hS : SplittingNumberEqAleph1In M) : TowerNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  obtain ⟨𝒮, h𝒮M, _, h𝒮Inj, h𝒮Split⟩ := hS
  have hWInf : IsInfiniteSubOmega ZFSet.omega :=
    ⟨fun _ h => h, fun N hN => ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  have hWP : ZFSet.omega ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hW, fun _ h => h⟩
  obtain ⟨S₀, hS₀𝒮, _⟩ := h𝒮Split ZFSet.omega hWP hWInf
  obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒮M h1M hS₀𝒮 h𝒮Inj
  obtain ⟨T, hTFuns, hTStep⟩ := exists_ord_seq_of_step h1M h1Ord hPW hWP
    (b2S1TowerStep_definable h𝒮M heM) (fun α hα1 r hrM hrFunc hrPrev => by
      have hαOrd : ZFSet.IsOrdinal α := h1Ord.mem hα1
      by_cases hα0 : α = ∅
      · exact ⟨ZFSet.omega, hWP, Or.inl ⟨hα0, rfl⟩⟩
      by_cases hαSucc : ∃ β ∈ α, α = insert β β
      · obtain ⟨β, hβα, hαEq⟩ := hαSucc
        have hβ1 : β ∈ aleph1In M := h1Ord.isTransitive _ hα1 hβα
        have hAInf : IsInfiniteSubOmega (apply r β) :=
          (b2S1TowerStep_partial_props hα1 hrFunc hrPrev).1 β hβα
        have hAP : apply r β ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          apply_mem_codomain hrFunc hβα
        have hAM : apply r β ∈ M := hTrans hPW hAP
        have hβPair : ZFSet.pair β (apply r β) ∈ r :=
          pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hβα)
        have hSβPair : ZFSet.pair β (apply e β) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hβ1)
        have hSβ𝒮 : apply e β ∈ 𝒮 := apply_mem_codomain heFunc hβ1
        have hSβM : apply e β ∈ M := hTrans h𝒮M hSβ𝒮
        by_cases hInterInf : IsInfiniteSubOmega (apply r β ∩ apply e β)
        · obtain ⟨P, hPP, hPSub, hPInf, hDiffInf⟩ := exists_split_of_isInfiniteSubOmega
            (TransitiveModel.inter_mem hAM hSβM) hInterInf
          refine ⟨P, hPP, Or.inr (Or.inl ⟨β, hβα, hαEq, hPInf, apply r β, hAP, hβPair,
            ⟨∅, ZFSet.omega_zero, fun n hn _ => (ZFSet.mem_inter.mp (hPSub hn)).1⟩,
            fun ⟨N, hNW, hAS⟩ => ?_, apply e β, hSβ𝒮, hSβPair,
            Or.inl fun n hn => (ZFSet.mem_inter.mp (hPSub hn)).2⟩)⟩
          obtain ⟨n, hnDiff, hNn⟩ := hDiffInf.2 N hNW
          obtain ⟨hnI, hnNotP⟩ := ZFSet.mem_sdiff.mp hnDiff
          exact hnNotP (hAS n (ZFSet.mem_inter.mp hnI).1 hNn)
        · have hSdiffInf : IsInfiniteSubOmega (apply r β \ apply e β) := by
            refine ⟨fun n hn => hAInf.1 (ZFSet.mem_sdiff.mp hn).1, fun N hNW => ?_⟩
            have hNotCof : ¬ ∀ K ∈ ZFSet.omega, ∃ n ∈ apply r β ∩ apply e β, K ∈ n := fun h =>
              hInterInf ⟨fun n hn => hAInf.1 (ZFSet.mem_inter.mp hn).1, h⟩
            push Not at hNotCof
            obtain ⟨K, hKW, hNoI⟩ := hNotCof
            obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW; obtain ⟨kK, rfl⟩ := mem_omega_iff.mp hKW
            obtain ⟨n, hnA, hMax⟩ := hAInf.2 (zfNat (max kN kK)) (zfNat_mem_omega _)
            obtain ⟨kn, rfl⟩ := mem_omega_iff.mp (hAInf.1 hnA)
            have hkn : max kN kK < kn := zfNat_mem_iff.mp hMax
            refine ⟨zfNat kn, ZFSet.mem_sdiff.mpr ⟨hnA, fun hnS => ?_⟩,
              zfNat_mem_iff.mpr (by omega)⟩
            exact hNoI (zfNat kn) (ZFSet.mem_inter.mpr ⟨hnA, hnS⟩)
              (zfNat_mem_iff.mpr (by omega))
          obtain ⟨P, hPP, hPSub, hPInf, hDiffInf⟩ := exists_split_of_isInfiniteSubOmega
            (TransitiveModel.sdiff_mem hAM hSβM) hSdiffInf
          refine ⟨P, hPP, Or.inr (Or.inl ⟨β, hβα, hαEq, hPInf, apply r β, hAP, hβPair,
            ⟨∅, ZFSet.omega_zero, fun n hn _ => (ZFSet.mem_sdiff.mp (hPSub hn)).1⟩,
            fun ⟨N, hNW, hAS⟩ => ?_, apply e β, hSβ𝒮, hSβPair,
            Or.inr fun n hn => (ZFSet.mem_sdiff.mp (hPSub hn)).2⟩)⟩
          obtain ⟨n, hnDiff, hNn⟩ := hDiffInf.2 N hNW
          obtain ⟨hnSD, hnNotP⟩ := ZFSet.mem_sdiff.mp hnDiff
          exact hnNotP (hAS n (ZFSet.mem_sdiff.mp hnSD).1 hNn)
      · push Not at hαSucc
        obtain ⟨hInf, hDec⟩ := b2S1TowerStep_partial_props hα1 hrFunc hrPrev
        have hExPI : ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega,
            IsInfiniteSubOmega P ∧ ∀ β ∈ α, AlmostSubset P (apply r β) := by
          by_contra hNo; push Not at hNo
          exact not_isCountableIn_of_isTowerIn (hTrans h1M hα1) hrM
            ⟨hαOrd, hrFunc, hInf, hDec, hNo⟩ (isCountableIn_of_mem_aleph1In hα1)
        obtain ⟨P, hPP, hPInf, hPAS⟩ := hExPI
        refine ⟨P, hPP, Or.inr (Or.inr ⟨hα0, hαSucc, hPInf, fun β hβα A _ hβA => ?_⟩)⟩
        have hAEq : A = apply r β := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hβA).symm
        exact hAEq ▸ hPAS β hβα)
  obtain ⟨hTM, hTFunc⟩ := (TransitiveModel.mem_funsIn h1M hPW).mp hTFuns
  have hTInf : ∀ α ∈ aleph1In M, IsInfiniteSubOmega (apply T α) := fun α hα1 => by
    rcases hTStep α hα1 with ⟨_, hW'⟩ | ⟨_, _, _, hI, _⟩ | ⟨_, _, hI, _⟩
    · exact hW' ▸ hWInf
    · exact hI
    · exact hI
  have hTDec : ∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M, α ∈ β →
      AlmostSubset (apply T β) (apply T α) ∧ ¬ AlmostSubset (apply T α) (apply T β) := by
    intro α hα1 β hβ1 hαβ
    have hβS1 : insert β β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 β hβ1
    let r := restrict T (insert β β)
    have hrM : r ∈ M := restrict_mem hTM (hTrans h1M hβS1)
    have hrFunc : ZFSet.IsFunc (insert β β) (TransitiveModel.powersetIn M ZFSet.omega) r :=
      ⟨fun p hp => let ⟨hpT, γ, hγ, A, hE⟩ := mem_restrict.mp hp
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hγ, (ZFSet.pair_mem_prod.mp (hTFunc.1 (hE ▸ hpT))).2⟩,
       fun γ hγ => let ⟨A, hγA, hu⟩ := hTFunc.2 γ (h1Ord.isTransitive _ hβS1 hγ)
        ⟨A, mem_restrict.mpr ⟨hγA, γ, hγ, A, rfl⟩, fun A' hA' => hu A' (mem_restrict.mp hA').1⟩⟩
    have hrApp : ∀ γ ∈ insert β β, apply r γ = apply T γ := fun γ hγ =>
      apply_eq_of_mem (isFunction_of_isFunc hrFunc) (mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hTFunc)
          ((dom_eq_of_isFunc hTFunc).symm ▸ h1Ord.isTransitive _ hβS1 hγ), γ, hγ, _, rfl⟩)
    have hrPrev : ∀ γ ∈ insert β β, b2S1TowerStep M 𝒮 e γ (restrict r γ) (apply r γ) :=
      fun γ hγ => by
        have hRestrEq : restrict r γ = restrict T γ := by
          ext p; simp only [r, mem_restrict]
          exact ⟨fun ⟨⟨hpT, _⟩, δ, hδγ, A, hE⟩ => ⟨hpT, δ, hδγ, A, hE⟩,
            fun ⟨hpT, δ, hδγ, A, hE⟩ =>
              ⟨⟨hpT, δ, (h1Ord.mem hβS1).isTransitive _ hγ hδγ, A, hE⟩, δ, hδγ, A, hE⟩⟩
        rw [hRestrEq, hrApp γ hγ]
        exact hTStep γ (h1Ord.isTransitive _ hβS1 hγ)
    have hRes := (b2S1TowerStep_partial_props hβS1 hrFunc hrPrev).2
      α (ZFSet.mem_insert_of_mem _ hαβ) β (ZFSet.mem_insert _ _) hαβ
    rwa [hrApp α (ZFSet.mem_insert_of_mem _ hαβ), hrApp β (ZFSet.mem_insert _ _)] at hRes
  refine ⟨T, hTM, h1Ord, hTFunc, hTInf, hTDec, fun A hAP hAInf => ?_⟩
  obtain ⟨S, hS𝒮, hAS1, hAS2⟩ := h𝒮Split A hAP hAInf
  obtain ⟨β, hβ1, hβS⟩ := heSurj S hS𝒮
  have hβS1 : insert β β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 β hβ1
  refine ⟨insert β β, hβS1, fun ⟨N, hNW, hAS⟩ => ?_⟩
  rcases hTStep (insert β β) hβS1 with ⟨h0, _⟩ |
      ⟨β', hβ', hEq, _, _, _, _, _, _, S', _, hβ'S', hUnsplit⟩ | ⟨_, hLim, _⟩
  · exact ZFSet.notMem_empty β (h0 ▸ ZFSet.mem_insert _ _)
  · have hβEq : β' = β := by
      have h12 : β' ∈ insert β β := hβ'
      have h21 : β ∈ insert β' β' := hEq ▸ ZFSet.mem_insert _ _
      rcases ZFSet.mem_insert_iff.mp h12 with h | h
      · exact h
      · exact (ZFSet.mem_insert_iff.mp h21).elim Eq.symm (fun h' => (ZFSet.mem_asymm h h').elim)
    subst hβEq
    have hSEq : S' = S := (isFunction_of_isFunc heFunc).2 β' S' S hβ'S' hβS
    subst hSEq
    rcases hUnsplit with hSub | hDisj
    · obtain ⟨n, hnDiff, hNn⟩ := hAS2.2 N hNW
      obtain ⟨hnA, hnNotS⟩ := ZFSet.mem_sdiff.mp hnDiff
      exact hnNotS (hSub (hAS n hnA hNn))
    · obtain ⟨n, hnInt, hNn⟩ := hAS1.2 N hNW
      obtain ⟨hnA, hnS⟩ := ZFSet.mem_inter.mp hnInt
      exact hDisj n (hAS n hnA hNn) hnS
  · exact hLim β (ZFSet.mem_insert _ _) rfl

/-- `MA(ℵ₁)` implies `¬ (𝔰 = ℵ₁)` (combining `𝔰 = ℵ₁ → 𝔱 = ℵ₁` with `MA(ℵ₁) → ¬ (𝔱 = ℵ₁)`). -/
theorem martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ SplittingNumberEqAleph1In M :=
  fun hS => martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hS)

end Part1DefsAndHelpers

/-! ### Cohen Preservation of `𝔰 = ℵ₁` and Models 1–4 Evaluations -/

section CohenSplittingAndModels

private theorem b2_cohenPoset_restrict_coord_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ I q : ZFSet.{u}} (hκM : κ ∈ M) (hIM : I ∈ M) (hqP : q ∈ (cohenPoset M κ hκM).P) :
    let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair α' m) b) q
    r ∈ (cohenPoset M I hIM).P ∧ r ∈ (cohenPoset M κ hκM).P := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
  let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    z = ZFSet.pair (ZFSet.pair α' m) b) q
  have hrM : r ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α' ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair α' m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hqM
  have hrFn : IsFunction r := ⟨fun z hz => hqFn.1 z (ZFSet.sep_subset hz),
    fun x y₁ y₂ h1 h2 => hqFn.2 x y₁ y₂ (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩
  have hrFin : IsFiniteIn M (dom r) := isFiniteIn_of_subset (dom_mem hrM) (dom_mem hqM)
    (fun x hx => let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.sep_subset hxy⟩) hqFin
  exact ⟨(mem_cohenPoset_P hIM).mpr ⟨hrM, fun z hz => by
      obtain ⟨_, α', hα', m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα', hm⟩, hb⟩, hrFn, hrFin⟩,
    (mem_cohenPoset_P hκM).mpr ⟨hrM, fun z hz => hqSub (ZFSet.sep_subset hz), hrFn, hrFin⟩⟩

private theorem b2_cohenPoset_nice_support_omega_countable {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ F : ZFSet.{u}} (hκM : κ ∈ M)
    (hFFuns : F ∈ TransitiveModel.funsIn M ZFSet.omega (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u},
      ∃ p ∈ apply F n, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
    I ∈ M ∧ IsCountableIn M I := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let poset := cohenPoset M κ hκM
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns
  let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u},
    ∃ p ∈ apply F n, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  have hIM : I ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ A ∈ ran (ρ 2), ZFSet.pair n A ∈ ρ 2 ∧ ∃ p ∈ A,
          ∃ m ∈ ρ 1, ∃ b ∈ ρ 3,
            ∃ z ∈ p, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u b ∧ u = ZFSet.pair (ρ 0) m) :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 0 (PureDelta0.bex 4 (PureDelta0.bex 7 (PureDelta0.bex 2
          (PureDelta0.bex 0 (PureDelta0.bex 0
            ((PureDelta0.isPair 0 3 2).and (PureDelta0.isPair 8 4 0))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, F, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hκM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hnW => ⟨?_, ?_⟩
    · rintro ⟨A, _, hnA, p, hpA, m, hm, b, hb, z, hzp, _, _, u, _, rfl, rfl⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc hFFunc) hnA] at hpA
      exact ⟨p, hpA, m, hm, b, hb, hzp⟩
    · rintro ⟨p, hp, m, hm, b, hb, hpm⟩
      have hnDom : n ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hnW
      have hnPair := pair_apply_mem (isFunction_of_isFunc hFFunc) hnDom
      exact ⟨apply F n, mem_ran.mpr ⟨n, hnPair⟩, hnPair, p, hp, m, hm, b, hb,
        ZFSet.pair (ZFSet.pair (ρ 0) m) b, hpm, {ZFSet.pair (ρ 0) m},
        ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair (ρ 0) m,
        ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
  -- `U = ⋃_{A ∈ ran F} A` is countable since `ran F` is countable and each `A` is an antichain.
  have hRanFCnt : IsCountableIn M (ran F) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hFM) hW
      ⟨F, hFM, ⟨fun z hz => by
        obtain ⟨n, hn, A, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hFFunc.2⟩,
        fun A hA => let ⟨n, hnA⟩ := mem_ran.mp hA
          ⟨n, (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).1, hnA⟩⟩ isCountableIn_omega
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hUCnt : IsCountableIn M U :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanFCnt fun A hA => by
      obtain ⟨n, hnA⟩ := mem_ran.mp hA
      have hAnt := (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2
      exact cohenPoset_hasCCC hκM A hAnt.1 hAnt.2
  -- `E = ⋃_{p ∈ U} p` is a countable union of finite sets, hence countable.
  let E := ZFSet.sUnion U
  have hEM : E ∈ M := TransitiveModel.sUnion_mem hUM
  have hECnt : IsCountableIn M E :=
    isCountableIn_sUnion_of_isCountableIn hUM hUCnt fun p hpU => by
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨n, hnA⟩ := mem_ran.mp hAF
      have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
      obtain ⟨hpM, _, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
      have hDomCnt : IsCountableIn M (dom p) := isCountableIn_of_isFiniteIn (dom_mem hpM) hpFin
      -- `p` is bijective with `dom p` via `x ↦ (x, p(x))`.
      let g := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ z ∈ p, ∃ y ∈ ran p,
        pr = ZFSet.pair x z ∧ z = ZFSet.pair x y) (ZFSet.prod (dom p) p)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ z ∈ ρ 2, ∃ y ∈ ρ 3,
              ρ 0 = ZFSet.pair x z ∧ z = ZFSet.pair x y) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.isPair 2 1 3).and (PureDelta0.isPair 2 0 1))))
        have hD1 := hRaw.toDefinable1 (M := M) [dom p, p, ran p] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact dom_mem hpM
          · exact hpM
          · exact ran_mem hpM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem (dom_mem hpM) hpM)
      refine isCountableIn_of_hasSurjectionIn hpM (dom_mem hpM) ⟨g, hgM, ⟨?_, ?_⟩, ?_⟩ hDomCnt
      · exact fun pr hpr => ZFSet.sep_subset hpr
      · intro x hx
        obtain ⟨y, hxy⟩ := mem_dom.mp hx
        refine ⟨ZFSet.pair x y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxy⟩,
          x, hx, ZFSet.pair x y, hxy, y, mem_ran.mpr ⟨x, hxy⟩, rfl, rfl⟩, fun z hz => ?_⟩
        obtain ⟨_, x', _, z', hz', y', _, hpr, rfl⟩ := ZFSet.mem_sep.mp hz
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
        rw [hpFn.2 x y' y hz' hxy]
      · intro z hz
        obtain ⟨x, y, rfl⟩ := hpFn.1 z hz
        exact ⟨x, mem_dom.mpr ⟨y, hz⟩, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hz⟩, x, mem_dom.mpr ⟨y, hz⟩,
            ZFSet.pair x y, hz, y, mem_ran.mpr ⟨x, hz⟩, rfl, rfl⟩⟩
  -- Map `z = ((α, m), b) ∈ E` to `α ∈ I` (or surject a subset of `E` onto `I`).
  let E₀ := ZFSet.sep (fun z => ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    z = ZFSet.pair (ZFSet.pair α m) b) E
  have hE₀M : E₀ ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair α m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hEM
  let proj := ZFSet.sep (fun pr => ∃ z ∈ E₀, ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u},
    ∃ b ∈ zfNat.{u} 2, pr = ZFSet.pair z α ∧ z = ZFSet.pair (ZFSet.pair α m) b) (ZFSet.prod E₀ I)
  have hProjM : proj ∈ M := by
    have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ α ∈ ρ 2, ∃ m ∈ ρ 3, ∃ b ∈ ρ 4,
          ρ 0 = ZFSet.pair z α ∧ z = ZFSet.pair (ZFSet.pair α m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.isPair 3 2 4).and (hPP 2 1 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [E₀, I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hE₀M hIM)
  have hE₀Cnt : IsCountableIn M E₀ := isCountableIn_of_subset hE₀M hEM ZFSet.sep_subset hECnt
  refine ⟨hIM, isCountableIn_of_hasSurjectionIn hIM hE₀M ⟨proj, hProjM, ⟨?_, ?_⟩, ?_⟩ hE₀Cnt⟩
  · exact fun pr hpr => ZFSet.sep_subset hpr
  · intro z hz
    obtain ⟨_, α, hα, m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
    refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hα⟩, _, hz, α, hα, m, hm, b, hb,
      rfl, rfl⟩, fun α' hα' => ?_⟩
    obtain ⟨_, _, _, α'', _, m', _, b', _, hpr, hEq⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hpr
    rw [← h1] at hEq
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hEq).1).1.symm
  · intro α hαI
    obtain ⟨_, n, hnW, p, hpF, m, hmW, b, hb2, hpm⟩ := ZFSet.mem_sep.mp hαI
    have hnDom : n ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hnW
    have hpU : p ∈ U := ZFSet.mem_sUnion.mpr ⟨apply F n, mem_ran.mpr ⟨n,
      pair_apply_mem (isFunction_of_isFunc hFFunc) hnDom⟩, hpF⟩
    have hzE : ZFSet.pair (ZFSet.pair α m) b ∈ E := ZFSet.mem_sUnion.mpr ⟨p, hpU, hpm⟩
    have hzE₀ : ZFSet.pair (ZFSet.pair α m) b ∈ E₀ :=
      ZFSet.mem_sep.mpr ⟨hzE, α, hαI, m, hmW, b, hb2, rfl⟩
    exact ⟨_, hzE₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzE₀, hαI⟩,
      _, hzE₀, α, hαI, m, hmW, b, hb2, rfl, rfl⟩⟩

/-- Build the interleaved sequence `seq : ω → ω × ω` of strictly increasing pairs `(a_m, b_m)`
hitting every `(r, K) ∈ GoodI × ω` for Cohen splitting-family preservation. -/
private theorem b2_cohenPoset_split_seq {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ I F p₀ : ZFSet.{u}} (hκM : κ ∈ M) (hIM : I ∈ M) (hICnt : IsCountableIn M I)
    (hFFuns : F ∈ TransitiveModel.funsIn M ZFSet.omega (antichainsIn M (cohenPoset M κ hκM)))
    (hp₀P : p₀ ∈ (cohenPoset M κ hκM).P)
    (hHit : ∀ r ∈ (cohenPoset M I hIM).P, (cohenPoset M κ hκM).Compat p₀ r →
      ∀ B ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, B ∈ a ∧
        ∃ u ∈ apply F a, (cohenPoset M κ hκM).Compat r u) :
    let poset := cohenPoset M κ hκM
    let GoodI := ZFSet.sep (fun r => poset.Compat p₀ r) (cohenPoset M I hIM).P
    ∃ enum ∈ TransitiveModel.funsIn M ZFSet.omega (ZFSet.prod GoodI ZFSet.omega),
      ran enum = ZFSet.prod GoodI ZFSet.omega ∧
      ∃ seq ∈ TransitiveModel.funsIn M ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega),
        apply seq (zfNat.{u} 0) = ZFSet.pair ∅ ∅ ∧
        ∀ m : ℕ, ∃ pA ∈ ZFSet.omega.{u}, ∃ pB ∈ ZFSet.omega.{u},
          apply seq (zfNat.{u} m) = ZFSet.pair pA pB ∧
          ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            apply seq (zfNat.{u} (m + 1)) = ZFSet.pair a b ∧ pB ∈ a ∧ a ∈ b ∧
            ∃ pr ∈ ZFSet.prod GoodI ZFSet.omega, ZFSet.pair (zfNat.{u} m) pr ∈ enum ∧
              ∃ r ∈ GoodI, ∃ K ∈ ZFSet.omega.{u}, pr = ZFSet.pair r K ∧ K ∈ a ∧
                (∃ A ∈ ran F, ZFSet.pair a A ∈ F ∧ ∃ u ∈ A, poset.Compat r u) ∧
                (∃ B ∈ ran F, ZFSet.pair b B ∈ F ∧ ∃ u ∈ B, poset.Compat r u) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let poset := cohenPoset M κ hκM
  let posI := cohenPoset M I hIM
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns
  let GoodI := ZFSet.sep (fun r => poset.Compat p₀ r) posI.P
  have hGoodIM : GoodI ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ w ∈ ρ 1, ZFSet.pair w (ρ 2) ∈ ρ 3 ∧ ZFSet.pair w (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 4))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, p₀, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact poset.P_mem
      · exact hTrans poset.P_mem hp₀P
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [ForcingPoset.Compat, ForcingPoset.Le, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) posI.P_mem
  have hGoodICnt : IsCountableIn M GoodI :=
    isCountableIn_of_subset hGoodIM posI.P_mem ZFSet.sep_subset
      (isCountableIn_cohenPoset_of_isCountableIn hIM hICnt)
  let r₀ := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair α' m) b) p₀
  have hr₀Good : r₀ ∈ GoodI := by
    obtain ⟨hr₀I, hr₀κ⟩ := b2_cohenPoset_restrict_coord_mem hκM hIM hp₀P
    exact ZFSet.mem_sep.mpr ⟨hr₀I, p₀, hp₀P, poset.le_refl p₀ hp₀P,
      (cohenPoset_le_iff hκM).mpr ⟨hp₀P, hr₀κ, ZFSet.sep_subset⟩⟩
  let Pairs := ZFSet.prod GoodI ZFSet.omega.{u}
  have hPairsM : Pairs ∈ M := TransitiveModel.prod_mem hGoodIM hW
  have hPairsCnt : IsCountableIn M Pairs :=
    hasInjectionIn_trans hPairsM hWW hW
      (hasInjectionIn_prod_map hGoodIM hW hW hW hGoodICnt (hasInjectionIn_refl hW))
      hasInjectionIn_omega_prod_omega
  obtain ⟨enum, hEnumFuns, hEnumRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hPairsM hPairsM (fun _ h => h) hPairsCnt
      (ZFSet.pair_mem_prod.mpr ⟨hr₀Good, ZFSet.omega_zero⟩)
  obtain ⟨hEnumM, hEnumFunc⟩ := (TransitiveModel.mem_funsIn hW hPairsM).mp hEnumFuns
  let Step (m prev y : ZFSet.{u}) : Prop :=
    ∃ pA ∈ ZFSet.omega.{u}, ∃ pB ∈ ZFSet.omega.{u}, prev = ZFSet.pair pA pB ∧
    ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, y = ZFSet.pair a b ∧
      pB ∈ a ∧ a ∈ b ∧
      ∃ pr ∈ Pairs, ZFSet.pair m pr ∈ enum ∧
        ∃ r ∈ GoodI, ∃ K ∈ ZFSet.omega.{u}, pr = ZFSet.pair r K ∧ K ∈ a ∧
          (∃ A ∈ ran F, ZFSet.pair a A ∈ F ∧ ∃ u ∈ A, poset.Compat r u) ∧
          (∃ B ∈ ran F, ZFSet.pair b B ∈ F ∧ ∃ u ∈ B, poset.Compat r u)
  have hStepDef : Definable3 M Step := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pA ∈ ρ 3, ∃ pB ∈ ρ 3, ρ 1 = ZFSet.pair pA pB ∧
        ∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ρ 2 = ZFSet.pair a b ∧ pB ∈ a ∧ a ∈ b ∧
        ∃ pr ∈ ρ 4, ZFSet.pair (ρ 0) pr ∈ ρ 5 ∧
          ∃ r ∈ ρ 6, ∃ K ∈ ρ 3, pr = ZFSet.pair r K ∧ K ∈ a ∧
            (∃ A ∈ ran (ρ 7), ZFSet.pair a A ∈ ρ 7 ∧ ∃ u ∈ A,
              ∃ w ∈ ρ 8, ZFSet.pair w r ∈ ρ 9 ∧ ZFSet.pair w u ∈ ρ 9) ∧
            (∃ B ∈ ran (ρ 7), ZFSet.pair b B ∈ ρ 7 ∧ ∃ u ∈ B,
              ∃ w ∈ ρ 8, ZFSet.pair w r ∈ ρ 9 ∧ ZFSet.pair w u ∈ ρ 9)) :=
      PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 6).and
          ((PureDelta0.mem 2 1).and ((PureDelta0.mem 1 0).and
            (PureDelta0.bex 8 ((PureDelta0.pair_mem 5 0 10).and
              (PureDelta0.bex 11 (PureDelta0.bex 9 ((PureDelta0.isPair 1 0 2).and
                ((PureDelta0.mem 0 4).and
                  ((PureDelta0.bex_ran 14 ((PureDelta0.pair_mem 5 0 15).and
                    (PureDelta0.bex 0 (PureDelta0.bex 17
                      ((PureDelta0.pair_mem 0 4 19).and
                        (PureDelta0.pair_mem 0 1 19)))))).and
                  (PureDelta0.bex_ran 14 ((PureDelta0.pair_mem 4 0 15).and
                    (PureDelta0.bex 0 (PureDelta0.bex 17
                      ((PureDelta0.pair_mem 0 4 19).and
                        (PureDelta0.pair_mem 0 1 19))))))))))))))))))))
    have hD3 := hRaw.toDefinable3 (M := M)
      [ZFSet.omega, Pairs, enum, GoodI, F, poset.P, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hPairsM
        · exact hEnumM
        · exact hGoodIM
        · exact hFM
        · exact poset.P_mem
        · exact poset.le_mem)
    exact hD3.of_iff fun _ _ => by
      simp only [Step, ForcingPoset.Compat, ForcingPoset.Le, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
  have hStepEx : ∀ m ∈ ZFSet.omega.{u}, ∀ prev ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      ∃ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, Step m prev y := by
    intro m hmW prev hprev
    obtain ⟨pA, hpAW, pB, hpBW, rfl⟩ := ZFSet.mem_prod.mp hprev
    have hmDom : m ∈ dom enum := by rw [dom_eq_of_isFunc hEnumFunc]; exact hmW
    have hprMem := apply_mem_codomain hEnumFunc hmW
    have hPairEnum := pair_apply_mem (isFunction_of_isFunc hEnumFunc) hmDom
    obtain ⟨r, hrG, K, hKW, hrKEq⟩ := ZFSet.mem_prod.mp hprMem
    obtain ⟨hrI, hrComp⟩ := ZFSet.mem_sep.mp hrG
    obtain ⟨kB, rfl⟩ := mem_omega_iff.mp hpBW
    obtain ⟨kK, rfl⟩ := mem_omega_iff.mp hKW
    obtain ⟨a, haW, haGt, u₁, hu₁F, hu₁C⟩ :=
      hHit r hrI hrComp (zfNat (max kB kK)) (zfNat_mem_omega _)
    obtain ⟨ka, rfl⟩ := mem_omega_iff.mp haW
    have hka : max kB kK < ka := zfNat_mem_iff.mp haGt
    obtain ⟨b, hbW, hbGt, u₂, hu₂F, hu₂C⟩ := hHit r hrI hrComp (zfNat ka) (zfNat_mem_omega ka)
    have haDom : zfNat.{u} ka ∈ dom F := by
      rw [dom_eq_of_isFunc hFFunc]; exact zfNat_mem_omega ka
    have hbDom : b ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hbW
    refine ⟨ZFSet.pair (zfNat ka) b, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega ka, hbW⟩,
      pA, hpAW, zfNat kB, zfNat_mem_omega kB, rfl, zfNat ka, zfNat_mem_omega ka, b, hbW, rfl,
      zfNat_mem_iff.mpr (by omega), hbGt, apply enum m, hprMem, hPairEnum, r, hrG, zfNat kK,
      zfNat_mem_omega kK, hrKEq, zfNat_mem_iff.mpr (by omega),
      ⟨apply F (zfNat ka), mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hFFunc) haDom⟩,
        pair_apply_mem (isFunction_of_isFunc hFFunc) haDom, u₁, hu₁F, hu₁C⟩,
      ⟨apply F b, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hFFunc) hbDom⟩,
        pair_apply_mem (isFunction_of_isFunc hFFunc) hbDom, u₂, hu₂F, hu₂C⟩⟩
  obtain ⟨seq, hSeqFuns, hSeq0, hSeqStep⟩ := exists_omega_chain_of_step hWW
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩) hStepDef hStepEx
  exact ⟨enum, hEnumFuns, hEnumRan, seq, hSeqFuns, hSeq0, hSeqStep⟩

private theorem b2_cohenPoset_build_split_set {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ I F p₀ : ZFSet.{u}} (hκM : κ ∈ M) (hIM : I ∈ M) (hICnt : IsCountableIn M I)
    (hFFuns : F ∈ TransitiveModel.funsIn M ZFSet.omega (antichainsIn M (cohenPoset M κ hκM)))
    (hp₀P : p₀ ∈ (cohenPoset M κ hκM).P)
    (hHit : ∀ r ∈ (cohenPoset M I hIM).P, (cohenPoset M κ hκM).Compat p₀ r →
      ∀ B ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, B ∈ a ∧
        ∃ u ∈ apply F a, (cohenPoset M κ hκM).Compat r u) :
    ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega S ∧
      ∀ r ∈ (cohenPoset M I hIM).P, (cohenPoset M κ hκM).Compat p₀ r →
        ∀ K ∈ ZFSet.omega.{u},
          (∃ a ∈ S, K ∈ a ∧ ∃ u ∈ apply F a, (cohenPoset M κ hκM).Compat r u) ∧
          (∃ b ∈ ZFSet.omega.{u}, b ∉ S ∧ K ∈ b ∧
            ∃ u ∈ apply F b, (cohenPoset M κ hκM).Compat r u) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let poset := cohenPoset M κ hκM
  let posI := cohenPoset M I hIM
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns
  let GoodI := ZFSet.sep (fun r => poset.Compat p₀ r) posI.P
  let Pairs := ZFSet.prod GoodI ZFSet.omega.{u}
  obtain ⟨enum, hEnumFuns, hEnumRan, seq, hSeqFuns, hSeq0, hSeqStep⟩ :=
    b2_cohenPoset_split_seq hκM hIM hICnt hFFuns hp₀P hHit
  have hGoodIM : GoodI ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ w ∈ ρ 1, ZFSet.pair w (ρ 2) ∈ ρ 3 ∧ ZFSet.pair w (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 4))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, p₀, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact poset.P_mem
      · exact hTrans poset.P_mem hp₀P
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [ForcingPoset.Compat, ForcingPoset.Le, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) posI.P_mem
  obtain ⟨hEnumM, hEnumFunc⟩ :=
    (TransitiveModel.mem_funsIn hW (TransitiveModel.prod_mem hGoodIM hW)).mp hEnumFuns
  obtain ⟨hSeqM, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hWW).mp hSeqFuns
  have hSeqCoords : ∀ m : ℕ, ∃ a b : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} a) (zfNat.{u} b) ∧ a < b ∧
      ∀ a' b' : ℕ, apply seq (zfNat.{u} m) = ZFSet.pair (zfNat.{u} a') (zfNat.{u} b') →
        b' < a := by
    intro m
    obtain ⟨pA, hpAW, pB, hpBW, hPrevEq, a, haW, b, hbW, hNextEq, hpBa, hab, _⟩ := hSeqStep m
    obtain ⟨ka, rfl⟩ := mem_omega_iff.mp haW
    obtain ⟨kb, rfl⟩ := mem_omega_iff.mp hbW
    obtain ⟨kpA, rfl⟩ := mem_omega_iff.mp hpAW
    obtain ⟨kpB, rfl⟩ := mem_omega_iff.mp hpBW
    refine ⟨ka, kb, hNextEq, zfNat_mem_iff.mp hab, fun a' b' hEq => ?_⟩
    rw [hPrevEq] at hEq
    obtain ⟨_, hbb⟩ := ZFSet.pair_inj.mp hEq
    rw [← zfNat_injective hbb]
    exact zfNat_mem_iff.mp hpBa
  have hStrict : ∀ m k : ℕ, m < k → ∀ am bm ak bk : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} am) (zfNat.{u} bm) →
      apply seq (zfNat.{u} (k + 1)) = ZFSet.pair (zfNat.{u} ak) (zfNat.{u} bk) → bm < ak := by
    intro m k hlt
    induction k with
    | zero => omega
    | succ k ih =>
      intro am bm ak bk hm hk
      obtain ⟨ak', bk', hk', hab', hStep'⟩ := hSeqCoords (k + 1)
      rw [hk] at hk'; obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp hk'
      rw [zfNat_injective h1]
      rcases Nat.lt_succ_iff_lt_or_eq.mp hlt with hlt' | rfl
      · obtain ⟨a0, b0, h0, hab0, _⟩ := hSeqCoords k
        exact lt_trans (lt_trans (ih hlt' am bm a0 b0 hm h0) hab0) (hStep' a0 b0 h0)
      · exact hStep' am bm hm
  let S := ZFSet.sep (fun a => ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
    ZFSet.pair (insert m m) (ZFSet.pair a b) ∈ seq) ZFSet.omega.{u}
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ b ∈ ρ 1, ∃ s ∈ ρ 1, s = insert m m ∧
          ∃ p ∈ ρ 2, ∃ q ∈ p, ∃ u ∈ q, p = ZFSet.pair s u ∧ u = ZFSet.pair (ρ 0) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.isSucc 2 0).and
        (PureDelta0.bex 5 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 3 0 2).and (PureDelta0.isPair 6 4 0))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hW
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun m => and_congr_right fun hm =>
      exists_congr fun b => and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨s, _, rfl, p, hp, _, _, u, _, rfl, rfl⟩; exact hp
    · intro hp
      obtain ⟨km, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨zfNat (km + 1), zfNat_mem_omega (km + 1), rfl,
        ZFSet.pair (zfNat (km + 1)) (ZFSet.pair (ρ 0) b), hp,
        {zfNat (km + 1), ZFSet.pair (ρ 0) b}, ZFSet.mem_pair.mpr (Or.inr rfl),
        ZFSet.pair (ρ 0) b, ZFSet.mem_pair.mpr (Or.inr rfl), rfl, rfl⟩
  have hMemS_iff : ∀ m am bm : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} am) (zfNat.{u} bm) →
      zfNat.{u} am ∈ S := by
    intro m am bm hEq
    refine ZFSet.mem_sep.mpr ⟨zfNat_mem_omega am, zfNat m, zfNat_mem_omega m,
      zfNat bm, zfNat_mem_omega bm, ?_⟩
    rw [← hEq]
    exact pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      (by rw [dom_eq_of_isFunc hSeqFunc]; exact zfNat_mem_omega (m + 1))
  have hBNotS : ∀ m am bm : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} am) (zfNat.{u} bm) →
      zfNat.{u} bm ∉ S := by
    intro m am bm hEq hIn
    obtain ⟨_, kW, hkW, bkW, hbkW, hPair⟩ := ZFSet.mem_sep.mp hIn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    obtain ⟨bk, rfl⟩ := mem_omega_iff.mp hbkW
    have hkEq : apply seq (zfNat.{u} (k + 1)) = ZFSet.pair (zfNat.{u} bm) (zfNat.{u} bk) :=
      apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hPair
    rcases lt_trichotomy m k with hlt | rfl | hgt
    · exact Nat.lt_irrefl bm (hStrict m k hlt am bm bm bk hEq hkEq)
    · rw [hEq] at hkEq
      have h1 := zfNat_injective (ZFSet.pair_inj.mp hkEq).1
      obtain ⟨_, _, h2, hab, _⟩ := hSeqCoords m
      rw [hEq] at h2
      obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp h2
      rw [← zfNat_injective ha, ← zfNat_injective hb] at hab; omega
    · obtain ⟨_, _, h2, hab, _⟩ := hSeqCoords m
      rw [hEq] at h2
      obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp h2
      have hlt2 := hStrict k m hgt bm bk am bm hkEq hEq
      have hab' : am < bm := by rw [zfNat_injective ha, zfNat_injective hb]; exact hab
      obtain ⟨_, _, hk2, hbk, _⟩ := hSeqCoords k
      rw [hkEq] at hk2
      obtain ⟨ha', hb'⟩ := ZFSet.pair_inj.mp hk2
      have hbk' : bm < bk := by rw [zfNat_injective ha', zfNat_injective hb']; exact hbk
      omega
  have hGe : ∀ m am bm : ℕ,
      apply seq (zfNat.{u} (m + 1)) = ZFSet.pair (zfNat.{u} am) (zfNat.{u} bm) → m < am := by
    intro m; induction m with
    | zero =>
      intro am bm hEq
      obtain ⟨_, _, h2, _, hStep0⟩ := hSeqCoords 0
      rw [hEq] at h2
      obtain ⟨ha, _⟩ := ZFSet.pair_inj.mp h2
      rw [zfNat_injective ha]
      exact hStep0 0 0 hSeq0
    | succ m ih =>
      intro am bm hEq
      obtain ⟨a0, b0, h0, hab0, _⟩ := hSeqCoords m
      have hlt1 := ih a0 b0 h0
      have hlt2 := hStrict m (m + 1) (Nat.lt_succ_self m) a0 b0 am bm h0 hEq
      omega
  refine ⟨S, (TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, ZFSet.sep_subset⟩,
    ⟨ZFSet.sep_subset, fun N hNW => ?_⟩, fun r hrI hrComp K hKW => ?_⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
    obtain ⟨ak, bk, hkEq, _, _⟩ := hSeqCoords k
    exact ⟨zfNat ak, hMemS_iff k ak bk hkEq, zfNat_mem_iff.mpr (hGe k ak bk hkEq)⟩
  · have hprPairs : ZFSet.pair r K ∈ Pairs :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hrI, hrComp⟩, hKW⟩
    obtain ⟨mW, hmPair⟩ := mem_ran.mp (by rw [hEnumRan]; exact hprPairs)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hEnumFunc.1 hmPair)).1
    obtain ⟨_, _, _, _, _, a, haW, b, hbW, hNextEq, _, hab, pr, _, hEnumM',
      r', _, K', _, hprEq, hKa, ⟨A, _, haA, u₁, hu₁A, hu₁C⟩, ⟨B, _, hbB, u₂, hu₂B, hu₂C⟩⟩ :=
      hSeqStep m
    have hprEq' : pr = ZFSet.pair r K :=
      (isFunction_of_isFunc hEnumFunc).2 (zfNat m) pr (ZFSet.pair r K) hEnumM' hmPair
    rw [hprEq'] at hprEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hprEq
    obtain ⟨am, rfl⟩ := mem_omega_iff.mp haW
    obtain ⟨bm, rfl⟩ := mem_omega_iff.mp hbW
    have hAEq : A = apply F (zfNat am) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunc) haA).symm
    have hBEq : B = apply F (zfNat bm) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hbB).symm
    rw [hAEq] at hu₁A; rw [hBEq] at hu₂B
    exact ⟨⟨zfNat am, hMemS_iff m am bm hNextEq, hKa, u₁, hu₁A, hu₁C⟩,
      ⟨zfNat bm, zfNat_mem_omega bm, hBNotS m am bm hNextEq,
        (isOrdinal_omega.mem (zfNat_mem_omega bm)).isTransitive _ hab hKa, u₂, hu₂B, hu₂C⟩⟩

/-- **Cohen Preservation of `𝔰 = ℵ₁`**: over any `M ⊨ CH`, forcing with `Add(ω, κ)` (`κ ∈ M`)
preserves the family of infinite ground-model subsets of `ω` as a splitting family of size `≤ ℵ₁`,
so `SplittingNumberEqAleph1In MG`. -/
theorem cohenPoset_preserves_splitting_aleph1 (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    SplittingNumberEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  -- `𝒮 = { S ∈ 𝒫^M(ω) | IsInfiniteSubOmega S }` has size `≤ ℵ₁^M = ℵ₁^{MG}`.
  obtain ⟨𝒮, h𝒮M, h𝒮Sub, h𝒮Inf, h𝒮Mem, eS, heSM, heSInj⟩ :
      ∃ 𝒮 ∈ M.carrier, 𝒮 ⊆ TransitiveModel.powersetIn M.carrier ZFSet.omega ∧
        (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧
        (∀ S ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega,
          IsInfiniteSubOmega S → S ∈ 𝒮) ∧
        ∃ eS ∈ M.carrier, IsInjection 𝒮 (aleph1In M.carrier) eS := by
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have hPW := TransitiveModel.powersetIn_mem (M := M.carrier) hW
    let 𝒮 := ZFSet.sep (fun S => ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ S, n ∈ m)
      (TransitiveModel.powersetIn M.carrier ZFSet.omega)
    have h𝒮M : 𝒮 ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ n ∈ ρ 1, ∃ m ∈ ρ 0, n ∈ m) :=
        PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hPW
    obtain ⟨eS, heSM, heSInj⟩ := hasInjectionIn_trans h𝒮M hPW aleph1In_mem
      (hasInjectionIn_of_subset h𝒮M ZFSet.sep_subset) hCH
    refine ⟨𝒮, h𝒮M, ZFSet.sep_subset, fun S hS => ?_,
      fun S hSP hInf => ZFSet.mem_sep.mpr ⟨hSP, hInf.2⟩, eS, heSM, heSInj⟩
    obtain ⟨hSP, hCof⟩ := ZFSet.mem_sep.mp hS
    exact ⟨((TransitiveModel.mem_powersetIn hW).mp hSP).2, hCof⟩
  refine ⟨𝒮, subset_genericExtension poset hG.one_mem h𝒮M, h𝒮Inf,
    ⟨eS, subset_genericExtension poset hG.one_mem heSM, by rw [h1Eq]; exact heSInj⟩,
    fun A hAP hAInf => ?_⟩
  have hAMG : A ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp hAP).1
  obtain ⟨τ, hτM, hτName, rfl⟩ := hAMG
  -- Formula expressing `IsInfiniteSubOmega (val H τ)` with `ρ 0 = check ω, ρ 1 = τ`.
  let φInf : ZFFormula :=
    (ZFFormula.subset 1 0).and (ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.mem 1 0)))
  let ρInf : ℕ → ZFSet.{u} := envCons (check poset.one ZFSet.omega.{u}) (envCons τ (fun _ => ∅))
  have hρM : ∀ i, ρInf i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem TransitiveModel.omega_mem
      | 1 => hτM
      | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρInf i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealInf : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φInf (val H ∘ ρInf) ↔
        IsInfiniteSubOmega (val H τ)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hWH : ZFSet.omega.{u} ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem (TransitiveModel.omega_mem (M := M.carrier))
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φInf, IsInfiniteSubOmega]
    rw [Realize, ZFFormula.realize_subset hTransH (by simpa [ρInf] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρInf, val_check hH.one_mem] using hWH)]
    simp only [Function.comp_apply, ρInf, envCons_zero, envCons_succ, val_check hH.one_mem]
    refine and_congr Iff.rfl (forall_congr' fun n => imp_congr_right fun _ => ?_)
    rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
    simp only [Realize, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φInf hρM hρN).mp ((hRealInf G hG).mpr hAInf)
  -- Switch to `M.carrier` to build `F`, `I`, and the splitting set `S ∈ 𝒮`.
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hW hτM hτName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns
  let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u},
    ∃ p ∈ apply F n, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  obtain ⟨hIM, hICnt⟩ := b2_cohenPoset_nice_support_omega_countable (M := M.carrier) hκM hFFuns
  have hHit : ∀ r ∈ (cohenPoset M.carrier I hIM).P, poset.Compat p₀ r →
      ∀ B ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, B ∈ a ∧
        ∃ u ∈ apply F a, poset.Compat r u := by
    intro r _ ⟨w₀, hw₀P, hw₀p₀, hw₀r⟩ B hBW
    obtain ⟨H, hH, hw₀H⟩ := exists_generic M poset hw₀P
    have hp₀H := hH.upward hw₀H (hG.subset hp₀G) hw₀p₀
    have hHInf := (hRealInf H hH).mp ((truth_lemma hH φInf hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨a, haH, hBa⟩ := hHInf.2 B hBW
    have haW := hHInf.1 haH
    obtain ⟨u, huF, huH⟩ := (hFIff a haW H hH).mp haH
    obtain ⟨w, hwH, hww₀, hwu⟩ := hH.directed hw₀H huH
    exact ⟨a, haW, hBa, u, huF, w, hH.subset hwH, poset.le_trans hww₀ hw₀r, hwu⟩
  obtain ⟨S, hSP, hSInf, hSSplit⟩ :=
    b2_cohenPoset_build_split_set (M := M.carrier) hκM hIM hICnt hFFuns (hG.subset hp₀G) hHit
  have hSIn𝒮 : S ∈ 𝒮 := h𝒮Mem S hSP hSInf
  -- Helper: any `T ∈ 𝒫^M(ω)` witnessing `∀ r, K, ∃ n ∈ T, K ∈ n ∧ ∃ u ∈ F(n), Compat r u`
  -- has `val G τ ∩ T` infinite.
  have hCofIn : ∀ T ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega,
      (∀ r ∈ (cohenPoset M.carrier I hIM).P, poset.Compat p₀ r →
        ∀ K ∈ ZFSet.omega.{u}, ∃ n ∈ T, K ∈ n ∧ ∃ u ∈ apply F n, poset.Compat r u) →
      ∀ K ∈ ZFSet.omega.{u}, ∃ n ∈ val G τ, n ∈ T ∧ K ∈ n := by
    intro T hTP hTHit K hKW
    obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hW).mp hTP
    let Q (w : ZFSet.{u}) : Prop :=
      ∃ n ∈ T, K ∈ n ∧ ∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A, ZFSet.pair w u ∈ poset.le
    have hQDef : Definable1 M.carrier Q := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ρ 2 ∈ n ∧ ∃ A ∈ ran (ρ 3), ZFSet.pair n A ∈ ρ 3 ∧
            ∃ u ∈ A, ZFSet.pair (ρ 0) u ∈ ρ 4) :=
        PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.bex_ran 4
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 0 (PureDelta0.pair_mem 3 0 7)))))
      have hKM : K ∈ M.carrier := TransitiveModel.trans hW hKW
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [T, K, F, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hTM
        · exact hKM
        · exact hFM
        · exact poset.le_mem)
      exact hD1.of_iff fun _ _ => by
        simp only [Q, envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
    have hQDense : ∀ q ∈ poset.P, ZFSet.pair q p₀ ∈ poset.le →
        ∃ w ∈ poset.P, ZFSet.pair w q ∈ poset.le ∧ Q w := by
      intro q hqP hqp₀
      obtain ⟨_, hqSub, _, _⟩ := (mem_cohenPoset_P hκM).mp hqP
      let r := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        z = ZFSet.pair (ZFSet.pair α' m) b) q
      obtain ⟨hrI, hrκ⟩ := b2_cohenPoset_restrict_coord_mem hκM hIM hqP
      have hrComp : poset.Compat p₀ r :=
        ⟨q, hqP, hqp₀, (cohenPoset_le_iff hκM).mpr ⟨hqP, hrκ, ZFSet.sep_subset⟩⟩
      obtain ⟨n, hnT, hKn, u, huF, w₀, hw₀P, hw₀r, hw₀u⟩ := hTHit r hrI hrComp K hKW
      have hnW := hTSub hnT
      have huP : u ∈ poset.P :=
        ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hnW)).2.1 huF
      have hquCompat : poset.Compat q u := by
        refine cohenPoset_union_compat hκM hqP huP fun x y₁ y₂ h1 h2 => ?_
        have huSub := ((mem_cohenPoset_P hκM).mp huP).2.1
        obtain ⟨α', hα'κ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (huSub h2)).1
        have hy₂2 := (ZFSet.pair_mem_prod.mp (huSub h2)).2
        have hα'I : α' ∈ I := ZFSet.mem_sep.mpr ⟨hα'κ, n, hnW, u, huF, m, hmW, y₂, hy₂2, h2⟩
        have h1r : ZFSet.pair (ZFSet.pair α' m) y₁ ∈ r :=
          ZFSet.mem_sep.mpr ⟨h1, α', hα'I, m, hmW, y₁, (ZFSet.pair_mem_prod.mp (hqSub h1)).2, rfl⟩
        have hw₀Fn := ((mem_cohenPoset_P hκM).mp hw₀P).2.2.1
        exact hw₀Fn.2 _ y₁ y₂ (((cohenPoset_le_iff hκM).mp hw₀r).2.2 h1r)
          (((cohenPoset_le_iff hκM).mp hw₀u).2.2 h2)
      obtain ⟨w, hwP, hwq, hwu⟩ := hquCompat
      have hnDom : n ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hnW
      have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc) hnDom
      exact ⟨w, hwP, hwq, n, hnT, hKn, apply F n, mem_ran.mpr ⟨n, hPairF⟩, hPairF, u, huF, hwu⟩
    obtain ⟨w, hwG, ⟨n, hnT, hKn, A, _, hnA, u, huA, hwu⟩, _⟩ :=
      hG.meets_definable_denseBelow hp₀G hQDef hQDense
    have hnW := hTSub hnT
    have hAEq : A = apply F n := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hnA).symm
    have huF : u ∈ apply F n := hAEq ▸ huA
    have huP : u ∈ poset.P :=
      ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hnW)).2.1 huF
    have huG : u ∈ G := hG.upward hwG huP hwu
    exact ⟨n, (hFIff n hnW G hG).mpr ⟨u, huF, huG⟩, hnT, hKn⟩
  have hSM : S ∈ M.carrier := ((TransitiveModel.mem_powersetIn hW).mp hSP).1
  have hDiffP : ZFSet.omega.{u} \ S ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨TransitiveModel.sdiff_mem hW hSM,
      fun x hx => (ZFSet.mem_sdiff.mp hx).1⟩
  refine ⟨S, hSIn𝒮, ⟨fun x hx => hAInf.1 (ZFSet.mem_inter.mp hx).1, fun K hKW => ?_⟩,
    ⟨fun x hx => hAInf.1 (ZFSet.mem_sdiff.mp hx).1, fun K hKW => ?_⟩⟩
  · obtain ⟨n, hnG, hnS, hKn⟩ :=
      hCofIn S hSP (fun r hrI hrC K hK => (hSSplit r hrI hrC K hK).1) K hKW
    exact ⟨n, ZFSet.mem_inter.mpr ⟨hnG, hnS⟩, hKn⟩
  · obtain ⟨n, hnG, hnD, hKn⟩ := hCofIn (ZFSet.omega \ S) hDiffP (fun r hrI hrC K hK => by
      obtain ⟨b, hbW, hbNS, hKb, u, huF, huC⟩ := (hSSplit r hrI hrC K hK).2
      exact ⟨b, ZFSet.mem_sdiff.mpr ⟨hbW, hbNS⟩, hKb, u, huF, huC⟩) K hKW
    exact ⟨n, ZFSet.mem_sdiff.mpr ⟨hnG, (ZFSet.mem_sdiff.mp hnD).2⟩, hKn⟩

/-- **Model 1 (`L`)** satisfies `𝔰 = ℵ₁`, `𝔭 = 𝔠`, `MA(σ-centred)`, and `¬ MA(ℵ₁)`. -/
theorem exists_ctm_model1_batch2_axioms :
    ∃ M : CTM.{u},
      SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, hCH, _⟩ := exists_ctm_model1_L_profile.{u}
  exact ⟨M,
    chIn_implies_splittingNumberEqAleph1In hCH,
    chIn_implies_pseudoIntersectionNumberEqContinuumIn hCH,
    chIn_implies_martinAxiomSigmaCentredIn hCH,
    chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- **Model 2 (`L[Add(ω, ω₂)]`)** satisfies `𝔰 = ℵ₁`, `¬ (𝔭 = 𝔠)`, `¬ MA(σ-centred)`, and
`¬ MA(ℵ₁)`. -/
theorem exists_ctm_model2_batch2_axioms :
    ∃ M : CTM.{u},
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨_, _, hNotCH, _⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ aleph2In_mem hG hT₀M hT₀⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn (M₀.extend poset hG).carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  exact ⟨M₀.extend poset hG, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1⟩

/-- **Model 3 (`L[Add(ω, ℵ_ω)]`)** satisfies `𝔰 = ℵ₁`, `¬ (𝔭 = 𝔠)`, `¬ MA(σ-centred)`, and
`¬ MA(ℵ₁)`. -/
theorem exists_ctm_model3_batch2_axioms :
    ∃ M : CTM.{u},
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (alephOmegaIn M₀.carrier) alephOmegaIn_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hGeAω, _, _⟩ := cohenPoset_alephOmega_axioms M₀ hG
  have hNotCH := continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ alephOmegaIn_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ alephOmegaIn_mem hG hT₀M hT₀⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn (M₀.extend poset hG).carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  exact ⟨M₀.extend poset hG, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1⟩

/-- **Model 4 (Solovay–Tennenbaum `MA(ℵ₁)`)** satisfies `¬ (𝔰 = ℵ₁)`, `𝔭 = 𝔠`,
`MA(σ-centred)`, and `MA(ℵ₁)`. -/
theorem exists_ctm_model4_batch2_axioms :
    ∃ M : CTM.{u},
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, _, hC2, _, _, _, _, _, _, _, _, _, _, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{u}
  have hMAS := martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hC2
  exact ⟨M,
    martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA,
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMAS,
    hMAS, hMA⟩

end CohenSplittingAndModels

/-! ### First-Order Sentences and Syntactic ZFC Independence for All Four Axioms -/

section Batch2SentencesAndIndependence

open ZFFormula

section FormulaBlocks

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `IsFiniteIn M v_x` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isFiniteF (w x : ℕ) : ZFFormula :=
  bex w (.ex (.and (isInjectionF 1 (x + 2) 0)
    (ball (x + 2) (bex 2 (pairMemF 0 1 2)))))

theorem realize_isFiniteF {w x : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hx : ρ x ∈ M) :
    Realize M (isFiniteF w x) ρ ↔ IsFiniteIn M (ρ x) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isFiniteF, realize_bex_of_transitive hT hwM, hw, IsFiniteIn]
  constructor
  · rintro ⟨n, hnW, hf⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    rw [realize_ex] at hf
    obtain ⟨f, hfM, hfBody⟩ := hf
    rw [realize_and, realize_isInjectionF hT (by simpa using hT TransitiveModel.omega_mem hnW)
      (by simpa using hx) hfM, realize_ball_of_transitive hT (by simpa using hx)] at hfBody
    refine ⟨k, f, hfM, hfBody.1, hfBody.1.1, fun y hy => ?_⟩
    have h1 := hfBody.2 y hy
    rw [realize_bex_of_transitive hT (by simpa using hT TransitiveModel.omega_mem hnW)] at h1
    obtain ⟨i, hi, hp⟩ := h1
    rw [realize_pairMemF (by simpa using hfM)] at hp
    exact ⟨i, hi, hp⟩
  · rintro ⟨k, f, hfM, hfInj, _, hfSurj⟩
    refine ⟨zfNat k, zfNat_mem_omega k, ?_⟩
    rw [realize_ex]
    refine ⟨f, hfM, ?_⟩
    rw [realize_and, realize_isInjectionF hT
      (by simpa using hT TransitiveModel.omega_mem (zfNat_mem_omega k))
      (by simpa using hx) hfM, realize_ball_of_transitive hT (by simpa using hx)]
    refine ⟨hfInj, fun y hy => ?_⟩
    rw [realize_bex_of_transitive hT
      (by simpa using hT TransitiveModel.omega_mem (zfNat_mem_omega k))]
    obtain ⟨i, hi, hp⟩ := hfSurj y hy
    exact ⟨i, hi, (realize_pairMemF (by simpa using hfM)).mpr hp⟩

/-- `v_S` splits `v_A` (`IsInfiniteSubOmega (v_A ∩ v_S) ∧ IsInfiniteSubOmega (v_A \ v_S)`,
assuming `ρ w = ω` and `ρ A ⊆ ω`). -/
def ZFFormula.splitsF (w S A : ℕ) : ZFFormula :=
  .and
    (ball w (bex (A + 1) (.and (.mem 0 (S + 2)) (.mem 1 0))))
    (ball w (bex (A + 1) (.and (.not (.mem 0 (S + 2))) (.mem 1 0))))

theorem realize_splitsF {w S A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hAM : ρ A ∈ M) (hASub : ρ A ⊆ ZFSet.omega) :
    Realize M (splitsF w S A) ρ ↔
      IsInfiniteSubOmega (ρ A ∩ ρ S) ∧ IsInfiniteSubOmega (ρ A \ ρ S) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [splitsF, realize_and, realize_ball_of_transitive hT hwM, realize_ball_of_transitive hT hwM,
    hw, IsInfiniteSubOmega, IsInfiniteSubOmega]
  have hSub1 : ρ A ∩ ρ S ⊆ ZFSet.omega := fun x hx => hASub (ZFSet.mem_inter.mp hx).1
  have hSub2 : ρ A \ ρ S ⊆ ZFSet.omega := fun x hx => hASub (ZFSet.mem_sdiff.mp hx).1
  refine and_congr ?_ ?_
  · constructor
    · intro h
      refine ⟨hSub1, fun N hNW => ?_⟩
      have h1 := h N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)] at h1
      obtain ⟨n, hnA, hn⟩ := h1
      rw [realize_and, realize_mem, realize_mem] at hn
      exact ⟨n, ZFSet.mem_inter.mpr ⟨hnA, hn.1⟩, hn.2⟩
    · rintro ⟨_, hCof⟩ N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)]
      obtain ⟨n, hnInt, hNn⟩ := hCof N hNW
      obtain ⟨hnA, hnS⟩ := ZFSet.mem_inter.mp hnInt
      exact ⟨n, hnA, by rw [realize_and, realize_mem, realize_mem]; exact ⟨hnS, hNn⟩⟩
  · constructor
    · intro h
      refine ⟨hSub2, fun N hNW => ?_⟩
      have h1 := h N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)] at h1
      obtain ⟨n, hnA, hn⟩ := h1
      rw [realize_and, realize_not, realize_mem, realize_mem] at hn
      exact ⟨n, ZFSet.mem_sdiff.mpr ⟨hnA, hn.1⟩, hn.2⟩
    · rintro ⟨_, hCof⟩ N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)]
      obtain ⟨n, hnDiff, hNn⟩ := hCof N hNW
      obtain ⟨hnA, hnNS⟩ := ZFSet.mem_sdiff.mp hnDiff
      exact ⟨n, hnA, by
        rw [realize_and, realize_not, realize_mem, realize_mem]; exact ⟨hnNS, hNn⟩⟩

/-- `HasSFIPIn M v_ℱ` (assuming `ρ w = ω`, `ρ pw = 𝒫^M(ω)`). -/
def ZFFormula.hasSFIPF (w pw ℱ : ℕ) : ZFFormula :=
  .and (subset ℱ pw)
    (.and (.not (isEmpty ℱ))
      (all ((ZFFormula.and (subset 0 (ℱ + 1)) (.and (.not (isEmpty 0)) (isFiniteF (w + 1) 0))).imp
        (ball (w + 1) (bex (w + 2) (.and (.mem 1 0) (ball 2 (.mem 1 0))))))))

theorem realize_hasSFIPF {w pw ℱ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hℱM : ρ ℱ ∈ M) :
    Realize M (hasSFIPF w pw ℱ) ρ ↔ HasSFIPIn M (ρ ℱ) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [hasSFIPF, realize_and, realize_and, realize_subset hT hℱM, realize_not,
    realize_isEmpty hT hℱM, realize_all, HasSFIPIn, hpw]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun F => imp_congr_right fun hFM => ?_
  rw [realize_imp, realize_and, realize_and, realize_subset hT hFM, realize_not,
    realize_isEmpty hT hFM, realize_isFiniteF (by simpa using hw) hFM,
    realize_ball_of_transitive hT (by simpa using hwM)]
  simp only [envCons_zero, envCons_succ, hw]
  refine ⟨fun h hSub hNe hFin N hNW => ?_, fun h ⟨hSub, hNe, hFin⟩ N hNW => ?_⟩
  · have h1 := h ⟨hSub, hNe, hFin⟩ N hNW
    rw [realize_bex_of_transitive hT (by simpa using hwM)] at h1
    simp only [envCons_succ, hw] at h1
    obtain ⟨n, hnW, hn⟩ := h1
    rw [realize_and, realize_mem, realize_ball_of_transitive hT (by simpa using hFM)] at hn
    exact ⟨n, hnW, hn.1, fun X hXF => by simpa using hn.2 X hXF⟩
  · rw [realize_bex_of_transitive hT (by simpa using hwM)]
    simp only [envCons_succ, hw]
    obtain ⟨n, hnW, hNn, hnAll⟩ := h hSub hNe hFin N hNW
    refine ⟨n, hnW, ?_⟩
    rw [realize_and, realize_mem, realize_ball_of_transitive hT (by simpa using hFM)]
    exact ⟨hNn, fun X hXF => by simpa using hnAll X hXF⟩

/-- `(v_P, v_le, v_one)` forms a `ForcingPoset M`. -/
def ZFFormula.isForcingPosetF (P le one : ℕ) : ZFFormula :=
  .and (.mem one P)
    (.and (ball le (bex (P + 1) (bex (P + 2) (isPair 1 0 2))))
      (.and (ball P (pairMemF 0 0 (le + 1)))
        (.and (ball P (ball (P + 1) (ball (P + 2)
          ((ZFFormula.and (pairMemF 2 1 (le + 3)) (pairMemF 1 0 (le + 3))).imp
            (pairMemF 2 0 (le + 3))))))
          (ball P (pairMemF 0 (one + 1) (le + 1))))))

theorem realize_isForcingPosetF {P le one : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isForcingPosetF P le one) ρ ↔
      (ρ one ∈ ρ P ∧ ρ le ⊆ ZFSet.prod (ρ P) (ρ P) ∧
       (∀ p ∈ ρ P, ZFSet.pair p p ∈ ρ le) ∧
       (∀ p q r, ZFSet.pair p q ∈ ρ le → ZFSet.pair q r ∈ ρ le → ZFSet.pair p r ∈ ρ le) ∧
       (∀ p ∈ ρ P, ZFSet.pair p (ρ one) ∈ ρ le)) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isForcingPosetF, realize_and, realize_and, realize_and, realize_and, realize_mem,
    realize_ball_of_transitive hT hleM, realize_ball_of_transitive hT hPM,
    realize_ball_of_transitive hT hPM, realize_ball_of_transitive hT hPM]
  have hSubIff : (∀ z ∈ ρ le, Realize M (bex (P + 1) (bex (P + 2) (isPair 1 0 2)))
      (envCons z ρ)) ↔ ρ le ⊆ ZFSet.prod (ρ P) (ρ P) := by
    refine forall_congr' fun z => imp_congr_right fun hz => ?_
    rw [realize_bex_of_transitive hT (by simpa using hPM), ZFSet.mem_prod]
    refine exists_congr fun p => and_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hPM)]
    refine exists_congr fun q => and_congr_right fun _ => ?_
    rw [realize_isPair hT (by simpa using hT hleM hz)]
    simp only [envCons_zero, envCons_succ]
  have hReflIff : (∀ p ∈ ρ P, Realize M (pairMemF 0 0 (le + 1)) (envCons p ρ)) ↔
      ∀ p ∈ ρ P, ZFSet.pair p p ∈ ρ le :=
    forall_congr' fun p => imp_congr_right fun _ => by
      rw [realize_pairMemF (by simpa using hleM)]; simp
  have hOneIff : (∀ p ∈ ρ P, Realize M (pairMemF 0 (one + 1) (le + 1)) (envCons p ρ)) ↔
      ∀ p ∈ ρ P, ZFSet.pair p (ρ one) ∈ ρ le :=
    forall_congr' fun p => imp_congr_right fun _ => by
      rw [realize_pairMemF (by simpa using hleM)]; simp
  rw [hSubIff, hReflIff, hOneIff]
  refine and_congr_right fun _ => and_congr_right fun hSub => and_congr_right fun _ =>
    and_congr ?_ Iff.rfl
  constructor
  · intro hTr p q r hpq hqr
    have hp := (ZFSet.pair_mem_prod.mp (hSub hpq)).1
    have hq := (ZFSet.pair_mem_prod.mp (hSub hpq)).2
    have hr := (ZFSet.pair_mem_prod.mp (hSub hqr)).2
    have h1 := hTr p hp
    rw [realize_ball_of_transitive hT (by simpa using hPM)] at h1
    have h2 := h1 q hq
    rw [realize_ball_of_transitive hT (by simpa using hPM)] at h2
    have h3 := h2 r hr
    rw [realize_imp, realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM), realize_pairMemF (by simpa using hleM)] at h3
    exact h3 ⟨hpq, hqr⟩
  · intro hTr p hp
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    intro q hq
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    intro r hr
    rw [realize_imp, realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM), realize_pairMemF (by simpa using hleM)]
    rintro ⟨hpq, hqr⟩
    exact hTr p q r hpq hqr

/-- `poset.IsDense v_D`. -/
def ZFFormula.isDenseF (P le D : ℕ) : ZFFormula :=
  ball P (bex (D + 1) (pairMemF 0 1 (le + 2)))

theorem realize_isDenseF {P le D : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hDM : ρ D ∈ M) :
    Realize M (isDenseF P le D) ρ ↔
      ∀ p ∈ ρ P, ∃ q ∈ ρ D, ZFSet.pair q p ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  rw [isDenseF, realize_ball_of_transitive hT hPM]
  refine forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa using hDM)]
  refine exists_congr fun q => and_congr_right fun _ => ?_
  rw [realize_pairMemF (by simpa using hleM)]; simp

/-- `v_H` is a filter on `(v_P, v_le, v_one)`. -/
def ZFFormula.isFilterF (P le one H : ℕ) : ZFFormula :=
  .and (subset H P)
    (.and (.mem one H)
      (.and (ball H (ball (P + 1) ((pairMemF 1 0 (le + 2)).imp (.mem 0 (H + 2)))))
        (ball H (ball (H + 1) (bex (H + 2)
          (.and (pairMemF 0 2 (le + 3)) (pairMemF 0 1 (le + 3))))))))

theorem realize_isFilterF {P le one H : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hHM : ρ H ∈ M) :
    Realize M (isFilterF P le one H) ρ ↔
      (ρ H ⊆ ρ P ∧ ρ one ∈ ρ H ∧
       (∀ p ∈ ρ H, ∀ q ∈ ρ P, ZFSet.pair p q ∈ ρ le → q ∈ ρ H) ∧
       (∀ p ∈ ρ H, ∀ q ∈ ρ H, ∃ r ∈ ρ H, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le)) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isFilterF, realize_and, realize_and, realize_and, realize_subset hT hHM, realize_mem,
    realize_ball_of_transitive hT hHM, realize_ball_of_transitive hT hHM]
  refine and_congr_right fun _ => and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using hleM), realize_mem]; simp
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hHM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    refine exists_congr fun r => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM)]; simp

/-- `v_A` is an antichain of `(v_P, v_le)`. -/
def ZFFormula.isAntichainF (P le A : ℕ) : ZFFormula :=
  .and (subset A P)
    (ball A (ball (A + 1) ((ZFFormula.not (.eq 1 0)).imp
      (.not (bex (P + 2) (.and (pairMemF 0 2 (le + 3)) (pairMemF 0 1 (le + 3))))))))

theorem realize_isAntichainF {P le A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hAM : ρ A ∈ M) :
    Realize M (isAntichainF P le A) ρ ↔
      (ρ A ⊆ ρ P ∧ ∀ p ∈ ρ A, ∀ q ∈ ρ A, p ≠ q →
        ¬ ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isAntichainF, realize_and, realize_subset hT hAM, realize_ball_of_transitive hT hAM]
  refine and_congr_right fun _ => forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hT (by simpa using hAM)]
  refine forall_congr' fun q => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_not, realize_eq, realize_not,
    realize_bex_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine imp_congr_right fun _ => not_congr (exists_congr fun r => and_congr_right fun _ => ?_)
  rw [realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM)]; simp

/-- `(v_P, v_le)` has the countable chain condition (`HasCCC M`). -/
def ZFFormula.isCCCF (w P le : ℕ) : ZFFormula :=
  all ((isAntichainF (P + 1) (le + 1) 0).imp (hasInjectionF 0 (w + 1)))

theorem realize_isCCCF {w P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isCCCF w P le) ρ ↔
      ∀ A ∈ M, (A ⊆ ρ P ∧ ∀ p ∈ A, ∀ q ∈ A, p ≠ q →
        ¬ ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) → IsCountableIn M A := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isCCCF, realize_all]
  refine forall_congr' fun A => imp_congr_right fun hAM => ?_
  rw [realize_imp, realize_isAntichainF (by simpa using hPM) (by simpa using hleM) hAM,
    realize_hasInjectionF hT hAM (by simpa using hwM)]
  simp only [envCons_zero, envCons_succ, hw, IsCountableIn]

/-- `v_C` is centred in `(v_P, v_le)` (assuming `ρ w = ω`). -/
def ZFFormula.isCentredF (w P le C : ℕ) : ZFFormula :=
  .and (subset C P)
    (all ((ZFFormula.and (subset 0 (C + 1)) (isFiniteF (w + 1) 0)).imp
      (bex (P + 1) (ball 1 (pairMemF 1 0 (le + 3))))))

theorem realize_isCentredF {w P le C : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hCM : ρ C ∈ M) :
    Realize M (isCentredF w P le C) ρ ↔
      (ρ C ⊆ ρ P ∧ ∀ F ∈ M, F ⊆ ρ C → IsFiniteIn M F →
        ∃ q ∈ ρ P, ∀ p ∈ F, ZFSet.pair q p ∈ ρ le) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isCentredF, realize_and, realize_subset hT hCM, realize_all]
  refine and_congr_right fun _ => forall_congr' fun F => imp_congr_right fun hFM => ?_
  rw [realize_imp, realize_and, realize_subset hT hFM,
    realize_isFiniteF (by simpa using hw) hFM,
    realize_bex_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine ⟨fun h hSub hFin => ?_, fun h ⟨hSub, hFin⟩ => ?_⟩
  · obtain ⟨q, hqP, hq⟩ := h ⟨hSub, hFin⟩
    rw [realize_ball_of_transitive hT (by simpa using hFM)] at hq
    refine ⟨q, hqP, fun p hpF => ?_⟩
    have h1 := hq p hpF
    rw [realize_pairMemF (by simpa using hleM)] at h1; exact h1
  · obtain ⟨q, hqP, hq⟩ := h hSub hFin
    refine ⟨q, hqP, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using hFM)]
    intro p hpF
    rw [realize_pairMemF (by simpa using hleM)]; exact hq p hpF

/-- `(v_P, v_le)` is `σ`-centred inside `M` (assuming `ρ w = ω`). -/
def ZFFormula.isSigmaCentredF (w P le : ℕ) : ZFFormula :=
  .ex (.and (hasInjectionF 0 (w + 1))
    (.and (ball 0 (isCentredF (w + 2) (P + 2) (le + 2) 0))
      (ball (P + 1) (bex 1 (.mem 1 0)))))

theorem realize_isSigmaCentredF {w P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isSigmaCentredF w P le) ρ ↔
      ∃ 𝒞 ∈ M, IsCountableIn M 𝒞 ∧
        (∀ C ∈ 𝒞, C ⊆ ρ P ∧ ∀ F ∈ M, F ⊆ C → IsFiniteIn M F →
          ∃ q ∈ ρ P, ∀ p ∈ F, ZFSet.pair q p ∈ ρ le) ∧
        ∀ p ∈ ρ P, ∃ C ∈ 𝒞, p ∈ C := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isSigmaCentredF, realize_ex]
  refine exists_congr fun 𝒞 => and_congr_right fun h𝒞M => ?_
  rw [realize_and, realize_and, realize_hasInjectionF hT h𝒞M (by simpa using hwM),
    realize_ball_of_transitive hT h𝒞M, realize_ball_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ, hw, IsCountableIn]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun C => imp_congr_right fun hC => ?_
    rw [realize_isCentredF (by simpa using hw) (by simpa using hPM) (by simpa using hleM)
      (hT h𝒞M hC)]; simp
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using h𝒞M)]; simp

end FormulaBlocks

/-! ### The Four Closed Sentences and Realization Equivalences -/

/-- Closed first-order sentence for `𝔰 = ℵ₁`. -/
def splittingNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 2 0)
        (.ex (.and (ball 0 (isInfSubOmegaF 4 0))
          (.and (hasInjectionF 0 2)
            (ball 1 ((isInfSubOmegaF 4 0).imp (bex 1 (splitsF 5 0 1))))))))))))

theorem isSentence_splittingNumberEqAleph1Sentence :
    splittingNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_splittingNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M splittingNumberEqAleph1Sentence ↔ SplittingNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies splittingNumberEqAleph1Sentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨w1, hw1M, hw1, h2⟩ := h1
    rw [realize_isCardSuccF_omega (by simp) hw1M] at hw1; subst hw1
    rw [realize_ex] at h2
    obtain ⟨pw, hpwM, hpw, h3⟩ := h2
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    rw [realize_ex] at h3
    obtain ⟨𝒮, h𝒮M, hInf, hInj, hSplit⟩ := h3
    rw [realize_ball_of_transitive hT h𝒮M] at hInf
    rw [realize_hasInjectionF hT h𝒮M (by simpa using hW1)] at hInj
    rw [realize_ball_of_transitive hT (by simpa using hPW)] at hSplit
    refine ⟨𝒮, h𝒮M, fun S hS => ?_, by simpa using hInj, fun A hAP hAInf => ?_⟩
    · have hS' := hInf S hS
      rw [realize_isInfSubOmegaF (by simp) (hT h𝒮M hS)] at hS'; exact hS'
    · have hA1 := hSplit A hAP
      rw [realize_imp, realize_isInfSubOmegaF (by simp) (hT hPW hAP),
        realize_bex_of_transitive hT (by simpa using h𝒮M)] at hA1
      obtain ⟨S, hS, hSp⟩ := hA1 hAInf
      rw [realize_splitsF (by simp) (by simpa using hT hPW hAP)
        ((TransitiveModel.mem_powersetIn hW).mp hAP).2] at hSp
      exact ⟨S, hS, hSp⟩
  · rintro ⟨𝒮, h𝒮M, h𝒮Inf, h𝒮Inj, h𝒮Split⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨aleph1In M, hW1, (realize_isCardSuccF_omega (by simp) hW1).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨𝒮, h𝒮M, ?_, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT h𝒮M]
      intro S hS; exact (realize_isInfSubOmegaF (by simp) (hT h𝒮M hS)).mpr (h𝒮Inf S hS)
    · rw [realize_hasInjectionF hT h𝒮M (by simpa using hW1)]; simpa using h𝒮Inj
    · rw [realize_ball_of_transitive hT (by simpa using hPW)]
      intro A hAP
      rw [realize_imp, realize_isInfSubOmegaF (by simp) (hT hPW hAP),
        realize_bex_of_transitive hT (by simpa using h𝒮M)]
      intro hAInf
      obtain ⟨S, hS, hSp⟩ := h𝒮Split A hAP hAInf
      exact ⟨S, hS, (realize_splitsF (by simp) (by simpa using hT hPW hAP)
        ((TransitiveModel.mem_powersetIn hW).mp hAP).2).mpr hSp⟩

/-- Closed first-order sentence for `𝔭 = 𝔠`. -/
def pseudoIntersectionNumberEqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all ((ZFFormula.and (isOrdinal 0) (.not (hasInjectionF 1 0))).imp
        (all ((ZFFormula.and (hasInjectionF 0 1) (hasSFIPF 3 2 0)).imp
          (bex 2 (.and (isInfSubOmegaF 4 0) (ball 1 (almostSubsetF 5 1 0)))))))))))

theorem isSentence_pseudoIntersectionNumberEqContinuumSentence :
    pseudoIntersectionNumberEqContinuumSentence.IsSentence := rfl

theorem satisfies_pseudoIntersectionNumberEqContinuumSentence_iff
    {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M pseudoIntersectionNumberEqContinuumSentence ↔
      PseudoIntersectionNumberEqContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies pseudoIntersectionNumberEqContinuumSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨pw, hpwM, hpw, h2⟩ := h1
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    rw [realize_all] at h2
    intro κ hκM hκOrd hκLt ℱ hℱM hℱInj hSFIP
    have h3 := h2 κ hκM
    rw [realize_imp, realize_and, realize_isOrdinal hT hκM, realize_not,
      realize_hasInjectionF hT (by simpa using hPW) hκM, realize_all] at h3
    have h4 := h3 ⟨hκOrd, hκLt⟩ ℱ hℱM
    rw [realize_imp, realize_and, realize_hasInjectionF hT hℱM (by simpa using hκM),
      realize_hasSFIPF (by simp) (by simp) hℱM,
      realize_bex_of_transitive hT (by simpa using hPW)] at h4
    obtain ⟨P, hPP, hPBody⟩ := h4 ⟨hℱInj, hSFIP⟩
    rw [realize_and, realize_isInfSubOmegaF (by simp) (hT hPW hPP),
      realize_ball_of_transitive hT (by simpa using hℱM)] at hPBody
    refine ⟨P, hPP, hPBody.1, fun X hX => ?_⟩
    have hX' := hPBody.2 X hX
    rw [realize_almostSubsetF (by simp) (by simpa using hT hPW hPP)] at hX'; exact hX'
  · intro hP
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_all]
    intro κ hκM
    rw [realize_imp, realize_and, realize_isOrdinal hT hκM, realize_not,
      realize_hasInjectionF hT (by simpa using hPW) hκM, realize_all]
    rintro ⟨hκOrd, hκLt⟩ ℱ hℱM
    rw [realize_imp, realize_and, realize_hasInjectionF hT hℱM (by simpa using hκM),
      realize_hasSFIPF (by simp) (by simp) hℱM,
      realize_bex_of_transitive hT (by simpa using hPW)]
    rintro ⟨hℱInj, hSFIP⟩
    obtain ⟨P, hPP, hPInf, hPAS⟩ := hP κ hκM hκOrd hκLt ℱ hℱM hℱInj hSFIP
    refine ⟨P, hPP, ?_⟩
    rw [realize_and, realize_isInfSubOmegaF (by simp) (hT hPW hPP),
      realize_ball_of_transitive hT (by simpa using hℱM)]
    exact ⟨hPInf, fun X hX =>
      (realize_almostSubsetF (by simp) (by simpa using hT hPW hPP)).mpr (hPAS X hX)⟩

/-- Closed first-order sentence for `MA(σ-centred)`. -/
def martinAxiomSigmaCentredSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (isSigmaCentredF 4 2 1)).imp
          (all ((ZFFormula.and (.not (hasInjectionF 4 0)) (ball 0 (isDenseF 4 3 0))).imp
            (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))))))))))

theorem isSentence_martinAxiomSigmaCentredSentence :
    martinAxiomSigmaCentredSentence.IsSentence := rfl

theorem satisfies_martinAxiomSigmaCentredSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M martinAxiomSigmaCentredSentence ↔ MartinAxiomSigmaCentredIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies martinAxiomSigmaCentredSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨pw, hpwM, hpw, h2⟩ := h1
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    intro poset hSig 𝒟 h𝒟M h𝒟Lt h𝒟Dense
    rw [realize_all] at h2; have h3 := h2 poset.P poset.P_mem
    rw [realize_all] at h3; have h4 := h3 poset.le poset.le_mem
    rw [realize_all] at h4; have h5 := h4 poset.one poset.one_mem
    rw [realize_imp, realize_and,
      realize_isForcingPosetF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_isSigmaCentredF (by simp) (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_all] at h5
    have hPos : poset.one ∈ poset.P ∧ poset.le ⊆ ZFSet.prod poset.P poset.P ∧
        (∀ p ∈ poset.P, ZFSet.pair p p ∈ poset.le) ∧
        (∀ p q r, ZFSet.pair p q ∈ poset.le → ZFSet.pair q r ∈ poset.le →
          ZFSet.pair p r ∈ poset.le) ∧
        (∀ p ∈ poset.P, ZFSet.pair p poset.one ∈ poset.le) :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
        fun _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h6 := h5 ⟨hPos, hSig⟩ 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_not, realize_hasInjectionF hT (by simpa using hPW) h𝒟M,
      realize_ball_of_transitive hT h𝒟M, realize_ex] at h6
    have hDense' : ∀ D ∈ 𝒟, Realize M (isDenseF 4 3 0)
        (envCons D (envCons 𝒟 (envCons poset.one (envCons poset.le (envCons poset.P
          (envCons (TransitiveModel.powersetIn M ZFSet.omega)
            (envCons ZFSet.omega (fun _ => ∅)))))))) :=
      fun D hD => (realize_isDenseF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
        (hT h𝒟M hD)).mpr (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHBody⟩ := h6 ⟨h𝒟Lt, hDense'⟩
    rw [realize_and, realize_isFilterF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
      hHM, realize_ball_of_transitive hT (by simpa using h𝒟M)] at hHBody
    refine ⟨H, hHM, hHBody.1.1, hHBody.1.2.1, hHBody.1.2.2.1, hHBody.1.2.2.2, fun D hD => ?_⟩
    have h7 := hHBody.2 D hD
    rw [realize_bex_of_transitive hT (by simpa using hHM)] at h7
    obtain ⟨p, hpH, hpD⟩ := h7
    exact ⟨p, hpH, by simpa using hpD⟩
  · intro hMA
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hleM
    rw [realize_all]; intro one honeM
    rw [realize_imp, realize_and,
      realize_isForcingPosetF (by simpa using hPM) (by simpa using hleM),
      realize_isSigmaCentredF (by simp) (by simpa using hPM) (by simpa using hleM), realize_all]
    rintro ⟨⟨hOneP, hLeSub, hRefl, hTr, hOne⟩, hSig⟩ 𝒟 h𝒟M
    let poset : ForcingPoset M :=
      { P := P, le := le, one := one, P_mem := hPM, le_mem := hleM, one_mem := honeM,
        one_mem_P := hOneP, le_subset := hLeSub, le_refl := hRefl, le_trans := @hTr,
        le_one := hOne }
    rw [realize_imp, realize_and, realize_not, realize_hasInjectionF hT (by simpa using hPW) h𝒟M,
      realize_ball_of_transitive hT h𝒟M, realize_ex]
    rintro ⟨h𝒟Lt, h𝒟Dense⟩
    have hDense' : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD =>
      (realize_isDenseF (by simpa using hPM) (by simpa using hleM) (hT h𝒟M hD)).mp (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHSub, hHOne, hHUp, hHDir, hHMeet⟩ := hMA poset hSig 𝒟 h𝒟M h𝒟Lt hDense'
    refine ⟨H, hHM, ?_⟩
    rw [realize_and, realize_isFilterF (by simpa using hPM) (by simpa using hleM) hHM,
      realize_ball_of_transitive hT (by simpa using h𝒟M)]
    refine ⟨⟨hHSub, hHOne, hHUp, hHDir⟩, fun D hD => ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    obtain ⟨p, hpH, hpD⟩ := hHMeet D hD
    exact ⟨p, hpH, by simpa using hpD⟩

/-- Closed first-order sentence for `MA(ℵ₁)` (`MartinAxiomAleph1In`). -/
def martinAxiomAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (.and (isCCCF 4 2 1) (hasInjectionF 2 3))).imp
          (all ((ZFFormula.and (hasInjectionF 0 4) (ball 0 (isDenseF 4 3 0))).imp
            (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))))))))))

theorem isSentence_martinAxiomAleph1Sentence :
    martinAxiomAleph1Sentence.IsSentence := rfl

theorem satisfies_martinAxiomAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M martinAxiomAleph1Sentence ↔ MartinAxiomAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  unfold Satisfies martinAxiomAleph1Sentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨w1, hw1M, hw1, h2⟩ := h1
    rw [realize_isCardSuccF_omega (by simp) hw1M] at hw1; subst hw1
    intro poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    rw [realize_all] at h2; have h3 := h2 poset.P poset.P_mem
    rw [realize_all] at h3; have h4 := h3 poset.le poset.le_mem
    rw [realize_all] at h4; have h5 := h4 poset.one poset.one_mem
    rw [realize_imp, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_isCCCF (by simp) (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_hasInjectionF hT (by simpa using poset.P_mem) (by simpa using hW1), realize_all] at h5
    have hPos : poset.one ∈ poset.P ∧ poset.le ⊆ ZFSet.prod poset.P poset.P ∧
        (∀ p ∈ poset.P, ZFSet.pair p p ∈ poset.le) ∧
        (∀ p q r, ZFSet.pair p q ∈ poset.le → ZFSet.pair q r ∈ poset.le →
          ZFSet.pair p r ∈ poset.le) ∧
        (∀ p ∈ poset.P, ZFSet.pair p poset.one ∈ poset.le) :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
        fun _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h6 := h5 ⟨hPos, hCCC, hPInj⟩ 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using hW1),
      realize_ball_of_transitive hT h𝒟M, realize_ex] at h6
    have hDense' : ∀ D ∈ 𝒟, Realize M (isDenseF 4 3 0)
        (envCons D (envCons 𝒟 (envCons poset.one (envCons poset.le (envCons poset.P
          (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅)))))))) :=
      fun D hD => (realize_isDenseF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
        (hT h𝒟M hD)).mpr (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHBody⟩ := h6 ⟨h𝒟Inj, hDense'⟩
    rw [realize_and, realize_isFilterF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
      hHM, realize_ball_of_transitive hT (by simpa using h𝒟M)] at hHBody
    refine ⟨H, hHM, hHBody.1.1, hHBody.1.2.1, hHBody.1.2.2.1, hHBody.1.2.2.2, fun D hD => ?_⟩
    have h7 := hHBody.2 D hD
    rw [realize_bex_of_transitive hT (by simpa using hHM)] at h7
    obtain ⟨p, hpH, hpD⟩ := h7
    exact ⟨p, hpH, by simpa using hpD⟩
  · intro hMA
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨aleph1In M, hW1, (realize_isCardSuccF_omega (by simp) hW1).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hleM
    rw [realize_all]; intro one honeM
    rw [realize_imp, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using hPM) (by simpa using hleM),
      realize_isCCCF (by simp) (by simpa using hPM) (by simpa using hleM),
      realize_hasInjectionF hT (by simpa using hPM) (by simpa using hW1), realize_all]
    rintro ⟨⟨hOneP, hLeSub, hRefl, hTr, hOne⟩, hCCC, hPInj⟩ 𝒟 h𝒟M
    let poset : ForcingPoset M :=
      { P := P, le := le, one := one, P_mem := hPM, le_mem := hleM, one_mem := honeM,
        one_mem_P := hOneP, le_subset := hLeSub, le_refl := hRefl, le_trans := @hTr,
        le_one := hOne }
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using hW1),
      realize_ball_of_transitive hT h𝒟M, realize_ex]
    rintro ⟨h𝒟Inj, h𝒟Dense⟩
    have hDense' : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD =>
      (realize_isDenseF (by simpa using hPM) (by simpa using hleM) (hT h𝒟M hD)).mp (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHSub, hHOne, hHUp, hHDir, hHMeet⟩ := hMA poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj hDense'
    refine ⟨H, hHM, ?_⟩
    rw [realize_and, realize_isFilterF (by simpa using hPM) (by simpa using hleM) hHM,
      realize_ball_of_transitive hT (by simpa using h𝒟M)]
    refine ⟨⟨hHSub, hHOne, hHUp, hHDir⟩, fun D hD => ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    obtain ⟨p, hpH, hpD⟩ := hHMeet D hD
    exact ⟨p, hpH, by simpa using hpD⟩

/-! ### Full Syntactic ZFC Independence for All Four Axioms -/

-- 13. `𝔰 = ℵ₁`
theorem not_provable_zfc_splittingNumberEqAleph1 :
    ¬ Provable zfcTheory splittingNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h, _⟩ := exists_ctm_model4_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_splittingNumberEqAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_splittingNumberEqAleph1 :
    ¬ Provable zfcTheory (.not splittingNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h, _⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr h⟩

/-- `𝔰 = ℵ₁` is independent of `ZFC`. -/
theorem splittingNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory splittingNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not splittingNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_splittingNumberEqAleph1, not_provable_zfc_not_splittingNumberEqAleph1⟩

-- 14. `𝔭 = 𝔠`
theorem not_provable_zfc_pseudoIntersectionNumberEqContinuum :
    ¬ Provable zfcTheory pseudoIntersectionNumberEqContinuumSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, h, _⟩ := exists_ctm_model2_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_pseudoIntersectionNumberEqContinuum :
    ¬ Provable zfcTheory (.not pseudoIntersectionNumberEqContinuumSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, h, _⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr h⟩

/-- `𝔭 = 𝔠` is independent of `ZFC`. -/
theorem pseudoIntersectionNumberEqContinuum_independent_of_zfc :
    ¬ Provable zfcTheory pseudoIntersectionNumberEqContinuumSentence ∧
    ¬ Provable zfcTheory (.not pseudoIntersectionNumberEqContinuumSentence) :=
  ⟨not_provable_zfc_pseudoIntersectionNumberEqContinuum,
   not_provable_zfc_not_pseudoIntersectionNumberEqContinuum⟩

-- 15. `MA(σ-centred)`
theorem not_provable_zfc_martinAxiomSigmaCentred :
    ¬ Provable zfcTheory martinAxiomSigmaCentredSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, h, _⟩ := exists_ctm_model2_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomSigmaCentredSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_martinAxiomSigmaCentred :
    ¬ Provable zfcTheory (.not martinAxiomSigmaCentredSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, _, h, _⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr h⟩

/-- `MA(σ-centred)` is independent of `ZFC`. -/
theorem martinAxiomSigmaCentred_independent_of_zfc :
    ¬ Provable zfcTheory martinAxiomSigmaCentredSentence ∧
    ¬ Provable zfcTheory (.not martinAxiomSigmaCentredSentence) :=
  ⟨not_provable_zfc_martinAxiomSigmaCentred, not_provable_zfc_not_martinAxiomSigmaCentred⟩

-- 16. `MA(ℵ₁)`
theorem not_provable_zfc_martinAxiomAleph1 :
    ¬ Provable zfcTheory martinAxiomAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, _, h⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_martinAxiomAleph1 :
    ¬ Provable zfcTheory (.not martinAxiomAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, _, _, h⟩ := exists_ctm_model4_batch2_axioms.{0}
    ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr h⟩

/-- `MA(ℵ₁)` is independent of `ZFC`. -/
theorem martinAxiomAleph1_independent_of_zfc :
    ¬ Provable zfcTheory martinAxiomAleph1Sentence ∧
    ¬ Provable zfcTheory (.not martinAxiomAleph1Sentence) :=
  ⟨not_provable_zfc_martinAxiomAleph1, not_provable_zfc_not_martinAxiomAleph1⟩

end Batch2SentencesAndIndependence

/-! ## Part 2: Countably Closed Forcing, `Add(ω₁, κ)`, and Models 5a & 5b -/

section CountablyClosedForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A forcing poset `poset` in `M` is **countably closed** if every descending `ω`-sequence in
`poset.P` belonging to `M` has a lower bound in `poset.P`. -/
def IsCountablyClosedIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ f ∈ TransitiveModel.funsIn M ZFSet.omega poset.P,
    (∀ n ∈ ZFSet.omega, poset.Le (apply f (insert n n)) (apply f n)) →
    ∃ q ∈ poset.P, ∀ n ∈ ZFSet.omega, poset.Le q (apply f n)

/-- `IsCountablyClosedIn` is equivalent to `IsSigmaClosed` from `Preservation.lean`. -/
theorem isCountablyClosedIn_iff_isSigmaClosed (poset : ForcingPoset M) :
    IsCountablyClosedIn M poset ↔ IsSigmaClosed M poset := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  constructor
  · intro hC f hfM hfFunc hDesc
    obtain ⟨q, hqP, hqLe⟩ := hC f ((TransitiveModel.mem_funsIn hW poset.P_mem).mpr ⟨hfM, hfFunc⟩)
      fun n hnW => by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW; exact hDesc k
    exact ⟨q, hqP, fun k => hqLe (zfNat k) (zfNat_mem_omega k)⟩
  · intro hS f hfFuns hDesc
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW poset.P_mem).mp hfFuns
    obtain ⟨q, hqP, hqLe⟩ := hS f hfM hfFunc (fun k => hDesc (zfNat k) (zfNat_mem_omega k))
    refine ⟨q, hqP, fun n hnW => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW; exact hqLe k

/-- **No-New-Countable-Sequences Theorem**: countably closed forcing adds no new functions
`f : ω → a` for any ground-model set `a ∈ M`. -/
theorem countablyClosed_no_new_funs_omega (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a : ZFSet.{u}} (haM : a ∈ M.carrier) :
    ∀ f ∈ TransitiveModel.funsIn (M.extend poset hG).carrier ZFSet.omega a, f ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have haMG : a ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem haM
  intro f hf
  obtain ⟨hfMG, hfFunc⟩ := (TransitiveModel.mem_funsIn TransitiveModel.omega_mem haMG).mp hf
  exact sigmaClosed_no_new_omega_seq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG haM hfMG hfFunc

/-- Countably closed forcing adds no new subsets of `ω`: `𝒫^{M[G]}(ω) = 𝒫^M(ω)`. -/
theorem countablyClosed_powersetIn_omega_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    TransitiveModel.powersetIn (M.extend poset hG).carrier ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega :=
  sigmaClosed_powersetIn_omega_eq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG

/-- Countably closed forcing preserves `ω₁`: `ω₁^{M[G]} = ω₁^M`. -/
theorem countablyClosed_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier :=
  sigmaClosed_aleph1In_eq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG

/-- Countably closed forcing preserves `CH`. -/
theorem countablyClosed_preserves_chIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hCH : CHIn M.carrier) :
    CHIn (M.extend poset hG).carrier := by
  obtain ⟨f, hfM, hfInj⟩ := hCH
  refine ⟨f, subset_genericExtension poset hG.one_mem hfM, ?_⟩
  rw [countablyClosed_powersetIn_omega_eq M poset hClosed hG,
    countablyClosed_aleph1In_eq M poset hClosed hG]
  exact hfInj

/-! ### Preservation of Normal Binary Souslin Trees under Countably Closed Forcing -/

private theorem b2_definable2_forcesCheckMem (poset : ForcingPoset M) {τ : ZFSet.{u}}
    (hτM : τ ∈ M) :
    Definable2 M (fun q y => ForcesMem poset q (check poset.one y) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) := by
    have h := (hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
    exact h.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cy ∈ M, cy = check poset.one (ρ 1) ∧ ForcesMem poset (ρ 0) cy τ) :=
    (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hFMτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ =>
    ⟨fun ⟨_, _, hEq, hF⟩ => by dsimp only at hEq hF ⊢; rw [← hEq]; exact hF,
     fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩

private theorem b2_empty_mem_souslinTree {T : ZFSet.{u}} (hT : IsBinarySouslinTreeIn M T) :
    (∅ : ZFSet.{u}) ∈ T := by
  have hex : ∃ t, t ∈ T := by
    by_contra hno; push Not at hno
    apply hT.2.1; ext z; simp [hno z]
  obtain ⟨t, htT⟩ := hex
  obtain ⟨α, hα1, htF⟩ := hT.1 t htT
  by_cases hα0 : α = ∅
  · subst hα0
    have ht0 : t = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hz
      obtain ⟨γ, hγ, _, _, _⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      exact ZFSet.notMem_empty γ hγ
    exact ht0 ▸ htT
  · have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
        (isOrdinal_aleph1In.mem hα1) with h | h | h
      · exact h
      · exact (hα0 h.symm).elim
      · exact (ZFSet.notMem_empty _ h).elim
    have h0Dom : (∅ : ZFSet.{u}) ∈ dom t := by rw [dom_eq_of_isFunc htF]; exact h0α
    have hInit := hT.2.2.1 t htT ∅ h0Dom
    have hEq0 : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
        p = ZFSet.pair γ b) t = ∅ := by
      ext z; simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨_, _, hγ, _⟩; exact hγ
    exact hEq0 ▸ hInit

/-- Reversed-inclusion forcing poset on a normal binary Souslin tree `T ∈ M` (top element `∅`). -/
private def b2TreePoset (M : Set ZFSet.{u}) [TransitiveModel M] {T : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) : ForcingPoset M where
  P := T
  le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  one := ∅
  P_mem := hTM
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) :=
      (Delta0Pred.bex_const hTrans hTM (Delta0Pred.bex_const hTrans hTM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hTM hTM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := b2_empty_mem_souslinTree hT
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, h1, hSub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨_, q'', _, r', hr', h2, hSub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hSub1 (hSub2 hx)⟩
  le_one := fun p hp => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, b2_empty_mem_souslinTree hT⟩,
      p, hp, ∅, b2_empty_mem_souslinTree hT, rfl, ZFSet.empty_subset p⟩

private theorem b2TreePoset_le_iff {T : ZFSet.{u}} (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    {s t : ZFSet.{u}} :
    (b2TreePoset M hTM hT).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := by
  change ZFSet.pair s t ∈ (b2TreePoset M hTM hT).le ↔ _
  dsimp only [b2TreePoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hs, ht⟩, s', _, t', _, hEq, hSub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact ⟨hs, ht, hSub⟩
  · rintro ⟨hs, ht, hSub⟩; exact ⟨⟨hs, ht⟩, s, hs, t, ht, rfl, hSub⟩

private theorem b2TreePoset_compat_iff {T : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}} (hs : s ∈ T) (ht : t ∈ T) :
    (b2TreePoset M hTM hT).Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
  constructor
  · rintro ⟨r, hrT, hrs, hrt⟩
    have hsr : s ⊆ r := ((b2TreePoset_le_iff hTM hT).mp hrs).2.2
    have htr : t ⊆ r := ((b2TreePoset_le_iff hTM hT).mp hrt).2.2
    obtain ⟨α, hα1, hsF⟩ := hT.1 s hs
    obtain ⟨β, hβ1, htF⟩ := hT.1 t ht
    obtain ⟨_, _, hrF⟩ := hT.1 r hrT
    have hFnR := isFunction_of_isFunc hrF
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · left; intro z hz
      obtain ⟨γ, hγα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      have hγβ := (isOrdinal_aleph1In.mem hβ1).isTransitive _ hlt hγα
      obtain ⟨b', hγb', _⟩ := htF.2 γ hγβ
      have hbEq : b = b' := hFnR.2 γ b b' (hsr hz) (htr hγb')
      exact hbEq ▸ hγb'
    · left; intro z hz
      obtain ⟨γ, hγα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      obtain ⟨b', hγb', _⟩ := htF.2 γ hγα
      have hbEq : b = b' := hFnR.2 γ b b' (hsr hz) (htr hγb')
      exact hbEq ▸ hγb'
    · right; intro z hz
      obtain ⟨γ, hγβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      have hγα := (isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hγβ
      obtain ⟨b', hγb', _⟩ := hsF.2 γ hγα
      have hbEq : b = b' := hFnR.2 γ b b' (htr hz) (hsr hγb')
      exact hbEq ▸ hγb'
  · rintro (h | h)
    · exact ⟨t, ht, (b2TreePoset_le_iff hTM hT).mpr ⟨ht, hs, h⟩,
        (b2TreePoset_le_iff hTM hT).mpr ⟨ht, ht, fun _ x => x⟩⟩
    · exact ⟨s, hs, (b2TreePoset_le_iff hTM hT).mpr ⟨hs, hs, fun _ x => x⟩,
        (b2TreePoset_le_iff hTM hT).mpr ⟨hs, ht, h⟩⟩

private theorem b2_extend_tree_antichain {T A : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) (hAM : A ∈ M) (hASub : A ⊆ T)
    (hAAnti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) :
    ∃ A' ∈ M, A ⊆ A' ∧ A' ⊆ T ∧
      (∀ s ∈ A', ∀ t ∈ A', s ≠ t → ¬ (s ⊆ t)) ∧
      (∀ x ∈ T, ∃ y ∈ A', x ⊆ y ∨ y ⊆ x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let tp := b2TreePoset M hTM hT
  let U := ZFSet.sep (fun s => ∀ a ∈ A, ¬ (a ⊆ s) ∧ ¬ (s ⊆ a)) T
  have hUM : U ∈ M := by
    have hP : Definable1 M (fun s => ∀ a ∈ A, ¬ (a ⊆ s) ∧ ¬ (s ⊆ a)) :=
      (Delta0Pred.ball_const hTrans hAM
        ((Delta0Pred.subset hTrans hNe 0 1).not.and
          (Delta0Pred.subset hTrans hNe 1 0).not)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hTM
  obtain ⟨B, hBAnt, hBSubU, hBMax⟩ := exists_max_antichain_in_subset tp hUM ZFSet.sep_subset
  obtain ⟨hBM, hBAnti⟩ := (mem_antichainsIn tp).mp hBAnt
  refine ⟨A ∪ B, TransitiveModel.union_mem hAM hBM,
    fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
    fun x hx => by
      rcases ZFSet.mem_union.mp hx with h | h
      · exact hASub h
      · exact ZFSet.sep_subset (hBSubU h),
    fun s hs t ht hne hst => ?_, fun x hxT => ?_⟩
  · rcases ZFSet.mem_union.mp hs with hsA | hsB <;> rcases ZFSet.mem_union.mp ht with htA | htB
    · exact hAAnti s hsA t htA hne hst
    · exact ((ZFSet.mem_sep.mp (hBSubU htB)).2 s hsA).1 hst
    · exact ((ZFSet.mem_sep.mp (hBSubU hsB)).2 t htA).2 hst
    · exact hBAnti.2 s hsB t htB hne ((b2TreePoset_compat_iff hTM hT
        (ZFSet.sep_subset (hBSubU hsB)) (ZFSet.sep_subset (hBSubU htB))).mpr (Or.inl hst))
  · by_cases hExA : ∃ a ∈ A, x ⊆ a ∨ a ⊆ x
    · obtain ⟨a, haA, hComp⟩ := hExA
      exact ⟨a, ZFSet.mem_union.mpr (Or.inl haA), hComp⟩
    · push Not at hExA
      have hxU : x ∈ U := ZFSet.mem_sep.mpr ⟨hxT, fun a haA => ⟨(hExA a haA).2, (hExA a haA).1⟩⟩
      obtain ⟨b, hbB, hComp⟩ := hBMax x hxU
      exact ⟨b, ZFSet.mem_union.mpr (Or.inr hbB),
        (b2TreePoset_compat_iff hTM hT hxT (ZFSet.sep_subset (hBSubU hbB))).mp hComp⟩

private theorem b2_souslin_level_and_below {T α : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) (hα1 : α ∈ aleph1In M) :
    let L := ZFSet.sep (fun t => dom t = α) T
    let B := ZFSet.sep (fun t => dom t ∈ α) T
    L ∈ M ∧ (∃ t, t ∈ L) ∧ IsCountableIn M L ∧ B ∈ M ∧ IsCountableIn M B := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let L := ZFSet.sep (fun t => dom t = α) T
  let B := ZFSet.sep (fun t => dom t ∈ α) T
  have hLM : L ∈ M := TransitiveModel.sep_mem_of_definable
    (((Delta0Pred.isDom hTrans hNe 1 0).spec hαM).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, eq_comm]) hTM
  have hBM : B ∈ M := by
    have hP : Definable1 M (fun t => ∃ d ∈ α, d = dom t) :=
      (Delta0Pred.bex_const hTrans hαM (Delta0Pred.isDom hTrans hNe 1 0)).toDefinable
    exact TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ =>
      ⟨fun ⟨d, hd, hEq⟩ => hEq ▸ hd, fun h => ⟨dom (ρ 0), h, rfl⟩⟩) hTM
  have hLNe : ∃ t, t ∈ L := by
    have h0T : (∅ : ZFSet.{u}) ∈ T := b2_empty_mem_souslinTree hT
    have hdom0 : dom (∅ : ZFSet.{u}) ⊆ α := fun z hz => by
      obtain ⟨y, hy⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hy).elim
    obtain ⟨s, hsT, hsDom, _⟩ := hT.2.2.2.2.1 ∅ h0T α hα1 hdom0
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsT, hsDom⟩⟩
  have hLevelCnt : ∀ β ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t = β) T) := by
    intro β hβ1
    have hβM : β ∈ M := hTrans aleph1In_mem hβ1
    have hLβM : ZFSet.sep (fun t => dom t = β) T ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.isDom hTrans hNe 1 0).spec hβM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, eq_comm]) hTM
    refine hT.2.2.2.2.2 _ hLβM ZFSet.sep_subset fun s hs t ht hne hst => hne ?_
    obtain ⟨hsT, hsDom⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨htT, htDom⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨γs, _, hsF⟩ := hT.1 s hsT
    obtain ⟨γt, _, htF⟩ := hT.1 t htT
    have hEqs : γs = β := (dom_eq_of_isFunc hsF).symm.trans hsDom
    have hEqt : γt = β := (dom_eq_of_isFunc htF).symm.trans htDom
    subst hEqs; subst hEqt
    ext z; refine ⟨fun h => hst h, fun hzt => ?_⟩
    obtain ⟨δ, hδβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hzt)
    obtain ⟨b', hδb', _⟩ := hsF.2 δ hδβ
    have hbEq : b = b' := (isFunction_of_isFunc htF).2 δ b b' hzt (hst hδb')
    exact hbEq ▸ hδb'
  have hLCnt : IsCountableIn M L := hLevelCnt α hα1
  -- `B = ⋃_{β ∈ α} L_β` is a countable union of countable sets!
  have hBCnt : IsCountableIn M B := by
    let F := ZFSet.sep (fun pr => ∃ β ∈ α, ∃ S ∈ TransitiveModel.powersetIn M T,
      pr = ZFSet.pair β S ∧ ∀ t ∈ T, t ∈ S ↔ dom t = β)
      (ZFSet.prod α (TransitiveModel.powersetIn M T))
    have hPTM := TransitiveModel.powersetIn_mem hTM
    have hFM : F ∈ M := by
      have hP : Definable1 M (fun pr => ∃ β ∈ α, ∃ S ∈ TransitiveModel.powersetIn M T,
          pr = ZFSet.pair β S ∧ ∀ t ∈ T, t ∈ S ↔ dom t = β) :=
        ((Delta0Pred.bex_const hTrans hαM (Delta0Pred.bex_const hTrans hPTM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.ball_const hTrans hTM
              ((Delta0Pred.mem hNe 0 1).iff
                (Delta0Pred.isDom hTrans hNe 0 2)))))).toDefinable).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, eq_comm]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hαM hPTM)
    have hFFunc : ZFSet.IsFunc α (TransitiveModel.powersetIn M T) F := by
      refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
      have hβ1 := isOrdinal_aleph1In.isTransitive _ hα1 hβ
      have hβM := hTrans aleph1In_mem hβ1
      let Lβ := ZFSet.sep (fun t => dom t = β) T
      have hLβP : Lβ ∈ TransitiveModel.powersetIn M T :=
        (TransitiveModel.mem_powersetIn hTM).mpr
          ⟨TransitiveModel.sep_mem_of_definable
            (((Delta0Pred.isDom hTrans hNe 1 0).spec hβM).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ, eq_comm]) hTM, ZFSet.sep_subset⟩
      refine ⟨Lβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hLβP⟩,
        β, hβ, Lβ, hLβP, rfl, fun t ht => by simp [Lβ, ht]⟩, fun S hS => ?_⟩
      obtain ⟨_, β', _, S', hS'P, hEq, hIff⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hS'Sub := ((TransitiveModel.mem_powersetIn hTM).mp hS'P).2
      ext t; rw [ZFSet.mem_sep]
      exact ⟨fun ht => ⟨hS'Sub ht, (hIff t (hS'Sub ht)).mp ht⟩,
        fun ⟨htT, hd⟩ => (hIff t htT).mpr hd⟩
    have hBSub : B ⊆ ZFSet.sUnion (ran F) := by
      intro t htB
      obtain ⟨htT, hdom⟩ := ZFSet.mem_sep.mp htB
      have hdomDom : dom t ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hdom
      have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc) hdomDom
      obtain ⟨_, _, _, _, _, hEq, hIff⟩ := ZFSet.mem_sep.mp hPair
      obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.mem_sUnion.mpr ⟨apply F (dom t), mem_ran.mpr ⟨dom t, hPair⟩,
        hSEq ▸ (hIff t htT).mpr rfl⟩
    have hRanCnt : IsCountableIn M (ran F) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hFM) hαM
        ⟨F, hFM, ⟨fun z hz => by
          obtain ⟨β, hβ, S, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hz⟩⟩, hFFunc.2⟩,
          fun S hS => let ⟨β, hβS⟩ := mem_ran.mp hS
            ⟨β, (ZFSet.pair_mem_prod.mp (hFFunc.1 hβS)).1, hβS⟩⟩
        (isCountableIn_of_mem_aleph1In hα1)
    have hUCnt : IsCountableIn M (ZFSet.sUnion (ran F)) :=
      isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt fun S hS => by
        obtain ⟨β, hβS⟩ := mem_ran.mp hS
        obtain ⟨_, β', hβ', S', hS'P, hEq, hIff⟩ := ZFSet.mem_sep.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hSEq : S = ZFSet.sep (fun t => dom t = β) T := by
          ext t; rw [ZFSet.mem_sep]
          have hSub := ((TransitiveModel.mem_powersetIn hTM).mp hS'P).2
          exact ⟨fun ht => ⟨hSub ht, (hIff t (hSub ht)).mp ht⟩,
            fun ⟨htT, hd⟩ => (hIff t htT).mpr hd⟩
        rw [hSEq]; exact hLevelCnt β (isOrdinal_aleph1In.isTransitive _ hα1 hβ')
    exact isCountableIn_of_subset hBM (TransitiveModel.sUnion_mem (ran_mem hFM)) hBSub hUCnt
  exact ⟨hLM, hLNe, hLCnt, hBM, hBCnt⟩

private theorem b2_souslin_closure_step_cnt (poset : ForcingPoset M)
    {T p₀ S Y : ZFSet.{u}} (hTM : T ∈ M)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧
        ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r')
    (hSP : S ∈ TransitiveModel.powersetIn M poset.P) (hSCnt : IsCountableIn M S)
    (hSLe : ∀ r ∈ S, poset.Le r p₀) (hYP : Y ∈ TransitiveModel.powersetIn M poset.P)
    (hSt : ∀ w ∈ poset.P, w ∈ Y ↔ (w ∈ S ∨ ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)) :
    IsCountableIn M Y ∧ (∀ r ∈ Y, poset.Le r p₀) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPP := TransitiveModel.powersetIn_mem poset.P_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hSP
  obtain ⟨hYM, hYSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hYP
  have hYLe : ∀ w ∈ Y, poset.Le w p₀ := by
    intro w hwY
    rcases (hSt w (hYSub hwY)).mp hwY with hwS | ⟨r, hrS, A, hAP, _, s, hsA, hNext⟩
    · exact hSLe w hwS
    · have hsT := ((TransitiveModel.mem_powersetIn hTM).mp hAP).2 hsA
      exact poset.le_trans (hNextSpec r (hSSub hrS) (hSLe r hrS) s hsT w (hYSub hwY) hNext).1
        (hSLe r hrS)
  let imgFam := ZFSet.sep (fun Z => ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
    IsBestAnti r A ∧ ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w)
    (TransitiveModel.powersetIn M poset.P)
  have hImgM : imgFam ∈ M := by
    have hD : Definable1 M (fun Z => ∃ r ∈ S, ∃ A ∈ TransitiveModel.powersetIn M T,
        IsBestAnti r A ∧ ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) :=
      (DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans hPT
        ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (DefinablePred.ball_const hTrans poset.P_mem
            ((Delta0Pred.mem hNe 0 3).toDefinable.iff
              (DefinablePred.bex hTrans 1
                (hNextDef.reindex (fun | 0 => 3 | 1 => 0 | 2 => 1 | n => n)))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hPP
  have hZrMem : ∀ r ∈ S, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P ∈ imgFam := by
    intro r hrS A hAP hBest
    have hAM := ((TransitiveModel.mem_powersetIn hTM).mp hAP).1
    have hZrM : ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P ∈ M := by
      have hD : Definable1 M (fun w => ∃ s ∈ A, IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hAM
          ((hNextDef.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).spec
            (hTrans hSM hrS))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD poset.P_mem
    exact ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hZrM, ZFSet.sep_subset⟩,
        r, hrS, A, hAP, hBest, fun w hw => by simp [hw]⟩
  have hImgSurj : HasSurjectionIn M S imgFam := by
    let g := ZFSet.sep (fun pr => ∃ r ∈ S, ∃ Z ∈ imgFam, pr = ZFSet.pair r Z ∧
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) (ZFSet.prod S imgFam)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun pr => ∃ r ∈ S, ∃ Z ∈ imgFam, pr = ZFSet.pair r Z ∧
          ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
            ∀ w ∈ poset.P, w ∈ Z ↔ ∃ s ∈ A, IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans hImgM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans hPT
              ((hAntiDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                (DefinablePred.ball_const hTrans poset.P_mem
                  ((Delta0Pred.mem hNe 0 2).toDefinable.iff
                    (DefinablePred.bex hTrans 1
                      (hNextDef.reindex
                        (fun | 0 => 4 | 1 => 0 | 2 => 1 | n => n)))))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hSM hImgM)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun r hrS => ?_⟩, fun Z hZ => ?_⟩
    · obtain ⟨A, hAP, hBest, hUniq, _, _⟩ := hAntiSpec r (hSSub hrS) (hSLe r hrS)
      let Zr := ZFSet.sep (fun w => ∃ s ∈ A, IsBestNext r s w) poset.P
      have hZrImg : Zr ∈ imgFam := hZrMem r hrS A hAP hBest
      refine ⟨Zr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrS, hZrImg⟩, r, hrS, Zr, hZrImg,
        rfl, A, hAP, hBest, fun w hw => by simp [Zr, hw]⟩, fun Z' hZ' => ?_⟩
      obtain ⟨_, _, _, Z'', hZ''Img, hEq, A', hA'P, hBest', hIff'⟩ := ZFSet.mem_sep.mp hZ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hA'Eq : A' = A := hUniq A' hA'P hBest'
      subst hA'Eq
      have hZ''Sub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp
        (ZFSet.mem_sep.mp hZ''Img).1).2
      ext w; rw [ZFSet.mem_sep]
      exact ⟨fun hw => ⟨hZ''Sub hw, (hIff' w (hZ''Sub hw)).mp hw⟩,
        fun ⟨hwP, hEx⟩ => (hIff' w hwP).mpr hEx⟩
    · obtain ⟨_, r, hrS, A, hAP, hBest, hIff⟩ := ZFSet.mem_sep.mp hZ
      exact ⟨r, hrS, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hrS, hZ⟩, r, hrS, Z, hZ, rfl, A, hAP, hBest, hIff⟩⟩
  have hImgCnt : IsCountableIn M imgFam := isCountableIn_of_hasSurjectionIn hImgM hSM hImgSurj hSCnt
  have hEachCnt : ∀ Z ∈ imgFam, IsCountableIn M Z := by
    intro Z hZ
    obtain ⟨hZP, r, hrS, A, hAP, hBest, hIff⟩ := ZFSet.mem_sep.mp hZ
    obtain ⟨hZM, hZSub⟩ := (TransitiveModel.mem_powersetIn poset.P_mem).mp hZP
    obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn hTM).mp hAP
    obtain ⟨A₀, hA₀P, _, hUniq₀, hA₀Cnt, hExNext₀⟩ := hAntiSpec r (hSSub hrS) (hSLe r hrS)
    have hAEq : A = A₀ := hUniq₀ A hAP hBest
    subst hAEq
    let fn := ZFSet.sep (fun pr => ∃ s ∈ A, ∃ w ∈ Z, pr = ZFSet.pair s w ∧ IsBestNext r s w)
      (ZFSet.prod A Z)
    have hfnM : fn ∈ M := by
      have hD : Definable1 M (fun pr => ∃ s ∈ A, ∃ w ∈ Z, pr = ZFSet.pair s w ∧
          IsBestNext r s w) :=
        (DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hZM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            ((hNextDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec
              (hTrans hSM hrS))))).of_iff fun _ _ => by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hAM hZM)
    refine isCountableIn_of_hasSurjectionIn hZM hAM ⟨fn, hfnM, ⟨ZFSet.sep_subset, fun s hsA => ?_⟩,
      fun w hwZ => ?_⟩ hA₀Cnt
    · obtain ⟨w, hwP, hwN⟩ := hExNext₀ s hsA
      have hwZ : w ∈ Z := (hIff w hwP).mpr ⟨s, hsA, hwN⟩
      refine ⟨w, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsA, hwZ⟩, s, hsA, w, hwZ, rfl, hwN⟩,
        fun w' hw' => ?_⟩
      obtain ⟨_, _, _, w'', hw''Z, hEq, hw''N⟩ := ZFSet.mem_sep.mp hw'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (hNextSpec r (hSSub hrS) (hSLe r hrS) s (hASub hsA) w hwP hwN).2 w' (hZSub hw''Z) hw''N
    · obtain ⟨s, hsA, hwN⟩ := (hIff w (hZSub hwZ)).mp hwZ
      exact ⟨s, hsA, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hsA, hwZ⟩, s, hsA, w, hwZ, rfl, hwN⟩⟩
  have hUnionCnt : IsCountableIn M (ZFSet.sUnion imgFam) :=
    isCountableIn_sUnion_of_isCountableIn hImgM hImgCnt hEachCnt
  have hYSubU : Y ⊆ S ∪ ZFSet.sUnion imgFam := by
    intro w hwY
    rcases (hSt w (hYSub hwY)).mp hwY with hwS | ⟨r, hrS, A, hAP, hBest, s, hsA, hNext⟩
    · exact ZFSet.mem_union.mpr (Or.inl hwS)
    · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr
        ⟨ZFSet.sep (fun w' => ∃ s' ∈ A, IsBestNext r s' w') poset.P,
          hZrMem r hrS A hAP hBest, ZFSet.mem_sep.mpr ⟨hYSub hwY, s, hsA, hNext⟩⟩))
  have hSU := TransitiveModel.union_mem hSM (TransitiveModel.sUnion_mem hImgM)
  have hSUCnt : IsCountableIn M (S ∪ ZFSet.sUnion imgFam) := by
    have hPairM := TransitiveModel.upair_mem hSM (TransitiveModel.sUnion_mem hImgM)
    have hEq : S ∪ ZFSet.sUnion imgFam = ZFSet.sUnion {S, ZFSet.sUnion imgFam} := by
      ext x; simp [ZFSet.mem_union, ZFSet.mem_sUnion]
    rw [hEq]
    have hSingM := TransitiveModel.singleton_mem (TransitiveModel.sUnion_mem hImgM)
    refine isCountableIn_sUnion_of_isCountableIn hPairM
      (isCountableIn_of_isFiniteIn hPairM (isFiniteIn_insert hSM hSingM
        (isFiniteIn_insert (TransitiveModel.sUnion_mem hImgM) (TransitiveModel.empty_mem M)
          isFiniteIn_empty))) fun Z hZ => ?_
    rcases ZFSet.mem_pair.mp hZ with rfl | rfl <;> assumption
  exact ⟨isCountableIn_of_subset hYM hSU hYSubU hSUCnt, hYLe⟩

private theorem b2_souslin_countable_closure (poset : ForcingPoset M)
    {T p₀ p : ZFSet.{u}} (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    (hpP : p ∈ poset.P) (hpp₀ : poset.Le p p₀)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧
        ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r') :
    ∃ R ∈ M, R ⊆ poset.P ∧ p ∈ R ∧ (∀ r ∈ R, poset.Le r p₀) ∧
      (∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
        ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R) ∧
      ∃ α ∈ aleph1In M, ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
        ∀ s ∈ A, dom s ∈ α := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPP := TransitiveModel.powersetIn_mem poset.P_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  let StepR (_ prev Y : ZFSet.{u}) : Prop :=
    ∀ w ∈ poset.P, w ∈ Y ↔ (w ∈ prev ∨ ∃ r ∈ prev, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)
  have hStepRDef : Definable3 M StepR := by
    have hP : DefinablePred M (fun ρ =>
        ∀ w ∈ poset.P, w ∈ ρ 2 ↔ (w ∈ ρ 1 ∨ ∃ r ∈ ρ 1, ∃ A ∈ TransitiveModel.powersetIn M T,
          IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w)) :=
      DefinablePred.ball_const hTrans poset.P_mem
        ((Delta0Pred.mem hNe 0 3).toDefinable.iff
          ((Delta0Pred.mem hNe 0 2).toDefinable.or
            (DefinablePred.bex hTrans 2
              (DefinablePred.bex_const hTrans hPT
                ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                  (DefinablePred.bex hTrans 0
                    (hNextDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 3 | n => n))))))))
    exact hP.of_iff fun _ _ => by simp only [StepR]
  have hStepREx : ∀ n ∈ ZFSet.omega.{u}, ∀ prev ∈ TransitiveModel.powersetIn M poset.P,
      ∃ Y ∈ TransitiveModel.powersetIn M poset.P, StepR n prev Y := by
    intro _ _ prev hprevP
    have hprevM : prev ∈ M := ((TransitiveModel.mem_powersetIn poset.P_mem).mp hprevP).1
    let Y := ZFSet.sep (fun w => w ∈ prev ∨ ∃ r ∈ prev, ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w) poset.P
    have hYM : Y ∈ M := by
      have hD : Definable1 M (fun w => w ∈ prev ∨ ∃ r ∈ prev,
          ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧ ∃ s ∈ A, IsBestNext r s w) :=
        ((Delta0Pred.mem_const hprevM 0).toDefinable.or
          (DefinablePred.bex_const hTrans hprevM
            (DefinablePred.bex_const hTrans hPT
              ((hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (DefinablePred.bex hTrans 0
                  (hNextDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 3 | n => n))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD poset.P_mem
    refine ⟨Y, (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hYM, ZFSet.sep_subset⟩,
      fun w hw => by simp [Y, hw]⟩
  have hpSingP : ({p} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M poset.P :=
    (TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨TransitiveModel.singleton_mem (hTrans poset.P_mem hpP),
        fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hpP⟩
  obtain ⟨RSeq, hRSeqFuns, hRSeq0, hRSeqStep⟩ :=
    exists_omega_chain_of_step hPP hpSingP hStepRDef hStepREx
  obtain ⟨hRSeqM, hRSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPP).mp hRSeqFuns
  have hRnProps : ∀ n : ℕ, IsCountableIn M (apply RSeq (zfNat.{u} n)) ∧
      ∀ r ∈ apply RSeq (zfNat.{u} n), poset.Le r p₀ := by
    intro n; induction n with
    | zero =>
      have h0 : apply RSeq (zfNat.{u} 0) = {p} := hRSeq0
      rw [h0]
      exact ⟨isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (hTrans poset.P_mem hpP))
          (isFiniteIn_insert (hTrans poset.P_mem hpP)
            (TransitiveModel.empty_mem M) isFiniteIn_empty),
        fun r hr => (ZFSet.mem_singleton.mp hr) ▸ hpp₀⟩
    | succ n ih =>
      exact b2_souslin_closure_step_cnt poset hTM hAntiDef hNextDef hAntiSpec hNextSpec
        (apply_mem_codomain hRSeqFunc (zfNat_mem_omega n)) ih.1 ih.2
        (apply_mem_codomain hRSeqFunc (zfNat_mem_omega (n + 1))) (hRSeqStep n)
  let R := ZFSet.sUnion (ran RSeq)
  have hRM : R ∈ M := TransitiveModel.sUnion_mem (ran_mem hRSeqM)
  have hRanCnt : IsCountableIn M (ran RSeq) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hRSeqM) hW
      ⟨RSeq, hRSeqM, ⟨fun z hz => by
        obtain ⟨n, hn, S, _, rfl⟩ := ZFSet.mem_prod.mp (hRSeqFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hRSeqFunc.2⟩,
        fun S hS => let ⟨n, hnS⟩ := mem_ran.mp hS
          ⟨n, (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1, hnS⟩⟩ isCountableIn_omega
  have hRCnt : IsCountableIn M R :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hRSeqM) hRanCnt fun S hS => by
      obtain ⟨nW, hnS⟩ := mem_ran.mp hS
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS]; exact (hRnProps n).1
  have hRSub : R ⊆ poset.P := fun r hr => by
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hr
    obtain ⟨n, hnS⟩ := mem_ran.mp hSR
    exact ((TransitiveModel.mem_powersetIn poset.P_mem).mp
      (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).2).2 hrS
  have hpR : p ∈ R := ZFSet.mem_sUnion.mpr ⟨apply RSeq ∅, mem_ran.mpr ⟨∅,
    pair_apply_mem (isFunction_of_isFunc hRSeqFunc)
      (by rw [dom_eq_of_isFunc hRSeqFunc]; exact ZFSet.omega_zero)⟩,
    hRSeq0 ▸ ZFSet.mem_singleton.mpr rfl⟩
  have hRLe : ∀ r ∈ R, poset.Le r p₀ := fun r hr => by
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hr
    obtain ⟨nW, hnS⟩ := mem_ran.mp hSR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS] at hrS
    exact (hRnProps n).2 r hrS
  have hRClosed : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R := by
    intro r hrR A hAP hBest s hsA r' hr'P hNext
    obtain ⟨S, hSR, hrS⟩ := ZFSet.mem_sUnion.mp hrR
    obtain ⟨nW, hnS⟩ := mem_ran.mp hSR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hRSeqFunc.1 hnS)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hRSeqFunc) hnS] at hrS
    have hr'Next : r' ∈ apply RSeq (zfNat (n + 1)) :=
      (hRSeqStep n r' hr'P).mpr (Or.inr ⟨r, hrS, A, hAP, hBest, s, hsA, hNext⟩)
    exact ZFSet.mem_sUnion.mpr ⟨apply RSeq (zfNat (n + 1)), mem_ran.mpr ⟨zfNat (n + 1),
      pair_apply_mem (isFunction_of_isFunc hRSeqFunc)
        (by rw [dom_eq_of_isFunc hRSeqFunc]; exact zfNat_mem_omega (n + 1))⟩, hr'Next⟩
  -- Collect all `A(r)` for `r ∈ R`, show their union is countable, and bound their domains in `ω₁`.
  let antiFam := ZFSet.sep (fun A => ∃ r ∈ R, IsBestAnti r A) (TransitiveModel.powersetIn M T)
  have hAFamM : antiFam ∈ M := by
    have hD : Definable1 M (fun A => ∃ r ∈ R, IsBestAnti r A) :=
      (DefinablePred.bex_const hTrans hRM
        (hAntiDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hPT
  have hAFamCnt : IsCountableIn M antiFam := by
    let g := ZFSet.sep (fun pr => ∃ r ∈ R, ∃ A ∈ antiFam, pr = ZFSet.pair r A ∧ IsBestAnti r A)
      (ZFSet.prod R antiFam)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun pr => ∃ r ∈ R, ∃ A ∈ antiFam,
          pr = ZFSet.pair r A ∧ IsBestAnti r A) :=
        (DefinablePred.bex_const hTrans hRM (DefinablePred.bex_const hTrans hAFamM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hAntiDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hRM hAFamM)
    refine isCountableIn_of_hasSurjectionIn hAFamM hRM ⟨g, hgM, ⟨ZFSet.sep_subset, fun r hrR => ?_⟩,
      fun A hA => ?_⟩ hRCnt
    · obtain ⟨A, hAP, hBest, hUniq, _, _⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      have hAF : A ∈ antiFam := ZFSet.mem_sep.mpr ⟨hAP, r, hrR, hBest⟩
      refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrR, hAF⟩, r, hrR, A, hAF, rfl,
        hBest⟩, fun A' hA' => ?_⟩
      obtain ⟨_, _, _, A'', hA''F, hEq, hBest'⟩ := ZFSet.mem_sep.mp hA'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact hUniq A' (ZFSet.mem_sep.mp hA''F).1 hBest'
    · obtain ⟨_, r, hrR, hBest⟩ := ZFSet.mem_sep.mp hA
      exact ⟨r, hrR, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrR, hA⟩, r, hrR, A, hA, rfl,
        hBest⟩⟩
  let allNodes := ZFSet.sUnion antiFam
  have hNodesM : allNodes ∈ M := TransitiveModel.sUnion_mem hAFamM
  have hNodesCnt : IsCountableIn M allNodes :=
    isCountableIn_sUnion_of_isCountableIn hAFamM hAFamCnt fun A hA => by
      obtain ⟨hAP, r, hrR, hBest⟩ := ZFSet.mem_sep.mp hA
      obtain ⟨A₀, _, _, hUniq, hA₀Cnt, _⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      rw [hUniq A hAP hBest]; exact hA₀Cnt
  let doms := ZFSet.sep (fun β => ∃ s ∈ allNodes, β = dom s) (aleph1In M)
  have hDomsM : doms ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans hNodesM (Delta0Pred.isDom hTrans hNe 0 1)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]) aleph1In_mem
  have hDomsCnt : IsCountableIn M doms := by
    let g := ZFSet.sep (fun pr => ∃ s ∈ allNodes, ∃ β ∈ doms, pr = ZFSet.pair s β ∧ β = dom s)
      (ZFSet.prod allNodes doms)
    have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hNodesM (Delta0Pred.bex_const hTrans hDomsM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.isDom hTrans hNe 1 0)))).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hNodesM hDomsM)
    refine isCountableIn_of_hasSurjectionIn hDomsM hNodesM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun β hβ => ?_⟩ hNodesCnt
    · obtain ⟨A, hAF, hsA⟩ := ZFSet.mem_sUnion.mp hs
      have hsT := ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hAF).1).2 hsA
      obtain ⟨γ, hγ1, hsF⟩ := hT.1 s hsT
      have hDom1 : dom s ∈ aleph1In M := (dom_eq_of_isFunc hsF) ▸ hγ1
      have hDomD : dom s ∈ doms := ZFSet.mem_sep.mpr ⟨hDom1, s, hs, rfl⟩
      refine ⟨dom s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hDomD⟩, s, hs, dom s, hDomD,
        rfl, rfl⟩, fun β hβ => ?_⟩
      obtain ⟨_, _, _, β', _, hEq, hDom⟩ := ZFSet.mem_sep.mp hβ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hDom
    · obtain ⟨_, s, hs, hEq⟩ := ZFSet.mem_sep.mp hβ
      exact ⟨s, hs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hβ⟩, s, hs, β, hβ, rfl, hEq⟩⟩
  obtain ⟨α, hα1, hαBound⟩ := exists_bound_of_isCountableIn_aleph1 hDomsM ZFSet.sep_subset hDomsCnt
  refine ⟨R, hRM, hRSub, hpR, hRLe, hRClosed, α, hα1, fun r hrR A hAP hBest s hsA => ?_⟩
  have hsN : s ∈ allNodes := ZFSet.mem_sUnion.mpr ⟨A, ZFSet.mem_sep.mpr ⟨hAP, r, hrR, hBest⟩, hsA⟩
  obtain ⟨γ, hγ1, hsF⟩ := hT.1 s (((TransitiveModel.mem_powersetIn hTM).mp hAP).2 hsA)
  exact hαBound (dom s) (ZFSet.mem_sep.mpr ⟨(dom_eq_of_isFunc hsF) ▸ hγ1, s, hsN, rfl⟩)

private theorem b2_souslin_chain_bound (poset : ForcingPoset M)
    (hClosed : IsCountablyClosedIn M poset) {T τ R p α : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    (hRM : R ∈ M) (hRSub : R ⊆ poset.P) (hpR : p ∈ R) (hα1 : α ∈ aleph1In M)
    {IsBestAnti : ZFSet.{u} → ZFSet.{u} → Prop}
    {IsBestNext : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAntiDef : Definable2 M IsBestAnti) (hNextDef : Definable3 M IsBestNext)
    (hRClosed : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, ∀ r' ∈ poset.P, IsBestNext r s r' → r' ∈ R)
    (hαAbove : ∀ r ∈ R, ∀ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A →
      ∀ s ∈ A, dom s ∈ α)
    (hAntiAt : ∀ r ∈ R, ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
      (∀ x ∈ T, ∃ s ∈ A, x ⊆ s ∨ s ⊆ x) ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r'))
    (hNextLe : ∀ r s r', IsBestNext r s r' →
      poset.Le r' r ∧ ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ) :
    ∃ q ∈ poset.P, poset.Le q p ∧
      ∀ t ∈ T, dom t = α → ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  obtain ⟨hLM, ⟨t₀, ht₀L⟩, hLCnt, _, _⟩ := b2_souslin_level_and_below hTM hT hα1
  let L := ZFSet.sep (fun t => dom t = α) T
  obtain ⟨enum, hEnumFuns, hEnumRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hLM hLM (fun _ h => h) hLCnt ht₀L
  obtain ⟨hEnumM, hEnumFunc⟩ := (TransitiveModel.mem_funsIn hW hLM).mp hEnumFuns
  let StepChain (k prev nxt : ZFSet.{u}) : Prop :=
    ∃ t ∈ L, ZFSet.pair k t ∈ enum ∧ ∃ A ∈ TransitiveModel.powersetIn M T,
      IsBestAnti prev A ∧ ∃ s ∈ A, s ⊆ t ∧ IsBestNext prev s nxt
  have hStepChainDef : Definable3 M StepChain :=
    (DefinablePred.bex_const hTrans hLM
      ((Delta0Pred.pair_mem_const hTrans hNe hEnumM 1 0).toDefinable.and
        (DefinablePred.bex_const hTrans hPT
          ((hAntiDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
            (DefinablePred.bex hTrans 0
              ((Delta0Pred.subset hTrans hNe 0 2).toDefinable.and
                (hNextDef.reindex (fun | 0 => 4 | 1 => 0 | 2 => 5 | n => n)))))))).of_iff
      fun _ _ => by simp only [StepChain, L, Function.comp_apply, envCons_zero, envCons_succ]
  have hStepChainEx : ∀ k ∈ ZFSet.omega.{u}, ∀ prev ∈ R, ∃ nxt ∈ R, StepChain k prev nxt := by
    intro k hkW prev hprevR
    have hkDom : k ∈ dom enum := by rw [dom_eq_of_isFunc hEnumFunc]; exact hkW
    let t := apply enum k
    have htL : t ∈ L := apply_mem_codomain hEnumFunc hkW
    have htT : t ∈ T := (ZFSet.mem_sep.mp htL).1
    have htDom : dom t = α := (ZFSet.mem_sep.mp htL).2
    obtain ⟨A, hAP, hBest, hMax, hExNext⟩ := hAntiAt prev hprevR
    obtain ⟨s, hsA, hComp⟩ := hMax t htT
    have hst : s ⊆ t := by
      rcases hComp with hts | hst
      · exfalso
        have hsDomα : dom s ∈ α := hαAbove prev hprevR A hAP hBest s hsA
        have hSubDom : dom t ⊆ dom s := fun x hx =>
          let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, hts hxy⟩
        exact ZFSet.mem_irrefl (dom s) (hSubDom (htDom.symm ▸ hsDomα))
      · exact hst
    obtain ⟨nxt, hnxtP, hnxtBest⟩ := hExNext s hsA
    exact ⟨nxt, hRClosed prev hprevR A hAP hBest s hsA nxt hnxtP hnxtBest,
      t, htL, pair_apply_mem (isFunction_of_isFunc hEnumFunc) hkDom, A, hAP, hBest, s, hsA, hst,
      hnxtBest⟩
  obtain ⟨rSeq, hrSeqFuns, hrSeq0, hrSeqStep⟩ :=
    exists_omega_chain_of_step hRM hpR hStepChainDef hStepChainEx
  obtain ⟨hrSeqM, hrSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hRM).mp hrSeqFuns
  have hrSeqPFunc : ZFSet.IsFunc ZFSet.omega.{u} poset.P rSeq :=
    ⟨fun z hz => by
      obtain ⟨k, hk, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hrSeqFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hk, hRSub hr⟩, hrSeqFunc.2⟩
  obtain ⟨q, hqP, hqLe⟩ := hClosed rSeq ((TransitiveModel.mem_funsIn hW poset.P_mem).mpr
    ⟨hrSeqM, hrSeqPFunc⟩) fun k hkW => by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
      obtain ⟨_, _, _, _, _, _, s, _, _, hBestN⟩ := hrSeqStep n
      exact (hNextLe _ s _ hBestN).1
  refine ⟨q, hqP, hrSeq0 ▸ hqLe ∅ ZFSet.omega_zero, fun t htT htDom => ?_⟩
  have htRan : t ∈ ran enum := by rw [hEnumRan]; exact ZFSet.mem_sep.mpr ⟨htT, htDom⟩
  obtain ⟨kW, hkt⟩ := mem_ran.mp htRan
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hEnumFunc.1 hkt)).1
  obtain ⟨t', _, hkt', _, _, _, s, _, hst', hBestN⟩ := hrSeqStep k
  have htEq : t' = t := (isFunction_of_isFunc hEnumFunc).2 (zfNat k) t' t hkt' hkt
  subst htEq
  obtain ⟨y, hyT, hys, hyF⟩ := (hNextLe _ s _ hBestN).2
  exact ⟨y, hyT, fun z hz => hst' (hys hz),
    ForcesMem.mono hyF (hqLe (zfNat (k + 1)) (zfNat_mem_omega (k + 1)))⟩

/-- Helper for `countablyClosed_preserves_souslin_tree`: Kunen V.7.12 density step inside `M`. -/
private theorem b2_countablyClosed_souslin_dense_step (poset : ForcingPoset M)
    (hClosed : IsCountablyClosedIn M poset) {T τ p₀ p : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) (hτM : τ ∈ M)
    (hpP : p ∈ poset.P) (hpp₀ : poset.Le p p₀)
    (hDenseE : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ x ∈ T,
      ∃ s ∈ T, x ⊆ s ∧ ∃ r' ∈ poset.P, poset.Le r' r ∧
        ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ) :
    ∃ q ∈ poset.P, poset.Le q p ∧ ∃ α ∈ aleph1In M,
      ∀ t ∈ T, dom t = α → ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPT := TransitiveModel.powersetIn_mem hTM
  have hFM := b2_definable2_forcesCheckMem poset hτM
  obtain ⟨γP, hγPM, hγPOrd, eP, hePM, hePBij⟩ := exists_hasBijectionIn_ordinal poset.P_mem
  obtain ⟨γPT, hγPTM, hγPTOrd, ePT, hePTM, hePTBij⟩ := exists_hasBijectionIn_ordinal hPT
  -- Define canonical definable selectors `IsBestAnti` and `IsBestNext`.
  let GoodNext (r s r' : ZFSet.{u}) : Prop :=
    r' ∈ poset.P ∧ poset.Le r' r ∧ ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ
  have hGoodNextDef : Definable3 M GoodNext :=
    ((Delta0Pred.mem_const poset.P_mem 2).toDefinable.and
      ((poset.delta0_le 2 0).toDefinable.and
        (DefinablePred.bex_const hTrans hTM
          ((Delta0Pred.subset hTrans hNe 0 2).toDefinable.and
            (hFM.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
      simp only [GoodNext, Function.comp_apply, envCons_zero, envCons_succ]
  let IsBestNext (r s r' : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γP, ZFSet.pair ξ r' ∈ eP ∧ GoodNext r s r' ∧
      ∀ η ∈ ξ, ∀ r'' ∈ poset.P, ZFSet.pair η r'' ∈ eP → ¬ GoodNext r s r''
  have hNextDef : Definable3 M IsBestNext :=
    (DefinablePred.bex_const hTrans hγPM
      ((Delta0Pred.pair_mem_const hTrans hNe hePM 0 3).toDefinable.and
        ((hGoodNextDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | n => n)).and
          (DefinablePred.ball hTrans 0
            (DefinablePred.ball_const hTrans poset.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hePM 1 0).toDefinable.imp
                (hGoodNextDef.reindex
                  (fun | 0 => 3 | 1 => 4 | 2 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [IsBestNext, Function.comp_apply, envCons_zero, envCons_succ]
  let GoodAnti (r A : ZFSet.{u}) : Prop :=
    A ∈ TransitiveModel.powersetIn M T ∧
    (∀ s ∈ A, ∃ r' ∈ poset.P, GoodNext r s r') ∧
    (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) ∧
    (∀ x ∈ T, ∃ s ∈ A, x ⊆ s ∨ s ⊆ x)
  have hGoodAntiDef : Definable2 M GoodAnti :=
    ((Delta0Pred.mem_const hPT 1).toDefinable.and
      ((DefinablePred.ball hTrans 1
        (DefinablePred.bex_const hTrans poset.P_mem
          (hGoodNextDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))).and
        ((Delta0Pred.ball hTrans 1 (Delta0Pred.ball hTrans 2
          ((Delta0Pred.eq hNe 1 0).not.imp (Delta0Pred.subset hTrans hNe 1 0).not))).toDefinable.and
          (Delta0Pred.ball_const hTrans hTM (Delta0Pred.bex hTrans 2
            ((Delta0Pred.subset hTrans hNe 1 0).or
              (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable))).of_iff fun _ _ => by
      simp only [GoodAnti, Function.comp_apply, envCons_zero, envCons_succ]
  let IsBestAnti (r A : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γPT, ZFSet.pair ξ A ∈ ePT ∧ GoodAnti r A ∧
      ∀ η ∈ ξ, ∀ A' ∈ TransitiveModel.powersetIn M T, ZFSet.pair η A' ∈ ePT → ¬ GoodAnti r A'
  have hAntiDef : Definable2 M IsBestAnti :=
    (DefinablePred.bex_const hTrans hγPTM
      ((Delta0Pred.pair_mem_const hTrans hNe hePTM 0 2).toDefinable.and
        ((hGoodAntiDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
          (DefinablePred.ball hTrans 0
            (DefinablePred.ball_const hTrans hPT
              ((Delta0Pred.pair_mem_const hTrans hNe hePTM 1 0).toDefinable.imp
                (hGoodAntiDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff
      fun _ _ => by simp only [IsBestAnti, Function.comp_apply, envCons_zero, envCons_succ]
  -- Verify `hNextSpec` and `hAntiSpec`.
  have hExBestNext : ∀ r s, (∃ r' ∈ poset.P, GoodNext r s r') →
      ∃ r' ∈ poset.P, IsBestNext r s r' := by
    intro r s ⟨r₁, hr₁P, hr₁G⟩
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ γP, γ = ξ.rank ∧ ∃ r' ∈ poset.P, ZFSet.pair ξ r' ∈ eP ∧ GoodNext r s r' }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hξr₁⟩ := hePBij.2.2 r₁ hr₁P
      exact ⟨ξ.rank, ξ, hξ, rfl, r₁, hr₁P, hξr₁, hr₁G⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, r₀, hr₀P, hξ₀r₀, hr₀G⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    refine ⟨r₀, hr₀P, ξ₀, hξ₀, hξ₀r₀, hr₀G, fun η hη r'' hr''P hηr'' hG'' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hγPOrd.isTransitive _ hξ₀ hη, rfl, r'', hr''P, hηr'', hG''⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)⟩
  have hNextSpec : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ s ∈ T, ∀ r' ∈ poset.P,
      IsBestNext r s r' → poset.Le r' r ∧ ∀ r'' ∈ poset.P, IsBestNext r s r'' → r'' = r' := by
    intro r _ _ s _ r' _ ⟨ξ, hξ, hξr', hG', hMin'⟩
    refine ⟨hG'.2.1, fun r'' hr''P ⟨ξ', hξ', hξ'r'', hG'', hMin''⟩ => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγPOrd.mem hξ') (hγPOrd.mem hξ) with hlt | rfl | hgt
    · exact (hMin' ξ' hlt r'' hr''P hξ'r'' hG'').elim
    · exact (isFunction_of_isFunc hePBij.1.1).2 ξ' r'' r' hξ'r'' hξr'
    · exact (hMin'' ξ hgt r' hG'.1 hξr' hG').elim
  have hAntiSpec : ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ A ∈ TransitiveModel.powersetIn M T, IsBestAnti r A ∧
        (∀ A' ∈ TransitiveModel.powersetIn M T, IsBestAnti r A' → A' = A) ∧
        IsCountableIn M A ∧ (∀ s ∈ A, ∃ r' ∈ poset.P, IsBestNext r s r') := by
    intro r hrP hrp₀
    let Er := ZFSet.sep (fun s => ∃ r' ∈ poset.P, GoodNext r s r') T
    have hErM : Er ∈ M := by
      have hD : Definable1 M (fun s => ∃ r' ∈ poset.P, GoodNext r s r') :=
        (DefinablePred.bex_const hTrans poset.P_mem
          ((hGoodNextDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec
            (hTrans poset.P_mem hrP))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD hTM
    obtain ⟨A₁, hA₁Ant, hA₁Sub, hA₁Max⟩ :=
      exists_max_antichain_in_subset (b2TreePoset M hTM hT) hErM ZFSet.sep_subset
    obtain ⟨hA₁M, hA₁Anti⟩ := (mem_antichainsIn (b2TreePoset M hTM hT)).mp hA₁Ant
    have hA₁Good : GoodAnti r A₁ := by
      refine ⟨(TransitiveModel.mem_powersetIn hTM).mpr
          ⟨hA₁M, fun s hs => ZFSet.sep_subset (hA₁Sub hs)⟩,
        fun s hs => (ZFSet.mem_sep.mp (hA₁Sub hs)).2,
        fun s hs t ht hne hst => hA₁Anti.2 s hs t ht hne
          ((b2TreePoset_compat_iff hTM hT (ZFSet.sep_subset (hA₁Sub hs))
            (ZFSet.sep_subset (hA₁Sub ht))).mpr (Or.inl hst)),
        fun x hxT => ?_⟩
      obtain ⟨s, hsT, hxs, r', hr'P, hr'r, y, hyT, hys, hr'F⟩ := hDenseE r hrP hrp₀ x hxT
      have hsEr : s ∈ Er := ZFSet.mem_sep.mpr ⟨hsT, r', hr'P, hr'P, hr'r, y, hyT, hys, hr'F⟩
      obtain ⟨a, haA₁, hComp⟩ := hA₁Max s hsEr
      have haT := ZFSet.sep_subset (hA₁Sub haA₁)
      rcases (b2TreePoset_compat_iff hTM hT hsT haT).mp hComp with hsa | has
      · exact ⟨a, haA₁, Or.inl (fun z hz => hsa (hxs hz))⟩
      · exact ⟨a, haA₁, (b2TreePoset_compat_iff hTM hT hxT haT).mp
          ⟨s, hsT, (b2TreePoset_le_iff hTM hT).mpr ⟨hsT, hxT, hxs⟩,
            (b2TreePoset_le_iff hTM hT).mpr ⟨hsT, haT, has⟩⟩⟩
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ γPT, γ = ξ.rank ∧ ∃ A ∈ TransitiveModel.powersetIn M T,
          ZFSet.pair ξ A ∈ ePT ∧ GoodAnti r A }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hξA₁⟩ := hePTBij.2.2 A₁ hA₁Good.1
      exact ⟨ξ.rank, ξ, hξ, rfl, A₁, hA₁Good.1, hξA₁, hA₁Good⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, A₀, hA₀P, hξ₀A₀, hA₀G⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin₀ : ∀ η ∈ ξ₀, ∀ A' ∈ TransitiveModel.powersetIn M T,
        ZFSet.pair η A' ∈ ePT → ¬ GoodAnti r A' := fun η hη A' hA'P hηA' hG' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hγPTOrd.isTransitive _ hξ₀ hη, rfl, A', hA'P, hηA', hG'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hBest₀ : IsBestAnti r A₀ := ⟨ξ₀, hξ₀, hξ₀A₀, hA₀G, hMin₀⟩
    have hA₀M := ((TransitiveModel.mem_powersetIn hTM).mp hA₀P).1
    have hA₀SubT := ((TransitiveModel.mem_powersetIn hTM).mp hA₀P).2
    refine ⟨A₀, hA₀P, hBest₀, fun A' hA'P ⟨ξ', hξ', hξ'A', hG', hMin'⟩ => ?_,
      hT.2.2.2.2.2 A₀ hA₀M hA₀SubT hA₀G.2.2.1, fun s hsA₀ => hExBestNext r s (hA₀G.2.1 s hsA₀)⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγPTOrd.mem hξ') (hγPTOrd.mem hξ₀) with hlt | rfl | hgt
    · exact (hMin₀ ξ' hlt A' hA'P hξ'A' hG').elim
    · exact (isFunction_of_isFunc hePTBij.1.1).2 ξ' A' A₀ hξ'A' hξ₀A₀
    · exact (hMin' ξ₀ hgt A₀ hA₀P hξ₀A₀ hA₀G).elim
  -- Run the countable closure to get `R` and level `α ∈ ω₁^M`, then descend along `T_α`.
  obtain ⟨R, hRM, hRSub, hpR, hRLe, hRClosed, α, hα1, hαAbove⟩ :=
    b2_souslin_countable_closure poset hTM hT hpP hpp₀ hAntiDef hNextDef hAntiSpec hNextSpec
  obtain ⟨q, hqP, hqp, hqSpec⟩ := b2_souslin_chain_bound poset hClosed hTM hT hRM hRSub hpR hα1
    hAntiDef hNextDef hRClosed hαAbove
    (fun r hrR => by
      obtain ⟨A, hAP, hBest, _, _, hExNext⟩ := hAntiSpec r (hRSub hrR) (hRLe r hrR)
      have ⟨_, _, _, hG, _⟩ := hBest
      exact ⟨A, hAP, hBest, hG.2.2.2, hExNext⟩)
    (fun _ _ _ ⟨_, _, _, hG, _⟩ => ⟨hG.2.1, hG.2.2⟩)
  exact ⟨q, hqP, hqp, α, hα1, hqSpec⟩

private theorem b2_extend_tree_antichain_mg (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {T A : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hAMG : A ∈ (M.extend poset hG).carrier) (hASub : A ⊆ T)
    (hAAnti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) :
    ∃ A' ∈ (M.extend poset hG).carrier, A ⊆ A' ∧ A' ⊆ T ∧
      (∀ s ∈ A', ∀ t ∈ A', s ≠ t → ¬ (s ⊆ t)) ∧
      (∀ x ∈ T, ∃ y ∈ A', x ⊆ y ∨ y ⊆ x) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hTMG : T ∈ MG := subset_genericExtension poset hG.one_mem hTM
  have h0T : (∅ : ZFSet.{u}) ∈ T := b2_empty_mem_souslinTree (M := M.carrier) hT
  let tpMG : ForcingPoset MG :=
    { P := T,
      le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T),
      one := ∅, P_mem := hTMG,
      le_mem := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTransMG hTMG (Delta0Pred.bex_const hTransMG hTMG
          ((Delta0Pred.isPair hTransMG hNeMG 1 0 2).and
            (Delta0Pred.subset hTransMG hNeMG 0 1)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hTMG hTMG),
      one_mem := TransitiveModel.empty_mem MG, one_mem_P := h0T, le_subset := ZFSet.sep_subset,
      le_refl := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl, fun _ h => h⟩,
      le_trans := fun s t u h1 h2 => by
        obtain ⟨_, _, hs, _, _, he1, hsub1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
        obtain ⟨_, _, _, _, hu, he2, hsub2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hu⟩, s, hs, u, hu, rfl,
          fun z hz => hsub1 (hsub2 hz)⟩,
      le_one := fun s hs => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0T⟩, s, hs, ∅, h0T, rfl, ZFSet.empty_subset s⟩ }
  have hCompIff : ∀ s ∈ T, ∀ t ∈ T, tpMG.Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
    intro s hs t ht
    have hT_M := hT
    have : TransitiveModel M.carrier := M.model
    rw [← b2TreePoset_compat_iff hTM hT_M hs ht]
    constructor
    · rintro ⟨r, hr, h1, h2⟩
      dsimp only [ForcingPoset.Le, tpMG] at h1 h2
      obtain ⟨_, _, _, _, _, he1, hs1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨_, _, _, _, _, he2, hs2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      exact ⟨r, hr, (b2TreePoset_le_iff hTM hT_M).mpr ⟨hr, hs, hs1⟩,
        (b2TreePoset_le_iff hTM hT_M).mpr ⟨hr, ht, hs2⟩⟩
    · rintro ⟨r, hr, h1, h2⟩
      have h1' : tpMG.Le r s := by
        dsimp only [ForcingPoset.Le, tpMG]
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hs⟩, r, hr, s, hs, rfl,
          ((b2TreePoset_le_iff hTM hT_M).mp h1).2.2⟩
      have h2' : tpMG.Le r t := by
        dsimp only [ForcingPoset.Le, tpMG]
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩, r, hr, t, ht, rfl,
          ((b2TreePoset_le_iff hTM hT_M).mp h2).2.2⟩
      exact ⟨r, hr, h1', h2'⟩
  let U := ZFSet.sep (fun s => ∀ a ∈ A, ¬ (a ⊆ s) ∧ ¬ (s ⊆ a)) T
  have hUMG : U ∈ MG := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.ball_const hTransMG hAMG
      ((Delta0Pred.subset hTransMG hNeMG 0 1).not.and
        (Delta0Pred.subset hTransMG hNeMG 1 0).not)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hTMG
  obtain ⟨B, hBAnt, hBSubU, hBMax⟩ := exists_max_antichain_in_subset tpMG hUMG ZFSet.sep_subset
  obtain ⟨hBMG, hBAnti⟩ := (mem_antichainsIn tpMG).mp hBAnt
  refine ⟨A ∪ B, TransitiveModel.union_mem hAMG hBMG,
    fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
    fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hASub h)
      (fun h => ZFSet.sep_subset (hBSubU h)),
    fun s hs t ht hne hst => ?_, fun x hxT => ?_⟩
  · rcases ZFSet.mem_union.mp hs with hsA | hsB <;> rcases ZFSet.mem_union.mp ht with htA | htB
    · exact hAAnti s hsA t htA hne hst
    · exact ((ZFSet.mem_sep.mp (hBSubU htB)).2 s hsA).1 hst
    · exact ((ZFSet.mem_sep.mp (hBSubU hsB)).2 t htA).2 hst
    · exact hBAnti.2 s hsB t htB hne ((hCompIff s (ZFSet.sep_subset (hBSubU hsB)) t
        (ZFSet.sep_subset (hBSubU htB))).mpr (Or.inl hst))
  · by_cases hEx : ∃ a ∈ A, x ⊆ a ∨ a ⊆ x
    · obtain ⟨a, haA, hC⟩ := hEx; exact ⟨a, ZFSet.mem_union.mpr (Or.inl haA), hC⟩
    · push Not at hEx
      have hxU : x ∈ U := ZFSet.mem_sep.mpr ⟨hxT, fun a haA => ⟨(hEx a haA).2, (hEx a haA).1⟩⟩
      obtain ⟨b, hbB, hComp⟩ := hBMax x hxU
      exact ⟨b, ZFSet.mem_union.mpr (Or.inr hbB),
        (hCompIff x hxT b (ZFSet.sep_subset (hBSubU hbB))).mp hComp⟩

/-- **Kunen's Preservation Theorem**: every countably closed forcing poset preserves every normal
binary Souslin tree `T ∈ M`. -/
theorem countablyClosed_preserves_souslin_tree (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {T : ZFSet.{u}} (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend poset hG).carrier T := by
  let MG := (M.extend poset hG).carrier
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  refine ⟨by rw [h1Eq]; exact hT.1, hT.2.1, hT.2.2.1, hT.2.2.2.1, by rw [h1Eq]; exact hT.2.2.2.2.1,
    fun A hAMG hASub hAAnti => ?_⟩
  obtain ⟨A', hA'MG, hAA', hA'Sub, hA'Anti, hA'Max⟩ :=
    b2_extend_tree_antichain_mg M poset hG hTM hT hAMG hASub hAAnti
  obtain ⟨τ, hτM, hτName, rfl⟩ := hA'MG
  -- Express maximality of `val H τ` as a `ZFFormula` and apply `truth_lemma`.
  let φMax : ZFFormula :=
    (ZFFormula.subset 1 0).and
      ((ZFFormula.ball 1 (ZFFormula.ball 2
        ((ZFFormula.not (.eq 1 0)).imp (.not (ZFFormula.subset 1 0))))).and
       (ZFFormula.ball 0 (ZFFormula.bex 2
        ((ZFFormula.subset 1 0).or (ZFFormula.subset 0 1)))))
  let ρMax : ℕ → ZFSet.{u} := envCons (check poset.one T) (envCons τ (fun _ => ∅))
  have hρM : ∀ i, ρMax i ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact fun
      | 0 => check_mem poset.one_mem hTM
      | 1 => hτM
      | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρMax i) := fun
    | 0 => isName_check poset.one_mem_P T | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealMax : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φMax (val H ∘ ρMax) ↔
        val H τ ⊆ T ∧ (∀ s ∈ val H τ, ∀ t ∈ val H τ, s ≠ t → ¬ (s ⊆ t)) ∧
        (∀ x ∈ T, ∃ y ∈ val H τ, x ⊆ y ∨ y ⊆ x)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hTH : T ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem hTM
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φMax]
    rw [realize_and, realize_and, ZFFormula.realize_subset hTransH (by simpa [ρMax] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρMax] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρMax, val_check hH.one_mem] using hTH)]
    simp only [Function.comp_apply, ρMax, envCons_zero, envCons_succ, val_check hH.one_mem]
    refine and_congr Iff.rfl (and_congr (forall_congr' fun s => imp_congr_right fun hs => ?_)
      (forall_congr' fun x => imp_congr_right fun hx => ?_))
    · rw [realize_ball_of_transitive hTransH (by simpa using hτH)]
      refine forall_congr' fun t => imp_congr_right fun ht => ?_
      rw [realize_imp, realize_not, realize_eq, realize_not,
        ZFFormula.realize_subset hTransH (by simpa using hTransH hτH hs)]
      simp only [envCons_zero, envCons_succ]
    · rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
      refine exists_congr fun y => and_congr_right fun hy => ?_
      rw [realize_or, ZFFormula.realize_subset hTransH (by simpa using hTransH hTH hx),
        ZFFormula.realize_subset hTransH (hTransH hτH hy)]
      simp only [envCons_zero, envCons_succ]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φMax hρM hρN).mp
    ((hRealMax G hG).mpr ⟨hA'Sub, hA'Anti, hA'Max⟩)
  -- Apply `b2_countablyClosed_souslin_dense_step` and `hG.meets_definable_denseBelow`.
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hFM := b2_definable2_forcesCheckMem poset hτM
  let Q (q : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph1In M.carrier, ∀ t ∈ T, dom t = α →
      ∃ y ∈ T, y ⊆ t ∧ ForcesMem poset q (check poset.one y) τ
  have hQDef : Definable1 M.carrier Q :=
    (DefinablePred.bex_const hTrans aleph1In_mem
      (DefinablePred.ball_const hTrans hTM
        ((Delta0Pred.isDom hTrans hNe 0 1).toDefinable.imp
          (DefinablePred.bex_const hTrans hTM
            ((Delta0Pred.subset hTrans hNe 0 1).toDefinable.and
              (hFM.reindex (fun | 0 => 3 | 1 => 0 | n => n))))))).of_iff fun _ _ => by
      simp only [Q, Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
  have hDenseE : ∀ r ∈ poset.P, poset.Le r p₀ → ∀ x ∈ T,
      ∃ s ∈ T, x ⊆ s ∧ ∃ r' ∈ poset.P, poset.Le r' r ∧
        ∃ y ∈ T, y ⊆ s ∧ ForcesMem poset r' (check poset.one y) τ := by
    intro r hrP hrp₀ x hxT
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H := hH.upward hrH (hG.subset hp₀G) hrp₀
    obtain ⟨hHSub, _, hHMax⟩ :=
      (hRealMax H hH).mp ((truth_lemma hH φMax hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨y, hyH, hxy⟩ := hHMax x hxT
    have hyT := hHSub hyH
    obtain ⟨r₁, hr₁H, hr₁F⟩ := (truth_mem hH (check_mem poset.one_mem (hTrans hTM hyT)) hτM
      (isName_check poset.one_mem_P y) hτName).mp (by rwa [val_check hH.one_mem])
    obtain ⟨r', hr'H, hr'r, hr'r₁⟩ := hH.directed hrH hr₁H
    have hr'F := ForcesMem.mono hr₁F hr'r₁
    rcases hxy with hsub | hsub
    · exact ⟨y, hyT, hsub, r', hH.subset hr'H, hr'r, y, hyT, fun _ h => h, hr'F⟩
    · exact ⟨x, hxT, fun _ h => h, r', hH.subset hr'H, hr'r, y, hyT, hsub, hr'F⟩
  have hQDense : ∀ p ∈ poset.P, poset.Le p p₀ → ∃ q ∈ poset.P, poset.Le q p ∧ Q q :=
    fun p hpP hpp₀ =>
      b2_countablyClosed_souslin_dense_step poset hClosed hTM hT hτM hpP hpp₀ hDenseE
  obtain ⟨q, hqG, ⟨α, hα1, hqSpec⟩, _⟩ := hG.meets_definable_denseBelow hp₀G hQDef hQDense
  -- Every `x ∈ val G τ` has `dom x ∈ insert α α ∈ ω₁^M`!
  have hαSucc1 : insert α α ∈ aleph1In M.carrier := isLimitOrdinal_aleph1In.2.2 α hα1
  obtain ⟨_, _, _, hBM, hBCnt⟩ := b2_souslin_level_and_below hTM hT hαSucc1
  have hA'SubB : val G τ ⊆ ZFSet.sep (fun t => dom t ∈ insert α α) T := by
    intro x hxG
    have hxT := hA'Sub hxG
    refine ZFSet.mem_sep.mpr ⟨hxT, ?_⟩
    obtain ⟨β, hβ1, hxF⟩ := hT.1 x hxT
    have hDomEq : dom x = β := dom_eq_of_isFunc hxF
    rw [hDomEq, ZFSet.mem_insert_iff]
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
        (isOrdinal_aleph1In.mem hα1) with hlt | rfl | hgt
    · exact Or.inr hlt
    · exact Or.inl rfl
    · exfalso
      have hαDom : α ∈ dom x := hDomEq.symm ▸ hgt
      let t := ZFSet.sep (fun p => ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) x
      have htT : t ∈ T := hT.2.2.1 x hxT α hαDom
      have htSubx : t ⊆ x := ZFSet.sep_subset
      have htDom : dom t = α := by
        ext γ; rw [mem_dom]; constructor
        · rintro ⟨b, hgb⟩
          obtain ⟨_, γ', hγ', _, _, hEq⟩ := ZFSet.mem_sep.mp hgb
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hγ'
        · intro hγα
          obtain ⟨b, hgb, _⟩ := hxF.2 γ ((isOrdinal_aleph1In.mem hβ1).isTransitive _ hgt hγα)
          exact ⟨b, ZFSet.mem_sep.mpr ⟨hgb, γ, hγα, b, (ZFSet.pair_mem_prod.mp (hxF.1 hgb)).2, rfl⟩⟩
      obtain ⟨y, hyT, hyt, hyF⟩ := hqSpec t htT htDom
      have hyG : y ∈ val G τ := by
        have hm := (truth_mem hG (check_mem poset.one_mem (hTrans hTM hyT)) hτM
          (isName_check poset.one_mem_P y) hτName).mpr ⟨q, hqG, hyF⟩
        rwa [val_check hG.one_mem] at hm
      have hyx : y ⊆ x := fun z hz => htSubx (hyt hz)
      have hyNe : y ≠ x := fun hEq => by
        subst hEq
        have hSub : dom y ⊆ dom t := fun z hz =>
          let ⟨w, hzw⟩ := mem_dom.mp hz; mem_dom.mpr ⟨w, hyt hzw⟩
        have hαDomT : α ∈ dom t := hSub hαDom
        rw [htDom] at hαDomT
        exact ZFSet.mem_irrefl α hαDomT
      exact hA'Anti y hyG x hxG hyNe hyx
  have : TransitiveModel MG := (M.extend poset hG).model
  have hBCntMG : IsCountableIn MG (ZFSet.sep (fun t => dom t ∈ insert α α) T) :=
    let ⟨f, hfM, hfInj⟩ := hBCnt; ⟨f, subset_genericExtension poset hG.one_mem hfM, hfInj⟩
  exact isCountableIn_of_subset hAMG (subset_genericExtension poset hG.one_mem hBM)
    (fun z hz => hA'SubB (hAA' hz)) hBCntMG

end CountablyClosedForcing

/-! ### `Add(ω₁, κ)`, `ℵ₂`-cc, Cardinal Preservation, and Adding `κ` Subsets of `ω₁` -/

section AddOmega1AndAleph2CC

section AddOmega1Defs

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The countably closed forcing poset `Add(ω₁, κ)` of countable partial functions
`κ × ω₁^M ⇀ 2` inside `M`, ordered by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def addOmega1Poset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M where
  P := cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
      ∃ q ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2))
      (cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2)))
  one := ∅
  P_mem := cntPartialFunsIn_mem (TransitiveModel.prod_mem hκM aleph1In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM := cntPartialFunsIn_mem (M := M) (TransitiveModel.prod_mem hκM aleph1In_mem)
      (hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
        ∃ q ∈ cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM (Delta0Pred.bex_const hTrans hPM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]; exact isCountableIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, _, hp', _, _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, _, _, _, hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈
        cntPartialFunsIn M (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := by
      rw [mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_addOmega1Poset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (addOmega1Poset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) ∧
        IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

theorem addOmega1Poset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (addOmega1Poset M κ hκM).Le p q ↔
      p ∈ (addOmega1Poset M κ hκM).P ∧ q ∈ (addOmega1Poset M κ hκM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (addOmega1Poset M κ hκM).le ↔ _
  dsimp only [addOmega1Poset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, _, _, _, _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-- Union of two agreeing conditions in `Add(ω₁, κ)` witnesses compatibility. -/
theorem addOmega1Poset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (addOmega1Poset M κ hκM).P) (hp₂ : p₂ ∈ (addOmega1Poset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (addOmega1Poset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Cnt⟩ := (mem_addOmega1Poset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Cnt⟩ := (mem_addOmega1Poset_P hκM).mp hp₂
  let r := p₁ ∪ p₂
  have hrM : r ∈ M := TransitiveModel.union_mem hp₁M hp₂M
  have hrSub : r ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := fun z hz =>
    (ZFSet.mem_union.mp hz).elim (fun h => hp₁Sub h) (fun h => hp₂Sub h)
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hDomEq : dom r = ZFSet.sUnion {dom p₁, dom p₂} := by
    ext x; simp only [r, mem_dom, ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_pair]
    constructor
    · rintro ⟨y, h1 | h2⟩
      · exact ⟨dom p₁, Or.inl rfl, mem_dom.mpr ⟨y, h1⟩⟩
      · exact ⟨dom p₂, Or.inr rfl, mem_dom.mpr ⟨y, h2⟩⟩
    · rintro ⟨d, rfl | rfl, hx⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx; exact ⟨y, Or.inl hy⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx; exact ⟨y, Or.inr hy⟩
  have hPairM := TransitiveModel.upair_mem (dom_mem hp₁M) (dom_mem hp₂M)
  have hrCnt : IsCountableIn M (dom r) := by
    rw [hDomEq]
    refine isCountableIn_sUnion_of_isCountableIn hPairM
      (isCountableIn_of_isFiniteIn hPairM (isFiniteIn_insert (dom_mem hp₁M)
        (TransitiveModel.singleton_mem (dom_mem hp₂M))
        (isFiniteIn_insert (dom_mem hp₂M) (TransitiveModel.empty_mem M) isFiniteIn_empty)))
      fun d hd => ?_
    rcases ZFSet.mem_pair.mp hd with rfl | rfl <;> assumption
  have hrP : r ∈ (addOmega1Poset M κ hκM).P :=
    (mem_addOmega1Poset_P hκM).mpr ⟨hrM, hrSub, hrFn, hrCnt⟩
  exact ⟨r, hrP,
    (addOmega1Poset_le_iff hκM).mpr ⟨hrP, hp₁, fun z hz => ZFSet.mem_union.mpr (Or.inl hz)⟩,
    (addOmega1Poset_le_iff hκM).mpr ⟨hrP, hp₂, fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩

/-- `Add(ω₁, κ)` is countably closed inside `M`. -/
theorem addOmega1Poset_isCountablyClosed {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    IsCountablyClosedIn M (addOmega1Poset M κ hκM) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro s hsM hsFunc hdesc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m; induction m with
    | zero =>
      intro n hn
      have h0 : n = 0 := by omega
      subst h0; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have hstep := ((addOmega1Poset_le_iff hκM).mp (hdesc m)).2.2
        exact fun x hx => hstep (ih n (Nat.lt_succ_iff.mp hlt) hx)
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (addOmega1Poset M κ hκM).P := fun p hp =>
    let ⟨_, hwp⟩ := mem_ran.mp hp; (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := fun z hz => by
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_addOmega1Poset_P hκM).mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_addOmega1Poset_P hκM).mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩)
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩)
      have hp₁eq : p₁ = apply s (zfNat.{u} n₁) := (apply_eq_of_mem hsFn hw₁).symm
      have hp₂eq : p₂ = apply s (zfNat.{u} n₂) := (apply_eq_of_mem hsFn hw₂).symm
      let m := max n₁ n₂
      have hmP := apply_mem_codomain hsFunc (zfNat_mem_omega m)
      exact ((mem_addOmega1Poset_P hκM).mp hmP).2.2.1.2 a b₁ b₂
        (hmono m n₁ (Nat.le_max_left n₁ n₂) (hp₁eq ▸ h1'))
        (hmono m n₂ (Nat.le_max_right n₁ n₂) (hp₂eq ▸ h2'))
  -- `dom q = ⋃_{d ∈ doms} d` where `doms = { dom p | p ∈ ran s }` is countable.
  let doms := ZFSet.sep (fun d => ∃ p ∈ ran s, d = dom p) (TransitiveModel.powersetIn M (dom q))
  have hDomsM : doms ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans (ran_mem hsM)
      (Delta0Pred.isDom hTrans hNe 0 1)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ])
    (TransitiveModel.powersetIn_mem (dom_mem hqM))
  have hRanCnt : IsCountableIn M (ran s) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hsM) hW
      ⟨s, hsM, ⟨fun z hz => by
        obtain ⟨n, hn, p, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hsFunc.2⟩,
        fun p hp => let ⟨n, hnp⟩ := mem_ran.mp hp
          ⟨n, (ZFSet.pair_mem_prod.mp (hsFunc.1 hnp)).1, hnp⟩⟩ isCountableIn_omega
  have hDomsCnt : IsCountableIn M doms := by
    let g := ZFSet.sep (fun pr => ∃ p ∈ ran s, ∃ d ∈ doms, pr = ZFSet.pair p d ∧ d = dom p)
      (ZFSet.prod (ran s) doms)
    have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans (ran_mem hsM) (Delta0Pred.bex_const hTrans hDomsM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.isDom hTrans hNe 1 0)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem (ran_mem hsM) hDomsM)
    refine isCountableIn_of_hasSurjectionIn hDomsM (ran_mem hsM)
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun d hd => ?_⟩ hRanCnt
    · have hdpM := dom_mem (hTrans (ran_mem hsM) hp)
      have hdpSub : dom p ⊆ dom q := fun x hx =>
        let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.mem_sUnion.mpr ⟨p, hp, hxy⟩⟩
      have hdpD : dom p ∈ doms := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn (dom_mem hqM)).mpr ⟨hdpM, hdpSub⟩, p, hp, rfl⟩
      refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdpD⟩,
        p, hp, dom p, hdpD, rfl, rfl⟩, fun d hd => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hDom⟩ := ZFSet.mem_sep.mp hd
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hDom
    · obtain ⟨_, p, hp, hEq⟩ := ZFSet.mem_sep.mp hd
      exact ⟨p, hp, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hd⟩, p, hp, d, hd, rfl, hEq⟩⟩
  have hDomSub : dom q ⊆ ZFSet.sUnion doms := fun x hx => by
    obtain ⟨y, hxy⟩ := mem_dom.mp hx
    obtain ⟨p, hp, hxyp⟩ := ZFSet.mem_sUnion.mp hxy
    have hdpM := dom_mem (hTrans (ran_mem hsM) hp)
    have hdpSub : dom p ⊆ dom q := fun x' hx' =>
      let ⟨y', hxy'⟩ := mem_dom.mp hx'; mem_dom.mpr ⟨y', ZFSet.mem_sUnion.mpr ⟨p, hp, hxy'⟩⟩
    exact ZFSet.mem_sUnion.mpr ⟨dom p, ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn (dom_mem hqM)).mpr ⟨hdpM, hdpSub⟩, p, hp, rfl⟩,
      mem_dom.mpr ⟨y, hxyp⟩⟩
  have hDomCnt : IsCountableIn M (dom q) :=
    isCountableIn_of_subset (dom_mem hqM) (TransitiveModel.sUnion_mem hDomsM) hDomSub
      (isCountableIn_sUnion_of_isCountableIn hDomsM hDomsCnt fun d hd => by
        obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hd
        exact ((mem_addOmega1Poset_P hκM).mp (hranP p hp)).2.2.2)
  have hqP : q ∈ (addOmega1Poset M κ hκM).P :=
    (mem_addOmega1Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hDomCnt⟩
  refine ⟨q, hqP, fun n => (addOmega1Poset_le_iff hκM).mpr
    ⟨hqP, apply_mem_codomain hsFunc (zfNat_mem_omega n), fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, pair_apply_mem hsFn (hsDom ▸ zfNat_mem_omega n)⟩, hz⟩⟩⟩

/-- A forcing poset `poset` in `M` has the **`ℵ₂`-chain condition (`ℵ₂`-cc)** if every antichain
`A ∈ M` of `poset` has size `≤ ℵ₁^M` (`HasInjectionIn M A (aleph1In M)`). -/
def HasAleph2CC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → HasInjectionIn M A (aleph1In M)

end AddOmega1Defs

/-! ### `ℵ₂`-cc Approximations and Preservation of Cardinals `≥ ℵ₂` -/

section Aleph2CCPreservation

private theorem b2_definable3_forcesPairMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hOp := definable3_opairName (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) := by
    have h := (hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
    exact h.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cx ∈ M, cx = check poset.one (ρ 1) ∧
      ∃ cy ∈ M, cy = check poset.one (ρ 2) ∧
      ∃ op ∈ M, op = opairName poset.one cx cy ∧ ForcesMem poset (ρ 0) op τ) :=
    (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (DefinablePred.ex ((hCk.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
        (DefinablePred.ex ((hOp.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
          (hFMτ.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, hF⟩ => by
      dsimp only at h1 h2 h3 hF ⊢; rw [← h1, ← h2, ← h3]; exact hF,
    fun hF => by
      have hcxM := check_mem poset.one_mem (hρ 1)
      have hcyM := check_mem poset.one_mem (hρ 2)
      exact ⟨_, hcxM, rfl, _, hcyM, rfl, _, opairName_mem poset.one_mem hcxM hcyM, rfl, hF⟩⟩

private theorem aleph2CC_approx_point (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset)
    {a b τ p₀ x : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀P : p₀ ∈ poset.P) (hx : x ∈ a)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅))))) :
    HasInjectionIn M.carrier
      (ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b)
      (aleph1In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hxM := hTrans ha hx
  have hp₀M := hTrans poset.P_mem hp₀P
  have hFPM := b2_definable3_forcesPairMem poset hτM
  let S := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hFPMx : Definable2 M.carrier (fun q y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
    ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hxM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hSM : S ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPMx)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) hb
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let MinQ (y q : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ q ∈ poset.P ∧ poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
      ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
        ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hMinQDef : Definable2 M.carrier MinQ :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const poset.P_mem 2).toDefinable.and
          ((((poset.delta0_le 3 0).spec hp₀M).toDefinable).and
            ((hFPMx.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.ball hTrans 0
                (DefinablePred.ball_const hTrans poset.P_mem
                  ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                    ((((poset.delta0_le 1 0).spec hp₀M).toDefinable).imp
                      (hFPMx.reindex (fun | 0 => 0 | 1 => 3 | n => n)).not))))))))).of_iff
      fun _ _ => by simp only [MinQ, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun pr => ∃ y ∈ S, ∃ q ∈ poset.P, pr = ZFSet.pair y q ∧ MinQ y q)
    (ZFSet.prod S poset.P)
  have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans poset.P_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hMinQDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hSM poset.P_mem)
  have hDisj : ∀ y₁ ∈ b, ∀ y₂ ∈ b, ∀ q₁ ∈ poset.P, ∀ q₂ ∈ poset.P,
      poset.Le q₁ p₀ → poset.Le q₂ p₀ →
      ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y₁)) τ →
      ForcesMem poset q₂ (opairName poset.one (check poset.one x) (check poset.one y₂)) τ →
      poset.Compat q₁ q₂ → y₁ = y₂ := by
    intro y₁ hy₁ y₂ hy₂ q₁ _ q₂ _ hq₁p₀ _ hF₁ hF₂ ⟨r, hrP, hrq₁, hrq₂⟩
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H := hH.upward hrH hp₀P (poset.le_trans hrq₁ hq₁p₀)
    have hq₁H := hH.upward hrH (hF₁.mem_P) hrq₁
    have hq₂H := hH.upward hrH (hF₂.mem_P) hrq₂
    let ρF := envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
    have hρM : ∀ i, ρF i ∈ M.carrier := fun
      | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
      | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
    have hρN : ∀ i, IsName poset.P (ρF i) := fun
      | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
      | 2 => hτName | _ + 3 => isName_empty poset.P
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hTransH := isTransitiveClass_genericExtension hTrans poset.P H
    rw [ZFFormula.realize_isFunc hTransH ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩
      ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρF, envCons_zero, envCons_succ, val_check hH.one_mem] at hRealH
    have hm₁ : ZFSet.pair x y₁ ∈ val H τ := by
      have hm := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
        (check_mem poset.one_mem (hTrans hb hy₁))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₁)) hτName).mpr ⟨q₁, hq₁H, hF₁⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
    have hm₂ : ZFSet.pair x y₂ ∈ val H τ := by
      have hm := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
        (check_mem poset.one_mem (hTrans hb hy₂))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₂)) hτName).mpr ⟨q₂, hq₂H, hF₂⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
    exact (isFunction_of_isFunc hRealH).2 x y₁ y₂ hm₁ hm₂
  have hgInj : IsInjection S (ran g) g := by
    refine ⟨⟨fun pr hpr => by
        obtain ⟨_, y, hyS, q, _, rfl, _⟩ := ZFSet.mem_sep.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hyS, mem_ran.mpr ⟨y, hpr⟩⟩,
      fun y hyS => ?_⟩, fun y₁ hy₁ y₂ hy₂ q _ h1 h2 => ?_⟩
    · obtain ⟨hyb, q₁, hq₁P, hq₁p₀, hq₁F⟩ := ZFSet.mem_sep.mp hyS
      let T : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ }
      have hTne : T.Nonempty := by
        obtain ⟨ξ, hξ, hξq₁⟩ := heSurj q₁ hq₁P
        exact ⟨ξ.rank, ξ, hξ, rfl, q₁, hq₁P, hξq₁, hq₁p₀, hq₁F⟩
      obtain ⟨ξ₀, hξ₀, hξ₀r, q₀, hq₀P, hξ₀q₀, hq₀p₀, hq₀F⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T hTne
      have hMin₀Spec : ∀ η ∈ ξ₀, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q'
            (opairName poset.one (check poset.one x) (check poset.one y)) τ :=
        fun η hη q' hq'P hηq' hq'p₀ hq'F =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
            ⟨η, hγOrd.isTransitive _ hξ₀ hη, rfl, q', hq'P, hηq', hq'p₀, hq'F⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
      have hMin₀ : MinQ y q₀ := ⟨ξ₀, hξ₀, hξ₀q₀, hq₀P, hq₀p₀, hq₀F, hMin₀Spec⟩
      refine ⟨q₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyS, hq₀P⟩, y, hyS, q₀, hq₀P, rfl,
        hMin₀⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, hq'P, hEq, ξ', hξ', hξ'q', _, hq'p₀, hq'F, hMin'⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ') (hγOrd.mem hξ₀) with hlt | rfl | hgt
      · exact (hMin₀Spec ξ' hlt q' hq'P hξ'q' hq'p₀ hq'F).elim
      · exact (isFunction_of_isFunc heFunc).2 ξ' q' q₀ hξ'q' hξ₀q₀
      · exact (hMin' ξ₀ hgt q₀ hq₀P hξ₀q₀ hq₀p₀ hq₀F).elim
    · obtain ⟨_, _, hy₁S, _, hqP, hEq1, _, _, _, _, hqp₀, hF₁, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, hy₂S, _, _, hEq2, _, _, _, _, _, hF₂, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      exact hDisj y₁ (ZFSet.sep_subset hy₁S) y₂ (ZFSet.sep_subset hy₂S) q hqP q hqP hqp₀ hqp₀
        hF₁ hF₂ ⟨q, hqP, poset.le_refl q hqP, poset.le_refl q hqP⟩
  have hRanAnti : poset.IsAntichain (ran g) := by
    refine ⟨fun q hq =>
        let ⟨y, hyq⟩ := mem_ran.mp hq; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hyq)).2,
      fun q₁ hq₁ q₂ hq₂ hne hComp => hne ?_⟩
    obtain ⟨y₁, hy₁q₁⟩ := mem_ran.mp hq₁
    obtain ⟨y₂, hy₂q₂⟩ := mem_ran.mp hq₂
    obtain ⟨_, _, hy₁S, _, hq₁P, hEq1, _, _, _, _, hq₁p₀, hF₁, _⟩ := ZFSet.mem_sep.mp hy₁q₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, hy₂S, _, hq₂P, hEq2, _, _, _, _, hq₂p₀, hF₂, _⟩ := ZFSet.mem_sep.mp hy₂q₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    have hyEq : y₁ = y₂ := hDisj y₁ (ZFSet.sep_subset hy₁S) y₂ (ZFSet.sep_subset hy₂S)
      q₁ hq₁P q₂ hq₂P hq₁p₀ hq₂p₀ hF₁ hF₂ hComp
    subst hyEq
    exact (isFunction_of_isFunc hgInj.1).2 y₁ q₁ q₂ hy₁q₁ hy₂q₂
  exact hasInjectionIn_trans hSM (ran_mem hgM) aleph1In_mem ⟨g, hgM, hgInj⟩
    (hcc (ran g) (ran_mem hgM) hRanAnti)

private theorem aleph2CC_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ (M.extend poset hG).carrier) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ HasInjectionIn M.carrier (apply F x) (aleph1In M.carrier)) ∧
      (∀ x ∈ a, apply f x ∈ apply F x) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G)
      (ZFFormula.isFunc 0 1 2) (val G ∘ ρFunc) := by
    have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
    rw [ZFFormula.realize_isFunc hTransMG ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩
      ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  let R (x y : ZFSet.{u}) : Prop := ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hFPM := b2_definable3_forcesPairMem poset hτM
  have hRDef : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPM)).of_iff fun _ _ => by
      simp only [R, envCons_zero, envCons_succ]
  let Approx : ZFSet.{u} → ZFSet.{u} := fun x => ZFSet.sep (R x) b
  have hApproxMem : ∀ x ∈ a, Approx x ∈ M.carrier := fun x hx =>
    TransitiveModel.sep_mem_of_definable
      ((hRDef.spec (hTrans ha hx)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hb
  have hApproxDef : Definable2 M.carrier (fun x S => S = Approx x) := by
    have h1 : DefinablePred M.carrier (fun ρ =>
        (∀ y ∈ ρ 1, y ∈ b ∧ R (ρ 0) y) ∧ (∀ y ∈ b, R (ρ 0) y → y ∈ ρ 1)) :=
      (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const hb 0).toDefinable.and
        (hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).and
        (DefinablePred.ball_const hTrans hb
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
            (Delta0Pred.mem hNe 0 2).toDefinable))
    refine h1.of_iff fun ρ _ => ⟨fun ⟨hf, hb'⟩ => by
        ext y; rw [ZFSet.mem_sep]; exact ⟨hf y, fun ⟨hyb, hR⟩ => hb' y hyb hR⟩,
      fun heq => by
        rw [heq]; exact ⟨fun y hy => ZFSet.mem_sep.mp hy,
          fun y hyb hR => ZFSet.mem_sep.mpr ⟨hyb, hR⟩⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem ha hApproxMem hApproxDef
  refine ⟨F, hFM, hFFn, hFdom, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hFapp x hx]
    exact ⟨ZFSet.sep_subset, aleph2CC_approx_point M poset hcc ha hb hτM hτName hp₀P hx hp₀F⟩
  · rw [hFapp x hx]
    have hyb : apply (val G τ) x ∈ b := apply_mem_codomain hfFunc hx
    have hpair : ZFSet.pair x (apply (val G τ) x) ∈ val G τ :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hx)
    have hval : val G (opairName poset.one (check poset.one x)
        (check poset.one (apply (val G τ) x))) ∈ val G τ := by
      rwa [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem]
    obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans ha hx))
        (check_mem poset.one_mem (hTrans hb hyb))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
        (isName_check poset.one_mem_P (apply (val G τ) x))) hτName).mp hval
    obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
    exact ZFSet.mem_sep.mpr ⟨hyb, q, hG.subset hqG, hqp₀, ForcesMem.mono hq₁F hqq₁⟩

/-- Indexed union of `μ`-many sets of size `≤ ℵ₁` injects into `μ × ω₁` inside `M`. -/
private theorem hasInjectionIn_sUnion_of_indexed_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {I F : ZFSet.{u}} (hIM : I ∈ M) (hFM : F ∈ M) (hFFn : IsFunction F) (hFdom : dom F = I)
    (hEach : ∀ i ∈ I, HasInjectionIn M (apply F i) (aleph1In M)) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) (ZFSet.prod I (aleph1In M)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  let AllInjs := TransitiveModel.powersetIn M (ZFSet.prod U (aleph1In M))
  have hAIM : AllInjs ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM h1M)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAIM
  obtain ⟨γI, hγIM, hγIOrd, eI, heIM, heIFunc, heISurj⟩ := TransitiveModel.choice hIM
  -- For each `i ∈ I`, let `BestInj i f` pick the `e`-least injection `apply F i ↪ ω₁`.
  let IsInjAt (i f : ZFSet.{u}) : Prop :=
    ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ IsInjection S (aleph1In M) f
  have hIsInjDef : Definable2 M IsInjAt := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=i, 1=f, 2=F, 3=ω₁`
        ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 0) S ∈ ρ 2 ∧
          (∀ z ∈ ρ 1, ∃ a ∈ S, ∃ b ∈ ρ 3, z = ZFSet.pair a b) ∧
          (∀ a ∈ S, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 1 ∧
            ∀ b' ∈ ρ 3, ZFSet.pair a b' ∈ ρ 1 → b' = b) ∧
          (∀ a₁ ∈ S, ∀ a₂ ∈ S, ∀ b ∈ ρ 3,
            ZFSet.pair a₁ b ∈ ρ 1 → ZFSet.pair a₂ b ∈ ρ 1 → a₁ = a₂)) :=
      PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
        ((PureDelta0.ball 2 (PureDelta0.bex 1 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.eq 0 1)))))).and
        (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.ball 6
          ((PureDelta0.pair_mem 2 0 5).imp
            ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.eq 2 1)))))))))
    have hD2 := hRaw.toDefinable2 (M := M) [F, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine hD2.of_iff fun ρ _ => ?_
    simp only [IsInjAt, IsInjection, ZFSet.IsFunc, envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun S => and_congr_right fun _ => and_congr_right fun _ => ?_
    have hSubIff : (∀ z ∈ ρ 1, ∃ a ∈ S, ∃ b ∈ aleph1In M, z = ZFSet.pair a b) ↔
        ρ 1 ⊆ ZFSet.prod S (aleph1In M) :=
      ⟨fun h z hz => ZFSet.mem_prod.mpr (h z hz), fun h z hz => ZFSet.mem_prod.mp (h hz)⟩
    constructor
    · rintro ⟨hSub, hTot, hInj⟩
      have hSub' := hSubIff.mp hSub
      refine ⟨⟨hSub', fun a ha => ?_⟩, hInj⟩
      obtain ⟨b, _, hab, hu⟩ := hTot a ha
      exact ⟨b, hab, fun b' hab' => hu b' (ZFSet.pair_mem_prod.mp (hSub' hab')).2 hab'⟩
    · rintro ⟨⟨hSub', hTot⟩, hInj⟩
      refine ⟨hSubIff.mpr hSub', fun a ha => ?_, hInj⟩
      obtain ⟨b, hab, hu⟩ := hTot a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (hSub' hab)).2, hab, fun b' _ hab' => hu b' hab'⟩
  let BestInj (i f : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ f ∈ e ∧ f ∈ AllInjs ∧ IsInjAt i f ∧
      ∀ η ∈ ξ, ∀ f' ∈ AllInjs, ZFSet.pair η f' ∈ e → ¬ IsInjAt i f'
  have hBestInjDef : Definable2 M BestInj :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const hAIM 2).toDefinable.and
          ((hIsInjDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (DefinablePred.ball hTrans 0
              (DefinablePred.ball_const hTrans hAIM
                ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                  (hIsInjDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not))))))).of_iff
      fun _ _ => by simp only [BestInj, Function.comp_apply, envCons_zero, envCons_succ]
  -- For each `x ∈ U`, pick the `eI`-least `i ∈ I` with `x ∈ apply F i`, then pair `(i, f_i(x))`.
  let FirstI (x i : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γI, ZFSet.pair ξ i ∈ eI ∧ i ∈ I ∧ (∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S) ∧
      ∀ η ∈ ξ, ∀ i' ∈ I, ZFSet.pair η i' ∈ eI → ¬ ∃ S ∈ ran F, ZFSet.pair i' S ∈ F ∧ x ∈ S
  have hFirstIDef : Definable2 M FirstI := by
    have hHit : Definable2 M (fun x i => ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S) :=
      (Delta0Pred.bex_const hTrans (ran_mem hFM)
        ((Delta0Pred.pair_mem_const hTrans hNe hFM 2 0).and
          (Delta0Pred.mem hNe 1 0))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact (DefinablePred.bex_const hTrans hγIM
      ((Delta0Pred.pair_mem_const hTrans hNe heIM 0 2).toDefinable.and
        ((Delta0Pred.mem_const hIM 2).toDefinable.and
          ((hHit.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (DefinablePred.ball hTrans 0
              (DefinablePred.ball_const hTrans hIM
                ((Delta0Pred.pair_mem_const hTrans hNe heIM 1 0).toDefinable.imp
                  (hHit.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not))))))).of_iff fun _ _ => by
      simp only [FirstI, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun pr => ∃ x ∈ U, ∃ i ∈ I, ∃ β ∈ aleph1In M,
    pr = ZFSet.pair x (ZFSet.pair i β) ∧ FirstI x i ∧
      ∃ f ∈ AllInjs, BestInj i f ∧ ZFSet.pair x β ∈ f) (ZFSet.prod U (ZFSet.prod I (aleph1In M)))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun pr => ∃ x ∈ U, ∃ i ∈ I, ∃ β ∈ aleph1In M,
        (∃ u ∈ ZFSet.prod I (aleph1In M), pr = ZFSet.pair x u ∧ u = ZFSet.pair i β) ∧
        FirstI x i ∧ ∃ f ∈ AllInjs, BestInj i f ∧ ZFSet.pair x β ∈ f) :=
      (DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans hIM
        (DefinablePred.bex_const hTrans h1M
          ((DefinablePred.bex_const hTrans (TransitiveModel.prod_mem hIM h1M)
            ((Delta0Pred.isPair hTrans hNe 3 0 4).and
              (Delta0Pred.isPair hTrans hNe 2 1 0)).toDefinable).and
            ((hFirstIDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.bex_const hTrans hAIM
                ((hBestInjDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                  (Delta0Pred.pair_mem hTrans hNe 3 1 0).toDefinable))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem hIM h1M))
    refine exists_congr fun x => and_congr_right fun _ => exists_congr fun i =>
      and_congr_right fun hi => exists_congr fun β => and_congr_right fun hβ =>
      and_congr ⟨fun ⟨u, _, h1, h2⟩ => h2 ▸ h1,
        fun h => ⟨ZFSet.pair i β, ZFSet.pair_mem_prod.mpr ⟨hi, hβ⟩, h, rfl⟩⟩ Iff.rfl
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hxU => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
  · -- Existence & uniqueness of `(i₀, β₀)` for `x ∈ U`.
    obtain ⟨S₁, hS₁Ran, hxS₁⟩ := ZFSet.mem_sUnion.mp hxU
    obtain ⟨i₁, hi₁S₁⟩ := mem_ran.mp hS₁Ran
    have hi₁I : i₁ ∈ I := hFdom ▸ mem_dom.mpr ⟨S₁, hi₁S₁⟩
    let TI : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γI, α = ξ.rank ∧ ∃ i ∈ I, ZFSet.pair ξ i ∈ eI ∧
          ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S }
    have hTIne : TI.Nonempty := by
      obtain ⟨ξ, hξ, hξi₁⟩ := heISurj i₁ hi₁I
      exact ⟨ξ.rank, ξ, hξ, rfl, i₁, hi₁I, hξi₁, S₁, hS₁Ran, hi₁S₁, hxS₁⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, i₀, hi₀I, hξ₀i₀, S₀, hS₀Ran, hi₀S₀, hxS₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) TI hTIne
    have hFirstMin₀ : ∀ η ∈ ξ₀, ∀ i' ∈ I, ZFSet.pair η i' ∈ eI →
        ¬ ∃ S ∈ ran F, ZFSet.pair i' S ∈ F ∧ x ∈ S :=
      fun η hη i' hi'I hηi' hHit' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) TI
        ⟨η, hγIOrd.isTransitive _ hξ₀ hη, rfl, i', hi'I, hηi', hHit'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hFirst₀ : FirstI x i₀ := ⟨ξ₀, hξ₀, hξ₀i₀, hi₀I, ⟨S₀, hS₀Ran, hi₀S₀, hxS₀⟩, hFirstMin₀⟩
    have hS₀Eq : S₀ = apply F i₀ := (apply_eq_of_mem hFFn hi₀S₀).symm
    obtain ⟨f₁, hf₁M, hf₁Inj⟩ := hEach i₀ hi₀I
    have hf₁All : f₁ ∈ AllInjs := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem hUM h1M)).mpr ⟨hf₁M, fun z hz => by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₁Inj.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨S₀, hS₀Ran, hS₀Eq ▸ ha⟩, hb⟩⟩
    let TF : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ f ∈ AllInjs, ZFSet.pair ξ f ∈ e ∧ IsInjAt i₀ f }
    have hTFne : TF.Nonempty := by
      obtain ⟨ξ, hξ, hξf₁⟩ := heSurj f₁ hf₁All
      exact ⟨ξ.rank, ξ, hξ, rfl, f₁, hf₁All, hξf₁, S₀, hS₀Ran, hi₀S₀, hS₀Eq ▸ hf₁Inj⟩
    obtain ⟨ζ₀, hζ₀, hζ₀r, f₀, hf₀All, hζ₀f₀, hInj₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) TF hTFne
    have hBestMin₀ : ∀ η ∈ ζ₀, ∀ f' ∈ AllInjs, ZFSet.pair η f' ∈ e → ¬ IsInjAt i₀ f' :=
      fun η hη f' hf'All hηf' hI' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) TF
        ⟨η, hγOrd.isTransitive _ hζ₀ hη, rfl, f', hf'All, hηf', hI'⟩
        (hζ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hBest₀ : BestInj i₀ f₀ := ⟨ζ₀, hζ₀, hζ₀f₀, hf₀All, hInj₀, hBestMin₀⟩
    obtain ⟨S₀', _, hi₀S₀', hf₀Inj⟩ := hInj₀
    have hS₀'Eq : S₀' = S₀ := hFFn.2 i₀ S₀' S₀ hi₀S₀' hi₀S₀
    subst hS₀'Eq
    obtain ⟨β₀, hxβ₀, _⟩ := hf₀Inj.1.2 x hxS₀
    have hβ₀1 : β₀ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hf₀Inj.1.1 hxβ₀)).2
    refine ⟨ZFSet.pair i₀ β₀, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxU, ZFSet.pair_mem_prod.mpr ⟨hi₀I, hβ₀1⟩⟩,
        x, hxU, i₀, hi₀I, β₀, hβ₀1, rfl, hFirst₀, f₀, hf₀All, hBest₀, hxβ₀⟩, fun y hy => ?_⟩
    obtain ⟨_, _, _, i', hi'I, β', hβ'1, hEq, ⟨ξ', hξ', hξ'i', _, hHit', hMinI'⟩,
      f', hf'All, ⟨ζ', hζ', hζ'f', _, hInj', hMinF'⟩, hxβ'⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hiEq : i' = i₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγIOrd.mem hξ') (hγIOrd.mem hξ₀) with hlt | rfl | hgt
      · exact (hFirstMin₀ ξ' hlt i' hi'I hξ'i' hHit').elim
      · exact (isFunction_of_isFunc heIFunc).2 ξ' i' i₀ hξ'i' hξ₀i₀
      · exact (hMinI' ξ₀ hgt i₀ hi₀I hξ₀i₀ ⟨S₀', hS₀Ran, hi₀S₀, hxS₀⟩).elim
    subst hiEq
    have hfEq : f' = f₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hζ') (hγOrd.mem hζ₀) with hlt | rfl | hgt
      · exact (hBestMin₀ ζ' hlt f' hf'All hζ'f' hInj').elim
      · exact (isFunction_of_isFunc heFunc).2 ζ' f' f₀ hζ'f' hζ₀f₀
      · exact (hMinF' ζ₀ hgt f₀ hf₀All hζ₀f₀ ⟨S₀', hS₀Ran, hi₀S₀, hf₀Inj⟩).elim
    subst hfEq
    rw [(isFunction_of_isFunc hf₀Inj.1).2 x β' β₀ hxβ' hxβ₀]
  · obtain ⟨_, _, _, i₁, hi₁I, β₁, hβ₁1, hEq1, _, f₁, hf₁All,
      ⟨ζ₁, hζ₁, hζ₁f₁, _, hInj₁, hMin₁⟩, hx₁β₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, _, i₂, hi₂I, β₂, hβ₂1, hEq2, _, f₂, hf₂All,
      ⟨ζ₂, hζ₂, hζ₂f₂, _, hInj₂, hMin₂⟩, hx₂β₂⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, hP2⟩ := ZFSet.pair_inj.mp hEq2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
    have hfEq : f₁ = f₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hζ₁) (hγOrd.mem hζ₂) with hlt | rfl | hgt
      · exact (hMin₂ ζ₁ hlt f₁ hf₁All hζ₁f₁ hInj₁).elim
      · exact (isFunction_of_isFunc heFunc).2 ζ₁ f₁ f₂ hζ₁f₁ hζ₂f₂
      · exact (hMin₁ ζ₂ hgt f₂ hf₂All hζ₂f₂ hInj₂).elim
    subst hfEq
    obtain ⟨S₁, _, hiS₁, hfInj⟩ := hInj₁
    exact hfInj.2 x₁ (ZFSet.pair_mem_prod.mp (hfInj.1.1 hx₁β₁)).1
      x₂ (ZFSet.pair_mem_prod.mp (hfInj.1.1 hx₂β₂)).1 β₁ hβ₁1 hx₁β₁ hx₂β₂

/-- **`ℵ₂`-cc Preserves All Cardinals `≥ ℵ₂`**: if `poset` has the `ℵ₂`-cc in `M : CTM`, then
every cardinal `κ ∈ M` with `ℵ₂^M ⊆ κ` remains a cardinal in `M[G]`. -/
theorem aleph2CC_preserves_cardinals_ge_aleph2 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h2Sub : aleph2In M.carrier ⊆ κ) :
    IsCardinalIn (M.extend poset hG).carrier κ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1MG : aleph1In M.carrier ∈ MG := subset_genericExtension poset hG.one_mem h1M
  refine ⟨hκCard.1, fun α hακ hinj => ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hακ
  have hαOrd : ZFSet.IsOrdinal α := hκCard.1.mem hακ
  -- Replace `α` by `α' = max(α, ℵ₁^M) ∈ κ`.
  obtain ⟨α', hα'κ, hα'M, hα'Ord, h1Subα', hinj'⟩ :
      ∃ α' ∈ κ, α' ∈ M.carrier ∧ ZFSet.IsOrdinal α' ∧ aleph1In M.carrier ⊆ α' ∧
        HasInjectionIn MG κ α' := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (isOrdinal_aleph1In (M := M.carrier)) with
      hlt | rfl | hgt
    · have hSub : α ⊆ aleph1In M.carrier := (isOrdinal_aleph1In (M := M.carrier)).isTransitive _ hlt
      exact ⟨aleph1In M.carrier,
        h2Sub (mem_cardSuccIn_of_isOrdinal h1M (isOrdinal_aleph1In (M := M.carrier))),
        h1M, isOrdinal_aleph1In (M := M.carrier), fun _ h => h,
        hasInjectionIn_trans hκMG (subset_genericExtension poset hG.one_mem hαM) h1MG hinj
          (hasInjectionIn_of_subset (subset_genericExtension poset hG.one_mem hαM) hSub)⟩
    · exact ⟨aleph1In M.carrier,
        h2Sub (mem_cardSuccIn_of_isOrdinal h1M (isOrdinal_aleph1In (M := M.carrier))),
        h1M, isOrdinal_aleph1In (M := M.carrier), fun _ h => h, hinj⟩
    · exact ⟨α, hακ, hαM, hαOrd, hαOrd.isTransitive _ hgt, hinj⟩
  -- Pick the least ordinal `μ ≤ α'` with `HasInjectionIn M α' μ`; `μ` is a cardinal `≥ ℵ₁^M`.
  let S : Set Ordinal.{u} :=
    { γ | ∃ μ ∈ M.carrier, γ = μ.rank ∧ ZFSet.IsOrdinal μ ∧ μ ⊆ α' ∧
        HasInjectionIn M.carrier α' μ }
  have hSne : S.Nonempty := ⟨α'.rank, α', hα'M, rfl, hα'Ord, fun _ h => h, hasInjectionIn_refl hα'M⟩
  obtain ⟨μ, hμM, hμr, hμOrd, hμSub, hα'Toμ⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
  have hμCard : IsCardinalIn M.carrier μ := ⟨hμOrd, fun β hβμ hμToβ =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨β, TransitiveModel.trans hμM hβμ, rfl, hμOrd.mem hβμ,
        fun z hz => hμSub (hμOrd.isTransitive _ hβμ hz),
        hasInjectionIn_trans hα'M hμM (TransitiveModel.trans hμM hβμ) hα'Toμ hμToβ⟩
      (hμr ▸ ZFSet.rank_lt_of_mem hβμ)⟩
  have hμκ : μ ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμOrd hα'Ord with hlt | rfl | hgt
    · exact hκCard.1.isTransitive _ hα'κ hlt
    · exact hα'κ
    · exact (ZFSet.mem_irrefl _ (hμSub hgt)).elim
  have h1Subμ : aleph1In M.carrier ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M.carrier)) hμOrd with
      hlt | heq | hgt
    · exact hμOrd.isTransitive _ hlt
    · rw [heq]
    · exfalso
      exact (isCardinalIn_aleph1In (M := M.carrier)).2 μ hgt
        (hasInjectionIn_trans h1M hα'M hμM (hasInjectionIn_of_subset h1M h1Subα') hα'Toμ)
  have hμMG : μ ∈ MG := subset_genericExtension poset hG.one_mem hμM
  have hκToμ : HasInjectionIn MG κ μ :=
    hasInjectionIn_trans hκMG (subset_genericExtension poset hG.one_mem hα'M) hμMG hinj'
      (let ⟨f, hfM, hfI⟩ := hα'Toμ; ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩)
  obtain ⟨g, hgMG, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hκMG hμMG hμκ hκToμ
  obtain ⟨F, hFM, hFFn, hFdom, hF1, hFcov⟩ :=
    aleph2CC_approx M poset hcc hG hμM hκM hgMG hgFunc
  have hκSub : κ ⊆ ZFSet.sUnion (ran F) := fun β hβ => by
    obtain ⟨ξ, hξμ, hξβ⟩ := hgSurj β hβ
    have hβEq : β = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξβ).symm
    exact ZFSet.mem_sUnion.mpr ⟨apply F ξ,
      mem_ran.mpr ⟨ξ, pair_apply_mem hFFn (hFdom ▸ hξμ)⟩, hβEq ▸ hFcov ξ hξμ⟩
  have hUProd :
      HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) (ZFSet.prod μ (aleph1In M.carrier)) :=
    hasInjectionIn_sUnion_of_indexed_aleph1 hμM hFM hFFn hFdom fun ξ hξ => (hF1 ξ hξ).2
  have hProdμ : HasInjectionIn M.carrier (ZFSet.prod μ (aleph1In M.carrier)) μ :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hμM h1M) (TransitiveModel.prod_mem hμM hμM) hμM
      (hasInjectionIn_prod_map hμM h1M hμM hμM (hasInjectionIn_refl hμM)
        (hasInjectionIn_of_subset h1M h1Subμ))
      (hasInjectionIn_card_prod_self hμM hμCard
        (fun z hz => h1Subμ (omega_subset_alephNatIn (M := M.carrier) 1 hz)))
  exact hκCard.2 μ hμκ (hasInjectionIn_trans hκM (TransitiveModel.sUnion_mem (ran_mem hFM)) hμM
    (hasInjectionIn_of_subset hκM hκSub)
    (hasInjectionIn_trans (TransitiveModel.sUnion_mem (ran_mem hFM))
      (TransitiveModel.prod_mem hμM h1M) hμM hUProd hProdμ))

/-- Countably closed + `ℵ₂`-cc forcing preserves `cardSuccIn M κ` for any cardinal `κ ≥ ℵ₁^M`. -/
theorem aleph2CC_and_countablyClosed_preserves_cardSuccIn (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (_hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend poset hG).carrier κ = cardSuccIn M.carrier κ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h2Sub : aleph2In M.carrier ⊆ cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := M.carrier) aleph1In_mem)
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · exact (isOrdinal_cardSuccIn hκM).isTransitive _ hlt
    · change cardSuccIn M.carrier (aleph1In M.carrier) ⊆ cardSuccIn M.carrier κ; rw [heq]
    · exfalso
      have hInj := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hgt
      exact not_hasInjectionIn_cardSuccIn (M := M.carrier) hκM
        (hasInjectionIn_trans (cardSuccIn_mem hκM) aleph1In_mem hκM hInj
          (hasInjectionIn_of_subset aleph1In_mem h1Sub))
  have hSuccCard := aleph2CC_preserves_cardinals_ge_aleph2 M poset hcc hG (cardSuccIn_mem hκM)
    (isCardinalIn_cardSuccIn hκM) h2Sub
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) hκMG) (isOrdinal_cardSuccIn (M := M.carrier) hκM) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
    exact not_hasInjectionIn_cardSuccIn (M := MG) hκMG
      ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩
  · exact heq
  · exfalso
    exact hSuccCard.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) hκMG hgt)

/-- Countably closed + `ℵ₂`-cc forcing preserves `alephNatIn M n` for all `n : ℕ`. -/
theorem aleph2CC_and_countablyClosed_preserves_alephNat (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => exact countablyClosed_aleph1In_eq M poset hClosed hG
    | succ m =>
      have : TransitiveModel M.carrier := M.model
      change cardSuccIn (M.extend poset hG).carrier
          (alephNatIn (M.extend poset hG).carrier (m + 1)) =
        cardSuccIn M.carrier (alephNatIn M.carrier (m + 1))
      rw [ih]
      have h1Sub : aleph1In M.carrier ⊆ alephNatIn M.carrier (m + 1) := by
        clear ih
        induction m with
        | zero => exact fun _ h => h
        | succ r ihr =>
          exact fun z hz => (isOrdinal_alephNatIn (M := M.carrier) (r + 2)).isTransitive _
            (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem (M := M.carrier) (r + 1))
              (isOrdinal_alephNatIn (M := M.carrier) (r + 1))) (ihr hz)
      exact aleph2CC_and_countablyClosed_preserves_cardSuccIn M poset hClosed hcc hG
        (alephNatIn_mem (m + 1)) (isCardinalIn_alephNatIn (m + 1)) h1Sub

/-- Countably closed + `ℵ₂`-cc forcing preserves `alephOmegaIn M`. -/
theorem aleph2CC_and_countablyClosed_preserves_alephOmega (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  ext x; rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by
    rw [aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hcc hG n]

end Aleph2CCPreservation

/-! ### Under `CH`, `Add(ω₁, κ)` Has the `ℵ₂`-cc -/

section AddOmega1Aleph2CC

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CH`, `|cntPartialFunsIn M ω₁ 2| ≤ ℵ₁` inside `M`. -/
private theorem b2_hasInjectionIn_cntPartialFunsIn_aleph1_two_of_ch (hCH : CHIn M) :
    HasInjectionIn M (cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hPW := TransitiveModel.powersetIn_mem (M := M) hW
  let C := cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)
  have hCM : C ∈ M := cntPartialFunsIn_mem h1M h2M
  have hP12M := TransitiveModel.powersetIn_mem (M := M) (TransitiveModel.prod_mem h1M h2M)
  let fam := ZFSet.sep (fun S => ∃ α ∈ aleph1In M,
    ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
      z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b)
    (TransitiveModel.powersetIn M
      (TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2))))
  have hFamM : fam ∈ M := by
    have hD : Definable1 M (fun S => ∃ α ∈ aleph1In M,
        ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
          z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b) :=
      (Delta0Pred.bex_const hTrans h1M (Delta0Pred.ball_const hTrans hP12M
        ((Delta0Pred.mem hNe 0 2).iff
          (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 2
            (Delta0Pred.bex_const hTrans h2M
              (Delta0Pred.isPair hTrans hNe 1 0 2))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.powersetIn_mem hP12M)
  have hPowAt : ∀ α ∈ aleph1In M,
      TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ∈ fam := by
    intro α hα1
    have hαM := hTrans h1M hα1
    have hα2M := TransitiveModel.prod_mem hαM h2M
    have hSub : TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ⊆
        TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)) := fun z hz => by
      obtain ⟨hzM, hzSub⟩ := (TransitiveModel.mem_powersetIn hα2M).mp hz
      refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mpr
        ⟨hzM, fun p hp => ?_⟩
      obtain ⟨β, hβα, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hzSub hp)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα1 hβα, hb2⟩
    refine ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn hP12M).mpr ⟨TransitiveModel.powersetIn_mem hα2M, hSub⟩,
        α, hα1, fun z hz => ?_⟩
    have hzM := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hz).1
    rw [TransitiveModel.mem_powersetIn hα2M]
    exact ⟨fun ⟨_, h⟩ p hp => ZFSet.mem_prod.mp (h hp),
      fun h => ⟨hzM, fun p hp => ZFSet.mem_prod.mpr (h p hp)⟩⟩
  have hFamInj1 : HasInjectionIn M fam (aleph1In M) := by
    let g := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ S ∈ fam, pr = ZFSet.pair α S ∧
      ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
        z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b)
      (ZFSet.prod (aleph1In M) fam)
    have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans h1M (Delta0Pred.bex_const hTrans hFamM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.ball_const hTrans hP12M
            ((Delta0Pred.mem hNe 0 1).iff
              (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 3
                (Delta0Pred.bex_const hTrans h2M
                  (Delta0Pred.isPair hTrans hNe 1 0 2))))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem h1M hFamM)
    refine hasInjectionIn_of_hasSurjectionIn hFamM h1M
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩, fun S hS => ?_⟩
    · have hSαF := hPowAt α hα1
      have hIffα := (ZFSet.mem_sep.mp hSαF).2
      have hαM := hTrans h1M hα1
      have hα2M := TransitiveModel.prod_mem hαM h2M
      have hSαSpec : ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
          z ∈ TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ↔
            ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b := fun z hz => by
        have hzM := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hz).1
        rw [TransitiveModel.mem_powersetIn hα2M]
        exact ⟨fun ⟨_, h⟩ p hp => ZFSet.mem_prod.mp (h hp),
          fun h => ⟨hzM, fun p hp => ZFSet.mem_prod.mpr (h p hp)⟩⟩
      refine ⟨TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)), ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hSαF⟩, α, hα1, _, hSαF, rfl, hSαSpec⟩, fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, hS'F, hEq, hIff'⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hS'Sub := ((TransitiveModel.mem_powersetIn hP12M).mp (ZFSet.mem_sep.mp hS'F).1).2
      have hSαSub := ((TransitiveModel.mem_powersetIn hP12M).mp (ZFSet.mem_sep.mp hSαF).1).2
      ext z; constructor
      · intro hz; exact (hSαSpec z (hS'Sub hz)).mpr ((hIff' z (hS'Sub hz)).mp hz)
      · intro hz; exact (hIff' z (hSαSub hz)).mpr ((hSαSpec z (hSαSub hz)).mp hz)
    · obtain ⟨_, α, hα1, hIff⟩ := ZFSet.mem_sep.mp hS
      exact ⟨α, hα1, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hS⟩, α, hα1, S, hS, rfl, hIff⟩⟩
  have hEachInj1 : ∀ S ∈ fam, HasInjectionIn M S (aleph1In M) := by
    intro S hS
    obtain ⟨hSP, α, hα1, hIff⟩ := ZFSet.mem_sep.mp hS
    obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn hP12M).mp hSP
    have hαM := hTrans h1M hα1
    have hα2M := TransitiveModel.prod_mem hαM h2M
    have hSEq : S = TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) := by
      ext z; rw [TransitiveModel.mem_powersetIn hα2M]; constructor
      · intro hz
        have hzP := hSSub hz
        exact ⟨((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hzP).1,
          fun p hp => ZFSet.mem_prod.mpr ((hIff z hzP).mp hz p hp)⟩
      · rintro ⟨hzM, hzSub⟩
        have hzP : z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)) :=
          (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mpr
            ⟨hzM, fun p hp => by
            obtain ⟨β, hβα, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hzSub hp)
            exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα1 hβα, hb2⟩⟩
        exact (hIff z hzP).mpr fun p hp => ZFSet.mem_prod.mp (hzSub hp)
    rw [hSEq]
    have hα2Cnt : HasInjectionIn M (ZFSet.prod α (zfNat.{u} 2)) ZFSet.omega :=
      hasInjectionIn_trans hα2M (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hαM h2M hW hW (isCountableIn_of_mem_aleph1In hα1)
          (hasInjectionIn_of_subset h2M fun z hz =>
            isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz))
        hasInjectionIn_omega_prod_omega
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hα2M) hPW h1M
      (hasInjectionIn_powersetIn_of_hasInjectionIn hα2M hW hα2Cnt) hCH
  have hCSub : C ⊆ ZFSet.sUnion fam := by
    intro f hfC
    obtain ⟨hfM, hfSub, _, hfDomCnt⟩ := (mem_cntPartialFunsIn h1M h2M).mp hfC
    have hDomSub : dom f ⊆ aleph1In M := fun x hx =>
      let ⟨y, hxy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hfSub hxy)).1
    obtain ⟨α, hα1, hαBound⟩ :=
      exists_bound_of_isCountableIn_aleph1 (dom_mem hfM) hDomSub hfDomCnt
    have hαM := hTrans h1M hα1
    have hfIn : f ∈ TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) :=
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hαM h2M)).mpr ⟨hfM, fun p hp => by
        obtain ⟨β, _, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hfSub hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hαBound β (mem_dom.mpr ⟨b, hp⟩), hb2⟩⟩
    exact ZFSet.mem_sUnion.mpr ⟨_, hPowAt α hα1, hfIn⟩
  exact hasInjectionIn_trans hCM (TransitiveModel.sUnion_mem hFamM) h1M
    (hasInjectionIn_of_subset hCM hCSub)
    (hasInjectionIn_sUnion_of_aleph1 hFamM hFamInj1 hEachInj1)

/-- Under `CH`, for any `δ ∈ ω₂^M`, `|cntPartialFunsIn M δ 2| ≤ ℵ₁^M`. -/
private theorem b2_hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch (hCH : CHIn M)
    {δ : ZFSet.{u}} (hδ2 : δ ∈ aleph2In M) :
    HasInjectionIn M (cntPartialFunsIn M δ (zfNat.{u} 2)) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hδM : δ ∈ M := hTrans aleph2In_mem hδ2
  obtain ⟨ι, hιM, hιInj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M) h1M hδ2
  let Cδ := cntPartialFunsIn M δ (zfNat.{u} 2)
  let C1 := cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)
  have hCδM : Cδ ∈ M := cntPartialFunsIn_mem hδM h2M
  have hC1M : C1 ∈ M := cntPartialFunsIn_mem h1M h2M
  let push := ZFSet.sep (fun pr => ∃ f ∈ Cδ, ∃ g ∈ C1, pr = ZFSet.pair f g ∧
    (∀ z ∈ g, ∃ x ∈ δ, ∃ y ∈ aleph1In M, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair x y ∈ ι ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b) ∧
    (∀ x ∈ δ, ∀ y ∈ aleph1In M, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair x y ∈ ι → ZFSet.pair x b ∈ f → ZFSet.pair y b ∈ g)) (ZFSet.prod Cδ C1)
  have hPushM : push ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=Cδ, 2=C1, 3=δ, 4=ω₁, 5=2, 6=ι`
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
          (∀ z ∈ g, ∃ x ∈ ρ 3, ∃ y ∈ ρ 4, ∃ b ∈ ρ 5,
            ZFSet.pair x y ∈ ρ 6 ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b) ∧
          (∀ x ∈ ρ 3, ∀ y ∈ ρ 4, ∀ b ∈ ρ 5,
            ZFSet.pair x y ∈ ρ 6 → ZFSet.pair x b ∈ f → ZFSet.pair y b ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
          ((PureDelta0.pair_mem 2 1 12).and
            ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.isPair 1 0 3))))))).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 9
          ((PureDelta0.pair_mem 2 1 11).imp
            ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.pair_mem 1 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Cδ, C1, δ, aleph1In M, zfNat.{u} 2, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCδM hC1M)
  have hPushInj : IsInjection Cδ C1 push := by
    refine ⟨⟨ZFSet.sep_subset, fun f hfCδ => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨hfM, hfSub, hfFn, hfDomCnt⟩ := (mem_cntPartialFunsIn hδM h2M).mp hfCδ
      let g := ZFSet.sep (fun z => ∃ x ∈ δ, ∃ y ∈ aleph1In M, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair x y ∈ ι ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b)
        (ZFSet.prod (aleph1In M) (zfNat.{u} 2))
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ b ∈ ρ 3,
              ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair x b ∈ ρ 5 ∧ ρ 0 = ZFSet.pair y b) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.pair_mem 2 1 7).and
              ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 1 0 3)))))
        have hD1 := hRaw.toDefinable1 (M := M) [δ, aleph1In M, zfNat.{u} 2, ι, f] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M h2M)
      have hgFn : IsFunction g := by
        refine ⟨fun z hz => by
            obtain ⟨_, _, _, y, _, b, _, _, _, rfl⟩ := ZFSet.mem_sep.mp hz; exact ⟨y, b, rfl⟩,
          fun y b₁ b₂ h1 h2 => ?_⟩
        obtain ⟨_, x₁, hx₁, y₁, hy₁, _, _, hι1, hf1, hE1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, x₂, hx₂, _, _, _, _, hι2, hf2, hE2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hxEq : x₁ = x₂ := hιInj.2 x₁ hx₁ x₂ hx₂ y hy₁ hι1 hι2
        subst hxEq; exact hfFn.2 x₁ b₁ b₂ hf1 hf2
      have hgDomCnt : IsCountableIn M (dom g) := by
        let surj := ZFSet.sep (fun pr => ∃ x ∈ dom f, ∃ y ∈ dom g, pr = ZFSet.pair x y ∧
          ZFSet.pair x y ∈ ι) (ZFSet.prod (dom f) (dom g))
        have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans (dom_mem hfM) (Delta0Pred.bex_const hTrans (dom_mem hgM)
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ])
          (TransitiveModel.prod_mem (dom_mem hfM) (dom_mem hgM))
        refine isCountableIn_of_hasSurjectionIn (dom_mem hgM) (dom_mem hfM)
          ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun y hy => ?_⟩ hfDomCnt
        · obtain ⟨b, hxb⟩ := mem_dom.mp hx
          have hxδ := (ZFSet.pair_mem_prod.mp (hfSub hxb)).1
          have hb2 := (ZFSet.pair_mem_prod.mp (hfSub hxb)).2
          obtain ⟨y, hxy, hyu⟩ := hιInj.1.2 x hxδ
          have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
          have hyDom : y ∈ dom g := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hy1, hb2⟩, x, hxδ, y, hy1, b, hb2, hxy, hxb, rfl⟩⟩
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hyDom⟩, x, hx, y, hyDom,
            rfl, hxy⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hxy'⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hyu y' hxy'
        · obtain ⟨b, hyb⟩ := mem_dom.mp hy
          obtain ⟨_, x, _, _, _, _, _, hxy, hxb, hEq⟩ := ZFSet.mem_sep.mp hyb
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          have hxDom : x ∈ dom f := mem_dom.mpr ⟨b, hxb⟩
          exact ⟨x, hxDom, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hy⟩,
            x, hxDom, y, hy, rfl, hxy⟩⟩
      have hgC1 : g ∈ C1 :=
        (mem_cntPartialFunsIn h1M h2M).mpr ⟨hgM, ZFSet.sep_subset, hgFn, hgDomCnt⟩
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfCδ, hgC1⟩, f, hfCδ, g, hgC1, rfl,
        fun z hz => (ZFSet.mem_sep.mp hz).2, fun x hx y hy b hb hxy hxb =>
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hb⟩, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩⟩,
        fun g' hg' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext z; rw [ZFSet.mem_sep]
      constructor
      · intro hz
        obtain ⟨x, hx, y, hy, b, hb, hxy, hxb, rfl⟩ := hFwd z hz
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hb⟩, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩
      · rintro ⟨_, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩; exact hBwd x hx y hy b hb hxy hxb
    · obtain ⟨_, _, _, _, _, hEq1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hf₁Sub := ((mem_cntPartialFunsIn hδM h2M).mp hf₁).2.1
      have hf₂Sub := ((mem_cntPartialFunsIn hδM h2M).mp hf₂).2.1
      ext z; constructor
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₁Sub hz)
        obtain ⟨y, hxy, _⟩ := hιInj.1.2 x hx
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
        obtain ⟨x', hx', _, _, _, _, hx'y, hx'b, hEq⟩ := hFwd2 _ (hBwd1 x hx y hy1 b hb hxy hz)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rwa [hιInj.2 x hx x' hx' y hy1 hxy hx'y]
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₂Sub hz)
        obtain ⟨y, hxy, _⟩ := hιInj.1.2 x hx
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
        obtain ⟨x', hx', _, _, _, _, hx'y, hx'b, hEq⟩ := hFwd1 _ (hBwd2 x hx y hy1 b hb hxy hz)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rwa [hιInj.2 x hx x' hx' y hy1 hxy hx'y]
  exact hasInjectionIn_trans hCδM hC1M h1M ⟨push, hPushM, hPushInj⟩
    (b2_hasInjectionIn_cntPartialFunsIn_aleph1_two_of_ch hCH)

private theorem b2_addOmega1_cc_bound_D2 (hCH : CHIn M) {F δ₀ : ZFSet.{u}}
    (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F)
    (hδ₀2 : δ₀ ∈ aleph2In M) :
    ∃ δ₂ ∈ aleph2In M, ∀ d ∈ δ₀, ∀ η ∈ aleph2In M, ∀ S ∈ ran F, ZFSet.pair η S ∈ F →
      ∃ ξ ∈ δ₂, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧
        ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) → z ∈ T := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hδ₀M := hTrans h2M hδ₀2
  let Cδ₀ := cntPartialFunsIn M δ₀ (zfNat.{u} 2)
  have hCδ₀M : Cδ₀ ∈ M := cntPartialFunsIn_mem hδ₀M hTwoM
  have hCδ₀Inj1 : HasInjectionIn M Cδ₀ (aleph1In M) :=
    b2_hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch hCH hδ₀2
  let D₂ := ZFSet.sep (fun ξ => ∃ h ∈ Cδ₀, (∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) ∧
    ∀ ξ' ∈ ξ, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T')) (aleph2In M)
  have hD₂M : D₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ h ∈ ρ 1, (∃ T ∈ ran (ρ 2), ZFSet.pair (ρ 0) T ∈ ρ 2 ∧ h ⊆ T) ∧
          ∀ ξ' ∈ ρ 0, ∀ T' ∈ ran (ρ 2), ZFSet.pair ξ' T' ∈ ρ 2 → ¬ (h ⊆ T')) :=
      PureDelta0.bex 1 ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.subset 1 0))).and
        (PureDelta0.ball 1 (PureDelta0.ball_ran 4
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.subset 2 0).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [Cδ₀, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) h2M
  have hD₂Inj1 : HasInjectionIn M D₂ (aleph1In M) := by
    let Cgood := ZFSet.sep
      (fun h => ∃ ξ ∈ aleph2In M, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) Cδ₀
    have hCgoodM : Cgood ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ T ∈ ran (ρ 2), ZFSet.pair ξ T ∈ ρ 2 ∧ ρ 0 ⊆ T) :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.subset 2 0)))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hCδ₀M
    let g := ZFSet.sep (fun pr => ∃ h ∈ Cgood, ∃ ξ ∈ D₂, pr = ZFSet.pair h ξ ∧
      (∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) ∧
      ∀ ξ' ∈ ξ, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T')) (ZFSet.prod Cgood D₂)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ h ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair h ξ ∧
            (∃ T ∈ ran (ρ 3), ZFSet.pair ξ T ∈ ρ 3 ∧ h ⊆ T) ∧
            ∀ ξ' ∈ ξ, ∀ T' ∈ ran (ρ 3), ZFSet.pair ξ' T' ∈ ρ 3 → ¬ (h ⊆ T')) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.subset 2 0))).and
           (PureDelta0.ball 0 (PureDelta0.ball_ran 6
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.subset 3 0).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Cgood, D₂, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hCgoodM hD₂M)
    refine hasInjectionIn_trans hD₂M hCgoodM h1M (hasInjectionIn_of_hasSurjectionIn hD₂M hCgoodM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun h hh => ?_⟩, fun ξ hξ => ?_⟩)
      (hasInjectionIn_trans hCgoodM hCδ₀M h1M (hasInjectionIn_of_subset hCgoodM ZFSet.sep_subset)
        hCδ₀Inj1)
    · obtain ⟨hhCδ₀, ξ₁, hξ₁2, T₁, hT₁Ran, hξ₁T₁, hhT₁⟩ := ZFSet.mem_sep.mp hh
      let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ aleph2In M, γ = ξ.rank ∧ ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T }
      have hSne : S.Nonempty := ⟨ξ₁.rank, ξ₁, hξ₁2, rfl, T₁, hT₁Ran, hξ₁T₁, hhT₁⟩
      obtain ⟨ξ₀, hξ₀2, hξ₀r, T₀, hT₀Ran, hξ₀T₀, hhT₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin₀ : ∀ ξ' ∈ ξ₀, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T') :=
        fun ξ' hξ' T' hT'Ran hξ'T' hhT' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ', isOrdinal_aleph2In.isTransitive _ hξ₀2 hξ', rfl, T', hT'Ran, hξ'T', hhT'⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
      have hξ₀D₂ : ξ₀ ∈ D₂ := ZFSet.mem_sep.mpr ⟨hξ₀2, h, hhCδ₀, ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩, hMin₀⟩
      refine ⟨ξ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hh, hξ₀D₂⟩, h, hh, ξ₀, hξ₀D₂, rfl,
        ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩, hMin₀⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, hξ'D₂, hEq, ⟨T', hT'Ran, hξ'T', hhT'⟩, hMin'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph2In.mem (ZFSet.mem_sep.mp hξ'D₂).1) (isOrdinal_aleph2In.mem hξ₀2) with
        hlt | rfl | hgt
      · exact (hMin₀ ξ' hlt T' hT'Ran hξ'T' hhT').elim
      · rfl
      · exact (hMin' ξ₀ hgt T₀ hT₀Ran hξ₀T₀ hhT₀).elim
    · obtain ⟨hξ2, h, hhCδ₀, hHit, hMin⟩ := ZFSet.mem_sep.mp hξ
      have hhGood : h ∈ Cgood := ZFSet.mem_sep.mpr ⟨hhCδ₀, ξ, hξ2, hHit⟩
      exact ⟨h, hhGood, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hhGood, hξ⟩, h, hhGood, ξ, hξ, rfl, hHit, hMin⟩⟩
  obtain ⟨δ₂, hδ₂2, hδ₂Bound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hD₂M ZFSet.sep_subset hD₂Inj1
  refine ⟨δ₂, hδ₂2, fun d hdδ₀ η hη2 S hSRan hηS => ?_⟩
  have hdSubδ₀ : d ⊆ δ₀ := (isOrdinal_aleph2In.mem hδ₀2).isTransitive _ hdδ₀
  have hSM : S ∈ M := hTrans (ran_mem hFM) hSRan
  have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hηS)).2
  let h := ZFSet.sep (fun z => ∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) S
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair u b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
    have hD1 := hRaw.toDefinable1 (M := M) [d, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hTrans hδ₀M hdδ₀
      · exact hTwoM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hSM
  have hhCδ₀ : h ∈ Cδ₀ := (mem_cntPartialFunsIn hδ₀M hTwoM).mpr
    ⟨hhM, fun z hz => by
        obtain ⟨_, u, hud, b, hb2, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hdSubδ₀ hud, hb2⟩,
      ⟨fun z hz => hSCnt.2.2.1.1 z (ZFSet.sep_subset hz),
        fun x y₁ y₂ h1 h2 => hSCnt.2.2.1.2 x y₁ y₂ (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩,
      isCountableIn_of_subset (dom_mem hhM) (dom_mem hSM)
        (fun x hx => let ⟨b, hxb⟩ := mem_dom.mp hx; mem_dom.mpr ⟨b, ZFSet.sep_subset hxb⟩)
        hSCnt.2.2.2⟩
  let Smin : Set Ordinal.{u} :=
    { γ | ∃ ξ ∈ aleph2In M, γ = ξ.rank ∧ ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T }
  have hSminNe : Smin.Nonempty := ⟨η.rank, η, hη2, rfl, S, hSRan, hηS, ZFSet.sep_subset⟩
  obtain ⟨ξ₀, hξ₀2, hξ₀r, T₀, hT₀Ran, hξ₀T₀, hhT₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Smin hSminNe
  have hξ₀D₂ : ξ₀ ∈ D₂ := ZFSet.mem_sep.mpr ⟨hξ₀2, h, hhCδ₀, ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩,
    fun ξ' hξ' T' hT'Ran hξ'T' hhT' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Smin
        ⟨ξ', isOrdinal_aleph2In.isTransitive _ hξ₀2 hξ', rfl, T', hT'Ran, hξ'T', hhT'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')⟩
  exact ⟨ξ₀, hδ₂Bound hξ₀D₂, T₀, hT₀Ran, hξ₀T₀, fun z hz hIn => hhT₀ (ZFSet.mem_sep.mpr ⟨hz, hIn⟩)⟩

/-- Helper for `addOmega1Poset_aleph2_cc_of_ch`: builds the `ω₁`-chain `γ : ω₁ → ω₂` closing
under domains and restrictions of `F : ω₂ → cntPartialFunsIn M ω₂ 2`. -/
private theorem b2_addOmega1_cc_closing_chain (hCH : CHIn M) {F : ZFSet.{u}}
    (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F) :
    ∃ γ ∈ TransitiveModel.funsIn M (aleph1In M) (aleph2In M),
      (∀ α ∈ aleph1In M, ∀ β ∈ α, apply γ β ∈ apply γ α) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξ ∈ apply γ β,
        ∀ z ∈ apply F ξ, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2,
          z = ZFSet.pair u b → u ∈ apply γ α) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ η ∈ aleph2In M, ∃ ξ ∈ apply γ α,
        ∀ z ∈ apply F η, (∃ u ∈ apply γ β, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) →
          z ∈ apply F ξ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 ZFSet.omega_zero
  let Step (α r y : ZFSet.{u}) : Prop :=
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r → d ∈ y) ∧
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r →
      ∀ ξ ∈ d, ∀ S ∈ ran F, ZFSet.pair ξ S ∈ F →
        ∀ z ∈ S, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2, z = ZFSet.pair u b → u ∈ y) ∧
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r →
      ∀ η ∈ aleph2In M, ∀ S ∈ ran F, ZFSet.pair η S ∈ F →
        ∃ ξ ∈ y, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧
          ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) → z ∈ T)
  have hStepDef : Definable3 M Step := by
    -- Env: `0=α, 1=r, 2=y, 3=ω₂, 4=F, 5=2`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 → d ∈ ρ 2) ∧
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 →
          ∀ ξ ∈ d, ∀ S ∈ ran (ρ 4), ZFSet.pair ξ S ∈ ρ 4 →
            ∀ z ∈ S, ∀ u ∈ ρ 3, ∀ b ∈ ρ 5, z = ZFSet.pair u b → u ∈ ρ 2) ∧
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 →
          ∀ η ∈ ρ 3, ∀ S ∈ ran (ρ 4), ZFSet.pair η S ∈ ρ 4 →
            ∃ ξ ∈ ρ 2, ∃ T ∈ ran (ρ 4), ZFSet.pair ξ T ∈ ρ 4 ∧
              ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ ρ 5, z = ZFSet.pair u b) → z ∈ T)) :=
      (PureDelta0.ball 0 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4)))).and
      ((PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball 0 (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
          (PureDelta0.ball 0 (PureDelta0.ball 8 (PureDelta0.ball 11
            ((PureDelta0.isPair 1 0 2).imp (PureDelta0.mem 1 9))))))))))).and
      (PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball 5 (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
          (PureDelta0.bex 6 (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 1 0 10).and
            (PureDelta0.ball 2 ((PureDelta0.bex 5 (PureDelta0.bex 13
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))))
    have hD3 := hRaw.toDefinable3 (M := M) [aleph2In M, F, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact hD3.of_iff fun _ _ => by
      simp only [Step, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
  have hStepEx : ∀ α ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc α (aleph2In M) r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ aleph2In M, Step α r y := by
    intro α hα1 r hrM hrFunc _
    -- Bound `ran r` below `δ₀ ∈ ω₂`.
    have hRanRCnt : HasInjectionIn M (ran r) (aleph1In M) :=
      hasInjectionIn_trans (ran_mem hrM) (hTrans h1M hα1) h1M
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hrM) (hTrans h1M hα1)
          ⟨r, hrM, ⟨fun z hz => by
            obtain ⟨β, hβ, d, _, rfl⟩ := ZFSet.mem_prod.mp (hrFunc.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hz⟩⟩, hrFunc.2⟩,
            fun d hd => let ⟨β, hβd⟩ := mem_ran.mp hd
              ⟨β, (ZFSet.pair_mem_prod.mp (hrFunc.1 hβd)).1, hβd⟩⟩)
        (hasInjectionIn_of_subset (hTrans h1M hα1) (isOrdinal_aleph1In.isTransitive _ hα1))
    have hRanRSub : ran r ⊆ aleph2In M := fun d hd =>
      let ⟨_, hβd⟩ := mem_ran.mp hd; (ZFSet.pair_mem_prod.mp (hrFunc.1 hβd)).2
    obtain ⟨δ₀, hδ₀2, hδ₀Bound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hrM) hRanRSub hRanRCnt
    have hδ₀M := hTrans h2M hδ₀2
    have hδ₀Inj1 : HasInjectionIn M δ₀ (aleph1In M) :=
      hasInjectionIn_of_mem_cardSuccIn (M := M) h1M hδ₀2
    -- Set 1: `D₁ = ⋃_{ξ ∈ δ₀} dom (apply F ξ) ⊆ ω₂` has size `≤ ℵ₁`, bounded by `δ₁ ∈ ω₂`.
    let D₁ := ZFSet.sep (fun u => ∃ ξ ∈ δ₀, ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧
      ∃ b ∈ zfNat.{u} 2, ZFSet.pair u b ∈ S) (aleph2In M)
    have hD₁M : D₁ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ S ∈ ran (ρ 2), ZFSet.pair ξ S ∈ ρ 2 ∧ ∃ b ∈ ρ 3, ZFSet.pair (ρ 0) b ∈ S) :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex 5 (PureDelta0.pair_mem 3 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [δ₀, F, zfNat.{u} 2] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) h2M
    have hD₁Inj1 : HasInjectionIn M D₁ (aleph1In M) := by
      let domFam := ZFSet.sep (fun D => ∃ ξ ∈ δ₀, ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ D = dom S)
        (TransitiveModel.powersetIn M (aleph2In M))
      have hDFamM : domFam ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans hδ₀M (Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans hNe hFM 1 0).and
            (Delta0Pred.isDom hTrans hNe 0 2)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem h2M)
      have hDFamInj1 : HasInjectionIn M domFam (aleph1In M) := by
        let g := ZFSet.sep (fun pr => ∃ ξ ∈ δ₀, ∃ D ∈ domFam, pr = ZFSet.pair ξ D ∧
          ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ D = dom S) (ZFSet.prod δ₀ domFam)
        have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans hδ₀M (Delta0Pred.bex_const hTrans hDFamM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              (Delta0Pred.bex_const hTrans (ran_mem hFM)
                ((Delta0Pred.pair_mem_const hTrans hNe hFM 2 0).and
                  (Delta0Pred.isDom hTrans hNe 0 1)))))).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hδ₀M hDFamM)
        refine hasInjectionIn_trans hDFamM hδ₀M h1M (hasInjectionIn_of_hasSurjectionIn hDFamM hδ₀M
          ⟨g, hgM, ⟨ZFSet.sep_subset, fun ξ hξδ₀ => ?_⟩, fun D hD => ?_⟩) hδ₀Inj1
        · have hξ2 := isOrdinal_aleph2In.isTransitive _ hδ₀2 hξδ₀
          have hξDom : ξ ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hξ2
          have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc) hξDom
          have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hξ2)
          have hDomP : dom (apply F ξ) ∈ TransitiveModel.powersetIn M (aleph2In M) :=
            (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hSCnt.1, fun u hu =>
              let ⟨b, hub⟩ := mem_dom.mp hu; (ZFSet.pair_mem_prod.mp (hSCnt.2.1 hub)).1⟩
          have hDomDF : dom (apply F ξ) ∈ domFam := ZFSet.mem_sep.mpr
            ⟨hDomP, ξ, hξδ₀, apply F ξ, mem_ran.mpr ⟨ξ, hPair⟩, hPair, rfl⟩
          refine ⟨dom (apply F ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ₀, hDomDF⟩,
            ξ, hξδ₀, dom (apply F ξ), hDomDF, rfl, apply F ξ, mem_ran.mpr ⟨ξ, hPair⟩, hPair, rfl⟩,
            fun D hD => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, S, _, hξS, hDEq⟩ := ZFSet.mem_sep.mp hD
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rw [hDEq, (isFunction_of_isFunc hFFunc).2 ξ S (apply F ξ) hξS hPair]
        · obtain ⟨_, ξ, hξδ₀, S, hSRan, hξS, hDEq⟩ := ZFSet.mem_sep.mp hD
          exact ⟨ξ, hξδ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ₀, hD⟩,
            ξ, hξδ₀, D, hD, rfl, S, hSRan, hξS, hDEq⟩⟩
      have hD₁Sub : D₁ ⊆ ZFSet.sUnion domFam := fun u hu => by
        obtain ⟨_, ξ, hξδ₀, S, hSRan, hξS, b, _, hub⟩ := ZFSet.mem_sep.mp hu
        have hξ2 := isOrdinal_aleph2In.isTransitive _ hδ₀2 hξδ₀
        have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hξS)).2
        have hDomP : dom S ∈ TransitiveModel.powersetIn M (aleph2In M) :=
          (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hSCnt.1, fun u' hu' =>
            let ⟨b', hub'⟩ := mem_dom.mp hu'; (ZFSet.pair_mem_prod.mp (hSCnt.2.1 hub')).1⟩
        exact ZFSet.mem_sUnion.mpr ⟨dom S, ZFSet.mem_sep.mpr ⟨hDomP, ξ, hξδ₀, S, hSRan, hξS, rfl⟩,
          mem_dom.mpr ⟨b, hub⟩⟩
      refine hasInjectionIn_trans hD₁M (TransitiveModel.sUnion_mem hDFamM) h1M
        (hasInjectionIn_of_subset hD₁M hD₁Sub)
        (hasInjectionIn_sUnion_of_aleph1 hDFamM hDFamInj1 fun D hD => ?_)
      obtain ⟨_, ξ, hξδ₀, S, _, hξS, rfl⟩ := ZFSet.mem_sep.mp hD
      have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hξS)).2
      exact hasInjectionIn_trans (dom_mem hSCnt.1) hW h1M hSCnt.2.2.2
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
    obtain ⟨δ₁, hδ₁2, hδ₁Bound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 hD₁M ZFSet.sep_subset hD₁Inj1
    obtain ⟨δ₂, hδ₂2, hδ₂Spec⟩ := b2_addOmega1_cc_bound_D2 hCH hFM hFFunc hδ₀2
    -- Take `y = max(δ₀, δ₁, δ₂) ∈ ω₂`!
    obtain ⟨y, hy2, hδ₀y, hδ₁y, hδ₂y⟩ : ∃ y ∈ aleph2In M, δ₀ ⊆ y ∧ δ₁ ⊆ y ∧ δ₂ ⊆ y := by
      have hMax : ∀ a ∈ aleph2In M, ∀ b ∈ aleph2In M, ∃ c ∈ aleph2In M, a ⊆ c ∧ b ⊆ c := by
        intro a ha b hb
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
            (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
        · exact ⟨b, hb, (isOrdinal_aleph2In.mem hb).isTransitive _ hlt, fun _ h => h⟩
        · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
        · exact ⟨a, ha, fun _ h => h, (isOrdinal_aleph2In.mem ha).isTransitive _ hgt⟩
      obtain ⟨c, hc2, h0c, h1c⟩ := hMax δ₀ hδ₀2 δ₁ hδ₁2
      obtain ⟨y, hy2, hcy, h2y⟩ := hMax c hc2 δ₂ hδ₂2
      exact ⟨y, hy2, fun z hz => hcy (h0c hz), fun z hz => hcy (h1c hz), h2y⟩
    refine ⟨y, hy2, fun β _ d _ hβd => hδ₀y (hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)),
      fun β _ d _ hβd ξ hξd S hSRan hξS z hz u hu2 b hb2 hEq => ?_,
      fun β _ d _ hβd η hη2 S hSRan hηS => ?_⟩
    · have hdδ₀ := hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)
      have hξδ₀ := (isOrdinal_aleph2In.mem hδ₀2).isTransitive _ hdδ₀ hξd
      exact hδ₁y (hδ₁Bound (ZFSet.mem_sep.mpr ⟨hu2, ξ, hξδ₀, S, hSRan, hξS, b, hb2, hEq ▸ hz⟩))
    · obtain ⟨ξ₀, hξ₀δ₂, T₀, hT₀Ran, hξ₀T₀, hSub⟩ :=
        hδ₂Spec d (hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)) η hη2 S hSRan hηS
      exact ⟨ξ₀, hδ₂y hξ₀δ₂, T₀, hT₀Ran, hξ₀T₀, hSub⟩
  obtain ⟨γ, hγFuns, hγSpec⟩ :=
    exists_ord_seq_of_step h1M isOrdinal_aleph1In h2M h02 hStepDef hStepEx
  obtain ⟨hγM, hγFunc⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hγFuns
  have hPairγ : ∀ α ∈ aleph1In M, ∀ β ∈ α, ZFSet.pair β (apply γ β) ∈ restrict γ α :=
    fun α hα1 β hβα => mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hγFunc)
        (by rw [dom_eq_of_isFunc hγFunc]; exact isOrdinal_aleph1In.isTransitive _ hα1 hβα),
       β, hβα, apply γ β, rfl⟩
  have hPairF : ∀ ξ ∈ aleph2In M, ZFSet.pair ξ (apply F ξ) ∈ F := fun ξ hξ =>
    pair_apply_mem (isFunction_of_isFunc hFFunc) (by rw [dom_eq_of_isFunc hFFunc]; exact hξ)
  refine ⟨γ, hγFuns,
    fun α hα1 β hβα => (hγSpec α hα1).1 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα),
    fun α hα1 β hβα ξ hξ z hz u hu2 b hb2 hEq => ?_,
    fun α hα1 β hβα η hη2 => ?_⟩
  · have hξ2 := isOrdinal_aleph2In.isTransitive _
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) hξ
    exact (hγSpec α hα1).2.1 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα)
      ξ hξ (apply F ξ) (mem_ran.mpr ⟨ξ, hPairF ξ hξ2⟩) (hPairF ξ hξ2) z hz u hu2 b hb2 hEq
  · obtain ⟨ξ, hξ, T, _, hξT, hSub⟩ := (hγSpec α hα1).2.2 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα)
      η hη2 (apply F η) (mem_ran.mpr ⟨η, hPairF η hη2⟩) (hPairF η hη2)
    have hTEq : T = apply F ξ := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hξT).symm
    exact ⟨ξ, hξ, hTEq ▸ hSub⟩

/-- Helper for `addOmega1Poset_aleph2_cc_of_ch`: reindexes an `ω₂`-indexed antichain of
`Add(ω₁, κ)` onto domain `ω₂`, yielding `F : ω₂ → cntPartialFunsIn M ω₂ 2` with pairwise
disagreeing values. -/
private theorem b2_addOmega1_cc_reindex_to_aleph2 {κ A e : ZFSet.{u}}
    (hκM : κ ∈ M) (hAM : A ∈ M) (hAAnti : (addOmega1Poset M κ hκM).IsAntichain A)
    (heM : e ∈ M) (heInj : IsInjection (aleph2In M) A e) :
    ∃ F ∈ M, ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F ∧
      ∀ ξ₁ ∈ aleph2In M, ∀ ξ₂ ∈ aleph2In M, ξ₁ ≠ ξ₂ →
        ∃ u ∈ aleph2In M, ∃ b₁ ∈ zfNat.{u} 2, ∃ b₂ ∈ zfNat.{u} 2,
          ZFSet.pair u b₁ ∈ apply F ξ₁ ∧ ZFSet.pair u b₂ ∈ apply F ξ₂ ∧ b₁ ≠ b₂ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hK1M := TransitiveModel.prod_mem hκM h1M
  -- `domMap : ω₂ → 𝒫(κ × ω₁)` sends `ξ ↦ dom (apply e ξ)`.
  let domMap := ZFSet.sep (fun pr => ∃ ξ ∈ aleph2In M,
    ∃ D ∈ TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M)),
    pr = ZFSet.pair ξ D ∧ ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ D = dom p)
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M))))
  have hDomMapM : domMap ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans h2M
      (Delta0Pred.bex_const hTrans (TransitiveModel.powersetIn_mem hK1M)
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.bex_const hTrans hAM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 2 0).and
              (Delta0Pred.isDom hTrans hNe 0 1)))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem h2M (TransitiveModel.powersetIn_mem hK1M))
  have hDomMapFunc : ZFSet.IsFunc (aleph2In M)
      (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M))) domMap := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hξDom : ξ ∈ dom e := by rw [dom_eq_of_isFunc heInj.1]; exact hξ
    have hPair := pair_apply_mem (isFunction_of_isFunc heInj.1) hξDom
    have hpA := apply_mem_codomain heInj.1 hξ
    have hpP := (mem_addOmega1Poset_P hκM).mp (hAAnti.1 hpA)
    have hDP : dom (apply e ξ) ∈ TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M)) :=
      (TransitiveModel.mem_powersetIn hK1M).mpr ⟨dom_mem hpP.1, fun x hx =>
        let ⟨b, hxb⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpP.2.1 hxb)).1⟩
    refine ⟨dom (apply e ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hDP⟩,
      ξ, hξ, dom (apply e ξ), hDP, rfl, apply e ξ, hpA, hPair, rfl⟩, fun D hD => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, p, _, hξp, hDEq⟩ := ZFSet.mem_sep.mp hD
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [hDEq, (isFunction_of_isFunc heInj.1).2 ξ p (apply e ξ) hξp hPair]
  have hDomMapApp : ∀ ξ ∈ aleph2In M, apply domMap ξ = dom (apply e ξ) := fun ξ hξ => by
    have hξDom : ξ ∈ dom domMap := by rw [dom_eq_of_isFunc hDomMapFunc]; exact hξ
    have hPair := pair_apply_mem (isFunction_of_isFunc hDomMapFunc) hξDom
    obtain ⟨_, _, _, _, _, hEq, p, _, hξp, hDEq⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, hD⟩ := ZFSet.pair_inj.mp hEq
    rw [hD, hDEq, apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξp]
  let U := ZFSet.sUnion (ran domMap)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hDomMapM)
  have hUInj2 : HasInjectionIn M U (aleph2In M) :=
    hasInjectionIn_sUnion_of_indexed_countable h2M
      (hasInjectionIn_infinite_ord_prod_omega h2M isOrdinal_aleph2In (omega_subset_alephNatIn 2))
      hDomMapM (isFunction_of_isFunc hDomMapFunc) (dom_eq_of_isFunc hDomMapFunc) fun ξ hξ => by
        rw [hDomMapApp ξ hξ]
        exact ((mem_addOmega1Poset_P hκM).mp (hAAnti.1 (apply_mem_codomain heInj.1 hξ))).2.2.2
  obtain ⟨ι, hιM, hιInj⟩ := hUInj2
  let C2 := cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)
  have hC2M : C2 ∈ M := cntPartialFunsIn_mem h2M hTwoM
  let F := ZFSet.sep (fun pr => ∃ ξ ∈ aleph2In M, ∃ g ∈ C2, pr = ZFSet.pair ξ g ∧
    ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧
      (∀ z ∈ g, ∃ x ∈ U, ∃ u ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair x u ∈ ι ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b) ∧
      (∀ x ∈ U, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2,
        ZFSet.pair x u ∈ ι → ZFSet.pair x b ∈ p → ZFSet.pair u b ∈ g)) (ZFSet.prod (aleph2In M) C2)
  have hFM : F ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω₂, 2=C2, 3=A, 4=e, 5=U, 6=2, 7=ι`
        ∃ ξ ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair ξ g ∧ ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
          (∀ z ∈ g, ∃ x ∈ ρ 5, ∃ u ∈ ρ 1, ∃ b ∈ ρ 6,
            ZFSet.pair x u ∈ ρ 7 ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b) ∧
          (∀ x ∈ ρ 5, ∀ u ∈ ρ 1, ∀ b ∈ ρ 6,
            ZFSet.pair x u ∈ ρ 7 → ZFSet.pair x b ∈ p → ZFSet.pair u b ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 (PureDelta0.bex 9 (PureDelta0.bex 6 (PureDelta0.bex 12
            ((PureDelta0.pair_mem 2 1 14).and
              ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.isPair 1 0 3))))))).and
          (PureDelta0.ball 8 (PureDelta0.ball 5 (PureDelta0.ball 11
            ((PureDelta0.pair_mem 2 1 13).imp
              ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.pair_mem 1 0 4)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, C2, A, e, U, zfNat.{u} 2, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2M hC2M)
  have hDomSubU : ∀ ξ ∈ aleph2In M, dom (apply e ξ) ⊆ U := fun ξ hξ x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply domMap ξ, mem_ran.mpr ⟨ξ, pair_apply_mem
      (isFunction_of_isFunc hDomMapFunc) (by rw [dom_eq_of_isFunc hDomMapFunc]; exact hξ)⟩,
      (hDomMapApp ξ hξ).symm ▸ hx⟩
  have hFFunc : ZFSet.IsFunc (aleph2In M) C2 F := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    let p := apply e ξ
    have hpA : p ∈ A := apply_mem_codomain heInj.1 hξ
    have hξp : ZFSet.pair ξ p ∈ e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      (by rw [dom_eq_of_isFunc heInj.1]; exact hξ)
    obtain ⟨hpM, hpSub, hpFn, hpDomCnt⟩ := (mem_addOmega1Poset_P hκM).mp (hAAnti.1 hpA)
    let g := ZFSet.sep (fun z => ∃ x ∈ U, ∃ u ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair x u ∈ ι ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b)
      (ZFSet.prod (aleph2In M) (zfNat.{u} 2))
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ u ∈ ρ 2, ∃ b ∈ ρ 3,
            ZFSet.pair x u ∈ ρ 4 ∧ ZFSet.pair x b ∈ ρ 5 ∧ ρ 0 = ZFSet.pair u b) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.pair_mem 2 1 7).and
            ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 1 0 3)))))
      have hD1 := hRaw.toDefinable1 (M := M) [U, aleph2In M, zfNat.{u} 2, ι, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h2M hTwoM)
    have hgFn : IsFunction g := by
      refine ⟨fun z hz => by
          obtain ⟨_, _, _, u, _, b, _, _, _, rfl⟩ := ZFSet.mem_sep.mp hz; exact ⟨u, b, rfl⟩,
        fun u b₁ b₂ h1 h2 => ?_⟩
      obtain ⟨_, x₁, hx₁, u₁, hu₁, _, _, hι1, hp1, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, x₂, hx₂, _, _, _, _, hι2, hp2, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      rw [hιInj.2 x₁ hx₁ x₂ hx₂ u hu₁ hι1 hι2] at hp1
      exact hpFn.2 x₂ b₁ b₂ hp1 hp2
    have hgDomCnt : IsCountableIn M (dom g) := by
      let surj := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ u ∈ dom g, pr = ZFSet.pair x u ∧
        ZFSet.pair x u ∈ ι) (ZFSet.prod (dom p) (dom g))
      have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans (dom_mem hpM) (Delta0Pred.bex_const hTrans (dom_mem hgM)
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ])
          (TransitiveModel.prod_mem (dom_mem hpM) (dom_mem hgM))
      refine isCountableIn_of_hasSurjectionIn (dom_mem hgM) (dom_mem hpM)
        ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun u hu => ?_⟩ hpDomCnt
      · obtain ⟨b, hxb⟩ := mem_dom.mp hx
        have hxU := hDomSubU ξ hξ hx
        have hb2 := (ZFSet.pair_mem_prod.mp (hpSub hxb)).2
        obtain ⟨u, hxu, huu⟩ := hιInj.1.2 x hxU
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        have huDom : u ∈ dom g := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu2, hb2⟩, x, hxU, u, hu2, b, hb2, hxu, hxb, rfl⟩⟩
        refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, huDom⟩,
          x, hx, u, huDom, rfl, hxu⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hxu'⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hxu'
      · obtain ⟨b, hub⟩ := mem_dom.mp hu
        obtain ⟨_, x, _, _, _, _, _, hxu, hxb, hEq⟩ := ZFSet.mem_sep.mp hub
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨x, mem_dom.mpr ⟨b, hxb⟩, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hxb⟩, hu⟩, x, mem_dom.mpr ⟨b, hxb⟩, u, hu,
            rfl, hxu⟩⟩
    have hgC2 : g ∈ C2 :=
      (mem_cntPartialFunsIn h2M hTwoM).mpr ⟨hgM, ZFSet.sep_subset, hgFn, hgDomCnt⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hgC2⟩, ξ, hξ, g, hgC2, rfl,
      p, hpA, hξp, fun z hz => (ZFSet.mem_sep.mp hz).2, fun x hx u hu b hb hxu hxb =>
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩, x, hx, u, hu, b, hb, hxu, hxb, rfl⟩⟩,
      fun g' hg' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, p', _, hξp', hFwd, hBwd⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hp'Eq : p' = p := (isFunction_of_isFunc heInj.1).2 ξ p' p hξp' hξp
    subst hp'Eq
    ext z; rw [ZFSet.mem_sep]
    exact ⟨fun hz => let ⟨x, hx, u, hu, b, hb, hxu, hxb, hE⟩ := hFwd z hz
        ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩, x, hx, u, hu, b, hb, hxu, hxb, hE⟩,
      fun ⟨_, x, hx, u, hu, b, hb, hxu, hxb, hE⟩ => hE ▸ hBwd x hx u hu b hb hxu hxb⟩
  refine ⟨F, hFM, hFFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ hne => ?_⟩
  have hPair1 := pair_apply_mem (isFunction_of_isFunc hFFunc)
    (by rw [dom_eq_of_isFunc hFFunc]; exact hξ₁)
  have hPair2 := pair_apply_mem (isFunction_of_isFunc hFFunc)
    (by rw [dom_eq_of_isFunc hFFunc]; exact hξ₂)
  obtain ⟨_, _, _, _, _, hE1, p₁, hp₁A, hξ₁p₁, _, hBwd1⟩ := ZFSet.mem_sep.mp hPair1
  obtain ⟨rfl, hGEq1⟩ := ZFSet.pair_inj.mp hE1
  obtain ⟨_, _, _, _, _, hE2, p₂, hp₂A, hξ₂p₂, _, hBwd2⟩ := ZFSet.mem_sep.mp hPair2
  obtain ⟨rfl, hGEq2⟩ := ZFSet.pair_inj.mp hE2
  have hpNe : p₁ ≠ p₂ := fun hEq => hne (heInj.2 ξ₁ hξ₁ ξ₂ hξ₂ p₁ hp₁A hξ₁p₁ (hEq ▸ hξ₂p₂))
  have hNotAgree : ¬ ∀ x b₁ b₂, ZFSet.pair x b₁ ∈ p₁ → ZFSet.pair x b₂ ∈ p₂ → b₁ = b₂ :=
    fun hAg => hAAnti.2 p₁ hp₁A p₂ hp₂A hpNe
      (addOmega1Poset_union_compat hκM (hAAnti.1 hp₁A) (hAAnti.1 hp₂A) hAg)
  push Not at hNotAgree
  obtain ⟨x, b₁, b₂, h1, h2, hbNe⟩ := hNotAgree
  have hp₁Eq : p₁ = apply e ξ₁ := (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξ₁p₁).symm
  have hxU : x ∈ U := hDomSubU ξ₁ hξ₁ (hp₁Eq ▸ mem_dom.mpr ⟨b₁, h1⟩)
  have hb₁2 := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P hκM).mp (hAAnti.1 hp₁A)).2.1 h1)).2
  have hb₂2 := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P hκM).mp (hAAnti.1 hp₂A)).2.1 h2)).2
  obtain ⟨u, hxu, _⟩ := hιInj.1.2 x hxU
  have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
  exact ⟨u, hu2, b₁, hb₁2, b₂, hb₂2, hGEq1 ▸ hBwd1 x hxU u hu2 b₁ hb₁2 hxu h1,
    hGEq2 ▸ hBwd2 x hxU u hu2 b₂ hb₂2 hxu h2, hbNe⟩

/-- **Under `CH`, `Add(ω₁, κ)` Has the `ℵ₂`-cc**: every antichain `A ∈ M` of `Add(ω₁, κ)` has size
`≤ ℵ₁^M`. -/
theorem addOmega1Poset_aleph2_cc_of_ch (hCH : CHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasAleph2CC M (addOmega1Poset M κ hκM) := by
  intro A hAM hAAnti
  by_contra hNotInj
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hAM h1M hNotInj
  obtain ⟨F, hFM, hFFunc, hFDisj⟩ := b2_addOmega1_cc_reindex_to_aleph2 hκM hAM hAAnti heM heInj
  obtain ⟨γ, hγFuns, hγMono, hγDom, hγRefl⟩ := b2_addOmega1_cc_closing_chain hCH hFM hFFunc
  obtain ⟨hγM, hγFunc⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hγFuns
  -- `γStar = sUnion (ran γ) ∈ ω₂`.
  have hRanγInj1 : HasInjectionIn M (ran γ) (aleph1In M) :=
    hasInjectionIn_of_hasSurjectionIn (ran_mem hγM) h1M
      ⟨γ, hγM, ⟨fun z hz => by
        obtain ⟨α, hα, d, _, rfl⟩ := ZFSet.mem_prod.mp (hγFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, hγFunc.2⟩,
        fun d hd => let ⟨α, hαd⟩ := mem_ran.mp hd
          ⟨α, (ZFSet.pair_mem_prod.mp (hγFunc.1 hαd)).1, hαd⟩⟩
  have hRanγSub : ran γ ⊆ aleph2In M := fun d hd =>
    let ⟨_, hαd⟩ := mem_ran.mp hd; (ZFSet.pair_mem_prod.mp (hγFunc.1 hαd)).2
  let γStar := ZFSet.sUnion (ran γ)
  have hγStarM : γStar ∈ M := TransitiveModel.sUnion_mem (ran_mem hγM)
  have hγStarOrd : ZFSet.IsOrdinal γStar := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr
        ⟨d, hd, (isOrdinal_aleph2In.mem (hRanγSub hd)).isTransitive _ hxd hy⟩
    · obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem (hRanγSub hd)).mem hxd
  have hγStar2 : γStar ∈ aleph2In M := by
    obtain ⟨δ, hδ2, hδBound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hγM) hRanγSub hRanγInj1
    have hSubδ : γStar ⊆ δ := fun x hx => by
      obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem hδ2).isTransitive _ (hδBound hd) hxd
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd (isOrdinal_aleph2In.mem hδ2) with
      hlt | rfl | hgt
    · exact isOrdinal_aleph2In.isTransitive _ hδ2 hlt
    · exact hδ2
    · exact (ZFSet.mem_irrefl _ (hSubδ hgt)).elim
  have hγSubStar : ∀ α ∈ aleph1In M, apply γ α ⊆ γStar := fun α hα x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply γ α, mem_ran.mpr ⟨α, pair_apply_mem (isFunction_of_isFunc hγFunc)
      (by rw [dom_eq_of_isFunc hγFunc]; exact hα)⟩, hx⟩
  -- `dom (apply F γStar) ∩ γStar` is countable, so bounded below `apply γ α₀` for some `α₀ ∈ ω₁`.
  have hFS := (mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hγStar2)
  let D := dom (apply F γStar) ∩ γStar
  have hDM : D ∈ M := TransitiveModel.inter_mem (dom_mem hFS.1) hγStarM
  have hDCnt : IsCountableIn M D :=
    isCountableIn_of_subset hDM (dom_mem hFS.1) (fun x hx => (ZFSet.mem_inter.mp hx).1) hFS.2.2.2
  -- For each `u ∈ D`, pick the least `α ∈ ω₁` with `u ∈ apply γ α`; the image is countable in `ω₁`.
  let hits := ZFSet.sep (fun α => ∃ u ∈ D, (∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d) ∧
    ∀ β ∈ α, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d') (aleph1In M)
  have hHitsM : hits ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, (∃ d ∈ ran (ρ 2), ZFSet.pair (ρ 0) d ∈ ρ 2 ∧ u ∈ d) ∧
          ∀ β ∈ ρ 0, ∀ d' ∈ ran (ρ 2), ZFSet.pair β d' ∈ ρ 2 → ¬ (u ∈ d')) :=
      PureDelta0.bex 1 ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.mem 1 0))).and
        (PureDelta0.ball 1 (PureDelta0.ball_ran 4
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 2 0).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [D, γ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      h1M
  have hHitsCnt : IsCountableIn M hits := by
    let g := ZFSet.sep (fun pr => ∃ u ∈ D, ∃ α ∈ hits, pr = ZFSet.pair u α ∧
      (∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d) ∧
      ∀ β ∈ α, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d') (ZFSet.prod D hits)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ u ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair u α ∧
            (∃ d ∈ ran (ρ 3), ZFSet.pair α d ∈ ρ 3 ∧ u ∈ d) ∧
            ∀ β ∈ α, ∀ d' ∈ ran (ρ 3), ZFSet.pair β d' ∈ ρ 3 → ¬ (u ∈ d')) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.mem 2 0))).and
           (PureDelta0.ball 0 (PureDelta0.ball_ran 6
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 3 0).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, hits, γ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hDM hHitsM)
    refine isCountableIn_of_hasSurjectionIn hHitsM hDM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun u huD => ?_⟩, fun α hα => ?_⟩ hDCnt
    · obtain ⟨d₁, hd₁Ran, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
      obtain ⟨α₁, hα₁d₁⟩ := mem_ran.mp hd₁Ran
      have hα₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hα₁d₁)).1
      let S : Set Ordinal.{u} :=
        { δ | ∃ α ∈ aleph1In M, δ = α.rank ∧ ∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d }
      have hSne : S.Nonempty := ⟨α₁.rank, α₁, hα₁1, rfl, d₁, hd₁Ran, hα₁d₁, hud₁⟩
      obtain ⟨α₀, hα₀1, hα₀r, d₀, hd₀Ran, hα₀d₀, hud₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin₀ : ∀ β ∈ α₀, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d' :=
        fun β hβ d' hd'Ran hβd' hud' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β, isOrdinal_aleph1In.isTransitive _ hα₀1 hβ, rfl, d', hd'Ran, hβd', hud'⟩
          (hα₀r ▸ ZFSet.rank_lt_of_mem hβ)
      have hα₀H : α₀ ∈ hits := ZFSet.mem_sep.mpr ⟨hα₀1, u, huD, ⟨d₀, hd₀Ran, hα₀d₀, hud₀⟩, hMin₀⟩
      refine ⟨α₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hα₀H⟩, u, huD, α₀, hα₀H, rfl,
        ⟨d₀, hd₀Ran, hα₀d₀, hud₀⟩, hMin₀⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, hα'H, hEq, ⟨d', hd'Ran, hα'd', hud'⟩, hMin'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hα'H).1) (isOrdinal_aleph1In.mem hα₀1) with
        hlt | rfl | hgt
      · exact (hMin₀ α' hlt d' hd'Ran hα'd' hud').elim
      · rfl
      · exact (hMin' α₀ hgt d₀ hd₀Ran hα₀d₀ hud₀).elim
    · obtain ⟨_, u, huD, hHit, hMin⟩ := ZFSet.mem_sep.mp hα
      exact ⟨u, huD, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hα⟩, u, huD, α, hα, rfl, hHit, hMin⟩⟩
  obtain ⟨α₀, hα₀1, hα₀Bound⟩ :=
    exists_bound_of_isCountableIn_aleph1 hHitsM ZFSet.sep_subset hHitsCnt
  -- Every `u ∈ D` belongs to `apply γ α₀`!
  have hDSubγ : D ⊆ apply γ α₀ := by
    intro u huD
    obtain ⟨d₁, hd₁Ran, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
    obtain ⟨α₁, hα₁d₁⟩ := mem_ran.mp hd₁Ran
    have hα₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hα₁d₁)).1
    let S : Set Ordinal.{u} :=
      { δ | ∃ α ∈ aleph1In M, δ = α.rank ∧ ∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d }
    have hSne : S.Nonempty := ⟨α₁.rank, α₁, hα₁1, rfl, d₁, hd₁Ran, hα₁d₁, hud₁⟩
    obtain ⟨β, hβ1, hβr, d, hdRan, hβd, hud⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hβHits : β ∈ hits := ZFSet.mem_sep.mpr ⟨hβ1, u, huD, ⟨d, hdRan, hβd, hud⟩,
      fun β' hβ' d' hd'Ran hβ'd' hud' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨β', isOrdinal_aleph1In.isTransitive _ hβ1 hβ', rfl, d', hd'Ran, hβ'd', hud'⟩
        (hβr ▸ ZFSet.rank_lt_of_mem hβ')⟩
    have hβα₀ := hα₀Bound β hβHits
    have hdEq : d = apply γ β := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hβd).symm
    exact (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hα₀1)).isTransitive _
      (hγMono α₀ hα₀1 β hβα₀) (hdEq ▸ hud)
  -- Apply `hγRefl` at `α₁ = α₀ + 1` and `hγDom` at `α₂ = α₀ + 2`!
  let α₁ := insert α₀ α₀
  let α₂ := insert α₁ α₁
  have hα₁1 : α₁ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α₀ hα₀1
  have hα₂1 : α₂ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α₁ hα₁1
  obtain ⟨ξ, hξγ₁, hRefl⟩ := hγRefl α₁ hα₁1 α₀ (ZFSet.mem_insert _ _) γStar hγStar2
  have hξ2 : ξ ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ (apply_mem_codomain hγFunc hα₁1) hξγ₁
  have hξLtStar : ξ ∈ γStar := hγSubStar α₂ hα₂1
    ((isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hα₂1)).isTransitive _
      (hγMono α₂ hα₂1 α₁ (ZFSet.mem_insert _ _)) hξγ₁)
  have hξNe : ξ ≠ γStar := fun hEq => ZFSet.mem_irrefl γStar (hEq ▸ hξLtStar)
  obtain ⟨u, hu2, b₁, hb₁2, b₂, hb₂2, huF₁, huF₂, hbNe⟩ := hFDisj ξ hξ2 γStar hγStar2 hξNe
  have huγ₂ : u ∈ apply γ α₂ := hγDom α₂ hα₂1 α₁ (ZFSet.mem_insert _ _) ξ hξγ₁
    (ZFSet.pair u b₁) huF₁ u hu2 b₁ hb₁2 rfl
  have huStar : u ∈ γStar := hγSubStar α₂ hα₂1 huγ₂
  have huD : u ∈ D := ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨b₂, huF₂⟩, huStar⟩
  have huF₁' : ZFSet.pair u b₂ ∈ apply F ξ :=
    hRefl (ZFSet.pair u b₂) huF₂ ⟨u, hDSubγ huD, b₂, hb₂2, rfl⟩
  have hFξFn := ((mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hξ2)).2.2.1
  exact hbNe (hFξFn.2 u b₁ b₂ huF₁ huF₁')

private theorem b2_addOmega1_dense_split_pair {κ ξ₁ ξ₂ : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₁ : ξ₁ ∈ κ) (hξ₂ : ξ₂ ∈ κ) (hne : ξ₁ ≠ ξ₂) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) (addOmega1Poset M κ hκM).P
    D ∈ M ∧ (addOmega1Poset M κ hκM).IsDense D := by
  let poset := addOmega1Poset M κ hκM
  have hTransM := TransitiveModel.trans (M := M)
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M' : aleph1In M ∈ M := aleph1In_mem
  have h0M : zfNat.{u} 0 ∈ M := hTransM hWM (zfNat_mem_omega 0)
  have h1NumM : zfNat.{u} 1 ∈ M := hTransM hWM (zfNat_mem_omega 1)
  have h2NumM : zfNat.{u} 2 ∈ M := hTransM hWM (zfNat_mem_omega 2)
  let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M,
    ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
    ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair (ρ 2) α) ∧
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 5) ∧ u = ZFSet.pair (ρ 3) α)) :=
      PureDelta0.bex 1
        ((PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 8 2).and (PureDelta0.isPair 6 3 0))))).and
         (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 9 2).and (PureDelta0.isPair 7 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, ξ₁, ξ₂, zfNat.{u} 1, zfNat.{u} 0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M'
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂
        · exact h1NumM
        · exact h0M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) poset.P_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun _ => and_congr ?_ ?_
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₁ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₁ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₂ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₂ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpSub, hpFn, hpDomCnt⟩ := (mem_addOmega1Poset_P hκM).mp hpP
  let used := ZFSet.sep (fun α => ZFSet.pair ξ₁ α ∈ dom p ∨ ZFSet.pair ξ₂ α ∈ dom p) (aleph1In M)
  have hUsedM : used ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) b) ∨
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 3) (ρ 0)) b)) :=
      have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
        (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
          (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
      (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 4 2 0 1))).or
        (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 5 2 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [p, ξ₁, ξ₂, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hpM
      · exact hTransM hκM hξ₁
      · exact hTransM hκM hξ₂
      · exact h2NumM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1M'
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      mem_dom]
    refine or_congr ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
      ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
  have hUsedCnt : IsCountableIn M used := by
    let domP0 := ZFSet.sep (fun x => ∃ α ∈ used, x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)
      (dom p)
    have hDP0M : domP0 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) α ∨ ρ 0 = ZFSet.pair (ρ 3) α) :=
        PureDelta0.bex 1 ((PureDelta0.isPair 3 0 1).or (PureDelta0.isPair 4 0 1))
      have hD1 := hRaw.toDefinable1 (M := M) [used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (dom_mem hpM)
    let surj' := ZFSet.sep (fun pr => ∃ x ∈ domP0, ∃ α ∈ used, pr = ZFSet.pair x α ∧
      (x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)) (ZFSet.prod domP0 used)
    have hSurj'M : surj' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair x α ∧
            (x = ZFSet.pair (ρ 3) α ∨ x = ZFSet.pair (ρ 4) α)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.isPair 5 0 1).or (PureDelta0.isPair 6 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [domP0, used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hDP0M
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDP0M hUsedM)
    refine isCountableIn_of_hasSurjectionIn hUsedM hDP0M
      ⟨surj', hSurj'M, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun α hα => ?_⟩
      (isCountableIn_of_subset hDP0M (dom_mem hpM) ZFSet.sep_subset hpDomCnt)
    · obtain ⟨_, α, hαU, hEq⟩ := ZFSet.mem_sep.mp hx
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hαU⟩,
        x, hx, α, hαU, rfl, hEq⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, hEq'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hEq with rfl | rfl <;> rcases hEq' with h | h
      · exact (ZFSet.pair_inj.mp h).2.symm
      · exact (hne (ZFSet.pair_inj.mp h).1).elim
      · exact (hne (ZFSet.pair_inj.mp h).1.symm).elim
      · exact (ZFSet.pair_inj.mp h).2.symm
    · obtain ⟨_, h1 | h2⟩ := ZFSet.mem_sep.mp hα
      · have hx : ZFSet.pair ξ₁ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h1, α, hα, Or.inl rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inl rfl⟩⟩
      · have hx : ZFSet.pair ξ₂ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h2, α, hα, Or.inr rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inr rfl⟩⟩
  obtain ⟨α, hα1, hαFresh⟩ : ∃ α ∈ aleph1In M, α ∉ used := by
    by_contra hAll; push Not at hAll
    exact not_isCountableIn_aleph1In (isCountableIn_of_subset h1M' hUsedM hAll hUsedCnt)
  have hαM := hTransM h1M' hα1
  have hNot1 : ZFSet.pair ξ₁ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inl h⟩)
  have hNot2 : ZFSet.pair ξ₂ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inr h⟩)
  let e1 := ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1)
  let e2 := ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0)
  let q := insert e1 (insert e2 p)
  have he1M : e1 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM) h1NumM
  have he2M : e2 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) h0M
  have hqM : q ∈ M := TransitiveModel.insert_mem he1M (TransitiveModel.insert_mem he2M hpM)
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁, hα1⟩,
        zfNat_mem_iff.mpr (by omega)⟩
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₂, hα1⟩,
          zfNat_mem_iff.mpr (by omega)⟩
      · exact hpSub hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ⟨_, _, rfl⟩
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
          · exact ⟨_, _, rfl⟩
          · exact hpFn.1 z hzp,
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₂, h2⟩)).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₁, h1⟩)).elim
    · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; exact (hNot2 (mem_dom.mpr ⟨y₂, h2⟩)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; exact (hNot2 (mem_dom.mpr ⟨y₁, h1⟩)).elim
      · exact hpFn.2 x y₁ y₂ h1 h2
  have hDomqEq : dom q = insert (ZFSet.pair ξ₁ α) (insert (ZFSet.pair ξ₂ α) (dom p)) := by
    ext x; simp only [mem_dom, q, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨y, h | h | h⟩
      · exact Or.inl (ZFSet.pair_inj.mp h).1
      · exact Or.inr (Or.inl (ZFSet.pair_inj.mp h).1)
      · exact Or.inr (Or.inr ⟨y, h⟩)
    · rintro (rfl | rfl | ⟨y, hy⟩)
      · exact ⟨zfNat 1, Or.inl rfl⟩
      · exact ⟨zfNat 0, Or.inr (Or.inl rfl)⟩
      · exact ⟨y, Or.inr (Or.inr hy)⟩
  have hqDomCnt : IsCountableIn M (dom q) := by
    rw [hDomqEq]
    exact isCountableIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM)
      (TransitiveModel.insert_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM))
      (isCountableIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM)
        hpDomCnt)
  have hqP : q ∈ poset.P := (mem_addOmega1Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hqDomCnt⟩
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _,
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩,
    (addOmega1Poset_le_iff hκM).mpr ⟨hqP, hpP, fun z hz =>
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩⟩

/-- **Adding `κ` Subsets of `ω₁`**: forcing over `M : CTM` with `Add(ω₁, κ)` produces an injection
`κ ↪ 𝒫^{M[G]}(ω₁^{M[G]})` in `M[G]`. -/
theorem addOmega1Poset_adds_kappa_subsets (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G) :
    let MG := (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG (aleph1In MG)) := by
  let poset := addOmega1Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hClosed : IsCountablyClosedIn M.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have hGSetMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hMemGSet : ∀ p, p ∈ genericSet poset G ↔ p ∈ G := fun p => mem_genericSet hG.subset
  -- `U = ⋃ G ∈ MG` is a partial function `(κ × ω₁^M) ⇀ 2`.
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1MG : aleph1In MG ∈ MG := aleph1In_mem
  have h1M : aleph1In M.carrier ∈ MG := h1Eq ▸ h1MG
  have hOneMG : zfNat.{u} 1 ∈ MG := hTransMG hW (zfNat_mem_omega 1)
  have hU_MG : ZFSet.sUnion (genericSet poset G) ∈ MG := TransitiveModel.sUnion_mem hGSetMG
  let U := ZFSet.sUnion (genericSet poset G)
  have hP1MG := TransitiveModel.powersetIn_mem (M := MG) h1MG
  -- Define `Φ : κ → 𝒫^{MG}(ω₁^{MG})` sending `ξ ↦ { α ∈ ω₁^{MG} | pair (pair ξ α) 1 ∈ U }`.
  let Φ := ZFSet.sep (fun pr => ∃ ξ ∈ κ, ∃ S ∈ TransitiveModel.powersetIn MG (aleph1In MG),
    pr = ZFSet.pair ξ S ∧ ∀ α ∈ aleph1In MG,
      α ∈ S ↔ ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U)
    (ZFSet.prod κ (TransitiveModel.powersetIn MG (aleph1In MG)))
  have hΦM : Φ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=κ, 2=𝒫(ω₁), 3=ω₁, 4=1, 5=U`
        ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧ ∀ α ∈ ρ 3,
          α ∈ S ↔ ∃ z ∈ ρ 5, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair ξ α) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 8 (PureDelta0.bex 0 (PureDelta0.bex 0
            ((PureDelta0.isPair 0 10 2).and (PureDelta0.isPair 5 3 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [κ, TransitiveModel.powersetIn MG (aleph1In MG), aleph1In MG, zfNat.{u} 1, U] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hκMG hP1MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun S =>
      and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun α =>
      imp_congr_right fun _ => iff_congr Iff.rfl ⟨?_, ?_⟩
    · rintro ⟨z, hzU, _, _, u, _, rfl, rfl⟩; exact hzU
    · intro hzU
      exact ⟨ZFSet.pair (ZFSet.pair ξ α) (zfNat 1), hzU, {ZFSet.pair ξ α},
        ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
  -- `U` is a function (since `G` is directed!).
  have hUFn : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ U → ZFSet.pair x y₂ ∈ U → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    obtain ⟨p₁, hp₁, hx1⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨p₂, hp₂, hx2⟩ := ZFSet.mem_sUnion.mp h2
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.directed ((hMemGSet p₁).mp hp₁) ((hMemGSet p₂).mp hp₂)
    have : TransitiveModel M.carrier := M.model
    have hrFn := ((mem_addOmega1Poset_P hκM).mp (hG.subset hrG)).2.2.1
    exact hrFn.2 x y₁ y₂ (((addOmega1Poset_le_iff hκM).mp hrp₁).2.2 hx1)
      (((addOmega1Poset_le_iff hκM).mp hrp₂).2.2 hx2)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun ξ hξκ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ S _ h1 h2 => ?_⟩
  · let Aξ := ZFSet.sep (fun α => ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U) (aleph1In MG)
    have hAξM : Aξ ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 1, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 2) ∧ u = ZFSet.pair (ρ 3) (ρ 0)) :=
        PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 5 2).and (PureDelta0.isPair 6 3 0))))
      have hD1 := hRaw.toDefinable1 (M := MG) [U, zfNat.{u} 1, ξ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hU_MG
        · exact hOneMG
        · exact hTransMG hκMG hξκ)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1MG
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine ⟨?_, fun hz =>
        ⟨ZFSet.pair (ZFSet.pair ξ (ρ 0)) (zfNat 1), hz, {ZFSet.pair ξ (ρ 0)},
          ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ (ρ 0),
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
      rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz
    have hAξP : Aξ ∈ TransitiveModel.powersetIn MG (aleph1In MG) :=
      (TransitiveModel.mem_powersetIn h1MG).mpr ⟨hAξM, ZFSet.sep_subset⟩
    refine ⟨Aξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hAξP⟩, ξ, hξκ, Aξ, hAξP, rfl,
      fun α hα => by simp [Aξ, hα]⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, hS'P, hEq, hIff'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hS'Sub := ((TransitiveModel.mem_powersetIn h1MG).mp hS'P).2
    ext α; rw [ZFSet.mem_sep]
    exact ⟨fun hα => ⟨hS'Sub hα, (hIff' α (hS'Sub hα)).mp hα⟩,
      fun ⟨hα1, hIn⟩ => (hIff' α hα1).mpr hIn⟩
  · -- Injectivity: for `ξ₁ ≠ ξ₂`, density gives `α ∈ ω₁^M` with
    -- `((ξ₁, α), 1) ∈ U` and `((ξ₂, α), 0) ∈ U`.
    by_contra hne
    obtain ⟨_, _, _, _, _, hE1, hIff1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, hIff2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    have hWitness : ∃ p ∈ G, ∃ α ∈ aleph1In M.carrier,
        ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p := by
      obtain ⟨hDM, hDDense⟩ := b2_addOmega1_dense_split_pair (M := M.carrier) hκM hξ₁ hξ₂ hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩
    obtain ⟨p, hpG, α, hα1, h1p, h2p⟩ := hWitness
    have hα1MG : α ∈ aleph1In MG := h1Eq.symm ▸ hα1
    have h1U : ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h1p⟩
    have h2U : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h2p⟩
    have hαS : α ∈ S := (hIff1 α hα1MG).mpr h1U
    have h2U1 : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 1) ∈ U := (hIff2 α hα1MG).mp hαS
    have h10 : zfNat.{u} 1 = zfNat.{u} 0 := hUFn _ _ _ h2U1 h2U
    exact Nat.one_ne_zero (zfNat_injective h10)

end AddOmega1Aleph2CC

end AddOmega1AndAleph2CC

/-! ### Models 5a and 5b -/

section Models5aAnd5b

section CHCardinalBounds

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CH`, `|cntSubsetsIn M ω₂| ≤ ℵ₂` inside `M` (without needing `GCH`). -/
private theorem b2_hasInjectionIn_cntSubsets_aleph2_of_ch (hCH : CHIn M) :
    HasInjectionIn M (cntSubsetsIn M (aleph2In M)) (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hC2M : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  -- `F : ω₂ → 𝒫(cntSubsetsIn M ω₂)` sends `δ ↦ { S ∈ cntSubsetsIn M ω₂ | S ⊆ δ }`.
  let F := ZFSet.sep (fun pr => ∃ δ ∈ aleph2In M,
    ∃ B ∈ TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)), pr = ZFSet.pair δ B ∧
      ∀ S ∈ cntSubsetsIn M (aleph2In M), S ∈ B ↔ S ⊆ δ)
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M))))
  have hPC2M := TransitiveModel.powersetIn_mem hC2M
  have hFM : F ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans h2M (Delta0Pred.bex_const hTrans hPC2M
      ((Delta0Pred.isPair hTrans hNe 1 0 2).and
        (Delta0Pred.ball_const hTrans hC2M
          ((Delta0Pred.mem hNe 0 1).iff (Delta0Pred.subset hTrans hNe 0 2)))))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem h2M hPC2M)
  have hFFunc :
      ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)))
        F := by
    refine ⟨ZFSet.sep_subset, fun δ hδ2 => ?_⟩
    have hδM := hTrans h2M hδ2
    let Bδ := ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M))
    have hBδM : Bδ ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.subset hTrans hNe 1 0).spec hδM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hC2M
    have hBδP : Bδ ∈ TransitiveModel.powersetIn M (cntSubsetsIn M (aleph2In M)) :=
      (TransitiveModel.mem_powersetIn hC2M).mpr ⟨hBδM, ZFSet.sep_subset⟩
    refine ⟨Bδ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ2, hBδP⟩, δ, hδ2, Bδ, hBδP, rfl,
      fun S hS => by simp [Bδ, hS]⟩, fun B' hB' => ?_⟩
    obtain ⟨_, _, _, _, hB'P, hEq, hIff'⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hB'Sub := ((TransitiveModel.mem_powersetIn hC2M).mp hB'P).2
    ext S; rw [ZFSet.mem_sep]
    exact ⟨fun hS => ⟨hB'Sub hS, (hIff' S (hB'Sub hS)).mp hS⟩,
      fun ⟨hSC, hSub⟩ => (hIff' S hSC).mpr hSub⟩
  have hFApp : ∀ δ ∈ aleph2In M,
      apply F δ = ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M)) :=
    fun δ hδ2 => by
      have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc)
        (by rw [dom_eq_of_isFunc hFFunc]; exact hδ2)
      obtain ⟨_, _, _, _, hBP, hEq, hIff⟩ := ZFSet.mem_sep.mp hPair
      obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hEq
      have hBSub := ((TransitiveModel.mem_powersetIn hC2M).mp hBP).2
      rw [hBEq]; ext S; rw [ZFSet.mem_sep]
      exact ⟨fun hS => ⟨hBSub hS, (hIff S (hBSub hS)).mp hS⟩,
        fun ⟨hSC, hSub⟩ => (hIff S hSC).mpr hSub⟩
  -- Every `S ∈ cntSubsetsIn M ω₂` is bounded below some `δ ∈ ω₂`.
  have hSubU : cntSubsetsIn M (aleph2In M) ⊆ ZFSet.sUnion (ran F) := fun S hS => by
    obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn h2M).mp hS
    have hSInj1 : HasInjectionIn M S (aleph1In M) :=
      hasInjectionIn_trans hSM hW h1M hSCnt
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
    obtain ⟨δ, hδ2, hδBound⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hSM hSSub hSInj1
    have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc)
      (by rw [dom_eq_of_isFunc hFFunc]; exact hδ2)
    refine ZFSet.mem_sUnion.mpr ⟨apply F δ, mem_ran.mpr ⟨δ, hPair⟩, ?_⟩
    rw [hFApp δ hδ2]
    exact ZFSet.mem_sep.mpr ⟨hS, fun x hx => hδBound hx⟩
  -- For each `δ ∈ ω₂`, `apply F δ ↪ cntPartialFunsIn M δ 2 ↪ ω₁` via `S ↦ S × {∅}`.
  have hEach1 : ∀ δ ∈ aleph2In M, HasInjectionIn M (apply F δ) (aleph1In M) := by
    intro δ hδ2
    have hδM := hTrans h2M hδ2
    rw [hFApp δ hδ2]
    let Bδ := ZFSet.sep (fun S => S ⊆ δ) (cntSubsetsIn M (aleph2In M))
    have hBδM : Bδ ∈ M := TransitiveModel.sep_mem_of_definable
      (((Delta0Pred.subset hTrans hNe 1 0).spec hδM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hC2M
    let Cδ := cntPartialFunsIn M δ (zfNat.{u} 2)
    have hCδM : Cδ ∈ M := cntPartialFunsIn_mem hδM hTwoM
    let emb := ZFSet.sep (fun pr => ∃ S ∈ Bδ, ∃ f ∈ Cδ, pr = ZFSet.pair S f ∧
      (∀ z ∈ f, ∃ x ∈ S, z = ZFSet.pair x ∅) ∧ (∀ x ∈ S, ZFSet.pair x ∅ ∈ f)) (ZFSet.prod Bδ Cδ)
    have hEmbM : emb ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ S ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair S f ∧
            (∀ z ∈ f, ∃ x ∈ S, z = ZFSet.pair x (ρ 3)) ∧
            (∀ x ∈ S, ZFSet.pair x (ρ 3) ∈ f)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.isPair 0 7 1))).and
           (PureDelta0.ball 1 (PureDelta0.pair_mem 0 6 1)))))
      have hD1 := hRaw.toDefinable1 (M := M) [Bδ, Cδ, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hBδM hCδM)
    have hEmbInj : IsInjection Bδ Cδ emb := by
      refine ⟨⟨ZFSet.sep_subset, fun S hSB => ?_⟩, fun S₁ _ S₂ _ f _ h1 h2 => ?_⟩
      · obtain ⟨hSC, hSSub⟩ := ZFSet.mem_sep.mp hSB
        obtain ⟨hSM, _, hSCnt⟩ := (mem_cntSubsetsIn h2M).mp hSC
        let f := ZFSet.prod S {∅}
        have hfM : f ∈ M := TransitiveModel.prod_mem hSM (TransitiveModel.singleton_mem h0M)
        have hDomEq : dom f = S := by
          ext x; rw [mem_dom]; constructor
          · rintro ⟨y, hxy⟩; exact (ZFSet.pair_mem_prod.mp hxy).1
          · intro hx; exact ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩⟩
        have hfCδ : f ∈ Cδ := (mem_cntPartialFunsIn hδM hTwoM).mpr
          ⟨hfM, fun z hz => by
              obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨hSSub hx, (ZFSet.mem_singleton.mp hy) ▸
                zfNat_mem_iff.mpr (by omega : 0 < 2)⟩,
            ⟨fun z hz => let ⟨x, _, y, _, h⟩ := ZFSet.mem_prod.mp hz; ⟨x, y, h⟩,
              fun _ y₁ y₂ h1 h2 => (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h1).2).trans
                (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h2).2).symm⟩,
            hDomEq.symm ▸ hSCnt⟩
        refine ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSB, hfCδ⟩, S, hSB, f, hfCδ, rfl,
          fun z hz => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
            exact ⟨x, hx, by rw [ZFSet.mem_singleton.mp hy]⟩,
          fun x hx => ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩⟩, fun f' hf' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hf'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        ext z; rw [ZFSet.mem_prod]; constructor
        · intro hz
          obtain ⟨x, hx, rfl⟩ := hFwd z hz
          exact ⟨x, hx, ∅, ZFSet.mem_singleton.mpr rfl, rfl⟩
        · rintro ⟨x, hx, y, hy, rfl⟩; rw [ZFSet.mem_singleton.mp hy]; exact hBwd x hx
      · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        ext x; constructor
        · intro hx
          obtain ⟨x', hx', hEq⟩ := hFwd2 _ (hBwd1 x hx)
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hx'
        · intro hx
          obtain ⟨x', hx', hEq⟩ := hFwd1 _ (hBwd2 x hx)
          exact (ZFSet.pair_inj.mp hEq).1 ▸ hx'
    exact hasInjectionIn_trans hBδM hCδM h1M ⟨emb, hEmbM, hEmbInj⟩
      (b2_hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch hCH hδ2)
  have hUProd := hasInjectionIn_sUnion_of_indexed_aleph1 h2M hFM (isFunction_of_isFunc hFFunc)
    (dom_eq_of_isFunc hFFunc) hEach1
  have hProd2 : HasInjectionIn M (ZFSet.prod (aleph2In M) (aleph1In M)) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem h2M h1M) (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map h2M h1M h2M h2M (hasInjectionIn_refl h2M)
        (hasInjectionIn_of_subset h1M (isOrdinal_aleph2In.isTransitive _
          (mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In))))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  exact hasInjectionIn_trans hC2M (TransitiveModel.sUnion_mem (ran_mem hFM)) h2M
    (hasInjectionIn_of_subset hC2M hSubU)
    (hasInjectionIn_trans (TransitiveModel.sUnion_mem (ran_mem hFM))
      (TransitiveModel.prod_mem h2M h1M) h2M hUProd hProd2)

/-- Under `CH`, `|funsIn M ω ω₂| ≤ ℵ₂` inside `M` (Hausdorff's formula under `CH` alone). -/
private theorem b2_hasInjectionIn_funsIn_omega_aleph2_of_ch (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)) (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW2M := TransitiveModel.prod_mem hW h2M
  have hFW2M := TransitiveModel.funsIn_mem hW h2M
  -- Every `f ∈ funsIn M ω ω₂` is a countable subset of `ω × ω₂`, and `ω × ω₂ ↪ ω₂`!
  have hSub : TransitiveModel.funsIn M ZFSet.omega (aleph2In M) ⊆
      cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hf
    refine (mem_cntSubsetsIn hW2M).mpr ⟨hfM, hfFunc.1, ?_⟩
    -- `f` is bijective with `ω` via `n ↦ (n, f(n))`!
    let e := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ z ∈ f,
      pr = ZFSet.pair z n ∧ ∃ y ∈ aleph2In M, z = ZFSet.pair n y) (ZFSet.prod f ZFSet.omega.{u})
    have heM : e ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair z n ∧ ∃ y ∈ ρ 3, z = ZFSet.pair n y) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 0 1 2).and
          (PureDelta0.bex 5 (PureDelta0.isPair 2 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, f, aleph2In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hfM hW)
    refine ⟨e, heM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ n _ h1 h2 => ?_⟩
    · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      refine ⟨n,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hn⟩, n, hn, _, hz, rfl, y, hy, rfl⟩,
        fun n' hn' => ?_⟩
      obtain ⟨_, n'', _, _, _, hEq, y', _, hZ⟩ := ZFSet.mem_sep.mp hn'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (ZFSet.pair_inj.mp hZ).1.symm
    · obtain ⟨_, n₁, _, _, hz1, hE1, y₁, _, hZ1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, n₂, _, _, hz2, hE2, y₂, _, hZ2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      rw [hZ1] at hz1; rw [hZ2] at hz2
      rw [hZ1, hZ2, (isFunction_of_isFunc hfFunc).2 n y₁ y₂ hz1 hz2]
  have hW2Inj2 : HasInjectionIn M (ZFSet.prod ZFSet.omega (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_trans hW2M (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map hW h2M h2M h2M
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 2)) (hasInjectionIn_refl h2M))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  -- Push `cntSubsetsIn M (ω × ω₂)` into `cntSubsetsIn M ω₂` along `hW2Inj2`!
  obtain ⟨ι, hιM, hιInj⟩ := hW2Inj2
  let push := ZFSet.sep (fun pr => ∃ S ∈ cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)),
    ∃ T ∈ cntSubsetsIn M (aleph2In M), pr = ZFSet.pair S T ∧
      (∀ u ∈ T, ∃ x ∈ S, ZFSet.pair x u ∈ ι) ∧
      (∀ x ∈ S, ∀ u ∈ aleph2In M, ZFSet.pair x u ∈ ι → u ∈ T))
    (ZFSet.prod (cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)))
      (cntSubsetsIn M (aleph2In M)))
  have hCW2M := cntSubsetsIn_mem hW2M
  have hC2M := cntSubsetsIn_mem h2M
  have hPushM : push ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair S T ∧
          (∀ u ∈ T, ∃ x ∈ S, ZFSet.pair x u ∈ ρ 3) ∧
          (∀ x ∈ S, ∀ u ∈ ρ 4, ZFSet.pair x u ∈ ρ 3 → u ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
         (PureDelta0.ball 1 (PureDelta0.ball 7
           ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)), cntSubsetsIn M (aleph2In M), ι,
        aleph2In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCW2M hC2M)
  have hPushInj : IsInjection (cntSubsetsIn M (ZFSet.prod ZFSet.omega (aleph2In M)))
      (cntSubsetsIn M (aleph2In M)) push := by
    refine ⟨⟨ZFSet.sep_subset, fun S hS => ?_⟩, fun S₁ hS₁ S₂ hS₂ T _ h1 h2 => ?_⟩
    · obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn hW2M).mp hS
      let T := ZFSet.sep (fun u => ∃ x ∈ S, ZFSet.pair x u ∈ ι) (aleph2In M)
      have hTM : T ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans hSM
          (Delta0Pred.pair_mem_const hTrans (TransitiveModel.nonempty (M := M))
            hιM 0 1)).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]) h2M
      have hTCnt : IsCountableIn M T := by
        let surj := ZFSet.sep (fun pr => ∃ x ∈ S, ∃ u ∈ T, pr = ZFSet.pair x u ∧ ZFSet.pair x u ∈ ι)
          (ZFSet.prod S T)
        have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans hSM (Delta0Pred.bex_const hTrans hTM
            ((Delta0Pred.isPair hTrans (TransitiveModel.nonempty (M := M)) 1 0 2).and
              (Delta0Pred.pair_mem_const hTrans (TransitiveModel.nonempty (M := M))
                hιM 1 0)))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hSM hTM)
        refine isCountableIn_of_hasSurjectionIn hTM hSM ⟨surj, hSurjM, ⟨ZFSet.sep_subset,
          fun x hx => ?_⟩, fun u hu => ?_⟩ hSCnt
        · obtain ⟨u, hxu, huu⟩ := hιInj.1.2 x (hSSub hx)
          have huT : u ∈ T := ZFSet.mem_sep.mpr
            ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2, x, hx, hxu⟩
          refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, huT⟩, x, hx, u, huT, rfl, hxu⟩,
            fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hxu'⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hxu'
        · obtain ⟨_, x, hx, hxu⟩ := ZFSet.mem_sep.mp hu
          exact ⟨x, hx,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hu⟩, x, hx, u, hu, rfl, hxu⟩⟩
      have hTC2 : T ∈ cntSubsetsIn M (aleph2In M) :=
        (mem_cntSubsetsIn h2M).mpr ⟨hTM, ZFSet.sep_subset, hTCnt⟩
      refine ⟨T, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hTC2⟩, S, hS, T, hTC2, rfl,
        fun u hu => (ZFSet.mem_sep.mp hu).2,
        fun x hx u hu hxu => ZFSet.mem_sep.mpr ⟨hu, x, hx, hxu⟩⟩,
        fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, hT'C, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hT'Sub := ((mem_cntSubsetsIn h2M).mp hT'C).2.1
      ext u; rw [ZFSet.mem_sep]
      exact ⟨fun hu => ⟨hT'Sub hu, hFwd u hu⟩, fun ⟨hu2, x, hx, hxu⟩ => hBwd x hx u hu2 hxu⟩
    · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hS₁Sub := ((mem_cntSubsetsIn hW2M).mp hS₁).2.1
      have hS₂Sub := ((mem_cntSubsetsIn hW2M).mp hS₂).2.1
      ext x; constructor
      · intro hx
        obtain ⟨u, hxu, _⟩ := hιInj.1.2 x (hS₁Sub hx)
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        obtain ⟨x', hx', hx'u⟩ := hFwd2 u (hBwd1 x hx u hu2 hxu)
        rwa [hιInj.2 x (hS₁Sub hx) x' (hS₂Sub hx') u hu2 hxu hx'u]
      · intro hx
        obtain ⟨u, hxu, _⟩ := hιInj.1.2 x (hS₂Sub hx)
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        obtain ⟨x', hx', hx'u⟩ := hFwd1 u (hBwd2 x hx u hu2 hxu)
        rwa [hιInj.2 x (hS₂Sub hx) x' (hS₁Sub hx') u hu2 hxu hx'u]
  exact hasInjectionIn_trans hFW2M hCW2M h2M (hasInjectionIn_of_subset hFW2M hSub)
    (hasInjectionIn_trans hCW2M hC2M h2M ⟨push, hPushM, hPushInj⟩
      (b2_hasInjectionIn_cntSubsets_aleph2_of_ch hCH))

/-- Over ANY `M ⊨ CH` (without requiring `GCH`), forcing with `Add(ω, ω₂)` yields `𝔠 = ℵ₂`. -/
theorem cohenPoset_aleph2_continuumEqAleph2_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ContinuumEqAleph2In
      (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier := by
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  let MG := (M.extend poset hG).carrier
  have hccc : HasCCC M.carrier poset := cohenPoset_hasCCC (M := M.carrier) aleph2In_mem
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M poset hccc hG
  -- Ground-model bound: `funsIn M ω (antichainsIn M poset) ↪ ω₂^M`.
  obtain ⟨fW, hfWM, hfWInj, hFWM⟩ : ∃ fW ∈ M.carrier,
      IsInjection (TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset))
        (aleph2In M.carrier) fW ∧
      TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset) ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
    have hPInj : HasInjectionIn M.carrier poset.P (aleph2In M.carrier) :=
      hasInjectionIn_cohenPoset_card h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    -- Push `antichainsIn M poset ⊆ cntSubsetsIn M poset.P` into `cntSubsetsIn M ω₂ ↪ ω₂`.
    obtain ⟨ι, hιM, hιInj⟩ := hPInj
    have hAntTo2 :
        HasInjectionIn M.carrier (antichainsIn M.carrier poset) (aleph2In M.carrier) := by
      let push := ZFSet.sep (fun pr => ∃ A ∈ antichainsIn M.carrier poset,
        ∃ T ∈ cntSubsetsIn M.carrier (aleph2In M.carrier), pr = ZFSet.pair A T ∧
          (∀ u ∈ T, ∃ p ∈ A, ZFSet.pair p u ∈ ι) ∧
          (∀ p ∈ A, ∀ u ∈ aleph2In M.carrier, ZFSet.pair p u ∈ ι → u ∈ T))
        (ZFSet.prod (antichainsIn M.carrier poset) (cntSubsetsIn M.carrier (aleph2In M.carrier)))
      have hAM := antichainsIn_mem poset
      have hC2M := cntSubsetsIn_mem h2M
      have hPushM : push ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ A ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair A T ∧
              (∀ u ∈ T, ∃ p ∈ A, ZFSet.pair p u ∈ ρ 3) ∧
              (∀ p ∈ A, ∀ u ∈ ρ 4, ZFSet.pair p u ∈ ρ 3 → u ∈ T)) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
             (PureDelta0.ball 1 (PureDelta0.ball 7
               ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 0 2)))))))
        have hD1 := hRaw.toDefinable1 (M := M.carrier)
          [antichainsIn M.carrier poset, cntSubsetsIn M.carrier (aleph2In M.carrier), ι,
            aleph2In M.carrier] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hC2M)
      have hTrans := TransitiveModel.trans (M := M.carrier)
      have hNe := TransitiveModel.nonempty (M := M.carrier)
      have hPushInj : IsInjection (antichainsIn M.carrier poset)
          (cntSubsetsIn M.carrier (aleph2In M.carrier)) push := by
        refine ⟨⟨ZFSet.sep_subset, fun A hA => ?_⟩, fun A₁ hA₁ A₂ hA₂ T _ h1 h2 => ?_⟩
        · obtain ⟨hAM', hAAnti⟩ := (mem_antichainsIn poset).mp hA
          have hACnt := hccc A hAM' hAAnti
          let T := ZFSet.sep (fun u => ∃ p ∈ A, ZFSet.pair p u ∈ ι) (aleph2In M.carrier)
          have hTM : T ∈ M.carrier := TransitiveModel.sep_mem_of_definable
            ((Delta0Pred.bex_const hTrans hAM'
              (Delta0Pred.pair_mem_const hTrans hNe hιM 0 1)).toDefinable.of_iff fun _ _ => by
                simp only [envCons_zero, envCons_succ]) h2M
          have hTCnt : IsCountableIn M.carrier T := by
            let surj := ZFSet.sep (fun pr => ∃ p ∈ A, ∃ u ∈ T, pr = ZFSet.pair p u ∧
              ZFSet.pair p u ∈ ι) (ZFSet.prod A T)
            have hSurjM : surj ∈ M.carrier := TransitiveModel.sep_mem_of_definable
              ((Delta0Pred.bex_const hTrans hAM' (Delta0Pred.bex_const hTrans hTM
                ((Delta0Pred.isPair hTrans hNe 1 0 2).and
                  (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
                    simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hAM' hTM)
            refine isCountableIn_of_hasSurjectionIn hTM hAM' ⟨surj, hSurjM, ⟨ZFSet.sep_subset,
              fun p hp => ?_⟩, fun u hu => ?_⟩ hACnt
            · obtain ⟨u, hpu, huu⟩ := hιInj.1.2 p (hAAnti.1 hp)
              have huT : u ∈ T := ZFSet.mem_sep.mpr
                ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2, p, hp, hpu⟩
              refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, huT⟩, p, hp, u, huT, rfl,
                hpu⟩, fun u' hu' => ?_⟩
              obtain ⟨_, _, _, _, _, hEq, hpu'⟩ := ZFSet.mem_sep.mp hu'
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hpu'
            · obtain ⟨_, p, hp, hpu⟩ := ZFSet.mem_sep.mp hu
              exact ⟨p, hp, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hu⟩, p, hp, u, hu, rfl,
                hpu⟩⟩
          have hTC2 : T ∈ cntSubsetsIn M.carrier (aleph2In M.carrier) :=
            (mem_cntSubsetsIn h2M).mpr ⟨hTM, ZFSet.sep_subset, hTCnt⟩
          refine ⟨T, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hTC2⟩, A, hA, T, hTC2, rfl,
            fun u hu => (ZFSet.mem_sep.mp hu).2, fun p hp u hu hpu =>
              ZFSet.mem_sep.mpr ⟨hu, p, hp, hpu⟩⟩, fun T' hT' => ?_⟩
          obtain ⟨_, _, _, _, hT'C, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hT'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          have hT'Sub := ((mem_cntSubsetsIn h2M).mp hT'C).2.1
          ext u; rw [ZFSet.mem_sep]
          exact ⟨fun hu => ⟨hT'Sub hu, hFwd u hu⟩, fun ⟨hu2, p, hp, hpu⟩ => hBwd p hp u hu2 hpu⟩
        · obtain ⟨_, _, _, _, _, hE1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
          obtain ⟨_, _, _, _, _, hE2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
          have hA₁Sub := ((mem_antichainsIn poset).mp hA₁).2.1
          have hA₂Sub := ((mem_antichainsIn poset).mp hA₂).2.1
          ext p; constructor
          · intro hp
            obtain ⟨u, hpu, _⟩ := hιInj.1.2 p (hA₁Sub hp)
            have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2
            obtain ⟨p', hp', hp'u⟩ := hFwd2 u (hBwd1 p hp u hu2 hpu)
            rwa [hιInj.2 p (hA₁Sub hp) p' (hA₂Sub hp') u hu2 hpu hp'u]
          · intro hp
            obtain ⟨u, hpu, _⟩ := hιInj.1.2 p (hA₂Sub hp)
            have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpu)).2
            obtain ⟨p', hp', hp'u⟩ := hFwd1 u (hBwd2 p hp u hu2 hpu)
            rwa [hιInj.2 p (hA₂Sub hp) p' (hA₁Sub hp') u hu2 hpu hp'u]
      exact hasInjectionIn_trans hAM hC2M h2M ⟨push, hPushM, hPushInj⟩
        (b2_hasInjectionIn_cntSubsets_aleph2_of_ch hCH)
    have hFWM := TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset)
    obtain ⟨fW, hfWM, hfWInj⟩ := hasInjectionIn_trans hFWM
      (TransitiveModel.funsIn_mem TransitiveModel.omega_mem h2M) h2M
      (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem poset) h2M
        hAntTo2)
      (b2_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH)
    exact ⟨fW, hfWM, hfWInj, hFWM⟩
  have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG
    (TransitiveModel.omega_mem (M := M.carrier))
  have h2ToPowW := cohenPoset_hasInjectionIn_powersetIn_omega M (aleph2In_mem (M := M.carrier)) hG
  have : TransitiveModel MG := (M.extend poset hG).model
  refine ⟨by rw [h2Eq]; exact h2ToPowW,
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (subset_genericExtension poset hG.one_mem hFWM) aleph2In_mem h1
      ⟨fW, subset_genericExtension poset hG.one_mem hfWM, by rw [h2Eq]; exact hfWInj⟩⟩

end CHCardinalBounds

/-- **Model 5a (`L[Add(ω₁, ℵ_{ω+1})]`)**: a countable transitive model of ZFC satisfying `CH`,
`¬ (ℵ_ω ≤ 𝔠)`, `ℵ_ω ≤ 2^𝔠` (separating `2^𝔠` from `𝔠`), a normal binary Souslin tree, `𝔰 = ℵ₁`,
`𝔭 = 𝔠`, `MA(σ-centred)`, `¬ (2^{ℵ₁} = 𝔠)`, and `¬ MA(ℵ₁)`. -/
theorem exists_ctm_model5a_ch_large_power :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let κ := cardSuccIn M₀.carrier (alephOmegaIn M₀.carrier)
  have hκM : κ ∈ M₀.carrier := cardSuccIn_mem (M := M₀.carrier) alephOmegaIn_mem
  let poset := addOmega1Poset M₀.carrier κ hκM
  have hClosed : IsCountablyClosedIn M₀.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have hcc : HasAleph2CC M₀.carrier poset := addOmega1Poset_aleph2_cc_of_ch hCH₀ hκM
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let M5a := M₀.extend poset hG
  have hCH : CHIn M5a.carrier := countablyClosed_preserves_chIn M₀ poset hClosed hG hCH₀
  have hST : ExistsBinarySouslinTreeIn M5a.carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      countablyClosed_preserves_souslin_tree M₀ poset hClosed hG hT₀M hT₀⟩
  have hAωEq : alephOmegaIn M5a.carrier = alephOmegaIn M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephOmega M₀ poset hClosed hcc hG
  have hκToPow1 := addOmega1Poset_adds_kappa_subsets M₀ hκM hG
  have hPowGe : PowerContinuumGeAlephOmegaIn M5a.carrier := by
    have : TransitiveModel M5a.carrier := M5a.model
    have hAωSubκ : alephOmegaIn M5a.carrier ⊆ κ := by
      rw [hAωEq]
      have : TransitiveModel M₀.carrier := M₀.model
      exact (isOrdinal_cardSuccIn alephOmegaIn_mem).isTransitive _
        (mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn)
    have h1ToPowW : HasInjectionIn M5a.carrier (aleph1In M5a.carrier)
        (TransitiveModel.powersetIn M5a.carrier ZFSet.omega) :=
      hasInjectionIn_cardSuccIn_powersetIn TransitiveModel.omega_mem
    have hPow1ToPPW : HasInjectionIn M5a.carrier
        (TransitiveModel.powersetIn M5a.carrier (aleph1In M5a.carrier))
        (TransitiveModel.powersetIn M5a.carrier
          (TransitiveModel.powersetIn M5a.carrier ZFSet.omega)) :=
      hasInjectionIn_powersetIn_of_hasInjectionIn aleph1In_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) h1ToPowW
    exact hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension poset hG.one_mem hκM)
      (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
      (hasInjectionIn_of_subset alephOmegaIn_mem hAωSubκ)
      (hasInjectionIn_trans (subset_genericExtension poset hG.one_mem hκM)
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        hκToPow1 hPow1ToPPW)
  exact ⟨M5a, hCH,
    chIn_implies_not_continuumGeAlephOmegaIn hCH,
    hPowGe, hST,
    chIn_implies_splittingNumberEqAleph1In hCH,
    chIn_implies_pseudoIntersectionNumberEqContinuumIn hCH,
    chIn_implies_martinAxiomSigmaCentredIn hCH,
    chIn_implies_not_powerAleph1EqContinuumIn hCH,
    chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- **Model 5b (`L[Add(ω₁, ℵ₃)][Add(ω, ω₂)]`)**: two-step forcing over `L` yielding a countable
transitive model of ZFC with a normal binary Souslin tree, `𝔰 = ℵ₁`, `¬ CH`, `𝔠 = ℵ₂`,
`¬ (2^{ℵ₁} = 𝔠)` (since `ℵ₃ ≤ 2^{ℵ₁}`), `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `¬ (𝔱 = 𝔠)`, `¬ (𝔭 = 𝔠)`,
`¬ MA(σ-centred)`, and `¬ MA(ℵ₁)`. -/
theorem exists_ctm_model5b_st_s1_large_2aleph1 :
    ∃ M : CTM.{u},
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  -- Step 1: force over `L` with `Add(ω₁, ℵ₃)` to get `M₁ ⊨ CH + ST + (ℵ₃ ↪ 𝒫(ω₁))`.
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) (aleph3In_mem (M := M₀.carrier))
  have hClosed₁ : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed (aleph3In_mem (M := M₀.carrier))
  have hcc₁ : HasAleph2CC M₀.carrier pos1 :=
    addOmega1Poset_aleph2_cc_of_ch hCH₀ (aleph3In_mem (M := M₀.carrier))
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hG₁
  have hCH₁ : CHIn M₁.carrier := countablyClosed_preserves_chIn M₀ pos1 hClosed₁ hG₁ hCH₀
  have hT₁M : T₀ ∈ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem hT₀M
  have hT₁ : IsBinarySouslinTreeIn M₁.carrier T₀ :=
    countablyClosed_preserves_souslin_tree M₀ pos1 hClosed₁ hG₁ hT₀M hT₀
  have h3Eq₁ : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed₁ hcc₁ hG₁ 3
  have h3ToPow1₁ : HasInjectionIn M₁.carrier (aleph3In M₁.carrier)
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) := by
    rw [h3Eq₁]; exact addOmega1Poset_adds_kappa_subsets M₀ (aleph3In_mem (M := M₀.carrier)) hG₁
  -- Step 2: force over `M₁` with `Add(ω, ω₂^{M₁})` to get `M₂`.
  let pos2 := cohenPoset M₁.carrier (aleph2In M₁.carrier) (aleph2In_mem (M := M₁.carrier))
  have hccc₂ : HasCCC M₁.carrier pos2 := cohenPoset_hasCCC (M := M₁.carrier) aleph2In_mem
  obtain ⟨Tw₁, hTw₁M, hTw₁⟩ := chIn_implies_towerNumberEqAleph1In hCH₁
  obtain ⟨G₂, hG₂, _⟩ := exists_generic M₁ pos2 pos2.one_mem_P
  let M₂ := M₁.extend pos2 hG₂
  have h1Eq₂ : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ pos2 hccc₂ hG₂
  have h2Eq₂ : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ pos2 hccc₂ hG₂
  have h3Eq₂ : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ pos2 hccc₂ hG₂ 3
  have hST₂ : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨T₀, subset_genericExtension pos2 hG₂.one_mem hT₁M,
      cohenPoset_preserves_binarySouslinTree M₁ aleph2In_mem hG₂ hT₁M hT₁⟩
  have hS1₂ : SplittingNumberEqAleph1In M₂.carrier :=
    cohenPoset_preserves_splitting_aleph1 M₁ hCH₁ aleph2In_mem hG₂
  have hC2₂ : ContinuumEqAleph2In M₂.carrier :=
    cohenPoset_aleph2_continuumEqAleph2_of_ch M₁ hCH₁ hG₂
  have hNotCH₂ : ¬ CHIn M₂.carrier := continuumEqAleph2In_implies_not_chIn hC2₂
  have hB1₂ : BoundingNumberEqAleph1In M₂.carrier :=
    cohenPoset_preserves_boundingNumberEqAleph1 M₁ hCH₁ aleph2In_mem hG₂
  have hT1₂ : TowerNumberEqAleph1In M₂.carrier :=
    ⟨Tw₁, subset_genericExtension pos2 hG₂.one_mem hTw₁M,
      cohenPoset_preserves_omega1_tower M₁ aleph2In_mem hG₂ hTw₁M hTw₁⟩
  have hNotTC₂ : ¬ TowerNumberEqContinuumIn M₂.carrier :=
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH₂ hT1₂
  have hNotPC₂ : ¬ PseudoIntersectionNumberEqContinuumIn M₂.carrier :=
    fun hPC => hNotTC₂ (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  have hNotP1₂ : ¬ PowerAleph1EqContinuumIn M₂.carrier := by
    intro hP1
    obtain ⟨f, hfM₁, hfInj⟩ := h3ToPow1₁
    have hPowSub : TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier) ⊆
        TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier) := fun S hS => by
      have : TransitiveModel M₁.carrier := M₁.model
      have : TransitiveModel M₂.carrier := M₂.model
      obtain ⟨hSM₁, hSSub⟩ := (TransitiveModel.mem_powersetIn aleph1In_mem).mp hS
      exact (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
        ⟨subset_genericExtension pos2 hG₂.one_mem hSM₁, h1Eq₂.symm ▸ hSSub⟩
    have : TransitiveModel M₂.carrier := M₂.model
    have h3ToPow1₂ : HasInjectionIn M₂.carrier (aleph3In M₂.carrier)
        (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) :=
      hasInjectionIn_trans aleph3In_mem
        (subset_genericExtension pos2 hG₂.one_mem
          (TransitiveModel.powersetIn_mem (M := M₁.carrier) aleph1In_mem))
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        ⟨f, subset_genericExtension pos2 hG₂.one_mem hfM₁, by rw [h3Eq₂]; exact hfInj⟩
        (hasInjectionIn_of_subset
          (subset_genericExtension pos2 hG₂.one_mem
            (TransitiveModel.powersetIn_mem (M := M₁.carrier) aleph1In_mem)) hPowSub)
    have h3To2 : HasInjectionIn M₂.carrier (aleph3In M₂.carrier) (aleph2In M₂.carrier) :=
      hasInjectionIn_trans aleph3In_mem (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
        h3ToPow1₂
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hP1 hC2₂.2)
    exact not_hasInjectionIn_cardSuccIn aleph2In_mem h3To2
  exact ⟨M₂, hST₂, hS1₂, hNotCH₂, hC2₂, hNotP1₂, hB1₂, hT1₂, hNotTC₂, hNotPC₂,
    fun hMA =>
      hNotPC₂ (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1₂⟩

end Models5aAnd5b

end TopologyByExample.Forcing
