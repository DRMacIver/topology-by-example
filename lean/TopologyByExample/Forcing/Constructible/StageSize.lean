/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.CondensationLemma
public import TopologyByExample.Forcing.Satisfaction.InModel

/-!
# The size of the constructible levels

For an infinite cardinal `κ` of a transitive model of the axiom of constructibility, each level
`L_α` with `α < κ⁺` has size at most `κ` in the model. The proof builds injections of the levels by
recursion.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `PureDelta0` predicate encoding that `v₀` codes a `DefinesIn` pair `(c, s)` for
`y ∈ lStage (β+1)` over `A = lStage β` via `g : A ↪ μ` and `φ, γ, δCode`
(`0=v₀, 1=y, 2=g, 3=A, 4=F, 5=S, 6=C, 7=w, 8=μ, 9=Fμ, 10=φ, 11=γ, 12=δCode`). -/
private theorem pureDelta0_lStageDefCode :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 6, ∃ s ∈ ρ 4, DefinesIn (ρ 7) (ρ 3) (ρ 4) (ρ 5) (ρ 1) c s ∧
        ∃ kc ∈ ρ 8, ZFSet.pair c kc ∈ ρ 11 ∧ ∃ t ∈ ρ 9,
          (∃ k ∈ ρ 7, ZFSet.IsFunc k (ρ 3) s ∧ ZFSet.IsFunc k (ρ 8) t ∧
            ∀ j ∈ k, ∀ a ∈ ρ 3, ZFSet.pair j a ∈ s →
              ∃ u ∈ ρ 8, ZFSet.pair a u ∈ ρ 2 ∧ ZFSet.pair j u ∈ t) ∧
          ∃ kt ∈ ρ 8, ZFSet.pair t kt ∈ ρ 12 ∧ ZFSet.pair (ZFSet.pair kc kt) (ρ 0) ∈ ρ 10) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hMap := PureDelta0.bex 11 ((PureDelta0.isFunc 0 8 3).and ((PureDelta0.isFunc 0 13 1).and
    (PureDelta0.ball 0 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 15 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.pair_mem 2 0 4))))))))
  exact PureDelta0.bex 6 (PureDelta0.bex 5
    ((pureDelta0_definesIn 9 5 6 7 3 1 0).and
      (PureDelta0.bex 10 ((PureDelta0.pair_mem 2 0 14).and
        (PureDelta0.bex 12 (hMap.and
          (PureDelta0.bex 12 ((PureDelta0.pair_mem 1 0 17).and (hPairφ 2 0 5 15)))))))))

/-- Step predicate for the canonical transfinite recursion building injections
`e_α : lStage α ↪ μ`. -/
private theorem pureDelta0_lStageInjStep :
    -- `0=p, 1=α, 2=r, 3=L, 4=B, 5=C, 6=w, 7=μ, 8=Fμ, 9=φ, 10=γ, 11=δCode, 12=ι`
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ y v, ρ 0 = ZFSet.pair y v ∧ v ∈ ρ 7 ∧
        ((∃ β ∈ ρ 1, ρ 1 = insert β β ∧
            ∃ q' ∈ ran (ρ 3), ZFSet.pair (ρ 1) q' ∈ ρ 3 ∧
            ∃ A' R', q' = ZFSet.pair A' R' ∧ y ∈ A' ∧
            ∃ q ∈ ran (ρ 3), ZFSet.pair β q ∈ ρ 3 ∧ ∃ A R, q = ZFSet.pair A R ∧
            ∃ g ∈ ran (ρ 2), ZFSet.pair β g ∈ ρ 2 ∧
            ∃ F ∈ ρ 4, IsFinSeqs (ρ 6) A F ∧ ∃ S ∈ ρ 4, IsSatRel (ρ 6) A F (ρ 5) S ∧
              (∃ c ∈ ρ 5, ∃ s ∈ F, DefinesIn (ρ 6) A F S y c s ∧
                ∃ kc ∈ ρ 7, ZFSet.pair c kc ∈ ρ 10 ∧ ∃ t ∈ ρ 8,
                  (∃ k ∈ ρ 6, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k (ρ 7) t ∧
                    ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
                      ∃ u ∈ ρ 7, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
                  ∃ kt ∈ ρ 7, ZFSet.pair t kt ∈ ρ 11 ∧ ZFSet.pair (ZFSet.pair kc kt) v ∈ ρ 9) ∧
              ∀ v₁ ∈ v, ¬ (∃ c ∈ ρ 5, ∃ s ∈ F, DefinesIn (ρ 6) A F S y c s ∧
                ∃ kc ∈ ρ 7, ZFSet.pair c kc ∈ ρ 10 ∧ ∃ t ∈ ρ 8,
                  (∃ k ∈ ρ 6, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k (ρ 7) t ∧
                    ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
                      ∃ u ∈ ρ 7, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
                  ∃ kt ∈ ρ 7, ZFSet.pair t kt ∈ ρ 11 ∧ ZFSet.pair (ZFSet.pair kc kt) v₁ ∈ ρ 9)) ∨
         (ρ 1 ≠ ∅ ∧ (∀ β ∈ ρ 1, ρ 1 ≠ insert β β) ∧
            ∃ β ∈ ρ 1, ∃ g ∈ ran (ρ 2), ZFSet.pair β g ∈ ρ 2 ∧
            ∃ u ∈ ρ 7, ZFSet.pair y u ∈ g ∧
            ∃ kβ ∈ ρ 7, ZFSet.pair β kβ ∈ ρ 12 ∧ ZFSet.pair (ZFSet.pair kβ u) v ∈ ρ 9 ∧
            ∀ β' ∈ β, ∀ g' ∈ ran (ρ 2), ZFSet.pair β' g' ∈ ρ 2 →
              ∀ u' ∈ ρ 7, ZFSet.pair y u' ∉ g'))) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  let sh0 : ℕ → ℕ
    | 0 => 10 | 1 => 11 | 2 => 2 | 3 => 4 | 4 => 1 | 5 => 0 | 6 => 17
    | 7 => 18 | 8 => 19 | 9 => 20 | 10 => 21 | 11 => 22 | _ => 23
  let sh1 : ℕ → ℕ
    | 0 => 0 | 1 => 12 | 2 => 3 | 3 => 5 | 4 => 2 | 5 => 1 | 6 => 18
    | 7 => 19 | 8 => 20 | 9 => 21 | 10 => 22 | 11 => 23 | _ => 24
  have hSucc := PureDelta0.bex 3 ((PureDelta0.isSucc 0 4).and
    (PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 5 0 7).and
      (PureDelta0.bex_pair 0 ((PureDelta0.mem 5 1).and
        (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 4 0 10).and
          (PureDelta0.bex_pair 0 (PureDelta0.bex_ran 11 ((PureDelta0.pair_mem 7 0 12).and
            (PureDelta0.bex 14 ((pureDelta0_isFinSeqs 17 3 0).and
              (PureDelta0.bex 15 ((pureDelta0_isSatRel 18 4 1 17 0).and
                ((pureDelta0_lStageDefCode.reindex sh0).and
                  (PureDelta0.ball 10 (pureDelta0_lStageDefCode.reindex sh1).not))))))))))))))))
  have hLim := (PureDelta0.isEmpty 3).not.and ((PureDelta0.ball 3 (PureDelta0.isSucc 0 4).not).and
    (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
      (PureDelta0.bex 11 ((PureDelta0.pair_mem 4 0 1).and
        (PureDelta0.bex 12 ((PureDelta0.pair_mem 3 0 18).and ((hPairφ 0 1 4 15).and
          (PureDelta0.ball 3 (PureDelta0.ball_ran 9
            ((PureDelta0.pair_mem 1 0 10).imp
              (PureDelta0.ball 15 (PureDelta0.pair_mem 8 0 1).not)))))))))))))
  exact PureDelta0.bex_pair 0 ((PureDelta0.mem 0 9).and (hSucc.or hLim))

