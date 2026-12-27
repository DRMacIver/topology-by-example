/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Combinatorial Consequences of Martin's Axiom at `ℵ₁`

Internal ZFC proofs that `MartinAxiomAleph1In M` implies `¬ (𝔱 = ℵ₁)`, `¬ (𝔟 = ℵ₁)`,
and Souslin's Hypothesis (`¬ ExistsBinarySouslinTreeIn M`), split out from
`MartinAxiom.lean` so they build independently of the Solovay–Tennenbaum iteration.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Section 2: Combinatorial Consequences of `MA(ℵ₁)` -/

section Consequences

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of finite subsets of `A` inside `M`. -/
def finSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => IsFiniteIn M s) (TransitiveModel.powersetIn M A)

theorem mem_finSubsetsIn {A s : ZFSet.{u}} (hA : A ∈ M) :
    s ∈ finSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold finSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hA]; tauto

theorem finSubsetsIn_mem {A : ZFSet.{u}} (hA : A ∈ M) : finSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hA)

/-- The range of any finite sequence `s : zfNat k → A` in `M` is finite in `M`. -/
theorem isFiniteIn_ran_of_finSeq {A s : ZFSet.{u}} {k : ℕ} (hA : A ∈ M)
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

/-- `finSeqs A` surjects onto `finSubsetsIn M A` inside `M` via `s ↦ ran s`. -/
private theorem hasSurjectionIn_finSeqs_finSubsetsIn {A : ZFSet.{u}} (hA : A ∈ M) :
    HasSurjectionIn M (finSeqs A) (finSubsetsIn M A) := by
  have hFM := finSeqs_mem_of_mem (M := M) hA
  have hSM := finSubsetsIn_mem (M := M) hA
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ finSeqs A, ∃ F ∈ finSubsetsIn M A,
      pr = ZFSet.pair s F ∧ (∀ x ∈ F, x ∈ ran s) ∧ (∀ x ∈ ran s, x ∈ F))
    (ZFSet.prod (finSeqs A) (finSubsetsIn M A))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧
          (∀ x ∈ F, x ∈ ran s) ∧ (∀ x ∈ ran s, x ∈ F)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
          (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs A, finSubsetsIn M A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hFM
      · exact hSM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFM hSM)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun F hF => ?_⟩
  · obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    have hsM : s ∈ M := TransitiveModel.trans hFM hs
    have hRanSub : ran s ⊆ A := fun x hx =>
      let ⟨i, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hsF.1 hix)).2
    have hRanM : ran s ∈ M := ran_mem hsM
    have hRanFin : IsFiniteIn M (ran s) := isFiniteIn_ran_of_finSeq hA hsM hsF
    have hRanIn : ran s ∈ finSubsetsIn M A := (mem_finSubsetsIn hA).mpr ⟨hRanM, hRanSub, hRanFin⟩
    refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hRanIn⟩,
      s, hs, ran s, hRanIn, rfl, fun _ h => h, fun _ h => h⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
  · obtain ⟨hFM', hFSub, n, f, hfM, hfBij⟩ := (mem_finSubsetsIn hA).mp hF
    have hfIn : f ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n,
      ⟨fun pr hpr => let ⟨i, hi, x, hx, hE⟩ := ZFSet.mem_prod.mp (hfBij.1.1.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hFSub hx⟩, hfBij.1.1.2⟩⟩
    exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hF⟩,
      f, hfIn, F, hF, rfl,
      fun x hx => let ⟨i, _, hix⟩ := hfBij.2.2 x hx; mem_ran.mpr ⟨i, hix⟩,
      fun x hx => let ⟨_, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hix)).2⟩⟩

/-- If `A ∈ M` injects into an infinite cardinal `κ ∈ M`, then `finSubsetsIn M A` injects into
`κ`. -/
theorem hasInjectionIn_finSubsetsIn {A κ : ZFSet.{u}} (hA : A ∈ M) (hκ : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega ⊆ κ) (hInj : HasInjectionIn M A κ) :
    HasInjectionIn M (finSubsetsIn M A) κ :=
  hasInjectionIn_trans (finSubsetsIn_mem hA) (finSeqs_mem_of_mem hA) hκ
    (hasInjectionIn_of_hasSurjectionIn (finSubsetsIn_mem hA) (finSeqs_mem_of_mem hA)
      (hasSurjectionIn_finSeqs_finSubsetsIn hA))
    (hasInjectionIn_trans (finSeqs_mem_of_mem hA) (finSeqs_mem_of_mem hκ) hκ
      (hasInjectionIn_finSeqs_map hA hκ hInj)
      (hasInjectionIn_finSeqs_card hκ hκCard hWκ (finSeqs_mem_of_mem hκ)))

theorem isCountableIn_finSubsetsIn_omega :
    IsCountableIn M (finSubsetsIn M ZFSet.omega) :=
  hasInjectionIn_finSubsetsIn TransitiveModel.omega_mem TransitiveModel.omega_mem
    (isCardinalIn_alephNatIn 0) (fun _ h => h) (hasInjectionIn_refl TransitiveModel.omega_mem)

theorem isCountableIn_finSeqs_omega : IsCountableIn M (finSeqs ZFSet.omega) :=
  hasInjectionIn_finSeqs_card TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h => h) (finSeqs_mem_of_mem TransitiveModel.omega_mem)

/-- Every `σ`-centered forcing poset (whose conditions are pairs `(s, F) ∈ C × B` with `C`
countable in `M`, and any two conditions with the same first coordinate `s` are compatible) has
the countable chain condition in `M`. -/
private theorem hasCCC_of_first_coord_compat (poset : ForcingPoset M) {C B : ZFSet.{u}}
    (hCM : C ∈ M) (hBM : B ∈ M) (hCCnt : IsCountableIn M C)
    (hPSub : poset.P ⊆ ZFSet.prod C B)
    (hCompat : ∀ s ∈ C, ∀ F₁ ∈ B, ∀ F₂ ∈ B,
      ZFSet.pair s F₁ ∈ poset.P → ZFSet.pair s F₂ ∈ poset.P →
      ∃ r ∈ poset.P, poset.Le r (ZFSet.pair s F₁) ∧ poset.Le r (ZFSet.pair s F₂)) :
    HasCCC M poset := by
  intro A hAM ⟨hASub, hAAnti⟩
  let π₁ := ZFSet.sep (fun pr => ∃ p ∈ A, ∃ s ∈ C, ∃ F ∈ B,
      p = ZFSet.pair s F ∧ pr = ZFSet.pair p s) (ZFSet.prod A C)
  have hπ₁M : π₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 3, ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, p = ZFSet.pair s F ∧ ρ 0 = ZFSet.pair p s) :=
      PureDelta0.bex 3 (PureDelta0.bex 2 (PureDelta0.bex 4
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.isPair 2 1 3))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, B, A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hCM
      · exact hBM
      · exact hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hCM)
  have hInj : HasInjectionIn M A C := by
    refine ⟨π₁, hπ₁M, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ s hs h1 h2 => ?_⟩
    · obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hPSub (hASub hp))
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩,
        ZFSet.pair s F, hp, s, hs, F, hF, rfl, rfl⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, s₁, _, F₁, _, hpEq, hprEq⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hprEq
      exact (ZFSet.pair_inj.mp hpEq).1.symm
    · obtain ⟨_, _, _, s₁, _, F₁, hF₁, hp₁Eq, hpr1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, s₂, _, F₂, hF₂, hp₂Eq, hpr2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr1
      obtain ⟨rfl, hss⟩ := ZFSet.pair_inj.mp hpr2
      subst hss hp₁Eq hp₂Eq
      by_contra hne
      exact hAAnti _ hp₁ _ hp₂ hne
        (hCompat s hs F₁ hF₁ F₂ hF₂ (hASub hp₁) (hASub hp₂))
  exact isCountableIn_of_hasInjectionIn hAM hCM hInj hCCnt

/-- Helper: removing the top image `f(k)` from a finite bijection `f : zfNat (k + 1) ↔ S` yields
a bijection `restrict f (zfNat k) : zfNat k ↔ S \ {y₀}` in `M`. -/
theorem isBijection_sdiff_singleton {S f : ZFSet.{u}} {k : ℕ}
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

/-- The union of a finite subset of `ω` is an element of `ω` (its maximum, or `∅`). -/
theorem sUnion_finSubset_omega_mem {S : ZFSet.{u}}
    (hS : S ∈ finSubsetsIn M ZFSet.omega) : ZFSet.sUnion S ∈ ZFSet.omega := by
  obtain ⟨hSM, hSSub, n, f, hfM, hfBij⟩ := (mem_finSubsetsIn TransitiveModel.omega_mem).mp hS
  clear hS
  induction n generalizing S f with
  | zero =>
    have hS0 : S = ∅ := ZFSet.ext fun x => ⟨fun hx => by
      obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim,
      fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    rw [hS0, ZFSet.sUnion_empty]; exact ZFSet.omega_zero
  | succ k ih =>
    obtain ⟨y₀, hy₀S, hS'M, hf'M, hf'Bij⟩ := isBijection_sdiff_singleton hSM hfM hfBij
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

/-- Every finite subset `F ⊆ A` with an upper-bound property on `ω` has a uniform bound:
if `F` is finite and `∀ α ∈ F, ∃ N ∈ ω, P α N` where `P α` is monotone in `N`, then
`∃ N* ∈ ω, k ⊆ N* ∧ ∀ α ∈ F, P α N*`. -/
private theorem exists_uniform_omega_bound {A F k : ZFSet.{u}} (hA : A ∈ M)
    (hF : F ∈ finSubsetsIn M A) (hk : k ∈ ZFSet.omega)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hMono : ∀ α ∈ F, ∀ N₁ ∈ ZFSet.omega, ∀ N₂ ∈ ZFSet.omega, N₁ ⊆ N₂ → P α N₁ → P α N₂)
    (hEach : ∀ α ∈ F, ∃ N ∈ ZFSet.omega, P α N) :
    ∃ N ∈ ZFSet.omega, k ⊆ N ∧ ∀ α ∈ F, P α N := by
  obtain ⟨hFM, hFSub, n, f, hfM, hfBij⟩ := (mem_finSubsetsIn hA).mp hF
  clear hF
  induction n generalizing F f with
  | zero =>
    exact ⟨k, hk, fun _ h => h, fun α hα => by
      obtain ⟨i, hi, _⟩ := hfBij.2.2 α hα; exact (ZFSet.notMem_empty _ hi).elim⟩
  | succ m ih =>
    obtain ⟨α₀, hα₀F, hF'M, hf'M, hf'Bij⟩ := isBijection_sdiff_singleton hFM hfM hfBij
    obtain ⟨N₁, hN₁W, hkN₁, hF'P⟩ := ih (fun α hα => hMono α (ZFSet.mem_sdiff.mp hα).1)
      (fun α hα => hEach α (ZFSet.mem_sdiff.mp hα).1) hF'M
      (fun α hα => hFSub (ZFSet.mem_sdiff.mp hα).1) _ hf'M hf'Bij
    obtain ⟨N₀, hN₀W, hP₀⟩ := hEach α₀ hα₀F
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hN₁W)
        (isOrdinal_omega.mem hN₀W) with hlt | rfl | hgt
    · have h10 : N₁ ⊆ N₀ := (isOrdinal_omega.mem hN₀W).isTransitive _ hlt
      refine ⟨N₀, hN₀W, fun z hz => h10 (hkN₁ hz), fun α hα => ?_⟩
      by_cases hEq : α = α₀
      · exact hEq ▸ hP₀
      · exact hMono α hα N₁ hN₁W N₀ hN₀W h10 (hF'P α (ZFSet.mem_sdiff.mpr ⟨hα,
          fun h => hEq (ZFSet.mem_singleton.mp h)⟩))
    · refine ⟨N₁, hN₁W, hkN₁, fun α hα => ?_⟩
      by_cases hEq : α = α₀
      · exact hEq ▸ hP₀
      · exact hF'P α (ZFSet.mem_sdiff.mpr ⟨hα, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
    · have h01 : N₀ ⊆ N₁ := (isOrdinal_omega.mem hN₁W).isTransitive _ hgt
      refine ⟨N₁, hN₁W, hkN₁, fun α hα => ?_⟩
      by_cases hEq : α = α₀
      · exact hEq ▸ hMono α₀ hα₀F N₀ hN₀W N₁ hN₁W h01 hP₀
      · exact hF'P α (ZFSet.mem_sdiff.mpr ⟨hα, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)

