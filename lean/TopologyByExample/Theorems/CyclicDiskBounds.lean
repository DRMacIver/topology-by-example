/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicDiskTensor
import all TopologyByExample.Theorems.CyclicDiskTensor
import all TopologyByExample.Theorems.CyclicDisk

/-!
# Subproducts of disks and their distinguished cells

Prescribe a vertex outside a given set of coordinates. The resulting
subcomplex admits fillings of all augmented cycles, obtained by collapsing
one coordinate at a time. Counting cells without edges gives a cocycle
which detects its unique top cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.CWComplexes.CyclicChains.Disk

open Cell

variable {I H : Type*} [Fintype I]

/-- Total degree of a product cell. -/
def grade (x : I → Cell H) : ℕ := ∑ i, deg (x i)

/-- Outside `J`, the cell has the prescribed vertices. -/
def pinned (a : I → H) (J : Finset I) (x : I → Cell H) : Prop :=
  ∀ i ∉ J, x i = vertex (a i)

/-- Chains of degree `n` satisfying the vertex restrictions. -/
abbrev part (a : I → H) (J : Finset I) (n : ℕ) :=
  supp (fun x ↦ grade x = n ∧ pinned a J x)

/-- Weight one for cells of degree `n` with no edges, zero otherwise. -/
def weight (n : ℕ) (x : I → Cell H) : ℤ := by
  classical
  exact if grade x = n ∧ ∀ i, deg (x i) ≠ 1 then 1 else 0

/-- Sum the coefficients on all cells with no edges in a fixed degree. -/
def count (n : ℕ) : Vec (I → Cell H) →ₗ[ℤ] ℤ := lin (weight n)

/-- On one basis vector the count is its weight. -/
@[simp] theorem count_η (n : ℕ) (x : I → Cell H) : count n (η x) = weight n x :=
  lin_η _ _

/-- The prescribed vertex tuple belongs to the subproduct in degree zero. -/
theorem vertex_mem (a : I → H) (J : Finset I) :
    η (vertex ∘ a) ∈ part a J 0 :=
  η_mem ⟨by simp [grade, deg], fun _ _ ↦ rfl⟩

/-- A vertex tuple has augmentation one. -/
theorem count_vertex (a : I → H) : count 0 (η (vertex ∘ a)) = 1 := by
  simp [weight, grade, deg]

private theorem empty_eq (a : I → H) {z : Vec (I → Cell H)} {n : ℕ}
    (hz : z ∈ part a ∅ n) : z = count 0 z • η (vertex ∘ a) := by
  refine supp_induction (Q := fun z ↦ z = count 0 z • η (vertex ∘ a)) hz ?_ ?_ ?_ ?_
  · simp
  · intro v w hv hw
    rw [map_add, add_smul, ← hv, ← hw]
  · intro r v hv
    rw [map_smul, smul_assoc, ← hv]
  · intro x hx
    rw [show x = vertex ∘ a from funext fun i ↦ hx.2 i (by simp), count_vertex, one_smul]

/-- Positive-degree chains have zero augmentation. -/
theorem count_zero {a : I → H} {J : Finset I} {n : ℕ} {z : Vec (I → Cell H)}
    (hz : z ∈ part a J (n + 1)) : count 0 z = 0 := by
  refine supp_induction (Q := fun z ↦ count 0 z = 0) hz (map_zero _) ?_ ?_ ?_
  · intro _ _ hv hw; rw [map_add, hv, hw, zero_add]
  · intro _ _ hv; rw [map_smul, hv, smul_zero]
  intro x hx
  simp [weight, hx.1]

variable [LinearOrder I]

/-- The product of faces on `J`, with the prescribed vertices elsewhere. -/
def summit (a : I → H) (J : Finset I) (i : I) : Cell H :=
  if i ∈ J then face else vertex (a i)

omit [LinearOrder I] in
/-- Only unpinned factors contribute to the degree. -/
theorem grade_of_pinned {a : I → H} {J : Finset I} {x : I → Cell H}
    (hx : pinned a J x) : grade x = ∑ i ∈ J, deg (x i) := by
  symm
  exact Finset.sum_subset (Finset.subset_univ J) fun i _ hi ↦ by rw [hx i hi]; rfl

/-- The degree of the top cell is twice the number of unpinned factors. -/
theorem grade_summit (a : I → H) (J : Finset I) : grade (summit a J) = J.card * 2 := by
  rw [grade_of_pinned (a := a) (J := J) (fun i hi ↦ by simp [summit, hi])]
  calc
    _ = ∑ _i ∈ J, 2 := Finset.sum_congr rfl fun i hi ↦ by rw [summit, ite_eq_left hi]; rfl
    _ = _ := by simp

