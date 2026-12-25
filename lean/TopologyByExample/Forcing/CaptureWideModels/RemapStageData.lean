/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapSucc
public import TopologyByExample.Forcing.CaptureWideModels.RemapLimitReduction
public import TopologyByExample.Forcing.CaptureWideModels.SafePairIter
public import TopologyByExample.Forcing.CaptureWideModels.WideStage
public import TopologyByExample.Forcing.CaptureTheta.TowerStep

/-!
# Unified `RemapStageData` tower invariant and limit closure

Generalizes `PairStageData` (`WideStage.lean`) from `padRightEmbedLift`
(identity on condition coordinates) to the coordinate-wise guide-preserving
remapping `remapGraph P_tag kinds (n + 1)` covering all three coordinate types
(`tree = 0`, `fan = 1`, `borel = 2`):

1. `RemapStageData`: the stage bundle at cut `δ ⊆ s.base.κ` carrying
   `kinds`, `books`, `iters`, `books_earlier`, `cccs`, `mix`, `pt_dom`,
   `test_mono`, `incompat_pres`, `reduction_pres`, and `answers`.
2. `RemapStageData.emb` and `RemapStageData.emb_comm`: complete embeddings
   `(S.iters n).poset ↪ (S.iters (n + k)).poset` with `emb n 0 = id` and
   `emb n (k + 1) = remapGraph P_tag kinds (n + 1)`, commuting across all
   `n, k, r : ℕ`.
3. `RemapStageData.zero`: unconditional base stage `δ = ∅`.
4. `RemapStageData.limit_cf_omega`: unconditional closure at any `cf(δ) = ω`
   limit cut via `pair_limit_ccc_of_earlier_books'`,
   `incompat_pres_limit_remap`, and `reduction_pres_cf_omega_remap`.
5. `RemapStageData.limit_uncountable_cof`: unconditional closure at any
   limit cut of uncountable cofinality (including `δ = s.base.κ = ω₂`) using
   bounded supports of countable sets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-- The unified `PairIter` tower invariant at cut `δ ⊆ s.base.κ` using the
guide-preserving remapping `remapGraph P_tag kinds (n + 1)`. -/
structure RemapStageData (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (δ : ZFSet.{u}) where
  /-- Function recording coordinate kind (`0 = tree`, `1 = fan`, `2 = borel`)
  for each `j ∈ δ`. -/
  kinds : ZFSet.{u}
  /-- Membership of `kinds` in `s.middle.carrier`. -/
  kinds_mem : kinds ∈ s.middle.carrier
  /-- Iteration book for each arity `n : ℕ`. -/
  books : ℕ → ZFSet.{u}
  /-- Valid `PairIter` over `extraZeroLift s c n` at cut `δ`. -/
  iters : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ
  /-- Every proper prefix cut `j ∈ δ` has its restricted book in `M₀[G_prep ↾ j]`. -/
  books_earlier : ∀ n, ∀ j, ∀ _hj : j ∈ δ, ∀ hj₀ : j ∈ s.ground.carrier,
    restrict (books n) j ∈
      (Division.cut (hD := aleph2In_mem) hj₀
        (fun _ h ↦ (iters n).sub ((iters n).ord.isTransitive j ‹j ∈ δ› h))
        |>.earlier s.generic).carrier
  /-- Chain condition for every arity `n : ℕ`. -/
  cccs : ∀ n, HasCCC s.middle.carrier (iters n).poset
  /-- Segment mixing for every arity `n : ℕ`. -/
  mix : ∀ n, PairMixing (iters n)
  /-- Every `PairTest` compares entries in `entries s.middle.carrier true`. -/
  pt_dom : ∀ n, ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool j, ∀ e e',
    PairTest (books n) j a u e e' →
      e ∈ entries s.middle.carrier true ∧ e' ∈ entries s.middle.carrier true
  /-- Forward monotonicity of `PairTest` along `remapCondAt`/`remapEntryAt` at slice `n + 1`. -/
  test_mono : ∀ n k, ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool j,
    ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
    PairTest (books n) j a u e e' →
    PairTest (books (n + (k + 1))) j
      (apply (padRightEmbedLift s c n (k + 1)).fn a)
      (remapCondAt P_tag kinds (n + 1) u)
      (remapEntryAt P_tag kinds (n + 1) j e)
      (remapEntryAt P_tag kinds (n + 1) j e')
  /-- Preservation of incompatibility along `remapGraph P_tag kinds (n + 1)`. -/
  incompat_pres : ∀ n k, ∀ x ∈ (iters n).poset.P, ∀ y ∈ (iters n).poset.P,
    ¬ (iters n).poset.Compat x y →
    ¬ (iters (n + (k + 1))).poset.Compat
      (apply (remapGraph P_tag kinds (n + 1) (iters n) (iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)).fn) x)
      (apply (remapGraph P_tag kinds (n + 1) (iters n) (iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)).fn) y)
  /-- Reduction / predensity preservation along `remapGraph P_tag kinds (n + 1)`. -/
  reduction_pres : ∀ n k, ∀ y ∈ (iters (n + (k + 1))).poset.P,
    ∃ x ∈ (iters n).poset.P,
      ∀ z ∈ (iters n).poset.P, (iters n).poset.Le z x →
        (iters (n + (k + 1))).poset.Compat
          (apply (remapGraph P_tag kinds (n + 1) (iters n) (iters (n + (k + 1)))
            (padRightEmbedLift s c n (k + 1)).fn) z) y
  /-- Pure answers on every proper segment `m ⊆ j ∈ δ`. -/
  answers : ∀ n, ∀ j, ∀ hj : j ∈ δ,
    ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books n) m,
      m ⊆ j → PairIter.Answers J ((iters n).stage j hj)