/-- Every nonempty finite subset of `ω₁^M` has a maximum element. -/
private theorem exists_max_finSubset_aleph1 {F : ZFSet.{u}}
    (hF : F ∈ finSubsetsIn M (aleph1In M)) (hFne : ∃ α, α ∈ F) :
    ∃ α₀ ∈ F, ∀ α ∈ F, α ∈ α₀ ∨ α = α₀ := by
  obtain ⟨hFM, hFSub, n, f, hfM, hfBij⟩ := (mem_finSubsetsIn aleph1In_mem).mp hF
  clear hF
  induction n generalizing F f with
  | zero =>
    obtain ⟨α, hα⟩ := hFne
    obtain ⟨i, hi, _⟩ := hfBij.2.2 α hα
    exact (ZFSet.notMem_empty _ hi).elim
  | succ m ih =>
    obtain ⟨α₀, hα₀F, hF'M, hf'M, hf'Bij⟩ := isBijection_sdiff_singleton hFM hfM hfBij
    by_cases hF'ne : ∃ α, α ∈ F \ {α₀}
    · obtain ⟨β, hβF', hβMax⟩ := ih hF'ne hF'M
        (fun α hα => hFSub (ZFSet.mem_sdiff.mp hα).1) _ hf'M hf'Bij
      have hβF : β ∈ F := (ZFSet.mem_sdiff.mp hβF').1
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hFSub hα₀F))
          (isOrdinal_aleph1In.mem (hFSub hβF)) with hlt | rfl | hgt
      · refine ⟨β, hβF, fun α hα => ?_⟩
        by_cases hEq : α = α₀
        · exact Or.inl (hEq ▸ hlt)
        · exact hβMax α (ZFSet.mem_sdiff.mpr ⟨hα, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
      · refine ⟨α₀, hα₀F, fun α hα => ?_⟩
        by_cases hEq : α = α₀
        · exact Or.inr hEq
        · exact hβMax α (ZFSet.mem_sdiff.mpr ⟨hα, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
      · refine ⟨α₀, hα₀F, fun α hα => ?_⟩
        by_cases hEq : α = α₀
        · exact Or.inr hEq
        · rcases hβMax α (ZFSet.mem_sdiff.mpr ⟨hα, fun h => hEq (ZFSet.mem_singleton.mp h)⟩) with
            hαβ | rfl
          · exact Or.inl ((isOrdinal_aleph1In.mem (hFSub hα₀F)).isTransitive _ hgt hαβ)
          · exact Or.inl hgt
    · push Not at hF'ne
      refine ⟨α₀, hα₀F, fun α hα => Or.inr ?_⟩
      by_contra hne
      exact hF'ne α (ZFSet.mem_sdiff.mpr ⟨hα, fun h => hne (ZFSet.mem_singleton.mp h)⟩)

/-! #### Consequence 1: `MA(ℵ₁) → ¬ (𝔱 = ℵ₁)` via Mathias–Prikry forcing -/

/-- Mathias–Prikry forcing poset `M(T)` for a tower `T : ω₁^M → 𝒫^M(ω)`. -/
def mathiasTowerPoset (M : Set ZFSet.{u}) [TransitiveModel M] {T : ZFSet.{u}}
    (hTM : T ∈ M)
    (hTFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) T) :
    ForcingPoset M where
  P := ZFSet.prod (finSubsetsIn M ZFSet.omega) (finSubsetsIn M (aleph1In M))
  le := ZFSet.sep (fun pr =>
      ∃ s' ∈ finSubsetsIn M ZFSet.omega, ∃ F' ∈ finSubsetsIn M (aleph1In M),
      ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        pr = ZFSet.pair (ZFSet.pair s' F') (ZFSet.pair s F) ∧
        s ⊆ s' ∧ F ⊆ F' ∧ ∀ n ∈ s', n ∉ s → ∀ α ∈ F, n ∈ apply T α)
    (ZFSet.prod (ZFSet.prod (finSubsetsIn M ZFSet.omega) (finSubsetsIn M (aleph1In M)))
      (ZFSet.prod (finSubsetsIn M ZFSet.omega) (finSubsetsIn M (aleph1In M))))
  one := ZFSet.pair ∅ ∅
  P_mem := TransitiveModel.prod_mem (finSubsetsIn_mem TransitiveModel.omega_mem)
    (finSubsetsIn_mem aleph1In_mem)
  le_mem := by
    have hFMω := finSubsetsIn_mem (M := M) TransitiveModel.omega_mem
    have hFM1 := finSubsetsIn_mem (M := M) aleph1In_mem
    have hPM := TransitiveModel.prod_mem hFMω hFM1
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p' ∈ ρ 4, ∃ p ∈ ρ 4, ρ 0 = ZFSet.pair p' p ∧
          ∃ s' ∈ ρ 1, ∃ F' ∈ ρ 2, p' = ZFSet.pair s' F' ∧
          ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, p = ZFSet.pair s F ∧
          (∀ n ∈ s, n ∈ s') ∧ (∀ α ∈ F, α ∈ F') ∧
          ∀ n ∈ s', n ∉ s → ∀ α ∈ F, ∃ X ∈ ran (ρ 3), ZFSet.pair α X ∈ ρ 3 ∧ n ∈ X) :=
      PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
             ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
              (PureDelta0.ball 3 ((PureDelta0.mem 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.bex_ran 11
                  ((PureDelta0.pair_mem 1 0 12).and (PureDelta0.mem 2 0))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), T,
       ZFSet.prod (finSubsetsIn M ZFSet.omega) (finSubsetsIn M (aleph1In M))] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hFMω
        · exact hFM1
        · exact hTM
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨p', _, p, _, hpr, s', hs', F', hF', hp', s, hs, F, hF, hp, hss, hFF, hNew⟩
        refine ⟨s', hs', F', hF', s, hs, F, hF, hp' ▸ hp ▸ hpr, hss, hFF,
          fun n hns' hns α hαF => ?_⟩
        obtain ⟨X, _, hαX, hnX⟩ := hNew n hns' hns α hαF
        rw [apply_eq_of_mem (isFunction_of_isFunc hTFunc) hαX]; exact hnX
      · rintro ⟨s', hs', F', hF', s, hs, F, hF, hpr, hss, hFF, hNew⟩
        refine ⟨ZFSet.pair s' F', ZFSet.pair_mem_prod.mpr ⟨hs', hF'⟩,
          ZFSet.pair s F, ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩, hpr,
          s', hs', F', hF', rfl, s, hs, F, hF, rfl, hss, hFF, fun n hns' hns α hαF => ?_⟩
        have hα1 : α ∈ aleph1In M := ((mem_finSubsetsIn aleph1In_mem).mp hF).2.1 hαF
        have hApp := pair_apply_mem (isFunction_of_isFunc hTFunc)
          ((dom_eq_of_isFunc hTFunc).symm ▸ hα1)
        exact ⟨apply T α, mem_ran.mpr ⟨α, hApp⟩, hApp, hNew n hns' hns α hαF⟩)
      (TransitiveModel.prod_mem hPM hPM)
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := ZFSet.pair_mem_prod.mpr
    ⟨(mem_finSubsetsIn TransitiveModel.omega_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩,
     (mem_finSubsetsIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩
  le_refl p hp := by
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, s, hs, F, hF, s, hs, F, hF, rfl,
      fun _ h => h, fun _ h => h, fun _ hn hnot => (hnot hn).elim⟩
  le_trans p q r hpq hqr := by
    obtain ⟨_, s'', hs'', F'', hF'', s', hs', F', hF', h1, hss1, hFF1, hN1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨_, s'2, _, F'2, _, s, hs, F, hF, h2, hss2, hFF2, hN2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, hpqE⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨hqrE, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpqE.symm.trans hqrE)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs'', hF''⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩⟩,
      s'', hs'', F'', hF'', s, hs, F, hF, rfl,
      fun n hn => hss1 (hss2 hn), fun α hα => hFF1 (hFF2 hα), fun n hns'' hns α hαF => ?_⟩
    by_cases hns' : n ∈ s'
    · exact hN2 n hns' hns α hαF
    · exact hN1 n hns'' hns' α (hFF2 hαF)
  le_one p hp := by
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    have h0ω : (∅ : ZFSet.{u}) ∈ finSubsetsIn M ZFSet.omega :=
      (mem_finSubsetsIn TransitiveModel.omega_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    have h01 : (∅ : ZFSet.{u}) ∈ finSubsetsIn M (aleph1In M) :=
      (mem_finSubsetsIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h0ω, h01⟩⟩,
      s, hs, F, hF, ∅, h0ω, ∅, h01, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ α hα => (ZFSet.notMem_empty _ hα).elim⟩

theorem mathiasTowerPoset_le_iff {T s' F' s F : ZFSet.{u}}
    (hTM : T ∈ M) (hTFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) T)
    (hs' : s' ∈ finSubsetsIn M ZFSet.omega) (hF' : F' ∈ finSubsetsIn M (aleph1In M))
    (hs : s ∈ finSubsetsIn M ZFSet.omega) (hF : F ∈ finSubsetsIn M (aleph1In M)) :
    (mathiasTowerPoset M hTM hTFunc).Le (ZFSet.pair s' F') (ZFSet.pair s F) ↔
      s ⊆ s' ∧ F ⊆ F' ∧ ∀ n ∈ s', n ∉ s → ∀ α ∈ F, n ∈ apply T α := by
  rw [ForcingPoset.Le]; simp only [mathiasTowerPoset]
  constructor
  · intro hle
    obtain ⟨_, s'1, _, F'1, _, s1, _, F1, _, hEq, hss, hFF, hNew⟩ := ZFSet.mem_sep.mp hle
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hss, hFF, hNew⟩
  · rintro ⟨hss, hFF, hNew⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs', hF'⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩⟩,
      s', hs', F', hF', s, hs, F, hF, rfl, hss, hFF, hNew⟩

/-- Helper: construct the two parts `𝒟₁` and `𝒟₂` of the Mathias–Prikry dense family in `M`. -/
theorem mathiasTower_dense_parts {T : ZFSet.{u}}
    (hTM : T ∈ M)
    (hTFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) T) :
    let poset := mathiasTowerPoset M hTM hTFunc
    ∃ 𝒟₁ ∈ M, ∃ 𝒟₂ ∈ M, HasInjectionIn M 𝒟₁ (aleph1In M) ∧ HasInjectionIn M 𝒟₂ (aleph1In M) ∧
      (∀ α ∈ aleph1In M, ZFSet.sep (fun p =>
          ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ α ∈ F) poset.P ∈ 𝒟₁) ∧
      (∀ k ∈ ZFSet.omega, ZFSet.sep (fun p =>
          ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) poset.P ∈ 𝒟₂) ∧
      (∀ D ∈ 𝒟₁, ∃ α ∈ aleph1In M, ∀ p ∈ poset.P,
          (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ α ∈ F) → p ∈ D) ∧
      (∀ D ∈ 𝒟₂, ∃ k ∈ ZFSet.omega, ∀ p ∈ poset.P,
          (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) → p ∈ D) := by
  let poset := mathiasTowerPoset M hTM hTFunc
  have hFMω := finSubsetsIn_mem (M := M) TransitiveModel.omega_mem
  have hFM1 := finSubsetsIn_mem (M := M) aleph1In_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let Dα (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ α ∈ F) poset.P
  let Ek (k : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) poset.P
  let 𝒟₁ := ZFSet.sep (fun D => ∃ α ∈ aleph1In M,
      (∀ p ∈ D, ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ α ∈ F) ∧
      (∀ p ∈ poset.P, (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ α ∈ F) → p ∈ D)) (TransitiveModel.powersetIn M poset.P)
  let 𝒟₂ := ZFSet.sep (fun D => ∃ k ∈ ZFSet.omega,
      (∀ p ∈ D, ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) ∧
      (∀ p ∈ poset.P, (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
        p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) → p ∈ D)) (TransitiveModel.powersetIn M poset.P)
  have h𝒟₁M : 𝒟₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∀ p ∈ ρ 0, ∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ α ∈ F) ∧
          (∀ p ∈ ρ 4, (∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ α ∈ F) → p ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 0))))).and
        (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 0)))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;>
          first | exact hω1M | exact hFMω | exact hFM1 | exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem poset.P_mem)
  have h𝒟₂M : 𝒟₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 1,
          (∀ p ∈ ρ 0, ∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) ∧
          (∀ p ∈ ρ 4, (∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) →
            p ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 1 (PureDelta0.mem 4 0)))))).and
        (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 1 (PureDelta0.mem 4 0))))).imp
            (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;>
          first | exact hW | exact hFMω | exact hFM1 | exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem poset.P_mem)
  have hDαMem : ∀ α ∈ aleph1In M, Dα α ∈ 𝒟₁ := by
    intro α hα1
    have hM : Dα α ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧ ρ 3 ∈ F) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 5 0)))
      have hD1 := hRaw.toDefinable1 (M := M)
        [finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), α] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFMω
          · exact hFM1
          · exact TransitiveModel.trans hω1M hα1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hM, ZFSet.sep_subset⟩, α, hα1, fun p hp => (ZFSet.mem_sep.mp hp).2,
      fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hEkMem : ∀ k ∈ ZFSet.omega, Ek k ∈ 𝒟₂ := by
    intro k hkW
    have hM : Ek k ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧ ∃ n ∈ s, ρ 3 ∈ n) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 1 (PureDelta0.mem 6 0))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), k] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFMω
          · exact hFM1
          · exact TransitiveModel.trans hW hkW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hM, ZFSet.sep_subset⟩, k, hkW, fun p hp => (ZFSet.mem_sep.mp hp).2,
      fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hSurj1 : HasSurjectionIn M (aleph1In M) 𝒟₁ := by
    let g := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ 𝒟₁, pr = ZFSet.pair α D ∧
        (∀ p ∈ D, ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
          p = ZFSet.pair s F ∧ α ∈ F) ∧
        (∀ p ∈ poset.P, (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
          p = ZFSet.pair s F ∧ α ∈ F) → p ∈ D)) (ZFSet.prod (aleph1In M) 𝒟₁)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair α D ∧
            (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ F ∈ ρ 4, p = ZFSet.pair s F ∧ α ∈ F) ∧
            (∀ p ∈ ρ 5, (∃ s ∈ ρ 3, ∃ F ∈ ρ 4, p = ZFSet.pair s F ∧ α ∈ F) → p ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0))))).and
          (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0)))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [aleph1In M, 𝒟₁, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;>
            first | exact hω1M | exact h𝒟₁M | exact hFMω | exact hFM1 | exact poset.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M h𝒟₁M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Dα α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hDαMem α hα⟩,
        α, hα, Dα α, hDαMem α hα, rfl, fun p hp => (ZFSet.mem_sep.mp hp).2,
        fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hSub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, α, hα, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨α, hα, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hD⟩, α, hα, D, hD, rfl, h1, h2⟩⟩
  have hSurj2 : HasSurjectionIn M ZFSet.omega 𝒟₂ := by
    let g := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ D ∈ 𝒟₂, pr = ZFSet.pair k D ∧
        (∀ p ∈ D, ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
          p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) ∧
        (∀ p ∈ poset.P, (∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
          p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) → p ∈ D)) (ZFSet.prod ZFSet.omega 𝒟₂)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair k D ∧
            (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ F ∈ ρ 4, p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) ∧
            (∀ p ∈ ρ 5, (∃ s ∈ ρ 3, ∃ F ∈ ρ 4, p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) →
              p ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 1 (PureDelta0.mem 5 0)))))).and
          (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 1 (PureDelta0.mem 5 0))))).imp
              (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega, 𝒟₂, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M), poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;>
            first | exact hW | exact h𝒟₂M | exact hFMω | exact hFM1 | exact poset.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW h𝒟₂M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun k hk => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Ek k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hEkMem k hk⟩,
        k, hk, Ek k, hEkMem k hk, rfl, fun p hp => (ZFSet.mem_sep.mp hp).2,
        fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hSub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, k, hk, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨k, hk, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hD⟩, k, hk, D, hD, rfl, h1, h2⟩⟩
  exact ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M, hasInjectionIn_of_hasSurjectionIn h𝒟₁M hω1M hSurj1,
    hasInjectionIn_trans h𝒟₂M hW hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₂M hW hSurj2)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)),
    hDαMem, hEkMem,
    fun D hD => let ⟨_, α, hα, _, h2⟩ := ZFSet.mem_sep.mp hD; ⟨α, hα, h2⟩,
    fun D hD => let ⟨_, k, hk, _, h2⟩ := ZFSet.mem_sep.mp hD; ⟨k, hk, h2⟩⟩

