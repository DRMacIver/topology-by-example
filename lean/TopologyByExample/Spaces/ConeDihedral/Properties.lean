/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.ConeDihedral.Properties`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ConeDihedral.Group
section _Consolidated_001

/-!
# The group `ℤ × D∞` and its gadget

The underlying set of the cone-dihedral space is the group `Pt = ℤ × D∞`, where `D∞` is the
infinite dihedral group `DihedralGroup 0`. The central element `t = (1, 1)` generates the first
factor.

The *gadget* is a decreasing sequence of sets `A k ∋ 1` with `⋂ k, A k = {1}`, made of five
*colours* `a = (0, r 1)`, `a⁻¹`, `s = (0, sr 0)`, `t`, `t⁻¹` (one in each of the blocks `B 0`, …,
`B 4`) and infinitely many *fillers* `(0, r (4 ^ (p + 1)))` in every block `B j`;
`A k = {1} ∪ ⋃ j ≥ k, B j`. We prove the combinatorial properties of the gadget used later:
fibres of the projection to `D∞` are finite, and singletons off the identity; the gadget meets each
of its translates by a nonidentity element of `D∞` in finitely many points; blocks are infinite and
disjoint; and the colours are recognised by their blocks together with the blocks of their
inverses.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.ConeDihedral

/-! ### The infinite dihedral group with integer indices -/

/-- The rotation `r i` of `D∞`, indexed by an integer. -/
def rr (i : ℤ) : DihedralGroup 0 := DihedralGroup.r i

/-- The reflection `sr i` of `D∞`, indexed by an integer. -/
def ss (i : ℤ) : DihedralGroup 0 := DihedralGroup.sr i

@[simp] theorem rr_mul_rr (i j : ℤ) : rr i * rr j = rr (i + j) := DihedralGroup.r_mul_r _ _

@[simp] theorem rr_mul_ss (i j : ℤ) : rr i * ss j = ss (j - i) := DihedralGroup.r_mul_sr _ _

@[simp] theorem ss_mul_rr (i j : ℤ) : ss i * rr j = ss (i + j) := DihedralGroup.sr_mul_r _ _

@[simp] theorem ss_mul_ss (i j : ℤ) : ss i * ss j = rr (j - i) := DihedralGroup.sr_mul_sr _ _

theorem one_eq_rr : (1 : DihedralGroup 0) = rr 0 := DihedralGroup.one_def

@[simp] theorem rr_inv (i : ℤ) : (rr i)⁻¹ = rr (-i) := DihedralGroup.inv_r _

@[simp] theorem ss_inv (i : ℤ) : (ss i)⁻¹ = ss i := DihedralGroup.inv_sr _

@[simp] theorem rr_inj {i j : ℤ} : rr i = rr j ↔ i = j :=
  ⟨fun h ↦ DihedralGroup.r.inj h, by rintro rfl; rfl⟩

@[simp] theorem ss_inj {i j : ℤ} : ss i = ss j ↔ i = j :=
  ⟨fun h ↦ DihedralGroup.sr.inj h, by rintro rfl; rfl⟩

@[simp] theorem rr_ne_ss (i j : ℤ) : rr i ≠ ss j := by rintro ⟨⟩

@[simp] theorem ss_ne_rr (i j : ℤ) : ss i ≠ rr j := by rintro ⟨⟩

/-- Every element of `D∞` is a rotation or a reflection. -/
theorem dihedral_cases (d : DihedralGroup 0) : (∃ i, d = rr i) ∨ ∃ i, d = ss i := by
  cases d with
  | r i => exact Or.inl ⟨i, rfl⟩
  | sr i => exact Or.inr ⟨i, rfl⟩

/-! ### The group `Pt = ℤ × D∞` -/

/-- The points of the space: pairs of an integer and an element of `D∞`. -/
@[ext]
structure Pt where
  /-- The integer coordinate. -/
  z : ℤ
  /-- The dihedral coordinate. -/
  d : DihedralGroup 0

namespace Pt

instance : Mul Pt := ⟨fun x y ↦ ⟨x.z + y.z, x.d * y.d⟩⟩

instance : One Pt := ⟨⟨0, 1⟩⟩

instance : Inv Pt := ⟨fun x ↦ ⟨-x.z, x.d⁻¹⟩⟩

@[simp] theorem mul_z (x y : Pt) : (x * y).z = x.z + y.z := rfl

@[simp] theorem mul_d (x y : Pt) : (x * y).d = x.d * y.d := rfl

@[simp] theorem one_z : (1 : Pt).z = 0 := rfl

@[simp] theorem one_d : (1 : Pt).d = 1 := rfl

@[simp] theorem inv_z (x : Pt) : x⁻¹.z = -x.z := rfl

@[simp] theorem inv_d (x : Pt) : x⁻¹.d = x.d⁻¹ := rfl

instance : Group Pt where
  mul_assoc x y w := by ext <;> simp [add_assoc, mul_assoc]
  one_mul x := by ext <;> simp
  mul_one x := by ext <;> simp
  inv_mul_cancel x := by ext <;> simp

instance : Countable Pt := by
  have : Countable (ZMod 0) := inferInstanceAs (Countable ℤ)
  have : Countable (DihedralGroup 0) := DihedralGroup.equivSum.injective.countable
  exact (Function.Injective.countable (f := fun x : Pt ↦ (x.z, x.d)) fun x y h ↦ by
    simp only [Prod.mk.injEq] at h
    exact Pt.ext h.1 h.2)

end Pt

/-! ### Colours, fillers and the gadget -/

/-- The colour `a = (0, r 1)`. -/
def ca : Pt := ⟨0, rr 1⟩

/-- The colour `a⁻¹ = (0, r (-1))`. -/
def caInv : Pt := ⟨0, rr (-1)⟩

/-- The colour `s = (0, sr 0)`, an involution. -/
def cs : Pt := ⟨0, ss 0⟩

/-- The central colour `t = (1, 1)`. -/
def ct : Pt := ⟨1, rr 0⟩

/-- The colour `t⁻¹ = (-1, 1)`. -/
def ctInv : Pt := ⟨-1, rr 0⟩

/-- The fillers `(0, r (4 ^ (p + 1)))`. -/
def filler (p : ℕ) : Pt := ⟨0, rr ((4 : ℤ) ^ (p + 1))⟩

theorem one_eq_mk : (1 : Pt) = ⟨0, rr 0⟩ := rfl

theorem ca_inv : ca⁻¹ = caInv := by ext <;> simp [ca, caInv]

theorem caInv_inv : caInv⁻¹ = ca := by ext <;> simp [ca, caInv]

theorem cs_inv : cs⁻¹ = cs := by ext <;> simp [cs]

theorem ct_inv : ct⁻¹ = ctInv := by ext <;> simp [ct, ctInv]

theorem ctInv_inv : ctInv⁻¹ = ct := by ext <;> simp [ct, ctInv]

/-- The colour of block `j`, if any. -/
def colour : ℕ → Set Pt
  | 0 => {ca}
  | 1 => {caInv}
  | 2 => {cs}
  | 3 => {ct}
  | 4 => {ctInv}
  | _ => ∅

/-- The block `B j`: its colour (if `j < 5`) and the fillers of level `j`. -/
def B (j : ℕ) : Set Pt := colour j ∪ range fun i ↦ filler (Nat.pair j i)

/-- The gadget `A k = {1} ∪ ⋃ j ≥ k, B j`. -/
def A (k : ℕ) : Set Pt := {x | x = 1 ∨ ∃ j, k ≤ j ∧ x ∈ B j}

/-! ### Arithmetic of the fillers -/

theorem four_pow_pos (p : ℕ) : (0 : ℤ) < 4 ^ (p + 1) := by positivity

theorem four_le_four_pow (p : ℕ) : (4 : ℤ) ≤ 4 ^ (p + 1) := by
  calc (4 : ℤ) = 4 ^ 1 := by norm_num
    _ ≤ 4 ^ (p + 1) := pow_le_pow_right₀ (by norm_num) (by omega)

theorem four_pow_inj {p q : ℕ} : (4 : ℤ) ^ (p + 1) = 4 ^ (q + 1) ↔ p = q := by
  refine ⟨fun h ↦ ?_, by rintro rfl; rfl⟩
  have := pow_right_injective₀ (M₀ := ℤ) (by norm_num : (0 : ℤ) < 4) (by norm_num) h
  omega

theorem filler_injective : Function.Injective filler := by
  intro p q h
  have h' := congrArg Pt.d h
  simp only [filler, rr_inj] at h'
  exact four_pow_inj.1 h'

/-- Distinct fillers have far-apart indices. -/
theorem lt_natAbs_four_pow_sub {p q : ℕ} (h : p ≠ q) :
    p < ((4 : ℤ) ^ (p + 1) - 4 ^ (q + 1)).natAbs := by
  have hp : (p : ℤ) < 4 ^ p := by exact_mod_cast Nat.lt_pow_self (by norm_num : 1 < 4)
  rcases lt_or_gt_of_ne h with hpq | hpq
  · have h1 : (4 : ℤ) ^ (p + 2) ≤ 4 ^ (q + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
    have h2 : (4 : ℤ) ^ (p + 2) = 4 * 4 ^ (p + 1) := by ring
    have h3 : (4 : ℤ) ^ (p + 1) = 4 * 4 ^ p := by ring
    omega
  · have h1 : (4 : ℤ) ^ (q + 1) ≤ 4 ^ p := pow_le_pow_right₀ (by norm_num) (by omega)
    have h3 : (4 : ℤ) ^ (p + 1) = 4 * 4 ^ p := by ring
    omega

/-! ### Membership -/

theorem mem_B {j : ℕ} {x : Pt} :
    x ∈ B j ↔ (j = 0 ∧ x = ca) ∨ (j = 1 ∧ x = caInv) ∨ (j = 2 ∧ x = cs) ∨ (j = 3 ∧ x = ct) ∨
      (j = 4 ∧ x = ctInv) ∨ ∃ i, x = filler (Nat.pair j i) := by
  unfold B
  rcases j with _ | _ | _ | _ | _ | j <;>
    simp [colour, eq_comm]

theorem mem_A {k : ℕ} {x : Pt} : x ∈ A k ↔ x = 1 ∨ ∃ j, k ≤ j ∧ x ∈ B j := Iff.rfl

theorem one_mem_A (k : ℕ) : (1 : Pt) ∈ A k := Or.inl rfl

theorem A_antitone : Antitone A := by
  intro k l hkl x hx
  rcases hx with hx | ⟨j, hj, hx⟩
  · exact Or.inl hx
  · exact Or.inr ⟨j, hkl.trans hj, hx⟩

/-- The seven kinds of points of the gadget. -/
theorem mem_A_zero {x : Pt} :
    x ∈ A 0 ↔ x = 1 ∨ x = ca ∨ x = caInv ∨ x = cs ∨ x = ct ∨ x = ctInv ∨ ∃ p, x = filler p := by
  constructor
  · rintro (rfl | ⟨j, -, hx⟩)
    · exact Or.inl rfl
    · rcases mem_B.1 hx with ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨i, rfl⟩
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨_, rfl⟩)))))
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl | ⟨p, rfl⟩)
    · exact one_mem_A 0
    · exact Or.inr ⟨0, le_rfl, mem_B.2 (Or.inl ⟨rfl, rfl⟩)⟩
    · exact Or.inr ⟨1, by omega, mem_B.2 (Or.inr (Or.inl ⟨rfl, rfl⟩))⟩
    · exact Or.inr ⟨2, by omega, mem_B.2 (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))⟩
    · exact Or.inr ⟨3, by omega, mem_B.2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))))⟩
    · exact Or.inr ⟨4, by omega, mem_B.2 (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))))⟩
    · refine Or.inr ⟨(Nat.unpair p).1, by omega, mem_B.2 (Or.inr (Or.inr (Or.inr (Or.inr
        (Or.inr ⟨(Nat.unpair p).2, by rw [Nat.pair_unpair]⟩)))))⟩

/-- The table of coordinates of the seven kinds of points, for `simp`. -/
theorem coords :
    (1 : Pt) = ⟨0, rr 0⟩ ∧ ca = ⟨0, rr 1⟩ ∧ caInv = ⟨0, rr (-1)⟩ ∧ cs = ⟨0, ss 0⟩ ∧
      ct = ⟨1, rr 0⟩ ∧ ctInv = ⟨-1, rr 0⟩ ∧ ∀ p, filler p = ⟨0, rr ((4 : ℤ) ^ (p + 1))⟩ :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, fun _ ↦ rfl⟩

theorem filler_ne_one (p : ℕ) : filler p ≠ 1 := by
  have := four_pow_pos p
  simp only [filler, one_eq_mk, ne_eq, Pt.mk.injEq, rr_inj, Nat.add_eq_zero_iff, one_ne_zero,
      and_false, not_false_eq_true, pow_eq_zero_iff, OfNat.ofNat_ne_zero]

/-- Blocks are disjoint. -/
theorem eq_of_mem_B {j j' : ℕ} {x : Pt} (h : x ∈ B j) (h' : x ∈ B j') : j = j' := by
  have hf (p : ℕ) : filler p ≠ ca ∧ filler p ≠ caInv ∧ filler p ≠ cs ∧ filler p ≠ ct ∧
      filler p ≠ ctInv := by
    have := four_le_four_pow p
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [filler, ca, caInv, cs, ct, ctInv] <;> omega
  rcases mem_B.1 h with
      ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨i, rfl⟩ <;>
    rcases mem_B.1 h' with ⟨rfl, h2⟩ | ⟨rfl, h2⟩ | ⟨rfl, h2⟩ | ⟨rfl, h2⟩ | ⟨rfl, h2⟩ | ⟨i', h2⟩ <;>
    first
    | rfl
    | (exfalso; exact (hf _).1 h2.symm)
    | (exfalso; exact (hf _).2.1 h2.symm)
    | (exfalso; exact (hf _).2.2.1 h2.symm)
    | (exfalso; exact (hf _).2.2.2.1 h2.symm)
    | (exfalso; exact (hf _).2.2.2.2 h2.symm)
    | (exfalso; exact (hf _).1 h2)
    | (exfalso; exact (hf _).2.1 h2)
    | (exfalso; exact (hf _).2.2.1 h2)
    | (exfalso; exact (hf _).2.2.2.1 h2)
    | (exfalso; exact (hf _).2.2.2.2 h2)
    | (have := Nat.pair_eq_pair.1 (filler_injective h2); omega)
    | (exfalso; exact absurd h2 (by simp [ca, caInv, cs, ct, ctInv]))

theorem ne_one_of_mem_B {j : ℕ} {x : Pt} (h : x ∈ B j) : x ≠ 1 := by
  rcases mem_B.1 h with ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨i, rfl⟩
  all_goals first | exact filler_ne_one _ | simp [ca, caInv, cs, ct, ctInv, one_eq_mk]

/-- A point of the block `B j` lies in `A k` exactly when `k ≤ j`. -/
theorem mem_A_of_mem_B {j k : ℕ} {x : Pt} (h : x ∈ B j) : x ∈ A k ↔ k ≤ j := by
  refine ⟨fun hx ↦ ?_, fun hk ↦ Or.inr ⟨j, hk, h⟩⟩
  rcases hx with rfl | ⟨j', hj', hx⟩
  · exact absurd rfl (ne_one_of_mem_B h)
  · rw [eq_of_mem_B h hx]
    exact hj'

theorem mem_A_diff {m : ℕ} {x : Pt} : x ∈ A m \ A (m + 1) ↔ x ∈ B m := by
  refine ⟨fun ⟨hx, hx'⟩ ↦ ?_, fun h ↦ ⟨(mem_A_of_mem_B h).2 le_rfl,
    fun h' ↦ by have := (mem_A_of_mem_B h).1 h'; omega⟩⟩
  rcases hx with rfl | ⟨j, hj, hxj⟩
  · exact absurd (one_mem_A _) hx'
  · have : ¬ m + 1 ≤ j := fun h ↦ hx' ((mem_A_of_mem_B hxj).2 h)
    rwa [show j = m by omega] at hxj

theorem iInter_A {x : Pt} (h : ∀ k, x ∈ A k) : x = 1 := by
  rcases h 0 with hx | ⟨j, -, hxj⟩
  · exact hx
  · have := (mem_A_of_mem_B hxj).1 (h (j + 1))
    omega

theorem infinite_B (m : ℕ) : (B m).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun i ↦ filler (Nat.pair m i)) ?_ ?_
  · intro i i' h
    exact (Nat.pair_eq_pair.1 (filler_injective h)).2
  · intro i
    exact Or.inr ⟨i, rfl⟩

/-- Each block has infinitely many points off the coset of the identity. -/
theorem infinite_B_d_ne_one (m : ℕ) : {x ∈ B m | x.d ≠ 1}.Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun i ↦ filler (Nat.pair m i)) ?_ ?_
  · intro i i' h
    exact (Nat.pair_eq_pair.1 (filler_injective h)).2
  · intro i
    refine ⟨Or.inr ⟨i, rfl⟩, ?_⟩
    have := four_pow_pos (Nat.pair m i)
    simp only [filler, one_eq_rr, ne_eq, rr_inj, Nat.add_eq_zero_iff, one_ne_zero, and_false,
        not_false_eq_true, pow_eq_zero_iff, OfNat.ofNat_ne_zero]

/-! ### Fibres of the projection to `D∞` -/

/-- Points of the gadget off the identity coset have integer coordinate zero. -/
theorem z_eq_zero {x : Pt} (hx : x ∈ A 0) (hd : x.d ≠ 1) : x.z = 0 := by
  rcases mem_A_zero.1 hx with rfl | rfl | rfl | rfl | rfl | rfl | ⟨p, rfl⟩
  · rfl
  · rfl
  · rfl
  · rfl
  · exact absurd rfl hd
  · exact absurd rfl hd
  · rfl

/-- Off the identity coset, the projection of the gadget to `D∞` is injective. -/
theorem eq_of_d_eq {x y : Pt} (hx : x ∈ A 0) (hy : y ∈ A 0) (h : x.d = y.d) (hd : x.d ≠ 1) :
    x = y :=
  Pt.ext ((z_eq_zero hx hd).trans (z_eq_zero hy (h ▸ hd)).symm) h

/-- The gadget meets the identity coset in `{1, t, t⁻¹}`. -/
theorem fibre_one_subset : {x ∈ A 0 | x.d = 1} ⊆ {1, ct, ctInv} := by
  rintro x ⟨hx, hd⟩
  rcases mem_A_zero.1 hx with rfl | rfl | rfl | rfl | rfl | rfl | ⟨p, rfl⟩
  · exact Or.inl rfl
  · simp only [ca, one_eq_rr, rr_inj, one_ne_zero] at hd
  · simp only [caInv, Int.reduceNeg, one_eq_rr, rr_inj, neg_eq_zero, one_ne_zero] at hd
  · simp only [cs, one_eq_rr, ss_ne_rr] at hd
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)
  · have := four_pow_pos p
    simp only [filler, one_eq_rr, rr_inj, ne_eq, Nat.add_eq_zero_iff, one_ne_zero, and_false,
        not_false_eq_true, pow_eq_zero_iff, OfNat.ofNat_ne_zero] at hd

/-- Fibres of the projection of the gadget to `D∞` are finite. -/
theorem finite_fibre (y : DihedralGroup 0) : {x ∈ A 0 | x.d = y}.Finite := by
  by_cases hy : y = 1
  · subst hy
    exact (Set.toFinite _).subset fibre_one_subset
  · refine Set.Subsingleton.finite fun x hx x' hx' ↦ ?_
    exact eq_of_d_eq hx.1 hx'.1 (hx.2.trans hx'.2.symm) (hx.2 ▸ hy)

/-- The dihedral coordinates of the points of the gadget. -/
theorem d_mem_of_mem_A {x : Pt} (hx : x ∈ A 0) :
    x.d ∈ ({rr 0, rr 1, rr (-1), ss 0} : Set (DihedralGroup 0)) ∨
      ∃ p : ℕ, x.d = rr ((4 : ℤ) ^ (p + 1)) := by
  rcases mem_A_zero.1 hx with rfl | rfl | rfl | rfl | rfl | rfl | ⟨p, rfl⟩
  · exact Or.inl (Or.inl one_eq_rr)
  · exact Or.inl (Or.inr (Or.inl rfl))
  · exact Or.inl (Or.inr (Or.inr (Or.inl rfl)))
  · exact Or.inl (Or.inr (Or.inr (Or.inr rfl)))
  · exact Or.inl (Or.inl rfl)
  · exact Or.inl (Or.inl rfl)
  · exact Or.inr ⟨p, rfl⟩

/-- The absolute value of the index of a rotation of `D∞` (zero on reflections). -/
def rotIndex : DihedralGroup 0 → ℕ
  | .r i => (show ℤ from i).natAbs
  | .sr _ => 0

/-- The gadget meets its translate by a nonidentity element `δ` of `D∞` in finitely many points:
only finitely many points `x` of the gadget have `x.d = δ * x'.d` for some `x'` in the gadget. -/
theorem finite_shift {δ : DihedralGroup 0} (hδ : δ ≠ 1) :
    {x ∈ A 0 | ∃ x' ∈ A 0, x.d = δ * x'.d}.Finite := by
  let D0 : Set (DihedralGroup 0) := {rr 0, rr 1, rr (-1), ss 0}
  have hD0 : D0.Finite := Set.toFinite _
  -- the possible values of `x.d`
  let V : Set (DihedralGroup 0) := D0 ∪ (δ * ·) '' D0 ∪
    (fun p : ℕ ↦ rr ((4 : ℤ) ^ (p + 1))) '' Iio (rotIndex δ)
  have hV : V.Finite := ((hD0.union (hD0.image _)).union ((Set.finite_Iio _).image _))
  refine (hV.biUnion fun y _ ↦ finite_fibre y).subset ?_
  rintro x ⟨hx, x', hx', hxd⟩
  refine mem_iUnion₂.2 ⟨x.d, ?_, hx, rfl⟩
  rcases d_mem_of_mem_A hx with h | ⟨p, hp⟩
  · exact Or.inl (Or.inl h)
  rcases d_mem_of_mem_A hx' with h' | ⟨q, hq⟩
  · exact Or.inl (Or.inr ⟨x'.d, h', hxd.symm⟩)
  refine Or.inr ⟨p, ?_, hp.symm⟩
  rw [hp, hq] at hxd
  rcases dihedral_cases δ with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · simp only [rr_mul_rr, rr_inj] at hxd
    have hpq : p ≠ q := by
      rintro rfl
      apply hδ
      rw [one_eq_rr, rr_inj]
      omega
    have := lt_natAbs_four_pow_sub hpq
    have hi : i = (4 : ℤ) ^ (p + 1) - 4 ^ (q + 1) := by omega
    change p < i.natAbs
    rw [hi]
    exact this
  · simp only [ss_mul_rr, rr_ne_ss] at hxd

/-! ### Colours -/

theorem filler_inv_not_mem_B (p j : ℕ) : (filler p)⁻¹ ∉ B j := by
  intro h
  have h4 := four_le_four_pow p
  rcases mem_B.1 h with ⟨-, h⟩ | ⟨-, h⟩ | ⟨-, h⟩ | ⟨-, h⟩ | ⟨-, h⟩ | ⟨i, h⟩
  all_goals
    have hz := congrArg Pt.z h
    have hd := congrArg Pt.d h
    simp [filler, ca, caInv, cs, ct, ctInv] at hz hd
  · omega
  · omega
  · have := four_pow_pos (Nat.pair j i)
    omega

/-- The colour `a` is the unique element of `B 0` whose inverse lies in `B 1`. -/
theorem colour_a {u : Pt} : (u ∈ B 0 ∧ u⁻¹ ∈ B 1) ↔ u = ca := by
  constructor
  · rintro ⟨h, h'⟩
    rcases mem_B.1 h with ⟨-, rfl⟩ | ⟨h0, -⟩ | ⟨h0, -⟩ | ⟨h0, -⟩ | ⟨h0, -⟩ | ⟨i, rfl⟩
    · rfl
    all_goals first | omega | exact absurd h' (filler_inv_not_mem_B _ _)
  · rintro rfl
    exact ⟨mem_B.2 (Or.inl ⟨rfl, rfl⟩), ca_inv ▸ mem_B.2 (Or.inr (Or.inl ⟨rfl, rfl⟩))⟩

/-- The colour `s` is the unique element of `B 2` whose inverse lies in `B 2`. -/
theorem colour_s {u : Pt} : (u ∈ B 2 ∧ u⁻¹ ∈ B 2) ↔ u = cs := by
  constructor
  · rintro ⟨h, h'⟩
    rcases mem_B.1 h with ⟨h0, -⟩ | ⟨h0, -⟩ | ⟨-, rfl⟩ | ⟨h0, -⟩ | ⟨h0, -⟩ | ⟨i, rfl⟩
    · omega
    · omega
    · rfl
    all_goals first | omega | exact absurd h' (filler_inv_not_mem_B _ _)
  · rintro rfl
    have h : cs ∈ B 2 := mem_B.2 (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))
    exact ⟨h, cs_inv ▸ h⟩

/-- The colour `t` is the unique element of `B 3` whose inverse lies in `B 4`. -/
theorem colour_t {u : Pt} : (u ∈ B 3 ∧ u⁻¹ ∈ B 4) ↔ u = ct := by
  constructor
  · rintro ⟨h, h'⟩
    rcases mem_B.1 h with ⟨h0, -⟩ | ⟨h0, -⟩ | ⟨h0, -⟩ | ⟨-, rfl⟩ | ⟨h0, -⟩ | ⟨i, rfl⟩
    · omega
    · omega
    · omega
    · rfl
    all_goals first | omega | exact absurd h' (filler_inv_not_mem_B _ _)
  · rintro rfl
    exact ⟨mem_B.2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))),
      ct_inv ▸ mem_B.2 (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))))⟩

end TopologyByExample.ConeDihedral

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ConeDihedral.Space
section _Consolidated_002

/-!
# The cone-dihedral space `ℤ × D∞`

The topology on `Pt = ℤ × D∞` has as a subbase of closed sets the *pieces*
`L × {h}` and the *gadgets* `{(l + a.z, h * a.d) : l ∈ L, a ∈ A k}`, for `L` compact in the cone
topology (`ConeIntegers.IsConeCompact`), `h ∈ D∞` and `k ∈ ℕ`. Left translations are homeomorphisms.

We prove the space is compact (an ultrafilter argument on the subbase), `T₁`, and that the set
`K = {(-2 ^ n, 1) : n ∈ ℕ}` meets every subbasic closed set in a finite set. Hence `K` is compact
and a nonprincipal ultrafilter on `K` converges to every point; so the space is not Hausdorff and
not discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ConeDihedral

open TopologyByExample.ConeIntegers

/-! ### The subbase -/

/-- The piece `L × {h}`. -/
def piece (L : Set ℤ) (h : DihedralGroup 0) : Set Pt := {x | x.z ∈ L ∧ x.d = h}

/-- The gadget `{(l + a.z, h * a.d) : l ∈ L, a ∈ A k}`. -/
def gadget (L : Set ℤ) (h : DihedralGroup 0) (k : ℕ) : Set Pt :=
  {x | ∃ a ∈ A k, x.z - a.z ∈ L ∧ x.d = h * a.d}

/-- The subbasic closed sets: pieces and gadgets over cone-compact sets. -/
def IsSub (S : Set Pt) : Prop :=
  (∃ L h, IsConeCompact L ∧ S = piece L h) ∨ ∃ L h k, IsConeCompact L ∧ S = gadget L h k

instance : TopologicalSpace Pt := TopologicalSpace.generateFrom {U | IsSub Uᶜ}

theorem IsSub.isClosed {S : Set Pt} (hS : IsSub S) : IsClosed S :=
  ⟨TopologicalSpace.isOpen_generateFrom_of_mem (by simpa using hS)⟩

theorem isSub_piece {L : Set ℤ} (hL : IsConeCompact L) (h : DihedralGroup 0) : IsSub (piece L h) :=
  Or.inl ⟨L, h, hL, rfl⟩

theorem isSub_gadget {L : Set ℤ} (hL : IsConeCompact L) (h : DihedralGroup 0) (k : ℕ) :
    IsSub (gadget L h k) :=
  Or.inr ⟨L, h, k, hL, rfl⟩

theorem gadget_mono {L L' : Set ℤ} (hL : L ⊆ L') (h : DihedralGroup 0) {k k' : ℕ}
    (hk : k' ≤ k) : gadget L h k ⊆ gadget L' h k' := by
  rintro x ⟨a, ha, hx, hxd⟩
  exact ⟨a, A_antitone hk ha, hL hx, hxd⟩

/-- A closed set and a point outside it are separated by a finite union of subbasic sets. -/
theorem exists_finset_isSub {C : Set Pt} (hC : IsClosed C) {y : Pt} (hy : y ∉ C) :
    ∃ I : Finset (Set Pt), (∀ S ∈ I, IsSub S) ∧ C ⊆ ⋃₀ (I : Set (Set Pt)) ∧
      y ∉ ⋃₀ (I : Set (Set Pt)) := by
  classical
  have hb := TopologicalSpace.isTopologicalBasis_of_subbasis (s := {U : Set Pt | IsSub Uᶜ}) rfl
  obtain ⟨b, ⟨f, ⟨hf, hfs⟩, rfl⟩, hyb, hbC⟩ := hb.mem_nhds_iff.1 (hC.isOpen_compl.mem_nhds hy)
  refine ⟨(hf.image compl).toFinset, ?_, ?_, ?_⟩
  · intro S hS
    obtain ⟨U, hU, rfl⟩ := (Set.Finite.mem_toFinset _).1 hS
    exact hfs hU
  · intro x hx
    have hx' : x ∉ ⋂₀ f := fun h ↦ hbC h hx
    rw [mem_sInter] at hx'
    push Not at hx'
    obtain ⟨U, hU, hxU⟩ := hx'
    exact ⟨Uᶜ, (Set.Finite.mem_toFinset _).2 ⟨U, hU, rfl⟩, hxU⟩
  · rintro ⟨S, hS, hyS⟩
    obtain ⟨U, hU, rfl⟩ := (Set.Finite.mem_toFinset _).1 hS
    exact hyS (hyb U hU)

/-- An irreducible closed set and a point outside it are separated by one subbasic set. -/
theorem exists_isSub_of_isIrreducible {C : Set Pt} (hC : IsClosed C) (hirr : IsIrreducible C)
    {y : Pt} (hy : y ∉ C) : ∃ S, IsSub S ∧ C ⊆ S ∧ y ∉ S := by
  obtain ⟨I, hI, hCI, hyI⟩ := exists_finset_isSub hC hy
  obtain ⟨S, hS, hCS⟩ := isIrreducible_iff_sUnion_isClosed.1 hirr I
    (fun S hS ↦ (hI S hS).isClosed) hCI
  exact ⟨S, hI S hS, hCS, fun h ↦ hyI ⟨S, hS, h⟩⟩

/-! ### Translations -/

theorem preimage_mul_piece (g : Pt) (L : Set ℤ) (h : DihedralGroup 0) :
    (g * ·) ⁻¹' piece L h = piece {l | g.z + l ∈ L} (g.d⁻¹ * h) := by
  ext x
  simp only [piece, mem_preimage, mem_ofPred_eq, Pt.mul_z, Pt.mul_d]
  rw [eq_inv_mul_iff_mul_eq]

theorem preimage_mul_gadget (g : Pt) (L : Set ℤ) (h : DihedralGroup 0) (k : ℕ) :
    (g * ·) ⁻¹' gadget L h k = gadget {l | g.z + l ∈ L} (g.d⁻¹ * h) k := by
  ext x
  simp only [gadget, mem_preimage, mem_ofPred_eq, Pt.mul_z, Pt.mul_d, mul_assoc]
  refine exists_congr fun a ↦ and_congr_right fun _ ↦ ?_
  rw [eq_inv_mul_iff_mul_eq, add_sub_assoc]

theorem IsSub.preimage_mul {S : Set Pt} (hS : IsSub S) (g : Pt) : IsSub ((g * ·) ⁻¹' S) := by
  rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
  · rw [preimage_mul_piece]
    exact isSub_piece (hL.preimage_add _) _
  · rw [preimage_mul_gadget]
    exact isSub_gadget (hL.preimage_add _) _ _

theorem continuous_mul_left' (g : Pt) : Continuous (g * ·) := by
  refine continuous_generateFrom_iff.2 fun U hU ↦ ?_
  have := (IsSub.preimage_mul (S := Uᶜ) hU g).isClosed
  rw [preimage_compl] at this
  exact isClosed_compl_iff.1 this

/-- Left translation by `g` as a homeomorphism. -/
def mulLeftHomeo (g : Pt) : Pt ≃ₜ Pt where
  toFun := (g * ·)
  invFun := (g⁻¹ * ·)
  left_inv x := inv_mul_cancel_left g x
  right_inv x := mul_inv_cancel_left g x
  continuous_toFun := continuous_mul_left' g
  continuous_invFun := continuous_mul_left' g⁻¹

@[simp] theorem mulLeftHomeo_apply (g x : Pt) : mulLeftHomeo g x = g * x := rfl

/-! ### Traces on cosets -/

/-- The trace of a set on the coset `ℤ × {h₀}`. -/
def trace (S : Set Pt) (h₀ : DihedralGroup 0) : Set ℤ := {l | (⟨l, h₀⟩ : Pt) ∈ S}

theorem trace_gadget (L : Set ℤ) (h h₀ : DihedralGroup 0) (k : ℕ) :
    trace (gadget L h k) h₀ = ⋃ a ∈ {a ∈ A 0 | a.d = h⁻¹ * h₀} ∩ A k, {l | l - a.z ∈ L} := by
  ext l
  simp only [trace, gadget, mem_ofPred_eq, mem_iUnion, mem_inter_iff, exists_prop]
  refine exists_congr fun a ↦ ⟨fun ⟨ha, hl, hd⟩ ↦ ⟨⟨⟨A_antitone (Nat.zero_le k) ha, ?_⟩, ha⟩, hl⟩,
    fun ⟨⟨⟨_, hd⟩, ha⟩, hl⟩ ↦ ⟨ha, hl, ?_⟩⟩
  · rw [hd, inv_mul_cancel_left]
  · rw [hd, mul_inv_cancel_left]

/-- Traces of subbasic sets on cosets are cone-compact. -/
theorem IsSub.small_trace {S : Set Pt} (hS : IsSub S) (h₀ : DihedralGroup 0) :
    IsConeCompact (trace S h₀) := by
  classical
  rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
  · by_cases hh : h₀ = h
    · subst hh
      convert hL using 1
      ext l
      simp only [trace, piece, mem_ofPred_eq, and_true, ofPred_mem_eq]
    · convert isConeCompact_empty using 1
      ext l
      simp only [trace, piece, mem_ofPred_eq, hh, and_false, ofPred_false, mem_empty_iff_false]
  · rw [trace_gadget]
    exact isConeCompact_biUnion ((finite_fibre _).subset inter_subset_left) fun a _ ↦ hL.translate _

theorem inter_coset_subset_piece (S : Set Pt) (h₀ : DihedralGroup 0) :
    S ∩ {x | x.d = h₀} ⊆ piece (trace S h₀) h₀ := by
  rintro ⟨l, d⟩ ⟨hx, rfl⟩
  exact ⟨hx, rfl⟩

/-! ### Basic separation -/

instance : T1Space Pt := by
  refine ⟨fun x ↦ ?_⟩
  convert (isSub_piece (isConeCompact_singleton x.z) x.d).isClosed using 1
  ext y
  simp only [mem_singleton_iff, Pt.ext_iff, piece, mem_ofPred_eq]

/-- The criterion for convergence of a filter in a topology generated by a subbase. -/
theorem le_nhds_iff {f : Filter Pt} {x : Pt} : f ≤ 𝓝 x ↔ ∀ S, IsSub S → x ∉ S → Sᶜ ∈ f := by
  have := TopologicalSpace.tendsto_nhds_generateFrom_iff (m := id) (f := f)
    (g := {U : Set Pt | IsSub Uᶜ}) (b := x)
  refine this.trans ⟨fun h S hS hx ↦ h Sᶜ (by simpa using hS) hx, fun h U hU hx ↦ ?_⟩
  simpa using h Uᶜ hU (by simpa using hx)

theorem ultrafilter_le_nhds_iff {𝒰 : Ultrafilter Pt} {x : Pt} :
    ↑𝒰 ≤ 𝓝 x ↔ ∀ S, IsSub S → S ∈ 𝒰 → x ∈ S := by
  rw [le_nhds_iff]
  refine forall_congr' fun S ↦ forall_congr' fun _ ↦ ?_
  rw [Ultrafilter.mem_coe, Ultrafilter.compl_mem_iff_notMem]
  tauto

/-! ### Compactness -/

theorem gadget_inter_gadget_subset {L L' : Set ℤ} {h h' : DihedralGroup 0} (k k' : ℕ) :
    gadget L h k ∩ gadget L' h' k' ⊆
      ⋃ y ∈ (fun a : Pt ↦ h * a.d) '' {a ∈ A 0 | ∃ a' ∈ A 0, a.d = (h⁻¹ * h') * a'.d},
        {x : Pt | x.d = y} := by
  rintro x ⟨⟨a, ha, -, hxa⟩, ⟨a', ha', -, hxa'⟩⟩
  refine mem_iUnion₂.2 ⟨h * a.d, ⟨a, ⟨A_antitone (Nat.zero_le _) ha,
    a', A_antitone (Nat.zero_le _) ha', ?_⟩, rfl⟩, hxa⟩
  rw [mul_assoc, ← hxa', hxa, inv_mul_cancel_left]

theorem finite_gadget_inter_index {h h' : DihedralGroup 0} (hh : h ≠ h') :
    ((fun a : Pt ↦ h * a.d) '' {a ∈ A 0 | ∃ a' ∈ A 0, a.d = (h⁻¹ * h') * a'.d}).Finite := by
  refine (finite_shift ?_).image _
  intro e
  apply hh
  rw [← mul_inv_cancel_left h h', e, mul_one]

theorem iInter_gadget_subset {ι : Type*} (u : Finset ι) (L : ι → Set ℤ) (k : ι → ℕ)
    (L₀ : Set ℤ) (h₀ : DihedralGroup 0) (k₀ : ℕ) :
    gadget L₀ h₀ k₀ ∩ (⋂ i ∈ u, gadget (L i) h₀ (k i)) ⊆
      {x | x.d = h₀} ∪ gadget (L₀ ∩ ⋂ i ∈ u, L i) h₀ 0 := by
  rintro x ⟨⟨a, ha, hxa, hxd⟩, hx⟩
  by_cases hd : x.d = h₀
  · exact Or.inl hd
  refine Or.inr ⟨a, A_antitone (Nat.zero_le _) ha, ⟨hxa, mem_iInter₂.2 fun i hi ↦ ?_⟩, hxd⟩
  obtain ⟨a', ha', hxa', hxd'⟩ := mem_iInter₂.1 hx i hi
  have had : a.d ≠ 1 := fun e ↦ hd (by rw [hxd, e, mul_one])
  have : a' = a := eq_of_d_eq (A_antitone (Nat.zero_le _) ha') (A_antitone (Nat.zero_le _) ha)
    (mul_left_cancel (hxd'.symm.trans hxd)) (by
      rw [mul_left_cancel (hxd'.symm.trans hxd)]
      exact had)
  rw [← this]
  exact hxa'

theorem piece_subset_coset (L : Set ℤ) (h : DihedralGroup 0) : piece L h ⊆ {x | x.d = h} :=
  fun _ hx ↦ hx.2

/-- Every ultrafilter has a point lying in all of its subbasic members. -/
theorem exists_mem_all (𝒰 : Ultrafilter Pt) : ∃ x : Pt, ∀ S, IsSub S → S ∈ 𝒰 → x ∈ S := by
  classical
  by_cases hne : ∃ S, IsSub S ∧ S ∈ 𝒰
  swap
  · exact ⟨1, fun S hS hSU ↦ absurd ⟨S, hS, hSU⟩ hne⟩
  obtain ⟨S₀, hS₀, hS₀U⟩ := hne
  by_cases hA : ∃ h₀, {x : Pt | x.d = h₀} ∈ 𝒰
  · -- Some coset is in the ultrafilter: use the traces on it.
    obtain ⟨h₀, hc⟩ := hA
    let ι := {S : Set Pt // IsSub S ∧ S ∈ 𝒰}
    obtain ⟨l, -, hl⟩ := isConeCompact_inter_iInter_nonempty (hS₀.small_trace h₀)
      (fun i : ι ↦ trace i.val h₀) (fun i ↦ i.property.1.small_trace h₀) fun u ↦ by
        have hm : S₀ ∩ (⋂ i ∈ u, i.val) ∩ {x : Pt | x.d = h₀} ∈ 𝒰 :=
          inter_mem (inter_mem hS₀U ((biInter_finset_mem u).2 fun i _ ↦ i.property.2)) hc
        obtain ⟨⟨l, d⟩, ⟨hx₀, hxi⟩, hxd⟩ := Ultrafilter.nonempty_of_mem hm
        change d = h₀ at hxd
        subst hxd
        exact ⟨l, hx₀, mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 hxi i hi⟩
    exact ⟨⟨l, h₀⟩, fun S hS hSU ↦ mem_iInter.1 hl ⟨S, hS, hSU⟩⟩
  · -- No coset is in the ultrafilter: all members are gadgets over one coset.
    push Not at hA
    have hgad : ∀ S, IsSub S → S ∈ 𝒰 → ∃ L h k, IsConeCompact L ∧ S = gadget L h k := by
      intro S hS hSU
      rcases hS with ⟨L, h, -, rfl⟩ | hg
      · exact absurd (mem_of_superset hSU (piece_subset_coset L h)) (hA h)
      · exact hg
    obtain ⟨L₀, h₀, k₀, hL₀, rfl⟩ := hgad S₀ hS₀ hS₀U
    have hsame : ∀ L h k, gadget L h k ∈ 𝒰 → h = h₀ := by
      intro L h k hU
      by_contra hh
      have hm := mem_of_superset (inter_mem hU hS₀U) (gadget_inter_gadget_subset k k₀)
      obtain ⟨y, -, hy⟩ := (Ultrafilter.finite_biUnion_mem_iff
        (finite_gadget_inter_index hh)).1 hm
      exact hA y hy
    let ι := {L : Set ℤ // IsConeCompact L ∧ ∃ k, gadget L h₀ k ∈ 𝒰}
    obtain ⟨l, -, hl⟩ := isConeCompact_inter_iInter_nonempty hL₀ (fun i : ι ↦ i.val)
      (fun i ↦ i.property.1) fun u ↦ by
        let k : ι → ℕ := fun i ↦ i.property.2.choose
        have hm : gadget L₀ h₀ k₀ ∩ (⋂ i ∈ u, gadget i.val h₀ (k i)) ∈ 𝒰 :=
          inter_mem hS₀U ((biInter_finset_mem u).2 fun i _ ↦ i.property.2.choose_spec)
        have hm' := mem_of_superset hm (iInter_gadget_subset u (fun i : ι ↦ i.val) k L₀ h₀ k₀)
        rcases Ultrafilter.union_mem_iff.1 hm' with hc | hg
        · exact absurd hc (hA h₀)
        · obtain ⟨x, a, -, hxa, -⟩ := Ultrafilter.nonempty_of_mem hg
          exact ⟨_, hxa⟩
    refine ⟨⟨l, h₀⟩, fun S hS hSU ↦ ?_⟩
    obtain ⟨L, h, k, hL, rfl⟩ := hgad S hS hSU
    obtain rfl := hsame L h k hSU
    refine ⟨1, one_mem_A k, ?_, by simp⟩
    simpa using mem_iInter.1 hl ⟨L, hL, k, hSU⟩

instance : CompactSpace Pt := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun 𝒰 _ ↦ ?_⟩
  obtain ⟨x, hx⟩ := exists_mem_all 𝒰
  exact ⟨x, mem_univ x, ultrafilter_le_nhds_iff.2 hx⟩

/-! ### The compact set `K` -/

/-- The points `(-2 ^ n, 1)`. -/
def kpt (n : ℕ) : Pt := ⟨-(2 : ℤ) ^ n, 1⟩

/-- The set `K = {(-2 ^ n, 1) : n ∈ ℕ}`. -/
def K : Set Pt := range kpt

theorem kpt_injective : Function.Injective kpt := by
  intro m n h
  have h' := congrArg Pt.z h
  simp only [kpt, neg_inj] at h'
  exact Nat.pow_right_injective le_rfl (by exact_mod_cast h')

theorem K_infinite : K.Infinite := infinite_range_of_injective kpt_injective

theorem one_notMem_K : (1 : Pt) ∉ K := by
  rintro ⟨n, hn⟩
  have h := congrArg Pt.z hn
  simp only [kpt, Pt.one_z, neg_eq_zero] at h
  exact pow_ne_zero n two_ne_zero h

/-- Every subbasic set meets `K` in a finite set. -/
theorem IsSub.finite_inter_K {S : Set Pt} (hS : IsSub S) : (S ∩ K).Finite := by
  obtain ⟨b, hb⟩ := (hS.small_trace 1).exists_le
  refine ((Set.finite_Iio (-b).toNat).image kpt).subset ?_
  rintro x ⟨hxS, n, rfl⟩
  refine ⟨n, ?_, rfl⟩
  have h1 := hb _ hxS
  have h2 : ((n : ℕ) : ℤ) < 2 ^ n := by exact_mod_cast Nat.lt_two_pow_self
  change n < (-b).toNat
  omega

/-- An ultrafilter containing `K` and no singleton converges to every point. -/
theorem le_nhds_of_K_mem {𝒰 : Ultrafilter Pt} (hK : K ∈ 𝒰) (hs : ∀ x : Pt, ({x} : Set Pt) ∉ 𝒰)
    (y : Pt) : ↑𝒰 ≤ 𝓝 y := by
  refine ultrafilter_le_nhds_iff.2 fun S hS hSU ↦ ?_
  obtain ⟨x, -, hx⟩ := Ultrafilter.eq_pure_of_finite_mem hS.finite_inter_K (inter_mem hSU hK)
  exact absurd (hx ▸ Ultrafilter.mem_pure.2 rfl : ({x} : Set Pt) ∈ 𝒰) (hs x)

theorem isCompact_K : IsCompact K := by
  refine isCompact_iff_ultrafilter_le_nhds.2 fun 𝒰 hU ↦ ?_
  have hK : K ∈ 𝒰 := le_principal_iff.1 hU
  by_cases hs : ∃ x : Pt, ({x} : Set Pt) ∈ 𝒰
  · obtain ⟨x, hx⟩ := hs
    obtain ⟨y, rfl, hy⟩ := Ultrafilter.eq_pure_of_finite_mem (Set.finite_singleton x) hx
    subst hy
    exact ⟨y, Ultrafilter.mem_pure.1 hK, by rw [Ultrafilter.coe_pure]; exact pure_le_nhds y⟩
  · push Not at hs
    exact ⟨kpt 0, mem_range_self 0, le_nhds_of_K_mem hK hs _⟩

/-- A nonprincipal ultrafilter on `K`. -/
theorem exists_ultrafilter_K : ∃ 𝒰 : Ultrafilter Pt, K ∈ 𝒰 ∧ ∀ x : Pt, ({x} : Set Pt) ∉ 𝒰 := by
  have : (cofinite ⊓ 𝓟 K).NeBot := cofinite_inf_principal_neBot_iff.2 K_infinite
  refine ⟨Ultrafilter.of (cofinite ⊓ 𝓟 K), ?_, fun x hx ↦ ?_⟩
  · exact Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self K))
  · have h : ({x}ᶜ : Set Pt) ∈ Ultrafilter.of (cofinite ⊓ 𝓟 K) :=
      Ultrafilter.of_le _ (mem_inf_of_left (Set.finite_singleton x).compl_mem_cofinite)
    exact (Ultrafilter.compl_mem_iff_notMem.1 h) hx

theorem not_t2Space : ¬T2Space Pt := by
  intro _
  obtain ⟨𝒰, hK, hs⟩ := exists_ultrafilter_K
  have h := tendsto_nhds_unique (f := id) (l := (𝒰 : Filter Pt)) (a := (1 : Pt)) (b := ct)
    (le_nhds_of_K_mem hK hs _) (le_nhds_of_K_mem hK hs _)
  have := congrArg Pt.z h
  simp only [Pt.one_z, ct, zero_ne_one] at this

theorem not_discreteTopology : ¬DiscreteTopology Pt := by
  intro _
  obtain ⟨𝒰, hK, hs⟩ := exists_ultrafilter_K
  have h := le_nhds_of_K_mem hK hs 1
  rw [nhds_discrete] at h
  exact hs 1 (h (mem_pure.2 rfl))

end TopologyByExample.ConeDihedral

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ConeDihedral.Rigid
section _Consolidated_003

/-!
# Rigidity of the cone-dihedral space

Every autohomeomorphism of the cone-dihedral space is a left translation.

The infinite irreducible proper closed sets are exactly the translates `y · A m` of the levels of
the gadget (`ConeDihedral.isIrred_iff`). One inclusion: `A m` is irreducible because each trace of a
subbasic set on `A 0` is finite or a level up to a finite set, and the blocks are infinite. The
other: such a set lies in a gadget (it cannot lie in a piece, whose traces are Hausdorff); off one
coset the representation of its points in the gadget is unique, and separating two values of the
apex coordinate by disjoint open sets of the cone topology splits the gadget; so the set lies in a
translate `y · A 0`, and then equals some `y · A j`. These sets form disjoint ω-chains under
inclusion, so a homeomorphism `φ` maps `y · A m` to `φ y · A m`, hence each block `y · B m` to
`φ y · B m`. The colours `a`, `s`, `t` are recognised by the blocks containing them and their
inverses, so `φ` commutes with right translation by generators, and `φ` is left translation by
`φ 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ConeDihedral