namespace RemapStageData

/-- Complete embedding `(S.iters n).poset ↪ (S.iters (n + k)).poset` with
`emb n 0 = id` and `emb n (k + 1) = remapGraph P_tag S.kinds (n + 1)`. -/
def emb (S : RemapStageData s c P_tag δ) (n : ℕ) : (k : ℕ) →
    CompleteEmbedding (S.iters n).poset (S.iters (n + k)).poset
  | 0 => idCompleteEmbed (S.iters n).poset
  | k + 1 =>
    PairIter.completeEmbed_of_remap P_tag S.kinds_mem (n + 1)
      (S.iters n) (S.iters (n + (k + 1))) (padRightEmbedLift s c n (k + 1))
      (S.test_mono n k) (S.pt_dom n) (S.incompat_pres n k) (S.reduction_pres n k)

/-- `emb n 0` acts as the identity on `(S.iters n).poset.P`. -/
theorem apply_emb_zero (S : RemapStageData s c P_tag δ) (n : ℕ)
    {p : ZFSet.{u}} (hp : p ∈ (S.iters n).poset.P) :
    apply (S.emb n 0).fn p = p :=
  apply_idCompleteEmbed (S.iters n).poset hp

/-- `emb n (k + 1)` acts via `remapGraph P_tag S.kinds (n + 1)`. -/
theorem apply_emb_succ (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {p : ZFSet.{u}} (_hp : p ∈ (S.iters n).poset.P) :
    apply (S.emb n (k + 1)).fn p =
      apply (remapGraph P_tag S.kinds (n + 1) (S.iters n) (S.iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)).fn) p := rfl

