/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleStar
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Analysis.Real.Cardinality

/-!
# The cover of the doubled star by vertex neighbourhoods

At most two vertex stars contain any given point. Together they refine
every open cover, and every outer star is needed even for density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.DoubleStar

open Point

private def vertex : Option ℝ → Point
  | none => hub
  | some r => leaf r

private def part (i : Option ℝ) : Set Space := star (vertex i)

private theorem part_open (i : Option ℝ) : IsOpen (part i) := star_open _

private theorem cover (x : Space) : ∃ i, x ∈ part i := by
  rcases x with ⟨(_ | r | r | r), b⟩
  · exact ⟨none, above_refl hub⟩
  · exact ⟨some r, above_refl (leaf r)⟩
  · exact ⟨none, trivial⟩
  · exact ⟨some r, rfl⟩

private def arm : Point → ℝ
  | hub => 0
  | leaf r | edge r | tip r => r

private theorem possible {i : Option ℝ} {x : Space} (h : x ∈ part i) :
    i = none ∨ i = some (arm x.val) := by
  rcases i with _ | r
  · exact .inl rfl
  right
  rcases x with ⟨(_ | s | s | s), b⟩ <;> simp_all [part, vertex, star, Above, arm]

/-- A dense union of vertex stars must contain both tips of every arm. -/
theorem not_weaklyLindelof : ¬WeaklyLindelofSpace Space := by
  intro h
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim part part_open cover
  apply Cardinal.not_countable_real
  refine (hs.preimage (Option.some_injective ℝ)).mono ?_
  intro r _
  obtain ⟨x, hx, hm⟩ := hd.inter_open_nonempty _ (star_open (tip r))
    ⟨⟨tip r, false⟩, above_refl (tip r)⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
  have he : tip r = x.val := hx
  change Above (vertex i) x.val at hxi
  rw [← he] at hxi
  cases i with
  | none => simp [Above, vertex] at hxi
  | some t =>
    obtain rfl : t = r := hxi
    exact hi

/-- Every open cover admits the point-finite refinement by all vertex stars. -/
theorem metacompact : MetacompactSpace Space := by
  constructor
  intro U hu hc
  refine ⟨range part, forall_mem_range.mpr part_open, ?_, ?_, ?_⟩
  · rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (cover x)
  · intro x
    have hf : ({part none, part (some (arm x.val))} : Set (Set Space)).Finite := by simp
    refine (hf.preimage (f := (Subtype.val : range part → Set Space))
      Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, i, rfl⟩ hi
    rcases possible (show x ∈ part i from hi) with rfl | rfl <;> simp
  · rintro _ ⟨i, rfl⟩
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp
      (show (⟨vertex i, false⟩ : Space) ∈ ⋃₀ U by rw [hc]; trivial)
    exact ⟨V, hv, star_sub (hu V hv) hx⟩

/-- Grouping the stars by a chosen cover member gives a shrinking of
multiplicity at most two. -/
theorem dimension : DimAtMostOneSpace Space := by
  constructor
  intro m U hu hc
  have hit (i) : ∃ j, (⟨vertex i, false⟩ : Space) ∈ U j :=
    mem_iUnion.mp (by rw [hc]; trivial)
  choose f hf using hit
  let V (j : Fin m) := ⋃ i, ⋃ _ : f i = j, part i
  refine ⟨V, fun _ ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ part_open i,
    ?_, eq_univ_of_forall ?_, ?_⟩
  · intro j x hx
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp hx
    exact star_sub (hu _) (hf i) hi
  · intro x
    obtain ⟨i, hi⟩ := cover x
    exact mem_iUnion.mpr ⟨f i, mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩
  · intro x
    refine (ncard_le_ncard (t := {f none, f (some (arm x.val))}) ?_).trans
      ((ncard_insert_le _ _).trans (by simp))
    intro j hj
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp hj
    rcases possible hi with rfl | rfl <;> simp

end TopologyByExample.DoubleStar