/-- Helper: `LDefCode` uniquely determines `y ⊆ A` from `v₀`. -/
private theorem lStageDefCode_inj {A μ φ γ δCode g y₁ y₂ v₀ : ZFSet.{u}}
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δCode)
    (hgInj : IsInjection A μ g)
    (h1 : ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      DefinesIn ZFSet.omega A (finSeqs A) (satRel A) y₁ c s ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
            ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δCode ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ)
    (h2 : ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      DefinesIn ZFSet.omega A (finSeqs A) (satRel A) y₂ c s ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
            ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δCode ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ) :
    y₁ = y₂ := by
  obtain ⟨c₁, hc₁, s₁, hs₁, hDef1, kc₁, hkc₁, hc1k, t₁, ht₁, ⟨k₁, _, hs1F, ht1F, hmap1⟩,
    kt₁, hkt₁, ht1k, hφ1⟩ := h1
  obtain ⟨c₂, hc₂, s₂, hs₂, hDef2, kc₂, hkc₂, hc2k, t₂, ht₂, ⟨k₂, _, hs2F, ht2F, hmap2⟩,
    kt₂, hkt₂, ht2k, hφ2⟩ := h2
  have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hkc₁, hkt₁⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hkc₂, hkt₂⟩)
    ((apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ1).trans
      (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ2).symm)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
  have hceq : c₁ = c₂ :=
    hγInj.2 c₁ hc₁ c₂ hc₂ kc₁ (ZFSet.pair_mem_prod.mp (hγInj.1.1 hc1k)).2 hc1k hc2k
  subst hceq
  have hteq : t₁ = t₂ := hδInj.2 t₁ ht₁ t₂ ht₂ kt₁ hkt₁ ht1k ht2k
  subst hteq
  have hkeq : k₁ = k₂ := (dom_eq_of_isFunc ht1F).symm.trans (dom_eq_of_isFunc ht2F)
  subst hkeq
  have hseq : s₁ = s₂ := by
    ext p
    have hdir : ∀ sA sB : ZFSet.{u}, ZFSet.IsFunc k₁ A sA → ZFSet.IsFunc k₁ A sB →
        (∀ j ∈ k₁, ∀ a ∈ A, ZFSet.pair j a ∈ sA →
          ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t₁) →
        (∀ j ∈ k₁, ∀ a ∈ A, ZFSet.pair j a ∈ sB →
          ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t₁) →
        ∀ q ∈ sA, q ∈ sB := by
      intro sA sB hFA hFB hmA hmB q hq
      obtain ⟨j, hj, a₁, ha₁A, rfl⟩ := ZFSet.mem_prod.mp (hFA.1 hq)
      obtain ⟨u₁, hu₁μ, ha₁u₁, hju₁⟩ := hmA j hj a₁ ha₁A hq
      obtain ⟨a₂, hja₂, _⟩ := hFB.2 j hj
      have ha₂A : a₂ ∈ A := (ZFSet.pair_mem_prod.mp (hFB.1 hja₂)).2
      obtain ⟨u₂, hu₂μ, ha₂u₂, hju₂⟩ := hmB j hj a₂ ha₂A hja₂
      have hueq : u₁ = u₂ := (isFunction_of_isFunc ht1F).2 j u₁ u₂ hju₁ hju₂
      subst hueq
      exact (hgInj.2 a₁ ha₁A a₂ ha₂A u₁ hu₁μ ha₁u₁ ha₂u₂) ▸ hja₂
    exact ⟨hdir s₁ s₂ hs1F hs2F hmap1 hmap2 p, hdir s₂ s₁ hs2F hs1F hmap2 hmap1 p⟩
  subst hseq
  obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hc₁
  have hIff1 := (definesIn_iff hs₁).mp hDef1
  have hIff2 := (definesIn_iff hs₁).mp hDef2
  ext a
  constructor
  · intro ha; have haA := hIff1.1 ha; exact (hIff2.2 a haA).mpr ((hIff1.2 a haA).mp ha)
  · intro ha; have haA := hIff2.1 ha; exact (hIff1.2 a haA).mpr ((hIff2.2 a haA).mp ha)

