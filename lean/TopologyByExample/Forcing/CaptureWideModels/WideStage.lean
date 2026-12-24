/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitReadAssemble
public import TopologyByExample.Forcing.CaptureWideModels.LimitInduced
public import TopologyByExample.Forcing.CaptureWideModels.SafePairIter

/-!
# Stage invariant and unconditional limit closure for `PairIter` towers

We define `PairStageData s c δ`, the clean stage bundle maintained along the
`ω₂`-length wide iteration over `s : WideSource` with ground construction
`c : Construction s.ground.carrier`, keeping `shift = 0` at every stage
(all `books n` are defined over `extraZeroLift s c n`):

1. `PairStageData.zero`: the empty stage `δ = ∅`, completely unconditional.
2. `PairStageData.emb`: the canonical complete embedding
   `(S.iters n).poset ↪ (S.iters (n + k)).poset` along `padRightEmbedLift`.
3. `PairStageData.limit_cf_omega`: unconditional closure of `PairStageData`
   at any `cf(δ) = ω` limit cut `δ`, combining:
   - `SafePairIter.pair_limit_ccc_of_earlier_books'` (`HasCCC`),
   - `LimitCutProofs.incompat_pres_limit` (`incompat_pres`),
   - `PairFuseRun.PairMixing.limit_answers` (`answers`),
   - `PairLimitReduction.reduction_pres_cf_omega` (`reduction_pres`),
   - `PairIter.padEmbed_cf_omega` (`emb`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

/-- The coherent `PairIter` tower invariant at cut `δ ⊆ s.base.κ`, with all
`books n` built over `extraZeroLift s c n` (`shift = 0`). -/
structure PairStageData (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (δ : ZFSet.{u}) where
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
  /-- Every `PairTest` preserves the guide index. -/
  guide_fixed : ∀ n, PairIter.GuideFixed (iters n)
  /-- Forward monotonicity of `PairTest` along `padRightEmbedLift`. -/
  test_mono : ∀ n k, ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u e e',
    PairTest (books n) j a u e e' →
    PairTest (books (n + k)) j (apply (padRightEmbedLift s c n k).fn a) u e e'
  /-- Preservation of incompatibility along `padGraph`. -/
  incompat_pres : ∀ n k, ∀ x ∈ (iters n).poset.P, ∀ y ∈ (iters n).poset.P,
    ¬ (iters n).poset.Compat x y →
    ¬ (iters (n + k)).poset.Compat
      (apply (PairIter.padGraph (iters n) (iters (n + k)) (padRightEmbedLift s c n k).fn) x)
      (apply (PairIter.padGraph (iters n) (iters (n + k)) (padRightEmbedLift s c n k).fn) y)
  /-- Reduction / predensity preservation along `padGraph`. -/
  reduction_pres : ∀ n k, ∀ y ∈ (iters (n + k)).poset.P,
    ∃ x ∈ (iters n).poset.P,
      ∀ z ∈ (iters n).poset.P, (iters n).poset.Le z x →
        (iters (n + k)).poset.Compat
          (apply (PairIter.padGraph (iters n) (iters (n + k)) (padRightEmbedLift s c n k).fn) z) y
  /-- Pure answers on every proper segment `m ⊆ j ∈ δ`. -/
  answers : ∀ n, ∀ j, ∀ hj : j ∈ δ,
    ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books n) m,
      m ⊆ j → PairIter.Answers J ((iters n).stage j hj)

namespace PairStageData

/-- Canonical complete embedding `(S.iters n).poset ↪ (S.iters (n + k)).poset`
along `padRightEmbedLift`. -/
def emb (S : PairStageData s c δ) (n k : ℕ) :
    CompleteEmbedding (S.iters n).poset (S.iters (n + k)).poset :=
  PairIter.completeEmbed_of_pad (S.iters n) (S.iters (n + k)) (padRightEmbedLift s c n k)
    (S.test_mono n k) (S.incompat_pres n k) (S.reduction_pres n k)

/-- Every proper stage of `S.iters n` is `Safe`. -/
theorem safe_stages (S : PairStageData s c δ) (n : ℕ) (j : ZFSet.{u}) (hj : j ∈ δ)
    (hj₀ : j ∈ s.ground.carrier) (hccc_j : HasCCC s.middle.carrier ((S.iters n).stage j hj).poset) :
    ((S.iters n).stage j hj).Safe :=
  pair_safe_of_book_in_earlier (M₀ := s.ground) s.generic (isOrdinal_aleph2In)
    (hi := hj₀)
    (fun _ h ↦ (S.iters n).sub ((S.iters n).ord.isTransitive j hj h))
    ((S.iters n).stage j hj) (S.books_earlier n j hj hj₀) hccc_j

/-- Unconditional base stage `δ = ∅` of the `PairIter` tower over
`extraZeroLift s c n`. -/
def zero (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    PairStageData s c ∅ where
  books := fun _ ↦ ∅
  iters := fun n ↦ PairIter.zero s.base (extraZeroLift s c n)
  books_earlier := fun _ _ hj _ ↦ (ZFSet.notMem_empty _ hj).elim
  cccs := fun n ↦ by
    have hccc₀ := extraZeroLift_ccc s c n
    intro A hAm hanti
    have hproj_mem : ZFSet.sep (fun a ↦ ZFSet.pair a ∅ ∈ A) (extraZeroLift s c n).P ∈
        s.middle.carrier := by
      have _ := hAm; have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      exact sep_mem_of_definable (by zfdef) (extraZeroLift s c n).P_mem
    have hproj_ac : (extraZeroLift s c n).IsAntichain
        (ZFSet.sep (fun a ↦ ZFSet.pair a ∅ ∈ A) (extraZeroLift s c n).P) := by
      refine ⟨ZFSet.sep_subset, fun a ha b hb hne ⟨d, hd, hda, hdb⟩ ↦ ?_⟩
      have hpa := (ZFSet.mem_sep.mp ha).2
      have hpb := (ZFSet.mem_sep.mp hb).2
      have hne' : ZFSet.pair a ∅ ≠ ZFSet.pair b ∅ := fun h ↦ hne (ZFSet.pair_inj.mp h).1
      exact hanti.2 _ hpa _ hpb hne'
        ⟨ZFSet.pair d ∅, ZFSet.pair_mem_prod.mpr ⟨hd, mem_pool.mpr (s.base.empty_valid ∅)⟩,
          (PairIter.zero_le_iff s.base (extraZeroLift s c n)).mpr hda,
          (PairIter.zero_le_iff s.base (extraZeroLift s c n)).mpr hdb⟩
    have hcnt := hccc₀ _ hproj_mem hproj_ac
    let B := ZFSet.sep (fun a ↦ ZFSet.pair a ∅ ∈ A) (extraZeroLift s c n).P
    let f := ZFSet.pairSep (fun p a ↦ p = ZFSet.pair a ∅) A B
    have hfm : f ∈ s.middle.carrier := by
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      exact pairSep_mem (by zfdef) hAm hproj_mem
    have hinj : HasInjectionIn s.middle.carrier A B := by
      refine ⟨f, hfm, ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ _ p₂ _ a _ h1 h2 ↦ ?_⟩
      · obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hp)
        have hu0 : u = ∅ := ZFSet.ext fun z ↦
          ⟨fun hz ↦ by
              obtain ⟨k, _, _, _, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
              exact (ZFSet.notMem_empty k ((mem_pool.mp hu).bound (mem_dom.mpr ⟨_, hz⟩))).elim,
           fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
        subst hu0
        exact ⟨a, Filling.pair_mem_pairSep.mpr ⟨hp, ZFSet.mem_sep.mpr ⟨ha, hp⟩, rfl⟩,
          fun a' ha' ↦ (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp ha').2.2).1.symm⟩
      · exact (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm
    exact isCountableIn_of_hasInjectionIn (M := s.middle.carrier) hAm hproj_mem hinj hcnt
  mix := fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  guide_fixed := fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  test_mono := fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  incompat_pres := fun n k x hx y hy hnc hcomp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
    have hu0 : u = ∅ := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨l, _, _, _, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
          exact (ZFSet.notMem_empty l ((mem_pool.mp hu).bound (mem_dom.mpr ⟨_, hz⟩))).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    have hv0 : v = ∅ := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨l, _, _, _, rfl⟩ := (mem_pool.mp hv).fn.1 z hz
          exact (ZFSet.notMem_empty l ((mem_pool.mp hv).bound (mem_dom.mpr ⟨_, hz⟩))).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    subst hu0 hv0
    rw [PairIter.apply_padGraph _ _ (padRightEmbedLift s c n k) ha hu,
      PairIter.apply_padGraph _ _ (padRightEmbedLift s c n k) hb hv] at hcomp
    obtain ⟨z, hz, hzx, hzy⟩ := hcomp
    obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
    have hw0 : w = ∅ := ZFSet.ext fun q ↦
      ⟨fun hq ↦ by
          obtain ⟨l, _, _, _, rfl⟩ := (mem_pool.mp hw).fn.1 q hq
          exact (ZFSet.notMem_empty l ((mem_pool.mp hw).bound (mem_dom.mpr ⟨_, hq⟩))).elim,
       fun hq ↦ (ZFSet.notMem_empty q hq).elim⟩
    subst hw0
    have hdx := (PairIter.zero_le_iff s.base (extraZeroLift s c (n + k))).mp hzx
    have hdy := (PairIter.zero_le_iff s.base (extraZeroLift s c (n + k))).mp hzy
    have hab : (extraZeroLift s c n).Compat a b := by
      by_contra hab'
      exact (padRightEmbedLift s c n k).incompat a ha b hb hab' ⟨d, hd, hdx, hdy⟩
    obtain ⟨d₀, hd₀, hda, hdb⟩ := hab
    exact hnc ⟨ZFSet.pair d₀ ∅, ZFSet.pair_mem_prod.mpr ⟨hd₀, hu⟩,
      (PairIter.zero_le_iff s.base (extraZeroLift s c n)).mpr hda,
      (PairIter.zero_le_iff s.base (extraZeroLift s c n)).mpr hdb⟩
  reduction_pres := fun n k y hy ↦ by
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
    have hv0 : v = ∅ := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨l, _, _, _, rfl⟩ := (mem_pool.mp hv).fn.1 z hz
          exact (ZFSet.notMem_empty l ((mem_pool.mp hv).bound (mem_dom.mpr ⟨_, hz⟩))).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    subst hv0
    obtain ⟨a, ha, hred⟩ := (padRightEmbedLift s c n k).reduction b hb
    refine ⟨ZFSet.pair a ∅, ZFSet.pair_mem_prod.mpr ⟨ha, hv⟩, fun z hz hza ↦ ?_⟩
    obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
    have hw0 : w = ∅ := ZFSet.ext fun q ↦
      ⟨fun hq ↦ by
          obtain ⟨l, _, _, _, rfl⟩ := (mem_pool.mp hw).fn.1 q hq
          exact (ZFSet.notMem_empty l ((mem_pool.mp hw).bound (mem_dom.mpr ⟨_, hq⟩))).elim,
       fun hq ↦ (ZFSet.notMem_empty q hq).elim⟩
    subst hw0
    have hda := (PairIter.zero_le_iff s.base (extraZeroLift s c n)).mp hza
    obtain ⟨e, he, hed, heb⟩ := hred d hd hda
    rw [PairIter.apply_padGraph _ _ (padRightEmbedLift s c n k) hd hw]
    exact ⟨ZFSet.pair e ∅, ZFSet.pair_mem_prod.mpr ⟨he, hv⟩,
      (PairIter.zero_le_iff s.base (extraZeroLift s c (n + k))).mpr hed,
      (PairIter.zero_le_iff s.base (extraZeroLift s c (n + k))).mpr heb⟩
  answers := fun _ _ hj ↦ (ZFSet.notMem_empty _ hj).elim

set_option linter.longDeclaration false in
/-- Unconditional closure of `PairStageData` at any `cf(δ) = ω` limit cut `δ`:
given a valid `PairIter` family at `δ` whose proper prefixes all satisfy
`PairStageData` (with `books_earlier`, `cccs`, `mix`, `guide_fixed`,
`test_mono`, `incompat_pres`, `reduction_pres`, `answers`), all ten fields
hold at `δ` unconditionally. -/
def limit_cf_omega (books : ℕ → ZFSet.{u})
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
    (hguide : ∀ n, PairIter.GuideFixed (iters n))
    (hmono : ∀ n k, ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u e e',
      PairTest (books n) j a u e e' →
      PairTest (books (n + k)) j (apply (padRightEmbedLift s c n k).fn a) u e e')
    (hincompat_ih : ∀ n k, ∀ j, ∀ hj : j ∈ δ,
      ∀ x ∈ ((iters n).stage j hj).poset.P, ∀ y ∈ ((iters n).stage j hj).poset.P,
      ¬ ((iters n).stage j hj).poset.Compat x y →
      ¬ ((iters (n + k)).stage j hj).poset.Compat
        (apply (PairIter.padGraph ((iters n).stage j hj) ((iters (n + k)).stage j hj)
          (padRightEmbedLift s c n k).fn) x)
        (apply (PairIter.padGraph ((iters n).stage j hj) ((iters (n + k)).stage j hj)
          (padRightEmbedLift s c n k).fn) y))
    (hred_ih : ∀ n k, ∀ j, ∀ hj : j ∈ δ,
      ∀ y ∈ ((iters (n + k)).stage j hj).poset.P,
      ∃ x ∈ ((iters n).stage j hj).poset.P,
        ∀ z ∈ ((iters n).stage j hj).poset.P, ((iters n).stage j hj).poset.Le z x →
          ((iters (n + k)).stage j hj).poset.Compat
            (apply (PairIter.padGraph ((iters n).stage j hj) ((iters (n + k)).stage j hj)
              (padRightEmbedLift s c n k).fn) z) y)
    (hanswers_ih : ∀ n, ∀ j, ∀ hj : j ∈ δ,
      ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books n) m,
        m ⊆ j → PairIter.Answers J ((iters n).stage j hj)) :
    PairStageData s c δ :=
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
  { books := books
    iters := iters
    books_earlier := hbooks_earlier
    cccs := hcccs
    mix := hmix
    guide_fixed := hguide
    test_mono := hmono
    incompat_pres := fun n k ↦
      PairIter.incompat_pres_limit (iters n) (iters (n + k)) (padRightEmbedLift s c n k)
        hzero hlim (hincompat_ih n k)
    reduction_pres := fun n k ↦
      PairIter.reduction_pres_cf_omega (iters n) (iters (n + k)) (padRightEmbedLift s c n k)
        (hmix n) (hSafeK n) (hSafe n) (hanswers_ih n) (hcccs n) (hguide n)
        hzero hlim hZ (hmono n k) (hincompat_ih n k) (hred_ih n k)
    answers := hanswers_ih }

end PairStageData

end TopologyByExample.Forcing.CaptureWideModels
