/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CocountableRows
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.SmallClasses

/-!
# A point added to discrete rows

At the new point a neighbourhood may omit finitely many rows and
countably many more points. Singleton opens form a locally finite
family on each row, while every countable set of points is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.FortissimoRows

open CocountableRows (Large)

/-- A grid of isolated points with one extra point. -/
inductive Space
  /-- The nonisolated point. -/
  | tip
  /-- The point with label x in row i. -/
  | pt (i : ℕ) (x : ℝ)

open Space

instance : Nontrivial Space := ⟨tip, pt 0 0, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := tip ∈ U → Large pt U
  isOpen_univ _ := .univ
  isOpen_inter _ _ hu hv h := (hu h.1).inter (hv h.2)
  isOpen_sUnion S hs := by
    rintro ⟨U, hu, ht⟩
    exact (hs _ hu ht).mono (subset_sUnion_of_mem hu)

/-- The whole space has cardinality continuum. -/
theorem cardinality : #Space = 𝔠 := by
  let f : Space → Option CocountableRows.Space
    | tip => none
    | pt i x => some ⟨i, x⟩
  let g : Option CocountableRows.Space → Space
    | none => tip
    | some z => pt z.row z.label
  let e : Space ≃ Option CocountableRows.Space :=
    ⟨f, g, by rintro (_ | _) <;> rfl, by rintro (_ | _) <;> rfl⟩
  rw [mk_congr e, mk_option, CocountableRows.cardinality, add_one_eq aleph0_le_continuum]

private theorem open_pt (i : ℕ) (x : ℝ) : IsOpen ({pt i x} : Set Space) :=
  fun h ↦ by cases h

private theorem open_avoid (i : ℕ) : IsOpen (range (pt i))ᶜ := by
  refine fun _ ↦ ⟨i + 1, ∅, countable_empty, fun j hj x _ ↦ ?_⟩
  rintro ⟨y, hy⟩
  exact Nat.ne_of_gt hj (pt.inj hy).1.symm

private theorem leaf {U : Set Space} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ i x, pt i x ∈ U := by
  obtain ⟨(_ | ⟨i, x⟩), hx⟩ := hn
  · obtain ⟨n, x, h⟩ := (hu hx).column
    exact ⟨n, x, h n le_rfl⟩
  exact ⟨i, x, hx⟩

/-- Only the extra point is nonisolated. -/
theorem almostDiscrete : AlmostDiscreteSpace Space := by
  refine ⟨tip, fun h ↦ ?_, ?_⟩
  · obtain ⟨i, x, hx⟩ := leaf h (singleton_nonempty _)
    cases hx
  rintro (_ | ⟨i, x⟩) h
  · exact (h rfl).elim
  exact open_pt i x

/-- Each singleton is a countable intersection of open sets. -/
theorem gdeltaPoints (z : Space) : IsGδ ({z} : Set Space) := by
  cases z with
  | pt i x => exact (open_pt i x).isGδ
  | tip =>
    have he : ({tip} : Set Space) = ⋂ i : ℕ, (range (pt i))ᶜ := by
      ext y
      cases y with
      | tip => simp
      | pt i x =>
        exact iff_of_false (by simp) fun h ↦ mem_iInter.mp h i (mem_range_self x)
    rw [he]
    exact IsGδ.iInter_of_isOpen open_avoid

/-- One may delete any countable set of isolated points at the extra point. -/
theorem countableSetsClosed : CountableSetsClosed Space := by
  let label : Space → ℝ
    | tip => 0
    | pt _ x => x
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp ?_⟩
  exact fun _ ↦ Large.compl_of_countable label (fun _ _ ↦ rfl) ha

/-- A row is closed discrete and has cardinality continuum. -/
theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨_, isOpen_compl_iff.mp (open_avoid 0), ?_, ?_⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨_, open_pt 0 x, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self _))⟩
  rw [← mk_real]
  exact mk_le_of_injective (f := fun x : ℝ ↦ (⟨pt 0 x, mem_range_self x⟩ : range (pt 0)))
    fun _ _ h ↦ (pt.inj (congrArg Subtype.val h)).2

/-- Singletons on each row form a locally finite family. -/
theorem sigmaLocallyFinitePiBase : SigmaLocallyFinitePiBase Space := by
  refine SigmaLocallyFinitePiBase.of_indexed (F := fun n x ↦ {pt n x}) open_pt ?_ ?_
  · rintro n (_ | ⟨i, x⟩)
    · refine ⟨_, (open_avoid n).mem_nhds (show tip ∉ range (pt n) by simp),
        finite_empty.subset ?_⟩
      rintro y ⟨z, hz, h⟩
      exact (h ⟨y, (show z = pt n y from hz).symm⟩).elim
    refine ⟨_, (open_pt i x).mem_nhds rfl, (finite_singleton x).subset ?_⟩
    rintro y ⟨z, hz, h⟩
    exact (pt.inj ((show z = pt n y from hz).symm.trans h)).2
  intro U hu hn
  obtain ⟨i, x, hx⟩ := leaf hu hn
  exact ⟨i, x, singleton_nonempty _, singleton_subset_iff.mpr hx⟩

end TopologyByExample.FortissimoRows
