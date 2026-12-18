/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.Examples.OCADefs

/-!
# Internal NSV Theorem 1.1 (`OCA(ℵ₁) ∧ MA(ℵ₁) → ¬ ExistsNSVTower`)

Extracted from `OCAModel` so `PFA → ¬ ExistsNSVTower` runs in parallel with Model 8.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula
/-! ## Part 2: Internal NSV Theorem 1.1 (`OCA(ℵ₁) ∧ MA(ℵ₁) → ¬ ExistsNSVTower`) -/

section Part2InternalNSV

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem oca_envOfList_mem {l : List ZFSet.{u}} (hl : ∀ p ∈ l, p ∈ M) (i : ℕ) :
    envOfList l i ∈ M := by
  induction l generalizing i with
  | nil => exact TransitiveModel.empty_mem M
  | cons a t ih =>
    cases i with
    | zero => exact hl a (List.mem_cons_self ..)
    | succ n => exact ih (fun p hp => hl p (List.mem_cons_of_mem _ hp)) n

private theorem oca_pureDelta0_ex_toDefinable3 {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable3 M (fun x y z =>
      ∃ B ∈ M, P (envCons B (envCons x (envCons y (envCons z (envOfList l)))))) := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨(.ex (φ.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 5 | n + 4 => 2 * n + 2))),
    envOfList l, oca_envOfList_mem hl, fun ρ hρ => ?_⟩
  rw [realize_ex]
  refine exists_congr fun B => and_congr_right fun hBM => ?_
  rw [realize_reindex]
  have hcomp : envCons B (interleave ρ (envOfList l)) ∘
      (fun | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 5 | n + 4 => 2 * n + 2) =
      envCons B (envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2) (envOfList l)))) := by
    funext i; rcases i with _ | _ | _ | _ | n
    · rfl
    · exact interleave_even ρ (envOfList l) 0
    · exact interleave_even ρ (envOfList l) 1
    · exact interleave_even ρ (envOfList l) 2
    · exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    rcases i with _ | _ | _ | _ | n <;>
      [exact hBM; exact hρ 0; exact hρ 1; exact hρ 2; exact oca_envOfList_mem hl n]).symm

/-- The set of strictly increasing triples `((ξ, η), μ)` in `ω₁^M`. -/
private def oca_tripleAll (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M))

private theorem mem_oca_tripleAll {t : ZFSet.{u}} :
    t ∈ oca_tripleAll M ↔
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ := by
  unfold oca_tripleAll; rw [ZFSet.mem_sep]
  refine ⟨And.right, ?_⟩
  rintro ⟨ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, hμ⟩,
    ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩

private theorem oca_tripleAll_mem : oca_tripleAll M ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ∃ μ ∈ ρ 1,
        (∃ p ∈ ρ 0, ∃ u ∈ p, ρ 0 = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧ ξ ∈ η ∧ η ∈ μ) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
       ((PureDelta0.mem 2 1).and (PureDelta0.mem 1 0)))))
  have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M] (fun z hz => by
    simp only [List.mem_singleton] at hz; exact hz ▸ h1M)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    refine exists_congr fun ξ => and_congr_right fun _ =>
      exists_congr fun η => and_congr_right fun _ =>
      exists_congr fun μ => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ Iff.rfl
    · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
    · intro hp
      exact ⟨{ZFSet.pair ξ η}, hp ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
        ZFSet.mem_singleton.mpr rfl, hp, rfl⟩)
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) h1M)

private theorem hasInjectionIn_oca_tripleAll_aleph1 :
    HasInjectionIn M (oca_tripleAll M) (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP1 := hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In
  exact hasInjectionIn_trans oca_tripleAll_mem
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) h1M) h1M
    (hasInjectionIn_of_subset oca_tripleAll_mem ZFSet.sep_subset)
    (hasInjectionIn_trans (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) h1M)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem h1M h1M) h1M h1M h1M hP1
        (hasInjectionIn_refl h1M))
      hP1)

/-- The 4-valued Baire code of a triple `((ξ, η), μ)` with respect to an `ω₁`-tower `A`:
`0` outside `W = A μ`, `1` on `W \ V`, `2` on `V \ U`, `3` on `U = A ξ ∩ A η ∩ A μ`. -/
private def oca_tripleCode (A ξ η μ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, pr = ZFSet.pair n v ∧
      ((n ∉ apply A μ ∧ v = ∅) ∨
       (n ∈ apply A μ ∧ n ∉ apply A η ∧ v = zfNat.{u} 1) ∨
       (n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∉ apply A ξ ∧ v = zfNat.{u} 2) ∨
       (n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∈ apply A ξ ∧ v = zfNat.{u} 3)))
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})

private theorem oca_tripleCode_mem_and_spec {A ξ η μ : ZFSet.{u}}
    (hAM : A ∈ M) (hξ : ξ ∈ aleph1In M) (hη : η ∈ aleph1In M) (hμ : μ ∈ aleph1In M) :
    oca_tripleCode A ξ η μ ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} ∧
    ∀ n ∈ ZFSet.omega.{u},
      (apply (oca_tripleCode A ξ η μ) n = ∅ ↔ n ∉ apply A μ) ∧
      (apply (oca_tripleCode A ξ η μ) n = zfNat.{u} 1 ↔ n ∈ apply A μ ∧ n ∉ apply A η) ∧
      (apply (oca_tripleCode A ξ η μ) n = zfNat.{u} 2 ↔
        n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∉ apply A ξ) ∧
      (apply (oca_tripleCode A ξ η μ) n = zfNat.{u} 3 ↔
        n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∈ apply A ξ) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hAξM : apply A ξ ∈ M := apply_mem hAM (hT h1M hξ)
  have hAηM : apply A η ∈ M := apply_mem hAM (hT h1M hη)
  have hAμM : apply A μ ∈ M := apply_mem hAM (hT h1M hμ)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1nM : zfNat.{u} 1 ∈ M := hT hW (zfNat_mem_omega 1)
  have h2nM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  have h3nM : zfNat.{u} 3 ∈ M := hT hW (zfNat_mem_omega 3)
  have hCodeM : oca_tripleCode A ξ η μ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ v ∈ ρ 1, ρ 0 = ZFSet.pair n v ∧
          ((n ∉ ρ 2 ∧ v = ρ 5) ∨
           (n ∈ ρ 2 ∧ n ∉ ρ 3 ∧ v = ρ 6) ∨
           (n ∈ ρ 2 ∧ n ∈ ρ 3 ∧ n ∉ ρ 4 ∧ v = ρ 7) ∨
           (n ∈ ρ 2 ∧ n ∈ ρ 3 ∧ n ∈ ρ 4 ∧ v = ρ 8))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((((PureDelta0.mem 1 4).not.and (PureDelta0.eq 0 7)).or
          (((PureDelta0.mem 1 4).and ((PureDelta0.mem 1 5).not.and (PureDelta0.eq 0 8))).or
           (((PureDelta0.mem 1 4).and ((PureDelta0.mem 1 5).and
             ((PureDelta0.mem 1 6).not.and (PureDelta0.eq 0 9)))).or
            ((PureDelta0.mem 1 4).and ((PureDelta0.mem 1 5).and
             ((PureDelta0.mem 1 6).and (PureDelta0.eq 0 10))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, apply A μ, apply A η, apply A ξ, ∅, zfNat 1, zfNat 2, zfNat 3]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hW)
  have hFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} (oca_tripleCode A ξ η μ) := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    by_cases hμn : n ∈ apply A μ
    · by_cases hηn : n ∈ apply A η
      · by_cases hξn : n ∈ apply A ξ
        · refine ⟨zfNat 3, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_omega 3⟩,
            n, hn, zfNat 3, zfNat_mem_omega 3, rfl, Or.inr (Or.inr (Or.inr ⟨hμn, hηn, hξn, rfl⟩))⟩,
            fun v hv => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hv
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hC with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h, _⟩ | ⟨_, _, _, hv⟩
          · exact (h hμn).elim
          · exact (h hηn).elim
          · exact (h hξn).elim
          · exact hv
        · refine ⟨zfNat 2, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_omega 2⟩,
            n, hn, zfNat 2, zfNat_mem_omega 2, rfl, Or.inr (Or.inr (Or.inl ⟨hμn, hηn, hξn, rfl⟩))⟩,
            fun v hv => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hv
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hC with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, _, hv⟩ | ⟨_, _, h, _⟩
          · exact (h hμn).elim
          · exact (h hηn).elim
          · exact hv
          · exact (hξn h).elim
      · refine ⟨zfNat 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_omega 1⟩,
          n, hn, zfNat 1, zfNat_mem_omega 1, rfl, Or.inr (Or.inl ⟨hμn, hηn, rfl⟩)⟩, fun v hv => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rcases hC with ⟨h, _⟩ | ⟨_, _, hv⟩ | ⟨_, h, _, _⟩ | ⟨_, h, _, _⟩
        · exact (h hμn).elim
        · exact hv
        · exact (hηn h).elim
        · exact (hηn h).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_zero⟩,
        n, hn, ∅, ZFSet.omega_zero, rfl, Or.inl ⟨hμn, rfl⟩⟩, fun v hv => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨_, hv⟩ | ⟨h, _, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _, _⟩
      · exact hv
      · exact (hμn h).elim
      · exact (hμn h).elim
      · exact (hμn h).elim
  have hNe01 : (∅ : ZFSet.{u}) ≠ zfNat.{u} 1 := fun h => by
    have := congrArg (fun z => (∅ : ZFSet.{u}) ∈ z) h
    simp [zfNat] at this
  have hNe02 : (∅ : ZFSet.{u}) ≠ zfNat.{u} 2 := fun h => by
    have := zfNat_injective (show zfNat.{u} 0 = zfNat.{u} 2 from h); omega
  have hNe03 : (∅ : ZFSet.{u}) ≠ zfNat.{u} 3 := fun h => by
    have := zfNat_injective (show zfNat.{u} 0 = zfNat.{u} 3 from h); omega
  have hNe12 : zfNat.{u} 1 ≠ zfNat.{u} 2 := fun h => by
    have := zfNat_injective h; omega
  have hNe13 : zfNat.{u} 1 ≠ zfNat.{u} 3 := fun h => by
    have := zfNat_injective h; omega
  have hNe23 : zfNat.{u} 2 ≠ zfNat.{u} 3 := fun h => by
    have := zfNat_injective h; omega
  refine ⟨(TransitiveModel.mem_funsIn hW hW).mpr ⟨hCodeM, hFunc⟩, fun n hn => ?_⟩
  have hPr := pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ hn)
  obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hPr
  obtain ⟨rfl, hVEq⟩ := ZFSet.pair_inj.mp hEq
  rw [← hVEq] at hC
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro hv; rw [hv] at hC
    rcases hC with ⟨h, _⟩ | ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩
    · exact h
    · exact (hNe01 h).elim
    · exact (hNe02 h).elim
    · exact (hNe03 h).elim
  · intro hμn
    rcases hC with ⟨_, hv⟩ | ⟨h, _, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _, _⟩
    · exact hv
    · exact (hμn h).elim
    · exact (hμn h).elim
    · exact (hμn h).elim
  · intro hv; rw [hv] at hC
    rcases hC with ⟨_, h⟩ | ⟨h1, h2, _⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩
    · exact (hNe01 h.symm).elim
    · exact ⟨h1, h2⟩
    · exact (hNe12 h).elim
    · exact (hNe13 h).elim
  · rintro ⟨h1, h2⟩
    rcases hC with ⟨h, _⟩ | ⟨_, _, hv⟩ | ⟨_, h, _, _⟩ | ⟨_, h, _, _⟩
    · exact (h h1).elim
    · exact hv
    · exact (h2 h).elim
    · exact (h2 h).elim
  · intro hv; rw [hv] at hC
    rcases hC with ⟨_, h⟩ | ⟨_, _, h⟩ | ⟨h1, h2, h3, _⟩ | ⟨_, _, _, h⟩
    · exact (hNe02 h.symm).elim
    · exact (hNe12 h.symm).elim
    · exact ⟨h1, h2, h3⟩
    · exact (hNe23 h).elim
  · rintro ⟨h1, h2, h3⟩
    rcases hC with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, _, hv⟩ | ⟨_, _, h, _⟩
    · exact (h h1).elim
    · exact (h h2).elim
    · exact hv
    · exact (h3 h).elim
  · intro hv; rw [hv] at hC
    rcases hC with ⟨_, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨h1, h2, h3, _⟩
    · exact (hNe03 h.symm).elim
    · exact (hNe13 h.symm).elim
    · exact (hNe23 h.symm).elim
    · exact ⟨h1, h2, h3⟩
  · rintro ⟨h1, h2, h3⟩
    rcases hC with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, h, _⟩ | ⟨_, _, _, hv⟩
    · exact (h h1).elim
    · exact (h h2).elim
    · exact (h h3).elim
    · exact hv

private theorem oca_tripleCode_inj {A ξ₁ η₁ μ₁ ξ₂ η₂ μ₂ : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hξ₁ : ξ₁ ∈ aleph1In M) (hη₁ : η₁ ∈ aleph1In M) (hμ₁ : μ₁ ∈ aleph1In M)
    (h1a : ξ₁ ∈ η₁) (h1b : η₁ ∈ μ₁)
    (hξ₂ : ξ₂ ∈ aleph1In M) (hη₂ : η₂ ∈ aleph1In M) (hμ₂ : μ₂ ∈ aleph1In M)
    (h2a : ξ₂ ∈ η₂) (h2b : η₂ ∈ μ₂)
    (hEq : oca_tripleCode A ξ₁ η₁ μ₁ = oca_tripleCode A ξ₂ η₂ μ₂) :
    ξ₁ = ξ₂ ∧ η₁ = η₂ ∧ μ₁ = μ₂ := by
  have hS1 := (oca_tripleCode_mem_and_spec hAM hξ₁ hη₁ hμ₁).2
  have hS2 := (oca_tripleCode_mem_and_spec hAM hξ₂ hη₂ hμ₂).2
  have hAsub : ∀ α ∈ aleph1In M, apply A α ⊆ ZFSet.omega.{u} := fun α hα => by
    have hPr := pair_apply_mem (isFunction_of_isFunc hATower.1)
      ((dom_eq_of_isFunc hATower.1).symm ▸ hα)
    exact ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp
      (ZFSet.pair_mem_prod.mp (hATower.1.1 hPr)).2).2
  have hOrdEq : ∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M,
      AlmostSubset (apply A α) (apply A β) → AlmostSubset (apply A β) (apply A α) → α = β := by
    intro α hα β hβ hab hba
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
        (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
    · exact ((hATower.2.2 α hα β hβ hlt).2 hba).elim
    · rfl
    · exact ((hATower.2.2 β hβ α hα hgt).2 hab).elim
  have hW : apply A μ₁ = apply A μ₂ := by
    ext n; constructor
    · intro hn
      have hnW := hAsub μ₁ hμ₁ hn
      by_contra hn2
      exact ((hS1 n hnW).1.mp (hEq ▸ (hS2 n hnW).1.mpr hn2)) hn
    · intro hn
      have hnW := hAsub μ₂ hμ₂ hn
      by_contra hn1
      exact ((hS2 n hnW).1.mp (hEq.symm ▸ (hS1 n hnW).1.mpr hn1)) hn
  have hμEq : μ₁ = μ₂ := hOrdEq μ₁ hμ₁ μ₂ hμ₂
    (by rw [hW]; exact ⟨∅, ZFSet.omega_zero, fun _ h _ => h⟩)
    (by rw [hW]; exact ⟨∅, ZFSet.omega_zero, fun _ h _ => h⟩)
  have hV : apply A η₁ ∩ apply A μ₁ = apply A η₂ ∩ apply A μ₂ := by
    ext n; simp only [ZFSet.mem_inter]; constructor
    · rintro ⟨hηn, hμn⟩
      have hnW := hAsub μ₁ hμ₁ hμn
      have hμ2 : n ∈ apply A μ₂ := hW ▸ hμn
      by_cases hξn : n ∈ apply A ξ₁
      · have h3 := (hS2 n hnW).2.2.2.mp (hEq ▸ (hS1 n hnW).2.2.2.mpr ⟨hμn, hηn, hξn⟩)
        exact ⟨h3.2.1, hμ2⟩
      · have h2 := (hS2 n hnW).2.2.1.mp (hEq ▸ (hS1 n hnW).2.2.1.mpr ⟨hμn, hηn, hξn⟩)
        exact ⟨h2.2.1, hμ2⟩
    · rintro ⟨hηn, hμn⟩
      have hnW := hAsub μ₂ hμ₂ hμn
      have hμ1 : n ∈ apply A μ₁ := hW.symm ▸ hμn
      by_cases hξn : n ∈ apply A ξ₂
      · have h3 := (hS1 n hnW).2.2.2.mp (hEq.symm ▸ (hS2 n hnW).2.2.2.mpr ⟨hμn, hηn, hξn⟩)
        exact ⟨h3.2.1, hμ1⟩
      · have h2 := (hS1 n hnW).2.2.1.mp (hEq.symm ▸ (hS2 n hnW).2.2.1.mpr ⟨hμn, hηn, hξn⟩)
        exact ⟨h2.2.1, hμ1⟩
  have hηEq : η₁ = η₂ := by
    obtain ⟨N₁, hN₁W, hN₁⟩ := (hATower.2.2 η₁ hη₁ μ₁ hμ₁ h1b).1
    obtain ⟨N₂, hN₂W, hN₂⟩ := (hATower.2.2 η₂ hη₂ μ₂ hμ₂ h2b).1
    refine hOrdEq η₁ hη₁ η₂ hη₂ ⟨N₁, hN₁W, fun n hn hlt => ?_⟩ ⟨N₂, hN₂W, fun n hn hlt => ?_⟩
    · have hInV : n ∈ apply A η₁ ∩ apply A μ₁ := ZFSet.mem_inter.mpr ⟨hn, hN₁ n hn hlt⟩
      exact (ZFSet.mem_inter.mp (hV ▸ hInV)).1
    · have hInV : n ∈ apply A η₂ ∩ apply A μ₂ := ZFSet.mem_inter.mpr ⟨hn, hN₂ n hn hlt⟩
      exact (ZFSet.mem_inter.mp (hV.symm ▸ hInV)).1
  have hU : apply A ξ₁ ∩ apply A η₁ ∩ apply A μ₁ = apply A ξ₂ ∩ apply A η₂ ∩ apply A μ₂ := by
    ext n; simp only [ZFSet.mem_inter]; constructor
    · rintro ⟨⟨hξn, hηn⟩, hμn⟩
      have hnW := hAsub μ₁ hμ₁ hμn
      have h3 := (hS2 n hnW).2.2.2.mp (hEq ▸ (hS1 n hnW).2.2.2.mpr ⟨hμn, hηn, hξn⟩)
      exact ⟨⟨h3.2.2, h3.2.1⟩, h3.1⟩
    · rintro ⟨⟨hξn, hηn⟩, hμn⟩
      have hnW := hAsub μ₂ hμ₂ hμn
      have h3 := (hS1 n hnW).2.2.2.mp (hEq.symm ▸ (hS2 n hnW).2.2.2.mpr ⟨hμn, hηn, hξn⟩)
      exact ⟨⟨h3.2.2, h3.2.1⟩, h3.1⟩
  have hξEq : ξ₁ = ξ₂ := by
    have h1c : ξ₁ ∈ μ₁ := (isOrdinal_aleph1In.mem hμ₁).isTransitive _ h1b h1a
    have h2c : ξ₂ ∈ μ₂ := (isOrdinal_aleph1In.mem hμ₂).isTransitive _ h2b h2a
    obtain ⟨N₁a, hN₁aW, hN₁a⟩ := (hATower.2.2 ξ₁ hξ₁ η₁ hη₁ h1a).1
    obtain ⟨N₁b, hN₁bW, hN₁b⟩ := (hATower.2.2 ξ₁ hξ₁ μ₁ hμ₁ h1c).1
    obtain ⟨N₂a, hN₂aW, hN₂a⟩ := (hATower.2.2 ξ₂ hξ₂ η₂ hη₂ h2a).1
    obtain ⟨N₂b, hN₂bW, hN₂b⟩ := (hATower.2.2 ξ₂ hξ₂ μ₂ hμ₂ h2c).1
    have hMaxW : ∀ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
        ∃ c ∈ ZFSet.omega.{u}, (a ∈ c ∨ a = c) ∧ (b ∈ c ∨ b = c) := fun a ha b hb => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ha) (isOrdinal_omega.mem hb) with
        hlt | rfl | hgt
      · exact ⟨b, hb, Or.inl hlt, Or.inr rfl⟩
      · exact ⟨a, ha, Or.inr rfl, Or.inr rfl⟩
      · exact ⟨a, ha, Or.inr rfl, Or.inl hgt⟩
    obtain ⟨M₁, hM₁W, hM₁a, hM₁b⟩ := hMaxW N₁a hN₁aW N₁b hN₁bW
    obtain ⟨M₂, hM₂W, hM₂a, hM₂b⟩ := hMaxW N₂a hN₂aW N₂b hN₂bW
    refine hOrdEq ξ₁ hξ₁ ξ₂ hξ₂ ⟨M₁, hM₁W, fun n hn hlt => ?_⟩ ⟨M₂, hM₂W, fun n hn hlt => ?_⟩
    · have ha : N₁a ∈ n := hM₁a.elim (fun h =>
        (isOrdinal_omega.mem (hAsub ξ₁ hξ₁ hn)).isTransitive _ hlt h) (· ▸ hlt)
      have hb : N₁b ∈ n := hM₁b.elim (fun h =>
          (isOrdinal_omega.mem (hAsub ξ₁ hξ₁ hn)).isTransitive _ hlt h) (· ▸ hlt)
      have hInU : n ∈ apply A ξ₁ ∩ apply A η₁ ∩ apply A μ₁ :=
        ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hn, hN₁a n hn ha⟩, hN₁b n hn hb⟩
      exact (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp (hU ▸ hInU)).1).1
    · have ha : N₂a ∈ n := hM₂a.elim (fun h =>
        (isOrdinal_omega.mem (hAsub ξ₂ hξ₂ hn)).isTransitive _ hlt h) (· ▸ hlt)
      have hb : N₂b ∈ n := hM₂b.elim (fun h =>
          (isOrdinal_omega.mem (hAsub ξ₂ hξ₂ hn)).isTransitive _ hlt h) (· ▸ hlt)
      have hInU : n ∈ apply A ξ₂ ∩ apply A η₂ ∩ apply A μ₂ :=
        ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hn, hN₂a n hn ha⟩, hN₂b n hn hb⟩
      exact (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp (hU.symm ▸ hInU)).1).1
  exact ⟨hξEq, hηEq, hμEq⟩

/-- Directed NSV edge relation on `ω^ω`: `(∃ n ∈ ω, p(n) = 2 ∧ q(n) = 1)` and
`(∃ m ∈ ω, q(m) = 3 ∧ p(m) = 0)`. -/
private def oca_nsvEdge (p q : ZFSet.{u}) : Prop :=
  (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n (zfNat.{u} 2) ∈ p ∧ ZFSet.pair n (zfNat.{u} 1) ∈ q) ∧
  (∃ m ∈ ZFSet.omega.{u}, ZFSet.pair m (zfNat.{u} 3) ∈ q ∧ ZFSet.pair m ∅ ∈ p)

/-- The symmetric open basis `B ⊆ (ω^{<ω}) × (ω^{<ω})` for the NSV coloring. -/
private def oca_nsvBasis : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
      pr = ZFSet.pair s t ∧ (oca_nsvEdge s t ∨ oca_nsvEdge t s))
    (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))

private theorem oca_nsvBasis_mem : oca_nsvBasis.{u} ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT := TransitiveModel.trans (M := M)
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hEdge (pI qI wI z0I z1I z2I z3I : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∃ n ∈ ρ wI, ZFSet.pair n (ρ z2I) ∈ ρ pI ∧ ZFSet.pair n (ρ z1I) ∈ ρ qI) ∧
      (∃ m ∈ ρ wI, ZFSet.pair m (ρ z3I) ∈ ρ qI ∧ ZFSet.pair m (ρ z0I) ∈ ρ pI)) :=
    (PureDelta0.bex wI ((PureDelta0.pair_mem 0 (z2I + 1) (pI + 1)).and
      (PureDelta0.pair_mem 0 (z1I + 1) (qI + 1)))).and
    (PureDelta0.bex wI ((PureDelta0.pair_mem 0 (z3I + 1) (qI + 1)).and
      (PureDelta0.pair_mem 0 (z0I + 1) (pI + 1))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ρ 0 = ZFSet.pair s t ∧
        (((∃ n ∈ ρ 2, ZFSet.pair n (ρ 5) ∈ s ∧ ZFSet.pair n (ρ 4) ∈ t) ∧
          (∃ m ∈ ρ 2, ZFSet.pair m (ρ 6) ∈ t ∧ ZFSet.pair m (ρ 3) ∈ s)) ∨
         ((∃ n ∈ ρ 2, ZFSet.pair n (ρ 5) ∈ t ∧ ZFSet.pair n (ρ 4) ∈ s) ∧
          (∃ m ∈ ρ 2, ZFSet.pair m (ρ 6) ∈ s ∧ ZFSet.pair m (ρ 3) ∈ t)))) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      ((hEdge 1 0 4 5 6 7 8).or (hEdge 0 1 4 5 6 7 8))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, ∅, zfNat 1, zfNat 2, zfNat 3] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hFS
      · exact hW
      · exact TransitiveModel.empty_mem M
      · exact hT hW (zfNat_mem_omega 1)
      · exact hT hW (zfNat_mem_omega 2)
      · exact hT hW (zfNat_mem_omega 3))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsvEdge]) (TransitiveModel.prod_mem hFS hFS)

private theorem oca_nsvBasis_symm : OCABasisSymm oca_nsvBasis.{u} := by
  intro s t hst
  obtain ⟨_, s', hs', t', ht', hEq, hE⟩ := ZFSet.mem_sep.mp hst
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht', hs'⟩, t, ht', s, hs', rfl, hE.symm⟩

