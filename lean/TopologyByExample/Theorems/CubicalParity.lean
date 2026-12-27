/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Finset.Lattice.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Abel

/-!
# Modulo-two cochains on a rectangular grid

Cubes in the nonnegative integer lattice have a starting point and a
finite set of free directions. The coboundary sums over their faces.
Right multiplication by a vertex test evaluates it at the upper vertex.
The commutator of this operation with coboundary gives multiplication
by the differential of the test. The finite Stokes formula is a sum
of telescoping identities along the coordinate lines.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset Function

noncomputable section

namespace TopologyByExample.CubicalParity

/-- Lattice points with countably many coordinates. -/
abbrev Vertex := ℕ → ℕ

/-- A cochain evaluated on the cube at a lattice point with the indicated free directions. -/
abbrev Cochain := Vertex → Finset ℕ → ZMod 2

/-- Translation by one unit in the indicated direction. -/
def step (i : ℕ) (x : Vertex) : Vertex := update x i (x i + 1)

/-- The upper vertex of a unit cube. -/
def top (x : Vertex) (A : Finset ℕ) : Vertex := fun i ↦ if i ∈ A then x i + 1 else x i

/-- Membership in the closed cube. -/
def InCube (x : Vertex) (A : Finset ℕ) (v : Vertex) : Prop :=
  ∀ i, x i ≤ v i ∧ v i ≤ top x A i

/-- Each value over the prime field of order two cancels itself. -/
theorem cancel (a : ZMod 2) : a + a = 0 := by
  rw [← two_mul, show (2 : ZMod 2) = 0 by decide, zero_mul]

private theorem step_comm (x : Vertex) {i j : ℕ} (h : i ≠ j) :
    step i (step j x) = step j (step i x) := by
  simp only [step, update_of_ne h, update_of_ne h.symm, update_comm h]

/-- Sum of the values on the codimension-one faces of each cube. -/
def cob (F : Cochain) : Cochain := fun x A ↦
  ∑ i ∈ A, (F x (A.erase i) + F (step i x) (A.erase i))

/-- Coboundary is additive. -/
@[simp]
theorem cob_add (F G : Cochain) : cob (F + G) = cob F + cob G := by
  funext x A
  simp only [cob, Pi.add_apply, ← sum_add_distrib]
  exact sum_congr rfl fun _ _ ↦ add_add_add_comm ..

/-- The zero cochain is closed. -/
@[simp]
theorem cob_zero : cob 0 = 0 := by
  funext x A
  simp [cob]

private theorem sum_pair (s : Finset ℕ) (f : ℕ → ℕ → ZMod 2)
    (h : ∀ i j, i ≠ j → f i j = f j i) :
    ∑ i ∈ s, ∑ j ∈ s.erase i, f i j = 0 := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [sum_insert ha, erase_insert ha]
    have he (i) (hi : i ∈ s) : (insert a s).erase i = insert a (s.erase i) :=
      erase_insert_of_ne (ne_of_mem_of_not_mem hi ha).symm
    have hs (i) (hi : i ∈ s) :
        (∑ j ∈ (insert a s).erase i, f i j) = f a i + ∑ j ∈ s.erase i, f i j := by
      rw [he i hi, sum_insert (notMem_mono (erase_subset ..) ha),
        h i a (ne_of_mem_of_not_mem hi ha)]
    rw [sum_congr rfl hs, sum_add_distrib, ih, add_zero, cancel]

/-- The two orders of taking a codimension-two face cancel. -/
@[simp]
theorem cob_cob (F : Cochain) : cob (cob F) = 0 := by
  funext x A
  simp only [cob, ← sum_add_distrib, Pi.zero_apply]
  apply sum_pair A
  intro i j hij
  rw [erase_right_comm, step_comm x hij.symm]
  abel

/-- Right multiplication by a vertex cochain. -/
def times (F : Cochain) (p : Vertex → ZMod 2) : Cochain :=
  fun x A ↦ F x A * p (top x A)

/-- Right multiplication by the coboundary of a vertex cochain. -/
def diff (F : Cochain) (p : Vertex → ZMod 2) : Cochain :=
  cob (times F p) + times (cob F) p

/-- The initial differential of a vertex test. -/
def initial (p : Vertex → ZMod 2) : Cochain := cob (fun x A ↦ p (top x A))

/-- The initial differential is closed. -/
@[simp]
theorem cob_initial (p : Vertex → ZMod 2) : cob (initial p) = 0 := cob_cob _

