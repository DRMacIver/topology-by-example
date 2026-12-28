/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic

/-!
# A six-sheet cycle on products of triangles

A square in a product of triangles carries a mixed difference modulo two.
We use six choices of the four elementary differences. The staircase triangulations
pair along every three-face and the mixed-difference cocycle has cup square one
on the resulting cycle.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Gap

/-- Vertices of a product of triangles. -/
abbrev Vertex := Fin 3 × Fin 3

/-- The six maximal paths in a three by three grid. -/
def path : Fin 6 → Fin 5 → Vertex :=
  ![![(0, 0), (1, 0), (2, 0), (2, 1), (2, 2)],
    ![(0, 0), (1, 0), (1, 1), (2, 1), (2, 2)],
    ![(0, 0), (1, 0), (1, 1), (1, 2), (2, 2)],
    ![(0, 0), (0, 1), (1, 1), (2, 1), (2, 2)],
    ![(0, 0), (0, 1), (1, 1), (1, 2), (2, 2)],
    ![(0, 0), (0, 1), (0, 2), (1, 2), (2, 2)]]

/-- The six sheets, in adjacent mixed-difference coordinates. -/
def sheet : Fin 6 → Fin 4 → ZMod 2 :=
  ![![0, 0, 0, 0], ![0, 0, 0, 1], ![1, 0, 0, 0], ![1, 0, 1, 1],
    ![1, 1, 0, 1], ![1, 1, 1, 1]]

/-- A representative with zero first row and first column. -/
def mat (s : Fin 6) : Fin 3 → Fin 3 → ZMod 2 :=
  let a := sheet s
  ![![0, 0, 0], ![0, a 0, a 0 + a 1], ![0, a 0 + a 2, a 0 + a 1 + a 2 + a 3]]

/-- The coefficient of a square, independent of row and column translations. -/
def box (s : Fin 6) (i i' j j' : Fin 3) : ZMod 2 :=
  mat s i j + mat s i' j + mat s i j' + mat s i' j'

/-- Take the first step in the first factor and the second step in the second factor. -/
def value (s : Fin 6) (x y z : Vertex) : ZMod 2 := box s x.1 y.1 y.2 z.2

/-- Evaluation of the cup square on one staircase simplex. -/
def sq (s p : Fin 6) : ZMod 2 :=
  let a := path p
  value s (a 0) (a 1) (a 2) * value s (a 2) (a 3) (a 4)

/-- The alternating path is the only possible contribution. -/
theorem sq_eq : ∀ s p, sq s p = if p = 1 then sheet s 0 * sheet s 3 else 0 := by
  decide

/-- The square evaluates to one on the six sheets. -/
theorem sq_sum : ∑ s, ∑ p, sq s p = 1 := by
  simp only [sq_eq, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ, Fin.sum_univ_succ, Fin.sum_univ_succ,
    Fin.sum_univ_succ, Fin.sum_univ_one]
  decide

/-- For each deleted vertex specify either a paired path (0–5) or a boundary facet
of the product (6–8 for the first triangle, 9–11 for the second). -/
def partner : Fin 6 → Fin 5 → Fin 12 :=
  ![![6, 7, 1, 10, 11], ![6, 3, 0, 2, 11], ![6, 4, 10, 1, 8],
    ![9, 1, 7, 4, 11], ![9, 2, 5, 3, 8], ![9, 10, 4, 7, 8]]

/-- Pairing of the sheets for each of the six boundary facets. -/
def flip : Fin 6 → Fin 6 → Fin 6 :=
  ![![2, 4, 0, 5, 1, 3], ![5, 3, 4, 1, 2, 0], ![1, 0, 3, 2, 5, 4],
    ![2, 3, 0, 1, 5, 4], ![5, 4, 3, 2, 1, 0], ![1, 0, 4, 5, 2, 3]]

/-- A vertex lies on a specified boundary facet. -/
def onFace (f : Fin 6) (x : Vertex) : Prop :=
  if f.val < 3 then x.1.val ≠ f.val else x.2.val + 3 ≠ f.val

/-- Every boundary facet pairs the sheets without fixed points. -/
theorem flip_inv : ∀ f s, flip f (flip f s) = s ∧ flip f s ≠ s := by decide

/-- Internal facets have identical ordered vertices, and external facets omit one index. -/
theorem partner_spec : ∀ p i,
    if h : (partner p i).val < 6 then
      let q : Fin 6 := ⟨_, h⟩
      q ≠ p ∧ (partner q i).val = p.val ∧
        ∀ j : Fin 4, path p (i.succAbove j) = path q (i.succAbove j)
    else ∀ j : Fin 4, onFace ⟨(partner p i).val - 6, by omega⟩ (path p (i.succAbove j)) := by
  unfold onFace
  decide

set_option maxHeartbeats 800000 in
-- The six facets and six sheets give 2916 vertex-pair tests.
/-- Paired boundary facets have the same mixed differences on their support. -/
theorem flip_box : ∀ f s x y, onFace f x → onFace f y →
    box s x.1 y.1 x.2 y.2 = box (flip f s) x.1 y.1 x.2 y.2 := by
  unfold onFace
  decide +kernel

/-- Pairing on the entire triangulation at a fixed deleted vertex. -/
def mate (i : Fin 5) (a : Fin 6 × Fin 6) : Fin 6 × Fin 6 :=
  if h : (partner a.2 i).val < 6 then (a.1, ⟨_, h⟩)
  else (flip ⟨(partner a.2 i).val - 6, by omega⟩ a.1, a.2)

/-- No three-face is paired with itself. -/
theorem mate_inv : ∀ i a, mate i (mate i a) = a ∧ mate i a ≠ a := by
  decide +kernel

/-- Two sheets agree on a face when they have the same mixed differences
on every square of its support. -/
def Agree (s t : Fin 6) (v : Fin 4 → Vertex) : Prop :=
  ∀ i j k l, box s (v i).1 (v j).1 (v k).2 (v l).2 =
    box t (v i).1 (v j).1 (v k).2 (v l).2

private theorem onFace_mix {f : Fin 6} {x y : Vertex} (hx : onFace f x) (hy : onFace f y) :
    onFace f (x.1, y.2) := by
  unfold onFace at *
  by_cases h : f.val < 3 <;> simp only [h, ite_true, ite_false] at * <;> assumption

private theorem agree_flip (s f : Fin 6) (v : Fin 4 → Vertex) (h : ∀ j, onFace f (v j)) :
    Agree s (flip f s) v := by
  intro j k l m
  exact flip_box f s _ _ (onFace_mix (h j) (h l)) (onFace_mix (h k) (h m))

/-- Each paired face has identical vertex data and coefficients. -/
theorem mate_face (i : Fin 5) (a : Fin 6 × Fin 6) :
    path (mate i a).2 ∘ i.succAbove = path a.2 ∘ i.succAbove ∧
    Agree a.1 (mate i a).1 (path a.2 ∘ i.succAbove) := by
  have hp := partner_spec a.2 i
  unfold mate
  split at hp <;> rename_i h
  · rw [dite_eq_left h]
    exact ⟨funext fun j ↦ (hp.2.2 j).symm, fun _ _ _ _ ↦ rfl⟩
  · rw [dite_eq_right h]
    exact ⟨rfl, agree_flip a.1 ⟨(partner a.2 i).val - 6, by omega⟩
      (path a.2 ∘ i.succAbove) hp⟩

end TopologyByExample.OpenProblems.Resolved.Gap