/-- Helper: the Mathias–Prikry dense family `𝒟` (`D_α` for `α ∈ ω₁^M` and `E_k` for `k ∈ ω`) lies
in `M`, injects into `ω₁^M`, and consists of dense subsets of `mathiasTowerPoset`. -/
theorem mathiasTower_dense_family {T : ZFSet.{u}}
    (hTM : T ∈ M) (hTower : IsTowerIn M (aleph1In M) T) :
    let poset := mathiasTowerPoset M hTM hTower.2.1
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ (∀ D ∈ 𝒟, poset.IsDense D) ∧
      (∀ α ∈ aleph1In M, ZFSet.sep (fun p =>
          ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ α ∈ F) poset.P ∈ 𝒟) ∧
      (∀ k ∈ ZFSet.omega, ZFSet.sep (fun p =>
          ∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ F ∈ finSubsetsIn M (aleph1In M),
            p = ZFSet.pair s F ∧ ∃ n ∈ s, k ∈ n) poset.P ∈ 𝒟) := by
  let poset := mathiasTowerPoset M hTM hTower.2.1
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M, hInj1, hInj2, hDαMem, hEkMem, hSpec1, hSpec2⟩ :=
    mathiasTower_dense_parts hTM hTower.2.1
  refine ⟨𝒟₁ ∪ 𝒟₂, TransitiveModel.union_mem h𝒟₁M h𝒟₂M,
    hasInjectionIn_union_aleph1 h𝒟₁M h𝒟₂M hInj1 hInj2,
    fun D hD => ?_, fun α hα => ZFSet.mem_union.mpr (Or.inl (hDαMem α hα)),
    fun k hk => ZFSet.mem_union.mpr (Or.inr (hEkMem k hk))⟩
  rcases ZFSet.mem_union.mp hD with hD1 | hD2
  · obtain ⟨α, hα1, h2⟩ := hSpec1 D hD1
    intro p hp
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨hFM', hFSub, hFFin⟩ := (mem_finSubsetsIn hω1M).mp hF
    have hF' : insert α F ∈ finSubsetsIn M (aleph1In M) :=
      (mem_finSubsetsIn hω1M).mpr ⟨TransitiveModel.insert_mem (TransitiveModel.trans hω1M hα1) hFM',
        fun β hβ => (ZFSet.mem_insert_iff.mp hβ).elim (fun h => h ▸ hα1) (fun h => hFSub h),
        isFiniteIn_insert (TransitiveModel.trans hω1M hα1) hFM' hFFin⟩
    exact ⟨ZFSet.pair s (insert α F),
      h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hF'⟩) ⟨s, hs, insert α F, hF', rfl, ZFSet.mem_insert _ _⟩,
      (mathiasTowerPoset_le_iff hTM hTower.2.1 hs hF' hs hF).mpr
        ⟨fun _ h => h, fun β hβ => ZFSet.mem_insert_of_mem _ hβ, fun _ h h' => (h' h).elim⟩⟩
  · obtain ⟨k, hkW, h2⟩ := hSpec2 D hD2
    intro p hp
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨hsM, hsSub, hsFin⟩ := (mem_finSubsetsIn hW).mp hs
    have hExN : ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ α ∈ F, n ∈ apply T α := by
      by_cases hFne : ∃ α, α ∈ F
      · obtain ⟨α₀, hα₀F, hα₀Max⟩ := exists_max_finSubset_aleph1 hF hFne
        have hα₀1 : α₀ ∈ aleph1In M := ((mem_finSubsetsIn hω1M).mp hF).2.1 hα₀F
        have hEach : ∀ α ∈ F, ∃ N ∈ ZFSet.omega, ∀ n ∈ apply T α₀, N ∈ n → n ∈ apply T α := by
          intro α hαF
          rcases hα₀Max α hαF with hlt | rfl
          · exact (hTower.2.2.2.1 α (((mem_finSubsetsIn hω1M).mp hF).2.1 hαF) α₀ hα₀1 hlt).1
          · exact ⟨∅, ZFSet.omega_zero, fun _ hn _ => hn⟩
        obtain ⟨N, hNW, hkN, hNP⟩ := exists_uniform_omega_bound hω1M hF hkW
          (P := fun α N => ∀ n ∈ apply T α₀, N ∈ n → n ∈ apply T α)
          (fun α _ N₁ hN₁W N₂ hN₂W h12 h1 n hn hN₂n => h1 n hn (by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hN₁W)
                (isOrdinal_omega.mem hN₂W) with hlt | rfl | hgt
            · exact (isOrdinal_omega.mem ((hTower.2.2.1 α₀ hα₀1).1 hn)).isTransitive _ hN₂n hlt
            · exact hN₂n
            · exact (ZFSet.mem_irrefl N₂ (h12 hgt)).elim))
          hEach
        obtain ⟨n, hnT, hNn⟩ := (hTower.2.2.1 α₀ hα₀1).2 N hNW
        exact ⟨n, (hTower.2.2.1 α₀ hα₀1).1 hnT,
          by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hkW)
                (isOrdinal_omega.mem hNW) with hlt | rfl | hgt
            · exact (isOrdinal_omega.mem ((hTower.2.2.1 α₀ hα₀1).1 hnT)).isTransitive _ hNn hlt
            · exact hNn
            · exact (ZFSet.mem_irrefl N (hkN hgt)).elim,
          fun α hαF => hNP α hαF n hnT hNn⟩
      · push Not at hFne
        exact ⟨insert k k, ZFSet.omega_succ hkW, ZFSet.mem_insert _ _,
          fun α hαF => (hFne α hαF).elim⟩
    obtain ⟨n, hnW, hkn, hnT⟩ := hExN
    have hs' : insert n s ∈ finSubsetsIn M ZFSet.omega :=
      (mem_finSubsetsIn hW).mpr ⟨TransitiveModel.insert_mem (TransitiveModel.trans hW hnW) hsM,
        fun m hm => (ZFSet.mem_insert_iff.mp hm).elim (fun h => h ▸ hnW) (fun h => hsSub h),
        isFiniteIn_insert (TransitiveModel.trans hW hnW) hsM hsFin⟩
    exact ⟨ZFSet.pair (insert n s) F,
      h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs', hF⟩)
        ⟨insert n s, hs', F, hF, rfl, n, ZFSet.mem_insert _ _, hkn⟩,
      (mathiasTowerPoset_le_iff hTM hTower.2.1 hs' hF hs hF).mpr
        ⟨fun m hm => ZFSet.mem_insert_of_mem _ hm, fun _ h => h,
          fun m hm hmNot α hαF => (ZFSet.mem_insert_iff.mp hm).elim
            (fun h => h ▸ hnT α hαF) (fun h => (hmNot h).elim)⟩⟩

/-- **Consequence 1 of `MA(ℵ₁)`:** Martin's Axiom at `ℵ₁` implies `¬ (𝔱 = ℵ₁)` (i.e., `𝔱 > ℵ₁`). -/
theorem martinAxiomAleph1In_implies_not_towerNumberEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ TowerNumberEqAleph1In M := by
  rintro ⟨T, hTM, hTower⟩
  let poset := mathiasTowerPoset M hTM hTower.2.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFMω := finSubsetsIn_mem (M := M) hW
  have hFM1 := finSubsetsIn_mem (M := M) hω1M
  have hCCC : HasCCC M poset :=
    hasCCC_of_first_coord_compat poset hFMω hFM1 isCountableIn_finSubsetsIn_omega
      (fun _ h => h) fun s hs F₁ hF₁ F₂ hF₂ _ _ => by
        obtain ⟨hF₁M, hF₁Sub, hF₁Fin⟩ := (mem_finSubsetsIn hω1M).mp hF₁
        obtain ⟨hF₂M, hF₂Sub, hF₂Fin⟩ := (mem_finSubsetsIn hω1M).mp hF₂
        have hU : F₁ ∪ F₂ ∈ finSubsetsIn M (aleph1In M) :=
          (mem_finSubsetsIn hω1M).mpr ⟨TransitiveModel.union_mem hF₁M hF₂M,
            fun α hα => (ZFSet.mem_union.mp hα).elim (fun h => hF₁Sub h) (fun h => hF₂Sub h),
            isFiniteIn_union hF₁M hF₂M hF₁Fin hF₂Fin⟩
        exact ⟨ZFSet.pair s (F₁ ∪ F₂), ZFSet.pair_mem_prod.mpr ⟨hs, hU⟩,
          (mathiasTowerPoset_le_iff hTM hTower.2.1 hs hU hs hF₁).mpr
            ⟨fun _ h => h, fun α hα => ZFSet.mem_union.mpr (Or.inl hα), fun _ h h' => (h' h).elim⟩,
          (mathiasTowerPoset_le_iff hTM hTower.2.1 hs hU hs hF₂).mpr
            ⟨fun _ h => h, fun α hα => ZFSet.mem_union.mpr (Or.inr hα), fun _ h h' => (h' h).elim⟩⟩
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem (TransitiveModel.prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_prod_map hFMω hFM1 hω1M hω1M
        (hasInjectionIn_trans hFMω hW hω1M isCountableIn_finSubsetsIn_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_finSubsetsIn hω1M hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
          (hasInjectionIn_refl hω1M)))
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Dense, hDα, hEk⟩ := mathiasTower_dense_family hTM hTower
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let S := ZFSet.sep (fun n => ∃ p ∈ H, ∃ s ∈ finSubsetsIn M ZFSet.omega,
      ∃ F ∈ finSubsetsIn M (aleph1In M), p = ZFSet.pair s F ∧ n ∈ s) ZFSet.omega
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ s ∈ ρ 2, ∃ F ∈ ρ 3, p = ZFSet.pair s F ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 1))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [H, finSubsetsIn M ZFSet.omega, finSubsetsIn M (aleph1In M)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hHM
        · exact hFMω
        · exact hFM1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hW
  have hSInf : IsInfiniteSubOmega S := by
    refine ⟨ZFSet.sep_subset, fun k hkW => ?_⟩
    obtain ⟨p, hpH, hpE⟩ := hHMeet _ (hEk k hkW)
    obtain ⟨_, s, hs, F, hF, rfl, n, hns, hkn⟩ := ZFSet.mem_sep.mp hpE
    exact ⟨n, ZFSet.mem_sep.mpr ⟨((mem_finSubsetsIn hW).mp hs).2.1 hns,
      ZFSet.pair s F, hpH, s, hs, F, hF, rfl, hns⟩, hkn⟩
  obtain ⟨α, hα1, hNotSub⟩ := hTower.2.2.2.2 S
    ((TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, ZFSet.sep_subset⟩) hSInf
  apply hNotSub
  obtain ⟨p₀, hp₀H, hp₀D⟩ := hHMeet _ (hDα α hα1)
  obtain ⟨_, s₀, hs₀, F₀, hF₀, rfl, hαF₀⟩ := ZFSet.mem_sep.mp hp₀D
  refine ⟨ZFSet.sUnion s₀, sUnion_finSubset_omega_mem hs₀, fun n hnS hNn => ?_⟩
  obtain ⟨hnW, p₁, hp₁H, s₁, hs₁, F₁, hF₁, rfl, hns₁⟩ := ZFSet.mem_sep.mp hnS
  obtain ⟨p₂, hp₂H, hp₂₀, hp₂₁⟩ := hHDir _ hp₀H _ hp₁H
  obtain ⟨s₂, hs₂, F₂, hF₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
  have hle₀ := (mathiasTowerPoset_le_iff hTM hTower.2.1 hs₂ hF₂ hs₀ hF₀).mp hp₂₀
  have hle₁ := (mathiasTowerPoset_le_iff hTM hTower.2.1 hs₂ hF₂ hs₁ hF₁).mp hp₂₁
  have hnNot : n ∉ s₀ := fun hns₀ => by
    have hSub : n ⊆ ZFSet.sUnion s₀ := fun z hz => ZFSet.mem_sUnion.mpr ⟨n, hns₀, hz⟩
    exact ZFSet.mem_irrefl _ (hSub hNn)
  exact hle₀.2.2 n (hle₁.1 hns₁) hnNot α hαF₀

/-! #### Consequence 2: `MA(ℵ₁) → ¬ (𝔟 = ℵ₁)` via Hechler forcing -/

/-- Hechler forcing poset `H(ℱ)` for a family `ℱ ⊆ ω^ω` in `M`. -/
private def hechlerPoset (M : Set ZFSet.{u}) [TransitiveModel M] {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱSub : ℱ ⊆ omegaFunsIn M) : ForcingPoset M where
  P := ZFSet.prod (finSeqs ZFSet.omega) (finSubsetsIn M ℱ)
  le := ZFSet.sep (fun pr =>
      ∃ s' ∈ finSeqs ZFSet.omega, ∃ A' ∈ finSubsetsIn M ℱ,
      ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        pr = ZFSet.pair (ZFSet.pair s' A') (ZFSet.pair s A) ∧
        s ⊆ s' ∧ A ⊆ A' ∧ ∀ k ∈ dom s', k ∉ dom s → ∀ f ∈ A, apply f k ⊆ apply s' k)
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega) (finSubsetsIn M ℱ))
      (ZFSet.prod (finSeqs ZFSet.omega) (finSubsetsIn M ℱ)))
  one := ZFSet.pair ∅ ∅
  P_mem := TransitiveModel.prod_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem)
    (finSubsetsIn_mem hℱM)
  le_mem := by
    have hFS := finSeqs_mem_of_mem (M := M) TransitiveModel.omega_mem
    have hFℱ := finSubsetsIn_mem (M := M) hℱM
    have hPM := TransitiveModel.prod_mem hFS hFℱ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p' ∈ ρ 3, ∃ p ∈ ρ 3, ρ 0 = ZFSet.pair p' p ∧
          ∃ s' ∈ ρ 1, ∃ A' ∈ ρ 2, p' = ZFSet.pair s' A' ∧
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, p = ZFSet.pair s A ∧
          (∀ z ∈ s, z ∈ s') ∧ (∀ f ∈ A, f ∈ A') ∧
          ∀ k ∈ dom s', k ∉ dom s → ∀ f ∈ A,
            ∀ y ∈ ran f, ZFSet.pair k y ∈ f →
              ∀ z ∈ ran s', ZFSet.pair k z ∈ s' → ∀ w ∈ y, w ∈ z) :=
      PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
             ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
              (PureDelta0.ball_dom 3 ((PureDelta0.mem_dom 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 2 0 1).imp
                  (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 3 0 7).imp
                    (PureDelta0.ball 1 (PureDelta0.mem 0 1)))))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [finSeqs ZFSet.omega, finSubsetsIn M ℱ,
       ZFSet.prod (finSeqs ZFSet.omega) (finSubsetsIn M ℱ)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hFS
        · exact hFℱ
        · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨p', _, p, _, hpr, s', hs', A', hA', hp', s, hs, A, hA, hp, hss, hAA, hDom⟩
        refine ⟨s', hs', A', hA', s, hs, A, hA, hp' ▸ hp ▸ hpr, hss, hAA,
          fun k hks' hks f hfA => ?_⟩
        obtain ⟨n', hn'W, hs'F⟩ := mem_finSeqs.mp hs'
        have hfF := (mem_omegaFunsIn.mp (hℱSub (((mem_finSubsetsIn hℱM).mp hA).2.1 hfA))).2
        have hkW : k ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ hn'W
          ((dom_eq_of_isFunc hs'F) ▸ hks')
        have hfk := pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hkW)
        have hs'k := pair_apply_mem (isFunction_of_isFunc hs'F) hks'
        exact hDom k hks' hks f hfA _ (mem_ran.mpr ⟨k, hfk⟩) hfk _ (mem_ran.mpr ⟨k, hs'k⟩) hs'k
      · rintro ⟨s', hs', A', hA', s, hs, A, hA, hpr, hss, hAA, hDom⟩
        refine ⟨ZFSet.pair s' A', ZFSet.pair_mem_prod.mpr ⟨hs', hA'⟩,
          ZFSet.pair s A, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, hpr,
          s', hs', A', hA', rfl, s, hs, A, hA, rfl, hss, hAA,
          fun k hks' hks f hfA y _ hky z _ hkz => ?_⟩
        obtain ⟨_, _, hs'F⟩ := mem_finSeqs.mp hs'
        have hfF := (mem_omegaFunsIn.mp (hℱSub (((mem_finSubsetsIn hℱM).mp hA).2.1 hfA))).2
        rw [← apply_eq_of_mem (isFunction_of_isFunc hfF) hky,
          ← apply_eq_of_mem (isFunction_of_isFunc hs'F) hkz]
        exact hDom k hks' hks f hfA)
      (TransitiveModel.prod_mem hPM hPM)
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := ZFSet.pair_mem_prod.mpr
    ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
        ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩⟩,
     (mem_finSubsetsIn hℱM).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩
  le_refl p hp := by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, s, hs, A, hA, s, hs, A, hA, rfl,
      fun _ h => h, fun _ h => h, fun _ hk hnot => (hnot hk).elim⟩
  le_trans p q r hpq hqr := by
    obtain ⟨_, s'', hs'', A'', hA'', s', hs', A', hA', h1, hss1, hAA1, hN1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨_, s'2, _, A'2, _, s, hs, A, hA, h2, hss2, hAA2, hN2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, hpqE⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨hqrE, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpqE.symm.trans hqrE)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs'', hA''⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩⟩,
      s'', hs'', A'', hA'', s, hs, A, hA, rfl,
      fun z hz => hss1 (hss2 hz), fun f hf => hAA1 (hAA2 hf), fun k hks'' hks f hfA => ?_⟩
    by_cases hks' : k ∈ dom s'
    · obtain ⟨_, _, hs'F⟩ := mem_finSeqs.mp hs'
      obtain ⟨_, _, hs''F⟩ := mem_finSeqs.mp hs''
      have hApp : apply s'' k = apply s' k := apply_eq_of_mem (isFunction_of_isFunc hs''F)
        (hss1 (pair_apply_mem (isFunction_of_isFunc hs'F) hks'))
      rw [hApp]; exact hN2 k hks' hks f hfA
    · exact hN1 k hks'' hks' f (hAA2 hfA)
  le_one p hp := by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    have h0s : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩⟩
    have h0A : (∅ : ZFSet.{u}) ∈ finSubsetsIn M ℱ := (mem_finSubsetsIn hℱM).mpr
      ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h0s, h0A⟩⟩,
      s, hs, A, hA, ∅, h0s, ∅, h0A, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ f hf => (ZFSet.notMem_empty _ hf).elim⟩

private theorem hechlerPoset_le_iff {ℱ s' A' s A : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱSub : ℱ ⊆ omegaFunsIn M)
    (hs' : s' ∈ finSeqs ZFSet.omega) (hA' : A' ∈ finSubsetsIn M ℱ)
    (hs : s ∈ finSeqs ZFSet.omega) (hA : A ∈ finSubsetsIn M ℱ) :
    (hechlerPoset M hℱM hℱSub).Le (ZFSet.pair s' A') (ZFSet.pair s A) ↔
      s ⊆ s' ∧ A ⊆ A' ∧ ∀ k ∈ dom s', k ∉ dom s → ∀ f ∈ A, apply f k ⊆ apply s' k := by
  rw [ForcingPoset.Le]; simp only [hechlerPoset]
  constructor
  · intro hle
    obtain ⟨_, s'1, _, A'1, _, s1, _, A1, _, hEq, hss, hAA, hNew⟩ := ZFSet.mem_sep.mp hle
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hss, hAA, hNew⟩
  · rintro ⟨hss, hAA, hNew⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hs', hA'⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩⟩,
      s', hs', A', hA', s, hs, A, hA, rfl, hss, hAA, hNew⟩

/-- Helper: extending a finite sequence `s : m → ω` to length `insert n n` above every `f ∈ A` on
new coordinates `j ∈ insert n n \ m`. -/
private theorem hechler_extend_seq {ℱ s A n : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱSub : ℱ ⊆ omegaFunsIn M)
    (hs : s ∈ finSeqs ZFSet.omega) (hA : A ∈ finSubsetsIn M ℱ) (hnW : n ∈ ZFSet.omega) :
    ∃ s' ∈ finSeqs ZFSet.omega, n ∈ dom s' ∧ s ⊆ s' ∧
      ∀ k ∈ dom s', k ∉ dom s → ∀ f ∈ A, apply f k ⊆ apply s' k := by
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
  by_cases hnm : n ∈ m
  · exact ⟨s, hs, (dom_eq_of_isFunc hsF).symm ▸ hnm, fun _ h => h, fun _ h h' => (h' h).elim⟩
  · have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hFS := finSeqs_mem_of_mem (M := M) hW
    have hsM : s ∈ M := TransitiveModel.trans hFS hs
    obtain ⟨hAM, hASub, hAFin⟩ := (mem_finSubsetsIn hℱM).mp hA
    have hmSubN : m ⊆ n := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hmW)
          (isOrdinal_omega.mem hnW) with hlt | rfl | hgt
      · exact (isOrdinal_omega.mem hnW).isTransitive _ hlt
      · exact fun _ h => h
      · exact (hnm hgt).elim
    let m' := insert n n
    have hm'W : m' ∈ ZFSet.omega := ZFSet.omega_succ hnW
    have hm'M : m' ∈ M := TransitiveModel.trans hW hm'W
    have hmSubM' : m ⊆ m' := fun j hj => ZFSet.mem_insert_of_mem _ (hmSubN hj)
    have hVal (j : ZFSet.{u}) (hjW : j ∈ ZFSet.omega) :
        ZFSet.sUnion (ZFSet.sep (fun y => ∃ f ∈ A, ZFSet.pair j y ∈ f) ZFSet.omega) ∈
          ZFSet.omega := by
      let Y := ZFSet.sep (fun y => ∃ f ∈ A, ZFSet.pair j y ∈ f) ZFSet.omega
      have hYM : Y ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ f ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ f) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
        have hD1 := hRaw.toDefinable1 (M := M) [A, j] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact hAM
          · exact TransitiveModel.trans hW hjW)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hW
      have hYFin : IsFiniteIn M Y := by
        obtain ⟨k, g, hgM, hgBij⟩ := hAFin
        let h := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ y ∈ Y, pr = ZFSet.pair i y ∧
            ∃ f ∈ A, ZFSet.pair i f ∈ g ∧ ZFSet.pair j y ∈ f) (ZFSet.prod (zfNat.{u} k) Y)
        have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
        have hhM : h ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ i ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair i y ∧
                ∃ f ∈ ρ 3, ZFSet.pair i f ∈ ρ 4 ∧ ZFSet.pair (ρ 5) y ∈ f) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 8 1 0)))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, Y, A, g, j] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl
            · exact hkM
            · exact hYM
            · exact hAM
            · exact hgM
            · exact TransitiveModel.trans hW hjW)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hkM hYM)
        have hhFunc : ZFSet.IsFunc (zfNat.{u} k) Y h := by
          refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
          obtain ⟨f, hif, _⟩ := hgBij.1.1.2 i hi
          have hfA : f ∈ A := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hif)).2
          have hfF := (mem_omegaFunsIn.mp (hℱSub (hASub hfA))).2
          obtain ⟨y, hjy, hu⟩ := hfF.2 j hjW
          have hyY : y ∈ Y := ZFSet.mem_sep.mpr
            ⟨(ZFSet.pair_mem_prod.mp (hfF.1 hjy)).2, f, hfA, hjy⟩
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hyY⟩,
            i, hi, y, hyY, rfl, f, hfA, hif, hjy⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hpq, f', _, hif', hjy'⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          have hfEq : f' = f := (isFunction_of_isFunc hgBij.1.1).2 i f' f hif' hif
          exact hu y' (hfEq ▸ hjy')
        have hEqY : Y = ran h := by
          ext y; rw [mem_ran]; constructor
          · intro hy
            obtain ⟨_, f, hfA, hjy⟩ := ZFSet.mem_sep.mp hy
            obtain ⟨i, hi, hif⟩ := hgBij.2.2 f hfA
            exact ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩,
              i, hi, y, hy, rfl, f, hfA, hif, hjy⟩⟩
          · rintro ⟨i, hiy⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hiy)).2
        rw [hEqY]
        exact isFiniteIn_ran_of_finSeq hYM hhM hhFunc
      exact sUnion_finSubset_omega_mem ((mem_finSubsetsIn hW).mpr ⟨hYM, ZFSet.sep_subset, hYFin⟩)
    let s' := ZFSet.sep (fun pr => ∃ j ∈ m', ∃ y ∈ ZFSet.omega, pr = ZFSet.pair j y ∧
        ((j ∈ m ∧ ZFSet.pair j y ∈ s) ∨
         (j ∉ m ∧ (∀ z ∈ y, ∃ f ∈ A, ∃ v ∈ ZFSet.omega, ZFSet.pair j v ∈ f ∧ z ∈ v) ∧
           (∀ f ∈ A, ∀ v ∈ ZFSet.omega, ZFSet.pair j v ∈ f → ∀ z ∈ v, z ∈ y))))
      (ZFSet.prod m' ZFSet.omega)
    have hs'F : ZFSet.IsFunc m' ZFSet.omega s' := by
      refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
      have hjW : j ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ hm'W hj
      by_cases hjm : j ∈ m
      · obtain ⟨y, hjy, hu⟩ := hsF.2 j hjm
        have hyW : y ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hsF.1 hjy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hyW⟩,
          j, hj, y, hyW, rfl, Or.inl ⟨hjm, hjy⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨_, hjy'⟩ | ⟨hNot, _⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; exact hu y' hjy'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNot hjm).elim
      · let y₀ := ZFSet.sUnion (ZFSet.sep (fun v => ∃ f ∈ A, ZFSet.pair j v ∈ f) ZFSet.omega)
        have hy₀W : y₀ ∈ ZFSet.omega := hVal j hjW
        refine ⟨y₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hy₀W⟩,
          j, hj, y₀, hy₀W, rfl, Or.inr ⟨hjm,
            fun z hz => let ⟨v, hv, hzv⟩ := ZFSet.mem_sUnion.mp hz
              let ⟨hvW, f, hfA, hjv⟩ := ZFSet.mem_sep.mp hv; ⟨f, hfA, v, hvW, hjv, hzv⟩,
            fun f hfA v hvW hjv z hzv => ZFSet.mem_sUnion.mpr
              ⟨v, ZFSet.mem_sep.mpr ⟨hvW, f, hfA, hjv⟩, hzv⟩⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨hIn, _⟩ | ⟨_, h1, h2⟩⟩ := ZFSet.mem_sep.mp hy'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hjm hIn).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          ext z; simp only [y₀, ZFSet.mem_sUnion, ZFSet.mem_sep]
          exact ⟨fun hz => let ⟨f, hfA, v, hvW, hjv, hzv⟩ := h1 z hz
              ⟨v, ⟨hvW, f, hfA, hjv⟩, hzv⟩,
            fun ⟨v, ⟨hvW, f, hfA, hjv⟩, hzv⟩ => h2 f hfA v hvW hjv z hzv⟩
    have hs'In : s' ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨m', hm'W, hs'F⟩
    refine ⟨s', hs'In, (dom_eq_of_isFunc hs'F).symm ▸ ZFSet.mem_insert _ _, fun pr hpr => ?_,
      fun k hks' hks f hfA => ?_⟩
    · obtain ⟨j, hjm, y, hyW, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmSubM' hjm, hyW⟩,
        j, hmSubM' hjm, y, hyW, rfl, Or.inl ⟨hjm, hpr⟩⟩
    · have hkM' : k ∈ m' := (dom_eq_of_isFunc hs'F) ▸ hks'
      have hkW : k ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ hm'W hkM'
      have hkm : k ∉ m := fun h => hks ((dom_eq_of_isFunc hsF).symm ▸ h)
      have hPair := pair_apply_mem (isFunction_of_isFunc hs'F) hks'
      obtain ⟨_, _, _, _, _, hpq, ⟨hIn, _⟩ | ⟨_, _, h2⟩⟩ := ZFSet.mem_sep.mp hPair
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hkm hIn).elim
      · obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hpq
        have hfF := (mem_omegaFunsIn.mp (hℱSub (hASub hfA))).2
        have hfk := pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hkW)
        have hfvW : apply f k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hfF.1 hfk)).2
        exact hEq ▸ h2 f hfA (apply f k) hfvW hfk

