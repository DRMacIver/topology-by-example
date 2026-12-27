/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Bounds for finite sets

The union of a finite set of natural numbers, bounds for finite families, and a criterion for the
countable chain condition: there are countably many first coordinates, and any two conditions with
the same first coordinate are compatible.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section Consequences

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If the conditions of a poset are pairs `(s, F) ∈ C × B` with `C` countable in `M`, and any two
conditions with the same first coordinate are compatible, then the poset has the countable chain
condition in `M`. -/
theorem hasCCC_of_first_coord_compat (poset : ForcingPoset M) {C B : ZFSet.{u}}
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

/-- Removing the top image `f(k)` from a finite bijection `f : zfNat (k + 1) ↔ S` yields a
bijection `restrict f (zfNat k) : zfNat k ↔ S \ {y₀}` in `M`. -/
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
theorem exists_uniform_omega_bound {A F k : ZFSet.{u}} (hA : A ∈ M)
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
theorem exists_max_finSubset_aleph1 {F : ZFSet.{u}}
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

end Consequences

end TopologyByExample.Forcing
