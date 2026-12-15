/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.GridProperties

/-!
# The line with doubled rationals

The line with doubled rationals is the subspace of the everywhere doubled line consisting of the
lower line and the upper points over the rational coordinates. A basic neighbourhood of a doubled
point `q'` is `q'` together with a punctured interval of the lower line about `q`.

## Main statements

* `TopologyByExample.LineWithDoubledRationals.secondCountableTopology`: it is second countable.
* `.locallyCompactSpace`, `.charts`, `.hemicompact`: it is locally compact, locally 1-Euclidean
  and hemicompact.
* `.not_t2Space`, `.not_collectionwiseHausdorffSpace`, `.not_locallyRelativelyCompactSpace`: the
  failures of separation, of collectionwise separation and of local relative compactness.
* `.not_symmetrizable`: it is not symmetrizable, by a Baire category argument on the lower line.
* `.not_countablyMetacompactSpace`: it is not countably metacompact.

## Tags

doubled line, locally metrizable, symmetrizable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.EverywhereDoubledLine (pt coord lower)

local notation "dupper" => TopologyByExample.EverywhereDoubledLine.upper

namespace TopologyByExample

/-- The points of the everywhere doubled line that lie on the lower line or over a rational
coordinate. -/
def doubledRationalsCarrier : Set EverywhereDoubledLine :=
  {q | q ∈ dupper → ∃ r : ℚ, (r : ℝ) = coord q}

/-- The *line with doubled rationals*: the subspace of the everywhere doubled line consisting of
the lower line and the upper points over the rationals. -/
def LineWithDoubledRationals : Type :=
  ↥doubledRationalsCarrier

namespace LineWithDoubledRationals

noncomputable instance : TopologicalSpace LineWithDoubledRationals :=
  instTopologicalSpaceSubtype

/-- The line with doubled rationals is nonempty. -/
instance : Nonempty LineWithDoubledRationals :=
  ⟨⟨lower 0, fun h ↦ by
    obtain ⟨x, hx⟩ := h
    exact absurd (EverywhereDoubledLine.pt_injective.1 hx).2 (by decide)⟩⟩

/-- The inclusion into the everywhere doubled line. -/
def val : LineWithDoubledRationals → EverywhereDoubledLine :=
  Subtype.val

theorem isEmbedding_val : Topology.IsEmbedding val :=
  Topology.IsEmbedding.subtypeVal

theorem continuous_val : Continuous val :=
  continuous_subtypeVal

theorem val_injective : Function.Injective val :=
  Subtype.val_injective

/-- The coordinate of a point. -/
def coord' (p : LineWithDoubledRationals) : ℝ :=
  coord (val p)

theorem continuous_coord' : Continuous coord' :=
  EverywhereDoubledLine.continuous_coord.comp continuous_val

theorem lower_notMem_upper (t : ℝ) : lower t ∉ dupper := by
  rintro ⟨x, hx⟩
  exact absurd (EverywhereDoubledLine.pt_injective.1 hx).2 (by decide)

/-- The point `(t, 0)` of the lower line. -/
def lower' (t : ℝ) : LineWithDoubledRationals :=
  ⟨lower t, fun h ↦ (lower_notMem_upper t h).elim⟩

/-- The point over the rational `r` of the dupper line. -/
def upper' (r : ℚ) : LineWithDoubledRationals :=
  ⟨pt r true, fun _ ↦ ⟨r, by simp⟩⟩

@[simp] theorem val_lower' (t : ℝ) : val (lower' t) = lower t := rfl

@[simp] theorem val_upper' (r : ℚ) : val (upper' r) = pt r true := rfl

@[simp] theorem coord'_lower' (t : ℝ) : coord' (lower' t) = t := by
  simp [coord', lower']
  rfl

@[simp] theorem coord'_upper' (r : ℚ) : coord' (upper' r) = r := by
  simp [coord', upper']
  rfl

theorem continuous_lower' : Continuous lower' :=
  Continuous.subtype_mk EverywhereDoubledLine.continuous_lower _

/-- The dupper points. -/
def Up : Set LineWithDoubledRationals :=
  val ⁻¹' dupper