open TopologyByExample.ConeIntegers

/-! ### Translates of the levels -/

/-- The translate `y · A m`. -/
def xA (y : Pt) (m : ℕ) : Set Pt := {z | y⁻¹ * z ∈ A m}

theorem xA_eq_gadget (y : Pt) (m : ℕ) : xA y m = gadget {y.z} y.d m := by
  ext x
  constructor
  · intro hx
    refine ⟨y⁻¹ * x, hx, ?_, ?_⟩
    · change x.z - (-y.z + x.z) ∈ ({y.z} : Set ℤ)
      simp only [sub_add_cancel_right, neg_neg, mem_singleton_iff]
    · change x.d = y.d * (y.d⁻¹ * x.d)
      rw [mul_inv_cancel_left]
  · rintro ⟨a, ha, hz, hd⟩
    have hz' : x.z - a.z = y.z := hz
    have e : y⁻¹ * x = a := by
      ext
      · change -y.z + x.z = a.z
        omega
      · change y.d⁻¹ * x.d = a.d
        rw [hd, inv_mul_cancel_left]
    change y⁻¹ * x ∈ A m
    rw [e]
    exact ha

theorem isClosed_xA (y : Pt) (m : ℕ) : IsClosed (xA y m) := by
  rw [xA_eq_gadget]
  exact (isSub_gadget (isConeCompact_singleton _) _ _).isClosed

