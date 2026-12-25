/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapEmbed
public import TopologyByExample.Forcing.CaptureWideModels.LimitCutProofs

/-!
# Limit-stage incompatibility and complete embeddings for `remapGraph`

Generalizes `LimitCutProofs.incompat_pres_limit` and
`PairLimitEmbed.completeEmbed_of_pad` from `padGraph` (identity on condition
coordinates) to the coordinate-wise guide-preserving remapping
`remapGraph P_tag kinds n` from `RemapEmbed.lean`:

1. `PairIter.incompat_pres_limit_remap`: at any nonzero limit ordinal `δ`,
   incompatibility is preserved along `remapGraph P_tag kinds n` whenever it
   is preserved at every proper cut `j ∈ δ`.
2. `PairIter.completeEmbed_of_remap`: packages `remapGraph P_tag kinds n`,
   forward `PairTest` monotonicity, `incompat_pres`, and `reduction_pres`
   into a `CompleteEmbedding I₀.poset I₁.poset`.
3. `PairIter.remapEmbed_comm`: exact commutativity of `remapGraph` when
   `padRight` commutes and `n ≤ n + k` (`remapEntryAt_absorb_left`).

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

/-- Preservation of incompatibility along `remapGraph P_tag kinds n` at any
nonzero limit ordinal `δ` follows immediately from the same property at all
earlier cuts `j ∈ δ` (using `exists_cut_above_clashes`, `restrict_remapCondAt`,
and `compat_of_prefix_compat`). -/
theorem incompat_pres_limit_remap (P_tag : TagPartition M) {kinds : ZFSet.{u}}
    (hkm : kinds ∈ M.carrier) (n : ℕ)
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hih : ∀ j (hj : j ∈ δ), ∀ x ∈ (I₀.stage j hj).poset.P, ∀ y ∈ (I₀.stage j hj).poset.P,
      ¬ (I₀.stage j hj).poset.Compat x y →
      ¬ (I₁.stage j hj).poset.Compat
        (apply (remapGraph P_tag kinds n (I₀.stage j hj) (I₁.stage j hj) emb.fn) x)
        (apply (remapGraph P_tag kinds n (I₀.stage j hj) (I₁.stage j hj) emb.fn) y)) :
    ∀ x ∈ I₀.poset.P, ∀ y ∈ I₀.poset.P,
      ¬ I₀.poset.Compat x y →
      ¬ I₁.poset.Compat (apply (remapGraph P_tag kinds n I₀ I₁ emb.fn) x)
        (apply (remapGraph P_tag kinds n I₀ I₁ emb.fn) y) := by
  intro x hx y hy hnc hcomp₁
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
  have huv := mem_pool.mp hu
  have hvv := mem_pool.mp hv
  obtain ⟨j, hj, hagree⟩ := I₀.exists_cut_above_clashes h0 hlim huv hvv
  rw [apply_remapGraph P_tag hkm n I₀ I₁ emb ha hu,
      apply_remapGraph P_tag hkm n I₀ I₁ emb hb hv] at hcomp₁
  obtain ⟨z, hz, hzx, hzy⟩ := hcomp₁
  obtain ⟨c, hc, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  have hjM : j ∈ M.carrier := TransitiveModel.trans I₀.mem hj
  have hordj : j.IsOrdinal := I₀.ord.mem hj
  have huj : restrict u j ∈ C.pool j := mem_pool.mpr (huv.cut hjM)
  have hvj : restrict v j ∈ C.pool j := mem_pool.mpr (hvv.cut hjM)
  have hwj : restrict w j ∈ C.pool j := mem_pool.mpr ((mem_pool.mp hw).cut hjM)
  have hrem_u := mem_pool.mpr (valid_remapCondAt P_tag hkm n huv I₀.mem)
  have hrem_v := mem_pool.mpr (valid_remapCondAt P_tag hkm n hvv I₀.mem)
  have hres_u := restrict_remapCondAt P_tag kinds n huv.fn (j := j)
  have hres_v := restrict_remapCondAt P_tag kinds n hvv.fn (j := j)
  have h1 := I₁.le_iff.mp hzx
  have h2 := I₁.le_iff.mp hzy
  have hcomp_j₁ : (I₁.stage j hj).poset.Compat
      (apply (remapGraph P_tag kinds n (I₀.stage j hj) (I₁.stage j hj) emb.fn)
        (ZFSet.pair a (restrict u j)))
      (apply (remapGraph P_tag kinds n (I₀.stage j hj) (I₁.stage j hj) emb.fn)
        (ZFSet.pair b (restrict v j))) := by
    rw [apply_remapGraph P_tag hkm n (I₀.stage j hj) (I₁.stage j hj) emb ha huj,
        apply_remapGraph P_tag hkm n (I₀.stage j hj) (I₁.stage j hj) emb hb hvj]
    refine ⟨ZFSet.pair c (restrict w j), ZFSet.pair_mem_prod.mpr ⟨hc, hwj⟩,
      (I₁.stage j hj).le_iff.mpr ⟨hc, hwj, apply_mem_codomain emb.isFunc ha,
        by rw [← hres_u]; exact mem_pool.mpr ((mem_pool.mp hrem_u).cut hjM), h1.2.2.2.2.1,
        by rw [← hres_u]
           exact h1.2.2.2.2.2.cut (mem_pool.mp hw).fn (mem_pool.mp hrem_u).fn hordj⟩,
      (I₁.stage j hj).le_iff.mpr ⟨hc, hwj, apply_mem_codomain emb.isFunc hb,
        by rw [← hres_v]; exact mem_pool.mpr ((mem_pool.mp hrem_v).cut hjM), h2.2.2.2.2.1,
        by rw [← hres_v]
           exact h2.2.2.2.2.2.cut (mem_pool.mp hw).fn (mem_pool.mp hrem_v).fn hordj⟩⟩
  have hcomp_j₀ : (I₀.stage j hj).poset.Compat
      (ZFSet.pair a (restrict u j)) (ZFSet.pair b (restrict v j)) := by
    by_contra hnc_j
    exact hih j hj _ (ZFSet.pair_mem_prod.mpr ⟨ha, huj⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hb, hvj⟩) hnc_j hcomp_j₁
  exact hnc (I₀.compat_of_prefix_compat hj ha hb huv hvv hagree hcomp_j₀)

