/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Algebra.Order.Ring.Int
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

/-!
# The group `ℤ × D∞` and the gadget of TBE-OP-6246

The underlying set of the space of TBE-OP-6246 is the group `Pt = ℤ × D∞`, where `D∞` is the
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

namespace TopologyByExample.Op6246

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
  simp [filler, one_eq_mk]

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
    simp [filler, one_eq_rr]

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
  · simp [ca, one_eq_rr] at hd
  · simp [caInv, one_eq_rr] at hd
  · simp [cs, one_eq_rr] at hd
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)
  · have := four_pow_pos p
    simp [filler, one_eq_rr] at hd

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
  · simp at hxd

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

end TopologyByExample.Op6246
