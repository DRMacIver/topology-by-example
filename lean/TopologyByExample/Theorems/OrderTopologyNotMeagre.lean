/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.Theorems.OrderTopologyZeroDimensional

/-!
# A linearly ordered space that is not zero-dimensional is of second category

Let `X` carry the order topology of a linear order, and let `a < b` be points that no clopen set
separates. Then `[a, b]` has no jumps (a jump `c < d` would make `(←, c] = (←, d)` clopen) and
every nonempty subset of `[a, b]` has a least upper bound (otherwise its down-closure would be
clopen). The usual supremum argument then shows that `[a, b]` is compact, hence a Baire space.
Every nonempty relatively open subset of `[a, b]` contains a nonempty open interval of `X`, so a
dense open subset of `X` meets `[a, b]` in a dense open subset; thus `X` is not meagre.

If `X` is not zero-dimensional it is not totally disconnected, so it contains a preconnected set
with two points `a < b`, which no clopen set separates.

The declarations are in the namespace `TopologyByExample.OrderTopologyNotMeagre`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrderTopologyNotMeagre

universe u

variable {X : Type u} [TopologicalSpace X] [LinearOrder X] [OrderTopology X] {a b : X}

/-- Between two points of `[a, b]` there is a third, when no clopen set separates `a` from `b`. -/
theorem nonempty_Ioo (hcut : ∀ C : Set X, IsClopen C → a ∈ C → b ∈ C) {c d : X} (hac : a ≤ c)
    (hcd : c < d) (hdb : d ≤ b) : (Ioo c d).Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  have hC : Iic c = Iio d := by
    ext y
    refine ⟨fun hy ↦ lt_of_le_of_lt hy hcd, fun hy ↦ ?_⟩
    by_contra hyc
    exact (eq_empty_iff_forall_notMem.1 h) y ⟨not_le.1 hyc, hy⟩
  have hb : b ∈ Iic c := hcut (Iic c) ⟨isClosed_Iic, hC ▸ isOpen_Iio⟩ hac
  exact absurd (lt_of_lt_of_le hcd hdb) (not_lt.2 hb)

