/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ClosedStars
public import TopologyByExample.Theorems.CellLike.VertexMix

/-!
# Linear homotopy in a closed intersection of stars

Within the intersection of stars about the large vertices
contract toward any one of these vertices. The homotopy
increases the skeleton index by at most one.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

namespace Near

variable {x y : Poly P} {p : P}

open Classical in
theorem face (h : Near x y) (hp : cut P < y.weight p) :
    Flags.Face (insert p (support x)) := by
  intro i hi j hj
  rcases Finset.mem_insert.mp hi with hi' | hi' <;> rcases Finset.mem_insert.mp hj with hj' | hj'
  · subst i j
    exact .inl le_rfl
  · subst i
    exact (h _ hp _ (mem_support.mp hj')).symm
  · subst j
    exact h _ hp _ (mem_support.mp hi')
  · exact support_face _ _ hi' _ hj'

theorem carrier (x : Poly P) : x ∈ skel P (support x).card :=
  show (support x).card ≤ _ from le_rfl

open Classical in
theorem toward {k : ℕ} (hx : x ∈ skel P k) (p : P) (t : I) :
    Weights.toward p x.weight t ∈ Weights.Skel (k + 1) (insert p (support x)) :=
  Weights.toward_mem (Finset.mem_insert_self _ _)
    ⟨support x, Finset.subset_insert _ _, hx, on_support _⟩ t

/-- Linear interpolation to a large vertex. -/
def line (h : Near x y) (hp : cut P < y.weight p) (t : I) : Poly P :=
  ofCells _ (Cells.from_skel (h.face hp) (toward (carrier x) p t))

theorem line_weight (h : Near x y) (hp : cut P < y.weight p) (t : I) :
    (h.line hp t).weight = Weights.toward p x.weight t := rfl

theorem line_mem {k : ℕ} (h : Near x y) (hp : cut P < y.weight p) (t : I)
    (hx : x ∈ skel P k) : h.line hp t ∈ skel P (k + 1) :=
  mem_skel.mpr (Cells.from_skel (h.face hp) (toward hx p t))

theorem line_near (h : Near x y) (hp : cut P < y.weight p) (t : I) :
    Near (h.line hp t) y := by
  classical
  intro j hj i hi
  have hv := Weights.Skel.on (toward (carrier x) p t)
  rcases Finset.mem_insert.mp (hv.vertices i hi.ne') with rfl | hi
  · exact y.weight_comparable (pos_of_large hp) (pos_of_large hj)
  · exact h _ hj _ (mem_support.mp hi)

@[simp]
theorem line_zero (h : Near x y) (hp : cut P < y.weight p) : h.line hp 0 = x := by
  apply ext
  intro i
  rw [line_weight, Weights.toward_zero]

@[simp]
theorem line_one (h : Near x y) (hp : cut P < y.weight p) : h.line hp 1 = pt p := by
  classical
  apply ext
  intro i
  simp [line_weight, Weights.vertex, pt, eq_comm]

theorem continuous_line {X : Type*} [TopologicalSpace X] {f : X → Poly P} {s : X → I}
    (hf : Continuous f) (hs : Continuous s) (h : ∀ z, Near (f z) y)
    (hp : cut P < y.weight p) : Continuous fun z ↦ (h z).line hp (s z) :=
  continuous_induced_rng.mpr (Weights.continuous_toward (continuous_coords.comp hf) hs p)

end Near

end Poly

end TopologyByExample.CellLike