/-- Multiplication by a test preserves zero. -/
@[simp]
theorem times_zero (p : Vertex → ZMod 2) : times 0 p = 0 := by
  funext x A
  simp [times]

/-- Multiplication by a test preserves addition. -/
theorem times_add (F G : Cochain) (p : Vertex → ZMod 2) :
    times (F + G) p = times F p + times G p := by
  funext x A
  simp [times, add_mul]

/-- Multiplication by a differential preserves zero. -/
@[simp]
theorem diff_zero (p : Vertex → ZMod 2) : diff 0 p = 0 := by
  simp [diff]

/-- Multiplication by a differential preserves addition. -/
theorem diff_add (F G : Cochain) (p : Vertex → ZMod 2) :
    diff (F + G) p = diff F p + diff G p := by
  simp only [diff, cob_add, times_add]
  abel

/-- Complementary tests partition the input cochain. -/
theorem times_partition (F : Cochain) (p : Vertex → ZMod 2) :
    times F p + times F (1 + p) = F := by
  funext x A
  simp only [times, Pi.add_apply, Pi.one_apply, ← mul_add]
  rw [add_left_comm, cancel, add_zero, mul_one]

/-- Discrete Leibniz rule with a degree-zero right factor. -/
theorem cob_times (F : Cochain) (p : Vertex → ZMod 2) :
    cob (times F p) = times (cob F) p + diff F p := by
  funext x A
  simp only [diff, Pi.add_apply]
  rw [add_left_comm, cancel, add_zero]

/-- A differential on the right commutes with coboundary modulo two. -/
theorem cob_diff (F : Cochain) (p : Vertex → ZMod 2) :
    cob (diff F p) = diff (cob F) p := by
  simp [diff]

private theorem step_top {A : Finset ℕ} {i : ℕ} (hi : i ∈ A) (x : Vertex) :
    top (step i x) (A.erase i) = top x A := by
  funext j
  by_cases hj : j = i
  · subst j
    simp [top, step, hi]
  · simp [top, step, hj]

/-- Evaluating a differential factor only needs faces through the initial vertex. -/
theorem diff_apply (F : Cochain) (p : Vertex → ZMod 2) (x : Vertex) (A : Finset ℕ) :
    diff F p x A =
      ∑ i ∈ A, F x (A.erase i) * (p (top x (A.erase i)) + p (top x A)) := by
  simp only [diff, Pi.add_apply, times, cob, sum_mul, ← sum_add_distrib]
  refine sum_congr rfl fun i hi ↦ ?_
  rw [step_top hi, add_mul, add_add_add_comm, cancel, add_zero, mul_add]

/-- The initial differential reads the upper vertices of the faces. -/
theorem initial_apply (p : Vertex → ZMod 2) (x : Vertex) (A : Finset ℕ) :
    initial p x A =
      ∑ i ∈ A, (p (top x (A.erase i)) + p (top x A)) := by
  exact sum_congr rfl fun _ h ↦ by simp only [step_top h]

/-- Complementing a test does not change its differential. -/
theorem diff_one_add (F : Cochain) (p : Vertex → ZMod 2) : diff F (1 + p) = diff F p := by
  funext x A
  simp only [diff_apply, Pi.add_apply, Pi.one_apply]
  exact sum_congr rfl fun _ _ ↦ by rw [add_add_add_comm, cancel, zero_add]

/-- The cochain is nonzero on a face containing the initial vertex. -/
def Seen (F : Cochain) (x : Vertex) (A : Finset ℕ) : Prop :=
  ∃ D ⊆ A, F x D ≠ 0

/-- Some vertex of the cube has a test value different from the prescribed one. -/
def VariesFrom (p : Vertex → ZMod 2) (x : Vertex) (A : Finset ℕ) (c : ZMod 2) : Prop :=
  ∃ v, InCube x A v ∧ p v ≠ c

/-- The upper vertex of a face belongs to the larger cube. -/
theorem top_mem {D A : Finset ℕ} (h : D ⊆ A) (x : Vertex) : InCube x A (top x D) := by
  intro i
  by_cases hi : i ∈ D
  · simp [top, hi, h hi]
  · simp only [top, ite_eq_right hi, le_refl, true_and]
    split <;> omega

/-- A test occurring in a nonzero product is nonzero somewhere in the cube. -/
theorem Seen.times {F : Cochain} {p : Vertex → ZMod 2} {x : Vertex} {A : Finset ℕ}
    (h : Seen (times F p) x A) : Seen F x A ∧ VariesFrom p x A 0 := by
  obtain ⟨D, hd, h⟩ := h
  obtain ⟨hf, hp⟩ := ne_zero_and_ne_zero_of_mul h
  exact ⟨⟨D, hd, hf⟩, _, top_mem hd x, hp⟩

