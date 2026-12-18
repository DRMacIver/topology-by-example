/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.Spaces.DoubledBaireMillerSet
public import TopologyByExample.Spaces.SparseTwin010
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.Lemma

/-!
# `TopologyByExample.Spaces.LeafBundle022`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.AsymmetricBaireMillerSet
section _Consolidated_001

/-!
# An asymmetric Baire Miller biconnected set under CH

Under the continuum hypothesis, we augment the Baire-Miller transfinite recursion of
`TopologyByExample.Spaces.DoubledBaireMillerSet` with an `ω₁`-enumeration of all functions
`g : seed → MillerPlane.carrier`, adding a countable anti-homogeneity sequence (and at most one
banned point) at each stage so that no self-homeomorphism can carry a fixed seed point `p₀` to a
second fixed seed point `p₁`.

The resulting planar subspace `AsymmetricBaireMillerSet` (defaulting to `∅` when CH fails) is,
under CH, a nondegenerate, $T_1$, metrizable, second-countable, separable, perfectly normal,
paracompact, Lindelöf, Baire, non-completely-metrizable, biconnected, dispersion-free (Lipham)
space with a countable dispersion set that is neither $\sigma$-compact, nor locally connected,
nor homogeneous (hence also not countable dense homogeneous).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.AsymmetricBaireMiller

open MillerPlane MillerCH BaireMiller

/-- Two distinct fixed points in `seed`. -/
theorem exists_two_seed_points : ∃ p₀ ∈ seed, ∃ p₁ ∈ seed, p₀ ≠ p₁ := by
  have hne : verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨0, by norm_num⟩ ≠
      verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨1, by norm_num⟩ := by
    intro h
    have h2 : (0 : ℝ) = 1 := congrArg (fun p : carrier ↦ p.val.2) h
    norm_num at h2
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdisj⟩ := t2_separation hne
  obtain ⟨p₀, hp₀S, hp₀U⟩ := seed_dense.exists_mem_open hUo ⟨_, h0U⟩
  obtain ⟨p₁, hp₁S, hp₁V⟩ := seed_dense.exists_mem_open hVo ⟨_, h1V⟩
  exact ⟨p₀, hp₀S, p₁, hp₁S, fun h ↦ disjoint_left.mp hdisj hp₀U (h ▸ hp₁V)⟩

/-- First distinguished seed point. -/
def p₀ : carrier := exists_two_seed_points.choose

theorem p₀_mem_seed : p₀ ∈ seed := exists_two_seed_points.choose_spec.1

/-- Second distinguished seed point, distinct from `p₀`. -/
def p₁ : carrier := exists_two_seed_points.choose_spec.2.choose

theorem p₁_mem_seed : p₁ ∈ seed := exists_two_seed_points.choose_spec.2.choose_spec.1

theorem p₀_ne_p₁ : p₀ ≠ p₁ := exists_two_seed_points.choose_spec.2.choose_spec.2

/-- There are at most continuum many functions `seed → carrier`. -/
theorem cardinal_seed_maps : #(seed → carrier) ≤ 𝔠 := by
  have hseed : #seed ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr seed_countable
  have hcar : #carrier ≤ 𝔠 := by
    have hR2 : #(ℝ × ℝ) = 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real,
        Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
    exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans hR2.le
  have hpow : #(seed → carrier) = #carrier ^ #seed := by
    simpa only [Cardinal.lift_id] using Cardinal.mk_arrow seed carrier
  rw [hpow]
  calc #carrier ^ #seed ≤ 𝔠 ^ #seed := Cardinal.power_le_power_right hcar
    _ ≤ 𝔠 ^ ℵ₀ :=
      Cardinal.power_le_power_left
        (ne_of_gt (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_continuum)) hseed
    _ = 𝔠 := by
      rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]

/-- Under CH, `seed → carrier` admits an `OmegaOne`-indexed enumeration. -/
theorem exists_map_enumeration (hCH : continuum.{0} = aleph 1) :
    ∃ enumMap : OmegaOne → (seed → carrier), Function.Surjective enumMap := by
  have : Nonempty (seed → carrier) := ⟨fun _ ↦ p₀⟩
  have hc : #(seed → carrier) ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_seed_maps
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Predicate: `g : seed → carrier` has a limit along `seed` at `x ∈ carrier`. -/
def HasSeedLim (g : seed → carrier) (x : carrier) : Prop :=
  ∃ y : carrier, Tendsto g (Filter.comap (Subtype.val : seed → carrier) (𝓝 x)) (𝓝 y)

/-- Chosen limit of `g` at `x` when `HasSeedLim g x` holds. -/
def seedLim (g : seed → carrier) (x : carrier) : carrier := by
  classical
  exact if h : HasSeedLim g x then h.choose else p₀

theorem tendsto_seedLim {g : seed → carrier} {x : carrier} (h : HasSeedLim g x) :
    Tendsto g (Filter.comap (Subtype.val : seed → carrier) (𝓝 x)) (𝓝 (seedLim g x)) := by
  simp only [seedLim, h, ↓reduceDIte]
  exact h.choose_spec

theorem comap_seed_nhds_neBot (x : carrier) :
    (Filter.comap (Subtype.val : seed → carrier) (𝓝 x)).NeBot := by
  rw [Filter.comap_neBot_iff]
  intro t ht
  obtain ⟨U, hUt, hUo, hxU⟩ := mem_nhds_iff.mp ht
  obtain ⟨s, hsS, hsU⟩ := seed_dense.exists_mem_open hUo ⟨x, hxU⟩
  exact ⟨⟨s, hsS⟩, hUt hsU⟩

