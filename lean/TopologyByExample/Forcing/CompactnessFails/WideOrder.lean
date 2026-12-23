/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Finite support iterations of large posets

The library has finite support iterations of preorders on `ω₁` of length `ω₂`. If the continuum is
larger than `ℵ₁`, then posets such as Hechler forcing have no copy on `ω₁`. Here the iterands are
preorders on an arbitrary set `W` of the model with `∅ ∈ W` as largest element, and the length is an
arbitrary ordinal `L`. The case `W = ω₁` and `L = ω₂` is that of
`TopologyByExample.Forcing.Iteration.FiniteSupport`, apart from the countable chain condition, which
is not part of the definition here.

* `Frame`: the set `W` and the length `L`.
* `Frame.names`: the nice names for relations on `W`.
* `Frame.poset`: the stages of the iteration given by a sequence of names.
* `Frame.iter_generic_extend`: generic filters can be extended to later stages.

The definitions and proofs are adapted from `TopologyByExample.Forcing.Iteration.FiniteSupport`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `W` on which the iterands are defined, and the length `L` of an iteration. -/
structure Frame (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The set of the conditions of the iterands. -/
  W : ZFSet.{u}
  /-- The length of the iteration. -/
  L : ZFSet.{u}
  W_mem : W ∈ M
  L_mem : L ∈ M
  L_ord : ZFSet.IsOrdinal L
  zero : ∅ ∈ W

namespace Frame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : Frame M)

/-- The conditions of the stage `α`: finite partial functions from `α` to `W` in `M`. -/
def conds (α : ZFSet.{u}) : ZFSet.{u} := finPartialFunsIn M α I.W

theorem mem_conds {α p : ZFSet.{u}} (hαM : α ∈ M) :
    p ∈ I.conds α ↔
      p ∈ M ∧ p ⊆ ZFSet.prod α I.W ∧ IsFunction p ∧ IsFiniteIn M (dom p) :=
  mem_finPartialFunsIn hαM I.W_mem

theorem conds_mem {α : ZFSet.{u}} (hαM : α ∈ M) : I.conds α ∈ M :=
  finPartialFunsIn_mem hαM I.W_mem

theorem conds_mono {α β : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M) (hsub : α ⊆ β) :
    I.conds α ⊆ I.conds β := by
  intro p hp
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (I.mem_conds hαM).mp hp
  exact (I.mem_conds hβM).mpr ⟨hpM, fun z hz => by
    obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hsub hγ, hξ⟩, hpFn, hpFin⟩

theorem mem_conds_iff {α β p : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M)
    (hsub : α ⊆ β) :
    p ∈ I.conds α ↔ p ∈ I.conds β ∧ dom p ⊆ α := by
  constructor
  · intro hp
    refine ⟨I.conds_mono hαM hβM hsub hp, fun γ hγ => ?_⟩
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    exact (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hp).2.1 hγξ)).1
  · rintro ⟨hp, hdom⟩
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (I.mem_conds hβM).mp hp
    exact (I.mem_conds hαM).mpr ⟨hpM, fun z hz => by
      obtain ⟨γ, _, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hdom (mem_dom.mpr ⟨ξ, hz⟩), hξ⟩, hpFn, hpFin⟩

theorem empty_mem_conds {α : ZFSet.{u}} (hαM : α ∈ M) : (∅ : ZFSet.{u}) ∈ I.conds α := by
  rw [I.mem_conds hαM]
  refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
    ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
  have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
  rw [hdom0]; exact isFiniteIn_empty


/-- The nice names for binary relations on `W`. -/
def names : ZFSet.{u} :=
  funsIn M (ZFSet.prod I.W I.W) (cntSubsetsIn M (I.conds I.L))

theorem names_mem : I.names ∈ M :=
  funsIn_mem (prod_mem I.W_mem I.W_mem) (cntSubsetsIn_mem (I.conds_mem I.L_mem))

/-- The name `F` is forced to be a preorder on `W` with largest element `∅`. -/
def Good (α leα F : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ I.W, FSNameMem (I.conds α) leα F ∅ ξ ξ) ∧
  (∀ ξ ∈ I.W, FSNameMem (I.conds α) leα F ∅ ξ ∅) ∧
  (∀ p ∈ I.conds α, ∀ ξ ∈ I.W, ∀ η ∈ I.W, ∀ ζ ∈ I.W,
    FSNameMem (I.conds α) leα F p ξ η →
    FSNameMem (I.conds α) leα F p η ζ →
    FSNameMem (I.conds α) leα F p ξ ζ)

/-- Raw `PureDelta0` form of `Good`: env `0=α, 1=leα, 2=F, 3=W, 4=P₂, 6=∅`. -/
theorem pureDelta0_good :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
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
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1)))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let mRefl : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 0 | 5 => 0 | _ => 5
  let mTop : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 0 | 5 => 7 | _ => 5
  let mTr1 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 8
  let mTr2 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 1 | 5 => 0 | _ => 8
  let mTr3 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 8
  exact
    (PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mRefl)).and
    ((PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mTop)).and
     (PureDelta0.ball 4 ((hDomSub 0 1).imp (PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
       ((pureDelta0_fsNameMem.reindex mTr1).imp
        ((pureDelta0_fsNameMem.reindex mTr2).imp (pureDelta0_fsNameMem.reindex mTr3)))))))))

/-- Equivalence between the raw `PureDelta0` predicate and `FSStageGood` for `α ⊆ L` and
`F ∈ I.names`. -/
theorem good_iff_raw {α leα F : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ I.L)
    (hFN : F ∈ I.names) :
    I.Good α leα F ↔
      ((∀ ξ ∈ I.W, ∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q ∅ ∈ leα →
          ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ F ∧
              ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) ∧
       (∀ ξ ∈ I.W, ∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q ∅ ∈ leα →
          ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ∅) S ∈ F ∧
              ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) ∧
       (∀ p ∈ I.conds I.L, dom p ⊆ α →
          ∀ ξ ∈ I.W, ∀ η ∈ I.W, ∀ ζ ∈ I.W,
          (∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
                ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) →
          (∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair η ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) →
          (∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα))) := by
  have hω1M : I.W ∈ M := I.W_mem
  have hω2M : I.L ∈ M := I.L_mem
  have hDomIff : ∀ p, p ∈ I.conds α ↔ p ∈ I.conds I.L ∧ dom p ⊆ α :=
    fun p => I.mem_conds_iff hαM hω2M hαSub
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem (I.conds_mem hω2M))).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ I.W → η ∈ I.W →
      (FSNameMem (I.conds α) leα F p ξ η ↔
        ∀ q ∈ I.conds I.L, dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ I.conds I.L, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
              ∃ t ∈ S, t ∈ I.conds I.L ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  unfold Good
  refine (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMemIff ∅ ξ ξ hξ hξ)
    (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMemIff ∅ ξ ∅ hξ I.zero)
      (forall_congr' fun p => by
        rw [hDomIff, and_imp]
        exact imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ξ => imp_congr_right fun hξ =>
          forall_congr' fun η => imp_congr_right fun hη =>
          forall_congr' fun ζ => imp_congr_right fun hζ =>
          imp_congr (hMemIff p ξ η hξ hη)
            (imp_congr (hMemIff p η ζ hη hζ) (hMemIff p ξ ζ hξ hζ)))))


