/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Matrix
public import TopologyByExample.Forcing.Boolean.Subalgebra
public import TopologyByExample.Forcing.Cichon.Preparation.Extensional
public import TopologyByExample.Forcing.Cichon.Thinning.Avoidance
public import TopologyByExample.Forcing.Cichon.Thinning.Labelled

/-!
# Distinguishing intermediate extensions by real names

Use a large family of pairwise inequivalent names. A fixed name can
equal only countably many of them with positive truth value. Thus we
can bound the number of labels which a given small subalgebra can
possibly recover from its own reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

open Set Labelled

variable {I : Type} [PartialOrder I] [Finite I] {D : Type u}
variable {κ : Cardinal.{u}}

/-- Labels that can be equal to a name from the smaller forcing on some
nonzero condition. -/
def possible (x : D → RealName B) (A : CompleteSubalgebra B) : Set D :=
  ⋃ y : RealName A, {d | realEq (x d) (mapReal A.incl y) ≠ ⊥}

theorem possible_bound (hc : BooleanCCC B) {x : D → RealName B}
    (hx : Pairwise fun i j => realEq (x i) (x j) = ⊥) (A : CompleteSubalgebra B)
    (hk : ℵ₀ ≤ κ) (ha : #(RealName A) ≤ κ) : #(possible x A) ≤ κ := by
  unfold possible
  refine Size.indexed hk ha fun y => ?_
  let v := mapReal A.incl y
  have hd : Pairwise fun i j => Disjoint (realEq (x i) v) (realEq (x j) v) := by
    intro i j hij
    rw [realEq_symm (x j), disjoint_iff_inf_le]
    exact (realEq_trans _ _ _).trans (hx hij).le
  exact (hc.countable_support (fun d => realEq (x d) v) hd).le_aleph0.trans hk

/-- At position i, avoid all labels possibly read at a position not above i. -/
def forbidden (x : D → RealName B) (F : Labelled I D → CompleteSubalgebra B)
    (l : I → D) (i : I) : Set D :=
  ⋃ j : {j : I // ¬ i ≤ j}, possible x (F (atIndex l j.val))

variable (F : Labelled I D → CompleteSubalgebra B)

theorem forbidden_bound (hc : BooleanCCC B) {x : D → RealName B}
    (hx : Pairwise fun i j => realEq (x i) (x j) = ⊥)
    (hk : ℵ₀ ≤ κ) (ha : ∀ a, #(RealName (F a)) ≤ κ) (l : I → D) (i : I) :
    #(forbidden x F l i) ≤ κ :=
  Size.finite hk fun _ => possible_bound hc hx _ hk (ha _)

omit [Finite I] in
theorem forbidden_independent (x : D → RealName B) :
    Avoidance.Independent (forbidden x F) := by
  intro i l m h
  unfold forbidden
  apply congrArg iUnion
  funext j
  rw [atIndex_eq j.property h]

omit [Finite I] in
/-- The value chosen at i is provably outside the other name space
whenever i does not lie below j. -/
theorem label_outside {l : I → D} {x : D → RealName B}
    (hl : ∀ i, l i ∉ forbidden x F l i) (i j : I) (hij : ¬ i ≤ j)
    (y : RealName (F (atIndex l j))) :
    realEq (x (l i)) (mapReal (F (atIndex l j)).incl y) = ⊥ := by
  by_contra hh
  exact hl i (mem_iUnion.mpr ⟨⟨j, hij⟩, mem_iUnion.mpr ⟨y, hh⟩⟩)

end Cichon

end TopologyByExample.Forcing
