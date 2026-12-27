/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Stars

/-!
# From a thinning of isolated stars to a point-countable base

Remove finitely many isolated points from each basic open set as prescribed
by the thinning, then restore all isolated singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Topology TopologicalSpace Cardinal
open scoped Ordinal

variable {X : Type} [TopologicalSpace X] [T1Space X] {B : Set (Set X)}

/-- A point-countable base from the combinatorial thinning. -/
theorem of_thinning (hb : IsTopologicalBasis B) (hw : WeaklyUniform B)
    (hc : CountableAccumulation X) (ht : CanThin (isolatedStars B)) :
    HasPointCountableBase X := by
  obtain ⟨T, hT, hf⟩ := ht
  let I := {x : X | IsOpen ({x} : Set X)}
  let D (U : B) := Subtype.val '' {x : I | U ∈ isolatedStars B x ∧ U ∉ T x}
  have hd (U : B) : (D U).Finite := (hf U).image _
  let V (U : B) := U.val \ D U
  have ho (U : B) : IsOpen (V U) := (hb.isOpen U.property).sdiff (hd U).isClosed
  let P := {U : Set X | ∃ x : I, U = {x.val}}
  have hp (U : Set X) (h : U ∈ P) : IsOpen U := by
    obtain ⟨x, rfl⟩ := h
    exact x.property
  refine ⟨range V ∪ P, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun x ↦ ?_⟩
  · rintro U (⟨U, rfl⟩ | h)
    · exact ho U
    · exact hp U h
  · intro x U hx hu
    by_cases hi : x ∈ I
    · exact ⟨{x}, .inr ⟨⟨x, hi⟩, rfl⟩, mem_singleton _, singleton_subset_iff.mpr hx⟩
    obtain ⟨W, hw, hxw, hwu⟩ := hb.exists_subset_of_mem_open hx hu
    let w : B := ⟨W, hw⟩
    refine ⟨V w, .inl (mem_range_self _), ⟨hxw, ?_⟩, sdiff_subset.trans hwu⟩
    rintro ⟨y, _, rfl⟩
    exact hi y.property
  have hv : {U : B | x ∈ V U}.Countable := by
    by_cases hi : x ∈ I
    · refine (hT ⟨x, hi⟩).mono ?_
      rintro U ⟨hx, hn⟩
      by_contra he
      exact hn ⟨⟨x, hi⟩, ⟨hx, he⟩, rfl⟩
    exact (star_countable hb hw hc hi).mono fun _ h ↦ h.1
  refine ((hv.image V).union (countable_singleton ({x} : Set X))).mono ?_
  rintro U ⟨(⟨w, rfl⟩ | ⟨y, rfl⟩), hx⟩
  · exact .inl ⟨w, hx, rfl⟩
  · exact .inr (congrArg (fun a : X ↦ ({a} : Set X)) (mem_singleton_iff.mp hx).symm)

/-- ZFC, with no restriction on the size of the nonisolated part. -/
theorem of_few_isolated (hb : IsTopologicalBasis B) (hw : WeaklyUniform B)
    (hc : CountableAccumulation X) (hi : #({x : X | IsOpen ({x} : Set X)}) ≤ ℵ₁) :
    HasPointCountableBase X :=
  of_thinning hb hw hc (thin_small (isolated_finite hw) hi)

/-- CH alone handles up to ℵω isolated points. -/
theorem of_ch (hb : IsTopologicalBasis B) (hw : WeaklyUniform B)
    (hc : CountableAccumulation X) (hch : continuum.{0} = ℵ₁)
    (hi : #({x : X | IsOpen ({x} : Set X)}) ≤ ℵ_ ω) :
    HasPointCountableBase X :=
  of_thinning hb hw hc (thin_ch (isolated_finite hw) hch hi)

end TopologyByExample.PointCountable
