/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoTetraParam
public import TopologyByExample.Theorems.CellLike.CubeCriterion
public import TopologyByExample.Theorems.CellLike.BasedDisk
import Mathlib.Tactic.FinCases

/-!
# Filling the four faces of a tetrahedron

For maps that collapse the edges, parametrizing the tetrahedron
as a join reduces the extension problem exactly to the vanishing
of the alternating sum of the four second homotopy classes.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Geo

variable {X : Type*} [TopologicalSpace X] {p : X} {f : Fin 4 → Geo 3 → X}

namespace CubeFilling

theorem tetra_descend {a b c d : I → I → X} (w : CubeFilling p a b c d) :
    ∃ g : Geo 4 → X, Continuous g ∧ ∀ s x y, g (tetra s x y) = w.val s x y := by
  let := hausdorff 4
  have hs : Surjective (fun z : I × I × I ↦ tetra z.1 z.2.1 z.2.2) := by
    intro u
    obtain ⟨s, x, y, e⟩ := tetra_surj u
    exact ⟨(s, x, y), e⟩
  have he : ∀ z z' : I × I × I, tetra z.1 z.2.1 z.2.2 = tetra z'.1 z'.2.1 z'.2.2 →
      w.val z.1 z.2.1 z.2.2 = w.val z'.1 z'.2.1 z'.2.2 := by
    rintro ⟨s, x, y⟩ ⟨s', x', y'⟩ h
    obtain ⟨rfl, h⟩ := tetra_fiber h
    rcases h with rfl | rfl | ⟨rfl, rfl⟩
    · exact (w.front _ _).trans (w.front _ _).symm
    · exact (w.back _ _).trans (w.back _ _).symm
    · rfl
  obtain ⟨g, hg, h⟩ := descend_compact (by fun_prop) hs w.cont he
  exact ⟨g, hg, fun s x y ↦ h (s, x, y)⟩

theorem tetra_iff (hf : ∀ i, BasedDisk p (f i)) :
    (∃ g : Geo 4 → X, Continuous g ∧ ∀ i x, g (face i x) = f i x) ↔
      Nonempty (CubeFilling p (fun s t ↦ f 0 (tri s t)) (fun s t ↦ f 1 (tri s t))
        (fun s t ↦ f 2 (alt s t)) (fun s t ↦ f 3 (alt s t))) := by
  constructor
  · rintro ⟨g, hg, h⟩
    refine ⟨⟨fun s x y ↦ g (tetra s x y), hg.comp (by fun_prop), ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
    · intro x y
      rw [tetra_front, h]
      exact (hf 2).alternate.left x
    · intro x y
      rw [tetra_back, h]
      exact (hf 0).triangle.right y
    · intro s y
      rw [tetra_right, h]
    · intro s y
      rw [tetra_left, h]
    · intro s x
      rw [tetra_top, h]
    · intro s x
      rw [tetra_bottom, h]
  · rintro ⟨w⟩
    obtain ⟨g, hg, h⟩ := w.tetra_descend
    refine ⟨g, hg, ?_⟩
    intro i u
    fin_cases i
    · obtain ⟨s, t, rfl⟩ := tri_surj u
      exact ((congrArg g (tetra_right s t)).symm.trans (h _ _ _)).trans (w.right s t)
    · obtain ⟨s, t, rfl⟩ := tri_surj u
      exact ((congrArg g (tetra_left s t)).symm.trans (h _ _ _)).trans (w.left s t)
    · obtain ⟨s, t, rfl⟩ := alt_surj u
      exact ((congrArg g (tetra_top s t)).symm.trans (h _ _ _)).trans (w.top s t)
    · obtain ⟨s, t, rfl⟩ := alt_surj u
      exact ((congrArg g (tetra_bottom s t)).symm.trans (h _ _ _)).trans (w.bottom s t)

end CubeFilling

private theorem combine {G : Type*} [AddCommGroup G] (a b c d : G) :
    (-d + a = b + -c) ↔ (a - b + c = d) := by
  rw [neg_add_eq_iff_eq_add, ← sub_eq_add_neg, ← sub_eq_iff_eq_add, sub_sub_eq_add_sub,
    add_sub_right_comm]

theorem tetrahedron_fill_iff (hf : ∀ i, BasedDisk p (f i)) :
    (∃ g : Geo 4 → X, Continuous g ∧ ∀ i x, g (face i x) = f i x) ↔
      diskClass p (f 0) - diskClass p (f 1) + diskClass p (f 2) = diskClass p (f 3) := by
  rw [CubeFilling.tetra_iff hf, CubeFilling.iff (hf 0).triangle (hf 1).triangle
    (hf 2).alternate (hf 3).alternate, (hf 2).alt_class, (hf 3).alt_class]
  exact combine _ _ _ _

end TopologyByExample.CellLike
