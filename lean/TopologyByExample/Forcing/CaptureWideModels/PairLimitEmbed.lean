/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitCodes
public import TopologyByExample.Forcing.CaptureTheta.RegularOpen
public import TopologyByExample.Forcing.CaptureTheta.LimitStep

/-!
# Complete embeddings and regular-open projections for `PairIter`

For any two pattern-guided extra-vertex iterations `I₀ : PairIter C B₀ f₀ δ`
and `I₁ : PairIter C B₁ f₁ δ` connected by a base complete embedding
`embB : CompleteEmbedding B₀ B₁` (specifically `padRight n k` between
`extraZero c n` and `extraZero c (n + k)`):

1. `PairIter.padGraph I₀ I₁ embB.fn`: the internal graph of
   `(a, p) ↦ (apply embB.fn a, p)`.
2. `PairIter.completeEmbed_of_predense`: packages `padGraph` into a
   `CompleteEmbedding I₀.poset I₁.poset` whenever:
   - `f₀` and `f₁` preserve `PairTest` forward along `embB.fn`;
   - `f₀` and `f₁` preserve incompatibility of pairs with agreeing guides;
   - every maximal antichain of `I₀.poset` has a predense image in `I₁.poset`
     (proved at `cf(δ) = ω` limits by `completeEmbed_predense_of_rank`).
3. `PairIter.completeEmbed_predense_of_rank`: applies
   `CaptureTheta.limit_rank_meets_antichain` directly to prove predensity
   at countable-cofinality limits (`notes/forcing/eight-models/extensions.md`
   lines 441–466).
4. `PairIter.roProj_of_padEmbed`: invokes `CaptureTheta.hasProjection_roProj`
   to extract the forcing projection `HasProjection (roPoset I₀.poset)
   (roPoset I₁.poset)` and its adjoint embedding.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
  {δ f₀ f₁ : ZFSet.{u}}

namespace PairIter

/-- Graph of the base-padding map `(a, p) ↦ (apply e a, p)` from `I₀.poset` to `I₁.poset`. -/
def padGraph (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ) (e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦
    ∃ a ∈ B₀.P, ∃ p ∈ C.pool δ, x = ZFSet.pair a p ∧ y = ZFSet.pair (apply e a) p)
    I₀.poset.P I₁.poset.P

/-- Evaluation of `padGraph` on `(a, p) ∈ I₀.poset.P`. -/
theorem apply_padGraph (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) {a p : ZFSet.{u}} (ha : a ∈ B₀.P) (hp : p ∈ C.pool δ) :
    apply (padGraph I₀ I₁ emb.fn) (ZFSet.pair a p) = ZFSet.pair (apply emb.fn a) p := by
  have hfunc : ZFSet.IsFunc I₀.poset.P I₁.poset.P (padGraph I₀ I₁ emb.fn) := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨ZFSet.pair (apply emb.fn a') p', Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain emb.isFunc ha', hp'⟩,
       a', ha', p', hp', rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, _, _, _, _, he₁, he₂⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact he₂
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩,
       ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain emb.isFunc ha, hp⟩,
       a, ha, p, hp, rfl, rfl⟩)

/-- `padGraph I₀ I₁ emb.fn` belongs to `M.carrier`. -/
theorem padGraph_mem (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) :
    padGraph I₀ I₁ emb.fn ∈ M.carrier := by
  have _ := B₀.P_mem; have _ := B₁.P_mem; have _ := C.pool_mem I₀.mem; have _ := emb.fn_mem
  have heq : padGraph I₀ I₁ emb.fn = ZFSet.pairSep (fun x y ↦
      ∃ a ∈ B₀.P, ∃ b ∈ B₁.P, ∃ p ∈ C.pool δ,
        x = ZFSet.pair a p ∧ ZFSet.pair a b ∈ emb.fn ∧ y = ZFSet.pair b p)
      I₀.poset.P I₁.poset.P := by
    ext z; simp only [padGraph, ZFSet.mem_pairSep]
    refine exists_congr fun x ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨a, ha, p, hp, hx, hy⟩
      exact ⟨a, ha, apply emb.fn a, apply_mem_codomain emb.isFunc ha, p, hp, hx,
        pair_apply_mem (isFunction_of_isFunc emb.isFunc)
          ((dom_eq_of_isFunc emb.isFunc).symm ▸ ha), hy⟩
    · rintro ⟨a, ha, _, _, p, hp, hx, hab, hy⟩
      exact ⟨a, ha, p, hp, hx,
        (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hab).symm ▸ hy⟩
  rw [heq]
  exact pairSep_mem (by zfdef) I₀.poset.P_mem I₁.poset.P_mem

/-- `padGraph I₀ I₁ emb.fn` is a total function from `I₀.poset.P` to `I₁.poset.P`. -/
theorem padGraph_func (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) :
    ZFSet.IsFunc I₀.poset.P I₁.poset.P (padGraph I₀ I₁ emb.fn) := by
  refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
  refine ⟨ZFSet.pair (apply emb.fn a) p, Filling.pair_mem_pairSep.mpr
    ⟨hx, ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain emb.isFunc ha, hp⟩,
     a, ha, p, hp, rfl, rfl⟩, fun y hy ↦ ?_⟩
  obtain ⟨_, _, _, _, _, _, he₁, he₂⟩ := Filling.pair_mem_pairSep.mp hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
  exact he₂

