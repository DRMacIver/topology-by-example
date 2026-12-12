/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KanHomotopyGroup

/-!
# Simplices with pointed faces, and horn filling

Let `X` be a simplicial set with a vertex `x`. An `(n + 2)`-simplex of `X` all of whose
faces are pointed `(n + 1)`-simplices (constant on the boundary with value `x`) is recorded as a
`TopologyByExample.KanHomotopy.Adm`, with its faces indexed by natural numbers (the faces of
index greater than `n + 2` are junk). Relations `SSet.PtSimplex.RelStruct` and
`SSet.PtSimplex.MulStruct` are such simplices with prescribed faces.

In a Kan complex, a family of such simplices indexed by all but one of the faces of an
`(n + 3)`-simplex, with matching faces, has a filler, and the missing face is again a
`TopologyByExample.KanHomotopy.Adm` whose faces are read off from the family
(`TopologyByExample.KanHomotopy.Adm.fill`). Every computation with horns in the homotopy theory
of Kan complexes that we need reduces, through this lemma, to an equality of natural-number
indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} {n : ℕ} {x : X _⦋0⦌}

variable (X n x) in
/-- An `(n + 2)`-simplex of `X` whose faces are pointed `(n + 1)`-simplices, with the faces
indexed by natural numbers (those of index greater than `n + 2` carry no information). -/
structure Adm where
  /-- The simplex. -/
  map : Δ[n + 2] ⟶ X
  /-- The faces. -/
  face : ℕ → X.PtSimplex (n + 1) x
  δ_map (j : Fin (n + 3)) : stdSimplex.δ j ≫ map = (face j).map

namespace Adm

/-- The simplex associated with a `RelStruct` structure. -/
def ofRelStruct {f g : X.PtSimplex (n + 1) x} {i : Fin (n + 2)} (r : f.RelStruct g i) :
    Adm X n x where
  map := r.map
  face k := if k = i then f else if k = i + 1 then g else .const
  δ_map j := by
    by_cases h₁ : (j : ℕ) = i
    · obtain rfl : j = i.castSucc := Fin.ext h₁
      rw [r.δ_castSucc_map]
      simp
    by_cases h₂ : (j : ℕ) = i + 1
    · obtain rfl : j = i.succ := Fin.ext h₂
      rw [r.δ_succ_map]
      congr 1
      split_ifs
      simp_all
    simp only [h₁, h₂, ↓reduceIte, RelativeMorphism.const_map]
    rcases Nat.lt_or_gt_of_ne h₁ with h | h
    · exact r.δ_map_of_lt j (Fin.lt_def.2 h)
    · exact r.δ_map_of_gt j (Fin.lt_def.2 (by simp; omega))

/-- The simplex associated with a `MulStruct` structure. -/
def ofMulStruct {f g fg : X.PtSimplex (n + 1) x} {i : Fin (n + 1)} (r : f.MulStruct g fg i) :
    Adm X n x where
  map := r.map
  face k := if k = i then g else if k = i + 1 then fg else if k = i + 2 then f else .const
  δ_map j := by
    by_cases h₁ : (j : ℕ) = i
    · obtain rfl : j = i.castSucc.castSucc := Fin.ext h₁
      rw [r.δ_castSucc_castSucc_map]
      simp
    by_cases h₂ : (j : ℕ) = i + 1
    · obtain rfl : j = i.castSucc.succ := Fin.ext h₂
      rw [r.δ_succ_castSucc_map]
      congr 1
      split_ifs
      simp_all
    by_cases h₃ : (j : ℕ) = i + 2
    · obtain rfl : j = i.succ.succ := Fin.ext h₃
      rw [r.δ_succ_succ_map]
      congr 1
      split_ifs
      simp_all
    simp only [h₁, h₂, h₃, ↓reduceIte, RelativeMorphism.const_map]
    rcases Nat.lt_or_gt_of_ne h₁ with h | h
    · exact r.δ_map_of_lt j (Fin.lt_def.2 h)
    · exact r.δ_map_of_gt j (Fin.lt_def.2 (by simp; omega))

/-- The degenerate simplex `s_i f`. -/
def deg (i : Fin (n + 2)) (f : X.PtSimplex (n + 1) x) : Adm X n x :=
  ofRelStruct (.refl f i)

/-- The constant simplex. -/
def const : Adm X n x :=
  ofRelStruct (.refl (.const : X.PtSimplex (n + 1) x) 0)

