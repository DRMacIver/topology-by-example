/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.FenceFan
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CountableExtent

/-!
# Covering properties of the fan of fences

In a subspace, keep one member of the cover containing the apex if it is present.
For the points left uncovered use the vertex singletons and edge stars. Each point
belongs to only finitely many such stars. Away from the apex, finite neighbourhoods
turn this into local finiteness. At the apex, a sufficiently high tail misses all
the stars used in the refinement.

The edge points of any given height form an uncountable closed discrete set.
Such a set lies in every neighbourhood of the apex if the height is large enough.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.FenceFan

open Space

private def block : Space → Set Space
  | apex => ∅
  | vertex a n => {vertex a n}
  | edge a n => edgeStar a n

private theorem block_open (x : Space) : IsOpen (block x) := by
  cases x with
  | apex => exact isOpen_empty
  | vertex a n => exact isOpen_vertex a n
  | edge a n => exact isOpen_edgeStar a n

private theorem block_mem (x : Space) (hx : x ≠ apex) : x ∈ block x := by
  cases x with
  | apex => exact (hx rfl).elim
  | vertex _ _ => exact mem_singleton _
  | edge _ _ => exact mem_insert _ _

private theorem block_finite (x : Space) : (block x).Finite := by
  cases x with
  | apex => exact finite_empty
  | vertex _ _ => exact finite_singleton _
  | edge _ _ => exact ((finite_singleton _).insert _).insert _

private theorem block_point_finite (y : Space) : {x | y ∈ block x}.Finite := by
  let prev : Space → Space
    | vertex a n => edge a (n - 1)
    | x => x
  let nextEdge : Space → Space
    | vertex a n => edge a n
    | x => x
  have hf : ({y, prev y, nextEdge y} : Set Space).Finite :=
    ((finite_singleton _).insert _).insert _
  apply hf.subset
  intro x hx
  change y ∈ block x at hx
  cases x with
  | apex => exact False.elim hx
  | vertex a n => exact Or.inl (mem_singleton_iff.mp hx).symm
  | edge a n =>
    rcases hx with rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inr rfl)
    · exact Or.inr (Or.inl rfl)

private theorem block_tail {x y : Space} {n : ℕ}
    (hy : y ∈ block x) (ht : y ∈ tail (n + 1)) : x ∈ tail n := by
  cases x with
  | apex => trivial
  | vertex a m =>
    obtain rfl := mem_singleton_iff.mp hy
    exact le_trans (Nat.le_succ n) ht
  | edge a m =>
    rcases hy with rfl | rfl | rfl
    · exact le_trans (Nat.le_succ n) ht
    · exact le_trans (Nat.le_succ n) ht
    · exact Nat.le_of_succ_le_succ ht