/-- Rank-descent proof of predensity for `padGraph` at a `cf(δ) = ω` limit
(`notes/forcing/eight-models/extensions.md` lines 441–466): if every condition
`p ∈ I₁.poset.P` of rank `β` either extends to meet a member of `A` or admits a
strengthening of strictly smaller rank, then `padGraph`'s image of `A` is
predense in `I₁.poset`. -/
theorem completeEmbed_predense_of_rank (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁) {A : ZFSet.{u}}
    (rank : ZFSet.{u} → ZFSet.{u})
    (hstep : ∀ p ∈ I₁.poset.P, ∀ β, rank p = β →
      (∃ r ∈ I₁.poset.P, I₁.poset.Le r p ∧
        ∃ a ∈ A, a ∈ I₀.poset.P ∧ I₁.poset.Compat r (apply (padGraph I₀ I₁ emb.fn) a)) ∨
      ∃ q ∈ I₁.poset.P, I₁.poset.Le q p ∧ rank q ∈ β) :
    ∀ x ∈ I₁.poset.P, ∃ a ∈ A, a ∈ I₀.poset.P ∧
      I₁.poset.Compat x (apply (padGraph I₀ I₁ emb.fn) a) := by
  intro x hx
  obtain ⟨r, _, hrx, y, hy, hcr⟩ :=
    limit_rank_meets_antichain
      (P := I₁.poset)
      (A := { y | ∃ a ∈ A, a ∈ I₀.poset.P ∧ y = apply (padGraph I₀ I₁ emb.fn) a })
      (rank := rank)
      (fun p hp β hβ ↦ (hstep p hp β hβ).imp_left fun ⟨r, hr, hrp, a, ha, ha₀, hc⟩ ↦
        ⟨r, hr, hrp, _, ⟨a, ha, ha₀, rfl⟩, hc⟩)
      x hx
  obtain ⟨a, ha, ha₀, rfl⟩ := hy
  obtain ⟨w, hw, hwr, hwa⟩ := hcr
  exact ⟨a, ha, ha₀, w, hw, hwr.trans hrx, hwa⟩

/-- Assemble a `CompleteEmbedding I₀.poset I₁.poset` along `padGraph I₀ I₁ emb.fn`
from forward monotonicity, incompatibility preservation, and predensity of
maximal antichains (supplied by `reduction`). -/
@[nolint defsWithUnderscore]
def completeEmbed_of_pad (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    (hmono : ∀ j ∈ δ, ∀ a ∈ B₀.P, ∀ u e e',
      PairTest f₀ j a u e e' → PairTest f₁ j (apply emb.fn a) u e e')
    (hincompat : ∀ x ∈ I₀.poset.P, ∀ y ∈ I₀.poset.P, ¬ I₀.poset.Compat x y →
      ¬ I₁.poset.Compat (apply (padGraph I₀ I₁ emb.fn) x) (apply (padGraph I₀ I₁ emb.fn) y))
    (hred : ∀ y ∈ I₁.poset.P, ∃ x ∈ I₀.poset.P,
      ∀ z ∈ I₀.poset.P, I₀.poset.Le z x →
        I₁.poset.Compat (apply (padGraph I₀ I₁ emb.fn) z) y) :
    CompleteEmbedding I₀.poset I₁.poset where
  fn := padGraph I₀ I₁ emb.fn
  fn_mem := padGraph_mem I₀ I₁ emb
  isFunc := padGraph_func I₀ I₁ emb
  map_one := by
    rw [show I₀.poset.one = ZFSet.pair B₀.one ∅ from rfl,
      apply_padGraph I₀ I₁ emb B₀.one_mem_P (mem_pool.mpr (C.empty_valid δ)), emb.map_one]
    rfl
  mono := fun x hx y hy hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [apply_padGraph I₀ I₁ emb ha hp, apply_padGraph I₀ I₁ emb hb hq]
    obtain ⟨_, _, _, _, hab, hdom, hall⟩ := I₀.le_iff.mp hle
    exact I₁.le_iff.mpr ⟨apply_mem_codomain emb.isFunc ha, hp,
      apply_mem_codomain emb.isFunc hb, hq, emb.mono a ha b hb hab,
      hdom, fun k hk ↦ hmono k ((mem_pool.mp hq).bound hk) a ha _ _ _ (hall k hk)⟩
  incompat := hincompat
  reduction := hred

/-- Extract the exact forcing projection `HasProjection (roPoset I₀.poset)
(roPoset I₁.poset)` from any `CompleteEmbedding I₀.poset I₁.poset`. -/
theorem roProj_of_padEmbed (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding I₀.poset I₁.poset) :
    HasProjection (roPoset I₀.poset) (roPoset I₁.poset) (roProjGraph emb) :=
  hasProjection_roProj emb

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
