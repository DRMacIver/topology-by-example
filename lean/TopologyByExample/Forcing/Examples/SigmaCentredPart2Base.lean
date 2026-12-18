/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Kunen VII Exercise H10 and Dynamic FS Bookkeeping

Split from `SigmaCentredAndCompletion` for parallel compilation.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Helper: convert any `PureDelta0` predicate directly into a parameter-free `DefinablePred M`. -/
private theorem b3_pureDelta0_toDefinablePred {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) : DefinablePred M P := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨φ.reindex (fun n => 2 * n), fun _ => ∅, fun _ => TransitiveModel.empty_mem M,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (fun _ => ∅) ∘ (fun n => 2 * n) = ρ := by
    ext i; simp [interleave]
  rw [hcomp]
  exact (hφ M TransitiveModel.trans ρ hρ).symm


/-! ## Part 2A: ZFC Implication `𝔭 = 𝔠 ∧ ¬ CH → 2^{ℵ₁} = 𝔠` -/

section Part2AIndependentFamily

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: any finite set `F ⊆ 𝒫^M(ω)` of subsets of `ω` is separated by some finite `K ⊆ ω`:
for any distinct `A, B ∈ F`, `A ∩ K ≠ B ∩ K`. -/
private theorem b3_exists_fin_separator {F : ZFSet.{u}} (hFM : F ∈ M)
    (hFSub : F ⊆ TransitiveModel.powersetIn M ZFSet.omega) (hFFin : IsFiniteIn M F) :
    ∃ K ∈ nsvFinSubsetsIn M ZFSet.omega,
      ∀ A ∈ F, ∀ B ∈ F, A ≠ B → A ∩ K ≠ B ∩ K := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨n, f, hfM, hfBij⟩ := hFFin
  induction n generalizing F f with
  | zero =>
    refine ⟨∅, (mem_nsvFinSubsetsIn hW).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩, fun A hA => ?_⟩
    obtain ⟨i, hi, _⟩ := hfBij.2.2 A hA; exact (ZFSet.notMem_empty _ hi).elim
  | succ k ih =>
    have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
    have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
    obtain ⟨A₀, hkA₀, _⟩ := hfBij.1.1.2 (zfNat k) hkMem
    have hA₀F : A₀ ∈ F := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkA₀)).2
    have hA₀M : A₀ ∈ M := TransitiveModel.trans hFM hA₀F
    let F' := F \ {A₀}
    have hF'M : F' ∈ M := TransitiveModel.sdiff_mem hFM (TransitiveModel.singleton_mem hA₀M)
    let f' := restrict f (zfNat.{u} k)
    have hf'M : f' ∈ M := restrict_mem hfM hkM
    have hf'Bij : IsBijection (zfNat.{u} k) F' f' := by
      have hf'F : ZFSet.IsFunc (zfNat.{u} k) F' f' :=
        ⟨fun z hz => by
          obtain ⟨hzf, i, hi, y, rfl⟩ := mem_restrict.mp hz
          have hyF := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hzf)).2
          refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyF, fun hS => ?_⟩⟩
          rw [ZFSet.mem_singleton.mp hS] at hzf
          exact ZFSet.mem_irrefl i (hfBij.1.2 i (ZFSet.mem_insert_of_mem _ hi)
            (zfNat k) hkMem A₀ hA₀F hzf hkA₀ ▸ hi),
         fun i hi => let ⟨y, hiy, hu⟩ := hfBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
          ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
      refine ⟨⟨hf'F, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
        hfBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
          (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
        hf'F, fun y hy => ?_⟩
      obtain ⟨hyF, hyne⟩ := ZFSet.mem_sdiff.mp hy
      obtain ⟨i, hi, hiy⟩ := hfBij.2.2 y hyF
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
      · exact (hyne (ZFSet.mem_singleton.mpr
          ((isFunction_of_isFunc hfBij.1.1).2 (zfNat k) y A₀ hiy hkA₀))).elim
      · exact ⟨i, hik, mem_restrict.mpr ⟨hiy, i, hik, y, rfl⟩⟩
    obtain ⟨K', hK'In, hK'Sep⟩ := ih hF'M (fun x hx =>
      hFSub (ZFSet.mem_sdiff.mp hx).1) f' hf'M hf'Bij
    -- Now also separate `A₀` from each `B ∈ F'`! Do induction on `k` (size of `F'`)!
    have hAddOne : ∀ (m : ℕ) (G g : ZFSet.{u}), G ∈ M →
      G ⊆ TransitiveModel.powersetIn M ZFSet.omega →
        A₀ ∉ G → g ∈ M → IsBijection (zfNat.{u} m) G g →
        ∀ K₀ ∈ nsvFinSubsetsIn M ZFSet.omega,
          ∃ K ∈ nsvFinSubsetsIn M ZFSet.omega, K₀ ⊆ K ∧ ∀ B ∈ G, A₀ ∩ K ≠ B ∩ K := by
      intro m; induction m with
      | zero =>
        intro G g _ _ _ _ hgBij K₀ hK₀
        refine ⟨K₀, hK₀, fun _ h => h, fun B hB => ?_⟩
        obtain ⟨i, hi, _⟩ := hgBij.2.2 B hB; exact (ZFSet.notMem_empty _ hi).elim
      | succ m ih2 =>
        intro G g hGM hGSub hA₀Not hgM hgBij K₀ hK₀
        have hmM : zfNat.{u} m ∈ M := TransitiveModel.trans hW (zfNat_mem_omega m)
        have hmMem : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
        obtain ⟨B₀, hmB₀, _⟩ := hgBij.1.1.2 (zfNat m) hmMem
        have hB₀G : B₀ ∈ G := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hmB₀)).2
        have hB₀M : B₀ ∈ M := TransitiveModel.trans hGM hB₀G
        let G' := G \ {B₀}
        have hG'M : G' ∈ M := TransitiveModel.sdiff_mem hGM (TransitiveModel.singleton_mem hB₀M)
        let g' := restrict g (zfNat.{u} m)
        have hg'M : g' ∈ M := restrict_mem hgM hmM
        have hg'Bij : IsBijection (zfNat.{u} m) G' g' := by
          have hg'F : ZFSet.IsFunc (zfNat.{u} m) G' g' :=
            ⟨fun z hz => by
              obtain ⟨hzg, i, hi, y, rfl⟩ := mem_restrict.mp hz
              have hyG := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hzg)).2
              refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyG, fun hS => ?_⟩⟩
              rw [ZFSet.mem_singleton.mp hS] at hzg
              exact ZFSet.mem_irrefl i (hgBij.1.2 i (ZFSet.mem_insert_of_mem _ hi)
                (zfNat m) hmMem B₀ hB₀G hzg hmB₀ ▸ hi),
             fun i hi => let ⟨y, hiy, hu⟩ := hgBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
              ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' =>
                hu y' (mem_restrict.mp hy').1⟩⟩
          refine ⟨⟨hg'F, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
            hgBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
              (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
            hg'F, fun y hy => ?_⟩
          obtain ⟨hyG, hyne⟩ := ZFSet.mem_sdiff.mp hy
          obtain ⟨i, hi, hiy⟩ := hgBij.2.2 y hyG
          rcases ZFSet.mem_insert_iff.mp hi with rfl | him
          · exact (hyne (ZFSet.mem_singleton.mpr
              ((isFunction_of_isFunc hgBij.1.1).2 (zfNat m) y B₀ hiy hmB₀))).elim
          · exact ⟨i, him, mem_restrict.mpr ⟨hiy, i, him, y, rfl⟩⟩
        have hNe : A₀ ≠ B₀ := fun h => hA₀Not (h ▸ hB₀G)
        have hDiff : ∃ x ∈ ZFSet.omega, (x ∈ A₀ ∧ x ∉ B₀) ∨ (x ∈ B₀ ∧ x ∉ A₀) := by
          by_contra hNo; push Not at hNo
          apply hNe; ext x; constructor
          · intro hx
            exact (hNo x (((TransitiveModel.mem_powersetIn hW).mp (hFSub hA₀F)).2 hx)).1 hx
          · intro hx
            exact (hNo x (((TransitiveModel.mem_powersetIn hW).mp (hGSub hB₀G)).2 hx)).2 hx
        obtain ⟨x₀, hx₀W, hx₀Sep⟩ := hDiff
        obtain ⟨hK₀M, hK₀Sub, hK₀Fin⟩ := (mem_nsvFinSubsetsIn hW).mp hK₀
        have hx₀M : x₀ ∈ M := TransitiveModel.trans hW hx₀W
        have hK₁In : insert x₀ K₀ ∈ nsvFinSubsetsIn M ZFSet.omega :=
          (mem_nsvFinSubsetsIn hW).mpr ⟨TransitiveModel.insert_mem hx₀M hK₀M,
            fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hx₀W) (fun h => hK₀Sub h),
            isFiniteIn_insert hx₀M hK₀M hK₀Fin⟩
        obtain ⟨K, hKIn, hK₁Sub, hKSep'⟩ := ih2 G' g' hG'M
          (fun x hx => hGSub (ZFSet.mem_sdiff.mp hx).1) (fun h => hA₀Not (ZFSet.mem_sdiff.mp h).1)
          hg'M hg'Bij (insert x₀ K₀) hK₁In
        refine ⟨K, hKIn, fun z hz => hK₁Sub (ZFSet.mem_insert_of_mem _ hz), fun B hB => ?_⟩
        by_cases hEq : B = B₀
        · rw [hEq]; intro hIntEq
          have hx₀K : x₀ ∈ K := hK₁Sub (ZFSet.mem_insert _ _)
          rcases hx₀Sep with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · have : x₀ ∈ B₀ ∩ K := hIntEq ▸ ZFSet.mem_inter.mpr ⟨h1, hx₀K⟩
            exact h2 (ZFSet.mem_inter.mp this).1
          · have : x₀ ∈ A₀ ∩ K := hIntEq.symm ▸ ZFSet.mem_inter.mpr ⟨h1, hx₀K⟩
            exact h2 (ZFSet.mem_inter.mp this).1
        · exact hKSep' B (ZFSet.mem_sdiff.mpr ⟨hB, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
    obtain ⟨K, hKIn, hK'Sub, hKSep0⟩ := hAddOne k F' f' hF'M
      (fun x hx => hFSub (ZFSet.mem_sdiff.mp hx).1)
      (fun h => (ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_singleton.mpr rfl)) hf'M hf'Bij K' hK'In
    refine ⟨K, hKIn, fun A hA B hB hAB hEq => ?_⟩
    by_cases hAA₀ : A = A₀
    · subst hAA₀
      exact hKSep0 B (ZFSet.mem_sdiff.mpr ⟨hB, fun h => hAB (ZFSet.mem_singleton.mp h).symm⟩) hEq
    · by_cases hBA₀ : B = A₀
      · subst hBA₀
        exact hKSep0 A (ZFSet.mem_sdiff.mpr ⟨hA, fun h => hAB (ZFSet.mem_singleton.mp h)⟩) hEq.symm
      · apply hK'Sep A (ZFSet.mem_sdiff.mpr ⟨hA, fun h => hAA₀ (ZFSet.mem_singleton.mp h)⟩)
          B (ZFSet.mem_sdiff.mpr ⟨hB, fun h => hBA₀ (ZFSet.mem_singleton.mp h)⟩) hAB
        ext z; constructor
        · intro hz
          have hz1 : z ∈ B ∩ K := hEq ▸ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hz).1,
            hK'Sub (ZFSet.mem_inter.mp hz).2⟩
          exact ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hz1).1, (ZFSet.mem_inter.mp hz).2⟩
        · intro hz
          have hz1 : z ∈ A ∩ K := hEq.symm ▸ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hz).1,
            hK'Sub (ZFSet.mem_inter.mp hz).2⟩
          exact ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hz1).1, (ZFSet.mem_inter.mp hz).2⟩

/-- Helper for `b3_exists_independent_family_aleph1`: define `J : ω₁ → 𝒫(ω)`. -/
private theorem b3_indep_family_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {eD ι : ZFSet.{u}} (heDM : eD ∈ M) (hιM : ι ∈ M)
    (hιInj : IsInjection (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) ι) :
    let FinW := nsvFinSubsetsIn M ZFSet.omega
    let FinFinW := nsvFinSubsetsIn M FinW
    ∃ J ∈ M, ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) J ∧
      ∀ ξ ∈ aleph1In M, ∀ n,
        n ∈ apply J ξ ↔ n ∈ ZFSet.omega ∧ ∃ K ∈ FinW, ∃ G ∈ FinFinW,
          ZFSet.pair (ZFSet.pair K G) n ∈ eD ∧ apply ι ξ ∩ K ∈ G := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  let FinW := nsvFinSubsetsIn M ZFSet.omega
  have hFinWM : FinW ∈ M := nsvFinSubsetsIn_mem hW
  let FinFinW := nsvFinSubsetsIn M FinW
  have hFinFinWM : FinFinW ∈ M := nsvFinSubsetsIn_mem hFinWM
  let D := ZFSet.prod FinW FinFinW
  have hDM : D ∈ M := TransitiveModel.prod_mem hFinWM hFinFinWM
  let J := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
      z = ZFSet.pair ξ S ∧
      (∀ n ∈ S, n ∈ ZFSet.omega ∧ ∃ K ∈ FinW, ∃ G ∈ FinFinW,
        ZFSet.pair (ZFSet.pair K G) n ∈ eD ∧
        ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ ι ∧ A ∩ K ∈ G) ∧
      (∀ n ∈ ZFSet.omega, (∃ K ∈ FinW, ∃ G ∈ FinFinW, ZFSet.pair (ZFSet.pair K G) n ∈ eD ∧
        ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ ι ∧ A ∩ K ∈ G) → n ∈ S))
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
  -- Wait: rewrite `A ∩ K ∈ G` as `∃ B ∈ G, (∀ x ∈ B, x ∈ A ∧ x ∈ K) ∧ (∀ x ∈ K, x ∈ A → x ∈ B)` for
  -- `PureDelta0`!
  have hHitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- 0=n, 1=ξ, 2=FinW, 3=FinFinW, 4=D, 5=eD, 6=𝒫(ω), 7=ι
      ∃ K ∈ ρ 2, ∃ G ∈ ρ 3, ∃ d ∈ ρ 4, d = ZFSet.pair K G ∧ ZFSet.pair d (ρ 0) ∈ ρ 5 ∧
        ∃ A ∈ ρ 6, ZFSet.pair (ρ 1) A ∈ ρ 7 ∧
          ∃ B ∈ G, (∀ x ∈ B, x ∈ A ∧ x ∈ K) ∧ (∀ x ∈ K, x ∈ A → x ∈ B)) :=
    PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 2 1 0).and
      ((PureDelta0.pair_mem 0 3 8).and (PureDelta0.bex 9 ((PureDelta0.pair_mem 5 0 11).and
        (PureDelta0.bex 2 ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 5))).and
          (PureDelta0.ball 4 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1)))))))))))
  have hHitIff : ∀ n ξ,
      (∃ K ∈ FinW, ∃ G ∈ FinFinW, ∃ d ∈ D, d = ZFSet.pair K G ∧ ZFSet.pair d n ∈ eD ∧
        ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ ι ∧
          ∃ B ∈ G, (∀ x ∈ B, x ∈ A ∧ x ∈ K) ∧ (∀ x ∈ K, x ∈ A → x ∈ B)) ↔
      (∃ K ∈ FinW, ∃ G ∈ FinFinW, ZFSet.pair (ZFSet.pair K G) n ∈ eD ∧
        ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ ι ∧ A ∩ K ∈ G) := by
    intro n ξ
    refine exists_congr fun K => and_congr_right fun hK =>
      exists_congr fun G => and_congr_right fun hG => ⟨?_, ?_⟩
    · rintro ⟨_, _, rfl, h1, A, hA, hξA, B, hBG, h2, h3⟩
      have hBEq : B = A ∩ K := ZFSet.ext fun x => by
        rw [ZFSet.mem_inter]; exact ⟨h2 x, fun ⟨hxA, hxK⟩ => h3 x hxK hxA⟩
      exact ⟨h1, A, hA, hξA, hBEq ▸ hBG⟩
    · rintro ⟨h1, A, hA, hξA, hInG⟩
      exact ⟨ZFSet.pair K G, ZFSet.pair_mem_prod.mpr ⟨hK, hG⟩, rfl, h1, A, hA, hξA,
        A ∩ K, hInG, fun x hx => ZFSet.mem_inter.mp hx, fun x hxK hxA => ZFSet.mem_inter.mpr ⟨hxA,
          hxK⟩⟩
  have hJM : J ∈ M := by
    let m0 : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 9 | 6 => 5 | _ => 10
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- 0=z, 1=ω₁, 2=𝒫(ω), 3=FinW, 4=FinFinW, 5=D, 6=eD, 7=ι, 8=ω
        ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧
          (∀ n ∈ S, n ∈ ρ 8 ∧
            ∃ K ∈ ρ 3, ∃ G ∈ ρ 4, ∃ d ∈ ρ 5, d = ZFSet.pair K G ∧ ZFSet.pair d n ∈ ρ 6 ∧
              ∃ A ∈ ρ 2, ZFSet.pair ξ A ∈ ρ 7 ∧
                ∃ B ∈ G, (∀ x ∈ B, x ∈ A ∧ x ∈ K) ∧ (∀ x ∈ K, x ∈ A → x ∈ B)) ∧
          (∀ n ∈ ρ 8,
            (∃ K ∈ ρ 3, ∃ G ∈ ρ 4, ∃ d ∈ ρ 5, d = ZFSet.pair K G ∧ ZFSet.pair d n ∈ ρ 6 ∧
              ∃ A ∈ ρ 2, ZFSet.pair ξ A ∈ ρ 7 ∧
                ∃ B ∈ G, (∀ x ∈ B, x ∈ A ∧ x ∈ K) ∧ (∀ x ∈ K, x ∈ A → x ∈ B)) → n ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 11).and (hHitRaw.reindex m0))).and
         (PureDelta0.ball 10 ((hHitRaw.reindex m0).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M ZFSet.omega, FinW, FinFinW, D, eD, ι, ZFSet.omega]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPowW
        · exact hFinWM
        · exact hFinFinWM
        · exact hDM
        · exact heDM
        · exact hιM
        · exact hW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        hHitIff]) (TransitiveModel.prod_mem h1M hPowW)
  have hJFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) J := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    let S := ZFSet.sep (fun n => ∃ K ∈ FinW, ∃ G ∈ FinFinW, ZFSet.pair (ZFSet.pair K G) n ∈ eD ∧
        ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ ι ∧ A ∩ K ∈ G) ZFSet.omega
    have hSM : S ∈ M := by
      have hD1 := hHitRaw.toDefinable1 (M := M) [ξ, FinW, FinFinW, D, eD,
          TransitiveModel.powersetIn M ZFSet.omega, ι] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans h1M hξ
        · exact hFinWM
        · exact hFinFinWM
        · exact hDM
        · exact heDM
        · exact hPowW
        · exact hιM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        exact hHitIff (ρ 0) ξ) hW
    have hSIn : S ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, ZFSet.sep_subset⟩
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hSIn⟩, ξ, hξ, S, hSIn, rfl,
      fun n hn => ZFSet.mem_sep.mp hn, fun n hn h => ZFSet.mem_sep.mpr ⟨hn, h⟩⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    ext n; rw [ZFSet.mem_sep]; exact ⟨h1 n, fun ⟨hn, h⟩ => h2 n hn h⟩
  have hJMem : ∀ ξ ∈ aleph1In M, ∀ n,
      n ∈ apply J ξ ↔ n ∈ ZFSet.omega ∧ ∃ K ∈ FinW, ∃ G ∈ FinFinW,
        ZFSet.pair (ZFSet.pair K G) n ∈ eD ∧ apply ι ξ ∩ K ∈ G := by
    intro ξ hξ n
    have hPair := pair_apply_mem (isFunction_of_isFunc hJFunc) ((dom_eq_of_isFunc hJFunc).symm ▸ hξ)
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hιp := pair_apply_mem (isFunction_of_isFunc hιInj.1) ((dom_eq_of_isFunc hιInj.1).symm ▸ hξ)
    have hιIn := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hιp)).2
    constructor
    · intro hn
      obtain ⟨hnW, K, hK, G, hG, hed, A, _, hξA, hAK⟩ := h1 n hn
      have hAEq : A = apply ι ξ := (apply_eq_of_mem (isFunction_of_isFunc hιInj.1) hξA).symm
      exact ⟨hnW, K, hK, G, hG, hed, hAEq ▸ hAK⟩
    · rintro ⟨hnW, K, hK, G, hG, hed, hAK⟩
      exact h2 n hnW ⟨K, hK, G, hG, hed, apply ι ξ, hιIn, hιp, hAK⟩
  exact ⟨J, hJM, hJFunc, hJMem⟩

/-- Helper for `b3_exists_independent_family_aleph1`: build `G_K = { ι(ξ) ∩ K | ξ ∈ U }`. -/
private theorem b3_indep_family_mkg {M : Set ZFSet.{u}} [TransitiveModel M]
    {ι U K : ZFSet.{u}} (hιM : ι ∈ M)
    (hιInj : IsInjection (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) ι)
    (hUM : U ∈ M) (hUSub : U ⊆ aleph1In M) (hUFin : IsFiniteIn M U)
    (hK : K ∈ nsvFinSubsetsIn M ZFSet.omega) :
    ∃ G ∈ nsvFinSubsetsIn M (nsvFinSubsetsIn M ZFSet.omega),
      ∀ S, S ∈ G ↔ ∃ ξ ∈ U, S = apply ι ξ ∩ K := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  let FinW := nsvFinSubsetsIn M ZFSet.omega
  have hFinWM : FinW ∈ M := nsvFinSubsetsIn_mem hW
  obtain ⟨hKM, hKSub, hKFin⟩ := (mem_nsvFinSubsetsIn hW).mp hK
  let G := ZFSet.sep (fun S => ∃ ξ ∈ U, ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega,
      ZFSet.pair ξ A ∈ ι ∧ (∀ x ∈ S, x ∈ A ∧ x ∈ K) ∧ ∀ x ∈ K, x ∈ A → x ∈ S) FinW
  have hGM : G ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ A ∈ ρ 2, ZFSet.pair ξ A ∈ ρ 3 ∧
          (∀ x ∈ ρ 0, x ∈ A ∧ x ∈ ρ 4) ∧ ∀ x ∈ ρ 4, x ∈ A → x ∈ ρ 0) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        ((PureDelta0.ball 2 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 7))).and
         (PureDelta0.ball 6 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 3))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, TransitiveModel.powersetIn M ZFSet.omega, ι, K]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hUM
        · exact hPowW
        · exact hιM
        · exact hKM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hFinWM
  have hGMem : ∀ S, S ∈ G ↔ ∃ ξ ∈ U, S = apply ι ξ ∩ K := by
    intro S; simp only [G, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, ξ, hξU, A, _, hξA, h1, h2⟩
      have hAEq : A = apply ι ξ := (apply_eq_of_mem (isFunction_of_isFunc hιInj.1) hξA).symm
      exact ⟨ξ, hξU, ZFSet.ext fun x => by
        rw [ZFSet.mem_inter, ← hAEq]; exact ⟨h1 x, fun ⟨hA, hK⟩ => h2 x hK hA⟩⟩
    · rintro ⟨ξ, hξU, rfl⟩
      have hιp :=
        pair_apply_mem (isFunction_of_isFunc hιInj.1) ((dom_eq_of_isFunc hιInj.1).symm ▸ hUSub hξU)
      have hιIn := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hιp)).2
      have hIntM : apply ι ξ ∩ K ∈ M :=
        TransitiveModel.inter_mem (TransitiveModel.trans hPowW hιIn) hKM
      have hIntFin : apply ι ξ ∩ K ∈ FinW := (mem_nsvFinSubsetsIn hW).mpr ⟨hIntM,
        fun x hx => hKSub (ZFSet.mem_inter.mp hx).2,
        isFiniteIn_of_subset hIntM hKM (fun _ hx => (ZFSet.mem_inter.mp hx).2) hKFin⟩
      exact ⟨hIntFin, ξ, hξU, apply ι ξ, hιIn, hιp, fun x hx => ZFSet.mem_inter.mp hx,
        fun x hxK hxA => ZFSet.mem_inter.mpr ⟨hxA, hxK⟩⟩
  have hGFin : IsFiniteIn M G := by
    -- `U` surjects onto `G` via `ξ ↦ ι(ξ) ∩ K`!
    let surj := ZFSet.sep (fun z => ∃ ξ ∈ U, ∃ S ∈ G, z = ZFSet.pair ξ S ∧
        ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ ι ∧
          (∀ x ∈ S, x ∈ A ∧ x ∈ K) ∧ ∀ x ∈ K, x ∈ A → x ∈ S) (ZFSet.prod U G)
    have hSurjM : surj ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧
            ∃ A ∈ ρ 3, ZFSet.pair ξ A ∈ ρ 4 ∧
              (∀ x ∈ S, x ∈ A ∧ x ∈ ρ 5) ∧ ∀ x ∈ ρ 5, x ∈ A → x ∈ S) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
            ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 9))).and
             (PureDelta0.ball 8 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 2))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [U, G, TransitiveModel.powersetIn M ZFSet.omega, ι, K]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hUM
          · exact hGM
          · exact hPowW
          · exact hιM
          · exact hKM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hUM hGM)
    have hSurj : HasSurjectionIn M U G := by
      refine ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun ξ hξU => ?_⟩, fun S hSG => ?_⟩
      · have hSIn : apply ι ξ ∩ K ∈ G := (hGMem _).mpr ⟨ξ, hξU, rfl⟩
        have hιp :=
          pair_apply_mem (isFunction_of_isFunc hιInj.1) ((dom_eq_of_isFunc hιInj.1).symm ▸
          hUSub hξU)
        refine ⟨apply ι ξ ∩ K, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξU, hSIn⟩,
          ξ, hξU, apply ι ξ ∩ K, hSIn, rfl, apply ι ξ, (ZFSet.pair_mem_prod.mp (hιInj.1.1 hιp)).2,
          hιp, fun x hx => ZFSet.mem_inter.mp hx, fun x hxK hxA => ZFSet.mem_inter.mpr ⟨hxA, hxK⟩⟩,
          fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, A, _, hξA, h1, h2⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hAEq : A = apply ι ξ := (apply_eq_of_mem (isFunction_of_isFunc hιInj.1) hξA).symm
        ext x; rw [ZFSet.mem_inter, ← hAEq]; exact ⟨h1 x, fun ⟨hA, hK⟩ => h2 x hK hA⟩
      · obtain ⟨ξ, hξU, rfl⟩ := (hGMem S).mp hSG
        have hιp :=
          pair_apply_mem (isFunction_of_isFunc hιInj.1) ((dom_eq_of_isFunc hιInj.1).symm ▸
          hUSub hξU)
        exact ⟨ξ, hξU, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξU, hSG⟩, ξ, hξU,
          apply ι ξ ∩ K, hSG, rfl, apply ι ξ, (ZFSet.pair_mem_prod.mp (hιInj.1.1 hιp)).2, hιp,
          fun x hx => ZFSet.mem_inter.mp hx, fun x hxK hxA => ZFSet.mem_inter.mpr ⟨hxA, hxK⟩⟩⟩
    obtain ⟨k, g, hgM, hgBij⟩ := hUFin
    have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
    exact isFiniteIn_of_hasInjectionIn_zfNat hGM
      (hasInjectionIn_trans hGM hUM hkM (hasInjectionIn_of_hasSurjectionIn hGM hUM hSurj)
        (let ⟨g', hg'M, hg'Inj, _⟩ := hasBijectionIn_symm hkM hUM ⟨g, hgM, hgBij⟩; ⟨g', hg'M,
          hg'Inj⟩))
  exact ⟨G, (mem_nsvFinSubsetsIn hFinWM).mpr ⟨hGM, ZFSet.sep_subset, hGFin⟩, hGMem⟩

/-- Helper for `b3_exists_independent_family_aleph1`: pick `m > max K₀` with
`eD(insert m K₀, G_m) > kN`. -/
private theorem b3_indep_family_big_code {M : Set ZFSet.{u}} [TransitiveModel M]
    {eD ι U K₀ : ZFSet.{u}} (kN : ℕ)
    (heDInj : IsInjection (ZFSet.prod (nsvFinSubsetsIn M ZFSet.omega)
      (nsvFinSubsetsIn M (nsvFinSubsetsIn M ZFSet.omega))) ZFSet.omega eD)
    (hK₀M : K₀ ∈ M) (hK₀Sub : K₀ ⊆ ZFSet.omega) (hK₀Fin : IsFiniteIn M K₀)
    (hMkG : ∀ K ∈ nsvFinSubsetsIn M ZFSet.omega,
      ∃ G ∈ nsvFinSubsetsIn M (nsvFinSubsetsIn M ZFSet.omega),
        ∀ S, S ∈ G ↔ ∃ ξ ∈ U, S = apply ι ξ ∩ K) :
    let FinW := nsvFinSubsetsIn M ZFSet.omega
    let FinFinW := nsvFinSubsetsIn M FinW
    ∃ K ∈ FinW, ∃ G ∈ FinFinW, K₀ ⊆ K ∧
      (∀ S, S ∈ G ↔ ∃ ξ ∈ U, S = apply ι ξ ∩ K) ∧
      zfNat.{u} kN ∈ apply eD (ZFSet.pair K G) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let FinW := nsvFinSubsetsIn M ZFSet.omega
  let FinFinW := nsvFinSubsetsIn M FinW
  let D := ZFSet.prod FinW FinFinW
  have hK₀Bound : ∃ M₀ : ℕ, ∀ x ∈ K₀, x ∈ zfNat.{u} M₀ := by
    have hAux : ∀ (n : ℕ) (S : ZFSet.{u}), S ∈ M → S ⊆ ZFSet.omega →
        (∃ g ∈ M, IsBijection (zfNat.{u} n) S g) → ∃ M₀ : ℕ, ∀ x ∈ S, x ∈ zfNat.{u} M₀ := by
      intro n; induction n with
      | zero =>
        intro S _ _ ⟨g, _, hgBij⟩
        refine ⟨0, fun x hx => ?_⟩
        obtain ⟨i, hi, _⟩ := hgBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        intro S hSM hSSub ⟨g, hgM, hgBij⟩
        have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
        have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
        obtain ⟨y₀, hkY₀, _⟩ := hgBij.1.1.2 (zfNat k) hkMem
        have hy₀S : y₀ ∈ S := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hkY₀)).2
        obtain ⟨m₀, rfl⟩ := mem_omega_iff.mp (hSSub hy₀S)
        let S' := S \ {zfNat m₀}
        have hS'M : S' ∈ M := TransitiveModel.sdiff_mem hSM
          (TransitiveModel.singleton_mem (TransitiveModel.trans hW (zfNat_mem_omega m₀)))
        let g' := restrict g (zfNat.{u} k)
        have hg'M : g' ∈ M := restrict_mem hgM hkM
        have hg'Bij : IsBijection (zfNat.{u} k) S' g' := by
          have hg'F : ZFSet.IsFunc (zfNat.{u} k) S' g' :=
            ⟨fun z hz => by
              obtain ⟨hzg, i, hi, y, rfl⟩ := mem_restrict.mp hz
              have hyS := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hzg)).2
              refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyS, fun hSing => ?_⟩⟩
              rw [ZFSet.mem_singleton.mp hSing] at hzg
              exact ZFSet.mem_irrefl i (hgBij.1.2 i (ZFSet.mem_insert_of_mem _ hi)
                (zfNat k) hkMem (zfNat m₀) hy₀S hzg hkY₀ ▸ hi),
             fun i hi => let ⟨y, hiy, hu⟩ := hgBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
              ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' =>
                hu y' (mem_restrict.mp hy').1⟩⟩
          refine ⟨⟨hg'F, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
            hgBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
              (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
            hg'F, fun y hy => ?_⟩
          obtain ⟨hyS, hyne⟩ := ZFSet.mem_sdiff.mp hy
          obtain ⟨i, hi, hiy⟩ := hgBij.2.2 y hyS
          rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
          · exact (hyne (ZFSet.mem_singleton.mpr
              ((isFunction_of_isFunc hgBij.1.1).2 (zfNat k) y (zfNat m₀) hiy hkY₀))).elim
          · exact ⟨i, hik, mem_restrict.mpr ⟨hiy, i, hik, y, rfl⟩⟩
        obtain ⟨M₁, hM₁⟩ := ih S' hS'M (fun x hx => hSSub (ZFSet.mem_sdiff.mp hx).1) ⟨g', hg'M,
          hg'Bij⟩
        refine ⟨max (m₀ + 1) M₁, fun x hx => ?_⟩
        by_cases hEq : x = zfNat m₀
        · subst hEq; exact zfNat_mem_iff.mpr (by omega)
        · have hxM₁ := hM₁ x (ZFSet.mem_sdiff.mpr ⟨hx, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hSSub hx)
          exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hxM₁)
            (Nat.le_max_right _ _))
    obtain ⟨n, g, hgM, hgBij⟩ := hK₀Fin
    exact hAux n K₀ hK₀M hK₀Sub ⟨g, hgM, hgBij⟩
  obtain ⟨M₀, hM₀⟩ := hK₀Bound
  -- Consider the `kN + 2` distinct pairs `d_j = (insert (zfNat (M₀ + j)) K₀, G_j)` for `j : Fin (kN
  -- + 2)`.
  -- By Fin pigeonhole against `Fin (kN + 1)`, at least one `j` satisfies `apply eD d_j ∉ insert
  -- (zfNat kN) (zfNat kN)`!
  have hMkPair : ∀ j : Fin (kN + 2), ∃ G ∈ FinFinW,
      (∀ S, S ∈ G ↔ ∃ ξ ∈ U, S = apply ι ξ ∩ insert (zfNat (M₀ + j.val)) K₀) ∧
      insert (zfNat (M₀ + j.val)) K₀ ∈ FinW := by
    intro j
    have hmM : zfNat.{u} (M₀ + j.val) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega _)
    have hKIn : insert (zfNat (M₀ + j.val)) K₀ ∈ FinW := (mem_nsvFinSubsetsIn hW).mpr
      ⟨TransitiveModel.insert_mem hmM hK₀M,
       fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ zfNat_mem_omega _) (fun h => hK₀Sub h),
       isFiniteIn_insert hmM hK₀M hK₀Fin⟩
    obtain ⟨G, hG, hGMem⟩ := hMkG _ hKIn
    exact ⟨G, hG, hGMem, hKIn⟩
  have hExistsBig : ∃ j : Fin (kN + 2),
      let G := Classical.choose (hMkPair j)
      let d := ZFSet.pair (insert (zfNat (M₀ + j.val)) K₀) G
      zfNat.{u} kN ∈ apply eD d := by
    by_contra hAll; push Not at hAll
    let φ : Fin (kN + 2) → Fin (kN + 1) := fun j =>
      let G := Classical.choose (hMkPair j)
      let hSpec := Classical.choose_spec (hMkPair j)
      let d := ZFSet.pair (insert (zfNat (M₀ + j.val)) K₀) G
      have hdD : d ∈ D := ZFSet.pair_mem_prod.mpr ⟨hSpec.2.2, hSpec.1⟩
      have hOutW := apply_mem_codomain heDInj.1 hdD
      let m := Classical.choose (mem_omega_iff.mp hOutW)
      have hmEq : apply eD d = zfNat m := Classical.choose_spec (mem_omega_iff.mp hOutW)
      have hmLe : m < kN + 1 := by
        by_contra hge
        have hlt : kN < m := by omega
        exact hAll j (by dsimp only; rw [hmEq]; exact zfNat_mem_iff.mpr hlt)
      ⟨m, hmLe⟩
    have hφInj : Function.Injective φ := by
      intro j₁ j₂ hEq
      have hSp1 := Classical.choose_spec (hMkPair j₁)
      have hSp2 := Classical.choose_spec (hMkPair j₂)
      let d₁ := ZFSet.pair (insert (zfNat (M₀ + j₁.val)) K₀) (Classical.choose (hMkPair j₁))
      let d₂ := ZFSet.pair (insert (zfNat (M₀ + j₂.val)) K₀) (Classical.choose (hMkPair j₂))
      have hd₁ : d₁ ∈ D := ZFSet.pair_mem_prod.mpr ⟨hSp1.2.2, hSp1.1⟩
      have hd₂ : d₂ ∈ D := ZFSet.pair_mem_prod.mpr ⟨hSp2.2.2, hSp2.1⟩
      have hm1 := Classical.choose_spec (mem_omega_iff.mp (apply_mem_codomain heDInj.1 hd₁))
      have hm2 := Classical.choose_spec (mem_omega_iff.mp (apply_mem_codomain heDInj.1 hd₂))
      have hValEq : (φ j₁).val = (φ j₂).val := congrArg Fin.val hEq
      have hAppEq : apply eD d₁ = apply eD d₂ := by
        rw [hm1, hm2]; change zfNat (φ j₁).val = zfNat (φ j₂).val; rw [hValEq]
      have hdEq : d₁ = d₂ := heDInj.apply_inj hd₁ hd₂ hAppEq
      have hKEq : insert (zfNat.{u} (M₀ + j₁.val)) K₀ = insert (zfNat.{u} (M₀ + j₂.val)) K₀ :=
        (ZFSet.pair_inj.mp hdEq).1
      have hMem : zfNat.{u} (M₀ + j₁.val) ∈ insert (zfNat.{u} (M₀ + j₂.val)) K₀ :=
        hKEq ▸ ZFSet.mem_insert _ _
      rcases ZFSet.mem_insert_iff.mp hMem with hNat | hInK₀
      · have := zfNat_injective hNat; exact Fin.ext (by omega)
      · have := zfNat_mem_iff.mp (hM₀ _ hInK₀); omega
    have hCard := Fintype.card_le_of_injective φ hφInj
    simp only [Fintype.card_fin] at hCard; omega
  obtain ⟨j, hjBig⟩ := hExistsBig
  have hSpec := Classical.choose_spec (hMkPair j)
  exact ⟨insert (zfNat.{u} (M₀ + j.val)) K₀, hSpec.2.2, Classical.choose (hMkPair j),
    hSpec.1, fun x hx => ZFSet.mem_insert_of_mem _ hx, hSpec.2.1, hjBig⟩

/-- **Fichtenholz–Kantorovich Independent Family of size `ℵ₁` inside `M`:**
there exists `J : ω₁^M → 𝒫^M(ω)` in `M` such that for every finite `U, V ⊆ ω₁^M` with `U ∩ V = ∅`
and every `N ∈ ω`, there is `n ∈ ω` with `N ∈ n`, `n ∈ J(ξ)` for all `ξ ∈ U`, and `n ∉ J(η)` for
all `η ∈ V`. -/
private theorem b3_exists_independent_family_aleph1 :
    ∃ J ∈ M, ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) J ∧
      ∀ U ∈ nsvFinSubsetsIn M (aleph1In M), ∀ V ∈ nsvFinSubsetsIn M (aleph1In M),
        (∀ ξ ∈ U, ξ ∉ V) → ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ∈ n ∧
          (∀ ξ ∈ U, n ∈ apply J ξ) ∧ (∀ η ∈ V, n ∉ apply J η) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  let FinW := nsvFinSubsetsIn M ZFSet.omega
  have hFinWM : FinW ∈ M := nsvFinSubsetsIn_mem hW
  have hFinWCnt : IsCountableIn M FinW := isCountableIn_nsvFinSubsetsIn hW (hasInjectionIn_refl hW)
  let FinFinW := nsvFinSubsetsIn M FinW
  have hFinFinWM : FinFinW ∈ M := nsvFinSubsetsIn_mem hFinWM
  have hFinFinWCnt : IsCountableIn M FinFinW := isCountableIn_nsvFinSubsetsIn hFinWM hFinWCnt
  let D := ZFSet.prod FinW FinFinW
  have hDM : D ∈ M := TransitiveModel.prod_mem hFinWM hFinFinWM
  obtain ⟨eD, heDM, heDInj⟩ := isCountableIn_prod hFinWM hFinFinWM hFinWCnt hFinFinWCnt
  -- Fix an injection `ι : ω₁^M ↪ 𝒫^M(ω)`.
  obtain ⟨ι, hιM,
    hιInj⟩ : HasInjectionIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_powersetIn (M := M) hW
  -- Define `J(ξ) = { n ∈ ω | ∃ K ∈ FinW, ∃ G ∈ FinFinW, (pair K G, n) ∈ eD ∧ ι(ξ) ∩ K ∈ G }`!
  obtain ⟨J, hJM, hJFunc, hJMem⟩ := b3_indep_family_def heDM hιM hιInj
  -- Prove independence!
  refine ⟨J, hJM, hJFunc, fun U hU V hV hDisj N hNW => ?_⟩
  obtain ⟨hUM, hUSub, hUFin⟩ := (mem_nsvFinSubsetsIn h1M).mp hU
  obtain ⟨hVM, hVSub, hVFin⟩ := (mem_nsvFinSubsetsIn h1M).mp hV
  let UV := U ∪ V
  have hUVM : UV ∈ M := TransitiveModel.union_mem hUM hVM
  have hUVSub : UV ⊆ aleph1In M := fun x hx => (ZFSet.mem_union.mp hx).elim (fun h =>
    hUSub h) (fun h => hVSub h)
  have hUVFin : IsFiniteIn M UV := isFiniteIn_union hUM hVM hUFin hVFin
  let F := ran (restrict ι UV)
  have hFM : F ∈ M := ran_mem (restrict_mem hιM hUVM)
  have hFSub : F ⊆ TransitiveModel.powersetIn M ZFSet.omega := fun A hA => by
    obtain ⟨ξ, hξA⟩ := mem_ran.mp hA
    exact (ZFSet.pair_mem_prod.mp (hιInj.1.1 (mem_restrict.mp hξA).1)).2
  have hFFin : IsFiniteIn M F := by
    have hSurj : HasSurjectionIn M UV F :=
      ⟨restrict ι UV, restrict_mem hιM hUVM, ⟨fun z hz => by
        obtain ⟨hzι, ξ, hξUV, A, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξUV, mem_ran.mpr ⟨ξ, hz⟩⟩, fun ξ hξUV => by
        obtain ⟨A, hξA, hu⟩ := hιInj.1.2 ξ (hUVSub hξUV)
        exact ⟨A, mem_restrict.mpr ⟨hξA, ξ, hξUV, A, rfl⟩,
          fun A' hA' => hu A' (mem_restrict.mp hA').1⟩⟩,
       fun A hA => let ⟨ξ, hξA⟩ := mem_ran.mp hA
        let ⟨_, ξ', hξ'UV, _, hE⟩ := mem_restrict.mp hξA
        ⟨ξ, (ZFSet.pair_inj.mp hE).1 ▸ hξ'UV, hξA⟩⟩
    obtain ⟨k, g, hgM, hgBij⟩ := hUVFin
    have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
    have hFInjK : HasInjectionIn M F (zfNat.{u} k) :=
      hasInjectionIn_trans hFM hUVM hkM (hasInjectionIn_of_hasSurjectionIn hFM hUVM hSurj)
        (let ⟨g', hg'M, hg'Inj, _⟩ := hasBijectionIn_symm hkM hUVM ⟨g, hgM, hgBij⟩; ⟨g', hg'M,
          hg'Inj⟩)
    exact isFiniteIn_of_hasInjectionIn_zfNat hFM hFInjK
  obtain ⟨K₀, hK₀In, hK₀Sep⟩ := b3_exists_fin_separator hFM hFSub hFFin
  obtain ⟨hK₀M, hK₀Sub, hK₀Fin⟩ := (mem_nsvFinSubsetsIn hW).mp hK₀In
  -- For any `m ∈ ω`, let `K_m = insert m K₀ ∈ FinW` and `G_m = { ι(ξ) ∩ K_m | ξ ∈ U } ∈ FinFinW`.
  -- Since `K₀` is finite, there are infinitely many `m ∈ ω \ K₀` (so infinitely many distinct
  -- `K_m`,
  -- hence infinitely many distinct `d_m = (K_m, G_m) ∈ D`), so some `m` has `eD(d_m) > N`!
  have hMkG : ∀ K ∈ FinW, ∃ G ∈ FinFinW, ∀ S, S ∈ G ↔ ∃ ξ ∈ U, S = apply ι ξ ∩ K :=
    fun K hK => b3_indep_family_mkg hιM hιInj hUM hUSub hUFin hK
  obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW
  obtain ⟨K, hKIn, G, hGIn, hK₀SubK, hGMem, hjBig⟩ :=
    b3_indep_family_big_code kN heDInj hK₀M hK₀Sub hK₀Fin hMkG
  let d := ZFSet.pair K G
  have hdD : d ∈ D := ZFSet.pair_mem_prod.mpr ⟨hKIn, hGIn⟩
  let n := apply eD d
  have hnW : n ∈ ZFSet.omega := apply_mem_codomain heDInj.1 hdD
  have hdn : ZFSet.pair d n ∈ eD := pair_apply_mem (isFunction_of_isFunc heDInj.1)
    ((dom_eq_of_isFunc heDInj.1).symm ▸ hdD)
  refine ⟨n, hnW, hjBig, fun ξ hξU => ?_, fun η hηV hnη => ?_⟩
  · exact (hJMem ξ (hUSub hξU) n).mpr ⟨hnW, K, hKIn, G, hGIn, hdn, (hGMem _).mpr ⟨ξ, hξU, rfl⟩⟩
  · obtain ⟨_, K', hK', G', hG', hdn', hInG'⟩ := (hJMem η (hVSub hηV) n).mp hnη
    have hd'Eq : ZFSet.pair K' G' = d := heDInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hK',
      hG'⟩) d hdD n hnW hdn' hdn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd'Eq
    obtain ⟨ξ, hξU, hIntEq⟩ := (hGMem _).mp hInG'
    have hξneη : ξ ≠ η := fun h => hDisj ξ hξU (h ▸ hηV)
    have hιNe : apply ι ξ ≠ apply ι η := fun h => hξneη (hιInj.apply_inj (hUSub hξU) (hVSub hηV) h)
    have hξF : apply ι ξ ∈ F := mem_ran.mpr ⟨ξ, mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hιInj.1) ((dom_eq_of_isFunc hιInj.1).symm ▸ hUSub hξU),
        ξ, ZFSet.mem_union.mpr (Or.inl hξU), apply ι ξ, rfl⟩⟩
    have hηF : apply ι η ∈ F := mem_ran.mpr ⟨η, mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hιInj.1) ((dom_eq_of_isFunc hιInj.1).symm ▸ hVSub hηV),
        η, ZFSet.mem_union.mpr (Or.inr hηV), apply ι η, rfl⟩⟩
    apply hK₀Sep _ hηF _ hξF hιNe.symm
    ext x; simp only [ZFSet.mem_inter]
    constructor
    · rintro ⟨hxη, hxK₀⟩
      have : x ∈ apply ι ξ ∩ K' := hIntEq ▸ ZFSet.mem_inter.mpr ⟨hxη, hK₀SubK hxK₀⟩
      exact ⟨(ZFSet.mem_inter.mp this).1, hxK₀⟩
    · rintro ⟨hxξ, hxK₀⟩
      have : x ∈ apply ι η ∩ K' := hIntEq.symm ▸ ZFSet.mem_inter.mpr ⟨hxξ, hK₀SubK hxK₀⟩
      exact ⟨(ZFSet.mem_inter.mp this).1, hxK₀⟩

/-- Helper for
`pseudoIntersectionNumberEqContinuumIn_and_not_chIn_implies_powerAleph1EqContinuumIn`:
construct the `≤ ℵ₁`-sized family `ℱ_X` coding `X ⊆ ω₁`. -/
private theorem b3_p_eq_c_family_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {J X : ZFSet.{u}} (hJM : J ∈ M)
    (hJFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) J)
    (hXM : X ∈ M) (hXSub : X ⊆ aleph1In M) :
    ∃ ℱ ∈ M, HasInjectionIn M ℱ (aleph1In M) ∧
      ℱ ⊆ TransitiveModel.powersetIn M ZFSet.omega ∧
      ∀ S, S ∈ ℱ ↔ ∃ ξ ∈ aleph1In M,
        (ξ ∈ X ∧ S = apply J ξ) ∨ (ξ ∉ X ∧ S = ZFSet.omega \ apply J ξ) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  let ℱ := ZFSet.sep (fun S =>
      ∃ ξ ∈ aleph1In M, ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ J ∧
        ((ξ ∈ X ∧ S = A) ∨ (ξ ∉ X ∧ (∀ n ∈ S, n ∈ ZFSet.omega ∧ n ∉ A) ∧
          ∀ n ∈ ZFSet.omega, n ∉ A → n ∈ S))) (TransitiveModel.powersetIn M ZFSet.omega)
  have hℱM : ℱ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ A ∈ ρ 2, ZFSet.pair ξ A ∈ ρ 3 ∧
          ((ξ ∈ ρ 4 ∧ ρ 0 = A) ∨ (ξ ∉ ρ 4 ∧ (∀ n ∈ ρ 0, n ∈ ρ 5 ∧ n ∉ A) ∧
            ∀ n ∈ ρ 5, n ∉ A → n ∈ ρ 0))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (((PureDelta0.mem 1 6).and (PureDelta0.eq 2 0)).or
         ((PureDelta0.mem 1 6).not.and
           ((PureDelta0.ball 2 ((PureDelta0.mem 0 8).and (PureDelta0.mem 0 1).not)).and
            (PureDelta0.ball 7 ((PureDelta0.mem 0 1).not.imp (PureDelta0.mem 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M ZFSet.omega, J, X, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPowW
        · exact hJM
        · exact hXM
        · exact hW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hPowW
  have hℱMem : ∀ S, S ∈ ℱ ↔
      ∃ ξ ∈ aleph1In M, (ξ ∈ X ∧ S = apply J ξ) ∨ (ξ ∉ X ∧ S = ZFSet.omega \ apply J ξ) := by
    intro S; simp only [ℱ, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, ξ, hξ, A, _, hξA, hOr⟩
      have hAEq : A = apply J ξ := (apply_eq_of_mem (isFunction_of_isFunc hJFunc) hξA).symm
      rcases hOr with ⟨h1, rfl⟩ | ⟨h1, h2, h3⟩
      · exact ⟨ξ, hξ, Or.inl ⟨h1, hAEq⟩⟩
      · exact ⟨ξ, hξ, Or.inr ⟨h1, ZFSet.ext fun n => by
          rw [ZFSet.mem_sdiff, ← hAEq]; exact ⟨h2 n, fun ⟨hW', hA'⟩ => h3 n hW' hA'⟩⟩⟩
    · rintro ⟨ξ, hξ, ⟨hξX, rfl⟩ | ⟨hξNot, rfl⟩⟩
      · have hJp :=
          pair_apply_mem (isFunction_of_isFunc hJFunc) ((dom_eq_of_isFunc hJFunc).symm ▸ hξ)
        have hJIn := (ZFSet.pair_mem_prod.mp (hJFunc.1 hJp)).2
        exact ⟨hJIn, ξ, hξ, apply J ξ, hJIn, hJp, Or.inl ⟨hξX, rfl⟩⟩
      · have hJp :=
          pair_apply_mem (isFunction_of_isFunc hJFunc) ((dom_eq_of_isFunc hJFunc).symm ▸ hξ)
        have hJIn := (ZFSet.pair_mem_prod.mp (hJFunc.1 hJp)).2
        have hCompIn : ZFSet.omega \ apply J ξ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          (TransitiveModel.mem_powersetIn hW).mpr ⟨TransitiveModel.sdiff_mem hW
            (TransitiveModel.trans hPowW hJIn), fun _ hx => (ZFSet.mem_sdiff.mp hx).1⟩
        exact ⟨hCompIn, ξ, hξ, apply J ξ, hJIn, hJp, Or.inr ⟨hξNot,
          fun n hn => ZFSet.mem_sdiff.mp hn, fun n hn hna => ZFSet.mem_sdiff.mpr ⟨hn, hna⟩⟩⟩
  -- `ω₁` surjects onto `ℱ` (so `HasInjectionIn M ℱ (aleph1In M)`)!
  have hℱInj : HasInjectionIn M ℱ (aleph1In M) := by
    let surj := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ S ∈ ℱ, z = ZFSet.pair ξ S ∧
        ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ A ∈ J ∧
          ((ξ ∈ X ∧ S = A) ∨ (ξ ∉ X ∧ (∀ n ∈ S, n ∈ ZFSet.omega ∧ n ∉ A) ∧
            ∀ n ∈ ZFSet.omega, n ∉ A → n ∈ S))) (ZFSet.prod (aleph1In M) ℱ)
    have hSurjM : surj ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧
            ∃ A ∈ ρ 3, ZFSet.pair ξ A ∈ ρ 4 ∧
              ((ξ ∈ ρ 5 ∧ S = A) ∨ (ξ ∉ ρ 5 ∧ (∀ n ∈ S, n ∈ ρ 6 ∧ n ∉ A) ∧
                ∀ n ∈ ρ 6, n ∉ A → n ∈ S))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
            (((PureDelta0.mem 2 8).and (PureDelta0.eq 1 0)).or
             ((PureDelta0.mem 2 8).not.and
               ((PureDelta0.ball 1 ((PureDelta0.mem 0 10).and (PureDelta0.mem 0 1).not)).and
                (PureDelta0.ball 9 ((PureDelta0.mem 0 1).not.imp (PureDelta0.mem 0 2))))))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [aleph1In M, ℱ, TransitiveModel.powersetIn M ZFSet.omega, J, X, ZFSet.omega]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact h1M
          · exact hℱM
          · exact hPowW
          · exact hJM
          · exact hXM
          · exact hW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h1M hℱM)
    refine hasInjectionIn_of_hasSurjectionIn hℱM h1M ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun ξ hξ =>
      ?_⟩,
      fun S hS => ?_⟩
    · have hJp := pair_apply_mem (isFunction_of_isFunc hJFunc) ((dom_eq_of_isFunc hJFunc).symm ▸ hξ)
      have hJIn := (ZFSet.pair_mem_prod.mp (hJFunc.1 hJp)).2
      by_cases hξX : ξ ∈ X
      · have hSIn : apply J ξ ∈ ℱ := (hℱMem _).mpr ⟨ξ, hξ, Or.inl ⟨hξX, rfl⟩⟩
        refine ⟨apply J ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hSIn⟩, ξ, hξ,
          apply J ξ, hSIn, rfl, apply J ξ, hJIn, hJp, Or.inl ⟨hξX, rfl⟩⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, A, _, hξA, hOr⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hAEq : A = apply J ξ := (apply_eq_of_mem (isFunction_of_isFunc hJFunc) hξA).symm
        rcases hOr with ⟨_, rfl⟩ | ⟨hNo, _⟩
        · exact hAEq
        · exact (hNo hξX).elim
      · have hSIn : ZFSet.omega \ apply J ξ ∈ ℱ := (hℱMem _).mpr ⟨ξ, hξ, Or.inr ⟨hξX, rfl⟩⟩
        refine ⟨ZFSet.omega \ apply J ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hSIn⟩,
          ξ, hξ, ZFSet.omega \ apply J ξ, hSIn, rfl, apply J ξ, hJIn, hJp, Or.inr ⟨hξX,
            fun n hn => ZFSet.mem_sdiff.mp hn, fun n hn hna => ZFSet.mem_sdiff.mpr ⟨hn, hna⟩⟩⟩,
          fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, A, _, hξA, hOr⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hAEq : A = apply J ξ := (apply_eq_of_mem (isFunction_of_isFunc hJFunc) hξA).symm
        rcases hOr with ⟨hYes, _⟩ | ⟨_, h1, h2⟩
        · exact (hξX hYes).elim
        · ext n; rw [ZFSet.mem_sdiff, ← hAEq]; exact ⟨h1 n, fun ⟨h1', h2'⟩ => h2 n h1' h2'⟩
    · obtain ⟨ξ, hξ, ⟨hξX, rfl⟩ | ⟨hξNot, rfl⟩⟩ := (hℱMem S).mp hS
      · have hJp :=
          pair_apply_mem (isFunction_of_isFunc hJFunc) ((dom_eq_of_isFunc hJFunc).symm ▸ hξ)
        exact ⟨ξ, hξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hS⟩, ξ, hξ, apply J ξ, hS,
          rfl, apply J ξ, (ZFSet.pair_mem_prod.mp (hJFunc.1 hJp)).2, hJp, Or.inl ⟨hξX, rfl⟩⟩⟩
      · have hJp :=
          pair_apply_mem (isFunction_of_isFunc hJFunc) ((dom_eq_of_isFunc hJFunc).symm ▸ hξ)
        exact ⟨ξ, hξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hS⟩, ξ, hξ,
          ZFSet.omega \ apply J ξ, hS, rfl, apply J ξ, (ZFSet.pair_mem_prod.mp (hJFunc.1 hJp)).2,
          hJp, Or.inr ⟨hξNot, fun n hn => ZFSet.mem_sdiff.mp hn,
            fun n hn hna => ZFSet.mem_sdiff.mpr ⟨hn, hna⟩⟩⟩⟩
  exact ⟨ℱ, hℱM, hℱInj, ZFSet.sep_subset, hℱMem⟩

/-- Helper for
`pseudoIntersectionNumberEqContinuumIn_and_not_chIn_implies_powerAleph1EqContinuumIn`:
verify `HasSFIPIn M ℱ` from independence of `J`. -/
private theorem b3_p_eq_c_family_sfip {M : Set ZFSet.{u}} [TransitiveModel M]
    {J X ℱ : ZFSet.{u}}
    (hJIndep : ∀ U ∈ nsvFinSubsetsIn M (aleph1In M), ∀ V ∈ nsvFinSubsetsIn M (aleph1In M),
      (∀ ξ ∈ U, ξ ∉ V) → ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ∈ n ∧
        (∀ ξ ∈ U, n ∈ apply J ξ) ∧ (∀ η ∈ V, n ∉ apply J η))
    (hℱSub : ℱ ⊆ TransitiveModel.powersetIn M ZFSet.omega)
    (hℱMem : ∀ S, S ∈ ℱ ↔ ∃ ξ ∈ aleph1In M,
      (ξ ∈ X ∧ S = apply J ξ) ∨ (ξ ∉ X ∧ S = ZFSet.omega \ apply J ξ)) :
    HasSFIPIn M ℱ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  refine ⟨hℱSub, ?_, fun F hFM hFSub _ hFFin N hNW => ?_⟩
  · intro hE
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
    by_cases h0X : (∅ : ZFSet.{u}) ∈ X
    · exact ZFSet.notMem_empty _ (hE ▸ (hℱMem _).mpr ⟨∅, h01, Or.inl ⟨h0X, rfl⟩⟩)
    · exact ZFSet.notMem_empty _ (hE ▸ (hℱMem _).mpr ⟨∅, h01, Or.inr ⟨h0X, rfl⟩⟩)
  -- For each `S ∈ F`, pick the least `ξ ∈ ω₁` witnessing `S ∈ ℱ`, partition into `U ⊆ X`, `V ⊆ ω₁ \
  -- X`!
  · let U := ZFSet.sep (fun ξ => ξ ∈ X ∧ apply J ξ ∈ F ∧ ∀ ξ' ∈ ξ,
      apply J ξ' ≠ apply J ξ) (aleph1In M)
    let V := ZFSet.sep (fun ξ => ξ ∉ X ∧ ZFSet.omega \ apply J ξ ∈ F ∧
        ∀ ξ' ∈ ξ, ZFSet.omega \ apply J ξ' ≠ ZFSet.omega \ apply J ξ) (aleph1In M)
    -- Actually even simpler: finite induction on `F` gives finite `U, V ⊆ ω₁` with `U ⊆ X`, `V ∩ X
    -- = ∅`
    -- such that `∀ S ∈ F, (∃ ξ ∈ U, S = apply J ξ) ∨ (∃ η ∈ V, S = ZFSet.omega \ apply J η)`!
    have hUV : ∃ U ∈ nsvFinSubsetsIn M (aleph1In M), ∃ V ∈ nsvFinSubsetsIn M (aleph1In M),
        (∀ ξ ∈ U, ξ ∉ V) ∧ ∀ S ∈ F, (∃ ξ ∈ U, S = apply J ξ) ∨ (∃ η ∈ V,
          S = ZFSet.omega \ apply J η) := by
      obtain ⟨k, f, hfM, hfBij⟩ := hFFin
      have hAux : ∀ (m : ℕ) (G g : ZFSet.{u}), G ∈ M → G ⊆ ℱ → g ∈ M →
          IsBijection (zfNat.{u} m) G g →
          ∃ U ∈ nsvFinSubsetsIn M (aleph1In M), ∃ V ∈ nsvFinSubsetsIn M (aleph1In M),
            U ⊆ X ∧ (∀ η ∈ V, η ∉ X) ∧
            ∀ S ∈ G, (∃ ξ ∈ U, S = apply J ξ) ∨ (∃ η ∈ V, S = ZFSet.omega \ apply J η) := by
        intro m; induction m with
        | zero =>
          intro G g _ _ _ hgBij
          have hEIn : (∅ : ZFSet.{u}) ∈ nsvFinSubsetsIn M (aleph1In M) :=
            (mem_nsvFinSubsetsIn h1M).mpr ⟨TransitiveModel.empty_mem M,
              fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
          refine ⟨∅, hEIn, ∅, hEIn, fun _ h => (ZFSet.notMem_empty _ h).elim,
            fun _ h => (ZFSet.notMem_empty _ h).elim, fun S hS => ?_⟩
          obtain ⟨i, hi, _⟩ := hgBij.2.2 S hS; exact (ZFSet.notMem_empty _ hi).elim
        | succ m ih =>
          intro G g hGM hGSub hgM hgBij
          have hmM : zfNat.{u} m ∈ M := TransitiveModel.trans hW (zfNat_mem_omega m)
          have hmMem : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
          obtain ⟨S₀, hmS₀, _⟩ := hgBij.1.1.2 (zfNat m) hmMem
          have hS₀G : S₀ ∈ G := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hmS₀)).2
          let G' := G \ {S₀}
          have hG'M : G' ∈ M := TransitiveModel.sdiff_mem hGM
            (TransitiveModel.singleton_mem (TransitiveModel.trans hGM hS₀G))
          let g' := restrict g (zfNat.{u} m)
          have hg'M : g' ∈ M := restrict_mem hgM hmM
          have hg'Bij : IsBijection (zfNat.{u} m) G' g' := by
            have hg'F : ZFSet.IsFunc (zfNat.{u} m) G' g' :=
              ⟨fun z hz => by
                obtain ⟨hzg, i, hi, y, rfl⟩ := mem_restrict.mp hz
                have hyG := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hzg)).2
                refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyG, fun hS => ?_⟩⟩
                rw [ZFSet.mem_singleton.mp hS] at hzg
                exact ZFSet.mem_irrefl i (hgBij.1.2 i (ZFSet.mem_insert_of_mem _ hi)
                  (zfNat m) hmMem S₀ hS₀G hzg hmS₀ ▸ hi),
               fun i hi => let ⟨y, hiy, hu⟩ := hgBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
                ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' =>
                  hu y' (mem_restrict.mp hy').1⟩⟩
            refine ⟨⟨hg'F, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
              hgBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
                (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
              hg'F, fun y hy => ?_⟩
            obtain ⟨hyG, hyne⟩ := ZFSet.mem_sdiff.mp hy
            obtain ⟨i, hi, hiy⟩ := hgBij.2.2 y hyG
            rcases ZFSet.mem_insert_iff.mp hi with rfl | him
            · exact (hyne (ZFSet.mem_singleton.mpr
                ((isFunction_of_isFunc hgBij.1.1).2 (zfNat m) y S₀ hiy hmS₀))).elim
            · exact ⟨i, him, mem_restrict.mpr ⟨hiy, i, him, y, rfl⟩⟩
          obtain ⟨U', hU', V', hV', hU'X, hV'Not, hCov'⟩ :=
            ih G' g' hG'M (fun x hx => hGSub (ZFSet.mem_sdiff.mp hx).1) hg'M hg'Bij
          obtain ⟨hU'M, hU'Sub, hU'Fin⟩ := (mem_nsvFinSubsetsIn h1M).mp hU'
          obtain ⟨hV'M, hV'Sub, hV'Fin⟩ := (mem_nsvFinSubsetsIn h1M).mp hV'
          obtain ⟨ξ₀, hξ₀1, ⟨hξ₀X, hS₀Eq⟩ | ⟨hξ₀Not, hS₀Eq⟩⟩ := (hℱMem S₀).mp (hGSub hS₀G)
          · have hξ₀M : ξ₀ ∈ M := TransitiveModel.trans h1M hξ₀1
            refine ⟨insert ξ₀ U', (mem_nsvFinSubsetsIn h1M).mpr
              ⟨TransitiveModel.insert_mem hξ₀M hU'M,
               fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hξ₀1) (fun h => hU'Sub h),
               isFiniteIn_insert hξ₀M hU'M hU'Fin⟩, V', hV',
              fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hξ₀X) (fun h => hU'X h),
              hV'Not, fun S hS => ?_⟩
            by_cases hEq : S = S₀
            · exact Or.inl ⟨ξ₀, ZFSet.mem_insert _ _, hEq.trans hS₀Eq⟩
            · rcases hCov' S (ZFSet.mem_sdiff.mpr ⟨hS, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
                with ⟨ξ, hξ, hE⟩ | ⟨η, hη, hE⟩
              · exact Or.inl ⟨ξ, ZFSet.mem_insert_of_mem _ hξ, hE⟩
              · exact Or.inr ⟨η, hη, hE⟩
          · have hξ₀M : ξ₀ ∈ M := TransitiveModel.trans h1M hξ₀1
            refine ⟨U', hU', insert ξ₀ V', (mem_nsvFinSubsetsIn h1M).mpr
              ⟨TransitiveModel.insert_mem hξ₀M hV'M,
               fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hξ₀1) (fun h => hV'Sub h),
               isFiniteIn_insert hξ₀M hV'M hV'Fin⟩, hU'X,
              fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hξ₀Not) (fun h => hV'Not z h),
              fun S hS => ?_⟩
            by_cases hEq : S = S₀
            · exact Or.inr ⟨ξ₀, ZFSet.mem_insert _ _, hEq.trans hS₀Eq⟩
            · rcases hCov' S (ZFSet.mem_sdiff.mpr ⟨hS, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
                with ⟨ξ, hξ, hE⟩ | ⟨η, hη, hE⟩
              · exact Or.inl ⟨ξ, hξ, hE⟩
              · exact Or.inr ⟨η, ZFSet.mem_insert_of_mem _ hη, hE⟩
      obtain ⟨U, hU, V, hV, hUX, hVNot, hCov⟩ := hAux k F f hFM hFSub hfM hfBij
      exact ⟨U, hU, V, hV, fun ξ hξU hξV => hVNot ξ hξV (hUX hξU), hCov⟩
    obtain ⟨U, hU, V, hV, hDisj, hCov⟩ := hUV
    obtain ⟨n, hnW, hNn, hnU, hnV⟩ := hJIndep U hU V hV hDisj N hNW
    refine ⟨n, hnW, hNn, fun S hSF => ?_⟩
    rcases hCov S hSF with ⟨ξ, hξU, rfl⟩ | ⟨η, hηV, rfl⟩
    · exact hnU ξ hξU
    · exact ZFSet.mem_sdiff.mpr ⟨hnW, hnV η hηV⟩

/-- **ZFC Implication (`𝔭 = 𝔠 ∧ ¬ CH → 2^{ℵ₁} = 𝔠`):**
if `𝔭 = 𝔠` and `¬ CH` hold in `M`, then `2^{ℵ₁} = 𝔠` holds in `M` (via a Fichtenholz–Kantorovich
independent family of size `ℵ₁`). -/
theorem pseudoIntersectionNumberEqContinuumIn_and_not_chIn_implies_powerAleph1EqContinuumIn
    (hPC : PseudoIntersectionNumberEqContinuumIn M) (hNotCH : ¬ CHIn M) :
    PowerAleph1EqContinuumIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M := TransitiveModel.powersetIn_mem h1M
  obtain ⟨J, hJM, hJFunc, hJIndep⟩ := b3_exists_independent_family_aleph1 (M := M)
  -- For every `X ∈ 𝒫^M(ω₁)`, `∃ P ∈ 𝒫^M(ω)` infinite with `∀ ξ ∈ X, P ⊆* J(ξ)` and `∀ η ∈ ω₁ \ X, P
  -- ⊆* ω \ J(η)`!
  have hExCode : ∀ X ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega P ∧
        (∀ ξ ∈ X, AlmostSubset P (apply J ξ)) ∧
        (∀ η ∈ aleph1In M, η ∉ X → AlmostSubset P (ZFSet.omega \ apply J η)) := by
    intro X hX
    obtain ⟨hXM, hXSub⟩ := (TransitiveModel.mem_powersetIn h1M).mp hX
    -- Build `ℱ_X = { if ξ ∈ X then J(ξ) else ω \ J(ξ) | ξ ∈ ω₁ }`!
    obtain ⟨ℱ, hℱM, hℱInj, hℱSub, hℱMem⟩ := b3_p_eq_c_family_inj hJM hJFunc hXM hXSub
    have hSFIP : HasSFIPIn M ℱ := b3_p_eq_c_family_sfip hJIndep hℱSub hℱMem
    obtain ⟨P, hPIn, hPInf,
      hPSub⟩ := hPC (aleph1In M) h1M isOrdinal_aleph1In hNotCH ℱ hℱM hℱInj hSFIP
    refine ⟨P, hPIn, hPInf, fun ξ hξX => hPSub _ ((hℱMem _).mpr ⟨ξ, hXSub hξX, Or.inl ⟨hξX, rfl⟩⟩),
      fun η hη1 hηNot => hPSub _ ((hℱMem _).mpr ⟨η, hη1, Or.inr ⟨hηNot, rfl⟩⟩)⟩
  -- Pick the `≤_WO`-least `P ∈ 𝒫^M(ω)` for each `X ∈ 𝒫^M(ω₁)` to form an injection `𝒫^M(ω₁) ↪
  -- 𝒫^M(ω)`!
  obtain ⟨δ, hδM, hδOrd, eWO, heWOM, heWOBij⟩ := exists_hasBijectionIn_ordinal (M := M) hPowW
  let Good := ZFSet.sep (fun z => ∃ X ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega, z = ZFSet.pair X P ∧
      (∀ N ∈ ZFSet.omega, ∃ n ∈ P, N ∈ n) ∧
      (∀ ξ ∈ X, ∃ N ∈ ZFSet.omega, ∀ n ∈ P, N ∈ n → ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega,
        ZFSet.pair ξ A ∈ J ∧ n ∈ A) ∧
      (∀ η ∈ aleph1In M, η ∉ X → ∃ N ∈ ZFSet.omega, ∀ n ∈ P, N ∈ n →
        ∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair η A ∈ J → n ∉ A))
    (ZFSet.prod (TransitiveModel.powersetIn M (aleph1In M))
      (TransitiveModel.powersetIn M ZFSet.omega))
  have hGoodM : Good ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- 0=z, 1=𝒫(ω₁), 2=𝒫(ω), 3=ω, 4=ω₁, 5=J
        ∃ X ∈ ρ 1, ∃ P ∈ ρ 2, ρ 0 = ZFSet.pair X P ∧
          (∀ N ∈ ρ 3, ∃ n ∈ P, N ∈ n) ∧
          (∀ ξ ∈ X, ∃ N ∈ ρ 3, ∀ n ∈ P, N ∈ n → ∃ A ∈ ρ 2, ZFSet.pair ξ A ∈ ρ 5 ∧ n ∈ A) ∧
          (∀ η ∈ ρ 4, η ∉ X → ∃ N ∈ ρ 3, ∀ n ∈ P, N ∈ n →
            ∀ A ∈ ρ 2, ZFSet.pair η A ∈ ρ 5 → n ∉ A)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 5 (PureDelta0.bex 1 (PureDelta0.mem 1 0))).and
         ((PureDelta0.ball 1 (PureDelta0.bex 6 (PureDelta0.ball 2
            ((PureDelta0.mem 1 0).imp (PureDelta0.bex 7 ((PureDelta0.pair_mem 3 0 11).and
              (PureDelta0.mem 1 0))))))).and
          (PureDelta0.ball 6 ((PureDelta0.mem 0 2).not.imp
            (PureDelta0.bex 6 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
              (PureDelta0.ball 7 ((PureDelta0.pair_mem 3 0 11).imp
                (PureDelta0.mem 1 0).not)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [TransitiveModel.powersetIn M (aleph1In M),
        TransitiveModel.powersetIn M ZFSet.omega, ZFSet.omega, aleph1In M, J] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hPow1
      · exact hPowW
      · exact hW
      · exact h1M
      · exact hJM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hPow1 hPowW)
  let emb := ZFSet.sep (fun z => ∃ X ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega, z = ZFSet.pair X P ∧
        ZFSet.pair X P ∈ Good ∧ ∃ i ∈ δ, ZFSet.pair i P ∈ eWO ∧
          ∀ j ∈ i, ∀ P' ∈ TransitiveModel.powersetIn M ZFSet.omega,
            ZFSet.pair j P' ∈ eWO → ZFSet.pair X P' ∉ Good)
    (ZFSet.prod (TransitiveModel.powersetIn M (aleph1In M))
      (TransitiveModel.powersetIn M ZFSet.omega))
  have hEmbM : emb ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ X ∈ ρ 1, ∃ P ∈ ρ 2, ρ 0 = ZFSet.pair X P ∧ ZFSet.pair X P ∈ ρ 3 ∧
          ∃ i ∈ ρ 4, ZFSet.pair i P ∈ ρ 5 ∧
            ∀ j ∈ i, ∀ P' ∈ ρ 2, ZFSet.pair j P' ∈ ρ 5 → ZFSet.pair X P' ∉ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 10).imp
            (PureDelta0.pair_mem 4 0 8).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [TransitiveModel.powersetIn M (aleph1In M),
        TransitiveModel.powersetIn M ZFSet.omega, Good, δ, eWO] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hPow1
      · exact hPowW
      · exact hGoodM
      · exact hδM
      · exact heWOM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hPow1 hPowW)
  refine ⟨emb, hEmbM, ⟨ZFSet.sep_subset, fun X hX => ?_⟩, fun X₁ hX₁ X₂ hX₂ P hP h1 h2 => ?_⟩
  · obtain ⟨P₀, hP₀In, hP₀Inf, hP₀In', hP₀Out'⟩ := hExCode X hX
    have hXSub := ((TransitiveModel.mem_powersetIn h1M).mp hX).2
    have hGood0 : ZFSet.pair X P₀ ∈ Good := by
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hP₀In⟩, X, hX, P₀, hP₀In, rfl,
        hP₀Inf.2, fun ξ hξX => ?_, fun η hη1 hηNot => ?_⟩
      · obtain ⟨N, hNW, hSub⟩ := hP₀In' ξ hξX
        have hJp := pair_apply_mem (isFunction_of_isFunc hJFunc)
          ((dom_eq_of_isFunc hJFunc).symm ▸ hXSub hξX)
        exact ⟨N, hNW, fun n hnP hNn => ⟨apply J ξ, (ZFSet.pair_mem_prod.mp (hJFunc.1 hJp)).2,
          hJp, hSub n hnP hNn⟩⟩
      · obtain ⟨N, hNW, hSub⟩ := hP₀Out' η hη1 hηNot
        exact ⟨N, hNW, fun n hnP hNn A _ hηA hnA => by
          have hAEq : A = apply J η := (apply_eq_of_mem (isFunction_of_isFunc hJFunc) hηA).symm
          exact (ZFSet.mem_sdiff.mp (hSub n hnP hNn)).2 (hAEq ▸ hnA)⟩
    obtain ⟨i₀, hi₀δ, hi₀P₀⟩ := heWOBij.2.2 P₀ hP₀In
    let S : Set Ordinal.{u} :=
      { rk | ∃ i ∈ δ, rk = i.rank ∧ ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega,
          ZFSet.pair i P ∈ eWO ∧ ZFSet.pair X P ∈ Good }
    obtain ⟨i, hiδ, hirk, P, hPIn, hiP, hXP⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨i₀.rank, i₀, hi₀δ, rfl, P₀, hP₀In, hi₀P₀, hGood0⟩
    have hMin : ∀ j ∈ i, ∀ P' ∈ TransitiveModel.powersetIn M ZFSet.omega,
        ZFSet.pair j P' ∈ eWO → ZFSet.pair X P' ∉ Good := fun j hj P' hP' hjP' hXP' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨j, hδOrd.isTransitive _ hiδ hj, rfl, P', hP', hjP', hXP'⟩
        (hirk ▸ ZFSet.rank_lt_of_mem hj)
    refine ⟨P, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hPIn⟩, X, hX, P, hPIn, rfl,
      hXP, i, hiδ, hiP, hMin⟩, fun P' hP' => ?_⟩
    obtain ⟨_, _, _, _, hP'In, hp, hXP', i', hi'δ, hi'P', hMin'⟩ := ZFSet.mem_sep.mp hP'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hi'δ) (hδOrd.mem hiδ) with hlt | heq | hgt
    · exact (hMin i' hlt P' hP'In hi'P' hXP').elim
    · exact (isFunction_of_isFunc heWOBij.1.1).2 i P' P (heq ▸ hi'P') hiP
    · exact (hMin' i hgt P hPIn hiP hXP).elim
  · -- Injectivity: if `(X₁, P) ∈ emb` and `(X₂, P) ∈ emb`, then `X₁ = X₂`!
    obtain ⟨_, _, _, _, _, hp1, hG1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, hG2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨_, _, _, _, _, hp1', hInf, hIn1, hOut1⟩ := ZFSet.mem_sep.mp hG1
    obtain ⟨_, _, _, _, _, hp2', _, hIn2, hOut2⟩ := ZFSet.mem_sep.mp hG2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2'
    have hSub1 := ((TransitiveModel.mem_powersetIn h1M).mp hX₁).2
    have hSub2 := ((TransitiveModel.mem_powersetIn h1M).mp hX₂).2
    ext ξ; constructor
    · intro hξ1
      by_contra hξ2
      obtain ⟨N₁, hN₁W, h1'⟩ := hIn1 ξ hξ1
      obtain ⟨N₂, hN₂W, h2'⟩ := hOut2 ξ (hSub1 hξ1) hξ2
      obtain ⟨k1, rfl⟩ := mem_omega_iff.mp hN₁W; obtain ⟨k2, rfl⟩ := mem_omega_iff.mp hN₂W
      obtain ⟨n, hnP, hMax⟩ := hInf (zfNat (max k1 k2)) (zfNat_mem_omega _)
      have hnW := ((TransitiveModel.mem_powersetIn hW).mp hP).2 hnP
      obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hnW
      have hkn : max k1 k2 < kn := zfNat_mem_iff.mp hMax
      obtain ⟨A, hAIn, hξA, hnA⟩ := h1' (zfNat kn) hnP (zfNat_mem_iff.mpr (by omega))
      exact h2' (zfNat kn) hnP (zfNat_mem_iff.mpr (by omega)) A hAIn hξA hnA
    · intro hξ2
      by_contra hξ1
      obtain ⟨N₁, hN₁W, h1'⟩ := hIn2 ξ hξ2
      obtain ⟨N₂, hN₂W, h2'⟩ := hOut1 ξ (hSub2 hξ2) hξ1
      obtain ⟨k1, rfl⟩ := mem_omega_iff.mp hN₁W; obtain ⟨k2, rfl⟩ := mem_omega_iff.mp hN₂W
      obtain ⟨n, hnP, hMax⟩ := hInf (zfNat (max k1 k2)) (zfNat_mem_omega _)
      have hnW := ((TransitiveModel.mem_powersetIn hW).mp hP).2 hnP
      obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hnW
      have hkn : max k1 k2 < kn := zfNat_mem_iff.mp hMax
      obtain ⟨A, hAIn, hξA, hnA⟩ := h1' (zfNat kn) hnP (zfNat_mem_iff.mpr (by omega))
      exact h2' (zfNat kn) hnP (zfNat_mem_iff.mpr (by omega)) A hAIn hξA hnA

end Part2AIndependentFamily

/-! ## Part 2B: Product Posets and Kunen VII Exercise H10 (Souslin Preservation) -/

section Part2BKunenH10

/-- The Cartesian product forcing poset `P × Q` inside a transitive model `M`. -/
def b3ProdPoset {M : Set ZFSet.{u}} [TransitiveModel M]
    (P Q : ForcingPoset M) : ForcingPoset M where
  P := ZFSet.prod P.P Q.P
  le := ZFSet.sep (fun pr =>
      ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
        pr = ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂)
    (ZFSet.prod (ZFSet.prod P.P Q.P) (ZFSet.prod P.P Q.P))
  one := ZFSet.pair P.one Q.one
  P_mem := TransitiveModel.prod_mem P.P_mem Q.P_mem
  le_mem := by
    have hPQM := TransitiveModel.prod_mem P.P_mem Q.P_mem
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p₁ ∈ ρ 1, ∃ q₁ ∈ ρ 2, ∃ p₂ ∈ ρ 1, ∃ q₂ ∈ ρ 2,
          ∃ a ∈ ρ 3, a = ZFSet.pair p₁ q₁ ∧ ∃ b ∈ ρ 3, b = ZFSet.pair p₂ q₂ ∧
            ρ 0 = ZFSet.pair a b ∧ ZFSet.pair p₁ p₂ ∈ ρ 4 ∧ ZFSet.pair q₁ q₂ ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 3 (PureDelta0.bex 5
        (PureDelta0.bex 7 ((PureDelta0.isPair 4 3 0).and (PureDelta0.bex 8
          ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 1 0 6).and
            ((PureDelta0.pair_mem 5 3 10).and (PureDelta0.pair_mem 4 2 11))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [P.P, Q.P, ZFSet.prod P.P Q.P, P.le, Q.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact P.P_mem
        · exact Q.P_mem
        · exact hPQM
        · exact P.le_mem
        · exact Q.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]
      refine exists_congr fun p₁ => and_congr_right fun hp₁ =>
        exists_congr fun q₁ => and_congr_right fun hq₁ =>
        exists_congr fun p₂ => and_congr_right fun hp₂ =>
        exists_congr fun q₂ => and_congr_right fun hq₂ => ⟨?_, ?_⟩
      · rintro ⟨_, _, rfl, _, _, rfl, h1, h2, h3⟩; exact ⟨h1, h2, h3⟩
      · rintro ⟨h1, h2, h3⟩
        exact ⟨ZFSet.pair p₁ q₁, ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, rfl,
          ZFSet.pair p₂ q₂, ZFSet.pair_mem_prod.mpr ⟨hp₂, hq₂⟩, rfl, h1, h2, h3⟩)
      (TransitiveModel.prod_mem hPQM hPQM)
  one_mem := TransitiveModel.pair_mem P.one_mem Q.one_mem
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, p, hp, q, hq, p, hp, q, hq,
      rfl, P.le_refl p hp, Q.le_refl q hq⟩
  le_trans := fun x y z hxy hyz => by
    obtain ⟨_, p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, h1, hp12, hq12⟩ := ZFSet.mem_sep.mp hxy
    obtain ⟨_, p₂', _, q₂', _, p₃, hp₃, q₃, hq₃, h2, hp23, hq23⟩ := ZFSet.mem_sep.mp hyz
    obtain ⟨rfl, hyEq⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨hyEq', rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hyEq.symm.trans hyEq')
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, ZFSet.pair_mem_prod.mpr ⟨hp₃, hq₃⟩⟩,
      p₁, hp₁, q₁, hq₁, p₃, hp₃, q₃, hq₃, rfl, P.le_trans hp12 hp23, Q.le_trans hq12 hq23⟩
  le_one := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩,
      p, hp, q, hq, P.one, P.one_mem_P, Q.one, Q.one_mem_P, rfl, P.le_one p hp, Q.le_one q hq⟩

private theorem b3ProdPoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (b3ProdPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ P.P ∧ q₁ ∈ Q.P ∧ p₂ ∈ P.P ∧ q₂ ∈ Q.P ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (b3ProdPoset P Q).le ↔ _
  dsimp only [b3ProdPoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, p₁', hp₁, q₁', hq₁, p₂', hp₂, q₂', hq₂, hE, hp, hq⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hp₁, hq₁, hp₂, hq₂, hp, hq⟩
  · rintro ⟨hp₁, hq₁, hp₂, hq₂, hp, hq⟩
    exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, ZFSet.pair_mem_prod.mpr ⟨hp₂, hq₂⟩⟩,
      p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, rfl, hp, hq⟩

private theorem b3ProdPoset_compat_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}}
    (hp₁ : p₁ ∈ P.P) (hq₁ : q₁ ∈ Q.P) (hp₂ : p₂ ∈ P.P) (hq₂ : q₂ ∈ Q.P) :
    (b3ProdPoset P Q).Compat (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      P.Compat p₁ p₂ ∧ Q.Compat q₁ q₂ := by
  constructor
  · rintro ⟨w, hwP, h1, h2⟩
    obtain ⟨u, huP, v, hvQ, rfl⟩ := ZFSet.mem_prod.mp hwP
    obtain ⟨_, _, _, _, hu1, hv1⟩ := b3ProdPoset_le_iff.mp h1
    obtain ⟨_, _, _, _, hu2, hv2⟩ := b3ProdPoset_le_iff.mp h2
    exact ⟨⟨u, huP, hu1, hu2⟩, ⟨v, hvQ, hv1, hv2⟩⟩
  · rintro ⟨⟨u, huP, hu1, hu2⟩, ⟨v, hvQ, hv1, hv2⟩⟩
    exact ⟨ZFSet.pair u v, ZFSet.pair_mem_prod.mpr ⟨huP, hvQ⟩,
      b3ProdPoset_le_iff.mpr ⟨huP, hvQ, hp₁, hq₁, hu1, hv1⟩,
      b3ProdPoset_le_iff.mpr ⟨huP, hvQ, hp₂, hq₂, hu2, hv2⟩⟩

/-- If `H` is `M`-generic for `b3ProdPoset P Q`, then its first projection
`G₁ = { p | ∃ q, (p, q) ∈ H }`
is `M`-generic for `P`, and `genericSet P G₁ = dom (genericSet (b3ProdPoset P Q) H)`. -/
private theorem b3ProdPoset_fst_generic {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {H : Set ZFSet.{u}} (hH : IsGeneric (b3ProdPoset P Q) H) :
    IsGeneric P { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H } ∧
    genericSet P { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H } = dom (genericSet (b3ProdPoset P Q) H) := by
  let G₁ : Set ZFSet.{u} := { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H }
  have hSub : G₁ ⊆ P.P := fun p ⟨q, _, hpq⟩ => (ZFSet.pair_mem_prod.mp (hH.subset hpq)).1
  have hGen : IsGeneric P G₁ := by
    refine ⟨⟨hSub, ⟨Q.one, Q.one_mem_P, hH.one_mem⟩, fun {p p'} ⟨q, hqQ, hpq⟩ hp' hpp' => ?_,
      fun {p₁ p₂} ⟨q₁, hq₁Q, h1⟩ ⟨q₂, hq₂Q, h2⟩ => ?_⟩, fun D hDM hDDense => ?_⟩
    · exact ⟨q, hqQ, hH.upward hpq (ZFSet.pair_mem_prod.mpr ⟨hp', hqQ⟩)
        (b3ProdPoset_le_iff.mpr ⟨(ZFSet.pair_mem_prod.mp (hH.subset hpq)).1, hqQ, hp', hqQ, hpp',
          Q.le_refl q hqQ⟩)⟩
    · obtain ⟨w, hwH, hw1, hw2⟩ := hH.directed h1 h2
      obtain ⟨r, hrP, s, hsQ, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hwH)
      exact ⟨r, ⟨s, hsQ, hwH⟩, (b3ProdPoset_le_iff.mp hw1).2.2.2.2.1,
        (b3ProdPoset_le_iff.mp hw2).2.2.2.2.1⟩
    · let DQ := ZFSet.prod D Q.P
      have hDQM : DQ ∈ M := TransitiveModel.prod_mem hDM Q.P_mem
      have hDQDense : (b3ProdPoset P Q).IsDense DQ := fun x hx => by
        obtain ⟨p, hpP, q, hqQ, rfl⟩ := ZFSet.mem_prod.mp hx
        obtain ⟨r, hrD, hrp⟩ := hDDense p hpP
        have hrP : r ∈ P.P := (P.le_subset hrp |> ZFSet.pair_mem_prod.mp).1
        exact ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hrD, hqQ⟩,
          b3ProdPoset_le_iff.mpr ⟨hrP, hqQ, hpP, hqQ, hrp, Q.le_refl q hqQ⟩⟩
      obtain ⟨x, hxH, hxDQ⟩ := hH.meets_dense DQ hDQM hDQDense
      obtain ⟨p, hpD, q, hqQ, rfl⟩ := ZFSet.mem_prod.mp hxDQ
      exact ⟨p, ⟨q, hqQ, hxH⟩, hpD⟩
  refine ⟨hGen, ZFSet.ext fun p => ?_⟩
  rw [mem_genericSet hSub, mem_dom]
  constructor
  · rintro ⟨q, _, hpq⟩
    exact ⟨q, (mem_genericSet hH.subset).mpr hpq⟩
  · rintro ⟨q, hpq⟩
    have hpqH := (mem_genericSet hH.subset).mp hpq
    exact ⟨q, (ZFSet.pair_mem_prod.mp (hH.subset hpqH)).2, hpqH⟩

/-- **Single-step product ccc lemma:** if `Q` is `σ`-centred and `Tpos` is ccc in `M`, then
`b3ProdPoset Q Tpos` is ccc in `M`. -/
theorem b3_prod_hasCCC_of_sigmaCentred {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q Tpos : ForcingPoset M) (hQSC : IsSigmaCentredIn M Q) (hTCCC : HasCCC M Tpos) :
    HasCCC M (b3ProdPoset Q Tpos) := by
  obtain ⟨𝒞, h𝒞M, h𝒞Cnt, hCentred, hCov⟩ := hQSC
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨e, heM, heInj⟩ := h𝒞Cnt
  intro A hAM hAAnti
  by_contra hAUnc
  -- Map each `x = (q, t) ∈ A` to the least `n ∈ ω` with `∃ C ∈ 𝒞, (C, n) ∈ e ∧ q ∈ C`!
  let col := ZFSet.sep (fun z => ∃ x ∈ A, ∃ n ∈ ZFSet.omega, z = ZFSet.pair x n ∧
      ∃ q ∈ Q.P, ∃ t ∈ Tpos.P, x = ZFSet.pair q t ∧
        (∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ q ∈ C) ∧
        ∀ m ∈ n, ∀ C ∈ 𝒞, ZFSet.pair C m ∈ e → q ∉ C) (ZFSet.prod A ZFSet.omega)
  have hColM : col ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair x n ∧
          ∃ q ∈ ρ 3, ∃ t ∈ ρ 4, x = ZFSet.pair q t ∧
            (∃ C ∈ ρ 5, ZFSet.pair C n ∈ ρ 6 ∧ q ∈ C) ∧
            ∀ m ∈ n, ∀ C ∈ ρ 5, ZFSet.pair C m ∈ ρ 6 → q ∉ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and (PureDelta0.mem 2 0))).and
           (PureDelta0.ball 2 (PureDelta0.ball 10 ((PureDelta0.pair_mem 0 1 12).imp
             (PureDelta0.mem 3 0).not)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, ZFSet.omega, Q.P, Tpos.P, 𝒞, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact hW
      · exact Q.P_mem
      · exact Tpos.P_mem
      · exact h𝒞M
      · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM hW)
  have hColFunc : ZFSet.IsFunc A ZFSet.omega col := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨q, hqQ, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAAnti.1 hx)
    obtain ⟨C₀, hC₀𝒞, hqC₀⟩ := hCov q hqQ
    obtain ⟨n₀, hC₀n₀, _⟩ := heInj.1.2 C₀ hC₀𝒞
    have hn₀W := (ZFSet.pair_mem_prod.mp (heInj.1.1 hC₀n₀)).2
    let S : Set Ordinal.{u} :=
      { rk | ∃ n ∈ ZFSet.omega, rk = n.rank ∧ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ q ∈ C }
    obtain ⟨n, hnW, hnrk, C, hC𝒞, hCn, hqC⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨n₀.rank, n₀, hn₀W, rfl, C₀, hC₀𝒞, hC₀n₀, hqC₀⟩
    have hMin : ∀ m ∈ n, ∀ C' ∈ 𝒞, ZFSet.pair C' m ∈ e → q ∉ C' := fun m hm C' hC' hC'm hqC' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨m, isOrdinal_omega.isTransitive _ hnW hm, rfl, C', hC', hC'm, hqC'⟩
        (hnrk ▸ ZFSet.rank_lt_of_mem hm)
    refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hnW⟩, ZFSet.pair q t, hx,
      n, hnW, rfl, q, hqQ, t, htT, rfl, ⟨C, hC𝒞, hCn, hqC⟩, hMin⟩, fun n' hn' => ?_⟩
    obtain ⟨_, _, _, _, hn'W, hp, q', _, t', _, hqt, ⟨C', hC', hC'n', hq'C'⟩, hMin'⟩ :=
      ZFSet.mem_sep.mp hn'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqt
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn'W)
        (isOrdinal_omega.mem hnW) with hlt | heq | hgt
    · exact (hMin n' hlt C' hC' hC'n' hq'C').elim
    · exact heq
    · exact (hMin' n hgt C hC𝒞 hCn hqC).elim
  obtain ⟨n₀, hn₀W, hFibUnc⟩ := pigeonhole_uncountable_to_countable hAM hW hColM hAUnc
    (hasInjectionIn_refl hW) hColFunc
  let Fib := ZFSet.sep (fun x => ZFSet.pair x n₀ ∈ col) A
  have hFibM : Fib ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [n₀, col] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact TransitiveModel.trans hW hn₀W
      · exact hColM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  -- Project `Fib` injectively to `Tpos.P`: any two elements of `Fib` have `q₁, q₂ ∈ C`
  -- (compatible!),
  -- so their `Tpos`-coordinates must be INCOMPATIBLE in `Tpos`!
  let proj := ZFSet.sep (fun z => ∃ x ∈ Fib, ∃ t ∈ Tpos.P, z = ZFSet.pair x t ∧
      ∃ q ∈ Q.P, x = ZFSet.pair q t) (ZFSet.prod Fib Tpos.P)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair x t ∧ ∃ q ∈ ρ 3, x = ZFSet.pair q t) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.isPair 0 1 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [Fib, Tpos.P, Q.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hFibM
      · exact Tpos.P_mem
      · exact Q.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFibM Tpos.P_mem)
  have hQCompat : ∀ x₁ ∈ Fib, ∀ x₂ ∈ Fib, ∀ q₁ t₁ q₂ t₂,
      x₁ = ZFSet.pair q₁ t₁ → x₂ = ZFSet.pair q₂ t₂ → Q.Compat q₁ q₂ := by
    intro x₁ hx₁ x₂ hx₂ q₁ t₁ q₂ t₂ h1 h2
    obtain ⟨_, _, _, _, _, hp1, q₁', hq₁Q, _, _, hqt1, ⟨C₁, hC₁, hC₁n, hq₁C₁⟩, _⟩ :=
      ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hx₁).2
    obtain ⟨_, _, _, _, _, hp2, q₂', hq₂Q, _, _, hqt2, ⟨C₂, hC₂, hC₂n, hq₂C₂⟩, _⟩ :=
      ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hx₂).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h1.symm.trans hqt1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h2.symm.trans hqt2)
    have hCEq : C₁ = C₂ := heInj.2 C₁ hC₁ C₂ hC₂ n₀ hn₀W hC₁n hC₂n
    subst hCEq
    have hPairM : ({q₁, q₂} : ZFSet.{u}) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.trans Q.P_mem hq₁Q)
        (TransitiveModel.trans Q.P_mem hq₂Q)
    have hPairFin : IsFiniteIn M ({q₁, q₂} : ZFSet.{u}) := by
      have hEq : ({q₁, q₂} : ZFSet.{u}) = insert q₁ (insert q₂ ∅) := by
        ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, insert_empty_eq]
      rw [hEq]
      exact isFiniteIn_insert (TransitiveModel.trans Q.P_mem hq₁Q)
        (TransitiveModel.insert_mem (TransitiveModel.trans Q.P_mem hq₂Q)
          (TransitiveModel.empty_mem M))
        (isFiniteIn_insert (TransitiveModel.trans Q.P_mem hq₂Q) (TransitiveModel.empty_mem M)
          isFiniteIn_empty)
    obtain ⟨w, hwQ, hwLe⟩ := (hCentred C₁ hC₁).2 {q₁, q₂} hPairM
      (fun z hz => (ZFSet.mem_pair.mp hz).elim (· ▸ hq₁C₁) (· ▸ hq₂C₂)) hPairFin
    exact ⟨w, hwQ, hwLe q₁ (ZFSet.mem_pair.mpr (Or.inl rfl)),
      hwLe q₂ (ZFSet.mem_pair.mpr (Or.inr rfl))⟩
  have hProjInj : IsInjection Fib Tpos.P proj := by
    refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ t ht h1 h2 => ?_⟩
    · obtain ⟨q, hqQ, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAAnti.1 (ZFSet.mem_sep.mp hx).1)
      refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, htT⟩, ZFSet.pair q t, hx,
        t, htT, rfl, q, hqQ, rfl⟩, fun t' ht' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, q', _, hqt⟩ := ZFSet.mem_sep.mp ht'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (ZFSet.pair_inj.mp hqt).2.symm
    · by_contra hne
      obtain ⟨_, _, _, _, _, hp1, q₁, hq₁Q, h1E⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, q₂, hq₂Q, h2E⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact hAAnti.2 x₁ (ZFSet.mem_sep.mp hx₁).1 x₂ (ZFSet.mem_sep.mp hx₂).1 hne
        ((b3ProdPoset_compat_iff hq₁Q ht hq₂Q ht).mpr
          ⟨hQCompat x₁ hx₁ x₂ hx₂ q₁ t q₂ t h1E h2E, ⟨t, ht, Tpos.le_refl t ht, Tpos.le_refl t ht⟩⟩
          |> fun h => h1E.symm ▸ h2E.symm ▸ h)
  let B := ran proj
  have hBM : B ∈ M := ran_mem hProjM
  have hBAnti : Tpos.IsAntichain B := by
    refine ⟨fun t ht => by
      obtain ⟨x, hxt⟩ := mem_ran.mp ht; exact (ZFSet.pair_mem_prod.mp (hProjInj.1.1 hxt)).2,
      fun t₁ ht₁ t₂ ht₂ hne hTComp => ?_⟩
    obtain ⟨x₁, h1⟩ := mem_ran.mp ht₁; obtain ⟨x₂, h2⟩ := mem_ran.mp ht₂
    have hx₁ := (ZFSet.pair_mem_prod.mp (hProjInj.1.1 h1)).1
    have hx₂ := (ZFSet.pair_mem_prod.mp (hProjInj.1.1 h2)).1
    have hxne : x₁ ≠ x₂ := fun h => hne ((isFunction_of_isFunc hProjInj.1).2 x₁ t₁ t₂ h1 (h ▸ h2))
    obtain ⟨_, _, _, _, ht₁T, hp1, q₁, hq₁Q, h1E⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, ht₂T, hp2, q₂, hq₂Q, h2E⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact hAAnti.2 x₁ (ZFSet.mem_sep.mp hx₁).1 x₂ (ZFSet.mem_sep.mp hx₂).1 hxne
      (h1E.symm ▸ h2E.symm ▸ (b3ProdPoset_compat_iff hq₁Q ht₁T hq₂Q ht₂T).mpr
        ⟨hQCompat x₁ hx₁ x₂ hx₂ q₁ t₁ q₂ t₂ h1E h2E, hTComp⟩)
  have hFibInjB : HasInjectionIn M Fib B :=
    ⟨proj, hProjM, ⟨fun z hz => by
      obtain ⟨x, hx, t, _, rfl⟩ := ZFSet.mem_prod.mp (hProjInj.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, hProjInj.1.2⟩,
      fun x₁ hx₁ x₂ hx₂ t _ h1 h2 => hProjInj.2 x₁ hx₁ x₂ hx₂ t
        (ZFSet.pair_mem_prod.mp (hProjInj.1.1 h1)).2 h1 h2⟩
  exact hFibUnc (isCountableIn_of_hasInjectionIn hFibM hBM hFibInjB (hTCCC B hBM hBAnti))

/-- Helper: every normal binary Souslin tree `T` contains `∅`. -/
theorem b3_empty_mem_souslin_tree {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hST : IsBinarySouslinTreeIn M T) : (∅ : ZFSet.{u}) ∈ T := by
  obtain ⟨hLev, hNe, hInit, _, _, _⟩ := hST
  have hEx : ∃ t, t ∈ T := by
    by_contra hNo; push Not at hNo
    exact hNe (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim, fun h =>
      (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨t, htT⟩ := hEx
  obtain ⟨α, hα1, htFunc⟩ := hLev t htT
  have hDom : dom t = α := dom_eq_of_isFunc htFunc
  by_cases hα0 : α = ∅
  · have ht0 : t = ∅ := ZFSet.ext fun z =>
      ⟨fun hz => by
        obtain ⟨γ, hγ, _, _, rfl⟩ := ZFSet.mem_prod.mp (htFunc.1 hz)
        exact (ZFSet.notMem_empty _ (hα0 ▸ hγ)).elim,
       fun h => (ZFSet.notMem_empty _ h).elim⟩
    exact ht0 ▸ htT
  · have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero)
          (isOrdinal_aleph1In.mem hα1) with hlt | heq | hgt
      · exact hlt
      · exact (hα0 heq.symm).elim
      · exact (ZFSet.notMem_empty _ hgt).elim
    have hRes := hInit t htT ∅ (hDom.symm ▸ h0α)
    have hRes0 : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
      p = ZFSet.pair γ b) t = ∅ :=
      ZFSet.ext fun z => ⟨fun hz => by
        obtain ⟨_, γ, hγ, _⟩ := ZFSet.mem_sep.mp hz; exact (ZFSet.notMem_empty _ hγ).elim,
        fun h => (ZFSet.notMem_empty _ h).elim⟩
    exact hRes0 ▸ hRes

/-- The forcing poset associated with a normal binary Souslin tree `T` inside `M`, ordered by
reverse inclusion (`s ≤ t ↔ t ⊆ s`) with top element `∅`. -/
def b3SouslinTreePoset {M : Set ZFSet.{u}} [TransitiveModel M]
    (T : ZFSet.{u}) (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) : ForcingPoset M where
  P := T
  le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  one := ∅
  P_mem := hTM
  le_mem := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ρ 0 = ZFSet.pair s t ∧ ∀ x ∈ t, x ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [T] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]; rfl)
      (TransitiveModel.prod_mem hTM hTM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := b3_empty_mem_souslin_tree hST
  le_subset := ZFSet.sep_subset
  le_refl := fun s hs => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl,
    fun _ h => h⟩
  le_trans := fun s t u hst htu => by
    obtain ⟨_, s', hs', _, _, h1, hsub1⟩ := ZFSet.mem_sep.mp hst
    obtain ⟨_, _, _, u', hu', h2, hsub2⟩ := ZFSet.mem_sep.mp htu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs', hu'⟩, s, hs', u, hu', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun s hs => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs,
    b3_empty_mem_souslin_tree hST⟩,
    s, hs, ∅, b3_empty_mem_souslin_tree hST, rfl, fun _ h => (ZFSet.notMem_empty _ h).elim⟩

private theorem b3SouslinTreePoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}} :
    (b3SouslinTreePoset T hTM hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := by
  change ZFSet.pair s t ∈ (b3SouslinTreePoset T hTM hST).le ↔ _
  dsimp only [b3SouslinTreePoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hs, ht⟩, _, _, _, _, hp, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hs, ht, hsub⟩
  · rintro ⟨hs, ht, hsub⟩; exact ⟨⟨hs, ht⟩, s, hs, t, ht, rfl, hsub⟩

/-- Two nodes of a binary tree `T` that have a common extension in `T` are comparable (`⊆`). -/
private theorem b3_souslin_compat_comparable {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}}
    (hComp : (b3SouslinTreePoset T hTM hST).Compat s t) : s ⊆ t ∨ t ⊆ s := by
  obtain ⟨u, huT, hus, hut⟩ := hComp
  obtain ⟨_, hsT, hsu⟩ := (b3SouslinTreePoset_le_iff hTM hST).mp hus
  obtain ⟨_, htT, htu⟩ := (b3SouslinTreePoset_le_iff hTM hST).mp hut
  obtain ⟨α, hα1, hsF⟩ := hST.1 s hsT
  obtain ⟨β, hβ1, htF⟩ := hST.1 t htT
  obtain ⟨γ, _, huF⟩ := hST.1 u huT
  have huFn := isFunction_of_isFunc huF
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
      (isOrdinal_aleph1In.mem hβ1) with hlt | heq | hgt
  · left; intro z hz
    obtain ⟨ξ, hξα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
    have hξβ : ξ ∈ β := (isOrdinal_aleph1In.mem hβ1).isTransitive _ hlt hξα
    obtain ⟨b', hξb', _⟩ := htF.2 ξ hξβ
    have hbEq : b = b' := huFn.2 ξ b b' (hsu hz) (htu hξb')
    exact hbEq ▸ hξb'
  · left; intro z hz
    obtain ⟨ξ, hξα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
    obtain ⟨b', hξb', _⟩ := htF.2 ξ (heq ▸ hξα)
    have hbEq : b = b' := huFn.2 ξ b b' (hsu hz) (htu hξb')
    exact hbEq ▸ hξb'
  · right; intro z hz
    obtain ⟨ξ, hξβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
    have hξα : ξ ∈ α := (isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hξβ
    obtain ⟨b', hξb', _⟩ := hsF.2 ξ hξα
    have hbEq : b = b' := huFn.2 ξ b b' (htu hz) (hsu hξb')
    exact hbEq ▸ hξb'

/-- Every normal binary Souslin tree `T` is a ccc forcing poset in `M`. -/
theorem b3SouslinTreePoset_hasCCC {M : Set ZFSet.{u}} [TransitiveModel M]
    (T : ZFSet.{u}) (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) :
    HasCCC M (b3SouslinTreePoset T hTM hST) := by
  intro A hAM hAnti
  refine hST.2.2.2.2.2 A hAM hAnti.1 fun s hs t ht hne hst => ?_
  exact hAnti.2 s hs t ht hne ⟨t, hAnti.1 ht,
    (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨hAnti.1 ht, hAnti.1 hs, hst⟩,
    (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨hAnti.1 ht, hAnti.1 ht, fun _ h => h⟩⟩

/-- Helper for `b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree`: formula `φInj`. -/
private theorem b3_prod_st_formula (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {T σ : ZFSet.{u}} (hTM : T ∈ M.carrier) (hσM : σ ∈ M.carrier) (hσName : IsName poset.P σ) :
    ∃ φInj : ZFFormula, ∃ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) ∧ (∀ i, IsName poset.P (ρ i)) ∧
      ∀ H : Set ZFSet.{u}, IsGeneric poset H →
        (Realize (genericExtension M.carrier poset.P H) φInj (val H ∘ ρ) ↔
          (∀ α ∈ aleph1In M.carrier, ∃ t ∈ T, ZFSet.pair α t ∈ val H σ) ∧
          (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ t₁ ∈ T, ∀ t₂ ∈ T,
            ZFSet.pair α t₁ ∈ val H σ → ZFSet.pair β t₂ ∈ val H σ → α ≠ β →
            ¬ t₁ ⊆ t₂)) := by
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let φInj : ZFFormula :=
    (ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.bex 4 (ZFFormula.isPair 2 1 0)))).and
    (ZFFormula.ball 0 (ZFFormula.ball 1 (ZFFormula.ball 3 (ZFFormula.ball 4
      ((ZFFormula.bex 6 (ZFFormula.isPair 4 2 0)).imp
        ((ZFFormula.bex 6 (ZFFormula.isPair 3 1 0)).imp
          ((ZFFormula.eq 3 2).not.imp (ZFFormula.subset 1 0).not)))))))
  let ρ : ℕ → ZFSet.{u} := envCons (check poset.one (aleph1In M.carrier))
    (envCons (check poset.one T) (envCons σ (fun _ => ∅)))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem h1M | 1 => check_mem poset.one_mem hTM
    | 2 => hσM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => isName_check poset.one_mem_P _
    | 2 => hσName | _ + 3 => isName_empty poset.P
  have hReal : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φInj (val H ∘ ρ) ↔
        (∀ α ∈ aleph1In M.carrier, ∃ t ∈ T, ZFSet.pair α t ∈ val H σ) ∧
        (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ t₁ ∈ T, ∀ t₂ ∈ T,
          ZFSet.pair α t₁ ∈ val H σ → ZFSet.pair β t₂ ∈ val H σ → α ≠ β → ¬ (t₁ ⊆ t₂))) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hSubH := subset_genericExtension poset hH.one_mem
    have hσH : val H σ ∈ genericExtension M.carrier poset.P H := ⟨σ, hσM, hσName, rfl⟩
    dsimp only [φInj]
    rw [realize_and,
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using hSubH h1M),
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using hSubH h1M)]
    simp only [Function.comp_apply, ρ, envCons_zero, val_check hH.one_mem]
    refine and_congr (forall_congr' fun α => imp_congr_right fun _ => ?_)
      (forall_congr' fun α => imp_congr_right fun _ => ?_)
    · rw [realize_bex_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH hTM)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine exists_congr fun t => and_congr_right fun _ => ?_
      rw [realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      exact ⟨fun ⟨pr, hpr, hp⟩ => by
          have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
          simpa only using this ▸ hpr,
        fun hm => ⟨ZFSet.pair α t, hm,
          (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
    · rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH h1M)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun β => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH hTM)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun t₁ => imp_congr_right fun ht₁ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH hTM)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun t₂ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_imp, realize_imp, realize_not, realize_not, realize_eq,
        ZFFormula.realize_subset hTransH (hTransH (hSubH hTM) ht₁),
        realize_bex_of_transitive hTransH (by simpa using hσH),
        realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      have hP1 : (∃ pr ∈ val H σ, Realize (genericExtension M.carrier poset.P H) (isPair 4 2 0)
            (envCons pr (envCons t₂ (envCons t₁ (envCons β (envCons α (val H ∘ ρ))))))) ↔
          ZFSet.pair α t₁ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa only using this ▸ hpr,
         fun hm => ⟨ZFSet.pair α t₁, hm,
           (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      have hP2 : (∃ pr ∈ val H σ, Realize (genericExtension M.carrier poset.P H) (isPair 3 1 0)
            (envCons pr (envCons t₂ (envCons t₁ (envCons β (envCons α (val H ∘ ρ))))))) ↔
          ZFSet.pair β t₂ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa only using this ▸ hpr,
         fun hm => ⟨ZFSet.pair β t₂, hm,
           (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      rw [hP1, hP2]
  exact ⟨φInj, ρ, hρM, hρN, hReal⟩

/-- Helper for `b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree`: build
`sel : ω₁ → P × T`. -/
private theorem b3_prod_st_build_sel (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {T σ p₀ F : ZFSet.{u}} (hTM : T ∈ M.carrier) (hp₀P : p₀ ∈ poset.P)
    (hFFuns : F ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod (aleph1In M.carrier) T)
      (antichainsIn M.carrier poset))
    (hFIff : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) T, ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (z ∈ val H σ ↔ ∃ q ∈ apply F z, q ∈ H))
    (hWitness : ∀ α ∈ aleph1In M.carrier, ∃ H : Set ZFSet.{u},
      IsGeneric poset H ∧ p₀ ∈ H ∧ ∃ t ∈ T, ZFSet.pair α t ∈ val H σ) :
    ∃ sel ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (ZFSet.prod poset.P T) sel ∧
      ∀ α ∈ aleph1In M.carrier, ∃ p ∈ poset.P, ∃ t ∈ T,
        apply sel α = ZFSet.pair p t ∧ poset.Le p p₀ ∧
        ∃ q ∈ apply F (ZFSet.pair α t), poset.Le p q := by
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1TM : ZFSet.prod (aleph1In M.carrier) T ∈ M.carrier := TransitiveModel.prod_mem h1M hTM
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1TM (antichainsIn_mem poset)).mp hFFuns
  let PT := ZFSet.prod poset.P T
  have hPTM : PT ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem hTM
  obtain ⟨δ, hδM, hδOrd, eWO, heWOM, heWOBij⟩ := exists_hasBijectionIn_ordinal (M := M.carrier) hPTM
  let Good := ZFSet.sep (fun z => ∃ α ∈ aleph1In M.carrier, ∃ pr ∈ PT, z = ZFSet.pair α pr ∧
      ∃ p ∈ poset.P, ∃ t ∈ T, pr = ZFSet.pair p t ∧ poset.Le p p₀ ∧
        ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair α t) S ∈ F ∧ ∃ q ∈ S, poset.Le p q)
    (ZFSet.prod (aleph1In M.carrier) PT)
  have hGoodM : Good ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair α pr ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, pr = ZFSet.pair p t ∧ ZFSet.pair p (ρ 5) ∈ ρ 6 ∧
            ∃ atp ∈ ρ 7, atp = ZFSet.pair α t ∧ ∃ S ∈ ran (ρ 8), ZFSet.pair atp S ∈ ρ 8 ∧
              ∃ q ∈ S, ZFSet.pair p q ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 9 10).and (PureDelta0.bex 11 ((PureDelta0.isPair 4 1 0).and
            (PureDelta0.bex_ran 13 ((PureDelta0.pair_mem 1 0 14).and
              (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 13))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, PT, poset.P, T, p₀, poset.le, h1TM |> fun _ =>
        ZFSet.prod (aleph1In M.carrier) T, F]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPTM
        · exact poset.P_mem
        · exact hTM
        · exact hp₀M
        · exact poset.le_mem
        · exact h1TM
        · exact hFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]
      refine exists_congr fun α => and_congr_right fun hα =>
        exists_congr fun pr => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun p => and_congr_right fun _ => exists_congr fun t =>
          and_congr_right fun ht =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨_, _, hE, h⟩ => hE ▸ h, fun h => ⟨ZFSet.pair α t, ZFSet.pair_mem_prod.mpr ⟨hα, ht⟩,
          rfl, h⟩⟩)
      (TransitiveModel.prod_mem h1M hPTM)
  let sel := ZFSet.sep (fun z => ∃ α ∈ aleph1In M.carrier, ∃ pr ∈ PT, z = ZFSet.pair α pr ∧
      ZFSet.pair α pr ∈ Good ∧ ∃ i ∈ δ, ZFSet.pair i pr ∈ eWO ∧
        ∀ j ∈ i, ∀ pr' ∈ PT, ZFSet.pair j pr' ∈ eWO → ZFSet.pair α pr' ∉ Good)
    (ZFSet.prod (aleph1In M.carrier) PT)
  have hSelM : sel ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair α pr ∧ ZFSet.pair α pr ∈ ρ 3 ∧
          ∃ i ∈ ρ 4, ZFSet.pair i pr ∈ ρ 5 ∧
            ∀ j ∈ i, ∀ pr' ∈ ρ 2, ZFSet.pair j pr' ∈ ρ 5 → ZFSet.pair α pr' ∉ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 10).imp
            (PureDelta0.pair_mem 4 0 8).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, PT, Good, δ, eWO]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hPTM)
  have hSelFunc : ZFSet.IsFunc (aleph1In M.carrier) PT sel := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨H, hH, hp₀H, t₀, ht₀T, hαt₀⟩ := hWitness α hα
    obtain ⟨q₀, hq₀F, hq₀H⟩ := (hFIff (ZFSet.pair α t₀) (ZFSet.pair_mem_prod.mpr ⟨hα,
      ht₀T⟩) H hH).mp hαt₀
    obtain ⟨p₁, hp₁H, hp₁p₀, hp₁q₀⟩ := hH.directed hp₀H hq₀H
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, ht₀T⟩)
    have hpr₀ : ZFSet.pair p₁ t₀ ∈ PT := ZFSet.pair_mem_prod.mpr ⟨hH.subset hp₁H, ht₀T⟩
    have hGood0 : ZFSet.pair α (ZFSet.pair p₁ t₀) ∈ Good := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpr₀⟩, α, hα, ZFSet.pair p₁ t₀, hpr₀, rfl, p₁, hH.subset hp₁H,
        t₀, ht₀T, rfl, hp₁p₀, apply F (ZFSet.pair α t₀), mem_ran.mpr ⟨_, hFapp⟩, hFapp, q₀, hq₀F,
          hp₁q₀⟩
    obtain ⟨i₀, hi₀δ, hi₀pr⟩ := heWOBij.2.2 _ hpr₀
    let S : Set Ordinal.{u} :=
      { rk | ∃ i ∈ δ, rk = i.rank ∧ ∃ pr ∈ PT, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair α pr ∈ Good }
    obtain ⟨i, hiδ, hirk, pr, hprPT, hipr, hαpr⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨i₀.rank, i₀, hi₀δ, rfl, ZFSet.pair p₁ t₀, hpr₀, hi₀pr, hGood0⟩
    have hMin : ∀ j ∈ i, ∀ pr' ∈ PT, ZFSet.pair j pr' ∈ eWO → ZFSet.pair α pr' ∉ Good :=
      fun j hj pr' hpr' hjpr' hαpr' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨j, hδOrd.isTransitive _ hiδ hj, rfl, pr', hpr', hjpr', hαpr'⟩
          (hirk ▸ ZFSet.rank_lt_of_mem hj)
    refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hprPT⟩, α, hα, pr, hprPT, rfl,
      hαpr, i, hiδ, hipr, hMin⟩, fun pr' hpr' => ?_⟩
    obtain ⟨_, _, _, _, hpr'PT, hp, hαpr', i', hi'δ, hi'pr', hMin'⟩ := ZFSet.mem_sep.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hi'δ) (hδOrd.mem hiδ) with hlt | heq | hgt
    · exact (hMin i' hlt pr' hpr'PT hi'pr' hαpr').elim
    · exact (isFunction_of_isFunc heWOBij.1.1).2 i pr' pr (heq ▸ hi'pr') hipr
    · exact (hMin' i hgt pr hprPT hipr hαpr).elim
  refine ⟨sel, hSelM, hSelFunc, fun α hα => ?_⟩
  have h1 := pair_apply_mem (isFunction_of_isFunc hSelFunc) ((dom_eq_of_isFunc hSelFunc).symm ▸ hα)
  obtain ⟨_, _, _, _, _, hp1, hG1, _⟩ := ZFSet.mem_sep.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
  obtain ⟨_, _, _, _, _, hp1', p₁, hp₁P, t₁, ht₁T, hpr1, hp₁p₀, S₁, _, hFS1, q₁, hq₁S, hp₁q₁⟩ :=
    ZFSet.mem_sep.mp hG1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1'
  have hS1E : S₁ = apply F (ZFSet.pair α t₁) :=
    (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS1).symm
  exact ⟨p₁, hp₁P, t₁, ht₁T, hpr1, hp₁p₀, q₁, hS1E ▸ hq₁S, hp₁q₁⟩

/-- **Product-CCC Souslin Tree Preservation:** if `b3ProdPoset poset (b3SouslinTreePoset T)` is ccc
in `M`, then `T` remains a normal binary Souslin tree in `M[G]`! -/
theorem b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree (M : CTM.{u})
    (poset : ForcingPoset M.carrier) {T : ZFSet.{u}} (hTM : T ∈ M.carrier)
    (hST : IsBinarySouslinTreeIn M.carrier T)
    (hProdCCC : HasCCC M.carrier (b3ProdPoset poset (b3SouslinTreePoset T hTM hST)))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    IsBinarySouslinTreeIn (M.extend poset hG).carrier T := by
  let Tpos := b3SouslinTreePoset T hTM hST
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  -- First deduce `HasCCC M.carrier poset` from `hProdCCC`!
  have hCCC : HasCCC M.carrier poset := by
    intro A hAM hAAnti
    let A1 := ZFSet.prod A ({Tpos.one} : ZFSet.{u})
    have hA1M : A1 ∈ M.carrier :=
      TransitiveModel.prod_mem hAM (TransitiveModel.singleton_mem Tpos.one_mem)
    have hA1Anti : (b3ProdPoset poset Tpos).IsAntichain A1 := by
      refine ⟨fun x hx => by
        obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
        exact ZFSet.pair_mem_prod.mpr ⟨hAAnti.1 hp, ZFSet.mem_singleton.mp ht ▸ Tpos.one_mem_P⟩,
        fun x₁ hx₁ x₂ hx₂ hne hComp => ?_⟩
      obtain ⟨p₁, hp₁, t₁, ht₁, rfl⟩ := ZFSet.mem_prod.mp hx₁
      obtain ⟨p₂, hp₂, t₂, ht₂, rfl⟩ := ZFSet.mem_prod.mp hx₂
      rw [ZFSet.mem_singleton.mp ht₁] at hne hComp; rw [ZFSet.mem_singleton.mp ht₂] at hne hComp
      have hpne : p₁ ≠ p₂ := fun h => hne (h ▸ rfl)
      exact hAAnti.2 p₁ hp₁ p₂ hp₂ hpne
        ((b3ProdPoset_compat_iff (hAAnti.1 hp₁) Tpos.one_mem_P
          (hAAnti.1 hp₂) Tpos.one_mem_P).mp hComp).1
    have hAInj : HasInjectionIn M.carrier A A1 := by
      let emb := ZFSet.sep (fun z => ∃ p ∈ A, z = ZFSet.pair p (ZFSet.pair p Tpos.one))
        (ZFSet.prod A A1)
      have hEmbM : emb ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, q = ZFSet.pair p (ρ 3) ∧ ρ 0 = ZFSet.pair p q) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 5 0).and
            (PureDelta0.isPair 1 0 2)))
        have hD1 := hRaw.toDefinable1 (M := M.carrier) [A, A1, Tpos.one] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hAM
          · exact hA1M
          · exact Tpos.one_mem)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun p => and_congr_right fun hp =>
            ⟨fun ⟨_, _, rfl, h⟩ => h, fun h =>
              ⟨ZFSet.pair p Tpos.one, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mpr rfl⟩,
                rfl, h⟩⟩)
          (TransitiveModel.prod_mem hAM hA1M)
      refine ⟨emb, hEmbM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ q _ h1 h2 => ?_⟩
      · refine ⟨ZFSet.pair p Tpos.one, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mpr rfl⟩⟩,
            p, hp, rfl⟩, fun q' hq' => ?_⟩
        obtain ⟨_, _, _, hpq⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
      · obtain ⟨_, _, _, hp1⟩ := ZFSet.mem_sep.mp h1; obtain ⟨_, _, _, hp2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, hqE⟩ := ZFSet.pair_inj.mp hp2
        exact (ZFSet.pair_inj.mp hqE).1
    exact isCountableIn_of_hasInjectionIn hAM hA1M hAInj (hProdCCC A1 hA1M hA1Anti)
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hCCC hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have ⟨hLevels, hNe, hInit, hSplit, hNorm, _⟩ := hST
  refine ⟨h1Eq.symm ▸ hLevels, hNe, hInit, hSplit, h1Eq.symm ▸ hNorm, ?_⟩
  intro A hAMG hAT hAnti
  by_contra hAUnc
  obtain ⟨g, hgMG, hgInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn (M := MG) hAMG hAUnc
  obtain ⟨σ, hσM, hσName, rfl⟩ := hgMG
  -- Same `φInj` as `cohenPoset_preserves_binarySouslinTree`!
  obtain ⟨φInj, ρ, hρM, hρN, hReal⟩ := b3_prod_st_formula M poset hTM hσM hσName
  have hRealG : Realize MG φInj (val G ∘ ρ) := (hReal G hG).mpr ⟨fun α hα => by
      obtain ⟨t, hαt, _⟩ := hgInj.1.2 α (h1Eq.symm ▸ hα)
      exact ⟨t, hAT (ZFSet.pair_mem_prod.mp (hgInj.1.1 hαt)).2, hαt⟩,
    fun α hα β hβ t₁ _ t₂ _ h1 h2 hne => by
      have ht₁A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h1)).2
      have ht₂A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h2)).2
      have htne : t₁ ≠ t₂ := fun h => hne (hgInj.2 α (h1Eq.symm ▸ hα) β (h1Eq.symm ▸ hβ) t₁
        ht₁A h1 (h ▸ h2))
      exact hAnti t₁ ht₁A t₂ ht₂A htne⟩
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φInj hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1TM : ZFSet.prod (aleph1In M.carrier) T ∈ M.carrier := TransitiveModel.prod_mem h1M hTM
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset h1TM hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1TM (antichainsIn_mem poset)).mp hFFuns
  -- Pick `sel : ω₁ → poset.P × T` in `M` with `sel(α) = (p, t)`, `p ≤ p₀`, `∃ q ∈ F(α, t), p ≤ q`!
  obtain ⟨sel, hSelM, hSelFunc, hSelSpec⟩ := b3_prod_st_build_sel M poset hTM hp₀P hFFuns hFIff
    (fun α hα => by
      obtain ⟨H, hH, hp₀H⟩ := exists_generic M poset hp₀P
      obtain ⟨t₀, ht₀T, hαt₀⟩ :=
        ((hReal H hH).mp ((truth_lemma hH φInj hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)).1 α hα
      exact ⟨H, hH, hp₀H, t₀, ht₀T, hαt₀⟩)
  have hIncomp : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, α ≠ β →
      ¬ (b3ProdPoset poset Tpos).Compat (apply sel α) (apply sel β) := by
    intro α hα β hβ hne hComp
    obtain ⟨p₁, hp₁P, t₁, ht₁T, hpr1, hp₁p₀, q₁, hq₁F, hp₁q₁⟩ := hSelSpec α hα
    obtain ⟨p₂, hp₂P, t₂, ht₂T, hpr2, _, q₂, hq₂F, hp₂q₂⟩ := hSelSpec β hβ
    rw [hpr1, hpr2] at hComp
    obtain ⟨wt, hwtP, hwt1, hwt2⟩ := hComp
    obtain ⟨w, hwP, t, htT, rfl⟩ := ZFSet.mem_prod.mp hwtP
    obtain ⟨_, _, _, _, hwp₁, hts₁⟩ := b3ProdPoset_le_iff.mp hwt1
    obtain ⟨_, _, _, _, hwp₂, hts₂⟩ := b3ProdPoset_le_iff.mp hwt2
    obtain ⟨H, hH, hwH⟩ := exists_generic M poset hwP
    have hp₁H := hH.upward hwH hp₁P hwp₁
    have hp₂H := hH.upward hwH hp₂P hwp₂
    have hp₀H := hH.upward hp₁H hp₀P hp₁p₀
    have hq₁P := ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
      (ZFSet.pair_mem_prod.mpr ⟨hα, ht₁T⟩))).2.1 hq₁F
    have hq₂P := ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
      (ZFSet.pair_mem_prod.mpr ⟨hβ, ht₂T⟩))).2.1 hq₂F
    have hαt₁ := (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hα, ht₁T⟩) H hH).mpr
      ⟨q₁, hq₁F, hH.upward hp₁H hq₁P hp₁q₁⟩
    have hβt₂ := (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hβ, ht₂T⟩) H hH).mpr
      ⟨q₂, hq₂F, hH.upward hp₂H hq₂P hp₂q₂⟩
    have hR := ((hReal H hH).mp ((truth_lemma hH φInj hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)).2
    rcases b3_souslin_compat_comparable hTM hST ⟨t, htT, hts₁, hts₂⟩ with h12 | h21
    · exact hR α hα β hβ t₁ ht₁T t₂ ht₂T hαt₁ hβt₂ hne h12
    · exact hR β hβ α hα t₂ ht₂T t₁ ht₁T hβt₂ hαt₁ hne.symm h21
  let W := ran sel
  have hWM : W ∈ M.carrier := ran_mem hSelM
  have hWAnti : (b3ProdPoset poset Tpos).IsAntichain W := by
    refine ⟨fun x hx => by
      obtain ⟨α, hαx⟩ := mem_ran.mp hx; exact (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαx)).2,
      fun x₁ hx₁ x₂ hx₂ hne => ?_⟩
    obtain ⟨α, h1⟩ := mem_ran.mp hx₁; obtain ⟨β, h2⟩ := mem_ran.mp hx₂
    have hα := (ZFSet.pair_mem_prod.mp (hSelFunc.1 h1)).1
    have hβ := (ZFSet.pair_mem_prod.mp (hSelFunc.1 h2)).1
    have hαne : α ≠ β := fun h => hne ((isFunction_of_isFunc hSelFunc).2 α x₁ x₂ h1 (h ▸ h2))
    rw [← apply_eq_of_mem (isFunction_of_isFunc hSelFunc) h1,
      ← apply_eq_of_mem (isFunction_of_isFunc hSelFunc) h2]
    exact hIncomp α hα β hβ hαne
  have hSelInj : HasInjectionIn M.carrier (aleph1In M.carrier) W := by
    refine ⟨sel, hSelM, ⟨fun z hz => by
      obtain ⟨α, hα, x, _, rfl⟩ := ZFSet.mem_prod.mp (hSelFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, hSelFunc.2⟩,
      fun α hα β hβ x _ h1 h2 => ?_⟩
    by_contra hne
    have hE1 := apply_eq_of_mem (isFunction_of_isFunc hSelFunc) h1
    have hE2 := apply_eq_of_mem (isFunction_of_isFunc hSelFunc) h2
    have hxP := (ZFSet.pair_mem_prod.mp (hSelFunc.1 h1)).2
    exact hIncomp α hα β hβ hne ⟨x, hxP, hE1 ▸ (b3ProdPoset poset Tpos).le_refl x hxP,
      hE2 ▸ (b3ProdPoset poset Tpos).le_refl x hxP⟩
  exact not_hasInjectionIn_cardSuccIn (M := M.carrier) TransitiveModel.omega_mem
    (isCountableIn_of_hasInjectionIn h1M hWM hSelInj (hProdCCC W hWM hWAnti))

/-! ### Kunen VII Exercise H10: Finite-Support Iteration of `σ`-Centred Forcings × CCC Poset -/

/-- Helper: amalgamation of two `fsIterPoset` conditions `p₁, p₂ ∈ P_{β+1}` given
`u ≤_β p₁ ↾ β, p₂ ↾ β`
and `ζ ∈ ω₁` with `FSNameMem ... u ζ p₁(β)` and `FSNameMem ... u ζ p₂(β)` (or `¬ FSStageGood`). -/
private theorem b3_fsIter_succ_amalgamate {M : Set ZFSet.{u}} [TransitiveModel M]
    {book β p₁ p₂ u ζ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hβ2 : β ∈ aleph2In M)
    (hβIns : insert β β ∈ insert (aleph2In M) (aleph2In M))
    (hp₁ : p₁ ∈ fsDomain M (insert β β)) (hp₂ : p₂ ∈ fsDomain M (insert β β))
    (hu : u ∈ fsDomain M β)
    (hup₁ : (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u
      (restrict p₁ β))
    (hup₂ : (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u
      (restrict p₂ β))
    (hζ1 : ζ ∈ aleph1In M)
    (hβGood : FSStageGood M β (fsIterLe M book β) (apply book β) →
      (β ∈ dom p₁ → FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p₁ β)) ∧
      (β ∈ dom p₂ → FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p₂ β))) :
    (fsIterPoset M book hBookM hBookFunc (insert β β) hβIns).Compat p₁ p₂ := by
  have hβM : β ∈ M := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let w := insert (ZFSet.pair β ζ) u
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  have hβNotDomU : β ∉ dom u := fun h =>
    ZFSet.mem_irrefl β ((ZFSet.pair_mem_prod.mp (huSub (mem_dom.mp h).choose_spec)).1)
  have hwM : w ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hβM (TransitiveModel.trans h1M hζ1)) huM
  have hwP : w ∈ fsDomain M (insert β β) := by
    refine (mem_fsDomain hInsM).mpr ⟨hwM, fun z hz => ?_, ⟨fun z hz => ?_, fun γ ξ₁ ξ₂ h1 h2 => ?_⟩,
      ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hζ1⟩
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hξ⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
      · exact ⟨β, ζ, rfl⟩
      · exact huFn.1 z hzu
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'; exact (hβNotDomU (mem_dom.mpr ⟨ξ₂, h2u⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'; exact (hβNotDomU (mem_dom.mpr ⟨ξ₁, h1u⟩)).elim
      · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
    · have hDomW : dom w = insert β (dom u) := by
        ext γ; simp only [w, mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨ξ, ⟨rfl, _⟩ | hzu⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨ξ, hzu⟩
        · rintro (rfl | ⟨ξ, hzu⟩)
          · exact ⟨ζ, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨ξ, Or.inr hzu⟩
      rw [hDomW]; exact isFiniteIn_insert hβM (dom_mem huM) huFin
  have hwRes : restrict w β = u := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzw, γ, hγβ, ξ, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzw with hEq | hzu
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl _ hγβ).elim
      · exact hzu
    · intro hzu
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγβ, ξ, rfl⟩
  have hwAppβ : apply w β = ζ :=
    apply_eq_of_mem ((mem_fsDomain hInsM).mp hwP).2.2.1 (ZFSet.mem_insert _ _)
  have hβSub : β ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
  have hInsSub : insert β β ⊆ aleph2In M := fun x hx =>
    (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hβ2) (fun h => hβSub h)
  have hwLe : ∀ p ∈ fsDomain M (insert β β),
      (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u (restrict p β) →
      (FSStageGood M β (fsIterLe M book β) (apply book β) → β ∈ dom p →
        FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p β)) →
      (fsIterPoset M book hBookM hBookFunc (insert β β) hβIns).Le w p := by
    intro p hpP hup hGoodβ
    change ZFSet.pair w p ∈ fsIterLe M book (insert β β)
    rw [mem_fsIterLe_iff hInsSub hInsM]
    refine ⟨hwP, hpP, fun γ hγp => ?_, fun γ hγp hGoodγ => ?_⟩
    · have hγIns : γ ∈ insert β β :=
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 (mem_dom.mp hγp).choose_spec)).1
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert _ _⟩
      · have hγRes : γ ∈ dom (restrict p β) := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
        have hγU := ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.1 hγRes
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγU
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_insert_of_mem _ hγξ⟩
    · have hγIns : γ ∈ insert β β :=
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 (mem_dom.mp hγp).choose_spec)).1
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · rw [hwRes, hwAppβ]; exact hGoodβ hGoodγ hγp
      · have hγSubβ : γ ⊆ β := (isOrdinal_aleph2In.mem hβ2).isTransitive _ hγβ
        have hResW : restrict w γ = restrict u γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hwRes]
        have hResP : restrict p γ = restrict (restrict p β) γ :=
          (restrict_restrict_of_subset hγSubβ).symm
        have hAppW : apply w γ = apply u γ := by
          have hγRes : γ ∈ dom (restrict p β) := by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
            exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
          have hγU := ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.1 hγRes
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγU
          rw [apply_eq_of_mem ((mem_fsDomain hInsM).mp hwP).2.2.1 (ZFSet.mem_insert_of_mem _ hγξ),
            apply_eq_of_mem huFn hγξ]
        have hAppP : apply p γ = apply (restrict p β) γ := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          have hpFn := ((mem_fsDomain hInsM).mp hpP).2.2.1
          rw [apply_eq_of_mem hpFn hγξ, apply_eq_of_mem
            ((mem_fsDomain hβM).mp (restrict_mem_fsDomain hInsM hβM hβSubIns hpP)).2.2.1
            (mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩)]
        have hγRes : γ ∈ dom (restrict p β) := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
        rw [hResW, hAppW, hAppP]
        exact ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.2 γ hγRes hGoodγ
  exact ⟨w, hwP, hwLe p₁ hp₁ hup₁ (fun hG h => (hβGood hG).1 h),
    hwLe p₂ hp₂ hup₂ (fun hG h => (hβGood hG).2 h)⟩

/-- Helper: amalgamation of two `fsIterPoset` conditions `p₁, p₂ ∈ P_α` whose domains agree only
below `β ∈ α`, given `u ≤_β p₁ ↾ β, p₂ ↾ β`. -/
private theorem b3_fsIter_limit_amalgamate {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α β p₁ p₂ u : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβα : β ∈ α)
    (hp₁ : p₁ ∈ fsDomain M α) (hp₂ : p₂ ∈ fsDomain M α)
    (hDisj : dom p₁ ∩ dom p₂ ⊆ β)
    (hu : u ∈ fsDomain M β)
    (hβIns : β ∈ insert (aleph2In M) (aleph2In M))
    (hup₁ : (fsIterPoset M book hBookM hBookFunc β hβIns).Le u (restrict p₁ β))
    (hup₂ : (fsIterPoset M book hBookM hBookFunc β hβIns).Le u (restrict p₂ β)) :
    (fsIterPoset M book hBookM hBookFunc α hα).Compat p₁ p₂ := by
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβM : β ∈ M := TransitiveModel.trans hαM hβα
  have hβSubα : β ⊆ α := hαOrd.isTransitive _ hβα
  let r₁ := p₁ \ restrict p₁ β
  let r₂ := p₂ \ restrict p₂ β
  let w := u ∪ (r₁ ∪ r₂)
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Fin⟩ := (mem_fsDomain hαM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Fin⟩ := (mem_fsDomain hαM).mp hp₂
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  have hr₁M : r₁ ∈ M := TransitiveModel.sdiff_mem hp₁M (restrict_mem hp₁M hβM)
  have hr₂M : r₂ ∈ M := TransitiveModel.sdiff_mem hp₂M (restrict_mem hp₂M hβM)
  have hwM : w ∈ M := TransitiveModel.union_mem huM (TransitiveModel.union_mem hr₁M hr₂M)
  have hNotβ₁ : ∀ γ ξ, ZFSet.pair γ ξ ∈ r₁ → γ ∉ β := fun γ ξ h hγβ =>
    (ZFSet.mem_sdiff.mp h).2 (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, γ, hγβ, ξ, rfl⟩)
  have hNotβ₂ : ∀ γ ξ, ZFSet.pair γ ξ ∈ r₂ → γ ∉ β := fun γ ξ h hγβ =>
    (ZFSet.mem_sdiff.mp h).2 (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, γ, hγβ, ξ, rfl⟩)
  have hwP : w ∈ fsDomain M α := by
    refine (mem_fsDomain hαM).mpr ⟨hwM, fun z hz => ?_, ⟨fun z hz => ?_, fun γ ξ₁ ξ₂ h1 h2 => ?_⟩,
      ?_⟩
    · rcases ZFSet.mem_union.mp hz with h | h
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub h)
        exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
      · rcases ZFSet.mem_union.mp h with h1 | h2
        · exact hp₁Sub (ZFSet.mem_sdiff.mp h1).1
        · exact hp₂Sub (ZFSet.mem_sdiff.mp h2).1
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact huFn.1 z h
      · rcases ZFSet.mem_union.mp h with h1 | h2
        · exact hp₁Fn.1 z (ZFSet.mem_sdiff.mp h1).1
        · exact hp₂Fn.1 z (ZFSet.mem_sdiff.mp h2).1
    · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
      · exact huFn.2 γ ξ₁ ξ₂ h1 h2
      · have hγβ := (ZFSet.pair_mem_prod.mp (huSub h1)).1
        rcases ZFSet.mem_union.mp h2 with h2 | h2
        · exact (hNotβ₁ γ ξ₂ h2 hγβ).elim
        · exact (hNotβ₂ γ ξ₂ h2 hγβ).elim
      · have hγβ := (ZFSet.pair_mem_prod.mp (huSub h2)).1
        rcases ZFSet.mem_union.mp h1 with h1 | h1
        · exact (hNotβ₁ γ ξ₁ h1 hγβ).elim
        · exact (hNotβ₂ γ ξ₁ h1 hγβ).elim
      · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
        · exact hp₁Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1).1 (ZFSet.mem_sdiff.mp h2).1
        · exact (hNotβ₁ γ ξ₁ h1 (hDisj (ZFSet.mem_inter.mpr
            ⟨mem_dom.mpr ⟨ξ₁, (ZFSet.mem_sdiff.mp h1).1⟩, mem_dom.mpr ⟨ξ₂,
              (ZFSet.mem_sdiff.mp h2).1⟩⟩))).elim
        · exact (hNotβ₂ γ ξ₁ h1 (hDisj (ZFSet.mem_inter.mpr
            ⟨mem_dom.mpr ⟨ξ₂, (ZFSet.mem_sdiff.mp h2).1⟩, mem_dom.mpr ⟨ξ₁,
              (ZFSet.mem_sdiff.mp h1).1⟩⟩))).elim
        · exact hp₂Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1).1 (ZFSet.mem_sdiff.mp h2).1
    · have hDomSub : dom w ⊆ dom u ∪ (dom p₁ ∪ dom p₂) := fun γ hγ => by
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_union.mp hγξ with h | h
        · exact ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, h⟩))
        · rcases ZFSet.mem_union.mp h with h1 | h2
          · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ,
              (ZFSet.mem_sdiff.mp h1).1⟩))))
          · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ,
              (ZFSet.mem_sdiff.mp h2).1⟩))))
      exact isFiniteIn_of_subset (dom_mem hwM)
        (TransitiveModel.union_mem (dom_mem huM) (TransitiveModel.union_mem (dom_mem hp₁M)
          (dom_mem hp₂M)))
        hDomSub (isFiniteIn_union (dom_mem huM) (TransitiveModel.union_mem (dom_mem hp₁M)
          (dom_mem hp₂M))
          huFin (isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin))
  have hwResβ : restrict w β = u := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzw, γ, hγβ, ξ, rfl⟩
      rcases ZFSet.mem_union.mp hzw with h | h
      · exact h
      · rcases ZFSet.mem_union.mp h with h1 | h2
        · exact (hNotβ₁ γ ξ h1 hγβ).elim
        · exact (hNotβ₂ γ ξ h2 hγβ).elim
    · intro hzu
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ⟨ZFSet.mem_union.mpr (Or.inl hzu), γ, hγβ, ξ, rfl⟩
  -- Show `w ≤_α p₁` and `w ≤_α p₂`!
  have hwLe : ∀ (p : ZFSet.{u}) (hp : p ∈ fsDomain M α),
      (fsIterPoset M book hBookM hBookFunc β hβIns).Le u (restrict p β) →
      (p \ restrict p β ⊆ w) →
      (fsIterPoset M book hBookM hBookFunc α hα).Le w p := by
    intro p hp hup hTail
    have hαSub : α ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ hx => hx
      · exact hω2Ord.isTransitive _ h
    have hβSub : β ⊆ aleph2In M := fun x hx => hαSub (hβSubα hx)
    change ZFSet.pair w p ∈ fsIterLe M book α
    rw [mem_fsIterLe_iff hαSub hαM]
    obtain ⟨_, hpSub, hpFn, _⟩ := (mem_fsDomain hαM).mp hp
    have hwFn := ((mem_fsDomain hαM).mp hwP).2.2.1
    refine ⟨hwP, hp, fun γ hγp => ?_, fun γ hγp hGoodγ => ?_⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
      by_cases hγβ : γ ∈ β
      · have hγU := ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.1
          (mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩)
        obtain ⟨η, hγη⟩ := mem_dom.mp hγU
        exact mem_dom.mpr ⟨η, ZFSet.mem_union.mpr (Or.inl hγη)⟩
      · exact mem_dom.mpr ⟨ξ, hTail (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
          obtain ⟨_, γ', hγ'β, _, hE⟩ := mem_restrict.mp h
          exact hγβ ((ZFSet.pair_inj.mp hE).1 ▸ hγ'β)⟩)⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
      have hγα : γ ∈ α := (ZFSet.pair_mem_prod.mp (hpSub hγξ)).1
      by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := (hαOrd.mem hβα).isTransitive _ hγβ
        have hResW : restrict w γ = restrict u γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hwResβ]
        have hγRes : γ ∈ dom (restrict p β) := mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ,
          rfl⟩⟩
        have hγU := ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.1 hγRes
        obtain ⟨η, hγη⟩ := mem_dom.mp hγU
        have hAppW : apply w γ = apply u γ := by
          rw [apply_eq_of_mem hwFn (ZFSet.mem_union.mpr (Or.inl hγη)), apply_eq_of_mem huFn hγη]
        have hAppP : apply p γ = apply (restrict p β) γ := by
          rw [apply_eq_of_mem hpFn hγξ,
            apply_eq_of_mem ((mem_fsDomain hβM).mp (restrict_mem_fsDomain hαM hβM hβSubα hp)).2.2.1
              (mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩)]
        rw [hResW, hAppW, hAppP]
        exact ((mem_fsIterLe_iff hβSub hβM).mp hup).2.2.2 γ hγRes hGoodγ
      · -- For `γ ∉ β`, `w(γ) = p(γ)` (reflexivity of the preorder at stage `γ`!)
        have hγξW : ZFSet.pair γ ξ ∈ w := hTail (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
          obtain ⟨_, γ', hγ'β, _, hE⟩ := mem_restrict.mp h
          exact hγβ ((ZFSet.pair_inj.mp hE).1 ▸ hγ'β)⟩)
        have hAppEq : apply w γ = apply p γ := by
          rw [apply_eq_of_mem hwFn hγξW, apply_eq_of_mem hpFn hγξ]
        have hξ1 : apply p γ ∈ aleph1In M := by
          rw [apply_eq_of_mem hpFn hγξ]; exact (ZFSet.pair_mem_prod.mp (hpSub hγξ)).2
        rw [hAppEq]
        have hγM : γ ∈ M := TransitiveModel.trans hαM hγα
        have hγSubα : γ ⊆ α := hαOrd.isTransitive _ hγα
        have hγIns : γ ∈ insert (aleph2In M) (aleph2In M) := by
          rcases ZFSet.mem_insert_iff.mp hα with rfl | h
          · exact ZFSet.mem_insert_of_mem _ hγα
          · exact ZFSet.mem_insert_of_mem _ (hω2Ord.isTransitive _ h hγα)
        have hRefl := hGoodγ.1.1 (apply p γ) hξ1
        have hResMem := restrict_mem_fsDomain hαM hγM hγSubα hwP
        have hLeOne : ZFSet.pair (restrict w γ) ∅ ∈ fsIterLe M book γ :=
          (fsIterPoset M book hBookM hBookFunc γ hγIns).le_one _ hResMem
        exact fsNameMem_of_le (fsIterLe_preorder_and_restrict (M := M) (book := book) γ hγIns).2.1
          hLeOne hRefl
  exact ⟨w, hwP, hwLe p₁ hp₁ hup₁ (fun z hz =>
    ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl hz)))),
    hwLe p₂ hp₂ hup₂ (fun z hz => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr hz))))⟩

/-- Helper: every finite subset `d ⊆ α` of a nonzero limit ordinal `α` is contained in some `β ∈ α`.
-/
private theorem b3_exists_bound_fin_limit {M : Set ZFSet.{u}} [TransitiveModel M]
    {α d : ZFSet.{u}} (hαOrd : ZFSet.IsOrdinal α) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α) (hdM : d ∈ M) (hdSub : d ⊆ α) (hdFin : IsFiniteIn M d) :
    ∃ β ∈ α, d ⊆ β := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero) hαOrd with h |
      h | h
    · exact h
    · exact (hαNe h.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  obtain ⟨n, f, hfM, hfBij⟩ := hdFin
  induction n generalizing d f with
  | zero =>
    refine ⟨∅, h0α, fun x hx => ?_⟩
    obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim
  | succ k ih =>
    have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
    have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
    obtain ⟨y₀, hkY₀, _⟩ := hfBij.1.1.2 (zfNat k) hkMem
    have hy₀d : y₀ ∈ d := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkY₀)).2
    let d' := d \ {y₀}
    have hd'M : d' ∈ M :=
      TransitiveModel.sdiff_mem hdM (TransitiveModel.singleton_mem (TransitiveModel.trans hdM hy₀d))
    let f' := restrict f (zfNat.{u} k)
    have hf'M : f' ∈ M := restrict_mem hfM hkM
    have hf'Bij : IsBijection (zfNat.{u} k) d' f' := by
      have hf'F : ZFSet.IsFunc (zfNat.{u} k) d' f' :=
        ⟨fun z hz => by
          obtain ⟨hzf, i, hi, y, rfl⟩ := mem_restrict.mp hz
          have hyd := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hzf)).2
          refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyd, fun hS => ?_⟩⟩
          rw [ZFSet.mem_singleton.mp hS] at hzf
          exact ZFSet.mem_irrefl i (hfBij.1.2 i (ZFSet.mem_insert_of_mem _ hi)
            (zfNat k) hkMem y₀ hy₀d hzf hkY₀ ▸ hi),
         fun i hi => let ⟨y, hiy, hu⟩ := hfBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
          ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
      refine ⟨⟨hf'F, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
        hfBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
          (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
        hf'F, fun y hy => ?_⟩
      obtain ⟨hyd, hyne⟩ := ZFSet.mem_sdiff.mp hy
      obtain ⟨i, hi, hiy⟩ := hfBij.2.2 y hyd
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
      · exact (hyne (ZFSet.mem_singleton.mpr
          ((isFunction_of_isFunc hfBij.1.1).2 (zfNat k) y y₀ hiy hkY₀))).elim
      · exact ⟨i, hik, mem_restrict.mpr ⟨hiy, i, hik, y, rfl⟩⟩
    obtain ⟨β₁, hβ₁α, hβ₁Sub⟩ := ih hd'M (fun x hx =>
      hdSub (ZFSet.mem_sdiff.mp hx).1) f' hf'M hf'Bij
    have hy₀α := hdSub hy₀d
    rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hy₀α) (hαOrd.mem hβ₁α) with hlt | heq | hgt
    · refine ⟨β₁, hβ₁α, fun x hx => ?_⟩
      by_cases hEq : x = y₀
      · exact hEq ▸ hlt
      · exact hβ₁Sub (ZFSet.mem_sdiff.mpr ⟨hx, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
    · refine ⟨insert β₁ β₁, hαLim β₁ hβ₁α, fun x hx => ?_⟩
      by_cases hEq : x = y₀
      · exact ZFSet.mem_insert_iff.mpr (Or.inl (hEq.trans heq))
      · exact ZFSet.mem_insert_of_mem _ (hβ₁Sub (ZFSet.mem_sdiff.mpr ⟨hx, fun h =>
          hEq (ZFSet.mem_singleton.mp h)⟩))
    · refine ⟨insert y₀ y₀, hαLim y₀ hy₀α, fun x hx => ?_⟩
      by_cases hEq : x = y₀
      · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
      · exact ZFSet.mem_insert_of_mem _ ((hαOrd.mem hy₀α).isTransitive _ hgt
          (hβ₁Sub (ZFSet.mem_sdiff.mpr ⟨hx, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)))

/-- Helper for `b3_fsIter_prod_hasCCC_succ`: extract stage-`β` `σ`-centred colouring `c ∈ MH`. -/
private theorem b3_fsIter_prod_succ_colour (M : CTM.{u}) {book β : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier) (Tpos : ForcingPoset M.carrier)
    (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hSCβ : ∀ (Gβ : Set ZFSet.{u})
      (hGβ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Gβ),
      IsSigmaCentredIn (M.extend _ hGβ).carrier
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2)
          hGood.1 hGβ))
    {H : Set ZFSet.{u}}
    (hH : IsGeneric (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) Tpos) H) :
    let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
    let Prodβ := b3ProdPoset Pβ Tpos
    let Qβ := fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
      (apply_mem_codomain hBookFunc hβ2) hGood.1 (b3ProdPoset_fst_generic hH).1
    ∃ c ∈ (M.extend Prodβ hH).carrier,
      ZFSet.IsFunc (aleph1In M.carrier) ZFSet.omega c ∧
      ∀ η₁ η₂ n, ZFSet.pair η₁ n ∈ c → ZFSet.pair η₂ n ∈ c → Qβ.Compat η₁ η₂ := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Prodβ := b3ProdPoset Pβ Tpos
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hCCCβ : HasCCC M.carrier Pβ :=
    fsIter_hasCCC M hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let MH := (M.extend Prodβ hH).carrier
  have : TransitiveModel MH := (M.extend Prodβ hH).model
  have hSubH : M.carrier ⊆ MH := subset_genericExtension Prodβ hH.one_mem
  let Gβ : Set ZFSet.{u} := { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }
  have hGβ : IsGeneric Pβ Gβ := (b3ProdPoset_fst_generic hH).1
  let MGβ := (M.extend Pβ hGβ).carrier
  have : TransitiveModel MGβ := (M.extend Pβ hGβ).model
  have h1Eqβ : aleph1In MGβ = aleph1In M.carrier := ccc_aleph1In_eq M Pβ hCCCβ hGβ
  -- By `hSCβ`, `Q_β = fsStagePoset` is `σ`-centred in `MGβ`!
  let Qβ := fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
    (apply_mem_codomain hBookFunc hβ2) hGood.1 hGβ
  obtain ⟨𝒞, h𝒞M, ⟨e𝒞, he𝒞M, he𝒞Inj⟩, hCentred, hCov⟩ := hSCβ Gβ hGβ
  -- Extract a colouring `c : ω₁^M → ω` in `MGβ` whose fibres are pairwise compatible in `Qβ`!
  let c := ZFSet.sep (fun z => ∃ η ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, z = ZFSet.pair η n ∧
      (∃ C ∈ 𝒞, ZFSet.pair C n ∈ e𝒞 ∧ η ∈ C) ∧
      ∀ m ∈ n, ∀ C ∈ 𝒞, ZFSet.pair C m ∈ e𝒞 → η ∉ C) (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
  have hcMGβ : c ∈ MGβ := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ η ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair η n ∧
          (∃ C ∈ ρ 3, ZFSet.pair C n ∈ ρ 4 ∧ η ∈ C) ∧
          ∀ m ∈ n, ∀ C ∈ ρ 3, ZFSet.pair C m ∈ ρ 4 → η ∉ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.mem 2 0))).and
         (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 1 8).imp
           (PureDelta0.mem 3 0).not))))))
    have hSubβ := subset_genericExtension Pβ hGβ.one_mem
    have hD1 := hRaw.toDefinable1 (M := MGβ) [aleph1In M.carrier, ZFSet.omega, 𝒞, e𝒞] (fun z hz =>
      by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hSubβ h1M
      · exact hSubβ hW
      · exact h𝒞M
      · exact he𝒞M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (hSubβ h1M) (hSubβ hW))
  have hcFunc : ZFSet.IsFunc (aleph1In M.carrier) ZFSet.omega c := by
    refine ⟨ZFSet.sep_subset, fun η hη => ?_⟩
    obtain ⟨C₀, hC₀𝒞, hηC₀⟩ := hCov η hη
    obtain ⟨n₀, hC₀n₀, _⟩ := he𝒞Inj.1.2 C₀ hC₀𝒞
    have hn₀W := (ZFSet.pair_mem_prod.mp (he𝒞Inj.1.1 hC₀n₀)).2
    let S : Set Ordinal.{u} :=
      { rk | ∃ n ∈ ZFSet.omega, rk = n.rank ∧ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e𝒞 ∧ η ∈ C }
    obtain ⟨n, hnW, hnrk, C, hC𝒞, hCn, hηC⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨n₀.rank, n₀, hn₀W, rfl, C₀, hC₀𝒞, hC₀n₀, hηC₀⟩
    have hMin : ∀ m ∈ n, ∀ C' ∈ 𝒞, ZFSet.pair C' m ∈ e𝒞 → η ∉ C' := fun m hm C' hC' hC'm hηC' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨m, isOrdinal_omega.isTransitive _ hnW hm, rfl, C', hC', hC'm, hηC'⟩
        (hnrk ▸ ZFSet.rank_lt_of_mem hm)
    refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hnW⟩, η, hη, n, hnW, rfl,
      ⟨C, hC𝒞, hCn, hηC⟩, hMin⟩, fun n' hn' => ?_⟩
    obtain ⟨_, _, _, _, hn'W, hp, ⟨C', hC', hC'n', hηC'⟩, hMin'⟩ := ZFSet.mem_sep.mp hn'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn'W) (isOrdinal_omega.mem hnW)
      with hlt | heq | hgt
    · exact (hMin n' hlt C' hC' hC'n' hηC').elim
    · exact heq
    · exact (hMin' n hgt C hC𝒞 hCn hηC).elim
  -- Since `c ⊆ ω₁^M × ω` is in `MGβ`, get a nice `Pβ`-name `Fc` for `c` in `M`, so `c ∈ MH`!
  obtain ⟨τc, hτcM, hτcName, hcEq⟩ := hcMGβ
  have h1WM : ZFSet.prod (aleph1In M.carrier) ZFSet.omega ∈ M.carrier :=
    TransitiveModel.prod_mem h1M hW
  obtain ⟨Fc, hFcFuns, _, hFcIff⟩ := ccc_nice_antichain_map M Pβ h1WM hτcM hτcName
  obtain ⟨hFcM, hFcFunc⟩ := (TransitiveModel.mem_funsIn h1WM (antichainsIn_mem Pβ)).mp hFcFuns
  have hGβSetEq := (b3ProdPoset_fst_generic hH).2
  have hGβSetMH : genericSet Pβ Gβ ∈ MH := by
    rw [hGβSetEq]; exact dom_mem (genericSet_mem_genericExtension Prodβ hH.toIsFilter)
  have hcMH : c ∈ MH := by
    have hcDef : c = ZFSet.sep (fun z => ∃ S ∈ ran Fc, ZFSet.pair z S ∈ Fc ∧
        ∃ t ∈ S, t ∈ genericSet Pβ Gβ) (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) := by
      ext z; constructor
      · intro hz
        have hzProd : z ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega := hcFunc.1 hz
        obtain ⟨t, htF, htG⟩ := (hFcIff z hzProd Gβ hGβ).mp (hcEq.symm ▸ hz)
        have hFapp :=
          pair_apply_mem (isFunction_of_isFunc hFcFunc) ((dom_eq_of_isFunc hFcFunc).symm ▸ hzProd)
        exact ZFSet.mem_sep.mpr ⟨hzProd, apply Fc z, mem_ran.mpr ⟨z, hFapp⟩, hFapp, t, htF,
          (mem_genericSet hGβ.subset).mpr htG⟩
      · intro hz
        obtain ⟨hzProd, S, _, hFS, t, htS, htG⟩ := ZFSet.mem_sep.mp hz
        have hSEq : S = apply Fc z := (apply_eq_of_mem (isFunction_of_isFunc hFcFunc) hFS).symm
        rw [← hcEq]
        exact (hFcIff z hzProd Gβ hGβ).mpr ⟨t, hSEq ▸ htS, (mem_genericSet hGβ.subset).mp htG⟩
    rw [hcDef]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
      PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
    have hD1 := hRaw.toDefinable1 (M := MH) [Fc, genericSet Pβ Gβ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hSubH hFcM
      · exact hGβSetMH)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (hSubH h1WM)
  refine ⟨c, hcMH, hcFunc, fun η₁ η₂ n hη₁c hη₂c => ?_⟩
  obtain ⟨_, _, hη₁1, _, hnW, hc1, ⟨C₁, hC₁, hC₁n, hη₁C₁⟩, _⟩ := ZFSet.mem_sep.mp hη₁c
  obtain ⟨_, _, hη₂1, _, _, hc2, ⟨C₂, hC₂, hC₂n, hη₂C₂⟩, _⟩ := ZFSet.mem_sep.mp hη₂c
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hc1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hc2
  have hCEq : C₁ = C₂ := he𝒞Inj.2 C₁ hC₁ C₂ hC₂ n hnW hC₁n hC₂n
  subst hCEq
  have hSubβ := subset_genericExtension Pβ hGβ.one_mem
  have hPairM : ({η₁, η₂} : ZFSet.{u}) ∈ MGβ :=
    TransitiveModel.upair_mem (hSubβ (TransitiveModel.trans h1M hη₁1))
      (hSubβ (TransitiveModel.trans h1M hη₂1))
  have hPairFin : IsFiniteIn MGβ ({η₁, η₂} : ZFSet.{u}) := by
    have hE : ({η₁, η₂} : ZFSet.{u}) = insert η₁ (insert η₂ ∅) := by
      ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, insert_empty_eq]
    rw [hE]
    exact isFiniteIn_insert (hSubβ (TransitiveModel.trans h1M hη₁1))
      (TransitiveModel.insert_mem (hSubβ (TransitiveModel.trans h1M hη₂1))
        (TransitiveModel.empty_mem MGβ))
      (isFiniteIn_insert (hSubβ (TransitiveModel.trans h1M hη₂1))
        (TransitiveModel.empty_mem MGβ) isFiniteIn_empty)
  obtain ⟨ζ, hζ1, hζLe⟩ := (hCentred C₁ hC₁).2 {η₁, η₂} hPairM
    (fun z hz => (ZFSet.mem_pair.mp hz).elim (· ▸ hη₁C₁) (· ▸ hη₂C₂)) hPairFin
  exact ⟨ζ, hζ1, hζLe η₁ (ZFSet.mem_pair.mpr (Or.inl rfl)),
    hζLe η₂ (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

/-- Helper for `b3_fsIter_prod_hasCCC_succ`: every `Prodβ`-generic meets `f` only boundedly often.
-/
private theorem b3_fsIter_prod_succ_bounded (M : CTM.{u}) {book β A A₁ e f : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (Tpos : ForcingPoset M.carrier)
    (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hSCβ : ∀ (Gβ : Set ZFSet.{u})
      (hGβ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Gβ),
      IsSigmaCentredIn (M.extend _ hGβ).carrier
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2)
          hGood.1 hGβ))
    (hIH : HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) Tpos))
    (hAnti : (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc
      (insert β β) hβIns) Tpos).IsAntichain A)
    (hA₁M : A₁ ∈ M.carrier)
    (hA₁Def : A₁ = ZFSet.sep (fun x =>
      ∃ p ∈ (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).P,
      ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ β ∈ dom p) A)
    (heM : e ∈ M.carrier) (heInj : IsInjection (aleph1In M.carrier) A₁ e)
    (hfM : f ∈ M.carrier)
    (hfSpec : ∀ ξ ∈ aleph1In M.carrier,
      ∃ p ∈ (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).P, ∃ t ∈ Tpos.P,
        apply e ξ = ZFSet.pair p t ∧ ZFSet.pair p t ∈ A₁ ∧
        ∀ y, ZFSet.pair ξ y ∈ f ↔ y = ZFSet.pair (restrict p β) t)
    (H : Set ZFSet.{u})
    (hH : IsGeneric (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) Tpos) H) :
    let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
    let Prodβ := b3ProdPoset Pβ Tpos
    ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → y ∉ H := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Pβ1 := fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns
  let Prodβ := b3ProdPoset Pβ Tpos
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  let MH := (M.extend Prodβ hH).carrier
  have : TransitiveModel MH := (M.extend Prodβ hH).model
  have hSubH : M.carrier ⊆ MH := subset_genericExtension Prodβ hH.one_mem
  have h1EqH : aleph1In MH = aleph1In M.carrier := ccc_aleph1In_eq M Prodβ hIH hH
  let Gβ : Set ZFSet.{u} := { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }
  have hGβ : IsGeneric Pβ Gβ := (b3ProdPoset_fst_generic hH).1
  obtain ⟨c, hcMH, hcFunc, hcCompat⟩ :=
    b3_fsIter_prod_succ_colour M hBookM hBookFunc hβ2 Tpos hGood hSCβ hH
  -- Now in `MH`, form `S_H = { ξ ∈ ω₁^M | ∃ y ∈ genericSet Prodβ H, (ξ, y) ∈ f }`!
  have hHSetMH : genericSet Prodβ H ∈ MH := genericSet_mem_genericExtension Prodβ hH.toIsFilter
  let SH := ZFSet.sep (fun ξ => ∃ y ∈ genericSet Prodβ H, ZFSet.pair ξ y ∈ f) (aleph1In M.carrier)
  have hSHMH : SH ∈ MH := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := MH) [genericSet Prodβ H, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hHSetMH
      · exact hSubH hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (hSubH h1M)
  -- Map each `ξ ∈ SH` to `c(fst(e ξ)(β)) ∈ ω` — INJECTIVE because same colour implies compatibility
  -- in `Qβ`, hence compatibility in `Prodβ1`!
  let phi := ZFSet.sep (fun z => ∃ ξ ∈ SH, ∃ n ∈ ZFSet.omega, z = ZFSet.pair ξ n ∧
      ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧
        ∃ η ∈ aleph1In M.carrier, ZFSet.pair β η ∈ p ∧ ZFSet.pair η n ∈ c)
    (ZFSet.prod SH ZFSet.omega)
  have hPhiMH : phi ∈ MH := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair ξ n ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, ∃ pt ∈ ρ 5, pt = ZFSet.pair p t ∧ ZFSet.pair ξ pt ∈ ρ 6 ∧
            ∃ η ∈ ρ 7, ZFSet.pair (ρ 8) η ∈ p ∧ ZFSet.pair η n ∈ ρ 9) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and
          ((PureDelta0.pair_mem 4 0 11).and (PureDelta0.bex 12
            ((PureDelta0.pair_mem 14 0 3).and (PureDelta0.pair_mem 0 4 15))))))))))
    have hD1 := hRaw.toDefinable1 (M := MH)
      [SH, ZFSet.omega, Pβ1.P, Tpos.P, A₁, e, aleph1In M.carrier, β, c] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hSHMH
        · exact hSubH hW
        · exact hSubH Pβ1.P_mem
        · exact hSubH Tpos.P_mem
        · exact hSubH hA₁M
        · exact hSubH heM
        · exact hSubH h1M
        · exact hSubH hβM
        · exact hcMH)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ => and_congr_right fun _ =>
        exists_congr fun n => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun p => and_congr_right fun _ => exists_congr fun t =>
          and_congr_right fun _ =>
        ⟨fun ⟨_, _, hE, hM, hR⟩ => ⟨hE ▸ hM, hR⟩, fun ⟨hM, hR⟩ =>
          ⟨ZFSet.pair p t, (ZFSet.pair_mem_prod.mp (heInj.1.1 hM)).2, rfl, hM, hR⟩⟩)
      (TransitiveModel.prod_mem hSHMH (hSubH hW))
  have hPhiInj : IsInjection SH ZFSet.omega phi := by
    refine ⟨⟨ZFSet.sep_subset, fun ξ hξSH => ?_⟩, fun ξ₁ hξ₁SH ξ₂ hξ₂SH n hnW h1 h2 => ?_⟩
    · have hξ1 := (ZFSet.mem_sep.mp hξSH).1
      obtain ⟨p, hpP, t, htT, hEq, hptA₁, _⟩ := hfSpec ξ hξ1
      have hβDom : β ∈ dom p := by
        obtain ⟨_, p', _, t', _, hE, hD⟩ := ZFSet.mem_sep.mp (hA₁Def ▸ hptA₁)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact hD
      obtain ⟨η, hβη⟩ := mem_dom.mp hβDom
      have hη1 : η ∈ aleph1In M.carrier :=
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hβη)).2
      obtain ⟨n, hηn, hu⟩ := hcFunc.2 η hη1
      have hnW := (ZFSet.pair_mem_prod.mp (hcFunc.1 hηn)).2
      have hξpt : ZFSet.pair ξ (ZFSet.pair p t) ∈ e :=
        hEq ▸ pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1)
      refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξSH, hnW⟩, ξ, hξSH, n, hnW, rfl,
        p, hpP, t, htT, hξpt, η, hη1, hβη, hηn⟩, fun n' hn' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, p', _, t', _, hξpt', η', _, hβη', hη'n'⟩ := ZFSet.mem_sep.mp hn'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc heInj.1).2 ξ _ _ hξpt' hξpt)
      have hηEq := ((mem_fsDomain hInsM).mp hpP).2.2.1.2 β η' η hβη' hβη
      exact hu n' (hηEq ▸ hη'n')
    · by_contra hne
      obtain ⟨_, _, _, _, _, hp1, p₁, hp₁P, t₁, ht₁T, hξ₁e, η₁, hη₁1, hβη₁,
        hη₁n⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, p₂, hp₂P, t₂, ht₂T, hξ₂e, η₂, hη₂1, hβη₂,
        hη₂n⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      -- `η₁` and `η₂` get the SAME colour `n` under `c`, so they lie in the SAME centred set `C ∈
      -- 𝒞`!
      obtain ⟨ζ, hζ1, hζ1', hζ2'⟩ := hcCompat η₁ η₂ n hη₁n hη₂n
      -- Extract `u₁, u₂ ∈ Gβ` witnessing `ζ ≤_{Qβ} η₁` and `ζ ≤_{Qβ} η₂`!
      obtain ⟨_, _, u₁, hu₁F, hu₁G⟩ := mem_fsEvalRel.mp hζ1'
      obtain ⟨_, _, u₂, hu₂F, hu₂G⟩ := mem_fsEvalRel.mp hζ2'
      have hu₁Gβ : u₁ ∈ Gβ := (mem_genericSet hGβ.subset).mp hu₁G
      have hu₂Gβ : u₂ ∈ Gβ := (mem_genericSet hGβ.subset).mp hu₂G
      obtain ⟨s₁, _, hU1H⟩ := hu₁Gβ; obtain ⟨s₂, _, hU2H⟩ := hu₂Gβ
      -- Also `(p₁ ↾ β, t₁) ∈ H` and `(p₂ ↾ β, t₂) ∈ H`!
      obtain ⟨hξ₁1, y₁, hy₁H, hξ₁y₁⟩ := ZFSet.mem_sep.mp hξ₁SH
      obtain ⟨hξ₂1, y₂, hy₂H, hξ₂y₂⟩ := ZFSet.mem_sep.mp hξ₂SH
      obtain ⟨p₁', _, t₁', _, hE1', hA1', hF1⟩ := hfSpec ξ₁ hξ₁1
      obtain ⟨p₂', _, t₂', _, hE2', hA2', hF2⟩ := hfSpec ξ₂ hξ₂1
      have hE1Eq := (isFunction_of_isFunc heInj.1).2 ξ₁ _ _ hξ₁e
        (hE1' ▸ pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸
          hξ₁1))
      have hE2Eq := (isFunction_of_isFunc heInj.1).2 ξ₂ _ _ hξ₂e
        (hE2' ▸ pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸
          hξ₂1))
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1Eq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2Eq
      have hy₁Eq := (hF1 y₁).mp hξ₁y₁; have hy₂Eq := (hF2 y₂).mp hξ₂y₂
      -- Directedness of `H` gives `(u, s) ∈ H` below `y₁, y₂, (u₁, s₁), (u₂, s₂)`!
      obtain ⟨w₁, hw₁H, hw₁y₁, hw₁y₂⟩ := hH.directed ((mem_genericSet hH.subset).mp hy₁H)
        ((mem_genericSet hH.subset).mp hy₂H)
      obtain ⟨w₂, hw₂H, hw₂u₁, hw₂u₂⟩ := hH.directed hU1H hU2H
      obtain ⟨w, hwH, hww₁, hww₂⟩ := hH.directed hw₁H hw₂H
      obtain ⟨u, huPβ, s, hsT, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hwH)
      have hwy₁ := Prodβ.le_trans hww₁ hw₁y₁; rw [hy₁Eq] at hwy₁
      have hwy₂ := Prodβ.le_trans hww₁ hw₁y₂; rw [hy₂Eq] at hwy₂
      have hwu₁ := Prodβ.le_trans hww₂ hw₂u₁
      have hwu₂ := Prodβ.le_trans hww₂ hw₂u₂
      have hup₁ := (b3ProdPoset_le_iff.mp hwy₁).2.2.2.2.1
      have hup₂ := (b3ProdPoset_le_iff.mp hwy₂).2.2.2.2.1
      have hst₁ := (b3ProdPoset_le_iff.mp hwy₁).2.2.2.2.2
      have hst₂ := (b3ProdPoset_le_iff.mp hwy₂).2.2.2.2.2
      have huu₁ := (b3ProdPoset_le_iff.mp hwu₁).2.2.2.2.1
      have huu₂ := (b3ProdPoset_le_iff.mp hwu₂).2.2.2.2.1
      have hApp1 : apply p₁ β = η₁ := apply_eq_of_mem ((mem_fsDomain hInsM).mp hp₁P).2.2.1 hβη₁
      have hApp2 : apply p₂ β = η₂ := apply_eq_of_mem ((mem_fsDomain hInsM).mp hp₂P).2.2.1 hβη₂
      have hF1Mem : FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β) (apply book β) u ζ
        (apply p₁ β) := by
        rw [hApp1]; intro q hq hqu
        exact ⟨q, hq, Pβ.le_refl q hq, u₁, hu₁F, hGβ.subset ⟨s₁,
          (ZFSet.pair_mem_prod.mp (hH.subset hU1H)).2, hU1H⟩,
          Pβ.le_trans hqu huu₁⟩
      have hF2Mem : FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β) (apply book β) u ζ
        (apply p₂ β) := by
        rw [hApp2]; intro q hq hqu
        exact ⟨q, hq, Pβ.le_refl q hq, u₂, hu₂F, hGβ.subset ⟨s₂,
          (ZFSet.pair_mem_prod.mp (hH.subset hU2H)).2, hU2H⟩,
          Pβ.le_trans hqu huu₂⟩
      have hP1Comp := b3_fsIter_succ_amalgamate hBookM hBookFunc hβ2 hβIns hp₁P hp₂P huPβ
        hup₁ hup₂ hζ1 (fun _ => ⟨fun _ => hF1Mem, fun _ => hF2Mem⟩)
      have hnePt : ZFSet.pair p₁ t₁ ≠ ZFSet.pair p₂ t₂ := fun h =>
        hne (heInj.2 ξ₁ hξ₁1 ξ₂ hξ₂1 (ZFSet.pair p₁ t₁) hA1' hξ₁e (h ▸ hξ₂e))
      exact hAnti.2 _ (ZFSet.mem_sep.mp (hA₁Def ▸ hA1')).1 _ (ZFSet.mem_sep.mp (hA₁Def ▸
        hA2')).1 hnePt
        ((b3ProdPoset_compat_iff hp₁P ht₁T hp₂P ht₂T).mpr ⟨hP1Comp, ⟨s, hsT, hst₁, hst₂⟩⟩)
  have hSHCnt : IsCountableIn MH SH := ⟨phi, hPhiMH, hPhiInj⟩
  obtain ⟨γ, hγ1, hγBound⟩ := exists_bound_of_isCountableIn_aleph1 (M := MH) hSHMH
    (h1EqH.symm ▸ ZFSet.sep_subset) hSHCnt
  refine ⟨γ, h1EqH ▸ hγ1, fun ξ hξ1 hγξ y hyP hξy hyH => ?_⟩
  have hξSH : ξ ∈ SH := ZFSet.mem_sep.mpr ⟨hξ1, y, (mem_genericSet hH.subset).mpr hyH, hξy⟩
  exact ZFSet.mem_asymm hγξ (hγBound ξ hξSH)

/-- Helper for `b3_fsIter_prod_hasCCC_succ`: minimal cutoff ordinals `Γ` for a countable antichain
`W` are countable. -/
private theorem b3_fsIter_prod_succ_gamma_cnt {M : Set ZFSet.{u}} [TransitiveModel M]
    (Prodβ : ForcingPoset M) {f W : ZFSet.{u}} (hfM : f ∈ M) (hWM : W ∈ M)
    (hWCnt : IsCountableIn M W)
    (hWSub : W ⊆ ZFSet.sep (fun q => ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, γ ∈ ξ →
      ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) Prodβ.P) :
    let Γ := ZFSet.sep (fun γ => ∃ q ∈ W,
      (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∧
      ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M, γ' ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f →
        ¬ Prodβ.Compat q y)) (aleph1In M)
    Γ ∈ M ∧ IsCountableIn M Γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let Γ := ZFSet.sep (fun γ => ∃ q ∈ W,
      (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∧
      ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M, γ' ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f →
        ¬ Prodβ.Compat q y)) (aleph1In M)
  have hΓM : Γ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ 1,
          (∀ ξ ∈ ρ 2, ρ 0 ∈ ξ → ∀ y ∈ ρ 3, ZFSet.pair ξ y ∈ ρ 4 →
            ∀ u ∈ ρ 3, ¬ (ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u y ∈ ρ 5)) ∧
          ∀ γ' ∈ ρ 0, ¬ (∀ ξ ∈ ρ 2, γ' ∈ ξ → ∀ y ∈ ρ 3, ZFSet.pair ξ y ∈ ρ 4 →
            ∀ u ∈ ρ 3, ¬ (ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u y ∈ ρ 5))) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 3 ((PureDelta0.mem 2 0).imp (PureDelta0.ball 5
          ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.ball 6
            (((PureDelta0.pair_mem 0 3 9).and (PureDelta0.pair_mem 0 1 9)).not)))))).and
         (PureDelta0.ball 1 (PureDelta0.ball 4 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 6
           ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.ball 7
             (((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10)).not)))))).not))
    have hD1 := hRaw.toDefinable1 (M := M) [W, aleph1In M, Prodβ.P, f, Prodβ.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hWM
        · exact h1M
        · exact Prodβ.P_mem
        · exact hfM
        · exact Prodβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Compat, ForcingPoset.Le, not_exists, not_and]) h1M
  have hΓCnt : IsCountableIn M Γ := by
    let surj := ZFSet.sep (fun z => ∃ q ∈ W, ∃ γ ∈ Γ, z = ZFSet.pair q γ ∧
        (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∧
        ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M, γ' ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f →
          ¬ Prodβ.Compat q y)) (ZFSet.prod W Γ)
    have hSurjM : surj ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ q ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair q γ ∧
            (∀ ξ ∈ ρ 3, γ ∈ ξ → ∀ y ∈ ρ 4, ZFSet.pair ξ y ∈ ρ 5 →
              ∀ u ∈ ρ 4, ¬ (ZFSet.pair u q ∈ ρ 6 ∧ ZFSet.pair u y ∈ ρ 6)) ∧
            ∀ γ' ∈ γ, ¬ (∀ ξ ∈ ρ 3, γ' ∈ ξ → ∀ y ∈ ρ 4, ZFSet.pair ξ y ∈ ρ 5 →
              ∀ u ∈ ρ 4, ¬ (ZFSet.pair u q ∈ ρ 6 ∧ ZFSet.pair u y ∈ ρ 6))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 5 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 7
            ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.ball 8
              (((PureDelta0.pair_mem 0 4 11).and (PureDelta0.pair_mem 0 1 11)).not)))))).and
           (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 8
             ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.ball 9
               (((PureDelta0.pair_mem 0 5 12).and (PureDelta0.pair_mem 0 1 12)).not)))))).not))))
      have hD1 := hRaw.toDefinable1 (M := M) [W, Γ, aleph1In M, Prodβ.P, f, Prodβ.le]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hWM
          · exact hΓM
          · exact h1M
          · exact Prodβ.P_mem
          · exact hfM
          · exact Prodβ.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          ForcingPoset.Compat, ForcingPoset.Le, not_exists,
            not_and]) (TransitiveModel.prod_mem hWM hΓM)
    refine isCountableIn_of_hasSurjectionIn hΓM hWM ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun q hqW =>
      ?_⟩,
      fun γ hγΓ => ?_⟩ hWCnt
    · obtain ⟨_, γ₀, hγ₀1, hγ₀P⟩ := ZFSet.mem_sep.mp (hWSub hqW)
      let S : Set Ordinal.{u} :=
        { rk | ∃ γ ∈ aleph1In M, rk = γ.rank ∧
            ∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y }
      obtain ⟨γ, hγ1, hγrk, hγP⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀P⟩
      have hMin : ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M, γ' ∈ ξ → ∀ y ∈ Prodβ.P,
          ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) := fun γ' hγ' hP' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', rfl,
            hP'⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hγ')
      have hγΓ : γ ∈ Γ := ZFSet.mem_sep.mpr ⟨hγ1, q, hqW, hγP, hMin⟩
      refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqW, hγΓ⟩, q, hqW, γ, hγΓ, rfl, hγP,
        hMin⟩,
        fun γ' hγ' => ?_⟩
      obtain ⟨_, _, _, _, hγ'Γ, hp, hP', hMin'⟩ := ZFSet.mem_sep.mp hγ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hγ'Γ).1)
          (isOrdinal_aleph1In.mem hγ1) with hlt | heq | hgt
      · exact (hMin γ' hlt hP').elim
      · exact heq
      · exact (hMin' γ hgt hγP).elim
    · obtain ⟨_, q, hqW, h1, h2⟩ := ZFSet.mem_sep.mp hγΓ
      exact ⟨q, hqW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqW, hγΓ⟩, q, hqW, γ, hγΓ, rfl, h1,
        h2⟩⟩
  exact ⟨hΓM, hΓCnt⟩

/-- Helper for `b3_fsIter_prod_hasCCC_succ`: a ccc poset cannot have a total `f : ω₁ → P` bounded in
every generic. -/
private theorem b3_fsIter_prod_succ_contra (M : CTM.{u}) (Prodβ : ForcingPoset M.carrier)
    {f : ZFSet.{u}} (hIH : HasCCC M.carrier Prodβ) (hfM : f ∈ M.carrier)
    (hfTot : ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f)
    (hBounded : ∀ (H : Set ZFSet.{u}), IsGeneric Prodβ H →
      ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
        ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → y ∉ H) : False := by
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let E := ZFSet.sep (fun q => ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) Prodβ.P
  have hEM : E ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ ξ ∈ ρ 1, γ ∈ ξ → ∀ y ∈ ρ 2, ZFSet.pair ξ y ∈ ρ 3 →
          ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u y ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
          (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 4 8).and
            (PureDelta0.pair_mem 0 1 8)).not))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Prodβ.P, f, Prodβ.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact Prodβ.P_mem
        · exact hfM
        · exact Prodβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Compat, ForcingPoset.Le, not_exists, not_and]) Prodβ.P_mem
  have hEDense : Prodβ.IsDense E := by
    intro w hw
    obtain ⟨H, hH, hwH⟩ := exists_generic M Prodβ hw
    obtain ⟨γ, hγ1, hγOut⟩ := hBounded H hH
    let Dγ := ZFSet.sep (fun q =>
        (∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∨
        (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f ∧
          Prodβ.Le q y)) Prodβ.P
    have hDγM : Dγ ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ ξ ∈ ρ 1, ρ 5 ∈ ξ → ∀ y ∈ ρ 2, ZFSet.pair ξ y ∈ ρ 3 →
            ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u y ∈ ρ 4)) ∨
          (∃ ξ ∈ ρ 1, ρ 5 ∈ ξ ∧ ∃ y ∈ ρ 2, ZFSet.pair ξ y ∈ ρ 3 ∧ ZFSet.pair (ρ 0) y ∈ ρ 4)) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 6 0).imp (PureDelta0.ball 3
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 4
            (((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 7)).not)))))).or
        (PureDelta0.bex 1 ((PureDelta0.mem 6 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 6)))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Prodβ.P, f, Prodβ.le, γ]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact h1M
          · exact Prodβ.P_mem
          · exact hfM
          · exact Prodβ.le_mem
          · exact TransitiveModel.trans h1M hγ1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          ForcingPoset.Compat, ForcingPoset.Le, not_exists, not_and]) Prodβ.P_mem
    have hDγDense : Prodβ.IsDense Dγ := fun v hv => by
      by_cases hHit : ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f ∧
          ∃ u ∈ Prodβ.P, Prodβ.Le u v ∧ Prodβ.Le u y
      · obtain ⟨ξ, hξ1, hγξ, y, hyP, hξy, u, huP, huv, huy⟩ := hHit
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨ξ, hξ1, hγξ, y, hyP, hξy, huy⟩⟩, huv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, Or.inl fun ξ hξ1 hγξ y hyP hξy ⟨u, huP, huv, huy⟩ =>
          hHit ⟨ξ, hξ1, hγξ, y, hyP, hξy, u, huP, huv, huy⟩⟩, Prodβ.le_refl v hv⟩
    obtain ⟨q₀, hq₀H, hq₀D⟩ := hH.meets_dense Dγ hDγM hDγDense
    rcases (ZFSet.mem_sep.mp hq₀D).2 with hIncomp | ⟨ξ, hξ1, hγξ, y, hyP, hξy, hq₀y⟩
    · obtain ⟨q, hqH, hqq₀, hqw⟩ := hH.directed hq₀H hwH
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hH.subset hqH, γ, hγ1, fun ξ hξ1 hγξ y hyP hξy ⟨u, huP, huq,
        huy⟩ =>
        hIncomp ξ hξ1 hγξ y hyP hξy ⟨u, huP, Prodβ.le_trans huq hqq₀, huy⟩⟩, hqw⟩
    · exact (hγOut ξ hξ1 hγξ y hyP hξy (hH.upward hq₀H hyP hq₀y)).elim
  -- Maximal antichain `W ⊆ E` is countable (by `hIH`), so `sup γ < ω₁^M`, contradiction!
  obtain ⟨W, hWAntIn, hWSub, hWMax⟩ := exists_max_antichain_in_subset Prodβ hEM ZFSet.sep_subset
  obtain ⟨hWM, hWAnti⟩ := (mem_antichainsIn Prodβ).mp hWAntIn
  have hWCnt : IsCountableIn M.carrier W := hIH W hWM hWAnti
  let Γ := ZFSet.sep (fun γ => ∃ q ∈ W,
      (∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∧
      ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M.carrier, γ' ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f →
        ¬ Prodβ.Compat q y)) (aleph1In M.carrier)
  obtain ⟨hΓM, hΓCnt⟩ := b3_fsIter_prod_succ_gamma_cnt Prodβ hfM hWM hWCnt hWSub
  obtain ⟨γStar, hγStar1,
    hγStarB⟩ := exists_bound_of_isCountableIn_aleph1 hΓM ZFSet.sep_subset hΓCnt
  obtain ⟨y, hyP, hγStarY⟩ := hfTot γStar hγStar1
  obtain ⟨u, huE, huy⟩ := hEDense y hyP
  obtain ⟨q, hqW, hqu⟩ := hWMax u huE
  have hqy : Prodβ.Compat q y := by
    obtain ⟨v, hvP, hvu, hvq⟩ := hqu
    exact ⟨v, hvP, hvq, Prodβ.le_trans hvu huy⟩
  obtain ⟨_, γ₀, hγ₀1, hγ₀P⟩ := ZFSet.mem_sep.mp (hWSub hqW)
  let S : Set Ordinal.{u} :=
    { rk | ∃ γ ∈ aleph1In M.carrier, rk = γ.rank ∧
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y }
  obtain ⟨γ, hγ1, hγrk, hγP⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
    ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀P⟩
  have hMin : ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M.carrier, γ' ∈ ξ → ∀ y ∈ Prodβ.P,
      ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) := fun γ' hγ' hP' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', rfl, hP'⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hγ')
  have hγΓ : γ ∈ Γ := ZFSet.mem_sep.mpr ⟨hγ1, q, hqW, hγP, hMin⟩
  exact hγP γStar hγStar1 (hγStarB γ hγΓ) y hyP hγStarY hqy

/-- Helper for `b3_fsIter_prod_hasCCC_succ`: trivial-stage case (`¬ FSStageGood`). -/
private theorem b3_fsIter_prod_succ_notgood {M : Set ZFSet.{u}} [TransitiveModel M]
    {book β A A₁ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hβ2 : β ∈ aleph2In M) (hβIns : insert β β ∈ insert (aleph2In M) (aleph2In M))
    (Tpos : ForcingPoset M)
    (hIH : HasCCC M (b3ProdPoset (fsIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) Tpos))
    (hAnti : (b3ProdPoset (fsIterPoset M book hBookM hBookFunc
      (insert β β) hβIns) Tpos).IsAntichain A)
    (hA₁M : A₁ ∈ M)
    (hA₁Def : A₁ = ZFSet.sep (fun x =>
      ∃ p ∈ (fsIterPoset M book hBookM hBookFunc (insert β β) hβIns).P,
      ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ β ∈ dom p) A)
    (hA₁Unc : ¬ IsCountableIn M A₁)
    (hGood : ¬ FSStageGood M β (fsIterLe M book β) (apply book β)) : False := by
  let Pβ := fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Pβ1 := fsIterPoset M book hBookM hBookFunc (insert β β) hβIns
  let Prodβ := b3ProdPoset Pβ Tpos
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hβM : β ∈ M := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  let proj := ZFSet.sep (fun z => ∃ x ∈ A₁, ∃ y ∈ Prodβ.P, z = ZFSet.pair x y ∧
      ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ ∃ q ∈ Pβ.P, y = ZFSet.pair q t ∧
        (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M, w = ZFSet.pair γ η) ∧
        (∀ w ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M, w = ZFSet.pair γ η) → w ∈ q))
    (ZFSet.prod A₁ Prodβ.P)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, x = ZFSet.pair p t ∧ ∃ q ∈ ρ 5, y = ZFSet.pair q t ∧
            (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ ρ 6, ∃ η ∈ ρ 7, w = ZFSet.pair γ η) ∧
            (∀ w ∈ p, (∃ γ ∈ ρ 6, ∃ η ∈ ρ 7, w = ZFSet.pair γ η) → w ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 9 ((PureDelta0.isPair 0 1 3).and
            ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
              (PureDelta0.bex 12 (PureDelta0.bex 14 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 2 ((PureDelta0.bex 12 (PureDelta0.bex 14
               (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A₁, Prodβ.P, Pβ1.P, Tpos.P, Pβ.P, β, aleph1In M]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hA₁M
        · exact Prodβ.P_mem
        · exact Pβ1.P_mem
        · exact Tpos.P_mem
        · exact Pβ.P_mem
        · exact hβM
        · exact h1M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hA₁M Prodβ.P_mem)
  have hProjPair : ∀ x y, ZFSet.pair x y ∈ proj ↔
      ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ x ∈ A₁ ∧ y = ZFSet.pair (restrict p β) t := by
    intro x y; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hxA₁, _⟩, _, _, _, _, hpq, p, hpP, t, htT, rfl, q, _, rfl, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, hpP, t, htT, rfl, hxA₁, ?_⟩
      congr 1; ext w; constructor
      · intro hw; obtain ⟨hwp, γ, hγβ, η, _, rfl⟩ := h1 w hw; exact mem_restrict.mpr ⟨hwp, γ, hγβ,
          η, rfl⟩
      · intro hw; obtain ⟨hwp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hw
        exact h2 _ hwp ⟨γ, hγβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hwp)).2, rfl⟩
    · rintro ⟨p, hpP, t, htT, rfl, hxA₁, rfl⟩
      have hqP := restrict_mem_fsDomain hInsM hβM hβSubIns hpP
      refine ⟨⟨hxA₁, ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩⟩, ZFSet.pair p t, hxA₁,
        ZFSet.pair (restrict p β) t, ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩, rfl, p, hpP, t, htT, rfl,
        restrict p β, hqP, rfl,
        fun w hw => let ⟨hwp, γ, hγβ, η, hE⟩ := mem_restrict.mp hw
          ⟨hwp, γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 (hE ▸ hwp))).2, hE⟩,
        fun w hwp ⟨γ, hγβ, η, _, hE⟩ => mem_restrict.mpr ⟨hwp, γ, hγβ, η, hE⟩⟩
  have hNoComp : ∀ x₁ ∈ A₁, ∀ x₂ ∈ A₁, x₁ ≠ x₂ →
      ∀ y₁ y₂, ZFSet.pair x₁ y₁ ∈ proj → ZFSet.pair x₂ y₂ ∈ proj → ¬ Prodβ.Compat y₁ y₂ := by
    intro x₁ _ x₂ _ hne y₁ y₂ h1 h2 hComp
    obtain ⟨p₁, hp₁, t₁, ht₁, rfl, hx₁A₁, rfl⟩ := (hProjPair x₁ y₁).mp h1
    obtain ⟨p₂, hp₂, t₂, ht₂, rfl, hx₂A₁, rfl⟩ := (hProjPair x₂ y₂).mp h2
    obtain ⟨⟨u, huPβ, hup₁, hup₂⟩, hTComp⟩ := (b3ProdPoset_compat_iff
      (restrict_mem_fsDomain hInsM hβM hβSubIns hp₁) ht₁
      (restrict_mem_fsDomain hInsM hβM hβSubIns hp₂) ht₂).mp hComp
    have hP1Comp := b3_fsIter_succ_amalgamate hBookM hBookFunc hβ2 hβIns hp₁ hp₂ huPβ hup₁ hup₂
      (omega_subset_aleph1In ZFSet.omega_zero) (fun hG => (hGood hG).elim)
    exact hAnti.2 _ (ZFSet.mem_sep.mp (hA₁Def ▸ hx₁A₁)).1 _ (ZFSet.mem_sep.mp (hA₁Def ▸
      hx₂A₁)).1 hne
      ((b3ProdPoset_compat_iff hp₁ ht₁ hp₂ ht₂).mpr ⟨hP1Comp, hTComp⟩)
  let R := ran proj
  have hRM : R ∈ M := ran_mem hProjM
  have hRAnti : Prodβ.IsAntichain R := by
    refine ⟨fun y hy => by
      obtain ⟨x, hxy⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hxy)).2, fun y₁ hy₁ y₂ hy₂ hne => ?_⟩
    obtain ⟨x₁, h1⟩ := mem_ran.mp hy₁; obtain ⟨x₂, h2⟩ := mem_ran.mp hy₂
    have hx₁ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
    have hx₂ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1
    have hxne : x₁ ≠ x₂ := fun h => by
      subst h
      obtain ⟨p, _, t, _, hE1, _, rfl⟩ := (hProjPair _ _).mp h1
      obtain ⟨p', _, t', _, hE2, _, rfl⟩ := (hProjPair _ _).mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hE1.symm.trans hE2)
      exact hne rfl
    exact hNoComp x₁ hx₁ x₂ hx₂ hxne y₁ y₂ h1 h2
  have hProjInj : HasInjectionIn M A₁ R := by
    refine ⟨proj, hProjM, ⟨fun z hz => by
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, fun x hx => by
      obtain ⟨_, p, hpP, t, htT, rfl, _⟩ := ZFSet.mem_sep.mp (hA₁Def ▸ hx)
      refine ⟨ZFSet.pair (restrict p β) t, (hProjPair _ _).mpr ⟨p, hpP, t, htT, rfl, hx, rfl⟩,
        fun y' hy' => ?_⟩
      obtain ⟨p', _, t', _, hE, _, rfl⟩ := (hProjPair _ _).mp hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; rfl⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩
    by_contra hne
    have hyP := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
    exact hNoComp x₁ hx₁ x₂ hx₂ hne y y h1 h2 ⟨y, hyP, Prodβ.le_refl y hyP, Prodβ.le_refl y hyP⟩
  exact hA₁Unc (isCountableIn_of_hasInjectionIn hA₁M hRM hProjInj (hIH R hRM hRAnti))


/-- Successor step of Kunen VII Exercise H10: if `P_β × Tpos` is ccc in `M` and stage `β` is
`σ`-centred in every `M[G_β]` (whenever `FSStageGood` holds), then `P_{β+1} × Tpos` is ccc in `M`!
-/
private theorem b3_fsIter_prod_hasCCC_succ (M : CTM.{u}) {book β : ZFSet.{u}}
    (Tpos : ForcingPoset M.carrier)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hIH : HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Tpos))
    (hSCβ : ∀ (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
      (Gβ : Set ZFSet.{u})
      (hGβ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Gβ),
      IsSigmaCentredIn (M.extend _ hGβ).carrier
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2) hGood.1 hGβ)) :
    HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns) Tpos) := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Pβ1 := fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns
  let Prodβ := b3ProdPoset Pβ Tpos
  let Prodβ1 := b3ProdPoset Pβ1 Tpos
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hCCCβ : HasCCC M.carrier Pβ :=
    fsIter_hasCCC M hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  intro A hAM hAnti
  by_contra hUnc
  -- Split `A` into `A₀ = { (p, t) ∈ A | β ∉ dom p }` (countable by IH) and `A₁ = { (p, t) ∈ A | β ∈
  -- dom p }`!
  let A₀ := ZFSet.sep (fun x => ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ β ∉ dom p) A
  let A₁ := ZFSet.sep (fun x => ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ β ∈ dom p) A
  have hA₀M : A₀ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair p t ∧ ρ 3 ∉ dom p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.mem_dom 5 1).not))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [Pβ1.P, Tpos.P, β] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact Pβ1.P_mem
      · exact Tpos.P_mem
      · exact hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  have hA₁M : A₁ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair p t ∧ ρ 3 ∈ dom p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 5 1)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [Pβ1.P, Tpos.P, β] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact Pβ1.P_mem
      · exact Tpos.P_mem
      · exact hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  have hA₀Cnt : IsCountableIn M.carrier A₀ := by
    refine hIH A₀ hA₀M ⟨fun x hx => ?_, fun x₁ hx₁ x₂ hx₂ hne hComp => ?_⟩
    · obtain ⟨_, p, hpP, t, htT, rfl, hβNot⟩ := ZFSet.mem_sep.mp hx
      have hDomSub : dom p ⊆ β := fun γ hγ => by
        have hγIns := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1
          (mem_dom.mp hγ).choose_spec)).1
        rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      exact ZFSet.pair_mem_prod.mpr ⟨(mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hpP,
        hDomSub⟩, htT⟩
    · obtain ⟨hx₁A, p₁, hp₁, t₁, ht₁, rfl, h1Not⟩ := ZFSet.mem_sep.mp hx₁
      obtain ⟨hx₂A, p₂, hp₂, t₂, ht₂, rfl, h2Not⟩ := ZFSet.mem_sep.mp hx₂
      have hp₁β : p₁ ∈ Pβ.P := (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hp₁,
        fun γ hγ => by
        rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hp₁).2.1
          (mem_dom.mp hγ).choose_spec)).1 with rfl | h
        · exact (h1Not hγ).elim
        · exact h⟩
      have hp₂β : p₂ ∈ Pβ.P := (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hp₂,
        fun γ hγ => by
        rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hp₂).2.1
          (mem_dom.mp hγ).choose_spec)).1 with rfl | h
        · exact (h2Not hγ).elim
        · exact h⟩
      obtain ⟨⟨u, huβ, hu1, hu2⟩, hTComp⟩ := (b3ProdPoset_compat_iff hp₁β ht₁ hp₂β ht₂).mp hComp
      exact hAnti.2 _ hx₁A _ hx₂A hne ((b3ProdPoset_compat_iff hp₁ ht₁ hp₂ ht₂).mpr
        ⟨⟨u, fsDomain_mono hβM hInsM hβSubIns huβ,
          (fsIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huβ hp₁β).mpr hu1,
          (fsIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huβ hp₂β).mpr hu2⟩,
            hTComp⟩)
  have hA₁Unc : ¬ IsCountableIn M.carrier A₁ := by
    intro hA₁Cnt
    have hSub : A ⊆ A₀ ∪ A₁ := fun x hx => by
      obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAnti.1 hx)
      by_cases hβIn : β ∈ dom p
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hx, p, hpP, t, htT, rfl, hβIn⟩))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hx, p, hpP, t, htT, rfl, hβIn⟩))
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.union_mem hA₀M hA₁M) hSub
      (isCountableIn_union hA₀M hA₁M hA₀Cnt hA₁Cnt))
  -- Case 1: `¬ FSStageGood` → stage `β` is trivial, so projecting `A₁` to `(p ↾ β, t)` gives an
  -- uncountable antichain in `Prodβ`!
  by_cases hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β)
  · -- Case 2: `FSStageGood` holds and stage `β` is `σ`-centred in every `M[G_β]`!
    obtain ⟨e, heM, heInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA₁M hA₁Unc
    -- Build `f : ω₁ → Prodβ.P` sending `ξ` to `(restrict (fst (e ξ)) β, snd (e ξ))`!
    let f := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M.carrier, ∃ y ∈ Prodβ.P, z = ZFSet.pair ξ y ∧
        ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧
          ∃ q ∈ Pβ.P, y = ZFSet.pair q t ∧
            (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, w = ZFSet.pair γ η) ∧
            (∀ w ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, w = ZFSet.pair γ η) → w ∈ q))
      (ZFSet.prod (aleph1In M.carrier) Prodβ.P)
    have hfM : f ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- 0=z, 1=ω₁, 2=Prodβ.P, 3=Pβ1.P, 4=Tpos.P, 5=A₁, 6=e, 7=Pβ.P, 8=β
          ∃ ξ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair ξ y ∧
            ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, ∃ pt ∈ ρ 5, pt = ZFSet.pair p t ∧ ZFSet.pair ξ pt ∈ ρ 6 ∧
              ∃ q ∈ ρ 7, y = ZFSet.pair q t ∧
                (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ ρ 8, ∃ η ∈ ρ 1, w = ZFSet.pair γ η) ∧
                (∀ w ∈ p, (∃ γ ∈ ρ 8, ∃ η ∈ ρ 1, w = ZFSet.pair γ η) → w ∈ q)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and
            ((PureDelta0.pair_mem 4 0 11).and (PureDelta0.bex 12 ((PureDelta0.isPair 0 2 4).and
              ((PureDelta0.ball 0 ((PureDelta0.mem 0 4).and
                (PureDelta0.bex 15 (PureDelta0.bex 9 (PureDelta0.isPair 1 0 2))))).and
               (PureDelta0.ball 3 ((PureDelta0.bex 15 (PureDelta0.bex 9
                 (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [aleph1In M.carrier, Prodβ.P, Pβ1.P, Tpos.P, A₁, e, Pβ.P, β] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact h1M
          · exact Prodβ.P_mem
          · exact Pβ1.P_mem
          · exact Tpos.P_mem
          · exact hA₁M
          · exact heM
          · exact Pβ.P_mem
          · exact hβM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun ξ => and_congr_right fun _ =>
          exists_congr fun y => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun p => and_congr_right fun _ => exists_congr fun t =>
            and_congr_right fun _ =>
          ⟨fun ⟨_, _, hE, hM, hR⟩ => ⟨hE ▸ hM, hR⟩, fun ⟨hM, hR⟩ =>
            ⟨ZFSet.pair p t, (ZFSet.pair_mem_prod.mp (heInj.1.1 hM)).2, rfl, hM, hR⟩⟩)
        (TransitiveModel.prod_mem h1M Prodβ.P_mem)
    have hfSpec : ∀ ξ ∈ aleph1In M.carrier, ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P,
        apply e ξ = ZFSet.pair p t ∧ ZFSet.pair p t ∈ A₁ ∧
        ∀ y, ZFSet.pair ξ y ∈ f ↔ y = ZFSet.pair (restrict p β) t := by
      intro ξ hξ
      have hξe :=
        pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ)
      have heA₁ : apply e ξ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξe)).2
      obtain ⟨_, p, hpP, t, htT, hEq, _⟩ := ZFSet.mem_sep.mp heA₁
      refine ⟨p, hpP, t, htT, hEq, hEq ▸ heA₁, fun y => ?_⟩
      simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨_, _, _, _, _, hpq, p', _, t', _, hξpt, q, _, rfl, h1, h2⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        have hptEq := (isFunction_of_isFunc heInj.1).2 ξ (ZFSet.pair p' t') (apply e ξ) hξpt hξe
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hptEq.trans hEq)
        congr 1; ext w; constructor
        · intro hw; obtain ⟨hwp, γ, hγβ, η, _, rfl⟩ := h1 w hw; exact mem_restrict.mpr ⟨hwp, γ, hγβ,
            η, rfl⟩
        · intro hw; obtain ⟨hwp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hw
          exact h2 _ hwp ⟨γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hwp)).2, rfl⟩
      · rintro rfl
        have hqP := restrict_mem_fsDomain hInsM hβM hβSubIns hpP
        refine ⟨⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩⟩, ξ, hξ, ZFSet.pair (restrict p β) t,
          ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩, rfl, p, hpP, t, htT, hEq ▸ hξe, restrict p β, hqP,
            rfl,
          fun w hw => let ⟨hwp, γ, hγβ, η, hE⟩ := mem_restrict.mp hw
            ⟨hwp, γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 (hE ▸ hwp))).2, hE⟩,
          fun w hwp ⟨γ, hγβ, η, _, hE⟩ => mem_restrict.mpr ⟨hwp, γ, hγβ, η, hE⟩⟩
    -- Key boundedness claim: for EVERY `M`-generic `H` for `Prodβ`, `∃ γ ∈ ω₁^M, ∀ ξ > γ, f(ξ) ∉
    -- H`!
    have hBounded := b3_fsIter_prod_succ_bounded M hBookM hBookFunc hβ2 hβIns Tpos hGood
      (hSCβ hGood) hIH hAnti hA₁M rfl heM heInj hfM hfSpec
    exact b3_fsIter_prod_succ_contra M Prodβ hIH hfM
      (fun ξ hξ1 => by
        obtain ⟨p, hpP, t, htT, _, _, hfγ⟩ := hfSpec ξ hξ1
        exact ⟨ZFSet.pair (restrict p β) t,
          ZFSet.pair_mem_prod.mpr ⟨restrict_mem_fsDomain hInsM hβM hβSubIns hpP, htT⟩,
          (hfγ _).mpr rfl⟩)
      hBounded
  · exact b3_fsIter_prod_succ_notgood hBookM hBookFunc hβ2 hβIns Tpos hIH hAnti hA₁M rfl hA₁Unc
      hGood

private theorem b3_fsIter_prod_hasCCC_limit {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α : ZFSet.{u}} (Tpos : ForcingPoset M)
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M
      (b3ProdPoset (fsIterPoset M book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ (by
          rcases ZFSet.mem_insert_iff.mp hα with rfl | h
          · exact hβα
          · exact isOrdinal_aleph2In.isTransitive _ h hβα))) Tpos)) :
    HasCCC M (b3ProdPoset (fsIterPoset M book hBookM hBookFunc α hα) Tpos) := by
  let Pα := fsIterPoset M book hBookM hBookFunc α hα
  let Prodα := b3ProdPoset Pα Tpos
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  intro A hAM hAnti
  by_contra hUnc
  -- Map each `(p, t) ∈ A` to `dom p ∈ Fin(α)`!
  let domMap := ZFSet.sep (fun z => ∃ x ∈ A, ∃ d ∈ nsvFinSubsetsIn M α, z = ZFSet.pair x d ∧
      ∃ p ∈ Pα.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d)
    (ZFSet.prod A (nsvFinSubsetsIn M α))
  have hDomMapM : domMap ∈ M := by
    have hFinM := nsvFinSubsetsIn_mem (M := M) hαM
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair x d ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, x = ZFSet.pair p t ∧ (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.ball 2 (PureDelta0.mem_dom 0 2)).and
           (PureDelta0.ball_dom 1 (PureDelta0.mem 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, nsvFinSubsetsIn M α, Pα.P, Tpos.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hAM
      · exact hFinM
      · exact Pα.P_mem
      · exact Tpos.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM hFinM)
  have hDomMapFunc : ZFSet.IsFunc A (nsvFinSubsetsIn M α) domMap := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAnti.1 hx)
    obtain ⟨hpM, hpSub, _, hpFin⟩ := (mem_fsDomain hαM).mp hpP
    have hdIn : dom p ∈ nsvFinSubsetsIn M α := (mem_nsvFinSubsetsIn hαM).mpr
      ⟨dom_mem hpM, fun γ hγ => (ZFSet.pair_mem_prod.mp (hpSub (mem_dom.mp hγ).choose_spec)).1,
        hpFin⟩
    refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hdIn⟩, ZFSet.pair p t, hx,
      dom p, hdIn, rfl, p, hpP, t, htT, rfl, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, p', _, t', _, hpt, h1, h2⟩ := ZFSet.mem_sep.mp hd'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpt
    exact ZFSet.ext fun γ => ⟨h1 γ, h2 γ⟩
  have hDomApp : ∀ x ∈ A, ∀ p t, x = ZFSet.pair p t → apply domMap x = dom p := by
    intro x hx p t hE
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hDomMapFunc) ((dom_eq_of_isFunc hDomMapFunc).symm ▸ hx)
    obtain ⟨_, _, _, _, _, hpq, p', _, t', _, hpt, h1, h2⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl,
      rfl⟩ := ZFSet.pair_inj.mp (hE.symm.trans hpt)
    exact ZFSet.ext fun γ => ⟨h1 γ, h2 γ⟩
  -- Apply `exists_uncountable_delta_subset` to `domMap`!
  obtain ⟨W, hWM, hWSub, hWUnc, R, hRM, hRFin, hRSub, hDelta⟩ :=
    exists_uncountable_delta_subset hAM hαM hDomMapM hUnc hDomMapFunc
  obtain ⟨β, hβα, hRSubβ⟩ := b3_exists_bound_fin_limit hαOrd hαNe hαLim hRM hRSub hRFin
  have hβM : β ∈ M := TransitiveModel.trans hαM hβα
  have hβSubα : β ⊆ α := hαOrd.isTransitive _ hβα
  have hβIns : β ∈ insert (aleph2In M) (aleph2In M) :=
    ZFSet.mem_insert_of_mem _ (by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact hβα
      · exact hω2Ord.isTransitive _ h hβα)
  let Pβ := fsIterPoset M book hBookM hBookFunc β hβIns
  let Prodβ := b3ProdPoset Pβ Tpos
  -- Project `W` injectively to an uncountable antichain in `Prodβ` via `(p, t) ↦ (restrict p β,
  -- t)`!
  let proj := ZFSet.sep (fun z => ∃ x ∈ W, ∃ y ∈ Prodβ.P, z = ZFSet.pair x y ∧
      ∃ p ∈ Pα.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ ∃ q ∈ Pβ.P, y = ZFSet.pair q t ∧
        (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M, w = ZFSet.pair γ η) ∧
        (∀ w ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M, w = ZFSet.pair γ η) → w ∈ q)) (ZFSet.prod W Prodβ.P)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, x = ZFSet.pair p t ∧ ∃ q ∈ ρ 5, y = ZFSet.pair q t ∧
            (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ ρ 6, ∃ η ∈ ρ 7, w = ZFSet.pair γ η) ∧
            (∀ w ∈ p, (∃ γ ∈ ρ 6, ∃ η ∈ ρ 7, w = ZFSet.pair γ η) → w ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 9 ((PureDelta0.isPair 0 1 3).and
            ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
              (PureDelta0.bex 12 (PureDelta0.bex 14 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 2 ((PureDelta0.bex 12 (PureDelta0.bex 14
               (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [W, Prodβ.P, Pα.P, Tpos.P, Pβ.P, β,
      aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hWM
      · exact Prodβ.P_mem
      · exact Pα.P_mem
      · exact Tpos.P_mem
      · exact Pβ.P_mem
      · exact hβM
      · exact aleph1In_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hWM Prodβ.P_mem)
  have hProjPair : ∀ x y, ZFSet.pair x y ∈ proj ↔
      ∃ p ∈ Pα.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ x ∈ W ∧ y = ZFSet.pair (restrict p β) t := by
    intro x y; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hxW, _⟩, _, _, _, _, hpq, p, hpP, t, htT, rfl, q, _, rfl, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, hpP, t, htT, rfl, hxW, ?_⟩
      congr 1; ext w; constructor
      · intro hw; obtain ⟨hwp, γ, hγβ, η, _, rfl⟩ := h1 w hw; exact mem_restrict.mpr ⟨hwp, γ, hγβ,
          η, rfl⟩
      · intro hw; obtain ⟨hwp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hw
        exact h2 _ hwp ⟨γ, hγβ, η, (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpP).2.1 hwp)).2,
          rfl⟩
    · rintro ⟨p, hpP, t, htT, rfl, hxW, rfl⟩
      have hqP := restrict_mem_fsDomain hαM hβM hβSubα hpP
      refine ⟨⟨hxW, ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩⟩, ZFSet.pair p t, hxW,
        ZFSet.pair (restrict p β) t, ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩, rfl, p, hpP, t, htT, rfl,
        restrict p β, hqP, rfl,
        fun w hw => let ⟨hwp, γ, hγβ, η, hE⟩ := mem_restrict.mp hw
          ⟨hwp, γ, hγβ, η, (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpP).2.1 (hE ▸ hwp))).2,
            hE⟩,
        fun w hwp ⟨γ, hγβ, η, _, hE⟩ => mem_restrict.mpr ⟨hwp, γ, hγβ, η, hE⟩⟩
  have hNoComp : ∀ x₁ ∈ W, ∀ x₂ ∈ W, x₁ ≠ x₂ →
      ∀ y₁ y₂, ZFSet.pair x₁ y₁ ∈ proj → ZFSet.pair x₂ y₂ ∈ proj → ¬ Prodβ.Compat y₁ y₂ := by
    intro x₁ hx₁ x₂ hx₂ hne y₁ y₂ h1 h2 hComp
    obtain ⟨p₁, hp₁, t₁, ht₁, hE1, _, rfl⟩ := (hProjPair x₁ y₁).mp h1
    obtain ⟨p₂, hp₂, t₂, ht₂, hE2, _, rfl⟩ := (hProjPair x₂ y₂).mp h2
    obtain ⟨⟨u, huPβ, hup₁, hup₂⟩, hTComp⟩ := (b3ProdPoset_compat_iff
      (restrict_mem_fsDomain hαM hβM hβSubα hp₁) ht₁
      (restrict_mem_fsDomain hαM hβM hβSubα hp₂) ht₂).mp hComp
    have hDisj : dom p₁ ∩ dom p₂ ⊆ β := by
      have hEq := hDelta x₁ hx₁ x₂ hx₂ hne
      rw [hDomApp x₁ (hWSub hx₁) p₁ t₁ hE1, hDomApp x₂ (hWSub hx₂) p₂ t₂ hE2] at hEq
      exact hEq.symm ▸ hRSubβ
    have hPComp :=
      b3_fsIter_limit_amalgamate hBookM hBookFunc hα hβα hp₁ hp₂ hDisj huPβ hβIns hup₁ hup₂
    exact hAnti.2 x₁ (hWSub hx₁) x₂ (hWSub hx₂) hne
      (hE1.symm ▸ hE2.symm ▸ (b3ProdPoset_compat_iff hp₁ ht₁ hp₂ ht₂).mpr ⟨hPComp, hTComp⟩)
  let B := ran proj
  have hBM : B ∈ M := ran_mem hProjM
  have hBAnti : Prodβ.IsAntichain B := by
    refine ⟨fun y hy => by
      obtain ⟨x, hxy⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hxy)).2,
      fun y₁ hy₁ y₂ hy₂ hne => ?_⟩
    obtain ⟨x₁, h1⟩ := mem_ran.mp hy₁; obtain ⟨x₂, h2⟩ := mem_ran.mp hy₂
    have hx₁ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
    have hx₂ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1
    have hxne : x₁ ≠ x₂ := fun h => by
      subst h
      obtain ⟨p, _, t, _, hE1, _, rfl⟩ := (hProjPair _ _).mp h1
      obtain ⟨p', _, t', _, hE2, _, rfl⟩ := (hProjPair _ _).mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hE1.symm.trans hE2)
      exact hne rfl
    exact hNoComp x₁ hx₁ x₂ hx₂ hxne y₁ y₂ h1 h2
  have hWInjB : HasInjectionIn M W B := by
    refine ⟨proj, hProjM, ⟨fun z hz => by
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, fun x hx => by
      obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAnti.1 (hWSub hx))
      refine ⟨ZFSet.pair (restrict p β) t, (hProjPair _ _).mpr ⟨p, hpP, t, htT, rfl, hx, rfl⟩,
        fun y' hy' => ?_⟩
      obtain ⟨p', _, t', _, hE, _, rfl⟩ := (hProjPair _ _).mp hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; rfl⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩
    by_contra hne
    have hyP := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
    exact hNoComp x₁ hx₁ x₂ hx₂ hne y y h1 h2 ⟨y, hyP, Prodβ.le_refl y hyP, Prodβ.le_refl y hyP⟩
  exact hWUnc (isCountableIn_of_hasInjectionIn hWM hBM hWInjB (hIH β hβα B hBM hBAnti))

/-- **Kunen VII Exercise H10 (Product CCC for FS Iterations of `σ`-Centred Forcings):**
if every active stage of `fsIterPoset M book` is `σ`-centred in its intermediate generic extension
and `Tpos` is ccc in `M`, then `b3ProdPoset (fsIterPoset M book α) Tpos` is ccc in `M` for every
`α ≤ ω₂^M`. -/
theorem fsIter_sigmaCentred_prod_hasCCC (M : CTM.{u}) {book : ZFSet.{u}}
    (Tpos : ForcingPoset M.carrier) (hTCCC : HasCCC M.carrier Tpos)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hSC : ∀ (β : ZFSet.{u}) (hβ2 : β ∈ aleph2In M.carrier)
      (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
      (Gβ : Set ZFSet.{u})
      (hGβ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Gβ),
      IsSigmaCentredIn (M.extend _ hGβ).carrier
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2) hGood.1 hGβ)) :
    ∀ (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc α hα) Tpos) := by
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => ∀ hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier),
      HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc γ hγ) Tpos))
    α (fun γ ih hγ => ?_) hα
  have hω2Ord := isOrdinal_aleph2In (M := M.carrier)
  have hγOrd : ZFSet.IsOrdinal γ := by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  by_cases hZero : γ = ∅
  · subst hZero
    -- Base case `P_0 = {∅}`: `P_0` is trivially `σ`-centred (single piece `{∅}`), apply single-step
    -- lemma!
    have : TransitiveModel M.carrier := M.model
    let P0 := fsIterPoset M.carrier book hBookM hBookFunc ∅ hγ
    have hP0SC : IsSigmaCentredIn M.carrier P0 := by
      refine ⟨{P0.P}, TransitiveModel.singleton_mem P0.P_mem,
        isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem P0.P_mem)
          (isFiniteIn_insert P0.P_mem (TransitiveModel.empty_mem M.carrier) isFiniteIn_empty),
        fun C hC => ?_, fun p hp => ⟨P0.P, ZFSet.mem_singleton.mpr rfl, hp⟩⟩
      rw [ZFSet.mem_singleton.mp hC]
      refine ⟨fun _ h => h, fun F _ hFSub _ => ⟨∅, P0.one_mem_P, fun p hpF => ?_⟩⟩
      have hp0 : p = ∅ := by
        obtain ⟨_, hpSub, _,
          _⟩ := (mem_fsDomain (TransitiveModel.empty_mem M.carrier)).mp (hFSub hpF)
        exact ZFSet.ext fun z => ⟨fun hz => by
          obtain ⟨γ', hγ', _, _, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
          exact (ZFSet.notMem_empty _ hγ').elim, fun h => (ZFSet.notMem_empty _ h).elim⟩
      exact hp0 ▸ P0.le_refl ∅ P0.one_mem_P
    exact b3_prod_hasCCC_of_sigmaCentred P0 Tpos hP0SC hTCCC
  · by_cases hLim : ∀ β ∈ γ, insert β β ∈ γ
    · exact b3_fsIter_prod_hasCCC_limit Tpos hBookM hBookFunc hγ hZero hLim fun β hβ => ih β hβ _
    · push Not at hLim
      obtain ⟨β, hβγ, hInsNot⟩ := hLim
      have hγEq : γ = insert β β := by
        have hβOrd := hγOrd.mem hβγ
        have hInsOrd : ZFSet.IsOrdinal (insert β β) :=
          ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
            ⟨fun x hx y hy => by
              rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact ZFSet.mem_insert_of_mem _ hy
              · exact ZFSet.mem_insert_of_mem _ (hβOrd.isTransitive _ h hy),
             fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hβOrd) (fun h => hβOrd.mem h)⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous hInsOrd hγOrd with hlt | heq | hgt
        · exact (hInsNot hlt).elim
        · exact heq.symm
        · rcases ZFSet.mem_insert_iff.mp hgt with hE | hL
          · exact (ZFSet.mem_irrefl β (hE ▸ hβγ)).elim
          · exact (ZFSet.mem_irrefl γ (hγOrd.isTransitive _ hβγ hL)).elim
      have hβ2 : β ∈ aleph2In M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
        · exact hβγ
        · exact hω2Ord.isTransitive _ h hβγ
      subst hγEq
      exact b3_fsIter_prod_hasCCC_succ M Tpos hBookM hBookFunc hβ2 hγ
        (ih β (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ2)) (hSC β hβ2)

/-- **Kunen VII Exercise H10 (Souslin Tree Preservation):**
every finite-support iteration `fsIterPoset` whose active iterands are `σ`-centred preserves every
ground-model normal binary Souslin tree `T ∈ M`. -/
theorem fsIter_sigmaCentred_preserves_binarySouslinTree (M : CTM.{u}) {book T : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hSC : ∀ (β : ZFSet.{u}) (hβ2 : β ∈ aleph2In M.carrier)
      (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
      (Gβ : Set ZFSet.{u})
      (hGβ : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Gβ),
      IsSigmaCentredIn (M.extend _ hGβ).carrier
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
          (apply_mem_codomain hBookFunc hβ2) hGood.1 hGβ))
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G)
    (hTM : T ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend
      (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier T :=
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M
    (fsIterPoset M.carrier book hBookM hBookFunc α hα) hTM hST
    (fsIter_sigmaCentred_prod_hasCCC M (b3SouslinTreePoset T hTM hST)
      (b3SouslinTreePoset_hasCCC T hTM hST) hBookM hBookFunc hSC α hα) hG

end Part2BKunenH10

/-! ## Part 2C: Dynamic FS Bookkeeping and `σ`-Centred Stage Characterization -/

section Part2CDynamicFS

/-- The set of finite subsets of `A` inside `M`. -/
def b3FinSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => IsFiniteIn M s) (TransitiveModel.powersetIn M A)

/-- Membership characterization for internal finite subsets `b3FinSubsetsIn`. -/
theorem mem_b3FinSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M] {A s : ZFSet.{u}}
    (hA : A ∈ M) : s ∈ b3FinSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold b3FinSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hA]; tauto

/-- Internal finite subsets belong to `M`. -/
theorem b3FinSubsetsIn_mem {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hA : A ∈ M) : b3FinSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hA)

/-- Helper: removing `f(k)` from a finite bijection `f : zfNat (k+1) ↔ S` in `M`. -/
theorem b3_isBijection_sdiff_singleton {M : Set ZFSet.{u}} [TransitiveModel M]
    {S f : ZFSet.{u}} {k : ℕ} (hSM : S ∈ M) (hfM : f ∈ M)
    (hfBij : IsBijection (zfNat.{u} (k + 1)) S f) :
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
  have hf'Func : ZFSet.IsFunc (zfNat.{u} k) S' f' :=
    ⟨fun pr hpr => by
      obtain ⟨hprF, i, hi, y, rfl⟩ := mem_restrict.mp hpr
      have hyS := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hprF)).2
      refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyS, fun hSing => ?_⟩⟩
      rw [ZFSet.mem_singleton.mp hSing] at hprF
      exact ZFSet.mem_irrefl i (hfBij.1.2 i (ZFSet.mem_insert_of_mem _ hi) (zfNat k) hkMem
        y₀ hy₀S hprF hkY₀ ▸ hi),
     fun i hi => let ⟨y, hiy, hu⟩ := hfBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
      ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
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

/-- Every finite subset in an outer model `N ⊇ M` of a ground-model set `A ∈ M` belongs to
`b3FinSubsetsIn M A`. -/
theorem b3_finSubset_mem_ground {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] {A F : ZFSet.{u}} (hAM : A ∈ M) (hFN : F ∈ N)
    (hFA : F ⊆ A) (hFin : IsFiniteIn N F) : F ∈ b3FinSubsetsIn M A := by
  obtain ⟨n, f, hfN, hfBij⟩ := hFin
  induction n generalizing F f with
  | zero =>
    have hF0 : F = ∅ := ZFSet.ext fun x => ⟨fun hx => by
      obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim,
      fun h => (ZFSet.notMem_empty _ h).elim⟩
    rw [hF0]
    exact (mem_b3FinSubsetsIn hAM).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
  | succ k ih =>
    obtain ⟨y₀, hy₀F, hF'N, hf'N, hf'Bij⟩ := b3_isBijection_sdiff_singleton hFN hfN hfBij
    have hF'In : F \ {y₀} ∈ b3FinSubsetsIn M A :=
      ih (F := F \ {y₀}) hF'N (fun x hx =>
        hFA (ZFSet.mem_sdiff.mp hx).1) (f := restrict f (zfNat k))
        hf'N hf'Bij
    obtain ⟨hF'M, _, hF'Fin⟩ := (mem_b3FinSubsetsIn hAM).mp hF'In
    have hy₀M : y₀ ∈ M := TransitiveModel.trans hAM (hFA hy₀F)
    have hFEq : F = insert y₀ (F \ {y₀}) := by
      ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
      exact ⟨fun hz => (Classical.em (z = y₀)).elim Or.inl (fun h => Or.inr ⟨hz, h⟩),
        fun h => h.elim (· ▸ hy₀F) And.left⟩
    rw [hFEq]
    exact (mem_b3FinSubsetsIn hAM).mpr ⟨TransitiveModel.insert_mem hy₀M hF'M,
      fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hFA hy₀F)
        (fun h => hFA (ZFSet.mem_sdiff.mp h).1),
      isFiniteIn_insert hy₀M hF'M hF'Fin⟩

/-- Finite directedness of a filter `G` on `poset` over any finite index set
`A ∈ b3FinSubsetsIn M X`. -/
private theorem b3_filter_finite_lower_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hG : IsFilter poset G)
    {X A r : ZFSet.{u}} (hXM : X ∈ M) (hA : A ∈ b3FinSubsetsIn M X) (hrG : r ∈ G)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hEach : ∀ x ∈ A, ∃ t ∈ G, P x t) :
    ∃ q ∈ G, poset.Le q r ∧ ∀ x ∈ A, ∃ t ∈ G, P x t ∧ poset.Le q t := by
  obtain ⟨hAM, hAX, n, f, hfM, hfBij⟩ := (mem_b3FinSubsetsIn hXM).mp hA
  clear hA
  induction n generalizing A f with
  | zero =>
    refine ⟨r, hrG, poset.le_refl r (hG.subset hrG), fun x hx => ?_⟩
    obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim
  | succ k ih =>
    obtain ⟨y₀, hy₀A, hA'M, hf'M, hf'Bij⟩ := b3_isBijection_sdiff_singleton hAM hfM hfBij
    obtain ⟨q₁, hq₁G, hq₁r, hq₁Each⟩ := ih (A := A \ {y₀})
      (fun x hx => hEach x (ZFSet.mem_sdiff.mp hx).1) hA'M
      (fun x hx => hAX (ZFSet.mem_sdiff.mp hx).1) (f := restrict f (zfNat k)) hf'M hf'Bij
    obtain ⟨t₀, ht₀G, ht₀P⟩ := hEach y₀ hy₀A
    obtain ⟨q, hqG, hqq₁, hqt₀⟩ := hG.directed hq₁G ht₀G
    refine ⟨q, hqG, poset.le_trans hqq₁ hq₁r, fun x hx => ?_⟩
    by_cases hEq : x = y₀
    · exact ⟨t₀, ht₀G, hEq ▸ ht₀P, hqt₀⟩
    · obtain ⟨t, htG, htP, hq₁t⟩ := hq₁Each x
        (ZFSet.mem_sdiff.mpr ⟨hx, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
      exact ⟨t, htG, htP, poset.le_trans hqq₁ hq₁t⟩

/-- `b3FSIsSigmaCentred M α leα F` asserts that stage `α` (preorder name `F`) is forced to be
`σ`-centred: densely in `P_α`, there exists a colouring name `h ∈ fsNicePreorders M` covering
`ω₁^M` with `ω`-many pieces each forced to be centred in `F`. -/
def b3FSIsSigmaCentred (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  ∀ p ∈ fsDomain M α, ∃ r ∈ fsDomain M α, ZFSet.pair r p ∈ leα ∧
    ∃ h ∈ fsNicePreorders M,
      (∀ ξ ∈ aleph1In M, ∀ q ∈ fsDomain M α, ZFSet.pair q r ∈ leα →
        ∃ s ∈ fsDomain M α, ZFSet.pair s q ∈ leα ∧
          ∃ n ∈ ZFSet.omega, FSNameMem (fsDomain M α) leα h s ξ n) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M (aleph1In M),
        ∀ q ∈ fsDomain M α, ZFSet.pair q r ∈ leα →
          (∀ ξ ∈ A, FSNameMem (fsDomain M α) leα h q ξ n) →
          ∃ s ∈ fsDomain M α, ZFSet.pair s q ∈ leα ∧
            ∃ ζ ∈ aleph1In M, ∀ ξ ∈ A, FSNameMem (fsDomain M α) leα F s ζ ξ)

/-- Raw `PureDelta0` form of `FSIsPreorder` with env `0=α, 1=leα, 2=F, 3=ω₁, 4=P₂, 5=∅`. -/
theorem b3_pureDelta0_fsIsPreorder :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ ξ ∈ ρ 3,
        ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 5) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
      (∀ ξ ∈ ρ 3,
        ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 5) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ (ρ 5)) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
      (∀ p ∈ ρ 4, dom p ⊆ ρ 0 → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
        (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
        (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair η ζ) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
        (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ζ) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let mRefl : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 6 | 4 => 0 | 5 => 0 | _ => 5
  let mTop : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 6 | 4 => 0 | 5 => 6 | _ => 5
  let m12 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 8
  let m23 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 1 | 5 => 0 | _ => 8
  let m13 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 8
  exact (PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mRefl)).and
    ((PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mTop)).and
     (PureDelta0.ball 4 ((hDomSub 0 1).imp (PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
       ((pureDelta0_fsNameMem.reindex m12).imp
        ((pureDelta0_fsNameMem.reindex m23).imp (pureDelta0_fsNameMem.reindex m13)))))))))

/-- Raw `PureDelta0` form of `FSStageGood` with env `0=α, 1=leα, 2=F, 3=ω₁, 4=P₂, 5=CntFuns, 6=∅`.
-/
private theorem b3_pureDelta0_fsStageGood :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ ξ ∈ ρ 3,
          ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ ξ ∈ ρ 3,
          ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ p ∈ ρ 4, dom p ⊆ ρ 0 → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair η ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1))) ∧
      (∀ g ∈ ρ 5, ∀ p ∈ ρ 4, dom p ⊆ ρ 0 →
        ¬ ((∀ γ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
              ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
                ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
           (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
              ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                ∀ r ∈ ρ 4, dom r ⊆ ρ 0 → ZFSet.pair r q ∈ ρ 1 → ∀ ζ ∈ ρ 3,
                  ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
                     (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ η) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1)))))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let shPre : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 6
  let shInA1 : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 1 | 4 => 0 | _ => 10
  let shInA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 2 | _ => 9
  let shInA3 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 1 | _ => 9
  let shM1 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 4 | _ => 11
  let shM2 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 11
  have hCCC : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 5 ((hDomSub 0 2).imp
      (((PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 2 5).imp
          (PureDelta0.bex 8 ((hDomSub 0 5).and ((PureDelta0.pair_mem 0 1 6).and
            (PureDelta0.bex 8 ((PureDelta0.mem 3 0).and
              (pureDelta0_fsInA.reindex shInA1)))))))))).and
        (PureDelta0.ball 5 (PureDelta0.ball 6 (((PureDelta0.eq 1 0).not).imp
          (PureDelta0.ball 8 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 3 6).imp
            ((pureDelta0_fsInA.reindex shInA2).imp ((pureDelta0_fsInA.reindex shInA3).imp
              (PureDelta0.ball 9 ((hDomSub 0 6).imp ((PureDelta0.pair_mem 0 1 7).imp
                (PureDelta0.ball 9 (((pureDelta0_fsNameMem.reindex shM1).and
                  (pureDelta0_fsNameMem.reindex shM2)).not)))))))))))))).not)))
  exact (b3_pureDelta0_fsIsPreorder.reindex shPre).and hCCC

/-- Raw `PureDelta0` form of `b3FSIsSigmaCentred` with env
`0=α, 1=leα, 2=F, 3=ω₁, 4=P₂, 5=NicePreorders, 6=ω, 7=FinSubsets(ω₁)`. -/
theorem b3_pureDelta0_fsIsSigmaCentred :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 4, dom p ⊆ ρ 0 →
        ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧
          ∃ h ∈ ρ 5,
            (∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q r ∈ ρ 1 →
              ∃ s ∈ ρ 4, dom s ⊆ ρ 0 ∧ ZFSet.pair s q ∈ ρ 1 ∧
                ∃ n ∈ ρ 6,
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' s ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran h, ZFSet.pair (ZFSet.pair ξ n) S ∈ h ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
            (∀ n ∈ ρ 6, ∀ A ∈ ρ 7, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q r ∈ ρ 1 →
              (∀ ξ ∈ A,
                ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran h, ZFSet.pair (ZFSet.pair ξ n) S ∈ h ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
              ∃ s ∈ ρ 4, dom s ⊆ ρ 0 ∧ ZFSet.pair s q ∈ ρ 1 ∧
                ∃ ζ ∈ ρ 3, ∀ ξ ∈ A,
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' s ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 2 ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1)) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let shCov : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 0 | _ => 11
  let shHyp : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 11
  let shCon : ℕ → ℕ | 0 => 9 | 1 => 10 | 2 => 11 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 13
  exact PureDelta0.ball 4 ((hDomSub 0 1).imp
    (PureDelta0.bex 5 ((hDomSub 0 2).and ((PureDelta0.pair_mem 0 1 3).and
      (PureDelta0.bex 7
        ((PureDelta0.ball 6 (PureDelta0.ball 8 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 3 6).imp
          (PureDelta0.bex 9 ((hDomSub 0 6).and ((PureDelta0.pair_mem 0 1 7).and
            (PureDelta0.bex 12 (pureDelta0_fsNameMem.reindex shCov))))))))).and
         (PureDelta0.ball 9 (PureDelta0.ball 11 (PureDelta0.ball 9 ((hDomSub 0 6).imp
           ((PureDelta0.pair_mem 0 4 7).imp
             ((PureDelta0.ball 1 (pureDelta0_fsNameMem.reindex shHyp)).imp
               (PureDelta0.bex 10 ((hDomSub 0 7).and ((PureDelta0.pair_mem 0 1 8).and
                 (PureDelta0.bex 10 (PureDelta0.ball 3
                   (pureDelta0_fsNameMem.reindex shCon))))))))))))))))))

/-- Helper for `b3_fsIter_isSigmaCentred_mp`: the dense set `D` of colouring witnesses belongs to
`M`. -/
private theorem b3_fsIter_sc_mp_dense_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {book α F : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hFN : F ∈ fsNicePreorders M) :
    let Pα := fsIterPoset M book hBookM hBookFunc α hα
    ZFSet.sep (fun r => ∃ h ∈ fsNicePreorders M,
      (∀ ξ ∈ aleph1In M, ∀ q ∈ Pα.P, Pα.Le q r →
        ∃ s ∈ Pα.P, Pα.Le s q ∧ ∃ n ∈ ZFSet.omega, FSNameMem Pα.P Pα.le h s ξ n) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M (aleph1In M), ∀ q ∈ Pα.P, Pα.Le q r →
        (∀ ξ ∈ A, FSNameMem Pα.P Pα.le h q ξ n) →
        ∃ s ∈ Pα.P, Pα.Le s q ∧ ∃ ζ ∈ aleph1In M, ∀ ξ ∈ A, FSNameMem Pα.P Pα.le F s ζ ξ))
      Pα.P ∈ M := by
  let Pα := fsIterPoset M book hBookM hBookFunc α hα
  let P₂ := fsDomain M (aleph2In M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hαM : α ∈ M := (ZFSet.mem_insert_iff.mp hα).elim (· ▸ h2M) (TransitiveModel.trans h2M)
  have hαSub : α ⊆ aleph2In M :=
    (ZFSet.mem_insert_iff.mp hα).elim (· ▸ fun _ h => h) (isOrdinal_aleph2In.isTransitive _)
  have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ P₂ ∧ dom x ⊆ α :=
    fun _ => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  have hMemIff : ∀ (h : ZFSet.{u}) (hN : h ∈ fsNicePreorders M) p ξ η,
      ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem Pα.P Pα.le h p ξ η ↔
        ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ s ∈ P₂, dom s ⊆ α ∧ ZFSet.pair s q ∈ Pα.le ∧
            ∃ S ∈ ran h, ZFSet.pair (ZFSet.pair ξ η) S ∈ h ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ α ∧ ZFSet.pair s t ∈ Pα.le) := by
    intro h hN p ξ η hξ hη
    have hFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hN).2
    have hApp := pair_apply_mem (isFunction_of_isFunc hFn)
      ((dom_eq_of_isFunc hFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun s =>
      ⟨fun ⟨⟨hsP, hsD⟩, hsq, t, ht, ⟨htP, htD⟩, hst⟩ =>
        ⟨hsP, hsD, hsq, apply h (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, htP, htD,
          hst⟩,
       fun ⟨hsP, hsD, hsq, S, _, hS, t, ht, htP, htD, hst⟩ =>
        ⟨⟨hsP, hsD⟩, hsq, t, ((isFunction_of_isFunc hFn).2 _ S _ hS hApp) ▸ ht, ⟨htP, htD⟩, hst⟩⟩
  let shCov : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 0 | _ => 10
  let shHyp : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 10
  let shCon : ℕ → ℕ | 0 => 8 | 1 => 9 | 2 => 10 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 12
  -- env: 0=r, 1=α, 2=leα, 3=F, 4=ω₁, 5=P₂, 6=Nice, 7=ω, 8=Fin(ω₁)
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 6
      ((PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 3 5).imp
        (PureDelta0.bex 8 ((hDomSub 0 5).and ((PureDelta0.pair_mem 0 1 6).and
          (PureDelta0.bex 11 (pureDelta0_fsNameMem.reindex shCov))))))))).and
       (PureDelta0.ball 8 (PureDelta0.ball 10 (PureDelta0.ball 8 ((hDomSub 0 5).imp
         ((PureDelta0.pair_mem 0 4 6).imp
           ((PureDelta0.ball 1 (pureDelta0_fsNameMem.reindex shHyp)).imp
             (PureDelta0.bex 9 ((hDomSub 0 6).and ((PureDelta0.pair_mem 0 1 7).and
               (PureDelta0.bex 9 (PureDelta0.ball 3
                 (pureDelta0_fsNameMem.reindex shCon)))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [α, Pα.le, F, aleph1In M, P₂, fsNicePreorders M, ZFSet.omega,
     b3FinSubsetsIn M (aleph1In M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans fsNicePreorders_mem hFN
      · exact h1M
      · exact hP2M
      · exact fsNicePreorders_mem
      · exact hW
      · exact b3FinSubsetsIn_mem h1M)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun r _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      ForcingPoset.Le]
    refine exists_congr fun h => and_congr_right fun hhN => and_congr
      (forall_congr' fun ξ => imp_congr_right fun hξ => forall_congr' fun q => by
        rw [hDomIff, and_imp]
        exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          exists_congr fun s => by
            rw [hDomIff]
            exact ⟨fun ⟨hsP, hsD, hsq, n, hnW, hm⟩ => ⟨⟨hsP, hsD⟩, hsq, n, hnW,
                (hMemIff h hhN s ξ n hξ (omega_subset_aleph1In hnW)).mpr hm⟩,
              fun ⟨⟨hsP, hsD⟩, hsq, n, hnW, hm⟩ => ⟨hsP, hsD, hsq, n, hnW,
                (hMemIff h hhN s ξ n hξ (omega_subset_aleph1In hnW)).mp hm⟩⟩)
      (forall_congr' fun n => imp_congr_right fun hnW =>
        forall_congr' fun A => imp_congr_right fun hA =>
        have hASub := ((mem_b3FinSubsetsIn h1M).mp hA).2.1
        forall_congr' fun q => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            imp_congr (forall_congr' fun ξ => imp_congr_right fun hξA =>
                (hMemIff h hhN q ξ n (hASub hξA) (omega_subset_aleph1In hnW)).symm)
              (exists_congr fun s => by
                rw [hDomIff]
                exact ⟨fun ⟨hsP, hsD, hsq, ζ, hζ1, hm⟩ => ⟨⟨hsP, hsD⟩, hsq, ζ, hζ1, fun ξ hξA =>
                    (hMemIff F hFN s ζ ξ hζ1 (hASub hξA)).mpr (hm ξ hξA)⟩,
                  fun ⟨⟨hsP, hsD⟩, hsq, ζ, hζ1, hm⟩ => ⟨hsP, hsD, hsq, ζ, hζ1, fun ξ hξA =>
                    (hMemIff F hFN s ζ ξ hζ1 (hASub hξA)).mp (hm ξ hξA)⟩⟩))) Pα.P_mem

/-- Helper for `b3_fsIter_isSigmaCentred_mp`: build the countable cover `𝒞` from `c ⊆ ω₁ × ω`. -/
private theorem b3_fsIter_sc_mp_build_cov {MG : Set ZFSet.{u}} [TransitiveModel MG]
    {ω₁ c : ZFSet.{u}} (h1MG : ω₁ ∈ MG) (hcMG : c ∈ MG) :
    ∃ 𝒞 ∈ MG, IsCountableIn MG 𝒞 ∧
      (∀ C ∈ 𝒞, C ⊆ ω₁ ∧ ∃ n ∈ ZFSet.omega, ∀ ξ, ξ ∈ C ↔ ξ ∈ ω₁ ∧ ZFSet.pair ξ n ∈ c) ∧
      ∀ n ∈ ZFSet.omega, ∃ C ∈ 𝒞, ∀ ξ, ξ ∈ C ↔ ξ ∈ ω₁ ∧ ZFSet.pair ξ n ∈ c := by
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hStepC : ∀ n ∈ ZFSet.omega,
      ZFSet.sep (fun ξ => ZFSet.pair ξ n ∈ c) (ω₁) ∈ MG := fun n hnW => by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := MG) [n, c] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact TransitiveModel.trans hW hnW
      · exact hcMG)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (h1MG)
  -- Cleanest way to build `𝒞 ∈ MG` and surjection `ω → 𝒞`: separate inside `𝒫^{MG}(ω₁^M)`!
  let PW1 := TransitiveModel.powersetIn MG (ω₁)
  have hPW1MG : PW1 ∈ MG := TransitiveModel.powersetIn_mem (h1MG)
  let gC := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ C ∈ PW1, z = ZFSet.pair n C ∧
      (∀ ξ ∈ C, ZFSet.pair ξ n ∈ c) ∧ ∀ ξ ∈ ω₁, ZFSet.pair ξ n ∈ c → ξ ∈ C)
    (ZFSet.prod ZFSet.omega PW1)
  have hgCMG : gC ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ C ∈ ρ 2, ρ 0 = ZFSet.pair n C ∧
          (∀ ξ ∈ C, ZFSet.pair ξ n ∈ ρ 3) ∧ ∀ ξ ∈ ρ 4, ZFSet.pair ξ n ∈ ρ 3 → ξ ∈ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6)).and
         (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 2 6).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega, PW1, c, ω₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact hPW1MG
      · exact hcMG
      · exact h1MG)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (hW) hPW1MG)
  let 𝒞 := ran gC
  have h𝒞MG : 𝒞 ∈ MG := ran_mem hgCMG
  have hgCFunc : ZFSet.IsFunc ZFSet.omega 𝒞 gC :=
    ⟨fun z hz => by
      obtain ⟨n, hn, C, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩,
     fun n hnW => by
      let Cn := ZFSet.sep (fun ξ => ZFSet.pair ξ n ∈ c) (ω₁)
      have hCnIn : Cn ∈ PW1 := (TransitiveModel.mem_powersetIn (h1MG)).mpr
        ⟨hStepC n hnW, ZFSet.sep_subset⟩
      refine ⟨Cn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hCnIn⟩, n, hnW, Cn, hCnIn, rfl,
        fun ξ hξ => (ZFSet.mem_sep.mp hξ).2, fun ξ hξ h => ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩,
        fun C' hC' => ?_⟩
      obtain ⟨_, _, _, _, hC'In, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hC'Sub := ((TransitiveModel.mem_powersetIn (h1MG)).mp hC'In).2
      exact ZFSet.ext fun ξ => ⟨fun h => ZFSet.mem_sep.mpr ⟨hC'Sub h, h1 ξ h⟩,
        fun h => let ⟨a, b⟩ := ZFSet.mem_sep.mp h; h2 ξ a b⟩⟩
  have h𝒞Cnt : IsCountableIn MG 𝒞 :=
    hasInjectionIn_of_hasSurjectionIn h𝒞MG (hW)
      ⟨gC, hgCMG, hgCFunc, fun C hC => let ⟨n, hnC⟩ := mem_ran.mp hC
        ⟨n, (ZFSet.pair_mem_prod.mp (hgCFunc.1 hnC)).1, hnC⟩⟩
  refine ⟨𝒞, h𝒞MG, h𝒞Cnt, fun C hC => ?_, fun n hnW => ?_⟩
  · obtain ⟨n, hnC⟩ := mem_ran.mp hC
    obtain ⟨_, _, hnW, _, hCPW, hp, h1, h2⟩ := ZFSet.mem_sep.mp hnC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hCSub := ((TransitiveModel.mem_powersetIn h1MG).mp hCPW).2
    exact ⟨hCSub, n, hnW, fun ξ => ⟨fun h => ⟨hCSub h, h1 ξ h⟩, fun ⟨hξ, hξn⟩ => h2 ξ hξ hξn⟩⟩
  · obtain ⟨C, hnC, _⟩ := hgCFunc.2 n hnW
    obtain ⟨_, _, _, _, hCPW, hp, h1, h2⟩ := ZFSet.mem_sep.mp hnC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hCSub := ((TransitiveModel.mem_powersetIn h1MG).mp hCPW).2
    exact ⟨C, mem_ran.mpr ⟨n, hnC⟩,
      fun ξ => ⟨fun h => ⟨hCSub h, h1 ξ h⟩, fun ⟨hξ, hξn⟩ => h2 ξ hξ hξn⟩⟩

/-- Forward direction of `b3_fsIter_isSigmaCentred_iff`: `b3FSIsSigmaCentred` implies
`fsStagePoset` is `σ`-centred in every `M[G_α]`. -/
private theorem b3_fsIter_isSigmaCentred_mp (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F)
    (hSC : b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G) :
    IsSigmaCentredIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier
      (fsStagePoset M hBookM hBookFunc hα hFN hPre hG) := by
  have : TransitiveModel M.carrier := M.model
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  let P₂ := fsDomain M.carrier (aleph2In M.carrier)
  let MG := (M.extend Pα hG).carrier
  have : TransitiveModel MG := (M.extend Pα hG).model
  have : TransitiveModel (genericExtension M.carrier Pα.P G) := (M.extend Pα hG).model
  have hSub := subset_genericExtension Pα hG.one_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hP2M : P₂ ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact h2M
    · exact TransitiveModel.trans h2M h
  have hαSub : α ⊆ aleph2In M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ hx => hx
    · exact isOrdinal_aleph2In.isTransitive _ h
  have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ P₂ ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  have hMemIff : ∀ (h : ZFSet.{u}) (hN : h ∈ fsNicePreorders M.carrier) p ξ η,
      ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem Pα.P Pα.le h p ξ η ↔
        ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran h, ZFSet.pair (ZFSet.pair ξ η) S ∈ h ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro h hN p ξ η hξ hη
    have hFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hN).2
    have hApp := pair_apply_mem (isFunction_of_isFunc hFn)
      ((dom_eq_of_isFunc hFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply h (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, htP, htD,
          hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFn).2 _ S _ hS hApp) ▸ ht, ⟨htP, htD⟩, hrt⟩⟩
  -- Step 1: pick `r ∈ G` with a colouring name `h ∈ fsNicePreorders M`!
  let D := ZFSet.sep (fun r => ∃ h ∈ fsNicePreorders M.carrier,
      (∀ ξ ∈ aleph1In M.carrier, ∀ q ∈ Pα.P, Pα.Le q r →
        ∃ s ∈ Pα.P, Pα.Le s q ∧ ∃ n ∈ ZFSet.omega, FSNameMem Pα.P Pα.le h s ξ n) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
        ∀ q ∈ Pα.P, Pα.Le q r → (∀ ξ ∈ A, FSNameMem Pα.P Pα.le h q ξ n) →
          ∃ s ∈ Pα.P, Pα.Le s q ∧ ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
            FSNameMem Pα.P Pα.le F s ζ ξ)) Pα.P
  have hDM : D ∈ M.carrier := b3_fsIter_sc_mp_dense_mem hBookM hBookFunc hα hFN
  have hDDense : Pα.IsDense D := fun p hp => by
    obtain ⟨r, hrP, hrp, h, hhN, hCov, hCen⟩ := hSC p hp
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, h, hhN, hCov, hCen⟩, hrp⟩
  obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨_, h, hhN, hCov, hCen⟩ := ZFSet.mem_sep.mp hrD
  have hGSetMG : genericSet Pα G ∈ MG := genericSet_mem_genericExtension Pα hG.toIsFilter
  -- Step 2: evaluate `c := fsEvalRel M h (genericSet Pα G)` and form `𝒞 := { C_n | n ∈ ω }` in
  -- `MG`!
  let c := fsEvalRel M.carrier h (genericSet Pα G)
  have hcMG : c ∈ MG := fsEvalRel_mem_ext hSub hhN hGSetMG
  obtain ⟨𝒞, h𝒞MG, h𝒞Cnt, h𝒞Spec, h𝒞All⟩ := b3_fsIter_sc_mp_build_cov (hSub h1M) hcMG
  refine ⟨𝒞, h𝒞MG, h𝒞Cnt, fun C hC => ?_, fun ξ hξ1 => ?_⟩
  · obtain ⟨hCSub, n, hnW, hCMem⟩ := h𝒞Spec C hC
    refine ⟨hCSub, fun A hAMG hAC hAFin => ?_⟩
    have hAGround : A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier) :=
      b3_finSubset_mem_ground (M := M.carrier) (N := MG) h1M hAMG (fun ξ hξ => hCSub (hAC hξ)) hAFin
    have hq₀Ex : ∃ q₀ ∈ G, Pα.Le q₀ r ∧ ∀ ξ ∈ A, FSNameMem Pα.P Pα.le h q₀ ξ n := by
      have hEach : ∀ ξ ∈ A, ∃ q ∈ G, FSNameMem Pα.P Pα.le h q ξ n := fun ξ hξA =>
        (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hhN (hG.subset hrG) (hCSub (hAC hξA))
          (omega_subset_aleph1In hnW)) |> fun _ => by
          obtain ⟨_, _, t, ht, htG⟩ := mem_fsEvalRel.mp ((hCMem ξ).mp (hAC hξA)).2
          have htG' : t ∈ G := (mem_genericSet hG.subset).mp htG
          exact ⟨t, htG', fun u hu hut => ⟨u, hu, Pα.le_refl u hu, t, ht, hG.subset htG', hut⟩⟩
      obtain ⟨q₀, hq₀G, hq₀r,
        hq₀A⟩ := b3_filter_finite_lower_bound Pα hG.toIsFilter h1M hAGround hrG
        (P := fun ξ t => FSNameMem Pα.P Pα.le h t ξ n) hEach
      exact ⟨q₀, hq₀G, hq₀r, fun ξ hξA => by
        obtain ⟨t, _, htMem, hq₀t⟩ := hq₀A ξ hξA
        exact fsNameMem_of_le Pα.le_trans hq₀t htMem⟩
    obtain ⟨q₀, hq₀G, hq₀r, hq₀Mem⟩ := hq₀Ex
    let EA := ZFSet.sep (fun s => ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
      FSNameMem Pα.P Pα.le F s ζ ξ) Pα.P
    have hEAM : EA ∈ M.carrier := by
      have hRaw : PureDelta0 _ := PureDelta0.bex 4 (PureDelta0.ball 7
        (pureDelta0_fsNameMem.reindex
          (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 7)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [α, Pα.le, F, aleph1In M.carrier, P₂, A] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hαM
          · exact Pα.le_mem
          · exact TransitiveModel.trans fsNicePreorders_mem hFN
          · exact h1M
          · exact hP2M
          · exact ((mem_b3FinSubsetsIn h1M).mp hAGround).1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        exact exists_congr fun ζ => and_congr_right fun hζ1 => forall_congr' fun ξ =>
          imp_congr_right fun hξA => (hMemIff F hFN (ρ 0) ζ ξ hζ1 (hCSub (hAC hξA))).symm) Pα.P_mem
    have hEADense : Pα.IsDenseBelow q₀ EA := fun q hq hqq₀ => by
      obtain ⟨s, hsP, hsq, ζ, hζ1, hζLe⟩ := hCen n hnW A hAGround q hq (Pα.le_trans hqq₀ hq₀r)
        (fun ξ hξA => fsNameMem_of_le Pα.le_trans hqq₀ (hq₀Mem ξ hξA))
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, ζ, hζ1, hζLe⟩, hsq⟩
    obtain ⟨s, hsG, hsEA, _⟩ := hG.meets_denseBelow hq₀G hEAM hEADense
    obtain ⟨_, ζ, hζ1, hζLe⟩ := ZFSet.mem_sep.mp hsEA
    refine ⟨ζ, hζ1, fun ξ hξA => ?_⟩
    exact (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN (hG.subset hsG) hζ1
      (hCSub (hAC hξA))).mp (hζLe ξ hξA) G hG hsG
  · let Dξ := ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega, FSNameMem Pα.P Pα.le h s ξ n) Pα.P
    have hDξM : Dξ ∈ M.carrier := by
      have hRaw : PureDelta0 _ := PureDelta0.bex 6 (pureDelta0_fsNameMem.reindex
        (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 5 | 5 => 0 | _ => 6))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [α, Pα.le, h, ξ, P₂, ZFSet.omega] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hαM
          · exact Pα.le_mem
          · exact TransitiveModel.trans fsNicePreorders_mem hhN
          · exact TransitiveModel.trans h1M hξ1
          · exact hP2M
          · exact hW)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        exact exists_congr fun n => and_congr_right fun hnW =>
          (hMemIff h hhN (ρ 0) ξ n hξ1 (omega_subset_aleph1In hnW)).symm) Pα.P_mem
    have hDξDense : Pα.IsDenseBelow r Dξ := fun q hq hqr => by
      obtain ⟨s, hsP, hsq, n, hnW, hm⟩ := hCov ξ hξ1 q hq hqr
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, n, hnW, hm⟩, hsq⟩
    obtain ⟨s, hsG, hsDξ, _⟩ := hG.meets_denseBelow hrG hDξM hDξDense
    obtain ⟨_, n, hnW, hm⟩ := ZFSet.mem_sep.mp hsDξ
    have hξnc : ZFSet.pair ξ n ∈ c :=
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hhN (hG.subset hsG) hξ1
        (omega_subset_aleph1In hnW)).mp hm G hG hsG
    obtain ⟨C, hC𝒞, hCMem⟩ := h𝒞All n hnW
    exact ⟨C, hC𝒞, (hCMem ξ).mpr ⟨hξ1, hξnc⟩⟩

/-- Helper for `b3_fsIter_isSigmaCentred_mpr`: `PureDelta0` formula for a `σ`-centred colouring `h`
of `F`. -/
private theorem b3_fsIter_sc_mpr_formula (M : CTM.{u}) {book α F h : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier) (hhN : h ∈ fsNicePreorders M.carrier) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
    ∃ φSC : ZFFormula, ∃ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) ∧ (∀ i, IsName Pα.P (ρ i)) ∧
      ∀ (H : Set ZFSet.{u}) (hH : IsGeneric Pα H),
        Realize (M.extend Pα hH).carrier φSC (val H ∘ ρ) ↔
          (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega,
            ZFSet.pair ξ n ∈ fsEvalRel M.carrier h (genericSet Pα H)) ∧
          (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
            (∀ ξ ∈ A, ZFSet.pair ξ n ∈ fsEvalRel M.carrier h (genericSet Pα H)) →
            ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
              ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet Pα H)) := by
  have : TransitiveModel M.carrier := M.model
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  let P₂ := fsDomain M.carrier (aleph2In M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hP2M : P₂ ∈ M.carrier := fsDomain_mem h2M
  have hhM : h ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hhN
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun hm => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, hm, rfl, rfl⟩⟩
  have hRawSC : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ ξ ∈ ρ 1, ∃ n ∈ ρ 2, ∃ S ∈ ran (ρ 4), ZFSet.pair (ZFSet.pair ξ n) S ∈ ρ 4 ∧
        ∃ t ∈ S, t ∈ ρ 0) ∧
      (∀ n ∈ ρ 2, ∀ A ∈ ρ 3,
        (∀ ξ ∈ A, ∃ S ∈ ran (ρ 4), ZFSet.pair (ZFSet.pair ξ n) S ∈ ρ 4 ∧ ∃ t ∈ S, t ∈ ρ 0) →
        ∃ ζ ∈ ρ 1, ∀ ξ ∈ A, ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 5 ∧
          ∃ t ∈ S, t ∈ ρ 0)) :=
    (PureDelta0.ball 1 (PureDelta0.bex 3 (PureDelta0.bex_ran 6
      ((hPairMem 2 1 0 7).and (PureDelta0.bex 0 (PureDelta0.mem 0 4)))))).and
    (PureDelta0.ball 2 (PureDelta0.ball 4
      ((PureDelta0.ball 0 (PureDelta0.bex_ran 7
        ((hPairMem 1 3 0 8).and (PureDelta0.bex 0 (PureDelta0.mem 0 5))))).imp
       (PureDelta0.bex 3 (PureDelta0.ball 1 (PureDelta0.bex_ran 9
         ((hPairMem 2 1 0 10).and (PureDelta0.bex 0 (PureDelta0.mem 0 6)))))))))
  obtain ⟨φSC, _, hRealSC⟩ := hRawSC.exists_formula
  let ρ : ℕ → ZFSet.{u} := envCons (gDot Pα.P Pα.one)
    (envCons (check Pα.one (aleph1In M.carrier))
    (envCons (check Pα.one ZFSet.omega)
    (envCons (check Pα.one (b3FinSubsetsIn M.carrier (aleph1In M.carrier)))
    (envCons (check Pα.one h) (envCons (check Pα.one F) (fun _ => ∅))))))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => gDot_mem Pα | 1 => check_mem Pα.one_mem h1M | 2 => check_mem Pα.one_mem hW
    | 3 => check_mem Pα.one_mem (b3FinSubsetsIn_mem h1M)
    | 4 => check_mem Pα.one_mem hhM | 5 => check_mem Pα.one_mem hFM
    | _ + 6 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName Pα.P (ρ i) := fun
    | 0 => isName_gDot Pα.one_mem_P | 1 => isName_check Pα.one_mem_P _
    | 2 => isName_check Pα.one_mem_P _ | 3 => isName_check Pα.one_mem_P _
    | 4 => isName_check Pα.one_mem_P _ | 5 => isName_check Pα.one_mem_P _
    | _ + 6 => isName_empty Pα.P
  have hRealH : ∀ (H : Set ZFSet.{u}) (hH : IsGeneric Pα H),
      Realize (M.extend Pα hH).carrier φSC (val H ∘ ρ) ↔
        (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega,
          ZFSet.pair ξ n ∈ fsEvalRel M.carrier h (genericSet Pα H)) ∧
        (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
          (∀ ξ ∈ A, ZFSet.pair ξ n ∈ fsEvalRel M.carrier h (genericSet Pα H)) →
          ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
            ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet Pα H)) := by
    intro H hH
    have hValMem : ∀ i, (val H ∘ ρ) i ∈ (M.extend Pα hH).carrier := fun i => ⟨ρ i, hρM i, hρN i,
      rfl⟩
    rw [hRealSC (M.extend Pα hH).carrier (M.extend Pα hH).model.trans _ hValMem]
    simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, val_gDot hH.toIsFilter,
      val_check hH.one_mem]
    have hEvH : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M.carrier) (x y : ZFSet.{u}),
        x ∈ aleph1In M.carrier → y ∈ aleph1In M.carrier →
        ((∃ S ∈ ran K, ZFSet.pair (ZFSet.pair x y) S ∈ K ∧ ∃ t ∈ S, t ∈ genericSet Pα H) ↔
          ZFSet.pair x y ∈ fsEvalRel M.carrier K (genericSet Pα H)) := by
      intro K hKN x y hx hy
      have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
        (cntSubsetsIn_mem hP2M)).mp hKN).2
      have hKApp := pair_apply_mem (isFunction_of_isFunc hKFn)
        ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)
      rw [mem_fsEvalRel]
      exact ⟨fun ⟨S, _, hS, t, ht, htG⟩ => ⟨hx, hy, t,
          ((isFunction_of_isFunc hKFn).2 _ S _ hS hKApp) ▸ ht, htG⟩,
        fun ⟨_, _, t, ht, htG⟩ => ⟨apply K (ZFSet.pair x y), mem_ran.mpr ⟨_, hKApp⟩, hKApp,
          t, ht, htG⟩⟩
    refine and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
        exists_congr fun n => and_congr_right fun hnW =>
          hEvH h hhN ξ n hξ (omega_subset_aleph1In hnW))
      (forall_congr' fun n => imp_congr_right fun hnW =>
        forall_congr' fun A => imp_congr_right fun hA =>
        have hASub := ((mem_b3FinSubsetsIn h1M).mp hA).2.1
        imp_congr (forall_congr' fun ξ => imp_congr_right fun hξA =>
            hEvH h hhN ξ n (hASub hξA) (omega_subset_aleph1In hnW))
          (exists_congr fun ζ => and_congr_right fun hζ1 =>
            forall_congr' fun ξ => imp_congr_right fun hξA =>
              hEvH F hFN ζ ξ hζ1 (hASub hξA)))
  exact ⟨φSC, ρ, hρM, hρN, hRealH⟩

/-- Reverse direction of `b3_fsIter_isSigmaCentred_iff`: if `fsStagePoset` is `σ`-centred in every
`M[G_α]`, then `b3FSIsSigmaCentred M α (fsIterLe book α) F`. -/
theorem b3_fsIter_isSigmaCentred_mpr (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F)
    (hAll : ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G),
      IsSigmaCentredIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier
        (fsStagePoset M hBookM hBookFunc hα hFN hPre hG)) :
    b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F := by
  have : TransitiveModel M.carrier := M.model
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  let P₂ := fsDomain M.carrier (aleph2In M.carrier)
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hα
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hP2M : P₂ ∈ M.carrier := fsDomain_mem h2M
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact h2M
    · exact TransitiveModel.trans h2M h
  have hαSub : α ⊆ aleph2In M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ hx => hx
    · exact isOrdinal_aleph2In.isTransitive _ h
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  intro p hp
  obtain ⟨G, hG, hpG⟩ := exists_generic M Pα hp
  let MG := (M.extend Pα hG).carrier
  have : TransitiveModel MG := (M.extend Pα hG).model
  have hSub := subset_genericExtension Pα hG.one_mem
  obtain ⟨𝒞, h𝒞M, ⟨e𝒞, he𝒞M, he𝒞Inj⟩, hCentred, hCov⟩ := hAll G hG
  -- Extract a colouring `c ⊆ ω₁^M × ω ⊆ ω₁^M × ω₁^M` in `MG`!
  let c := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, z = ZFSet.pair ξ n ∧
      (∃ C ∈ 𝒞, ZFSet.pair C n ∈ e𝒞 ∧ ξ ∈ C) ∧
      ∀ m ∈ n, ∀ C ∈ 𝒞, ZFSet.pair C m ∈ e𝒞 → ξ ∉ C)
    (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hcMG : c ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair ξ n ∧
          (∃ C ∈ ρ 3, ZFSet.pair C n ∈ ρ 4 ∧ ξ ∈ C) ∧
          ∀ m ∈ n, ∀ C ∈ ρ 3, ZFSet.pair C m ∈ ρ 4 → ξ ∉ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.mem 2 0))).and
         (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 1 8).imp
           (PureDelta0.mem 3 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, ZFSet.omega, 𝒞, e𝒞] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hSub h1M
      · exact hSub hW
      · exact h𝒞M
      · exact he𝒞M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (hSub h1M) (hSub h1M))
  obtain ⟨τc, hτcM, hτcName, hcEq⟩ := hcMG
  obtain ⟨h, hhFuns, _, hhIff⟩ := ccc_nice_antichain_map M Pα
    (TransitiveModel.prod_mem h1M h1M) hτcM hτcName
  obtain ⟨hhM, hhFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (antichainsIn_mem Pα)).mp hhFuns
  have hhN : h ∈ fsNicePreorders M.carrier := by
    refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mpr ⟨hhM, fun pr hpr => ?_, hhFunc.2⟩
    obtain ⟨z, hz, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hhFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn Pα).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM h2M hαSub (hSA.1 ht), hCCCα S hSM hSA⟩⟩
  have hcEval : fsEvalRel M.carrier h (genericSet Pα G) = c := by
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    exact ⟨fun ⟨hz, t, ht, htG⟩ => hcEq ▸ (hhIff z hz G hG).mpr
        ⟨t, ht, (mem_genericSet hG.subset).mp htG⟩,
      fun hzc => let hz := ZFSet.sep_subset hzc
        let ⟨t, ht, htG⟩ := (hhIff z hz G hG).mp (hcEq.symm ▸ hzc)
        ⟨hz, t, ht, (mem_genericSet hG.subset).mpr htG⟩⟩
  -- Build a `PureDelta0` formula asserting `h` is a `σ`-centred colouring of `F` over `gDot`!
  -- env: 0=GSet, 1=ω₁, 2=ω, 3=Fin(ω₁), 4=h, 5=F
  obtain ⟨φSC, ρ, hρM, hρN, hRealH⟩ := b3_fsIter_sc_mpr_formula M hBookM hBookFunc hα hFN hhN
  -- Verify `Realize MG φSC (val G ∘ ρ)`!
  have hRealG : Realize MG φSC (val G ∘ ρ) := (hRealH G hG).mpr ⟨fun ξ hξ1 => by
    rw [hcEval]
    obtain ⟨C₀, hC₀𝒞, hξC₀⟩ := hCov ξ hξ1
    obtain ⟨n₀, hC₀n₀, _⟩ := he𝒞Inj.1.2 C₀ hC₀𝒞
    have hn₀W := (ZFSet.pair_mem_prod.mp (he𝒞Inj.1.1 hC₀n₀)).2
    let S : Set Ordinal.{u} :=
      { rk | ∃ n ∈ ZFSet.omega, rk = n.rank ∧ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e𝒞 ∧ ξ ∈ C }
    obtain ⟨n, hnW, hnrk, C, hC𝒞, hCn, hξC⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨n₀.rank, n₀, hn₀W, rfl, C₀, hC₀𝒞, hC₀n₀, hξC₀⟩
    refine ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, omega_subset_aleph1In hnW⟩,
      ξ, hξ1, n, hnW, rfl, ⟨C, hC𝒞, hCn, hξC⟩, fun m hm C' hC' hC'm hξC' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨m, isOrdinal_omega.isTransitive _ hnW hm, rfl, C', hC', hC'm, hξC'⟩
          (hnrk ▸ ZFSet.rank_lt_of_mem hm)⟩⟩,
    fun n hnW A hAGround hAIn => by
      rw [hcEval] at hAIn
      obtain ⟨hAM, hASub, hAFinM⟩ := (mem_b3FinSubsetsIn h1M).mp hAGround
      by_cases hEmpty : A = ∅
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun ξ hξ =>
          (ZFSet.notMem_empty _ (hEmpty ▸ hξ)).elim⟩
      · obtain ⟨ξ₀, hξ₀A⟩ : ∃ ξ₀, ξ₀ ∈ A := by
          by_contra hNo; push Not at hNo
          exact hEmpty (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim,
            fun h => (ZFSet.notMem_empty _ h).elim⟩)
        obtain ⟨_, _, _, _, _, hp0, ⟨C, hC𝒞, hCn, _⟩, _⟩ := ZFSet.mem_sep.mp (hAIn ξ₀ hξ₀A)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp0
        have hAC : A ⊆ C := fun ξ hξA => by
          obtain ⟨_, _, _, _, _, hp', ⟨C', hC'𝒞, hC'n, hξC'⟩, _⟩ := ZFSet.mem_sep.mp (hAIn ξ hξA)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          exact he𝒞Inj.2 C' hC'𝒞 C hC𝒞 n hnW hC'n hCn ▸ hξC'
        have hAFinMG : IsFiniteIn MG A := by
          obtain ⟨k, f, hfM, hfBij⟩ := hAFinM
          exact ⟨k, f, hSub hfM, hfBij⟩
        exact (hCentred C hC𝒞).2 A (hSub hAM) hAC hAFinMG⟩
  obtain ⟨r₀, hr₀G, hr₀F⟩ := (truth_lemma hG φSC hρM hρN).mp hRealG
  obtain ⟨r, hrG, hrp, hrr₀⟩ := hG.directed hpG hr₀G
  refine ⟨r, hG.subset hrG, hrp, h, hhN, fun ξ hξ1 q hq hqr => ?_,
    fun n hnW A hAGround q hq hqr hA => ?_⟩
  · obtain ⟨H, hH, hqH⟩ := exists_generic M Pα hq
    have hr₀H := hH.upward hqH (hG.subset hr₀G) (Pα.le_trans hqr hrr₀)
    obtain ⟨n, hnW, hξn⟩ := ((hRealH H hH).mp ((truth_lemma hH φSC hρM hρN).mpr ⟨r₀, hr₀H,
      hr₀F⟩)).1 ξ hξ1
    obtain ⟨_, _, t, hth, htH⟩ := mem_fsEvalRel.mp hξn
    obtain ⟨s, hsH, hsq, hst⟩ := hH.directed hqH ((mem_genericSet hH.subset).mp htH)
    refine ⟨s, hH.subset hsH, hsq, n, hnW, fun w hw hws =>
      ⟨w, hw, Pα.le_refl w hw, t, hth, hH.subset ((mem_genericSet hH.subset).mp htH),
        Pα.le_trans hws hst⟩⟩
  · obtain ⟨H, hH, hqH⟩ := exists_generic M Pα hq
    have hr₀H := hH.upward hqH (hG.subset hr₀G) (Pα.le_trans hqr hrr₀)
    have hASub := ((mem_b3FinSubsetsIn h1M).mp hAGround).2.1
    have hAInH : ∀ ξ ∈ A, ZFSet.pair ξ n ∈ fsEvalRel M.carrier h (genericSet Pα H) := fun ξ hξA =>
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hhN hq (hASub hξA)
        (omega_subset_aleph1In hnW)).mp (hA ξ hξA) H hH hqH
    obtain ⟨ζ, hζ1, hζLe⟩ := ((hRealH H hH).mp
      ((truth_lemma hH φSC hρM hρN).mpr ⟨r₀, hr₀H, hr₀F⟩)).2 n hnW A hAGround hAInH
    have hEach : ∀ ξ ∈ A, ∃ t ∈ H, t ∈ apply F (ZFSet.pair ζ ξ) := fun ξ hξA => by
      obtain ⟨_, _, t, htF, htH⟩ := mem_fsEvalRel.mp (hζLe ξ hξA)
      exact ⟨t, (mem_genericSet hH.subset).mp htH, htF⟩
    obtain ⟨s, hsH, hsq, hsEach⟩ := b3_filter_finite_lower_bound Pα hH.toIsFilter h1M
      hAGround hqH hEach
    refine ⟨s, hH.subset hsH, hsq, ζ, hζ1, fun ξ hξA w hw hws => ?_⟩
    obtain ⟨t, htH, htF, hst⟩ := hsEach ξ hξA
    exact ⟨w, hw, Pα.le_refl w hw, t, htF, hH.subset htH, Pα.le_trans hws hst⟩

/-- Equivalence: `b3FSIsSigmaCentred` holds iff `fsStagePoset` is `σ`-centred in every `M[G_α]`. -/
theorem b3_fsIter_isSigmaCentred_iff (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F) :
    b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F ↔
      ∀ (G : Set ZFSet.{u})
        (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G),
        IsSigmaCentredIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier
          (fsStagePoset M hBookM hBookFunc hα hFN hPre hG) :=
  ⟨fun hSC _ hG => b3_fsIter_isSigmaCentred_mp M hBookM hBookFunc hα hFN hPre hSC hG,
   fun hAll => b3_fsIter_isSigmaCentred_mpr M hBookM hBookFunc hα hFN hPre hAll⟩

/-- Helper predicate for `b3_exists_dynamic_fsBook`: one-step FS order relation. -/
private def b3DynamicLeStepPred (M : Set ZFSet.{u}) [TransitiveModel M]
    (α r pr : ZFSet.{u}) : Prop :=
  let P₂ := fsDomain M (aleph2In M)
  ∃ p q, pr = ZFSet.pair p q ∧ dom p ⊆ α ∧ dom q ⊆ α ∧
    (∀ β ∈ dom q, β ∈ dom p) ∧
    ∀ β ∈ dom q, ∀ pairβ ∈ ran r, ZFSet.pair β pairβ ∈ r →
      ∀ leβ Fβ, pairβ = ZFSet.pair leβ Fβ →
        ∀ p' ∈ P₂,
          ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
           (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ p')) →
          (((∀ ξ ∈ aleph1In M, ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ ∅ ∈ leβ →
              ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                  ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
            (∀ ξ ∈ aleph1In M, ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ ∅ ∈ leβ →
              ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ∅) S ∈ Fβ ∧
                  ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
            (∀ p₀ ∈ P₂, dom p₀ ⊆ β → ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ ζ ∈ aleph1In M,
              (∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                  ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                    ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
              (∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                  ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                    ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
              (∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                  ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                    ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
           (∀ g ∈ fsCntFuns M, ∀ p₀ ∈ P₂, dom p₀ ⊆ β →
             ¬ ((∀ γ ∈ aleph1In M, ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                   ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                     ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧
                       ∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                         ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                           ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                             ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
                   ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                     (∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                       ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                         ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                           ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                     (∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                       ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                         ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                           ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                     ∀ r₀ ∈ P₂, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ aleph1In M,
                       ¬ ((∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                 ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                          (∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                 ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
          ∀ ξp ∈ aleph1In M, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ aleph1In M, ZFSet.pair β ξq ∈ q →
            ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
              ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                  ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ

/-- Helper for `b3_exists_dynamic_fsBook`: `PureDelta0` definability of `b3DynamicLeStepPred`. -/
private theorem b3_dynamic_fsBook_leStep_raw (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ φ : ZFFormula,
      ∀ α ∈ M, ∀ r ∈ M, ∀ pr ∈ M,
        Realize M φ (envCons pr (envCons α (envCons r
          (envCons (aleph1In M) (envCons (fsDomain M (aleph2In M))
            (envCons (fsCntFuns M) (envCons ∅ (fun _ => ∅)))))))) ↔
          b3DynamicLeStepPred M α r pr := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hCntM : fsCntFuns M ∈ M := fsCntFuns_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hLeRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ pairβ ∈ ran (ρ 2), ZFSet.pair β pairβ ∈ ρ 2 →
          ∀ leβ Fβ, pairβ = ZFSet.pair leβ Fβ →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 6) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 6) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ p₀ ∈ ρ 4, dom p₀ ⊆ β → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
               (∀ g ∈ ρ 5, ∀ p₀ ∈ ρ 4, dom p₀ ⊆ β →
                 ¬ ((∀ γ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                       ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                         ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                           ∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                                 ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
                       ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         ∀ r₀ ∈ ρ 4, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ ρ 3,
                           ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                              (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) := by
    have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
      PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
    -- At depth inside `bex_pair 0` (p=1, q=0), `ball_dom 0` (β=0, q=1, p=2),
    -- `ball_ran 5` (pairβ=0, β=1, q=2, p=3), `ball_pair 0` (Fβ=0, leβ=1, pairβ=2, β=3, q=4, p=5),
    -- `ball 10` (p'=0, Fβ=1, leβ=2, pairβ=3, β=4, q=5, p=6, pr=7, α=8, r=9, ω₁=10, P₂=11, Cnt=12,
    -- ∅=13)
    have hRestrP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, z ∈ ρ 6 ∧ ∃ γ ∈ ρ 4, ∃ ξ ∈ ρ 10, z = ZFSet.pair γ ξ) ∧
        (∀ z ∈ ρ 6, (∃ γ ∈ ρ 4, ∃ ξ ∈ ρ 10, z = ZFSet.pair γ ξ) → z ∈ ρ 0)) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 7).and
        (PureDelta0.bex 5 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))))).and
      (PureDelta0.ball 6 ((PureDelta0.bex 5 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))).imp
        (PureDelta0.mem 0 1)))
    let shGood : ℕ → ℕ | 0 => 4 | 1 => 2 | 2 => 1 | 3 => 10 | 4 => 11 | 5 => 12 | _ => 13
    let shMem : ℕ → ℕ | 0 => 6 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 13
    exact PureDelta0.bex_pair 0 ((hDomSub 1 3).and ((hDomSub 0 3).and
      ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).and
       (PureDelta0.ball_dom 0 (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
         (PureDelta0.ball_pair 0 (PureDelta0.ball 10 (hRestrP.imp
           ((b3_pureDelta0_fsStageGood.reindex shGood).imp
             (PureDelta0.ball 10 ((PureDelta0.pair_mem 5 0 7).imp
               (PureDelta0.ball 11 ((PureDelta0.pair_mem 6 0 7).imp
                 (pureDelta0_fsNameMem.reindex shMem)))))))))))))))
  obtain ⟨φ, _, hReal⟩ := hLeRaw.exists_formula
  refine ⟨φ, fun α hα r hr pr hpr => ?_⟩
  have hEnv : ∀ i, (envCons pr (envCons α (envCons r
      (envCons (aleph1In M) (envCons P₂ (envCons (fsCntFuns M) (envCons ∅ (fun _ =>
        ∅)))))))) i ∈ M := fun
    | 0 => hpr | 1 => hα | 2 => hr | 3 => h1M | 4 => hP2M | 5 => hCntM | 6 => h0M | _ + 7 => h0M
  rw [hReal M TransitiveModel.trans _ hEnv]
  simp only [envCons_zero, envCons_succ, b3DynamicLeStepPred]
  exact Iff.rfl

/-- Helper for `b3_exists_dynamic_fsBook`: forward direction of
`leStep' γ (f ↾ γ) ⊆ fsIterLe book γ`. -/
private theorem b3_dynamic_fsBook_leEq_fwd {M : Set ZFSet.{u}} [TransitiveModel M]
    {book f γ : ZFSet.{u}} (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hfFn : IsFunction f) (hω2Dom : ∀ α ∈ aleph2In M, α ∈ dom f)
    (hγ2 : γ ∈ aleph2In M)
    (hFAt : ∀ α ∈ aleph2In M,
      apply f α = ZFSet.pair (ZFSet.sep (b3DynamicLeStepPred M α (restrict f α))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)))) (apply book α))
    (ih : ∀ β ∈ γ, β ∈ aleph2In M →
      ZFSet.sep (b3DynamicLeStepPred M β (restrict f β))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M))) = fsIterLe M book β) :
    ∀ pr, pr ∈ ZFSet.sep (b3DynamicLeStepPred M γ (restrict f γ))
      (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M))) →
        pr ∈ fsIterLe M book γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hγM := TransitiveModel.trans h2M hγ2
  have hγSub : γ ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hγ2
  let leStep' (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (b3DynamicLeStepPred M α r) (ZFSet.prod P₂ P₂)
  intro pr hpr
  rw [ZFSet.mem_sep] at hpr
  rcases hpr with ⟨hprProd, p, q, rfl, hpD, hqD, hqpD, hCoords⟩
  obtain ⟨hpP2, hqP2⟩ := ZFSet.pair_mem_prod.mp hprProd
  have hpγ : p ∈ fsDomain M γ := (mem_fsDomain_iff_dom_subset hγM h2M hγSub).mpr ⟨hpP2, hpD⟩
  have hqγ : q ∈ fsDomain M γ := (mem_fsDomain_iff_dom_subset hγM h2M hγSub).mpr ⟨hqP2, hqD⟩
  rw [mem_fsIterLe_iff hγSub hγM]
  refine ⟨hpγ, hqγ, hqpD, fun β hβq hGoodβ => ?_⟩
  have hβγ : β ∈ γ := hqD hβq
  have hβ2 : β ∈ aleph2In M := hγSub hβγ
  have hβM : β ∈ M := TransitiveModel.trans h2M hβ2
  have hβSub2 : β ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
  have hβSubγ : β ⊆ γ := (isOrdinal_aleph2In.mem hγ2).isTransitive _ hβγ
  have hleEqβ : leStep' β (restrict f β) = fsIterLe M book β := ih β hβγ hβ2
  have hFβN : apply book β ∈ fsNicePreorders M := apply_mem_codomain hBookFunc hβ2
  have hFβFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFβN).2
  have hMemR : ZFSet.pair β (ZFSet.pair (fsIterLe M book β) (apply book β)) ∈ restrict f γ :=
    mem_restrict.mpr ⟨hleEqβ ▸ (hFAt β hβ2) ▸ pair_apply_mem hfFn (hω2Dom β hβ2), β, hβγ, _, rfl⟩
  have hpRes : restrict p β ∈ P₂ := fsDomain_mono hβM h2M hβSub2
    (restrict_mem_fsDomain hγM hβM hβSubγ hpγ)
  have hResSpec : (∀ z ∈ restrict p β, z ∈ p ∧ ∃ δ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair δ ξ) ∧
      (∀ z ∈ p, (∃ δ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair δ ξ) → z ∈ restrict p β) :=
    ⟨fun z hz => let ⟨hzp, δ, hδβ, ξ, hE⟩ := mem_restrict.mp hz
      ⟨hzp, δ, hδβ, ξ, (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hpP2).2.1
        (hE ▸ hzp))).2, hE⟩,
     fun z hzp ⟨δ, hδβ, ξ, _, hE⟩ => mem_restrict.mpr ⟨hzp, δ, hδβ, ξ, hE⟩⟩
  have hMemIffβ : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M) u ξ η,
      ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M β) (fsIterLe M book β) K u ξ η ↔
        ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ u ∈ fsIterLe M book β →
          ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ fsIterLe M book β ∧
            ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair ξ η) S ∈ K ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ fsIterLe M book β) := by
    intro K hKN u ξ η hξ hη
    have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hKN).2
    have hKApp := pair_apply_mem (isFunction_of_isFunc hKFn)
      ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, mem_fsDomain_iff_dom_subset hβM h2M hβSub2, and_imp]
    refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r₀ =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply K (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hKApp⟩, hKApp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hKFn).2 _ S _ hS hKApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIffβ : ∀ (g : ZFSet.{u}) (hgC : g ∈ fsCntFuns M) u ξ, ξ ∈ aleph1In M →
      (FSInA (fsDomain M β) (fsIterLe M book β) g u ξ ↔
        ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ u ∈ fsIterLe M book β →
          ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ fsIterLe M book β ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ fsIterLe M book β) := by
    intro g hgC u ξ hξ
    have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
    have hgApp := pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hξ)
    simp only [FSInA, mem_fsDomain_iff_dom_subset hβM h2M hβSub2, and_imp]
    refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r₀ =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgApp⟩, hgApp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFn).2 _ S _ hS hgApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hβp : β ∈ dom p := hqpD β hβq
  have hξpMem := pair_apply_mem ((mem_fsDomain h2M).mp hpP2).2.2.1 hβp
  have hξqMem := pair_apply_mem ((mem_fsDomain h2M).mp hqP2).2.2.1 hβq
  have hξp1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hpP2).2.1 hξpMem)).2
  have hξq1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hqP2).2.1 hξqMem)).2
  refine (hMemIffβ _ hFβN (restrict p β) (apply p β) (apply q β) hξp1 hξq1).mpr
    (hCoords β hβq _ (mem_ran.mpr ⟨β, hMemR⟩) hMemR _ _ rfl (restrict p β) hpRes hResSpec ?_
      (apply p β) hξp1 hξpMem (apply q β) hξq1 hξqMem)
  exact ⟨⟨fun ξ hξ => (hMemIffβ _ hFβN _ ξ ξ hξ hξ).mp (hGoodβ.1.1 ξ hξ),
    fun ξ hξ => (hMemIffβ _ hFβN _ ξ ∅ hξ (omega_subset_aleph1In ZFSet.omega_zero)).mp
      (hGoodβ.1.2.1 ξ hξ),
    fun p₀ hp₀P hp₀D ξ hξ η hη ζ hζ h1 h2 => (hMemIffβ _ hFβN p₀ ξ ζ hξ hζ).mp
      (hGoodβ.1.2.2 p₀ ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hp₀P, hp₀D⟩)
        ξ hξ η hη ζ hζ ((hMemIffβ _ hFβN p₀ ξ η hξ hη).mpr h1)
        ((hMemIffβ _ hFβN p₀ η ζ hη hζ).mpr h2))⟩,
    fun g hgC p₀ hp₀P hp₀D ⟨hUnb, hInc⟩ => hGoodβ.2 g hgC p₀
      ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hp₀P, hp₀D⟩)
      ⟨fun δ hδ q₀ hq₀ hq₀p => by
        have hq₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hq₀
        obtain ⟨r₀, hr₀P, hr₀D, hr₀q, ξ, hξ, hδξ, hInA⟩ := hUnb δ hδ q₀ hq₀'.1 hq₀'.2 hq₀p
        exact ⟨r₀, (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hr₀P, hr₀D⟩, hr₀q,
          ξ, hξ, hδξ, (hInAIffβ g hgC r₀ ξ hξ).mpr hInA⟩,
       fun ξ hξ η hη hne q₀ hq₀ hq₀p hAξ hAη r₀ hr₀ hr₀q ζ hζ ⟨hM1, hM2⟩ => by
        have hq₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hq₀
        have hr₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hr₀
        exact hInc ξ hξ η hη hne q₀ hq₀'.1 hq₀'.2 hq₀p
          ((hInAIffβ g hgC q₀ ξ hξ).mp hAξ) ((hInAIffβ g hgC q₀ η hη).mp hAη)
          r₀ hr₀'.1 hr₀'.2 hr₀q ζ hζ
          ⟨(hMemIffβ _ hFβN r₀ ζ ξ hζ hξ).mp hM1, (hMemIffβ _ hFβN r₀ ζ η hζ hη).mp hM2⟩⟩⟩

/-- Helper for `b3_exists_dynamic_fsBook`: reverse direction of
`fsIterLe book γ ⊆ leStep' γ (f ↾ γ)`. -/
private theorem b3_dynamic_fsBook_leEq_bwd {M : Set ZFSet.{u}} [TransitiveModel M]
    {book f γ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hfFn : IsFunction f) (hω2Dom : ∀ α ∈ aleph2In M, α ∈ dom f)
    (hγ2 : γ ∈ aleph2In M)
    (hFAt : ∀ α ∈ aleph2In M,
      apply f α = ZFSet.pair (ZFSet.sep (b3DynamicLeStepPred M α (restrict f α))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)))) (apply book α))
    (ih : ∀ β ∈ γ, β ∈ aleph2In M →
      ZFSet.sep (b3DynamicLeStepPred M β (restrict f β))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M))) = fsIterLe M book β) :
    ∀ pr, pr ∈ fsIterLe M book γ →
      pr ∈ ZFSet.sep (b3DynamicLeStepPred M γ (restrict f γ))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M))) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hγM := TransitiveModel.trans h2M hγ2
  have hγSub : γ ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hγ2
  let leStep' (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (b3DynamicLeStepPred M α r) (ZFSet.prod P₂ P₂)
  intro pr hMem
  rw [ZFSet.mem_sep]
  -- Extract `p, q` from `pr ∈ fsIterLe M book γ ⊆ P_γ × P_γ`!
  have hprSub : pr ∈ ZFSet.prod (fsDomain M γ) (fsDomain M γ) :=
    (fsIterPoset M book hBookM hBookFunc γ (ZFSet.mem_insert_of_mem _ hγ2)).le_subset hMem
  obtain ⟨p, hpγ, q, hqγ, rfl⟩ := ZFSet.mem_prod.mp hprSub
  obtain ⟨_, _, hqpD, hCoords⟩ := (mem_fsIterLe_iff hγSub hγM).mp hMem
  have hp' := (mem_fsDomain_iff_dom_subset hγM h2M hγSub).mp hpγ
  have hq' := (mem_fsDomain_iff_dom_subset hγM h2M hγSub).mp hqγ
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨hp'.1, hq'.1⟩, p, q, rfl, hp'.2, hq'.2, hqpD, ?_⟩
  intro β hβq pairβ _ hβPair leβ Fβ hPairEq p' hp'P2 hResSpec hGoodRaw ξp hξp1 hβξp ξq hξq1 hβξq
  have hβγ : β ∈ γ := hq'.2 hβq
  have hβ2 : β ∈ aleph2In M := hγSub hβγ
  have hβM : β ∈ M := TransitiveModel.trans h2M hβ2
  have hβSub2 : β ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
  have hβSubγ : β ⊆ γ := (isOrdinal_aleph2In.mem hγ2).isTransitive _ hβγ
  have hleEqβ : leStep' β (restrict f β) = fsIterLe M book β := ih β hβγ hβ2
  have hPairEq2 : pairβ = ZFSet.pair (fsIterLe M book β) (apply book β) := by
    have h1 := (mem_restrict.mp hβPair).1
    have h2 : ZFSet.pair β (ZFSet.pair (leStep' β (restrict f β)) (apply book β)) ∈ f :=
      (hFAt β hβ2) ▸ pair_apply_mem hfFn (hω2Dom β hβ2)
    rw [hleEqβ] at h2
    exact hfFn.2 β pairβ _ h1 h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hPairEq.symm.trans hPairEq2)
  have hp'Eq : p' = restrict p β := ZFSet.ext fun z =>
    ⟨fun hz => let ⟨hzp, δ, hδβ, ξ, _, hE⟩ := hResSpec.1 z hz
      mem_restrict.mpr ⟨hzp, δ, hδβ, ξ, hE⟩,
     fun hz => let ⟨hzp, δ, hδβ, ξ, hE⟩ := mem_restrict.mp hz
      hResSpec.2 z hzp ⟨δ, hδβ, ξ, (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hp'.1).2.1
        (hE ▸ hzp))).2, hE⟩⟩
  subst hp'Eq
  have hFβN : apply book β ∈ fsNicePreorders M := apply_mem_codomain hBookFunc hβ2
  have hMemIffβ : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M) u ξ η,
      ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M β) (fsIterLe M book β) K u ξ η ↔
        ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ u ∈ fsIterLe M book β →
          ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ fsIterLe M book β ∧
            ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair ξ η) S ∈ K ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ fsIterLe M book β) := by
    intro K hKN u ξ η hξ hη
    have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hKN).2
    have hKApp := pair_apply_mem (isFunction_of_isFunc hKFn)
      ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, mem_fsDomain_iff_dom_subset hβM h2M hβSub2, and_imp]
    refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r₀ =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply K (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hKApp⟩, hKApp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hKFn).2 _ S _ hS hKApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIffβ : ∀ (g : ZFSet.{u}) (hgC : g ∈ fsCntFuns M) u ξ, ξ ∈ aleph1In M →
      (FSInA (fsDomain M β) (fsIterLe M book β) g u ξ ↔
        ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ u ∈ fsIterLe M book β →
          ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ fsIterLe M book β ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ fsIterLe M book β) := by
    intro g hgC u ξ hξ
    have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
    have hgApp := pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hξ)
    simp only [FSInA, mem_fsDomain_iff_dom_subset hβM h2M hβSub2, and_imp]
    refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r₀ =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgApp⟩, hgApp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFn).2 _ S _ hS hgApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hGoodβ : FSStageGood M β (fsIterLe M book β) (apply book β) :=
    ⟨⟨fun ξ hξ => (hMemIffβ _ hFβN _ ξ ξ hξ hξ).mpr (hGoodRaw.1.1 ξ hξ),
      fun ξ hξ => (hMemIffβ _ hFβN _ ξ ∅ hξ (omega_subset_aleph1In ZFSet.omega_zero)).mpr
        (hGoodRaw.1.2.1 ξ hξ),
      fun p₀ hp₀ ξ hξ η hη ζ hζ h1 h2 =>
        have hp₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hp₀
        (hMemIffβ _ hFβN p₀ ξ ζ hξ hζ).mpr
          (hGoodRaw.1.2.2 p₀ hp₀'.1 hp₀'.2 ξ hξ η hη ζ hζ
            ((hMemIffβ _ hFβN p₀ ξ η hξ hη).mp h1)
            ((hMemIffβ _ hFβN p₀ η ζ hη hζ).mp h2))⟩,
     fun g hgC p₀ hp₀ ⟨hUnb, hInc⟩ => by
      have hp₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hp₀
      exact hGoodRaw.2 g hgC p₀ hp₀'.1 hp₀'.2
        ⟨fun δ hδ q₀ hq₀P hq₀D hq₀p => by
          obtain ⟨r₀, hr₀, hr₀q, ξ, hξ, hδξ, hInA⟩ := hUnb δ hδ q₀
            ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hq₀P, hq₀D⟩) hq₀p
          have hr₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hr₀
          exact ⟨r₀, hr₀'.1, hr₀'.2, hr₀q, ξ, hξ, hδξ, (hInAIffβ g hgC r₀ ξ hξ).mp hInA⟩,
         fun ξ hξ η hη hne q₀ hq₀P hq₀D hq₀p hAξ hAη r₀ hr₀P hr₀D hr₀q ζ hζ ⟨hM1, hM2⟩ =>
          hInc ξ hξ η hη hne q₀
            ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hq₀P, hq₀D⟩) hq₀p
            ((hInAIffβ g hgC q₀ ξ hξ).mpr hAξ) ((hInAIffβ g hgC q₀ η hη).mpr hAη)
            r₀ ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hr₀P, hr₀D⟩) hr₀q ζ hζ
            ⟨(hMemIffβ _ hFβN r₀ ζ ξ hζ hξ).mpr hM1,
             (hMemIffβ _ hFβN r₀ ζ η hζ hη).mpr hM2⟩⟩⟩
  have hAppP : apply p β = ξp := apply_eq_of_mem ((mem_fsDomain h2M).mp hp'.1).2.2.1 hβξp
  have hAppQ : apply q β = ξq := apply_eq_of_mem ((mem_fsDomain h2M).mp hq'.1).2.2.1 hβξq
  exact (hMemIffβ _ hFβN (restrict p β) ξp ξq hξp1 hξq1).mp
    (hAppP ▸ hAppQ ▸ hCoords β hβq hGoodβ)

/-- Dynamic `fsIterPoset` bookkeeping theorem: given any `Definable3 M Choose` selecting a unique
`F ∈ fsNicePreorders M` for every `(α, leα)` in `M`, there exists a bookkeeping function
`book : ω₂^M → fsNicePreorders M` in `M` such that `Choose α (fsIterLe M book α) (apply book α)`
holds for every `α ∈ ω₂^M`. -/
theorem b3_exists_dynamic_fsBook {M : Set ZFSet.{u}} [TransitiveModel M]
    {Choose : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hChooseDef : Definable3 M Choose)
    (hChooseUniq : ∀ α ∈ M, ∀ leα ∈ M, ∃! F, F ∈ fsNicePreorders M ∧ Choose α leα F) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ α ∈ aleph2In M, Choose α (fsIterLe M book α) (apply book α) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hP2ProdM : ZFSet.prod P₂ P₂ ∈ M := TransitiveModel.prod_mem hP2M hP2M
  have hNiceM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hCntM : fsCntFuns M ∈ M := fsCntFuns_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  let leStep' (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (b3DynamicLeStepPred M α r) (ZFSet.prod P₂ P₂)
  obtain ⟨φLe, hφLe⟩ := b3_dynamic_fsBook_leStep_raw M
  have hLeStep'M : ∀ α ∈ M, ∀ r ∈ M, leStep' α r ∈ M := fun α hα r hr => by
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => α | 1 => r | 2 => aleph1In M | 3 => P₂ | 4 => fsCntFuns M | _ => ∅
    have hσ : ∀ i, σ i ∈ M := fun
      | 0 => hα | 1 => hr | 2 => h1M | 3 => hP2M | 4 => hCntM | _ + 5 => h0M
    let mp : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 5 | 4 => 7 | 5 => 9 | _ => 11
    have hD1 : Definable1 M (fun pr => b3DynamicLeStepPred M α r pr) :=
      ⟨φLe.reindex mp, σ, hσ, fun ρ hρ => by
        rw [realize_reindex]
        have hEq : (interleave ρ σ ∘ mp) = envCons (ρ 0) (envCons α (envCons r
            (envCons (aleph1In M) (envCons P₂ (envCons (fsCntFuns M) (envCons ∅ (fun _ =>
              ∅))))))) := by
          funext i; dsimp only [Function.comp_apply, mp]; match i with
          | 0 => exact interleave_even ρ σ 0
          | 1 => exact interleave_odd ρ σ 0
          | 2 => exact interleave_odd ρ σ 1
          | 3 => exact interleave_odd ρ σ 2
          | 4 => exact interleave_odd ρ σ 3
          | 5 => exact interleave_odd ρ σ 4
          | 6 => exact interleave_odd ρ σ 5
          | _ + 7 => exact interleave_odd ρ σ 5
        rw [hEq]; exact (hφLe α hα r hr (ρ 0) (hρ 0)).symm⟩
    exact TransitiveModel.sep_mem_of_definable hD1 hP2ProdM
  classical
  let G (α r : ZFSet.{u}) : ZFSet.{u} :=
    if h : α ∈ M ∧ r ∈ M then
      ZFSet.pair (leStep' α r) (hChooseUniq α h.1 (leStep' α r) (hLeStep'M α h.1 r h.2)).choose
    else ∅
  have hGSpec : ∀ α ∈ M, ∀ r ∈ M,
      ∃ F ∈ fsNicePreorders M, Choose α (leStep' α r) F ∧ G α r = ZFSet.pair (leStep' α r) F := by
    intro α hα r hr
    have hCh := (hChooseUniq α hα (leStep' α r) (hLeStep'M α hα r hr)).choose_spec.1
    exact ⟨_, hCh.1, hCh.2, by simp only [G, hα, hr, and_self, ↓reduceDIte]⟩
  have hGM : ∀ α ∈ M, ∀ r ∈ M, G α r ∈ M := fun α hα r hr => by
    obtain ⟨F, hFN, _, hEq⟩ := hGSpec α hα r hr
    rw [hEq]
    exact TransitiveModel.pair_mem (hLeStep'M α hα r hr) (TransitiveModel.trans hNiceM hFN)
  have hGDef : Definable3 M (fun α r y => y = G α r) := by
    -- `y = G α r ↔ ∃ le ∈ 𝒫^M(P₂ × P₂), (∀ pr ∈ P₂ × P₂, pr ∈ le ↔ leStepPred α r pr) ∧
    --   ∃ F ∈ fsNicePreorders M, Choose α le F ∧ y = ZFSet.pair le F`!
    have hLePredDef : DefinablePred M (fun ρ => b3DynamicLeStepPred M (ρ 1) (ρ 2) (ρ 0)) := by
      let σ : ℕ → ZFSet.{u} := fun | 0 => aleph1In M | 1 => P₂ | 2 => fsCntFuns M | _ => ∅
      have hσ : ∀ i, σ i ∈ M := fun | 0 => h1M | 1 => hP2M | 2 => hCntM | _ + 3 => h0M
      let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 5 | _ => 7
      refine ⟨φLe.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
      rw [realize_reindex]
      have hEq : (interleave ρ σ ∘ mp) = envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2)
          (envCons (aleph1In M) (envCons P₂ (envCons (fsCntFuns M) (envCons ∅ (fun _ =>
            ∅))))))) := by
        funext i; dsimp only [Function.comp_apply, mp]; match i with
        | 0 => exact interleave_even ρ σ 0
        | 1 => exact interleave_even ρ σ 1
        | 2 => exact interleave_even ρ σ 2
        | 3 => exact interleave_odd ρ σ 0
        | 4 => exact interleave_odd ρ σ 1
        | 5 => exact interleave_odd ρ σ 2
        | 6 => exact interleave_odd ρ σ 3
        | _ + 7 => exact interleave_odd ρ σ 3
      rw [hEq]; exact (hφLe (ρ 1) (hρ 1) (ρ 2) (hρ 2) (ρ 0) (hρ 0)).symm
    -- `hEqLe : DefinablePred M (fun ρ => ρ 0 = leStep' (ρ 1) (ρ 2))` via extensionality on `P₂ ×
    -- P₂`!
    have hMemP2P2 : DefinablePred M (fun ρ => ρ 0 ∈ ZFSet.prod P₂ P₂) :=
      DefinablePred.mem_const (i := 0) hP2ProdM
    have hPrIff : DefinablePred M (fun ρ =>
        (ρ 0 ∈ ρ 1 ↔ ρ 0 ∈ ZFSet.prod P₂ P₂ ∧ b3DynamicLeStepPred M (ρ 2) (ρ 3) (ρ 0))) :=
      (b3_pureDelta0_toDefinablePred (PureDelta0.mem 0 1)).iff
        (hMemP2P2.and (hLePredDef.reindex (fun | 0 => 0 | 1 => 2 | _ => 3)))
    have hLeEqDef : DefinablePred M (fun ρ =>
        ∀ pr ∈ M, pr ∈ ρ 0 ↔ pr ∈ ZFSet.prod P₂ P₂ ∧ b3DynamicLeStepPred M (ρ 1) (ρ 2) pr) :=
      hPrIff.all
    have hBody : DefinablePred M (fun ρ =>
        (∀ pr ∈ M, pr ∈ ρ 1 ↔ pr ∈ ZFSet.prod P₂ P₂ ∧ b3DynamicLeStepPred M (ρ 2) (ρ 3) pr) ∧
        ρ 0 ∈ fsNicePreorders M ∧ Choose (ρ 2) (ρ 1) (ρ 0) ∧ ρ 4 = ZFSet.pair (ρ 1) (ρ 0)) :=
      (hLeEqDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 3)).and
        ((DefinablePred.mem_const (i := 0) hNiceM).and
          ((hChooseDef.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).and
            (b3_pureDelta0_toDefinablePred (PureDelta0.isPair 1 0 4))))
    -- Quantify `∃ F ∈ M` (index 0) and `∃ le ∈ M` (index 0 after first `ex`):
    -- free vars after `ex` twice: `0=α, 1=r, 2=y`!
    exact (hBody.ex.ex).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨le, hleM, F, _, hleEq, hFN, hCh, hyEq⟩
        have hEqLe : le = leStep' (ρ 0) (ρ 1) := ZFSet.ext fun pr => by
          rw [ZFSet.mem_sep]
          exact ⟨fun h => (hleEq pr (TransitiveModel.trans hleM h)).mp h,
            fun h => (hleEq pr (TransitiveModel.trans hP2ProdM h.1)).mpr h⟩
        subst hEqLe
        obtain ⟨F₀, hF₀N, hCh₀, hGEq⟩ := hGSpec (ρ 0) (hρ 0) (ρ 1) (hρ 1)
        have hFEq : F = F₀ :=
          (hChooseUniq (ρ 0) (hρ 0) _ (hLeStep'M (ρ 0) (hρ 0) (ρ 1) (hρ 1))).unique
            ⟨hFN, hCh⟩ ⟨hF₀N, hCh₀⟩
        rw [hyEq, hFEq, hGEq]
      · intro hEq
        refine ⟨leStep' (ρ 0) (ρ 1), hLeStep'M (ρ 0) (hρ 0) (ρ 1) (hρ 1), ?_⟩
        obtain ⟨F, hFN, hCh, hGEq⟩ := hGSpec (ρ 0) (hρ 0) (ρ 1) (hρ 1)
        refine ⟨F, TransitiveModel.trans hNiceM hFN, fun pr _ => ZFSet.mem_sep,
          hFN, hCh, hEq.trans hGEq⟩
  -- Apply `exists_wfRecApprox_mem` to `G` at `ω₂^M`!
  obtain ⟨f, hfM, haf, hω2Dom⟩ := exists_wfRecApprox_mem hGM hGDef h2M
  have hfAt : ∀ α ∈ aleph2In M, apply f α = G α (restrict f α) := fun α hα2 =>
    haf.2.2 α (haf.2.1.mem_trans hα2 hω2Dom)
  -- Extract `book : ω₂^M → fsNicePreorders M` as the second projection of `f ↾ ω₂^M`!
  let book := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M, ∃ F ∈ fsNicePreorders M,
      pr = ZFSet.pair α F ∧ ∃ le ∈ M, ZFSet.pair α (ZFSet.pair le F) ∈ f)
    (ZFSet.prod (aleph2In M) (fsNicePreorders M))
  have hBookM : book ∈ M := by
    -- Build `book` cleanly using `bex_pair`:
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair α F ∧
          ∃ y ∈ ran (ρ 3), ZFSet.pair α y ∈ ρ 3 ∧ ∃ le F', y = ZFSet.pair le F' ∧ F' = F) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex_pair 0 (PureDelta0.eq 0 3))))))
    have hD1 := hRaw2.toDefinable1 (M := M) [aleph2In M, fsNicePreorders M, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    have hEqBook : book = ZFSet.sep (fun pr => ∃ α ∈ aleph2In M, ∃ F ∈ fsNicePreorders M,
        pr = ZFSet.pair α F ∧ ∃ y ∈ ran f, ZFSet.pair α y ∈ f ∧
          ∃ le F', y = ZFSet.pair le F' ∧
            F' = F) (ZFSet.prod (aleph2In M) (fsNicePreorders M)) := by
      ext pr; simp only [book, ZFSet.mem_sep]
      refine and_congr_right fun _ => exists_congr fun α => and_congr_right fun _ =>
        exists_congr fun F => and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨le, _, h⟩ => ⟨ZFSet.pair le F, mem_ran.mpr ⟨α, h⟩, h, le, F, rfl, rfl⟩,
         fun ⟨y, _, h, le, F', hy, hF'⟩ => by
          have hyM : y ∈ M := TransitiveModel.trans (ran_mem hfM) (mem_ran.mpr ⟨α, h⟩)
          have hleM : le ∈ M := TransitiveModel.trans
            (dom_mem (TransitiveModel.singleton_mem hyM))
            (mem_dom.mpr ⟨F', hy ▸ ZFSet.mem_singleton.mpr rfl⟩)
          exact ⟨le, hleM, hF' ▸ hy ▸ h⟩⟩
    rw [hEqBook]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2M hNiceM)
  have hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book := by
    refine ⟨ZFSet.sep_subset, fun α hα2 => ?_⟩
    have hαM := TransitiveModel.trans h2M hα2
    have hαDom := haf.2.1.mem_trans hα2 hω2Dom
    obtain ⟨F, hFN, _, hGEq⟩ := hGSpec α hαM (restrict f α) (restrict_mem hfM hαM)
    have hAppEq : apply f α = ZFSet.pair (leStep' α (restrict f α)) F := (hfAt α hα2).trans hGEq
    have hMemF : ZFSet.pair α (ZFSet.pair (leStep' α (restrict f α)) F) ∈ f :=
      hAppEq ▸ pair_apply_mem haf.1 hαDom
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hFN⟩, α, hα2, F, hFN, rfl,
      leStep' α (restrict f α), hLeStep'M α hαM _ (restrict_mem hfM hαM), hMemF⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, le', _, hMemF'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (ZFSet.pair_inj.mp (haf.1.2 α _ _ hMemF' hMemF)).2
  have hFAt : ∀ α ∈ aleph2In M,
      apply f α = ZFSet.pair (leStep' α (restrict f α)) (apply book α) ∧
      Choose α (leStep' α (restrict f α)) (apply book α) := fun α hα2 => by
    have hαM := TransitiveModel.trans h2M hα2
    obtain ⟨F, hFN, hCh, hGEq⟩ := hGSpec α hαM (restrict f α) (restrict_mem hfM hαM)
    have hAppEq : apply f α = ZFSet.pair (leStep' α (restrict f α)) F := (hfAt α hα2).trans hGEq
    have hMemF : ZFSet.pair α (ZFSet.pair (leStep' α (restrict f α)) F) ∈ f :=
      hAppEq ▸ pair_apply_mem haf.1 (haf.2.1.mem_trans hα2 hω2Dom)
    have hBookApp : apply book α = F := apply_eq_of_mem (isFunction_of_isFunc hBookFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hFN⟩, α, hα2, F, hFN, rfl,
        leStep' α (restrict f α), hLeStep'M α hαM _ (restrict_mem hfM hαM), hMemF⟩)
    exact ⟨hBookApp ▸ hAppEq, hBookApp ▸ hCh⟩
  -- Prove by `mem_wf` induction on `α ∈ ω₂^M` that `leStep' α (restrict f α) = fsIterLe M book α`!
  have hLeEq : ∀ α ∈ aleph2In M, leStep' α (restrict f α) = fsIterLe M book α := fun α hα2 =>
    ZFSet.mem_wf.induction
      (C := fun γ => γ ∈ aleph2In M → leStep' γ (restrict f γ) = fsIterLe M book γ)
      α (fun γ ih hγ2 => ZFSet.ext fun pr =>
        ⟨b3_dynamic_fsBook_leEq_fwd hBookFunc haf.1 (fun β hβ2 => haf.2.1.mem_trans hβ2 hω2Dom)
          hγ2 (fun β hβ2 => (hFAt β hβ2).1) ih pr,
         b3_dynamic_fsBook_leEq_bwd hBookM hBookFunc haf.1 (fun β hβ2 =>
           haf.2.1.mem_trans hβ2 hω2Dom)
          hγ2 (fun β hβ2 => (hFAt β hβ2).1) ih pr⟩)
      hα2
  refine ⟨book, hBookM, hBookFunc, fun α hα2 => ?_⟩
  rw [← hLeEq α hα2]; exact (hFAt α hα2).2

end Part2CDynamicFS

section Part2CSharedHelpers

/-- Helper: in any `fsIterPoset`, every stage `α ∈ ω₂^M` belongs to `dom p` for some `p ∈ G`. -/
theorem b3_fsIter_exists_dom_mem (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hαIns2 : insert α α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ∃ p ∈ G, α ∈ dom p := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  let D0 := ZFSet.sep (fun p => α ∈ dom p) P₂.P
  have hD0M : D0 ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [α]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) P₂.P_mem
  have hD0Dense : P₂.IsDense D0 := by
    intro w hw
    by_cases hαw : α ∈ dom w
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, hαw⟩, P₂.le_refl w hw⟩
    · have hwα : restrict w α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hw
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hwα
      let q := insert (ZFSet.pair α ∅) (restrict w α)
      have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.empty_mem M.carrier)) huM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h01⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (huSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, ∅, h⟩) (huFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
            · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
        have hdom : dom q = insert α (dom (restrict w α)) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨∅, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
      have hRestrEq : restrict w (insert α α) = restrict w α := by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hzw, γ, hγ1, ζ, hE⟩ => ?_,
          fun ⟨hzw, γ, hγα, ζ, hE⟩ => ⟨hzw, γ, ZFSet.mem_insert_of_mem _ hγα, ζ, hE⟩⟩
        rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
        · exact (hαw (mem_dom.mpr ⟨ζ, hE ▸ hzw⟩)).elim
        · exact ⟨hzw, γ, hγα, ζ, hE⟩
      have hqLe : ZFSet.pair q (restrict w (insert α α)) ∈
          fsIterLe M.carrier book (insert α α) := by
        rw [hRestrEq, mem_fsIterLe_iff hα1Sub hα1M]
        have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
        have hRestrQ : restrict q α = restrict w α := by
          ext z; constructor
          · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
            rcases ZFSet.mem_insert_iff.mp hzq with hE | hzu
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.mem_irrefl γ hγα).elim
            · exact hzu
          · intro hzu; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγα, ζ, rfl⟩
        refine ⟨hqPα1, fsDomain_mono hαM hα1M hαSubα1 hwα,
          fun γ hγ => let ⟨ζ, h⟩ := mem_dom.mp hγ
            mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩, fun γ hγ hG' => ?_⟩
        have hγα := (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).2
        have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hγα hδ
        have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγ
          mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
        rw [← restrict_restrict_of_subset hγSubα, hRestrQ, ← apply_restrict hqFn hγq hγα, hRestrQ]
        exact ((mem_fsIterLe_iff hαSub hαM).mp (Pα.le_refl _ hwα)).2.2.2 γ hγ hG'
      obtain ⟨hrP₂, _, _, hrw⟩ :=
        fsIter_compat_of_le_restrict hω2Ins hα1Ins hα1Sub hw hqPα1 hqLe
      exact ⟨q ∪ (w \ restrict w (insert α α)), ZFSet.mem_sep.mpr ⟨hrP₂,
        mem_dom.mpr ⟨∅, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))⟩⟩, hrw⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D0 hD0M hD0Dense
  exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩

/-- Helper: stage-`α` filter `H := { apply p α | p ∈ G ∧ α ∈ dom p }` is a filter on
`fsStagePoset` in `M[G]`. -/
theorem b3_fsIter_stage_filter_basic (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    H ∈ (M.extend P₂ hG).carrier ∧ H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ p ∈ G, restrict p α ∈ Gα) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ aleph2In M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α.rank < (aleph2In M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
        isOrdinal_aleph2In.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_aleph2In.toZFSet_rank_eq, ← (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hFαN : apply book α ∈ fsNicePreorders M.carrier := apply_mem_codomain hBookFunc hα2
  let MG := (M.extend P₂ hG).carrier
  let GSet := genericSet P₂ G
  let H := ZFSet.sep (fun ξ => ∃ p ∈ GSet, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  have hHM : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
    have hD1 := hRaw.toDefinable1 (M := MG) [GSet, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact genericSet_mem_genericExtension P₂ hG.toIsFilter
      · exact subset_genericExtension P₂ hG.toIsFilter.one_mem hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension P₂ hG.toIsFilter.one_mem hω1M)
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  have hRestrGα : ∀ p ∈ G, restrict p α ∈ Gα := by
    intro p hpG
    have hpP₂ := hG.toIsFilter.subset hpG
    have hrα : restrict p α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hpP₂
    have hple : P₂.Le p (restrict p α) := by
      change ZFSet.pair p (restrict p α) ∈ fsIterLe M.carrier book (aleph2In M.carrier)
      rw [mem_fsIterLe_iff (fun _ h => h) hω2M]
      refine ⟨hpP₂, fsDomain_mono hαM hω2M hαSub hrα,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hG' => ?_⟩
      obtain ⟨hγp, hγα⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hω2M).mp hpP₂).2.2.1 hγp hγα]
      exact ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl p hpP₂)).2.2.2 γ hγp hG'
    exact ⟨hG.toIsFilter.upward hpG (fsDomain_mono hαM hω2M hαSub hrα) hple, hrα⟩
  have hUp : ∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) → η ∈ H := by
    intro ξ hξH η hη1 hξη
    obtain ⟨hξ1, p, hpG, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨_, _, t, htF, htGα⟩ := mem_fsEvalRel.mp hξη
    have htGα' : t ∈ Gα := (mem_genericSet hGα.toIsFilter.subset).mp htGα
    obtain ⟨v, hvG, hvp, hvt⟩ := hG.toIsFilter.directed hpG htGα'.1
    have hvP₂ := hG.toIsFilter.subset hvG
    have hvα : restrict v α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hvP₂
    have hvαt : Pα.Le (restrict v α) t := by
      have h1 := fsIter_le_restrict hω2Ins hαIns hαSub hvt
      rwa [restrict_eq_self_of_mem_fsDomain hαM htGα'.2] at h1
    let q := insert (ZFSet.pair α η) (restrict v α)
    have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hvα
      refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) huM,
        fun z hz => by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
          · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩
          · obtain ⟨γ, hγ, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩,
        ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, η, h⟩) (huFn.1 z),
         fun γ ζ₁ ζ₂ h1 h2 => by
          rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
            rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
          · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
          · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
      have hdomQ : dom q = insert α (dom (restrict v α)) := by
        ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
        exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
            (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
          fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
            (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
      rw [hdomQ]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
    have hvq : P₂.Le v q := by
      change ZFSet.pair v q ∈ fsIterLe M.carrier book (aleph2In M.carrier)
      rw [mem_fsIterLe_iff (fun _ h => h) hω2M]
      have hαp : α ∈ dom p := mem_dom.mpr ⟨ξ, hαξ⟩
      have hvp' := (mem_fsIterLe_iff (fun _ h => h) hω2M).mp hvp
      have hαv : α ∈ dom v := hvp'.2.2.1 hαp
      have hvFn := ((mem_fsDomain hω2M).mp hvP₂).2.2.1
      have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
      refine ⟨hvP₂, fsDomain_mono hα1M hω2M hα1Sub hqPα1, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · exact (ZFSet.pair_inj.mp hEq).1 ▸ hαv
        · exact (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          rw [apply_eq_of_mem hqFn (ZFSet.mem_insert _ _)]
          have h1 := hvp'.2.2.2 γ hαp hGood
          rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαξ] at h1
          have hvζ1 : apply v γ ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp
            (((mem_fsDomain hω2M).mp hvP₂).2.1 (pair_apply_mem hvFn hαv))).2
          exact hGood.1.2.2 (restrict v γ) hvα (apply v γ) hvζ1 ξ hξ1 η hη1 h1
            (fun w hw hwv => ⟨w, hw, Pα.le_refl w hw, t, htF, htGα'.2, Pα.le_trans hwv hvαt⟩)
        · have hγv : γ ∈ dom v := (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
          have hAppQ : apply q γ = apply v γ := by
            rw [apply_eq_of_mem hqFn hγζ, apply_eq_of_mem hvFn (mem_restrict.mp hzu).1]
          rw [hAppQ]
          exact ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl v hvP₂)).2.2.2 γ hγv hG'
    exact (hMemH η).mpr ⟨hη1, q,
      hG.toIsFilter.upward hvG (fsDomain_mono hα1M hω2M hα1Sub hqPα1) hvq, ZFSet.mem_insert _ _⟩
  have h0H : (∅ : ZFSet.{u}) ∈ H := by
    obtain ⟨p, hpG, hαp⟩ := b3_fsIter_exists_dom_mem M hBookM hBookFunc hα2 hαIns2 hG
    have hξp := pair_apply_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαp
    have hξ1 : apply p α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.1 hξp)).2
    exact hUp (apply p α) ((hMemH _).mpr ⟨hξ1, p, hpG, hξp⟩) ∅ h01
      ((fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN Pα.one_mem_P hξ1 h01).mp
        (hGood.1.2.1 (apply p α) hξ1) Gα hGα hGα.toIsFilter.one_mem)
  have hDir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H,
      ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) ∧
      ZFSet.pair ζ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) := by
    intro ξ hξH η hηH
    obtain ⟨hξ1, p₁, hp₁G, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨hη1, p₂, hp₂G, hαη⟩ := (hMemH η).mp hηH
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.toIsFilter.directed hp₁G hp₂G
    have hrP₂ := hG.toIsFilter.subset hrG
    have hαp₁ : α ∈ dom p₁ := mem_dom.mpr ⟨ξ, hαξ⟩
    have hαp₂ : α ∈ dom p₂ := mem_dom.mpr ⟨η, hαη⟩
    have hαr : α ∈ dom r := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.1 hαp₁
    have hζr := pair_apply_mem ((mem_fsDomain hω2M).mp hrP₂).2.2.1 hαr
    have hζ1 : apply r α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hrP₂).2.1 hζr)).2
    have hrαG : restrict r α ∈ Gα := hRestrGα r hrG
    have h1 := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.2 α hαp₁ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₁G)).2.2.1 hαξ] at h1
    have h2 := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₂).2.2.2 α hαp₂ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₂G)).2.2.1 hαη] at h2
    exact ⟨apply r α, (hMemH _).mpr ⟨hζ1, r, hrG, hζr⟩,
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hξ1).mp h1 Gα hGα hrαG,
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hη1).mp h2 Gα hGα hrαG⟩
  exact ⟨hHM, ZFSet.sep_subset, h0H, hUp, hDir, hRestrGα⟩

/-- Helper: definability in `M` of the stage-`(α+1)` dense set `UD` deciding membership in `g`. -/
theorem b3_fsIter_stage_ud_mem (M : CTM.{u}) {book α g : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hαIns2 : insert α α ∈ aleph2In M.carrier)
    (hgCnt : g ∈ fsCntFuns M.carrier) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α)
      (ZFSet.mem_insert_of_mem _ hαIns2)
    ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α)
    (ZFSet.mem_insert_of_mem _ hαIns2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hFαN : apply book α ∈ fsNicePreorders M.carrier := apply_mem_codomain hBookFunc hα2
  have hgM : g ∈ M.carrier := TransitiveModel.trans fsCntFuns_mem hgCnt
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  have hRestrQ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ ∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) ∧
      (∀ z ∈ ρ 1, (∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
      (PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 1 ((PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  let inA1 : ℕ → ℕ | 0 => 3 | 1 => 4 | 2 => 6 | 3 => 1 | 4 => 0 | _ => 8
  let inA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 8 | 3 => 1 | 4 => 0 | _ => 10
  let memF2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 1 | 4 => 0 | 5 => 2 | _ => 10
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 6 ((hDomSub 0 2).and (hRestrQ.and
      ((PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 2).and (pureDelta0_fsInA.reindex inA1))).or
       (PureDelta0.bex 6 (PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 2 5).imp
         (PureDelta0.ball 8 (((pureDelta0_fsNameMem.reindex memF2).and
           (pureDelta0_fsInA.reindex inA2)).not)))))))))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [α, Pα.le, apply book α, g, aleph1In M.carrier, P₂.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans fsNicePreorders_mem hFαN
      · exact hgM
      · exact hω1M
      · exact P₂.P_mem)
  have hFαFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem P₂.P_mem)).mp hFαN).2
  have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mp hgCnt).2
  have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ P₂.P ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM hω2M hαSub
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem Pα.P Pα.le (apply book α) p ξ η ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran (apply book α), ZFSet.pair (ZFSet.pair ξ η) S ∈ apply book α ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFαFunc)
      ((dom_eq_of_isFunc hFαFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply (apply book α) (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFαFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA Pα.P Pα.le g p ξ ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
      ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hEqUD : ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P =
      ZFSet.sep (fun q =>
        ∃ q' ∈ P₂.P, dom q' ⊆ α ∧
          ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
           (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ∧
          ((∃ ζ ∈ aleph1In M.carrier, ZFSet.pair α ζ ∈ q ∧ FSInA Pα.P Pα.le g q' ζ) ∨
           (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r q' → ∀ η ∈ aleph1In M.carrier,
             ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η)))) Pα1.P := by
    ext q; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hqP => ?_
    have hRestrSpec : ∀ q',
        ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
         (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ↔
        q' = restrict q α := fun q' =>
      ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z =>
        ⟨fun hz => let ⟨hzq, γ, hγα, η, _, hzeq⟩ := h1 z hz
          mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩,
         fun hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          h2 _ hzq ⟨γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩⟩,
       fun h => h ▸ ⟨fun z hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          ⟨hzq, γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩,
        fun z hzq ⟨γ, hγα, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩⟩⟩
    constructor
    · intro h
      have hrP₂ := (hDomIff _).mp (restrict_mem_fsDomain hα1M hαM hαSubα1 hqP)
      refine ⟨restrict q α, hrP₂.1, hrP₂.2, (hRestrSpec _).mpr rfl, ?_⟩
      rcases h with ⟨hαq, hInA⟩ | h2
      · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαq
        exact Or.inl ⟨apply q α,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 hαζ)).2, hαζ, hInA⟩
      · exact Or.inr h2
    · rintro ⟨q', _, _, hR, ⟨ζ, _, hαζ, hInA⟩ | h2⟩
      · rw [(hRestrSpec q').mp hR] at hInA
        have hApp := apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαζ
        exact Or.inl ⟨mem_dom.mpr ⟨ζ, hαζ⟩, hApp.symm ▸ hInA⟩
      · rw [(hRestrSpec q').mp hR] at h2; exact Or.inr h2
  change ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier
  rw [hEqUD]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    refine exists_congr fun q' => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => or_congr
        (exists_congr fun ζ => and_congr_right fun hζ => and_congr_right fun _ =>
          (hInAIff q' ζ hζ).symm)
        (exists_congr fun ξ => and_congr_right fun hξ => forall_congr' fun r => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            not_congr (and_congr (hMemIff r η ξ hη hξ).symm (hInAIff r η hη).symm))) Pα1.P_mem

/-- At any good stage `α ∈ ω₂^M`, the stage-`α` generic filter `H ∈ M[G]` meets every dense
subset `D ∈ M[G_α]` of `fsStagePoset`. -/
theorem b3_fsIter_stage_generic_filter (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    ∃ H ∈ (M.extend P₂ hG).carrier, H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ D ∈ (M.extend Pα (fsIter_generic_restrict hBookM hBookFunc hω2Ins
          (ZFSet.mem_insert_of_mem _ hα2)
          (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG)).carrier,
        (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα) →
        ∃ ξ ∈ H, ξ ∈ D) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ aleph2In M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α.rank < (aleph2In M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
        isOrdinal_aleph2In.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_aleph2In.toZFSet_rank_eq, ← (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hGα1 : IsGeneric Pα1 Gα1 := fsIter_generic_restrict hBookM hBookFunc hω2Ins hα1Ins hα1Sub hG
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  obtain ⟨hHM, hHSub, h0H, hUp, hDir, hRestrGα⟩ :=
    b3_fsIter_stage_filter_basic M hBookM hBookFunc hα2 hGood hG
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  refine ⟨H, hHM, hHSub, h0H, hUp, hDir, fun D hDM hDDense => ?_⟩
  obtain ⟨τ, hτM, hτName, hDeq⟩ := hDM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ fsCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn P₂.P_mem).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM hω2M hαSub (hSA.1 ht), hCCCα S hSM hSA⟩⟩
  have hDeval : ∀ ξ ∈ aleph1In M.carrier,
      ξ ∈ D ↔ ξ ∈ fsEvalSet M.carrier g (genericSet Pα Gα) := by
    intro ξ hξ; rw [mem_fsEvalSet, ← hDeq]
    exact ⟨fun h => let ⟨t, htg, htG⟩ := (hgIff ξ hξ Gα hGα).mp h
        ⟨hξ, t, htg, (mem_genericSet hGα.toIsFilter.subset).mpr htG⟩,
      fun ⟨_, t, htg, htG⟩ => (hgIff ξ hξ Gα hGα).mpr
        ⟨t, htg, (mem_genericSet hGα.toIsFilter.subset).mp htG⟩⟩
  let UD := ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
  have hUDM : UD ∈ M.carrier := b3_fsIter_stage_ud_mem M hBookM hBookFunc hα2 hαIns2 hgCnt
  have hUDDense : Pα1.IsDense UD := by
    classical
    intro w hw
    let ξ := if α ∈ dom w then apply w α else ∅
    have hξ1 : ξ ∈ aleph1In M.carrier := by
      dsimp only [ξ]; split_ifs with h
      · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hw).2.1
          (pair_apply_mem ((mem_fsDomain hα1M).mp hw).2.2.1 h))).2
      · exact h01
    by_cases hHit : ∃ r ∈ Pα.P, Pα.Le r (restrict w α) ∧ ∃ η ∈ aleph1In M.carrier,
        FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η
    · obtain ⟨r, hrPα, hrw, η, hη1, hMem, hInA⟩ := hHit
      let q := insert (ZFSet.pair α η) r
      obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_fsDomain hαM).mp hrPα
      have hqP : q ∈ Pα1.P := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) hrM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (hrSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, η, h⟩) (hrFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1r <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2r
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h2r)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h1r)).1).elim
            · exact hrFn.2 γ ζ₁ ζ₂ h1r h2r⟩, ?_⟩
        have hdom : dom q = insert α (dom r) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem hrM) hrFin
      have hRestrQ : restrict q α = r := by
        ext z; constructor
        · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
          rcases ZFSet.mem_insert_iff.mp hzq with hEq | hzr
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl γ hγα).elim
          · exact hzr
        · intro hzr; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hzr)
          exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzr, γ, hγα, ζ, rfl⟩
      have hAppQ : apply q α = η :=
        apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 (ZFSet.mem_insert _ _)
      have hqw : Pα1.Le q w := by
        change ZFSet.pair q w ∈ fsIterLe M.carrier book (insert α α)
        rw [mem_fsIterLe_iff hα1Sub hα1M]
        have hrw' := (mem_fsIterLe_iff hαSub hαM).mp hrw
        have hwFn := ((mem_fsDomain hα1M).mp hw).2.2.1
        have hqFn := ((mem_fsDomain hα1M).mp hqP).2.2.1
        refine ⟨hqP, hw, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · exact mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩
          · obtain ⟨ζ, hγζ⟩ := mem_dom.mp
              (hrw'.2.2.1 (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩))
            exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ hγζ⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · rw [hRestrQ, hAppQ]
            have hξEq : ξ = apply w γ := by dsimp only [ξ]; split_ifs; rfl
            exact hξEq ▸ hMem
          · have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hγα hδ
            have hγrw : γ ∈ dom (restrict w α) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩
            have hγr : γ ∈ dom r := hrw'.2.2.1 hγrw
            have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγr
              mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
            rw [← restrict_restrict_of_subset hγSubα, hRestrQ,
              ← apply_restrict hqFn hγq hγα, hRestrQ, ← apply_restrict hwFn hγ hγα]
            exact hrw'.2.2.2 γ hγrw hG'
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩,
        by rw [hRestrQ, hAppQ]; exact hInA⟩⟩, hqw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr ⟨ξ, hξ1, fun r hr hrw η hη ⟨h1, h2⟩ =>
        hHit ⟨r, hr, hrw, η, hη, h1, h2⟩⟩⟩, Pα1.le_refl w hw⟩
  obtain ⟨q, hqGα1, hqUD⟩ := hGα1.meets_dense UD hUDM hUDDense
  rcases (ZFSet.mem_sep.mp hqUD).2 with ⟨hαq, hInA⟩ | ⟨ξ, hξ1, hFail⟩
  · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqGα1.2).2.2.1 hαq
    have hζ1 : apply q α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqGα1.2).2.1 hαζ)).2
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    exact ⟨apply q α, (hMemH _).mpr ⟨hζ1, q, hqGα1.1, hαζ⟩,
      (hDeval (apply q α) hζ1).mpr
        ((fsInA_iff_forall_generic M hBookM hBookFunc hαIns hgCnt hqrGα.2 hζ1).mp
          hInA Gα hGα hqrGα)⟩
  · obtain ⟨η, hηD, hη1, hηξ⟩ := hDDense ξ hξ1
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp hηξ
    obtain ⟨_, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp ((hDeval η hη1).mp hηD)
    have ht₁Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₁G
    have ht₂Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₂G
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    obtain ⟨u, huGα, huq, hut₁⟩ := hGα.toIsFilter.directed hqrGα ht₁Gα
    obtain ⟨r, hrGα, hru, hrt₂⟩ := hGα.toIsFilter.directed huGα ht₂Gα
    have hrPα := hGα.toIsFilter.subset hrGα
    exact (hFail r hrPα (Pα.le_trans hru huq) η hη1
      ⟨fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₁, ht₁F, hGα.toIsFilter.subset ht₁Gα,
        Pα.le_trans hwr (Pα.le_trans hru hut₁)⟩,
       fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₂, ht₂g, hGα.toIsFilter.subset ht₂Gα,
        Pα.le_trans hwr hrt₂⟩⟩).elim


/-- Internal injection between `b3FinSubsetsIn` sets induced by an injection of bases. -/
theorem b3_hasInjectionIn_finSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {A κ : ZFSet.{u}} (hA : A ∈ M) (hκ : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega ⊆ κ) (hInj : HasInjectionIn M A κ) :
    HasInjectionIn M (b3FinSubsetsIn M A) κ := by
  have hFM := finSeqs_mem_of_mem (M := M) hA
  have hSM := b3FinSubsetsIn_mem (M := M) hA
  have hRanFin : ∀ (k : ℕ) (s : ZFSet.{u}), s ∈ M → ZFSet.IsFunc (zfNat.{u} k) A s →
      IsFiniteIn M (ran s) := by
    intro k
    induction k with
    | zero =>
      intro s _ hsF
      have hR0 : ran s = ∅ := ZFSet.ext fun x => ⟨fun hx => by
        obtain ⟨i, hix⟩ := mem_ran.mp hx
        exact (ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp (hsF.1 hix)).1).elim,
        fun hx => (ZFSet.notMem_empty _ hx).elim⟩
      rw [hR0]; exact isFiniteIn_empty
    | succ k ih =>
      intro s hsM hsF
      have hkM : zfNat.{u} k ∈ M :=
        TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
      let s' := restrict s (zfNat.{u} k)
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
        (ran_mem (restrict_mem hsM hkM)) (ih s' (restrict_mem hsM hkM) hs'F)
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ finSeqs A, ∃ F ∈ b3FinSubsetsIn M A,
      pr = ZFSet.pair s F ∧ (∀ x ∈ F, x ∈ ran s) ∧ (∀ x ∈ ran s, x ∈ F))
    (ZFSet.prod (finSeqs A) (b3FinSubsetsIn M A))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧
          (∀ x ∈ F, x ∈ ran s) ∧ (∀ x ∈ ran s, x ∈ F)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
          (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs A, b3FinSubsetsIn M A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFM hSM)
  have hSurj : HasSurjectionIn M (finSeqs A) (b3FinSubsetsIn M A) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun F hF => ?_⟩
    · obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
      have hsM : s ∈ M := TransitiveModel.trans hFM hs
      have hRanIn : ran s ∈ b3FinSubsetsIn M A := (mem_b3FinSubsetsIn hA).mpr ⟨ran_mem hsM,
        fun x hx => let ⟨_, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hsF.1 hix)).2,
        hRanFin k s hsM hsF⟩
      refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hRanIn⟩, s, hs, ran s,
        hRanIn, rfl, fun _ h => h, fun _ h => h⟩, fun F' hF' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hF'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
    · obtain ⟨_, hFSub, n, f, _, hfBij⟩ := (mem_b3FinSubsetsIn hA).mp hF
      have hfIn : f ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n,
        ⟨fun pr hpr => let ⟨i, hi, x, hx, hE⟩ := ZFSet.mem_prod.mp (hfBij.1.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hFSub hx⟩, hfBij.1.1.2⟩⟩
      exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hF⟩, f, hfIn, F, hF, rfl,
        fun x hx => let ⟨i, _, hix⟩ := hfBij.2.2 x hx; mem_ran.mpr ⟨i, hix⟩,
        fun x hx => let ⟨_, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hix)).2⟩⟩
  exact hasInjectionIn_trans hSM hFM hκ (hasInjectionIn_of_hasSurjectionIn hSM hFM hSurj)
    (hasInjectionIn_trans hFM (finSeqs_mem_of_mem hκ) hκ
      (hasInjectionIn_finSeqs_map hA hκ hInj)
      (hasInjectionIn_finSeqs_card hκ hκCard hWκ (finSeqs_mem_of_mem hκ)))


end Part2CSharedHelpers

end TopologyByExample.Forcing
