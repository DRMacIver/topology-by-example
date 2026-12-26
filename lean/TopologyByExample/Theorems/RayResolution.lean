/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Replacing the points of an ordered space by rays

Replace each point of a poset by an open ray. A neighbourhood of a point on
one ray contains an initial segment of every strictly higher ray, with a
common positive bound. The projection to the poset with the upper set topology
is an open quotient map. The result is T₁, even for a nontrivial order.

A height on one ray, extended by zero below that ray, is continuous on the
lower cone. For a finite poset, the projection and these heights suffice to
check continuity of a lift.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

/-- The points on the rays of a poset. -/
@[ext]
structure Space (P : Type*) where
  /-- The index of the ray. -/
  label : P
  /-- The height on the ray. -/
  height : ℝ
  /-- Zero is omitted from every ray. -/
  pos : 0 < height

open Space

variable {P : Type*} [PartialOrder P]

/-- A basic region on the ray at `p` together with initial segments on the higher rays. -/
def region (p : P) (V : Set ℝ) (d : ℝ) : Set (Space P) :=
  {x | (x.label = p ∧ x.height ∈ V) ∨ (p < x.label ∧ x.height < d)}

instance : TopologicalSpace (Space P) where
  IsOpen U := ∀ x ∈ U, ∃ (V : Set ℝ) (d : ℝ), IsOpen V ∧ x.height ∈ V ∧ 0 < d ∧
    region x.label V d ⊆ U
  isOpen_univ x _ := ⟨univ, 1, isOpen_univ, trivial, zero_lt_one, subset_univ _⟩
  isOpen_inter U W hu hw x hx := by
    obtain ⟨V, d, hv, hm, hd, hs⟩ := hu x hx.1
    obtain ⟨B, b, hb, hn, he, ht⟩ := hw x hx.2
    refine ⟨V ∩ B, min d b, hv.inter hb, ⟨hm, hn⟩, lt_min hd he, ?_⟩
    rintro y (⟨hy, hyV, hyB⟩ | ⟨hy, hy'⟩)
    · exact ⟨hs (.inl ⟨hy, hyV⟩), ht (.inl ⟨hy, hyB⟩)⟩
    · exact ⟨hs (.inr ⟨hy, (lt_min_iff.mp hy').1⟩), ht (.inr ⟨hy, (lt_min_iff.mp hy').2⟩)⟩
  isOpen_sUnion A ha x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨V, d, hv, hm, hd, hs⟩ := ha U hu x hx
    exact ⟨V, d, hv, hm, hd, hs.trans (subset_sUnion_of_mem hu)⟩

/-- The region description of open sets. -/
theorem isOpen_iff {U : Set (Space P)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ (V : Set ℝ) (d : ℝ), IsOpen V ∧ x.height ∈ V ∧ 0 < d ∧
      region x.label V d ⊆ U :=
  Iff.rfl

/-- A region over an open set of heights is open if its upper tails have positive length. -/
theorem isOpen_region {p : P} {V : Set ℝ} {d : ℝ} (hv : IsOpen V) (hd : 0 < d) :
    IsOpen (region p V d) := by
  apply isOpen_iff.mpr
  rintro x (⟨rfl, hm⟩ | ⟨hlt, hm⟩)
  · exact ⟨V, d, hv, hm, hd, Subset.rfl⟩
  refine ⟨Iio d, d, isOpen_Iio, hm, hd, ?_⟩
  rintro y (⟨hy, ht⟩ | ⟨hy, ht⟩)
  · exact .inr ⟨hy.symm ▸ hlt, ht⟩
  exact .inr ⟨hlt.trans hy, ht⟩

instance : T1Space (Space P) where
  t1 y := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro x hx
    by_cases h : x.label = y.label
    · have hn : x.height ≠ y.height := fun e ↦ hx (Space.ext h e)
      refine ⟨{y.height}ᶜ, y.height, isClosed_singleton.isOpen_compl, hn, y.pos, ?_⟩
      rintro _ (⟨-, ht⟩ | ⟨-, ht⟩) rfl
      · exact ht rfl
      exact lt_irrefl _ ht
    refine ⟨univ, y.height, isOpen_univ, trivial, y.pos, ?_⟩
    rintro _ (⟨he, -⟩ | ⟨-, ht⟩) rfl
    · exact h he.symm
    exact lt_irrefl _ ht

/-- The height on ray `q` and zero elsewhere. -/
noncomputable def coord (q : P) (x : Space P) : ℝ :=
  open Classical in if x.label = q then x.height else 0

/-- The height on a ray extends continuously by zero on any set missing all
strictly higher rays. -/
theorem continuousOn_coord_of_maximal (q : P) {S : Set (Space P)}
    (hmax : ∀ y ∈ S, ¬q < y.label) : ContinuousOn (coord q) S := by
  intro x hx
  rw [ContinuousWithinAt, tendsto_nhds]
  intro V hv hm
  by_cases he : x.label = q
  · have ht : x.height ∈ V := by simpa [coord, he] using hm
    have hu := isOpen_region (p := q) hv zero_lt_one
    have hn := hu.mem_nhds (x := x) (.inl ⟨he, ht⟩)
    filter_upwards [mem_nhdsWithin_of_mem_nhds hn, self_mem_nhdsWithin] with y hy hyq
    rcases hy with ⟨hy, ht⟩ | ⟨hy, -⟩
    · simpa [coord, hy] using ht
    exact (hmax y hyq hy).elim
  have hz : (0 : ℝ) ∈ V := by simpa [coord, he] using hm
  obtain ⟨d, hd, hs⟩ := Metric.isOpen_iff.mp hv 0 hz
  have hn := (isOpen_region (p := x.label) isOpen_univ hd).mem_nhds (x := x)
    (.inl ⟨rfl, trivial⟩)
  filter_upwards [mem_nhdsWithin_of_mem_nhds hn] with y hy
  by_cases he' : y.label = q
  · rcases hy with ⟨hy, -⟩ | ⟨-, hy⟩
    · exact (he (hy.symm.trans he')).elim
    apply hs
    simpa [Metric.mem_ball, coord, he', Real.dist_eq, abs_of_pos y.pos] using hy
  simpa [coord, he'] using hz

/-- On a closed lower cone the top ray's height extends continuously by zero. -/
theorem continuousOn_coord (q : P) :
    ContinuousOn (coord q) {x : Space P | x.label ≤ q} :=
  continuousOn_coord_of_maximal q fun _ hy h ↦ h.not_ge hy

section UpperSet

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The label projection is continuous. -/
theorem continuous_label : Continuous (label : Space P → P) := by
  rw [continuous_def]
  intro U hu
  apply isOpen_iff.mpr
  intro x hx
  refine ⟨univ, 1, isOpen_univ, trivial, zero_lt_one, ?_⟩
  rintro y (⟨he, -⟩ | ⟨hl, -⟩)
  · exact show y.label ∈ U from he.symm ▸ (show x.label ∈ U from hx)
  exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu hl.le hx

/-- The projection to the ordered space is open. -/
theorem isOpenMap_label : IsOpenMap (label : Space P → P) := by
  intro U hu
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro _ q h ⟨x, hx, rfl⟩
  rcases eq_or_lt_of_le h with rfl | hl
  · exact ⟨x, hx, rfl⟩
  obtain ⟨V, d, -, -, hd, hs⟩ := isOpen_iff.mp hu x hx
  exact ⟨⟨q, d / 2, half_pos hd⟩, hs (.inr ⟨hl, half_lt_self hd⟩), rfl⟩

/-- The labelled rays present the upper set topology by an open quotient. -/
theorem isQuotientMap_label : IsQuotientMap (label : Space P → P) :=
  isOpenMap_label.isQuotientMap continuous_label fun p ↦ ⟨⟨p, 1, zero_lt_one⟩, rfl⟩

/-- Continuous height functions on the domain agreeing with the prescribed
heights on the lower cones suffice for continuity of a lift. -/
theorem continuous_of_heights [Finite P] {Y : Type*} [TopologicalSpace Y]
    (f : Y → Space P) (hl : Continuous fun y ↦ (f y).label)
    (h : ∀ q, ∃ u : Y → ℝ, Continuous u ∧
      ∀ y, (f y).label ≤ q → u y = coord q (f y)) : Continuous f := by
  choose u hu he using h
  rw [continuous_iff_continuousAt]
  intro y
  rw [ContinuousAt, tendsto_nhds]
  intro U ho hm
  obtain ⟨V, d, hv, ht, hd, hs⟩ := isOpen_iff.mp ho _ hm
  have hp : IsOpen (Ici (f y).label) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)
  have ha : ∀ᶠ z in 𝓝 y, (f y).label ≤ (f z).label :=
    (hp.preimage hl).mem_nhds (show y ∈ _ from le_rfl)
  have hb : ∀ᶠ z in 𝓝 y, u (f y).label z ∈ V :=
    (hv.preimage (hu _)).mem_nhds (by simpa [he _ y le_rfl, coord] using ht)
  have hc : ∀ᶠ z in 𝓝 y, ∀ q : P, (f y).label < q → u q z < d := by
    apply eventually_all.mpr
    intro q
    by_cases hh : (f y).label < q
    · have hh' : u q y < d := by simpa [he q y hh.le, coord, hh.ne] using hd
      filter_upwards [(isOpen_lt (hu q) continuous_const).mem_nhds hh'] with z hz _
      exact hz
    exact Eventually.of_forall fun _ e ↦ (hh e).elim
  filter_upwards [ha, hb, hc] with z hz hv' hd'
  apply hs
  rcases eq_or_lt_of_le hz with heq | hlt
  · refine .inl ⟨heq.symm, ?_⟩
    simpa [he _ z heq.ge, coord, heq.symm] using hv'
  refine .inr ⟨hlt, ?_⟩
  simpa [he _ z le_rfl, coord] using hd' _ hlt

end UpperSet

end TopologyByExample.RayResolution
