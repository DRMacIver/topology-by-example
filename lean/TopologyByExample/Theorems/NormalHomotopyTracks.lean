/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalHomotopyProper

/-!
# Controlling the prescribed tracks in a homotopy

A relation proper over the initial value can be formed either from
a proper family of tracks or from a compact bound on the moving tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.NormalHomotopy

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  [NormalSpace X] {A : Set X}

/-- Adjoin the diagonal to the image of a map into a square whose
first coordinate is proper. The first projection stays proper. -/
theorem isProperMap_diagonal_union_range (g : C(Z, Y × Y))
    (h : IsProperMap fun z ↦ (g z).1) :
    IsProperMap fun d : ↥(diagonal Y ∪ range g) ↦ d.val.1 := by
  let D := diagonal Y ∪ range g
  let i (y : Y) : D := ⟨(y, y), Or.inl rfl⟩
  let j (z : Z) : D := ⟨g z, Or.inr (mem_range_self _)⟩
  have hi : Continuous i := by unfold i; fun_prop
  have hj : Continuous j := by unfold j; fun_prop
  apply isProperMap_of_comp_of_surj (hi.sumElim hj) continuous_subtypeVal.fst
  · have he : (fun d : D ↦ d.val.1) ∘ Sum.elim i j =
        Sum.elim id (fun z ↦ (g z).1) := by funext z; cases z <;> rfl
    rw [he]
    exact isProperMap_sumElim isProperMap_id h
  · rintro ⟨⟨x, y⟩, hxy⟩
    rcases hxy with hxy | ⟨z, hz⟩
    · change x = y at hxy
      subst y
      exact ⟨.inl x, rfl⟩
    exact ⟨.inr z, Subtype.ext hz⟩

/-- The first projection of the union of the diagonal and a compact
square is proper. -/
theorem isProperMap_diagonal_union_square [T2Space Y] {K : Set Y} (hK : IsCompact K) :
    IsProperMap fun d : ↥(diagonal Y ∪ K ×ˢ K) ↦ d.val.1 := by
  have := isCompact_iff_compactSpace.mp (hK.prod hK)
  have he : K ×ˢ K = range (ContinuousMap.subtypeVal (K ×ˢ K)) := by
    exact Subtype.range_coe.symm
  rw [he]
  exact isProperMap_diagonal_union_range _ continuous_subtypeVal.fst.isProperMap

variable [ParacompactSpace Y]

/-- A proper map on the initial edge of the prescribed tracks suffices
when the target is paracompact. -/
theorem of_proper_start (hA : IsClosed A) (hY : IsNormalANR Y)
    (f : C(face A (0 : I), Y)) (hf : IsProperMap fun x : A ↦ start f x) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  let i : C(A × I, face A (0 : I)) :=
    ⟨fun z ↦ ⟨(z.1.val, z.2), mem_face.mpr (.inl z.1.property)⟩, by fun_prop⟩
  let g : C(A × I, Y × Y) := ⟨fun z ↦ (start f z.1, f (i z)), by fun_prop⟩
  refine of_relation hA hY f (isProperMap_diagonal_union_range g
    (hf.comp isProperMap_fst_of_compactSpace)) ?_
  rintro ⟨⟨x, t⟩, h⟩
  rcases mem_face.mp h with hx | ht
  · exact Or.inr ⟨(⟨x, hx⟩, t), rfl⟩
  change t = 0 at ht
  subst t
  exact Or.inl rfl

/-- If all nonconstant tracks lie in a fixed compact subset of the
paracompact target, the homotopy extends. -/
theorem of_compact_tracks (hA : IsClosed A) (hY : IsNormalANR Y)
    (f : C(face A (0 : I), Y)) {K : Set Y} (hK : IsCompact K)
    (hf : ∀ a : face A (0 : I), start f a.val.1 = f a ∨ start f a.val.1 ∈ K ∧ f a ∈ K) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  have := hY.1
  have := hY.2.1
  have : T4Space Y := ⟨⟩
  exact of_relation hA hY f (isProperMap_diagonal_union_square hK) hf

end TopologyByExample.NormalHomotopy
