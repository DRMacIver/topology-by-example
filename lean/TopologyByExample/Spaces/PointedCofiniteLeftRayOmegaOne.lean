/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Topology.Compactness.Lindelof
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DispersionPoint

/-!
# A biconnected hereditarily separable space that is not Lindelöf

On the countable ordinals declare a set `V` open when every `y ∈ V` has only finitely many
points of `Set.Iic y` outside `V`, and `0 ∈ V` as soon as `V` is nonempty. So the open sets
are those of the join of the cofinite and the initial segment topologies, restricted to the sets
containing `0`, together with the empty set.

* Every nonempty open set contains `0`, so the space is connected and every subspace containing
  `0` has `{0}` as a dense set.
* In a connected set `t` missing `0` with least element `m`, the open sets `Set.Iic m` and
  `{m}ᶜ` cover `t` and meet only in points of `t` below `m`; so `t` is a single point. One of the
  two parts of a partition of the space misses `0`, so the space is biconnected.
* In any subspace `S`, the points of `S` with only finitely many predecessors in `S` form a
  countable dense set.
* The initial segments `Set.Iic a` are countable open sets covering the space, which is
  uncountable, so the space is not Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PointedCofiniteLeftRayOmegaOne

/-- The countable ordinals, to carry the topology described in the module docstring. -/
def Space : Type := OmegaOne

/-- The order of the countable ordinals. -/
noncomputable instance : LinearOrder Space := inferInstanceAs (LinearOrder OmegaOne)

/-- The order of the countable ordinals is well founded. -/
instance : WellFoundedLT Space := inferInstanceAs (WellFoundedLT OmegaOne)

/-- The least countable ordinal. -/
noncomputable instance : OrderBot Space := inferInstanceAs (OrderBot OmegaOne)

/-- There are uncountably many countable ordinals. -/
instance : Uncountable Space := inferInstanceAs (Uncountable OmegaOne)

/-- The initial segments are countable. -/
theorem countable_Iic (a : Space) : (Iic a).Countable := OmegaOne.countable_Iic a

/-- The topology: `V` is open when every `y ∈ V` has finitely many points of `Set.Iic y` outside
`V`, and `⊥ ∈ V`. -/
instance : TopologicalSpace Space where
  IsOpen V := ∀ y ∈ V, ⊥ ∈ V ∧ (Iic y \ V).Finite
  isOpen_univ _ _ := ⟨mem_univ _, by simp⟩
  isOpen_inter U V hU hV y hy :=
    ⟨⟨(hU y hy.1).1, (hV y hy.2).1⟩, by
      rw [sdiff_inter]
      exact (hU y hy.1).2.union (hV y hy.2).2⟩
  isOpen_sUnion S hS := by
    rintro y ⟨U, hUS, hyU⟩
    exact ⟨⟨U, hUS, (hS U hUS y hyU).1⟩,
      (hS U hUS y hyU).2.subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUS))⟩

/-- The open sets of `Space`. -/
theorem isOpen_iff {V : Set Space} : IsOpen V ↔ ∀ y ∈ V, ⊥ ∈ V ∧ (Iic y \ V).Finite := by
  rfl

/-- Every nonempty open set contains `⊥`. -/
theorem bot_mem {V : Set Space} (hV : IsOpen V) {y : Space} (hy : y ∈ V) : ⊥ ∈ V :=
  (isOpen_iff.1 hV y hy).1

/-- The initial segments are open. -/
theorem isOpen_Iic (m : Space) : IsOpen (Iic m) :=
  isOpen_iff.2 fun y hy ↦ ⟨mem_Iic.2 bot_le, by rw [sdiff_eq_empty.2 (Iic_subset_Iic.2 hy)]; simp⟩

/-- The complement of a point other than `⊥` is open. -/
theorem isOpen_compl_singleton {m : Space} (hm : m ≠ ⊥) : IsOpen ({m}ᶜ : Set Space) :=
  isOpen_iff.2 fun _ _ ↦ ⟨hm.symm, (finite_singleton m).subset fun _ h ↦ not_not.1 h.2⟩

/-- A preconnected set missing `⊥` has at most one point. -/
theorem subsingleton_of_isPreconnected {t : Set Space} (ht : IsPreconnected t) (hbot : ⊥ ∉ t) :
    t.Subsingleton := by
  intro a ha b hb
  by_contra hab
  have hne : t.Nonempty := ⟨a, ha⟩
  let m := wellFounded_lt.min t hne
  have hmt : m ∈ t := wellFounded_lt.min_mem t hne
  have hmbot : m ≠ ⊥ := fun h ↦ hbot (h ▸ hmt)
  obtain ⟨c, hct, hcm⟩ : ∃ c ∈ t, c ≠ m := by
    by_cases ham : a = m
    · exact ⟨b, hb, fun h ↦ hab (ham.trans h.symm)⟩
    · exact ⟨a, ha, ham⟩
  obtain ⟨z, hzt, hzu, hzv⟩ := ht (Iic m) {m}ᶜ (isOpen_Iic m) (isOpen_compl_singleton hmbot)
    (fun z _ ↦ by
      by_cases h : z = m
      · exact Or.inl (le_of_eq h)
      · exact Or.inr h)
    ⟨m, hmt, mem_Iic.2 le_rfl⟩ ⟨c, hct, hcm⟩
  exact wellFounded_lt.not_lt_min t hzt (lt_of_le_of_ne hzu hzv)