/-- Helper: construct the two parts `𝒟₁` and `𝒟₂` of the Hechler dense family in `M`. -/
private theorem hechler_dense_parts {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱInj : HasInjectionIn M ℱ (aleph1In M)) (hℱSub : ℱ ⊆ omegaFunsIn M) :
    let poset := hechlerPoset M hℱM hℱSub
    ∃ 𝒟₁ ∈ M, ∃ 𝒟₂ ∈ M, HasInjectionIn M 𝒟₁ (aleph1In M) ∧ HasInjectionIn M 𝒟₂ (aleph1In M) ∧
      (∀ f ∈ ℱ, ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ f ∈ A) poset.P ∈ 𝒟₁) ∧
      (∀ n ∈ ZFSet.omega, ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ n ∈ dom s) poset.P ∈ 𝒟₂) ∧
      (∀ D ∈ 𝒟₁, ∃ f ∈ ℱ, ∀ p ∈ poset.P,
        (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ f ∈ A) → p ∈ D) ∧
      (∀ D ∈ 𝒟₂, ∃ n ∈ ZFSet.omega, ∀ p ∈ poset.P,
        (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ D) := by
  let poset := hechlerPoset M hℱM hℱSub
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := finSubsetsIn_mem (M := M) hℱM
  let Df (f : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) poset.P
  let En (n : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ n ∈ dom s) poset.P
  let 𝒟₁ := ZFSet.sep (fun D => ∃ f ∈ ℱ,
      (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) ∧
      (∀ p ∈ poset.P, (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ f ∈ A) → p ∈ D)) (TransitiveModel.powersetIn M poset.P)
  let 𝒟₂ := ZFSet.sep (fun D => ∃ n ∈ ZFSet.omega,
      (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ n ∈ dom s) ∧
      (∀ p ∈ poset.P, (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ D)) (TransitiveModel.powersetIn M poset.P)
  have h𝒟₁M : 𝒟₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1,
          (∀ p ∈ ρ 0, ∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ f ∈ A) ∧
          (∀ p ∈ ρ 4, (∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ f ∈ A) → p ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 0))))).and
        (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 0)))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, finSeqs ZFSet.omega, finSubsetsIn M ℱ, poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hℱM
        · exact hFS
        · exact hFℱ
        · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem poset.P_mem)
  have h𝒟₂M : 𝒟₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1,
          (∀ p ∈ ρ 0, ∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ n ∈ dom s) ∧
          (∀ p ∈ ρ 4, (∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 3 1))))).and
        (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 3 1)))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega, finSeqs ZFSet.omega, finSubsetsIn M ℱ, poset.P] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hW
        · exact hFS
        · exact hFℱ
        · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem poset.P_mem)
  have hDfMem : ∀ f ∈ ℱ, Df f ∈ 𝒟₁ := by
    intro f hfℱ
    have hM : Df f ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ρ 3 ∈ A) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 5 0)))
      have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, finSubsetsIn M ℱ, f]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFS
          · exact hFℱ
          · exact TransitiveModel.trans hℱM hfℱ)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hM, ZFSet.sep_subset⟩, f, hfℱ, fun p hp => (ZFSet.mem_sep.mp hp).2,
      fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hEnMem : ∀ n ∈ ZFSet.omega, En n ∈ 𝒟₂ := by
    intro n hnW
    have hM : En n ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ρ 3 ∈ dom s) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 5 1)))
      have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, finSubsetsIn M ℱ, n]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFS
          · exact hFℱ
          · exact TransitiveModel.trans hW hnW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hM, ZFSet.sep_subset⟩, n, hnW, fun p hp => (ZFSet.mem_sep.mp hp).2,
      fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hSurj1 : HasSurjectionIn M ℱ 𝒟₁ := by
    let g := ZFSet.sep (fun pr => ∃ f ∈ ℱ, ∃ D ∈ 𝒟₁, pr = ZFSet.pair f D ∧
        (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) ∧
        (∀ p ∈ poset.P, (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ f ∈ A) → p ∈ D)) (ZFSet.prod ℱ 𝒟₁)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ f ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair f D ∧
            (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ f ∈ A) ∧
            (∀ p ∈ ρ 5, (∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ f ∈ A) → p ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0))))).and
          (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0)))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ℱ, 𝒟₁, finSeqs ZFSet.omega, finSubsetsIn M ℱ, poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hℱM
          · exact h𝒟₁M
          · exact hFS
          · exact hFℱ
          · exact poset.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hℱM h𝒟₁M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Df f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hDfMem f hf⟩,
        f, hf, Df f, hDfMem f hf, rfl, fun p hp => (ZFSet.mem_sep.mp hp).2,
        fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hSub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, f, hf, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨f, hf, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hD⟩, f, hf, D, hD, rfl, h1, h2⟩⟩
  have hSurj2 : HasSurjectionIn M ZFSet.omega 𝒟₂ := by
    let g := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ D ∈ 𝒟₂, pr = ZFSet.pair n D ∧
        (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ n ∈ dom s) ∧
        (∀ p ∈ poset.P, (∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ D)) (ZFSet.prod ZFSet.omega 𝒟₂)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair n D ∧
            (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ n ∈ dom s) ∧
            (∀ p ∈ ρ 5, (∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ n ∈ dom s) → p ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 4 1))))).and
          (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 4 1)))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega, 𝒟₂, finSeqs ZFSet.omega, finSubsetsIn M ℱ, poset.P] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hW
          · exact h𝒟₂M
          · exact hFS
          · exact hFℱ
          · exact poset.P_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW h𝒟₂M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun n hn => ?_⟩, fun D hD => ?_⟩
    · refine ⟨En n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hEnMem n hn⟩,
        n, hn, En n, hEnMem n hn, rfl, fun p hp => (ZFSet.mem_sep.mp hp).2,
        fun p hp h => ZFSet.mem_sep.mpr ⟨hp, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn poset.P_mem).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hSub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, n, hn, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hD⟩, n, hn, D, hD, rfl, h1, h2⟩⟩
  exact ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M,
    hasInjectionIn_trans h𝒟₁M hℱM hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₁M hℱM hSurj1) hℱInj,
    hasInjectionIn_trans h𝒟₂M hW hω1M (hasInjectionIn_of_hasSurjectionIn h𝒟₂M hW hSurj2)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)),
    hDfMem, hEnMem,
    fun D hD => let ⟨_, f, hf, _, h2⟩ := ZFSet.mem_sep.mp hD; ⟨f, hf, h2⟩,
    fun D hD => let ⟨_, n, hn, _, h2⟩ := ZFSet.mem_sep.mp hD; ⟨n, hn, h2⟩⟩

