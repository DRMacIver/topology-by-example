/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubledBaireMillerSet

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
    have : seed = ⋃ s ∈ seed, ({s} : Set carrier) := by ext x; simp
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
    have : E = ⋃ z ∈ E, ({z} : Set carrier) := by ext x; simp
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
    have : {b | (none : Option carrier) = some b} = ∅ := by ext b; simp
    rw [this]; exact countable_empty
  | some b₀ =>
    have : {b | (some b₀ : Option carrier) = some b} = {b₀} := by ext b; simp [eq_comm]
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
