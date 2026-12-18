/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.MartinAxiomConsequences

/-!
# Cardinal Characteristics (`𝔰`, `𝔭`), `MA(σ-centred)`, and Cohen Preservation of `𝔰 = ℵ₁`

Internal definitions, ZFC implications among `CH`, `𝔰 = ℵ₁`, `𝔭 = 𝔠`, `MA(σ-centred)`,
and `MA(ℵ₁)`, and Cohen preservation `cohenPoset_preserves_splitting_aleph1`, split out
from `CountablyClosedAndCardinals.lean` so downstream forcing models compile without
depending on the full consistency-model assembly.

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
        ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, insert_empty_eq]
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
          simp only [hm, ↓reduceIte]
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

end CohenSplittingAndModels

end TopologyByExample.Forcing
