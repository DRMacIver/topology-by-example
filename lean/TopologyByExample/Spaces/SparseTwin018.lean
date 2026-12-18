/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Theorems.GridProperties

/-!
# `TopologyByExample.Spaces.SparseTwin018`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.Brooms
section _Consolidated_001

/-!
# The infinite broom and the closed infinite broom

For `n : ℕ` let `Lₙ` be the segment from the origin to `(1, 1 / (n + 1))` in the plane, the set of
points `(t, t / (n + 1))` with `t ∈ [0, 1]`. The *infinite broom* is the union of the `Lₙ` with the
half-open segment `(1 / 2, 1] × {0}`; the *closed infinite broom* is the union of the `Lₙ` with the
whole segment `[0, 1] × {0}`, and is the closure of the infinite broom. Both carry the subspace
topology of the plane.

Every point of the closed broom off the vertical axis lies on a segment through the origin, and its
slope `y / x` is one of the countably many numbers `0` and `1 / (n + 1)`. So a connected set of
points with `x > 0` has constant slope: it lies on one segment. This gives the failure of local
connectedness of both brooms at `(1, 0)`, whose neighbourhoods contain the points `(1, 1 / (n + 1))`
of other segments, and the failure of path connectedness of the infinite broom: a path leaving
`(1, 0)` stays on the axis segment `(1 / 2, 1] × {0}`, which is closed in the infinite broom, since
the infinite broom has no point `(x, 0)` with `0 < x ≤ 1 / 2`. The infinite broom is not weakly
locally compact at the origin, because every neighbourhood of the origin contains points
`(x, x / (n + 1))` converging to the missing point `(x, 0)`.

## Main definitions

* `TopologyByExample.Broom.bristles`: the union of the segments `Lₙ`.
* `TopologyByExample.Broom.infiniteBroom`, `TopologyByExample.InfiniteBroom`: the infinite broom.
* `TopologyByExample.Broom.closedInfiniteBroom`, `TopologyByExample.ClosedInfiniteBroom`: the
  closed infinite broom.

## Main statements

* `TopologyByExample.Broom.closure_infiniteBroom`: the closure of the infinite broom is the closed
  infinite broom.
* `TopologyByExample.Broom.slope_eq_of_isPreconnected`: a preconnected subset of the closed broom
  off the vertical axis lies on one segment.
* `TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace`,
  `TopologyByExample.InfiniteBroom.sigmaCompactSpace`,
  `TopologyByExample.InfiniteBroom.preconnectedSpace`,
  `TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace`,
  `TopologyByExample.InfiniteBroom.not_locallyConnectedSpace`,
  `TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace`,
  `TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace`.
* `TopologyByExample.ClosedInfiniteBroom.instCompactSpace`,
  `TopologyByExample.ClosedInfiniteBroom.pathPreconnectedSpace`,
  `TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace`.

## Tags

infinite broom, closed infinite broom, locally connected, path connected, locally compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Metric

namespace TopologyByExample

namespace Broom

/-- The map `(t, s) ↦ (t, t s)`, which sends `[0, 1] × {s}` onto the segment from the origin to
`(1, s)`. -/
def spread (q : ℝ × ℝ) : ℝ × ℝ := (q.1, q.1 * q.2)

/-- The map `spread` is continuous. -/
theorem continuous_spread : Continuous spread := by
  unfold spread
  fun_prop

/-- The slopes `1 / (n + 1)`, `n : ℕ`, of the segments of the broom. -/
noncomputable def slopes : Set ℝ := range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)

/-- The bristles of the broom: the union of the segments from the origin to `(1, 1 / (n + 1))`. -/
noncomputable def bristles : Set (ℝ × ℝ) := spread '' (Icc 0 1 ×ˢ slopes)

/-- The infinite broom: the segments from the origin to `(1, 1 / (n + 1))`, together with the
half-open segment `(1 / 2, 1] × {0}`. -/
noncomputable def infiniteBroom : Set (ℝ × ℝ) := bristles ∪ Ioc (1 / 2 : ℝ) 1 ×ˢ {0}

/-- The closed infinite broom: the segments from the origin to `(1, 1 / (n + 1))`, together with
the segment `[0, 1] × {0}`. -/
noncomputable def closedInfiniteBroom : Set (ℝ × ℝ) := bristles ∪ Icc (0 : ℝ) 1 ×ˢ {0}

/-- A point lies on the bristles if and only if it is `(t, t / (n + 1))` for some `t ∈ [0, 1]`
and `n : ℕ`. -/
theorem mem_bristles {p : ℝ × ℝ} :
    p ∈ bristles ↔ ∃ n : ℕ, p.1 ∈ Icc (0 : ℝ) 1 ∧ p.2 = p.1 * (1 / ((n : ℝ) + 1)) := by
  constructor
  · rintro ⟨q, ⟨hq1, n, hn⟩, rfl⟩
    exact ⟨n, hq1, by simp [spread, hn]⟩
  · rintro ⟨n, hp1, hp2⟩
    exact ⟨(p.1, 1 / ((n : ℝ) + 1)), ⟨hp1, n, rfl⟩, Prod.ext rfl hp2.symm⟩

/-- The origin lies on the bristles. -/
theorem zero_mem_bristles : ((0 : ℝ), (0 : ℝ)) ∈ bristles :=
  mem_bristles.2 ⟨0, ⟨le_rfl, zero_le_one⟩, by simp⟩

/-- The end `(1, 1 / (n + 1))` of the `n`-th segment lies on the bristles. -/
theorem tip_mem_bristles (n : ℕ) : ((1 : ℝ), 1 / ((n : ℝ) + 1)) ∈ bristles :=
  mem_bristles.2 ⟨n, ⟨zero_le_one, le_rfl⟩, by simp⟩

/-- The only point of the bristles on the horizontal axis is the origin. -/
theorem fst_eq_zero_of_mem_bristles {p : ℝ × ℝ} (hp : p ∈ bristles) (h2 : p.2 = 0) : p.1 = 0 := by
  obtain ⟨n, -, hn⟩ := mem_bristles.1 hp
  rw [h2] at hn
  have : (1 : ℝ) / ((n : ℝ) + 1) ≠ 0 := by positivity
  exact (mul_eq_zero.1 hn.symm).resolve_right this

/-- The slopes lie in the set of abscissae of the teeth of the comb. -/
theorem slopes_subset_teeth : slopes ⊆ CombSpace.teeth := subset_insert _ _