/-- The space is biconnected. -/
instance : TopologyByExample.BiconnectedSpace Space where
  isPreconnected_univ := by
    rintro u v hu hv - ⟨x, -, hxu⟩ ⟨y, -, hyv⟩
    exact ⟨⊥, mem_univ _, bot_mem hu hxu, bot_mem hv hyv⟩
  partition_subsingleton s t hs ht hst hunion := by
    by_cases hbot : ⊥ ∈ s
    · exact Or.inr (subsingleton_of_isPreconnected ht fun h ↦ hst.notMem_of_mem_left hbot h)
    · exact Or.inl (subsingleton_of_isPreconnected hs hbot)

/-- A subspace with a countable subset meeting every open set that meets the subspace is
separable. -/
theorem separableSpace_of_countable {S D : Set Space} (hDS : D ⊆ S) (hD : D.Countable)
    (h : ∀ V : Set Space, IsOpen V → (V ∩ S).Nonempty → (V ∩ D).Nonempty) :
    SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective,
    dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_⟩⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨d, hdV, hdD⟩ := h V hV ⟨x, hx, x.property⟩
  exact ⟨⟨d, hDS hdD⟩, hdV, hdD⟩

/-- The space is hereditarily separable. -/
instance : TopologyByExample.HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  let D : Set Space := {y | y ∈ S ∧ (Iio y ∩ S).Finite}
  have hDcount : D.Countable := by
    refine (mapsTo_univ (fun y ↦ (Iio y ∩ S).ncard) D).countable_of_injOn ?_ countable_univ
    have key : ∀ y ∈ D, ∀ y' ∈ D, y < y' → (Iio y ∩ S).ncard < (Iio y' ∩ S).ncard := by
      intro y hy y' hy' hlt
      refine ncard_lt_ncard ?_ hy'.2
      refine ⟨inter_subset_inter_left _ (Iio_subset_Iio hlt.le), fun hsub ↦ ?_⟩
      exact lt_irrefl y (hsub ⟨hlt, hy.1⟩).1
    intro y hy y' hy' heq
    rcases lt_trichotomy y y' with hlt | heq' | hgt
    · exact absurd heq (key y hy y' hy' hlt).ne
    · exact heq'
    · exact absurd heq.symm (key y' hy' y hy hgt).ne
  refine separableSpace_of_countable (S := S) (D := D) (fun y hy ↦ hy.1) hDcount
    fun V hV ⟨y, hyV, hyS⟩ ↦ ?_
  by_cases hyD : y ∈ D
  · exact ⟨y, hyV, hyD⟩
  by_contra hVD
  rw [not_nonempty_iff_eq_empty] at hVD
  have hDlt : ∀ d ∈ D, d < y := by
    intro d hd
    by_contra hle
    exact hyD ⟨hyS, hd.2.subset (inter_subset_inter_left _ (Iio_subset_Iio (not_lt.1 hle)))⟩
  have hDfin : D.Finite := by
    refine (isOpen_iff.1 hV y hyV).2.subset fun d hd ↦ ⟨(hDlt d hd).le, fun hdV ↦ ?_⟩
    exact (eq_empty_iff_forall_notMem.1 hVD) d ⟨hdV, hd⟩
  have hne : {w | w ∈ S ∧ w ∉ D}.Nonempty := ⟨y, hyS, hyD⟩
  have hz := wellFounded_lt.min_mem _ hne
  refine hz.2 ⟨hz.1, hDfin.subset fun w hw ↦ ?_⟩
  by_contra hwD
  exact wellFounded_lt.not_lt_min {w | w ∈ S ∧ w ∉ D} ⟨hw.2, hwD⟩ hw.1

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro h
  obtain ⟨r, hr, hcover⟩ := (isLindelof_univ (X := Space)).elim_countable_subcover Iic isOpen_Iic
    fun y _ ↦ mem_iUnion.2 ⟨y, mem_Iic.2 le_rfl⟩
  have : (univ : Set Space).Countable :=
    (hr.biUnion fun i _ ↦ countable_Iic i).mono hcover
  exact not_countable (countable_univ_iff.1 this)

/-- The space is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬ HereditarilyLindelofSpace Space :=
  fun _ ↦ not_lindelofSpace inferInstance

end TopologyByExample.PointedCofiniteLeftRayOmegaOne