/-- Anti-homogeneity step: given `g : seed → carrier`, countable `history` and `D`, choose a
sequence `antiSeq : ℕ → carrier` outside `seed`, `history`, and `⋃ r ∈ D, composant r`, and an
optional `banned : Option carrier` outside `seed ∪ D ∪ range antiSeq`, witnessing that no
self-homeomorphism fixing `p₀ ↦ p₁` can extend `g`. -/
theorem exists_anti_hom_step {ι : Type*} [Countable ι]
    (g : seed → carrier) (history : ι → LocalCurve seedPlane)
    {D : Set carrier} (hD : D.Countable) :
    ∃ (antiSeq : ℕ → carrier) (banned : Option carrier),
      (∀ n, antiSeq n ∉ seed) ∧
      (∀ n i, (antiSeq n).val ∉ (history i).curve) ∧
      (∀ n, ∀ r ∈ D, antiSeq n ∉ composant r) ∧
      (∀ b, banned = some b → b ∉ seed ∧ b ∉ D ∧ ∀ n, b ≠ antiSeq n) ∧
      (¬HasSeedLim g (antiSeq 0) ∨
        (∃ b, banned = some b ∧ HasSeedLim g (antiSeq 0) ∧ seedLim g (antiSeq 0) = b) ∨
        (antiSeq 0 ≠ antiSeq 1 ∧ HasSeedLim g (antiSeq 0) ∧ HasSeedLim g (antiSeq 1) ∧
          seedLim g (antiSeq 0) = seedLim g (antiSeq 1)) ∨
        (∀ n, dist (antiSeq n) p₀ < 1 / (n + 1 : ℝ) ∧
          HasSeedLim g (antiSeq n) ∧ seedLim g (antiSeq n) = antiSeq n)) := by
  have : CompactSpace carrier := isCompact_iff_compactSpace.mp isCompact_carrier
  let Forbidden : Set carrier :=
    seed ∪ (⋃ i, (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (history i).curve) ∪ (⋃ r ∈ D, composant r)
  have hMseed : IsMeagre seed := by
    have : seed = ⋃ s ∈ seed, ({s} : Set carrier) := by ext x; simp only [biUnion_of_singleton]
    rw [this]
    exact isMeagre_biUnion seed_countable fun s _ ↦ (isNowhereDense_singleton_carrier s).isMeagre
  have hMhist : IsMeagre (⋃ i, (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (history i).curve) :=
    isMeagre_iUnion fun i ↦ (isNowhereDense_localCurve (history i)).isMeagre
  have hMD : IsMeagre (⋃ r ∈ D, composant r) :=
    isMeagre_biUnion hD fun r _ ↦ indecomposable_carrier.isMeagre_composant r
  have hMF : IsMeagre Forbidden := (hMseed.union hMhist).union hMD
  have hnotF : ∀ {z}, z ∈ Forbiddenᶜ →
      z ∉ seed ∧ (∀ i, z.val ∉ (history i).curve) ∧ (∀ r ∈ D, z ∉ composant r) := by
    intro z hz
    refine ⟨fun hs ↦ hz (Or.inl (Or.inl hs)),
      fun i hi ↦ hz (Or.inl (Or.inr (mem_iUnion.mpr ⟨i, hi⟩))),
      fun r hr hrc ↦ hz (Or.inr (mem_biUnion hr hrc))⟩
  -- Case 1: some `z ∈ Forbiddenᶜ` has no limit for `g`.
  by_cases h1 : ∃ z ∈ Forbiddenᶜ, ¬HasSeedLim g z
  · obtain ⟨z, hz, hnolim⟩ := h1
    obtain ⟨hns, hnh, hnd⟩ := hnotF hz
    exact ⟨fun _ ↦ z, none, fun _ ↦ hns, fun _ ↦ hnh, fun _ ↦ hnd,
      (fun _ h ↦ by cases h), Or.inl hnolim⟩
  push Not at h1
  -- Case 2: some `z ∈ Forbiddenᶜ` maps outside `seed ∪ D ∪ {z}`.
  by_cases h2 : ∃ z ∈ Forbiddenᶜ, seedLim g z ∉ seed ∧ seedLim g z ∉ D ∧ seedLim g z ≠ z
  · obtain ⟨z, hz, hls, hld, hlz⟩ := h2
    obtain ⟨hns, hnh, hnd⟩ := hnotF hz
    exact ⟨fun _ ↦ z, some (seedLim g z), fun _ ↦ hns, fun _ ↦ hnh, fun _ ↦ hnd,
      fun b hb ↦ by cases hb; exact ⟨hls, hld, fun _ ↦ hlz⟩,
      Or.inr (Or.inl ⟨seedLim g z, rfl, h1 z hz, rfl⟩)⟩
  push Not at h2
  -- Case 3: `seedLim g` is not injective on `Forbiddenᶜ`.
  by_cases h3 : ∃ z₁ ∈ Forbiddenᶜ, ∃ z₂ ∈ Forbiddenᶜ, z₁ ≠ z₂ ∧ seedLim g z₁ = seedLim g z₂
  · obtain ⟨z₁, hz₁, z₂, hz₂, hne, heq⟩ := h3
    obtain ⟨hns₁, hnh₁, hnd₁⟩ := hnotF hz₁
    obtain ⟨hns₂, hnh₂, hnd₂⟩ := hnotF hz₂
    refine ⟨fun n ↦ if n = 0 then z₁ else z₂, none,
      fun n ↦ by dsimp only; split_ifs <;> assumption,
      fun n ↦ by dsimp only; split_ifs <;> assumption,
      fun n ↦ by dsimp only; split_ifs <;> assumption,
      (fun _ h ↦ by cases h),
      Or.inr (Or.inr (Or.inl ⟨by simp [hne], by simp [h1 z₁ hz₁], by simp [h1 z₂ hz₂],
        by simp [heq]⟩))⟩
  push Not at h3
  -- Case 4: `seedLim g` is injective on `Forbiddenᶜ`, so the preimage `E` of `seed ∪ D`
  -- is countable; outside `E` every `z ∈ Forbiddenᶜ` satisfies `seedLim g z = z`.
  let E : Set carrier := {z ∈ Forbiddenᶜ | seedLim g z ∈ seed ∪ D}
  have hEcnt : E.Countable := by
    have : Countable (seed ∪ D : Set carrier) := (seed_countable.union hD).to_subtype
    have hinj : Function.Injective
        (fun z : E ↦ (⟨seedLim g z.val, z.property.2⟩ : (seed ∪ D : Set carrier))) := by
      intro z₁ z₂ heq
      apply Subtype.ext
      by_contra hne
      exact h3 z₁.val z₁.property.1 z₂.val z₂.property.1 hne (congrArg Subtype.val heq)
    exact Set.countable_coe_iff.mp hinj.countable
  have hME : IsMeagre E := by
    have : E = ⋃ z ∈ E, ({z} : Set carrier) := by ext x; simp only [biUnion_of_singleton]
    rw [this]
    exact isMeagre_biUnion hEcnt fun z _ ↦ (isNowhereDense_singleton_carrier z).isMeagre
  have hMFE : IsMeagre (Forbidden ∪ E) := hMF.union hME
  have hpick : ∀ n : ℕ, ∃ z : carrier, z ∈ (Forbidden ∪ E)ᶜ ∧ dist z p₀ < 1 / (n + 1 : ℝ) := by
    intro n
    have hpos : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
    obtain ⟨z, hznot, hzball⟩ := (dense_of_mem_residual hMFE).exists_mem_open
      Metric.isOpen_ball ⟨p₀, Metric.mem_ball_self hpos⟩
    exact ⟨z, hznot, Metric.mem_ball.mp hzball⟩
  choose antiSeq hantiNot hantiDist using hpick
  have hantiF : ∀ n, antiSeq n ∈ Forbiddenᶜ := fun n h ↦ hantiNot n (Or.inl h)
  have hantiFix : ∀ n, seedLim g (antiSeq n) = antiSeq n := fun n ↦ by
    by_contra hne
    have hmem : seedLim g (antiSeq n) ∈ seed ∪ D := by
      by_contra hnotSD
      rw [mem_union, not_or] at hnotSD
      exact hne (h2 (antiSeq n) (hantiF n) hnotSD.1 hnotSD.2)
    exact hantiNot n (Or.inr ⟨hantiF n, hmem⟩)
  refine ⟨antiSeq, none,
    fun n ↦ (hnotF (hantiF n)).1,
    fun n ↦ (hnotF (hantiF n)).2.1,
    fun n ↦ (hnotF (hantiF n)).2.2,
    (fun _ h ↦ by cases h),
    Or.inr (Or.inr (Or.inr fun n ↦ ⟨hantiDist n, h1 _ (hantiF n), hantiFix n⟩))⟩

/-- Output of one stage of the asymmetric Baire-Miller CH recursion. -/
structure AsymStage where
  /-- Fresh point chosen in the stage's separator. -/
  point : carrier
  /-- Fresh point chosen in the stage's Baire target. -/
  bairePoint : carrier
  /-- Countable anti-homogeneity sequence chosen for the stage's seed map. -/
  antiSeq : ℕ → carrier
  /-- Optional banned point (excluded from all future stages). -/
  banned : Option carrier
  /-- Local separating curve chosen for the stage's trace subset. -/
  curve : LocalCurve seedPlane
  /-- `point` lies outside the fixed seed. -/
  point_notMem_seed : point ∉ seed
  /-- `bairePoint` lies outside the fixed seed. -/
  bairePoint_notMem_seed : bairePoint ∉ seed
  /-- Every `antiSeq n` lies outside the fixed seed. -/
  antiSeq_notMem_seed : ∀ n, antiSeq n ∉ seed
  /-- `bairePoint` lies in a different composant from `point`. -/
  bairePoint_notMem_composant : bairePoint ∉ composant point

/-- All points contributed to the constructed set at a single stage. -/
def AsymStage.stagePts (s : AsymStage) : Set carrier :=
  insert s.point (insert s.bairePoint (range s.antiSeq))

theorem AsymStage.stagePts_countable (s : AsymStage) : s.stagePts.Countable :=
  ((countable_range s.antiSeq).insert s.bairePoint).insert s.point

theorem AsymStage.stagePts_disjoint_seed (s : AsymStage) : Disjoint s.stagePts seed := by
  rw [disjoint_left]
  rintro x (rfl | rfl | ⟨n, rfl⟩) hx
  · exact s.point_notMem_seed hx
  · exact s.bairePoint_notMem_seed hx
  · exact s.antiSeq_notMem_seed n hx

/-- All points whose composants are avoided by future stages (stage points plus optional banned
point). -/
def AsymStage.avoidPts (s : AsymStage) : Set carrier :=
  s.stagePts ∪ {b | s.banned = some b}

theorem AsymStage.avoidPts_countable (s : AsymStage) : s.avoidPts.Countable := by
  refine s.stagePts_countable.union ?_
  cases h : s.banned with
  | none =>
    have : {b | (none : Option carrier) = some b} = ∅ := by ext b; simp only [reduceCtorEq,
        ofPred_false, mem_empty_iff_false]
    rw [this]; exact countable_empty
  | some b₀ =>
    have : {b | (some b₀ : Option carrier) = some b} = {b₀} := by ext b; simp only [
        Option.some.injEq, ofPred_eq_eq_singleton', mem_singleton_iff, eq_comm]
    rw [this]; exact countable_singleton b₀

/-- One transfinite stage of the asymmetric Baire-Miller CH recursion. -/
theorem exists_asym_stage_step (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) (enumBaire : OmegaOne → BaireTarget)
    (enumMap : OmegaOne → (seed → carrier)) (a : OmegaOne)
    (old : ∀ b, b < a → AsymStage) :
    ∃ out : AsymStage,
      out.point.val ∈ (enumSep a).val ∧
      out.bairePoint ∈ (enumBaire a).val.1 ∧
      (∀ n, out.bairePoint ∈ (enumBaire a).val.2 n) ∧
      (∀ b (hb : b < a), ∀ x ∈ out.stagePts, x.val ∉ (old b hb).curve.curve) ∧
      (∀ b (hb : b < a), ∀ x ∈ out.stagePts, ∀ r ∈ (old b hb).avoidPts, x ∉ composant r) ∧
      (∀ c, out.banned = some c →
        c ∉ seed ∧ c ∉ out.stagePts ∧ ∀ b (hb : b < a), c ∉ (old b hb).stagePts) ∧
      (¬HasSeedLim (enumMap a) (out.antiSeq 0) ∨
        (∃ c, out.banned = some c ∧ HasSeedLim (enumMap a) (out.antiSeq 0) ∧
          seedLim (enumMap a) (out.antiSeq 0) = c) ∨
        (out.antiSeq 0 ≠ out.antiSeq 1 ∧ HasSeedLim (enumMap a) (out.antiSeq 0) ∧
          HasSeedLim (enumMap a) (out.antiSeq 1) ∧
          seedLim (enumMap a) (out.antiSeq 0) = seedLim (enumMap a) (out.antiSeq 1)) ∨
        (∀ n, dist (out.antiSeq n) p₀ < 1 / (n + 1 : ℝ) ∧
          HasSeedLim (enumMap a) (out.antiSeq n) ∧
          seedLim (enumMap a) (out.antiSeq n) = out.antiSeq n)) ∧
      Disjoint out.curve.curve
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
          (Subtype.val : carrier → ℝ × ℝ) '' out.stagePts ∪
          ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (old b.val b.property).stagePts) := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let B := enumSep a
  let δ := enumTrace a
  let T := enumBaire a
  let g := enumMap a
  let history : Iio a → LocalCurve seedPlane := fun b ↦ (old b.val b.property).curve
  let D : Set carrier := ⋃ b : Iio a, (old b.val b.property).avoidPts
  have hD : D.Countable := countable_iUnion fun b ↦ (old b.val b.property).avoidPts_countable
  obtain ⟨p, hpB, hpJ, hpD⟩ :=
    exists_fresh_point_of_localCurves B.property.1 B.property.2.1 B.property.2.2.1 B.property.2.2.2
      history hD
  have hp_notMem_seed : p ∉ seed := fun hpS ↦
    B.property.2.2.2.notMem_of_mem_left hpB (mem_image_of_mem _ hpS)
  obtain ⟨q, hqO, hqW, hq_notMem_seed, hqJ, hqD⟩ :=
    exists_baire_fresh_point T history (hD.insert p)
  have hq_not_p : q ∉ composant p := hqD p (mem_insert p D)
  obtain ⟨antiSeq, banned, hantiSeed, hantiJ, hantiD, hbanSpec, hantiCase⟩ :=
    exists_anti_hom_step g history ((hD.insert p).insert q)
  have hδc : δ.val.Countable := seed_countable.mono δ.property.1
  have hδΔ : (Subtype.val : carrier → ℝ × ℝ) '' δ.val ⊆ seedPlane := image_mono δ.property.1
  let curPts : Set carrier := insert p (insert q (range antiSeq))
  have hcurPts_cnt : curPts.Countable := ((countable_range antiSeq).insert q).insert p
  let H : Set (ℝ × ℝ) :=
    (Subtype.val : carrier → ℝ × ℝ) '' (seed \ δ.val) ∪
      (Subtype.val : carrier → ℝ × ℝ) '' curPts ∪
      ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (old b.val b.property).stagePts
  have hH : H.Countable :=
    (((seed_countable.mono sdiff_subset).image _).union (hcurPts_cnt.image _)).union
      (countable_iUnion fun b ↦ (old b.val b.property).stagePts_countable.image _)
  have hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ.val) H := by
    rw [disjoint_left]
    rintro _ ⟨r, hrδ, rfl⟩ hmem
    rcases hmem with (⟨s, ⟨_, hsnot⟩, hseq⟩ | ⟨x, hxcur, hxeq⟩) | hprev
    · exact hsnot (Subtype.val_injective hseq ▸ hrδ)
    · have hrS : x ∈ seed := Subtype.val_injective hxeq ▸ δ.property.1 hrδ
      rcases hxcur with rfl | rfl | ⟨n, rfl⟩
      · exact hp_notMem_seed hrS
      · exact hq_notMem_seed hrS
      · exact hantiSeed n hrS
    · obtain ⟨_, ⟨b, rfl⟩, x, hxb, hxeq⟩ := hprev
      have hrS : x ∈ seed := Subtype.val_injective hxeq ▸ δ.property.1 hrδ
      exact (old b.val b.property).stagePts_disjoint_seed.notMem_of_mem_left hxb hrS
  obtain ⟨x, l, r, c, d, hl, hr, hc, hcd, hd, hδdense⟩ := δ.property.2
  obtain ⟨J, hJH, _⟩ := exists_localCurve hδc hH hδH x hl hr hc hcd hd hδdense
  let out : AsymStage :=
    ⟨p, q, antiSeq, banned, J.mono hδΔ, hp_notMem_seed, hq_notMem_seed, hantiSeed, hq_not_p⟩
  refine ⟨out, hpB, hqO, hqW, ?_, ?_, ?_, hantiCase,
    by simpa only [out, AsymStage.stagePts, curPts, LocalCurve.curve_mono, H] using hJH⟩
  · intro b hb x hx
    rcases hx with rfl | rfl | ⟨n, rfl⟩
    · exact hpJ ⟨b, hb⟩
    · exact hqJ ⟨b, hb⟩
    · exact hantiJ n ⟨b, hb⟩
  · intro b hb x hx r hr
    have hrD : r ∈ D := mem_iUnion.mpr ⟨⟨b, hb⟩, hr⟩
    rcases hx with rfl | rfl | ⟨n, rfl⟩
    · exact hpD r hrD
    · exact hqD r (Or.inr hrD)
    · exact hantiD n r (Or.inr (Or.inr hrD))
  · intro c hc
    obtain ⟨hcS, hcDpq, hcAnti⟩ := hbanSpec c hc
    refine ⟨hcS, ?_, fun b hb hcb ↦ hcDpq (Or.inr (Or.inr (mem_iUnion.mpr ⟨⟨b, hb⟩, Or.inl hcb⟩)))⟩
    rintro (rfl | rfl | ⟨n, rfl⟩)
    · exact hcDpq (Or.inr (Or.inl rfl))
    · exact hcDpq (Or.inl rfl)
    · exact hcAnti n rfl

/-- The transfinite sequence of asymmetric Baire-Miller stages. -/
def asymStages (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) (enumMap : OmegaOne → (seed → carrier)) :
    OmegaOne → AsymStage :=
  wellFounded_lt.fix fun a old ↦
    (exists_asym_stage_step enumSep enumTrace enumBaire enumMap a old).choose

/-- Specification of `asymStages`. -/
theorem asymStages_spec (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) (enumMap : OmegaOne → (seed → carrier)) (a : OmegaOne) :
    let s := asymStages enumSep enumTrace enumBaire enumMap
    (s a).point.val ∈ (enumSep a).val ∧
      (s a).bairePoint ∈ (enumBaire a).val.1 ∧
      (∀ n, (s a).bairePoint ∈ (enumBaire a).val.2 n) ∧
      (∀ b < a, ∀ x ∈ (s a).stagePts, x.val ∉ (s b).curve.curve) ∧
      (∀ b < a, ∀ x ∈ (s a).stagePts, ∀ r ∈ (s b).avoidPts, x ∉ composant r) ∧
      (∀ c, (s a).banned = some c →
        c ∉ seed ∧ c ∉ (s a).stagePts ∧ ∀ b < a, c ∉ (s b).stagePts) ∧
      (¬HasSeedLim (enumMap a) ((s a).antiSeq 0) ∨
        (∃ c, (s a).banned = some c ∧ HasSeedLim (enumMap a) ((s a).antiSeq 0) ∧
          seedLim (enumMap a) ((s a).antiSeq 0) = c) ∨
        ((s a).antiSeq 0 ≠ (s a).antiSeq 1 ∧ HasSeedLim (enumMap a) ((s a).antiSeq 0) ∧
          HasSeedLim (enumMap a) ((s a).antiSeq 1) ∧
          seedLim (enumMap a) ((s a).antiSeq 0) = seedLim (enumMap a) ((s a).antiSeq 1)) ∨
        (∀ n, dist ((s a).antiSeq n) p₀ < 1 / (n + 1 : ℝ) ∧
          HasSeedLim (enumMap a) ((s a).antiSeq n) ∧
          seedLim (enumMap a) ((s a).antiSeq n) = (s a).antiSeq n)) ∧
      Disjoint (s a).curve.curve
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
          (Subtype.val : carrier → ℝ × ℝ) '' (s a).stagePts ∪
          ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (s b.val).stagePts) := by
  dsimp only
  rw [asymStages, WellFounded.fix_eq]
  exact (exists_asym_stage_step enumSep enumTrace enumBaire enumMap a
    (fun b _ ↦ asymStages enumSep enumTrace enumBaire enumMap b)).choose_spec

/-- Fixed CH enumeration of seed maps. -/
abbrev eMap (hCH : continuum.{0} = aleph 1) : OmegaOne → (seed → carrier) :=
  (exists_map_enumeration hCH).choose

