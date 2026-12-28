/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.SkolemHull

/-!
# The size of a Skolem hull

In every transitive model of ZFC the Skolem hull of a set of size at most `μ`, for an infinite
cardinal `μ`, has size at most `μ`. In particular the hull of a countable set is countable.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `PureDelta0` predicate encoding that `v₀` is the code of a Skolem witness `(c, s)` for `x`
over `dom g` via `φ, γ, δ` (`0=v₀, 1=x, 2=g, 3=A, 4=R, 5=F, 6=S, 7=C, 8=w, 9=μ, 10=Fμ,
11=φ, 12=γ, 13=δ`). -/
private theorem pureDelta0_skolemWitnessCode :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 7, ∃ s ∈ ρ 5,
        (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ ρ 9, ZFSet.pair y u ∈ ρ 2) ∧
        (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) (ρ 1) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
        (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 1) ∈ ρ 4 →
          ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6) ∧
        ∃ kc ∈ ρ 9, ZFSet.pair c kc ∈ ρ 12 ∧ ∃ t ∈ ρ 10,
          (∃ k ∈ ρ 8, ZFSet.IsFunc k (ρ 3) s ∧ ZFSet.IsFunc k (ρ 9) t ∧
            ∀ j ∈ k, ∀ y ∈ ρ 3, ZFSet.pair j y ∈ s →
              ∃ u ∈ ρ 9, ZFSet.pair y u ∈ ρ 2 ∧ ZFSet.pair j u ∈ t) ∧
          ∃ kt ∈ ρ 9, ZFSet.pair t kt ∈ ρ 13 ∧ ZFSet.pair (ZFSet.pair kc kt) (ρ 0) ∈ ρ 11) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hRange := PureDelta0.ball 0 (PureDelta0.bex_pair 0
    (PureDelta0.bex 14 (PureDelta0.pair_mem 1 0 8)))
  have hEx := PureDelta0.bex 7 ((pureDelta0_isConsFinSeq 11 6 4 1 0).and
    (PureDelta0.pair_mem 2 0 9))
  have hMin := PureDelta0.ball 5 ((PureDelta0.pair_mem 0 4 7).imp
    (PureDelta0.ball 8 ((pureDelta0_isConsFinSeq 12 7 1 2 0).imp
      (PureDelta0.pair_mem 3 0 10).not)))
  have hMap := PureDelta0.bex 12 ((PureDelta0.isFunc 0 8 3).and ((PureDelta0.isFunc 0 14 1).and
    (PureDelta0.ball 0 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 16 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.pair_mem 2 0 4))))))))
  have hCode := PureDelta0.bex 11 ((PureDelta0.pair_mem 2 0 15).and
    (PureDelta0.bex 13 (hMap.and
      (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 18).and (hPairφ 2 0 5 16))))))
  exact PureDelta0.bex 7 (PureDelta0.bex 6 (hRange.and (hEx.and (hMin.and hCode))))