private theorem oca_openPair_nsvBasis_iff {p q : ZFSet.{u}}
    (hp : p ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hq : q ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) :
    OCAOpenPair oca_nsvBasis.{u} p q ↔ oca_nsvEdge p q ∨ oca_nsvEdge q p := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hpF := ((TransitiveModel.mem_funsIn hW hW).mp hp).2
  have hqF := ((TransitiveModel.mem_funsIn hW hW).mp hq).2
  constructor
  · rintro ⟨s, _, t, _, hst, hsp, htq⟩
    obtain ⟨_, s', _, t', _, hEq, hE⟩ := ZFSet.mem_sep.mp hst
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases hE with ⟨⟨n, hn, h1, h2⟩, ⟨m, hm, h3, h4⟩⟩ | ⟨⟨n, hn, h1, h2⟩, ⟨m, hm, h3, h4⟩⟩
    · exact Or.inl ⟨⟨n, hn, hsp h1, htq h2⟩, ⟨m, hm, htq h3, hsp h4⟩⟩
    · exact Or.inr ⟨⟨n, hn, htq h1, hsp h2⟩, ⟨m, hm, hsp h3, htq h4⟩⟩
  · intro hE
    have hMk : ∀ {a b : ZFSet.{u}}, ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} a →
        ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b → oca_nsvEdge a b →
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          oca_nsvEdge s t ∧ s ⊆ a ∧ t ⊆ b := by
      intro a b haF hbF ⟨⟨n, hn, h1, h2⟩, ⟨m, hm, h3, h4⟩⟩
      obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨km, rfl⟩ := mem_omega_iff.mp hm
      let K := max kn km + 1
      let s := restrict a (zfNat.{u} K)
      let t := restrict b (zfNat.{u} K)
      have hsIn : s ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨zfNat K, zfNat_mem_omega K,
        ⟨fun pr hpr => by
          obtain ⟨hp', i, hi, v, rfl⟩ := mem_restrict.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (haF.1 hp')).2⟩,
         fun i hi => by
          obtain ⟨v, hiv, hu⟩ := haF.2 i (isOrdinal_omega.isTransitive _ (zfNat_mem_omega K) hi)
          exact ⟨v, mem_restrict.mpr ⟨hiv, i, hi, v, rfl⟩,
            fun v' hv' => hu v' (mem_restrict.mp hv').1⟩⟩⟩
      have htIn : t ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨zfNat K, zfNat_mem_omega K,
        ⟨fun pr hpr => by
          obtain ⟨hp', i, hi, v, rfl⟩ := mem_restrict.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hbF.1 hp')).2⟩,
         fun i hi => by
          obtain ⟨v, hiv, hu⟩ := hbF.2 i (isOrdinal_omega.isTransitive _ (zfNat_mem_omega K) hi)
          exact ⟨v, mem_restrict.mpr ⟨hiv, i, hi, v, rfl⟩,
            fun v' hv' => hu v' (mem_restrict.mp hv').1⟩⟩⟩
      have hknK : zfNat.{u} kn ∈ zfNat.{u} K := zfNat_mem_iff.mpr (by omega)
      have hkmK : zfNat.{u} km ∈ zfNat.{u} K := zfNat_mem_iff.mpr (by omega)
      exact ⟨s, hsIn, t, htIn,
        ⟨⟨zfNat kn, zfNat_mem_omega kn, mem_restrict.mpr ⟨h1, _, hknK, _, rfl⟩,
            mem_restrict.mpr ⟨h2, _, hknK, _, rfl⟩⟩,
         ⟨zfNat km, zfNat_mem_omega km, mem_restrict.mpr ⟨h3, _, hkmK, _, rfl⟩,
            mem_restrict.mpr ⟨h4, _, hkmK, _, rfl⟩⟩⟩,
        fun z hz => (mem_restrict.mp hz).1, fun z hz => (mem_restrict.mp hz).1⟩
    rcases hE with h | h
    · obtain ⟨s, hs, t, ht, hst, hsp, htq⟩ := hMk hpF hqF h
      exact ⟨s, hs, t, ht, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, s, hs, t, ht,
        rfl, Or.inl hst⟩, hsp, htq⟩
    · obtain ⟨s, hs, t, ht, hst, hsq, htp⟩ := hMk hqF hpF h
      exact ⟨t, ht, s, hs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, t, ht, s, hs,
        rfl, Or.inr hst⟩, htp, hsq⟩

/-- The coding map `oca_tripleAll M → omegaFunsIn M` for an `ω₁`-tower `A`. -/
private def oca_nsvCodeMap (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr =>
    ∃ t ∈ oca_tripleAll M, ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u},
      pr = ZFSet.pair t f ∧
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ f = oca_tripleCode A ξ η μ)
    (ZFSet.prod (oca_tripleAll M) (TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}))

private theorem oca_nsvCodeMap_mem_and_inj {A : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A) :
    oca_nsvCodeMap M A ∈ M ∧
    IsInjection (oca_tripleAll M) (TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
      (oca_nsvCodeMap M A) ∧
    ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ μ ∈ aleph1In M, ξ ∈ η → η ∈ μ →
      apply (oca_nsvCodeMap M A) (ZFSet.pair (ZFSet.pair ξ η) μ) = oca_tripleCode A ξ η μ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hTM : oca_tripleAll M ∈ M := oca_tripleAll_mem
  have hBWM : TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} ∈ M :=
    TransitiveModel.funsIn_mem hW hW
  have hAppIff : ∀ α n, (∃ a ∈ ran A, ZFSet.pair α a ∈ A ∧ n ∈ a) ↔ n ∈ apply A α := by
    intro α n; simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
    exact ⟨fun ⟨a, ha, hαa, hna⟩ => ⟨a, ⟨ha, hαa⟩, hna⟩,
      fun ⟨a, ⟨ha, hαa⟩, hna⟩ => ⟨a, ha, hαa, hna⟩⟩
  have hMapM : oca_nsvCodeMap M A ∈ M := by
    have hMemApp (nI αI AI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ran (ρ AI), ZFSet.pair (ρ αI) a ∈ ρ AI ∧ ρ nI ∈ a) :=
      PureDelta0.bex_ran AI ((PureDelta0.pair_mem (αI + 1) 0 (AI + 1)).and
        (PureDelta0.mem (nI + 1) 0))
    have hIsTrip (tI ξI ηI μI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ tI, ∃ u ∈ q, ρ tI = ZFSet.pair u (ρ μI) ∧ u = ZFSet.pair (ρ ξI) (ρ ηI)) :=
      PureDelta0.bex tI (PureDelta0.bex 0
        ((PureDelta0.isPair 0 (μI + 2) (tI + 2)).and (PureDelta0.isPair (ξI + 2) (ηI + 2) 0)))
    -- Params: `1=T, 2=BW, 3=ω₁, 4=ω, 5=A, 6=0, 7=1, 8=2, 9=3`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair t f ∧
          ∃ ξ ∈ ρ 3, ∃ η ∈ ρ 3, ∃ μ ∈ ρ 3,
            (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧
            ∀ n ∈ ρ 4,
              ((¬ (∃ a ∈ ran (ρ 5), ZFSet.pair μ a ∈ ρ 5 ∧ n ∈ a) → ZFSet.pair n (ρ 6) ∈ f) ∧
               ((∃ a ∈ ran (ρ 5), ZFSet.pair μ a ∈ ρ 5 ∧ n ∈ a) →
                ¬ (∃ a ∈ ran (ρ 5), ZFSet.pair η a ∈ ρ 5 ∧ n ∈ a) → ZFSet.pair n (ρ 7) ∈ f) ∧
               ((∃ a ∈ ran (ρ 5), ZFSet.pair μ a ∈ ρ 5 ∧ n ∈ a) →
                (∃ a ∈ ran (ρ 5), ZFSet.pair η a ∈ ρ 5 ∧ n ∈ a) →
                ¬ (∃ a ∈ ran (ρ 5), ZFSet.pair ξ a ∈ ρ 5 ∧ n ∈ a) → ZFSet.pair n (ρ 8) ∈ f) ∧
               ((∃ a ∈ ran (ρ 5), ZFSet.pair μ a ∈ ρ 5 ∧ n ∈ a) →
                (∃ a ∈ ran (ρ 5), ZFSet.pair η a ∈ ρ 5 ∧ n ∈ a) →
                (∃ a ∈ ran (ρ 5), ZFSet.pair ξ a ∈ ρ 5 ∧ n ∈ a) → ZFSet.pair n (ρ 9) ∈ f))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 7 ((hIsTrip 4 2 1 0).and
          (PureDelta0.ball 9
            (((hMemApp 0 1 11).not.imp (PureDelta0.pair_mem 0 12 4)).and
             (((hMemApp 0 1 11).imp ((hMemApp 0 2 11).not.imp (PureDelta0.pair_mem 0 13 4))).and
              (((hMemApp 0 1 11).imp ((hMemApp 0 2 11).imp
                ((hMemApp 0 3 11).not.imp (PureDelta0.pair_mem 0 14 4)))).and
               ((hMemApp 0 1 11).imp ((hMemApp 0 2 11).imp
                ((hMemApp 0 3 11).imp (PureDelta0.pair_mem 0 15 4))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [oca_tripleAll M, TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u},
       aleph1In M, ZFSet.omega.{u}, A, ∅, zfNat 1, zfNat 2, zfNat 3] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hTM
        · exact hBWM
        · exact h1M
        · exact hW
        · exact hAM
        · exact TransitiveModel.empty_mem M
        · exact hT hW (zfNat_mem_omega 1)
        · exact hT hW (zfNat_mem_omega 2)
        · exact hT hW (zfNat_mem_omega 3))
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hTM hBWM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      hAppIff]
    refine exists_congr fun t => and_congr_right fun _ =>
      exists_congr fun f => and_congr_right fun hfBW => and_congr_right fun _ =>
      exists_congr fun ξ => and_congr_right fun hξ =>
      exists_congr fun η => and_congr_right fun hη =>
      exists_congr fun μ => and_congr_right fun hμ => ?_
    have hTr : (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ↔
        t = ZFSet.pair (ZFSet.pair ξ η) μ :=
      ⟨fun ⟨_, _, u, _, ht, hu⟩ => hu ▸ ht,
       fun ht => ⟨{ZFSet.pair ξ η}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
         ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩
    rw [hTr]; refine and_congr_right fun _ => ?_
    have hSpec := oca_tripleCode_mem_and_spec hAM hξ hη hμ
    have hfFunc := ((TransitiveModel.mem_funsIn hW hW).mp hfBW).2
    have hcFunc := ((TransitiveModel.mem_funsIn hW hW).mp hSpec.1).2
    constructor
    · intro hAll
      ext pr; constructor
      · intro hpr
        obtain ⟨n, hn, v, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpr)
        have hPrC := pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hn)
        have hvEq : v = apply (oca_tripleCode A ξ η μ) n := by
          obtain ⟨h0, h1, h2, h3⟩ := hAll n hn
          by_cases hμn : n ∈ apply A μ
          · by_cases hηn : n ∈ apply A η
            · by_cases hξn : n ∈ apply A ξ
              · rw [(hSpec.2 n hn).2.2.2.mpr ⟨hμn, hηn, hξn⟩]
                exact (isFunction_of_isFunc hfFunc).2 n v _ hpr (h3 hμn hηn hξn)
              · rw [(hSpec.2 n hn).2.2.1.mpr ⟨hμn, hηn, hξn⟩]
                exact (isFunction_of_isFunc hfFunc).2 n v _ hpr (h2 hμn hηn hξn)
            · rw [(hSpec.2 n hn).2.1.mpr ⟨hμn, hηn⟩]
              exact (isFunction_of_isFunc hfFunc).2 n v _ hpr (h1 hμn hηn)
          · rw [(hSpec.2 n hn).1.mpr hμn]
            exact (isFunction_of_isFunc hfFunc).2 n v _ hpr (h0 hμn)
        exact hvEq ▸ hPrC
      · intro hpr
        obtain ⟨n, hn, v, _, rfl⟩ := ZFSet.mem_prod.mp (hcFunc.1 hpr)
        have hvEq : apply (oca_tripleCode A ξ η μ) n = v :=
          apply_eq_of_mem (isFunction_of_isFunc hcFunc) hpr
        obtain ⟨h0, h1, h2, h3⟩ := hAll n hn
        by_cases hμn : n ∈ apply A μ
        · by_cases hηn : n ∈ apply A η
          · by_cases hξn : n ∈ apply A ξ
            · rw [← hvEq, (hSpec.2 n hn).2.2.2.mpr ⟨hμn, hηn, hξn⟩]; exact h3 hμn hηn hξn
            · rw [← hvEq, (hSpec.2 n hn).2.2.1.mpr ⟨hμn, hηn, hξn⟩]; exact h2 hμn hηn hξn
          · rw [← hvEq, (hSpec.2 n hn).2.1.mpr ⟨hμn, hηn⟩]; exact h1 hμn hηn
        · rw [← hvEq, (hSpec.2 n hn).1.mpr hμn]; exact h0 hμn
    · rintro rfl n hn
      have hPrC := pair_apply_mem (isFunction_of_isFunc hcFunc)
        ((dom_eq_of_isFunc hcFunc).symm ▸ hn)
      refine ⟨fun hμn => ((hSpec.2 n hn).1.mpr hμn) ▸ hPrC,
        fun hμn hηn => ((hSpec.2 n hn).2.1.mpr ⟨hμn, hηn⟩) ▸ hPrC,
        fun hμn hηn hξn => ((hSpec.2 n hn).2.2.1.mpr ⟨hμn, hηn, hξn⟩) ▸ hPrC,
        fun hμn hηn hξn => ((hSpec.2 n hn).2.2.2.mpr ⟨hμn, hηn, hξn⟩) ▸ hPrC⟩
  have hFunc : ZFSet.IsFunc (oca_tripleAll M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) (oca_nsvCodeMap M A) := by
    refine ⟨ZFSet.sep_subset, fun t ht => ?_⟩
    obtain ⟨ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩ := mem_oca_tripleAll.mp ht
    have hCodeIn := (oca_tripleCode_mem_and_spec hAM hξ hη hμ).1
    refine ⟨oca_tripleCode A ξ η μ,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hCodeIn⟩, _, ht, _, hCodeIn, rfl,
        ξ, hξ, η, hη, μ, hμ, rfl, rfl⟩,
      fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, ξ', _, η', _, μ', _, htEq, hf'Eq⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp htEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    exact hf'Eq
  refine ⟨hMapM, ⟨hFunc, fun t₁ ht₁ t₂ ht₂ f _ h1 h2 => ?_⟩, fun ξ hξ η hη μ hμ h1 h2 => ?_⟩
  · obtain ⟨_, _, _, _, _, hEq1, ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, ht₁Eq, hf1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, _, _, _, hEq2, ξ₂, hξ₂, η₂, hη₂, μ₂, hμ₂, ht₂Eq, hf2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    obtain ⟨ξ₁', _, η₁', _, μ₁', _, ht₁', h1a, h1b⟩ := mem_oca_tripleAll.mp ht₁
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans ht₁')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    obtain ⟨ξ₂', _, η₂', _, μ₂', _, ht₂', h2a, h2b⟩ := mem_oca_tripleAll.mp ht₂
    obtain ⟨h02, rfl⟩ := ZFSet.pair_inj.mp (ht₂Eq.symm.trans ht₂')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h02
    obtain ⟨rfl, rfl, rfl⟩ := oca_tripleCode_inj hAM hATower hξ₁ hη₁ hμ₁ h1a h1b
      hξ₂ hη₂ hμ₂ h2a h2b (hf1.symm.trans hf2)
    rw [ht₁Eq, ht₂Eq]
  · have ht : ZFSet.pair (ZFSet.pair ξ η) μ ∈ oca_tripleAll M :=
      mem_oca_tripleAll.mpr ⟨ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩
    have hCodeIn := (oca_tripleCode_mem_and_spec hAM hξ hη hμ).1
    exact apply_eq_of_mem (isFunction_of_isFunc hFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hCodeIn⟩, _, ht, _, hCodeIn, rfl,
        ξ, hξ, η, hη, μ, hμ, rfl, rfl⟩)

private theorem oca_omega_max {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u})
    (hb : b ∈ ZFSet.omega.{u}) :
    ∃ c ∈ ZFSet.omega.{u}, (a ∈ c ∨ a = c) ∧ (b ∈ c ∨ b = c) := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ha) (isOrdinal_omega.mem hb) with
    hlt | rfl | hgt
  · exact ⟨b, hb, Or.inl hlt, Or.inr rfl⟩
  · exact ⟨a, ha, Or.inr rfl, Or.inr rfl⟩
  · exact ⟨a, ha, Or.inr rfl, Or.inl hgt⟩

private theorem oca_omega_trans {a b c : ZFSet.{u}} (hc : c ∈ ZFSet.omega.{u})
    (hab : a ∈ b ∨ a = b) (hbc : b ∈ c) : a ∈ c :=
  hab.elim (fun h => (isOrdinal_omega.mem hc).isTransitive _ hbc h) (fun h => h ▸ hbc)

private theorem oca_aleph1_trans {a b c : ZFSet.{u}} (hc : c ∈ aleph1In M)
    (hab : a ∈ b ∨ a = b) (hbc : b ∈ c) : a ∈ c :=
  hab.elim (fun h => (isOrdinal_aleph1In.mem hc).isTransitive _ hbc h) (fun h => h ▸ hbc)

private theorem oca_tower_mem_omega {A α n : ZFSet.{u}} (hATower : IsIncOmega1TowerIn M A)
    (hα : α ∈ aleph1In M) (hn : n ∈ apply A α) : n ∈ ZFSet.omega.{u} := by
  have hPr := pair_apply_mem (isFunction_of_isFunc hATower.1)
    ((dom_eq_of_isFunc hATower.1).symm ▸ hα)
  exact ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp
    (ZFSet.pair_mem_prod.mp (hATower.1.1 hPr)).2).2 hn

/-- Auxiliary witness predicate for `oca_nsv_half2_contradiction`. -/
private def oca_nsv_half2_hasWit (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C k n μ : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ∈ η ∧ η ∈ μ ∧
    oca_tripleCode A ξ η μ ∈ apply C k ∧
    n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∉ apply A ξ

private theorem oca_nsv_memApp_pd (nI αI AI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    ∃ a ∈ ran (ρ AI), ZFSet.pair (ρ αI) a ∈ ρ AI ∧ ρ nI ∈ a) :=
  PureDelta0.bex_ran AI ((PureDelta0.pair_mem (αI + 1) 0 (AI + 1)).and
    (PureDelta0.mem (nI + 1) 0))

theorem oca_nsv_appIff (B α n : ZFSet.{u}) :
    (∃ a ∈ ran B, ZFSet.pair α a ∈ B ∧ n ∈ a) ↔ n ∈ apply B α := by
  simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
  exact ⟨fun ⟨a, ha, hαa, hna⟩ => ⟨a, ⟨ha, hαa⟩, hna⟩,
    fun ⟨a, ⟨ha, hαa⟩, hna⟩ => ⟨a, ha, hαa, hna⟩⟩

private theorem oca_nsv_half2_witPD (kI nI μI w1I tI mI cI aI : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ ξ ∈ ρ w1I, ∃ η ∈ ρ w1I, ξ ∈ η ∧ η ∈ ρ μI ∧
        (∃ t ∈ ρ tI,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u (ρ μI) ∧ u = ZFSet.pair ξ η) ∧
          ∃ f ∈ ran (ρ mI), ZFSet.pair t f ∈ ρ mI ∧
            ∃ c ∈ ran (ρ cI), ZFSet.pair (ρ kI) c ∈ ρ cI ∧ f ∈ c) ∧
        (∃ a ∈ ran (ρ aI), ZFSet.pair (ρ μI) a ∈ ρ aI ∧ ρ nI ∈ a) ∧
        (∃ a ∈ ran (ρ aI), ZFSet.pair η a ∈ ρ aI ∧ ρ nI ∈ a) ∧
        ¬ (∃ a ∈ ran (ρ aI), ZFSet.pair ξ a ∈ ρ aI ∧ ρ nI ∈ a)) :=
  PureDelta0.bex w1I (PureDelta0.bex (w1I + 1)
    ((PureDelta0.mem 1 0).and ((PureDelta0.mem 0 (μI + 2)).and
      ((PureDelta0.bex (tI + 2)
        ((PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 (μI + 5) 2).and (PureDelta0.isPair 4 3 0)))).and
         (PureDelta0.bex_ran (mI + 3)
          ((PureDelta0.pair_mem 1 0 (mI + 4)).and
           (PureDelta0.bex_ran (cI + 4)
            ((PureDelta0.pair_mem (kI + 5) 0 (cI + 5)).and (PureDelta0.mem 1 0))))))).and
       ((oca_nsv_memApp_pd (nI + 2) (μI + 2) (aI + 2)).and
        ((oca_nsv_memApp_pd (nI + 2) 0 (aI + 2)).and
          (oca_nsv_memApp_pd (nI + 2) 1 (aI + 2)).not))))))

private theorem oca_nsv_half2_witIff {A C : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A) :
    ∀ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ μ ∈ aleph1In M,
      (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ∈ η ∧ η ∈ μ ∧
          (∃ t ∈ oca_tripleAll M,
            (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧
            ∃ f ∈ ran (oca_nsvCodeMap M A), ZFSet.pair t f ∈ oca_nsvCodeMap M A ∧
              ∃ c ∈ ran C, ZFSet.pair k c ∈ C ∧ f ∈ c) ∧
          (∃ a ∈ ran A, ZFSet.pair μ a ∈ A ∧ n ∈ a) ∧
          (∃ a ∈ ran A, ZFSet.pair η a ∈ A ∧ n ∈ a) ∧
          ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ n ∈ a)) ↔
      oca_nsv_half2_hasWit M A C k n μ := by
  obtain ⟨_, hMapInj, hMapApply⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  intro k _ n _ μ hμ
  simp only [oca_nsv_half2_hasWit, oca_nsv_appIff]
  refine exists_congr fun ξ => and_congr_right fun hξ =>
    exists_congr fun η => and_congr_right fun hη =>
    and_congr_right fun h1 => and_congr_right fun h2 =>
    and_congr_left fun _ => ?_
  have ht : ZFSet.pair (ZFSet.pair ξ η) μ ∈ oca_tripleAll M :=
    mem_oca_tripleAll.mpr ⟨ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩
  have hPr := pair_apply_mem (isFunction_of_isFunc hMapInj.1)
    ((dom_eq_of_isFunc hMapInj.1).symm ▸ ht)
  rw [hMapApply ξ hξ η hη μ hμ h1 h2] at hPr
  constructor
  · rintro ⟨t, _, ⟨_, _, u, _, htEq, hu⟩, f, _, htf, hc⟩
    rw [hu] at htEq; rw [htEq] at htf
    have hfEq : f = oca_tripleCode A ξ η μ :=
      (isFunction_of_isFunc hMapInj.1).2 _ f _ htf hPr
    exact hfEq ▸ hc
  · intro hIn
    exact ⟨ZFSet.pair (ZFSet.pair ξ η) μ, ht,
      ⟨{ZFSet.pair ξ η}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
        ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩,
      oca_tripleCode A ξ η μ, mem_ran.mpr ⟨_, hPr⟩, hPr, hIn⟩