/-- Exact commutativity of `S.emb` across all `n, k, r : ℕ`. -/
theorem emb_comm (S : RemapStageData s c P_tag δ) (n k r : ℕ)
    {p : ZFSet.{u}} (hp : p ∈ (S.iters n).poset.P) :
    apply (S.emb n (k + r)).fn p = apply (S.emb (n + k) r).fn (apply (S.emb n k).fn p) := by
  refine remap_comm_nat P_tag S.kinds_mem S.iters (padRightEmbedLift s c)
    (fun m a ha ↦ ?_) (fun m a b d hd ↦ ?_) S.emb
    (fun m q hq ↦ S.apply_emb_zero m hq)
    (fun m a _ hq ↦ S.apply_emb_succ m a hq)
    n k r hp
  · have hfn : (padRightEmbedLift s c m 0).fn = padZeroGraph c m 0 := rfl
    rw [hfn, apply_padZeroGraph c ha]
    have hf := c.forest.mem_power.mp ha
    exact CaptureTraces.func_ext (padRight_func c hf) hf fun i hi ↦ by
      obtain ⟨j, rfl⟩ := index_cases hi
      change apply (zfFinSeq (m + 0) fun r : Fin (m + 0) ↦
        if r.val < m then apply a (zfNat r.val) else rndBinSeqs) (zfNat j.val) = _
      rw [tuple_apply, ite_eq_left (by have := j.isLt; omega)]
  · have h1 : (padRightEmbedLift s c m (a + b)).fn = padZeroGraph c m (a + b) := rfl
    have h2 : (padRightEmbedLift s c m a).fn = padZeroGraph c m a := rfl
    have h3 : (padRightEmbedLift s c (m + a) b).fn = padZeroGraph c (m + a) b := rfl
    rw [h1, h2, h3, apply_padZeroGraph c hd, apply_padZeroGraph c hd,
        apply_padZeroGraph c (c.forest.mem_power.mpr (padRight_func c (c.forest.mem_power.mp hd))),
        StrongThetaTower.padRight_add hd]

/-- Every proper stage of `S.iters n` is `Safe`. -/
theorem safe_stages (S : RemapStageData s c P_tag δ) (n : ℕ) (j : ZFSet.{u}) (hj : j ∈ δ)
    (hj₀ : j ∈ s.ground.carrier) (hccc_j : HasCCC s.middle.carrier ((S.iters n).stage j hj).poset) :
    ((S.iters n).stage j hj).Safe :=
  pair_safe_of_book_in_earlier (M₀ := s.ground) s.generic isOrdinal_aleph2In
    (hi := hj₀)
    (fun _ h ↦ (S.iters n).sub ((S.iters n).ord.isTransitive j hj h))
    ((S.iters n).stage j hj) (S.books_earlier n j hj hj₀) hccc_j

/-- Helper: `remapCondAt P_tag kinds m ∅ = ∅`. -/
private theorem remapCondAt_empty_rs {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u})
    (m : ℕ) : remapCondAt P kinds m ∅ = ∅ :=
  have he : IsFunction (∅ : ZFSet.{u}) :=
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  ZFSet.ext fun z ↦
    ⟨fun hz ↦ by
        obtain ⟨_, _, h0, _⟩ := (mem_remapCondAt he).mp hz
        exact (ZFSet.notMem_empty _ h0).elim,
     fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩

/-- Unconditional base stage `δ = ∅` of `RemapStageData`. -/
def zero (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) : RemapStageData s c P_tag ∅ where
  kinds := ∅
  kinds_mem := empty_mem s.middle.carrier
  books := fun _ ↦ ∅
  iters := fun n ↦ PairIter.zero s.base (extraZeroLift s c n)
  books_earlier := fun _ _ hj _ ↦ (ZFSet.notMem_empty _ hj).elim
  cccs := (PairStageData.zero s c).cccs
  mix := fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  pt_dom := fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  test_mono := fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  incompat_pres := fun n k x hx y hy hnc hcomp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
    have hpool0 : ∀ {w : ZFSet.{u}}, w ∈ s.base.pool ∅ → w = ∅ := fun hw ↦
      ZFSet.ext fun z ↦ ⟨fun hz ↦ by
          obtain ⟨l, _, _, _, rfl⟩ := (mem_pool.mp hw).fn.1 z hz
          exact (ZFSet.notMem_empty l ((mem_pool.mp hw).bound (mem_dom.mpr ⟨_, hz⟩))).elim,
        fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    have hu0 := hpool0 hu; have hv0 := hpool0 hv; subst hu0 hv0
    rw [apply_remapGraph P_tag (empty_mem _) (n + 1) _ _ (padRightEmbedLift s c n (k + 1)) ha hu,
        apply_remapGraph P_tag (empty_mem _) (n + 1) _ _ (padRightEmbedLift s c n (k + 1)) hb hv,
        remapCondAt_empty_rs] at hcomp
    obtain ⟨z, hz, hzx, hzy⟩ := hcomp
    obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
    have hw0 := hpool0 hw; subst hw0
    have hab : (extraZeroLift s c n).Compat a b := by
      by_contra hab'
      exact (padRightEmbedLift s c n (k + 1)).incompat a ha b hb hab'
        ⟨d, hd, (PairIter.zero_le_iff _ _).mp hzx, (PairIter.zero_le_iff _ _).mp hzy⟩
    obtain ⟨d₀, hd₀, hda, hdb⟩ := hab
    exact hnc ⟨ZFSet.pair d₀ ∅, ZFSet.pair_mem_prod.mpr ⟨hd₀, hu⟩,
      (PairIter.zero_le_iff _ _).mpr hda, (PairIter.zero_le_iff _ _).mpr hdb⟩
  reduction_pres := fun n k y hy ↦ by
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
    have hpool0 : ∀ {w : ZFSet.{u}}, w ∈ s.base.pool ∅ → w = ∅ := fun hw ↦
      ZFSet.ext fun z ↦ ⟨fun hz ↦ by
          obtain ⟨l, _, _, _, rfl⟩ := (mem_pool.mp hw).fn.1 z hz
          exact (ZFSet.notMem_empty l ((mem_pool.mp hw).bound (mem_dom.mpr ⟨_, hz⟩))).elim,
        fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    have hv0 := hpool0 hv; subst hv0
    obtain ⟨a, ha, hred⟩ := (padRightEmbedLift s c n (k + 1)).reduction b hb
    refine ⟨ZFSet.pair a ∅, ZFSet.pair_mem_prod.mpr ⟨ha, hv⟩, fun z hz hza ↦ ?_⟩
    obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
    have hw0 := hpool0 hw; subst hw0
    obtain ⟨e, he, hed, heb⟩ := hred d hd ((PairIter.zero_le_iff _ _).mp hza)
    rw [apply_remapGraph P_tag (empty_mem _) (n + 1) _ _ (padRightEmbedLift s c n (k + 1)) hd hw,
        remapCondAt_empty_rs]
    exact ⟨ZFSet.pair e ∅, ZFSet.pair_mem_prod.mpr ⟨he, hv⟩,
      (PairIter.zero_le_iff _ _).mpr hed, (PairIter.zero_le_iff _ _).mpr heb⟩
  answers := fun _ _ hj ↦ (ZFSet.notMem_empty _ hj).elim