/-- Step function for the canonical transfinite recursion building `e_α : lStage α.rank ↪ μ`. -/
private def lStageInjStep (L B μ φ γ δCode ι : ZFSet.{u}) (α r : ZFSet.{u}) : ZFSet.{u} :=
  let LDefCode (g A F S y v₀ : ZFSet.{u}) : Prop :=
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ F, DefinesIn ZFSet.omega A F S y c s ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
            ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δCode ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ
  ZFSet.sep (fun p => ∃ y v, p = ZFSet.pair y v ∧ v ∈ μ ∧
    ((∃ β ∈ α, α = insert β β ∧
        ∃ q' ∈ ran L, ZFSet.pair α q' ∈ L ∧ ∃ A' R', q' = ZFSet.pair A' R' ∧ y ∈ A' ∧
        ∃ q ∈ ran L, ZFSet.pair β q ∈ L ∧ ∃ A R, q = ZFSet.pair A R ∧
        ∃ g ∈ ran r, ZFSet.pair β g ∈ r ∧
        ∃ F ∈ B, IsFinSeqs ZFSet.omega A F ∧ ∃ S ∈ B, IsSatRel ZFSet.omega A F codedFormulas S ∧
          LDefCode g A F S y v ∧ ∀ v₁ ∈ v, ¬ LDefCode g A F S y v₁) ∨
     (α ≠ ∅ ∧ (∀ β ∈ α, α ≠ insert β β) ∧
        ∃ β ∈ α, ∃ g ∈ ran r, ZFSet.pair β g ∈ r ∧
        ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧
        ∃ kβ ∈ μ, ZFSet.pair β kβ ∈ ι ∧ ZFSet.pair (ZFSet.pair kβ u) v ∈ φ ∧
        ∀ β' ∈ β, ∀ g' ∈ ran r, ZFSet.pair β' g' ∈ r → ∀ u' ∈ μ, ZFSet.pair y u' ∉ g')))
    (ZFSet.prod (lStage (dom L).rank) μ)

/-- Successor case of `lStageInjStep_stage`. -/
private theorem lStageInjStep_stage_succ {θ ξ : Ordinal.{u}} {μ φ γ δCode ι : ZFSet.{u}}
    (hμOrd : ZFSet.IsOrdinal μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δCode)
    (hζθ : Order.succ ξ ≤ θ)
    (hDomRank : (dom (lOrderSeq θ)).rank = Order.succ θ)
    (ihξ : IsInjection (lStage ξ) μ
      (wfRec (lStageInjStep (lOrderSeq θ) (lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7))
        μ φ γ δCode ι) ξ.toZFSet)) :
    IsInjection (lStage (Order.succ ξ)) μ
      (wfRec (lStageInjStep (lOrderSeq θ) (lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7))
        μ φ γ δCode ι) (Order.succ ξ).toZFSet) := by
  let γOrd := max Ordinal.omega0.{u} θ
  let L := lOrderSeq θ
  let B := lStage (ordAddNat γOrd 7)
  let G := lStageInjStep L B μ φ γ δCode ι
  let LDefCode (g A F S y v₀ : ZFSet.{u}) : Prop :=
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ F, DefinesIn ZFSet.omega A F S y c s ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
            ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δCode ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ
  have hξlt : ξ < Order.succ ξ := Order.lt_succ ξ
  have hξθ : ξ ≤ θ := le_of_lt (lt_of_lt_of_le hξlt hζθ)
  let A := lStage ξ
  let g := wfRec G ξ.toZFSet
  have hA_B : A ∈ lStage (Order.succ γOrd) :=
    lStage_mono (Order.succ_le_succ (le_trans hξθ (le_max_right _ _))) (lStage_mem_lStage_succ ξ)
  have hFB : finSeqs A ∈ B := by
    refine lStage_mono ?_ (finSeqs_mem_lStage (le_max_left _ _) hA_B)
    simp only [ordAddNat]
    exact le_trans (Order.le_succ _) (le_trans (Order.le_succ _) (Order.le_succ _))
  have hSB : satRel A ∈ B := satRel_mem_lStage (le_max_left _ _) hA_B
  have hStepIff : ∀ y v, ZFSet.pair y v ∈ wfRec G (Order.succ ξ).toZFSet ↔
      y ∈ lStage (Order.succ ξ) ∧ v ∈ μ ∧
      LDefCode g A (finSeqs A) (satRel A) y v ∧
      ∀ v₁ ∈ v, ¬ LDefCode g A (finSeqs A) (satRel A) y v₁ := by
    intro y v; rw [wfRec_eq]; simp only [G, lStageInjStep, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, y₁, v₁, hp, hvμ, ⟨β, hβMem, hβSucc, q', _, hLq', A', R', rfl, hyA',
          q, _, hLq, A₀, R₀, rfl, g', _, hrg', F, _, hIsF, S, _, hIsS, hDef, hMin⟩ |
          ⟨_, hNotSucc, _⟩⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hβOrd := (ZFSet.isOrdinal_toZFSet (Order.succ ξ)).mem hβMem
        have hβEq : β = ξ.toZFSet := by
          rw [← hβOrd.toZFSet_rank_eq, ← toZFSet_succ] at hβSucc
          rw [← hβOrd.toZFSet_rank_eq]
          exact congrArg Ordinal.toZFSet
            (Order.succ_injective (Ordinal.toZFSet_injective hβSucc.symm))
        subst hβEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hζθ).mp hLq')
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hξθ).mp hLq)
        obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hrg'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
        have hFeq := isFinSeqs_iff.mp hIsF; subst hFeq
        have hSeq := isSatRel_iff.mp hIsS; subst hSeq
        exact ⟨hyA', hvμ, hDef, hMin⟩
      · exact (hNotSucc ξ.toZFSet (toZFSet_succ ξ ▸ ZFSet.mem_insert _ _) (toZFSet_succ ξ)).elim
    · rintro ⟨hyS, hvμ, hDef, hMin⟩
      have hyDom : y ∈ lStage (dom L).rank :=
        lStage_mono (hDomRank ▸ le_trans hζθ (Order.le_succ θ)) hyS
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hyDom, hvμ⟩, y, v, rfl, hvμ,
        Or.inl ⟨ξ.toZFSet, toZFSet_succ ξ ▸ ZFSet.mem_insert _ _, toZFSet_succ ξ,
          _, mem_ran.mpr ⟨_, (pair_mem_lOrderSeq hζθ).mpr rfl⟩,
          (pair_mem_lOrderSeq hζθ).mpr rfl, lStage (Order.succ ξ), lOrder (Order.succ ξ),
          rfl, hyS, _, mem_ran.mpr ⟨_, (pair_mem_lOrderSeq hξθ).mpr rfl⟩,
          (pair_mem_lOrderSeq hξθ).mpr rfl, A, lOrder ξ, rfl, g,
          mem_ran.mpr ⟨ξ.toZFSet, mem_wfRecGraph.mpr
            ⟨ξ.toZFSet, toZFSet_succ ξ ▸ ZFSet.mem_insert _ _, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨ξ.toZFSet, toZFSet_succ ξ ▸ ZFSet.mem_insert _ _, rfl⟩,
          finSeqs A, hFB, isFinSeqs_iff.mpr rfl, satRel A, hSB, isSatRel_iff.mpr rfl,
          hDef, hMin⟩⟩
  refine ⟨⟨fun p hp => ?_, fun y hy => ?_⟩, fun y₁ _ y₂ _ v _ h1 h2 => ?_⟩
  · rw [wfRec_eq] at hp; have hp' := hp; simp only [lStageInjStep] at hp'
    obtain ⟨_, y, v, rfl, _, _⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨hyS, hvμ, _, _⟩ := (hStepIff y v).mp (by rw [wfRec_eq]; exact hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hyS, hvμ⟩
  · rw [lStage_succ] at hy
    obtain ⟨hyA, ψ, s, hsF, hyDef⟩ := mem_defPowerset.mp hy
    obtain ⟨k, hkW, hsFunc⟩ := mem_finSeqs.mp hsF
    let t := ZFSet.sep (fun q => ∃ j u, q = ZFSet.pair j u ∧
        ∃ a ∈ A, ZFSet.pair j a ∈ s ∧ ZFSet.pair a u ∈ g) (ZFSet.prod k μ)
    have htFunc : ZFSet.IsFunc k μ t := by
      refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun j hj => ?_⟩
      obtain ⟨a, hja, haU⟩ := hsFunc.2 j hj
      have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hsFunc.1 hja)).2
      obtain ⟨u, hau, huU⟩ := ihξ.1.2 a haA
      have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ihξ.1.1 hau)).2
      refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, huμ⟩,
        j, u, rfl, a, haA, hja, hau⟩, fun u' hu' => ?_⟩
      obtain ⟨_, _, _, hp, a', _, hja', ha'u'⟩ := ZFSet.mem_sep.mp hu'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [haU a' hja'] at ha'u'; exact huU u' ha'u'
    obtain ⟨kc, hckc, _⟩ := hγInj.1.2 (codeFormula ψ) (codeFormula_mem_codedFormulas ψ)
    have hkcμ : kc ∈ μ := hWμ (ZFSet.pair_mem_prod.mp (hγInj.1.1 hckc)).2
    have htFin : t ∈ finSeqs μ := mem_finSeqs.mpr ⟨k, hkW, htFunc⟩
    obtain ⟨kt, htkt, _⟩ := hδInj.1.2 t htFin
    have hktμ : kt ∈ μ := (ZFSet.pair_mem_prod.mp (hδInj.1.1 htkt)).2
    have hv₀Mem := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hkcμ, hktμ⟩)
    have hWex : { v₀ | v₀ ∈ μ ∧ LDefCode g A (finSeqs A) (satRel A) y v₀ }.Nonempty := by
      refine ⟨apply φ (ZFSet.pair kc kt), hv₀Mem, codeFormula ψ,
        codeFormula_mem_codedFormulas ψ, s, hsF, (definesIn_iff hsF).mpr ⟨hyA, hyDef⟩,
        kc, hkcμ, hckc, t, htFin, ⟨k, hkW, hsFunc, htFunc, fun j hj a haA hja => ?_⟩,
        kt, hktμ, htkt, pair_apply_mem (isFunction_of_isFunc hφInj.1)
          ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hkcμ, hktμ⟩)⟩
      obtain ⟨u, hau, _⟩ := ihξ.1.2 a haA
      have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ihξ.1.1 hau)).2
      exact ⟨u, huμ, hau, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hj, huμ⟩, j, u, rfl, a, haA, hja, hau⟩⟩
    let v₀ := ZFSet.mem_wf.min _ hWex
    obtain ⟨hv₀μ, hWv₀⟩ := ZFSet.mem_wf.min_mem _ hWex
    have hMinv₀ : ∀ v₁ ∈ v₀, ¬ LDefCode g A (finSeqs A) (satRel A) y v₁ := fun v₁ hv₁ hW1 =>
      ZFSet.mem_wf.not_lt_min { v₀ | v₀ ∈ μ ∧ LDefCode g A (finSeqs A) (satRel A) y v₀ }
        ⟨hμOrd.isTransitive _ hv₀μ hv₁, hW1⟩ hv₁
    refine ⟨v₀, (hStepIff y v₀).mpr ⟨by rw [lStage_succ]; exact hy, hv₀μ, hWv₀, hMinv₀⟩,
      fun v' hv' => ?_⟩
    obtain ⟨_, hv'μ, hWv', hMinv'⟩ := (hStepIff y v').mp hv'
    rcases ZFSet.IsOrdinal.mem_trichotomous (hμOrd.mem hv'μ) (hμOrd.mem hv₀μ) with
      hlt | heq | hgt
    · exact (hMinv₀ v' hlt hWv').elim
    · exact heq
    · exact (hMinv' v₀ hgt hWv₀).elim
  · obtain ⟨_, _, hW1, _⟩ := (hStepIff y₁ v).mp h1
    obtain ⟨_, _, hW2, _⟩ := (hStepIff y₂ v).mp h2
    exact lStageDefCode_inj hφInj hγInj hδInj ihξ hW1 hW2

/-- Limit case of `lStageInjStep_stage`. -/
private theorem lStageInjStep_stage_limit {θ ζ : Ordinal.{u}} {μ φ γ δCode ι : ZFSet.{u}}
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hιInj : IsInjection θ.toZFSet μ ι)
    (h0 : ζ ≠ 0) (hns : ∀ ξ : Ordinal.{u}, ζ ≠ Order.succ ξ) (hζθ : ζ ≤ θ)
    (hDomRank : (dom (lOrderSeq θ)).rank = Order.succ θ)
    (ih : ∀ β < ζ, β ≤ θ → IsInjection (lStage β) μ
      (wfRec (lStageInjStep (lOrderSeq θ) (lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7))
        μ φ γ δCode ι) β.toZFSet)) :
    IsInjection (lStage ζ) μ
      (wfRec (lStageInjStep (lOrderSeq θ) (lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7))
        μ φ γ δCode ι) ζ.toZFSet) := by
  let L := lOrderSeq θ
  let B := lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7)
  let G := lStageInjStep L B μ φ γ δCode ι
  have hNotSuccZ : ∀ β ∈ ζ.toZFSet, ζ.toZFSet ≠ insert β β := fun β hβ heq => by
    have hβOrd := (ZFSet.isOrdinal_toZFSet ζ).mem hβ
    rw [← hβOrd.toZFSet_rank_eq, ← toZFSet_succ] at heq
    exact hns β.rank (Ordinal.toZFSet_injective heq)
  have hζne0 : ζ.toZFSet ≠ ∅ := fun h =>
    h0 (Ordinal.toZFSet_injective (h.trans Ordinal.toZFSet_zero.symm))
  have hStepIff : ∀ y v, ZFSet.pair y v ∈ wfRec G ζ.toZFSet ↔
      v ∈ μ ∧ ∃ β < ζ, ∃ u ∈ μ, ZFSet.pair y u ∈ wfRec G β.toZFSet ∧
        v = apply φ (ZFSet.pair (apply ι β.toZFSet) u) ∧
        ∀ β' < β, ∀ u' ∈ μ, ZFSet.pair y u' ∉ wfRec G β'.toZFSet := by
    intro y v; rw [wfRec_eq]; simp only [G, lStageInjStep, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, y₁, v₁, hp, hvμ, ⟨β, hβMem, hβSucc, _⟩ |
          ⟨_, _, β, hβMem, g, _, hβg, u, huμ, hyu, kβ, hkβμ, hβk, hφv, hMin⟩⟩
      · exact (hNotSuccZ β hβMem hβSucc).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hβOrd := (ZFSet.isOrdinal_toZFSet ζ).mem hβMem
        have hβlt : β.rank < ζ := by
          rw [← Ordinal.toZFSet_mem_toZFSet_iff, hβOrd.toZFSet_rank_eq]; exact hβMem
        obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hβg; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
        rw [← hβOrd.toZFSet_rank_eq] at hyu hβk hMin
        have hkβEq : kβ = apply ι β.rank.toZFSet :=
          (apply_eq_of_mem (isFunction_of_isFunc hιInj.1) hβk).symm
        have hvEq : v = apply φ (ZFSet.pair (apply ι β.rank.toZFSet) u) := by
          rw [← hkβEq]; exact (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφv).symm
        refine ⟨hvμ, β.rank, hβlt, u, huμ, hyu, hvEq, fun β' hβ'β u' hu'μ hyu' => ?_⟩
        have hβ'Mem : β'.toZFSet ∈ β.rank.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβ'β
        have hβ'ζ : β'.toZFSet ∈ ζ.toZFSet :=
          Ordinal.toZFSet_mem_toZFSet_iff.mpr (lt_trans hβ'β hβlt)
        exact hMin β'.toZFSet hβ'Mem (wfRec G β'.toZFSet)
          (mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, hβ'ζ, rfl⟩⟩)
          (mem_wfRecGraph.mpr ⟨_, hβ'ζ, rfl⟩) u' hu'μ hyu'
    · rintro ⟨hvμ, β, hβlt, u, huμ, hyu, rfl, hMin⟩
      have hβθ : β < θ := lt_of_lt_of_le hβlt hζθ
      have hβζ : β.toZFSet ∈ ζ.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβlt
      have hyβ : y ∈ lStage β := (ZFSet.pair_mem_prod.mp ((ih β hβlt (le_of_lt hβθ)).1.1 hyu)).1
      have hyDom : y ∈ lStage (dom L).rank :=
        lStage_mono (hDomRank ▸ le_of_lt (lt_of_lt_of_le hβθ (Order.le_succ θ))) hyβ
      have hβDom : β.toZFSet ∈ θ.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβθ
      have hkβμ := apply_mem_codomain hιInj.1 hβDom
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hyDom, hvμ⟩, y, _, rfl, hvμ,
        Or.inr ⟨hζne0, hNotSuccZ, β.toZFSet, hβζ, wfRec G β.toZFSet,
          mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, hβζ, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨_, hβζ, rfl⟩, u, huμ, hyu, apply ι β.toZFSet, hkβμ,
          pair_apply_mem (isFunction_of_isFunc hιInj.1)
            ((dom_eq_of_isFunc hιInj.1).symm ▸ hβDom),
          pair_apply_mem (isFunction_of_isFunc hφInj.1)
            ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hkβμ, huμ⟩),
          fun β' hβ'β g' _ hβ'g' u' hu'μ hyu' => ?_⟩⟩
      obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hβ'g'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
      have hβ'Ord := (ZFSet.isOrdinal_toZFSet β).mem hβ'β
      have hβ'lt : β'.rank < β := by
        rw [← Ordinal.toZFSet_mem_toZFSet_iff, hβ'Ord.toZFSet_rank_eq]; exact hβ'β
      rw [← hβ'Ord.toZFSet_rank_eq] at hyu'
      exact hMin β'.rank hβ'lt u' hu'μ hyu'
  refine ⟨⟨fun p hp => ?_, fun y hy => ?_⟩, fun y₁ _ y₂ _ v _ h1 h2 => ?_⟩
  · rw [wfRec_eq] at hp; have hp' := hp; simp only [lStageInjStep] at hp'
    obtain ⟨_, y, v, rfl, _, _⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨hvμ, β, hβlt, _, _, hyu, _, _⟩ := (hStepIff y v).mp (by rw [wfRec_eq]; exact hp)
    have hβθ : β ≤ θ := le_of_lt (lt_of_lt_of_le hβlt hζθ)
    have hyβ := (ZFSet.pair_mem_prod.mp ((ih β hβlt hβθ).1.1 hyu)).1
    exact ZFSet.pair_mem_prod.mpr ⟨lStage_mono (le_of_lt hβlt) hyβ, hvμ⟩
  · obtain ⟨β₀, hβ₀lt, hyβ₀⟩ := (mem_lStage_limit h0 hns).mp hy
    have hWex : { β : Ordinal.{u} | β < ζ ∧ y ∈ lStage β }.Nonempty := ⟨β₀, hβ₀lt, hyβ₀⟩
    let β := WellFounded.min (Ordinal.lt_wf) _ hWex
    obtain ⟨hβlt, hyβ⟩ := WellFounded.min_mem (Ordinal.lt_wf) _ hWex
    have hβθ : β < θ := lt_of_lt_of_le hβlt hζθ
    obtain ⟨u, hyu, huU⟩ := (ih β hβlt (le_of_lt hβθ)).1.2 y hyβ
    have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp ((ih β hβlt (le_of_lt hβθ)).1.1 hyu)).2
    have hkβμ := apply_mem_codomain hιInj.1 (Ordinal.toZFSet_mem_toZFSet_iff.mpr hβθ)
    have hvμ := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hkβμ, huμ⟩)
    refine ⟨apply φ (ZFSet.pair (apply ι β.toZFSet) u),
      (hStepIff y _).mpr ⟨hvμ, β, hβlt, u, huμ, hyu, rfl, fun β' hβ'β u' _ hyu' => ?_⟩,
      fun v' hv' => ?_⟩
    · have hyβ' := (ZFSet.pair_mem_prod.mp
        ((ih β' (lt_trans hβ'β hβlt) (le_of_lt (lt_trans hβ'β hβθ))).1.1 hyu')).1
      exact Ordinal.lt_wf.not_lt_min { β : Ordinal.{u} | β < ζ ∧ y ∈ lStage β }
        ⟨lt_trans hβ'β hβlt, hyβ'⟩ hβ'β
    · obtain ⟨_, β', hβ'lt, u', hu'μ, hyu', rfl, hMin'⟩ := (hStepIff y v').mp hv'
      have hβ'eq : β' = β := by
        rcases lt_trichotomy β' β with hlt | heq | hgt
        · have hyβ' := (ZFSet.pair_mem_prod.mp
            ((ih β' hβ'lt (le_of_lt (lt_of_lt_of_le hβ'lt hζθ))).1.1 hyu')).1
          exact (Ordinal.lt_wf.not_lt_min { β : Ordinal.{u} | β < ζ ∧ y ∈ lStage β }
            ⟨hβ'lt, hyβ'⟩ hlt).elim
        · exact heq
        · exact (hMin' β hgt u huμ hyu).elim
      subst hβ'eq; rw [huU u' hyu']
  · obtain ⟨_, β₁, hβ₁lt, u₁, hu₁μ, hy₁u₁, hveq1, _⟩ := (hStepIff y₁ v).mp h1
    obtain ⟨_, β₂, hβ₂lt, u₂, hu₂μ, hy₂u₂, hveq2, _⟩ := (hStepIff y₂ v).mp h2
    have hβ₁θ := Ordinal.toZFSet_mem_toZFSet_iff.mpr (lt_of_lt_of_le hβ₁lt hζθ)
    have hβ₂θ := Ordinal.toZFSet_mem_toZFSet_iff.mpr (lt_of_lt_of_le hβ₂lt hζθ)
    have hpair := hφInj.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hιInj.1 hβ₁θ, hu₁μ⟩)
      (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hιInj.1 hβ₂θ, hu₂μ⟩)
      (hveq1.symm.trans hveq2)
    obtain ⟨hιeq, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hβeq : β₁ = β₂ := Ordinal.toZFSet_injective (hιInj.apply_inj hβ₁θ hβ₂θ hιeq)
    subst hβeq
    have ihβ := ih β₁ hβ₁lt (le_of_lt (lt_of_lt_of_le hβ₁lt hζθ))
    exact ihβ.2 y₁ (ZFSet.pair_mem_prod.mp (ihβ.1.1 hy₁u₁)).1
      y₂ (ZFSet.pair_mem_prod.mp (ihβ.1.1 hy₂u₂)).1 u₁ hu₁μ hy₁u₁ hy₂u₂

/-- Inductive invariant for `lStageInjStep`: for every `ζ ≤ θ`, `wfRec G ζ.toZFSet` is an
injection `lStage ζ ↪ μ`. -/
private theorem lStageInjStep_stage {θ : Ordinal.{u}} {μ φ γ δCode ι : ZFSet.{u}}
    (hμOrd : ZFSet.IsOrdinal μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δCode)
    (hιInj : IsInjection θ.toZFSet μ ι) :
    let γOrd := max Ordinal.omega0.{u} θ
    let L := lOrderSeq θ
    let B := lStage (ordAddNat γOrd 7)
    ∀ ζ ≤ θ, IsInjection (lStage ζ) μ (wfRec (lStageInjStep L B μ φ γ δCode ι) ζ.toZFSet) := by
  intro γOrd L B
  let G := lStageInjStep L B μ φ γ δCode ι
  have hDomL : dom L = insert θ.toZFSet θ.toZFSet := by
    ext x; rw [mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨q, hxq⟩
      obtain ⟨ζ, hζ, hp⟩ := mem_lOrderSeq.mp hxq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
      rcases lt_or_eq_of_le hζ with hlt | rfl
      · exact Or.inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
      · exact Or.inl rfl
    · rintro (rfl | hx)
      · exact ⟨_, (pair_mem_lOrderSeq le_rfl).mpr rfl⟩
      · have hxOrd := (ZFSet.isOrdinal_toZFSet θ).mem hx
        have hlt : x.rank < θ := by
          rw [← Ordinal.toZFSet_mem_toZFSet_iff, hxOrd.toZFSet_rank_eq]; exact hx
        rw [← hxOrd.toZFSet_rank_eq]
        exact ⟨_, (pair_mem_lOrderSeq (le_of_lt hlt)).mpr rfl⟩
  have hDomRank : (dom L).rank = Order.succ θ := by
    rw [hDomL, ← toZFSet_succ, toZFSet_rank_self]
  intro ζ; refine Ordinal.lt_wf.induction (motive := fun ζ =>
      ζ ≤ θ → IsInjection (lStage ζ) μ (wfRec G ζ.toZFSet)) ζ fun ζ ih hζθ => ?_
  by_cases h0 : ζ = 0
  · subst h0
    have hG0 : wfRec G (0 : Ordinal.{u}).toZFSet = ∅ := by
      rw [wfRec_eq]; ext p
      simp only [G, lStageInjStep, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨_, _, _, _, _, ⟨β, hβ, _⟩ | ⟨hne, _⟩⟩
      · rw [Ordinal.toZFSet_zero] at hβ; exact ZFSet.notMem_empty _ hβ
      · exact hne Ordinal.toZFSet_zero
    rw [hG0, lStage_zero]
    exact ⟨⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · by_cases hSucc : ∃ ξ : Ordinal.{u}, ζ = Order.succ ξ
    · obtain ⟨ξ, rfl⟩ := hSucc
      exact lStageInjStep_stage_succ hμOrd hWμ hφInj hγInj hδInj hζθ hDomRank
        (ih ξ (Order.lt_succ ξ) (le_of_lt (lt_of_lt_of_le (Order.lt_succ ξ) hζθ)))
    · exact lStageInjStep_stage_limit hφInj hιInj h0 (fun ξ h => hSucc ⟨ξ, h⟩) hζθ hDomRank ih

/-- **Cardinality of constructible levels inside `M`**: if `SatisfiesAxLProp M`, `μ ∈ M` is an
infinite cardinal, and `δ ∈ M` is an ordinal injecting into `μ` in `M`, then `lStage δ.rank`
injects into `μ` inside `M`. -/
theorem hasInjectionIn_lStage_card (hAx : SatisfiesAxLProp M) {μ δ : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hδM : δ ∈ M) (hδOrd : ZFSet.IsOrdinal δ) (hδμ : HasInjectionIn M δ μ) :
    HasInjectionIn M (lStage δ.rank) μ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFμM := finSeqs_mem_of_mem hμM
  obtain ⟨φ, hφM, hφInj⟩ := hasInjectionIn_card_prod_self hμM hμCard hWμ
  obtain ⟨γ, hγM, hγInj⟩ := isCountableIn_codedFormulas (M := M)
  obtain ⟨δCode, hδCodeM, hδCodeInj⟩ := hasInjectionIn_finSeqs_card hμM hμCard hWμ hFμM
  obtain ⟨ι, hιM, hιInj⟩ := hδμ
  let θ := δ.rank
  have hθEq : θ.toZFSet = δ := hδOrd.toZFSet_rank_eq
  have hθM : θ.toZFSet ∈ M := hθEq.symm ▸ hδM
  have hLM : lOrderSeq θ ∈ M := ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 θ hθM).1
  let γOrd := max Ordinal.omega0.{u} θ
  have hγOrdM : γOrd.toZFSet ∈ M := by
    dsimp only [γOrd]
    rcases le_total Ordinal.omega0.{u} θ with h | h
    · rw [max_eq_right h]; exact hθM
    · rw [max_eq_left h, omega0_toZFSet_eq_omega]; exact hW
  have hAddM : ∀ k : ℕ, (ordAddNat γOrd k).toZFSet ∈ M := fun k => by
    induction k with
    | zero => exact hγOrdM
    | succ k ih =>
      rw [ordAddNat, toZFSet_succ]
      exact TransitiveModel.insert_mem ih ih
  have hBM : lStage (ordAddNat γOrd 7) ∈ M :=
    ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 (ordAddNat γOrd 7) (hAddM 7)).2.1
  have hDomL : dom (lOrderSeq θ) = insert θ.toZFSet θ.toZFSet := by
    ext x; rw [mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨q, hxq⟩
      obtain ⟨ζ, hζ, hp⟩ := mem_lOrderSeq.mp hxq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
      rcases lt_or_eq_of_le hζ with hlt | rfl
      · exact Or.inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
      · exact Or.inl rfl
    · rintro (rfl | hx)
      · exact ⟨_, (pair_mem_lOrderSeq le_rfl).mpr rfl⟩
      · have hxOrd := (ZFSet.isOrdinal_toZFSet θ).mem hx
        have hlt : x.rank < θ := by
          rw [← Ordinal.toZFSet_mem_toZFSet_iff, hxOrd.toZFSet_rank_eq]; exact hx
        rw [← hxOrd.toZFSet_rank_eq]
        exact ⟨_, (pair_mem_lOrderSeq (le_of_lt hlt)).mpr rfl⟩
  have hStageSuccM : lStage (dom (lOrderSeq θ)).rank ∈ M := by
    rw [hDomL, ← toZFSet_succ, toZFSet_rank_self]
    exact ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 (Order.succ θ)
      (toZFSet_succ θ ▸ TransitiveModel.insert_mem hθM hθM)).2.1
  have hDomProdM : ZFSet.prod (lStage (dom (lOrderSeq θ)).rank) μ ∈ M :=
    TransitiveModel.prod_mem hStageSuccM hμM
  let l := [lOrderSeq θ, lStage (ordAddNat γOrd 7), codedFormulas, ZFSet.omega, μ,
    finSeqs μ, φ, γ, δCode, ι]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_lStageInjStep hDomProdM l hl
  let G := lStageInjStep (lOrderSeq θ) (lStage (ordAddNat γOrd 7)) μ φ γ δCode ι
  refine ⟨wfRec G θ.toZFSet, wfRec_mem hGM hGDef hθM, ?_⟩
  exact lStageInjStep_stage hμCard.1 hWμ hφInj hγInj hδCodeInj (hθEq.symm ▸ hιInj) θ le_rfl

end TopologyByExample.Forcing