/-- Every nonempty subset of `[a, b]` has a least upper bound, when no clopen set separates `a`
from `b`. -/
theorem exists_isLUB (hcut : ∀ C : Set X, IsClopen C → a ∈ C → b ∈ C) {S : Set X}
    (hS : S ⊆ Icc a b) (hne : S.Nonempty) : ∃ m, IsLUB S m := by
  by_contra hno
  push Not at hno
  have hmax : ∀ s ∈ S, ∃ s' ∈ S, s < s' := by
    intro s hs
    by_contra h
    push Not at h
    exact hno s ⟨fun t ht ↦ h t ht, fun _ hu ↦ hu hs⟩
  let D : Set X := {z | ∃ s ∈ S, z < s}
  have hDo : IsOpen D := by
    have : D = ⋃ s ∈ S, Iio s := by ext z; simp [D]
    rw [this]
    exact isOpen_biUnion fun s _ ↦ isOpen_Iio
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro z hz
    have hzub : z ∈ upperBounds S := fun s hs ↦ not_lt.1 fun h ↦ hz ⟨s, hs, h⟩
    obtain ⟨z', hz'ub, hz'z⟩ : ∃ z' ∈ upperBounds S, z' < z := by
      by_contra h
      push Not at h
      exact hno z ⟨hzub, fun u hu ↦ h u hu⟩
    refine mem_of_superset (isOpen_Ioi.mem_nhds hz'z) fun y hy hyD ↦ ?_
    obtain ⟨s, hs, hys⟩ := hyD
    exact lt_irrefl y ((hys.trans_le (hz'ub hs)).trans hy)
  obtain ⟨s₀, hs₀⟩ := hne
  obtain ⟨s₁, hs₁, h01⟩ := hmax s₀ hs₀
  obtain ⟨s, hs, hbs⟩ := hcut D ⟨hDc, hDo⟩ ⟨s₁, hs₁, lt_of_le_of_lt (hS hs₀).1 h01⟩
  exact absurd (hS hs).2 (not_le.2 hbs)

/-- The interval `[a, b]` is compact, when no clopen set separates `a` from `b`. -/
theorem isCompact_Icc' (hcut : ∀ C : Set X, IsClopen C → a ∈ C → b ∈ C) (hab : a ≤ b) :
    IsCompact (Icc a b) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  let S : Set X := {z | z ∈ Icc a b ∧ ∃ t : Finset ι, Icc a z ⊆ ⋃ i ∈ t, U i}
  have haS : a ∈ S := by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (left_mem_Icc.2 hab))
    refine ⟨left_mem_Icc.2 hab, {i}, ?_⟩
    rw [Icc_self]
    simpa using hi
  obtain ⟨m, hm⟩ := exists_isLUB hcut (S := S) (fun z hz ↦ hz.1) ⟨a, haS⟩
  have ham : a ≤ m := hm.1 haS
  have hmb : m ≤ b := hm.2 fun z hz ↦ hz.1.2
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov ⟨ham, hmb⟩)
  -- `[a, m]` is covered by finitely many members.
  have hmS : ∃ t : Finset ι, Icc a m ⊆ ⋃ i ∈ t, U i := by
    rcases eq_or_lt_of_le ham with h | h
    · rw [← h]
      exact haS.2
    obtain ⟨c, hcm, hc⟩ := exists_Ioc_subset_of_mem_nhds ((hU i₀).mem_nhds hi₀) ⟨a, h⟩
    obtain ⟨z, hzS, hcz, -⟩ := hm.exists_between hcm
    obtain ⟨t, ht⟩ := hzS.2
    refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
    simp only [Finset.mem_insert, iUnion_iUnion_eq_or_left, mem_union]
    rcases le_or_gt y z with hyz | hzy
    · exact Or.inr (ht ⟨hy.1, hyz⟩)
    · exact Or.inl (hc ⟨hcz.trans hzy, hy.2⟩)
  obtain ⟨t, ht⟩ := hmS
  have hmb' : m = b := by
    by_contra hne
    have hmb'' : m < b := lt_of_le_of_ne hmb hne
    obtain ⟨d, hmd, hd⟩ := exists_Ico_subset_of_mem_nhds ((hU i₀).mem_nhds hi₀) ⟨b, hmb''⟩
    obtain ⟨e, hme, hed⟩ := nonempty_Ioo hcut ham (lt_min hmd hmb'') (min_le_right _ _)
    have heS : e ∈ S := by
      refine ⟨⟨ham.trans hme.le, hed.le.trans (min_le_right _ _)⟩, insert i₀ t, fun y hy ↦ ?_⟩
      simp only [Finset.mem_insert, iUnion_iUnion_eq_or_left, mem_union]
      rcases le_or_gt y m with hym | hmy
      · exact Or.inr (ht ⟨hy.1, hym⟩)
      · exact Or.inl (hd ⟨hmy.le, hy.2.trans_lt (hed.trans_le (min_le_left _ _))⟩)
    exact absurd (hm.1 heS) (not_le.2 hme)
  rw [← hmb']
  exact ⟨t, ht⟩

/-- Every neighbourhood of a point of `[a, b]` contains a nonempty open set of `X` inside
`[a, b]`, when no clopen set separates `a` from `b`. -/
theorem exists_isOpen_subset (hcut : ∀ C : Set X, IsClopen C → a ∈ C → b ∈ C) (hab : a < b)
    {z : X} (hz : z ∈ Icc a b) {W : Set X} (hW : W ∈ 𝓝 z) :
    ∃ O : Set X, IsOpen O ∧ O.Nonempty ∧ O ⊆ W ∩ Icc a b := by
  rcases lt_or_eq_of_le hz.2 with hzb | rfl
  · obtain ⟨d, hzd, hd⟩ := exists_Ico_subset_of_mem_nhds hW ⟨b, hzb⟩
    exact ⟨Ioo z (min d b), isOpen_Ioo, nonempty_Ioo hcut hz.1 (lt_min hzd hzb) (min_le_right _ _),
      fun y hy ↦ ⟨hd ⟨hy.1.le, hy.2.trans_le (min_le_left _ _)⟩,
        hz.1.trans hy.1.le, hy.2.le.trans (min_le_right _ _)⟩⟩
  · obtain ⟨c, hcz, hc⟩ := exists_Ioc_subset_of_mem_nhds hW ⟨a, hab⟩
    exact ⟨Ioo (max c a) z, isOpen_Ioo,
      nonempty_Ioo hcut (le_max_right _ _) (max_lt hcz hab) le_rfl,
      fun y hy ↦ ⟨hc ⟨(le_max_left _ _).trans_lt hy.1, hy.2.le⟩,
        ((le_max_right _ _).trans_lt hy.1).le, hy.2.le⟩⟩

/-- `X` is not meagre when two points `a < b` are not separated by any clopen set. -/
theorem not_isMeagre_univ (hcut : ∀ C : Set X, IsClopen C → a ∈ C → b ∈ C) (hab : a < b) :
    ¬IsMeagre (univ : Set X) := by
  intro hm
  obtain ⟨S, hSo, hSd, hSc, hSe⟩ := mem_residual_iff.1 hm
  have : CompactSpace (Icc a b) := isCompact_iff_compactSpace.1 (isCompact_Icc' hcut hab.le)
  have : Nonempty (Icc a b) := ⟨⟨a, left_mem_Icc.2 hab.le⟩⟩
  have hd : ∀ s ∈ S, Dense ((↑) ⁻¹' s : Set (Icc a b)) := by
    intro s hs
    refine dense_iff_inter_open.2 fun V hV ⟨z, hz⟩ ↦ ?_
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨O, hO, hOne, hOW⟩ := exists_isOpen_subset hcut hab z.property (hW.mem_nhds hz)
    obtain ⟨y, hyO, hys⟩ := (hSd s hs).inter_open_nonempty O hO hOne
    exact ⟨⟨y, (hOW hyO).2⟩, (hOW hyO).1, hys⟩
  obtain ⟨z, hz⟩ := (dense_biInter_of_isOpen
    (fun s hs ↦ (hSo s hs).preimage continuous_subtypeVal) hSc hd).nonempty
  have : (z : X) ∈ ⋂₀ S := mem_sInter.2 fun s hs ↦ mem_iInter₂.1 hz s hs
  simpa using hSe this

end TopologyByExample.OrderTopologyNotMeagre
