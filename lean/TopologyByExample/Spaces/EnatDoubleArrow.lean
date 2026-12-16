/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Order.MonotoneContinuity
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.EnatDoubleArrow`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.DoubleArrowOpenSets
section _Consolidated_001

/-!
# Open subsets of the double arrow are uncountable

Every nonempty open subset of `TopologyByExample.DoubleArrow` contains an interval whose endpoints
have different projections to the unit interval; the projection of that interval contains an
open interval of real numbers, which is uncountable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DoubleArrow

/-- Every nonempty open subset of the double arrow is uncountable. -/
theorem not_countable_of_isOpen {U : Set DoubleArrow} (hU : IsOpen U)
    (hne : U.Nonempty) : ¬U.Countable := by
  intro hUc
  obtain ⟨p, hp⟩ := hne
  -- An interval `(a, b)` inside `U` with `proj a < proj b`.
  obtain ⟨a, b, hab, hsub⟩ : ∃ a b : DoubleArrow, DoubleArrow.proj a < DoubleArrow.proj b ∧
      Ioo a b ⊆ U := by
    induction p using DoubleArrow.induction with
    | lower x hx =>
      obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hp)
        ⟨DoubleArrow.upper 0 zero_lt_one, by simpa using hx⟩
      have hlx : DoubleArrow.proj l < x := by
        induction l using DoubleArrow.induction <;> simpa using hl
      exact ⟨l, _, by simpa using hlx, Ioo_subset_Ioc_self.trans hlU⟩
    | upper x hx =>
      obtain ⟨u, hu, huU⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hp)
        ⟨DoubleArrow.lower 1 zero_lt_one, by simpa using hx⟩
      have hxu : x < DoubleArrow.proj u := by
        induction u using DoubleArrow.induction <;> simpa using hu
      exact ⟨_, u, by simpa using hxu, Ioo_subset_Ico_self.trans huU⟩
  have hT : (Ioo (DoubleArrow.proj a) (DoubleArrow.proj b)).Countable := by
    refine (hUc.image DoubleArrow.proj).mono fun y hy ↦ ?_
    obtain ⟨q, rfl⟩ := DoubleArrow.surjective_proj y
    exact ⟨q, hsub ⟨DoubleArrow.lt_of_proj_lt hy.1, DoubleArrow.lt_of_proj_lt hy.2⟩, rfl⟩
  have hR : (Ioo (DoubleArrow.proj a : ℝ) (DoubleArrow.proj b)).Countable := by
    refine (hT.image Subtype.val).mono fun r hr ↦ ?_
    have h0 : 0 ≤ r := (DoubleArrow.proj a).property.1.trans hr.1.le
    have h1 : r ≤ 1 := hr.2.le.trans (DoubleArrow.proj b).property.2
    exact ⟨⟨r, h0, h1⟩, ⟨hr.1, hr.2⟩, rfl⟩
  rw [Cardinal.Real.Ioo_countable_iff] at hR
  exact (not_le.2 (Subtype.coe_lt_coe.2 hab)) hR

end TopologyByExample.DoubleArrow

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.EnatDoubleArrow
section _Consolidated_002

/-!
# A linearly orderable, non-metrizable space that is not countable dense homogeneous

The witness is the ordered sum `X = (ω + 1) ⊕ A` of the convergent sequence `ω + 1 = ℕ∞` and the
double arrow `A`, with its order topology. Both summands embed in `X`, the first onto an open
initial segment. So `X` is not metrizable, since `A` is not.

The point `∞` of the first summand is the only point of `X` that is not isolated but has a
countable open neighbourhood: the other points of `ℕ∞` are isolated, and every nonempty open
subset of the double arrow is uncountable, since it contains an interval whose projection to
`[0, 1]` contains a nondegenerate interval. Every autohomeomorphism of `X` therefore fixes `∞`.
Taking a countable dense set `D` of `X` that misses `∞` (the finite points of `ℕ∞` together with
a countable dense set of the double arrow), no autohomeomorphism carries `D ∪ {∞}` onto `D`.

The space is `TopologyByExample.EnatDoubleArrow.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EnatDoubleArrow