/-- Helper: the Hechler dense family `𝒟` (`D_f` for `f ∈ ℱ` and `E_n` for `n ∈ ω`). -/
private theorem hechler_dense_family {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱInj : HasInjectionIn M ℱ (aleph1In M)) (hℱSub : ℱ ⊆ omegaFunsIn M) :
    let poset := hechlerPoset M hℱM hℱSub
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ (∀ D ∈ 𝒟, poset.IsDense D) ∧
      (∀ f ∈ ℱ, ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ f ∈ A) poset.P ∈ 𝒟) ∧
      (∀ n ∈ ZFSet.omega, ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
        p = ZFSet.pair s A ∧ n ∈ dom s) poset.P ∈ 𝒟) := by
  let poset := hechlerPoset M hℱM hℱSub
  obtain ⟨𝒟₁, h𝒟₁M, 𝒟₂, h𝒟₂M, hInj1, hInj2, hDfMem, hEnMem, hSpec1, hSpec2⟩ :=
    hechler_dense_parts hℱM hℱInj hℱSub
  refine ⟨𝒟₁ ∪ 𝒟₂, TransitiveModel.union_mem h𝒟₁M h𝒟₂M,
    hasInjectionIn_union_aleph1 h𝒟₁M h𝒟₂M hInj1 hInj2,
    fun D hD => ?_, fun f hf => ZFSet.mem_union.mpr (Or.inl (hDfMem f hf)),
    fun n hn => ZFSet.mem_union.mpr (Or.inr (hEnMem n hn))⟩
  rcases ZFSet.mem_union.mp hD with hD1 | hD2
  · obtain ⟨f, hfℱ, h2⟩ := hSpec1 D hD1
    intro p hp
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨hAM, hASub, hAFin⟩ := (mem_finSubsetsIn hℱM).mp hA
    have hA' : insert f A ∈ finSubsetsIn M ℱ :=
      (mem_finSubsetsIn hℱM).mpr ⟨TransitiveModel.insert_mem (TransitiveModel.trans hℱM hfℱ) hAM,
        fun g hg => (ZFSet.mem_insert_iff.mp hg).elim (fun h => h ▸ hfℱ) (fun h => hASub h),
        isFiniteIn_insert (TransitiveModel.trans hℱM hfℱ) hAM hAFin⟩
    exact ⟨ZFSet.pair s (insert f A),
      h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hA'⟩) ⟨s, hs, insert f A, hA', rfl, ZFSet.mem_insert _ _⟩,
      (hechlerPoset_le_iff hℱM hℱSub hs hA' hs hA).mpr
        ⟨fun _ h => h, fun g hg => ZFSet.mem_insert_of_mem _ hg, fun _ h h' => (h' h).elim⟩⟩
  · obtain ⟨n, hnW, h2⟩ := hSpec2 D hD2
    intro p hp
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨s', hs', hns', hss', hDom⟩ := hechler_extend_seq hℱM hℱSub hs hA hnW
    exact ⟨ZFSet.pair s' A,
      h2 _ (ZFSet.pair_mem_prod.mpr ⟨hs', hA⟩) ⟨s', hs', A, hA, rfl, hns'⟩,
      (hechlerPoset_le_iff hℱM hℱSub hs' hA hs hA).mpr ⟨hss', fun _ h => h, hDom⟩⟩

/-- **Consequence 2 of `MA(ℵ₁)`:** Martin's Axiom at `ℵ₁` implies `¬ (𝔟 = ℵ₁)` (i.e., `𝔟 > ℵ₁`). -/
theorem martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ BoundingNumberEqAleph1In M := by
  rintro ⟨ℱ, hℱM, hℱInj, hℱSub, hℱUnb⟩
  let poset := hechlerPoset M hℱM hℱSub
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := finSubsetsIn_mem (M := M) hℱM
  have hCCC : HasCCC M poset :=
    hasCCC_of_first_coord_compat poset hFS hFℱ isCountableIn_finSeqs_omega
      (fun _ h => h) fun s hs A₁ hA₁ A₂ hA₂ _ _ => by
        obtain ⟨hA₁M, hA₁Sub, hA₁Fin⟩ := (mem_finSubsetsIn hℱM).mp hA₁
        obtain ⟨hA₂M, hA₂Sub, hA₂Fin⟩ := (mem_finSubsetsIn hℱM).mp hA₂
        have hU : A₁ ∪ A₂ ∈ finSubsetsIn M ℱ :=
          (mem_finSubsetsIn hℱM).mpr ⟨TransitiveModel.union_mem hA₁M hA₂M,
            fun f hf => (ZFSet.mem_union.mp hf).elim (fun h => hA₁Sub h) (fun h => hA₂Sub h),
            isFiniteIn_union hA₁M hA₂M hA₁Fin hA₂Fin⟩
        exact ⟨ZFSet.pair s (A₁ ∪ A₂), ZFSet.pair_mem_prod.mpr ⟨hs, hU⟩,
          (hechlerPoset_le_iff hℱM hℱSub hs hU hs hA₁).mpr
            ⟨fun _ h => h, fun f hf => ZFSet.mem_union.mpr (Or.inl hf), fun _ h h' => (h' h).elim⟩,
          (hechlerPoset_le_iff hℱM hℱSub hs hU hs hA₂).mpr
            ⟨fun _ h => h, fun f hf => ZFSet.mem_union.mpr (Or.inr hf), fun _ h h' => (h' h).elim⟩⟩
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem (TransitiveModel.prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_prod_map hFS hFℱ hω1M hω1M
        (hasInjectionIn_trans hFS hW hω1M isCountableIn_finSeqs_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_finSubsetsIn hℱM hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
          hℱInj))
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Dense, hDf, hEn⟩ := hechler_dense_family hℱM hℱInj hℱSub
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let g := ZFSet.sep (fun pr => ∃ p ∈ H, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ finSubsetsIn M ℱ,
      p = ZFSet.pair s A ∧ pr ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 1))))
    have hD1 := hRaw.toDefinable1 (M := M) [H, finSeqs ZFSet.omega, finSubsetsIn M ℱ]
      (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hHM
      · exact hFS
      · exact hFℱ)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hW)
  have hgFunc : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    obtain ⟨p, hpH, hpE⟩ := hHMeet _ (hEn n hnW)
    obtain ⟨_, s, hs, A, hA, rfl, hns⟩ := ZFSet.mem_sep.mp hpE
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
    have hny := pair_apply_mem (isFunction_of_isFunc hsF) hns
    have hyW : apply s n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hsF.1 hny)).2
    refine ⟨apply s n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hyW⟩,
      ZFSet.pair s A, hpH, s, hs, A, hA, rfl, hny⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, hp'H, s', hs', A', hA', rfl, hny'⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨p₂, hp₂H, hp₂1, hp₂2⟩ := hHDir _ hpH _ hp'H
    obtain ⟨s₂, hs₂, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
    have hle1 := (hechlerPoset_le_iff hℱM hℱSub hs₂ hA₂ hs hA).mp hp₂1
    have hle2 := (hechlerPoset_le_iff hℱM hℱSub hs₂ hA₂ hs' hA').mp hp₂2
    obtain ⟨_, _, hs₂F⟩ := mem_finSeqs.mp hs₂
    exact (isFunction_of_isFunc hs₂F).2 n y' (apply s n) (hle2.1 hny') (hle1.1 hny)
  obtain ⟨f, hfℱ, hNotDom⟩ := hℱUnb g (mem_omegaFunsIn.mpr ⟨hgM, hgFunc⟩)
  apply hNotDom
  obtain ⟨p₀, hp₀H, hp₀D⟩ := hHMeet _ (hDf f hfℱ)
  obtain ⟨_, s₀, hs₀, A₀, hA₀, rfl, hfA₀⟩ := ZFSet.mem_sep.mp hp₀D
  obtain ⟨N, hNW, hs₀F⟩ := mem_finSeqs.mp hs₀
  refine ⟨N, hNW, fun n hnW hNn => ?_⟩
  obtain ⟨p₁, hp₁H, hp₁E⟩ := hHMeet _ (hEn n hnW)
  obtain ⟨_, s₁, hs₁, A₁, hA₁, rfl, hns₁⟩ := ZFSet.mem_sep.mp hp₁E
  obtain ⟨p₂, hp₂H, hp₂₀, hp₂₁⟩ := hHDir _ hp₀H _ hp₁H
  obtain ⟨s₂, hs₂, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
  have hle₀ := (hechlerPoset_le_iff hℱM hℱSub hs₂ hA₂ hs₀ hA₀).mp hp₂₀
  have hle₁ := (hechlerPoset_le_iff hℱM hℱSub hs₂ hA₂ hs₁ hA₁).mp hp₂₁
  have hns₂ : n ∈ dom s₂ := let ⟨y, hy⟩ := mem_dom.mp hns₁; mem_dom.mpr ⟨y, hle₁.1 hy⟩
  have hnNot : n ∉ dom s₀ := fun h => ZFSet.mem_irrefl n (hNn ((dom_eq_of_isFunc hs₀F) ▸ h))
  obtain ⟨_, _, hs₂F⟩ := mem_finSeqs.mp hs₂
  have hs₂n := pair_apply_mem (isFunction_of_isFunc hs₂F) hns₂
  have hgnEq : apply g n = apply s₂ n := apply_eq_of_mem (isFunction_of_isFunc hgFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, (ZFSet.pair_mem_prod.mp (hs₂F.1 hs₂n)).2⟩,
      ZFSet.pair s₂ A₂, hp₂H, s₂, hs₂, A₂, hA₂, rfl, hs₂n⟩)
  rw [hgnEq]; exact hle₀.2.2 n hns₂ hnNot f hfA₀