/-- Step predicate for the canonical `ω`-recursion producing injections `e_n : H_n ↪ μ`. -/
private theorem pureDelta0_skolemInjStep :
    -- `0=p, 1=n, 2=r, 3=A, 4=R, 5=F, 6=S, 7=C, 8=w, 9=μ, 10=Fμ, 11=φ, 12=γ, 13=δ, 14=e₀`
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ x v, ρ 0 = ZFSet.pair x v ∧ x ∈ ρ 3 ∧ v ∈ ρ 9 ∧
        ((ρ 1 = ∅ ∧ ZFSet.pair x v ∈ ρ 14) ∨
         (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ g ∈ ran (ρ 2), ZFSet.pair m g ∈ ρ 2 ∧
            ((∃ u ∈ ρ 9, ZFSet.pair x u ∈ g ∧ ZFSet.pair (ZFSet.pair ∅ u) v ∈ ρ 11) ∨
             ((∀ u ∈ ρ 9, ZFSet.pair x u ∉ g) ∧
              ∃ v₀ ∈ ρ 9, ZFSet.pair (ZFSet.pair (zfNat 1) v₀) v ∈ ρ 11 ∧
                (∃ c ∈ ρ 7, ∃ s ∈ ρ 5,
                  (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ ρ 9, ZFSet.pair y u ∈ g) ∧
        (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
        (∀ x' ∈ ρ 3, ZFSet.pair x' x ∈ ρ 4 →
          ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6) ∧
        ∃ kc ∈ ρ 9, ZFSet.pair c kc ∈ ρ 12 ∧ ∃ t ∈ ρ 10,
          (∃ k ∈ ρ 8, ZFSet.IsFunc k (ρ 3) s ∧ ZFSet.IsFunc k (ρ 9) t ∧
            ∀ j ∈ k, ∀ y ∈ ρ 3, ZFSet.pair j y ∈ s →
              ∃ u ∈ ρ 9, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
          ∃ kt ∈ ρ 9, ZFSet.pair t kt ∈ ρ 13 ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ ρ 11) ∧
      ∀ v₁ ∈ v₀, ¬ (∃ c ∈ ρ 7, ∃ s ∈ ρ 5,
        (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ ρ 9, ZFSet.pair y u ∈ g) ∧
        (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
        (∀ x' ∈ ρ 3, ZFSet.pair x' x ∈ ρ 4 →
          ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6) ∧
        ∃ kc ∈ ρ 9, ZFSet.pair c kc ∈ ρ 12 ∧ ∃ t ∈ ρ 10,
          (∃ k ∈ ρ 8, ZFSet.IsFunc k (ρ 3) s ∧ ZFSet.IsFunc k (ρ 9) t ∧
            ∀ j ∈ k, ∀ y ∈ ρ 3, ZFSet.pair j y ∈ s →
              ∃ u ∈ ρ 9, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
          ∃ kt ∈ ρ 9, ZFSet.pair t kt ∈ ρ 13 ∧ ZFSet.pair (ZFSet.pair kc kt) v₁ ∈ ρ 11)))))) := by
  have hPair0 (u v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair ∅ (ρ u)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi
      ((PureDelta0.bex_pair 1 ((PureDelta0.isEmpty 1).and (PureDelta0.eq 0 (u + 4)))).and
        (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
          ⟨fun ⟨q, w, hqw, ⟨a, b, hq, ha, hb⟩, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hq ha hb hw
            rw [hq, ha, hb, hw] at hqw; exact hqw,
           fun h => ⟨ZFSet.pair ∅ (ρ u), ρ v, h, ⟨∅, ρ u, rfl, rfl, rfl⟩, rfl⟩⟩
  have hPair1 (v0 v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (zfNat 1) (ρ v0)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi
      ((PureDelta0.bex_pair 1
        ((PureDelta0.bex 1 ((PureDelta0.isEmpty 0).and (PureDelta0.isSucc 0 2))).and
          (PureDelta0.eq 0 (v0 + 4)))).and (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, ⟨a, b, hq, ⟨z, _, hz, ha⟩, hb⟩, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hz ha hb hw
          rw [hq, ha, hz, hb, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (zfNat 1) (ρ v0), ρ v, h,
           ⟨zfNat 1, ρ v0, rfl, ⟨∅, ZFSet.mem_insert _ _, rfl, rfl⟩, rfl⟩, rfl⟩⟩
  -- Inside `bex_pair 0` (+2), `bex 3` (+1), `bex_ran 5` (+1), `bex 13` (`v₀ ∈ μ`, +1):
  -- `0=v₀, 1=g, 2=m, 3=v, 4=x, 5=p, 6=n, 7=r, 8=A, 9=R, 10=F, 11=S, 12=C, 13=w, 14=μ, ...`
  let sh0 : ℕ → ℕ
    | 0 => 0 | 1 => 4 | 2 => 1 | 3 => 8 | 4 => 9 | 5 => 10 | 6 => 11
    | 7 => 12 | 8 => 13 | 9 => 14 | 10 => 15 | 11 => 16 | 12 => 17 | _ => 18
  let sh1 : ℕ → ℕ
    | 0 => 0 | 1 => 5 | 2 => 2 | 3 => 9 | 4 => 10 | 5 => 11 | 6 => 12
    | 7 => 13 | 8 => 14 | 9 => 15 | 10 => 16 | 11 => 17 | 12 => 18 | _ => 19
  have hOld := PureDelta0.bex 13 ((PureDelta0.pair_mem 4 0 1).and (hPair0 0 3 16))
  have hNew := (PureDelta0.ball 13 (PureDelta0.pair_mem 4 0 1).not).and
    (PureDelta0.bex 13 ((hPair1 0 3 16).and
      ((pureDelta0_skolemWitnessCode.reindex sh0).and
        (PureDelta0.ball 0 (pureDelta0_skolemWitnessCode.reindex sh1).not))))
  exact PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and ((PureDelta0.mem 0 11).and
    (((PureDelta0.isEmpty 3).and (PureDelta0.pair_mem 1 0 16)).or
      (PureDelta0.bex 3 ((PureDelta0.isSucc 0 4).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (hOld.or hNew))))))))

/-- Helper: given an injection `e : Y ↪ μ` and `φ, γ, δ`, the canonical witness-code predicate
`SkolemWitnessCode` yields a unique `R`-least witness `x` per code `v₀`. -/
private theorem skolemWitnessCode_inj {A R μ φ γ δ g : ZFSet.{u}}
    (hWO : IsStrictWellOrder A R)
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δ)
    (hgInj : IsInjection (dom g) μ g)
    {x₁ x₂ v₀ : ZFSet.{u}} (hx₁A : x₁ ∈ A) (hx₂A : x₂ ∈ A)
    (h1 : ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ μ, ZFSet.pair y u ∈ g) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x₁ s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x₁ ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ satRel A) ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ y ∈ A, ZFSet.pair j y ∈ s →
            ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δ ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ)
    (h2 : ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ μ, ZFSet.pair y u ∈ g) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x₂ s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x₂ ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ satRel A) ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ y ∈ A, ZFSet.pair j y ∈ s →
            ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δ ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ) :
    x₁ = x₂ := by
  obtain ⟨c₁, hc₁, s₁, _, hR1, ⟨s₁', hs₁'F, hcs1, hsat1⟩, hMin1,
    kc₁, hkc₁, hc1k, t₁, ht₁, ⟨k₁, _, hs1F, ht1F, hmap1⟩, kt₁, hkt₁, ht1k, hφ1⟩ := h1
  obtain ⟨c₂, hc₂, s₂, _, hR2, ⟨s₂', hs₂'F, hcs2, hsat2⟩, hMin2,
    kc₂, hkc₂, hc2k, t₂, ht₂, ⟨k₂, _, hs2F, ht2F, hmap2⟩, kt₂, hkt₂, ht2k, hφ2⟩ := h2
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
        (∀ j ∈ k₁, ∀ y ∈ A, ZFSet.pair j y ∈ sA →
          ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t₁) →
        (∀ j ∈ k₁, ∀ y ∈ A, ZFSet.pair j y ∈ sB →
          ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t₁) →
        ∀ q ∈ sA, q ∈ sB := by
      intro sA sB hFA hFB hmA hmB q hq
      obtain ⟨j, hj, y₁, hy₁A, rfl⟩ := ZFSet.mem_prod.mp (hFA.1 hq)
      obtain ⟨u₁, hu₁μ, hy₁u₁, hju₁⟩ := hmA j hj y₁ hy₁A hq
      obtain ⟨y₂, hjy₂, _⟩ := hFB.2 j hj
      have hy₂A : y₂ ∈ A := (ZFSet.pair_mem_prod.mp (hFB.1 hjy₂)).2
      obtain ⟨u₂, hu₂μ, hy₂u₂, hju₂⟩ := hmB j hj y₂ hy₂A hjy₂
      have hueq : u₁ = u₂ := (isFunction_of_isFunc ht1F).2 j u₁ u₂ hju₁ hju₂
      subst hueq
      have hyeq : y₁ = y₂ := hgInj.2 y₁ (mem_dom.mpr ⟨u₁, hy₁u₁⟩) y₂ (mem_dom.mpr ⟨u₁, hy₂u₂⟩)
        u₁ hu₁μ hy₁u₁ hy₂u₂
      exact hyeq ▸ hjy₂
    exact ⟨hdir s₁ s₂ hs1F hs2F hmap1 hmap2 p, hdir s₂ s₁ hs2F hs1F hmap2 hmap1 p⟩
  subst hseq
  rcases hWO.2.2.2.1 x₁ hx₁A x₂ hx₂A with hlt | heq | hgt
  · exact (hMin2 x₁ hx₁A hlt s₁' hs₁'F hcs1 hsat1).elim
  · exact heq
  · exact (hMin1 x₂ hx₂A hgt s₂' hs₂'F hcs2 hsat2).elim

/-- `PureDelta0` predicate for combining the stage injections `e_n : H_n ↪ μ` into `H ↪ μ`. -/
private theorem pureDelta0_skolemInjFull :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=w, 2=seq, 3=μ, 4=φ`
      ∃ x v, ρ 0 = ZFSet.pair x v ∧
        ∃ n ∈ ρ 1, ∃ g ∈ ran (ρ 2), ZFSet.pair n g ∈ ρ 2 ∧
        ∃ u ∈ ρ 3, ZFSet.pair x u ∈ g ∧ ZFSet.pair (ZFSet.pair n u) v ∈ ρ 4 ∧
        ∀ n' ∈ n, ∀ g' ∈ ran (ρ 2), ZFSet.pair n' g' ∈ ρ 2 →
          ∀ u' ∈ ρ 3, ZFSet.pair x u' ∉ g') := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  exact PureDelta0.bex_pair 0 (PureDelta0.bex 3 (PureDelta0.bex_ran 5
    ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.bex 7
      ((PureDelta0.pair_mem 4 0 1).and ((hPairφ 2 0 3 9).and
        (PureDelta0.ball 2 (PureDelta0.ball_ran 8
          ((PureDelta0.pair_mem 1 0 9).imp
            (PureDelta0.ball 10 (PureDelta0.pair_mem 7 0 1).not))))))))))

/-- Step function for the canonical `ω`-recursion producing injections `e_n : H_n ↪ μ`. -/
private def skolemInjRecStep (A R μ φ γ δ e₀ : ZFSet.{u}) (n r : ZFSet.{u}) : ZFSet.{u} :=
  let WPred (g x v₀ : ZFSet.{u}) : Prop :=
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ μ, ZFSet.pair y u ∈ g) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ satRel A) ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ y ∈ A, ZFSet.pair j y ∈ s →
            ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δ ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ
  ZFSet.sep (fun p => ∃ x v, p = ZFSet.pair x v ∧ x ∈ A ∧ v ∈ μ ∧
    ((n = ∅ ∧ ZFSet.pair x v ∈ e₀) ∨
     (∃ m ∈ n, n = insert m m ∧ ∃ g ∈ ran r, ZFSet.pair m g ∈ r ∧
        ((∃ u ∈ μ, ZFSet.pair x u ∈ g ∧ ZFSet.pair (ZFSet.pair ∅ u) v ∈ φ) ∨
         ((∀ u ∈ μ, ZFSet.pair x u ∉ g) ∧
          ∃ v₀ ∈ μ, ZFSet.pair (ZFSet.pair (zfNat 1) v₀) v ∈ φ ∧
            WPred g x v₀ ∧ ∀ v₁ ∈ v₀, ¬ WPred g x v₁))))) (ZFSet.prod A μ)

/-- Inductive stage invariant for `skolemInjRecStep`: stage `n` is an injection `H_n ↪ μ`. -/
private theorem skolemInjRecStep_stage {A R X μ φ γ δ e₀ : ZFSet.{u}}
    (hXA : X ⊆ A) (hWO : IsStrictWellOrder A R) (hμOrd : ZFSet.IsOrdinal μ)
    (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δ)
    (he₀Inj : IsInjection X μ e₀) (n : ℕ) :
    IsInjection (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)) μ
      (wfRec (skolemInjRecStep A R μ φ γ δ e₀) (zfNat.{u} n)) := by
  let G := skolemInjRecStep A R μ φ γ δ e₀
  let WPred (g x v₀ : ZFSet.{u}) : Prop :=
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ μ, ZFSet.pair y u ∈ g) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ satRel A) ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ y ∈ A, ZFSet.pair j y ∈ s →
            ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δ ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ
  have h0μ : (∅ : ZFSet.{u}) ∈ μ := hWμ (zfNat_mem_omega 0)
  have h1μ : zfNat.{u} 1 ∈ μ := hWμ (zfNat_mem_omega 1)
  have hPairφIff : ∀ a ∈ μ, ∀ b ∈ μ, ∀ v ∈ μ,
      ZFSet.pair (ZFSet.pair a b) v ∈ φ ↔ v = apply φ (ZFSet.pair a b) := fun a ha b hb _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφInj.1)
      ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)⟩
  induction n with
  | zero =>
    rw [skolemRecStep_wfRec_zero hXA]
    have hG0 : wfRec G (zfNat.{u} 0) = e₀ := by
      rw [wfRec_eq]; ext p
      simp only [G, skolemInjRecStep, ZFSet.mem_sep, zfNat]
      constructor
      · rintro ⟨_, x, v, rfl, _, _, ⟨_, hxv⟩ | ⟨m, hm, _⟩⟩
        · exact hxv
        · exact (ZFSet.notMem_empty _ hm).elim
      · intro hp
        obtain ⟨x, hxX, v, hvμ, rfl⟩ := ZFSet.mem_prod.mp (he₀Inj.1.1 hp)
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hXA hxX, hvμ⟩, x, v, rfl, hXA hxX, hvμ,
          Or.inl ⟨trivial, hp⟩⟩
    rw [hG0]; exact he₀Inj
  | succ n ih =>
    let Hn := wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)
    let g := wfRec G (zfNat.{u} n)
    have hdomg : dom g = Hn := dom_eq_of_isFunc ih.1
    have hHnA : Hn ⊆ A := fun x hx => skolemHull_subset_ambient (skolemHull_mem_iff.mpr ⟨n, hx⟩)
    have hStepIff : ∀ x v, ZFSet.pair x v ∈ wfRec G (zfNat.{u} (n + 1)) ↔
        x ∈ A ∧ v ∈ μ ∧
        ((∃ u ∈ μ, ZFSet.pair x u ∈ g ∧ v = apply φ (ZFSet.pair ∅ u)) ∨
         ((∀ u ∈ μ, ZFSet.pair x u ∉ g) ∧
          ∃ v₀ ∈ μ, v = apply φ (ZFSet.pair (zfNat 1) v₀) ∧
            WPred g x v₀ ∧ ∀ v₁ ∈ v₀, ¬ WPred g x v₁)) := by
      intro x v; rw [wfRec_eq]; simp only [G, skolemInjRecStep, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, x₁, v₁, hp, hxA, hvμ, ⟨h0, _⟩ | ⟨m, hmn, hmeq, g', _, hmg', hOr⟩⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert (zfNat n) (zfNat n))).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hmn (zfNat_mem_omega (n + 1)))
          have hkn : k = n := Nat.succ.inj (zfNat_injective hmeq.symm); subst hkn
          obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hmg'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
          refine ⟨hxA, hvμ, ?_⟩
          rcases hOr with ⟨u, huμ, hxu, hφv⟩ | ⟨hNot, v₀, hv₀μ, hφv, hW0, hMin⟩
          · exact Or.inl ⟨u, huμ, hxu, (hPairφIff ∅ h0μ u huμ v hvμ).mp hφv⟩
          · exact Or.inr ⟨hNot, v₀, hv₀μ, (hPairφIff _ h1μ v₀ hv₀μ v hvμ).mp hφv, hW0, hMin⟩
      · rintro ⟨hxA, hvμ, hOr⟩
        refine ⟨ZFSet.pair_mem_prod.mpr ⟨hxA, hvμ⟩, x, v, rfl, hxA, hvμ,
          Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, g,
            mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
            mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩, ?_⟩⟩
        rcases hOr with ⟨u, huμ, hxu, rfl⟩ | ⟨hNot, v₀, hv₀μ, rfl, hW0, hMin⟩
        · exact Or.inl ⟨u, huμ, hxu, (hPairφIff ∅ h0μ u huμ _ hvμ).mpr rfl⟩
        · exact Or.inr ⟨hNot, v₀, hv₀μ, (hPairφIff _ h1μ v₀ hv₀μ _ hvμ).mpr rfl, hW0, hMin⟩
    rw [skolemRecStep_wfRec_succ]
    refine ⟨⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ v _ h1 h2 => ?_⟩
    · rw [wfRec_eq] at hp
      have hp' := hp; rw [skolemInjRecStep] at hp'
      obtain ⟨_, x, v, rfl, hxA, hvμ, _⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨_, _, hOr⟩ := (hStepIff x v).mp (by rw [wfRec_eq]; exact hp)
      refine ZFSet.pair_mem_prod.mpr ⟨?_, hvμ⟩
      rw [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
      rcases hOr with ⟨u, _, hxu, _⟩ | ⟨_, v₀, _, _, ⟨c, hcC, s, hsF, hR, hEx, hMin, _⟩, _⟩
      · exact Or.inl (ZFSet.pair_mem_prod.mp (ih.1.1 hxu)).1
      · refine Or.inr ⟨hxA, c, hcC, s, hsF, fun q hq => ?_, hEx, hMin⟩
        obtain ⟨j, y, hqEq, u, _, hyu⟩ := hR q hq
        exact ⟨j, y, hqEq, (ZFSet.pair_mem_prod.mp (ih.1.1 hyu)).1⟩
    · by_cases hxHn : x ∈ Hn
      · obtain ⟨u, hxu, huU⟩ := ih.1.2 x hxHn
        have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ih.1.1 hxu)).2
        have hvμ := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨h0μ, huμ⟩)
        refine ⟨apply φ (ZFSet.pair ∅ u),
          (hStepIff x _).mpr ⟨hHnA hxHn, hvμ, Or.inl ⟨u, huμ, hxu, rfl⟩⟩, fun v' hv' => ?_⟩
        obtain ⟨_, _, ⟨u', _, hxu', rfl⟩ | ⟨hNot, _⟩⟩ := (hStepIff x v').mp hv'
        · rw [huU u' hxu']
        · exact (hNot u huμ hxu).elim
      · rw [skolemStep, ZFSet.mem_union, ZFSet.mem_sep] at hx
        rcases hx with hx' | ⟨hxA, c, hcC, s, hsF, hRange, hEx, hMin⟩
        · exact (hxHn hx').elim
        · obtain ⟨k, hkW, hsFunc⟩ := mem_finSeqs.mp hsF
          let t := ZFSet.sep (fun q => ∃ j u, q = ZFSet.pair j u ∧
              ∃ y ∈ A, ZFSet.pair j y ∈ s ∧ ZFSet.pair y u ∈ g) (ZFSet.prod k μ)
          have htFunc : ZFSet.IsFunc k μ t := by
            refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun j hj => ?_⟩
            obtain ⟨y, hjy, hyU⟩ := hsFunc.2 j hj
            obtain ⟨_, _, hp', hyHn⟩ := hRange _ hjy; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
            obtain ⟨u, hyu, huU⟩ := ih.1.2 y hyHn
            have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ih.1.1 hyu)).2
            refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, huμ⟩,
              j, u, rfl, y, hHnA hyHn, hjy, hyu⟩, fun u' hu' => ?_⟩
            obtain ⟨_, _, _, hp, y', _, hjy', hy'u'⟩ := ZFSet.mem_sep.mp hu'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            rw [hyU y' hjy'] at hy'u'; exact huU u' hy'u'
          obtain ⟨kc, hckc, _⟩ := hγInj.1.2 c hcC
          have hkcμ : kc ∈ μ := hWμ (ZFSet.pair_mem_prod.mp (hγInj.1.1 hckc)).2
          have htFin : t ∈ finSeqs μ := mem_finSeqs.mpr ⟨k, hkW, htFunc⟩
          obtain ⟨kt, htkt, _⟩ := hδInj.1.2 t htFin
          have hktμ : kt ∈ μ := (ZFSet.pair_mem_prod.mp (hδInj.1.1 htkt)).2
          have hv₀Mem := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hkcμ, hktμ⟩)
          have hWex : { v₀ | v₀ ∈ μ ∧ WPred g x v₀ }.Nonempty := by
            refine ⟨apply φ (ZFSet.pair kc kt), hv₀Mem, c, hcC, s, hsF, fun q hq => ?_,
              hEx, hMin, kc, hkcμ, hckc, t, htFin,
              ⟨k, hkW, hsFunc, htFunc, fun j hj y hyA hjy => ?_⟩, kt, hktμ, htkt,
              pair_apply_mem (isFunction_of_isFunc hφInj.1)
                ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hkcμ, hktμ⟩)⟩
            · obtain ⟨j, y, hqEq, hyHn⟩ := hRange q hq
              obtain ⟨u, hyu, _⟩ := ih.1.2 y hyHn
              exact ⟨j, y, hqEq, u, (ZFSet.pair_mem_prod.mp (ih.1.1 hyu)).2, hyu⟩
            · obtain ⟨_, _, hp', hyHn⟩ := hRange _ hjy; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
              obtain ⟨u, hyu, _⟩ := ih.1.2 y hyHn
              have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ih.1.1 hyu)).2
              exact ⟨u, huμ, hyu, ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨hj, huμ⟩, j, u, rfl, y, hyA, hjy, hyu⟩⟩
          let v₀ := ZFSet.mem_wf.min _ hWex
          obtain ⟨hv₀μ, hWv₀⟩ := ZFSet.mem_wf.min_mem _ hWex
          have hMinv₀ : ∀ v₁ ∈ v₀, ¬ WPred g x v₁ := fun v₁ hv₁ hW1 =>
            ZFSet.mem_wf.not_lt_min { v₀ | v₀ ∈ μ ∧ WPred g x v₀ }
              ⟨hμOrd.isTransitive _ hv₀μ hv₁, hW1⟩ hv₁
          have hNotg : ∀ u ∈ μ, ZFSet.pair x u ∉ g :=
            fun u _ hxu => hxHn (ZFSet.pair_mem_prod.mp (ih.1.1 hxu)).1
          have hvμ := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀μ⟩)
          refine ⟨apply φ (ZFSet.pair (zfNat 1) v₀),
            (hStepIff x _).mpr ⟨hxA, hvμ, Or.inr ⟨hNotg, v₀, hv₀μ, rfl, hWv₀, hMinv₀⟩⟩,
            fun v' hv' => ?_⟩
          obtain ⟨_, _, ⟨u, huμ, hxu, _⟩ | ⟨_, v₀', hv₀'μ, rfl, hWv₀', hMinv₀'⟩⟩ :=
            (hStepIff x v').mp hv'
          · exact (hNotg u huμ hxu).elim
          · have hv0eq : v₀' = v₀ := by
              rcases ZFSet.IsOrdinal.mem_trichotomous (hμOrd.mem hv₀'μ) (hμOrd.mem hv₀μ) with
                hlt | heq | hgt
              · exact (hMinv₀ v₀' hlt hWv₀').elim
              · exact heq
              · exact (hMinv₀' v₀ hgt hWv₀).elim
            rw [hv0eq]
    · obtain ⟨hx₁A, _, hOr1⟩ := (hStepIff x₁ v).mp h1
      obtain ⟨hx₂A, _, hOr2⟩ := (hStepIff x₂ v).mp h2
      rcases hOr1 with ⟨u₁, hu₁μ, hx₁u₁, hveq1⟩ | ⟨_, v₀₁, hv₀₁μ, hveq1, hW1, _⟩ <;>
      rcases hOr2 with ⟨u₂, hu₂μ, hx₂u₂, hveq2⟩ | ⟨_, v₀₂, hv₀₂μ, hveq2, hW2, _⟩
      · have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h0μ, hu₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨h0μ, hu₂μ⟩) (hveq1.symm.trans hveq2)
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ih.2 x₁ (ZFSet.pair_mem_prod.mp (ih.1.1 hx₁u₁)).1
          x₂ (ZFSet.pair_mem_prod.mp (ih.1.1 hx₂u₂)).1 u₁ hu₁μ hx₁u₁ hx₂u₂
      · have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h0μ, hu₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀₂μ⟩) (hveq1.symm.trans hveq2)
        have h01 : (∅ : ZFSet.{u}) = insert ∅ ∅ := (ZFSet.pair_inj.mp hp).1
        have hmem : (∅ : ZFSet.{u}) ∈ insert ∅ ∅ := ZFSet.mem_insert ∅ ∅
        rw [← h01] at hmem; exact (ZFSet.notMem_empty ∅ hmem).elim
      · have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨h0μ, hu₂μ⟩) (hveq1.symm.trans hveq2)
        have h01 : (∅ : ZFSet.{u}) = insert ∅ ∅ := (ZFSet.pair_inj.mp hp).1.symm
        have hmem : (∅ : ZFSet.{u}) ∈ insert ∅ ∅ := ZFSet.mem_insert ∅ ∅
        rw [← h01] at hmem; exact (ZFSet.notMem_empty ∅ hmem).elim
      · have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀₂μ⟩) (hveq1.symm.trans hveq2)
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact skolemWitnessCode_inj hWO hφInj hγInj hδInj (hdomg.symm ▸ ih)
          hx₁A hx₂A hW1 hW2

/-- **Cardinality of `skolemHull` inside `M`**: if `X ⊆ A` injects into an infinite cardinal `μ`
inside `M` and `(A, R)` is strictly well-ordered, then `skolemHull A R X` also injects into `μ`
inside `M`. -/
theorem hasInjectionIn_skolemHull {A R X μ : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hXM : X ∈ M) (hXA : X ⊆ A) (hWO : IsStrictWellOrder A R)
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hXμ : HasInjectionIn M X μ) :
    HasInjectionIn M (skolemHull A R X) μ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM := finSeqs_mem_of_mem hAM
  have hSM := satRel_mem hAM
  have hFμM := finSeqs_mem_of_mem hμM
  obtain ⟨φ, hφM, hφInj⟩ := hasInjectionIn_card_prod_self hμM hμCard hWμ
  obtain ⟨γ, hγM, hγInj⟩ := isCountableIn_codedFormulas (M := M)
  obtain ⟨δ, hδM, hδInj⟩ := hasInjectionIn_finSeqs_card hμM hμCard hWμ hFμM
  obtain ⟨e₀, he₀M, he₀Inj⟩ := hXμ
  have hAμM : ZFSet.prod A μ ∈ M := TransitiveModel.prod_mem hAM hμM
  let l := [A, R, finSeqs A, satRel A, codedFormulas, ZFSet.omega, μ, finSeqs μ, φ, γ, δ, e₀]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_skolemInjStep hAμM l hl
  let G := skolemInjRecStep A R μ φ γ δ e₀
  let seq := wfRecGraph G ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hStage : ∀ n : ℕ,
      IsInjection (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)) μ
        (wfRec G (zfNat.{u} n)) :=
    skolemInjRecStep_stage hXA hWO hμCard.1 hWμ hφInj hγInj hδInj he₀Inj
  let H := skolemHull A R X
  have hHM : H ∈ M := skolemHull_mem hAM hRM hXM
  let full := ZFSet.sep (fun p => ∃ x v, p = ZFSet.pair x v ∧
      ∃ n ∈ ZFSet.omega.{u}, ∃ g ∈ ran seq, ZFSet.pair n g ∈ seq ∧
      ∃ u ∈ μ, ZFSet.pair x u ∈ g ∧ ZFSet.pair (ZFSet.pair n u) v ∈ φ ∧
      ∀ n' ∈ n, ∀ g' ∈ ran seq, ZFSet.pair n' g' ∈ seq → ∀ u' ∈ μ, ZFSet.pair x u' ∉ g')
    (ZFSet.prod H μ)
  have hFullM : full ∈ M := by
    have hD1 := pureDelta0_skolemInjFull.toDefinable1 (M := M) [ZFSet.omega, seq, μ, φ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hHM hμM)
  refine ⟨full, hFullM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun x hxH => ?_⟩,
    fun x₁ _ x₂ _ v _ h1 h2 => ?_⟩
  · have hne : { n : ℕ |
        x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) }.Nonempty :=
      skolemHull_mem_iff.mp hxH
    classical
    let m := Nat.find hne
    have hmMem : x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} m) :=
      Nat.find_spec hne
    obtain ⟨u, hxu, huU⟩ := (hStage m).1.2 x hmMem
    have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp ((hStage m).1.1 hxu)).2
    have hvμ := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hWμ (zfNat_mem_omega m), huμ⟩)
    refine ⟨apply φ (ZFSet.pair (zfNat m) u), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxH, hvμ⟩, x, _, rfl, zfNat m, zfNat_mem_omega m,
        wfRec G (zfNat m),
        mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩, u, huμ, hxu,
        pair_apply_mem (isFunction_of_isFunc hφInj.1) ((dom_eq_of_isFunc hφInj.1).symm ▸
          ZFSet.pair_mem_prod.mpr ⟨hWμ (zfNat_mem_omega m), huμ⟩),
        fun n' hn' g' _ hn'g' u' _ hxu' => ?_⟩, fun v' hv' => ?_⟩
    · obtain ⟨m', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hn' (zfNat_mem_omega m))
      obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hn'g'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
      exact Nat.find_min hne (zfNat_mem_iff.mp hn')
        (ZFSet.pair_mem_prod.mp ((hStage m').1.1 hxu')).1
    · obtain ⟨_, _, _, hp, n', hn'W, g', _, hn'g', u', _, hxu', hφv', hMin'⟩ :=
        ZFSet.mem_sep.mp hv'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hn'g'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hn'W
      have hm'm : m' = m := by
        rcases lt_trichotomy m' m with hlt | heq | hgt
        · exact (Nat.find_min hne hlt (ZFSet.pair_mem_prod.mp ((hStage m').1.1 hxu')).1).elim
        · exact heq
        · exact (hMin' (zfNat m) (zfNat_mem_iff.mpr hgt) (wfRec G (zfNat m))
            (mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩⟩)
            (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩) u huμ hxu).elim
      subst hm'm; rw [huU u' hxu'] at hφv'
      exact (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφv').symm
  · obtain ⟨_, _, _, hp1, n₁, hn₁W, g₁, _, hn₁g₁, u₁, hu₁μ, hx₁u₁, hφ1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, n₂, hn₂W, g₂, _, hn₂g₂, u₂, hu₂μ, hx₂u₂, hφ2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hWμ hn₁W, hu₁μ⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hWμ hn₂W, hu₂μ⟩)
      ((apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ1).trans
        (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ2).symm)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, _, hgp1⟩ := mem_wfRecGraph.mp hn₁g₁; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp1
    obtain ⟨_, _, hgp2⟩ := mem_wfRecGraph.mp hn₂g₂; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁W
    exact (hStage m).2 x₁ (ZFSet.pair_mem_prod.mp ((hStage m).1.1 hx₁u₁)).1
      x₂ (ZFSet.pair_mem_prod.mp ((hStage m).1.1 hx₂u₂)).1 u₁ hu₁μ hx₁u₁ hx₂u₂

/-- If `X ⊆ A` is countable in `M`, then so is its Skolem hull. -/
theorem isCountableIn_skolemHull {A R X : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hXM : X ∈ M) (hXA : X ⊆ A)
    (hWO : IsStrictWellOrder A R) (hXCnt : IsCountableIn M X) :
    IsCountableIn M (skolemHull A R X) :=
  hasInjectionIn_skolemHull hAM hRM hXM hXA hWO TransitiveModel.omega_mem
    (isCardinalIn_alephNatIn 0) (fun _ h => h) hXCnt

end TopologyByExample.Forcing
