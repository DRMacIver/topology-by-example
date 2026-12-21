/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndFan
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covers of the fan with an end

One tail and the vertex neighbourhoods below it refine any given open
cover. Each edge occurs at most twice, including the edge entering the tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.EndFan

open Space

private def part (m : ℤ) : Space → Set Space
  | tip => tail m
  | v n => if n < m then near (v n) else ∅
  | w n k => if n < m then near (w n k) else ∅
  | _ => ∅

private theorem part_open (m : ℤ) (x : Space) : IsOpen (part m x) := by
  cases x with
  | tip => exact tail_open m
  | e _ | s _ _ => exact isOpen_empty
  | v n | w n _ =>
    simp only [part]
    split
    · exact near_open (by simp)
    · exact isOpen_empty

private def centre (m : ℤ) : Space → Space
  | v n => if n < m then v n else tip
  | e n => if n + 1 < m then v (n + 1) else tip
  | w n k | s n k => if n < m then w n k else tip
  | tip => tip

private def spine : Space → Space
  | e n | s n _ => v n
  | z => z

private theorem covers (m : ℤ) (z : Space) : z ∈ part m (centre m z) := by
  cases z <;> simp only [centre, part, tip_tail] <;> split_ifs <;> simp_all [near, tail]

private theorem hits {m : ℤ} {x z : Space} (h : z ∈ part m x) :
    x ∈ ({centre m z, spine z} : Set Space) := by
  cases x with
  | e _ | s _ _ => simp [part] at h
  | tip =>
    left
    cases z <;> simp_all [part, centre, tail]
  | w n _ =>
    by_cases hn : n < m <;> cases z <;> simp_all [part, near, centre, spine]
  | v n =>
    by_cases hn : n < m
    · cases z with
      | e k =>
        have he : k = n - 1 ∨ k = n := by simpa [part, near, hn] using h
        rcases he with rfl | rfl <;> simp [centre, spine, hn]
      | _ => simp_all [part, near, centre, spine]
    · simp [part, hn] at h

private theorem refine_cover {ι : Type*} (U : ι → Set Space) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) : ∃ m : ℤ, ∃ f : Space → ι, ∀ x, part m x ⊆ U (f x) := by
  choose f hf using hc
  obtain ⟨m, hm⟩ := (ho (f tip)).2 (hf tip)
  refine ⟨m, f, fun x ↦ ?_⟩
  cases x with
  | tip => exact hm
  | e _ | s _ _ => exact empty_subset _
  | v n | w n _ =>
    simp only [part]
    split
    · exact near_sub (ho _) (hf _)
    · exact empty_subset _

/-- The vertex neighbourhoods below a single tail give a point-finite open refinement. -/
theorem metacompact : MetacompactSpace Space := by
  constructor
  intro U ho hc
  have hit (x : Space) : ∃ u : U, x ∈ u.val := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
    exact ⟨⟨u, hu⟩, hx⟩
  obtain ⟨m, f, hf⟩ := refine_cover Subtype.val (fun u ↦ ho u u.property) hit
  refine ⟨range (part m), forall_mem_range.mpr (part_open m), ?_, ?_, ?_⟩
  · exact eq_univ_of_forall fun z ↦ mem_sUnion.mpr ⟨_, mem_range_self _, covers m z⟩
  · intro z
    have h : ({centre m z, spine z} : Set Space).Finite := by simp
    apply ((h.image (part m)).preimage Subtype.val_injective.injOn).subset
    rintro ⟨_, x, rfl⟩ hz
    exact ⟨x, hits hz, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, (f x).property, hf x⟩

/-- Grouping the refinement by cover index gives a shrinking of multiplicity at most two. -/
theorem dimAtMostOne : DimAtMostOneSpace Space := by
  constructor
  intro k U ho hc
  obtain ⟨m, f, hf⟩ := refine_cover U ho fun x ↦ mem_iUnion.mp (by rw [hc]; trivial)
  refine ⟨fun i ↦ ⋃ x, ⋃ (_ : f x = i), part m x, ?_, ?_, ?_, ?_⟩
  · exact fun _ ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ part_open m x
  · exact fun i ↦ iUnion₂_subset fun x hx ↦ hx ▸ hf x
  · exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr
      ⟨f (centre m z), mem_iUnion₂.mpr ⟨centre m z, rfl, covers m z⟩⟩
  · intro z
    have h : ({centre m z, spine z} : Set Space).ncard ≤ 1 + 1 := by
      simpa only [ncard_singleton] using ncard_insert_le (centre m z) {spine z}
    refine (ncard_le_ncard (t := f '' {centre m z, spine z}) ?_).trans
      ((ncard_image_le (by simp)).trans h)
    intro i hi
    obtain ⟨x, hx, hz⟩ := mem_iUnion₂.mp hi
    exact ⟨x, hits hz, hx⟩

/-- The end fan has finite covering dimension. -/
theorem finiteDimensional : FiniteDimensionalSpace Space := ⟨1, dimAtMostOne.out⟩

end TopologyByExample.EndFan