/-! #### Consequence 3: `MA(ℵ₁) → ¬ ExistsBinarySouslinTreeIn` (Souslin's Hypothesis) -/

/-- Reversed-inclusion forcing poset `(T, ⊇, ∅)` on a normal binary Souslin tree `T ∈ M`. -/
def souslinTreePoset (M : Set ZFSet.{u}) [TransitiveModel M] {T : ZFSet.{u}}
    (hTM : T ∈ M) (hEmptyT : (∅ : ZFSet.{u}) ∈ T) : ForcingPoset M where
  P := T
  le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  one := ∅
  P_mem := hTM
  le_mem := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ρ 0 = ZFSet.pair s t ∧ ∀ z ∈ t, z ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [T] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact Iff.rfl)
      (TransitiveModel.prod_mem hTM hTM)
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := hEmptyT
  le_refl s hs := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl,
    fun _ h => h⟩
  le_trans s t u hst htu := by
    obtain ⟨_, s1, hs1, t1, _, h1, hts1⟩ := ZFSet.mem_sep.mp hst
    obtain ⟨_, t2, _, u2, hu2, h2, hut2⟩ := ZFSet.mem_sep.mp htu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨htEq, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs1, hu2⟩, s, hs1, u, hu2, rfl,
      fun z hz => hts1 (htEq ▸ hut2 hz)⟩
  le_one s hs := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hEmptyT⟩, s, hs, ∅, hEmptyT, rfl,
    ZFSet.empty_subset _⟩

/-- Helper: every normal binary Souslin tree `T ∈ M` contains `∅` and injects into `ω₁^M`. -/
theorem souslinTree_empty_and_inj {T : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) :
    (∅ : ZFSet.{u}) ∈ T ∧ HasInjectionIn M T (aleph1In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hEmptyT : (∅ : ZFSet.{u}) ∈ T := by
    obtain ⟨t₀, ht₀T⟩ : ∃ t₀, t₀ ∈ T := by
      by_contra hNo; push Not at hNo
      exact hT.2.1 (ZFSet.ext fun x =>
        ⟨fun hx => (hNo x hx).elim, fun hx => (ZFSet.notMem_empty _ hx).elim⟩)
    obtain ⟨α, hα1, ht₀F⟩ := hT.1 t₀ ht₀T
    by_cases hα0 : α = ∅
    · have ht₀0 : t₀ = ∅ := ZFSet.ext fun z => ⟨fun hz => by
          obtain ⟨x, hx, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht₀F.1 hz)
          exact (ZFSet.notMem_empty _ (hα0 ▸ hx)).elim,
        fun hz => (ZFSet.notMem_empty _ hz).elim⟩
      exact ht₀0 ▸ ht₀T
    · have h0α : (∅ : ZFSet.{u}) ∈ α := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
            (isOrdinal_aleph1In.mem hα1) with hlt | heq | hgt
        · exact hlt
        · exact (hα0 heq.symm).elim
        · exact (ZFSet.notMem_empty _ hgt).elim
      have h0Dom : (∅ : ZFSet.{u}) ∈ dom t₀ := (dom_eq_of_isFunc ht₀F).symm ▸ h0α
      have hSeg := hT.2.2.1 t₀ ht₀T ∅ h0Dom
      have hSeg0 : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
          p = ZFSet.pair γ b) t₀ = ∅ := ZFSet.ext fun z =>
        ⟨fun hz => let ⟨_, γ, hγ, _⟩ := ZFSet.mem_sep.mp hz; (ZFSet.notMem_empty _ hγ).elim,
         fun hz => (ZFSet.notMem_empty _ hz).elim⟩
      exact hSeg0 ▸ hSeg
  -- Each level `L_α = { t ∈ T | dom t = α }` is an antichain, hence countable.
  let ℒ := ZFSet.sep (fun L => ∃ α ∈ aleph1In M,
      (∀ t ∈ L, dom t = α) ∧ (∀ t ∈ T, dom t = α → t ∈ L)) (TransitiveModel.powersetIn M T)
  have hℒM : ℒ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∀ t ∈ ρ 0, (∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) ∧
          (∀ t ∈ ρ 2, ((∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) → t ∈ ρ 0)) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 1 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)))).and
         (PureDelta0.ball 3 (((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, T] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hω1M
      · exact hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun _ => and_congr
        (forall_congr' fun t => imp_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
           fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩)
        (forall_congr' fun t => imp_congr_right fun _ => imp_congr
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
           fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩ Iff.rfl))
      (TransitiveModel.powersetIn_mem hTM)
  have hLvlMem : ∀ α ∈ aleph1In M, ZFSet.sep (fun t => dom t = α) T ∈ ℒ := by
    intro α hα1
    have hM : ZFSet.sep (fun t => dom t = α) T ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ x ∈ dom (ρ 0), x ∈ ρ 1) ∧ (∀ x ∈ ρ 1, x ∈ dom (ρ 0))) :=
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
      have hD1 := hRaw.toDefinable1 (M := M) [α] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ TransitiveModel.trans hω1M hα1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
        exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
          fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩) hTM
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hTM).mpr ⟨hM, ZFSet.sep_subset⟩,
      α, hα1, fun t ht => (ZFSet.mem_sep.mp ht).2, fun t ht h => ZFSet.mem_sep.mpr ⟨ht, h⟩⟩
  have hSurj : HasSurjectionIn M (aleph1In M) ℒ := by
    let g := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ L ∈ ℒ, pr = ZFSet.pair α L ∧
        (∀ t ∈ L, dom t = α) ∧ (∀ t ∈ T, dom t = α → t ∈ L)) (ZFSet.prod (aleph1In M) ℒ)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ L ∈ ρ 2, ρ 0 = ZFSet.pair α L ∧
            (∀ t ∈ L, (∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) ∧
            (∀ t ∈ ρ 3, ((∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) → t ∈ L)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
            (PureDelta0.ball 2 (PureDelta0.mem_dom 0 1)))).and
           (PureDelta0.ball 5 (((PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
            (PureDelta0.ball 2 (PureDelta0.mem_dom 0 1))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ℒ, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hω1M
        · exact hℒM
        · exact hTM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun α => and_congr_right fun _ => exists_congr fun L =>
          and_congr_right fun _ => and_congr_right fun _ => and_congr
            (forall_congr' fun t => imp_congr_right fun _ =>
              ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
               fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩)
            (forall_congr' fun t => imp_congr_right fun _ => imp_congr
              ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
               fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩ Iff.rfl))
        (TransitiveModel.prod_mem hω1M hℒM)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun L hL => ?_⟩
    · refine ⟨ZFSet.sep (fun t => dom t = α) T,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hLvlMem α hα⟩, α, hα, _, hLvlMem α hα,
          rfl, fun t ht => (ZFSet.mem_sep.mp ht).2, fun t ht h => ZFSet.mem_sep.mpr ⟨ht, h⟩⟩,
        fun L' hL' => ?_⟩
      obtain ⟨_, _, _, _, hL'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hL'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hL'In).1).2
      exact ZFSet.ext fun t => ⟨fun ht => ZFSet.mem_sep.mpr ⟨hSub ht, h1 t ht⟩,
        fun ht => h2 t (ZFSet.mem_sep.mp ht).1 (ZFSet.mem_sep.mp ht).2⟩
    · obtain ⟨_, α, hα, h1, h2⟩ := ZFSet.mem_sep.mp hL
      exact ⟨α, hα, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hL⟩, α, hα, L, hL, rfl, h1, h2⟩⟩
  have hEqT : T = ZFSet.sUnion ℒ := by
    ext t; rw [ZFSet.mem_sUnion]; constructor
    · intro ht
      obtain ⟨α, hα1, htF⟩ := hT.1 t ht
      exact ⟨ZFSet.sep (fun s => dom s = α) T, hLvlMem α hα1,
        ZFSet.mem_sep.mpr ⟨ht, dom_eq_of_isFunc htF⟩⟩
    · rintro ⟨L, hL, htL⟩
      exact ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hL).1).2 htL
  refine ⟨hEmptyT, hEqT.symm ▸ hasInjectionIn_sUnion_of_aleph1 hℒM
    (hasInjectionIn_of_hasSurjectionIn hℒM hω1M hSurj) fun L hL => ?_⟩
  obtain ⟨hLP, α, _, hDom, _⟩ := ZFSet.mem_sep.mp hL
  obtain ⟨hLM, hLSub⟩ := (TransitiveModel.mem_powersetIn hTM).mp hLP
  have hLCnt : IsCountableIn M L := hT.2.2.2.2.2 L hLM hLSub fun s hs t ht hne hst => by
    apply hne
    obtain ⟨_, _, hsF⟩ := hT.1 s (hLSub hs)
    obtain ⟨_, _, htF⟩ := hT.1 t (hLSub ht)
    have hDomEq : dom s = dom t := (hDom s hs).trans (hDom t ht).symm
    ext z; refine ⟨fun hz => hst hz, fun hz => ?_⟩
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
    have hxs : x ∈ dom s := hDomEq.symm ▸ (dom_eq_of_isFunc htF).symm ▸ hx
    have hPair := pair_apply_mem (isFunction_of_isFunc hsF) hxs
    have hyEq : y = apply s x := (isFunction_of_isFunc htF).2 x y _ hz (hst hPair)
    exact hyEq.symm ▸ hPair
  exact hasInjectionIn_trans hLM TransitiveModel.omega_mem hω1M hLCnt
    (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 1))