private theorem oca_nsv_half2_bound {A C : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A) (hCM : C ∈ M) :
    ∃ αStar ∈ aleph1In M, ∀ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ μ ∈ aleph1In M,
      oca_nsv_half2_hasWit M A C k n μ →
        ∃ μ₀ ∈ αStar, oca_nsv_half2_hasWit M A C k n μ₀ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, _, _⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  have hWitIff := oca_nsv_half2_witIff (C := C) hAM hATower
  let gMin := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      ∃ μ ∈ aleph1In M, pr = ZFSet.pair (ZFSet.pair k n) μ ∧
        oca_nsv_half2_hasWit M A C k n μ ∧ ∀ μ' ∈ μ, ¬ oca_nsv_half2_hasWit M A C k n μ')
    (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (aleph1In M))
  have hgMinM : gMin ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4
        ((PureDelta0.bex 3 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
         ((oca_nsv_half2_witPD 2 1 0 5 6 7 8 9).and
          (PureDelta0.ball 0 (oca_nsv_half2_witPD 3 2 0 6 7 8 9 10).not)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, aleph1In M, oca_tripleAll M, oca_nsvCodeMap M A, C, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact h1M
        · exact oca_tripleAll_mem
        · exact hMapM
        · exact hCM
        · exact hAM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW hW) h1M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun hk =>
      exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun μ => and_congr_right fun hμ => and_congr ⟨?_, ?_⟩ ?_
    · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
    · intro hp
      exact ⟨{ZFSet.pair k n}, hp ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair k n,
        ZFSet.mem_singleton.mpr rfl, hp, rfl⟩
    · refine and_congr (hWitIff k hk n hn μ hμ) (forall_congr' fun μ' => imp_congr_right fun hμ' =>
        not_congr (hWitIff k hk n hn μ' (isOrdinal_aleph1In.isTransitive _ hμ hμ')))
  let Bnd := ran gMin
  have hBndM : Bnd ∈ M := ran_mem hgMinM
  have hBndSub : Bnd ⊆ aleph1In M := fun μ hμ => by
    obtain ⟨kn, hknμ⟩ := mem_ran.mp hμ
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hknμ)).2
  have hgMinFn : IsFunction gMin := ⟨fun p hp => by
    obtain ⟨kn, _, μ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
    exact ⟨kn, μ, rfl⟩, fun kn μ₁ μ₂ h1 h2 => by
    obtain ⟨_, k₁, _, n₁, _, _, hμ₁, hEq1, hW1, hM1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, k₂, _, n₂, _, _, hμ₂, hEq2, hW2, hM2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨hkn1, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨hkn2, rfl⟩ := ZFSet.pair_inj.mp hEq2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hkn1.symm.trans hkn2)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hμ₁)
        (isOrdinal_aleph1In.mem hμ₂) with hlt | heq | hgt
    · exact (hM2 μ₁ hlt hW1).elim
    · exact heq
    · exact (hM1 μ₂ hgt hW2).elim⟩
  have hDomSub : dom gMin ⊆ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := fun kn hkn => by
    obtain ⟨μ, hknμ⟩ := mem_dom.mp hkn
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hknμ)).1
  have hDomCnt : IsCountableIn M (dom gMin) :=
    isCountableIn_of_subset (dom_mem hgMinM) (TransitiveModel.prod_mem hW hW) hDomSub
      (isCountableIn_prod hW hW isCountableIn_omega isCountableIn_omega)
  have hBndSurj : HasSurjectionIn M (dom gMin) Bnd :=
    ⟨gMin, hgMinM, ⟨fun pr hpr => by
      obtain ⟨kn, μ, rfl⟩ := hgMinFn.1 pr hpr
      exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨μ, hpr⟩, mem_ran.mpr ⟨kn, hpr⟩⟩,
      fun kn hkn => let ⟨μ, hknμ⟩ := mem_dom.mp hkn
        ⟨μ, hknμ, fun μ' h' => hgMinFn.2 kn μ' μ h' hknμ⟩⟩,
     fun μ hμ => let ⟨kn, hknμ⟩ := mem_ran.mp hμ
      ⟨kn, mem_dom.mpr ⟨μ, hknμ⟩, hknμ⟩⟩
  have hBndCnt : IsCountableIn M Bnd :=
    isCountableIn_of_hasSurjectionIn hBndM (dom_mem hgMinM) hBndSurj hDomCnt
  obtain ⟨αStar, hαStar1, hαStarBnd⟩ := exists_bound_of_isCountableIn_aleph1 hBndM hBndSub hBndCnt
  refine ⟨αStar, hαStar1, fun k hk n hn μ hμ hW0 => ?_⟩
  let S : Set Ordinal.{u} :=
    { rk | ∃ μ' ∈ aleph1In M, rk = μ'.rank ∧ oca_nsv_half2_hasWit M A C k n μ' }
  obtain ⟨μ₀, hμ₀1, hμ₀r, hW₀⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
    ⟨μ.rank, μ, hμ, rfl, hW0⟩
  have hMin : ∀ μ' ∈ μ₀, ¬ oca_nsv_half2_hasWit M A C k n μ' := fun μ' hμ' hW' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨μ', isOrdinal_aleph1In.isTransitive _ hμ₀1 hμ', rfl, hW'⟩
      (hμ₀r ▸ ZFSet.rank_lt_of_mem hμ')
  have hMemG : ZFSet.pair (ZFSet.pair k n) μ₀ ∈ gMin :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hn⟩, hμ₀1⟩,
      k, hk, n, hn, μ₀, hμ₀1, rfl, hW₀, hMin⟩
  exact ⟨μ₀, hαStarBnd μ₀ (mem_ran.mpr ⟨_, hMemG⟩), hW₀⟩

/-- Auxiliary predicate `K'(η)` for `oca_nsv_half2_contradiction`. -/
private def oca_nsv_half2_inK' (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C αStar η k : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
    n ∈ apply A η → n ∉ apply A αStar → N ∈ n →
      ∃ μ ∈ αStar, oca_nsv_half2_hasWit M A C k n μ

private theorem oca_nsv_half2_phi_mem {A C αStar : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A) (hCM : C ∈ M) (hαStar1 : αStar ∈ aleph1In M) :
    let Tail := ZFSet.sep (fun η => αStar ∈ η) (aleph1In M)
    Tail ∈ M ∧
    ZFSet.sep (fun pr => ∃ η ∈ Tail, ∃ k ∈ ZFSet.omega.{u}, pr = ZFSet.pair η k ∧
      oca_nsv_half2_inK' M A C αStar η k ∧ ¬ oca_nsv_half2_inK' M A C αStar (insert η η) k ∧
      ∀ k' ∈ k, ¬ (oca_nsv_half2_inK' M A C αStar η k' ∧
        ¬ oca_nsv_half2_inK' M A C αStar (insert η η) k'))
      (ZFSet.prod Tail ZFSet.omega.{u}) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, _, _⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  have hWitIff := oca_nsv_half2_witIff (C := C) hAM hATower
  let Tail := ZFSet.sep (fun η => αStar ∈ η) (aleph1In M)
  have hTailM : Tail ∈ M := by
    have hD1 := (PureDelta0.mem 1 0).toDefinable1 (M := M) [αStar] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hT h1M hαStar1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) h1M
  refine ⟨hTailM, ?_⟩
  have hInK'PD (ηI kI wI w1I tI mI cI aI αI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N ∈ ρ wI, ∀ n ∈ ρ wI,
        (∃ a ∈ ran (ρ aI), ZFSet.pair (ρ ηI) a ∈ ρ aI ∧ n ∈ a) →
        ¬ (∃ a ∈ ran (ρ aI), ZFSet.pair (ρ αI) a ∈ ρ aI ∧ n ∈ a) →
        N ∈ n →
        ∃ μ ∈ ρ αI,
          ∃ ξ ∈ ρ w1I, ∃ η ∈ ρ w1I, ξ ∈ η ∧ η ∈ μ ∧
            (∃ t ∈ ρ tI, (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧
              ∃ f ∈ ran (ρ mI), ZFSet.pair t f ∈ ρ mI ∧
                ∃ c ∈ ran (ρ cI), ZFSet.pair (ρ kI) c ∈ ρ cI ∧ f ∈ c) ∧
            (∃ a ∈ ran (ρ aI), ZFSet.pair μ a ∈ ρ aI ∧ n ∈ a) ∧
            (∃ a ∈ ran (ρ aI), ZFSet.pair η a ∈ ρ aI ∧ n ∈ a) ∧
            ¬ (∃ a ∈ ran (ρ aI), ZFSet.pair ξ a ∈ ρ aI ∧ n ∈ a)) :=
    PureDelta0.bex wI (PureDelta0.ball (wI + 1)
      ((oca_nsv_memApp_pd 0 (ηI + 2) (aI + 2)).imp
       ((oca_nsv_memApp_pd 0 (αI + 2) (aI + 2)).not.imp
        ((PureDelta0.mem 1 0).imp
         (PureDelta0.bex (αI + 2)
          (oca_nsv_half2_witPD (kI + 3) 1 0 (w1I + 3) (tI + 3) (mI + 3) (cI + 3) (aI + 3)))))))
  have hSuccK'PD (ηI kI wI w1I tI mI cI aI αI : ℕ) : PureDelta0 _ :=
    PureDelta0.bex w1I ((PureDelta0.isSucc (ηI + 1) 0).and
      (hInK'PD 0 (kI + 1) (wI + 1) (w1I + 1) (tI + 1) (mI + 1) (cI + 1) (aI + 1) (αI + 1)))
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (((hInK'PD 1 0 4 5 6 7 8 9 10).and (hSuccK'PD 1 0 4 5 6 7 8 9 10).not).and
       (PureDelta0.ball 0
         ((hInK'PD 2 0 5 6 7 8 9 10 11).and (hSuccK'PD 2 0 5 6 7 8 9 10 11).not).not))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [Tail, ZFSet.omega.{u}, aleph1In M, oca_tripleAll M, oca_nsvCodeMap M A, C, A, αStar]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hTailM
      · exact hW
      · exact h1M
      · exact oca_tripleAll_mem
      · exact hMapM
      · exact hCM
      · exact hAM
      · exact hT h1M hαStar1)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
    (TransitiveModel.prod_mem hTailM hW)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun η => and_congr_right fun hηT =>
    exists_congr fun k => and_congr_right fun hkW => and_congr_right fun _ => ?_
  have hη1 : η ∈ aleph1In M := (ZFSet.mem_sep.mp hηT).1
  have hSucc1 : insert η η ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 η hη1
  have hEq1 : ∀ η' ∈ aleph1In M, ∀ k' ∈ ZFSet.omega.{u},
      (∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
        (∃ a ∈ ran A, ZFSet.pair η' a ∈ A ∧ n ∈ a) →
        ¬ (∃ a ∈ ran A, ZFSet.pair αStar a ∈ A ∧ n ∈ a) →
        N ∈ n →
        ∃ μ ∈ αStar,
          ∃ ξ ∈ aleph1In M, ∃ η₀ ∈ aleph1In M, ξ ∈ η₀ ∧ η₀ ∈ μ ∧
            (∃ t ∈ oca_tripleAll M,
              (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η₀) ∧
              ∃ f ∈ ran (oca_nsvCodeMap M A), ZFSet.pair t f ∈ oca_nsvCodeMap M A ∧
                ∃ c ∈ ran C, ZFSet.pair k' c ∈ C ∧ f ∈ c) ∧
            (∃ a ∈ ran A, ZFSet.pair μ a ∈ A ∧ n ∈ a) ∧
            (∃ a ∈ ran A, ZFSet.pair η₀ a ∈ A ∧ n ∈ a) ∧
            ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ n ∈ a)) ↔
      oca_nsv_half2_inK' M A C αStar η' k' := by
    intro η' _ k' hk'
    simp only [oca_nsv_half2_inK']
    refine exists_congr fun N => and_congr_right fun _ =>
      forall_congr' fun n => imp_congr_right fun hn =>
      imp_congr (oca_nsv_appIff A η' n) (imp_congr (not_congr (oca_nsv_appIff A αStar n))
        (imp_congr_right fun _ => exists_congr fun μ => and_congr_right fun hμα =>
          hWitIff k' hk' n hn μ (isOrdinal_aleph1In.isTransitive _ hαStar1 hμα)))
  have hEq2 : ∀ k' ∈ ZFSet.omega.{u},
      (∃ ηs ∈ aleph1In M, ηs = insert η η ∧
        ∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
          (∃ a ∈ ran A, ZFSet.pair ηs a ∈ A ∧ n ∈ a) →
          ¬ (∃ a ∈ ran A, ZFSet.pair αStar a ∈ A ∧ n ∈ a) →
          N ∈ n →
          ∃ μ ∈ αStar,
            ∃ ξ ∈ aleph1In M, ∃ η₀ ∈ aleph1In M, ξ ∈ η₀ ∧ η₀ ∈ μ ∧
              (∃ t ∈ oca_tripleAll M,
                (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η₀) ∧
                ∃ f ∈ ran (oca_nsvCodeMap M A), ZFSet.pair t f ∈ oca_nsvCodeMap M A ∧
                  ∃ c ∈ ran C, ZFSet.pair k' c ∈ C ∧ f ∈ c) ∧
              (∃ a ∈ ran A, ZFSet.pair μ a ∈ A ∧ n ∈ a) ∧
              (∃ a ∈ ran A, ZFSet.pair η₀ a ∈ A ∧ n ∈ a) ∧
              ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ n ∈ a)) ↔
      oca_nsv_half2_inK' M A C αStar (insert η η) k' := fun k' hk' =>
    ⟨fun ⟨_, _, hEq, h⟩ => (hEq1 (insert η η) hSucc1 k' hk').mp (hEq ▸ h),
     fun h => ⟨insert η η, hSucc1, rfl, (hEq1 (insert η η) hSucc1 k' hk').mpr h⟩⟩
  rw [hEq1 η hη1 k hkW, hEq2 k hkW, and_assoc]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun k' => imp_congr_right fun hk' => ?_
  have hk'W : k' ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hkW hk'
  rw [hEq1 η hη1 k' hk'W, hEq2 k' hk'W]

/-- **NSV Half 2 (`OCASigmaK1HomIn` contradiction):** the NSV coloring on `ran (oca_nsvCodeMap M A)`
cannot be `σ`-`K₁`-homogeneous in `M`. -/
private theorem oca_nsv_half2_contradiction {A : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A)
    (hSig : OCASigmaK1HomIn M (ran (oca_nsvCodeMap M A)) oca_nsvBasis.{u}) : False := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨_, hMapInj, hMapApply⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  obtain ⟨C, hCM, _, hCov, hHom⟩ := hSig
  obtain ⟨αStar, hαStar1, hHasWit_lt⟩ := oca_nsv_half2_bound (C := C) hAM hATower hCM
  have hLDisj : ∀ k ∈ ZFSet.omega.{u}, ∀ ξ' ∈ aleph1In M, ∀ η' ∈ aleph1In M, ∀ μ' ∈ aleph1In M,
      ξ' ∈ η' → η' ∈ μ' → (αStar ∈ ξ' ∨ αStar = ξ') → oca_tripleCode A ξ' η' μ' ∈ apply C k →
      ∀ n ∈ ZFSet.omega.{u}, (∃ μ ∈ αStar, oca_nsv_half2_hasWit M A C k n μ) →
        ¬ (n ∈ apply A μ' ∧ n ∉ apply A η') := by
    intro k hk ξ' hξ' η' hη' μ' hμ' h1' h2' hle hIn' n hn ⟨μ, hμα, ξ, hξ, η, hη, h1, h2, hIn,
      hnμ, hnη, hnξ⟩ ⟨hnμ', hnη'⟩
    have hμ1 : μ ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hαStar1 hμα
    have hμltξ' : μ ∈ ξ' :=
      hle.elim (fun h => (isOrdinal_aleph1In.mem hξ').isTransitive _ h hμα) (fun h => h ▸ hμα)
    have hInf := (hATower.2.2 μ hμ1 ξ' hξ' hμltξ').2
    obtain ⟨N₁, hN₁W, hN₁⟩ := (hATower.2.2 ξ' hξ' η' hη' h1').1
    have h1'c : ξ' ∈ μ' := (isOrdinal_aleph1In.mem hμ').isTransitive _ h2' h1'
    obtain ⟨N₂, hN₂W, hN₂⟩ := (hATower.2.2 ξ' hξ' μ' hμ' h1'c).1
    obtain ⟨N, hNW, h1N, h2N⟩ := oca_omega_max hN₁W hN₂W
    have hExM : ∃ m ∈ apply A ξ', N ∈ m ∧ m ∉ apply A μ := by
      by_contra hNo; push Not at hNo
      exact hInf ⟨N, hNW, fun m hm hNm => hNo m hm hNm⟩
    obtain ⟨m, hmξ', hNm, hmμ⟩ := hExM
    have hmW : m ∈ ZFSet.omega.{u} := oca_tower_mem_omega hATower hξ' hmξ'
    have hmη' : m ∈ apply A η' := hN₁ m hmξ' (oca_omega_trans hmW h1N hNm)
    have hmμ' : m ∈ apply A μ' := hN₂ m hmξ' (oca_omega_trans hmW h2N hNm)
    have hSpec1 := oca_tripleCode_mem_and_spec hAM hξ hη hμ1
    have hSpec2 := oca_tripleCode_mem_and_spec hAM hξ' hη' hμ'
    have hF1 := ((TransitiveModel.mem_funsIn hW hW).mp hSpec1.1).2
    have hF2 := ((TransitiveModel.mem_funsIn hW hW).mp hSpec2.1).2
    have hEdge : oca_nsvEdge (oca_tripleCode A ξ η μ) (oca_tripleCode A ξ' η' μ') := by
      refine ⟨⟨n, hn, ?_, ?_⟩, ⟨m, hmW, ?_, ?_⟩⟩
      · have hP := pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hn)
        rwa [(hSpec1.2 n hn).2.2.1.mpr ⟨hnμ, hnη, hnξ⟩] at hP
      · have hP := pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hn)
        rwa [(hSpec2.2 n hn).2.1.mpr ⟨hnμ', hnη'⟩] at hP
      · have hP := pair_apply_mem (isFunction_of_isFunc hF2) ((dom_eq_of_isFunc hF2).symm ▸ hmW)
        rwa [(hSpec2.2 m hmW).2.2.2.mpr ⟨hmμ', hmη', hmξ'⟩] at hP
      · have hP := pair_apply_mem (isFunction_of_isFunc hF1) ((dom_eq_of_isFunc hF1).symm ▸ hmW)
        rwa [(hSpec1.2 m hmW).1.mpr hmμ] at hP
    have hNe : oca_tripleCode A ξ η μ ≠ oca_tripleCode A ξ' η' μ' := fun hEq => by
      obtain ⟨_, _, rfl⟩ := oca_tripleCode_inj hAM hATower hξ hη hμ1 h1 h2 hξ' hη' hμ' h1' h2' hEq
      have hlt : μ ∈ μ := (isOrdinal_aleph1In.mem hμ1).isTransitive _ h2'
        ((isOrdinal_aleph1In.mem hη').isTransitive _ h1' hμltξ')
      exact ZFSet.mem_irrefl μ hlt
    exact hHom k hk _ hIn _ hIn' hNe
      ((oca_openPair_nsvBasis_iff hSpec1.1 hSpec2.1).mpr (Or.inl hEdge))
  have hK'Anti : ∀ η₁ ∈ aleph1In M, ∀ η₂ ∈ aleph1In M, η₁ ∈ η₂ →
      ∀ k ∈ ZFSet.omega.{u}, oca_nsv_half2_inK' M A C αStar η₂ k →
        oca_nsv_half2_inK' M A C αStar η₁ k := by
    intro η₁ hη₁ η₂ hη₂ hlt k _ ⟨N₂, hN₂W, h2⟩
    obtain ⟨N₁, hN₁W, h1⟩ := (hATower.2.2 η₁ hη₁ η₂ hη₂ hlt).1
    obtain ⟨N, hNW, h1N, h2N⟩ := oca_omega_max hN₁W hN₂W
    exact ⟨N, hNW, fun n hn hn1 hnα hNn =>
      h2 n hn (h1 n hn1 (oca_omega_trans hn h1N hNn)) hnα (oca_omega_trans hn h2N hNn)⟩
  have hK'Strict : ∀ η₁ ∈ aleph1In M, ∀ η₂ ∈ aleph1In M, αStar ∈ η₁ → η₁ ∈ η₂ →
      ∃ k ∈ ZFSet.omega.{u}, oca_nsv_half2_inK' M A C αStar η₁ k ∧
        ¬ oca_nsv_half2_inK' M A C αStar η₂ k := by
    intro η₁ hη₁ η₂ hη₂ hαη₁ hη₁η₂
    have ht : ZFSet.pair (ZFSet.pair αStar η₁) η₂ ∈ oca_tripleAll M :=
      mem_oca_tripleAll.mpr ⟨αStar, hαStar1, η₁, hη₁, η₂, hη₂, rfl, hαη₁, hη₁η₂⟩
    have hCodeRan : oca_tripleCode A αStar η₁ η₂ ∈ ran (oca_nsvCodeMap M A) := by
      have hPr := pair_apply_mem (isFunction_of_isFunc hMapInj.1)
        ((dom_eq_of_isFunc hMapInj.1).symm ▸ ht)
      rw [hMapApply αStar hαStar1 η₁ hη₁ η₂ hη₂ hαη₁ hη₁η₂] at hPr
      exact mem_ran.mpr ⟨_, hPr⟩
    obtain ⟨k, hkW, hInC⟩ := hCov _ hCodeRan
    refine ⟨k, hkW, ?_, ?_⟩
    · obtain ⟨N, hNW, hN⟩ := (hATower.2.2 η₁ hη₁ η₂ hη₂ hη₁η₂).1
      exact ⟨N, hNW, fun n hn hn1 hnα hNn =>
        hHasWit_lt k hkW n hn η₂ hη₂ ⟨αStar, hαStar1, η₁, hη₁, hαη₁, hη₁η₂, hInC,
          hN n hn1 hNn, hn1, hnα⟩⟩
    · rintro ⟨N₂, hN₂W, h2⟩
      obtain ⟨N₁, hN₁W, h1⟩ := (hATower.2.2 αStar hαStar1 η₁ hη₁ hαη₁).1
      obtain ⟨N, hNW, h1N, h2N⟩ := oca_omega_max hN₁W hN₂W
      have hInf := (hATower.2.2 η₁ hη₁ η₂ hη₂ hη₁η₂).2
      have hEx : ∃ n ∈ apply A η₂, N ∈ n ∧ n ∉ apply A η₁ := by
        by_contra hNo; push Not at hNo
        exact hInf ⟨N, hNW, fun n hn hNn => hNo n hn hNn⟩
      obtain ⟨n, hn2, hNn, hn1⟩ := hEx
      have hnW := oca_tower_mem_omega hATower hη₂ hn2
      have hnα : n ∉ apply A αStar := fun h => hn1 (h1 n h (oca_omega_trans hnW h1N hNn))
      exact hLDisj k hkW αStar hαStar1 η₁ hη₁ η₂ hη₂ hαη₁ hη₁η₂ (Or.inr rfl) hInC n hnW
        (h2 n hnW hn2 hnα (oca_omega_trans hnW h2N hNn)) ⟨hn2, hn1⟩
  let Tail := ZFSet.sep (fun η => αStar ∈ η) (aleph1In M)
  obtain ⟨hTailM, hφM⟩ := oca_nsv_half2_phi_mem hAM hATower hCM hαStar1
  let φ := ZFSet.sep (fun pr => ∃ η ∈ Tail, ∃ k ∈ ZFSet.omega.{u}, pr = ZFSet.pair η k ∧
      oca_nsv_half2_inK' M A C αStar η k ∧ ¬ oca_nsv_half2_inK' M A C αStar (insert η η) k ∧
      ∀ k' ∈ k, ¬ (oca_nsv_half2_inK' M A C αStar η k' ∧
        ¬ oca_nsv_half2_inK' M A C αStar (insert η η) k')) (ZFSet.prod Tail ZFSet.omega.{u})
  have hTailCnt : IsCountableIn M Tail := by
    refine ⟨φ, hφM, ⟨ZFSet.sep_subset, fun η hηT => ?_⟩, fun η₁ hη₁ η₂ hη₂ k hkW h1 h2 => ?_⟩
    · obtain ⟨hη1, hαη⟩ := ZFSet.mem_sep.mp hηT
      have hSucc1 := isLimitOrdinal_aleph1In.2.2 η hη1
      obtain ⟨k₀, hk₀W, hIn0, hOut0⟩ :=
        hK'Strict η hη1 (insert η η) hSucc1 hαη (ZFSet.mem_insert _ _)
      let S : Set Ordinal.{u} :=
        { rk | ∃ k ∈ ZFSet.omega.{u}, rk = k.rank ∧
          oca_nsv_half2_inK' M A C αStar η k ∧ ¬ oca_nsv_half2_inK' M A C αStar (insert η η) k }
      obtain ⟨k, hkW, hkr, hIn, hOut⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨k₀.rank, k₀, hk₀W, rfl, hIn0, hOut0⟩
      have hMin : ∀ k' ∈ k, ¬ (oca_nsv_half2_inK' M A C αStar η k' ∧
          ¬ oca_nsv_half2_inK' M A C αStar (insert η η) k') := fun k' hk' h' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨k', isOrdinal_omega.isTransitive _ hkW hk', rfl, h'.1, h'.2⟩
          (hkr ▸ ZFSet.rank_lt_of_mem hk')
      refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hηT, hkW⟩, η, hηT, k, hkW, rfl,
        hIn, hOut, hMin⟩, fun k' hk' => ?_⟩
      obtain ⟨_, _, _, _, hk'W, hEq, hIn', hOut', hMin'⟩ := ZFSet.mem_sep.mp hk'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk'W)
          (isOrdinal_omega.mem hkW) with hlt | heq | hgt
      · exact (hMin k' hlt ⟨hIn', hOut'⟩).elim
      · exact heq
      · exact (hMin' k hgt ⟨hIn, hOut⟩).elim
    · obtain ⟨_, _, _, _, _, hEq1, hIn1, hOut1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hEq2, hIn2, hOut2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hη₁1 := (ZFSet.mem_sep.mp hη₁).1
      have hη₂1 := (ZFSet.mem_sep.mp hη₂).1
      have hSuccLe : ∀ a ∈ aleph1In M, ∀ b ∈ aleph1In M, a ∈ b →
          insert a a ∈ b ∨ insert a a = b := fun a ha b hb hlt => by
        rcases ZFSet.IsOrdinal.mem_trichotomous
            (isOrdinal_aleph1In.mem (isLimitOrdinal_aleph1In.2.2 a ha))
            (isOrdinal_aleph1In.mem hb) with h | h | h
        · exact Or.inl h
        · exact Or.inr h
        · rcases ZFSet.mem_insert_iff.mp h with hEq' | h'
          · exact (ZFSet.mem_irrefl a (hEq' ▸ hlt)).elim
          · exact (ZFSet.mem_irrefl a ((isOrdinal_aleph1In.mem ha).isTransitive _ h' hlt)).elim
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hη₁1)
          (isOrdinal_aleph1In.mem hη₂1) with hlt | heq | hgt
      · exact (hOut1 ((hSuccLe η₁ hη₁1 η₂ hη₂1 hlt).elim
          (fun h => hK'Anti _ (isLimitOrdinal_aleph1In.2.2 η₁ hη₁1) η₂ hη₂1 h k hkW hIn2)
          (fun h => h ▸ hIn2))).elim
      · exact heq
      · exact (hOut2 ((hSuccLe η₂ hη₂1 η₁ hη₁1 hgt).elim
          (fun h => hK'Anti _ (isLimitOrdinal_aleph1In.2.2 η₂ hη₂1) η₁ hη₁1 h k hkW hIn1)
          (fun h => h ▸ hIn1))).elim
  have hUncTail : ¬ IsCountableIn M Tail := by
    intro hC
    have hInit : IsCountableIn M (insert αStar αStar) :=
      isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 αStar hαStar1)
    have hCov1 : aleph1In M ⊆ insert αStar αStar ∪ Tail := fun η hη1 => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hαStar1)
          (isOrdinal_aleph1In.mem hη1) with hlt | rfl | hgt
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hη1, hlt⟩))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert_of_mem _ hgt))
    exact not_isCountableIn_aleph1In (isCountableIn_of_subset h1M
      (TransitiveModel.union_mem (hT h1M (isLimitOrdinal_aleph1In.2.2 αStar hαStar1)) hTailM)
      hCov1 (isCountableIn_union (hT h1M (isLimitOrdinal_aleph1In.2.2 αStar hαStar1)) hTailM
        hInit hC))
  exact hUncTail hTailCnt

private theorem oca_nsv_half1_Txi_and_bndF_mem {A H ξ : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hHM : H ∈ M) (hHSub : H ⊆ ran (oca_nsvCodeMap M A)) (hξ1 : ξ ∈ aleph1In M) :
    let Tξ := ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (oca_nsvCodeMap M A) t ∈ H) (oca_tripleAll M)
    Tξ ∈ M ∧
    ZFSet.sep (fun pr => ∃ t ∈ Tξ, ∃ K ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      pr = ZFSet.pair t (ZFSet.pair K s) ∧
      ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ ∧
        (∀ m ∈ apply A ξ, m ∉ K → m ∈ apply A μ) ∧
        (∀ K' ∈ K, ∃ m ∈ apply A ξ, m ∉ K' ∧ m ∉ apply A μ) ∧
        s = restrict (apply (oca_nsvCodeMap M A) t) K)
      (ZFSet.prod Tξ (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}))) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, hMapInj, _⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  let Tξ := ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (oca_nsvCodeMap M A) t ∈ H) (oca_tripleAll M)
  have hTξM : Tξ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ η ∈ ρ 1, ∃ μ ∈ ρ 1,
          (∃ q ∈ ρ 0, ∃ u ∈ q, ρ 0 = ZFSet.pair u μ ∧ u = ZFSet.pair (ρ 2) η) ∧
          ∃ f ∈ ρ 4, ZFSet.pair (ρ 0) f ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 2
        ((PureDelta0.bex 2 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 2 4).and (PureDelta0.isPair 6 3 0)))).and
         (PureDelta0.bex 6 (PureDelta0.pair_mem 3 0 6))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ξ, oca_nsvCodeMap M A, H] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact h1M
      · exact hT h1M hξ1
      · exact hMapM
      · exact hHM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) oca_tripleAll_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun η => and_congr_right fun _ =>
      exists_congr fun μ => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ ⟨?_, ?_⟩
    · rintro ⟨_, _, u, _, ht, rfl⟩; exact ht
    · intro ht
      exact ⟨{ZFSet.pair ξ η}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
        ZFSet.mem_singleton.mpr rfl, ht, rfl⟩
    · rintro ⟨f, hfH, htf⟩
      exact (apply_eq_of_mem (isFunction_of_isFunc hMapInj.1) htf).symm ▸ hfH
    · intro hIn
      exact ⟨apply (oca_nsvCodeMap M A) _, hIn, by
        have hNe0 : apply (oca_nsvCodeMap M A) _ ≠ ∅ := fun h0 => by
          obtain ⟨t', ht'⟩ := mem_ran.mp (hHSub (h0 ▸ hIn))
          have hCode := (ZFSet.pair_mem_prod.mp (hMapInj.1.1 ht')).2
          obtain ⟨v, h0v, _⟩ :=
            ((TransitiveModel.mem_funsIn hW hW).mp hCode).2.2 ∅ ZFSet.omega_zero
          exact ZFSet.notMem_empty _ h0v
        obtain ⟨y, hy⟩ : ∃ y, y ∈ apply (oca_nsvCodeMap M A) _ := by
          by_contra hNo; push Not at hNo
          exact hNe0 (ZFSet.ext fun z =>
            ⟨fun h => (hNo z h).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
        obtain ⟨a, ha, _⟩ := ZFSet.mem_sUnion.mp hy
        have hta := (ZFSet.mem_sep.mp ha).2
        rwa [apply_eq_of_mem (isFunction_of_isFunc hMapInj.1) hta]⟩
  refine ⟨hTξM, ?_⟩
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 4 0 5).and (PureDelta0.isPair 3 2 0)))).and
       (PureDelta0.bex 7 (PureDelta0.bex 8
        ((PureDelta0.bex 4 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 2 6).and (PureDelta0.isPair 12 3 0)))).and
         ((PureDelta0.ball 13 ((PureDelta0.mem 0 4).not.imp (oca_nsv_memApp_pd 0 1 12))).and
          ((PureDelta0.ball 3 (PureDelta0.bex 14
            ((PureDelta0.mem 0 1).not.and (oca_nsv_memApp_pd 0 2 13).not))).and
           (PureDelta0.bex_ran 12 ((PureDelta0.pair_mem 5 0 13).and
            ((PureDelta0.ball 3 ((PureDelta0.mem 0 1).and
              (PureDelta0.bex 5 (PureDelta0.bex 10 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 0 ((PureDelta0.bex 5 (PureDelta0.bex 10
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 4))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [Tξ, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, aleph1In M, ξ, A, oca_nsvCodeMap M A,
     apply A ξ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hTξM
      · exact hW
      · exact hFS
      · exact h1M
      · exact hT h1M hξ1
      · exact hAM
      · exact hMapM
      · exact apply_mem hAM (hT h1M hξ1))
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
    (TransitiveModel.prod_mem hTξM (TransitiveModel.prod_mem hW hFS))
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun t => and_congr_right fun htTξ =>
    exists_congr fun K => and_congr_right fun _ =>
    exists_congr fun s => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ ?_
  · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
  · intro hp
    exact ⟨{t, ZFSet.pair K s}, hp ▸ ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.pair K s,
      ZFSet.mem_pair.mpr (Or.inr rfl), hp, rfl⟩
  · refine exists_congr fun η => and_congr_right fun _ =>
      exists_congr fun μ => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ ?_
    · rintro ⟨_, _, u, _, ht, rfl⟩; exact ht
    · intro ht
      exact ⟨{ZFSet.pair ξ η}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
        ZFSet.mem_singleton.mpr rfl, ht, rfl⟩
    · simp only [oca_nsv_appIff]
      refine and_congr_right fun _ => and_congr_right fun _ => ?_
      have htAll : t ∈ oca_tripleAll M := (ZFSet.mem_sep.mp htTξ).1
      have hPr := pair_apply_mem (isFunction_of_isFunc hMapInj.1)
        ((dom_eq_of_isFunc hMapInj.1).symm ▸ htAll)
      have hfBW := (ZFSet.pair_mem_prod.mp (hMapInj.1.1 hPr)).2
      have hfFunc := ((TransitiveModel.mem_funsIn hW hW).mp hfBW).2
      constructor
      · rintro ⟨f, _, htf, h1, h2⟩
        have hfEq : f = apply (oca_nsvCodeMap M A) t :=
          (isFunction_of_isFunc hMapInj.1).2 t f _ htf hPr
        subst hfEq
        ext z; rw [mem_restrict]; constructor
        · intro hzs
          obtain ⟨hzf, i, hiK, v, _, rfl⟩ := h1 z hzs
          exact ⟨hzf, i, hiK, v, rfl⟩
        · rintro ⟨hzf, i, hiK, v, rfl⟩
          exact h2 _ hzf ⟨i, hiK, v, (ZFSet.pair_mem_prod.mp (hfFunc.1 hzf)).2, rfl⟩
      · rintro rfl
        exact ⟨apply (oca_nsvCodeMap M A) t, mem_ran.mpr ⟨t, hPr⟩, hPr,
          fun z hz => by
            obtain ⟨hzf, i, hiK, v, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzf, i, hiK, v, (ZFSet.pair_mem_prod.mp (hfFunc.1 hzf)).2, rfl⟩,
          fun z hzf ⟨i, hiK, v, _, hEq⟩ => mem_restrict.mpr ⟨hzf, i, hiK, v, hEq⟩⟩

/-- **NSV Half 1 Helper:** For an uncountable `K₀`-homogeneous subset `H ⊆ ran (oca_nsvCodeMap M
A)`,
the slice `{ t ∈ T_H | ξ(t) = ξ }` is countable for every fixed `ξ ∈ ω₁^M`. -/
private theorem oca_nsv_half1_fix_countable {A H ξ : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hHM : H ∈ M) (hHSub : H ⊆ ran (oca_nsvCodeMap M A))
    (hHHom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair oca_nsvBasis.{u} x y)
    (hξ1 : ξ ∈ aleph1In M) :
    IsCountableIn M (ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (oca_nsvCodeMap M A) t ∈ H)
      (oca_tripleAll M)) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨_, hMapInj, hMapApply⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  let Tξ := ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (oca_nsvCodeMap M A) t ∈ H)
    (oca_tripleAll M)
  obtain ⟨hTξM, hBndFM⟩ := oca_nsv_half1_Txi_and_bndF_mem hAM hATower hHM hHSub hξ1
  by_contra hUnc
  let BndF := ZFSet.sep (fun pr => ∃ t ∈ Tξ, ∃ K ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      pr = ZFSet.pair t (ZFSet.pair K s) ∧
      ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ ∧
        (∀ m ∈ apply A ξ, m ∉ K → m ∈ apply A μ) ∧
        (∀ K' ∈ K, ∃ m ∈ apply A ξ, m ∉ K' ∧ m ∉ apply A μ) ∧
        s = restrict (apply (oca_nsvCodeMap M A) t) K)
    (ZFSet.prod Tξ (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})))
  have hBndFFunc : ZFSet.IsFunc Tξ (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})) BndF := by
    refine ⟨ZFSet.sep_subset, fun t ht => ?_⟩
    obtain ⟨htAll, η, hη1, μ, hμ1, htEq, _⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨ξ', _, η', _, μ', _, htEq', h1, h2⟩ := mem_oca_tripleAll.mp htAll
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq')
    obtain ⟨hξEq, rfl⟩ := ZFSet.pair_inj.mp h01
    subst hξEq
    have hξμ : ξ ∈ μ := (isOrdinal_aleph1In.mem hμ1).isTransitive _ h2 h1
    obtain ⟨N, hNW, hN⟩ := (hATower.2.2 ξ hξ1 μ hμ1 hξμ).1
    have hK0 : ∀ m ∈ apply A ξ, m ∉ insert N N → m ∈ apply A μ := fun m hm hmn => by
      have hmW := oca_tower_mem_omega hATower hξ1 hm
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
          (isOrdinal_omega.mem hmW) with hlt | rfl | hgt
      · exact hN m hm hlt
      · exact (hmn (ZFSet.mem_insert _ _)).elim
      · exact (hmn (ZFSet.mem_insert_of_mem _ hgt)).elim
    let S : Set Ordinal.{u} :=
      { rk | ∃ K ∈ ZFSet.omega.{u}, rk = K.rank ∧ ∀ m ∈ apply A ξ, m ∉ K → m ∈ apply A μ }
    obtain ⟨K, hKW, hKr, hKGood⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
      ⟨(insert N N).rank, insert N N, isLimitOrdinal_omega.2.2 N hNW, rfl, hK0⟩
    have hKMin : ∀ K' ∈ K, ∃ m ∈ apply A ξ, m ∉ K' ∧ m ∉ apply A μ := fun K' hK' => by
      by_contra hNo; push Not at hNo
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨K', isOrdinal_omega.isTransitive _ hKW hK', rfl, fun m hm hmn => hNo m hm hmn⟩
        (hKr ▸ ZFSet.rank_lt_of_mem hK')
    let s := restrict (apply (oca_nsvCodeMap M A) t) K
    have hfBW := (ZFSet.pair_mem_prod.mp (hMapInj.1.1
      (pair_apply_mem (isFunction_of_isFunc hMapInj.1) ((dom_eq_of_isFunc hMapInj.1).symm ▸
        htAll)))).2
    have hfFunc := ((TransitiveModel.mem_funsIn hW hW).mp hfBW).2
    have hsIn : s ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨K, hKW,
      ⟨fun pr hpr => by
        obtain ⟨hp', i, hi, v, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hfFunc.1 hp')).2⟩,
       fun i hi => by
        obtain ⟨v, hiv, hu⟩ := hfFunc.2 i (isOrdinal_omega.isTransitive _ hKW hi)
        exact ⟨v, mem_restrict.mpr ⟨hiv, i, hi, v, rfl⟩, fun v' hv' =>
            hu v' (mem_restrict.mp hv').1⟩⟩⟩
    refine ⟨ZFSet.pair K s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht,
      ZFSet.pair_mem_prod.mpr ⟨hKW, hsIn⟩⟩, t, ht, K, hKW, s, hsIn, rfl, η, hη1, μ, hμ1, htEq,
      hKGood, hKMin, rfl⟩, fun u hu => ?_⟩
    obtain ⟨_, _, _, K', hK'W, s', _, hEq, η', _, μ', _, htEq'', hG', hM', hs'Eq⟩ :=
        ZFSet.mem_sep.mp hu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨h01', rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq'')
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h01'
    have hKEq : K' = K := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hK'W)
          (isOrdinal_omega.mem hKW) with hlt | heq | hgt
      · obtain ⟨m, hm, hmK', hmμ⟩ := hKMin K' hlt
        exact (hmμ (hG' m hm hmK')).elim
      · exact heq
      · obtain ⟨m, hm, hmK, hmμ⟩ := hM' K hgt
        exact (hmμ (hKGood m hm hmK)).elim
    subst hKEq; rw [hs'Eq]
  have hCodCnt : IsCountableIn M (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})) :=
    isCountableIn_prod hW (finSeqs_mem_of_mem hW) isCountableIn_omega
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
        (finSeqs_mem_of_mem hW))
  obtain ⟨Ks, _, hFibUnc⟩ := pigeonhole_uncountable_to_countable hTξM
    (TransitiveModel.prod_mem hW (finSeqs_mem_of_mem hW)) hBndFM hUnc hCodCnt hBndFFunc
  -- Any uncountable set has at least two distinct elements!
  have hEx2 : ∃ t₁ ∈ ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ,
      ∃ t₂ ∈ ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ, t₁ ≠ t₂ := by
    by_contra hNo; push Not at hNo
    apply hFibUnc
    by_cases hE : ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ = ∅
    · rw [hE]; exact isCountableIn_empty
    · obtain ⟨t₀, ht₀⟩ : ∃ t₀, t₀ ∈ ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ := by
        by_contra h; push Not at h
        exact hE (ZFSet.ext fun z => ⟨fun hz => (h z hz).elim, fun hz =>
            (ZFSet.notMem_empty _ hz).elim⟩)
      have hEqSing : ZFSet.sep (fun t => ZFSet.pair t Ks ∈ BndF) Tξ = {t₀} := by
        ext z; rw [ZFSet.mem_singleton]
        exact ⟨fun hz => hNo z hz t₀ ht₀, fun hz => hz ▸ ht₀⟩
      rw [hEqSing]
      have ht₀M : t₀ ∈ M := hT hTξM (ZFSet.mem_sep.mp ht₀).1
      exact isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem ht₀M)
        (isFiniteIn_insert ht₀M (TransitiveModel.empty_mem M) isFiniteIn_empty)
  obtain ⟨t₁, ht₁F, t₂, ht₂F, htne⟩ := hEx2
  obtain ⟨ht₁Tξ, ht₁B⟩ := ZFSet.mem_sep.mp ht₁F
  obtain ⟨ht₂Tξ, ht₂B⟩ := ZFSet.mem_sep.mp ht₂F
  obtain ⟨_, _, _, K₁, hK₁W, s₁, _, hEq1, η₁, hη₁1, μ₁, hμ₁1, ht₁Eq, hG₁, _, hs₁Eq⟩ :=
    ZFSet.mem_sep.mp ht₁B
  obtain ⟨_, _, _, K₂, hK₂W, s₂, _, hEq2, η₂, hη₂1, μ₂, hμ₂1, ht₂Eq, hG₂, _, hs₂Eq⟩ :=
    ZFSet.mem_sep.mp ht₂B
  obtain ⟨rfl, hKs1⟩ := ZFSet.pair_inj.mp hEq1
  obtain ⟨rfl, hKs2⟩ := ZFSet.pair_inj.mp hEq2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hKs1.symm.trans hKs2)
  have ht₁All := (ZFSet.mem_sep.mp ht₁Tξ).1
  have ht₂All := (ZFSet.mem_sep.mp ht₂Tξ).1
  obtain ⟨_, _, _, _, _, _, ht₁', h1a, h1b⟩ := mem_oca_tripleAll.mp ht₁All
  obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans ht₁')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
  obtain ⟨_, _, _, _, _, _, ht₂', h2a, h2b⟩ := mem_oca_tripleAll.mp ht₂All
  obtain ⟨h02, rfl⟩ := ZFSet.pair_inj.mp (ht₂Eq.symm.trans ht₂')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h02
  have hc₁Eq : apply (oca_nsvCodeMap M A) t₁ = oca_tripleCode A ξ η₁ μ₁ :=
    ht₁Eq ▸ hMapApply ξ hξ1 η₁ hη₁1 μ₁ hμ₁1 h1a h1b
  have hc₂Eq : apply (oca_nsvCodeMap M A) t₂ = oca_tripleCode A ξ η₂ μ₂ :=
    ht₂Eq ▸ hMapApply ξ hξ1 η₂ hη₂1 μ₂ hμ₂1 h2a h2b
  have hc₁H : oca_tripleCode A ξ η₁ μ₁ ∈ H := by
    rw [← hc₁Eq]; obtain ⟨_, _, _, _, _, _, hIn⟩ := ZFSet.mem_sep.mp ht₁Tξ; exact hIn
  have hc₂H : oca_tripleCode A ξ η₂ μ₂ ∈ H := by
    rw [← hc₂Eq]; obtain ⟨_, _, _, _, _, _, hIn⟩ := ZFSet.mem_sep.mp ht₂Tξ; exact hIn
  have hcNe : oca_tripleCode A ξ η₁ μ₁ ≠ oca_tripleCode A ξ η₂ μ₂ := fun hEq => by
    obtain ⟨_, rfl, rfl⟩ := oca_tripleCode_inj hAM hATower hξ1 hη₁1 hμ₁1 h1a h1b
      hξ1 hη₂1 hμ₂1 h2a h2b hEq
    exact htne (ht₁Eq.trans ht₂Eq.symm)
  have hS1 := oca_tripleCode_mem_and_spec hAM hξ1 hη₁1 hμ₁1
  have hS2 := oca_tripleCode_mem_and_spec hAM hξ1 hη₂1 hμ₂1
  have hF1 := ((TransitiveModel.mem_funsIn hW hW).mp hS1.1).2
  have hF2 := ((TransitiveModel.mem_funsIn hW hW).mp hS2.1).2
  have hPrefEq : restrict (oca_tripleCode A ξ η₁ μ₁) K₁ =
      restrict (oca_tripleCode A ξ η₂ μ₂) K₁ := by
    rw [← hc₁Eq, ← hc₂Eq, ← hs₁Eq, ← hs₂Eq]
  have hKill : ∀ {a₁ b₁ c₁ a₂ b₂ c₂ : ZFSet.{u}},
      (∀ m ∈ apply A ξ, m ∉ K₁ → m ∈ apply A c₁) →
      restrict (oca_tripleCode A a₁ b₁ c₁) K₁ = restrict (oca_tripleCode A a₂ b₂ c₂) K₁ →
      a₁ = ξ → a₂ = ξ → b₁ ∈ aleph1In M → c₁ ∈ aleph1In M → b₂ ∈ aleph1In M → c₂ ∈ aleph1In M →
      ¬ oca_nsvEdge (oca_tripleCode A a₁ b₁ c₁) (oca_tripleCode A a₂ b₂ c₂) := by
    intro a₁ b₁ c₁ a₂ b₂ c₂ hG hPr ha₁ ha₂ hb₁ hc₁ hb₂ hc₂ ⟨_, m, hmW, hm3, hm0⟩
    rw [ha₁] at hPr hm0
    rw [ha₂] at hPr hm3
    have hSa := oca_tripleCode_mem_and_spec hAM hξ1 hb₁ hc₁
    have hSb := oca_tripleCode_mem_and_spec hAM hξ1 hb₂ hc₂
    have hFa := ((TransitiveModel.mem_funsIn hW hW).mp hSa.1).2
    have hFb := ((TransitiveModel.mem_funsIn hW hW).mp hSb.1).2
    have hmU2 := (hSb.2 m hmW).2.2.2.mp (apply_eq_of_mem (isFunction_of_isFunc hFb) hm3)
    have hmW1 := (hSa.2 m hmW).1.mp (apply_eq_of_mem (isFunction_of_isFunc hFa) hm0)
    have hmK : m ∈ K₁ := by
      by_contra hnotK
      exact hmW1 (hG m hmU2.2.2 hnotK)
    have hInR2 : ZFSet.pair m (zfNat.{u} 3) ∈ restrict (oca_tripleCode A ξ b₂ c₂) K₁ :=
      mem_restrict.mpr ⟨hm3, m, hmK, zfNat 3, rfl⟩
    have hIn1 : ZFSet.pair m (zfNat.{u} 3) ∈ oca_tripleCode A ξ b₁ c₁ :=
      (mem_restrict.mp (hPr.symm ▸ hInR2)).1
    exact hmW1 ((hSa.2 m hmW).2.2.2.mp (apply_eq_of_mem (isFunction_of_isFunc hFa) hIn1)).1
  rcases (oca_openPair_nsvBasis_iff hS1.1 hS2.1).mp (hHHom _ hc₁H _ hc₂H hcNe) with hE | hE
  · exact hKill hG₁ hPrefEq rfl rfl hη₁1 hμ₁1 hη₂1 hμ₂1 hE
  · exact hKill hG₂ hPrefEq.symm rfl rfl hη₂1 hμ₂1 hη₁1 hμ₁1 hE

private theorem oca_nsv_isTrip_pd (tI aI bI cI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    ∃ q ∈ ρ tI, ∃ u ∈ q, ρ tI = ZFSet.pair u (ρ cI) ∧ u = ZFSet.pair (ρ aI) (ρ bI)) :=
  PureDelta0.bex tI (PureDelta0.bex 0
    ((PureDelta0.isPair 0 (cI + 2) (tI + 2)).and (PureDelta0.isPair (aI + 2) (bI + 2) 0)))

private theorem oca_nsv_isTrip_iff (t a b c : ZFSet.{u}) :
    (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u c ∧ u = ZFSet.pair a b) ↔
      t = ZFSet.pair (ZFSet.pair a b) c :=
  ⟨fun ⟨_, _, _, _, ht, hu⟩ => hu ▸ ht,
   fun ht => ⟨{ZFSet.pair a b}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair a b,
     ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩

/-- Auxiliary lex order on triples `((ξ, η), μ)` for `oca_nsv_half1_contradiction`. -/
private def oca_nsv_lexLt (t₁ t₂ : ZFSet.{u}) : Prop :=
  ∃ ξ₁ η₁ μ₁ ξ₂ η₂ μ₂,
    t₁ = ZFSet.pair (ZFSet.pair ξ₁ η₁) μ₁ ∧ t₂ = ZFSet.pair (ZFSet.pair ξ₂ η₂) μ₂ ∧
    (ξ₁ ∈ ξ₂ ∨ (ξ₁ = ξ₂ ∧ η₁ ∈ η₂) ∨ (ξ₁ = ξ₂ ∧ η₁ = η₂ ∧ μ₁ ∈ μ₂))

/-- Auxiliary recursion step building an increasing `ω₁`-sequence in `T_H`. -/
private noncomputable def oca_nsv_seqStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (T_H α r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let B := ZFSet.sUnion (ZFSet.sep (fun μ => ∃ β ∈ α, ∃ t ∈ ran r, ZFSet.pair β t ∈ r ∧
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) (aleph1In M))
  if h : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
      ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
        t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ oca_nsv_lexLt t' t
  then Classical.choose h else ∅

private theorem oca_nsv_half1_exGt {A H : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hHM : H ∈ M) (hHSub : H ⊆ ran (oca_nsvCodeMap M A)) (hHUnc : ¬ IsCountableIn M H)
    (hHHom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair oca_nsvBasis.{u} x y) :
    let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ oca_nsvCodeMap M A) (oca_tripleAll M)
    T_H ∈ M ∧ ∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      γ ∈ ξ ∧ ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, hMapInj, _⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ oca_nsvCodeMap M A) (oca_tripleAll M)
  have hTHM : T_H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ f ∈ ρ 1, ZFSet.pair (ρ 0) f ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := M) [H, oca_nsvCodeMap M A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      oca_tripleAll_mem
  have hTHUnc : ¬ IsCountableIn M T_H := by
    intro hC
    let Φ := ZFSet.sep (fun pr => ∃ t ∈ T_H, ∃ f ∈ H, pr = ZFSet.pair t f ∧ pr ∈ oca_nsvCodeMap M A)
      (ZFSet.prod T_H H)
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ t ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair t f ∧ ρ 0 ∈ ρ 3) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 2 5)))
      have hD1 := hRaw.toDefinable1 (M := M) [T_H, H, oca_nsvCodeMap M A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hTHM hHM)
    refine hHUnc (isCountableIn_of_hasSurjectionIn hHM hTHM
      ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun f hfH => ?_⟩ hC)
    · obtain ⟨_, f, hfH, htf⟩ := ZFSet.mem_sep.mp ht
      exact ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hfH⟩, t, ht, f, hfH, rfl, htf⟩,
        fun f' hf' => by
          obtain ⟨_, _, _, _, _, hEq, hMem⟩ := ZFSet.mem_sep.mp hf'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact (isFunction_of_isFunc hMapInj.1).2 t f' f hMem htf⟩
    · obtain ⟨t, htf⟩ := mem_ran.mp (hHSub hfH)
      have htTH : t ∈ T_H :=
        ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hMapInj.1.1 htf)).1, f, hfH, htf⟩
      exact ⟨t, htTH, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htTH, hfH⟩, t, htTH, f, hfH,
        rfl, htf⟩⟩
  refine ⟨hTHM, fun γ hγ1 => ?_⟩
  by_contra hNo; push Not at hNo
  have hγs1 : insert γ γ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 γ hγ1
  have hγsM : insert γ γ ∈ M := hT h1M hγs1
  let projξ := ZFSet.sep (fun pr => ∃ t ∈ T_H, ∃ ξ ∈ insert γ γ, pr = ZFSet.pair t ξ ∧
      ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ)
    (ZFSet.prod T_H (insert γ γ))
  have hProjM : projξ ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (oca_nsv_isTrip_pd 3 2 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [T_H, insert γ γ, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hTHM hγsM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
  have hProjFunc : ZFSet.IsFunc T_H (insert γ γ) projξ := by
    refine ⟨ZFSet.sep_subset, fun t ht => ?_⟩
    obtain ⟨ξ, hξ1, η, hη1, μ, hμ1, htEq, _, _⟩ := mem_oca_tripleAll.mp (ZFSet.mem_sep.mp ht).1
    have hξIn : ξ ∈ insert γ γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
          (isOrdinal_aleph1In.mem hξ1) with hlt | rfl | hgt
      · exact (hNo ξ hξ1 η hη1 μ hμ1 hlt (htEq ▸ ht)).elim
      · exact ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_of_mem _ hgt
    refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hξIn⟩, t, ht, ξ, hξIn, rfl,
      η, hη1, μ, hμ1, htEq⟩, fun ξ' hξ' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, htEq'⟩ := ZFSet.mem_sep.mp hξ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨h01, _⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq')
    exact (ZFSet.pair_inj.mp h01).1.symm
  obtain ⟨ξ, hξIn, hFibUnc⟩ := pigeonhole_uncountable_to_countable hTHM hγsM hProjM hTHUnc
    (isCountableIn_of_mem_aleph1In hγs1) hProjFunc
  have hξ1 : ξ ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hγs1 hξIn
  have hFibSub : ZFSet.sep (fun t => ZFSet.pair t ξ ∈ projξ) T_H ⊆
      ZFSet.sep (fun t => ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ apply (oca_nsvCodeMap M A) t ∈ H)
        (oca_tripleAll M) := fun t ht => by
    obtain ⟨htTH, htp⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨_, _, _, _, _, hEq, η, hη1, μ, hμ1, htEq⟩ := ZFSet.mem_sep.mp htp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨htAll, f, hfH, htf⟩ := ZFSet.mem_sep.mp htTH
    exact ZFSet.mem_sep.mpr ⟨htAll, η, hη1, μ, hμ1, htEq,
      (apply_eq_of_mem (isFunction_of_isFunc hMapInj.1) htf).symm ▸ hfH⟩
  have hFibM : ZFSet.sep (fun t => ZFSet.pair t ξ ∈ projξ) T_H ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [ξ, projξ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hT h1M hξ1
      · exact hProjM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hTHM
  exact hFibUnc (isCountableIn_of_subset hFibM
    (oca_nsv_half1_Txi_and_bndF_mem hAM hATower hHM hHSub hξ1).1 hFibSub
    (oca_nsv_half1_fix_countable hAM hATower hHM hHSub hHHom hξ1))

private theorem oca_nsv_seqStep_uniq_best {T_H B t₁ t₂ : ZFSet.{u}}
    (h1 : t₁ ∈ T_H ∧ (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t₁ = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
      ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
        t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ oca_nsv_lexLt t' t₁)
    (h2 : t₂ ∈ T_H ∧ (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t₂ = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
      ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
        t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ oca_nsv_lexLt t' t₂) :
    t₁ = t₂ := by
  obtain ⟨ht₁, ⟨ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, rfl, hB₁⟩, hMin₁⟩ := h1
  obtain ⟨ht₂, ⟨ξ₂, hξ₂, η₂, hη₂, μ₂, hμ₂, rfl, hB₂⟩, hMin₂⟩ := h2
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ₁)
      (isOrdinal_aleph1In.mem hξ₂) with hlt | rfl | hgt
  · exact (hMin₂ _ ht₁ ⟨ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, rfl, hB₁⟩
      ⟨ξ₁, η₁, μ₁, ξ₂, η₂, μ₂, rfl, rfl, Or.inl hlt⟩).elim
  · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hη₁)
        (isOrdinal_aleph1In.mem hη₂) with hlt | rfl | hgt
    · exact (hMin₂ _ ht₁ ⟨ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, rfl, hB₁⟩
        ⟨ξ₁, η₁, μ₁, ξ₁, η₂, μ₂, rfl, rfl, Or.inr (Or.inl ⟨rfl, hlt⟩)⟩).elim
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hμ₁)
          (isOrdinal_aleph1In.mem hμ₂) with hlt | rfl | hgt
      · exact (hMin₂ _ ht₁ ⟨ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, rfl, hB₁⟩
          ⟨ξ₁, η₁, μ₁, ξ₁, η₁, μ₂, rfl, rfl, Or.inr (Or.inr ⟨rfl, rfl, hlt⟩)⟩).elim
      · rfl
      · exact (hMin₁ _ ht₂ ⟨ξ₁, hξ₁, η₁, hη₁, μ₂, hμ₂, rfl, hB₂⟩
          ⟨ξ₁, η₁, μ₂, ξ₁, η₁, μ₁, rfl, rfl, Or.inr (Or.inr ⟨rfl, rfl, hgt⟩)⟩).elim
    · exact (hMin₁ _ ht₂ ⟨ξ₁, hξ₁, η₂, hη₂, μ₂, hμ₂, rfl, hB₂⟩
        ⟨ξ₁, η₂, μ₂, ξ₁, η₁, μ₁, rfl, rfl, Or.inr (Or.inl ⟨rfl, hgt⟩)⟩).elim
  · exact (hMin₁ _ ht₂ ⟨ξ₂, hξ₂, η₂, hη₂, μ₂, hμ₂, rfl, hB₂⟩
      ⟨ξ₂, η₂, μ₂, ξ₁, η₁, μ₁, rfl, rfl, Or.inl hgt⟩).elim

private theorem oca_nsv_seqStep_def {T_H : ZFSet.{u}}
    (hTHM : T_H ∈ M) (hTHSub : T_H ⊆ oca_tripleAll M) :
    Definable3 M (fun α r y => y = oca_nsv_seqStep M T_H α r) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hIsB : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, ∃ μ ∈ ρ 5, z ∈ μ ∧ ∃ β ∈ ρ 1, ∃ t ∈ ran (ρ 2), ZFSet.pair β t ∈ ρ 2 ∧
        ∃ ξ ∈ ρ 5, ∃ η ∈ ρ 5, ∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧
      (∀ μ ∈ ρ 5, (∃ β ∈ ρ 1, ∃ t ∈ ran (ρ 2), ZFSet.pair β t ∈ ρ 2 ∧
        ∃ ξ ∈ ρ 5, ∃ η ∈ ρ 5, ∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) →
        ∀ z ∈ μ, z ∈ ρ 0)) :=
    (PureDelta0.ball 0 (PureDelta0.bex 6 ((PureDelta0.mem 1 0).and
      (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
        (PureDelta0.bex 9 (PureDelta0.bex 10 (oca_nsv_isTrip_pd 2 1 0 4))))))))).and
    (PureDelta0.ball 5 ((PureDelta0.bex 2 (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 1 0 5).and
      (PureDelta0.bex 8 (PureDelta0.bex 9 (oca_nsv_isTrip_pd 2 1 0 4)))))).imp
      (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
  have hGt (tI bI w1I : ℕ) : PureDelta0 _ :=
    PureDelta0.bex w1I (PureDelta0.bex (w1I + 1) (PureDelta0.bex (w1I + 2)
      ((oca_nsv_isTrip_pd (tI + 3) 2 1 0).and (PureDelta0.mem (bI + 3) 2))))
  have hLex (t1I t2I w1I : ℕ) : PureDelta0 _ :=
    PureDelta0.bex w1I (PureDelta0.bex (w1I + 1) (PureDelta0.bex (w1I + 2)
    (PureDelta0.bex (w1I + 3) (PureDelta0.bex (w1I + 4) (PureDelta0.bex (w1I + 5)
      ((oca_nsv_isTrip_pd (t1I + 6) 5 4 3).and ((oca_nsv_isTrip_pd (t2I + 6) 2 1 0).and
        ((PureDelta0.mem 5 2).or
          (((PureDelta0.eq 5 2).and (PureDelta0.mem 4 1)).or
           ((PureDelta0.eq 5 2).and ((PureDelta0.eq 4 1).and (PureDelta0.mem 3 0))))))))))))
  have hBest (tI bI thI w1I : ℕ) : PureDelta0 _ :=
    (PureDelta0.mem tI thI).and ((hGt tI bI w1I).and
      (PureDelta0.ball thI ((hGt 0 (bI + 1) (w1I + 1)).imp (hLex 0 (tI + 1) (w1I + 1)).not)))
  have hInner : PureDelta0 _ :=
    hIsB.and ((hBest 3 0 4 5).or
      ((PureDelta0.ball 4 (hBest 0 1 5 6).not).and (PureDelta0.eq 3 6)))
  have hSpec := oca_pureDelta0_ex_toDefinable3 (M := M) hInner [T_H, aleph1In M, ∅] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact hTHM
    · exact h1M
    · exact TransitiveModel.empty_mem M)
  refine hSpec.of_iff fun ρ hρ => ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    oca_nsv_isTrip_iff]
  have hαM := hρ 0
  have hrM := hρ 1
  let B := ZFSet.sUnion (ZFSet.sep (fun μ => ∃ β ∈ ρ 0, ∃ t ∈ ran (ρ 1), ZFSet.pair β t ∈ ρ 1 ∧
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) (aleph1In M))
  have hBM : B ∈ M := by
    have hRawB : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (oca_nsv_isTrip_pd 2 1 0 4)))))
    have hDB := hRawB.toDefinable1 (M := M) [ρ 0, ρ 1, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable (hDB.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        oca_nsv_isTrip_iff]) h1M)
  have hIsBIff : ∀ B',
      ((∀ z ∈ B', ∃ μ ∈ aleph1In M, z ∈ μ ∧ ∃ β ∈ ρ 0, ∃ t ∈ ran (ρ 1), ZFSet.pair β t ∈ ρ 1 ∧
          ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) ∧
       (∀ μ ∈ aleph1In M, (∃ β ∈ ρ 0, ∃ t ∈ ran (ρ 1), ZFSet.pair β t ∈ ρ 1 ∧
          ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) →
          ∀ z ∈ μ, z ∈ B')) ↔ B' = B := fun B' => by
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]; constructor
      · intro hz
        obtain ⟨μ, hμ1, hzμ, hRest⟩ := h1 z hz
        exact ⟨μ, ZFSet.mem_sep.mpr ⟨hμ1, hRest⟩, hzμ⟩
      · rintro ⟨μ, hμS, hzμ⟩
        obtain ⟨hμ1, hRest⟩ := ZFSet.mem_sep.mp hμS
        exact h2 μ hμ1 hRest z hzμ
    · rintro rfl; constructor
      · intro z hz
        obtain ⟨μ, hμS, hzμ⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨hμ1, hRest⟩ := ZFSet.mem_sep.mp hμS
        exact ⟨μ, hμ1, hzμ, hRest⟩
      · intro μ hμ1 hRest z hzμ
        exact ZFSet.mem_sUnion.mpr ⟨μ, ZFSet.mem_sep.mpr ⟨hμ1, hRest⟩, hzμ⟩
  have hLexIff : ∀ t₁ ∈ T_H, ∀ t₂ ∈ T_H,
      (∃ ξ₁ ∈ aleph1In M, ∃ η₁ ∈ aleph1In M, ∃ μ₁ ∈ aleph1In M,
        ∃ ξ₂ ∈ aleph1In M, ∃ η₂ ∈ aleph1In M, ∃ μ₂ ∈ aleph1In M,
          t₁ = ZFSet.pair (ZFSet.pair ξ₁ η₁) μ₁ ∧ t₂ = ZFSet.pair (ZFSet.pair ξ₂ η₂) μ₂ ∧
          (ξ₁ ∈ ξ₂ ∨ (ξ₁ = ξ₂ ∧ η₁ ∈ η₂) ∨ (ξ₁ = ξ₂ ∧ η₁ = η₂ ∧ μ₁ ∈ μ₂))) ↔
      oca_nsv_lexLt t₁ t₂ := fun t₁ ht₁ t₂ ht₂ => by
    obtain ⟨ξ₁', hξ₁', η₁', hη₁', μ₁', hμ₁', ht₁Eq, _, _⟩ := mem_oca_tripleAll.mp (hTHSub ht₁)
    obtain ⟨ξ₂', hξ₂', η₂', hη₂', μ₂', hμ₂', ht₂Eq, _, _⟩ := mem_oca_tripleAll.mp (hTHSub ht₂)
    constructor
    · rintro ⟨ξ₁, _, η₁, _, μ₁, _, ξ₂, _, η₂, _, μ₂, _, h1, h2, hCmp⟩
      exact ⟨ξ₁, η₁, μ₁, ξ₂, η₂, μ₂, h1, h2, hCmp⟩
    · rintro ⟨ξ₁, η₁, μ₁, ξ₂, η₂, μ₂, h1, h2, hCmp⟩
      obtain ⟨h01, hμ1Eq⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans h1)
      obtain ⟨hξ1Eq, hη1Eq⟩ := ZFSet.pair_inj.mp h01
      obtain ⟨h02, hμ2Eq⟩ := ZFSet.pair_inj.mp (ht₂Eq.symm.trans h2)
      obtain ⟨hξ2Eq, hη2Eq⟩ := ZFSet.pair_inj.mp h02
      exact ⟨ξ₁, hξ1Eq ▸ hξ₁', η₁, hη1Eq ▸ hη₁', μ₁, hμ1Eq ▸ hμ₁',
        ξ₂, hξ2Eq ▸ hξ₂', η₂, hη2Eq ▸ hη₂', μ₂, hμ2Eq ▸ hμ₂', h1, h2, hCmp⟩
  have hBestIff : ∀ t,
      (t ∈ T_H ∧
        (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
        ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
          t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') →
          ¬ (∃ ξ₁ ∈ aleph1In M, ∃ η₁ ∈ aleph1In M, ∃ μ₁ ∈ aleph1In M,
            ∃ ξ₂ ∈ aleph1In M, ∃ η₂ ∈ aleph1In M, ∃ μ₂ ∈ aleph1In M,
              t' = ZFSet.pair (ZFSet.pair ξ₁ η₁) μ₁ ∧ t = ZFSet.pair (ZFSet.pair ξ₂ η₂) μ₂ ∧
              (ξ₁ ∈ ξ₂ ∨ (ξ₁ = ξ₂ ∧ η₁ ∈ η₂) ∨ (ξ₁ = ξ₂ ∧ η₁ = η₂ ∧ μ₁ ∈ μ₂)))) ↔
      (t ∈ T_H ∧ (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
        ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
          t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ oca_nsv_lexLt t' t) := fun t =>
    and_congr_right fun htTH => and_congr_right fun _ =>
      forall_congr' fun t' => imp_congr_right fun ht'TH =>
        imp_congr_right fun _ => not_congr (hLexIff t' ht'TH t htTH)
  constructor
  · rintro ⟨B', _, hB'Eq, hCase⟩
    have hEqB : B' = B := (hIsBIff B').mp hB'Eq
    subst hEqB
    dsimp only [oca_nsv_seqStep]
    rcases hCase with hB1 | ⟨hNo, hEq0⟩
    · have hB1' := (hBestIff (ρ 2)).mp hB1
      have hEx' : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
            t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
          ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
            t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ oca_nsv_lexLt t' t :=
        ⟨ρ 2, hB1'⟩
      have hVal : (open Classical in
          if h : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
              t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
            ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
              t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ oca_nsv_lexLt t' t
          then Classical.choose h else ∅) = Classical.choose hEx' := by
        classical exact dite_eq_left hEx'
      rw [hVal]
      exact oca_nsv_seqStep_uniq_best hB1' (Classical.choose_spec hEx')
    · have hNotEx : ¬ ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
            t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
          ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
            t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ oca_nsv_lexLt t' t :=
        fun ⟨t, ht⟩ => hNo t ht.1 ((hBestIff t).mpr ht)
      have hVal : (open Classical in
          if h : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
              t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ B ∈ ξ) ∧
            ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
              t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ B ∈ ξ') → ¬ oca_nsv_lexLt t' t
          then Classical.choose h else ∅) = ∅ := by
        classical exact dite_eq_right hNotEx
      rw [hVal]; exact hEq0
  · intro hEq; refine ⟨B, hBM, (hIsBIff B).mpr rfl, ?_⟩
    dsimp only [oca_nsv_seqStep] at hEq
    split_ifs at hEq with hEx'
    · exact Or.inl ((hBestIff (ρ 2)).mpr (hEq ▸ Classical.choose_spec hEx'))
    · exact Or.inr ⟨fun t _ hB' => hEx' ⟨t, (hBestIff t).mp hB'⟩, hEq⟩

private theorem oca_nsv_half1_lexMin {T_H : ZFSet.{u}}
    (hExGt : ∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      γ ∈ ξ ∧ ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H) :
    ∀ γ ∈ aleph1In M,
      ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ γ ∈ ξ) ∧
        ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
          t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ γ ∈ ξ') → ¬ oca_nsv_lexLt t' t := by
  intro γ hγ1
  obtain ⟨ξ₀, hξ₀, η₀, hη₀, μ₀, hμ₀, hγξ₀, ht₀⟩ := hExGt γ hγ1
  let S₁ : Set Ordinal.{u} := { rk | ∃ ξ ∈ aleph1In M, rk = ξ.rank ∧ γ ∈ ξ ∧
    ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M, ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H }
  obtain ⟨ξ, hξ1, hξr, hγξ, η₁, hη₁, μ₁, hμ₁, ht₁⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₁
      ⟨ξ₀.rank, ξ₀, hξ₀, rfl, hγξ₀, η₀, hη₀, μ₀, hμ₀, ht₀⟩
  let S₂ : Set Ordinal.{u} := { rk | ∃ η ∈ aleph1In M, rk = η.rank ∧
    ∃ μ ∈ aleph1In M, ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H }
  obtain ⟨η, hη1, hηr, μ₂, hμ₂, ht₂⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₂
      ⟨η₁.rank, η₁, hη₁, rfl, μ₁, hμ₁, ht₁⟩
  let S₃ : Set Ordinal.{u} := { rk | ∃ μ ∈ aleph1In M, rk = μ.rank ∧
    ZFSet.pair (ZFSet.pair ξ η) μ ∈ T_H }
  obtain ⟨μ, hμ1, hμr, ht⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₃ ⟨μ₂.rank, μ₂, hμ₂, rfl, ht₂⟩
  refine ⟨ZFSet.pair (ZFSet.pair ξ η) μ, ht, ⟨ξ, hξ1, η, hη1, μ, hμ1, rfl, hγξ⟩,
    fun t' ht' ⟨ξ', hξ', η', hη', μ', hμ', ht'Eq, hγξ'⟩ hLex => ?_⟩
  obtain ⟨a₁, b₁, c₁, a₂, b₂, c₂, hE1, hE2, hCmp⟩ := hLex
  obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht'Eq.symm.trans hE1)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
  obtain ⟨h02, rfl⟩ := ZFSet.pair_inj.mp hE2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h02
  rcases hCmp with hlt | ⟨rfl, hlt⟩ | ⟨rfl, rfl, hlt⟩
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₁
      ⟨ξ', hξ', rfl, hγξ', η', hη', μ', hμ', ht'Eq ▸ ht'⟩ (hξr ▸ ZFSet.rank_lt_of_mem hlt)
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₂
      ⟨η', hη', rfl, μ', hμ', ht'Eq ▸ ht'⟩ (hηr ▸ ZFSet.rank_lt_of_mem hlt)
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₃
      ⟨μ', hμ', rfl, ht'Eq ▸ ht'⟩ (hμr ▸ ZFSet.rank_lt_of_mem hlt)

private theorem oca_nsv_half1_build_seq {A H : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hHM : H ∈ M) (hHSub : H ⊆ ran (oca_nsvCodeMap M A)) (hHUnc : ¬ IsCountableIn M H)
    (hHHom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair oca_nsvBasis.{u} x y) :
    let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ oca_nsvCodeMap M A) (oca_tripleAll M)
    let seq := wfRecGraph (oca_nsv_seqStep M T_H) (aleph1In M)
    seq ∈ M ∧ IsFunction seq ∧
    (∀ α ∈ aleph1In M, apply seq α = wfRec (oca_nsv_seqStep M T_H) α) ∧
    (∀ α ∈ aleph1In M, wfRec (oca_nsv_seqStep M T_H) α ∈ T_H ∧
      ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
        wfRec (oca_nsv_seqStep M T_H) β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
        wfRec (oca_nsv_seqStep M T_H) α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα) ∧
    (∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ ∧
      oca_tripleCode A ξ η μ ∈ H) ∧
    (∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ → α ⊆ ξ) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨_, hMapInj, hMapApply⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  obtain ⟨hTHM, hExGt⟩ := oca_nsv_half1_exGt hAM hATower hHM hHSub hHUnc hHHom
  let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ oca_nsvCodeMap M A) (oca_tripleAll M)
  have hLexMin := oca_nsv_half1_lexMin (M := M) hExGt
  have hSeqStepM : ∀ α ∈ M, ∀ r ∈ M, oca_nsv_seqStep M T_H α r ∈ M := fun α _ r _ => by
    dsimp only [oca_nsv_seqStep]; split_ifs with h
    · exact hT hTHM (Classical.choose_spec h).1
    · exact TransitiveModel.empty_mem M
  have hSeqStepDef := oca_nsv_seqStep_def (M := M) hTHM ZFSet.sep_subset
  let seq := wfRecGraph (oca_nsv_seqStep M T_H) (aleph1In M)
  have hSeqM : seq ∈ M := wfRecGraph_mem hSeqStepM hSeqStepDef h1M
  have hSeqFn : IsFunction seq := ⟨fun p hp => by
    obtain ⟨α, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨α, wfRec (oca_nsv_seqStep M T_H) α, rfl⟩,
    fun α y₁ y₂ h1 h2 => by
      obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact congrArg (wfRec (oca_nsv_seqStep M T_H)) hEq⟩
  have hSeqApply : ∀ α ∈ aleph1In M, apply seq α = wfRec (oca_nsv_seqStep M T_H) α := fun α hα =>
    apply_eq_of_mem hSeqFn (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  have hSeqProp : ∀ α ∈ aleph1In M,
      wfRec (oca_nsv_seqStep M T_H) α ∈ T_H ∧
      ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
        wfRec (oca_nsv_seqStep M T_H) β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
        wfRec (oca_nsv_seqStep M T_H) α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα := by
    intro α hα1
    refine ZFSet.mem_wf.induction
      (C := fun α => α ∈ aleph1In M → wfRec (oca_nsv_seqStep M T_H) α ∈ T_H ∧
        ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
          wfRec (oca_nsv_seqStep M T_H) β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
          wfRec (oca_nsv_seqStep M T_H) α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
      α (fun α ih hα1 => ?_) hα1
    rw [wfRec_eq]
    let r := wfRecGraph (oca_nsv_seqStep M T_H) α
    have hαM : α ∈ M := hT h1M hα1
    have hrM : r ∈ M := wfRecGraph_mem hSeqStepM hSeqStepDef hαM
    let Sμ := ZFSet.sep (fun μ => ∃ β ∈ α, ∃ t ∈ ran r, ZFSet.pair β t ∈ r ∧
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ) (aleph1In M)
    have hSμM : Sμ ∈ M := by
      have hRaw : PureDelta0 _ :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex 5 (PureDelta0.bex 6 (oca_nsv_isTrip_pd 2 1 0 4)))))
      have hD1 := hRaw.toDefinable1 (M := M) [α, r, aleph1In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          oca_nsv_isTrip_iff]) h1M
    have hSμCnt : IsCountableIn M Sμ := by
      let sur := ZFSet.sep (fun pr => ∃ β ∈ α, ∃ μ ∈ Sμ, pr = ZFSet.pair β μ ∧
          ∃ t ∈ ran r, ZFSet.pair β t ∈ r ∧
            ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, t = ZFSet.pair (ZFSet.pair ξ η) μ)
        (ZFSet.prod α Sμ)
      have hSurM : sur ∈ M := by
        have hRaw : PureDelta0 _ :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
              (PureDelta0.bex 7 (PureDelta0.bex 8 (oca_nsv_isTrip_pd 2 1 0 3)))))))
        have hD1 := hRaw.toDefinable1 (M := M) [α, Sμ, r, aleph1In M] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ,
            oca_nsv_isTrip_iff]) (TransitiveModel.prod_mem hαM hSμM)
      refine isCountableIn_of_hasSurjectionIn hSμM hαM ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun β hβα =>
          ?_⟩,
        fun μ hμ => ?_⟩ (isCountableIn_of_mem_aleph1In hα1)
      · have hβTH := (ih β hβα (isOrdinal_aleph1In.isTransitive _ hα1 hβα)).1
        obtain ⟨ξ, hξ, η, hη, μ, hμ1, htEq, _, _⟩ := mem_oca_tripleAll.mp (ZFSet.mem_sep.mp hβTH).1
        have hβt : ZFSet.pair β (wfRec (oca_nsv_seqStep M T_H) β) ∈ r :=
          mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
        have hμS : μ ∈ Sμ := ZFSet.mem_sep.mpr ⟨hμ1, β, hβα, _, mem_ran.mpr ⟨β, hβt⟩, hβt,
          ξ, hξ, η, hη, htEq⟩
        refine ⟨μ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hμS⟩, β, hβα, μ, hμS, rfl,
          _, mem_ran.mpr ⟨β, hβt⟩, hβt, ξ, hξ, η, hη, htEq⟩, fun μ' hμ' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, _, _, hβt', _, _, _, _, ht'Eq⟩ := ZFSet.mem_sep.mp hμ'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨_, _, hEqr⟩ := mem_wfRecGraph.mp hβt'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqr
        exact (ZFSet.pair_inj.mp (htEq.symm.trans ht'Eq)).2.symm
      · obtain ⟨_, β, hβα, t, htR, hβt, ξ, hξ, η, hη, htEq⟩ := ZFSet.mem_sep.mp hμ
        exact ⟨β, hβα, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hμ⟩, β, hβα, μ, hμ, rfl,
          t, htR, hβt, ξ, hξ, η, hη, htEq⟩⟩
    have hB1 : ZFSet.sUnion Sμ ∈ aleph1In M := by
      obtain ⟨γ, hγ1, hγB⟩ := exists_bound_of_isCountableIn_aleph1 hSμM ZFSet.sep_subset hSμCnt
      have hOrdU : ZFSet.IsOrdinal (ZFSet.sUnion Sμ) := by
        rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
        refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
        · obtain ⟨μ, hμS, hxμ⟩ := ZFSet.mem_sUnion.mp hx
          exact ZFSet.mem_sUnion.mpr ⟨μ, hμS,
            (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hμS).1).isTransitive _ hxμ hy⟩
        · obtain ⟨μ, hμS, hxμ⟩ := ZFSet.mem_sUnion.mp hx
          exact (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hμS).1).mem hxμ
      rcases ZFSet.IsOrdinal.mem_trichotomous hOrdU (isOrdinal_aleph1In.mem
        hγ1) with hlt | rfl | hgt
      · exact isOrdinal_aleph1In.isTransitive _ hγ1 hlt
      · exact hγ1
      · obtain ⟨μ, hμS, hγμ⟩ := ZFSet.mem_sUnion.mp hgt
        exact (ZFSet.mem_irrefl γ ((isOrdinal_aleph1In.mem hγ1).isTransitive _
            (hγB μ hμS) hγμ)).elim
    have hEx' := hLexMin (ZFSet.sUnion Sμ) hB1
    dsimp only [oca_nsv_seqStep]
    have hVal : (open Classical in
      if h : ∃ t ∈ T_H, (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ZFSet.sUnion Sμ ∈ ξ) ∧
        ∀ t' ∈ T_H, (∃ ξ' ∈ aleph1In M, ∃ η' ∈ aleph1In M, ∃ μ' ∈ aleph1In M,
          t' = ZFSet.pair (ZFSet.pair ξ' η') μ' ∧ ZFSet.sUnion Sμ ∈ ξ') → ¬ oca_nsv_lexLt t' t
      then Classical.choose h else ∅) = Classical.choose hEx' := by
      classical exact dite_eq_left hEx'
    rw [hVal]
    obtain ⟨htTH, ⟨ξα, hξα1, _, _, _, _, htαEq, hBξ⟩, _⟩ := Classical.choose_spec hEx'
    refine ⟨htTH, fun β hβα ξβ ηβ μβ ξα' ηα' μα' hβEq hαEq => ?_⟩
    obtain ⟨h01, _⟩ := ZFSet.pair_inj.mp (htαEq.symm.trans hαEq)
    have hξEq := (ZFSet.pair_inj.mp h01).1
    subst hξEq
    have hβTH := (ih β hβα (isOrdinal_aleph1In.isTransitive _ hα1 hβα)).1
    obtain ⟨ξβ', hξβ1, ηβ', hηβ1, μβ', hμβ1, hβEq', _, _⟩ :=
        mem_oca_tripleAll.mp (ZFSet.mem_sep.mp hβTH).1
    obtain ⟨h0b, rfl⟩ := ZFSet.pair_inj.mp (hβEq.symm.trans hβEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0b
    have hβt : ZFSet.pair β (wfRec (oca_nsv_seqStep M T_H) β) ∈ r :=
        mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
    have hμβS : μβ ∈ Sμ := ZFSet.mem_sep.mpr ⟨hμβ1, β, hβα, _, mem_ran.mpr ⟨β, hβt⟩, hβt,
      ξβ, hξβ1, ηβ, hηβ1, hβEq⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hμβ1)
        (isOrdinal_aleph1In.mem hB1) with hlt | rfl | hgt
    · exact (isOrdinal_aleph1In.mem hξα1).isTransitive _ hBξ hlt
    · exact hBξ
    · exact (ZFSet.mem_irrefl (ZFSet.sUnion Sμ) (ZFSet.mem_sUnion.mpr ⟨μβ, hμβS, hgt⟩)).elim
  have hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ ∧
      oca_tripleCode A ξ η μ ∈ H := fun α hα => by
    obtain ⟨htAll, f, hfH, htf⟩ := ZFSet.mem_sep.mp (hSeqProp α hα).1
    obtain ⟨ξ, hξ, η, hη, μ, hμ, htEq, h1, h2⟩ := mem_oca_tripleAll.mp htAll
    refine ⟨ξ, hξ, η, hη, μ, hμ, (hSeqApply α hα).trans htEq, h1, h2, ?_⟩
    have hfEq : f = oca_tripleCode A ξ η μ :=
      (apply_eq_of_mem (isFunction_of_isFunc hMapInj.1) htf).symm.trans
        (htEq ▸ hMapApply ξ hξ η hη μ hμ h1 h2)
    exact hfEq ▸ hfH
  have hSeqLe : ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ →
      α ⊆ ξ := fun α hα1 =>
    ZFSet.mem_wf.induction
      (C := fun α => α ∈ aleph1In M → ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ → α ⊆ ξ)
      α (fun α ih hα1 ξ η μ hαEq β hβα => by
        have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hα1 hβα
        obtain ⟨ξβ, hξβ1, ηβ, hηβ1, μβ, hμβ1, hβEq, h1β, h2β, _⟩ := hSeqCoords β hβ1
        have hβSub : β ⊆ ξβ := ih β hβα hβ1 ξβ ηβ μβ hβEq
        have hμβξ : μβ ∈ ξ := (hSeqProp α hα1).2 β hβα ξβ ηβ μβ ξ η μ
          ((hSeqApply β hβ1).symm.trans hβEq) ((hSeqApply α hα1).symm.trans hαEq)
        obtain ⟨ξ', hξ', _, _, _, _, hEq', _, _, _⟩ := hSeqCoords α hα1
        have hξ1 : ξ ∈ aleph1In M :=
            (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hαEq.symm.trans hEq')).1).1 ▸ hξ'
        have hξβξ : ξβ ∈ ξ := (isOrdinal_aleph1In.mem hξ1).isTransitive _ hμβξ
          ((isOrdinal_aleph1In.mem hμβ1).isTransitive _ h2β h1β)
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
            (isOrdinal_aleph1In.mem hξβ1) with hlt | rfl | hgt
        · exact (isOrdinal_aleph1In.mem hξ1).isTransitive _ hξβξ hlt
        · exact hξβξ
        · exact (ZFSet.mem_irrefl ξβ (hβSub hgt)).elim) hα1
  exact ⟨hSeqM, hSeqFn, hSeqApply, hSeqProp, hSeqCoords, hSeqLe⟩

private theorem oca_nsv_half1_club_unb {seq : ZFSet.{u}}
    (hSeqM : seq ∈ M) (hSeqFn : IsFunction seq)
    (hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq)
    (hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
    (hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    {α₀ : ZFSet.{u}} (hα₀1 : α₀ ∈ aleph1In M) :
    ∃ lam ∈ ZFSet.sep (fun lam => lam ≠ ∅ ∧ ∀ β ∈ lam, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ∀ μ ∈ aleph1In M, ZFSet.pair β (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq → μ ∈ lam)
      (aleph1In M), α₀ ∈ lam := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let clStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if n = ∅ then insert α₀ α₀
    else ZFSet.sUnion (ZFSet.sep (fun γ => ∃ k ∈ n, n = insert k k ∧
        ∃ a ∈ ran r, ZFSet.pair k a ∈ r ∧
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair a (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ γ = insert μ μ) (aleph1In M))
  have hClBody (γI nI rI w1I seqI : ℕ) : PureDelta0 _ :=
    PureDelta0.bex nI ((PureDelta0.isSucc 0 (nI + 1)).and
      (PureDelta0.bex_ran (rI + 1) ((PureDelta0.pair_mem 1 0 (rI + 2)).and
        (PureDelta0.bex_ran (seqI + 2) ((PureDelta0.pair_mem 1 0 (seqI + 3)).and
          (PureDelta0.bex (w1I + 3) (PureDelta0.bex (w1I + 4) (PureDelta0.bex (w1I + 5)
            ((oca_nsv_isTrip_pd 3 2 1 0).and (PureDelta0.isSucc 0 (γI + 6)))))))))))
  have hClBodyIff : ∀ n r γ,
      (∃ k ∈ n, n = insert k k ∧ ∃ a ∈ ran r, ZFSet.pair k a ∈ r ∧
        ∃ t ∈ ran seq, ZFSet.pair a t ∈ seq ∧
          ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
            t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ γ = insert μ μ) ↔
      (∃ k ∈ n, n = insert k k ∧ ∃ a ∈ ran r, ZFSet.pair k a ∈ r ∧
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair a (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ γ = insert μ μ) := fun n r γ =>
    exists_congr fun k => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun a => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, _, hat, ξ, hξ, η, hη, μ, hμ, ht, hEq⟩ => ⟨ξ, hξ, η, hη, μ, hμ, ht ▸ hat, hEq⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hat, hEq⟩ =>
         ⟨_, mem_ran.mpr ⟨a, hat⟩, hat, ξ, hξ, η, hη, μ, hμ, rfl, hEq⟩⟩
  have hClStepM : ∀ n ∈ M, ∀ r ∈ M, clStep n r ∈ M := fun n hn r hr => by
    dsimp only [clStep]; split_ifs
    · exact hT h1M (isLimitOrdinal_aleph1In.2.2 α₀ hα₀1)
    · have hD1 := (hClBody 0 1 2 3 4).toDefinable1 (M := M) [n, r, aleph1In M, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable
          (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          oca_nsv_isTrip_iff]
        exact hClBodyIff n r _) h1M)
  have hClStepDef : Definable3 M (fun n r y => y = clStep n r) := by
    have hRaw : PureDelta0 _ :=
      ((PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)).or
      ((PureDelta0.isEmpty 0).not.and
        ((PureDelta0.ball 2 (PureDelta0.bex 5 ((PureDelta0.mem 1 0).and (hClBody 0 2 3 6 7)))).and
         (PureDelta0.ball 4 ((hClBody 0 1 2 5 6).imp (PureDelta0.ball 0 (PureDelta0.mem 0 4))))))
    have hD3 := hRaw.toDefinable3 (M := M) [insert α₀ α₀, aleph1In M, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hT h1M (isLimitOrdinal_aleph1In.2.2 α₀ hα₀1)
      · exact h1M
      · exact hSeqM)
    refine hD3.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff, clStep]
    split_ifs with h0
    · rw [h0]; simp
    · simp only [h0, false_and, false_or, not_false_eq_true, true_and]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]; constructor
        · intro hz; obtain ⟨γ, hγ1, hzγ, hB⟩ := h1 z hz
          exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ1, (hClBodyIff _ _ _).mp hB⟩, hzγ⟩
        · rintro ⟨γ, hγS, hzγ⟩; obtain ⟨hγ1, hB⟩ := ZFSet.mem_sep.mp hγS
          exact h2 γ hγ1 ((hClBodyIff _ _ _).mpr hB) z hzγ
      · intro hEq2; rw [hEq2]; constructor
        · intro z hz; obtain ⟨γ, hγS, hzγ⟩ := ZFSet.mem_sUnion.mp hz
          obtain ⟨hγ1, hB⟩ := ZFSet.mem_sep.mp hγS
          exact ⟨γ, hγ1, hzγ, (hClBodyIff _ _ _).mpr hB⟩
        · intro γ hγ1 hB z hzγ
          exact ZFSet.mem_sUnion.mpr ⟨γ, ZFSet.mem_sep.mpr ⟨hγ1, (hClBodyIff _ _ _).mp hB⟩, hzγ⟩
  let clGraph := wfRecGraph clStep ZFSet.omega.{u}
  have hClGraphM : clGraph ∈ M := wfRecGraph_mem hClStepM hClStepDef hW
  have hCl0 : wfRec clStep (zfNat.{u} 0) = insert α₀ α₀ := by
    rw [wfRec_eq]; dsimp only [clStep]; simp only [zfNat, ↓reduceIte]
  have hClStepSucc : ∀ k : ℕ, wfRec clStep (zfNat.{u} k) ∈ aleph1In M →
      ∀ ξ η μ, apply seq (wfRec clStep (zfNat.{u} k)) = ZFSet.pair (ZFSet.pair ξ η) μ →
        wfRec clStep (zfNat.{u} (k + 1)) = insert μ μ := fun k hk1 ξ η μ hEq => by
    obtain ⟨ξ', hξ', η', hη', μ', hμ', hEq', _, _⟩ := hSeqCoords _ hk1
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    rw [wfRec_eq]; dsimp only [clStep]
    have hNe : zfNat.{u} (k + 1) ≠ ∅ := fun h =>
      ZFSet.notMem_empty (zfNat k) (h ▸ ZFSet.mem_insert _ _)
    simp only [hNe, ↓reduceIte]
    have hPairS : ZFSet.pair (wfRec clStep (zfNat k)) (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq :=
      hEq ▸ hSeqDom _ hk1
    have hEqSing : ZFSet.sep (fun γ => ∃ j ∈ zfNat.{u} (k + 1), zfNat.{u} (k + 1) = insert j j ∧
        ∃ a ∈ ran (wfRecGraph clStep (zfNat (k + 1))),
          ZFSet.pair j a ∈ wfRecGraph clStep (zfNat (k + 1)) ∧
        ∃ ξ₁ ∈ aleph1In M, ∃ η₁ ∈ aleph1In M, ∃ μ₁ ∈ aleph1In M,
          ZFSet.pair a (ZFSet.pair (ZFSet.pair ξ₁ η₁) μ₁) ∈ seq ∧ γ = insert μ₁ μ₁) (aleph1In M) =
        {insert μ μ} := by
      ext γ; rw [ZFSet.mem_sep, ZFSet.mem_singleton]; constructor
      · rintro ⟨_, j, hj, hSuccEq, a, _, hja, ξ₁, _, η₁, _, μ₁, _, haS, rfl⟩
        obtain ⟨m, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hj)
        have hmEq : m = k := by
          have h1 : zfNat.{u} (k + 1) = zfNat.{u} (m + 1) := hSuccEq
          have := zfNat_injective h1; omega
        subst hmEq
        obtain ⟨_, _, hEqr⟩ := mem_wfRecGraph.mp hja
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqr
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hSeqFn.2 _ _ _ haS hPairS)
        rfl
      · rintro rfl
        have hkr : ZFSet.pair (zfNat k) (wfRec clStep (zfNat k)) ∈
            wfRecGraph clStep (zfNat (k + 1)) :=
          mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩
        exact ⟨isLimitOrdinal_aleph1In.2.2 μ hμ', zfNat k, ZFSet.mem_insert _ _, rfl,
          wfRec clStep (zfNat k), mem_ran.mpr ⟨_, hkr⟩, hkr, ξ, hξ', η, hη', μ, hμ', hPairS, rfl⟩
    rw [hEqSing, ZFSet.sUnion_singleton]
  have hClIn1 : ∀ k : ℕ, wfRec clStep (zfNat.{u} k) ∈ aleph1In M := fun k => by
    induction k with
    | zero => exact hCl0 ▸ isLimitOrdinal_aleph1In.2.2 α₀ hα₀1
    | succ k ih =>
      obtain ⟨ξk, _, ηk, _, μk, hμk1, hEqk, _, _⟩ := hSeqCoords _ ih
      rw [hClStepSucc k ih ξk ηk μk hEqk]; exact isLimitOrdinal_aleph1In.2.2 μk hμk1
  let B := ran clGraph
  have hBM : B ∈ M := ran_mem hClGraphM
  have hBSub : B ⊆ aleph1In M := fun a ha => by
    obtain ⟨n, hna⟩ := mem_ran.mp ha
    obtain ⟨n', hn'W, hEq⟩ := mem_wfRecGraph.mp hna
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
    exact hClIn1 k
  have hBCnt : IsCountableIn M B :=
    isCountableIn_of_hasSurjectionIn hBM hW ⟨clGraph, hClGraphM, ⟨fun pr hpr => by
      obtain ⟨n, hnW, rfl⟩ := mem_wfRecGraph.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hnW, mem_ran.mpr ⟨n, hpr⟩⟩, fun n hnW =>
        ⟨wfRec clStep n, mem_wfRecGraph.mpr ⟨n, hnW, rfl⟩, fun y hy => by
          obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩⟩,
      fun a ha => let ⟨n, hna⟩ := mem_ran.mp ha
        let ⟨_, hnW, hEq⟩ := mem_wfRecGraph.mp hna
        ⟨n, (ZFSet.pair_inj.mp hEq).1 ▸ hnW, hna⟩⟩ isCountableIn_omega
  obtain ⟨γ, hγ1, hγB⟩ := exists_bound_of_isCountableIn_aleph1 hBM hBSub hBCnt
  let lam := ZFSet.sUnion B
  have hlam1 : lam ∈ aleph1In M := by
    have hlamOrd : ZFSet.IsOrdinal lam := by
      rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
      refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
      · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
        exact ZFSet.mem_sUnion.mpr ⟨b, hbB,
            (isOrdinal_aleph1In.mem (hBSub hbB)).isTransitive _ hxb hy⟩
      · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
        exact (isOrdinal_aleph1In.mem (hBSub hbB)).mem hxb
    rcases ZFSet.IsOrdinal.mem_trichotomous hlamOrd (isOrdinal_aleph1In.mem
      hγ1) with hlt | rfl | hgt
    · exact isOrdinal_aleph1In.isTransitive _ hγ1 hlt
    · exact hγ1
    · obtain ⟨b, hbB, hγb⟩ := ZFSet.mem_sUnion.mp hgt
      exact (ZFSet.mem_irrefl γ ((isOrdinal_aleph1In.mem hγ1).isTransitive _ (hγB b hbB) hγb)).elim
  have hMemB : ∀ k : ℕ, wfRec clStep (zfNat.{u} k) ∈ B := fun k =>
    mem_ran.mpr ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_omega k, rfl⟩⟩
  have hα₀lam : α₀ ∈ lam := ZFSet.mem_sUnion.mpr ⟨wfRec clStep (zfNat 0), hMemB 0,
    hCl0.symm ▸ ZFSet.mem_insert _ _⟩
  refine ⟨lam, ZFSet.mem_sep.mpr ⟨hlam1, fun h0 => ZFSet.notMem_empty α₀ (h0 ▸ hα₀lam),
    fun β hβlam ξ _ η _ μ _ hβPair => ?_⟩, hα₀lam⟩
  obtain ⟨b, hbB, hβb⟩ := ZFSet.mem_sUnion.mp hβlam
  obtain ⟨n, hnb⟩ := mem_ran.mp hbB
  obtain ⟨n', hn'W, hEq⟩ := mem_wfRecGraph.mp hnb
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
  have hbk1 := hClIn1 k
  obtain ⟨ξb, _, ηb, hηb1, μb, hμb1, hEqb, h1b, h2b⟩ := hSeqCoords _ hbk1
  have hμltξb : μ ∈ ξb := hSeqInc _ hbk1 β hβb ξ η μ ξb ηb μb (apply_eq_of_mem hSeqFn hβPair) hEqb
  have hμltμb : μ ∈ μb := (isOrdinal_aleph1In.mem hμb1).isTransitive _ h2b
    ((isOrdinal_aleph1In.mem hηb1).isTransitive _ h1b hμltξb)
  exact ZFSet.mem_sUnion.mpr ⟨wfRec clStep (zfNat (k + 1)), hMemB (k + 1), by
    rw [hClStepSucc k hbk1 ξb ηb μb hEqb]; exact ZFSet.mem_insert_of_mem _ hμltμb⟩

private theorem oca_nsv_half1_build_club {seq : ZFSet.{u}}
    (hSeqM : seq ∈ M) (hSeqFn : IsFunction seq)
    (hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq)
    (hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
    (hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    (hSeqLe : ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ → α ⊆ ξ) :
    let C := ZFSet.sep (fun lam => lam ≠ ∅ ∧ ∀ β ∈ lam, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ∀ μ ∈ aleph1In M, ZFSet.pair β (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq → μ ∈ lam) (aleph1In M)
    C ∈ M ∧ IsClubIn M C ∧
    ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ →
      ∀ γ ∈ C, ¬ (ξ ∈ γ ∧ (γ ∈ μ ∨ γ = μ)) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let C := ZFSet.sep (fun lam => lam ≠ ∅ ∧ ∀ β ∈ lam, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ∀ μ ∈ aleph1In M, ZFSet.pair β (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq → μ ∈ lam) (aleph1In M)
  have hCM : C ∈ M := by
    have hRaw : PureDelta0 _ :=
      (PureDelta0.bex 0 (PureDelta0.eq 0 0)).and
      (PureDelta0.ball 0 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
        (PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 5
          ((oca_nsv_isTrip_pd 3 2 1 0).imp (PureDelta0.mem 0 5))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) h1M
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine and_congr ⟨fun ⟨z, hz, _⟩ h0 => ZFSet.notMem_empty z (h0 ▸ hz), fun hne => by
      by_contra hNo; push Not at hNo
      exact hne (ZFSet.ext fun z =>
        ⟨fun hz => (hNo z hz).elim, fun hz => (ZFSet.notMem_empty _ hz).elim⟩)⟩
      ⟨fun h β hβ ξ hξ η hη μ hμ hPair =>
        h β hβ _ (mem_ran.mpr ⟨β, hPair⟩) hPair ξ hξ η hη μ hμ rfl,
       fun h β hβ t _ hβt ξ hξ η hη μ hμ ht => h β hβ ξ hξ η hη μ hμ (ht ▸ hβt)⟩
  refine ⟨hCM, ⟨ZFSet.sep_subset,
    fun α₀ hα₀1 => oca_nsv_half1_club_unb hSeqM hSeqFn hSeqDom hSeqInc hSeqCoords hα₀1,
    fun lam hlam1 hlamNe hLim =>
      ZFSet.mem_sep.mpr ⟨hlam1, hlamNe, fun β hβlam ξ hξ η hη μ hμ hβPair => by
      obtain ⟨γ, hγC, hβγ, hγlam⟩ := hLim β hβlam
      exact (isOrdinal_aleph1In.mem hlam1).isTransitive _ hγlam
        ((ZFSet.mem_sep.mp hγC).2.2 β hβγ ξ hξ η hη μ hμ hβPair)⟩⟩,
    fun α hα1 ξ η μ hαEq γ hγC ⟨hξγ, hγμ⟩ => ?_⟩
  obtain ⟨hγ1, _, hγCl⟩ := ZFSet.mem_sep.mp hγC
  obtain ⟨ξ', hξ'1, η', hη'1, μ', hμ'1, hEq', _, _⟩ := hSeqCoords α hα1
  obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (hαEq.symm.trans hEq')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
      (isOrdinal_aleph1In.mem hγ1) with hlt | hEqαγ | hgt
  · have hμγ : μ ∈ γ := hγCl α hlt ξ hξ'1 η hη'1 μ hμ'1 (hαEq ▸ hSeqDom α hα1)
    rcases hγμ with h | rfl
    · exact ZFSet.mem_irrefl γ ((isOrdinal_aleph1In.mem hγ1).isTransitive _ hμγ h)
    · exact ZFSet.mem_irrefl γ hμγ
  · exact ZFSet.mem_irrefl ξ (hSeqLe α hα1 ξ η μ hαEq (hEqαγ.symm ▸ hξγ))
  · exact ZFSet.mem_irrefl ξ (hSeqLe α hα1 ξ η μ hαEq
      ((isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hξγ))

private theorem oca_nsv_half1_subposet_mem {C seq : ZFSet.{u}}
    (hCM : C ∈ M) (hSeqM : seq ∈ M) {A : ZFSet.{u}} (hAM : A ∈ M) :
    let S₀ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C)
    let S₁ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)
    let P_full := nsvPoset M A C hAM hCM
    let QP := ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁) P_full.P
    let Qle := ZFSet.sep (fun pr => pr ∈ P_full.le) (ZFSet.prod QP QP)
    QP ∈ M ∧ Qle ∈ M ∧ HasInjectionIn M QP (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let S₀ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C)
  let S₁ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)
  have hS₀M : S₀ ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 6
          ((oca_nsv_isTrip_pd 3 2 1 0).and (oca_nsv_isTrip_pd 6 2 1 4))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega.{u}, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) (nsvTriplesIn_mem hCM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
      ⟨fun ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs, ht⟩ => ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs, ht⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hαs, ht⟩ =>
         ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl, ht⟩⟩
  have hS₁M : S₁ ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 6
          ((oca_nsv_isTrip_pd 3 2 1 0).and (oca_nsv_isTrip_pd 6 1 0 4))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega.{u}, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) (nsvTriplesIn_mem hCM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
      ⟨fun ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs, ht⟩ => ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs, ht⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hαs, ht⟩ =>
         ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl, ht⟩⟩
  let P_full := nsvPoset M A C hAM hCM
  let QP := ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁) P_full.P
  have hQPM : QP ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ F₀ F₁, ρ 0 = ZFSet.pair F₀ F₁ ∧ (∀ t ∈ F₀, t ∈ ρ 1) ∧ (∀ t ∈ F₁, t ∈ ρ 2)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 5)))
    have hD1 := hRaw.toDefinable1 (M := M) [S₀, S₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl)
      P_full.P_mem
  have hQleM : ZFSet.sep (fun pr => pr ∈ P_full.le) (ZFSet.prod QP QP) ∈ M := by
    have hD1 := (PureDelta0.mem 0 1).toDefinable1 (M := M) [P_full.le] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ P_full.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQPM hQPM)
  have hQInj : HasInjectionIn M QP (aleph1In M) := by
    have hP1 := hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In
    have hSM := nsvTriplesIn_mem (M := M) hCM
    have hSInj : HasInjectionIn M (nsvTriplesIn M C) (aleph1In M) :=
      hasInjectionIn_trans hSM (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) hW) h1M
        (hasInjectionIn_of_subset hSM ZFSet.sep_subset)
        (hasInjectionIn_trans (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) hW)
          (TransitiveModel.prod_mem h1M h1M) h1M
          (hasInjectionIn_prod_map (TransitiveModel.prod_mem h1M h1M) hW h1M h1M hP1
            (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hP1)
    have hFinInj : HasInjectionIn M (nsvFinSubsetsIn M (nsvTriplesIn M C)) (aleph1In M) :=
      hasInjectionIn_nsvFinSubsetsIn hSM h1M isCardinalIn_aleph1In omega_subset_aleph1In hSInj
    exact hasInjectionIn_trans hQPM P_full.P_mem h1M
      (hasInjectionIn_of_subset hQPM ZFSet.sep_subset)
      (hasInjectionIn_trans P_full.P_mem
        (TransitiveModel.prod_mem (nsvFinSubsetsIn_mem hSM) (nsvFinSubsetsIn_mem hSM)) h1M
        (hasInjectionIn_of_subset P_full.P_mem (by
          change nsvPosetP M A C ⊆ _; exact ZFSet.sep_subset))
        (hasInjectionIn_trans
          (TransitiveModel.prod_mem (nsvFinSubsetsIn_mem hSM) (nsvFinSubsetsIn_mem hSM))
          (TransitiveModel.prod_mem h1M h1M) h1M
          (hasInjectionIn_prod_map (nsvFinSubsetsIn_mem hSM) (nsvFinSubsetsIn_mem hSM)
            h1M h1M hFinInj hFinInj) hP1))
  exact ⟨hQPM, hQleM, hQInj⟩

private theorem oca_nsv_half1_D0_dense {A C seq : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A) (hCM : C ∈ M)
    (hSeqFn : IsFunction seq)
    (hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq)
    (hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
    (hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    (hNoClubHit : ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ →
      ∀ γ ∈ C, ¬ (ξ ∈ γ ∧ (γ ∈ μ ∨ γ = μ)))
    {Q : ForcingPoset M}
    (hQP : Q.P = ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
      F₀ ⊆ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C) ∧
      F₁ ⊆ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)) (nsvPoset M A C hAM hCM).P)
    (hQle : Q.le = ZFSet.sep (fun pr => pr ∈ (nsvPoset M A C hAM hCM).le) (ZFSet.prod Q.P Q.P))
    {α : ZFSet.{u}} (hα1 : α ∈ aleph1In M) :
    Q.IsDense (ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) Q.P) := by
  have hT := TransitiveModel.trans (M := M)
  intro p hpQ
  have hpQ' := hQP ▸ hpQ
  obtain ⟨hpP, F₀, F₁, rfl, hF₀S, hF₁S⟩ := ZFSet.mem_sep.mp hpQ'
  obtain ⟨_, hF₀F, _, hF₁F, hEqp, hDisj⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqp
  obtain ⟨ξ, hξ1, η, hη1, μ, hμ1, hαEq, h1α, h2α⟩ := hSeqCoords α hα1
  have hSM := nsvTriplesIn_mem (M := M) hCM
  obtain ⟨hF₀M, hF₀T, hF₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₀F
  obtain ⟨_, _, hF₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₁F
  have hPairBnd : ∀ t₁ ∈ F₁, ∃ N ∈ ZFSet.omega.{u},
      ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ →
        ∀ n, n ∈ nsvBasicSet A ξ η N → n ∉ nsvBasicSet A ξ₁ α₁ k₁ := by
    intro t₁ ht₁
    obtain ⟨_, β, hβ1, _, _, ξβ, hξβ1, ηβ, hηβ1, μβ, hμβ1, hβPair, ht₁Eq⟩ :=
      ZFSet.mem_sep.mp (hF₁S ht₁)
    have hβEq : apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ := apply_eq_of_mem hSeqFn hβPair
    obtain ⟨_, _, _, _, _, _, hβEq', h1β, h2β⟩ := hSeqCoords β hβ1
    obtain ⟨h0b, rfl⟩ := ZFSet.pair_inj.mp (hβEq.symm.trans hβEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0b
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
        (isOrdinal_aleph1In.mem hα1) with hlt | rfl | hgt
    · have hμβξ : μβ ∈ ξ := hSeqInc α hα1 β hlt ξβ ηβ μβ ξ η μ hβEq hαEq
      obtain ⟨N, hNW, hN⟩ := (hATower.2.2 μβ hμβ1 ξ hξ1 hμβξ).1
      refine ⟨insert N N, isLimitOrdinal_omega.2.2 N hNW, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      have hnW := oca_tower_mem_omega hATower hη1 (nsvBasicSet_mem_iff.mp hn0).1
      have hNn : N ∈ n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hnW) with h | rfl | h
        · exact h
        · exact ((nsvBasicSet_mem_iff.mp hn0).2.2 (ZFSet.mem_insert _ _)).elim
        · exact ((nsvBasicSet_mem_iff.mp hn0).2.2 (ZFSet.mem_insert_of_mem _ h)).elim
      exact (nsvBasicSet_mem_iff.mp hn0).2.1 (hN n (nsvBasicSet_mem_iff.mp hn1).1 hNn)
    · refine ⟨∅, ZFSet.omega_zero, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hαEq.symm.trans hβEq)).1
      exact (nsvBasicSet_mem_iff.mp hn1).2.1 (nsvBasicSet_mem_iff.mp hn0).1
    · have hμξβ : μ ∈ ξβ := hSeqInc β hβ1 α hgt ξ η μ ξβ ηβ μβ hαEq hβEq
      have hηηβ : η ∈ ηβ := (isOrdinal_aleph1In.mem hηβ1).isTransitive _ h1β
        ((isOrdinal_aleph1In.mem hξβ1).isTransitive _ hμξβ h2α)
      obtain ⟨N, hNW, hN⟩ := (hATower.2.2 η hη1 ηβ hηβ1 hηηβ).1
      refine ⟨insert N N, isLimitOrdinal_omega.2.2 N hNW, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      have hnW := oca_tower_mem_omega hATower hη1 (nsvBasicSet_mem_iff.mp hn0).1
      have hNn : N ∈ n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hnW) with h | rfl | h
        · exact h
        · exact ((nsvBasicSet_mem_iff.mp hn0).2.2 (ZFSet.mem_insert _ _)).elim
        · exact ((nsvBasicSet_mem_iff.mp hn0).2.2 (ZFSet.mem_insert_of_mem _ h)).elim
      exact (nsvBasicSet_mem_iff.mp hn1).2.1 (hN n (nsvBasicSet_mem_iff.mp hn0).1 hNn)
  obtain ⟨m, g, _, hgBij⟩ := hF₁Fin
  have hUnif : ∀ j : ℕ, j ≤ m → ∃ K ∈ ZFSet.omega.{u},
      ∀ i ∈ zfNat.{u} j, ∀ t₁ ∈ F₁, ZFSet.pair i t₁ ∈ g →
        ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ →
          ∀ n, n ∈ nsvBasicSet A ξ η K → n ∉ nsvBasicSet A ξ₁ α₁ k₁ := by
    intro j hj; induction j with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun i hi => (ZFSet.notMem_empty _ hi).elim⟩
    | succ j ih =>
      obtain ⟨K₁, hK₁W, h1⟩ := ih (by omega)
      obtain ⟨t₁, hjt₁, _⟩ := hgBij.1.1.2 (zfNat j) (zfNat_mem_iff.mpr (by omega))
      obtain ⟨K₂, hK₂W, h2⟩ := hPairBnd t₁ (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hjt₁)).2
      obtain ⟨K, hKW, h1K, h2K⟩ := oca_omega_max hK₁W hK₂W
      refine ⟨K, hKW, fun i hi t' ht' hit' ξ₁ α₁ k₁ ht'Eq n hn0 hn1 => ?_⟩
      have hSubW : ∀ K' ∈ ZFSet.omega.{u}, (K' ∈ K ∨ K' = K) →
          n ∈ nsvBasicSet A ξ η K → n ∈ nsvBasicSet A ξ η K' := fun K' _ hK'K hnK =>
        nsvBasicSet_mem_iff.mpr ⟨(nsvBasicSet_mem_iff.mp hnK).1, (nsvBasicSet_mem_iff.mp hnK).2.1,
          fun hnK' => (nsvBasicSet_mem_iff.mp hnK).2.2
            (hK'K.elim (fun h => (isOrdinal_omega.mem hKW).isTransitive _ h hnK') (fun h =>
              h ▸ hnK'))⟩
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hij
      · have htEq : t' = t₁ := (isFunction_of_isFunc hgBij.1.1).2 (zfNat j) t' t₁ hit' hjt₁
        subst htEq; exact h2 ξ₁ α₁ k₁ ht'Eq n (hSubW K₂ hK₂W h2K hn0) hn1
      · exact h1 i hij t' ht' hit' ξ₁ α₁ k₁ ht'Eq n (hSubW K₁ hK₁W h1K hn0) hn1
  obtain ⟨K, hKW, hKSpec⟩ := hUnif m le_rfl
  let t₀ := ZFSet.pair (ZFSet.pair ξ η) K
  have ht₀T : t₀ ∈ nsvTriplesIn M C := mem_nsvTriplesIn.mpr ⟨ξ, hξ1, η, hη1, K, hKW, rfl, h1α,
    fun γ hγC ⟨hξγ, hγη⟩ => hNoClubHit α hα1 ξ η μ hαEq γ hγC
      ⟨hξγ, Or.inl (hγη.elim (fun h => (isOrdinal_aleph1In.mem hμ1).isTransitive _ h2α h)
        (fun h => h ▸ h2α))⟩⟩
  have hαPair : ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq := hαEq ▸ hSeqDom α hα1
  have ht₀S₀ : t₀ ∈ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C) :=
    ZFSet.mem_sep.mpr ⟨ht₀T, α, hα1, K, hKW, ξ, hξ1, η, hη1, μ, hμ1, hαPair, rfl⟩
  have ht₀M : t₀ ∈ M := hT hSM ht₀T
  have hNewF₀ : insert t₀ F₀ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
    (mem_nsvFinSubsetsIn hSM).mpr ⟨TransitiveModel.insert_mem ht₀M hF₀M,
      fun t ht => (ZFSet.mem_insert_iff.mp ht).elim (fun h => h ▸ ht₀T) (fun h => hF₀T h),
      isFiniteIn_insert ht₀M hF₀M hF₀Fin⟩
  have hqP : ZFSet.pair (insert t₀ F₀) F₁ ∈ (nsvPoset M A C hAM hCM).P :=
      (mem_nsvPoset_P hAM hCM).mpr
    ⟨insert t₀ F₀, hNewF₀, F₁, hF₁F, rfl,
      fun s₀ hs₀ s₁ hs₁ a₀ b₀ c₀ hEq0 a₁ b₁ c₁ hEq1 n hn0 hn1 => by
      rcases ZFSet.mem_insert_iff.mp hs₀ with rfl | hs₀'
      · obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp hEq0
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
        obtain ⟨i, hi, his₁⟩ := hgBij.2.2 s₁ hs₁
        exact hKSpec i hi s₁ hs₁ his₁ a₁ b₁ c₁ hEq1 n hn0 hn1
      · exact hDisj s₀ hs₀' s₁ hs₁ a₀ b₀ c₀ hEq0 a₁ b₁ c₁ hEq1 n hn0 hn1⟩
  have hqQ : ZFSet.pair (insert t₀ F₀) F₁ ∈ Q.P :=
      hQP.symm ▸ ZFSet.mem_sep.mpr ⟨hqP, insert t₀ F₀, F₁,
    rfl, fun t ht => (ZFSet.mem_insert_iff.mp ht).elim (fun h => h ▸ ht₀S₀) (fun h => hF₀S h), hF₁S⟩
  refine ⟨ZFSet.pair (insert t₀ F₀) F₁,
    ZFSet.mem_sep.mpr ⟨hqQ, insert t₀ F₀, F₁, rfl, K, hKW, ξ, hξ1, η, hη1, μ, hμ1, hαPair,
      ZFSet.mem_insert _ _⟩, ?_⟩
  change ZFSet.pair _ _ ∈ Q.le; rw [hQle]
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqQ, hpQ⟩,
    (nsvPoset_le_iff hAM hCM hqP hpP).mpr ⟨fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h => h⟩⟩

