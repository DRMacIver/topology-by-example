/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Solutions.TbeOp4004.Checker

/-!
# TBE-OP-4004: the fixed point property is not preserved by unions of two closed sets

Ward's Problem 38 of the Houston Problem Book (as catalogued) asks, in the language of finite
partially ordered sets: if a finite poset `X` is the union of two down-sets `A` and `B` (the closed
sets of its `T₀` Alexandrov topology) such that `A`, `B` and `A ∩ B` each have the fixed point
property for order-preserving self-maps, must `X` have it? The answer is no, by H. C. Enos,
*A counterexample in finite fixed point theory*, Canad. Math. Bull. 22 (1979) 99–100, which was
read in full; Enos attributes the question, for finite topological spaces, to L. Mohler (1970).
Enos's space is the face poset of a triangulation of the `3`-sphere, and his proof is
homotopy-theoretic; the Houston book's own wording was not available, only the catalogue's.

The witness here is not Enos's. It is an eleven-point poset found by a computer search of the
agents' own and checked here by a certified backtracking search evaluated in the kernel
(`NoFpfExt`). The points are `0, …, 10` with covering relations
`0 < 5, 6`; `1 < 3, 4, 5`; `2 < 3, 4, 6`; `3 < 8, 9, 10`; `4 < 7, 8`; `5 < 7, 9, 10`;
`6 < 7, 9, 10`. The two maximal points `9` and `10` have the same down-set. Take `A = X \ {10}` and
`B = X \ {9}`. Then `A` and `B` (isomorphic by exchanging `9` and `10`) have the fixed point
property, and so does `A ∩ B`, but `X` has the fixed-point-free monotone
map `0 ↦ 2 ↦ 1 ↦ 0`, `3 ↦ 5 ↦ 6 ↦ 3`, `4, 8 ↦ 5`, `7 ↦ 9`, `9 ↔ 10`. Two further facts were
computed outside this file and are not formalized: `A ∩ B` is dismantlable, and, in keeping with
the Baclawski–Björner theorem that acyclic finite posets have the fixed point property, the order
complexes of `A` and `B` have the rational homology of a `2`-sphere. The example was not checked
by a human. Not claimed as new; the minimality of the example is not claimed either.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4004

/-- The strict up-sets of the points `0, …, 10` of the eleven-point poset. -/
def upTable : List (List ℕ) :=
  [[5, 6, 7, 9, 10], [3, 4, 5, 7, 8, 9, 10], [3, 4, 6, 7, 8, 9, 10], [8, 9, 10], [7, 8],
    [7, 9, 10], [7, 9, 10], [], [], [], []]

/-- The order relation of the eleven-point poset on codes. -/
def leB (a b : ℕ) : Bool := a == b || (upTable.getD a []).contains b

/-- `leB` is reflexive on the points of the poset. -/
theorem leB_refl : ∀ a : Fin 11, leB a.val a.val = true := by decide

/-- `leB` is transitive on the points of the poset. -/
theorem leB_trans : ∀ a b c : Fin 11,
    leB a.val b.val = true → leB b.val c.val = true → leB a.val c.val = true := by
  decide

/-- `leB` is antisymmetric on the points of the poset. -/
theorem leB_antisymm : ∀ a b : Fin 11, leB a.val b.val = true → leB b.val a.val = true → a = b := by
  decide

/-- The eleven-point poset. -/
def W : Type := Fin 11

/-- The point of `Fin 11` underlying a point of `W`. -/
def toFin (x : W) : Fin 11 := x

/-- The code of a point of `W`. -/
def code (x : W) : ℕ := (toFin x).val

instance : PartialOrder W where
  le a b := leB (code a) (code b) = true
  le_refl a := leB_refl (toFin a)
  le_trans a b c := leB_trans (toFin a) (toFin b) (toFin c)
  le_antisymm a b := leB_antisymm (toFin a) (toFin b)

/-- Distinct points of `W` have distinct codes. -/
theorem code_injective : Injective code := fun _ _ h => Fin.ext h

/-- The order of `W` is `leB` on codes. -/
theorem le_iff_leB (a b : W) : a ≤ b ↔ leB (code a) (code b) = true := Iff.rfl

/-- The down-set `A = W \ {10}`. -/
def setA : Set W := {x | code x ≠ 10}

/-- The down-set `B = W \ {9}`. -/
def setB : Set W := {x | code x ≠ 9}

/-- The point `10` is maximal. -/
theorem ten_maximal : ∀ a : Fin 11, leB 10 a.val = true → a.val = 10 := by decide

/-- The point `9` is maximal. -/
theorem nine_maximal : ∀ a : Fin 11, leB 9 a.val = true → a.val = 9 := by decide

/-- `A` is a down-set. -/
theorem setA_downClosed : ∀ x ∈ setA, ∀ y : W, y ≤ x → y ∈ setA := by
  intro x hx y hyx hy
  have h : leB 10 (code x) = true := hy ▸ hyx
  exact hx (ten_maximal (toFin x) h)

/-- `B` is a down-set. -/
theorem setB_downClosed : ∀ x ∈ setB, ∀ y : W, y ≤ x → y ∈ setB := by
  intro x hx y hyx hy
  have h : leB 9 (code x) = true := hy ▸ hyx
  exact hx (nine_maximal (toFin x) h)