/-- Helper: the dense family `𝒟 = { D_β | β ∈ ω₁^M }` for forcing a cofinal branch through a
normal binary Souslin tree `T`. -/
theorem souslinTree_dense_family {T : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) (hEmptyT : ∅ ∈ T) :
    let poset := souslinTreePoset M hTM hEmptyT
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ (∀ D ∈ 𝒟, poset.IsDense D) ∧
      (∀ β ∈ aleph1In M, ZFSet.sep (fun s => β ∈ dom s) T ∈ 𝒟) := by
  let poset := souslinTreePoset M hTM hEmptyT
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hLeIff : ∀ s t, poset.Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := fun s t => by
    rw [ForcingPoset.Le]; simp only [poset, souslinTreePoset]
    exact ⟨fun h => let ⟨_, s1, hs1, t1, ht1, hEq, hsub⟩ := ZFSet.mem_sep.mp h
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq; h1 ▸ h2 ▸ ⟨hs1, ht1, hsub⟩,
      fun ⟨hs, ht, hsub⟩ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
        s, hs, t, ht, rfl, hsub⟩⟩
  let Dβ (β : ZFSet.{u}) := ZFSet.sep (fun s => β ∈ dom s) T
  let 𝒟 := ZFSet.sep (fun D => ∃ β ∈ aleph1In M,
      (∀ s ∈ D, β ∈ dom s) ∧ (∀ s ∈ T, β ∈ dom s → s ∈ D)) (TransitiveModel.powersetIn M T)
  have h𝒟M : 𝒟 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, (∀ s ∈ ρ 0, β ∈ dom s) ∧ (∀ s ∈ ρ 2, β ∈ dom s → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 1 0)).and
        (PureDelta0.ball 3 ((PureDelta0.mem_dom 1 0).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, T] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hω1M
      · exact hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hTM)
  have hDβMem : ∀ β ∈ aleph1In M, Dβ β ∈ 𝒟 := by
    intro β hβ1
    have hM : Dβ β ∈ M := by
      have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M) [β] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ TransitiveModel.trans hω1M hβ1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hTM
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hTM).mpr ⟨hM, ZFSet.sep_subset⟩,
      β, hβ1, fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hs h => ZFSet.mem_sep.mpr ⟨hs, h⟩⟩
  have h𝒟Surj : HasSurjectionIn M (aleph1In M) 𝒟 := by
    let g := ZFSet.sep (fun pr => ∃ β ∈ aleph1In M, ∃ D ∈ 𝒟, pr = ZFSet.pair β D ∧
        (∀ s ∈ D, β ∈ dom s) ∧ (∀ s ∈ T, β ∈ dom s → s ∈ D)) (ZFSet.prod (aleph1In M) 𝒟)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ β ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair β D ∧
            (∀ s ∈ D, β ∈ dom s) ∧ (∀ s ∈ ρ 3, β ∈ dom s → s ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 2 0)).and
            (PureDelta0.ball 5 ((PureDelta0.mem_dom 2 0).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, 𝒟, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hω1M
        · exact h𝒟M
        · exact hTM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M h𝒟M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun β hβ => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Dβ β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hDβMem β hβ⟩,
        β, hβ, Dβ β, hDβMem β hβ, rfl, fun s hs => (ZFSet.mem_sep.mp hs).2,
        fun s hs h => ZFSet.mem_sep.mpr ⟨hs, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨_, β, hβ, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hD⟩, β, hβ, D, hD, rfl, h1, h2⟩⟩
  refine ⟨𝒟, h𝒟M, hasInjectionIn_of_hasSurjectionIn h𝒟M hω1M h𝒟Surj, fun D hD t htT => ?_, hDβMem⟩
  obtain ⟨_, β, hβ1, _, h2⟩ := ZFSet.mem_sep.mp hD
  obtain ⟨α, hα1, htF⟩ := hT.1 t htT
  let γ := insert (α ∪ β) (α ∪ β)
  have hαβ1 : α ∪ β ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · have hEq : α ∪ β = β := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => (isOrdinal_aleph1In.mem hβ1).isTransitive _ hlt hz) id,
          Or.inr⟩
      rw [hEq]; exact hβ1
    · have hEq : α ∪ α = α := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
      rw [hEq]; exact hα1
    · have hEq : α ∪ β = α := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hz),
          Or.inl⟩
      rw [hEq]; exact hα1
  have hγ1 : γ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 (α ∪ β) hαβ1
  have hDomSub : dom t ⊆ γ := fun x hx =>
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl ((dom_eq_of_isFunc htF) ▸ hx)))
  obtain ⟨s, hsT, hsDom, hts⟩ := hT.2.2.2.2.1 t htT γ hγ1 hDomSub
  have hβγ : β ∈ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · have hEq : α ∪ β = β := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => (isOrdinal_aleph1In.mem hβ1).isTransitive _ hlt hz) id,
          Or.inr⟩
      exact hEq.symm ▸ ZFSet.mem_insert _ _
    · have hEq : α ∪ α = α := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
      exact hEq.symm ▸ ZFSet.mem_insert _ _
    · have hEq : α ∪ β = α := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hz),
          Or.inl⟩
      exact ZFSet.mem_insert_of_mem _ (hEq.symm ▸ hgt)
  exact ⟨s, h2 s hsT (hsDom.symm ▸ hβγ), (hLeIff s t).mpr ⟨hsT, htT, hts⟩⟩