private theorem oca_nsv_half1_D1_dense {A C seq : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A) (hCM : C ∈ M) (hCSub : C ⊆ aleph1In M)
    (hSeqFn : IsFunction seq)
    (hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq)
    (hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα)
    (hSeqCoords : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    (hNoClubHit : ∀ α ∈ aleph1In M, ∀ ξ η μ, apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ →
      ∀ γ ∈ C, ¬ (ξ ∈ γ ∧ (γ ∈ μ ∨ γ = μ)))
    {Q : ForcingPoset M}
    (hQP : Q.P = ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
      F₀ ⊆ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C) ∧
      F₁ ⊆ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)) (nsvPoset M A C hAM hCM).P)
    (hQle : Q.le = ZFSet.sep (fun pr => pr ∈ (nsvPoset M A C hAM hCM).le) (ZFSet.prod Q.P Q.P))
    {α : ZFSet.{u}} (hα1 : α ∈ aleph1In M) :
    Q.IsDense (ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) Q.P) := by
  have hT := TransitiveModel.trans (M := M)
  intro p hpQ
  have hpQ' := hQP ▸ hpQ
  obtain ⟨hpP, F₀, F₁, rfl, hF₀S, hF₁S⟩ := ZFSet.mem_sep.mp hpQ'
  obtain ⟨_, hF₀F, _, hF₁F, hEqp, hDisj⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqp
  obtain ⟨ξ, hξ1, η, hη1, μ, hμ1, hαEq, h1α, h2α⟩ := hSeqCoords α hα1
  have hSM := nsvTriplesIn_mem (M := M) hCM
  obtain ⟨_, _, hF₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₀F
  obtain ⟨hF₁M, hF₁T, hF₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₁F
  have hPairBnd : ∀ t₀ ∈ F₀, ∃ N ∈ ZFSet.omega.{u},
      ∀ ξ₀ α₀ k₀, t₀ = ZFSet.pair (ZFSet.pair ξ₀ α₀) k₀ →
        ∀ n, n ∈ nsvBasicSet A ξ₀ α₀ k₀ → n ∉ nsvBasicSet A η μ N := by
    intro t₀ ht₀
    obtain ⟨_, β, hβ1, _, _, ξβ, hξβ1, ηβ, hηβ1, μβ, hμβ1, hβPair, ht₀Eq⟩ :=
      ZFSet.mem_sep.mp (hF₀S ht₀)
    have hβEq : apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ := apply_eq_of_mem hSeqFn hβPair
    obtain ⟨_, _, _, _, _, _, hβEq', h1β, h2β⟩ := hSeqCoords β hβ1
    obtain ⟨h0b, rfl⟩ := ZFSet.pair_inj.mp (hβEq.symm.trans hβEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0b
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ1)
        (isOrdinal_aleph1In.mem hα1) with hlt | rfl | hgt
    · have hμβξ : μβ ∈ ξ := hSeqInc α hα1 β hlt ξβ ηβ μβ ξ η μ hβEq hαEq
      have hηβη : ηβ ∈ η := (isOrdinal_aleph1In.mem hη1).isTransitive _ h1α
        ((isOrdinal_aleph1In.mem hξ1).isTransitive _ hμβξ h2β)
      obtain ⟨N, hNW, hN⟩ := (hATower.2.2 ηβ hηβ1 η hη1 hηβη).1
      refine ⟨insert N N, isLimitOrdinal_omega.2.2 N hNW, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      have hnW := oca_tower_mem_omega hATower hμ1 (nsvBasicSet_mem_iff.mp hn1).1
      have hNn : N ∈ n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hnW) with h | rfl | h
        · exact h
        · exact ((nsvBasicSet_mem_iff.mp hn1).2.2 (ZFSet.mem_insert _ _)).elim
        · exact ((nsvBasicSet_mem_iff.mp hn1).2.2 (ZFSet.mem_insert_of_mem _ h)).elim
      exact (nsvBasicSet_mem_iff.mp hn1).2.1 (hN n (nsvBasicSet_mem_iff.mp hn0).1 hNn)
    · refine ⟨∅, ZFSet.omega_zero, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hαEq.symm.trans hβEq)).1
      exact (nsvBasicSet_mem_iff.mp hn1).2.1 (nsvBasicSet_mem_iff.mp hn0).1
    · have hμξβ : μ ∈ ξβ := hSeqInc β hβ1 α hgt ξ η μ ξβ ηβ μβ hαEq hβEq
      obtain ⟨N, hNW, hN⟩ := (hATower.2.2 μ hμ1 ξβ hξβ1 hμξβ).1
      refine ⟨insert N N, isLimitOrdinal_omega.2.2 N hNW, fun a b c hEq n hn0 hn1 => ?_⟩
      obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
      have hnW := oca_tower_mem_omega hATower hμ1 (nsvBasicSet_mem_iff.mp hn1).1
      have hNn : N ∈ n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hnW) with h | rfl | h
        · exact h
        · exact ((nsvBasicSet_mem_iff.mp hn1).2.2 (ZFSet.mem_insert _ _)).elim
        · exact ((nsvBasicSet_mem_iff.mp hn1).2.2 (ZFSet.mem_insert_of_mem _ h)).elim
      exact (nsvBasicSet_mem_iff.mp hn0).2.1 (hN n (nsvBasicSet_mem_iff.mp hn1).1 hNn)
  obtain ⟨m, g, _, hgBij⟩ := hF₀Fin
  have hUnif : ∀ j : ℕ, j ≤ m → ∃ K ∈ ZFSet.omega.{u},
      ∀ i ∈ zfNat.{u} j, ∀ t₀ ∈ F₀, ZFSet.pair i t₀ ∈ g →
        ∀ ξ₀ α₀ k₀, t₀ = ZFSet.pair (ZFSet.pair ξ₀ α₀) k₀ →
          ∀ n, n ∈ nsvBasicSet A ξ₀ α₀ k₀ → n ∉ nsvBasicSet A η μ K := by
    intro j hj; induction j with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun i hi => (ZFSet.notMem_empty _ hi).elim⟩
    | succ j ih =>
      obtain ⟨K₁, hK₁W, h1⟩ := ih (by omega)
      obtain ⟨t₀, hjt₀, _⟩ := hgBij.1.1.2 (zfNat j) (zfNat_mem_iff.mpr (by omega))
      obtain ⟨K₂, hK₂W, h2⟩ := hPairBnd t₀ (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hjt₀)).2
      obtain ⟨K, hKW, h1K, h2K⟩ := oca_omega_max hK₁W hK₂W
      refine ⟨K, hKW, fun i hi t' ht' hit' ξ₀ α₀ k₀ ht'Eq n hn0 hn1 => ?_⟩
      have hSubW : ∀ K' ∈ ZFSet.omega.{u}, (K' ∈ K ∨ K' = K) →
          n ∈ nsvBasicSet A η μ K → n ∈ nsvBasicSet A η μ K' := fun K' _ hK'K hnK =>
        nsvBasicSet_mem_iff.mpr ⟨(nsvBasicSet_mem_iff.mp hnK).1, (nsvBasicSet_mem_iff.mp hnK).2.1,
          fun hnK' => (nsvBasicSet_mem_iff.mp hnK).2.2
            (hK'K.elim (fun h => (isOrdinal_omega.mem hKW).isTransitive _ h hnK') (fun h =>
              h ▸ hnK'))⟩
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hij
      · have htEq : t' = t₀ := (isFunction_of_isFunc hgBij.1.1).2 (zfNat j) t' t₀ hit' hjt₀
        subst htEq; exact h2 ξ₀ α₀ k₀ ht'Eq n hn0 (hSubW K₂ hK₂W h2K hn1)
      · exact h1 i hij t' ht' hit' ξ₀ α₀ k₀ ht'Eq n hn0 (hSubW K₁ hK₁W h1K hn1)
  obtain ⟨K, hKW, hKSpec⟩ := hUnif m le_rfl
  let t₁ := ZFSet.pair (ZFSet.pair η μ) K
  have ht₁T : t₁ ∈ nsvTriplesIn M C := mem_nsvTriplesIn.mpr ⟨η, hη1, μ, hμ1, K, hKW, rfl, h2α,
    fun γ hγC ⟨hηγ, hγμ⟩ => hNoClubHit α hα1 ξ η μ hαEq γ hγC
      ⟨(isOrdinal_aleph1In.mem (hCSub hγC)).isTransitive _ hηγ h1α, hγμ⟩⟩
  have hαPair : ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq := hαEq ▸ hSeqDom α hα1
  have ht₁S₁ : t₁ ∈ ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C) :=
    ZFSet.mem_sep.mpr ⟨ht₁T, α, hα1, K, hKW, ξ, hξ1, η, hη1, μ, hμ1, hαPair, rfl⟩
  have ht₁M : t₁ ∈ M := hT hSM ht₁T
  have hNewF₁ : insert t₁ F₁ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
    (mem_nsvFinSubsetsIn hSM).mpr ⟨TransitiveModel.insert_mem ht₁M hF₁M,
      fun t ht => (ZFSet.mem_insert_iff.mp ht).elim (fun h => h ▸ ht₁T) (fun h => hF₁T h),
      isFiniteIn_insert ht₁M hF₁M hF₁Fin⟩
  have hqP : ZFSet.pair F₀ (insert t₁ F₁) ∈ (nsvPoset M A C hAM hCM).P :=
      (mem_nsvPoset_P hAM hCM).mpr
    ⟨F₀, hF₀F, insert t₁ F₁, hNewF₁, rfl,
      fun s₀ hs₀ s₁ hs₁ a₀ b₀ c₀ hEq0 a₁ b₁ c₁ hEq1 n hn0 hn1 => by
      rcases ZFSet.mem_insert_iff.mp hs₁ with rfl | hs₁'
      · obtain ⟨h0, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0
        obtain ⟨i, hi, his₀⟩ := hgBij.2.2 s₀ hs₀
        exact hKSpec i hi s₀ hs₀ his₀ a₀ b₀ c₀ hEq0 n hn0 hn1
      · exact hDisj s₀ hs₀ s₁ hs₁' a₀ b₀ c₀ hEq0 a₁ b₁ c₁ hEq1 n hn0 hn1⟩
  have hqQ : ZFSet.pair F₀ (insert t₁ F₁) ∈ Q.P :=
      hQP.symm ▸ ZFSet.mem_sep.mpr ⟨hqP, F₀, insert t₁ F₁,
    rfl, hF₀S, fun t ht => (ZFSet.mem_insert_iff.mp ht).elim (fun h => h ▸ ht₁S₁) (fun h => hF₁S h)⟩
  refine ⟨ZFSet.pair F₀ (insert t₁ F₁),
    ZFSet.mem_sep.mpr ⟨hqQ, F₀, insert t₁ F₁, rfl, K, hKW, ξ, hξ1, η, hη1, μ, hμ1, hαPair,
      ZFSet.mem_insert _ _⟩, ?_⟩
  change ZFSet.pair _ _ ∈ Q.le; rw [hQle]
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqQ, hpQ⟩,
    (nsvPoset_le_iff hAM hCM hqP hpP).mpr ⟨fun _ h => h, fun _ h => ZFSet.mem_insert_of_mem _ h⟩⟩