theorem xA_one (m : ℕ) : xA 1 m = A m := by
  ext x
  simp only [xA, inv_one, one_mul, ofPred_mem_eq]

theorem isClosed_A (m : ℕ) : IsClosed (A m) := xA_one m ▸ isClosed_xA 1 m

theorem image_A (y : Pt) (m : ℕ) : mulLeftHomeo y '' A m = xA y m := by
  ext x
  simp only [mem_image, mulLeftHomeo_apply, xA, mem_ofPred_eq]
  exact ⟨by rintro ⟨a, ha, rfl⟩; simpa using ha, fun h ↦ ⟨_, h, by simp⟩⟩

theorem mem_xA_self (y : Pt) (m : ℕ) : y ∈ xA y m := by
  simp only [xA, mem_ofPred_eq, inv_mul_cancel, one_mem_A]

theorem xA_antitone (y : Pt) : Antitone (xA y) := fun _ _ h _ hx ↦ A_antitone h hx

/-! ### Traces on the gadget -/

/-- The trace of a subbasic set on `A 0` is finite or a level up to a finite set. -/
theorem IsSub.trace_A {S : Set Pt} (hS : IsSub S) :
    ∃ F : Set Pt, F.Finite ∧ (S ∩ A 0 ⊆ F ∨ ∃ k, A k ⊆ S ∧ S ∩ A 0 ⊆ A k ∪ F) := by
  rcases hS with ⟨L, h, -, rfl⟩ | ⟨L, h, k, -, rfl⟩
  · exact ⟨_, finite_fibre h, Or.inl fun x ⟨hx, hx0⟩ ↦ ⟨hx0, hx.2⟩⟩
  by_cases hh : h = 1
  · subst hh
    refine ⟨_, finite_fibre 1, ?_⟩
    by_cases h0 : (0 : ℤ) ∈ L
    · refine Or.inr ⟨k, fun a ha ↦ ⟨a, ha, by simpa using h0, by simp⟩, ?_⟩
      rintro x ⟨⟨a, ha, -, hxd⟩, hx0⟩
      by_cases hd : x.d = 1
      · exact Or.inr ⟨hx0, hd⟩
      · left
        rw [one_mul] at hxd
        rwa [eq_of_d_eq hx0 (A_antitone (Nat.zero_le k) ha) hxd hd]
    · refine Or.inl ?_
      rintro x ⟨⟨a, ha, hxa, hxd⟩, hx0⟩
      refine ⟨hx0, ?_⟩
      by_contra hd
      rw [one_mul] at hxd
      rw [eq_of_d_eq hx0 (A_antitone (Nat.zero_le k) ha) hxd hd, sub_self] at hxa
      exact h0 hxa
  · refine ⟨_, finite_shift hh, Or.inl ?_⟩
    rintro x ⟨⟨a, ha, -, hxd⟩, hx0⟩
    exact ⟨hx0, a, A_antitone (Nat.zero_le k) ha, hxd⟩