/-- Helper: a cofinal branch `B : ω₁^M → 2` through a normal binary Souslin tree `T` produces an
uncountable off-branch antichain, yielding a contradiction. -/
theorem souslinTree_no_cofinal_branch {T B : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) (hBM : B ∈ M)
    (hBFunc : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) B)
    (hRestrT : ∀ α ∈ aleph1In M, restrict B α ∈ T) : False := by
  classical
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h0ne1 : (∅ : ZFSet.{u}) ≠ {∅} := fun h => by
    have hMem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [← h] at hMem; exact ZFSet.notMem_empty _ hMem
  have hZf1 : zfNat.{u} 1 = {∅} := ZFSet.ext fun x => by
    simp only [zfNat, ZFSet.mem_insert_iff, ZFSet.mem_singleton, ZFSet.notMem_empty, or_false]
  have hMem2 : ∀ b : ZFSet.{u}, b ∈ zfNat.{u} 2 ↔ b = ∅ ∨ b = {∅} := fun b => by
    simp only [zfNat, ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false]
    rw [show insert (∅ : ZFSet.{u}) ∅ = {∅} from hZf1]; tauto
  let flip (b : ZFSet.{u}) : ZFSet.{u} := if b = ∅ then {∅} else ∅
  have hFlip0 : flip ∅ = {∅} := by dsimp only [flip]; simp
  have hFlip1 : flip {∅} = ∅ := by dsimp only [flip]; simp [h0ne1.symm]
  have hFlipMem : ∀ b, flip b ∈ zfNat.{u} 2 := fun b =>
    (hMem2 _).mpr (by dsimp only [flip]; split_ifs <;> simp)
  have hFlipNe : ∀ b ∈ zfNat.{u} 2, flip b ≠ b := fun b hb => by
    rcases (hMem2 b).mp hb with rfl | rfl
    · rw [hFlip0]; exact h0ne1.symm
    · rw [hFlip1]; exact h0ne1
  let A := ZFSet.sep (fun u => ∃ α ∈ aleph1In M,
      (∀ z ∈ u, (z ∈ B ∧ ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) ∨
        ((ZFSet.pair α ∅ ∈ B ∧ z = ZFSet.pair α {∅}) ∨
         (ZFSet.pair α {∅} ∈ B ∧ z = ZFSet.pair α ∅))) ∧
      (∀ z ∈ B, (∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) → z ∈ u) ∧
      (ZFSet.pair α ∅ ∈ B → ZFSet.pair α {∅} ∈ u) ∧
      (ZFSet.pair α {∅} ∈ B → ZFSet.pair α ∅ ∈ u)) T
  have hAM : A ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∀ z ∈ ρ 0, (z ∈ ρ 2 ∧ ∃ γ ∈ α, ∃ b ∈ ρ 3, z = ZFSet.pair γ b) ∨
            ((ZFSet.pair α (ρ 4) ∈ ρ 2 ∧ z = ZFSet.pair α (ρ 5)) ∨
             (ZFSet.pair α (ρ 5) ∈ ρ 2 ∧ z = ZFSet.pair α (ρ 4)))) ∧
          (∀ z ∈ ρ 2, (∃ γ ∈ α, ∃ b ∈ ρ 3, z = ZFSet.pair γ b) → z ∈ ρ 0) ∧
          (ZFSet.pair α (ρ 4) ∈ ρ 2 → ZFSet.pair α (ρ 5) ∈ ρ 0) ∧
          (ZFSet.pair α (ρ 5) ∈ ρ 2 → ZFSet.pair α (ρ 4) ∈ ρ 0)) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 1
          (((PureDelta0.mem 0 4).and (PureDelta0.bex 1 (PureDelta0.bex 6
            (PureDelta0.isPair 1 0 2)))).or
           (((PureDelta0.pair_mem 1 6 4).and (PureDelta0.isPair 1 7 0)).or
            ((PureDelta0.pair_mem 1 7 4).and (PureDelta0.isPair 1 6 0))))).and
         ((PureDelta0.ball 3 ((PureDelta0.bex 1 (PureDelta0.bex 6
            (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))).and
          (((PureDelta0.pair_mem 0 5 3).imp (PureDelta0.pair_mem 0 6 1)).and
           ((PureDelta0.pair_mem 0 6 3).imp (PureDelta0.pair_mem 0 5 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, B, zfNat.{u} 2, ∅, {∅}] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;>
        first | exact hω1M | exact hBM | exact TransitiveModel.empty_mem M
              | exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
              | exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hTM
  have hSibSpec : ∀ α ∈ aleph1In M, ∀ u,
      ((∀ z ∈ u, (z ∈ B ∧ ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) ∨
        ((ZFSet.pair α ∅ ∈ B ∧ z = ZFSet.pair α {∅}) ∨
         (ZFSet.pair α {∅} ∈ B ∧ z = ZFSet.pair α ∅))) ∧
       (∀ z ∈ B, (∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) → z ∈ u) ∧
       (ZFSet.pair α ∅ ∈ B → ZFSet.pair α {∅} ∈ u) ∧
       (ZFSet.pair α {∅} ∈ B → ZFSet.pair α ∅ ∈ u)) ↔
      u = insert (ZFSet.pair α (flip (apply B α))) (restrict B α) := by
    intro α hα1 u
    have hPairB := pair_apply_mem (isFunction_of_isFunc hBFunc)
      ((dom_eq_of_isFunc hBFunc).symm ▸ hα1)
    have hValCases : apply B α = ∅ ∨ apply B α = {∅} :=
      (hMem2 _).mp (ZFSet.pair_mem_prod.mp (hBFunc.1 hPairB)).2
    constructor
    · rintro ⟨h1, h2, h3, h4⟩
      ext z; rw [ZFSet.mem_insert_iff]; constructor
      · intro hzu
        rcases h1 z hzu with ⟨hzB, γ, hγα, b, _, hzeq⟩ | ⟨h0, rfl⟩ | ⟨h1', rfl⟩
        · exact Or.inr (mem_restrict.mpr ⟨hzB, γ, hγα, b, hzeq⟩)
        · have hEq : apply B α = ∅ := (isFunction_of_isFunc hBFunc).2 α _ ∅ hPairB h0
          rw [hEq, hFlip0]; exact Or.inl rfl
        · have hEq : apply B α = {∅} := (isFunction_of_isFunc hBFunc).2 α _ {∅} hPairB h1'
          rw [hEq, hFlip1]; exact Or.inl rfl
      · rintro (rfl | hzR)
        · rcases hValCases with h0 | h1'
          · rw [h0, hFlip0]; exact h3 (h0 ▸ hPairB)
          · rw [h1', hFlip1]; exact h4 (h1' ▸ hPairB)
        · obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hzR
          exact h2 _ hzB ⟨γ, hγα, b, (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
    · rintro rfl
      refine ⟨fun z hz => ?_, fun z hzB ⟨γ, hγα, b, _, hzeq⟩ =>
        ZFSet.mem_insert_of_mem _ (mem_restrict.mpr ⟨hzB, γ, hγα, b, hzeq⟩),
        fun h0 => by
          rw [(isFunction_of_isFunc hBFunc).2 α _ ∅ hPairB h0, hFlip0]; exact ZFSet.mem_insert _ _,
        fun h1 => by
          rw [(isFunction_of_isFunc hBFunc).2 α _ {∅} hPairB h1, hFlip1]
          exact ZFSet.mem_insert _ _⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzR
      · rcases hValCases with h0 | h1
        · rw [h0, hFlip0]; exact Or.inr (Or.inl ⟨h0 ▸ hPairB, rfl⟩)
        · rw [h1, hFlip1]; exact Or.inr (Or.inr ⟨h1 ▸ hPairB, rfl⟩)
      · obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hzR
        exact Or.inl ⟨hzB, γ, hγα, b, (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
  have hSibMem : ∀ α ∈ aleph1In M,
      insert (ZFSet.pair α (flip (apply B α))) (restrict B α) ∈ A := by
    intro α hα1
    have hDomR : dom (restrict B α) = α := by
      ext γ; rw [dom_restrict, ZFSet.mem_inter, dom_eq_of_isFunc hBFunc]
      exact ⟨And.right, fun h => ⟨isOrdinal_aleph1In.isTransitive _ hα1 h, h⟩⟩
    have hInT :=
      hDomR ▸ hT.2.2.2.1 (restrict B α) (hRestrT α hα1) (flip (apply B α)) (hFlipMem _)
    exact ZFSet.mem_sep.mpr ⟨hInT, α, hα1, (hSibSpec α hα1 _).mpr rfl⟩
  have hACnt : IsCountableIn M A :=
    hT.2.2.2.2.2 A hAM ZFSet.sep_subset fun u hu v hv hne huv => by
      obtain ⟨_, α, hα1, hαS⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨_, β, hβ1, hβS⟩ := ZFSet.mem_sep.mp hv
      have huEq := (hSibSpec α hα1 u).mp hαS
      have hvEq := (hSibSpec β hβ1 v).mp hβS
      subst huEq hvEq
      have hαne : α ≠ β := fun hEq => hne (hEq ▸ rfl)
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
          (isOrdinal_aleph1In.mem hβ1) with hlt | hEq | hgt
      · rcases ZFSet.mem_insert_iff.mp (huv (ZFSet.mem_insert _ _)) with hP | hR
        · exact hαne (ZFSet.pair_inj.mp hP).1
        · have hFlipB : ZFSet.pair α (flip (apply B α)) ∈ B := (mem_restrict.mp hR).1
          have hPairB := pair_apply_mem (isFunction_of_isFunc hBFunc)
            ((dom_eq_of_isFunc hBFunc).symm ▸ hα1)
          exact hFlipNe _ (ZFSet.pair_mem_prod.mp (hBFunc.1 hPairB)).2
            ((isFunction_of_isFunc hBFunc).2 α _ _ hFlipB hPairB)
      · exact hαne hEq
      · rcases ZFSet.mem_insert_iff.mp (huv (ZFSet.mem_insert _ _)) with hP | hR
        · exact hαne (ZFSet.pair_inj.mp hP).1
        · obtain ⟨_, γ, hγβ, _, hEq⟩ := mem_restrict.mp hR
          exact ZFSet.mem_asymm hgt ((ZFSet.pair_inj.mp hEq).1 ▸ hγβ)
  let ι := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ u ∈ A, pr = ZFSet.pair α u ∧
      (∀ z ∈ u, (z ∈ B ∧ ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) ∨
        ((ZFSet.pair α ∅ ∈ B ∧ z = ZFSet.pair α {∅}) ∨
         (ZFSet.pair α {∅} ∈ B ∧ z = ZFSet.pair α ∅))) ∧
      (∀ z ∈ B, (∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) → z ∈ u) ∧
      (ZFSet.pair α ∅ ∈ B → ZFSet.pair α {∅} ∈ u) ∧
      (ZFSet.pair α {∅} ∈ B → ZFSet.pair α ∅ ∈ u)) (ZFSet.prod (aleph1In M) A)
  have hιM : ι ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair α u ∧
          (∀ z ∈ u, (z ∈ ρ 3 ∧ ∃ γ ∈ α, ∃ b ∈ ρ 4, z = ZFSet.pair γ b) ∨
            ((ZFSet.pair α (ρ 5) ∈ ρ 3 ∧ z = ZFSet.pair α (ρ 6)) ∨
             (ZFSet.pair α (ρ 6) ∈ ρ 3 ∧ z = ZFSet.pair α (ρ 5)))) ∧
          (∀ z ∈ ρ 3, (∃ γ ∈ α, ∃ b ∈ ρ 4, z = ZFSet.pair γ b) → z ∈ u) ∧
          (ZFSet.pair α (ρ 5) ∈ ρ 3 → ZFSet.pair α (ρ 6) ∈ u) ∧
          (ZFSet.pair α (ρ 6) ∈ ρ 3 → ZFSet.pair α (ρ 5) ∈ u)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0
          (((PureDelta0.mem 0 6).and (PureDelta0.bex 2 (PureDelta0.bex 8
            (PureDelta0.isPair 1 0 2)))).or
           (((PureDelta0.pair_mem 2 8 6).and (PureDelta0.isPair 2 9 0)).or
            ((PureDelta0.pair_mem 2 9 6).and (PureDelta0.isPair 2 8 0))))).and
         ((PureDelta0.ball 5 ((PureDelta0.bex 2 (PureDelta0.bex 8
            (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))).and
          (((PureDelta0.pair_mem 1 7 5).imp (PureDelta0.pair_mem 1 8 0)).and
           ((PureDelta0.pair_mem 1 8 5).imp (PureDelta0.pair_mem 1 7 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, A, B, zfNat.{u} 2, ∅, {∅}]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;>
          first | exact hω1M | exact hAM | exact hBM | exact TransitiveModel.empty_mem M
                | exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
                | exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hAM)
  have hInj : HasInjectionIn M (aleph1In M) A := by
    refine ⟨ι, hιM, ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩, fun α₁ hα₁ α₂ hα₂ u _ h1 h2 => ?_⟩
    · refine ⟨insert (ZFSet.pair α (flip (apply B α))) (restrict B α),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hSibMem α hα1⟩, α, hα1, _, hSibMem α hα1,
          rfl, (hSibSpec α hα1 _).mpr rfl⟩, fun u' hu' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, hSpec⟩ := ZFSet.mem_sep.mp hu'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      exact (hSibSpec α hα1 u').mp hSpec
    · obtain ⟨_, _, _, _, _, hpq1, hSpec1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hpq2, hSpec2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      have hEqU : insert (ZFSet.pair α₁ (flip (apply B α₁))) (restrict B α₁) =
          insert (ZFSet.pair α₂ (flip (apply B α₂))) (restrict B α₂) :=
        ((hSibSpec α₁ hα₁ u).mp hSpec1).symm.trans ((hSibSpec α₂ hα₂ u).mp hSpec2)
      have hDomOf (γ : ZFSet.{u}) (hγ : γ ∈ aleph1In M) :
          dom (insert (ZFSet.pair γ (flip (apply B γ))) (restrict B γ)) = insert γ γ := by
        ext δ; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
        · rintro ⟨b, hP | hR⟩
          · exact Or.inl (ZFSet.pair_inj.mp hP).1
          · obtain ⟨_, δ', hδ'γ, _, hP⟩ := mem_restrict.mp hR
            exact Or.inr ((ZFSet.pair_inj.mp hP).1 ▸ hδ'γ)
        · rintro (rfl | hδγ)
          · exact ⟨flip (apply B δ), Or.inl rfl⟩
          · exact ⟨apply B δ, Or.inr (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hBFunc)
              ((dom_eq_of_isFunc hBFunc).symm ▸ isOrdinal_aleph1In.isTransitive _ hγ hδγ),
              δ, hδγ, _, rfl⟩)⟩
      have hEqDom : insert α₁ α₁ = insert α₂ α₂ := (hDomOf α₁ hα₁).symm.trans (hEqU ▸ hDomOf α₂ hα₂)
      rcases ZFSet.mem_insert_iff.mp (hEqDom ▸ ZFSet.mem_insert _ _) with h | h
      · exact h
      · exact (ZFSet.mem_insert_iff.mp (hEqDom.symm ▸ ZFSet.mem_insert _ _)).elim
          Eq.symm (fun h' => (ZFSet.mem_asymm h h').elim)
  exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn hω1M hAM hInj hACnt)

/-- **Consequence 3 of `MA(ℵ₁)` (Souslin's Hypothesis):** Martin's Axiom at `ℵ₁` implies there is
no normal binary Souslin tree of height `ω₁^M`. -/
theorem martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn
    (hMA : MartinAxiomAleph1In M) : ¬ ExistsBinarySouslinTreeIn M := by
  rintro ⟨T, hTM, hT⟩
  obtain ⟨hEmptyT, hTInj⟩ := souslinTree_empty_and_inj hTM hT
  let poset := souslinTreePoset M hTM hEmptyT
  have hLeIff : ∀ s t, poset.Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := fun s t => by
    rw [ForcingPoset.Le]; simp only [poset, souslinTreePoset]
    exact ⟨fun h => let ⟨_, s1, hs1, t1, ht1, hEq, hsub⟩ := ZFSet.mem_sep.mp h
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq; h1 ▸ h2 ▸ ⟨hs1, ht1, hsub⟩,
      fun ⟨hs, ht, hsub⟩ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
        s, hs, t, ht, rfl, hsub⟩⟩
  have hCCC : HasCCC M poset := fun A hAM ⟨hASub, hAAnti⟩ =>
    hT.2.2.2.2.2 A hAM hASub fun s hs t ht hne hst =>
      hAAnti s hs t ht hne ⟨t, hASub ht, (hLeIff t s).mpr ⟨hASub ht, hASub hs, hst⟩,
        poset.le_refl t (hASub ht)⟩
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Dense, hDβMem⟩ := souslinTree_dense_family hTM hT hEmptyT
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hCCC hTInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let B := ZFSet.sUnion H
  have hBM : B ∈ M := TransitiveModel.sUnion_mem hHM
  have hBFunc : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) B := by
    refine ⟨fun pr hpr => ?_, fun α hα1 => ?_⟩
    · obtain ⟨s, hsH, hprs⟩ := ZFSet.mem_sUnion.mp hpr
      obtain ⟨γ, hγ1, hsF⟩ := hT.1 s (hHSub hsH)
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hγ1 hξ, hb⟩
    · obtain ⟨s, hsH, hsD⟩ := hHMeet _ (hDβMem α hα1)
      have hαs : α ∈ dom s := (ZFSet.mem_sep.mp hsD).2
      obtain ⟨_, _, hsF⟩ := hT.1 s (hHSub hsH)
      have hαb := pair_apply_mem (isFunction_of_isFunc hsF) hαs
      refine ⟨apply s α, ZFSet.mem_sUnion.mpr ⟨s, hsH, hαb⟩, fun b' hb' => ?_⟩
      obtain ⟨s', hs'H, hαb'⟩ := ZFSet.mem_sUnion.mp hb'
      obtain ⟨u, huH, hus, hus'⟩ := hHDir s hsH s' hs'H
      obtain ⟨_, _, huF⟩ := hT.1 u (hHSub huH)
      exact (isFunction_of_isFunc huF).2 α b' _ (((hLeIff u s').mp hus').2.2 hαb')
        (((hLeIff u s).mp hus).2.2 hαb)
  have hRestrT : ∀ α ∈ aleph1In M, restrict B α ∈ T := by
    intro α hα1
    obtain ⟨s, hsH, hsD⟩ := hHMeet _ (hDβMem α hα1)
    have hαs : α ∈ dom s := (ZFSet.mem_sep.mp hsD).2
    have hSeg := hT.2.2.1 s (hHSub hsH) α hαs
    have hEq : restrict B α =
        ZFSet.sep (fun p => ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) s := by
      ext z; constructor
      · intro hz
        obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hz
        obtain ⟨δ, hδ1, hsF'⟩ := hT.1 s (hHSub hsH)
        have hγs' : γ ∈ dom s := (dom_eq_of_isFunc hsF').symm ▸
          (isOrdinal_aleph1In.mem hδ1).isTransitive _ ((dom_eq_of_isFunc hsF') ▸ hαs) hγα
        have hPair := pair_apply_mem (isFunction_of_isFunc hsF') hγs'
        have hbEq : b = apply s γ := (isFunction_of_isFunc hBFunc).2 γ b _ hzB
          (ZFSet.mem_sUnion.mpr ⟨s, hsH, hPair⟩)
        exact ZFSet.mem_sep.mpr ⟨hbEq.symm ▸ hPair, γ, hγα, b,
          (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
      · intro hz
        obtain ⟨hzs, γ, hγα, b, _, rfl⟩ := ZFSet.mem_sep.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s, hsH, hzs⟩, γ, hγα, b, rfl⟩
    exact hEq.symm ▸ hSeg
  exact souslinTree_no_cofinal_branch hTM hT hBM hBFunc hRestrT

end Consequences

end TopologyByExample.Forcing