private theorem refine_cover {S : Set Space} (u : S → Set S)
    (ho : ∀ x, IsOpen (u x)) (hc : ∀ x, x ∈ u x) :
    ∃ r : S → Set S, (∀ x, IsOpen (r x)) ∧ (⋃ x, r x) = univ ∧
      LocallyFinite r ∧ ∀ x, r x ⊆ u x := by
  classical
  let A := {x : S | ∃ p : S, p.val = apex ∧ x ∈ u p}
  let r (x : S) : Set S :=
    if x.val = apex then u x else
      if x ∈ A then ∅ else u x ∩ Subtype.val ⁻¹' block x.val
  have hsmall (x : S) (hx : x.val ≠ apex) (y : S) (hy : y ∈ r x) :
      x ∉ A ∧ y.val ∈ block x.val := by
    by_cases ha : x ∈ A
    · simp [r, hx, ha] at hy
    · rw [show r x = u x ∩ Subtype.val ⁻¹' block x.val by simp [r, hx, ha]] at hy
      exact ⟨ha, hy.2⟩
  have hfin (y : S) : {x : S | y ∈ r x}.Finite := by
    have hf : (Subtype.val ⁻¹' insert apex {x | y.val ∈ block x} : Set S).Finite :=
      ((block_point_finite y.val).insert apex).preimage Subtype.val_injective.injOn
    refine hf.subset fun x hx ↦ ?_
    by_cases he : x.val = apex
    · exact Or.inl he
    · exact Or.inr (hsmall x he y hx).2
  refine ⟨r, ?_, ?_, ?_, ?_⟩
  · intro x
    unfold r
    split
    · exact ho x
    split
    · exact isOpen_empty
    · exact (ho x).inter ((block_open _).preimage continuous_subtypeVal)
  · apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases ha : x ∈ A
    · obtain ⟨p, hp, hxp⟩ := ha
      exact ⟨p, by simpa [r, hp] using hxp⟩
    · have hx : x.val ≠ apex := fun h ↦ ha ⟨x, h, hc x⟩
      refine ⟨x, ?_⟩
      rw [show r x = u x ∩ Subtype.val ⁻¹' block x.val by simp [r, hx, ha]]
      exact ⟨hc x, block_mem _ hx⟩
  · intro p
    by_cases hp : p.val = apex
    · obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (ho p)
      have hV : apex ∈ V := by
        rw [← hp]
        exact (show p ∈ Subtype.val ⁻¹' V by rw [he]; exact hc p)
      obtain ⟨n, hn⟩ := (isOpen_iff.mp hv).2 hV
      have hpt : p ∈ (Subtype.val ⁻¹' tail (n + 1) : Set S) := by
        change p.val ∈ tail (n + 1)
        rw [hp]
        trivial
      refine ⟨_, ((isOpen_tail (n + 1)).preimage continuous_subtypeVal).mem_nhds hpt,
        (finite_singleton p).subset ?_⟩
      rintro x ⟨y, hy, hyt⟩
      by_cases hx : x.val = apex
      · exact mem_singleton_iff.mpr (Subtype.ext (hx.trans hp.symm))
      obtain ⟨ha, hb⟩ := hsmall x hx y hy
      exfalso
      apply ha
      refine ⟨p, hp, ?_⟩
      rw [← he]
      exact hn (block_tail hb hyt)
    · let U : Set S := Subtype.val ⁻¹' block p.val
      have hu : IsOpen U := (block_open _).preimage continuous_subtypeVal
      have hf : U.Finite := (block_finite _).preimage Subtype.val_injective.injOn
      have hf' : (⋃ y ∈ U, {x : S | y ∈ r x}).Finite := hf.biUnion fun y _ ↦ hfin y
      refine ⟨U, hu.mem_nhds (block_mem _ hp), hf'.subset ?_⟩
      rintro x ⟨y, hy, hyu⟩
      exact mem_biUnion hyu hy
  · intro x
    unfold r
    split
    · exact Subset.rfl
    split
    · exact empty_subset _
    · exact inter_subset_left

/-- Every subspace of the fan admits locally finite refinements of open covers. -/
public instance hereditarilyParacompactSpace : HereditarilyParacompactSpace Space where
  out S := by
    constructor
    intro ι s ho hc
    choose i hi using iUnion_eq_univ_iff.mp hc
    obtain ⟨r, hr, hcov, hf, hsub⟩ := refine_cover (fun x ↦ s (i x)) (fun _ ↦ ho _) hi
    exact ⟨S, r, hr, hcov, hf, fun x ↦ ⟨i x, hsub x⟩⟩

/-- In particular, the fan itself is paracompact. -/
public theorem paracompactSpace : ParacompactSpace Space :=
  CompactHausdorff.hereditarilyParacompact_paracompact

private def row (n : ℕ) : Set Space := range (fun a : ℝ ↦ edge {a} n)

private theorem row_uncountable (n : ℕ) : ¬(row n).Countable := by
  intro hc
  have hi : Function.Injective (fun a : ℝ ↦ edge {a} n) := by
    intro a b h
    simpa using h
  apply not_countable_univ (α := ℝ)
  apply countable_of_injective_of_countable_image hi.injOn
  simpa only [image_univ, row] using hc

private theorem row_no_accPt (n : ℕ) (x : Space) : ¬AccPt x (𝓟 (row n)) := by
  intro h
  cases x with
  | apex =>
    obtain ⟨_, ⟨hy, a, rfl⟩, -⟩ := accPt_iff_nhds.mp h _
      ((isOpen_tail (n + 1)).mem_nhds trivial)
    exact Nat.not_succ_le_self n hy
  | vertex a m =>
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.mp h _
      ((isOpen_vertex a m).mem_nhds (mem_singleton _))
    exact hne (mem_singleton_iff.mp hy)
  | edge a m =>
    obtain ⟨_, ⟨hy, b, rfl⟩, hne⟩ := accPt_iff_nhds.mp h _
      ((isOpen_edgeStar a m).mem_nhds (mem_insert _ _))
    rcases hy with he | he | he
    · exact hne he
    · cases he
    · cases he

/-- An uncountable row without accumulation points rules out the Lindelöf property. -/
public theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := countableExtent_of_lindelofSpace _ (row_uncountable 0)
  exact row_no_accPt 0 x hx

/-- The fan cannot be covered by countably many compact sets. -/
public theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  fun _ ↦ not_lindelofSpace inferInstance

/-- Every apex neighbourhood contains an infinite row without accumulation points. -/
public theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Space := by
  intro h
  obtain ⟨K, hk, hp⟩ := exists_compact_mem_nhds apex
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hp
  obtain ⟨n, hn⟩ := (isOpen_iff.mp ho).2 hx
  have hi : (row n).Infinite := fun hf ↦ row_uncountable n hf.countable
  have hsub : row n ⊆ K := by
    rintro _ ⟨a, rfl⟩
    exact hu (hn (Nat.le_refl n))
  obtain ⟨x, -, hacc⟩ := hi.exists_accPt_of_subset_isCompact hk hsub
  exact row_no_accPt n x hacc

/-- No open neighbourhood of the apex has compact closure. -/
public theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace Space :=
  fun _ ↦ not_weaklyLocallyCompactSpace inferInstance

/-- The height-zero row witnesses failure of limit point compactness. -/
public theorem not_limitPointCompact :
    ¬(∀ s : Set Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨x, hx⟩ := h (row 0) (fun hf ↦ row_uncountable 0 hf.countable)
  exact row_no_accPt 0 x hx

/-- The fan fails countable compactness. -/
public theorem not_countablyCompactSpace : ¬CountablyCompactSpace Space := by
  intro h
  refine not_limitPointCompact fun s hs ↦ ?_
  obtain ⟨x, -, hx⟩ := h.isCountablyCompact_univ.exists_accPt_of_infinite (subset_univ s) hs
  exact ⟨x, hx⟩

/-- Sequential compactness would imply countable compactness. -/
public theorem not_seqCompactSpace : ¬SeqCompactSpace Space :=
  fun _ ↦ not_countablyCompactSpace inferInstance

/-- Compactness would imply countable compactness. -/
public theorem not_compactSpace : ¬CompactSpace Space :=
  fun _ ↦ not_countablyCompactSpace inferInstance

end TopologyByExample.Spaces.FenceFan
