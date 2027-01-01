/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.OpenColouring.NoTower.Basic

/-!
# Coding increasing triples from the tower

The domain of the coding map has size at most `ℵ₁`. Each increasing triple of
indices determines a real, and the strictness of the tower gives injectivity.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of strictly increasing triples `((ξ, η), μ)` in `ω₁^M`. -/
def triples (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ)
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M))

/-- Membership exposes the three indices in increasing order. -/
theorem mem_triples {t : ZFSet.{u}} :
    t ∈ triples M ↔
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ := by
  unfold triples; rw [ZFSet.mem_sep]
  refine ⟨And.right, ?_⟩
  rintro ⟨ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, hμ⟩,
    ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩

/-- The set of triples belongs to the model. -/
theorem triples_mem : triples M ∈ M := by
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

/-- The internal cardinal bound required by open colouring. -/
theorem hasInjectionIn_triples_aleph1 :
    HasInjectionIn M (triples M) (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP1 := hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In
  exact hasInjectionIn_trans triples_mem
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) h1M) h1M
    (hasInjectionIn_of_subset triples_mem ZFSet.sep_subset)
    (hasInjectionIn_trans (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) h1M)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem h1M h1M) h1M h1M h1M hP1
        (hasInjectionIn_refl h1M))
      hP1)

/-- The code in `ω^ω` of a triple `((ξ, η), μ)` with respect to an `ω₁`-tower `A`. Its value is `0`
outside `A μ`, `1` on `A μ \ A η`, `2` on `(A η ∩ A μ) \ A ξ` and `3` on `A ξ ∩ A η ∩ A μ`. -/
def tripleCode (A ξ η μ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, pr = ZFSet.pair n v ∧
      ((n ∉ apply A μ ∧ v = ∅) ∨
       (n ∈ apply A μ ∧ n ∉ apply A η ∧ v = zfNat.{u} 1) ∨
       (n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∉ apply A ξ ∧ v = zfNat.{u} 2) ∨
       (n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∈ apply A ξ ∧ v = zfNat.{u} 3)))
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})

/-- The coding real lies in the model and has the prescribed values at every coordinate. -/
theorem tripleCode_mem_and_spec {A ξ η μ : ZFSet.{u}}
    (hAM : A ∈ M) (hξ : ξ ∈ aleph1In M) (hη : η ∈ aleph1In M) (hμ : μ ∈ aleph1In M) :
    tripleCode A ξ η μ ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} ∧
    ∀ n ∈ ZFSet.omega.{u},
      (apply (tripleCode A ξ η μ) n = ∅ ↔ n ∉ apply A μ) ∧
      (apply (tripleCode A ξ η μ) n = zfNat.{u} 1 ↔ n ∈ apply A μ ∧ n ∉ apply A η) ∧
      (apply (tripleCode A ξ η μ) n = zfNat.{u} 2 ↔
        n ∈ apply A μ ∧ n ∈ apply A η ∧ n ∉ apply A ξ) ∧
      (apply (tripleCode A ξ η μ) n = zfNat.{u} 3 ↔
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
  have hCodeM : tripleCode A ξ η μ ∈ M := by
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
  have hFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} (tripleCode A ξ η μ) := by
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

/-- Two increasing triples with the same code agree in all three indices. -/
theorem tripleCode_inj {A ξ₁ η₁ μ₁ ξ₂ η₂ μ₂ : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hξ₁ : ξ₁ ∈ aleph1In M) (hη₁ : η₁ ∈ aleph1In M) (hμ₁ : μ₁ ∈ aleph1In M)
    (h1a : ξ₁ ∈ η₁) (h1b : η₁ ∈ μ₁)
    (hξ₂ : ξ₂ ∈ aleph1In M) (hη₂ : η₂ ∈ aleph1In M) (hμ₂ : μ₂ ∈ aleph1In M)
    (h2a : ξ₂ ∈ η₂) (h2b : η₂ ∈ μ₂)
    (hEq : tripleCode A ξ₁ η₁ μ₁ = tripleCode A ξ₂ η₂ μ₂) :
    ξ₁ = ξ₂ ∧ η₁ = η₂ ∧ μ₁ = μ₂ := by
  have hS1 := (tripleCode_mem_and_spec hAM hξ₁ hη₁ hμ₁).2
  have hS2 := (tripleCode_mem_and_spec hAM hξ₂ hη₂ hμ₂).2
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

end TopologyByExample.Forcing.NSVColouring