/-- The subproduct has just one top-dimensional cell. -/
theorem top_eq {a : I → H} {J : Finset I} {x : I → Cell H}
    (hx : pinned a J x) (h : grade x = J.card * 2) : x = summit a J := by
  funext i
  by_cases hi : i ∈ J
  · have hu : deg (x i) = 2 := by
      by_contra hn
      have hl := Finset.sum_lt_sum (s := J) (f := fun j ↦ deg (x j)) (g := fun _ ↦ 2)
        (fun j _ ↦ deg_le _) ⟨i, hi, lt_of_le_of_ne (deg_le _) hn⟩
      rw [← grade_of_pinned hx, h] at hl
      simp at hl
    rw [summit, ite_eq_left hi]
    cases he : x i <;> simp [he, deg] at hu ⊢
  simp [summit, hi, hx i hi]

/-- The count determines every top-dimensional chain in the subproduct. -/
theorem top_chain {a : I → H} {J : Finset I} {z : Vec (I → Cell H)}
    (hz : z ∈ part a J (J.card * 2)) :
    z = count (J.card * 2) z • η (summit a J) := by
  refine supp_induction (Q := fun z ↦ z = count (J.card * 2) z • η (summit a J))
    hz ?_ ?_ ?_ ?_
  · simp
  · intro v w hv hw; rw [map_add, add_smul, ← hv, ← hw]
  · intro r v hv; rw [map_smul, smul_assoc, ← hv]
  · intro x hx
    have hs : ∀ i, deg (summit a J i) ≠ 1 := by
      intro i; unfold summit; split <;> simp [deg]
    rw [top_eq hx.2 hx.1, count_η, weight, ite_eq_left ⟨grade_summit _ _, hs⟩, one_smul]

/-- Degree change on replacing one cell in a tuple. -/
theorem grade_update (x : I → Cell H) (i : I) (b : Cell H) :
    grade (update x i b) + deg (x i) = grade x + deg b := by
  unfold grade
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i),
    ← Finset.sum_erase_add _ (fun j ↦ deg (x j)) (Finset.mem_univ i), update_self]
  have he : ∑ j ∈ Finset.univ.erase i, deg (update x i b j) =
      ∑ j ∈ Finset.univ.erase i, deg (x j) :=
    Finset.sum_congr rfl fun j hj ↦ by rw [update_of_ne (Finset.mem_erase.mp hj).1]
  rw [he, add_right_comm]

omit [Fintype I] in
private theorem update_pinned {a : I → H} {J : Finset I} {x : I → Cell H}
    (hx : pinned a J x) {i : I} (hi : i ∈ J) (b : Cell H) :
    pinned a J (update x i b) := by
  intro j hj
  rw [update_of_ne (show j ≠ i from fun e ↦ hj (e.symm ▸ hi)), hx j hj]

variable [CommGroup H] [Fintype H]

private theorem count_put_bd (g : H) (x : I → Cell H) (i : I) (n : ℕ) (b : Cell H) :
    count n (put x i (bd g (η b))) = 0 := by
  cases b with
  | vertex b => simp [bd]
  | edge b =>
    have hd (a : H) (j : I) :
        deg (update x i (vertex a) j) = deg (update x i (vertex b) j) := by
      by_cases he : j = i <;> simp [he, deg]
    rw [bd, lin_η, map_sub, map_sub, put_η, put_η, count_η, count_η]
    simp only [weight, grade, hd (g * b)]
    exact sub_self _
  | face =>
    rw [bd, lin_η, map_sum, map_sum]
    refine Finset.sum_eq_zero fun b _ ↦ ?_
    rw [put_η, count_η, weight, ite_eq_right]
    exact fun h ↦ h.2 i (by simp [deg])

/-- Every boundary has zero count in every degree. -/
theorem count_boundary (g : H) (n : ℕ) (z : Vec (I → Cell H)) :
    count n (boundary g z) = 0 := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hv hw => simp only [map_add, hv, hw, zero_add]
  | smul _ _ hv => simp only [map_smul, hv, smul_zero]
  | single x =>
    simp only [boundary, LinearMap.sum_apply, map_sum, op_η, map_smul,
      count_put_bd, smul_zero, Finset.sum_const_zero]

variable {a : I → H} {J : Finset I} {n : ℕ} {z : Vec (I → Cell H)}