private theorem oca_nsv_half1_dense_family {QP seq : ZFSet.{u}}
    (hQPM : QP ∈ M) (hSeqM : seq ∈ M) :
    let D₀ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
        ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) QP
    let D₁ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
        ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) QP
    let 𝒟₀ := ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = D₀ α) (TransitiveModel.powersetIn M QP)
    let 𝒟₁ := ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = D₁ α) (TransitiveModel.powersetIn M QP)
    (∀ α ∈ aleph1In M, D₀ α ∈ M) ∧ (∀ α ∈ aleph1In M, D₁ α ∈ M) ∧
    (𝒟₀ ∪ 𝒟₁) ∈ M ∧ HasInjectionIn M (𝒟₀ ∪ 𝒟₁) (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let D₀ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) QP
  let D₁ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) QP
  have hInD0 (pI αI wI seqI w1I : ℕ) : PureDelta0 _ :=
    PureDelta0.bex_pair pI (PureDelta0.bex (wI + 2) (PureDelta0.bex_ran (seqI + 3)
      ((PureDelta0.pair_mem (αI + 4) 0 (seqI + 4)).and
       (PureDelta0.bex (w1I + 4) (PureDelta0.bex (w1I + 5) (PureDelta0.bex (w1I + 6)
        ((oca_nsv_isTrip_pd 3 2 1 0).and (PureDelta0.bex 6 (oca_nsv_isTrip_pd 0 3 2 5)))))))))
  have hInD1 (pI αI wI seqI w1I : ℕ) : PureDelta0 _ :=
    PureDelta0.bex_pair pI (PureDelta0.bex (wI + 2) (PureDelta0.bex_ran (seqI + 3)
      ((PureDelta0.pair_mem (αI + 4) 0 (seqI + 4)).and
       (PureDelta0.bex (w1I + 4) (PureDelta0.bex (w1I + 5) (PureDelta0.bex (w1I + 6)
        ((oca_nsv_isTrip_pd 3 2 1 0).and (PureDelta0.bex 5 (oca_nsv_isTrip_pd 0 2 1 5)))))))))
  have hP0 : ∀ α p, (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ s ∈ ran seq, ZFSet.pair α s ∈ seq ∧ ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        s = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ∃ t ∈ F₀, t = ZFSet.pair (ZFSet.pair ξ η) k) ↔
      (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
            ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) :=
    fun α p => exists_congr fun F₀ => exists_congr fun F₁ => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
      ⟨fun ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs, t, htF, ht⟩ =>
        ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs, ht ▸ htF⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hαs, htF⟩ =>
         ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl, _, htF, rfl⟩⟩
  have hP1 : ∀ α p, (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ s ∈ ran seq, ZFSet.pair α s ∈ seq ∧ ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        s = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ∃ t ∈ F₁, t = ZFSet.pair (ZFSet.pair η μ) k) ↔
      (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
        ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
          ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
            ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) :=
    fun α p => exists_congr fun F₀ => exists_congr fun F₁ => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ =>
      ⟨fun ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs, t, htF, ht⟩ =>
        ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs, ht ▸ htF⟩,
       fun ⟨ξ, hξ, η, hη, μ, hμ, hαs, htF⟩ =>
         ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl, _, htF, rfl⟩⟩
  have hD₀Mem : ∀ α ∈ aleph1In M, D₀ α ∈ M := fun α hα => by
    have hD1 := (hInD0 0 3 1 2 4).toDefinable1 (M :=
        M) [ZFSet.omega.{u}, seq, α, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact hSeqM
      · exact hT h1M hα
      · exact h1M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) hQPM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    exact hP0 α _
  have hD₁Mem : ∀ α ∈ aleph1In M, D₁ α ∈ M := fun α hα => by
    have hD1 := (hInD1 0 3 1 2 4).toDefinable1 (M :=
        M) [ZFSet.omega.{u}, seq, α, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact hSeqM
      · exact hT h1M hα
      · exact h1M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) hQPM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    exact hP1 α _
  let sur0 := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M QP,
      pr = ZFSet.pair α D ∧ D = D₀ α) (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M QP))
  let sur1 := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M QP,
      pr = ZFSet.pair α D ∧ D = D₁ α) (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M QP))
  have hSur0M : sur0 ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (hInD0 0 2 7 8 4))).and
         (PureDelta0.ball 5 ((hInD0 0 2 7 8 4).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M QP, QP, ZFSet.omega.{u}, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact TransitiveModel.powersetIn_mem hQPM
        · exact hQPM
        · exact hW
        · exact hSeqM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem h1M (TransitiveModel.powersetIn_mem hQPM))
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun D => and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨h1, h2⟩; ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => let ⟨hpQ, hB⟩ := h1 p hp; ⟨hpQ, (hP0 α p).mp hB⟩,
        fun ⟨hpQ, hB⟩ => h2 p hpQ ((hP0 α p).mpr hB)⟩
    · rintro rfl
      exact ⟨fun p hp => let ⟨hpQ, hB⟩ := ZFSet.mem_sep.mp hp; ⟨hpQ, (hP0 α p).mpr hB⟩,
        fun p hpQ hB => ZFSet.mem_sep.mpr ⟨hpQ, (hP0 α p).mp hB⟩⟩
  have hSur1M : sur1 ∈ M := by
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (hInD1 0 2 7 8 4))).and
         (PureDelta0.ball 5 ((hInD1 0 2 7 8 4).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, TransitiveModel.powersetIn M QP, QP, ZFSet.omega.{u}, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact TransitiveModel.powersetIn_mem hQPM
        · exact hQPM
        · exact hW
        · exact hSeqM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem h1M (TransitiveModel.powersetIn_mem hQPM))
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      oca_nsv_isTrip_iff]
    refine exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun D => and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨h1, h2⟩; ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => let ⟨hpQ, hB⟩ := h1 p hp; ⟨hpQ, (hP1 α p).mp hB⟩,
        fun ⟨hpQ, hB⟩ => h2 p hpQ ((hP1 α p).mpr hB)⟩
    · rintro rfl
      exact ⟨fun p hp => let ⟨hpQ, hB⟩ := ZFSet.mem_sep.mp hp; ⟨hpQ, (hP1 α p).mpr hB⟩,
        fun p hpQ hB => ZFSet.mem_sep.mpr ⟨hpQ, (hP1 α p).mp hB⟩⟩
  have hMk : ∀ (Df : ZFSet.{u} → ZFSet.{u}),
      (∀ α ∈ aleph1In M, Df α ∈ M ∧ Df α ⊆ QP) →
      ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M QP,
        pr = ZFSet.pair α D ∧ D = Df α)
        (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M QP)) ∈ M →
      ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = Df α) (TransitiveModel.powersetIn M QP) ∈ M ∧
      HasInjectionIn M (ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = Df α)
        (TransitiveModel.powersetIn M QP)) (aleph1In M) := fun Df hDf hSM => by
    let sur := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ D ∈ TransitiveModel.powersetIn M QP,
      pr = ZFSet.pair α D ∧ D = Df α) (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M QP))
    let 𝒟f := ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = Df α) (TransitiveModel.powersetIn M QP)
    have hEq : 𝒟f = ran sur := by
      ext D; rw [ZFSet.mem_sep, mem_ran]; constructor
      · rintro ⟨hDP, α, hα1, rfl⟩
        exact ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hDP⟩, α, hα1, Df α, hDP, rfl,
            rfl⟩⟩
      · rintro ⟨α, hαD⟩
        obtain ⟨_, α', hα', D', hD', hEq, hDEq⟩ := ZFSet.mem_sep.mp hαD
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq; exact ⟨hD', α', hα', hDEq⟩
    have h𝒟M : 𝒟f ∈ M := hEq ▸ ran_mem hSM
    refine ⟨h𝒟M, hasInjectionIn_of_hasSurjectionIn h𝒟M h1M ⟨sur, hSM, ⟨fun pr hpr =>
        ?_, fun α hα1 => ?_⟩,
      fun D hD => ?_⟩⟩
    · obtain ⟨_, α, hα1, D, hDP, rfl, hDEq⟩ := ZFSet.mem_sep.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hα1, ZFSet.mem_sep.mpr ⟨hDP, α, hα1, hDEq⟩⟩
    · have hDP := (TransitiveModel.mem_powersetIn hQPM).mpr (hDf α hα1)
      refine ⟨Df α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hDP⟩, α, hα1, Df α, hDP,
        rfl, rfl⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq', hDEq⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'; exact hDEq
    · obtain ⟨hDP, α, hα1, rfl⟩ := ZFSet.mem_sep.mp hD
      exact ⟨α, hα1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hDP⟩, α, hα1, Df α, hDP, rfl,
          rfl⟩⟩
  obtain ⟨h𝒟₀M, h𝒟₀Inj⟩ := hMk D₀ (fun α hα => ⟨hD₀Mem α hα, ZFSet.sep_subset⟩) hSur0M
  obtain ⟨h𝒟₁M, h𝒟₁Inj⟩ := hMk D₁ (fun α hα => ⟨hD₁Mem α hα, ZFSet.sep_subset⟩) hSur1M
  exact ⟨hD₀Mem, hD₁Mem, TransitiveModel.union_mem h𝒟₀M h𝒟₁M,
    hasInjectionIn_union_aleph1 h𝒟₀M h𝒟₁M h𝒟₀Inj h𝒟₁Inj⟩

