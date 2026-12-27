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
# Finite subsets inside a model

The set of finite subsets of a set in the model and its size.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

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

end Consequences

end TopologyByExample.Forcing