set_option linter.longDeclaration false in
/-- Unconditional closure of `RemapStageData` at any `cf(δ) = ω` limit cut. -/
@[nolint defsWithUnderscore]
def limit_cf_omega (kinds : ZFSet.{u}) (hkm : kinds ∈ s.middle.carrier)
    (books : ℕ → ZFSet.{u})
    (iters : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    (hzero : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
      ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
    (hsub_M₀ : ∀ j ∈ δ, j ∈ s.ground.carrier)
    (hδ₀ : δ ∈ s.ground.carrier)
    (hbook_δ : ∀ n, restrict (books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ₀ (iters n).sub |>.earlier s.generic).carrier)
    (hbooks_earlier : ∀ n, ∀ j, ∀ _hj : j ∈ δ, ∀ hj₀ : j ∈ s.ground.carrier,
      restrict (books n) j ∈
        (Division.cut (hD := aleph2In_mem) hj₀
          (fun _ h ↦ (iters n).sub ((iters n).ord.isTransitive j ‹j ∈ δ› h))
          |>.earlier s.generic).carrier)
    (hccc_ih : ∀ n, ∀ j, ∀ hj : j ∈ δ, HasCCC s.middle.carrier ((iters n).stage j hj).poset)
    (hmix : ∀ n, PairMixing (iters n))
    (hpt_dom : ∀ n, ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool j, ∀ e e',
      PairTest (books n) j a u e e' →
        e ∈ entries s.middle.carrier true ∧ e' ∈ entries s.middle.carrier true)
    (hmono : ∀ n k, ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool j,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books n) j a u e e' →
      PairTest (books (n + (k + 1))) j
        (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag kinds (n + 1) u)
        (remapEntryAt P_tag kinds (n + 1) j e)
        (remapEntryAt P_tag kinds (n + 1) j e'))
    (hincompat_ih : ∀ n k, ∀ j, ∀ hj : j ∈ δ,
      ∀ x ∈ ((iters n).stage j hj).poset.P, ∀ y ∈ ((iters n).stage j hj).poset.P,
      ¬ ((iters n).stage j hj).poset.Compat x y →
      ¬ ((iters (n + (k + 1))).stage j hj).poset.Compat
        (apply (remapGraph P_tag kinds (n + 1) ((iters n).stage j hj)
          ((iters (n + (k + 1))).stage j hj) (padRightEmbedLift s c n (k + 1)).fn) x)
        (apply (remapGraph P_tag kinds (n + 1) ((iters n).stage j hj)
          ((iters (n + (k + 1))).stage j hj) (padRightEmbedLift s c n (k + 1)).fn) y))
    (hred_ih : ∀ n k, ∀ j, ∀ hj : j ∈ δ,
      ∀ y ∈ ((iters (n + (k + 1))).stage j hj).poset.P,
      ∃ x ∈ ((iters n).stage j hj).poset.P,
        ∀ z ∈ ((iters n).stage j hj).poset.P, ((iters n).stage j hj).poset.Le z x →
          ((iters (n + (k + 1))).stage j hj).poset.Compat
            (apply (remapGraph P_tag kinds (n + 1) ((iters n).stage j hj)
              ((iters (n + (k + 1))).stage j hj) (padRightEmbedLift s c n (k + 1)).fn) z) y)
    (hanswers_ih : ∀ n, ∀ j, ∀ hj : j ∈ δ,
      ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books n) m,
        m ⊆ j → PairIter.Answers J ((iters n).stage j hj)) :
    RemapStageData s c P_tag δ :=
  let hcccs : ∀ n, HasCCC s.middle.carrier (iters n).poset := fun n ↦
    pair_limit_ccc_of_earlier_books' (M₀ := s.ground) s.generic isOrdinal_aleph2In
      (iters n) hzero hlim (hbooks_earlier n) hsub_M₀ (hccc_ih n)
  let hSafe : ∀ n, ∀ j, ∀ hj : j ∈ δ, ((iters n).stage j hj).Safe := fun n j hj ↦
    pair_safe_of_book_in_earlier (M₀ := s.ground) s.generic isOrdinal_aleph2In
      (hi := hsub_M₀ j hj)
      (fun _ h ↦ (iters n).sub ((iters n).ord.isTransitive j hj h))
      ((iters n).stage j hj) (hbooks_earlier n j hj (hsub_M₀ j hj)) (hccc_ih n j hj)
  let hSafeK : ∀ n, (iters n).Safe := fun n ↦
    pair_safe_of_book_in_earlier (M₀ := s.ground) s.generic isOrdinal_aleph2In
      (hi := hδ₀) (iters n).sub (iters n) (hbook_δ n) (hcccs n)
  { kinds := kinds
    kinds_mem := hkm
    books := books
    iters := iters
    books_earlier := hbooks_earlier
    cccs := hcccs
    mix := hmix
    pt_dom := hpt_dom
    test_mono := hmono
    incompat_pres := fun n k ↦
      PairIter.incompat_pres_limit_remap P_tag hkm (n + 1) (iters n) (iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)) hzero hlim (hincompat_ih n k)
    reduction_pres := fun n k ↦
      RemapLimitRed.reduction_pres_cf_omega_remap P_tag hkm (n + 1) (iters n) (iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)) (hmix n) (hSafeK n) (hSafe n) (hanswers_ih n)
        (hcccs n) hzero hlim hZ (hmono n k) (hpt_dom n) (hincompat_ih n k) (hred_ih n k)
    answers := hanswers_ih }

set_option linter.longDeclaration false in
/-- Unconditional closure of `RemapStageData` at any limit cut `δ` of
uncountable cofinality (in particular `δ = s.base.κ = ω₂`). -/
@[nolint defsWithUnderscore]
def limit_uncountable_cof (kinds : ZFSet.{u}) (hkm : kinds ∈ s.middle.carrier)
    (books : ℕ → ZFSet.{u})
    (iters : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    (hzero : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (hsub_M₀ : ∀ j ∈ δ, j ∈ s.ground.carrier)
    (hbooks_earlier : ∀ n, ∀ j, ∀ _hj : j ∈ δ, ∀ hj₀ : j ∈ s.ground.carrier,
      restrict (books n) j ∈
        (Division.cut (hD := aleph2In_mem) hj₀
          (fun _ h ↦ (iters n).sub ((iters n).ord.isTransitive j ‹j ∈ δ› h))
          |>.earlier s.generic).carrier)
    (hccc_ih : ∀ n, ∀ j, ∀ hj : j ∈ δ, HasCCC s.middle.carrier ((iters n).stage j hj).poset)
    (hmix : ∀ n, PairMixing (iters n))
    (hpt_dom : ∀ n, ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool j, ∀ e e',
      PairTest (books n) j a u e e' →
        e ∈ entries s.middle.carrier true ∧ e' ∈ entries s.middle.carrier true)
    (hmono : ∀ n k, ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool j,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books n) j a u e e' →
      PairTest (books (n + (k + 1))) j
        (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag kinds (n + 1) u)
        (remapEntryAt P_tag kinds (n + 1) j e)
        (remapEntryAt P_tag kinds (n + 1) j e'))
    (hincompat_ih : ∀ n k, ∀ j, ∀ hj : j ∈ δ,
      ∀ x ∈ ((iters n).stage j hj).poset.P, ∀ y ∈ ((iters n).stage j hj).poset.P,
      ¬ ((iters n).stage j hj).poset.Compat x y →
      ¬ ((iters (n + (k + 1))).stage j hj).poset.Compat
        (apply (remapGraph P_tag kinds (n + 1) ((iters n).stage j hj)
          ((iters (n + (k + 1))).stage j hj) (padRightEmbedLift s c n (k + 1)).fn) x)
        (apply (remapGraph P_tag kinds (n + 1) ((iters n).stage j hj)
          ((iters (n + (k + 1))).stage j hj) (padRightEmbedLift s c n (k + 1)).fn) y))
    (hred_ih : ∀ n k, ∀ j, ∀ hj : j ∈ δ,
      ∀ y ∈ ((iters (n + (k + 1))).stage j hj).poset.P,
      ∃ x ∈ ((iters n).stage j hj).poset.P,
        ∀ z ∈ ((iters n).stage j hj).poset.P, ((iters n).stage j hj).poset.Le z x →
          ((iters (n + (k + 1))).stage j hj).poset.Compat
            (apply (remapGraph P_tag kinds (n + 1) ((iters n).stage j hj)
              ((iters (n + (k + 1))).stage j hj) (padRightEmbedLift s c n (k + 1)).fn) z) y)
    (hanswers_ih : ∀ n, ∀ j, ∀ hj : j ∈ δ,
      ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books n) m,
        m ⊆ j → PairIter.Answers J ((iters n).stage j hj)) :
    RemapStageData s c P_tag δ :=
  let hcccs : ∀ n, HasCCC s.middle.carrier (iters n).poset := fun n ↦
    pair_limit_ccc_of_earlier_books' (M₀ := s.ground) s.generic isOrdinal_aleph2In
      (iters n) hzero hlim (hbooks_earlier n) hsub_M₀ (hccc_ih n)
  { kinds := kinds
    kinds_mem := hkm
    books := books
    iters := iters
    books_earlier := hbooks_earlier
    cccs := hcccs
    mix := hmix
    pt_dom := hpt_dom
    test_mono := hmono
    incompat_pres := fun n k ↦
      PairIter.incompat_pres_limit_remap P_tag hkm (n + 1) (iters n) (iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)) hzero hlim (hincompat_ih n k)
    reduction_pres := fun n k y hy ↦ by
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
      have hvv := mem_pool.mp hv
      have hdm : dom v ∈ s.middle.carrier := dom_mem hvv.mem
      have hds : dom v ⊆ δ := fun l hl ↦ hvv.bound hl
      have hdc : IsCountableIn s.middle.carrier (dom v) := by
        obtain ⟨_, _, _, hc⟩ := (mem_assignments s.base.sys.coords).mp
          (ZFSet.mem_sep.mp hvv.pattern).1
        have hgd : dom (guide v s.base.indices) = dom v := by
          ext l; simp only [mem_dom, pair_mem_guide]
          constructor
          · rintro ⟨m, hm, ξ, hξ⟩; exact ⟨ZFSet.pair m ξ, hξ⟩
          · rintro ⟨e, he⟩
            obtain ⟨_, he_ent⟩ := ZFSet.pair_mem_prod.mp (hvv.sub he)
            obtain ⟨m, hm, ξ, _, rfl⟩ := ZFSet.mem_prod.mp he_ent
            exact ⟨m, hm, ξ, he⟩
        rwa [← hgd]
      obtain ⟨j, hj, hbound⟩ := hcof (dom v) hdm hds hdc
      have hvj : v ∈ s.base.pool j :=
        mem_pool.mpr ⟨hvv.mem, hvv.sub, hvv.fn, fun l hl ↦ hbound l hl, hvv.pattern⟩
      obtain ⟨x, hx, hred⟩ := hred_ih n k j hj (ZFSet.pair b v)
        (ZFSet.pair_mem_prod.mpr ⟨hb, hvj⟩)
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
      have huj : u ∈ s.base.pool δ :=
        mem_pool.mpr ((mem_pool.mp hu).mono ((iters n).ord.isTransitive j hj))
      refine ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, huj⟩, fun z hz hzx ↦ ?_⟩
      obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
      have hjM : j ∈ s.middle.carrier := TransitiveModel.trans (iters n).mem hj
      have hwj : restrict w j ∈ s.base.pool j := mem_pool.mpr ((mem_pool.mp hw).cut hjM)
      have hzx' := (iters n).le_iff.mp hzx
      have hres_u : restrict u j = u :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
          obtain ⟨l, η, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
          exact pair_mem_restrict.mpr ⟨hz, (mem_pool.mp hu).bound (mem_dom.mpr ⟨η, hz⟩)⟩⟩
      have hle_j : ((iters n).stage j hj).poset.Le
          (ZFSet.pair d (restrict w j)) (ZFSet.pair a u) :=
        ((iters n).stage j hj).le_iff.mpr ⟨hd, hwj, ha, hu, hzx'.2.2.2.2.1,
          hres_u ▸ hzx'.2.2.2.2.2.cut (mem_pool.mp hw).fn (mem_pool.mp hu).fn
            ((iters n).ord.mem hj)⟩
      obtain ⟨q, hq, hq1, hq2⟩ := hred _ (ZFSet.pair_mem_prod.mpr ⟨hd, hwj⟩) hle_j
      rw [apply_remapGraph P_tag hkm (n + 1) _ _ (padRightEmbedLift s c n (k + 1)) hd hwj] at hq1
      have hrw := mem_pool.mpr (valid_remapCondAt P_tag hkm (n + 1) (mem_pool.mp hw)
        (iters n).mem)
      have hres_rw : restrict (remapCondAt P_tag kinds (n + 1) w) j =
          remapCondAt P_tag kinds (n + 1) (restrict w j) :=
        restrict_remapCondAt P_tag kinds (n + 1) (mem_pool.mp hw).fn
      have hagree : ∀ l x y, l ∉ j →
          ZFSet.pair l x ∈ guide (remapCondAt P_tag kinds (n + 1) w) s.base.indices →
          ZFSet.pair l y ∈ guide v s.base.indices → x = y := fun l _ _ _ _ h2 ↦
        (ZFSet.mem_irrefl j ((hbound l (Filling.pair_mem_pairSep.mp h2).1) |> fun hl ↦ by
          exfalso; exact ‹l ∉ j› hl)).elim
      rw [apply_remapGraph P_tag hkm (n + 1) (iters n) (iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)) hd hw]
      refine (iters (n + (k + 1))).compat_of_prefix_compat hj
        (apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc hd) hb
        (mem_pool.mp hrw) hvv hagree ?_
      have hres_v : restrict v j = v :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
          obtain ⟨l, η, rfl⟩ := hvv.fn.1 z hz
          exact pair_mem_restrict.mpr ⟨hz, hbound l (mem_dom.mpr ⟨η, hz⟩)⟩⟩
      rw [hres_rw, hres_v]
      exact ⟨q, hq, hq1, hq2⟩
    answers := hanswers_ih }

end RemapStageData

end TopologyByExample.Forcing.CaptureWideModels