/-- If a level is covered by finitely many subbasic sets, one of them contains it. -/
theorem exists_A_subset {m : ℕ} {I : Finset (Set Pt)} (hI : ∀ S ∈ I, IsSub S)
    (hA : A m ⊆ ⋃₀ (I : Set (Set Pt))) : ∃ S ∈ I, A m ⊆ S := by
  classical
  have h := fun S (hS : S ∈ I) ↦ (hI S hS).trace_A
  choose F hF hFS using h
  let G : Set Pt := ⋃ S ∈ I.attach, F S.val S.property
  have hG : G.Finite := (Finset.finite_toSet _).biUnion fun S _ ↦ hF _ _
  obtain ⟨z, hzB, hzG⟩ := ((infinite_B m).sdiff hG).nonempty
  have hzA : z ∈ A m := (mem_A_of_mem_B hzB).2 le_rfl
  obtain ⟨S, hS, hzS⟩ := hA hzA
  have hz0 : z ∈ A 0 := A_antitone (Nat.zero_le m) hzA
  have hzF : z ∉ F S hS := fun h ↦ hzG (mem_iUnion₂.2 ⟨⟨S, hS⟩, Finset.mem_attach _ _, h⟩)
  rcases hFS S hS with h1 | ⟨k, hkS, h2⟩
  · exact absurd (h1 ⟨hzS, hz0⟩) hzF
  · rcases h2 ⟨hzS, hz0⟩ with hzk | hzF'
    · exact ⟨S, hS, (A_antitone ((mem_A_of_mem_B hzB).1 hzk)).trans hkS⟩
    · exact absurd hzF' hzF

