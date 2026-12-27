/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FreshColor
public import TopologyByExample.Theorems.CellLike.FlagAcyclic

/-!
# Coning a bounded collection of decorated simplices

In a standard simplex give a fresh colour to the last vertex
and append this vertex to every member of a finite collection.
The enlarged simplices have a common decorated vertex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Shade

variable {n m u : ℕ}

/-- Append the last vertex of the target simplex. -/
def prolong (x : Simplex n _⦋m⦌) : Simplex n _⦋m + 1⦌ :=
  SSet.stdSimplex.objEquiv.symm (SimplexCategory.mkHom
    ⟨Fin.snoc x (Fin.last _), mono_snoc (SSet.stdSimplex.objEquiv x).toOrderHom.monotone
      (fun _ ↦ Fin.le_last _)⟩)

theorem prolong_old (x : Simplex n _⦋m⦌) (i : Fin (m + 1)) :
    prolong x i.castSucc = x i :=
  Fin.snoc_castSucc (n := m + 1) (α := fun _ ↦ Fin (n + 1)) (Fin.last _) x i

theorem prolong_last (x : Simplex n _⦋m⦌) : prolong x (Fin.last _) = Fin.last _ :=
  Fin.snoc_last (n := m + 1) (α := fun _ ↦ Fin (n + 1)) (Fin.last _) x

/-- The enlarged decorated simplex. -/
abbrev enlarge (x : Shade (Simplex n)) (h : x.last < u) : Shade (Simplex n) where
  dim := x.dim + 1
  color := Fin.snoc x.color u
  strict := strict_snoc x.strict fun i ↦ (x.strict.monotone (Fin.le_last i)).trans_lt h
  value := prolong x.value

/-- The common vertex at the new colour. -/
def apex (n u : ℕ) : Shade (Simplex n) :=
  ⟨0, fun _ ↦ u, by intro i j hij; omega,
    SSet.stdSimplex.const _ (Fin.last _) _⟩

variable {x y : Shade (Simplex n)}

theorem le_enlarge (h : x.last < u) : x ≤ enlarge x h := by
  refine ⟨initial _, fun i ↦ ?_, ?_⟩
  · exact Fin.snoc_castSucc (α := fun _ ↦ ℕ) u x.color i
  · exact SSet.stdSimplex.ext _ _ (prolong_old x.value)

theorem apex_le (h : x.last < u) : apex n u ≤ enlarge x h := by
  refine ⟨SimplexCategory.const _ _ (Fin.last _), fun _ ↦ ?_, ?_⟩
  · exact Fin.snoc_last (α := fun _ ↦ ℕ) u x.color
  · exact SSet.stdSimplex.ext _ _ (fun _ ↦ prolong_last x.value)

theorem enlarge_mono (h : x ≤ y) (hx : x.last < u) (hy : y.last < u) :
    enlarge x hx ≤ enlarge y hy := by
  refine ⟨extendIndex (index h), ?_, ?_⟩
  · intro i
    change Fin.snoc (α := fun _ ↦ ℕ) y.color u ((extendIndex (index h)).toOrderHom i) =
      Fin.snoc (α := fun _ ↦ ℕ) x.color u i
    cases i using Fin.lastCases with
    | last => rw [extendIndex_last, Fin.snoc_last, Fin.snoc_last]
    | cast i =>
      rw [extendIndex_castSucc, Fin.snoc_castSucc, Fin.snoc_castSucc, index_color]
  · apply SSet.stdSimplex.ext
    intro i
    change prolong y.value ((extendIndex (index h)).toOrderHom i) = prolong x.value i
    cases i using Fin.lastCases with
    | last => rw [extendIndex_last, prolong_last, prolong_last]
    | cast i =>
      rw [extendIndex_castSucc, prolong_old, prolong_old]
      exact congrArg (fun z : Simplex n _⦋x.dim⦌ ↦ z i) (index_value h)

theorem cones (n : ℕ) : Flags.Cones (Shade (Simplex n)) := by
  intro s
  let u := s.sup last + 1
  have hu (x : s) : x.val.last < u :=
    Nat.lt_succ_of_le (Finset.le_sup (f := last) x.property)
  exact ⟨apex n u, ⟨fun x ↦ enlarge x.val (hu x), fun _ _ h ↦ enlarge_mono h _ _⟩,
    fun x ↦ le_enlarge (hu x), fun x ↦ apex_le (hu x)⟩

end Shade

theorem Deck.acyclic (n : ℕ) : Acyclic (Deck (Simplex n)) := (Shade.cones n).acyclic

end TopologyByExample.CellLike