/-- The closed broom is the image of `[0, 1] × T` under `spread`, where `T` is the set `0`,
`1 / (n + 1)`. -/
theorem closedInfiniteBroom_eq : closedInfiniteBroom = spread '' (Icc 0 1 ×ˢ CombSpace.teeth) := by
  have h0 : spread '' (Icc 0 1 ×ˢ {0}) = Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) := by
    ext p
    simp only [mem_image, mem_prod, mem_singleton_iff, spread, Prod.exists]
    constructor
    · rintro ⟨t, s, ⟨ht, rfl⟩, rfl⟩
      exact ⟨ht, by simp⟩
    · rintro ⟨hp1, hp2⟩
      exact ⟨p.1, 0, ⟨hp1, rfl⟩, by ext <;> simp [hp2]⟩
  rw [CombSpace.teeth, insert_eq, prod_union, image_union, h0, union_comm]
  rfl

/-- The image under `spread` of `[0, 1] × S` is path connected for every nonempty `S`: each of its
points is joined to the origin along its segment. -/
theorem isPathConnected_spread_image {S : Set ℝ} (hS : S.Nonempty) :
    IsPathConnected (spread '' (Icc 0 1 ×ˢ S)) := by
  set F := spread '' (Icc 0 1 ×ˢ S)
  have key : ∀ p ∈ F, JoinedIn F p (0, 0) := by
    rintro _ ⟨⟨t, s⟩, ⟨ht, hs⟩, rfl⟩
    have hseg : IsPathConnected ((fun τ : ℝ ↦ spread (τ, s)) '' Icc 0 1) :=
      ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.2 zero_le_one)).image
        (continuous_spread.comp (by fun_prop))
    refine (hseg.joinedIn _ (mem_image_of_mem _ ht) _ ?_).mono ?_
    · exact ⟨0, ⟨le_rfl, zero_le_one⟩, by simp [spread]⟩
    · rintro _ ⟨τ, hτ, rfl⟩
      exact mem_image_of_mem _ ⟨hτ, hs⟩
  obtain ⟨s, hs⟩ := hS
  refine isPathConnected_iff.2 ⟨⟨spread (0, s), mem_image_of_mem _ ⟨⟨le_rfl, zero_le_one⟩, hs⟩⟩,
    fun x hx y hy ↦ (key x hx).trans (key y hy).symm⟩

/-- The bristles are path connected. -/
theorem isPathConnected_bristles : IsPathConnected bristles :=
  isPathConnected_spread_image ⟨_, mem_range_self 0⟩

/-- The closed infinite broom is path connected. -/
theorem isPathConnected_closedInfiniteBroom : IsPathConnected closedInfiniteBroom :=
  closedInfiniteBroom_eq ▸ isPathConnected_spread_image ⟨0, CombSpace.zero_mem_teeth⟩

/-- The closed infinite broom is a compact subset of the plane. -/
theorem isCompact_closedInfiniteBroom : IsCompact closedInfiniteBroom :=
  closedInfiniteBroom_eq ▸ (isCompact_Icc.prod CombSpace.isCompact_teeth).image continuous_spread

/-- The closed infinite broom is a closed subset of the plane. -/
theorem isClosed_closedInfiniteBroom : IsClosed closedInfiniteBroom :=
  isCompact_closedInfiniteBroom.isClosed

/-- The infinite broom lies in the closed infinite broom. -/
theorem infiniteBroom_subset : infiniteBroom ⊆ closedInfiniteBroom :=
  union_subset_union_right _ (Set.prod_mono (Ioc_subset_Icc_self.trans
    (Icc_subset_Icc (by norm_num) le_rfl)) le_rfl)

/-- The closure of the bristles is the closed infinite broom. -/
theorem closure_bristles : closure bristles = closedInfiniteBroom := by
  refine Subset.antisymm (closure_minimal (subset_union_left.trans subset_rfl)
    isClosed_closedInfiniteBroom) ?_
  have hT : CombSpace.teeth ⊆ closure slopes :=
    insert_subset (mem_closure_of_tendsto tendsto_one_div_add_atTop_nhds_zero_nat
      (Eventually.of_forall fun n ↦ mem_range_self n)) subset_closure
  rw [closedInfiniteBroom_eq]
  calc spread '' (Icc 0 1 ×ˢ CombSpace.teeth)
      ⊆ spread '' closure (Icc 0 1 ×ˢ slopes) := by
        rw [closure_prod_eq, isClosed_Icc.closure_eq]
        exact image_mono (prod_mono le_rfl hT)
    _ ⊆ closure bristles := image_closure_subset_closure_image continuous_spread

/-- The closure of the infinite broom is the closed infinite broom. -/
theorem closure_infiniteBroom : closure infiniteBroom = closedInfiniteBroom :=
  Subset.antisymm (closure_minimal infiniteBroom_subset isClosed_closedInfiniteBroom)
    (closure_bristles ▸ closure_mono subset_union_left)