/-- Step function for defining `fsIterLe book α` by `wfRec` on `α ∈ insert L L`. -/
def step (book α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧ p ∈ I.conds α ∧ q ∈ I.conds α ∧
      dom q ⊆ dom p ∧ ∀ β ∈ dom q,
        I.Good β (apply r β) (apply book β) →
        FSNameMem (I.conds β) (apply r β) (apply book β)
          (restrict p β) (apply p β) (apply q β))
    (ZFSet.prod (I.conds I.L) (I.conds I.L))

/-- The preorder relation `≤_α` of stage `α ≤ L` of the finite-support iteration. -/
def le (book α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (I.step book) α

/-- Raw `PureDelta0` predicate for `fsIterStep` over `P₂ × P₂` with env
`0=pr, 1=α, 2=r, 3=ω₁, 4=P₂, 5=∅, 6=book, 7=∅`. -/
theorem pureDelta0_step :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ leβ ∈ ran (ρ 2), ZFSet.pair β leβ ∈ ρ 2 →
          ∀ Fβ ∈ ran (ρ 6), ZFSet.pair β Fβ ∈ ρ 6 →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 7)) S ∈ Fβ ∧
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
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ)))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let shGood' : ℕ → ℕ | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 9 | 4 => 10 | 5 => 11 | _ => 13
  let shMem' : ℕ → ℕ | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 12
  have hRestrP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 5 ∧ ∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 9, z = ZFSet.pair γ ξ) ∧
      (∀ z ∈ ρ 5, (∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 9, z = ZFSet.pair γ ξ) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
      (PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  exact PureDelta0.bex_pair 0 ((hDomSub 1 3).and ((hDomSub 0 3).and
    ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).and
     (PureDelta0.ball_dom 0 (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
       (PureDelta0.ball_ran 10 ((PureDelta0.pair_mem 2 0 11).imp
         (PureDelta0.ball 9 (hRestrP.imp ((pureDelta0_good.reindex shGood').imp
           (PureDelta0.ball 9 ((PureDelta0.pair_mem 4 0 6).imp
             (PureDelta0.ball 10 ((PureDelta0.pair_mem 5 0 6).imp
               (pureDelta0_fsNameMem.reindex shMem'))))))))))))))))

theorem restrict_mem_conds {α β p : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M)
    (_hβSub : β ⊆ α) (hp : p ∈ I.conds α) : restrict p β ∈ I.conds β := by
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (I.mem_conds hαM).mp hp
  have hrM : restrict p β ∈ M := restrict_mem hpM hβM
  refine (I.mem_conds hβM).mpr ⟨hrM, fun z hz => ?_, isFunction_restrict hpFn, ?_⟩
  · obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγβ, (ZFSet.pair_mem_prod.mp (hpSub hzp)).2⟩
  · exact isFiniteIn_of_subset (dom_mem hrM) (dom_mem hpM)
      (fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1) hpFin

theorem restrict_eq_self {α p : ZFSet.{u}} (hαM : α ∈ M) (hp : p ∈ I.conds α) :
    restrict p α = p := by
  have hpSub := ((I.mem_conds hαM).mp hp).2.1
  ext z; constructor
  · intro hz; exact (mem_restrict.mp hz).1
  · intro hz
    obtain ⟨γ, hγ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
    exact mem_restrict.mpr ⟨hz, γ, hγ, ξ, rfl⟩

theorem isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    IsFunction (wfRecGraph G x) :=
  ⟨fun _ hp => let ⟨y, _, hy⟩ := mem_wfRecGraph.mp hp; ⟨y, wfRec G y, hy⟩,
   fun _ _ _ h1 h2 => by
     obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
     obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
     exact congrArg (wfRec G) hEq⟩

/-- `wfRecGraph (I.step book) (insert L L) ∈ M` for `book` in `M`. -/
theorem le_graph_mem {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book) :
    wfRecGraph (I.step book) (insert I.L I.L) ∈ M := by
  have hω1M : I.W ∈ M := I.W_mem
  have hω2M : I.L ∈ M := I.L_mem
  have hω2Ord : ZFSet.IsOrdinal I.L := I.L_ord
  have hP2M := I.conds_mem hω2M
  have hCntFunsM := TransitiveModel.empty_mem M
  let l := [I.W, I.conds I.L, ∅, book, ∅]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact hω1M
    · exact hP2M
    · exact hCntFunsM
    · exact hBookM
    · exact TransitiveModel.empty_mem M
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_step
    (TransitiveModel.prod_mem hP2M hP2M) l hl
  let G_raw : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun x r =>
    ZFSet.sep (fun z =>
      let ρ := envCons z (envCons x (envCons r (envOfList l)))
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ leβ ∈ ran (ρ 2), ZFSet.pair β leβ ∈ ρ 2 →
          ∀ Fβ ∈ ran (ρ 6), ZFSet.pair β Fβ ∈ ρ 6 →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 7)) S ∈ Fβ ∧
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
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ)))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ)
      (ZFSet.prod (I.conds I.L) (I.conds I.L))
  have hGraphRawM : wfRecGraph G_raw (insert I.L I.L) ∈ M :=
    wfRecGraph_mem hGM hGDef (TransitiveModel.insert_mem hω2M hω2M)
  have hRecEq : ∀ α ∈ insert I.L I.L,
      wfRec (I.step book) α = wfRec G_raw α := by
    intro α hα
    refine ZFSet.mem_wf.induction
      (C := fun γ => γ ∈ insert I.L I.L →
        wfRec (I.step book) γ = wfRec G_raw γ)
      α (fun α ih hα => ?_) hα
    have hαSub : α ⊆ I.L := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
      · exact fun _ h => h
      · exact fun β hβ => hω2Ord.isTransitive _ hα2 hβ
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
      · exact hω2M
      · exact TransitiveModel.trans hω2M hα2
    rw [wfRec_eq, wfRec_eq]; dsimp only [step, G_raw]
    have hGraphEq : wfRecGraph (I.step book) α = wfRecGraph G_raw α := by
      ext pr; simp only [mem_wfRecGraph]
      exact exists_congr fun β => and_congr_right fun hβα => by
        rw [ih β hβα (ZFSet.mem_insert_of_mem _ (hαSub hβα))]
    rw [← hGraphEq]
    ext pr; simp only [ZFSet.mem_sep, envCons_zero, envCons_succ, envOfList, l,
      List.getD_cons_zero, List.getD_cons_succ]
    refine and_congr_right fun hprProd => ?_
    obtain ⟨p, hp0, q, hq0, rfl⟩ := ZFSet.mem_prod.mp hprProd
    constructor
    · rintro ⟨p', q', hpq, hpα, hqα, hdomSub, hCond⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, q, rfl, (I.mem_conds_iff hαM hω2M hαSub).mp hpα |>.2,
        (I.mem_conds_iff hαM hω2M hαSub).mp hqα |>.2,
        fun β hβ => hdomSub hβ, fun β hβq leβ _ hβle Fβ _ hβF p' hp'P2 hRestr hGoodRaw
          ξp hξp hβξp ξq hξq hβξq => ?_⟩
      have hβα : β ∈ α := ((I.mem_conds_iff hαM hω2M hαSub).mp hqα).2 hβq
      have hβ2 : β ∈ I.L := hαSub hβα
      have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
      have hβSub : β ⊆ I.L := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
      have hleEq : leβ = apply (wfRecGraph (I.step book) α) β :=
        (apply_eq_of_mem (isFunction_wfRecGraph _ _) hβle).symm
      have hFEq : Fβ = apply book β := (apply_eq_of_mem (isFunction_of_isFunc hBookFunc) hβF).symm
      have hFN : Fβ ∈ I.names := (ZFSet.pair_mem_prod.mp (hBookFunc.1 hβF)).2
      have hp'Eq : p' = restrict p β := by
        ext z; constructor
        · intro hz
          obtain ⟨hzp, γ, hγβ, ξ, _, rfl⟩ := hRestr.1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, rfl⟩
        · intro hz
          obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
          have hξ1 := (ZFSet.pair_mem_prod.mp (((I.mem_conds hω2M).mp hp0).2.1 hzp)).2
          exact hRestr.2 _ hzp ⟨γ, hγβ, ξ, hξ1, rfl⟩
      have hGood : I.Good β (apply (wfRecGraph (I.step book) α) β) (apply book β) := by
        rw [← hleEq, ← hFEq]; exact (I.good_iff_raw hβM hβSub hFN).mpr hGoodRaw
      have hMem := hCond β hβq hGood
      have hξpEq : apply p β = ξp := apply_eq_of_mem ((I.mem_conds hω2M).mp hp0).2.2.1 hβξp
      have hξqEq : apply q β = ξq := apply_eq_of_mem ((I.mem_conds hω2M).mp hq0).2.2.1 hβξq
      rw [hξpEq, hξqEq, ← hleEq, ← hFEq, ← hp'Eq] at hMem
      have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξp, hξq⟩)
      intro q₀ hq₀P2 hq₀D hq₀le
      obtain ⟨r₀, hr₀β, hr₀q₀, t, htF, htβ, hr₀t⟩ :=
        hMem q₀ ((I.mem_conds_iff hβM hω2M hβSub).mpr ⟨hq₀P2, hq₀D⟩) hq₀le
      obtain ⟨hr₀P2, hr₀D⟩ := (I.mem_conds_iff hβM hω2M hβSub).mp hr₀β
      obtain ⟨htP2, htD⟩ := (I.mem_conds_iff hβM hω2M hβSub).mp htβ
      exact ⟨r₀, hr₀P2, hr₀D, hr₀q₀, apply Fβ (ZFSet.pair ξp ξq), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
        t, htF, htP2, htD, hr₀t⟩
    · rintro ⟨p', q', hpq, hdp, hdq, hdomSub, hCond⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, q, rfl, (I.mem_conds_iff hαM hω2M hαSub).mpr ⟨hp0, hdp⟩,
        (I.mem_conds_iff hαM hω2M hαSub).mpr ⟨hq0, hdq⟩,
        fun β hβ => hdomSub β hβ, fun β hβq hGood => ?_⟩
      have hβα : β ∈ α := hdq hβq
      have hβ2 : β ∈ I.L := hαSub hβα
      have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
      have hβSub : β ⊆ I.L := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
      have hβGraph : ZFSet.pair β (wfRec (I.step book) β) ∈
          wfRecGraph (I.step book) α := mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
      have hleEq : apply (wfRecGraph (I.step book) α) β = wfRec (I.step book) β :=
        apply_eq_of_mem (isFunction_wfRecGraph _ _) hβGraph
      have hβBook := pair_apply_mem (isFunction_of_isFunc hBookFunc)
        ((dom_eq_of_isFunc hBookFunc).symm ▸ hβ2)
      have hFN : apply book β ∈ I.names := (ZFSet.pair_mem_prod.mp (hBookFunc.1 hβBook)).2
      have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      have hp'P2 : restrict p β ∈ I.conds I.L :=
        I.conds_mono hβM hω2M hβSub (I.restrict_mem_conds hω2M hβM hβSub hp0)
      have hRestr : (∀ z ∈ restrict p β, z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ I.W, z = ZFSet.pair γ ξ) ∧
          (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ I.W, z = ZFSet.pair γ ξ) → z ∈ restrict p β) :=
        ⟨fun z hz => by
          obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, γ, hγβ, ξ, (ZFSet.pair_mem_prod.mp (((I.mem_conds hω2M).mp hp0).2.1 hzp)).2,
            rfl⟩,
         fun z hzp ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, hzeq⟩⟩
      have hβξp := pair_apply_mem ((I.mem_conds hω2M).mp hp0).2.2.1 (hdomSub β hβq)
      have hβξq := pair_apply_mem ((I.mem_conds hω2M).mp hq0).2.2.1 hβq
      have hξp1 := (ZFSet.pair_mem_prod.mp (((I.mem_conds hω2M).mp hp0).2.1 hβξp)).2
      have hξq1 := (ZFSet.pair_mem_prod.mp (((I.mem_conds hω2M).mp hq0).2.1 hβξq)).2
      have hGoodRaw := (I.good_iff_raw hβM hβSub hFN).mp (hleEq ▸ hGood)
      intro q₀ hq₀β hq₀le
      obtain ⟨hq₀P2, hq₀D⟩ := (I.mem_conds_iff hβM hω2M hβSub).mp hq₀β
      rw [hleEq] at hq₀le ⊢
      obtain ⟨r₀, hr₀P2, hr₀D, hr₀q₀, S, _, hFS, t, htS, htP2, htD, hr₀t⟩ :=
        hCond β hβq (wfRec (I.step book) β) (mem_ran.mpr ⟨_, hβGraph⟩) hβGraph
          (apply book β) (mem_ran.mpr ⟨_, hβBook⟩) hβBook (restrict p β) hp'P2 hRestr hGoodRaw
          (apply p β) hξp1 hβξp (apply q β) hξq1 hβξq q₀ hq₀P2 hq₀D hq₀le
      have hSEq : S = apply (apply book β) (ZFSet.pair (apply p β) (apply q β)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
      exact ⟨r₀, (I.mem_conds_iff hβM hω2M hβSub).mpr ⟨hr₀P2, hr₀D⟩, hr₀q₀,
        t, hSEq ▸ htS, (I.mem_conds_iff hβM hω2M hβSub).mpr ⟨htP2, htD⟩, hr₀t⟩
  have hGraphEqFull : wfRecGraph (I.step book) (insert I.L I.L) =
      wfRecGraph G_raw (insert I.L I.L) := by
    ext pr; simp only [mem_wfRecGraph]
    exact exists_congr fun α => and_congr_right fun hα => by rw [hRecEq α hα]
  rw [hGraphEqFull]; exact hGraphRawM

/-- `I.le book α ∈ M` for every stage `α ≤ L`. -/
theorem le_mem {book α : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L) :
    I.le book α ∈ M := by
  have hG := I.le_graph_mem hBookM hBookFunc
  have hPr : ZFSet.pair α (I.le book α) ∈
      wfRecGraph (I.step book) (insert I.L I.L) :=
    mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
  have hPrM : ZFSet.pair α (I.le book α) ∈ M := TransitiveModel.trans hG hPr
  have hUpM : ({α, I.le book α} : ZFSet.{u}) ∈ M :=
    TransitiveModel.trans hPrM (by unfold ZFSet.pair; simp)
  exact TransitiveModel.trans hUpM (by simp)

/-- Unfolding characterization of `pair p q ∈ I.le book α`. -/
theorem mem_le_iff {book α p q : ZFSet.{u}}
    (hαSub : α ⊆ I.L) (hαM : α ∈ M) :
    ZFSet.pair p q ∈ I.le book α ↔
      p ∈ I.conds α ∧ q ∈ I.conds α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q,
        I.Good β (I.le book β) (apply book β) →
        FSNameMem (I.conds β) (I.le book β) (apply book β)
          (restrict p β) (apply p β) (apply q β) := by
  unfold le
  rw [wfRec_eq]; dsimp only [step]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, p', q', hpq, hpα, hqα, hdomSub, hCond⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    refine ⟨hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((I.mem_conds_iff hαM I.L_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (I.step book) α) β = wfRec (I.step book) β :=
      apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [← hApp]; exact hCond β hβq (hApp ▸ hGood)
  · rintro ⟨hpα, hqα, hdomSub, hCond⟩
    refine ⟨⟨I.conds_mono hαM I.L_mem hαSub hpα,
      I.conds_mono hαM I.L_mem hαSub hqα⟩,
      p, q, rfl, hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((I.mem_conds_iff hαM I.L_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (I.step book) α) β = wfRec (I.step book) β :=
      apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [hApp]; exact hCond β hβq (hApp ▸ hGood)

/-- Downward monotonicity of `FSNameMem` with respect to a transitive relation `leα`. -/
theorem fsNameMem_of_le {Pα leα F p q ξ η : ZFSet.{u}}
    (hTrans : ∀ a b c, ZFSet.pair a b ∈ leα → ZFSet.pair b c ∈ leα → ZFSet.pair a c ∈ leα)
    (hqp : ZFSet.pair q p ∈ leα) (hMem : FSNameMem Pα leα F p ξ η) :
    FSNameMem Pα leα F q ξ η :=
  fun u hu huq => hMem u hu (hTrans u q p huq hqp)

/-- Reflexivity and transitivity of `I.le book α` and restriction monotonicity, proved
simultaneously by transfinite induction on `α ∈ insert L L`. -/
theorem le_preorder_and_restrict {book : ZFSet.{u}} :
    ∀ α ∈ insert I.L I.L,
      (∀ p ∈ I.conds α, ZFSet.pair p p ∈ I.le book α) ∧
      (∀ p q r, ZFSet.pair p q ∈ I.le book α → ZFSet.pair q r ∈ I.le book α →
        ZFSet.pair p r ∈ I.le book α) ∧
      (∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ I.le book α →
        ZFSet.pair (restrict p β) (restrict q β) ∈ I.le book β) := by
  have hω2M : I.L ∈ M := I.L_mem
  have hω2Ord : ZFSet.IsOrdinal I.L := I.L_ord
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => γ ∈ insert I.L I.L →
      (∀ p ∈ I.conds γ, ZFSet.pair p p ∈ I.le book γ) ∧
      (∀ p q r, ZFSet.pair p q ∈ I.le book γ → ZFSet.pair q r ∈ I.le book γ →
        ZFSet.pair p r ∈ I.le book γ) ∧
      (∀ β ∈ γ, ∀ p q, ZFSet.pair p q ∈ I.le book γ →
        ZFSet.pair (restrict p β) (restrict q β) ∈ I.le book β)) α (fun α ih hα => ?_) hα
  have hαSub : α ⊆ I.L := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact fun _ h => h
    · exact fun β hβ => hω2Ord.isTransitive _ hα2 hβ
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact hω2M
    · exact TransitiveModel.trans hω2M hα2
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact hω2Ord
    · exact hω2Ord.mem hα2
  have hRestr : ∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ I.le book α →
      ZFSet.pair (restrict p β) (restrict q β) ∈ I.le book β := by
    intro β hβα p q hpq
    obtain ⟨hpα, hqα, hdomSub, hCond⟩ := (I.mem_le_iff hαSub hαM).mp hpq
    have hβ2 : β ∈ I.L := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ I.L := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    rw [I.mem_le_iff hβSub hβM]
    refine ⟨I.restrict_mem_conds hαM hβM hβSubα hpα, I.restrict_mem_conds hαM hβM hβSubα hqα,
      fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · rw [dom_restrict] at hγ ⊢
      exact ZFSet.mem_inter.mpr ⟨hdomSub (ZFSet.mem_inter.mp hγ).1, (ZFSet.mem_inter.mp hγ).2⟩
    · rw [dom_restrict] at hγ
      obtain ⟨hγq, hγβ⟩ := ZFSet.mem_inter.mp hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => (hω2Ord.mem hβ2).isTransitive _ hγβ hδ
      rw [restrict_restrict_of_subset hγSubβ,
        apply_restrict ((I.mem_conds hαM).mp hpα).2.2.1 (hdomSub hγq) hγβ,
        apply_restrict ((I.mem_conds hαM).mp hqα).2.2.1 hγq hγβ]
      exact hCond γ hγq hGood
  have hRefl : ∀ p ∈ I.conds α, ZFSet.pair p p ∈ I.le book α := by
    intro p hpα
    rw [I.mem_le_iff hαSub hαM]
    refine ⟨hpα, hpα, fun _ h => h, fun β hβp hGood => ?_⟩
    have hβα : β ∈ α := ((I.mem_conds_iff hαM hω2M hαSub).mp hpα).2 hβp
    have hβ2 : β ∈ I.L := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ I.L := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ I.conds β := I.restrict_mem_conds hαM hβM hβSubα hpα
    have hξ1 : apply p β ∈ I.W := (ZFSet.pair_mem_prod.mp
      (((I.mem_conds hαM).mp hpα).2.1
        (pair_apply_mem ((I.mem_conds hαM).mp hpα).2.2.1 hβp))).2
    have h0le : ZFSet.pair (restrict p β) ∅ ∈ I.le book β := by
      rw [I.mem_le_iff hβSub hβM]
      refine ⟨hpβ, I.empty_mem_conds hβM, fun _ h => ?_, fun _ h => ?_⟩
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    exact fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1 h0le
      (hGood.1 (apply p β) hξ1)
  have hTrans : ∀ p q r, ZFSet.pair p q ∈ I.le book α →
      ZFSet.pair q r ∈ I.le book α → ZFSet.pair p r ∈ I.le book α := by
    intro p q r hpq hqr
    obtain ⟨hpα, hqα, hdpq, hCpq⟩ := (I.mem_le_iff hαSub hαM).mp hpq
    obtain ⟨_, hrα, hdqr, hCqr⟩ := (I.mem_le_iff hαSub hαM).mp hqr
    rw [I.mem_le_iff hαSub hαM]
    refine ⟨hpα, hrα, fun γ hγ => hdpq (hdqr hγ), fun β hβr hGood => ?_⟩
    have hβq : β ∈ dom q := hdqr hβr
    have hβp : β ∈ dom p := hdpq hβq
    have hβα : β ∈ α := ((I.mem_conds_iff hαM hω2M hαSub).mp hrα).2 hβr
    have hβ2 : β ∈ I.L := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ I.conds β := I.restrict_mem_conds hαM hβM hβSubα hpα
    have hξp := (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hpα).2.1
      (pair_apply_mem ((I.mem_conds hαM).mp hpα).2.2.1 hβp))).2
    have hξq := (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hqα).2.1
      (pair_apply_mem ((I.mem_conds hαM).mp hqα).2.2.1 hβq))).2
    have hξr := (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hrα).2.1
      (pair_apply_mem ((I.mem_conds hαM).mp hrα).2.2.1 hβr))).2
    have h1 := hCpq β hβq hGood
    have h2 := fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1
      (hRestr β hβα p q hpq) (hCqr β hβr hGood)
    exact hGood.2.2 (restrict p β) hpβ (apply p β) hξp (apply q β) hξq (apply r β) hξr h1 h2
  exact ⟨hRefl, hTrans, hRestr⟩

/-- Stage `α ≤ L` of the finite-support iteration as a `ForcingPoset M`. -/
def poset (book : ZFSet.{u}) (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L) : ForcingPoset M where
  P := I.conds α
  le := I.le book α
  one := ∅
  P_mem := I.conds_mem (by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h)
  le_mem := I.le_mem hBookM hBookFunc hα
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := I.empty_mem_conds (by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h)
  le_subset := fun pr hpr => by
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact I.L_mem
      · exact TransitiveModel.trans I.L_mem h
    have hαSub : α ⊆ I.L := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun β hβ => I.L_ord.isTransitive _ h hβ
    unfold le at hpr; rw [wfRec_eq] at hpr
    obtain ⟨_, p, q, rfl, hp, hq, _⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := (I.le_preorder_and_restrict (book := book) α hα).1
  le_trans := fun p q r => (I.le_preorder_and_restrict (book := book) α hα).2.1 p q r
  le_one := fun p hp => by
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact I.L_mem
      · exact TransitiveModel.trans I.L_mem h
    have hαSub : α ⊆ I.L := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun β hβ => I.L_ord.isTransitive _ h hβ
    rw [I.mem_le_iff hαSub hαM]
    refine ⟨hp, I.empty_mem_conds hαM, fun _ h => ?_, fun _ h => ?_⟩
    · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim

theorem iter_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) (hpq : ZFSet.pair p q ∈ I.le book α) :
    ZFSet.pair (restrict p β) (restrict q β) ∈ I.le book β := by
  have hω2Ord := I.L_ord
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβOrd : ZFSet.IsOrdinal β := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hαSub : α ⊆ I.L := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hαOrd with hlt | rfl | hgt
  · exact (I.le_preorder_and_restrict (book := book) α hα).2.2 β hlt p q hpq
  · obtain ⟨hp, hq, _⟩ := (I.mem_le_iff hαSub hαM).mp hpq
    rw [I.restrict_eq_self hαM hp, I.restrict_eq_self hαM hq]
    exact hpq
  · exact (ZFSet.mem_irrefl α (hβSubα hgt)).elim

theorem iter_le_iff_of_mem {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) (hp : p ∈ I.conds β) (hq : q ∈ I.conds β) :
    ZFSet.pair p q ∈ I.le book α ↔ ZFSet.pair p q ∈ I.le book β := by
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hαSub : α ⊆ I.L := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => I.L_ord.isTransitive _ h hγ
  have hβSub : β ⊆ I.L := fun γ hγ => hαSub (hβSubα hγ)
  rw [I.mem_le_iff hαSub hαM, I.mem_le_iff hβSub hβM]
  exact ⟨fun ⟨_, _, h1, h2⟩ => ⟨hp, hq, h1, h2⟩,
    fun ⟨_, _, h1, h2⟩ =>
      ⟨I.conds_mono hβM hαM hβSubα hp, I.conds_mono hβM hαM hβSubα hq, h1, h2⟩⟩

/-- Amalgamation / complete-embedding lemma: if `p ∈ P_α`, `q ∈ P_β` (`β ⊆ α`), and
`q ≤_β restrict p β`, then `r := q ∪ (p \ restrict p β) ∈ P_α` satisfies `restrict r β = q`,
`r ≤_α q`, and `r ≤_α p`. -/
theorem iter_compat_of_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) (hp : p ∈ I.conds α) (hq : q ∈ I.conds β)
    (hqle : ZFSet.pair q (restrict p β) ∈ I.le book β) :
    let r := q ∪ (p \ restrict p β)
    r ∈ I.conds α ∧ restrict r β = q ∧
      ZFSet.pair r q ∈ I.le book α ∧ ZFSet.pair r p ∈ I.le book α := by
  have hω2M : I.L ∈ M := I.L_mem
  have hω2Ord : ZFSet.IsOrdinal I.L := I.L_ord
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ I.L := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hβSub : β ⊆ I.L := fun γ hγ => hαSub (hβSubα hγ)
  have hβOrd : ZFSet.IsOrdinal β := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (I.mem_conds hαM).mp hp
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (I.mem_conds hβM).mp hq
  let r := q ∪ (p \ restrict p β)
  have hrM : r ∈ M :=
    TransitiveModel.union_mem hqM (TransitiveModel.sdiff_mem hpM (restrict_mem hpM hβM))
  have hrSub : r ⊆ ZFSet.prod α I.W := fun z hz => by
    rcases ZFSet.mem_union.mp hz with hzq | hzs
    · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
    · exact hpSub (ZFSet.mem_sdiff.mp hzs).1
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1q | h1s <;> rcases ZFSet.mem_union.mp h2 with h2q | h2s
    · exact hqFn.2 γ ξ₁ ξ₂ h1q h2q
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h1q)).1
      exact ((ZFSet.mem_sdiff.mp h2s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h2s).1, γ, hγβ, ξ₂, rfl⟩)).elim
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h2q)).1
      exact ((ZFSet.mem_sdiff.mp h1s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h1s).1, γ, hγβ, ξ₁, rfl⟩)).elim
    · exact hpFn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1s).1 (ZFSet.mem_sdiff.mp h2s).1
  have hrDomSub : dom r ⊆ dom q ∪ dom p := fun γ hγ => by
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hγξ with h | h
    · exact ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, h⟩))
    · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp h).1⟩))
  have hrDom : r ∈ I.conds α :=
    (I.mem_conds hαM).mpr ⟨hrM, hrSub, hrFn,
      isFiniteIn_of_subset (dom_mem hrM) (TransitiveModel.union_mem (dom_mem hqM) (dom_mem hpM))
        hrDomSub (isFiniteIn_union (dom_mem hqM) (dom_mem hpM) hqFin hpFin)⟩
  have hRestrR : restrict r β = q := by
    ext z; constructor
    · intro hz
      obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_union.mp hzr with hzq | hzs
      · exact hzq
      · exact ((ZFSet.mem_sdiff.mp hzs).2
          (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp hzs).1, γ, hγβ, ξ, rfl⟩)).elim
    · intro hzq
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (Or.inl hzq), γ, hγβ, ξ, rfl⟩
  have hrq : ZFSet.pair r q ∈ I.le book α := by
    rw [I.mem_le_iff hαSub hαM]
    refine ⟨hrDom, I.conds_mono hβM hαM hβSubα hq, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
      exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
    · have hγβ : γ ∈ β := ((I.mem_conds_iff hβM hω2M hβSub).mp hq).2 hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
      have hrEq : restrict r γ = restrict q γ := by
        rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
      have hAppEq : apply r γ = apply q γ := by
        rw [← apply_restrict hrFn (by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
          exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
      rw [hrEq, hAppEq]
      have hqq := (I.le_preorder_and_restrict (book := book) β hβ).1 q hq
      exact ((I.mem_le_iff hβSub hβM).mp hqq).2.2.2 γ hγ hGood
  have hrp : ZFSet.pair r p ∈ I.le book α := by
    rw [I.mem_le_iff hαSub hαM]
    have hdomq : dom (restrict p β) ⊆ dom q := ((I.mem_le_iff hβSub hβM).mp hqle).2.2.1
    refine ⟨hrDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγq : γ ∈ dom q := hdomq (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
      · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        refine mem_dom.mpr
          ⟨ξ, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => ?_⟩))⟩
        obtain ⟨_, γ', hγ'β, ξ', hEq⟩ := mem_restrict.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β
    · by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγq : γ ∈ dom q := hdomq hγrp
        have hrEq : restrict r γ = restrict q γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
        have hAppR : apply r γ = apply q γ := by
          rw [← apply_restrict hrFn (by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
            exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
        have hAppP : apply p γ = apply (restrict p β) γ :=
          (apply_restrict hpFn hγ hγβ).symm
        rw [hrEq, hAppR, hAppP]
        exact ((I.mem_le_iff hβSub hβM).mp hqle).2.2.2 γ hγrp hGood
      · have hγα : γ ∈ α := ((I.mem_conds_iff hαM hω2M hαSub).mp hp).2 hγ
        have hγ2 : γ ∈ I.L := hαSub hγα
        have hγOrd : ZFSet.IsOrdinal γ := hω2Ord.mem hγ2
        have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with hlt | rfl | hgt
          · exact fun δ hδ => hγOrd.isTransitive _ hlt hδ
          · exact fun _ h => h
          · exact (hγβ hgt).elim
        have hγM : γ ∈ M := TransitiveModel.trans hω2M hγ2
        have hγSub : γ ⊆ I.L := fun δ hδ => hω2Ord.isTransitive _ hγ2 hδ
        have hγSubα : γ ⊆ α := fun δ hδ =>
          (by
            rcases ZFSet.mem_insert_iff.mp hα with rfl | h
            · exact hω2Ord
            · exact hω2Ord.mem h : ZFSet.IsOrdinal α).isTransitive _ hγα hδ
        have hAppEq : apply r γ = apply p γ := by
          have hγξ := pair_apply_mem hpFn hγ
          have hMemR : ZFSet.pair γ (apply p γ) ∈ r :=
            ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
              obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
              obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β⟩))
          exact apply_eq_of_mem hrFn hMemR
        rw [hAppEq]
        have hξ1 := (ZFSet.pair_mem_prod.mp (hpSub (pair_apply_mem hpFn hγ))).2
        have hrγ : restrict r γ ∈ I.conds γ := I.restrict_mem_conds hαM hγM hγSubα hrDom
        have h0le : ZFSet.pair (restrict r γ) ∅ ∈ I.le book γ := by
          rw [I.mem_le_iff hγSub hγM]
          refine ⟨hrγ, I.empty_mem_conds hγM, fun _ h => ?_, fun _ h => ?_⟩
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
        exact fsNameMem_of_le
          (I.le_preorder_and_restrict (book := book) γ
            (ZFSet.mem_insert_of_mem _ hγ2)).2.1 h0le (hGood.1 (apply p γ) hξ1)
  exact ⟨hrDom, hRestrR, hrq, hrp⟩

/-- Restricting an `M`-generic filter `G` on `P_α` to `P_β` (`β ⊆ α`) yields an `M`-generic filter
`G ∩ P_β` on `P_β`. -/
theorem iter_generic_restrict {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hBookM hBookFunc α hα) G) :
    IsGeneric (I.poset book hBookM hBookFunc β hβ)
      { p | p ∈ G ∧ p ∈ I.conds β } := by
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  let Pα := I.poset book hBookM hBookFunc α hα
  let Pβ := I.poset book hBookM hBookFunc β hβ
  refine ⟨⟨fun p hp => hp.2, ⟨hG.toIsFilter.one_mem, Pβ.one_mem_P⟩, ?_, ?_⟩, ?_⟩
  · intro p q hp hqP hle
    refine ⟨hG.toIsFilter.upward hp.1 (I.conds_mono hβM hαM hβSubα hqP)
      ((I.iter_le_iff_of_mem hα hβ hβSubα hp.2 hqP).mpr hle), hqP⟩
  · intro p q hp hq
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.toIsFilter.directed hp.1 hq.1
    have hrα : r ∈ I.conds α := hG.toIsFilter.subset hrG
    have hαSub : α ⊆ I.L := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun γ hγ => I.L_ord.isTransitive _ h hγ
    have hrβ : restrict r β ∈ I.conds β := I.restrict_mem_conds hαM hβM hβSubα hrα
    have hrrβ : Pα.Le r (restrict r β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair r (restrict r β) ∈ I.le book α
      rw [I.mem_le_iff hαSub hαM]
      refine ⟨hrα, I.conds_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγr, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((I.mem_conds hαM).mp hrα).2.2.1 hγr hγβ]
      exact ((I.mem_le_iff hαSub hαM).mp (Pα.le_refl r hrα)).2.2.2 γ hγr hGood
    refine ⟨restrict r β,
      ⟨hG.toIsFilter.upward hrG (I.conds_mono hβM hαM hβSubα hrβ) hrrβ, hrβ⟩, ?_, ?_⟩
    · have h1 := I.iter_le_restrict hα hβ hβSubα hrp
      rwa [I.restrict_eq_self hβM hp.2] at h1
    · have h2 := I.iter_le_restrict hα hβ hβSubα hrq
      rwa [I.restrict_eq_self hβM hq.2] at h2
  · intro D hDM hDDense
    -- Lift `D ⊆ P_β` to `D' := { p ∈ P_α | restrict p β ∈ D } ∈ M`, dense in `P_α`.
    let D' := ZFSet.sep (fun p => restrict p β ∈ D) (I.conds α)
    have hD'M : D' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=D, 2=β, 3=ω₁`
          ∃ q ∈ ρ 1,
            (∀ z ∈ q, z ∈ ρ 0 ∧ ∃ γ ∈ ρ 2, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
            (∀ z ∈ ρ 0, (∃ γ ∈ ρ 2, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ q)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 1 ((PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, β, I.W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hDM
        · exact hβM
        · exact I.W_mem)
      have hEq : D' = ZFSet.sep (fun p => ∃ q ∈ D,
          (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ I.W, z = ZFSet.pair γ ξ) ∧
          (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ I.W, z = ZFSet.pair γ ξ) → z ∈ q)) (I.conds α) := by
        ext p; simp only [D', ZFSet.mem_sep]
        refine and_congr_right fun hpα => ⟨fun h => ⟨restrict p β, h,
          fun z hz => by
            obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hpα).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, hzeq⟩⟩,
          fun ⟨q, hqD, h1, h2⟩ => ?_⟩
        have hqEq : q = restrict p β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, ξ, _, rfl⟩ := h1 z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact h2 _ hzp ⟨γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hpα).2.1 hzp)).2, rfl⟩
        exact hqEq ▸ hqD
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (I.conds_mem hαM)
    have hD'Dense : Pα.IsDense D' := by
      intro p hp
      obtain ⟨q, hqD, hqle⟩ := hDDense (restrict p β) (I.restrict_mem_conds hαM hβM hβSubα hp)
      have hqβ : q ∈ I.conds β := hqle.mem_left
      obtain ⟨hrα, hRestrR, _, hrp⟩ := I.iter_compat_of_le_restrict hα hβ hβSubα hp hqβ hqle
      exact ⟨q ∪ (p \ restrict p β), ZFSet.mem_sep.mpr ⟨hrα, by rw [hRestrR]; exact hqD⟩, hrp⟩
    obtain ⟨p, hpG, hpD'⟩ := hG.meets_dense D' hD'M hD'Dense
    obtain ⟨hpα, hRestrD⟩ := ZFSet.mem_sep.mp hpD'
    have hrβ : restrict p β ∈ I.conds β := I.restrict_mem_conds hαM hβM hβSubα hpα
    have hαSub : α ⊆ I.L := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun γ hγ => I.L_ord.isTransitive _ h hγ
    have hprβ : Pα.Le p (restrict p β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair p (restrict p β) ∈ I.le book α
      rw [I.mem_le_iff hαSub hαM]
      refine ⟨hpα, I.conds_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγp, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((I.mem_conds hαM).mp hpα).2.2.1 hγp hγβ]
      exact ((I.mem_le_iff hαSub hαM).mp (Pα.le_refl p hpα)).2.2.2 γ hγp hGood
    exact ⟨restrict p β,
      ⟨hG.toIsFilter.upward hpG (I.conds_mono hβM hαM hβSubα hrβ) hprβ, hrβ⟩, hRestrD⟩

/-- Single density step for `I.iter_generic_extend`: given `q ∈ P_α` with `restrict q β ∈ K`
and `D ∈ M` dense in `P_α`, find `r ∈ D` with `r ≤_α q` and `restrict r β ∈ K`. -/
theorem iter_extend_step_dense {book α β : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hBookM hBookFunc β hβ) K)
    {q D : ZFSet.{u}} (hq : q ∈ I.conds α) (hqK : restrict q β ∈ K)
    (hDM : D ∈ M) (hDDense : (I.poset book hBookM hBookFunc α hα).IsDense D) :
    ∃ r ∈ D, (I.poset book hBookM hBookFunc α hα).Le r q ∧ restrict r β ∈ K := by
  let Pα := I.poset book hBookM hBookFunc α hα
  let Pβ := I.poset book hBookM hBookFunc β hβ
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  let E := ZFSet.sep (fun u =>
      (∃ r ∈ D, ZFSet.pair r q ∈ I.le book α ∧
        ZFSet.pair u (restrict r β) ∈ I.le book β) ∨
      (∀ v ∈ I.conds β,
        ¬ (ZFSet.pair v u ∈ I.le book β ∧
           ZFSet.pair v (restrict q β) ∈ I.le book β)))
    (I.conds β)
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ r ∈ ρ 1, ZFSet.pair r (ρ 2) ∈ ρ 3 ∧
          ∃ rb ∈ ρ 5,
            ((∀ z ∈ rb, z ∈ r ∧ ∃ γ ∈ ρ 7, ∃ ξ ∈ ρ 8, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ r, (∃ γ ∈ ρ 7, ∃ ξ ∈ ρ 8, z = ZFSet.pair γ ξ) → z ∈ rb)) ∧
            ZFSet.pair (ρ 0) rb ∈ ρ 4) ∨
        (∀ v ∈ ρ 5, ¬ (ZFSet.pair v (ρ 0) ∈ ρ 4 ∧ ZFSet.pair v (ρ 6) ∈ ρ 4))) :=
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and
        (PureDelta0.bex 6 (((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 10 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 1 ((PureDelta0.bex 10 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1)))).and (PureDelta0.pair_mem 2 0 6))))).or
      (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 7 5)).not))
    have hD1 := hRaw.toDefinable1 (M := M)
      [D, q, I.le book α, I.le book β,
       I.conds β, restrict q β, β, I.W]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hDM
        · exact TransitiveModel.trans (I.conds_mem hαM) hq
        · exact Pα.le_mem
        · exact Pβ.le_mem
        · exact Pβ.P_mem
        · exact restrict_mem (TransitiveModel.trans (I.conds_mem hαM) hq) hβM
        · exact hβM
        · exact I.W_mem)
    have hEq : E = ZFSet.sep (fun u =>
        (∃ r ∈ D, ZFSet.pair r q ∈ I.le book α ∧
          ∃ rb ∈ I.conds β,
            ((∀ z ∈ rb, z ∈ r ∧ ∃ γ ∈ β, ∃ ξ ∈ I.W, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ r, (∃ γ ∈ β, ∃ ξ ∈ I.W, z = ZFSet.pair γ ξ) → z ∈ rb)) ∧
            ZFSet.pair u rb ∈ I.le book β) ∨
        (∀ v ∈ I.conds β,
          ¬ (ZFSet.pair v u ∈ I.le book β ∧
             ZFSet.pair v (restrict q β) ∈ I.le book β)))
        (I.conds β) := by
      ext u; simp only [E, ZFSet.mem_sep]
      refine and_congr_right fun _ => or_congr_left (exists_congr fun r =>
        and_congr_right fun _ => and_congr_right fun hrq => ?_)
      have hrα : r ∈ I.conds α := (ZFSet.pair_mem_prod.mp (Pα.le_subset hrq)).1
      constructor
      · intro hule
        refine ⟨restrict r β, I.restrict_mem_conds hαM hβM hβSubα hrα,
          ⟨fun z hz => by
            obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzr, γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hrα).2.1 hzr)).2, rfl⟩,
           fun z hzr ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzr, γ, hγβ, ξ, hzeq⟩⟩, hule⟩
      · rintro ⟨rb, _, ⟨h1, h2⟩, hule⟩
        have hrbEq : rb = restrict r β := by
          ext z; constructor
          · intro hz; obtain ⟨hzr, γ, hγβ, ξ, _, rfl⟩ := h1 z hz
            exact mem_restrict.mpr ⟨hzr, γ, hγβ, ξ, rfl⟩
          · intro hz; obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact h2 _ hzr ⟨γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hrα).2.1 hzr)).2, rfl⟩
        exact hrbEq ▸ hule
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
  have hEDense : Pβ.IsDense E := by
    intro w hw
    by_cases hComp : ∃ v ∈ I.conds β,
        ZFSet.pair v w ∈ I.le book β ∧
        ZFSet.pair v (restrict q β) ∈ I.le book β
    · obtain ⟨v, hvβ, hvw, hvq⟩ := hComp
      obtain ⟨hq'α, hRestrQ', _, hq'q⟩ := I.iter_compat_of_le_restrict hα hβ hβSubα hq hvβ hvq
      obtain ⟨r, hrD, hrq'⟩ := hDDense (v ∪ (q \ restrict q β)) hq'α
      have hrq : Pα.Le r q := Pα.le_trans hrq' hq'q
      have hrβ : restrict r β ∈ I.conds β :=
        I.restrict_mem_conds hαM hβM hβSubα hrq.mem_left
      have hrrβ : ZFSet.pair (restrict r β) v ∈ I.le book β := by
        have h1 := I.iter_le_restrict hα hβ hβSubα hrq'
        rwa [hRestrQ'] at h1
      exact ⟨restrict r β, ZFSet.mem_sep.mpr ⟨hrβ, Or.inl ⟨r, hrD, hrq, Pβ.le_refl _ hrβ⟩⟩,
        Pβ.le_trans hrrβ hvw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun v hv ⟨h1, h2⟩ => hComp ⟨v, hv, h1, h2⟩⟩,
        Pβ.le_refl w hw⟩
  obtain ⟨u, huK, huE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp huE).2 with ⟨r, hrD, hrq, hule⟩ | hIncomp
  · have hrβ : restrict r β ∈ I.conds β :=
      I.restrict_mem_conds hαM hβM hβSubα (ZFSet.pair_mem_prod.mp (Pα.le_subset hrq)).1
    exact ⟨r, hrD, hrq, hK.toIsFilter.upward huK hrβ hule⟩
  · obtain ⟨v, hvK, hvu, hvq⟩ := hK.toIsFilter.directed huK hqK
    exact (hIncomp v (hK.toIsFilter.subset hvK) ⟨hvu, hvq⟩).elim


end

section CTM

variable {M : CTM.{u}} (I : Frame M.carrier)

/-- Every `M`-generic filter `K` on `P_β` (`β ⊆ α`) extends to an `M`-generic filter `K'` on `P_α`
containing any given `p₀ ∈ P_α` with `restrict p₀ β ∈ K`, such that `K' ∩ P_β = K`. -/
theorem iter_generic_extend {book α β p₀ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L)
    (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hBookM hBookFunc β hβ) K)
    (hp₀ : p₀ ∈ I.conds α) (hp₀K : restrict p₀ β ∈ K) :
    ∃ K' : Set ZFSet.{u},
      IsGeneric (I.poset book hBookM hBookFunc α hα) K' ∧
      p₀ ∈ K' ∧ { p | p ∈ K' ∧ p ∈ I.conds β } = K := by
  let Pα := I.poset book hBookM hBookFunc α hα
  let Pβ := I.poset book hBookM hBookFunc β hβ
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hβM : β ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  classical
  have : Nonempty M.carrier := ⟨⟨∅, TransitiveModel.empty_mem M.carrier⟩⟩
  have : Countable M.carrier := M.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat M.carrier
  let step1 : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    if h : (enum n).val ∈ K ∧ q ∈ I.conds α ∧ restrict q β ∈ K then
      Classical.choose (hK.toIsFilter.directed h.1 h.2.2) ∪ (q \ restrict q β)
    else q
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    let q₁ := step1 n q
    if h : Pα.IsDense (enum n).val ∧ q₁ ∈ I.conds α ∧ restrict q₁ β ∈ K then
      Classical.choose (I.iter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
        h.2.1 h.2.2 (enum n).prop h.1)
    else q₁
  let seq : ℕ → ZFSet.{u} := Nat.rec p₀ step
  have hStep1Inv : ∀ n q, q ∈ I.conds α → restrict q β ∈ K →
      step1 n q ∈ I.conds α ∧ restrict (step1 n q) β ∈ K ∧ Pα.Le (step1 n q) q := by
    intro n q hq hqK; dsimp only [step1]
    split_ifs with h
    · have hu := Classical.choose_spec (hK.toIsFilter.directed h.1 h.2.2)
      obtain ⟨hrα, hRestrR, _, hrq⟩ := I.iter_compat_of_le_restrict hα hβ hβSubα
        h.2.1 (hK.toIsFilter.subset hu.1) hu.2.2
      exact ⟨hrα, by rw [hRestrR]; exact hu.1, hrq⟩
    · exact ⟨hq, hqK, Pα.le_refl q hq⟩
  have hInv : ∀ n, seq n ∈ I.conds α ∧ restrict (seq n) β ∈ K := by
    intro n; induction n with
    | zero => exact ⟨hp₀, hp₀K⟩
    | succ n ih =>
      change step n (seq n) ∈ I.conds α ∧ restrict (step n (seq n)) β ∈ K
      dsimp only [step]
      have h1 := hStep1Inv n (seq n) ih.1 ih.2
      split_ifs with hd
      · have hr := Classical.choose_spec
          (I.iter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
            hd.2.1 hd.2.2 (enum n).prop hd.1)
        exact ⟨hr.2.1.mem_left, hr.2.2⟩
      · exact ⟨h1.1, h1.2.1⟩
  have hStepLe : ∀ n, Pα.Le (seq (n + 1)) (seq n) := by
    intro n; change Pα.Le (step n (seq n)) (seq n); dsimp only [step]
    have h1 := hStep1Inv n (seq n) (hInv n).1 (hInv n).2
    split_ifs with hd
    · exact Pα.le_trans
        (Classical.choose_spec (I.iter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
          hd.2.1 hd.2.2 (enum n).prop hd.1)).2.1 h1.2.2
    · exact h1.2.2
  have hMono : ∀ {m n}, m ≤ n → Pα.Le (seq n) (seq m) := by
    intro m n hmn; induction hmn with
    | refl => exact Pα.le_refl (seq m) (hInv m).1
    | @step k _ ih => exact Pα.le_trans (hStepLe k) ih
  let K' : Set ZFSet.{u} := { t | t ∈ I.conds α ∧ ∃ n, Pα.Le (seq n) t }
  refine ⟨K', ⟨⟨fun t ht => ht.1, ⟨Pα.one_mem_P, 0, Pα.le_one p₀ hp₀⟩,
    fun p q hp hqP hpq => ⟨hqP, let ⟨n, hn⟩ := hp.2; ⟨n, Pα.le_trans hn hpq⟩⟩,
    fun p q hp hq => by
      obtain ⟨m, hm⟩ := hp.2; obtain ⟨n, hn⟩ := hq.2
      exact ⟨seq (max m n), ⟨(hInv (max m n)).1, max m n, Pα.le_refl _ (hInv _).1⟩,
        Pα.le_trans (hMono (le_max_left m n)) hm,
        Pα.le_trans (hMono (le_max_right m n)) hn⟩⟩,
    fun D hDM hDDense => by
      obtain ⟨n, hn⟩ := henum ⟨D, hDM⟩
      have hVal : (enum n).val = D := congrArg Subtype.val hn
      have h1 := hStep1Inv n (seq n) (hInv n).1 (hInv n).2
      refine ⟨seq (n + 1), ⟨(hInv (n + 1)).1, n + 1, Pα.le_refl _ (hInv (n + 1)).1⟩, ?_⟩
      change step n (seq n) ∈ D; dsimp only [step]
      split_ifs with hd
      · exact hVal ▸ (Classical.choose_spec
          (I.iter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
            hd.2.1 hd.2.2 (enum n).prop hd.1)).1
      · exact (hd ⟨hVal.symm ▸ hDDense, h1.1, h1.2.1⟩).elim⟩,
    ⟨hp₀, 0, Pα.le_refl p₀ hp₀⟩, ?_⟩
  ext k; simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨⟨_, n, hn⟩, hkβ⟩
    have h1 := I.iter_le_restrict hα hβ hβSubα hn
    rw [I.restrict_eq_self hβM hkβ] at h1
    exact hK.toIsFilter.upward (hInv n).2 hkβ h1
  · intro hkK
    have hkβ : k ∈ I.conds β := hK.toIsFilter.subset hkK
    have hkM : k ∈ M.carrier := TransitiveModel.trans Pβ.P_mem hkβ
    obtain ⟨n, hn⟩ := henum ⟨k, hkM⟩
    have hVal : (enum n).val = k := congrArg Subtype.val hn
    refine ⟨⟨I.conds_mono hβM hαM hβSubα hkβ, n + 1, ?_⟩, hkβ⟩
    change Pα.Le (step n (seq n)) k; dsimp only [step]
    have hq1k : Pα.Le (step1 n (seq n)) k := by
      dsimp only [step1]
      split_ifs with h
      · have hu := Classical.choose_spec (hK.toIsFilter.directed h.1 h.2.2)
        obtain ⟨_, _, hru, _⟩ := I.iter_compat_of_le_restrict hα hβ hβSubα
          h.2.1 (hK.toIsFilter.subset hu.1) hu.2.2
        exact Pα.le_trans hru
          ((I.iter_le_iff_of_mem hα hβ hβSubα (hK.toIsFilter.subset hu.1) hkβ).mpr (hVal ▸ hu.2.1))
      · exact (h ⟨hVal.symm ▸ hkK, (hInv n).1, (hInv n).2⟩).elim
    split_ifs with hd
    · exact Pα.le_trans
        (Classical.choose_spec (I.iter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
          hd.2.1 hd.2.2 (enum n).prop hd.1)).2.1 hq1k
    · exact hq1k

end CTM

end Frame

end TopologyByExample.Forcing