/-- Auxiliary predicate `HasK` for `oca_nsv_half1_contradiction`. -/
private def oca_nsv_half1_hasK (M : Set ZFSet.{u}) [TransitiveModel M]
    (seq G α K : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
    ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
    (∃ p ∈ G, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k₀ ∈ insert K K,
      ZFSet.pair (ZFSet.pair ξ η) k₀ ∈ F₀) ∧
    (∃ p ∈ G, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k₁ ∈ insert K K,
      ZFSet.pair (ZFSet.pair η μ) k₁ ∈ F₁)

private theorem oca_nsv_half1_phi_mem {A seq G : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hSeqM : seq ∈ M) (hGM : G ∈ M)
    (hSeqAll : ∀ α ∈ aleph1In M, ∀ t, ZFSet.pair α t ∈ seq → t ∈ oca_tripleAll M) :
    ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ K ∈ ZFSet.omega.{u},
      ∃ s ∈ finSeqs ZFSet.omega.{u}, pr = ZFSet.pair α (ZFSet.pair K s) ∧
      oca_nsv_half1_hasK M seq G α K ∧ (∀ K' ∈ K, ¬ oca_nsv_half1_hasK M seq G α K') ∧
      ∃ t ∈ ran seq, ZFSet.pair α t ∈ seq ∧ s = restrict (apply (oca_nsvCodeMap M A) t) K)
      (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}))) ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, hMapInj, _⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hHasKPD (αI KI w1I seqI GI : ℕ) : PureDelta0 _ :=
    PureDelta0.bex_ran seqI ((PureDelta0.pair_mem (αI + 1) 0 (seqI + 1)).and
      (PureDelta0.bex (w1I + 1) (PureDelta0.bex (w1I + 2) (PureDelta0.bex (w1I + 3)
        ((oca_nsv_isTrip_pd 3 2 1 0).and
         ((PureDelta0.bex (GI + 4) (PureDelta0.bex_pair 0 (PureDelta0.bex 1
           (PureDelta0.bex (w1I + 9) (((PureDelta0.mem 0 (KI + 9)).or (PureDelta0.eq 0
             (KI + 9))).and
             (oca_nsv_isTrip_pd 1 7 6 0)))))).and
          (PureDelta0.bex (GI + 4) (PureDelta0.bex_pair 0 (PureDelta0.bex 0
           (PureDelta0.bex (w1I + 9) (((PureDelta0.mem 0 (KI + 9)).or (PureDelta0.eq 0
             (KI + 9))).and
             (oca_nsv_isTrip_pd 1 6 5 0))))))))))))
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 4 0 5).and (PureDelta0.isPair 3 2 0)))).and
       ((hHasKPD 2 1 4 7 8).and
        ((PureDelta0.ball 1 (hHasKPD 3 0 5 8 9).not).and
         (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 3 0 8).and
          (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
            ((PureDelta0.ball 2 ((PureDelta0.mem 0 1).and
              (PureDelta0.bex 4 (PureDelta0.bex 9 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 0 ((PureDelta0.bex 4 (PureDelta0.bex 9
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 3)))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [aleph1In M, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, seq, G, oca_nsvCodeMap M A]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
    (TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hFS))
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    oca_nsv_isTrip_iff]
  have hHasKIff : ∀ α ∈ aleph1In M, ∀ K ∈ ZFSet.omega.{u},
      (∃ s ∈ ran seq, ZFSet.pair α s ∈ seq ∧ ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        s = ZFSet.pair (ZFSet.pair ξ η) μ ∧
        (∃ p ∈ G, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ t ∈ F₀, ∃ k₀ ∈ ZFSet.omega.{u},
          (k₀ ∈ K ∨ k₀ = K) ∧ t = ZFSet.pair (ZFSet.pair ξ η) k₀) ∧
        (∃ p ∈ G, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ t ∈ F₁, ∃ k₁ ∈ ZFSet.omega.{u},
          (k₁ ∈ K ∨ k₁ = K) ∧ t = ZFSet.pair (ZFSet.pair η μ) k₁)) ↔
      oca_nsv_half1_hasK M seq G α K := fun α _ K hKW => by
    constructor
    · rintro ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs,
        ⟨p0, hp0, F₀, F₁, hp0Eq, t0, ht0, k0, _, hk0, ht0Eq⟩,
        ⟨p1, hp1, G₀, G₁, hp1Eq, t1, ht1, k1, _, hk1, ht1Eq⟩⟩
      exact ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs,
        ⟨p0, hp0, F₀, F₁, hp0Eq, k0, ZFSet.mem_insert_iff.mpr hk0.symm, ht0Eq ▸ ht0⟩,
        ⟨p1, hp1, G₀, G₁, hp1Eq, k1, ZFSet.mem_insert_iff.mpr hk1.symm, ht1Eq ▸ ht1⟩⟩
    · rintro ⟨ξ, hξ, η, hη, μ, hμ, hαs, ⟨p0, hp0, F₀, F₁, hp0Eq, k0, hk0, ht0⟩,
        ⟨p1, hp1, G₀, G₁, hp1Eq, k1, hk1, ht1⟩⟩
      exact ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl,
        ⟨p0, hp0, F₀, F₁, hp0Eq, _, ht0, k0,
          isOrdinal_omega.isTransitive _ (isLimitOrdinal_omega.2.2 K hKW) hk0,
          (ZFSet.mem_insert_iff.mp hk0).symm, rfl⟩,
        ⟨p1, hp1, G₀, G₁, hp1Eq, _, ht1, k1,
          isOrdinal_omega.isTransitive _ (isLimitOrdinal_omega.2.2 K hKW) hk1,
          (ZFSet.mem_insert_iff.mp hk1).symm, rfl⟩⟩
  refine exists_congr fun α => and_congr_right fun hα1 =>
    exists_congr fun K => and_congr_right fun hKW =>
    exists_congr fun s => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ ?_
  · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
  · intro hp
    exact ⟨{α, ZFSet.pair K s}, hp ▸ ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.pair K s,
      ZFSet.mem_pair.mpr (Or.inr rfl), hp, rfl⟩
  · rw [hHasKIff α hα1 K hKW]
    refine and_congr_right fun _ => and_congr
      (forall_congr' fun K' => imp_congr_right fun hK' =>
        not_congr (hHasKIff α hα1 K' (isOrdinal_omega.isTransitive _ hKW hK'))) ?_
    refine exists_congr fun t => and_congr_right fun _ => and_congr_right fun hαt => ?_
    have hPr := pair_apply_mem (isFunction_of_isFunc hMapInj.1)
      ((dom_eq_of_isFunc hMapInj.1).symm ▸ hSeqAll α hα1 t hαt)
    have hfFunc :=
        ((TransitiveModel.mem_funsIn hW hW).mp (ZFSet.pair_mem_prod.mp (hMapInj.1.1 hPr)).2).2
    constructor
    · rintro ⟨f, _, htf, h1, h2⟩
      have hfEq : f = apply (oca_nsvCodeMap M A) t :=
        (isFunction_of_isFunc hMapInj.1).2 t f _ htf hPr
      subst hfEq; ext z; rw [mem_restrict]; constructor
      · intro hzs; obtain ⟨hzf, i, hiK, v, _, rfl⟩ := h1 z hzs; exact ⟨hzf, i, hiK, v, rfl⟩
      · rintro ⟨hzf, i, hiK, v, rfl⟩
        exact h2 _ hzf ⟨i, hiK, v, (ZFSet.pair_mem_prod.mp (hfFunc.1 hzf)).2, rfl⟩
    · rintro rfl
      exact ⟨apply (oca_nsvCodeMap M A) t, mem_ran.mpr ⟨t, hPr⟩, hPr,
        fun z hz => by
          obtain ⟨hzf, i, hiK, v, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzf, i, hiK, v, (ZFSet.pair_mem_prod.mp (hfFunc.1 hzf)).2, rfl⟩,
        fun z hzf ⟨i, hiK, v, _, hEq⟩ => mem_restrict.mpr ⟨hzf, i, hiK, v, hEq⟩⟩

private theorem oca_nsv_half1_subposet_ccc {A C S₀ S₁ : ZFSet.{u}}
    (hAM : A ∈ M) (hCM : C ∈ M) (hPCCC : HasCCC M (nsvPoset M A C hAM hCM))
    {Q : ForcingPoset M}
    (hQP : Q.P = ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁)
      (nsvPoset M A C hAM hCM).P)
    (hQle : Q.le = ZFSet.sep (fun pr => pr ∈ (nsvPoset M A C hAM hCM).le) (ZFSet.prod Q.P Q.P)) :
    HasCCC M Q := by
  let P_full := nsvPoset M A C hAM hCM
  intro U hUM hAnti
  refine hPCCC U hUM ⟨fun p hp => ZFSet.sep_subset (hQP ▸ hAnti.1 hp),
    fun p hp q hq hne hComp => ?_⟩
  obtain ⟨hpP, F₀, F₁, rfl, hF₀S, hF₁S⟩ := ZFSet.mem_sep.mp (hQP ▸ hAnti.1 hp)
  obtain ⟨hqP, G₀, G₁, rfl, hG₀S, hG₁S⟩ := ZFSet.mem_sep.mp (hQP ▸ hAnti.1 hq)
  obtain ⟨hFG, hGF⟩ := (nsvPoset_compat_iff hAM hCM hpP hqP).mp hComp
  obtain ⟨_, hF₀F, _, hF₁F, hEqp, hDP⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqp
  obtain ⟨_, hG₀F, _, hG₁F, hEqq, hDQ⟩ := (mem_nsvPoset_P hAM hCM).mp hqP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqq
  have hSM := nsvTriplesIn_mem (M := M) hCM
  obtain ⟨hF₀M, hF₀T, hF₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₀F
  obtain ⟨hF₁M, hF₁T, hF₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₁F
  obtain ⟨hG₀M, hG₀T, hG₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hG₀F
  obtain ⟨hG₁M, hG₁T, hG₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hG₁F
  have hrFull : ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁) ∈ P_full.P := (mem_nsvPoset_P hAM hCM).mpr
    ⟨F₀ ∪ G₀, (mem_nsvFinSubsetsIn hSM).mpr ⟨TransitiveModel.union_mem hF₀M hG₀M,
      fun _ ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₀T h) (fun h => hG₀T h),
      isFiniteIn_union hF₀M hG₀M hF₀Fin hG₀Fin⟩,
     F₁ ∪ G₁, (mem_nsvFinSubsetsIn hSM).mpr ⟨TransitiveModel.union_mem hF₁M hG₁M,
      fun _ ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₁T h) (fun h => hG₁T h),
      isFiniteIn_union hF₁M hG₁M hF₁Fin hG₁Fin⟩, rfl, fun t₀ ht₀ t₁ ht₁ => by
        rcases ZFSet.mem_union.mp ht₀ with h0 | h0 <;> rcases ZFSet.mem_union.mp ht₁ with h1 | h1
        · exact hDP t₀ h0 t₁ h1
        · exact hFG t₀ h0 t₁ h1
        · exact hGF t₀ h0 t₁ h1
        · exact hDQ t₀ h0 t₁ h1⟩
  have hrQ : ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁) ∈ Q.P := hQP.symm ▸ ZFSet.mem_sep.mpr ⟨hrFull,
    F₀ ∪ G₀, F₁ ∪ G₁, rfl,
    fun _ ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₀S h) (fun h => hG₀S h),
    fun _ ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₁S h) (fun h => hG₁S h)⟩
  exact hAnti.2 _ hp _ hq hne ⟨_, hrQ,
    by
      change ZFSet.pair _ _ ∈ Q.le; rw [hQle]
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrQ, hAnti.1 hp⟩,
        (nsvPoset_le_iff hAM hCM hrFull hpP).mpr ⟨fun _ h => ZFSet.mem_union.mpr (Or.inl h),
          fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩⟩,
    by
      change ZFSet.pair _ _ ∈ Q.le; rw [hQle]
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrQ, hAnti.1 hq⟩,
        (nsvPoset_le_iff hAM hCM hrFull hqP).mpr ⟨fun _ h => ZFSet.mem_union.mpr (Or.inr h),
          fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩⟩

private theorem oca_nsv_half1_phi_isFunc {A seq G QP : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A) (hSeqFn : IsFunction seq)
    (hSeqAll : ∀ α ∈ aleph1In M, ∀ t, ZFSet.pair α t ∈ seq → t ∈ oca_tripleAll M)
    (hGMeet0 : ∀ α ∈ aleph1In M, ∃ p ∈ G, p ∈ ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) QP)
    (hGMeet1 : ∀ α ∈ aleph1In M, ∃ p ∈ G, p ∈ ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) QP) :
    ZFSet.IsFunc (aleph1In M) (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}))
      (ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ K ∈ ZFSet.omega.{u},
        ∃ s ∈ finSeqs ZFSet.omega.{u}, pr = ZFSet.pair α (ZFSet.pair K s) ∧
        oca_nsv_half1_hasK M seq G α K ∧ (∀ K' ∈ K, ¬ oca_nsv_half1_hasK M seq G α K') ∧
        ∃ t ∈ ran seq, ZFSet.pair α t ∈ seq ∧ s = restrict (apply (oca_nsvCodeMap M A) t) K)
        (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})))) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨_, hMapInj, _⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  refine ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩
  obtain ⟨p0, hp0G, hp0D0⟩ := hGMeet0 α hα1
  obtain ⟨p1, hp1G, hp1D1⟩ := hGMeet1 α hα1
  obtain ⟨_, F₀, F₁, hp0Eq, k0, hk0W, ξ, hξ1, η, hη1, μ, hμ1, hαPair, ht0F⟩ :=
      ZFSet.mem_sep.mp hp0D0
  obtain ⟨_, G₀, G₁, hp1Eq, k1, hk1W, _, _, _, _, _, _, hαPair', ht1G⟩ := ZFSet.mem_sep.mp hp1D1
  obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (hSeqFn.2 α _ _ hαPair hαPair')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
  obtain ⟨K0, hK0W, hk0K0, hk1K0⟩ := oca_omega_max hk0W hk1W
  have hHasK0 : oca_nsv_half1_hasK M seq G α K0 := ⟨ξ, hξ1, η, hη1, μ, hμ1, hαPair,
    ⟨p0, hp0G, F₀, F₁, hp0Eq, k0, ZFSet.mem_insert_iff.mpr hk0K0.symm, ht0F⟩,
    ⟨p1, hp1G, G₀, G₁, hp1Eq, k1, ZFSet.mem_insert_iff.mpr hk1K0.symm, ht1G⟩⟩
  let S : Set Ordinal.{u} :=
    { rk | ∃ K ∈ ZFSet.omega.{u}, rk = K.rank ∧ oca_nsv_half1_hasK M seq G α K }
  obtain ⟨K, hKW, hKr, hHasK⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
    ⟨K0.rank, K0, hK0W, rfl, hHasK0⟩
  have hKMin : ∀ K' ∈ K, ¬ oca_nsv_half1_hasK M seq G α K' := fun K' hK' h' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨K', isOrdinal_omega.isTransitive _ hKW hK', rfl, h'⟩ (hKr ▸ ZFSet.rank_lt_of_mem hK')
  let t := ZFSet.pair (ZFSet.pair ξ η) μ
  have hfFunc := ((TransitiveModel.mem_funsIn hW hW).mp (ZFSet.pair_mem_prod.mp (hMapInj.1.1
    (pair_apply_mem (isFunction_of_isFunc hMapInj.1)
      ((dom_eq_of_isFunc hMapInj.1).symm ▸ hSeqAll α hα1 t hαPair)))).2).2
  let s := restrict (apply (oca_nsvCodeMap M A) t) K
  have hsIn : s ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨K, hKW,
    ⟨fun _ hpr => by
       obtain ⟨hp', i, hi, v, rfl⟩ := mem_restrict.mp hpr
       exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hfFunc.1 hp')).2⟩,
     fun i hi => let ⟨v, hiv, hu⟩ := hfFunc.2 i (isOrdinal_omega.isTransitive _ hKW hi)
       ⟨v, mem_restrict.mpr ⟨hiv, i, hi, v, rfl⟩, fun v' hv' => hu v' (mem_restrict.mp hv').1⟩⟩⟩
  refine ⟨ZFSet.pair K s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1,
    ZFSet.pair_mem_prod.mpr ⟨hKW, hsIn⟩⟩, α, hα1, K, hKW, s, hsIn, rfl, hHasK, hKMin,
    t, mem_ran.mpr ⟨α, hαPair⟩, hαPair, rfl⟩, fun u hu => ?_⟩
  obtain ⟨_, _, _, K', hK'W, s', _, hEq, hHas', hMin', t', _, hαt', hs'Eq⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hKEq : K' = K := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hK'W)
        (isOrdinal_omega.mem hKW) with hlt | heq | hgt
    · exact (hKMin K' hlt hHas').elim
    · exact heq
    · exact (hMin' K hgt hHasK).elim
  subst hKEq; have htEq : t' = t := hSeqFn.2 α t' t hαt' hαPair; subst htEq; rw [hs'Eq]