lemma deg_face (i : Fin (n + 2)) (f : X.PtSimplex (n + 1) x) (k : ℕ) :
    (deg i f).face k = if k = i then f else if k = i + 1 then f else .const := rfl

lemma ofRelStruct_face {f g : X.PtSimplex (n + 1) x} {i : Fin (n + 2)} (r : f.RelStruct g i)
    (k : ℕ) : (ofRelStruct r).face k = if k = i then f else if k = i + 1 then g else .const :=
  rfl

lemma ofMulStruct_face {f g fg : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (r : f.MulStruct g fg i) (k : ℕ) : (ofMulStruct r).face k =
      if k = i then g else if k = i + 1 then fg else if k = i + 2 then f else .const :=
  rfl

lemma const_face (k : ℕ) : (const : Adm X n x).face k = .const := by
  simp [const, ofRelStruct]

/-- The same simplex, with its faces given by a prescribed function. -/
def withFaces (w : Adm X n x) (p : ℕ → X.PtSimplex (n + 1) x)
    (h : ∀ k : ℕ, k ≤ n + 2 → w.face k = p k) : Adm X n x where
  map := w.map
  face := p
  δ_map j := by rw [w.δ_map, h j (by omega)]

@[simp]
lemma withFaces_face (w : Adm X n x) (p : ℕ → X.PtSimplex (n + 1) x) (h) :
    (w.withFaces p h).face = p := rfl

/-- A `RelStruct` structure read off from a simplex whose faces have the right shape. -/
def toRelStruct (w : Adm X n x) (i : Fin (n + 2)) {f g : X.PtSimplex (n + 1) x}
    (hf : w.face i = f) (hg : w.face (i + 1) = g)
    (h : ∀ k : ℕ, k ≤ n + 2 → k ≠ i → k ≠ i + 1 → w.face k = .const) :
    f.RelStruct g i where
  map := w.map
  δ_castSucc_map := by rw [w.δ_map]; simp [hf]
  δ_succ_map := by rw [w.δ_map]; simp [hg]
  δ_map_of_lt j hj := by
    rw [w.δ_map, h j (by omega) (by simp [Fin.lt_def] at hj; omega)
      (by simp [Fin.lt_def] at hj; omega)]
    rfl
  δ_map_of_gt j hj := by
    rw [w.δ_map, h j (by omega) (by simp [Fin.lt_def] at hj; omega)
      (by simp [Fin.lt_def] at hj; omega)]
    rfl

/-- A `MulStruct` structure read off from a simplex whose faces have the right shape. -/
def toMulStruct (w : Adm X n x) (i : Fin (n + 1)) {f g fg : X.PtSimplex (n + 1) x}
    (hg : w.face i = g) (hfg : w.face (i + 1) = fg) (hf : w.face (i + 2) = f)
    (h : ∀ k : ℕ, k ≤ n + 2 → k ≠ i → k ≠ i + 1 → k ≠ i + 2 → w.face k = .const) :
    f.MulStruct g fg i where
  map := w.map
  δ_castSucc_castSucc_map := by rw [w.δ_map]; simp [hg]
  δ_succ_castSucc_map := by rw [w.δ_map]; simp [hfg]
  δ_succ_succ_map := by rw [w.δ_map]; simp [hf]
  δ_map_of_lt j hj := by
    simp only [Fin.lt_def, Fin.val_castSucc] at hj
    rw [w.δ_map, h j (by omega) (by omega) (by omega) (by omega)]
    rfl
  δ_map_of_gt j hj := by
    simp only [Fin.lt_def, Fin.val_succ] at hj
    rw [w.δ_map, h j (by omega) (by omega) (by omega) (by omega)]
    rfl

/-- Filling a horn of simplices with pointed faces. Given simplices `v q` for the faces
`q ≠ c` of an `(n + 3)`-simplex, with matching faces, the missing face of a filler. -/
noncomputable def fill [KanComplex X] (c : Fin (n + 4)) (v : ℕ → Adm X n x)
    (hv : ∀ i j : ℕ, i < j → j ≤ n + 3 → i ≠ c → j ≠ c →
      (v j).face i = (v i).face (j - 1)) : Adm X n x := by
  let α (j : Fin (n + 4)) (_ : j ≠ c) : Δ[n + 2] ⟶ X := (v j).map
  have hα : horn.IsCompatible α := by
    rw [horn.isCompatible_iff]
    intro j k hj hk hjk
    simp only [α, Adm.δ_map]
    congr 1
    have := hv j k hjk (by omega) (fun h ↦ hj (Fin.ext h)) (fun h ↦ hk (Fin.ext h))
    simp only [Fin.val_pred, Fin.coe_castPred]
    rw [this]
  exact
    { map := stdSimplex.δ c ≫ hα.liftOfKanComplex
      face i := if i < c then (v i).face (c - 1) else (v (i + 1)).face c
      δ_map j := by
        by_cases hjc : (j : ℕ) < c
        · obtain ⟨c, rfl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt (a := j.castSucc)
            (Fin.lt_def.2 (by simpa using hjc)))
          have hjc' : j ≤ c := by rw [Fin.le_def]; simp only [Fin.val_succ] at hjc; omega
          rw [← Category.assoc, stdSimplex.δ_comp_δ hjc', Category.assoc,
            hα.δ_liftOfKanComplex _ (fun h ↦ by simp [Fin.ext_iff] at h hjc; omega)]
          simp only [α, Adm.δ_map, hjc, ↓reduceIte]
          simp
        · have hc : (c : ℕ) < n + 3 := by omega
          obtain ⟨c, rfl⟩ := Fin.eq_castSucc_of_ne_last (Fin.ne_of_lt (Fin.lt_def.2 hc))
          have hjc' : c ≤ j := by rw [Fin.le_def]; simp only [Fin.val_castSucc] at hjc; omega
          rw [← Category.assoc, ← stdSimplex.δ_comp_δ hjc', Category.assoc,
            hα.δ_liftOfKanComplex _ (fun h ↦ by simp [Fin.ext_iff] at h; omega)]
          simp only [α, Adm.δ_map, hjc, ↓reduceIte]
          simp }