/-- A preconnected subset of the closed infinite broom whose points all lie to the right of the
vertical axis lies on a single segment through the origin: any two of its points have the same
slope. The slope `y / x` maps it continuously into the countable set of slopes `0`,
`1 / (n + 1)`. -/
theorem slope_eq_of_isPreconnected {s : Set (ℝ × ℝ)} (hs : IsPreconnected s)
    (hsc : s ⊆ closedInfiniteBroom) (hpos : ∀ p ∈ s, 0 < p.1) {p q : ℝ × ℝ} (hp : p ∈ s)
    (hq : q ∈ s) : p.2 / p.1 = q.2 / q.1 := by
  have himg : (fun r : ℝ × ℝ ↦ r.2 / r.1) '' s ⊆ CombSpace.teeth := by
    rintro _ ⟨r, hr, rfl⟩
    have hr' := hsc hr
    rw [closedInfiniteBroom_eq] at hr'
    obtain ⟨⟨t, a⟩, ⟨-, ha⟩, rfl⟩ := hr'
    have ht : t ≠ 0 := (hpos _ hr).ne'
    simpa only [spread, mul_div_cancel_left₀ _ ht] using ha
  have hcont : ContinuousOn (fun r : ℝ × ℝ ↦ r.2 / r.1) s :=
    continuous_snd.continuousOn.div continuous_fst.continuousOn fun r hr ↦ (hpos r hr).ne'
  exact CombSpace.countable_teeth.isTotallyDisconnected _ himg (hs.image _ hcont)
    (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

/-- The ends `(1, 1 / (n + 1))` of the segments converge to `(1, 0)`. -/
theorem tendsto_tips :
    Tendsto (fun n : ℕ ↦ ((1 : ℝ), 1 / ((n : ℝ) + 1))) atTop (𝓝 (1, 0)) :=
  tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_atTop_nhds_zero_nat

/-- A subspace of the plane between the bristles and the closed infinite broom that contains
`(1, 0)` is not locally connected at that point: a connected neighbourhood of `(1, 0)` to the
right of `x = 1 / 2` would contain an end `(1, 1 / (n + 1))` of a segment, of a different slope. -/
theorem not_locallyConnectedSpace_of_subset {X : Set (ℝ × ℝ)} (hb : bristles ⊆ X)
    (hX : X ⊆ closedInfiniteBroom) (h1 : ((1 : ℝ), (0 : ℝ)) ∈ X) : ¬LocallyConnectedSpace X := by
  intro h
  set e : X := ⟨(1, 0), h1⟩
  have hU : {p : X | 1 / 2 < (p : ℝ × ℝ).1} ∈ 𝓝 e :=
    (isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).mem_nhds
      (by norm_num [e])
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h e _ hU
  have hq : Tendsto (fun n : ℕ ↦ (⟨_, hb (tip_mem_bristles n)⟩ : X)) atTop (𝓝 e) :=
    tendsto_subtype_rng.2 tendsto_tips
  obtain ⟨n, hn⟩ := (hq.eventually hV).exists
  have := slope_eq_of_isPreconnected (hVc.image _ continuous_subtypeVal.continuousOn)
    ((image_subset_iff.2 fun p _ ↦ p.property).trans hX)
    (by rintro _ ⟨p, hp, rfl⟩; exact one_half_pos.trans (hVU hp))
    (mem_image_of_mem _ hn) (mem_image_of_mem _ (mem_of_mem_nhds hV))
  simp only [e, div_one] at this
  exact (by positivity : (1 : ℝ) / ((n : ℝ) + 1) ≠ 0) this

/-- A point of the infinite broom on the horizontal axis is the origin or lies to the right of
`1 / 2`. -/
theorem fst_eq_zero_or_of_mem_infiniteBroom {p : ℝ × ℝ} (hp : p ∈ infiniteBroom) (h2 : p.2 = 0) :
    p.1 = 0 ∨ 1 / 2 < p.1 := by
  rcases hp with hp | ⟨hp, -⟩
  · exact Or.inl (fst_eq_zero_of_mem_bristles hp h2)
  · exact Or.inr hp.1

/-- The infinite broom is the intersection of the closed infinite broom with the union of two open
half-planes and the closed half-plane `x ≤ 0`; in particular it is a Gδ set. -/
theorem infiniteBroom_eq : infiniteBroom = closedInfiniteBroom ∩
    ({p : ℝ × ℝ | 1 / 2 < p.1} ∪ {p | p.2 ≠ 0} ∪ {p | p.1 ≤ 0}) := by
  ext p
  constructor
  · intro hp
    refine ⟨infiniteBroom_subset hp, ?_⟩
    by_cases h2 : p.2 = 0
    · rcases fst_eq_zero_or_of_mem_infiniteBroom hp h2 with h | h
      · exact Or.inr h.le
      · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr h2)
  · rintro ⟨hb | ⟨hp1, hp2⟩, h⟩
    · exact Or.inl hb
    · rw [mem_singleton_iff] at hp2
      rcases h with (h | h) | h
      · exact Or.inr ⟨⟨h, hp1.2⟩, hp2⟩
      · exact absurd hp2 h
      · have hp : p = (0, 0) := Prod.ext (le_antisymm h hp1.1) hp2
        exact hp ▸ Or.inl zero_mem_bristles

/-- The infinite broom is a Gδ subset of the plane. -/
theorem isGδ_infiniteBroom : IsGδ infiniteBroom := by
  rw [infiniteBroom_eq]
  exact isClosed_closedInfiniteBroom.isGδ.inter
    (((isOpen_lt continuous_const continuous_fst).isGδ.union
      (isOpen_ne_fun continuous_snd continuous_const).isGδ).union
      (isClosed_le continuous_fst continuous_const).isGδ)

/-- The infinite broom is a connected subset of the plane: it lies between the path connected
bristles and their closure. -/
theorem isConnected_infiniteBroom : IsConnected infiniteBroom :=
  ⟨⟨_, Or.inl zero_mem_bristles⟩, isPathConnected_bristles.isConnected.isPreconnected.subset_closure
    subset_union_left (closure_bristles ▸ infiniteBroom_subset)⟩

end Broom

open Broom

/-- The infinite broom: the subspace `Broom.infiniteBroom` of the plane. -/
abbrev InfiniteBroom : Type := Broom.infiniteBroom

/-- The closed infinite broom: the subspace `Broom.closedInfiniteBroom` of the plane. -/
abbrev ClosedInfiniteBroom : Type := Broom.closedInfiniteBroom

namespace InfiniteBroom

/-- The origin, the vertex of the infinite broom. -/
def origin : InfiniteBroom := ⟨(0, 0), Or.inl zero_mem_bristles⟩

/-- The point `(1, 0)` of the infinite broom. -/
noncomputable def one : InfiniteBroom := ⟨(1, 0), Or.inr ⟨⟨by norm_num, le_rfl⟩, rfl⟩⟩

/-- The point `(1, 1)`, the end of the first segment. -/
noncomputable def tip : InfiniteBroom := ⟨(1, 1), Or.inl (by simpa using tip_mem_bristles 0)⟩

/-- The infinite broom is nonempty. -/
instance : Nonempty InfiniteBroom := ⟨origin⟩

/-- The infinite broom is completely metrizable: it is a Gδ subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace InfiniteBroom :=
  isGδ_infiniteBroom.isCompletelyMetrizableSpace

/-- The infinite broom is σ-compact: it is the union of the segments `Lₙ` and the segments
`[1 / 2 + 1 / (n + 1), 1] × {0}`. -/
theorem sigmaCompactSpace : SigmaCompactSpace InfiniteBroom := by
  refine isSigmaCompact_iff_sigmaCompactSpace.1 ?_
  have hK : ∀ n : ℕ, IsCompact (spread '' (Icc 0 1 ×ˢ {1 / ((n : ℝ) + 1)}) ∪
      Icc (1 / 2 + 1 / ((n : ℝ) + 1)) 1 ×ˢ ({0} : Set ℝ)) := fun n ↦
    ((isCompact_Icc.prod isCompact_singleton).image continuous_spread).union
      (isCompact_Icc.prod isCompact_singleton)
  convert isSigmaCompact_iUnion_of_isCompact _ hK using 1
  apply Subset.antisymm
  · rintro p (⟨⟨t, a⟩, ⟨ht, n, rfl⟩, rfl⟩ | ⟨hp1, hp2⟩)
    · exact mem_iUnion.2 ⟨n, Or.inl ⟨(t, _), ⟨ht, rfl⟩, rfl⟩⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hp1.1)
      exact mem_iUnion.2 ⟨n, Or.inr ⟨⟨by linarith, hp1.2⟩, hp2⟩⟩
  · refine iUnion_subset fun n ↦ union_subset ?_ ?_
    · rintro _ ⟨⟨t, a⟩, ⟨ht, rfl⟩, rfl⟩
      exact Or.inl ⟨(t, _), ⟨ht, n, rfl⟩, rfl⟩
    · rintro p ⟨hp1, hp2⟩
      exact Or.inr ⟨⟨lt_of_lt_of_le (lt_add_of_pos_right _ (by positivity)) hp1.1, hp1.2⟩, hp2⟩