/-- Under CH, the asymmetric Baire-Miller subset of `MillerPlane.carrier`. -/
def asymBaireMillerSet (hCH : continuum.{0} = aleph 1) : Set carrier :=
  seed ∪ ⋃ a : OmegaOne, (asymStages (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).stagePts

end TopologyByExample.AsymmetricBaireMiller

namespace TopologyByExample

open MillerPlane MillerCH BaireMiller AsymmetricBaireMiller

/-- The asymmetric Baire-Miller subset of `MillerPlane.carrier`, defaulting to `∅` when CH fails. -/
def asymmetricBaireMillerSet : Set carrier := by
  classical
  exact if h : continuum.{0} = aleph 1 then asymBaireMillerSet h else ∅

/-- Under CH, a separable, metrizable, Baire, non-completely-metrizable, non-homogeneous Lipham
space. -/
abbrev AsymmetricBaireMillerSet := asymmetricBaireMillerSet

namespace AsymmetricBaireMillerSet

theorem set_eq (hCH : continuum.{0} = aleph 1) :
    asymmetricBaireMillerSet = asymBaireMillerSet hCH := by
  unfold asymmetricBaireMillerSet
  exact dite_eq_left hCH

private abbrev stg (hCH : continuum.{0} = aleph 1) :=
  asymStages (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH)

theorem dense (hCH : continuum.{0} = aleph 1) : Dense asymmetricBaireMillerSet := by
  rw [set_eq hCH]
  exact seed_dense.mono subset_union_left

theorem countable_composant_inter (hCH : continuum.{0} = aleph 1) (q : carrier) :
    (asymmetricBaireMillerSet ∩ composant q).Countable := by
  rw [set_eq hCH]
  unfold asymBaireMillerSet
  rw [union_inter_distrib_right]
  refine (seed_countable.mono inter_subset_left).union ?_
  -- At most one stage `a` can meet `composant q`.
  by_cases hne : ∃ a : OmegaOne, ((stg hCH a).stagePts ∩ composant q).Nonempty
  · obtain ⟨a₀, x₀, hx₀s, hx₀q⟩ := hne
    have hsub : (⋃ a : OmegaOne, (stg hCH a).stagePts) ∩ composant q ⊆ (stg hCH a₀).stagePts := by
      rintro x ⟨hxU, hxq⟩
      obtain ⟨_, ⟨a, rfl⟩, hxa⟩ := hxU
      rcases lt_trichotomy a a₀ with hlt | rfl | hgt
      · exfalso
        exact (asymStages_spec _ _ _ _ a₀).2.2.2.2.1 a hlt x₀ hx₀s x (Or.inl hxa)
          (mem_composant_symm
            (indecomposable_carrier.mem_composant_trans (mem_composant_symm hx₀q) hxq))
      · exact hxa
      · exfalso
        exact (asymStages_spec _ _ _ _ a).2.2.2.2.1 a₀ hgt x hxa x₀ (Or.inl hx₀s)
          (indecomposable_carrier.mem_composant_trans (mem_composant_symm hx₀q) hxq)
    exact (stg hCH a₀).stagePts_countable.mono hsub
  · push Not at hne
    have hemp : (⋃ a : OmegaOne, (stg hCH a).stagePts) ∩ composant q = ∅ := by
      ext x
      simp only [mem_inter_iff, mem_iUnion, mem_empty_iff_false, iff_false, not_and]
      rintro ⟨a, hxa⟩ hxq
      exact Set.eq_empty_iff_forall_notMem.mp (hne a) x ⟨hxa, hxq⟩
    rw [hemp]; exact countable_empty

theorem isPreconnected (hCH : continuum.{0} = aleph 1) :
    IsPreconnected asymmetricBaireMillerSet := by
  rw [set_eq hCH]
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B seedPlane
  · obtain ⟨a, ha⟩ := (exists_separator_enumeration hCH).choose_spec ⟨B, hBc, hBp, hBs, hdis⟩
    have hpB : (stg hCH a).point.val ∈ B := by
      have h := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).1
      change (stg hCH a).point.val ∈ ((exists_separator_enumeration hCH).choose a).val at h
      rwa [ha] at h
    exact ⟨(stg hCH a).point, Or.inr (mem_iUnion.mpr ⟨a, Or.inl rfl⟩), hpB⟩
  · rw [not_disjoint_iff] at hdis
    obtain ⟨_, hpB, p, hpS, rfl⟩ := hdis
    exact ⟨p, Or.inl hpS, hpB⟩

theorem widelyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    WidelyConnectedSpace AsymmetricBaireMillerSet :=
  widelyConnectedSpace_of_countable_composant_intersections
    (isPreconnected hCH) (countable_composant_inter hCH)

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial AsymmetricBaireMillerSet := by
  have hp₀ : p₀ ∈ asymmetricBaireMillerSet := by
    rw [set_eq hCH]; exact Or.inl p₀_mem_seed
  have hp₁ : p₁ ∈ asymmetricBaireMillerSet := by
    rw [set_eq hCH]; exact Or.inl p₁_mem_seed
  exact ⟨⟨⟨p₀, hp₀⟩, ⟨p₁, hp₁⟩, fun h ↦ p₀_ne_p₁ (congrArg Subtype.val h)⟩⟩

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty AsymmetricBaireMillerSet := by
  have := nontrivial hCH; infer_instance

theorem metrizableSpace : MetrizableSpace AsymmetricBaireMillerSet := inferInstance

theorem secondCountableTopology : SecondCountableTopology AsymmetricBaireMillerSet := inferInstance

private theorem mem_trace_of_mem_curve (hCH : continuum.{0} = aleph 1) (a : OmegaOne) {p : carrier}
    (hpM : p ∈ asymmetricBaireMillerSet) (hpJ : p.val ∈ (stg hCH a).curve.curve) :
    p ∈ (eTr hCH a).val := by
  rw [set_eq hCH] at hpM
  have hdis := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.2.2
  rcases hpM with hpS | hxU
  · by_contra hpnot
    exact hdis.notMem_of_mem_left hpJ (Or.inl (Or.inl (mem_image_of_mem _ ⟨hpS, hpnot⟩)))
  · obtain ⟨_, ⟨b, rfl⟩, hpb⟩ := hxU
    rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact (hdis.notMem_of_mem_left hpJ
        (Or.inr (mem_iUnion.mpr ⟨⟨b, hlt⟩, mem_image_of_mem _ hpb⟩))).elim
    · exact (hdis.notMem_of_mem_left hpJ (Or.inl (Or.inr (mem_image_of_mem _ hpb)))).elim
    · exact ((asymStages_spec _ _ _ _ b).2.2.2.1 a hgt p hpb hpJ).elim

private theorem biconnected_and_no_dispersion (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace AsymmetricBaireMillerSet ∧ ¬HasDispersionPoint AsymmetricBaireMillerSet := by
  let _ : WidelyConnectedSpace AsymmetricBaireMillerSet := widelyConnectedSpace hCH
  let _ : Nontrivial AsymmetricBaireMillerSet := nontrivial hCH
  let sepFamily : Set (Set AsymmetricBaireMillerSet) :=
    range fun a : OmegaOne ↦
      (Subtype.val : AsymmetricBaireMillerSet → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stg hCH a).curve.curve)
  have hsep : ∀ S ∈ sepFamily, MillerTheory.SeparatingSet S := by
    rintro _ ⟨a, rfl⟩
    exact (stg hCH a).curve.separating_carrier.preimage_subtype (dense hCH)
  have hnotB : ¬MillerTheory.HasPropertyB sepFamily := by
    rintro ⟨Q, hQ⟩
    let D₁ : Set carrier :=
      {p : carrier | ∃ hp : p ∈ seed,
        (⟨p, by change p ∈ asymmetricBaireMillerSet; rw [set_eq hCH]; exact Or.inl hp⟩ :
          AsymmetricBaireMillerSet) ∈ Q}
    have hD₁ : D₁ ⊆ seed := fun _ ⟨hp, _⟩ ↦ hp
    rcases exists_locallyDense_of_seed_partition D₁ hD₁ with hloc₁ | hloc₂
    · obtain ⟨a, ha⟩ := (exists_trace_enumeration hCH).choose_spec ⟨D₁, hD₁, hloc₁⟩
      obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).2
      have hz_tr : z.val ∈ (eTr hCH a).val := mem_trace_of_mem_curve hCH a z.property hzS
      have hzD₁ : z.val ∈ D₁ := by
        change z.val ∈ ((exists_trace_enumeration hCH).choose a).val at hz_tr
        rwa [ha] at hz_tr
      obtain ⟨hpS, hpQ⟩ := hzD₁
      exact hzQ
        (show z ∈ Q from (Subtype.ext rfl : (⟨z.val, _⟩ : AsymmetricBaireMillerSet) = z) ▸ hpQ)
    · obtain ⟨a, ha⟩ := (exists_trace_enumeration hCH).choose_spec ⟨seed \ D₁, sdiff_subset, hloc₂⟩
      obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).1
      have hz_tr : z.val ∈ (eTr hCH a).val := mem_trace_of_mem_curve hCH a z.property hzS
      have hzD₂ : z.val ∈ seed \ D₁ := by
        change z.val ∈ ((exists_trace_enumeration hCH).choose a).val at hz_tr
        rwa [ha] at hz_tr
      exact hzD₂.2 ⟨hzD₂.1, by simpa using hzQ⟩
  exact MillerTheory.biconnected_no_dispersion sepFamily hsep hnotB

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace AsymmetricBaireMillerSet := (biconnected_and_no_dispersion hCH).1

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint AsymmetricBaireMillerSet := (biconnected_and_no_dispersion hCH).2

theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace AsymmetricBaireMillerSet :=
  not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
    (dense hCH) (countable_composant_inter hCH)

theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet AsymmetricBaireMillerSet := by
  let D : Set AsymmetricBaireMillerSet :=
    (Subtype.val : AsymmetricBaireMillerSet → carrier) ⁻¹' seed
  refine ⟨D, seed_countable.preimage Subtype.val_injective, fun C hCsub hCconn ↦ ?_⟩
  by_contra hnot
  have hwide := widelyConnectedSpace hCH
  have hCdense : Dense C := hwide.dense_of_preconnected C hCconn hnot
  have hsep : MillerTheory.SeparatingSet
      ((Subtype.val : AsymmetricBaireMillerSet → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stg hCH ⊥).curve.curve)) :=
    (stg hCH ⊥).curve.separating_carrier.preimage_subtype (dense hCH)
  obtain ⟨x, hxS, hxC⟩ := hsep.inter_nonempty hCconn hCdense
  have hxSeed : x.val ∈ seed :=
    (eTr hCH ⊥).property.1 (mem_trace_of_mem_curve hCH ⊥ x.property hxS)
  exact hCsub hxC hxSeed

