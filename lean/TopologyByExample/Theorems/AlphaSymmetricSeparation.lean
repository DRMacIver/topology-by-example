/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSymmetric
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import Mathlib.Analysis.Real.Cardinality

/-!
# Separation in the line of common limits

The space is sober, hence well-filtered. If an infinite set converges to the chosen point,
there is a sequence of distinct isolated points tending to every point of the line.
Adjoining two different limits gives two compact sets with noncompact intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.LimitLine

variable {X : Type} [TopologicalSpace X] {x : X}

omit [TopologicalSpace X] in
/-- The underlying set has cardinality continuum. -/
theorem cardinality [Countable X] : #(LimitLine x) = 𝔠 := by
  let f : X ⊕ ℝ → LimitLine x := Sum.elim pt line
  have hf : Surjective f := by
    rintro (a | r)
    · exact ⟨.inl a, rfl⟩
    · exact ⟨.inr r, rfl⟩
  refine le_antisymm ((mk_le_of_surjective hf).trans ?_) ?_
  · rw [mk_sum, lift_id, lift_id, mk_real]
    exact (add_le_add mk_le_aleph0 le_rfl).trans aleph0_add_continuum.le
  · exact mk_real.symm.le.trans (mk_le_of_injective
      (show Injective (line : ℝ → LimitLine x) from fun _ _ e ↦ line.inj e))

/-- The irrationals are totally disconnected. -/
theorem irrational_totallyDisconnected :
    IsTotallyDisconnected (range ((↑) : ℚ → ℝ))ᶜ := by
  intro s hs hc a ha b hb
  by_contra h
  rcases lt_or_gt_of_ne h with hlt | hlt
  · obtain ⟨q, hn, hm⟩ := exists_rat_btwn hlt
    exact hs (hc.Icc_subset ha hb ⟨hn.le, hm.le⟩) ⟨q, rfl⟩
  obtain ⟨q, hn, hm⟩ := exists_rat_btwn hlt
  exact hs (hc.Icc_subset hb ha ⟨hn.le, hm.le⟩) ⟨q, rfl⟩

/-- Deleting the isolated points and the rational points of the line leaves the irrationals. -/
theorem countableDispersion [Countable X] : HasCountableDispersionSet (LimitLine x) := by
  let Q := range ((↑) : ℚ → ℝ)
  refine ⟨range pt ∪ line '' Q, (countable_range _).union ((countable_range _).image _), ?_⟩
  intro S hs
  refine (embedding_line (x := x)).isTotallyDisconnected_image.mpr
    irrational_totallyDisconnected S (hs.trans ?_)
  rintro (a | r) h
  · exact (h (Or.inl (mem_range_self a))).elim
  · exact ⟨r, fun hr ↦ h (Or.inr (mem_image_of_mem _ hr)), rfl⟩

/-- The line joins two distinct points by a path. -/
theorem not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace (LimitLine x) := by
  intro h
  exact zero_ne_one (line.inj (h.eq_of_joined _ _
    ((PathConnectedSpace.joined (0 : ℝ) 1).map embedding_line.continuous)))