theorem mem_Up {p : LineWithDoubledRationals} : p ∈ Up ↔ val p ∈ dupper :=
  Iff.rfl

theorem lower'_notMem_Up (t : ℝ) : lower' t ∉ Up :=
  lower_notMem_upper t

theorem upper'_mem_Up (r : ℚ) : upper' r ∈ Up :=
  ⟨r, rfl⟩

theorem eq_lower_of_notMem_upper {q : EverywhereDoubledLine} (h : q ∉ dupper) :
    q = lower (coord q) := by
  have he : (EverywhereDoubledLine.toProd q).2 = false := by
    cases hi : (EverywhereDoubledLine.toProd q).2
    · rfl
    · exact (h ⟨coord q, by simpa only [hi] using EverywhereDoubledLine.pt_coord q⟩).elim
  have := EverywhereDoubledLine.pt_coord q
  rw [he] at this
  exact this.symm

theorem eq_lower'_of_notMem_Up {p : LineWithDoubledRationals} (h : p ∉ Up) :
    p = lower' (coord' p) :=
  val_injective (eq_lower_of_notMem_upper h)

theorem isClosed_Up : IsClosed Up :=
  EverywhereDoubledLine.isClosed_upper.preimage continuous_val

theorem isDiscrete_Up : IsDiscrete Up := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun p hp ↦ ?_
  obtain ⟨W, hW, hWs⟩ :=
    isDiscrete_iff_forall_mem_exists_isOpen.1 EverywhereDoubledLine.isDiscrete_upper (val p) hp
  refine ⟨val ⁻¹' W, hW.preimage continuous_val, ?_⟩
  ext q
  have := Set.ext_iff.1 hWs (val q)
  simp only [mem_inter_iff, mem_preimage, mem_singleton_iff] at this ⊢
  rw [Up, mem_preimage]
  exact this.trans val_injective.eq_iff

/-! ### Charts -/

/-- The chart through `p`: it sends the coordinate of `p` to `p`, and every other `t` to the point
`(t, 0)`. -/
noncomputable def chart (p : LineWithDoubledRationals) (t : ℝ) : LineWithDoubledRationals :=
  ⟨EverywhereDoubledLine.chart (val p) t, by
    by_cases h : t = coord (val p)
    · rw [h, EverywhereDoubledLine.chart_coord]
      exact p.property
    · rw [EverywhereDoubledLine.chart_of_ne h]
      exact fun hu ↦ (lower_notMem_upper t hu).elim⟩

@[simp] theorem val_chart (p : LineWithDoubledRationals) (t : ℝ) :
    val (chart p t) = EverywhereDoubledLine.chart (val p) t := rfl

@[simp] theorem chart_coord' (p : LineWithDoubledRationals) : chart p (coord' p) = p :=
  val_injective (EverywhereDoubledLine.chart_coord _)