theorem baireSpace (hCH : continuum.{0} = aleph 1) : BaireSpace AsymmetricBaireMillerSet := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo ⟨v₀, hv₀⟩
  obtain ⟨O, hOo, hOV⟩ := isOpen_induced_iff.mp hVo
  have hOne : O.Nonempty := ⟨v₀.val, (Set.ext_iff.mp hOV v₀).mpr hv₀⟩
  choose W hWo hWU using fun n ↦ isOpen_induced_iff.mp (hUo n)
  have hWd : ∀ n, Dense (W n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro G hGo hGne
    obtain ⟨m, hmM, hmG⟩ := (dense hCH).exists_mem_open hGo hGne
    have hGm_open : IsOpen ((Subtype.val : AsymmetricBaireMillerSet → carrier) ⁻¹' G) :=
      hGo.preimage continuous_subtypeVal
    obtain ⟨u, huG, huU⟩ := dense_iff_inter_open.mp (hUd n) _ hGm_open ⟨⟨m, hmM⟩, hmG⟩
    exact ⟨u.val, huG, (Set.ext_iff.mp (hWU n) u).mpr huU⟩
  let T : BaireTarget := ⟨(O, W), hOo, hOne, fun n ↦ ⟨hWo n, hWd n⟩⟩
  obtain ⟨a, ha⟩ := (exists_baire_enumeration hCH).choose_spec T
  let q := (stg hCH a).bairePoint
  have hqO : q ∈ O := by
    have h := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.1
    change q ∈ ((exists_baire_enumeration hCH).choose a).val.1 at h
    rwa [ha] at h
  have hqW : ∀ n, q ∈ W n := fun n ↦ by
    have h := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.1 n
    change q ∈ ((exists_baire_enumeration hCH).choose a).val.2 n at h
    rwa [ha] at h
  let q' : AsymmetricBaireMillerSet :=
    ⟨q, by
      change q ∈ asymmetricBaireMillerSet
      rw [set_eq hCH]; exact Or.inr (mem_iUnion.mpr ⟨a, Or.inr (Or.inl rfl)⟩)⟩
  refine ⟨q', (Set.ext_iff.mp hOV q').mp hqO,
    mem_iInter.mpr fun n ↦ (Set.ext_iff.mp (hWU n) q').mp (hqW n)⟩

/-- Under CH, `AsymmetricBaireMillerSet` is not homogeneous: no self-homeomorphism carries
`p₀` to `p₁`. -/
theorem not_homogeneousSpace (hCH : continuum.{0} = aleph 1) :
    ¬HomogeneousSpace AsymmetricBaireMillerSet := by
  intro hhom
  have hp₀M : p₀ ∈ asymmetricBaireMillerSet := by rw [set_eq hCH]; exact Or.inl p₀_mem_seed
  have hp₁M : p₁ ∈ asymmetricBaireMillerSet := by rw [set_eq hCH]; exact Or.inl p₁_mem_seed
  obtain ⟨h, hh⟩ := hhom.out ⟨p₀, hp₀M⟩ ⟨p₁, hp₁M⟩
  let incl : seed → AsymmetricBaireMillerSet :=
    fun s ↦
      ⟨s.val, by change s.val ∈ asymmetricBaireMillerSet; rw [set_eq hCH]; exact Or.inl s.property⟩
  let g : seed → carrier := fun s ↦ (h (incl s)).val
  obtain ⟨a, ha⟩ := (exists_map_enumeration hCH).choose_spec g
  have ha_eq : eMap hCH a = g := ha
  -- For every `z ∈ AsymmetricBaireMillerSet`, `g` converges along `seed` at `z` to `(h z).val`.
  have hlim_eq : ∀ z : AsymmetricBaireMillerSet,
      HasSeedLim g z.val ∧ seedLim g z.val = (h z).val := by
    intro z
    have ht : Tendsto g (Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val)) (𝓝 (h z).val) := by
      have hcont : Tendsto (fun x : AsymmetricBaireMillerSet ↦ (h x).val) (𝓝 z) (𝓝 (h z).val) :=
        (continuous_subtypeVal.comp h.continuous).continuousAt.tendsto
      have hcomap : Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val) =
          Filter.comap incl (𝓝 z) := by
        symm
        rw [nhds_subtype_eq_comap, Filter.comap_comap]
        rfl
      rw [hcomap]
      exact hcont.comp Filter.tendsto_comap
    have hhas : HasSeedLim g z.val := ⟨(h z).val, ht⟩
    have : (Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val)).NeBot :=
      comap_seed_nhds_neBot z.val
    exact ⟨hhas, tendsto_nhds_unique (tendsto_seedLim hhas) ht⟩
  have hspec := (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.2.1
  rw [ha_eq] at hspec
  have hantiM : ∀ n, (stg hCH a).antiSeq n ∈ asymmetricBaireMillerSet := fun n ↦ by
    rw [set_eq hCH]
    exact Or.inr (mem_iUnion.mpr ⟨a, Or.inr (Or.inr ⟨n, rfl⟩)⟩)
  rcases hspec with h1 | ⟨c, hban, _, hceq⟩ | ⟨hne, _, _, heq⟩ | h4
  · exact h1 (hlim_eq ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).1
  · -- Case 2: `c = (h ⟨antiSeq 0, _⟩).val` lies in `M`, contradicting `banned = some c`.
    have hcM : c ∈ asymmetricBaireMillerSet := by
      rw [← hceq, (hlim_eq ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).2]
      exact (h ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).property
    rw [set_eq hCH] at hcM
    have hbanSpec :=
      (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.1 c hban
    rcases hcM with hcS | hxU
    · exact hbanSpec.1 hcS
    · obtain ⟨_, ⟨b, rfl⟩, hcb⟩ := hxU
      rcases lt_trichotomy b a with hlt | rfl | hgt
      · exact hbanSpec.2.2 b hlt hcb
      · exact hbanSpec.2.1 hcb
      · exact (asymStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) b).2.2.2.2.1
          a hgt c hcb c (Or.inr hban) (mem_composant_self c)
  · -- Case 3: `h` maps two distinct points `antiSeq 0 ≠ antiSeq 1` to the same point.
    have h0 := (hlim_eq ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).2
    have h1 := (hlim_eq ⟨(stg hCH a).antiSeq 1, hantiM 1⟩).2
    have heq_val : (h ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).val =
        (h ⟨(stg hCH a).antiSeq 1, hantiM 1⟩).val := h0.symm.trans (heq.trans h1)
    exact hne (congrArg Subtype.val (h.injective (Subtype.ext heq_val)))
  · -- Case 4: `antiSeq n → p₀` while `(h ⟨antiSeq n, _⟩).val = antiSeq n → p₀ ≠ p₁ = (h p₀).val`.
    have hconv :
        Tendsto (fun n : ℕ ↦ (⟨(stg hCH a).antiSeq n, hantiM n⟩ : AsymmetricBaireMillerSet))
          atTop (𝓝 ⟨p₀, hp₀M⟩) := by
      rw [tendsto_subtype_rng, Metric.tendsto_atTop]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun n hn ↦ (h4 n).1.trans (lt_of_le_of_lt ?_ hN)⟩
      exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
    have h1 : Tendsto (fun n : ℕ ↦ (h ⟨(stg hCH a).antiSeq n, hantiM n⟩).val) atTop (𝓝 p₁) := by
      have := (continuous_subtypeVal.comp h.continuous).continuousAt.tendsto.comp hconv
      simpa only [Function.comp_def, hh] using this
    have h2 : Tendsto (fun n : ℕ ↦ (h ⟨(stg hCH a).antiSeq n, hantiM n⟩).val) atTop (𝓝 p₀) := by
      have heq_fn : (fun n : ℕ ↦ (h ⟨(stg hCH a).antiSeq n, hantiM n⟩).val) =
          (fun n : ℕ ↦ (stg hCH a).antiSeq n) := funext fun n ↦
        ((hlim_eq ⟨(stg hCH a).antiSeq n, hantiM n⟩).2.symm.trans (h4 n).2.2)
      rw [heq_fn]
      exact tendsto_subtype_rng.mp hconv
    exact p₀_ne_p₁ (tendsto_nhds_unique h2 h1)

end AsymmetricBaireMillerSet

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BabelCubeCantor
section _Consolidated_002

/-!
# The Babel cube is the Cantor set times the connected Babel cube

* `ConnectedBabelCube.nonempty_homeomorph_prod_connectedComponents`: for a finite T₀ space `F`,
  the product of the connected Babel cube with `F` is homeomorphic to its product with the
  (finite, discrete) space of components of `F`;
* `BabelCube.nonempty_homeomorph_cantor_prod`: the Babel cube is homeomorphic to the product of
  the Cantor set `ℕ → Bool` with the connected Babel cube;
* `BabelCube.nonempty_homeomorph_connectedComponents`: the space of components of the Babel cube
  is homeomorphic to the Cantor set;
* `BabelCube.nonempty_homeomorph_connectedComponent`: every component of the Babel cube is
  homeomorphic to the connected Babel cube.

The proof: the Babel cube `B` absorbs the connected Babel cube `C`, and `C` is homeomorphic to
its power indexed by the classes. Hence `B` is homeomorphic to `∏ᵢ (Fᵢ × C)`, and each
`Fᵢ × C` to `π₀ Fᵢ × C`, since each component of `Fᵢ` is absorbed by `C`. The product
`∏ᵢ π₀ Fᵢ` of finite discrete spaces, infinitely many with two points or more, is a Cantor set
by Brouwer's theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

/-! ### Disjoint unions over discrete spaces -/

section Sigma

/-- A space with a continuous map to a discrete space is the disjoint union of the fibres. -/
def sigmaFiberHomeomorph {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]
    [DiscreteTopology D] (q : X → D) (hq : Continuous q) : (Σ d, {x // q x = d}) ≃ₜ X :=
  (Equiv.sigmaFiberEquiv q).toHomeomorphOfContinuousOpen
    (continuous_sigma fun _ ↦ continuous_subtypeVal)
    (isOpenMap_sigma.2 fun d ↦ ((isOpen_discrete {d}).preimage hq).isOpenMap_subtypeVal)

/-- Homeomorphisms of the summands give a homeomorphism of the disjoint unions. -/
def sigmaCongrRightHomeomorph {ι : Type*} {A B : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [∀ i, TopologicalSpace (B i)] (h : ∀ i, A i ≃ₜ B i) : (Σ i, A i) ≃ₜ Σ i, B i where
  toEquiv := Equiv.sigmaCongrRight fun i ↦ (h i).toEquiv
  continuous_toFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (h i).continuous
  continuous_invFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (h i).symm.continuous

/-- A disjoint union of copies of a space indexed by a discrete space is a product. -/
def sigmaConstHomeomorph (D C : Type*) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace C] : (Σ _ : D, C) ≃ₜ D × C where
  toEquiv := Equiv.sigmaEquivProd D C
  continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
  continuous_invFun :=
    continuous_prod_of_discrete_left.2 fun _ ↦ continuous_sigmaMk (σ := fun _ : D ↦ C)

end Sigma

/-! ### Absorbing the components of a finite space -/

/-- The components of a finite space are connected subspaces. -/
theorem connectedSpace_fiber_connectedComponents {F : Type*} [TopologicalSpace F]
    (j : ConnectedComponents F) : ConnectedSpace {x : F // (x : ConnectedComponents F) = j} := by
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe j
  have hs : {y : F | (y : ConnectedComponents F) = x} = connectedComponent x := by
    ext y
    exact ConnectedComponents.coe_eq_coe'
  have h : IsConnected {y : F | (y : ConnectedComponents F) = x} := by
    rw [hs]
    exact isConnected_connectedComponent
  exact isConnected_iff_connectedSpace.1 h

/-- If a space `C` absorbs every nonempty connected finite T₀ space, then for a finite T₀ space
`F`, `C × F` is homeomorphic to `C` times the space of components of `F`. -/
theorem nonempty_homeomorph_prod_connectedComponents_of {C : Type*} [TopologicalSpace C]
    (hC : ∀ (A : Type) [TopologicalSpace A] [T0Space A] [Finite A] [ConnectedSpace A],
      Nonempty ((C × A) ≃ₜ C))
    (F : Type) [TopologicalSpace F] [T0Space F] [Finite F] :
    Nonempty ((C × F) ≃ₜ C × ConnectedComponents F) := by
  have := connectedSpace_fiber_connectedComponents (F := F)
  let h := fun j : ConnectedComponents F ↦ (hC {x : F // (x : ConnectedComponents F) = j}).some
  let e := sigmaFiberHomeomorph (fun x : F ↦ (x : ConnectedComponents F))
    ConnectedComponents.continuous_coe
  exact ⟨((Homeomorph.refl C).prodCongr e.symm).trans <| (Homeomorph.prodComm _ _).trans <|
    Homeomorph.sigmaProdDistrib.trans <|
    (sigmaCongrRightHomeomorph fun j ↦ (Homeomorph.prodComm _ _).trans (h j)).trans <|
    (sigmaConstHomeomorph _ _).trans (Homeomorph.prodComm _ _)⟩

/-! ### The product of the component spaces of the factors -/

/-- A space homeomorphic to the discrete space `Discrete n` has at least two components. -/
theorem nontrivial_connectedComponents {Y : Type*} [TopologicalSpace Y] {n : ℕ}
    (e : Discrete n ≃ₜ Y) : Nontrivial (ConnectedComponents Y) := by
  refine ⟨⟨(e 0 : ConnectedComponents Y), (e 1 : ConnectedComponents Y), fun h ↦ ?_⟩⟩
  have hc := e.symm.continuous
  have := congrArg hc.connectedComponentsLift h
  rw [hc.connectedComponentsLift_apply_coe, hc.connectedComponentsLift_apply_coe,
    e.symm_apply_apply, e.symm_apply_apply] at this
  exact absurd this (by simp)

/-- The product of the component spaces of the factors is homeomorphic to the Cantor set. -/
theorem nonempty_homeomorph_pi_connectedComponents :
    Nonempty ((∀ i : Index, ConnectedComponents (Factor i)) ≃ₜ (ℕ → Bool)) := by
  classical
  refine PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
    fun ⟨⟨x, hx⟩⟩ ↦ ?_
  have hinf := infinite_of_card (Y := Discrete) (fun m n hmn ↦ by simpa using hmn)
    (p := fun i ↦ Nontrivial (ConnectedComponents (Factor i)))
    fun n i ⟨e⟩ ↦ nontrivial_connectedComponents e
  have hx' := hx.mem_nhds (mem_singleton x)
  rw [nhds_pi, Filter.mem_pi] at hx'
  obtain ⟨I, hI, t, ht, hsub⟩ := hx'
  obtain ⟨j, hj, hjI⟩ := (hinf.sdiff hI).nonempty
  have : Nontrivial (ConnectedComponents (Factor j)) := hj
  obtain ⟨a, ha⟩ := exists_ne (x j)
  have hmem : update x j a ∈ ({x} : Set (∀ i : Index, ConnectedComponents (Factor i))) :=
    hsub fun i hi ↦ by
      have hij : i ≠ j := fun h ↦ hjI (h ▸ hi)
      rw [update_of_ne hij]
      exact mem_of_mem_nhds (ht i)
  have := congrFun (mem_singleton_iff.1 hmem) j
  rw [update_self] at this
  exact ha this

end BabelCube

/-! ### Absorbing components -/

namespace ConnectedBabelCube

/-- For a finite T₀ space `F`, the product of the connected Babel cube with `F` is homeomorphic
to its product with the space of components of `F`. -/
theorem nonempty_homeomorph_prod_connectedComponents (F : Type) [TopologicalSpace F] [T0Space F]
    [Finite F] :
    Nonempty ((ConnectedBabelCube × F) ≃ₜ ConnectedBabelCube × ConnectedComponents F) :=
  BabelCube.nonempty_homeomorph_prod_connectedComponents_of
    (fun A _ _ _ _ ↦ nonempty_homeomorph_prod_finite A) F

/-- The connected Babel cube is homeomorphic to its power indexed by the classes of nonempty
finite T₀ spaces. -/
theorem nonempty_homeomorph_pi_index :
    Nonempty ((BabelCube.Index → ConnectedBabelCube) ≃ₜ ConnectedBabelCube) := by
  have hinf : Infinite BabelCube.Index := Set.infinite_univ_iff.1 <|
    BabelCube.infinite_of_card (Y := BabelCube.Discrete) (fun m n hmn ↦ by simpa using hmn)
      (p := fun _ ↦ True) fun _ _ _ ↦ trivial
  obtain ⟨e⟩ := nonempty_homeomorph_pi_nat
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ ConnectedBabelCube)
    (nonempty_denumerable BabelCube.Index).some.eqv).trans e⟩

end ConnectedBabelCube

/-! ### The Babel cube -/

namespace BabelCube

/-- The **Babel cube** is homeomorphic to the product of the Cantor set with the connected Babel
cube. -/
theorem nonempty_homeomorph_cantor_prod :
    Nonempty (BabelCube ≃ₜ (ℕ → Bool) × ConnectedBabelCube) := by
  obtain ⟨h1⟩ := nonempty_homeomorph_prod (fun i : ConnectedIndex ↦ Factor i.val)
  obtain ⟨h2⟩ := ConnectedBabelCube.nonempty_homeomorph_pi_index
  obtain ⟨h3⟩ := nonempty_homeomorph_pi_connectedComponents
  let C := ConnectedBabelCube
  let h4 : (∀ i : Index, Factor i × C) ≃ₜ ∀ i : Index, ConnectedComponents (Factor i) × C :=
    Homeomorph.piCongrRight fun i ↦ (Homeomorph.prodComm _ _).trans
      ((ConnectedBabelCube.nonempty_homeomorph_prod_connectedComponents (Factor i)).some.trans
        (Homeomorph.prodComm _ _))
  exact ⟨h1.symm.trans <| ((Homeomorph.refl BabelCube).prodCongr h2.symm).trans <|
    (piProdHomeomorph Factor fun _ ↦ C).symm.trans <| h4.trans <|
    (piProdHomeomorph _ _).trans (h3.prodCongr h2)⟩

/-! ### Components of a product with a connected space -/

section Components

variable {X K C : Type*} [TopologicalSpace X] [TopologicalSpace K] [TopologicalSpace C]

/-- In `K × C` with `C` connected, the points with the same first coordinate lie in one
component. -/
theorem mem_connectedComponent_of_fst_eq [ConnectedSpace C] (φ : X ≃ₜ K × C) {x y : X}
    (h : (φ y).1 = (φ x).1) : y ∈ connectedComponent x := by
  let S : Set X := φ.symm '' range fun c : C ↦ ((φ x).1, c)
  have hS : IsPreconnected S :=
    (isPreconnected_range (continuous_const.prodMk continuous_id)).image _
      φ.symm.continuous.continuousOn
  refine hS.subset_connectedComponent ⟨_, ⟨(φ x).2, rfl⟩, φ.symm_apply_apply x⟩
    ⟨_, ⟨(φ y).2, ?_⟩, φ.symm_apply_apply y⟩
  rw [← h]

/-- In `K × C` with `K` totally disconnected, the points of a component have the same first
coordinate. -/
theorem fst_eq_of_mem_connectedComponent [TotallyDisconnectedSpace K] (φ : X ≃ₜ K × C)
    {x y : X} (h : y ∈ connectedComponent x) : (φ y).1 = (φ x).1 := by
  have hc : Continuous fun z : X ↦ (φ z).1 := continuous_fst.comp φ.continuous
  have := congrArg hc.connectedComponentsLift (ConnectedComponents.coe_eq_coe'.2 h)
  rwa [hc.connectedComponentsLift_apply_coe, hc.connectedComponentsLift_apply_coe] at this

/-- A compact space homeomorphic to `K × C`, with `K` totally disconnected and Hausdorff and `C`
connected, has `K` as its space of components. -/
theorem nonempty_homeomorph_connectedComponents_of_homeomorph_prod [CompactSpace X] [T2Space K]
    [TotallyDisconnectedSpace K] [ConnectedSpace C] (φ : X ≃ₜ K × C) :
    Nonempty (ConnectedComponents X ≃ₜ K) := by
  have hc : Continuous fun z : X ↦ (φ z).1 := continuous_fst.comp φ.continuous
  have hbij : Bijective hc.connectedComponentsLift := by
    refine ⟨fun a b hab ↦ ?_, fun k ↦ ?_⟩
    · obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe a
      obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe b
      rw [hc.connectedComponentsLift_apply_coe, hc.connectedComponentsLift_apply_coe] at hab
      exact ConnectedComponents.coe_eq_coe'.2 (mem_connectedComponent_of_fst_eq φ hab)
    · refine ⟨(φ.symm (k, Classical.arbitrary C) : ConnectedComponents X), ?_⟩
      rw [hc.connectedComponentsLift_apply_coe, φ.apply_symm_apply]
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ hbij)
    hc.connectedComponentsLift_continuous⟩

/-- In a space homeomorphic to `K × C`, with `K` totally disconnected and `C` connected, every
component is homeomorphic to `C`. -/
theorem nonempty_homeomorph_connectedComponent_of_homeomorph_prod [TotallyDisconnectedSpace K]
    [ConnectedSpace C] (φ : X ≃ₜ K × C) (x : X) : Nonempty (connectedComponent x ≃ₜ C) := by
  let k := (φ x).1
  let g : {p : K × C // p.1 = k} ≃ₜ C :=
    { toFun := fun p ↦ p.val.2
      invFun := fun c ↦ ⟨(k, c), rfl⟩
      left_inv := fun p ↦ Subtype.ext (Prod.ext p.property.symm rfl)
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_snd.comp continuous_subtypeVal
      continuous_invFun := (continuous_const.prodMk continuous_id).subtype_mk _ }
  exact ⟨(φ.subtype (q := fun p : K × C ↦ p.1 = k) fun y ↦
    ⟨fst_eq_of_mem_connectedComponent φ, mem_connectedComponent_of_fst_eq φ⟩).trans g⟩

end Components

/-- The space of components of the Babel cube is homeomorphic to the Cantor set. -/
theorem nonempty_homeomorph_connectedComponents :
    Nonempty (ConnectedComponents BabelCube ≃ₜ (ℕ → Bool)) := by
  obtain ⟨φ⟩ := nonempty_homeomorph_cantor_prod
  exact nonempty_homeomorph_connectedComponents_of_homeomorph_prod φ

/-- Every component of the Babel cube is homeomorphic to the connected Babel cube. -/
theorem nonempty_homeomorph_connectedComponent (x : BabelCube) :
    Nonempty (connectedComponent x ≃ₜ ConnectedBabelCube) := by
  obtain ⟨φ⟩ := nonempty_homeomorph_cantor_prod
  exact nonempty_homeomorph_connectedComponent_of_homeomorph_prod φ x

end BabelCube

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.KhalimskyBaireTree
section _Consolidated_003

/-!
# The Khalimsky Baire tree

The *Khalimsky Baire tree* `T_B` is built from a locally finite (degree at most 3) tree `G` coding
`ω^{<ω}` together with the Baire space `ω^ω` of infinite branches. Its points are the vertices and
edges of `G` and the branches `x : ℕ → ℕ`. Vertices are open points; each edge has minimal open
neighbourhood consisting of the edge and its two endpoints; each branch `x` has basic open
neighbourhoods consisting of the cone of `G` above `x|n` together with the cylinder `[x|n]`.

## Main results

* `KhalimskyBaireTree.instT0Space`: T₀.
* `KhalimskyBaireTree.not_t1Space`: not T₁.
* `KhalimskyBaireTree.instStronglyConnectedSpace`: strongly connected.
* `KhalimskyBaireTree.instStronglyParacompactSpace`: strongly paracompact.
* `KhalimskyBaireTree.not_menger`: not Menger.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace KhalimskyBaireTree

/-- Vertices of the degree-3 tree coding `ω^{<ω}`: tree nodes `t` and comb vertices `c_{t,k}`. -/
inductive Vertex : Type
  | node (t : List ℕ)
  | comb (t : List ℕ) (k : ℕ)
  deriving DecidableEq

/-- Edges of the degree-3 tree: `stem t` joins `node t` to `comb t 0`; `step t k` joins `comb t k`
to `comb t (k + 1)`; `child t k` joins `comb t k` to `node (t ++ [k])`. -/
inductive Edge : Type
  | stem (t : List ℕ)
  | step (t : List ℕ) (k : ℕ)
  | child (t : List ℕ) (k : ℕ)
  deriving DecidableEq

/-- The `ω^{<ω}`-node to which a vertex belongs. -/
def Vertex.base : Vertex → List ℕ
  | .node t => t
  | .comb t _ => t

/-- The `ω^{<ω}`-node to which an edge belongs. -/
def Edge.base : Edge → List ℕ
  | .stem t => t
  | .step t _ => t
  | .child t _ => t

/-- The first (parent-side) endpoint of an edge. -/
def Edge.fst : Edge → Vertex
  | .stem t => .node t
  | .step t k => .comb t k
  | .child t k => .comb t k

/-- The second (child-side) endpoint of an edge. -/
def Edge.snd : Edge → Vertex
  | .stem t => .comb t 0
  | .step t k => .comb t (k + 1)
  | .child t k => .node (t ++ [k])

lemma Edge.fst_base (e : Edge) : e.fst.base = e.base := by
  cases e <;> rfl

lemma Edge.base_isPrefix_snd_base (e : Edge) : e.base <+: e.snd.base := by
  cases e with
  | stem t => exact List.prefix_refl t
  | step t k => exact List.prefix_refl t
  | child t k => exact List.prefix_append t [k]

/-- The finite set of edges incident to a vertex (at most three). -/
def Vertex.incidentEdges : Vertex → Finset Edge
  | .node t =>
    if h : t = [] then {.stem []} else {.stem t, .child t.dropLast (t.getLast h)}
  | .comb t 0 => {.stem t, .step t 0, .child t 0}
  | .comb t (k + 1) => {.step t k, .step t (k + 1), .child t (k + 1)}

lemma mem_incidentEdges_of_fst (e : Edge) : e ∈ e.fst.incidentEdges := by
  cases e with
  | stem t =>
    simp only [Edge.fst, Vertex.incidentEdges]
    split_ifs with h
    · subst h; simp only [Finset.mem_singleton]
    · simp only [Finset.mem_insert, Finset.mem_singleton, reduceCtorEq, or_false]
  | step t k =>
    cases k <;> simp [Edge.fst, Vertex.incidentEdges]
  | child t k =>
    cases k <;> simp [Edge.fst, Vertex.incidentEdges]

lemma mem_incidentEdges_of_snd (e : Edge) : e ∈ e.snd.incidentEdges := by
  cases e with
  | stem t => simp only [Vertex.incidentEdges, Edge.snd, Finset.mem_insert, reduceCtorEq,
      Finset.mem_singleton, or_self, or_false]
  | step t k => simp only [Vertex.incidentEdges, Edge.snd, Finset.mem_insert, Edge.step.injEq,
      Nat.left_eq_add, one_ne_zero, and_false, Finset.mem_singleton, reduceCtorEq, or_self,
      or_false]
  | child t k =>
    have hne : t ++ [k] ≠ [] := by simp only [ne_eq, List.append_eq_nil_iff, List.cons_ne_self,
        and_false, not_false_eq_true]
    simp only [Edge.snd, Vertex.incidentEdges, dite_eq_right hne, Finset.mem_insert,
      Finset.mem_singleton]
    right
    rw [List.dropLast_concat, List.getLast_concat]

/-- The initial segment of length `n` of a branch `x : ℕ → ℕ`. -/
def prefixOf (x : ℕ → ℕ) (n : ℕ) : List ℕ :=
  List.ofFn (fun i : Fin n ↦ x i)

lemma length_prefixOf (x : ℕ → ℕ) (n : ℕ) : (prefixOf x n).length = n := by
  simp only [prefixOf, List.length_ofFn]

lemma getElem?_prefixOf (x : ℕ → ℕ) (n k : ℕ) (hk : k < n) :
    (prefixOf x n)[k]? = some (x k) := by
  simp only [prefixOf, List.length_ofFn, hk, getElem?_pos, List.getElem_ofFn]

lemma prefixOf_isPrefix_of_le (x : ℕ → ℕ) {m n : ℕ} (h : m ≤ n) :
    prefixOf x m <+: prefixOf x n := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp only [prefixOf, List.length_ofFn, List.length_take, h, inf_of_le_left]
  · intro i h1 h2
    simp only [prefixOf, List.getElem_ofFn, List.length_ofFn, List.getElem_take]

lemma prefixOf_eq_of_isPrefix {x : ℕ → ℕ} {s t : List ℕ}
    (hst : s <+: t) (ht : prefixOf x t.length = t) : prefixOf x s.length = s := by
  have htake : t.take s.length = s := (List.prefix_iff_eq_take.1 hst).symm
  rw [← htake, ← ht]
  apply List.ext_getElem
  · simp only [prefixOf, List.length_take, List.length_ofFn, hst.length_le, inf_of_le_left,
      Fin.val_cast]
  · intro i h1 h2
    simp only [prefixOf, List.length_take, List.length_ofFn, Fin.val_cast, List.getElem_ofFn,
        List.getElem_take]

end KhalimskyBaireTree

/-- The Khalimsky Baire tree `T_B`: vertices and edges of the degree-3 tree coding `ω^{<ω}`,
together with the branches `ℕ → ℕ`. -/
inductive KhalimskyBaireTree : Type
  | vert (v : KhalimskyBaireTree.Vertex)
  | edge (e : KhalimskyBaireTree.Edge)
  | branch (x : ℕ → ℕ)

namespace KhalimskyBaireTree

/-- Membership in the basic open set `N_s = cone(s) ∪ [s]`. -/
def inCone (s : List ℕ) : KhalimskyBaireTree → Prop
  | .vert v => s <+: v.base
  | .edge e => s <+: e.base
  | .branch x => prefixOf x s.length = s

/-- The basic open neighbourhood `N_s = cone(s) ∪ [s]` determined by `s : List ℕ`. -/
def branchNbhd (s : List ℕ) : Set KhalimskyBaireTree :=
  {p | inCone s p}

lemma branchNbhd_anti {s t : List ℕ} (h : s <+: t) : branchNbhd t ⊆ branchNbhd s := by
  intro p hp
  cases p with
  | vert v => exact h.trans hp
  | edge e => exact h.trans hp
  | branch x => exact prefixOf_eq_of_isPrefix h hp

lemma branch_mem_branchNbhd_prefixOf (x : ℕ → ℕ) (n : ℕ) :
    branch x ∈ branchNbhd (prefixOf x n) := by
  change prefixOf x (prefixOf x n).length = prefixOf x n
  rw [length_prefixOf]

lemma prefix_comparable_of_branchNbhd_inter {s t : List ℕ}
    (h : (branchNbhd s ∩ branchNbhd t).Nonempty) : s <+: t ∨ t <+: s := by
  obtain ⟨p, hps, hpt⟩ := h
  cases p with
  | vert v => exact List.prefix_or_prefix_of_prefix hps hpt
  | edge e => exact List.prefix_or_prefix_of_prefix hps hpt
  | branch x =>
    rcases le_total s.length t.length with hle | hle
    · left
      rw [← hps, ← hpt]
      exact prefixOf_isPrefix_of_le x hle
    · right
      rw [← hps, ← hpt]
      exact prefixOf_isPrefix_of_le x hle

/-- The topology on `T_B`: open sets are upward-closed from edges to their endpoints and contain
some `branchNbhd (prefixOf x n)` around every branch `x` they contain. -/
instance instTopologicalSpace : TopologicalSpace KhalimskyBaireTree where
  IsOpen U :=
    (∀ e : Edge, edge e ∈ U → vert e.fst ∈ U ∧ vert e.snd ∈ U) ∧
    (∀ x : ℕ → ℕ, branch x ∈ U → ∃ n : ℕ, branchNbhd (prefixOf x n) ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨trivial, trivial⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht :=
    ⟨fun e he ↦ ⟨⟨(hs.1 e he.1).1, (ht.1 e he.2).1⟩, ⟨(hs.1 e he.1).2, (ht.1 e he.2).2⟩⟩,
     fun x hx ↦ by
      obtain ⟨n₁, hn₁⟩ := hs.2 x hx.1
      obtain ⟨n₂, hn₂⟩ := ht.2 x hx.2
      refine ⟨max n₁ n₂, fun p hp ↦ ⟨hn₁ (branchNbhd_anti ?_ hp), hn₂ (branchNbhd_anti ?_ hp)⟩⟩
      · exact prefixOf_isPrefix_of_le x (le_max_left n₁ n₂)
      · exact prefixOf_isPrefix_of_le x (le_max_right n₁ n₂)⟩
  isOpen_sUnion S hS :=
    ⟨fun e ⟨u, huS, heu⟩ ↦
      ⟨⟨u, huS, ((hS u huS).1 e heu).1⟩, ⟨u, huS, ((hS u huS).1 e heu).2⟩⟩,
     fun x ⟨u, huS, hxu⟩ ↦ by
      obtain ⟨n, hn⟩ := (hS u huS).2 x hxu
      exact ⟨n, hn.trans (subset_sUnion_of_mem huS)⟩⟩

/-- `T_B` is nonempty. -/
instance instNonempty : Nonempty KhalimskyBaireTree := ⟨vert (.node [])⟩

/-- `T_B` has at least two points. -/
instance instNontrivial : Nontrivial KhalimskyBaireTree :=
  ⟨⟨vert (.node []), edge (.stem []), by simp⟩⟩

/-! ### Basic open sets -/

/-- Every vertex is an open singleton. -/
lemma isOpen_singleton_vert (v : Vertex) : IsOpen ({vert v} : Set KhalimskyBaireTree) :=
  ⟨fun _ h ↦ by simp at h, fun _ h ↦ by simp at h⟩

/-- The minimal open neighbourhood `{edge e, vert e.fst, vert e.snd}` of an edge `e`. -/
def edgeNbhd (e : Edge) : Set KhalimskyBaireTree :=
  {edge e, vert e.fst, vert e.snd}

lemma edge_mem_edgeNbhd (e : Edge) : edge e ∈ edgeNbhd e := Or.inl rfl

lemma fst_mem_edgeNbhd (e : Edge) : vert e.fst ∈ edgeNbhd e := Or.inr (Or.inl rfl)

lemma snd_mem_edgeNbhd (e : Edge) : vert e.snd ∈ edgeNbhd e := Or.inr (Or.inr rfl)

lemma isOpen_edgeNbhd (e : Edge) : IsOpen (edgeNbhd e) := by
  refine ⟨fun e' he' ↦ ?_, fun x hx ↦ ?_⟩
  · simp only [edgeNbhd, mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false] at he'
    obtain ⟨rfl⟩ := edge.inj he'
    exact ⟨fst_mem_edgeNbhd e, snd_mem_edgeNbhd e⟩
  · simp only [edgeNbhd, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self] at hx

lemma edgeNbhd_subset_of_isOpen {U : Set KhalimskyBaireTree} (hU : IsOpen U) {e : Edge}
    (he : edge e ∈ U) : edgeNbhd e ⊆ U := by
  intro p hp
  have hnb := hU.1 e he
  rcases hp with rfl | rfl | rfl
  · exact he
  · exact hnb.1
  · exact hnb.2

/-- Every `branchNbhd s` is open. -/
lemma isOpen_branchNbhd (s : List ℕ) : IsOpen (branchNbhd s) := by
  refine ⟨fun e he ↦ ?_, fun x hx ↦ ?_⟩
  · change s <+: e.base at he
    exact ⟨show s <+: e.fst.base from e.fst_base.symm ▸ he, he.trans e.base_isPrefix_snd_base⟩
  · change prefixOf x s.length = s at hx
    exact ⟨s.length, by rw [hx]⟩

/-! ### Separation axioms -/

/-- `T_B` is T₀. -/
instance instT0Space : T0Space KhalimskyBaireTree := by
  rw [t0Space_iff_inseparable]
  intro p q hpq
  cases p with
  | vert v =>
    have hq := (hpq.mem_open_iff (isOpen_singleton_vert v)).1 rfl
    exact hq.symm
  | edge e =>
    cases q with
    | vert v =>
      have hp := (hpq.mem_open_iff (isOpen_singleton_vert v)).2 rfl
      exact hp
    | edge e' =>
      have hq := (hpq.mem_open_iff (isOpen_edgeNbhd e)).1 (edge_mem_edgeNbhd e)
      simp only [edgeNbhd, mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false] at hq
      exact hq.symm
    | branch x =>
      have hq := (hpq.mem_open_iff (isOpen_edgeNbhd e)).1 (edge_mem_edgeNbhd e)
      simp only [edgeNbhd, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self] at hq
  | branch x =>
    cases q with
    | vert v =>
      have hp := (hpq.mem_open_iff (isOpen_singleton_vert v)).2 rfl
      exact hp
    | edge e =>
      have hp := (hpq.mem_open_iff (isOpen_edgeNbhd e)).2 (edge_mem_edgeNbhd e)
      simp only [edgeNbhd, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self] at hp
    | branch y =>
      congr 1
      funext k
      have hy : branch y ∈ branchNbhd (prefixOf x (k + 1)) :=
        (hpq.mem_open_iff (isOpen_branchNbhd _)).1 (branch_mem_branchNbhd_prefixOf x (k + 1))
      change prefixOf y (prefixOf x (k + 1)).length = prefixOf x (k + 1) at hy
      rw [length_prefixOf] at hy
      have hget := congrArg (fun l : List ℕ ↦ l[k]?) hy
      rw [getElem?_prefixOf y (k + 1) k (Nat.lt_succ_self k),
          getElem?_prefixOf x (k + 1) k (Nat.lt_succ_self k)] at hget
      exact (Option.some.inj hget).symm

/-- `T_B` is not T₁: `edge (stem [])` lies in the closure of `{vert (node [])}`. -/
theorem not_t1Space : ¬ T1Space KhalimskyBaireTree := by
  intro hT1
  have hopen : IsOpen ({vert (.node [])}ᶜ : Set KhalimskyBaireTree) :=
    (isClosed_singleton (x := vert (.node []))).isOpen_compl
  have he : edge (.stem []) ∈ ({vert (.node [])}ᶜ : Set KhalimskyBaireTree) := by simp only [
      mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true]
  exact (hopen.1 (.stem []) he).1 rfl

/-! ### Strongly connected -/

/-- `T_B` is strongly connected: every continuous real-valued function is constant. -/
instance instStronglyConnectedSpace : StronglyConnectedSpace KhalimskyBaireTree where
  apply_eq_apply f p q := by
    have hspec : ∀ a b : KhalimskyBaireTree,
        (∀ U, IsOpen U → a ∈ U → b ∈ U) → f a = f b := by
      intro a b hab
      by_contra hne
      have hopen : IsOpen (f ⁻¹' ({f b}ᶜ : Set ℝ)) :=
        isClosed_singleton.isOpen_compl.preimage f.continuous
      exact hab _ hopen hne rfl
    have hedge_fst : ∀ e : Edge, f (edge e) = f (vert e.fst) := fun e ↦
      hspec _ _ fun U hU heU ↦ (hU.1 e heU).1
    have hedge_snd : ∀ e : Edge, f (edge e) = f (vert e.snd) := fun e ↦
      hspec _ _ fun U hU heU ↦ (hU.1 e heU).2
    have hcomb : ∀ t k, f (vert (.comb t k)) = f (vert (.node t)) := by
      intro t k
      induction k with
      | zero => exact (hedge_snd (.stem t)).symm.trans (hedge_fst (.stem t))
      | succ k ih =>
        rw [← ih]
        exact (hedge_snd (.step t k)).symm.trans (hedge_fst (.step t k))
    have hnode : ∀ t, f (vert (.node t)) = f (vert (.node [])) := by
      intro t
      induction t using List.reverseRecOn with
      | nil => rfl
      | append_singleton t k ih =>
        rw [← ih, ← hcomb t k]
        exact (hedge_snd (.child t k)).symm.trans (hedge_fst (.child t k))
    have hvert : ∀ v, f (vert v) = f (vert (.node [])) := by
      intro v
      cases v with
      | node t => exact hnode t
      | comb t k => rw [hcomb t k, hnode t]
    have hval : ∀ z, f z = f (vert (.node [])) := by
      intro z
      cases z with
      | vert v => exact hvert v
      | edge e => rw [hedge_fst e, hvert e.fst]
      | branch x =>
        by_contra hne
        have hopen : IsOpen (f ⁻¹' ({f (vert (.node []))}ᶜ : Set ℝ)) :=
          isClosed_singleton.isOpen_compl.preimage f.continuous
        obtain ⟨n, hn⟩ := hopen.2 x hne
        have hmem : vert (.node (prefixOf x n)) ∈ branchNbhd (prefixOf x n) :=
          List.prefix_refl _
        exact hn hmem (hnode (prefixOf x n))
    rw [hval p, hval q]

/-! ### Strongly paracompact -/

/-- `T_B` is strongly paracompact. -/
instance instStronglyParacompactSpace : StronglyParacompactSpace KhalimskyBaireTree where
  refineCover U hU_open hU_cov := by
    classical
    let S : Set (List ℕ) := {s | ∃ u ∈ U, branchNbhd s ⊆ u}
    let C : Set (List ℕ) := {s ∈ S | ∀ s', s' <+: s → s' ∈ S → s' = s}
    have hC_prefix : ∀ s ∈ S, ∃ c ∈ C, c <+: s := by
      intro s hs
      have hex : ∃ n, s.take n ∈ S := ⟨s.length, by simpa using hs⟩
      let n := Nat.find hex
      have hn : s.take n ∈ S := Nat.find_spec hex
      have hmin : ∀ m < n, s.take m ∉ S := fun m hm ↦ Nat.find_min hex hm
      refine ⟨s.take n, ⟨hn, fun s' hs' hs'S ↦ ?_⟩, List.take_prefix n s⟩
      have hlen : s'.length ≤ (s.take n).length := hs'.length_le
      have hlen_le_n : s'.length ≤ n := hlen.trans (List.length_take_le n s)
      have hs'_eq : s' = s.take s'.length := by
        have h1 := List.prefix_iff_eq_take.1 hs'
        rw [List.take_take, Nat.min_eq_left hlen_le_n] at h1
        exact h1
      by_cases hlt : s'.length < n
      · exact (hmin s'.length hlt (hs'_eq ▸ hs'S)).elim
      · have heq : s'.length = n := le_antisymm hlen_le_n (Nat.not_lt.1 hlt)
        rw [hs'_eq, heq]
    let E : Set Edge := {e | ∀ s ∈ C, ¬ (s <+: e.base)}
    let V₀ : Set (Set KhalimskyBaireTree) := (branchNbhd '' C) ∪ (edgeNbhd '' E)
    refine ⟨fun _ ↦ V₀, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
    · rintro _ (⟨s, _, rfl⟩ | ⟨e, _, rfl⟩)
      · exact isOpen_branchNbhd s
      · exact isOpen_edgeNbhd e
    · refine eq_univ_of_forall fun p ↦ mem_sUnion.2 ?_
      cases p with
      | branch x =>
        obtain ⟨u, huU, hxu⟩ := Refinements.member hU_cov (branch x)
        obtain ⟨n, hn⟩ := (hU_open u huU).2 x hxu
        have hS : prefixOf x n ∈ S := ⟨u, huU, hn⟩
        obtain ⟨c, hcC, hcp⟩ := hC_prefix _ hS
        exact ⟨branchNbhd c, Or.inl ⟨c, hcC, rfl⟩,
          branchNbhd_anti hcp (branch_mem_branchNbhd_prefixOf x n)⟩
      | edge e =>
        by_cases hcone : ∃ s ∈ C, s <+: e.base
        · obtain ⟨s, hsC, hs⟩ := hcone
          exact ⟨branchNbhd s, Or.inl ⟨s, hsC, rfl⟩, hs⟩
        · push Not at hcone
          exact ⟨edgeNbhd e, Or.inr ⟨e, hcone, rfl⟩, edge_mem_edgeNbhd e⟩
      | vert v =>
        by_cases hcone : ∃ s ∈ C, s <+: v.base
        · obtain ⟨s, hsC, hs⟩ := hcone
          exact ⟨branchNbhd s, Or.inl ⟨s, hsC, rfl⟩, hs⟩
        · push Not at hcone
          cases v with
          | node t =>
            have heE : Edge.stem t ∈ E := hcone
            exact ⟨edgeNbhd (.stem t), Or.inr ⟨.stem t, heE, rfl⟩, fst_mem_edgeNbhd (.stem t)⟩
          | comb t k =>
            have heE : Edge.step t k ∈ E := hcone
            exact ⟨edgeNbhd (.step t k), Or.inr ⟨.step t k, heE, rfl⟩,
              fst_mem_edgeNbhd (.step t k)⟩
    · rintro _ (⟨s, hsC, rfl⟩ | ⟨e, _, rfl⟩)
      · exact hsC.1
      · obtain ⟨u, huU, heu⟩ := Refinements.member hU_cov (edge e)
        exact ⟨u, huU, edgeNbhd_subset_of_isOpen (hU_open u huU) heu⟩
    · -- Star-finiteness
      have hmeet_edge_cone : ∀ e ∈ E, ∀ s ∈ C,
          (edgeNbhd e ∩ branchNbhd s).Nonempty →
          ∃ (t : List ℕ) (k : ℕ), e = .child t k ∧ s = t ++ [k] := by
        intro e heE s hsC ⟨p, hpe, hps⟩
        rcases hpe with rfl | rfl | rfl
        · exact (heE s hsC hps).elim
        · exact (heE s hsC (e.fst_base ▸ hps)).elim
        · cases e with
          | stem t => exact (heE s hsC hps).elim
          | step t k => exact (heE s hsC hps).elim
          | child t k =>
            change s <+: t ++ [k] at hps
            have hnot : ¬ (s <+: t) := heE s hsC
            refine ⟨t, k, rfl, ?_⟩
            rcases hps with ⟨r, hr⟩
            cases r with
            | nil => simpa only [List.append_nil] using hr
            | cons a l =>
              exfalso
              apply hnot
              have hlen : s.length ≤ t.length := by
                have := congrArg List.length hr
                simp only [List.length_append, List.length_cons, List.length_nil] at this
                omega
              have h1 := congrArg (List.take s.length) hr
              rw [List.take_left, List.take_append_of_le_length hlen] at h1
              exact h1 ▸ List.take_prefix s.length t
      rintro w (⟨s, hsC, rfl⟩ | ⟨e, heE, rfl⟩)
      · have h1 : {v ∈ branchNbhd '' C | (v ∩ branchNbhd s).Nonempty}.Finite := by
          refine (finite_singleton (branchNbhd s)).subset ?_
          rintro _ ⟨⟨s', hs'C, rfl⟩, hne⟩
          rcases prefix_comparable_of_branchNbhd_inter hne with hle | hle
          · rw [hsC.2 s' hle hs'C.1]; rfl
          · rw [hs'C.2 s hle hsC.1]; rfl
        have h2 : {v ∈ edgeNbhd '' E | (v ∩ branchNbhd s).Nonempty}.Finite := by
          by_cases hs0 : s = []
          · refine finite_empty.subset ?_
            rintro _ ⟨⟨e, heE, rfl⟩, hne⟩
            obtain ⟨t, k, _, hseq⟩ := hmeet_edge_cone e heE s hsC hne
            simp only [hs0, List.nil_eq, List.append_eq_nil_iff, List.cons_ne_self,
                and_false] at hseq
          · refine (finite_singleton (edgeNbhd (.child s.dropLast (s.getLast hs0)))).subset ?_
            rintro _ ⟨⟨e, heE, rfl⟩, hne⟩
            obtain ⟨t, k, rfl, hseq⟩ := hmeet_edge_cone e heE s hsC hne
            have hd : s.dropLast = t := by rw [hseq, List.dropLast_concat]
            have hg : s.getLast hs0 = k := by simp only [hseq, ne_eq, List.cons_ne_self,
                not_false_eq_true, List.getLast_append_of_ne_nil, List.getLast_singleton]
            rw [hd, hg]; rfl
        refine (h1.union h2).subset ?_
        rintro v ⟨hv1 | hv2, hne⟩
        · exact Or.inl ⟨hv1, hne⟩
        · exact Or.inr ⟨hv2, hne⟩
      · have h1 : {v ∈ branchNbhd '' C | (v ∩ edgeNbhd e).Nonempty}.Finite := by
          refine Set.Subsingleton.finite ?_
          rintro _ ⟨⟨s₁, hs₁C, rfl⟩, hne₁⟩ _ ⟨⟨s₂, hs₂C, rfl⟩, hne₂⟩
          obtain ⟨t₁, k₁, he1, hs1⟩ :=
            hmeet_edge_cone e heE s₁ hs₁C (inter_comm _ _ ▸ hne₁)
          obtain ⟨t₂, k₂, he2, hs2⟩ :=
            hmeet_edge_cone e heE s₂ hs₂C (inter_comm _ _ ▸ hne₂)
          have htk := he1.symm.trans he2
          obtain ⟨rfl, rfl⟩ := Edge.child.inj htk
          rw [hs1, hs2]
        have h2 : {v ∈ edgeNbhd '' E | (v ∩ edgeNbhd e).Nonempty}.Finite := by
          let F : Finset Edge := insert e (e.fst.incidentEdges ∪ e.snd.incidentEdges)
          refine (F.finite_toSet.image edgeNbhd).subset ?_
          rintro _ ⟨⟨e', _, rfl⟩, ⟨p, hpe', hpe⟩⟩
          refine ⟨e', ?_, rfl⟩
          change e' ∈ F
          simp only [F, Finset.mem_insert, Finset.mem_union]
          rcases hpe with rfl | rfl | rfl
          · rcases hpe' with h | h | h
            · exact Or.inl (edge.inj h).symm
            · simp only [reduceCtorEq] at h
            · simp only [mem_singleton_iff, reduceCtorEq] at h
          · rcases hpe' with h | h | h
            · simp only [reduceCtorEq] at h
            · right; left
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_fst e'
            · right; left
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_snd e'
          · rcases hpe' with h | h | h
            · simp only [reduceCtorEq] at h
            · right; right
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_fst e'
            · right; right
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_snd e'
        refine (h1.union h2).subset ?_
        rintro v ⟨hv1 | hv2, hne⟩
        · exact Or.inl ⟨hv1, hne⟩
        · exact Or.inr ⟨hv2, hne⟩

/-! ### Not Menger -/

/-- `T_B` is not Menger. -/
theorem not_menger : ¬ CoverGames.Wins .point .fin .sequence KhalimskyBaireTree := by
  intro hM
  let treePart : Set KhalimskyBaireTree := {p | ∀ x, p ≠ branch x}
  have htree_open : IsOpen treePart :=
    ⟨fun _ _ ↦ ⟨fun _ h ↦ by simp at h, fun _ h ↦ by simp at h⟩,
     fun x hx ↦ (hx x rfl).elim⟩
  let layer (n k : ℕ) : Set KhalimskyBaireTree :=
    ⋃ (s : List ℕ) (_ : s.length = n + 1 ∧ s[n]? = some k), branchNbhd s
  have hlayer_open : ∀ n k, IsOpen (layer n k) := fun n k ↦
    isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ isOpen_branchNbhd s
  have hlayer_branch : ∀ n k (x : ℕ → ℕ), branch x ∈ layer n k ↔ x n = k := by
    intro n k x
    constructor
    · intro h
      simp only [layer, mem_iUnion] at h
      obtain ⟨s, ⟨hlen, hget⟩, hx⟩ := h
      change prefixOf x s.length = s at hx
      rw [hlen] at hx
      have h1 := getElem?_prefixOf x (n + 1) n (Nat.lt_succ_self n)
      rw [hx, hget] at h1
      exact (Option.some.inj h1).symm
    · intro h
      simp only [layer, mem_iUnion]
      refine ⟨prefixOf x (n + 1), ⟨length_prefixOf x (n + 1), ?_⟩,
        branch_mem_branchNbhd_prefixOf x (n + 1)⟩
      rw [getElem?_prefixOf x (n + 1) n (Nat.lt_succ_self n), h]
  have hlayer_inj : ∀ n, Injective (layer n) := by
    intro n k₁ k₂ h
    have hmem : branch (fun _ ↦ k₁) ∈ layer n k₂ := by
      rw [← h, hlayer_branch]
    exact (hlayer_branch n k₂ _).1 hmem
  let U (n : ℕ) : Set (Set KhalimskyBaireTree) := insert treePart (range (layer n))
  have hU_legal : ∀ n, CoverGames.Legal .point (U n) := by
    intro n
    refine ⟨⟨treePart, mem_insert _ _⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro u (rfl | ⟨k, rfl⟩)
      · exact htree_open
      · exact hlayer_open n k
    · rintro _ ⟨p, rfl⟩
      cases p with
      | vert v =>
        exact ⟨treePart, mem_insert _ _, singleton_subset_iff.2 fun _ h ↦ by simp at h⟩
      | edge e =>
        exact ⟨treePart, mem_insert _ _, singleton_subset_iff.2 fun _ h ↦ by simp at h⟩
      | branch x =>
        exact ⟨layer n (x n), Or.inr ⟨x n, rfl⟩,
          singleton_subset_iff.2 ((hlayer_branch n (x n) x).2 rfl)⟩
  obtain ⟨F, _, hw⟩ := hM.out
  obtain ⟨hs, hcov⟩ := hw U hU_legal
  have hex : ∀ n, ∃ k, layer n k ∉ F U n := by
    intro n
    have hfin : {k : ℕ | layer n k ∈ F U n}.Finite :=
      (hs n).2.preimage (hlayer_inj n).injOn
    obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset hfin.toFinset
    exact ⟨k, fun h ↦ hk (hfin.mem_toFinset.2 h)⟩
  choose x hx using hex
  obtain ⟨u, hu, hxsub⟩ := hcov {branch x} ⟨branch x, rfl⟩
  obtain ⟨n, hun⟩ := mem_iUnion.1 hu
  have hxmem : branch x ∈ u := hxsub (mem_singleton _)
  rcases (hs n).1 hun with rfl | ⟨k, rfl⟩
  · exact hxmem x rfl
  · have hkx : x n = k := (hlayer_branch n k x).1 hxmem
    exact hx n (hkx ▸ hun)

end KhalimskyBaireTree

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.LuzinDeletion
section _Consolidated_004

/-!
# The generic Luzin set refined by deleting countable sets

Divide a sequence of covers into blocks indexed by finite strings. On each block use the
original selection property modulo countably many points. At a child insist on capturing
one additional exceptional point outright. A fixed finite set is caught after finitely
many such corrections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace
open Cardinal (continuum aleph)

namespace TopologyByExample.LuzinDeletion

open CoverGames

/-- The generic Luzin set with the topology allowing countable deletions. -/
@[expose] noncomputable def Space : Type := GenericLuzinSpace

/-- The original subspace of the line. -/
noncomputable abbrev Base : Type := GenericLuzinSpace

/-- The topology generated by deleting countable sets from open sets. -/
@[instance_reducible] def refined : TopologicalSpace Base where
  IsOpen U := ∀ x ∈ U, ∃ V : Set GenericLuzinSpace, IsOpen V ∧ x ∈ V ∧ (V \ U).Countable
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, by simp⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨V, hv', hxv, hvc⟩ := hu x hx.1
    obtain ⟨W, hw, hxw, hwc⟩ := hv x hx.2
    refine ⟨V ∩ W, hv'.inter hw, ⟨hxv, hxw⟩, (hvc.union hwc).mono ?_⟩
    rintro y ⟨⟨hy, hz⟩, hn⟩
    exact or_iff_not_imp_left.mpr fun h ↦
      ⟨hz, fun hb ↦ h ⟨hy, fun ha ↦ hn ⟨ha, hb⟩⟩⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨u, h, hx⟩ := mem_sUnion.mp hx
    obtain ⟨V, ho, hv, hc⟩ := hu u h x hx
    exact ⟨V, ho, hv, hc.mono (sdiff_subset_sdiff_right (subset_sUnion_of_mem h))⟩

instance : TopologicalSpace Space := refined

/-- Every countable set is closed in the refinement. -/
theorem closed : CountableSetsClosed Space := by
  change @CountableSetsClosed Base refined
  have hv : IsOpen (univ : Set Base) := isOpen_univ
  let : TopologicalSpace Base := refined
  refine ⟨fun A hA ↦ isOpen_compl_iff.mp fun x _ ↦ ⟨univ, hv, mem_univ _, ?_⟩⟩
  simpa only [_root_.sdiff_compl, subset_univ, inf_of_le_right] using hA

/-- A winning strategy in the refinement would work on the original covers. -/
theorem not_strategic (ch : continuum.{0} = aleph 1) : ¬Wins .point .fin .history Space := by
  change ¬@Wins .point .fin .history Base refined
  rintro ⟨F, agree, wins⟩
  refine ForbiddenTriples.k8_1 Base inferInstance inferInstance ?_
    (GenericLuzinSpace.not_sigmaCompactSpace ch)
  refine ⟨F, agree, fun U hu ↦ wins U fun i ↦ ?_⟩
  exact ⟨(hu i).1, fun u h x hx ↦ ⟨u, (hu i).2.1 _ h, hx, by simp⟩,
    (hu i).2.2.1, (hu i).2.2.2⟩

private def approx (D : Finset Base) (U : Set (Set Base)) :=
  {v : Set Base | IsOpen v ∧ v ≠ univ ∧ ∃ u ∈ U, ↑D ⊆ u ∧ (v \ u).Countable}

private theorem legal (D : Finset Base) {U : Set (Set Base)} (hu : @Legal Base refined .omega U) :
    Legal .omega (approx D U) := by
  classical
  have aux (s : Set Base) (hs : s.Finite) : ∃ v ∈ approx D U, s ⊆ v := by
    obtain ⟨u, hm, hsub⟩ := hu.2.2.2 _ (hs.union D.finite_toSet)
    have hn : u ≠ univ := fun h ↦ hu.2.2.1 (by simp) (h ▸ hm)
    obtain ⟨x, hx⟩ := not_forall.mp (mt eq_univ_of_forall hn)
    choose! V hv hmem hc using (hu.2.1 _ hm)
    let W := ⋃ y ∈ s, V y
    have ho : IsOpen W := isOpen_biUnion fun y hy ↦ hv y (hsub (Or.inl hy))
    have hw : (W \ u).Countable := by
      apply (hs.countable.biUnion fun y hy ↦ hc y (hsub (Or.inl hy))).mono
      rintro z ⟨hz, hnz⟩
      obtain ⟨y, hy, hz⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨y, hy, hz, hnz⟩
    refine ⟨W \ {x}, ⟨ho.sdiff isClosed_singleton, ?_, u, hm, subset_union_right.trans hsub,
      hw.mono (sdiff_subset_sdiff_left sdiff_subset)⟩, fun y hy ↦ ?_⟩
    · intro h
      exact (show x ∈ W \ {x} from h.symm ▸ mem_univ x).2 rfl
    · exact ⟨mem_iUnion₂.mpr ⟨y, hy, hmem y (hsub (Or.inl hy))⟩,
        fun h ↦ hx ((mem_singleton_iff.mp h) ▸ hsub (Or.inl hy))⟩
  obtain ⟨v, hv, -⟩ := aux _ finite_empty
  exact ⟨⟨v, hv⟩, fun _ h ↦ h.1, fun _ h ↦ h.2.1 rfl, aux⟩

private theorem block (ch : continuum.{0} = aleph 1) (D : Finset Base)
    (U : ℕ → Set (Set Base)) (hu : ∀ j, @Legal Base refined .omega (U j)) :
    ∃ (f : ℕ → Set Base) (g : ℕ → Base), (∀ j, f j ∈ U j ∧ ↑D ⊆ f j) ∧
      ∀ s : Finset Base, ∃ j, ∀ x ∈ s, x ∈ f j ∨ x ∈ range g := by
  classical
  obtain ⟨v, hv, hc⟩ := GenericLuzinSpace.sOne_omega_omega ch (fun j ↦ approx D (U j))
    (fun j ↦ legal_omega (legal D (hu j)))
  choose f hf hd he using fun j ↦ (hv j).2.2
  let b := Classical.choice (GenericLuzinSpace.nonempty ch)
  have hc' : (insert b (⋃ j, v j \ f j)).Countable := (countable_iUnion he).insert _
  obtain ⟨g, hg⟩ := hc'.exists_eq_range (insert_nonempty _ _)
  refine ⟨f, g, fun j ↦ ⟨hf j, hd j⟩, fun s ↦ ?_⟩
  obtain ⟨_, ⟨j, rfl⟩, hs⟩ := hc.2.finite_subset s
  refine ⟨j, fun x hx ↦ or_iff_not_imp_left.mpr fun h ↦ ?_⟩
  rw [← hg]
  exact Or.inr (mem_iUnion.mpr ⟨j, hs hx, h⟩)

private def forced [DecidableEq Base] (g : List ℕ → Finset Base → ℕ → Base) :
    List ℕ → Finset Base
  | [] => ∅
  | i :: a => insert (g a (forced g a) i) (forced g a)

private theorem pickAll (ch : continuum.{0} = aleph 1)
    (U : ℕ → Set (Set Base)) (hu : ∀ j, @Legal Base refined .omega (U j)) :
    ∃ F : ℕ → Set Base, (∀ j, F j ∈ U j) ∧ ∀ s : Finset Base, ∃ j, ↑s ⊆ F j := by
  classical
  let e := Denumerable.eqv (List ℕ × ℕ)
  choose f g hf hc using fun (a : List ℕ) (D : Finset Base) ↦
    block ch D (fun j ↦ U (e (a, j))) (fun j ↦ hu _)
  let F (j : ℕ) := f (e.symm j).1 (forced g (e.symm j).1) (e.symm j).2
  have hit (s : Finset Base) (a : List ℕ) : ∃ j, ↑s ∪ (forced g a : Set Base) ⊆ F j := by
    induction s using Finset.strongInductionOn generalizing a with
    | _ s ih =>
      obtain ⟨j, hj⟩ := hc a (forced g a) s
      by_cases h : ↑s ⊆ f a (forced g a) j
      · refine ⟨e (a, j), ?_⟩
        simp only [F, Equiv.symm_apply_apply]
        exact union_subset h (hf a _ j).2
      obtain ⟨x, hx, ho⟩ := not_subset.mp h
      obtain ⟨i, hi⟩ := (hj x hx).resolve_left ho
      obtain ⟨l, hl⟩ := ih _ (Finset.erase_ssubset hx) (i :: a)
      rw [forced, hi, Finset.coe_insert] at hl
      refine ⟨l, fun y hy ↦ hl ?_⟩
      rcases hy with hy | hy
      · by_cases he : y = x
        · exact Or.inr (Or.inl he)
        · exact Or.inl (Finset.mem_erase.mpr ⟨he, hy⟩)
      · exact Or.inr (Or.inr hy)
  refine ⟨F, fun j ↦ ?_, fun s ↦ ?_⟩
  · simpa only [F, Prod.mk.eta, Equiv.apply_symm_apply] using
      (hf (e.symm j).1 (forced g (e.symm j).1) (e.symm j).2).1
  obtain ⟨j, hj⟩ := hit s []
  exact ⟨j, subset_union_left.trans hj⟩

/-- Under CH the refinement retains the ω-Rothberger property. -/
theorem omega (ch : continuum.{0} = aleph 1) : Wins .omega .one .sequence Space := by
  classical
  change @Wins .omega .one .sequence Base refined
  choose! F hf hc using pickAll ch
  let : TopologicalSpace Base := refined
  refine ⟨fun U j ↦ {F U j}, fun U V _ he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun j ↦ ⟨singleton_subset_iff.mpr (hf U hu j), _, rfl⟩, fun s hs ↦ ?_⟩
  change s.Finite at hs
  obtain ⟨j, hj⟩ := hc U hu hs.toFinset
  exact ⟨_, mem_iUnion.mpr ⟨j, rfl⟩, by simpa using hj⟩

end TopologyByExample.LuzinDeletion

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.PairedLuzin
section _Consolidated_005

/-!
# A Rothberger space failing the ω-Lindelöf property

Two copies of a Luzin set are concentrated on disjoint countable dense sets of real
parameters. Open sets containing only finitely many matched pairs form an ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace
open Cardinal (continuum aleph)

namespace TopologyByExample.PairedLuzin

open CoverGames

private theorem denseSets : ∃ D : Bool → Set ℝ, (∀ b, (D b).Countable ∧ Dense (D b)) ∧
    Disjoint (D false) (D true) := by
  obtain ⟨T, ht, hc, hd⟩ := dense_irrational.exists_countable_dense_subset
  refine ⟨fun b ↦ if b then T else range (fun q : ℚ ↦ (q : ℝ)), fun b ↦ ?_, ?_⟩
  · cases b
    · exact ⟨countable_range _, Rat.denseRange_cast⟩
    · exact ⟨hc, hd⟩
  · exact disjoint_left.mpr fun _ hx hy ↦ ht hy hx

/-- Two disjoint countable dense subsets of the line. -/
noncomputable def D := denseSets.choose

/-- Each copy has anchor points and isolated points. -/
inductive Point
  /-- An anchor for one copy. -/
  | anchor (b : Bool) (x : D b)
  /-- An isolated point of that copy. -/
  | leaf (b : Bool) (x : GenericLuzinSpace)

open Point

instance : TopologicalSpace Point where
  IsOpen U := ∀ b x, anchor b x ∈ U → ∃ V : Set ℝ, IsOpen V ∧ x.val ∈ V ∧
    ∀ y : GenericLuzinSpace, y.val ∈ V → leaf b y ∈ U
  isOpen_univ _ _ _ := ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ ho hp b x h := by
    obtain ⟨V, hv, hx, hf⟩ := ho b x h.1
    obtain ⟨W, hw, hy, hg⟩ := hp b x h.2
    exact ⟨V ∩ W, hv.inter hw, ⟨hx, hy⟩, fun _ h ↦ ⟨hf _ h.1, hg _ h.2⟩⟩
  isOpen_sUnion _ ho b x h := by
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp h
    obtain ⟨V, hv, hx, hf⟩ := ho _ hu b x hm
    exact ⟨V, hv, hx, fun y hy ↦ subset_sUnion_of_mem hu (hf y hy)⟩

private theorem facts (b : Bool) : (D b).Countable ∧ Dense (D b) :=
  denseSets.choose_spec.1 b

instance : Nontrivial Point := by
  obtain ⟨x, hx⟩ := (facts false).2.nonempty
  obtain ⟨y, hy⟩ := (facts true).2.nonempty
  exact ⟨_, _, show anchor false ⟨x, hx⟩ ≠ anchor true ⟨y, hy⟩ by simp⟩

/-- The labels occurring in both copies in a given subset. -/
def pair (U : Set Point) :=
  {x : GenericLuzinSpace | leaf false x ∈ U ∧ leaf true x ∈ U}

private def coords : Point → ℝ
  | anchor _ x => x.val
  | leaf _ y => y.val

/-- Every finite set has an open neighbourhood meeting both copies at only finitely many
matching isolated points. -/
theorem finite_pairs (s : Set Point) (hs : s.Finite) :
    ∃ U : Set Point, IsOpen U ∧ s ⊆ U ∧ (pair U).Finite := by
  let A (b : Bool) := (coords '' s) ∩ D b
  have ha (b : Bool) : IsClosed (A b) := ((hs.image _).inter_of_left _).isClosed
  have hd : Disjoint (A false) (A true) :=
    denseSets.choose_spec.2.mono inter_subset_right inter_subset_right
  obtain ⟨V, W, hv, hw, hV, hW, hd⟩ := normal_separation (ha false) (ha true) hd
  let O (b : Bool) := if b then W else V
  let U := s ∪ {y | ∃ b x, y = leaf b x ∧ x.val ∈ O b}
  refine ⟨U, ?_, subset_union_left, ?_⟩
  · intro b x hx
    have hm : anchor b x ∈ s := by
      rcases hx with h | ⟨i, y, h, -⟩
      · exact h
      · cases h
    have ht : x.val ∈ A b := ⟨⟨_, hm, rfl⟩, x.property⟩
    refine ⟨O b, ?_, ?_, fun y hy ↦ Or.inr ⟨b, y, rfl, hy⟩⟩
    · cases b <;> assumption
    · cases b
      · exact hV ht
      · exact hW ht
  · have hi (b : Bool) : Function.Injective (leaf b) := fun _ _ h ↦ (leaf.inj h).2
    apply ((hs.preimage (hi false).injOn).union (hs.preimage (hi true).injOn)).subset
    rintro x ⟨hx, hy⟩
    rcases hx with h | ⟨i, y, e, h⟩
    · exact Or.inl h
    rcases hy with h' | ⟨j, z, e', h'⟩
    · exact Or.inr h'
    cases e
    cases e'
    exact (disjoint_left.mp hd h h').elim

/-- There is no countable ω-subcover of the indicated cover. -/
theorem not_omegaLindelof (ch : continuum.{0} = aleph 1) :
    ¬CountableSubcover .omega Point := by
  intro h
  let U := {u : Set Point | IsOpen u ∧ (pair u).Finite}
  have hn := GenericLuzinSpace.not_countable ch
  have hu : Legal .omega U := by
    obtain ⟨u, ho, -, hf⟩ := finite_pairs _ finite_empty
    refine ⟨⟨u, ho, hf⟩, fun _ he ↦ he.1, fun _ he ↦ ?_, fun s hs ↦ ?_⟩
    · have ht : (pair univ).Finite := he.2
      have eq : pair univ = univ := eq_univ_of_forall fun _ ↦ ⟨mem_univ _, mem_univ _⟩
      exact hn (countable_univ_iff.mp (eq ▸ ht.countable))
    · obtain ⟨v, hv, hh, hf⟩ := finite_pairs s hs
      exact ⟨v, ⟨hv, hf⟩, hh⟩
  obtain ⟨V, hv, hc, hh⟩ := h.out U hu
  apply hn
  apply countable_univ_iff.mp
  apply (hc.biUnion fun u hm ↦ (hv hm).2.countable).mono
  intro x _
  obtain ⟨v, hm, he⟩ := hh {leaf false x, leaf true x} (finite_singleton _ |>.insert _)
  exact mem_iUnion₂.mpr ⟨v, hm, he (by simp), he (by simp)⟩

/-- Any open set containing all anchors misses only countably many points. -/
theorem concentrated (ch : continuum.{0} = aleph 1) (U : Set Point) (ho : IsOpen U)
    (ha : ∀ b x, anchor b x ∈ U) : Uᶜ.Countable := by
  have small (b : Bool) : {y : GenericLuzinSpace | leaf b y ∉ U}.Countable := by
    choose V hv hm hs using fun x ↦ ho b x (ha b x)
    have hd : Dense (⋃ x, V x) := (facts b).2.mono fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩
    have hn := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_iUnion hv, hd⟩).2
    have hc := (GenericLuzinSpace.isLuzinSet ch).countable_inter _ hn.isMeagre
    apply (hc.preimage (Subtype.val_injective (p := fun z ↦ z ∈ genericLuzinSet))).mono
    intro y hy
    refine ⟨y.property, fun hh ↦ ?_⟩
    obtain ⟨x, hx⟩ := mem_iUnion.mp hh
    exact hy (hs x y hx)
  apply (countable_iUnion fun b ↦ (small b).image (leaf b)).mono
  rintro (⟨b, x⟩ | ⟨b, y⟩) h
  · exact (h (ha b x)).elim
  · exact mem_iUnion.mpr ⟨b, y, h, rfl⟩

/-- Use the first block of selections for the anchors and the second for the leftover set. -/
theorem rothberger (ch : continuum.{0} = aleph 1) : Wins .point .one .sequence Point := by
  classical
  let A := ⋃ b, range (anchor b)
  have hc : A.Countable := countable_iUnion fun b ↦ by
    have := (facts b).1.to_subtype
    exact countable_range _
  have hn : A.Nonempty := by
    obtain ⟨x, hx⟩ := (facts true).2.nonempty
    exact ⟨anchor true ⟨x, hx⟩, mem_iUnion.mpr ⟨true, mem_range_self _⟩⟩
  obtain ⟨a, ha⟩ := hc.exists_eq_range hn
  let e := Denumerable.eqv (ℕ × ℕ)
  have sel (U : ℕ → Set (Set Point)) (hu : ∀ n, Legal .point (U n)) :
      ∃ f : ℕ → Set Point, (∀ n, f n ∈ U n) ∧ ∀ x, ∃ n, x ∈ f n := by
    choose v hv hm using fun n (x : Point) ↦ (hu n).2.2.2 {x} ⟨x, rfl⟩
    let B := ⋃ i, v (e (0, i)) (a i)
    have ho : IsOpen B := isOpen_iUnion fun _ ↦ (hu _).2.1 _ (hv _ _)
    have hb := concentrated ch B ho (by
      intro b x
      have hmem : anchor b x ∈ A := mem_iUnion.mpr ⟨b, mem_range_self _⟩
      rw [ha] at hmem
      obtain ⟨j, he⟩ := hmem
      exact mem_iUnion.mpr ⟨j, hm _ _ (mem_singleton_iff.mpr he.symm)⟩)
    obtain ⟨r, hr⟩ := (hb.insert (a 0)).exists_eq_range (insert_nonempty _ _)
    let t (n : ℕ) := if (e.symm n).1 = 0 then a (e.symm n).2 else r (e.symm n).2
    refine ⟨fun n ↦ v n (t n), fun _ ↦ hv _ _, fun x ↦ ?_⟩
    by_cases hx : x ∈ B
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hx
      exact ⟨e (0, j), by simpa [t] using hj⟩
    have hh : x ∈ range r := hr ▸ (show x ∈ insert (a 0) Bᶜ from Or.inr hx)
    obtain ⟨j, rfl⟩ := hh
    exact ⟨e (1, j), by simpa [t] using hm (e (1, j)) (r j) (mem_singleton _)⟩
  choose! f hf hh using sel
  refine ⟨fun U n ↦ {f U n}, fun U V _ he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨j, hj⟩ := hh U hu x
  exact ⟨_, mem_iUnion.mpr ⟨j, rfl⟩, singleton_subset_iff.mpr hj⟩

end TopologyByExample.PairedLuzin

end
end _Consolidated_005