/-- Every irreducible subset lies in the Hausdorff line or is an isolated singleton. -/
theorem sober [Countable X] : SoberSpace (LimitLine x) := by
  have : Develop.Symmetrizable (LimitLine x) := symmetrizable
  have : T1Space (LimitLine x) := Develop.t1
  refine { toT0Space := inferInstance, sober := ?_ }
  intro F hF _
  by_cases h : ∃ a, pt a ∈ F
  · obtain ⟨a, ha⟩ := h
    refine ⟨pt a, ?_⟩
    change closure {pt a} = F
    rw [closure_singleton]
    refine subset_antisymm (singleton_subset_iff.mpr ha) fun y hy ↦ ?_
    by_contra hn
    obtain ⟨_, _, hs, ht⟩ := hF.2 _ _ (isOpen_pt a) isOpen_compl_singleton
      ⟨_, ha, rfl⟩ ⟨y, hy, hn⟩
    exact ht hs
  push Not at h
  have hp : IsPreirreducible (line ⁻¹' F) := by
    rintro U V hu hv ⟨r, hr, hr'⟩ ⟨s, hs, hs'⟩
    obtain ⟨a | t, ht, hu', hv'⟩ := hF.2 _ _ (isOpen_parts univ_mem hu)
      (isOpen_parts univ_mem hv) ⟨line r, hr, hr'⟩ ⟨line s, hs, hs'⟩
    · exact (h a ht).elim
    exact ⟨t, ht, hu', hv'⟩
  obtain ⟨a | r, hr⟩ := hF.nonempty
  · exact (h a hr).elim
  refine ⟨line r, ?_⟩
  change closure {line r} = F
  rw [closure_singleton]
  refine subset_antisymm (singleton_subset_iff.mpr hr) ?_
  rintro (a | s) hs
  · exact (h a hs).elim
  exact congrArg line (hp.subsingleton hs hr)

/-- Sobriety implies the filtered compact intersection property. -/
theorem wellFiltered [Countable X] : WellFilteredSpace (LimitLine x) :=
  have : SoberSpace (LimitLine x) := sober
  wellFilteredSpace_of_soberSpace

variable {A : Set X}

/-- Every nonempty open set meets the discrete copy as soon as a single label is infinite. -/
theorem dense_pt (hi : A.Infinite) (ha : Converges x A) :
    Dense (range (pt : X → LimitLine x)) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨a | r, h⟩
  · exact ⟨_, h, mem_range_self a⟩
  obtain ⟨a, ha', hn⟩ := hi.exists_notMem_finite (hu.2 r h A ha)
  exact ⟨pt a, by_contra fun h' ↦ hn ⟨ha', h'⟩, mem_range_self _⟩

/-- One infinite label suffices for a dense set of isolated points. -/
theorem denseIsolated (hi : A.Infinite) (ha : Converges x A) :
    DenseIsolatedPoints (LimitLine x) := by
  refine (dense_pt hi ha).mono ?_
  rintro _ ⟨a, rfl⟩
  exact isOpen_pt a

/-- Two distinct points of the line are limits of a common sequence of isolated points. -/
theorem not_unique (hi : A.Infinite) (ha : Converges x A) :
    ¬UniqueSequentialLimitsSpace (LimitLine x) := by
  intro h
  let e := hi.natEmbedding _
  have ht := tendsto_pt ha (Subtype.val_injective.comp e.injective) (fun n ↦ (e n).property)
  exact zero_ne_one (line.inj (h.eq_of_tendsto (ht 0) (ht 1)))

/-- The compact sets obtained by adjoining different limits to the sequence of isolated
points have an infinite discrete intersection. -/
theorem not_coherent [Countable X] (hi : A.Infinite) (ha : Converges x A) :
    ¬CoherentSpace (LimitLine x) := by
  intro h
  have : Develop.Symmetrizable (LimitLine x) := symmetrizable
  have : T1Space (LimitLine x) := Develop.t1
  let e := hi.natEmbedding _
  let u : ℕ → LimitLine x := fun n ↦ pt (e n).val
  have hu : Injective u := fun _ _ he ↦ e.injective (Subtype.ext (pt.inj he))
  have ht (r : ℝ) : Tendsto u atTop (𝓝 (line r)) :=
    tendsto_pt ha (Subtype.val_injective.comp e.injective) (fun n ↦ (e n).property) r
  have hc := h.isCompact_inter _ _ (ht 0).isCompact_insert_range
    (CoherentTotallyDisconnected.isSaturated_of_t1 _) (ht 1).isCompact_insert_range
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have he : insert (line 0) (range u) ∩ insert (line 1) (range u) = range u := by
    refine subset_antisymm ?_ (subset_inter (subset_insert _ _) (subset_insert _ _))
    rintro _ ⟨rfl | hm, h' | hn⟩
    · exact (zero_ne_one (line.inj h')).elim
    · exact hn
    · exact hm
    · exact hm
  rw [he] at hc
  refine infinite_range_of_injective hu (hc.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_))
  rintro _ ⟨n, rfl⟩
  exact ⟨_, isOpen_pt (e n).val, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self n))⟩

end TopologyByExample.Alpha.LimitLine