/-- The ordered sum of `ℕ∞` and the double arrow. -/
def Space : Type := ℕ∞ ⊕ₗ DoubleArrow

/-- The lexicographic order of the ordered sum. -/
noncomputable instance : LinearOrder Space := inferInstanceAs (LinearOrder (ℕ∞ ⊕ₗ DoubleArrow))

/-- The order topology. -/
noncomputable instance : TopologicalSpace Space := Preorder.topology Space

/-- The topology is the order topology. -/
instance : OrderTopology Space := ⟨rfl⟩

/-- The inclusion of `ℕ∞`. -/
def inl (a : ℕ∞) : Space := toLex (Sum.inl a)

/-- The inclusion of the double arrow. -/
def inr (y : DoubleArrow) : Space := toLex (Sum.inr y)

/-- Every point lies in one of the two summands. -/
theorem inl_or_inr (z : Space) : (∃ a, z = inl a) ∨ ∃ y, z = inr y := by
  rcases h : ofLex (show ℕ∞ ⊕ₗ DoubleArrow from z) with a | y
  · exact Or.inl ⟨a, by rw [inl, ← h]; rfl⟩
  · exact Or.inr ⟨y, by rw [inr, ← h]; rfl⟩

/-- The first summand lies below the second. -/
theorem inl_lt_inr (a : ℕ∞) (y : DoubleArrow) : inl a < inr y := Sum.Lex.inl_lt_inr a y

/-- The inclusion of `ℕ∞` is strictly monotone. -/
theorem inl_strictMono : StrictMono inl := fun _ _ h ↦ Sum.Lex.inl_lt_inl_iff.2 h

/-- The inclusion of the double arrow is strictly monotone. -/
theorem inr_strictMono : StrictMono inr := fun _ _ h ↦ Sum.Lex.inr_lt_inr_iff.2 h

/-- The two summands are disjoint. -/
theorem inl_ne_inr (a : ℕ∞) (y : DoubleArrow) : inl a ≠ inr y := (inl_lt_inr a y).ne

/-- The first summand is the open initial segment below the bottom of the double arrow. -/
theorem range_inl : range inl = Iio (inr ⊥) := by
  ext z
  refine ⟨?_, fun hz ↦ ?_⟩
  · rintro ⟨a, rfl⟩
    exact inl_lt_inr a ⊥
  · rcases inl_or_inr z with ⟨a, rfl⟩ | ⟨y, rfl⟩
    · exact ⟨a, rfl⟩
    · exact absurd (inr_strictMono.monotone bot_le) (not_le.2 hz)

/-- The second summand is the final segment above `∞`. -/
theorem range_inr : range inr = Ioi (inl ⊤) := by
  ext z
  refine ⟨?_, fun hz ↦ ?_⟩
  · rintro ⟨y, rfl⟩
    exact inl_lt_inr ⊤ y
  · rcases inl_or_inr z with ⟨a, rfl⟩ | ⟨y, rfl⟩
    · exact absurd (inl_strictMono.monotone le_top) (not_le.2 hz)
    · exact ⟨y, rfl⟩

/-- `ℕ∞` embeds onto an open subset. -/
theorem isOpenEmbedding_inl : IsOpenEmbedding inl :=
  ⟨inl_strictMono.isEmbedding_of_ordConnected (range_inl ▸ ordConnected_Iio),
    range_inl ▸ isOpen_Iio⟩

/-- The double arrow embeds. -/
theorem isEmbedding_inr : IsEmbedding inr :=
  inr_strictMono.isEmbedding_of_ordConnected (range_inr ▸ ordConnected_Ioi)

/-- The space is not metrizable, since it contains a copy of the double arrow. -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := fun _ ↦
  DoubleArrow.not_metrizableSpace isEmbedding_inr.metrizableSpace

/-- `∞` is not isolated in `ℕ∞`. -/
theorem enat_not_isOpen_top : ¬IsOpen ({⊤} : Set ℕ∞) := by
  intro h
  obtain ⟨n, hn⟩ := (ENat.tendsto_natCast_nhds_top.eventually (h.mem_nhds rfl)).exists
  exact ENat.natCast_ne_top n hn