/-- Package `remapGraph P_tag kinds n`, forward `PairTest` monotonicity,
incompatibility preservation, and reduction preservation into a
`CompleteEmbedding I₀.poset I₁.poset`. -/
@[nolint defsWithUnderscore]
def completeEmbed_of_remap (P_tag : TagPartition M) {kinds : ZFSet.{u}}
    (hkm : kinds ∈ M.carrier) (n : ℕ)
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    (hmono : ∀ j ∈ δ, ∀ a ∈ B₀.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
      ∀ e' ∈ entries M.carrier true,
      PairTest f₀ j a u e e' →
      PairTest f₁ j (apply emb.fn a) (remapCondAt P_tag kinds n u)
        (remapEntryAt P_tag kinds n j e) (remapEntryAt P_tag kinds n j e'))
    (hpt_dom : ∀ j ∈ δ, ∀ a ∈ B₀.P, ∀ u ∈ C.pool j, ∀ e e',
      PairTest f₀ j a u e e' →
      e ∈ entries M.carrier true ∧ e' ∈ entries M.carrier true)
    (hincompat : ∀ x ∈ I₀.poset.P, ∀ y ∈ I₀.poset.P,
      ¬ I₀.poset.Compat x y →
      ¬ I₁.poset.Compat (apply (remapGraph P_tag kinds n I₀ I₁ emb.fn) x)
        (apply (remapGraph P_tag kinds n I₀ I₁ emb.fn) y))
    (hred : ∀ y ∈ I₁.poset.P, ∃ x ∈ I₀.poset.P,
      ∀ z ∈ I₀.poset.P, I₀.poset.Le z x →
        I₁.poset.Compat (apply (remapGraph P_tag kinds n I₀ I₁ emb.fn) z) y) :
    CompleteEmbedding I₀.poset I₁.poset where
  fn := remapGraph P_tag kinds n I₀ I₁ emb.fn
  fn_mem := remapGraph_mem P_tag hkm n I₀ I₁ emb
  isFunc := remapGraph_func P_tag hkm n I₀ I₁ emb
  mono := by
    intro x hx y hy hxy
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [apply_remapGraph P_tag hkm n I₀ I₁ emb ha hu,
        apply_remapGraph P_tag hkm n I₀ I₁ emb hb hv]
    have ⟨_, _, _, _, hba, hdom, hpt⟩ := I₀.le_iff.mp hxy
    have hrem_u := mem_pool.mpr (valid_remapCondAt P_tag hkm n (mem_pool.mp hu) I₀.mem)
    have hrem_v := mem_pool.mpr (valid_remapCondAt P_tag hkm n (mem_pool.mp hv) I₀.mem)
    refine I₁.le_iff.mpr ⟨emb.apply_mem_P ha, hrem_u, emb.apply_mem_P hb, hrem_v,
      emb.mono a ha b hb hba, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · rw [dom_remapCondAt P_tag kinds n (mem_pool.mp hu).fn]
      rw [dom_remapCondAt P_tag kinds n (mem_pool.mp hv).fn] at hj
      exact hdom hj
    · rw [dom_remapCondAt P_tag kinds n (mem_pool.mp hv).fn] at hj
      have hjδ := (mem_pool.mp hv).bound hj
      have hju := hdom hj
      have huj_m : restrict u j ∈ C.pool j :=
        mem_pool.mpr ((mem_pool.mp hu).cut (TransitiveModel.trans I₀.mem hjδ))
      have ht := hpt j hj
      obtain ⟨he, he'⟩ := hpt_dom j hjδ a ha (restrict u j) huj_m _ _ ht
      rw [restrict_remapCondAt P_tag kinds n (mem_pool.mp hu).fn (j := j),
          apply_remapCondAt P_tag kinds n (mem_pool.mp hu).fn hju,
          apply_remapCondAt P_tag kinds n (mem_pool.mp hv).fn hj]
      exact hmono j hjδ a ha (restrict u j) huj_m _ he _ he' ht
  map_one := by
    have h0u : (∅ : ZFSet.{u}) ∈ C.pool δ := mem_pool.mpr (C.empty_valid δ)
    change apply (remapGraph P_tag kinds n I₀ I₁ emb.fn) (ZFSet.pair B₀.one ∅) =
      ZFSet.pair B₁.one ∅
    rw [apply_remapGraph P_tag hkm n I₀ I₁ emb B₀.one_mem_P h0u, emb.map_one]
    congr 1
    exact ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨_, _, h0, _⟩ := (mem_remapCondAt (C.empty_valid δ).fn).mp hz
        exact (ZFSet.notMem_empty _ h0).elim,
      fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  incompat := hincompat
  reduction := hred

/-- Exact commutativity of `remapGraph` across arities `n → n + k → n + k + r`
via `remapCondAt_absorb_left` and base-embedding commutativity. -/
theorem remapEmbed_comm (P_tag : TagPartition M) {kinds : ZFSet.{u}}
    (hkm : kinds ∈ M.carrier)
    {B₂ : ForcingPoset M.carrier} {f₂ : ZFSet.{u}}
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ) (I₂ : PairIter C B₂ f₂ δ)
    (e₀₁ : CompleteEmbedding B₀ B₁) (e₁₂ : CompleteEmbedding B₁ B₂)
    (e₀₂ : CompleteEmbedding B₀ B₂)
    (he_comm : ∀ a ∈ B₀.P, apply e₀₂.fn a = apply e₁₂.fn (apply e₀₁.fn a))
    (n k : ℕ) {p : ZFSet.{u}} (hp : p ∈ I₀.poset.P) :
    apply (remapGraph P_tag kinds n I₀ I₂ e₀₂.fn) p =
      apply (remapGraph P_tag kinds (n + k) I₁ I₂ e₁₂.fn)
        (apply (remapGraph P_tag kinds n I₀ I₁ e₀₁.fn) p) := by
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  have hrem := mem_pool.mpr (valid_remapCondAt P_tag hkm n (mem_pool.mp hu) I₀.mem)
  rw [apply_remapGraph P_tag hkm n I₀ I₂ e₀₂ ha hu,
      apply_remapGraph P_tag hkm n I₀ I₁ e₀₁ ha hu,
      apply_remapGraph P_tag hkm (n + k) I₁ I₂ e₁₂ (e₀₁.apply_mem_P ha) hrem,
      he_comm a ha,
      (remapCondAt_absorb_left P_tag kinds (Nat.le_add_right n k) (mem_pool.mp hu).fn).symm,
      remapCondAt_idem P_tag kinds (n + k)
        (isFunction_remapCondAt P_tag kinds n (mem_pool.mp hu).fn)]

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