private theorem varies {p : Vertex → ZMod 2} {x : Vertex} {D A : Finset ℕ}
    (hd : D ⊆ A) {i : ℕ} (h : p (top x (D.erase i)) + p (top x D) ≠ 0) (c : ZMod 2) :
    VariesFrom p x A c := by
  by_cases hp : p (top x D) = c
  · refine ⟨_, top_mem ((erase_subset i D).trans hd) x, ?_⟩
    exact fun h' ↦ h (by rw [hp, h', cancel])
  · exact ⟨_, top_mem hd x, hp⟩

/-- A differential occurring in a nonzero product comes from a nonconstant test. -/
theorem Seen.diff {F : Cochain} {p : Vertex → ZMod 2} {x : Vertex} {A : Finset ℕ}
    (h : Seen (diff F p) x A) : Seen F x A ∧ ∀ c, VariesFrom p x A c := by
  obtain ⟨D, hd, h⟩ := h
  rw [diff_apply] at h
  obtain ⟨i, _, hi⟩ := exists_ne_zero_of_sum_ne_zero h
  obtain ⟨hf, hp⟩ := ne_zero_and_ne_zero_of_mul hi
  exact ⟨⟨_, (erase_subset i D).trans hd, hf⟩, varies hd hp⟩

/-- A nonzero initial differential detects variation. -/
theorem Seen.initial {p : Vertex → ZMod 2} {x : Vertex} {A : Finset ℕ}
    (h : Seen (initial p) x A) : ∀ c, VariesFrom p x A c := by
  obtain ⟨D, hd, h⟩ := h
  rw [initial_apply] at h
  obtain ⟨_, _, hi⟩ := exists_ne_zero_of_sum_ne_zero h
  exact varies hd hi

/-- A rectangle has finitely many lower vertices. -/
theorem finite_box (b : Vertex) (A : Finset ℕ) :
    Set.Finite {x : Vertex | (∀ i ∈ A, x i < b i) ∧ (∀ i ∉ A, x i = 0)} := by
  let X := {x : Vertex | (∀ i ∈ A, x i < b i) ∧ (∀ i ∉ A, x i = 0)}
  let f : X → ∀ i : A, Fin (b i) := fun x i ↦ ⟨x.val i, x.property.1 i i.property⟩
  refine Finite.of_injective f ?_
  intro x y h
  apply Subtype.ext
  funext i
  by_cases hi : i ∈ A
  · exact congrArg Fin.val (congrFun h ⟨i, hi⟩)
  · rw [x.property.2 i hi, y.property.2 i hi]

/-- Lower vertices of the unit cubes in a coordinate rectangle, with all
coordinates outside the rectangle fixed at zero. -/
def box (b : Vertex) (A : Finset ℕ) : Finset Vertex := (finite_box b A).toFinset

/-- Membership in the finite rectangle of lattice points. -/
theorem mem_box {b x : Vertex} {A : Finset ℕ} :
    x ∈ box b A ↔ (∀ i ∈ A, x i < b i) ∧ (∀ i ∉ A, x i = 0) := by
  simp [box]