/-- The boundary preserves the subproduct and lowers degree by one. -/
theorem boundary_mem (g : H) (hz : z ∈ part a J (n + 1)) :
    boundary g z ∈ part a J n := by
  refine map_supp _ hz fun x hx ↦ ?_
  obtain ⟨hdeg, hx⟩ := hx
  rw [boundary, LinearMap.sum_apply]
  refine Submodule.sum_mem _ fun i _ ↦ ?_
  rw [op_η]
  by_cases hi : i ∈ J
  · refine Submodule.smul_mem _ _ (map_supp (put x i) (bd_deg g _) ?_)
    intro b hb
    rw [put_η]
    exact η_mem ⟨by have := grade_update x i b; omega, update_pinned hx hi b⟩
  simp [hx i hi, bd]

/-- The boundary vanishes in degree zero. -/
theorem boundary_zero (g : H) (hz : z ∈ part a J 0) : boundary g z = 0 := by
  refine supp_induction (Q := fun z ↦ boundary g z = 0) hz (map_zero _) ?_ ?_ ?_
  · intro _ _ hv hw; rw [map_add, hv, hw, zero_add]
  · intro _ _ hv; rw [map_smul, hv, smul_zero]
  intro x hx
  rw [boundary, LinearMap.sum_apply]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  have hi : deg (x i) = 0 :=
    Nat.eq_zero_of_le_zero ((Finset.single_le_sum (f := fun j ↦ deg (x j))
      (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ i)).trans_eq hx.1)
  rw [op_η]
  cases he : x i <;> simp [he, deg, bd] at hi ⊢

private theorem hom_mem (g : H) (i : I) (hz : z ∈ part a J n) :
    op i (hom g (a i)) z ∈ part a J (n + 1) := by
  refine map_supp _ hz fun x hx ↦ ?_
  obtain ⟨hdeg, hx⟩ := hx
  rw [op_η]
  by_cases hi : i ∈ J
  · refine Submodule.smul_mem _ _ (map_supp (put x i) (hom_deg g _ _) ?_)
    intro b hb
    rw [put_η]
    exact η_mem ⟨by have := grade_update x i b; omega, update_pinned hx hi b⟩
  simp [hx i hi, hom_vertex]

omit [CommGroup H] [Fintype H] in
private theorem collapse_mem (i : I) (hz : z ∈ part a (insert i J) n) :
    collapse i (a i) z ∈ part a J n := by
  refine map_supp _ hz fun x hx ↦ ?_
  obtain ⟨hdeg, hx⟩ := hx
  rw [collapse, lin_η, reset, lin_η]
  cases he : x i with
  | vertex b =>
    rw [put_η]
    refine η_mem ⟨?_, ?_⟩
    · have h := grade_update x i (vertex (a i))
      simpa [he, deg, hdeg] using h
    intro j hj
    by_cases hji : j = i
    · subst j; simp
    rw [update_of_ne hji, hx j (by simp [hji, hj])]
  | _ => simp

/-- Fill a cycle with augmentation zero without changing the prescribed
vertices outside the allowed coordinates. -/
theorem fill_cycle {g : H} (hg : ∀ t : H, t ∈ Submonoid.powers g)
    (hz : z ∈ part a J n) (hc : boundary g z = 0) (ha : count 0 z = 0) :
    ∃ w ∈ part a J (n + 1), boundary g w = z := by
  induction J using Finset.induction_on generalizing z with
  | empty =>
    have he := empty_eq a hz
    rw [ha, zero_smul] at he
    exact ⟨0, Submodule.zero_mem _, (map_zero _).trans he.symm⟩
  | @insert i J hi ih =>
    let v := op i (hom g (a i)) z
    have he : boundary g v = z - collapse i (a i) z := by
      simpa only [hc, map_zero, add_zero] using contraction hg (a i) i z
    have hcol : collapse i (a i) z = z - boundary g v := by rw [he, sub_sub_cancel]
    obtain ⟨w, hw, hbw⟩ := ih (collapse_mem i hz)
      (by rw [hcol, map_sub, hc, boundary_boundary, sub_zero])
      (by rw [hcol, map_sub, ha, count_boundary, sub_zero])
    refine ⟨v + w, Submodule.add_mem _ (hom_mem g i hz) ?_,
      by rw [map_add, he, hbw, sub_add_cancel]⟩
    refine Finsupp.supported_mono (R := ℤ) ?_ hw
    intro x hx
    exact ⟨hx.1, fun j hj ↦ hx.2 j fun hm ↦ hj (Finset.mem_insert_of_mem hm)⟩

end TopologyByExample.CWComplexes.CyclicChains.Disk