theorem isIrreducible_A (m : ℕ) : IsIrreducible (A m) := by
  classical
  refine ⟨⟨1, one_mem_A m⟩, isPreirreducible_iff_isClosed_union_isClosed.2 ?_⟩
  intro z₁ z₂ hz₁ hz₂ hA
  by_contra hne
  push Not at hne
  obtain ⟨⟨p₁, hp₁A, hp₁⟩, ⟨p₂, hp₂A, hp₂⟩⟩ :=
    (⟨not_subset.1 hne.1, not_subset.1 hne.2⟩ : (∃ p ∈ A m, p ∉ z₁) ∧ ∃ p ∈ A m, p ∉ z₂)
  obtain ⟨I₁, hI₁, hzI₁, hpI₁⟩ := exists_finset_isSub hz₁ hp₁
  obtain ⟨I₂, hI₂, hzI₂, hpI₂⟩ := exists_finset_isSub hz₂ hp₂
  obtain ⟨S, hS, hAS⟩ := exists_A_subset (I := I₁ ∪ I₂)
    (fun S hS ↦ (Finset.mem_union.1 hS).elim (hI₁ S) (hI₂ S)) fun x hx ↦ by
      rcases hA hx with h | h
      · obtain ⟨S, hS, hxS⟩ := hzI₁ h
        exact ⟨S, Finset.mem_union_left _ hS, hxS⟩
      · obtain ⟨S, hS, hxS⟩ := hzI₂ h
        exact ⟨S, Finset.mem_union_right _ hS, hxS⟩
  rcases Finset.mem_union.1 hS with hS | hS
  · exact hpI₁ ⟨S, hS, hAS hp₁A⟩
  · exact hpI₂ ⟨S, hS, hAS hp₂A⟩

theorem isIrreducible_xA (y : Pt) (m : ℕ) : IsIrreducible (xA y m) := by
  rw [← image_A]
  exact (isIrreducible_A m).image _ (mulLeftHomeo y).continuous.continuousOn

