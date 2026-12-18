/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle022
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.Theorems.StrongRigidity

/-!
# A strongly rigid Baire Miller biconnected set under CH

A transfinite recursion of length `ω₁` modifies Miller's biconnected set. In the stage
handling a map `g : seed → carrier`, the stage step either defeats `g` or records the
fact (S): outside a countable set of forbidden points, `g` has a limit at each point,
and that limit lies in the seed, in a fixed countable set, or equals the point. Under CH this
gives a planar set `RigidBaireMillerSet.Space` that is a nondegenerate metrizable
biconnected space without dispersion point (a Lipham space), is rigid, and is *strongly rigid*:
every continuous self-map is constant or the identity. Hence it admits no H-space structure.

## Main declarations

* `RigidBaireMillerSet.Space`: the set, defined using CH.
* `RigidBaireMillerSet.t1Space`, `nontrivial`, `biconnectedSpace`, `not_hasDispersionPoint`,
  `baireSpace`, `hasCountableDispersionSet`, `rigidSpace`.
* `RigidBaireMillerSet.continuous_eq_const_or_id`, `not_hSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.RigidBaireMiller

open MillerPlane MillerCH BaireMiller AsymmetricBaireMiller

/-- Strong step: given `g : seed → carrier`, countable `history` and `D`, choose a sequence
`antiSeq : ℕ → carrier` outside `seed`, `history`, and `⋃ r ∈ D, composant r`, and an optional
`banned : Option carrier` outside `seed ∪ D ∪ range antiSeq`, such that either `g` has no limit at
`antiSeq 0`, or `g` has limit the banned point there, or (S) holds: every point outside the
forbidden set has a limit under `g`, lying in `seed ∪ D` or equal to the point. -/
theorem exists_strong_step {ι : Type*} [Countable ι]
    (g : seed → carrier) (history : ι → LocalCurve seedPlane)
    {D : Set carrier} (hD : D.Countable) :
    ∃ (antiSeq : ℕ → carrier) (banned : Option carrier),
      (∀ n, antiSeq n ∉ seed) ∧
      (∀ n i, (antiSeq n).val ∉ (history i).curve) ∧
      (∀ n, ∀ r ∈ D, antiSeq n ∉ composant r) ∧
      (∀ b, banned = some b → b ∉ seed ∧ b ∉ D ∧ ∀ n, b ≠ antiSeq n) ∧
      (¬HasSeedLim g (antiSeq 0) ∨
        (∃ b, banned = some b ∧ HasSeedLim g (antiSeq 0) ∧ seedLim g (antiSeq 0) = b) ∨
        (∀ z : carrier, z ∉ seed → (∀ i, z.val ∉ (history i).curve) →
          (∀ r ∈ D, z ∉ composant r) →
          HasSeedLim g z ∧ (seedLim g z ∈ seed ∨ seedLim g z ∈ D ∨ seedLim g z = z))) := by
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
  have hFc : ∀ z : carrier, z ∉ seed → (∀ i, z.val ∉ (history i).curve) →
      (∀ r ∈ D, z ∉ composant r) → z ∈ Forbiddenᶜ := by
    intro z hs hh hd hz
    rcases hz with (hz | hz) | hz
    · exact hs hz
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hz
      exact hh i hi
    · obtain ⟨r, hr, hrc⟩ := mem_iUnion₂.mp hz
      exact hd r hr hrc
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
  -- Case 3: (S) holds; take any point outside the (meagre) forbidden set.
  obtain ⟨z₀, hz₀, -⟩ := (dense_of_mem_residual hMF).exists_mem_open isOpen_univ ⟨p₀, trivial⟩
  obtain ⟨hns, hnh, hnd⟩ := hnotF hz₀
  refine ⟨fun _ ↦ z₀, none, fun _ ↦ hns, fun _ ↦ hnh, fun _ ↦ hnd, (fun _ h ↦ by cases h),
    Or.inr (Or.inr fun z hzs hzh hzd ↦ ⟨h1 z (hFc z hzs hzh hzd), ?_⟩)⟩
  by_cases hs : seedLim g z ∈ seed
  · exact Or.inl hs
  by_cases hd : seedLim g z ∈ D
  · exact Or.inr (Or.inl hd)
  exact Or.inr (Or.inr (h2 z (hFc z hzs hzh hzd) hs hd))

/-- One transfinite stage of the strongly rigid Baire-Miller CH recursion. -/
theorem exists_strong_stage_step (enumSep : OmegaOne → GoodSeparator)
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
        (∃ D : Set carrier, D.Countable ∧ ∀ z : carrier, z ∉ seed →
          (∀ b (hb : b < a), z.val ∉ (old b hb).curve.curve) → (∀ r ∈ D, z ∉ composant r) →
          HasSeedLim (enumMap a) z ∧
            (seedLim (enumMap a) z ∈ seed ∨ seedLim (enumMap a) z ∈ D ∨
              seedLim (enumMap a) z = z))) ∧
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
    exists_strong_step g history ((hD.insert p).insert q)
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
  refine ⟨out, hpB, hqO, hqW, ?_, ?_, ?_,
    hantiCase.imp_right (Or.imp_right fun hS ↦ ⟨_, (hD.insert p).insert q,
      fun z hs hh hd ↦ hS z hs (fun i ↦ hh i.val i.property) hd⟩),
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


/-- The transfinite sequence of strongly rigid Baire-Miller stages. -/
def strongStages (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) (enumMap : OmegaOne → (seed → carrier)) :
    OmegaOne → AsymStage :=
  wellFounded_lt.fix fun a old ↦
    (exists_strong_stage_step enumSep enumTrace enumBaire enumMap a old).choose

/-- Specification of `strongStages`. -/
theorem strongStages_spec (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (enumBaire : OmegaOne → BaireTarget) (enumMap : OmegaOne → (seed → carrier)) (a : OmegaOne) :
    let s := strongStages enumSep enumTrace enumBaire enumMap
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
        (∃ D : Set carrier, D.Countable ∧ ∀ z : carrier, z ∉ seed →
          (∀ b < a, z.val ∉ (s b).curve.curve) → (∀ r ∈ D, z ∉ composant r) →
          HasSeedLim (enumMap a) z ∧
            (seedLim (enumMap a) z ∈ seed ∨ seedLim (enumMap a) z ∈ D ∨
              seedLim (enumMap a) z = z))) ∧
      Disjoint (s a).curve.curve
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
          (Subtype.val : carrier → ℝ × ℝ) '' (s a).stagePts ∪
          ⋃ b : Iio a, (Subtype.val : carrier → ℝ × ℝ) '' (s b.val).stagePts) := by
  dsimp only
  rw [strongStages, WellFounded.fix_eq]
  exact (exists_strong_stage_step enumSep enumTrace enumBaire enumMap a
    (fun b _ ↦ strongStages enumSep enumTrace enumBaire enumMap b)).choose_spec


/-- Under CH, the strongly rigid Baire-Miller subset of `MillerPlane.carrier`. -/
def strongBaireMillerSet (hCH : continuum.{0} = aleph 1) : Set carrier :=
  seed ∪ ⋃ a : OmegaOne, (strongStages (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).stagePts

end TopologyByExample.RigidBaireMiller

namespace TopologyByExample.RigidBaireMillerSet

open MillerPlane MillerCH BaireMiller AsymmetricBaireMiller RigidBaireMiller

/-- The strongly rigid Baire-Miller subset of `MillerPlane.carrier`, defaulting to `∅` when CH
fails. -/
def rigidSet : Set carrier := by
  classical
  exact if h : continuum.{0} = aleph 1 then strongBaireMillerSet h else ∅

/-- Under CH, a separable, metrizable, Baire, non-completely-metrizable, strongly rigid Lipham
space. -/
abbrev Space := rigidSet

theorem set_eq (hCH : continuum.{0} = aleph 1) :
    rigidSet = strongBaireMillerSet hCH := by
  unfold rigidSet
  exact dite_eq_left hCH

/-- The stage sequence of the construction. -/
abbrev stg (hCH : continuum.{0} = aleph 1) :=
  strongStages (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH)

theorem dense (hCH : continuum.{0} = aleph 1) : Dense rigidSet := by
  rw [set_eq hCH]
  exact seed_dense.mono subset_union_left

theorem countable_composant_inter (hCH : continuum.{0} = aleph 1) (q : carrier) :
    (rigidSet ∩ composant q).Countable := by
  rw [set_eq hCH]
  unfold strongBaireMillerSet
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
        exact (strongStages_spec _ _ _ _ a₀).2.2.2.2.1 a hlt x₀ hx₀s x (Or.inl hxa)
          (mem_composant_symm
            (indecomposable_carrier.mem_composant_trans (mem_composant_symm hx₀q) hxq))
      · exact hxa
      · exfalso
        exact (strongStages_spec _ _ _ _ a).2.2.2.2.1 a₀ hgt x hxa x₀ (Or.inl hx₀s)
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
    IsPreconnected rigidSet := by
  rw [set_eq hCH]
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B seedPlane
  · obtain ⟨a, ha⟩ := (exists_separator_enumeration hCH).choose_spec ⟨B, hBc, hBp, hBs, hdis⟩
    have hpB : (stg hCH a).point.val ∈ B := by
      have h := (strongStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).1
      change (stg hCH a).point.val ∈ ((exists_separator_enumeration hCH).choose a).val at h
      rwa [ha] at h
    exact ⟨(stg hCH a).point, Or.inr (mem_iUnion.mpr ⟨a, Or.inl rfl⟩), hpB⟩
  · rw [not_disjoint_iff] at hdis
    obtain ⟨_, hpB, p, hpS, rfl⟩ := hdis
    exact ⟨p, Or.inl hpS, hpB⟩

theorem widelyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    WidelyConnectedSpace Space :=
  widelyConnectedSpace_of_countable_composant_intersections
    (isPreconnected hCH) (countable_composant_inter hCH)

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial Space := by
  have hp₀ : p₀ ∈ rigidSet := by
    rw [set_eq hCH]; exact Or.inl p₀_mem_seed
  have hp₁ : p₁ ∈ rigidSet := by
    rw [set_eq hCH]; exact Or.inl p₁_mem_seed
  exact ⟨⟨⟨p₀, hp₀⟩, ⟨p₁, hp₁⟩, fun h ↦ p₀_ne_p₁ (congrArg Subtype.val h)⟩⟩

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty Space := by
  have := nontrivial hCH; infer_instance

theorem metrizableSpace : MetrizableSpace Space := inferInstance

theorem secondCountableTopology : SecondCountableTopology Space := inferInstance

private theorem mem_trace_of_mem_curve (hCH : continuum.{0} = aleph 1) (a : OmegaOne) {p : carrier}
    (hpM : p ∈ rigidSet) (hpJ : p.val ∈ (stg hCH a).curve.curve) :
    p ∈ (eTr hCH a).val := by
  rw [set_eq hCH] at hpM
  have hdis := (strongStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.2.2
  rcases hpM with hpS | hxU
  · by_contra hpnot
    exact hdis.notMem_of_mem_left hpJ (Or.inl (Or.inl (mem_image_of_mem _ ⟨hpS, hpnot⟩)))
  · obtain ⟨_, ⟨b, rfl⟩, hpb⟩ := hxU
    rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact (hdis.notMem_of_mem_left hpJ
        (Or.inr (mem_iUnion.mpr ⟨⟨b, hlt⟩, mem_image_of_mem _ hpb⟩))).elim
    · exact (hdis.notMem_of_mem_left hpJ (Or.inl (Or.inr (mem_image_of_mem _ hpb)))).elim
    · exact ((strongStages_spec _ _ _ _ b).2.2.2.1 a hgt p hpb hpJ).elim

private theorem biconnected_and_no_dispersion (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace Space ∧ ¬HasDispersionPoint Space := by
  let _ : WidelyConnectedSpace Space := widelyConnectedSpace hCH
  let _ : Nontrivial Space := nontrivial hCH
  let sepFamily : Set (Set Space) :=
    range fun a : OmegaOne ↦
      (Subtype.val : Space → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stg hCH a).curve.curve)
  have hsep : ∀ S ∈ sepFamily, MillerTheory.SeparatingSet S := by
    rintro _ ⟨a, rfl⟩
    exact (stg hCH a).curve.separating_carrier.preimage_subtype (dense hCH)
  have hnotB : ¬MillerTheory.HasPropertyB sepFamily := by
    rintro ⟨Q, hQ⟩
    let D₁ : Set carrier :=
      {p : carrier | ∃ hp : p ∈ seed,
        (⟨p, by change p ∈ rigidSet; rw [set_eq hCH]; exact Or.inl hp⟩ :
          Space) ∈ Q}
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
        (show z ∈ Q from (Subtype.ext rfl : (⟨z.val, _⟩ : Space) = z) ▸ hpQ)
    · obtain ⟨a, ha⟩ := (exists_trace_enumeration hCH).choose_spec ⟨seed \ D₁, sdiff_subset, hloc₂⟩
      obtain ⟨z, hzS, hzQ⟩ := (hQ _ ⟨a, rfl⟩).1
      have hz_tr : z.val ∈ (eTr hCH a).val := mem_trace_of_mem_curve hCH a z.property hzS
      have hzD₂ : z.val ∈ seed \ D₁ := by
        change z.val ∈ ((exists_trace_enumeration hCH).choose a).val at hz_tr
        rwa [ha] at hz_tr
      exact hzD₂.2 ⟨hzD₂.1, by simpa using hzQ⟩
  exact MillerTheory.biconnected_no_dispersion sepFamily hsep hnotB

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace Space := (biconnected_and_no_dispersion hCH).1

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint Space := (biconnected_and_no_dispersion hCH).2

theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace Space :=
  not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
    (dense hCH) (countable_composant_inter hCH)

theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet Space := by
  let D : Set Space :=
    (Subtype.val : Space → carrier) ⁻¹' seed
  refine ⟨D, seed_countable.preimage Subtype.val_injective, fun C hCsub hCconn ↦ ?_⟩
  by_contra hnot
  have hwide := widelyConnectedSpace hCH
  have hCdense : Dense C := hwide.dense_of_preconnected C hCconn hnot
  have hsep : MillerTheory.SeparatingSet
      ((Subtype.val : Space → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stg hCH ⊥).curve.curve)) :=
    (stg hCH ⊥).curve.separating_carrier.preimage_subtype (dense hCH)
  obtain ⟨x, hxS, hxC⟩ := hsep.inter_nonempty hCconn hCdense
  have hxSeed : x.val ∈ seed :=
    (eTr hCH ⊥).property.1 (mem_trace_of_mem_curve hCH ⊥ x.property hxS)
  exact hCsub hxC hxSeed

theorem baireSpace (hCH : continuum.{0} = aleph 1) : BaireSpace Space := by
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
    have hGm_open : IsOpen ((Subtype.val : Space → carrier) ⁻¹' G) :=
      hGo.preimage continuous_subtypeVal
    obtain ⟨u, huG, huU⟩ := dense_iff_inter_open.mp (hUd n) _ hGm_open ⟨⟨m, hmM⟩, hmG⟩
    exact ⟨u.val, huG, (Set.ext_iff.mp (hWU n) u).mpr huU⟩
  let T : BaireTarget := ⟨(O, W), hOo, hOne, fun n ↦ ⟨hWo n, hWd n⟩⟩
  obtain ⟨a, ha⟩ := (exists_baire_enumeration hCH).choose_spec T
  let q := (stg hCH a).bairePoint
  have hqO : q ∈ O := by
    have h := (strongStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.1
    change q ∈ ((exists_baire_enumeration hCH).choose a).val.1 at h
    rwa [ha] at h
  have hqW : ∀ n, q ∈ W n := fun n ↦ by
    have h := (strongStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.1 n
    change q ∈ ((exists_baire_enumeration hCH).choose a).val.2 n at h
    rwa [ha] at h
  let q' : Space :=
    ⟨q, by
      change q ∈ rigidSet
      rw [set_eq hCH]; exact Or.inr (mem_iUnion.mpr ⟨a, Or.inr (Or.inl rfl)⟩)⟩
  refine ⟨q', (Set.ext_iff.mp hOV q').mp hqO,
    mem_iInter.mpr fun n ↦ (Set.ext_iff.mp (hWU n) q').mp (hqW n)⟩

theorem t1Space : T1Space Space := inferInstance

/-- The seed, viewed inside `Space`, is dense. -/
theorem dense_seed_preimage (hCH : continuum.{0} = aleph 1) :
    Dense ((Subtype.val : Space → carrier) ⁻¹' seed) := by
  rw [dense_iff_inter_open]
  intro V hVo ⟨v₀, hv₀⟩
  obtain ⟨O, hOo, hOV⟩ := isOpen_induced_iff.mp hVo
  have hOne : O.Nonempty := ⟨v₀.val, (Set.ext_iff.mp hOV v₀).mpr hv₀⟩
  obtain ⟨s, hsS, hsO⟩ := seed_dense.exists_mem_open hOo hOne
  have hsM : s ∈ rigidSet := by rw [set_eq hCH]; exact Or.inl hsS
  exact ⟨⟨s, hsM⟩, (Set.ext_iff.mp hOV ⟨s, hsM⟩).mp hsO, hsS⟩

/-- The rigid set meets each curve of the recursion in a countable set. -/
theorem countable_curve_inter (hCH : continuum.{0} = aleph 1) (b : OmegaOne) :
    (rigidSet ∩ (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stg hCH b).curve.curve).Countable := by
  refine (seed_countable.union ((OmegaOne.countable_Iic b).biUnion
    fun c _ ↦ (stg hCH c).stagePts_countable)).mono ?_
  rintro x ⟨hxM, hxJ⟩
  rw [set_eq hCH] at hxM
  rcases hxM with hxS | hxU
  · exact Or.inl hxS
  · obtain ⟨_, ⟨c, rfl⟩, hxc⟩ := hxU
    refine Or.inr (mem_biUnion (x := c) ?_ hxc)
    by_contra hcb
    exact (strongStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) c).2.2.2.1 b
      (not_le.mp hcb) x hxc hxJ

/-- Under CH, every continuous self-map of `Space` is constant or the identity. -/
theorem continuous_eq_const_or_id (hCH : continuum.{0} = aleph 1) :
    ∀ f : Space → Space, Continuous f → (∃ c, f = fun _ ↦ c) ∨ f = id := by
  intro f hf
  have : WidelyConnectedSpace Space := widelyConnectedSpace hCH
  let incl : seed → Space :=
    fun s ↦ ⟨s.val, by change s.val ∈ rigidSet; rw [set_eq hCH]; exact Or.inl s.property⟩
  let g : seed → carrier := fun s ↦ (f (incl s)).val
  obtain ⟨a, ha⟩ := (exists_map_enumeration hCH).choose_spec g
  have ha_eq : eMap hCH a = g := ha
  -- `f` is the limit map
  have hlim_eq : ∀ z : Space,
      HasSeedLim g z.val ∧ seedLim g z.val = (f z).val := by
    intro z
    have ht : Tendsto g (Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val)) (𝓝 (f z).val) := by
      have hcont : Tendsto (fun x : Space ↦ (f x).val) (𝓝 z) (𝓝 (f z).val) :=
        (continuous_subtypeVal.comp hf).continuousAt.tendsto
      have hcomap : Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val) =
          Filter.comap incl (𝓝 z) := by
        symm
        rw [nhds_subtype_eq_comap, Filter.comap_comap]
        rfl
      rw [hcomap]
      exact hcont.comp Filter.tendsto_comap
    have hhas : HasSeedLim g z.val := ⟨(f z).val, ht⟩
    have : (Filter.comap (Subtype.val : seed → carrier) (𝓝 z.val)).NeBot :=
      comap_seed_nhds_neBot z.val
    exact ⟨hhas, tendsto_nhds_unique (tendsto_seedLim hhas) ht⟩
  have hspec := (strongStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.2.1
  rw [ha_eq] at hspec
  have hantiM : ∀ n, (stg hCH a).antiSeq n ∈ rigidSet := fun n ↦ by
    rw [set_eq hCH]
    exact Or.inr (mem_iUnion.mpr ⟨a, Or.inr (Or.inr ⟨n, rfl⟩)⟩)
  rcases hspec with h1 | ⟨c, hban, _, hceq⟩ | ⟨D, hDc, hS⟩
  · exact (h1 (hlim_eq ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).1).elim
  · exfalso
    have hcM : c ∈ rigidSet := by
      rw [← hceq, (hlim_eq ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).2]
      exact (f ⟨(stg hCH a).antiSeq 0, hantiM 0⟩).property
    rw [set_eq hCH] at hcM
    have hbanSpec :=
      (strongStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) a).2.2.2.2.2.1 c hban
    rcases hcM with hcS | hxU
    · exact hbanSpec.1 hcS
    · obtain ⟨_, ⟨b, rfl⟩, hcb⟩ := hxU
      rcases lt_trichotomy b a with hlt | rfl | hgt
      · exact hbanSpec.2.2 b hlt hcb
      · exact hbanSpec.2.1 hcb
      · exact (strongStages_spec (eSep hCH) (eTr hCH) (eBa hCH) (eMap hCH) b).2.2.2.2.1
          a hgt c hcb c (Or.inr hban) (mem_composant_self c)
  · -- Case (S): apply Lemma W.
    let E' : Set carrier :=
      seed ∪ (⋃ b : Iio a, rigidSet ∩ (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stg hCH b).curve.curve) ∪
        ⋃ r ∈ D, rigidSet ∩ composant r
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    have hE' : E'.Countable :=
      (seed_countable.union
        (countable_iUnion fun b : Iio a ↦ countable_curve_inter hCH b.val)).union
        (hDc.biUnion fun r _ ↦ countable_composant_inter hCH r)
    refine StrongRigidity.eq_const_or_eq_id_of_widelyConnected hf
      (Q := (Subtype.val : Space → carrier) ⁻¹' (seed ∪ D))
      (E := (Subtype.val : Space → carrier) ⁻¹' E')
      ((seed_countable.union hDc).preimage Subtype.val_injective)
      (hE'.preimage Subtype.val_injective) fun z hz ↦ ?_
    have hzs : z.val ∉ seed := fun h ↦ hz (Or.inl (Or.inl h))
    have hzc : ∀ b < a, z.val.val ∉ (stg hCH b).curve.curve := fun b hb h ↦
      hz (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨b, hb⟩, z.property, h⟩)))
    have hzd : ∀ r ∈ D, z.val ∉ composant r := fun r hr h ↦
      hz (Or.inr (mem_biUnion hr ⟨z.property, h⟩))
    obtain ⟨-, hz'⟩ := hS z.val hzs hzc hzd
    rw [(hlim_eq z).2] at hz'
    rcases hz' with h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr h)
    · exact Or.inr (Subtype.ext h)

/-- Under CH, `Space` is rigid: its only self-homeomorphism is the identity. -/
theorem rigidSpace (hCH : continuum.{0} = aleph 1) : RigidSpace Space := by
  have := nontrivial hCH
  refine ⟨fun h ↦ ?_⟩
  rcases continuous_eq_const_or_id hCH h h.continuous with ⟨c, hc⟩ | he
  · obtain ⟨x, y, hxy⟩ := exists_pair_ne Space
    exact (hxy (h.injective ((congrFun hc x).trans (congrFun hc y).symm))).elim
  · exact Homeomorph.ext fun x ↦ congrFun he x

/-- Under CH, `Space` has at least three points. -/
theorem exists_three_points (hCH : continuum.{0} = aleph 1) :
    ∃ x y z : Space, x ≠ y ∧ y ≠ z ∧ x ≠ z := by
  have := nontrivial hCH
  have : PreconnectedSpace Space := (widelyConnectedSpace hCH).toPreconnectedSpace
  have : Infinite Space := by
    by_contra hfin
    have : Finite Space := not_infinite_iff_finite.mp hfin
    have : DiscreteTopology Space := inferInstance
    exact not_subsingleton Space (PreconnectedSpace.trivial_of_discrete)
  let e := Infinite.natEmbedding Space
  exact ⟨e 0, e 1, e 2, fun h ↦ by simpa using e.injective h,
    fun h ↦ by simpa using e.injective h, fun h ↦ by simpa using e.injective h⟩

/-- Under CH, `Space` admits no H-space structure. -/
theorem not_hSpace (hCH : continuum.{0} = aleph 1) : ¬AdmitsHSpaceStructure Space := by
  have := biconnectedSpace hCH
  have : T1Space Space := t1Space
  have : TotallyPathDisconnectedSpace Space :=
    totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace
  exact StrongRigidity.not_admitsHSpaceStructure (exists_three_points hCH)
    (continuous_eq_const_or_id hCH)

end TopologyByExample.RigidBaireMillerSet

end