private theorem sum_box {b : Vertex} {A : Finset ℕ} {i : ℕ} (hi : i ∈ A)
    (f : Vertex → ZMod 2) :
    ∑ x ∈ box b A, f x =
      ∑ x ∈ box b (A.erase i), ∑ k ∈ range (b i), f (update x i k) := by
  rw [← sum_product']
  refine sum_bij' (fun x _ ↦ (update x i 0, x i)) (fun p _ ↦ update p.1 i p.2)
    ?_ ?_ ?_ ?_ ?_
  · intro x hx
    obtain ⟨u, v⟩ := mem_box.mp hx
    refine mem_product.mpr ⟨mem_box.mpr ⟨?_, ?_⟩, mem_range.mpr (u i hi)⟩
    · intro j hj
      simp only [update_of_ne (mem_erase.mp hj).1]
      exact u j (mem_erase.mp hj).2
    · intro j hj
      by_cases he : j = i
      · subst j; simp
      · simp only [update_of_ne he]
        exact v j fun h ↦ hj (mem_erase.mpr ⟨he, h⟩)
  · rintro ⟨x, k⟩ hp
    obtain ⟨hx, hk⟩ := mem_product.mp hp
    obtain ⟨u, v⟩ := mem_box.mp hx
    refine mem_box.mpr ⟨?_, ?_⟩
    · intro j hj
      by_cases he : j = i
      · subst j
        simpa using (mem_range.mp hk)
      · rw [update_of_ne he]
        exact u j (mem_erase.mpr ⟨he, hj⟩)
    · intro j hj
      rw [update_of_ne (ne_of_mem_of_not_mem hi hj).symm]
      exact v j fun h ↦ hj (mem_of_mem_erase h)
  · intro x _
    simp
  · rintro ⟨x, k⟩ hp
    have hx : x i = 0 := (mem_box.mp (mem_product.mp hp).1).2 i (notMem_erase _ _)
    simp [← hx]
  · intro x _
    simp

private theorem telescope (f : ℕ → ZMod 2) (n : ℕ) :
    ∑ k ∈ range n, (f k + f (k+1)) = f 0 + f n := by
  induction n with
  | zero => simp [cancel]
  | succ n ih => rw [sum_range_succ, ih, ← add_assoc, add_assoc (f 0), cancel, add_zero]

/-- The integral is the sum over all unit cubes in the coordinate rectangle. -/
def integral (b : Vertex) (F : Cochain) (A : Finset ℕ) : ZMod 2 :=
  ∑ x ∈ box b A, F x A

/-- The integral over the upper face perpendicular to direction `i`. -/
def high (b : Vertex) (F : Cochain) (A : Finset ℕ) (i : ℕ) : ZMod 2 :=
  ∑ x ∈ box b A, F (update x i (b i)) A

/-- The integral of a coboundary equals the sum of the boundary integrals. -/
theorem stokes (b : Vertex) (F : Cochain) (A : Finset ℕ) :
    integral b (cob F) A =
      ∑ i ∈ A, (integral b F (A.erase i) + high b F (A.erase i) i) := by
  simp only [integral, cob, high]
  rw [sum_comm]
  refine sum_congr rfl fun i hi ↦ ?_
  rw [sum_box hi, ← sum_add_distrib]
  refine sum_congr rfl fun x hx ↦ ?_
  have he : update x i 0 = x := by
    rw [← (mem_box.mp hx).2 i (notMem_erase _ _), update_eq_self]
  have ht := telescope (fun k ↦ F (update x i k) (A.erase i)) (b i)
  simp only [step, update_self, update_idem, he] at ht ⊢
  exact ht

/-- Right multiplication distributes across a finite sum. -/
theorem times_sum (A : Finset ℕ) (F : ℕ → Cochain) (p : Vertex → ZMod 2) :
    times (∑ i ∈ A, F i) p = ∑ i ∈ A, times (F i) p := by
  induction A using Finset.induction_on with
  | empty => simp
  | @insert i A hi ih => rw [sum_insert hi, times_add, ih, sum_insert hi]

/-- Differential factors distribute across a finite sum. -/
theorem diff_sum (A : Finset ℕ) (F : ℕ → Cochain) (p : Vertex → ZMod 2) :
    diff (∑ i ∈ A, F i) p = ∑ i ∈ A, diff (F i) p := by
  induction A using Finset.induction_on with
  | empty => simp
  | @insert i A hi ih => rw [sum_insert hi, diff_add, ih, sum_insert hi]

/-- Additivity of the integral. -/
theorem integral_add (b : Vertex) (F G : Cochain) (A : Finset ℕ) :
    integral b (F + G) A = integral b F A + integral b G A := by
  simp [integral, sum_add_distrib]

/-- Integration of a finite sum. -/
theorem integral_sum (b : Vertex) (F : ℕ → Cochain) (s A : Finset ℕ) :
    integral b (∑ i ∈ s, F i) A = ∑ i ∈ s, integral b (F i) A := by
  induction s using Finset.induction_on with
  | empty => simp [integral]
  | @insert i s hi ih => rw [sum_insert hi, integral_add, ih, sum_insert hi]

/-- The one-dimensional integral of an initial differential is determined
by the two endpoints. -/
theorem integral_initial (b : Vertex) (p : Vertex → ZMod 2) (i : ℕ) :
    integral b (initial p) {i} = p 0 + p (update 0 i (b i)) := by
  have hb : box b ∅ = {0} := by
    ext x
    simp [mem_box, funext_iff]
  have ht : ∀ x, top x ∅ = x := by intro x; ext; simp [top]
  rw [initial, stokes]
  simp [integral, high, hb, ht]

end TopologyByExample.CubicalParity