lemma fill_face [KanComplex X] (c : Fin (n + 4)) (v : ℕ → Adm X n x) (hv) (i : ℕ) :
    (fill c v hv).face i = if i < c then (v i).face (c - 1) else (v (i + 1)).face c := rfl

/-- In a Kan complex, a simplex with pointed faces may be found with any prescribed pointed
faces except one. -/
lemma exists_of_faces [KanComplex X] (c : Fin (n + 3)) (p : ℕ → X.PtSimplex (n + 1) x) :
    ∃ w : Adm X n x, ∀ k : ℕ, k ≤ n + 2 → k ≠ c → w.face k = p k := by
  let α (j : Fin (n + 3)) (_ : j ≠ c) : Δ[n + 1] ⟶ X := (p j).map
  have hα : horn.IsCompatible α := by
    rw [horn.isCompatible_iff]
    intro j k hj hk hjk
    simp [α]
  have hδ (j : Fin (n + 2)) : stdSimplex.δ j ≫ stdSimplex.δ c ≫ hα.liftOfKanComplex =
      SSet.const x := by
    by_cases hjc : (j : ℕ) < c
    · obtain ⟨c, rfl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt (a := j.castSucc)
        (Fin.lt_def.2 (by simpa using hjc)))
      have hjc' : j ≤ c := by rw [Fin.le_def]; simp only [Fin.val_succ] at hjc; omega
      rw [← Category.assoc, stdSimplex.δ_comp_δ hjc', Category.assoc,
        hα.δ_liftOfKanComplex _ (fun h ↦ by simp [Fin.ext_iff] at h hjc; omega)]
      simp [α]
    · have hc : (c : ℕ) < n + 2 := by omega
      obtain ⟨c, rfl⟩ := Fin.eq_castSucc_of_ne_last (Fin.ne_of_lt (Fin.lt_def.2 hc))
      have hjc' : c ≤ j := by rw [Fin.le_def]; simp only [Fin.val_castSucc] at hjc; omega
      rw [← Category.assoc, ← stdSimplex.δ_comp_δ hjc', Category.assoc,
        hα.δ_liftOfKanComplex _ (fun h ↦ by simp [Fin.ext_iff] at h; omega)]
      simp [α]
  let q : X.PtSimplex (n + 1) x := .mk (stdSimplex.δ c ≫ hα.liftOfKanComplex) (by
    ext j : 1
    simp only [boundary.ι_ι_assoc, Subcomplex.ofSimplex_ι, comp_const]
    exact hδ j)
  refine ⟨{ map := hα.liftOfKanComplex
            face k := if k = c then q else p k
            δ_map j := ?_ }, fun k _ hkc ↦ by simp [hkc]⟩
  by_cases hj : j = c
  · subst hj
    simp [q]
  · rw [hα.δ_liftOfKanComplex _ hj]
    simp [α, Fin.val_eq_val, hj]

end Adm

end TopologyByExample.KanHomotopy
