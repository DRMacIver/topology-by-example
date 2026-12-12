/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWSphereCochains

/-!
# Products of singular simplices in degrees at most two

Evaluate cochains on the signed shuffles in a product of simplices. The
coboundary identities come from cancelling the internal faces in pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {n m : ℕ}

/-- Restriction of a pair of simplices. -/
lemma sub_prod (s : Simplex X n) (t : Simplex Y n) (i : Fin (m + 1) → Fin (n + 1)) :
    sub (s.prodMk t) i = (sub s i).prodMk (sub t i) := rfl

/-- Compose a vertex map with a restriction to one vertex. -/
lemma subsub1 (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (a : Fin (m + 1)) :
    sub (sub s i) ![a] = sub s ![i a] := by
  rw [sub_sub, comp1]

/-- Compose a vertex map with a restriction to 2 vertices. -/
lemma subsub2 (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (a b : Fin (m + 1)) :
    sub (sub s i) ![a, b] = sub s ![i a, i b] := by
  rw [sub_sub, comp2]

/-- Compose a vertex map with a restriction to 3 vertices. -/
lemma subsub3 (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (a b c : Fin (m + 1)) :
    sub (sub s i) ![a, b, c] = sub s ![i a, i b, i c] := by
  rw [sub_sub, comp3]

/-- Compose a vertex map with a restriction to 4 vertices. -/
lemma subsub4 (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (a b c d : Fin (m + 1)) :
    sub (sub s i) ![a, b, c, d] = sub s ![i a, i b, i c, i d] := by
  rw [sub_sub, comp4]

/-- Identity restriction to one vertex. -/
lemma sub_id1 (s : Simplex X 0) : sub s ![0] = s := by
  rw [show (![0] : Fin 1 → Fin 1) = id by decide, sub_id]

/-- Identity restriction to 2 vertices. -/
lemma sub_id2 (s : Simplex X 1) : sub s ![0, 1] = s := by
  rw [show (![0, 1] : Fin 2 → Fin 2) = id by decide, sub_id]

/-- Identity restriction to 3 vertices. -/
lemma sub_id3 (s : Simplex X 2) : sub s ![0, 1, 2] = s := by
  rw [show (![0, 1, 2] : Fin 3 → Fin 3) = id by decide, sub_id]

/-- Evaluation on the signed (1,0)-shuffles. -/
def sh10 (c : Co (X × Y) 1) (s : Simplex X 1) (t : Simplex Y 0) : ℚ :=
  c (s.prodMk (sub t ![0, 0]))

/-- Evaluation on the signed (0,1)-shuffles. -/
def sh01 (c : Co (X × Y) 1) (s : Simplex X 0) (t : Simplex Y 1) : ℚ :=
  c ((sub s ![0, 0]).prodMk t)

/-- Evaluation on the signed (2,0)-shuffles. -/
def sh20 (c : Co (X × Y) 2) (s : Simplex X 2) (t : Simplex Y 0) : ℚ :=
  c (s.prodMk (sub t ![0, 0, 0]))

/-- Evaluation on the signed (1,1)-shuffles. -/
def sh11 (c : Co (X × Y) 2) (s : Simplex X 1) (t : Simplex Y 1) : ℚ :=
  c ((sub s ![0, 1, 1]).prodMk (sub t ![0, 0, 1])) -
    c ((sub s ![0, 0, 1]).prodMk (sub t ![0, 1, 1]))

/-- Evaluation on the signed (0,2)-shuffles. -/
def sh02 (c : Co (X × Y) 2) (s : Simplex X 0) (t : Simplex Y 2) : ℚ :=
  c ((sub s ![0, 0, 0]).prodMk t)

/-- Evaluation on the signed (2,1)-shuffles. -/
def sh21 (c : Co (X × Y) 3) (s : Simplex X 2) (t : Simplex Y 1) : ℚ :=
  c ((sub s ![0, 1, 2, 2]).prodMk (sub t ![0, 0, 0, 1])) -
    c ((sub s ![0, 1, 1, 2]).prodMk (sub t ![0, 0, 1, 1])) +
    c ((sub s ![0, 0, 1, 2]).prodMk (sub t ![0, 1, 1, 1]))

/-- Evaluation on the signed (1,2)-shuffles. -/
def sh12 (c : Co (X × Y) 3) (s : Simplex X 1) (t : Simplex Y 2) : ℚ :=
  c ((sub s ![0, 1, 1, 1]).prodMk (sub t ![0, 0, 1, 2])) -
    c ((sub s ![0, 0, 1, 1]).prodMk (sub t ![0, 1, 1, 2])) +
    c ((sub s ![0, 0, 0, 1]).prodMk (sub t ![0, 1, 2, 2]))

/-- Evaluation on the signed (2,2)-shuffles. -/
def sh22 (c : Co (X × Y) 4) (s : Simplex X 2) (t : Simplex Y 2) : ℚ :=
  c ((sub s ![0, 1, 2, 2, 2]).prodMk (sub t ![0, 0, 0, 1, 2])) -
    c ((sub s ![0, 1, 1, 2, 2]).prodMk (sub t ![0, 0, 1, 1, 2])) +
    c ((sub s ![0, 1, 1, 1, 2]).prodMk (sub t ![0, 0, 1, 2, 2])) +
    c ((sub s ![0, 0, 1, 2, 2]).prodMk (sub t ![0, 1, 1, 1, 2])) -
    c ((sub s ![0, 0, 1, 1, 2]).prodMk (sub t ![0, 1, 1, 2, 2])) +
    c ((sub s ![0, 0, 0, 1, 2]).prodMk (sub t ![0, 1, 2, 2, 2]))

/-- The boundary rule for the (1,1)-shuffle. -/
lemma sh11_δ (c : Co (X × Y) 1) (s : Simplex X 1) (t : Simplex Y 1) :
    sh11 (δ c) s t = δ (fun u ↦ sh01 c u t) s -
      δ (sh10 c s) t := by
  simp only [sh11, sh01, sh10, delta0, delta1, sub_prod,
    subsub2]
  simp only [Matrix.cons_val, sub_id2]
  ring

/-- The boundary rule for the (2,0)-shuffle. -/
lemma sh20_δ (c : Co (X × Y) 1) (s : Simplex X 2) (t : Simplex Y 0) :
    sh20 (δ c) s t = δ (fun u ↦ sh10 c u t) s := by
  simp only [sh20, sh10, delta1, sub_prod,
    subsub2]
  simp only [Matrix.cons_val]

/-- The boundary rule for the (0,2)-shuffle. -/
lemma sh02_δ (c : Co (X × Y) 1) (s : Simplex X 0) (t : Simplex Y 2) :
    sh02 (δ c) s t = δ (sh01 c s) t := by
  simp only [sh02, sh01, delta1, sub_prod,
    subsub2]
  simp only [Matrix.cons_val]

/-- The boundary rule for the (2,1)-shuffle. -/
lemma sh21_δ (c : Co (X × Y) 2) (s : Simplex X 2) (t : Simplex Y 1) :
    sh21 (δ c) s t = δ (fun u ↦ sh11 c u t) s +
      δ (sh20 c s) t := by
  simp only [sh21, sh11, sh20, delta0, delta1, delta2, sub_prod,
    subsub3]
  simp only [Matrix.cons_val, sub_id3]
  ring

/-- The boundary rule for the (1,2)-shuffle. -/
lemma sh12_δ (c : Co (X × Y) 2) (s : Simplex X 1) (t : Simplex Y 2) :
    sh12 (δ c) s t = δ (fun u ↦ sh02 c u t) s -
      δ (sh11 c s) t := by
  simp only [sh12, sh02, sh11, delta0, delta1, delta2, sub_prod,
    subsub3]
  simp only [Matrix.cons_val, sub_id3]
  ring

/-- The boundary rule for the (2,2)-shuffle. -/
lemma sh22_δ (c : Co (X × Y) 3) (s : Simplex X 2) (t : Simplex Y 2) :
    sh22 (δ c) s t = δ (fun u ↦ sh12 c u t) s +
      δ (sh21 c s) t := by
  simp only [sh22, sh12, sh21, delta1, delta3, sub_prod,
    subsub4]
  simp only [Matrix.cons_val]
  ring

end TopologyByExample.CWComplexes.Cochain
