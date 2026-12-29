/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.ZMod.Basic

/-!
# Parity along paths in the binary tree

Regard each generator of a Boolean group as a branch of the full binary tree.
Record at each node the parity of the support going through that node. Along any
one branch all sufficiently late splits give no new information.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchParity

open TopologicalSpace

/-- The set of branches. -/
abbrev C := ℕ → Bool

/-- The vectors of finite support. -/
abbrev V := C →₀ ZMod 2

/-- The group written multiplicatively, for use with the narrowness property. -/
def G := Multiplicative V

instance : CommGroup G := inferInstanceAs (CommGroup (Multiplicative V))

/-- Underlying vector. -/
def vec (x : G) : V := Multiplicative.toAdd x

theorem ext {x y : G} (h : ∀ i, vec x i = vec y i) : x = y :=
  Multiplicative.toAdd.injective (Finsupp.ext h)

theorem vec_mul (x y : G) : vec (x * y) = vec x + vec y := rfl

theorem vec_inv (x : G) : vec x⁻¹ = -vec x := rfl

/-- A node on a branch. -/
def node (n : ℕ) (i : C) (j : Fin n) : Bool := i j

theorem truncate {m n : ℕ} (h : m ≤ n) {i j : C} (he : node n i = node n j) :
    node m i = node m j :=
  funext fun a ↦ congrFun he ⟨a, a.isLt.trans_le h⟩

theorem separate (S : Finset C) : ∃ n, InjOn (node n) S := by
  have hall : ∀ᶠ n in atTop, ∀ i ∈ (S : Set C),
      ∀ j ∈ (S : Set C), node n i = node n j → i = j := by
    refine (eventually_all_finite S.finite_toSet).mpr fun i _ ↦
      (eventually_all_finite S.finite_toSet).mpr fun j _ ↦ ?_
    by_cases h : i = j
    · exact Eventually.of_forall fun _ _ ↦ h
    obtain ⟨m, hm⟩ := Function.ne_iff.mp h
    exact (eventually_gt_atTop m).mono fun n hn e ↦ (hm (congrFun e ⟨m, hn⟩)).elim
  obtain ⟨n, hn⟩ := hall.exists
  exact ⟨n, fun i hi j hj ↦ hn i hi j hj⟩

/-- Parities of all cells at a fixed level. -/
def level (n : ℕ) : V →+ ((Fin n → Bool) →₀ ZMod 2) :=
  Finsupp.mapDomain.addMonoidHom (node n)

/-- The parity at a given node. -/
def bit (n : ℕ) (v : V) (i : C) := level n v (node n i)

theorem source {n : ℕ} {v : V} {i : C} (h : bit n v i ≠ 0) :
    ∃ j ∈ v.support, node n j = node n i :=
  by_contra fun hn ↦ h (Finsupp.mapDomain_of_notMem_image_support hn)

theorem single_branch {v : V} {i j : C} {n m : ℕ} (hm : n ≤ m)
    (hi : ∀ a ∈ v.support, node n a = node n i → a = i)
    (hj : node n j = node n i) :
    bit m v j = Finsupp.single (node m i) (v i) (node m j) := by
  change Finsupp.mapDomain _ _ _ = _
  rw [Finsupp.mapDomain_apply, Finsupp.sum_eq_single i]
  · intro a ha h
    exact Finsupp.single_eq_of_ne' fun e ↦ h (hi a (Finsupp.mem_support_iff.mpr ha)
        ((truncate hm e).trans hj))
  · intro _
    rw [Finsupp.single_zero, Finsupp.coe_zero, Pi.zero_apply]

theorem read {v : V} {i : C} {n : ℕ}
    (hi : ∀ a ∈ v.support, node n a = node n i → a = i) :
    bit n v i = v i := by
  rw [single_branch le_rfl hi rfl, Finsupp.single_eq_same]

/-- Agreement on a branch and on its two child cells at every split. -/
def Agree (i : C) (x y : G) : Prop :=
  vec x i = vec y i ∧ ∀ n j, node n j = node n i →
    bit (n + 1) (vec x) j = bit (n + 1) (vec y) j

theorem Agree.refl (i : C) (x : G) : Agree i x x := ⟨rfl, fun _ _ _ ↦ rfl⟩

theorem Agree.symm {i : C} {x y : G} (h : Agree i x y) : Agree i y x :=
  ⟨h.1.symm, fun n j hj ↦ (h.2 n j hj).symm⟩

theorem Agree.trans {i : C} {x y z : G} (h : Agree i x y) (h' : Agree i y z) :
    Agree i x z :=
  ⟨h.1.trans h'.1, fun n j hj ↦ (h.2 n j hj).trans (h'.2 n j hj)⟩

theorem Agree.mul {i : C} {x y z w : G} (h : Agree i x y) (h' : Agree i z w) :
    Agree i (x * z) (y * w) := by
  constructor
  · rw [vec_mul, vec_mul, Finsupp.add_apply, Finsupp.add_apply, h.1, h'.1]
  · intro n j hj
    simp only [bit, vec_mul, map_add, Finsupp.add_apply]
    exact congrArg₂ (· + ·) (h.2 n j hj) (h'.2 n j hj)

theorem Agree.inv {i : C} {x y : G} (h : Agree i x y) : Agree i x⁻¹ y⁻¹ := by
  constructor
  · rw [vec_inv, vec_inv, Finsupp.neg_apply, Finsupp.neg_apply, h.1]
  · intro n j hj
    simp only [bit, vec_inv, map_neg, Finsupp.neg_apply]
    exact congrArg Neg.neg (h.2 n j hj)

end TopologyByExample.OpenProblems.Resolved.BranchParity