theorem chart_of_ne {p : LineWithDoubledRationals} {t : ℝ} (h : t ≠ coord' p) :
    chart p t = lower' t :=
  val_injective (EverywhereDoubledLine.chart_of_ne h)

@[simp] theorem coord'_chart (p : LineWithDoubledRationals) (t : ℝ) : coord' (chart p t) = t :=
  EverywhereDoubledLine.coord_chart _ _

theorem continuous_chart (p : LineWithDoubledRationals) : Continuous (chart p) :=
  Continuous.subtype_mk (EverywhereDoubledLine.continuous_chart _) _

/-- Each chart is an open embedding. -/
theorem isOpenEmbedding_chart (p : LineWithDoubledRationals) :
    Topology.IsOpenEmbedding (chart p) := by
  have hemb : Topology.IsEmbedding (chart p) :=
    Topology.IsEmbedding.of_comp (continuous_chart p) continuous_val
      (EverywhereDoubledLine.isOpenEmbedding_chart (val p)).isEmbedding
  refine ⟨hemb, ?_⟩
  have : range (chart p) = val ⁻¹' range (EverywhereDoubledLine.chart (val p)) := by
    ext q
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨t, rfl⟩
    · rintro ⟨t, ht⟩
      exact ⟨t, val_injective ht⟩
  rw [this]
  exact (EverywhereDoubledLine.isOpenEmbedding_chart _).isOpen_range.preimage continuous_val

/-- The neighbourhoods of `p` are the images of those of its coordinate under its chart. -/
theorem nhds_eq (p : LineWithDoubledRationals) : 𝓝 p = map (chart p) (𝓝 (coord' p)) := by
  rw [(isOpenEmbedding_chart p).map_nhds_eq, chart_coord']

/-- The punctured neighbourhoods of `p` are the images of those of its coordinate. -/
theorem nhdsNE_eq (p : LineWithDoubledRationals) :
    𝓝[≠] p = map (chart p) (𝓝[≠] (coord' p)) := by
  rw [nhdsWithin, nhds_eq, ← map_inf_principal_preimage, nhdsWithin]
  congr 3
  ext t
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
  constructor
  · intro h ht
    exact h (by rw [ht, chart_coord'])
  · intro h hq
    exact h (by simpa using congrArg coord' hq)

/-! ### Values -/

/-- The line with doubled rationals is T₁. -/
theorem t1Space : T1Space LineWithDoubledRationals :=
  have := EverywhereDoubledLine.t1Space
  isEmbedding_val.t1Space

/-- The line with doubled rationals is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace LineWithDoubledRationals := by
  refine ⟨fun q n hn ↦ ?_⟩
  rw [nhds_eq] at hn ⊢
  obtain ⟨s, hs, hsn, hsc⟩ := local_compact_nhds (X := ℝ) hn
  exact ⟨chart q '' s, image_mem_map hs, image_subset_iff.2 hsn,
    hsc.image (continuous_chart q)⟩

/-- The line with doubled rationals is locally 1-Euclidean: each point has a chart onto the real
line. -/
theorem charts : LocalModels.Charts LineWithDoubledRationals ℝ := by
  constructor
  intro x
  simpa using (LocalModels.self (coord' x)).push (isOpenEmbedding_chart x)

/-- The two points over `r` have the same punctured neighbourhoods. -/
theorem nhdsNE_upper'_lower' (r : ℚ) : 𝓝[≠] (upper' r) = 𝓝[≠] (lower' r) := by
  rw [nhdsNE_eq, nhdsNE_eq, coord'_upper', coord'_lower']
  refine map_congr (eventually_nhdsWithin_of_forall fun t ht ↦ ?_)
  rw [chart_of_ne (by simpa using ht), chart_of_ne (by simpa using ht)]

/-- No point of the line with doubled rationals is isolated. -/
instance (p : LineWithDoubledRationals) : (𝓝[≠] p).NeBot := by
  rw [nhdsNE_eq]
  infer_instance

/-- The line with doubled rationals is not Hausdorff: the two points over `0` have no disjoint
neighbourhoods. -/
theorem not_t2Space : ¬T2Space LineWithDoubledRationals := by
  intro h
  have hne : upper' 0 ≠ lower' ((0 : ℚ) : ℝ) := fun he ↦ by
    have := congrArg val he
    simp only [val_upper', val_lower'] at this
    exact absurd (EverywhereDoubledLine.pt_injective.1 this).2 (by decide)
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
  have h1 : U ∈ 𝓝[≠] (upper' 0) := mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hxU)
  have h2 : V ∈ 𝓝[≠] (upper' 0) := by
    rw [nhdsNE_upper'_lower']
    exact mem_nhdsWithin_of_mem_nhds (hV.mem_nhds hyV)
  obtain ⟨z, hz1, hz2⟩ := Filter.nonempty_of_mem (inter_mem h1 h2)
  exact hUV.le_bot ⟨hz1, hz2⟩

/-- The line with doubled rationals is not collectionwise Hausdorff: the pair of points over `0`
is closed and discrete but cannot be separated. -/
theorem not_collectionwiseHausdorffSpace :
    ¬CollectionwiseHausdorffSpace LineWithDoubledRationals := by
  intro h
  have := t1Space
  have hne : upper' 0 ≠ lower' ((0 : ℚ) : ℝ) := fun he ↦ by
    have := congrArg val he
    simp only [val_upper', val_lower'] at this
    exact absurd (EverywhereDoubledLine.pt_injective.1 this).2 (by decide)
  let D : Set LineWithDoubledRationals := {upper' 0, lower' ((0 : ℚ) : ℝ)}
  have hDf : D.Finite := (finite_singleton _).insert _
  obtain ⟨U, hU, hmem, hdisj⟩ := h.expand D hDf.isClosed (hDf.isDiscrete)
  let a : D := ⟨upper' 0, by simp [D]⟩
  let b : D := ⟨lower' ((0 : ℚ) : ℝ), by simp [D]⟩
  have hab : a ≠ b := fun he ↦ hne (congrArg Subtype.val he)
  have h1 : U a ∈ 𝓝[≠] (upper' 0) := mem_nhdsWithin_of_mem_nhds ((hU a).mem_nhds (hmem a))
  have h2 : U b ∈ 𝓝[≠] (upper' 0) := by
    rw [nhdsNE_upper'_lower']
    exact mem_nhdsWithin_of_mem_nhds ((hU b).mem_nhds (hmem b))
  obtain ⟨z, hz1, hz2⟩ := Filter.nonempty_of_mem (inter_mem h1 h2)
  exact (hdisj hab).le_bot ⟨hz1, hz2⟩

theorem eq_upper'_of_mem_Up {p : LineWithDoubledRationals} (h : p ∈ Up) :
    ∃ r : ℚ, p = upper' r := by
  obtain ⟨x, hx⟩ := h
  obtain ⟨r, hr⟩ := p.property ⟨x, hx⟩
  have hc : coord (val p) = x := by rw [← hx]; simp
  have hrx : (r : ℝ) = x := (hr : (r : ℝ) = coord (val p)).trans hc
  exact ⟨r, val_injective (by rw [val_upper', hrx]; exact hx.symm)⟩

theorem upper'_injective : Function.Injective upper' := fun r s h ↦ by
  have := congrArg coord' h
  simpa using this

theorem lower'_eq_chart (t : ℝ) : lower' t = chart (lower' 0) t := by
  by_cases h : t = coord' (lower' 0)
  · rw [h, chart_coord']
    simp
  · rw [chart_of_ne h]

/-- The line with doubled rationals is second countable: it is covered by countably many open
copies of the real line. -/
theorem secondCountableTopology : SecondCountableTopology LineWithDoubledRationals := by
  let f : Option ℚ → ℝ → LineWithDoubledRationals
    | none => chart (lower' 0)
    | some r => chart (upper' r)
  have hf : ∀ i, Topology.IsOpenEmbedding (f i) := by
    rintro (_ | r) <;> exact isOpenEmbedding_chart _
  have hcover : ∀ p, ∃ i t, f i t = p := by
    intro p
    by_cases hp : p ∈ Up
    · obtain ⟨r, rfl⟩ := eq_upper'_of_mem_Up hp
      exact ⟨some r, _, chart_coord' _⟩
    · refine ⟨none, coord' p, ?_⟩
      change chart (lower' 0) (coord' p) = p
      rw [← lower'_eq_chart]
      exact (eq_lower'_of_notMem_Up hp).symm
  have hB : IsTopologicalBasis (⋃ i, (fun b ↦ f i '' b) '' countableBasis ℝ) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro u hu
      obtain ⟨i, hi⟩ := mem_iUnion.1 hu
      obtain ⟨b, hb, rfl⟩ := hi
      exact (hf i).isOpenMap _ (isOpen_of_mem_countableBasis hb)
    · intro a u ha hu
      obtain ⟨i, t, rfl⟩ := hcover a
      obtain ⟨v, hv, htv, hvu⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
        (show t ∈ f i ⁻¹' u from ha) (hu.preimage (hf i).continuous)
      exact ⟨f i '' v, mem_iUnion.2 ⟨i, v, hv, rfl⟩, ⟨t, htv, rfl⟩, image_subset_iff.2 hvu⟩
  exact hB.secondCountableTopology (countable_iUnion fun i ↦
    (countable_countableBasis ℝ).image _)

/-- Every neighbourhood of a point `p` contains the points `(t, 0)` for `t` in some interval
`(coord' p, u)`. -/
theorem exists_Ioo_subset_of_mem_nhds {p : LineWithDoubledRationals}
    {U : Set LineWithDoubledRationals} (hU : U ∈ 𝓝 p) :
    ∃ u, coord' p < u ∧ ∀ t ∈ Ioo (coord' p) u, lower' t ∈ U := by
  rw [nhds_eq, mem_map] at hU
  obtain ⟨u, hu, hsub⟩ := exists_Ico_subset_of_mem_nhds hU ⟨coord' p + 1, lt_add_one _⟩
  refine ⟨u, hu, fun t ht ↦ ?_⟩
  have := hsub ⟨ht.1.le, ht.2⟩
  rwa [mem_preimage, chart_of_ne ht.1.ne'] at this

/-- The line with doubled rationals is not locally relatively compact: the closure of a
neighbourhood of a point contains infinitely many of the closed discrete upper points. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace LineWithDoubledRationals := by
  intro ⟨h⟩
  obtain ⟨U, hU, hqU, hc⟩ := h (lower' 0)
  obtain ⟨u, hu, hsub⟩ := exists_Ioo_subset_of_mem_nhds (hU.mem_nhds hqU)
  simp only [coord'_lower'] at hu hsub
  have hfin : (closure U ∩ Up).Finite :=
    (hc.inter_right isClosed_Up).finite (isDiscrete_Up.mono inter_subset_right)
  obtain ⟨a, ha0, hau⟩ := exists_rat_btwn hu
  obtain ⟨b, hab, hbu⟩ := exists_rat_btwn hau
  have hab' : (a : ℚ) < b := by exact_mod_cast hab
  have hinf : (upper' '' Ioo a (b : ℚ)).Infinite :=
    (Ioo_infinite hab').image upper'_injective.injOn
  refine hinf.mono ?_ hfin
  rintro _ ⟨r, hr, rfl⟩
  refine ⟨mem_closure_iff_nhds.2 fun V hV ↦ ?_, upper'_mem_Up r⟩
  obtain ⟨v, hv, hvsub⟩ := exists_Ioo_subset_of_mem_nhds hV
  simp only [coord'_upper'] at hv hvsub
  have hr1 : (a : ℝ) < r := by exact_mod_cast hr.1
  have hr2 : (r : ℝ) < b := by exact_mod_cast hr.2
  obtain ⟨s, hs⟩ := nonempty_Ioo.2 (lt_min hv (hr2.trans hbu))
  exact ⟨lower' s, hvsub s ⟨hs.1, hs.2.trans_le (min_le_left _ _)⟩,
    hsub s ⟨ha0.trans (hr1.trans hs.1), hs.2.trans_le (min_le_right _ _)⟩⟩

/-- The enumeration of the rationals used for the compact exhaustion. -/
noncomputable def enum (n : ℕ) : ℚ :=
  Denumerable.ofNat ℚ n

theorem enum_injective : Function.Injective enum :=
  (Denumerable.eqv ℚ).symm.injective

theorem enum_surjective : Function.Surjective enum :=
  (Denumerable.eqv ℚ).symm.surjective

/-- The line with doubled rationals is hemicompact. -/
theorem hemicompact : CompactTests.Hemicompact LineWithDoubledRationals := by
  refine ⟨⟨fun n ↦ chart (lower' 0) '' Icc (-(n : ℝ)) n ∪
    ⋃ k ∈ Iic n, chart (upper' (enum k)) '' Icc (-(n : ℝ)) n, fun n ↦ ?_, fun A hA ↦ ?_⟩⟩
  · refine (isCompact_Icc.image (continuous_chart _)).union ?_
    exact (finite_Iic n).isCompact_biUnion fun k _ ↦ isCompact_Icc.image (continuous_chart _)
  · obtain ⟨u, hu⟩ := (hA.image continuous_coord').bddAbove
    obtain ⟨l, hl⟩ := (hA.image continuous_coord').bddBelow
    obtain ⟨n, hn⟩ := exists_nat_ge (max u (-l))
    have hfin : (A ∩ Up).Finite :=
      (hA.inter_right isClosed_Up).finite (isDiscrete_Up.mono inter_subset_right)
    have hN : {k : ℕ | upper' (enum k) ∈ A}.Finite := by
      refine (hfin.preimage (f := fun k ↦ upper' (enum k)) ?_).subset ?_
      · intro j _ k _ h
        exact enum_injective (upper'_injective h)
      · intro k hk
        exact ⟨hk, upper'_mem_Up _⟩
    obtain ⟨m, hm⟩ := hN.bddAbove
    refine ⟨max n m, fun p hp ↦ ?_⟩
    have hb : coord' p ∈ Icc (-(max n m : ℕ) : ℝ) (max n m : ℕ) := by
      have h1 : coord' p ≤ u := hu ⟨p, hp, rfl⟩
      have h2 : l ≤ coord' p := hl ⟨p, hp, rfl⟩
      have h3 : ((n : ℕ) : ℝ) ≤ ((max n m : ℕ) : ℝ) := by exact_mod_cast le_max_left n m
      constructor
      · linarith [le_max_right u (-l)]
      · linarith [le_max_left u (-l)]
    by_cases hpu : p ∈ Up
    · obtain ⟨r, rfl⟩ := eq_upper'_of_mem_Up hpu
      obtain ⟨k, rfl⟩ := enum_surjective r
      right
      refine mem_iUnion₂.2 ⟨k, le_trans (hm hp) (le_max_right _ _), ⟨_, hb, ?_⟩⟩
      simpa using chart_coord' (upper' (enum k))
    · left
      refine ⟨coord' p, hb, ?_⟩
      rw [← lower'_eq_chart]
      exact (eq_lower'_of_notMem_Up hpu).symm

/-- The rational tails in the upper points. -/
def upperRationalTail (n : ℕ) : Set LineWithDoubledRationals :=
  upper' '' {q | n ≤ Encodable.encode q}

theorem isClosed_upperRationalTail (n : ℕ) : IsClosed (upperRationalTail n) :=
  isClosed_of_subset_discrete_closed
    (by rintro _ ⟨q, _, rfl⟩; exact upper'_mem_Up q) isDiscrete_Up isClosed_Up

theorem antitone_upperRationalTail : Antitone upperRationalTail := by
  intro m n hmn
  exact image_mono fun q hq ↦ hmn.trans hq

theorem iInter_upperRationalTail : ⋂ n, upperRationalTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := upper'_injective (hrx.trans hqx.symm)
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

/-- The coordinates of an upper rational tail are dense in the real line. -/
theorem dense_coord'_upperRationalTail (n : ℕ) : Dense (coord' '' upperRationalTail n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨upper' q, ⟨q, ?_, rfl⟩, by simp⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The line with doubled rationals is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace LineWithDoubledRationals := by
  apply not_countablyMetacompactSpace_of_dense_traces lower' continuous_lower'
    upperRationalTail isClosed_upperRationalTail antitone_upperRationalTail
    iInter_upperRationalTail
  intro n U hU hFU
  apply dense_iff_closure_eq.mpr
  have hsub : coord' '' upperRationalTail n ⊆ closure (lower' ⁻¹' U) := by
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨u, hpu, hu⟩ := exists_Ioo_subset_of_mem_nhds (hU.mem_nhds (hFU hp))
    apply closure_mono (show Ioo (coord' p) u ⊆ lower' ⁻¹' U from fun t ht ↦ hu t ht)
    rw [closure_Ioo hpu.ne]
    exact ⟨le_rfl, hpu.le⟩
  simpa only [closure_closure] using
    ((dense_coord'_upperRationalTail n).mono hsub).closure_eq

/-- The line with doubled rationals is not symmetrizable. A symmetric system of balls testing
openness would give, by the Baire category theorem on the lower line, a rational `q` and a
sequence of lower points converging to `q` whose balls miss the upper points; the lower copy of the
sequence together with `q` would then be closed, though every neighbourhood of the upper point over
`q` meets it. -/
theorem not_symmetrizable : ¬Develop.Symmetrizable LineWithDoubledRationals := by
  rintro ⟨B, -, hs, hanti, hsep, ho⟩
  let A (k : ℕ) : Set ℝ := {t | B k (lower' t) ⊆ Upᶜ}
  have hcover : ∀ t : ℝ, ∃ k, t ∈ A k := fun t ↦ by
    obtain ⟨k, hk⟩ := (ho _).1 isClosed_Up.isOpen_compl (lower' t) (lower'_notMem_Up t)
    exact ⟨k, hk⟩
  have hU : ⋃ k, closure (A k) = univ :=
    eq_univ_of_forall fun t ↦ by
      obtain ⟨k, hk⟩ := hcover t
      exact mem_iUnion.2 ⟨k, subset_closure hk⟩
  obtain ⟨k, hk⟩ := nonempty_interior_of_iUnion_of_closed (fun k ↦ isClosed_closure) hU
  obtain ⟨r, hr⟩ := Rat.denseRange_cast.exists_mem_open isOpen_interior hk
  have hq : (r : ℝ) ∈ closure (A k \ {(r : ℝ)}) := by
    rw [mem_closure_iff_nhds]
    intro t ht
    have hI : interior t ∩ interior (closure (A k)) ∈ 𝓝 (r : ℝ) :=
      inter_mem (interior_mem_nhds.2 ht) (isOpen_interior.mem_nhds hr)
    obtain ⟨p, ⟨hp1, hp2⟩, hpr⟩ := Filter.nonempty_of_mem
      (inter_mem (mem_nhdsWithin_of_mem_nhds hI) (self_mem_nhdsWithin (s := {(r : ℝ)}ᶜ)))
    obtain ⟨a, ha1, ha2⟩ := mem_closure_iff.1 (interior_subset hp2)
      (interior t ∩ interior (closure (A k)) ∩ {(r : ℝ)}ᶜ) (by
        exact (isOpen_interior.inter isOpen_interior).inter isClosed_singleton.isOpen_compl)
      ⟨⟨hp1, hp2⟩, hpr⟩
    exact ⟨a, interior_subset ha1.1.1, ha2, ha1.2⟩
  obtain ⟨a, ha, hlim⟩ := mem_closure_iff_seq_limit.1 hq
  let S : Set LineWithDoubledRationals := lower' '' insert (r : ℝ) (range a)
  have hSc : IsClosed S := by
    rw [← isOpen_compl_iff, ho]
    intro p hp
    by_cases hpU : p ∈ Up
    · have : ∃ n0, lower' (r : ℝ) ∉ B n0 p := by
        by_contra hcon
        push Not at hcon
        have := hsep p _ hcon
        exact lower'_notMem_Up _ (this ▸ hpU)
      obtain ⟨n0, hn0⟩ := this
      refine ⟨max k n0, fun z hz hzS ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hzS
      rcases hy with rfl | ⟨j, rfl⟩
      · exact hn0 (hanti p (le_max_right k n0) hz)
      · have h1 : lower' (a j) ∈ B k p := hanti p (le_max_left k n0) hz
        have h2 : p ∈ B k (lower' (a j)) := hs _ _ _ h1
        exact (((ha j).1 : a j ∈ A k) h2) hpU
    · have hne : coord' p ∉ insert (r : ℝ) (range a) := fun hc ↦
        hp ⟨_, hc, (eq_lower'_of_notMem_Up hpU).symm⟩
      have hW : IsOpen (coord' ⁻¹' (insert (r : ℝ) (range a))ᶜ) :=
        (hlim.isCompact_insert_range.isClosed.isOpen_compl).preimage continuous_coord'
      obtain ⟨n, hn⟩ := (ho _).1 hW p hne
      refine ⟨n, fun z hz hzS ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hzS
      exact hn hz (by simpa using hy)
  have hmem : upper' r ∈ Sᶜ := by
    rintro ⟨y, -, hy⟩
    have := congrArg val hy
    simp only [val_upper', val_lower'] at this
    exact absurd (EverywhereDoubledLine.pt_injective.1 this).2 (by decide)
  have hn : Sᶜ ∈ 𝓝 (upper' r) := hSc.isOpen_compl.mem_nhds hmem
  rw [nhds_eq, mem_map] at hn
  rw [coord'_upper'] at hn
  obtain ⟨j, hj⟩ := (hlim.eventually hn).exists
  have hne : a j ≠ coord' (upper' r) := by simpa using (ha j).2
  rw [chart_of_ne hne] at hj
  exact hj ⟨a j, Or.inr (mem_range_self _), rfl⟩

end LineWithDoubledRationals

end TopologyByExample