/-- `A` and `B` cover `W`. -/
theorem setA_union_setB : setA ∪ setB = univ := by
  refine eq_univ_of_forall fun x => ?_
  by_cases h : code x = 10
  · exact Or.inr (show code x ≠ 9 by rw [h]; decide)
  · exact Or.inl h

/-- The codes of `A`, in the order used by the search. -/
def listA : List ℕ := [4, 1, 7, 2, 8, 3, 9, 5, 0, 6]

/-- The codes of `B`, in the order used by the search. -/
def listB : List ℕ := [4, 1, 7, 2, 8, 3, 10, 5, 0, 6]

/-- The codes of `A ∩ B`, in the order used by the search. -/
def listC : List ℕ := [4, 1, 7, 2, 8, 3, 5, 0, 6]

/-- The search finds no fixed-point-free monotone self-map of `A`. -/
theorem checkA : NoFpfExt leB listA listA [] = true := by decide +kernel

/-- The search finds no fixed-point-free monotone self-map of `B`. -/
theorem checkB : NoFpfExt leB listB listB [] = true := by decide +kernel

/-- The search finds no fixed-point-free monotone self-map of `A ∩ B`. -/
theorem checkC : NoFpfExt leB listC listC [] = true := by decide +kernel

/-- `listA` lists exactly the codes of the points of `A`. -/
theorem listA_spec : ∀ x : Fin 11, x.val ≠ 10 ↔ x.val ∈ listA := by decide

/-- `listB` lists exactly the codes of the points of `B`. -/
theorem listB_spec : ∀ x : Fin 11, x.val ≠ 9 ↔ x.val ∈ listB := by decide

/-- `listC` lists exactly the codes of the points of `A ∩ B`. -/
theorem listC_spec : ∀ x : Fin 11, (x.val ≠ 10 ∧ x.val ≠ 9) ↔ x.val ∈ listC := by decide

/-- A code below `11` is the code of a point of `W`. -/
theorem lt_eleven_of_mem {l : List ℕ} (hl : ∀ n ∈ l, n < 11) {n : ℕ} (hn : n ∈ l) :
    ∃ x : W, code x = n :=
  ⟨(⟨n, hl n hn⟩ : Fin 11), rfl⟩

/-- `A` has the fixed point property. -/
theorem fpp_setA (f : ↥setA → ↥setA) (hf : Monotone f) : ∃ x, f x = x := by
  refine fixedPoint_of_noFpfExt code code_injective leB le_iff_leB setA listA ?_
    (fun x hx => (listA_spec (toFin x)).mp hx) checkA f hf
  intro n hn
  obtain ⟨x, rfl⟩ := lt_eleven_of_mem (by decide) hn
  exact ⟨x, (listA_spec (toFin x)).mpr hn, rfl⟩

/-- `B` has the fixed point property. -/
theorem fpp_setB (f : ↥setB → ↥setB) (hf : Monotone f) : ∃ x, f x = x := by
  refine fixedPoint_of_noFpfExt code code_injective leB le_iff_leB setB listB ?_
    (fun x hx => (listB_spec (toFin x)).mp hx) checkB f hf
  intro n hn
  obtain ⟨x, rfl⟩ := lt_eleven_of_mem (by decide) hn
  exact ⟨x, (listB_spec (toFin x)).mpr hn, rfl⟩

/-- `A ∩ B` has the fixed point property. -/
theorem fpp_setC (f : ↥(setA ∩ setB) → ↥(setA ∩ setB)) (hf : Monotone f) : ∃ x, f x = x := by
  refine fixedPoint_of_noFpfExt code code_injective leB le_iff_leB (setA ∩ setB) listC ?_
    (fun x hx => (listC_spec (toFin x)).mp hx) checkC f hf
  intro n hn
  obtain ⟨x, rfl⟩ := lt_eleven_of_mem (by decide) hn
  exact ⟨x, (listC_spec (toFin x)).mpr hn, rfl⟩

/-- The fixed-point-free monotone self-map of the eleven-point poset, on `Fin 11`. -/
def gFin : Fin 11 → Fin 11 := ![2, 0, 1, 5, 5, 6, 3, 9, 5, 10, 9]

/-- `gFin` is monotone for `leB`. -/
theorem gFin_mono : ∀ a b : Fin 11,
    leB a.val b.val = true → leB (gFin a).val (gFin b).val = true := by
  decide

/-- `gFin` has no fixed point. -/
theorem gFin_ne : ∀ a : Fin 11, gFin a ≠ a := by decide

/-- The fixed-point-free monotone self-map of `W`. -/
def g (x : W) : W := gFin (toFin x)

/-- `g` is monotone. -/
theorem g_monotone : Monotone g := fun a b h => gFin_mono (toFin a) (toFin b) h

/-- `g` has no fixed point. -/
theorem g_ne (x : W) : g x ≠ x := gFin_ne (toFin x)

/-- TBE-OP-4004 (Ward, Houston Problem 38) has a negative answer: an eleven-point poset is the
union of two down-sets which, together with their intersection, have the fixed point property,
yet it has a fixed-point-free order-preserving self-map. The answer is due to H. C. Enos (1979),
with a different, much larger example; this witness was found by a computer search. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetClosedUnionFpp := by
  intro h
  obtain ⟨x, hx⟩ := h W setA setB (Finite.of_fintype (Fin 11)) setA_downClosed setB_downClosed
    setA_union_setB fpp_setA fpp_setB fpp_setC g g_monotone
  exact g_ne x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp4004