theorem infinite_xA (y : Pt) (m : ℕ) : (xA y m).Infinite := by
  rw [← image_A]
  exact ((infinite_B m).mono fun x hx ↦ (mem_A_of_mem_B hx).2 le_rfl).image
    (mulLeftHomeo y).injective.injOn

theorem xA_ne_univ (y : Pt) (m : ℕ) : xA y m ≠ univ := by
  intro h
  have hmem : y * ⟨5, 1⟩ ∈ xA y m := h ▸ mem_univ _
  have h0 : (⟨5, 1⟩ : Pt) ∈ A 0 := A_antitone (Nat.zero_le m) (by simpa [xA] using hmem)
  rcases fibre_one_subset ⟨h0, rfl⟩ with h | h | h
  · simpa only [one_eq_mk, OfNat.ofNat_ne_zero] using congrArg Pt.z h
  · simpa only [ct, OfNat.ofNat_ne_one] using congrArg Pt.z h
  · simpa only [ctInv, Int.reduceNeg, reduceCtorEq] using congrArg Pt.z h

/-! ### Chains -/

/-- Inclusions between translates of levels: `x · A m ⊆ y · A n` only if `x = y` and `n ≤ m`. -/
theorem eq_and_le_of_xA_subset {x y : Pt} {m n : ℕ} (h : xA x m ⊆ xA y n) : x = y ∧ n ≤ m := by
  have hmem : ∀ w ∈ B m, y⁻¹ * x * w ∈ A n := fun w hw ↦ by
    have := h (show x * w ∈ xA x m by simpa [xA] using (mem_A_of_mem_B hw).2 le_rfl)
    simpa only [mul_assoc, xA, mem_ofPred_eq] using this
  have hδ : (y⁻¹ * x).d = 1 := by
    by_contra hδ
    refine infinite_B m (((finite_shift hδ).preimage
      (mul_right_injective (y⁻¹ * x)).injOn).subset fun w hw ↦ ?_)
    exact ⟨A_antitone (Nat.zero_le n) (hmem w hw), w,
      A_antitone (Nat.zero_le m) ((mem_A_of_mem_B hw).2 le_rfl), by simp⟩
  obtain ⟨w, hwB, hwd⟩ := (infinite_B_d_ne_one m).nonempty
  have hw0 : w ∈ A 0 := A_antitone (Nat.zero_le m) ((mem_A_of_mem_B hwB).2 le_rfl)
  have ha := hmem w hwB
  have hd : (y⁻¹ * x * w).d = w.d := by rw [Pt.mul_d, hδ, one_mul]
  have hz := z_eq_zero (A_antitone (Nat.zero_le n) ha) (hd ▸ hwd)
  have hwz := z_eq_zero hw0 hwd
  have hyx : y⁻¹ * x = 1 := by
    ext
    · simp only [Pt.mul_z] at hz
      simpa only [Pt.mul_z, Pt.inv_z, Pt.one_z, hwz, add_zero] using hz
    · exact hδ
  have hxy : x = y := by
    rw [← mul_inv_cancel_left y x, hyx, mul_one]
  refine ⟨hxy, ?_⟩
  rw [hyx, one_mul] at ha
  exact (mem_A_of_mem_B hwB).1 ha

theorem xA_inj {x y : Pt} {m n : ℕ} (h : xA x m = xA y n) : x = y ∧ m = n := by
  obtain ⟨hxy, h1⟩ := eq_and_le_of_xA_subset h.subset
  obtain ⟨-, h2⟩ := eq_and_le_of_xA_subset h.symm.subset
  exact ⟨hxy, le_antisymm h2 h1⟩

/-! ### Classification of infinite irreducible proper closed sets -/

/-- An infinite irreducible set is not contained in a piece. -/
theorem not_subset_piece {C : Set Pt} (hirr : IsIrreducible C) (hinf : C.Infinite) {L : Set ℤ}
    (hL : IsConeCompact L) (h : DihedralGroup 0) : ¬C ⊆ piece L h := by
  intro hC
  obtain ⟨c₁, hc₁, c₂, hc₂, hne⟩ := hinf.nontrivial
  have hz : c₁.z ≠ c₂.z := fun e ↦ hne (Pt.ext e ((hC hc₁).2.trans (hC hc₂).2.symm))
  obtain ⟨U, V, hU, hV, hc₁U, hc₂V, hUV⟩ := exists_open_separation hz
  have hcov : C ⊆ piece (L \ U) h ∪ piece (L \ V) h := fun x hx ↦ by
    obtain ⟨hxL, hxd⟩ := hC hx
    by_cases hxU : x.z ∈ U
    · exact Or.inr ⟨⟨hxL, Set.disjoint_left.1 hUV hxU⟩, hxd⟩
    · exact Or.inl ⟨⟨hxL, hxU⟩, hxd⟩
  rcases isPreirreducible_iff_isClosed_union_isClosed.1 hirr.2 _ _
    (isSub_piece (hL.diff hU) h).isClosed (isSub_piece (hL.diff hV) h).isClosed hcov with h1 | h1
  · exact (h1 hc₁).1.2 hc₁U
  · exact (h1 hc₂).1.2 hc₂V