/-- The distinguished points: not isolated, but with a countable open neighbourhood. -/
def Special (x : Space) : Prop :=
  ¬IsOpen ({x} : Set Space) ∧ ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧ U.Countable

/-- The point `∞` of the first summand is distinguished. -/
theorem special_top : Special (inl ⊤) := by
  refine ⟨fun h ↦ enat_not_isOpen_top ?_, range inl, isOpenEmbedding_inl.isOpen_range,
    ⟨⊤, rfl⟩, countable_range _⟩
  have := h.preimage isOpenEmbedding_inl.continuous
  rwa [show inl ⁻¹' {inl ⊤} = {⊤} from
    ext fun a ↦ isOpenEmbedding_inl.injective.eq_iff] at this

/-- The point `∞` of the first summand is the only distinguished point. -/
theorem eq_of_special {x : Space} (hx : Special x) : x = inl ⊤ := by
  obtain ⟨hno, U, hU, hxU, hUc⟩ := hx
  rcases inl_or_inr x with ⟨a, rfl⟩ | ⟨y, rfl⟩
  · by_contra hne
    have ha : a ≠ ⊤ := fun h ↦ hne (h ▸ rfl)
    refine hno ?_
    rw [← image_singleton]
    exact isOpenEmbedding_inl.isOpenMap _ (ENat.isOpen_singleton ha)
  · refine absurd ((hUc.preimage isEmbedding_inr.injective))
      (DoubleArrow.not_countable_of_isOpen (hU.preimage isEmbedding_inr.continuous) ⟨y, hxU⟩)

/-- Autohomeomorphisms preserve distinguished points. -/
theorem special_map (h : Space ≃ₜ Space) {x : Space} (hx : Special x) : Special (h x) := by
  obtain ⟨hno, U, hU, hxU, hUc⟩ := hx
  refine ⟨fun ho ↦ hno ?_, h '' U, h.isOpenMap U hU, mem_image_of_mem h hxU, hUc.image h⟩
  have := ho.preimage h.continuous
  rwa [show h ⁻¹' {h x} = {x} from ext fun z ↦ h.injective.eq_iff] at this

/-- The space is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace Space := by
  rintro ⟨hcdh⟩
  obtain ⟨C, hCc, hCd⟩ := TopologicalSpace.exists_countable_dense DoubleArrow
  set D : Set Space := range (fun n : ℕ ↦ inl n) ∪ inr '' C
  have hDc : D.Countable := (countable_range _).union (hCc.image _)
  have hDd : Dense D := by
    intro z
    rcases inl_or_inr z with ⟨a, rfl⟩ | ⟨y, rfl⟩
    · rcases eq_or_ne a ⊤ with rfl | ha
      · refine mem_closure_of_tendsto
          ((isOpenEmbedding_inl.continuous.tendsto ⊤).comp ENat.tendsto_natCast_nhds_top)
          (Eventually.of_forall fun n ↦ Or.inl ⟨n, rfl⟩)
      · obtain ⟨n, rfl⟩ := ENat.ne_top_iff_exists.1 ha
        exact subset_closure (Or.inl ⟨n, rfl⟩)
    · refine closure_mono subset_union_right
        (image_closure_subset_closure_image isEmbedding_inr.continuous ⟨y, ?_, rfl⟩)
      rw [hCd.closure_eq]
      trivial
  have htop : inl ⊤ ∉ D := by
    rintro (⟨n, hn⟩ | ⟨y, -, hy⟩)
    · exact ENat.natCast_ne_top n (isOpenEmbedding_inl.injective hn)
    · exact inl_ne_inr ⊤ y hy.symm
  obtain ⟨h, hh⟩ := hcdh (insert (inl ⊤) D) D (hDc.insert _) (hDd.mono (subset_insert _ _))
    hDc hDd
  have hmem : h (inl ⊤) ∈ D := hh ▸ mem_image_of_mem h (mem_insert _ _)
  rw [eq_of_special (special_map h special_top)] at hmem
  exact htop hmem

end EnatDoubleArrow

end TopologyByExample

end

end _Consolidated_002