/-- **NSV Half 1 (`K₀`-homogeneous contradiction):** under `MA(ℵ₁)` and an NSV tower `A`,
no uncountable `K₀`-homogeneous subset `H ⊆ ran (oca_nsvCodeMap M A)` can exist in `M`. -/
private theorem oca_nsv_half1_contradiction {A H : ZFSet.{u}}
    (hMA : MartinAxiomAleph1In M) (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hACCC : ∀ C, (hCM : C ∈ M) → IsClubIn M C → HasCCC M (nsvPoset M A C hAM hCM))
    (hHM : H ∈ M) (hHSub : H ⊆ ran (oca_nsvCodeMap M A)) (hHUnc : ¬ IsCountableIn M H)
    (hHHom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair oca_nsvBasis.{u} x y) : False := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨_, _, hMapApply⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ oca_nsvCodeMap M A) (oca_tripleAll M)
  let seq := wfRecGraph (oca_nsv_seqStep M T_H) (aleph1In M)
  obtain ⟨hSeqM, hSeqFn, hSeqApply, hSeqProp, hSeqCoords, hSeqLe⟩ :=
    oca_nsv_half1_build_seq hAM hATower hHM hHSub hHUnc hHHom
  have hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq := fun α hα =>
    hSeqApply α hα ▸ mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
  have hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα :=
        fun α hα β hβα _ _ _ _ _ _ hβ hα' =>
    (hSeqProp α hα).2 β hβα _ _ _ _ _ _
      ((hSeqApply β (isOrdinal_aleph1In.isTransitive _ hα hβα)).symm.trans hβ)
      ((hSeqApply α hα).symm.trans hα')
  have hSeqCoords' : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ := fun α hα =>
    let ⟨ξ, hξ, η, hη, μ, hμ, hEq, h1, h2, _⟩ := hSeqCoords α hα
    ⟨ξ, hξ, η, hη, μ, hμ, hEq, h1, h2⟩
  let C := ZFSet.sep (fun lam => lam ≠ ∅ ∧ ∀ β ∈ lam, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ∀ μ ∈ aleph1In M, ZFSet.pair β (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq → μ ∈ lam) (aleph1In M)
  obtain ⟨hCM, hCClub, hNoClubHit⟩ :=
    oca_nsv_half1_build_club hSeqM hSeqFn hSeqDom hSeqInc hSeqCoords' hSeqLe
  let S₀ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C)
  let S₁ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)
  let P_full := nsvPoset M A C hAM hCM
  let QP := ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁) P_full.P
  let Qle := ZFSet.sep (fun pr => pr ∈ P_full.le) (ZFSet.prod QP QP)
  obtain ⟨hQPM, hQleM, hQInj⟩ := oca_nsv_half1_subposet_mem hCM hSeqM hAM
  have hOneQP : P_full.one ∈ QP := ZFSet.mem_sep.mpr ⟨P_full.one_mem_P, ∅, ∅, rfl,
    fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  let Q : ForcingPoset M :=
    { P := QP, le := Qle, one := P_full.one, P_mem := hQPM, le_mem := hQleM,
      one_mem := P_full.one_mem, le_subset := ZFSet.sep_subset, one_mem_P := hOneQP,
      le_refl := fun p hp => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, P_full.le_refl p (ZFSet.sep_subset hp)⟩,
      le_trans := fun _ _ _ hpq hqr => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hpq)).1,
          (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqr)).2⟩,
         P_full.le_trans (ZFSet.mem_sep.mp hpq).2 (ZFSet.mem_sep.mp hqr).2⟩,
      le_one := fun p hp => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hOneQP⟩, P_full.le_one p (ZFSet.sep_subset hp)⟩ }
  have hQCCC : HasCCC M Q := oca_nsv_half1_subposet_ccc hAM hCM (hACCC C hCM hCClub) rfl rfl
  let D₀ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) QP
  let D₁ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) QP
  let 𝒟 := ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = D₀ α) (TransitiveModel.powersetIn M QP) ∪
           ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = D₁ α) (TransitiveModel.powersetIn M QP)
  obtain ⟨hD₀Mem, hD₁Mem, h𝒟M, h𝒟Inj⟩ := oca_nsv_half1_dense_family hQPM hSeqM
  have h𝒟Dense : ∀ D ∈ 𝒟, Q.IsDense D := fun D hD => by
    rcases ZFSet.mem_union.mp hD with h | h
    · obtain ⟨_, α, hα1, rfl⟩ := ZFSet.mem_sep.mp h
      exact oca_nsv_half1_D0_dense hAM hATower hCM hSeqFn hSeqDom hSeqInc hSeqCoords' hNoClubHit
        rfl rfl hα1
    · obtain ⟨_, α, hα1, rfl⟩ := ZFSet.mem_sep.mp h
      exact oca_nsv_half1_D1_dense hAM hATower hCM hCClub.1 hSeqFn hSeqDom hSeqInc hSeqCoords'
        hNoClubHit rfl rfl hα1
  obtain ⟨G, hGM, hGSub, _, _, hGDir, hGMeet⟩ := hMA Q hQCCC hQInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let Φ := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ K ∈ ZFSet.omega.{u},
      ∃ s ∈ finSeqs ZFSet.omega.{u}, pr = ZFSet.pair α (ZFSet.pair K s) ∧
      oca_nsv_half1_hasK M seq G α K ∧ (∀ K' ∈ K, ¬ oca_nsv_half1_hasK M seq G α K') ∧
      ∃ t ∈ ran seq, ZFSet.pair α t ∈ seq ∧ s = restrict (apply (oca_nsvCodeMap M A) t) K)
    (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})))
  have hSeqAll : ∀ α ∈ aleph1In M, ∀ t, ZFSet.pair α t ∈ seq → t ∈ oca_tripleAll M :=
      fun α hα t hαt => by
    obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hαt
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.mem_sep.mp (hSeqProp α hα).1).1
  have hΦM : Φ ∈ M := oca_nsv_half1_phi_mem hAM hATower hSeqM hGM hSeqAll
  have hΦFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod ZFSet.omega.{u}
      (finSeqs ZFSet.omega.{u})) Φ :=
    oca_nsv_half1_phi_isFunc hAM hATower hSeqFn hSeqAll
      (fun α hα1 => hGMeet (D₀ α) (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hQPM).mpr ⟨hD₀Mem α hα1, ZFSet.sep_subset⟩, α, hα1,
          rfl⟩))))
      (fun α hα1 => hGMeet (D₁ α) (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hQPM).mpr ⟨hD₁Mem α hα1, ZFSet.sep_subset⟩, α, hα1,
          rfl⟩))))
  obtain ⟨Ks, _, hFibUnc⟩ := pigeonhole_uncountable_to_countable h1M
    (TransitiveModel.prod_mem hW (finSeqs_mem_of_mem hW)) hΦM not_isCountableIn_aleph1In
    (isCountableIn_prod hW (finSeqs_mem_of_mem hW) isCountableIn_omega
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
        (finSeqs_mem_of_mem hW))) hΦFunc
  have hEx2 : ∃ α ∈ ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M),
      ∃ β ∈ ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M), α ≠ β := by
    by_contra hNo; push Not at hNo; apply hFibUnc
    by_cases hE : ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M) = ∅
    · rw [hE]; exact isCountableIn_empty
    · obtain ⟨α₀, hα₀⟩ : ∃ α₀, α₀ ∈ ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M) := by
        by_contra h; push Not at h
        exact hE (ZFSet.ext fun z => ⟨fun hz => (h z hz).elim, fun hz =>
            (ZFSet.notMem_empty _ hz).elim⟩)
      have hEqSing : ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M) = {α₀} := by
        ext z; rw [ZFSet.mem_singleton]; exact ⟨fun hz => hNo z hz α₀ hα₀, fun hz => hz ▸ hα₀⟩
      rw [hEqSing]
      exact isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (hT h1M
          (ZFSet.mem_sep.mp hα₀).1))
        (isFiniteIn_insert (hT h1M (ZFSet.mem_sep.mp hα₀).1)
          (TransitiveModel.empty_mem M) isFiniteIn_empty)
  obtain ⟨α, hαF, β, hβF, hαneβ⟩ := hEx2
  obtain ⟨hα1, hαΦ⟩ := ZFSet.mem_sep.mp hαF
  obtain ⟨hβ1, hβΦ⟩ := ZFSet.mem_sep.mp hβF
  obtain ⟨_, _, _, K, hKW, s, _, hEq1, hHasα, _, tα, _, hαt, hs1⟩ := ZFSet.mem_sep.mp hαΦ
  obtain ⟨_, _, _, _, _, _, _, hEq2, hHasβ, _, tβ, _, hβt, hs2⟩ := ZFSet.mem_sep.mp hβΦ
  obtain ⟨rfl, hKs1⟩ := ZFSet.pair_inj.mp hEq1
  obtain ⟨rfl, hKs2⟩ := ZFSet.pair_inj.mp hEq2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hKs1.symm.trans hKs2)
  obtain ⟨ξα, hξα1, ηα, hηα1, μα, hμα1, hαEq, h1α, h2α, hCodeαH⟩ := hSeqCoords α hα1
  obtain ⟨ξβ, hξβ1, ηβ, hηβ1, μβ, hμβ1, hβEq, h1β, h2β, hCodeβH⟩ := hSeqCoords β hβ1
  have htαEq : tα = ZFSet.pair (ZFSet.pair ξα ηα) μα := (apply_eq_of_mem hSeqFn hαt).symm.trans hαEq
  have htβEq : tβ = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ := (apply_eq_of_mem hSeqFn hβt).symm.trans hβEq
  have hPrefEq : restrict (oca_tripleCode A ξα ηα μα) K =
      restrict (oca_tripleCode A ξβ ηβ μβ) K := by
    rw [← hMapApply ξα hξα1 ηα hηα1 μα hμα1 h1α h2α, ← hMapApply ξβ hξβ1 ηβ hηβ1 μβ hμβ1 h1β h2β,
      ← htαEq, ← htβEq, ← hs1, ← hs2]
  have hCodeNe : oca_tripleCode A ξα ηα μα ≠ oca_tripleCode A ξβ ηβ μβ := fun hEq => by
    obtain ⟨rfl, rfl, rfl⟩ := oca_tripleCode_inj hAM hATower hξα1 hηα1 hμα1 h1α h2α
      hξβ1 hηβ1 hμβ1 h1β h2β hEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | heq | hgt
    · exact ZFSet.mem_irrefl μα ((isOrdinal_aleph1In.mem hμα1).isTransitive _ h2α
        ((isOrdinal_aleph1In.mem hηα1).isTransitive _ h1α
          (hSeqInc β hβ1 α hlt ξα ηα μα ξα ηα μα hαEq hβEq)))
    · exact hαneβ heq
    · exact ZFSet.mem_irrefl μα ((isOrdinal_aleph1In.mem hμα1).isTransitive _ h2α
        ((isOrdinal_aleph1In.mem hηα1).isTransitive _ h1α
          (hSeqInc α hα1 β hgt ξα ηα μα ξα ηα μα hβEq hαEq)))
  have hKill : ∀ {a b ξa ηa μa ξb ηb μb : ZFSet.{u}},
      ξa ∈ aleph1In M → ηa ∈ aleph1In M → μa ∈ aleph1In M →
      ξb ∈ aleph1In M → ηb ∈ aleph1In M → μb ∈ aleph1In M →
      apply seq a = ZFSet.pair (ZFSet.pair ξa ηa) μa →
      apply seq b = ZFSet.pair (ZFSet.pair ξb ηb) μb →
      oca_nsv_half1_hasK M seq G a K → oca_nsv_half1_hasK M seq G b K →
      restrict (oca_tripleCode A ξa ηa μa) K = restrict (oca_tripleCode A ξb ηb μb) K →
      ¬ oca_nsvEdge (oca_tripleCode A ξa ηa μa) (oca_tripleCode A ξb ηb μb) := by
    intro a b ξa ηa μa ξb ηb μb hξa1 hηa1 hμa1 hξb1 hηb1 hμb1 haEq hbEq hHa hHb hPr
      ⟨⟨n, hnW, hn2, hn1⟩, _⟩
    have hSa := oca_tripleCode_mem_and_spec hAM hξa1 hηa1 hμa1
    have hSb := oca_tripleCode_mem_and_spec hAM hξb1 hηb1 hμb1
    have hFa := ((TransitiveModel.mem_funsIn hW hW).mp hSa.1).2
    have hFb := ((TransitiveModel.mem_funsIn hW hW).mp hSb.1).2
    by_cases hnK : n ∈ K
    · have hInb : ZFSet.pair n (zfNat.{u} 2) ∈ oca_tripleCode A ξb ηb μb :=
        (mem_restrict.mp (hPr ▸ mem_restrict.mpr ⟨hn2, n, hnK, zfNat 2, rfl⟩)).1
      have := zfNat_injective ((isFunction_of_isFunc hFb).2 n _ _ hInb hn1); omega
    · obtain ⟨_, _, _, _, _, _, haP, ⟨p0, hp0G, F₀, F₁, hp0Eq, k0, hk0K, ht0F⟩, _⟩ := hHa
      obtain ⟨_, _, _, _, _, _, hbP, _, ⟨p1, hp1G, G₀, G₁, hp1Eq, k1, hk1K, ht1G⟩⟩ := hHb
      obtain ⟨h0a, _⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hSeqFn haP).symm.trans haEq)
      obtain ⟨hξaEq, hηaEq⟩ := ZFSet.pair_inj.mp h0a
      obtain ⟨h0b, hμbEq⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hSeqFn hbP).symm.trans hbEq)
      obtain ⟨_, hηbEq⟩ := ZFSet.pair_inj.mp h0b
      rw [hξaEq, hηaEq] at ht0F; rw [hηbEq, hμbEq] at ht1G
      obtain ⟨r, hrG, hrp0, hrp1⟩ := hGDir p0 hp0G p1 hp1G
      have hrP : r ∈ P_full.P := ZFSet.sep_subset (show r ∈ QP from hGSub hrG)
      obtain ⟨H₀, _, H₁, _, hrEq, hDisjH⟩ := (mem_nsvPoset_P hAM hCM).mp hrP
      have hle0 := (nsvPoset_le_iff hAM hCM (hrEq ▸ hrP) (hp0Eq ▸
          ZFSet.sep_subset (show p0 ∈ QP from hGSub hp0G))).mp
        (hrEq ▸ hp0Eq ▸ (ZFSet.mem_sep.mp hrp0).2)
      have hle1 := (nsvPoset_le_iff hAM hCM (hrEq ▸ hrP) (hp1Eq ▸
          ZFSet.sep_subset (show p1 ∈ QP from hGSub hp1G))).mp
        (hrEq ▸ hp1Eq ▸ (ZFSet.mem_sep.mp hrp1).2)
      have hNotk : ∀ k ∈ insert K K, n ∉ k := fun k hk h => hnK
        ((ZFSet.mem_insert_iff.mp hk).elim (fun e => e ▸ h)
          (fun h' => (isOrdinal_omega.mem hKW).isTransitive _ h' h))
      have hnV := (hSa.2 n hnW).2.2.1.mp (apply_eq_of_mem (isFunction_of_isFunc hFa) hn2)
      have hnW' := (hSb.2 n hnW).2.1.mp (apply_eq_of_mem (isFunction_of_isFunc hFb) hn1)
      exact hDisjH _ (hle0.1 ht0F) _ (hle1.2 ht1G) ξa ηa k0 rfl ηb μb k1 rfl n
        (nsvBasicSet_mem_iff.mpr ⟨hnV.2.1, hnV.2.2, hNotk k0 hk0K⟩)
        (nsvBasicSet_mem_iff.mpr ⟨hnW'.1, hnW'.2, hNotk k1 hk1K⟩)
  rcases (oca_openPair_nsvBasis_iff (oca_tripleCode_mem_and_spec hAM hξα1 hηα1 hμα1).1
      (oca_tripleCode_mem_and_spec hAM hξβ1 hηβ1 hμβ1).1).mp (hHHom _ hCodeαH _ hCodeβH
        hCodeNe) with hE | hE
  · exact hKill hξα1 hηα1 hμα1 hξβ1 hηβ1 hμβ1 hαEq hβEq hHasα hHasβ hPrefEq hE
  · exact hKill hξβ1 hηβ1 hμβ1 hξα1 hηα1 hμα1 hβEq hαEq hHasβ hHasα hPrefEq.symm hE

/-- **Internal NSV Theorem 1.1 (Nyikos–Soukup–Veličković 1995):** inside any `TransitiveModel M`,
`OCA(ℵ₁)` and `MA(ℵ₁)` together refute the existence of an NSV tower (`¬ ExistsNSVTowerIn M`). -/
theorem ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
    (hOCA : OCAAleph1In M) (hMA : MartinAxiomAleph1In M) : ¬ ExistsNSVTowerIn M := by
  rintro ⟨A, hAM, hATower, hACCC⟩
  obtain ⟨hMapM, hMapInj, _⟩ := oca_nsvCodeMap_mem_and_inj hAM hATower
  let X := ran (oca_nsvCodeMap M A)
  have hXM : X ∈ M := ran_mem hMapM
  have hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} := fun f hf => by
    obtain ⟨t, htf⟩ := mem_ran.mp hf
    exact (ZFSet.pair_mem_prod.mp (hMapInj.1.1 htf)).2
  have hXInj : HasInjectionIn M X (aleph1In M) :=
    hasInjectionIn_trans hXM oca_tripleAll_mem aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn hXM oca_tripleAll_mem
        ⟨oca_nsvCodeMap M A, hMapM,
          ⟨fun pr hpr => by
            obtain ⟨t, ht, f, _, rfl⟩ := ZFSet.mem_prod.mp (hMapInj.1.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨ht, mem_ran.mpr ⟨t, hpr⟩⟩, hMapInj.1.2⟩,
          fun f hf => let ⟨t, htf⟩ := mem_ran.mp hf
            ⟨t, (ZFSet.pair_mem_prod.mp (hMapInj.1.1 htf)).1, htf⟩⟩)
      hasInjectionIn_oca_tripleAll_aleph1
  rcases hOCA X hXM hXSub hXInj oca_nsvBasis.{u} oca_nsvBasis_mem ZFSet.sep_subset
      oca_nsvBasis_symm with ⟨H, hHM, hHSub, hHUnc, hHHom⟩ | hSig
  · exact oca_nsv_half1_contradiction hMA hAM hATower hACCC hHM hHSub hHUnc hHHom
  · exact oca_nsv_half2_contradiction hAM hATower hSig

end Part2InternalNSV

end TopologyByExample.Forcing