/-- An infinite irreducible set inside a gadget lies in a translate `y · A 0`. -/
theorem exists_subset_xA_zero {C : Set Pt} (hirr : IsIrreducible C) (hinf : C.Infinite)
    {L : Set ℤ} (hL : IsConeCompact L) (h : DihedralGroup 0) (k : ℕ) (hC : C ⊆ gadget L h k) :
    ∃ y, C ⊆ xA y 0 := by
  have hT := (isSub_gadget hL h k).small_trace h
  -- a point off the coset `h`
  have hex : ∃ c ∈ C, c.d ≠ h := by
    by_contra hne
    push Not at hne
    exact not_subset_piece hirr hinf hT h fun x hx ↦
      inter_coset_subset_piece _ h ⟨hC hx, hne x hx⟩
  obtain ⟨c₀, hc₀, hc₀d⟩ := hex
  obtain ⟨a₀, ha₀, hla₀, hda₀⟩ := hC hc₀
  have uniq : ∀ {c : Pt} {a a' : Pt}, c.d ≠ h → a ∈ A k → a' ∈ A k → c.d = h * a.d →
      c.d = h * a'.d → a = a' := fun hcd ha ha' hd hd' ↦
    eq_of_d_eq (A_antitone (Nat.zero_le k) ha) (A_antitone (Nat.zero_le k) ha')
      (mul_left_cancel (hd.symm.trans hd')) fun e ↦ hcd (by rw [hd, e, mul_one])
  let l := c₀.z - a₀.z
  have hcov : C ⊆ gadget {l} h k ∪ piece (trace (gadget L h k) h) h := by
    intro c hc
    by_cases hcd : c.d = h
    · exact Or.inr (inter_coset_subset_piece _ h ⟨hC hc, hcd⟩)
    left
    obtain ⟨a, ha, hla, hda⟩ := hC hc
    refine ⟨a, ha, ?_, hda⟩
    by_contra hne
    obtain ⟨U, V, hU, hV, hlU, hlV, hUV⟩ := exists_open_separation (Ne.symm hne)
    have hsplit : C ⊆ gadget (L \ U) h k ∪ gadget (L \ V) h k := fun x hx ↦ by
      obtain ⟨b, hb, hlb, hdb⟩ := hC hx
      by_cases hU' : x.z - b.z ∈ U
      · exact Or.inr ⟨b, hb, ⟨hlb, Set.disjoint_left.1 hUV hU'⟩, hdb⟩
      · exact Or.inl ⟨b, hb, ⟨hlb, hU'⟩, hdb⟩
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hirr.2 _ _
      (isSub_gadget (hL.diff hU) h k).isClosed (isSub_gadget (hL.diff hV) h k).isClosed hsplit
      with h1 | h1
    · obtain ⟨b, hb, hlb, hdb⟩ := h1 hc₀
      rw [uniq hc₀d hb ha₀ hdb hda₀] at hlb
      exact hlb.2 hlU
    · obtain ⟨b, hb, hlb, hdb⟩ := h1 hc
      rw [uniq hcd hb ha hdb hda] at hlb
      exact hlb.2 hlV
  rcases isPreirreducible_iff_isClosed_union_isClosed.1 hirr.2 _ _
    (isSub_gadget (isConeCompact_singleton l) h k).isClosed
      (isSub_piece hT h).isClosed hcov with h1 | h1
  · refine ⟨⟨l, h⟩, fun x hx ↦ ?_⟩
    rw [xA_eq_gadget]
    exact gadget_mono subset_rfl h (Nat.zero_le k) (h1 hx)
  · exact absurd h1 (not_subset_piece hirr hinf hT h)

/-- An infinite irreducible closed subset of `A 0` is a level `A j`. -/
theorem eq_A_of_subset {C : Set Pt} (hC : IsClosed C) (hirr : IsIrreducible C)
    (hinf : C.Infinite) (h0 : C ⊆ A 0) : ∃ j, C = A j := by
  classical
  have hex : ∃ j, ¬C ⊆ A (j + 1) := by
    obtain ⟨c, hc, hc1⟩ := (hinf.sdiff (Set.finite_singleton (1 : Pt))).nonempty
    rcases h0 hc with h | ⟨j, -, hj⟩
    · exact absurd h hc1
    · exact ⟨j, fun hsub ↦ by have := (mem_A_of_mem_B hj).1 (hsub hc); omega⟩
  let j := Nat.find hex
  have hCj : C ⊆ A j := by
    rcases Nat.eq_zero_or_pos j with hj | hj
    · rw [hj]
      exact h0
    · obtain ⟨i, hi⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      have := Nat.find_min hex (show i < j by omega)
      push Not at this
      rwa [hi]
  refine ⟨j, hCj.antisymm fun z hz ↦ ?_⟩
  by_contra hzC
  obtain ⟨S, hS, hCS, hzS⟩ := exists_isSub_of_isIrreducible hC hirr hzC
  obtain ⟨F, hF, hFS⟩ := hS.trace_A
  rcases hFS with h1 | ⟨k, hkS, h2⟩
  · exact hinf (hF.subset fun x hx ↦ h1 ⟨hCS hx, h0 hx⟩)
  · have hcov : C ⊆ A k ∪ F := fun x hx ↦ h2 ⟨hCS hx, h0 hx⟩
    rcases isPreirreducible_iff_isClosed_union_isClosed.1 hirr.2 _ _ (isClosed_A k) hF.isClosed hcov
      with h3 | h3
    · have hkj : k ≤ j := by
        by_contra hkj
        exact Nat.find_spec hex (h3.trans (A_antitone (by omega)))
      exact hzS (hkS (A_antitone hkj hz))
    · exact hinf (hF.subset h3)

/-- The infinite irreducible proper closed sets. -/
def IsIrred (C : Set Pt) : Prop := IsClosed C ∧ IsIrreducible C ∧ C.Infinite ∧ C ≠ univ

/-- The infinite irreducible proper closed sets are exactly the translates of the levels. -/
theorem isIrred_iff {C : Set Pt} : IsIrred C ↔ ∃ y m, C = xA y m := by
  constructor
  · rintro ⟨hC, hirr, hinf, hne⟩
    obtain ⟨p, hp⟩ : ∃ p, p ∉ C := by
      by_contra h
      push Not at h
      exact hne (eq_univ_of_forall h)
    obtain ⟨S, hS, hCS, -⟩ := exists_isSub_of_isIrreducible hC hirr hp
    rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
    · exact absurd hCS (not_subset_piece hirr hinf hL h)
    obtain ⟨y, hy⟩ := exists_subset_xA_zero hirr hinf hL h k hCS
    -- translate back to `A 0`
    let e := mulLeftHomeo y⁻¹
    have he0 : e '' C ⊆ A 0 := by
      rintro _ ⟨x, hx, rfl⟩
      simpa [e, xA] using hy hx
    obtain ⟨j, hj⟩ := eq_A_of_subset (e.isClosed_image.2 hC)
      (hirr.image _ e.continuous.continuousOn) (hinf.image e.injective.injOn) he0
    refine ⟨y, j, ?_⟩
    have : C = mulLeftHomeo y '' (e '' C) := by
      rw [image_image]
      simp only [e, mulLeftHomeo_apply, mul_inv_cancel_left, image_id']
    rw [this, hj, image_A]
  · rintro ⟨y, m, rfl⟩
    exact ⟨isClosed_xA y m, isIrreducible_xA y m, infinite_xA y m, xA_ne_univ y m⟩

theorem IsIrred.image {C : Set Pt} (hC : IsIrred C) (φ : Pt ≃ₜ Pt) : IsIrred (φ '' C) := by
  obtain ⟨h1, h2, h3, h4⟩ := hC
  refine ⟨φ.isClosed_image.2 h1, h2.image _ φ.continuous.continuousOn,
    h3.image φ.injective.injOn, fun h ↦ h4 (eq_univ_of_forall fun p ↦
      φ.injective.mem_set_image.1 (h ▸ mem_univ (φ p)))⟩

/-! ### Homeomorphisms preserve the translates of levels -/

theorem exists_image_xA (φ : Pt ≃ₜ Pt) (y : Pt) (m : ℕ) : ∃ y' n, φ '' xA y m = xA y' n :=
  isIrred_iff.1 ((isIrred_iff.2 ⟨y, m, rfl⟩).image φ)

/-- A homeomorphism does not lower the level of a translate of a level. -/
theorem exists_image_xA_le (φ : Pt ≃ₜ Pt) (y : Pt) (m : ℕ) :
    ∃ y' n, φ '' xA y m = xA y' n ∧ m ≤ n := by
  induction m with
  | zero =>
    obtain ⟨y', n, h⟩ := exists_image_xA φ y 0
    exact ⟨y', n, h, Nat.zero_le n⟩
  | succ i ih =>
    obtain ⟨y', n, h, hin⟩ := ih
    obtain ⟨y'', n', h'⟩ := exists_image_xA φ y (i + 1)
    have hsub : xA y'' n' ⊆ xA y' n := by
      rw [← h, ← h']
      exact image_mono (xA_antitone y (Nat.le_succ i))
    obtain ⟨rfl, hnn⟩ := eq_and_le_of_xA_subset hsub
    refine ⟨y'', n', h', ?_⟩
    have hne : n' ≠ n := by
      rintro rfl
      have : xA y i = xA y (i + 1) := (Set.image_injective.2 φ.injective) (h.trans h'.symm)
      have := (xA_inj this).2
      omega
    omega

theorem exists_image_xA_eq (φ : Pt ≃ₜ Pt) (y : Pt) (m : ℕ) : ∃ y', φ '' xA y m = xA y' m := by
  obtain ⟨y', n, h, hmn⟩ := exists_image_xA_le φ y m
  obtain ⟨y'', n', h', hnn'⟩ := exists_image_xA_le φ.symm y' n
  have e : φ.symm '' (φ '' xA y m) = xA y m := by
    rw [image_image]
    simp only [Homeomorph.symm_apply_apply, image_id']
  rw [← h, e] at h'
  obtain ⟨-, rfl⟩ := xA_inj h'
  exact ⟨y', by rw [h, show n = m by omega]⟩

theorem image_xA (φ : Pt ≃ₜ Pt) (y : Pt) (m : ℕ) : φ '' xA y m = xA (φ y) m := by
  obtain ⟨y', hy'⟩ := exists_image_xA_eq φ y m
  suffices φ y = y' by rw [hy', this]
  have hk : ∀ k, φ y ∈ xA y' k := by
    intro k
    rcases le_total k m with hkm | hmk
    · exact xA_antitone y' hkm (hy' ▸ mem_image_of_mem φ (mem_xA_self y m))
    · obtain ⟨y'', hy''⟩ := exists_image_xA_eq φ y k
      have hsub : xA y'' k ⊆ xA y' m := by
        rw [← hy', ← hy'']
        exact image_mono (xA_antitone y hmk)
      obtain ⟨rfl, -⟩ := eq_and_le_of_xA_subset hsub
      exact hy'' ▸ mem_image_of_mem φ (mem_xA_self y k)
  have := iInter_A hk
  rw [← mul_inv_cancel_left y' (φ y), this, mul_one]

theorem mem_B_iff (φ : Pt ≃ₜ Pt) (y z : Pt) (m : ℕ) :
    (φ y)⁻¹ * φ z ∈ B m ↔ y⁻¹ * z ∈ B m := by
  have key : ∀ k, (φ y)⁻¹ * φ z ∈ A k ↔ y⁻¹ * z ∈ A k := fun k ↦ by
    change φ z ∈ xA (φ y) k ↔ z ∈ xA y k
    rw [← image_xA, φ.injective.mem_set_image]
  rw [← mem_A_diff, ← mem_A_diff, Set.mem_sdiff, Set.mem_sdiff, key, key]

/-- A homeomorphism commutes with right translation by a colour. -/
theorem map_mul_colour (φ : Pt ≃ₜ Pt) {c : Pt} {i j : ℕ}
    (hc : ∀ u, (u ∈ B i ∧ u⁻¹ ∈ B j) ↔ u = c) (y : Pt) : φ (y * c) = φ y * c := by
  have h := (hc c).2 rfl
  have hu : (φ y)⁻¹ * φ (y * c) ∈ B i ∧ ((φ y)⁻¹ * φ (y * c))⁻¹ ∈ B j := by
    refine ⟨(mem_B_iff φ y (y * c) i).2 (by simpa using h.1), ?_⟩
    rw [mul_inv_rev, inv_inv, mem_B_iff φ (y * c) y j]
    simpa only [mul_inv_rev, inv_mul_cancel_right] using h.2
  calc φ (y * c) = φ y * ((φ y)⁻¹ * φ (y * c)) := (mul_inv_cancel_left _ _).symm
    _ = φ y * c := by rw [(hc _).1 hu]

/-- The elements `g` with `φ (y * g) = φ y * g` for all `y`. -/
def commutant (φ : Pt ≃ₜ Pt) : Subgroup Pt where
  carrier := {g | ∀ y, φ (y * g) = φ y * g}
  one_mem' y := by simp only [mul_one]
  mul_mem' {g h} hg hh y := by rw [← mul_assoc, hh, hg, mul_assoc]
  inv_mem' {g} hg y := by
    have := hg (y * g⁻¹)
    rw [inv_mul_cancel_right] at this
    rw [this, mul_inv_cancel_right]

theorem mem_commutant_zpow_ct (φ : Pt ≃ₜ Pt) (z : ℤ) : (⟨z, rr 0⟩ : Pt) ∈ commutant φ := by
  have hct : ct ∈ commutant φ := map_mul_colour φ (fun _ ↦ colour_t)
  induction z using Int.induction_on with
  | zero => exact (commutant φ).one_mem
  | succ n ih =>
    convert (commutant φ).mul_mem ih hct using 1
    ext <;> simp [ct]
  | pred n ih =>
    convert (commutant φ).mul_mem ih ((commutant φ).inv_mem hct) using 1
    ext <;> simp [ct, sub_eq_add_neg]

theorem mem_commutant_zpow_ca (φ : Pt ≃ₜ Pt) (i : ℤ) : (⟨0, rr i⟩ : Pt) ∈ commutant φ := by
  have hca : ca ∈ commutant φ := map_mul_colour φ (fun _ ↦ colour_a)
  induction i using Int.induction_on with
  | zero => exact (commutant φ).one_mem
  | succ n ih =>
    convert (commutant φ).mul_mem ih hca using 1
    ext <;> simp [ca]
  | pred n ih =>
    convert (commutant φ).mul_mem ih ((commutant φ).inv_mem hca) using 1
    ext <;> simp [ca, sub_eq_add_neg]

theorem commutant_eq_top (φ : Pt ≃ₜ Pt) (g : Pt) : g ∈ commutant φ := by
  have hcs : cs ∈ commutant φ := map_mul_colour φ (fun _ ↦ colour_s)
  rcases dihedral_cases g.d with ⟨i, hi⟩ | ⟨i, hi⟩
  · convert (commutant φ).mul_mem (mem_commutant_zpow_ct φ g.z) (mem_commutant_zpow_ca φ i)
      using 1
    ext <;> simp [hi]
  · convert (commutant φ).mul_mem ((commutant φ).mul_mem (mem_commutant_zpow_ct φ g.z) hcs)
      (mem_commutant_zpow_ca φ i) using 1
    ext <;> simp [hi, cs]

/-- Every autohomeomorphism is a left translation. -/
theorem eq_mulLeftHomeo (φ : Pt ≃ₜ Pt) : φ = mulLeftHomeo (φ 1) := by
  refine Homeomorph.ext fun g ↦ ?_
  have := commutant_eq_top φ g 1
  rw [one_mul] at this
  exact this

end TopologyByExample.ConeDihedral

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.ConeDihedral.CompactOpen
section _Consolidated_004

/-!
# Inversion is discontinuous in the compact-open topology

Let `τₙ` be left translation by `t ^ (-2 ^ n) = (-2 ^ n, 1)`. In the compact-open topology on the
homeomorphism group of the cone-dihedral space, `τₙ` converges to the identity: every closed
set `C` is contained in a finite intersection of finite unions of subbasic sets, and smearing a
subbasic set `S` by the translations `t ^ q`, `q ∈ Q N`, gives subbasic sets decreasing to `S`, so
a compact set disjoint from `C` is eventually disjoint from `t ^ (2 ^ n) C`. The inverses
`τₙ⁻¹` do not converge to the identity: `τₙ⁻¹` maps the point `(-2 ^ n, 1)` of the compact set
`K` to the identity. Hence inversion is not continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Pointwise

namespace TopologyByExample.ConeDihedral

open TopologyByExample.ConeIntegers

/-! ### Smearing -/

/-- The union of the translates `t ^ q S`, `q ∈ Q N`. -/
def smear (S : Set Pt) (N : ℕ) : Set Pt := {x | ∃ q ∈ Q N, (⟨x.z - q, x.d⟩ : Pt) ∈ S}

theorem smear_piece (L : Set ℤ) (h : DihedralGroup 0) (N : ℕ) :
    smear (piece L h) N = piece (L + Q N) h := by
  ext x
  simp only [smear, piece, mem_ofPred_eq, Set.mem_add]
  constructor
  · rintro ⟨q, hq, hl, rfl⟩
    exact ⟨⟨_, hl, q, hq, by ring⟩, rfl⟩
  · rintro ⟨⟨l, hl, q, hq, hlq⟩, rfl⟩
    exact ⟨q, hq, by rw [← hlq]; simpa using hl, rfl⟩

theorem smear_gadget (L : Set ℤ) (h : DihedralGroup 0) (k N : ℕ) :
    smear (gadget L h k) N = gadget (L + Q N) h k := by
  ext x
  simp only [smear, gadget, mem_ofPred_eq, Set.mem_add]
  constructor
  · rintro ⟨q, hq, a, ha, hl, hd⟩
    exact ⟨a, ha, ⟨_, hl, q, hq, by ring⟩, hd⟩
  · rintro ⟨a, ha, ⟨l, hl, q, hq, hlq⟩, hd⟩
    exact ⟨q, hq, a, ha, by
      have : x.z - q - a.z = l := by linarith
      rw [this]
      exact hl, hd⟩

theorem IsSub.isSub_smear {S : Set Pt} (hS : IsSub S) (N : ℕ) : IsSub (smear S N) := by
  rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
  · rw [smear_piece]
    exact isSub_piece (hL.add_Q N) h
  · rw [smear_gadget]
    exact isSub_gadget (hL.add_Q N) h k

theorem smear_anti (S : Set Pt) {M N : ℕ} (h : M ≤ N) : smear S N ⊆ smear S M := by
  rintro x ⟨q, hq, hx⟩
  exact ⟨q, Q_antitone h hq, hx⟩

theorem mem_smear_of_mem {S : Set Pt} {x : Pt} {N n : ℕ} (hn : N ≤ n)
    (hx : (⟨x.z - 2 ^ n, x.d⟩ : Pt) ∈ S) : x ∈ smear S N :=
  ⟨_, two_pow_mem_Q hn, hx⟩

/-- A pigeonhole principle: if for every `N` some element of a finite set satisfies a property
antitone in `N`, then one element satisfies it for every `N`. -/
theorem exists_forall_of_antitone {α : Type*} {s : Set α} (hs : s.Finite) {P : α → ℕ → Prop}
    (hP : ∀ a M N, M ≤ N → P a N → P a M) (h : ∀ N, ∃ a ∈ s, P a N) : ∃ a ∈ s, ∀ N, P a N := by
  classical
  by_contra hne
  push Not at hne
  choose! f hf using hne
  obtain ⟨a, ha, hPa⟩ := h (hs.toFinset.sup f)
  exact hf a ha (hP a _ _ (Finset.le_sup ((Set.Finite.mem_toFinset hs).2 ha)) hPa)

theorem IsSub.mem_of_forall_mem_smear {S : Set Pt} (hS : IsSub S) {x : Pt}
    (hx : ∀ N, x ∈ smear S N) : x ∈ S := by
  rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
  · simp only [smear_piece] at hx
    exact ⟨iInter_add_Q_subset hL (mem_iInter.2 fun N ↦ (hx N).1), (hx 0).2⟩
  · simp only [smear_gadget] at hx
    obtain ⟨a, -, ha⟩ := exists_forall_of_antitone (finite_fibre (h⁻¹ * x.d))
      (P := fun a N ↦ a ∈ A k ∧ x.z - a.z ∈ L + Q N ∧ x.d = h * a.d)
      (fun a M N hMN ⟨h1, h2, h3⟩ ↦ ⟨h1, Set.add_subset_add_left (Q_antitone hMN) h2, h3⟩)
      fun N ↦ by
        obtain ⟨a, ha, hl, hd⟩ := hx N
        exact ⟨a, ⟨A_antitone (Nat.zero_le k) ha, by rw [hd, inv_mul_cancel_left]⟩, ha, hl, hd⟩
    exact ⟨a, (ha 0).1, iInter_add_Q_subset hL (mem_iInter.2 fun N ↦ (ha N).2.1), (ha 0).2.2⟩

/-! ### The translations `t ^ (-2 ^ n)` converge to the identity -/

/-- A compact set disjoint from a closed set `C` is eventually disjoint from `t ^ (2 ^ n) C`. -/
theorem eventually_notMem {Kc C : Set Pt} (hK : IsCompact Kc) (hC : IsClosed C)
    (hKC : Disjoint Kc C) : ∃ N, ∀ n, N ≤ n → ∀ x ∈ Kc, (⟨x.z - 2 ^ n, x.d⟩ : Pt) ∉ C := by
  classical
  have hsep : ∀ y : Kc, ∃ I : Finset (Set Pt), (∀ S ∈ I, IsSub S) ∧ C ⊆ ⋃₀ (I : Set (Set Pt)) ∧
      y.val ∉ ⋃₀ (I : Set (Set Pt)) :=
    fun y ↦ exists_finset_isSub hC (Set.disjoint_left.1 hKC y.property)
  choose I hIsub hCI hyI using hsep
  -- the closed sets `E y ⊇ C` avoiding `y`
  let E : Kc → Set Pt := fun y ↦ ⋃ S ∈ I y, S
  have hE : ∀ y, IsClosed (E y) := fun y ↦
    isClosed_biUnion_finset fun S hS ↦ IsSub.isClosed (hIsub y S hS)
  have hEsUnion : ∀ y, E y = ⋃₀ (I y : Set (Set Pt)) := fun y ↦ by simp only [sUnion_eq_biUnion,
      SetLike.mem_coe, E]
  obtain ⟨u, hu⟩ := hK.elim_finite_subfamily_closed E hE <| Set.disjoint_left.2 fun x hx hxE ↦
    hyI ⟨x, hx⟩ (by rw [← hEsUnion]; exact mem_iInter.1 hxE ⟨x, hx⟩)
  -- the smeared closed sets
  let F : ℕ → Set Pt := fun N ↦ ⋂ y ∈ u, ⋃ S ∈ I y, smear S N
  have hF : ∀ N, IsClosed (F N) := fun N ↦ isClosed_biInter fun y _ ↦
    isClosed_biUnion_finset fun S hS ↦ (IsSub.isSub_smear (hIsub y S hS) N).isClosed
  have hFanti : Antitone F := fun M N hMN ↦ biInter_mono subset_rfl fun y _ ↦
    biUnion_mono subset_rfl fun S _ ↦ smear_anti S hMN
  obtain ⟨N, hN⟩ := hK.elim_directed_family_closed F hF (Set.disjoint_left.2 fun x hx hxF ↦ by
      refine Set.disjoint_left.1 hu hx (mem_iInter₂.2 fun y hy ↦ ?_)
      obtain ⟨S, hS, hxS⟩ := exists_forall_of_antitone (s := (I y : Set (Set Pt)))
        (Finset.finite_toSet _) (P := fun S N ↦ x ∈ smear S N)
        (fun S M N hMN hx ↦ smear_anti S hMN hx)
        fun N ↦ by
          obtain ⟨S, hS, hxS⟩ := mem_iUnion₂.1 (mem_iInter₂.1 (mem_iInter.1 hxF N) y hy)
          exact ⟨S, hS, hxS⟩
      exact mem_iUnion₂.2 ⟨S, hS, IsSub.mem_of_forall_mem_smear (hIsub y S hS) hxS⟩)
    hFanti.directed_ge
  refine ⟨N, fun n hn x hx hxC ↦ Set.disjoint_left.1 hN hx (mem_iInter₂.2 fun y hy ↦ ?_)⟩
  obtain ⟨S, hS, hxS⟩ := hCI y hxC
  exact mem_iUnion₂.2 ⟨S, hS, mem_smear_of_mem hn hxS⟩

/-- Left translation by `t ^ (-2 ^ n)`. -/
def shift (n : ℕ) : Pt ≃ₜ Pt := mulLeftHomeo ⟨-(2 : ℤ) ^ n, 1⟩

theorem tendsto_shift :
    letI : TopologicalSpace (Pt ≃ₜ Pt) := compactOpenHomeoTopology Pt
    Tendsto shift atTop (𝓝 (Homeomorph.refl Pt)) := by
  let _ : TopologicalSpace (Pt ≃ₜ Pt) := compactOpenHomeoTopology Pt
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro Kc hK U hU hKU
  obtain ⟨N, hN⟩ := eventually_notMem hK hU.isClosed_compl
    (Set.disjoint_left.2 fun x hx hxU ↦ hxU (hKU hx))
  filter_upwards [eventually_ge_atTop N] with n hn x hx
  by_contra hxU
  refine hN n hn x hx ?_
  change (⟨x.z - 2 ^ n, x.d⟩ : Pt) ∉ U
  convert hxU using 2
  change _ = (⟨-(2 : ℤ) ^ n, 1⟩ : Pt) * x
  ext <;> simp [sub_eq_neg_add]

theorem shift_symm_kpt (n : ℕ) : (shift n).symm (kpt n) = 1 := by
  change (⟨-(2 : ℤ) ^ n, 1⟩ : Pt)⁻¹ * kpt n = 1
  ext <;> simp [kpt]

/-- Inversion is not continuous in the compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Pt := by
  rintro ⟨-, hsymm⟩
  let _ : TopologicalSpace (Pt ≃ₜ Pt) := compactOpenHomeoTopology Pt
  have hsymm' : Continuous fun f : Pt ≃ₜ Pt ↦ f.symm := hsymm
  have h := (hsymm'.tendsto (Homeomorph.refl Pt)).comp tendsto_shift
  let W : Set (Pt ≃ₜ Pt) := {f | MapsTo f K ({1}ᶜ)}
  have hW : IsOpen W := isOpen_induced
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_K isClosed_singleton.isOpen_compl)
  have hmem : (Homeomorph.refl Pt).symm ∈ W := fun x hx hx1 ↦ one_notMem_K (by
    rw [← (show x = 1 from hx1)]
    exact hx)
  obtain ⟨n, hn⟩ := (h.eventually_mem (hW.mem_nhds hmem)).exists
  exact hn ⟨n, rfl⟩ (shift_symm_kpt n)

end TopologyByExample.ConeDihedral

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.ConeDihedral.Properties
section _Consolidated_005

/-!
# Homeomorphism-group properties of the cone-dihedral space

The cone-dihedral space `Pt = ℤ × D∞` is uniquely homogeneous (its autohomeomorphisms are
exactly the left translations), compact, `T₁` and not Hausdorff. Its homeomorphism group is
isomorphic to `ℤ × D∞`: countable, nonabelian and not torsion. Inversion is not continuous in the
compact-open topology, and the space, being countable and not discrete, is not countable dense
homogeneous.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.ConeDihedral

/-- The cone-dihedral space is uniquely homogeneous: its autohomeomorphisms are the left
translations. -/
instance : UniquelyHomogeneousSpace Pt := by
  refine ⟨fun x y ↦ ⟨mulLeftHomeo (y * x⁻¹), by simp, fun h hh ↦ ?_⟩⟩
  rw [eq_mulLeftHomeo h]
  rw [eq_mulLeftHomeo h, mulLeftHomeo_apply] at hh
  rw [← hh, mul_inv_cancel_right]

instance : CountableHomeomorphismGroup Pt :=
  HomeoGroups.countable_uniquelyHomogeneous_countableHomeo

/-- The homeomorphism group of the cone-dihedral space is not abelian. -/
theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup Pt := by
  rintro ⟨h⟩
  have := congrArg Pt.d (DFunLike.congr_fun (h (mulLeftHomeo ca) (mulLeftHomeo cs)) 1)
  simp only [ca, cs, Homeomorph.trans_apply, mulLeftHomeo_apply, mul_one, Pt.mul_d, ss_mul_rr,
      zero_add, rr_mul_ss, zero_sub, Int.reduceNeg, ss_inj, reduceCtorEq] at this

/-- Iterating left translation by `ct` from the identity. -/
theorem iterate_mul_ct (n : ℕ) : (mulLeftHomeo ct : Pt → Pt)^[n] 1 = ⟨n, rr 0⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    ext <;> simp [ct, add_comm]

/-- The homeomorphism group of the cone-dihedral space is not torsion. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Pt := by
  rintro ⟨h⟩
  obtain ⟨n, hn, hit⟩ := h (mulLeftHomeo ct)
  have := congrArg Pt.z ((iterate_mul_ct n).symm.trans (congrFun hit 1))
  simp only [id_eq, Pt.one_z, Int.natCast_eq_zero] at this
  omega

/-- The cone-dihedral space is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace Pt :=
  HomeoGroups.countable_not_discrete_not_cdh not_discreteTopology

/-- The cone-dihedral space has more than one point. -/
instance : Nontrivial Pt := ⟨⟨⟨0, 1⟩, ⟨1, 1⟩, by simp⟩⟩

end TopologyByExample.ConeDihedral

end
end _Consolidated_005