/-- The infinite broom is preconnected (the study's statement of connectedness). -/
theorem preconnectedSpace : PreconnectedSpace InfiniteBroom :=
  Subtype.preconnectedSpace isConnected_infiniteBroom.isPreconnected

/-- In the infinite broom, `(1, 0)` is not joined to the origin by a path. Along a path starting at
`(1, 0)`, the set of times at which it lies on the axis at abscissa at least `1 / 2` is closed, and
also open, since near such a time the path stays to the right of `x = 1 / 2`, where a connected set
keeps its slope `0`. -/
theorem not_joined_one_origin : ¬Joined one origin := by
  rintro ⟨γ⟩
  set g : ℝ → ℝ × ℝ := fun t ↦ (γ.extend t : ℝ × ℝ) with hg_def
  have hg : Continuous g := continuous_subtypeVal.comp γ.continuous_extend
  have hmem : ∀ t, g t ∈ infiniteBroom := fun t ↦ (γ.extend t).property
  have hclosed : IsClosed {t | (g t).2 = 0 ∧ 1 / 2 ≤ (g t).1} :=
    (isClosed_eq (continuous_snd.comp hg) continuous_const).inter
      (isClosed_le continuous_const (continuous_fst.comp hg))
  have hopen : IsOpen {t | (g t).2 = 0 ∧ 1 / 2 ≤ (g t).1} := by
    rw [Metric.isOpen_iff]
    rintro t ⟨ht2, ht1⟩
    have hgt : 1 / 2 < (g t).1 := by
      rcases fst_eq_zero_or_of_mem_infiniteBroom (hmem t) ht2 with h | h
      · linarith
      · exact h
    have hU : g ⁻¹' {p | 1 / 2 < p.1} ∈ 𝓝 t :=
      hg.continuousAt.preimage_mem_nhds ((isOpen_lt continuous_const continuous_fst).mem_nhds hgt)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    refine ⟨ε, hε, fun s hs ↦ ?_⟩
    have hpos : ∀ p ∈ g '' ball t ε, 0 < p.1 := by
      rintro _ ⟨r, hr, rfl⟩
      exact one_half_pos.trans (hball hr)
    have hsl := slope_eq_of_isPreconnected
      ((Real.ball_eq_Ioo t ε ▸ isPreconnected_Ioo).image g hg.continuousOn)
      (by rintro _ ⟨r, -, rfl⟩; exact infiniteBroom_subset (hmem r))
      hpos (mem_image_of_mem g hs) (mem_image_of_mem g (Metric.mem_ball_self hε))
    rw [ht2, zero_div, div_eq_zero_iff] at hsl
    have hs1 : 1 / 2 < (g s).1 := hball hs
    exact ⟨hsl.resolve_right (by linarith), hs1.le⟩
  have hzero : g 0 = (1, 0) := by simp only [hg_def, Path.extend_zero]; rfl
  have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, by simp only [mem_ofPred_eq, hzero]; norm_num⟩
  have h1 : (1 : ℝ) ∈ {t | (g t).2 = 0 ∧ 1 / 2 ≤ (g t).1} := huniv.symm ▸ mem_univ _
  have hone : g 1 = (0, 0) := by simp only [hg_def, Path.extend_one]; rfl
  rw [mem_ofPred_eq, hone] at h1
  norm_num at h1

/-- The infinite broom is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace InfiniteBroom := fun h ↦
  not_joined_one_origin (h.joined one origin)

/-- The infinite broom is not locally connected, at the point `(1, 0)`. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace InfiniteBroom :=
  not_locallyConnectedSpace_of_subset subset_union_left infiniteBroom_subset
    (Or.inr ⟨⟨by norm_num, le_rfl⟩, rfl⟩)

/-- The infinite broom is not totally path disconnected: the origin and `(1, 1)` are distinct
points joined by a path along the first segment. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace InfiniteBroom := by
  intro h
  have hj : Joined origin tip :=
    ((isPathConnected_bristles.joinedIn _ zero_mem_bristles _
      (by simpa using tip_mem_bristles 0)).mono subset_union_left).joined_subtype
  have := congrArg (fun p : InfiniteBroom ↦ (p : ℝ × ℝ).1) (h.eq_of_joined _ _ hj)
  norm_num [origin, tip] at this

/-- The infinite broom is not weakly locally compact: the origin has no compact neighbourhood. Such
a neighbourhood would contain the points `(x, x / (n + 1))` for some small `x > 0`, and being
closed in the plane, also their limit `(x, 0)`, which is not in the infinite broom. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace InfiniteBroom := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds origin
  obtain ⟨u, hu, huK⟩ := (mem_nhds_subtype _ _ _).1 hKn
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  set x : ℝ := min (ε / 2) (1 / 4) with hx
  have hx0 : 0 < x := lt_min (half_pos hε) (by norm_num)
  have hxε : x < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hx4 : x ≤ 1 / 4 := min_le_right _ _
  have hK' : IsClosed (((↑) : InfiniteBroom → ℝ × ℝ) '' K) :=
    (hK.image continuous_subtypeVal).isClosed
  have hpt : ∀ n : ℕ, (x, x * (1 / ((n : ℝ) + 1))) ∈ infiniteBroom := fun n ↦
    Or.inl (mem_bristles.2 ⟨n, ⟨hx0.le, by linarith⟩, rfl⟩)
  have hin : ∀ n : ℕ, (x, x * (1 / ((n : ℝ) + 1))) ∈ ((↑) : InfiniteBroom → ℝ × ℝ) '' K := by
    intro n
    refine ⟨⟨_, hpt n⟩, huK (hball ?_), rfl⟩
    have h1 : 0 < 1 / ((n : ℝ) + 1) := by positivity
    have h2 : 1 / ((n : ℝ) + 1) ≤ 1 :=
      (div_le_one (by positivity)).2 (by linarith [n.cast_nonneg' (α := ℝ)])
    simp only [origin, mem_ball, Prod.dist_eq, Real.dist_eq, sub_zero]
    rw [abs_of_pos hx0, abs_of_pos (mul_pos hx0 h1)]
    exact max_lt hxε (lt_of_le_of_lt (mul_le_of_le_one_right hx0.le h2) hxε)
  have hlim : Tendsto (fun n : ℕ ↦ (x, x * (1 / ((n : ℝ) + 1)))) atTop (𝓝 (x, 0)) :=
    tendsto_const_nhds.prodMk_nhds (by
      simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_mul x)
  obtain ⟨p, -, hp⟩ := hK'.mem_of_tendsto hlim (Eventually.of_forall hin)
  have hpb := p.property
  rw [hp] at hpb
  rcases fst_eq_zero_or_of_mem_infiniteBroom hpb rfl with h0 | h0
  · exact hx0.ne' h0
  · simp only at h0
    linarith

end InfiniteBroom

namespace ClosedInfiniteBroom

/-- The closed infinite broom is nonempty. -/
instance : Nonempty ClosedInfiniteBroom := ⟨⟨(0, 0), Or.inl zero_mem_bristles⟩⟩

/-- The closed infinite broom is compact. -/
instance instCompactSpace : CompactSpace ClosedInfiniteBroom :=
  isCompact_iff_compactSpace.1 isCompact_closedInfiniteBroom

/-- The closed infinite broom is metrizable. -/
theorem metrizableSpace : MetrizableSpace ClosedInfiniteBroom := inferInstance

/-- The closed infinite broom is path connected (in Mathlib's sense, which includes
nonemptiness). -/
instance instPathConnectedSpace : PathConnectedSpace ClosedInfiniteBroom :=
  isPathConnected_iff_pathConnectedSpace.1 isPathConnected_closedInfiniteBroom

/-- Any two points of the closed infinite broom are joined by a path. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace ClosedInfiniteBroom := inferInstance

/-- The closed infinite broom is not locally connected, at the point `(1, 0)`. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ClosedInfiniteBroom :=
  not_locallyConnectedSpace_of_subset subset_union_left subset_rfl
    (Or.inr ⟨⟨zero_le_one, le_rfl⟩, rfl⟩)

end ClosedInfiniteBroom

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.Earring
section _Consolidated_002

/-!
# The Hawaiian earring

For `n : ℕ` let `Cₙ` be the circle in the plane with centre `(1 / (n + 1), 0)` and radius
`1 / (n + 1)`. All of them pass through the origin. The *Hawaiian earring* is their union, with
the subspace topology of the plane.

Writing a point of `Cₙ` as `(x, ±√(2 r x - x²))` with `r = 1 / (n + 1)` and `0 ≤ x ≤ 2 r` shows that
the earring is the image of a compact set, hence compact, and that each point is joined to the
origin along a half of its circle on which `x` only decreases. So the earring is path connected, and
the sets of its points with `x < δ` form a base of path connected neighbourhoods of the origin. Away
from the origin, the inversion `q ↦ q / ‖q‖²` (for the Euclidean norm) carries `Cₙ` minus the origin
onto the vertical line `x = (n + 1) / 2`, and these lines are at distance at least `1 / 2` from one
another; so near any other point the earring is an arc. Hence the earring is locally path connected.

## Main definitions

* `TopologyByExample.Earring.circle`: the circle `Cₙ`.
* `TopologyByExample.Earring.earring`, `TopologyByExample.HawaiianEarring`: the earring.

## Main statements

* `TopologyByExample.Earring.isCompact_earring`: the earring is a compact subset of the plane.
* `TopologyByExample.Earring.eventually_circle_subset`: the circles converge to the origin.
* `TopologyByExample.HawaiianEarring.instCompactSpace`,
  `TopologyByExample.HawaiianEarring.pathPreconnectedSpace`,
  `TopologyByExample.HawaiianEarring.instLocallyPathConnectedSpace`,
  `TopologyByExample.HawaiianEarring.not_finite`.

## Tags

Hawaiian earring, shrinking wedge of circles, locally path connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Metric

namespace TopologyByExample

namespace Earring

/-- The radius `1 / (n + 1)` of the `n`-th circle. -/
noncomputable def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The radii are positive. -/
theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

/-- The radii are at most `1`. -/
theorem radius_le_one (n : ℕ) : radius n ≤ 1 :=
  (div_le_one (by positivity)).2 (by linarith [n.cast_nonneg' (α := ℝ)])

/-- The radius lies in the set `{0} ∪ {1 / (n + 1)}` of abscissae of the teeth of the comb. -/
theorem radius_mem_teeth (n : ℕ) : radius n ∈ CombSpace.teeth := CombSpace.one_div_succ_mem_teeth n

/-- The `n`-th circle: centre `(radius n, 0)` and radius `radius n`. -/
def circle (n : ℕ) : Set (ℝ × ℝ) := {p | (p.1 - radius n) ^ 2 + p.2 ^ 2 = radius n ^ 2}

/-- The Hawaiian earring: the union of the circles. -/
def earring : Set (ℝ × ℝ) := ⋃ n, circle n

/-- A point lies on the `n`-th circle if and only if `x² + y² = 2 r x`. -/
theorem mem_circle_iff {n : ℕ} {p : ℝ × ℝ} :
    p ∈ circle n ↔ p.1 ^ 2 + p.2 ^ 2 = 2 * radius n * p.1 := by
  simp only [circle, mem_ofPred_eq]
  constructor <;> intro h <;> linarith

/-- The origin lies on every circle. -/
theorem zero_mem_circle (n : ℕ) : ((0 : ℝ), (0 : ℝ)) ∈ circle n := by
  simp only [circle, mem_ofPred_eq, zero_sub, even_two, Even.neg_pow, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, zero_pow, add_zero]

/-- The origin lies on the earring. -/
theorem zero_mem_earring : ((0 : ℝ), (0 : ℝ)) ∈ earring := mem_iUnion.2 ⟨0, zero_mem_circle 0⟩

/-- The abscissa of a point of the `n`-th circle lies in `[0, 2 r]`. -/
theorem fst_mem_Icc {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ circle n) : p.1 ∈ Icc 0 (2 * radius n) := by
  rw [mem_circle_iff] at hp
  have hr := radius_pos n
  constructor <;> nlinarith [sq_nonneg p.2, sq_nonneg p.1]

/-- The point of abscissa `x` on the upper (`σ = 1`) or lower (`σ = -1`) half of the circle of
radius `s` through the origin centred on the horizontal axis. -/
noncomputable def arc (s σ x : ℝ) : ℝ × ℝ := (x, σ * √(2 * s * x - x ^ 2))

/-- The half-circle map is continuous in `x`. -/
theorem continuous_arc (s σ : ℝ) : Continuous (arc s σ) := by
  unfold arc
  fun_prop

/-- The half-circle map is jointly continuous in the radius and the abscissa. -/
theorem continuous_arc_uncurry (σ : ℝ) : Continuous fun q : ℝ × ℝ ↦ arc q.2 σ q.1 := by
  unfold arc
  fun_prop

/-- At abscissa `0` both half-circles are at the origin. -/
theorem arc_zero (s σ : ℝ) : arc s σ 0 = (0, 0) := by simp only [arc, mul_zero, ne_eq,
    OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_self, Real.sqrt_zero]

/-- For `x ∈ [0, 2 r]` and `σ = ±1`, the point `arc r σ x` lies on the circle of radius `r`. -/
theorem arc_mem_circle {n : ℕ} {σ x : ℝ} (hσ : σ = 1 ∨ σ = -1) (hx : x ∈ Icc 0 (2 * radius n)) :
    arc (radius n) σ x ∈ circle n := by
  have h0 : 0 ≤ 2 * radius n * x - x ^ 2 := by nlinarith [hx.1, hx.2]
  have hσ2 : σ ^ 2 = 1 := by rcases hσ with rfl | rfl <;> norm_num
  simp only [circle, arc, mem_ofPred_eq, mul_pow, Real.sq_sqrt h0, hσ2]
  ring

/-- Every point of the `n`-th circle lies on its upper or lower half. -/
theorem exists_arc {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ circle n) :
    ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧ p = arc (radius n) σ p.1 := by
  have h : 2 * radius n * p.1 - p.1 ^ 2 = p.2 ^ 2 := by rw [mem_circle_iff] at hp; linarith
  rcases le_total 0 p.2 with h2 | h2
  · refine ⟨1, Or.inl rfl, Prod.ext rfl ?_⟩
    simp only [arc, h, Real.sqrt_sq h2, one_mul, Prod.mk.eta]
  · refine ⟨-1, Or.inr rfl, Prod.ext rfl ?_⟩
    simp only [arc, h, Real.sqrt_sq_eq_abs, abs_of_nonpos h2, mul_neg, neg_mul, one_mul, neg_neg,
        Prod.mk.eta]

/-- A point of the `n`-th circle is joined to the origin, inside the part of the earring to the
left of any line `x = δ` that the point lies to the left of, along a half of its circle. -/
theorem joinedIn_zero {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ circle n) {δ : ℝ} (hδ : p.1 < δ) :
    JoinedIn (earring ∩ {q | q.1 < δ}) p (0, 0) := by
  obtain ⟨σ, hσ, hpσ⟩ := exists_arc hp
  have hx := fst_mem_Icc hp
  have hA : IsPathConnected (arc (radius n) σ '' Icc 0 p.1) :=
    ((convex_Icc 0 p.1).isPathConnected (nonempty_Icc.2 hx.1)).image (continuous_arc _ _)
  refine (hA.joinedIn p ⟨p.1, ⟨hx.1, le_rfl⟩, hpσ.symm⟩ _ ⟨0, ⟨le_rfl, hx.1⟩, arc_zero _ _⟩).mono ?_
  rintro _ ⟨x, hx', rfl⟩
  exact ⟨mem_iUnion.2 ⟨n, arc_mem_circle hσ ⟨hx'.1, hx'.2.trans hx.2⟩⟩, hx'.2.trans_lt hδ⟩

/-- The part of the earring to the left of the line `x = δ`, for `δ > 0`, is path connected. -/
theorem isPathConnected_inter_lt {δ : ℝ} (hδ : 0 < δ) :
    IsPathConnected (earring ∩ {q | q.1 < δ}) := by
  have key : ∀ p ∈ earring ∩ {q | q.1 < δ}, JoinedIn (earring ∩ {q | q.1 < δ}) p (0, 0) := by
    rintro p ⟨hp, hpδ⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact joinedIn_zero hn hpδ
  exact isPathConnected_iff.2 ⟨⟨_, zero_mem_earring, hδ⟩,
    fun x hx y hy ↦ (key x hx).trans (key y hy).symm⟩

/-- The earring is path connected: every point is joined to the origin along half of its
circle. -/
theorem isPathConnected_earring : IsPathConnected earring := by
  have key : ∀ p ∈ earring, JoinedIn earring p (0, 0) := by
    intro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact (joinedIn_zero hn (lt_add_one p.1)).mono inter_subset_left
  exact isPathConnected_iff.2 ⟨⟨_, zero_mem_earring⟩,
    fun x hx y hy ↦ (key x hx).trans (key y hy).symm⟩

/-- The set of pairs `(x, s)` with `s` a radius or `0` and `0 ≤ x ≤ 2 s`. -/
def params : Set (ℝ × ℝ) := {q | q.2 ∈ CombSpace.teeth ∧ 0 ≤ q.1 ∧ q.1 ≤ 2 * q.2}

/-- The parameter set is compact. -/
theorem isCompact_params : IsCompact params := by
  refine ((isCompact_Icc (a := (0 : ℝ)) (b := 2)).prod CombSpace.isCompact_teeth).of_isClosed_subset
    ?_ ?_
  · exact (CombSpace.isCompact_teeth.isClosed.preimage continuous_snd).inter
      ((isClosed_le continuous_const continuous_fst).inter
        (isClosed_le continuous_fst (continuous_const.mul continuous_snd)))
  · rintro q ⟨hq2, hq0, hq1⟩
    have := CombSpace.teeth_subset_Icc hq2
    exact ⟨⟨hq0, by linarith [this.2]⟩, hq2⟩

/-- The earring is the union of the images of the parameter set under the two half-circle maps. -/
theorem earring_eq : earring = (fun q : ℝ × ℝ ↦ arc q.2 1 q.1) '' params ∪
    (fun q : ℝ × ℝ ↦ arc q.2 (-1) q.1) '' params := by
  apply Subset.antisymm
  · intro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    obtain ⟨σ, hσ, hpσ⟩ := exists_arc hn
    have hq : (p.1, radius n) ∈ params :=
      ⟨radius_mem_teeth n, (fst_mem_Icc hn).1, (fst_mem_Icc hn).2⟩
    rcases hσ with rfl | rfl
    · exact Or.inl ⟨_, hq, hpσ.symm⟩
    · exact Or.inr ⟨_, hq, hpσ.symm⟩
  · have h : ∀ σ : ℝ, (σ = 1 ∨ σ = -1) → ∀ q ∈ params, arc q.2 σ q.1 ∈ earring := by
      rintro σ hσ ⟨x, s⟩ ⟨hs, hx0, hx1⟩
      rcases hs with rfl | ⟨n, rfl⟩
      · have hx : x = 0 := le_antisymm (by simpa using hx1) hx0
        subst hx
        rw [arc_zero]
        exact zero_mem_earring
      · exact mem_iUnion.2 ⟨n, arc_mem_circle hσ ⟨hx0, hx1⟩⟩
    rintro _ (⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩)
    · exact h 1 (Or.inl rfl) q hq
    · exact h (-1) (Or.inr rfl) q hq

/-- The earring is a compact subset of the plane. -/
theorem isCompact_earring : IsCompact earring :=
  earring_eq ▸ (isCompact_params.image (continuous_arc_uncurry 1)).union
    (isCompact_params.image (continuous_arc_uncurry (-1)))

/-- A point of the earring to the left of `x = δ`, where `δ ≤ ε` and `2 δ ≤ ε²`, lies within
distance `ε` of the origin. -/
theorem dist_zero_lt {p : ℝ × ℝ} (hp : p ∈ earring) {δ ε : ℝ} (hε : 0 < ε) (hδε : δ ≤ ε)
    (hδε' : 2 * δ ≤ ε ^ 2) (hpδ : p.1 < δ) : dist p (0, 0) < ε := by
  obtain ⟨n, hn⟩ := mem_iUnion.1 hp
  have hx := fst_mem_Icc hn
  have hc := mem_circle_iff.1 hn
  have hr := radius_le_one n
  have hr0 := radius_pos n
  have hy : p.2 ^ 2 < ε ^ 2 := by nlinarith [sq_nonneg p.1]
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero]
  exact max_lt (by rw [abs_of_nonneg hx.1]; linarith) (abs_lt_of_sq_lt_sq hy hε.le)

/-- The circles converge to the origin: every neighbourhood of the origin in the plane contains all
but finitely many of them. -/
theorem eventually_circle_subset {u : Set (ℝ × ℝ)} (hu : u ∈ 𝓝 ((0 : ℝ), (0 : ℝ))) :
    ∀ᶠ n in atTop, circle n ⊆ u := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
  refine eventually_atTop.2 ⟨N, fun n hn p hp ↦ hball ?_⟩
  have hrN : radius n ≤ 1 / ((N : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
  have hx := fst_mem_Icc hp
  have hr0 := radius_pos n
  have hr : radius n < ε / 2 := by linarith
  have hy2 : p.2 ^ 2 ≤ radius n ^ 2 := by
    have := hp
    simp only [circle, mem_ofPred_eq] at this
    nlinarith [sq_nonneg (p.1 - radius n)]
  have hy : p.2 ^ 2 < ε ^ 2 := by nlinarith
  rw [mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero]
  exact max_lt (by rw [abs_of_nonneg hx.1]; linarith [hx.2]) (abs_lt_of_sq_lt_sq hy hε.le)

/-- Inversion in the unit circle, `q ↦ q / ‖q‖²` for the Euclidean norm (and `0 ↦ 0`). -/
noncomputable def inversion (q : ℝ × ℝ) : ℝ × ℝ :=
  (q.1 / (q.1 ^ 2 + q.2 ^ 2), q.2 / (q.1 ^ 2 + q.2 ^ 2))

/-- A nonzero point has nonzero squared Euclidean norm. -/
theorem normSq_ne_zero {q : ℝ × ℝ} (hq : q ≠ (0, 0)) : q.1 ^ 2 + q.2 ^ 2 ≠ 0 := by
  intro h
  have h1 : q.1 = 0 := by nlinarith [sq_nonneg q.1, sq_nonneg q.2]
  have h2 : q.2 = 0 := by nlinarith [sq_nonneg q.1, sq_nonneg q.2]
  exact hq (Prod.ext h1 h2)

/-- Inversion is continuous away from the origin. -/
theorem continuousAt_inversion {q : ℝ × ℝ} (hq : q ≠ (0, 0)) : ContinuousAt inversion q := by
  have h := normSq_ne_zero hq
  unfold inversion
  exact (continuous_fst.continuousAt.div (by fun_prop) h).prodMk
    (continuous_snd.continuousAt.div (by fun_prop) h)

/-- Inversion is an involution away from the origin. -/
theorem inversion_inversion {q : ℝ × ℝ} (hq : q ≠ (0, 0)) : inversion (inversion q) = q := by
  have h := normSq_ne_zero hq
  simp only [inversion]
  ext <;> field_simp

/-- Inversion carries a nonzero point of the `n`-th circle to the line `x = (n + 1) / 2`. -/
theorem inversion_fst {n : ℕ} {q : ℝ × ℝ} (hq : q ∈ circle n) (hq0 : q ≠ (0, 0)) :
    (inversion q).1 = ((n : ℝ) + 1) / 2 := by
  have h := normSq_ne_zero hq0
  have hc := mem_circle_iff.1 hq
  have h1 : q.1 ≠ 0 := by
    intro h1
    exact h (by rw [hc, h1, mul_zero])
  simp only [inversion, hc, radius]
  field_simp

/-- The point of the `n`-th circle corresponding under inversion to the point `((n + 1) / 2, y)`
of the line `x = (n + 1) / 2`. -/
noncomputable def lineMap (n : ℕ) (y : ℝ) : ℝ × ℝ := inversion (((n : ℝ) + 1) / 2, y)

/-- The map `lineMap n` is continuous. -/
theorem continuous_lineMap (n : ℕ) : Continuous (lineMap n) := by
  have h : ∀ y : ℝ, (((n : ℝ) + 1) / 2) ^ 2 + y ^ 2 ≠ 0 := fun y ↦ by positivity
  unfold lineMap inversion
  exact (continuous_const.div (by fun_prop) h).prodMk (continuous_id.div (by fun_prop) h)

/-- The map `lineMap n` takes values in the `n`-th circle. -/
theorem lineMap_mem_circle (n : ℕ) (y : ℝ) : lineMap n y ∈ circle n := by
  have h : (((n : ℝ) + 1) / 2) ^ 2 + y ^ 2 ≠ 0 := by positivity
  rw [mem_circle_iff]
  simp only [lineMap, inversion, radius]
  field_simp

/-- A nonzero point of the `n`-th circle is the image under `lineMap n` of the second coordinate
of its inversion. -/
theorem eq_lineMap {n : ℕ} {q : ℝ × ℝ} (hq : q ∈ circle n) (hq0 : q ≠ (0, 0)) :
    q = lineMap n (inversion q).2 := by
  rw [lineMap, ← inversion_fst hq hq0, ← inversion_inversion hq0]
  simp only [inversion_inversion hq0]

end Earring

open Earring

/-- The Hawaiian earring: the subspace `Earring.earring` of the plane. -/
abbrev HawaiianEarring : Type := Earring.earring

namespace HawaiianEarring

/-- The origin, the common point of the circles. -/
def origin : HawaiianEarring := ⟨(0, 0), zero_mem_earring⟩

/-- The earring is nonempty. -/
instance : Nonempty HawaiianEarring := ⟨origin⟩

/-- The earring is compact. -/
instance instCompactSpace : CompactSpace HawaiianEarring :=
  isCompact_iff_compactSpace.1 isCompact_earring

/-- The earring is metrizable. -/
theorem metrizableSpace : MetrizableSpace HawaiianEarring := inferInstance

/-- The earring is path connected (in Mathlib's sense, which includes nonemptiness). -/
instance instPathConnectedSpace : PathConnectedSpace HawaiianEarring :=
  isPathConnected_iff_pathConnectedSpace.1 isPathConnected_earring

/-- Any two points of the earring are joined by a path. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace HawaiianEarring := inferInstance

/-- The earring is locally path connected. At the origin, the points with `x < δ` form a path
connected neighbourhood inside any given ball when `δ` is small. At any other point `p`, on the
`n`-th circle, inversion carries the earring near `p` onto the line `x = (n + 1) / 2` near the
inverse of `p`, since the other lines are at distance at least `1 / 2`; the images of small
intervals of that line are path connected neighbourhoods of `p`. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace HawaiianEarring := by
  refine ⟨fun x ↦ hasBasis_self.2 fun t ht ↦ ?_⟩
  obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype _ _ _).1 ht
  by_cases hx : (x : ℝ × ℝ) = (0, 0)
  · rw [hx] at hu
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
    set δ := min ε (ε ^ 2 / 2)
    have hδ : 0 < δ := lt_min hε (by positivity)
    refine ⟨((↑) : HawaiianEarring → ℝ × ℝ) ⁻¹' (earring ∩ {q | q.1 < δ}), ?_, ?_, ?_⟩
    · refine (mem_nhds_subtype _ _ _).2 ⟨{q | q.1 < δ}, ?_, fun y hy ↦ ⟨y.property, hy⟩⟩
      exact (isOpen_lt continuous_fst continuous_const).mem_nhds (by simp [hx, hδ])
    · exact (isPathConnected_inter_lt hδ).preimage_coe inter_subset_left
    · rintro y ⟨hy, hyδ⟩
      have h2δ : 2 * δ ≤ ε ^ 2 := by
        have := min_le_right ε (ε ^ 2 / 2)
        linarith
      exact hut (hball (dist_zero_lt hy hε (min_le_left _ _) h2δ hyδ))
  · obtain ⟨n, hn⟩ := mem_iUnion.1 x.property
    set w := inversion x
    obtain ⟨η, hη, hηu⟩ := Metric.mem_nhds_iff.1
      ((continuous_lineMap n).continuousAt.preimage_mem_nhds
        (show u ∈ 𝓝 (lineMap n w.2) from (eq_lineMap hn hx) ▸ hu))
    have hS : lineMap n '' ball w.2 η ⊆ earring := by
      rintro _ ⟨y, -, rfl⟩
      exact mem_iUnion.2 ⟨n, lineMap_mem_circle n y⟩
    refine ⟨((↑) : HawaiianEarring → ℝ × ℝ) ⁻¹' (lineMap n '' ball w.2 η), ?_, ?_, ?_⟩
    · refine (mem_nhds_subtype _ _ _).2 ⟨{q | q ≠ (0, 0)} ∩ inversion ⁻¹' ball w (min η (1 / 4)),
        inter_mem (isOpen_ne.mem_nhds hx)
          ((continuousAt_inversion hx).preimage_mem_nhds
            (ball_mem_nhds _ (lt_min hη (by norm_num)))),
        ?_⟩
      rintro y ⟨hy0, hyw⟩
      obtain ⟨m, hm⟩ := mem_iUnion.1 y.property
      rw [mem_preimage, mem_ball, Prod.dist_eq] at hyw
      have h1 : dist (inversion y).1 w.1 < 1 / 4 := (le_max_left _ _).trans_lt
        (hyw.trans_le (min_le_right _ _))
      have h2 : dist (inversion y).2 w.2 < η := (le_max_right _ _).trans_lt
        (hyw.trans_le (min_le_left _ _))
      rw [inversion_fst hm hy0, show w.1 = ((n : ℝ) + 1) / 2 from inversion_fst hn hx,
        Real.dist_eq, abs_lt] at h1
      have hmn : m = n := by
        have ha : (m : ℝ) < n + 1 := by linarith
        have hb : (n : ℝ) < m + 1 := by linarith
        have ha' : m < n + 1 := by exact_mod_cast ha
        have hb' : n < m + 1 := by exact_mod_cast hb
        omega
      subst hmn
      exact ⟨_, h2, (eq_lineMap hm hy0).symm⟩
    · exact (((convex_ball w.2 η).isPathConnected (nonempty_ball.2 hη)).image
        (continuous_lineMap n)).preimage_coe hS
    · rintro y ⟨z, hz, hzy⟩
      exact hut (show (y : ℝ × ℝ) ∈ u from hzy ▸ hηu hz)

/-- The earring is infinite: the points `(2 / (n + 1), 0)`, the points of the circles farthest
from the origin, are distinct. -/
theorem not_finite : ¬Finite HawaiianEarring := by
  intro h
  have hmem : ∀ n : ℕ, (2 * radius n, (0 : ℝ)) ∈ earring := fun n ↦
    mem_iUnion.2 ⟨n, by rw [mem_circle_iff]; ring⟩
  have hinj : Function.Injective fun n : ℕ ↦ (⟨_, hmem n⟩ : HawaiianEarring) := by
    intro a b hab
    have := congrArg (fun p : HawaiianEarring ↦ (p : ℝ × ℝ).1) hab
    simp only [radius] at this
    have h' : ((a : ℝ) + 1) = (b : ℝ) + 1 := by
      field_simp at this
      linarith
    exact_mod_cast add_right_cancel h'
  exact not_finite_iff_infinite.2 (Infinite.of_injective _ hinj) h

end HawaiianEarring

end TopologyByExample

end
end _Consolidated_002
