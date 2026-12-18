/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.SymmDiff
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.SparseTwin025
import TopologyByExample.Spaces.SparseTwin055
public import TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.SparseTwin057
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndecomposableHomogeneity
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedHomeomorphisms`

Consolidated from 16 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: RealLayeredSpace.lean
section _Consolidated_001

/-!
# Solution wrapper for `RealLayeredSpace`

The space construction and property proofs live in `TopologyByExample.Spaces.RealLayeredSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RealLayeredSpace

open TopologyByExample.Spaces.RealLayeredSpace in
/-- The full homeomorphism group acts sharply transitively and is uncountable. -/
theorem proved : FrontierMined.HomeoGroupsFrontierUncountableUniquelyHomogeneous :=
  ⟨X, inferInstance, not_countableHomeomorphismGroup, unique⟩

end TopologyByExample.OpenProblems.Solutions.RealLayeredSpace

end
end _Consolidated_001

-- Source: TbeOp4909.lean
section _Consolidated_002

/-!
# Solution wrapper for `TbeOp4909`

The space construction and property proofs live in
`TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4909

open TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace in
/-- There is a space of homeomorphism exponent six with discontinuous compact-open composition. -/
theorem proved : FrontierMined.HomeoGroupsFrontierTorsionNotCompactOpenHomeoGroup :=
  ⟨Point, inferInstance, torsion, composition_fails⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4909

end
end _Consolidated_002

-- Source: TbeOp4948.lean
section _Consolidated_003

/-!
# Solution wrapper for `TbeOp4948`

The space construction and property proofs live in
`TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4948

open TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace in
/-- The rational affine plane with the complements of lines as a subbasis is strongly
two-homogeneous and fails strong local homogeneity. -/
public theorem proved : FrontierMined.HomeomorphismGroupsFrontierStrongly2HomNotSlh :=
  let := t1Space
  ⟨Space, inferInstance, inferInstance, stronglyTwoHomogeneousSpace,
    not_stronglyLocallyHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4948

end
end _Consolidated_003

-- Source: TbeOp5018.lean
section _Consolidated_004


/-!
# TBE-OP-5018: a $T_0$ space with torsion homeomorphism group that is not compact-open topological

We prove
`FrontierMined.HomeomorphismGroupsRowMUA2x005TorsionHomeomorphismGroupAndNotCompactOpenHHCD1428`.
The witness is the space of `TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace`: an apex, a
chain of markers whose neighbourhoods are the tails above them, and isolated leaves, whose
homeomorphism group has exponent dividing `6` while composition is not continuous in the
compact-open topology. It remains to check that the space is $T_0$: each leaf is isolated, the tail
above a marker contains that marker and no smaller marker, and it does not contain the apex.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5018

open Set TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
open TopologyByExample.OpenProblems.FrontierMined

private theorem tail_isOpen (m : ℕ) : IsOpen (tail m) := by
  refine ⟨fun j hj ↦ ?_, False.elim⟩
  rintro (_ | k | ⟨k, t⟩) hk
  · exact hk
  · exact Nat.le_trans (show m ≤ j from hj) hk
  · exact Nat.le_trans (show m ≤ j from hj) hk

private theorem leaf_isOpen (i : ℕ) (t : Fin 3) : IsOpen ({Point.leaf i t} : Set Point) :=
  ⟨by simp, by simp⟩

private theorem mark_mem_tail {j m : ℕ} : Point.mark j ∈ tail m ↔ m ≤ j := Iff.rfl

private theorem apex_notMem_tail (m : ℕ) : Point.apex ∉ tail m := id

/-- The space of `TorsionHomeoNonCompactOpenSpace` is $T_0$. -/
theorem t0Space : T0Space Point := by
  refine (t0Space_iff_inseparable Point).2 fun x y hxy ↦ ?_
  have key : ∀ U : Set Point, IsOpen U → (x ∈ U ↔ y ∈ U) := fun U hU ↦ hxy.mem_open_iff hU
  have leaf_case : ∀ (a b : Point) (i : ℕ) (t : Fin 3), a = Point.leaf i t →
      (∀ U : Set Point, IsOpen U → (a ∈ U ↔ b ∈ U)) → a = b := by
    rintro a b i t rfl h
    exact ((h _ (leaf_isOpen i t)).1 rfl).symm
  rcases x with _ | m | ⟨i, t⟩ <;> rcases y with _ | n | ⟨j, s⟩
  · rfl
  · exact ((apex_notMem_tail n) ((key _ (tail_isOpen n)).2 (mark_mem_tail.2 le_rfl))).elim
  · exact (leaf_case _ _ j s rfl fun U hU ↦ (key U hU).symm).symm
  · exact ((apex_notMem_tail m) ((key _ (tail_isOpen m)).1 (mark_mem_tail.2 le_rfl))).elim
  · have h₁ : m ≤ n := mark_mem_tail.1 ((key _ (tail_isOpen m)).1 (mark_mem_tail.2 le_rfl))
    have h₂ : n ≤ m := mark_mem_tail.1 ((key _ (tail_isOpen n)).2 (mark_mem_tail.2 le_rfl))
    rw [le_antisymm h₁ h₂]
  · exact (leaf_case _ _ j s rfl fun U hU ↦ (key U hU).symm).symm
  · exact leaf_case _ _ i t rfl key
  · exact leaf_case _ _ i t rfl key
  · exact leaf_case _ _ i t rfl key

/-- TBE-OP-5018 holds: the space of `TorsionHomeoNonCompactOpenSpace` is a $T_0$ space whose
homeomorphism group is torsion but not a topological group in the compact-open topology. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x005TorsionHomeomorphismGroupAndNotCompactOpenHHCD1428 :=
  ⟨Point, inferInstance, composition_fails, t0Space, torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5018

end
end _Consolidated_004

-- Source: TbeOp5035.lean
section _Consolidated_005

/-!
# TBE-OP-5035: a uniquely homogeneous `T₀` space with uncountable non-abelian homeomorphism group

We prove `HomeomorphismGroupsRowMUA3x022NotCountableHomeomorphismGroupAndNotAbelianHD1A568`:
there exists a uniquely homogeneous `T₀` space whose homeomorphism group is uncountable and
non-abelian.

Witness: an affine-scaled variant of `TopologyByExample.Spaces.RealLayeredSpace`. Points are
pairs `(n, r) : ℤ × ℝ` with the Alexandrov upper-set topology of the partial order
`(n₁, r₁) ≤ (n₂, r₂)` iff `n₁ = n₂ ∧ r₁ ≤ r₂` or `n₁ < n₂ ∧ r₁ + 2^n₁ * cost (n₂ - n₁) ≤ r₂`,
where `cost k = -((4^k - 4) + (3^k - 3) * √2)`. Because `cost (i + j) < cost i + 2^i * cost j`
for all `i, j ≥ 1`, order covers are precisely the boundary pairs
`(n, r) < (n + k, r + 2^n * cost k)`.
Any autohomeomorphism fixing `(0, 0)` preserves all levels, acts by the same continuous increasing
bijection on every level (since `cost 1 = 0`), and commutes with translations by `cost 2` and
`cost 3` (which generate a dense subgroup containing `12` and `6√2`), hence is the identity. The
full affine group `(n, r) ↦ (n + m, 2^m * r + s)` (`ℤ ⋉ ℝ`) acts sharply transitively and is
uncountable and non-abelian.

Adaptation of `TopologyByExample.Spaces.RealLayeredSpace`; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Function
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5035

/-- Level offset function for the affine real layered space. -/
private def cost (k : ℤ) : ℝ :=
  -(((4 : ℝ) ^ k - 4) + ((3 : ℝ) ^ k - 3) * Real.sqrt 2)

private theorem subcost {i j : ℤ} (hi : 0 < i) (hj : 0 < j) :
    cost (i + j) < cost i + (2 : ℝ) ^ i * cost j := by
  unfold cost
  have h2i_pos : (0 : ℝ) < (2 : ℝ) ^ i := by positivity
  have h2i_ge1 : (1 : ℝ) ≤ (2 : ℝ) ^ i := by
    have := zpow_le_zpow_right₀ (show (1 : ℝ) ≤ 2 by norm_num) (show (0 : ℤ) ≤ i by omega)
    simpa only [Nat.one_lt_ofNat, one_le_zpow_iff_right₀, ge_iff_le, zpow_ofNat,
        pow_zero] using this
  have h4j_ge1 : (1 : ℝ) ≤ (4 : ℝ) ^ j := by
    have := zpow_le_zpow_right₀ (show (1 : ℝ) ≤ 4 by norm_num) (show (0 : ℤ) ≤ j by omega)
    simpa only [Nat.one_lt_ofNat, one_le_zpow_iff_right₀, ge_iff_le, zpow_ofNat,
        pow_zero] using this
  have h3j_ge1 : (1 : ℝ) ≤ (3 : ℝ) ^ j := by
    have := zpow_le_zpow_right₀ (show (1 : ℝ) ≤ 3 by norm_num) (show (0 : ℤ) ≤ j by omega)
    simpa only [Nat.one_lt_ofNat, one_le_zpow_iff_right₀, ge_iff_le, zpow_ofNat,
        pow_zero] using this
  have h23i : (2 : ℝ) ^ i ≤ (3 : ℝ) ^ i := by
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (show (0 : ℤ) ≤ i by omega)
    simpa only [zpow_natCast] using pow_le_pow_left₀ (by norm_num) (show (2 : ℝ) ≤ 3 by norm_num) n
  have h4pow : (4 : ℝ) ^ i = (2 : ℝ) ^ i * (2 : ℝ) ^ i := by
    rw [show (4 : ℝ) = 2 * 2 by norm_num, mul_zpow]
  have h4ij : (4 : ℝ) ^ (i + j) = (4 : ℝ) ^ i * (4 : ℝ) ^ j := zpow_add₀ (by norm_num) i j
  have h3ij : (3 : ℝ) ^ (i + j) = (3 : ℝ) ^ i * (3 : ℝ) ^ j := zpow_add₀ (by norm_num) i j
  have hrat : ((4 : ℝ) ^ i - 4) + (2 : ℝ) ^ i * ((4 : ℝ) ^ j - 4) < (4 : ℝ) ^ (i + j) - 4 := by
    rw [h4ij, h4pow]
    have h1 : 0 ≤ ((2 : ℝ) ^ i - 1) * ((4 : ℝ) ^ j - 1) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith
  have hirr : ((3 : ℝ) ^ i - 3) + (2 : ℝ) ^ i * ((3 : ℝ) ^ j - 3) < (3 : ℝ) ^ (i + j) - 3 := by
    rw [h3ij]
    have h1 : 0 ≤ ((3 : ℝ) ^ i - (2 : ℝ) ^ i) * ((3 : ℝ) ^ j - 1) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith
  have hsq : 0 < Real.sqrt 2 := Real.sqrt_pos.2 (by norm_num)
  nlinarith

/-- Points of the affine real layered space. -/
private structure X where
  n : ℤ
  r : ℝ

private theorem extX {x y : X} (h : x.n = y.n) (h' : x.r = y.r) : x = y := by
  cases x; cases y; simp_all only

private instance : PartialOrder X where
  le x y := (x.n = y.n ∧ x.r ≤ y.r) ∨ (x.n < y.n ∧ x.r + (2 : ℝ) ^ x.n * cost (y.n - x.n) ≤ y.r)
  le_refl _ := Or.inl ⟨rfl, le_rfl⟩
  le_trans x y z h k := by
    rcases h with ⟨hn, hr⟩ | ⟨hn, hr⟩ <;> rcases k with ⟨kn, kr⟩ | ⟨kn, kr⟩
    · exact Or.inl ⟨hn.trans kn, hr.trans kr⟩
    · exact Or.inr ⟨hn ▸ kn, by rw [hn]; linarith⟩
    · exact Or.inr ⟨kn ▸ hn, by rw [← kn]; linarith⟩
    · have hs := subcost (i := y.n - x.n) (j := z.n - y.n) (by omega) (by omega)
      rw [show y.n - x.n + (z.n - y.n) = z.n - x.n by omega] at hs
      have h2x : (0 : ℝ) < (2 : ℝ) ^ x.n := by positivity
      have h2y : (2 : ℝ) ^ y.n = (2 : ℝ) ^ x.n * (2 : ℝ) ^ (y.n - x.n) := by
        rw [← zpow_add₀ (by norm_num), show x.n + (y.n - x.n) = y.n by omega]
      rw [h2y] at kr
      exact Or.inr ⟨hn.trans kn, by nlinarith⟩
  le_antisymm x y h k := by
    rcases h with ⟨hn, hr⟩ | ⟨hn, hr⟩ <;> rcases k with ⟨kn, kr⟩ | ⟨kn, kr⟩
    · exact extX hn (le_antisymm hr kr)
    all_goals omega

private instance : TopologicalSpace X := Topology.upperSet X
private instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem mono_of_homeo (f : X ≃ₜ X) : Monotone f := fun _ _ h ↦
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private def Cover (x y : X) : Prop := x ≤ y ∧ x ≠ y ∧ ∀ z, x ≤ z → z ≤ y → z = x ∨ z = y

private theorem grades {x y : X} (h : x ≤ y) : x.n ≤ y.n := by
  rcases h with ⟨h, _⟩ | ⟨h, _⟩ <;> omega

private theorem boundary {x y : X} (hn : x.n < y.n)
    (hr : x.r + (2 : ℝ) ^ x.n * cost (y.n - x.n) = y.r) : Cover x y := by
  refine ⟨Or.inr ⟨hn, hr.le⟩, fun h ↦ hn.ne (congrArg X.n h), ?_⟩
  intro z hxz hzy
  rcases hxz with ⟨a, b⟩ | ⟨a, b⟩ <;> rcases hzy with ⟨c, d⟩ | ⟨c, d⟩
  · omega
  · exact Or.inl (extX a.symm (by rw [← a] at d; linarith))
  · exact Or.inr (extX c (by rw [c] at b; linarith))
  · have hs := subcost (i := z.n - x.n) (j := y.n - z.n) (by omega) (by omega)
    rw [show z.n - x.n + (y.n - z.n) = y.n - x.n by omega] at hs
    have h2x : (0 : ℝ) < (2 : ℝ) ^ x.n := by positivity
    have h2z : (2 : ℝ) ^ z.n = (2 : ℝ) ^ x.n * (2 : ℝ) ^ (z.n - x.n) := by
      rw [← zpow_add₀ (by norm_num), show x.n + (z.n - x.n) = z.n by omega]
    rw [h2z] at d
    nlinarith

private theorem cover_grade {x y : X} (h : Cover x y) : x.n < y.n := by
  rcases h.1 with ⟨hn, hr⟩ | ⟨hn, _⟩
  · have hlt : x.r < y.r := lt_of_le_of_ne hr fun he ↦ h.2.1 (extX hn he)
    let z : X := ⟨x.n, (x.r + y.r) / 2⟩
    have hxz : x ≤ z := Or.inl ⟨rfl, by dsimp only [z]; linarith⟩
    have hzy : z ≤ y := Or.inl ⟨hn, by dsimp only [z]; linarith⟩
    rcases h.2.2 z hxz hzy with he | he <;>
      have := congrArg X.r he <;> dsimp [z] at this <;> linarith
  · exact hn

private theorem map_cover (f : X ≃ₜ X) {x y : X} (h : Cover x y) : Cover (f x) (f y) := by
  refine ⟨mono_of_homeo f h.1, f.injective.ne h.2.1, ?_⟩
  intro z hxz hzy
  have h₁ : x ≤ f.symm z := by simpa only [
      Homeomorph.symm_apply_apply] using mono_of_homeo f.symm hxz
  have h₂ : f.symm z ≤ y := by simpa only [
      Homeomorph.symm_apply_apply] using mono_of_homeo f.symm hzy
  rcases h.2.2 _ h₁ h₂ with h | h
  · exact Or.inl (by simpa only [Homeomorph.apply_symm_apply] using congrArg f h)
  · exact Or.inr (by simpa only [Homeomorph.apply_symm_apply] using congrArg f h)

private theorem diff_grade (f : X ≃ₜ X) {x y : X} (h : x ≤ y) (hn : x.n < y.n) :
    (f x).n < (f y).n := by
  let z : X := ⟨y.n, x.r + (2 : ℝ) ^ x.n * cost (y.n - x.n)⟩
  have hc : Cover x z := boundary hn rfl
  have hzy : z ≤ y := by
    obtain h | h := h
    · omega
    · exact Or.inl ⟨rfl, h.2⟩
  exact (cover_grade (map_cover _ hc)).trans_le (grades (mono_of_homeo f hzy))

private theorem same_grade (f : X ≃ₜ X) {x y : X} (hn : x.n = y.n) : (f x).n = (f y).n := by
  have aux {a b : X} (he : a.n = b.n) (h : a ≤ b) : (f a).n = (f b).n := by
    apply le_antisymm (grades (mono_of_homeo f h))
    by_contra! hlt
    have hh := diff_grade f.symm (mono_of_homeo f h) hlt
    simp only [Homeomorph.symm_apply_apply, he, lt_self_iff_false] at hh
  rcases le_total x.r y.r with hr | hr
  · exact aux hn (Or.inl ⟨hn, hr⟩)
  · exact (aux hn.symm (Or.inl ⟨hn.symm, hr⟩)).symm

private def level (f : X ≃ₜ X) (n : ℤ) : ℤ := (f ⟨n, 0⟩).n

private theorem map_grade (f : X ≃ₜ X) (x : X) : (f x).n = level f x.n :=
  same_grade f (y := ⟨x.n, 0⟩) rfl

private theorem level_mono (f : X ≃ₜ X) : StrictMono (level f) := by
  intro m n h
  let a : X := ⟨m, 0⟩
  let b : X := ⟨n, (2 : ℝ) ^ m * cost (n - m)⟩
  have hab : a ≤ b := Or.inr ⟨h, by simp only [zero_add, Std.le_refl, b, a]⟩
  simpa only [map_grade f] using diff_grade f hab h

private def levels (f : X ≃ₜ X) : ℤ ≃o ℤ where
  toFun := level f
  invFun := level f.symm
  left_inv n := by
    have h := map_grade f.symm (f ⟨n, 0⟩)
    simpa only [level, Homeomorph.symm_apply_apply] using h.symm
  right_inv n := by
    have h := map_grade f (f.symm ⟨n, 0⟩)
    simpa only [level, Homeomorph.apply_symm_apply] using h.symm
  map_rel_iff' := (level_mono f).le_iff_le

private def base : X := ⟨0, 0⟩

private theorem fix_height (f : X ≃ₜ X) (hf : f base = base) (x : X) : (f x).n = x.n := by
  have add (n : ℤ) : level f (n + 1) = level f n + 1 := by
    change (levels f) (n + 1) = (levels f) n + 1
    simpa only [Order.succ_eq_add_one] using (levels f).map_succ n
  rw [map_grade]
  generalize x.n = n
  induction n using Int.inductionOn' with
  | b => exact 0
  | zero => exact congrArg X.n hf
  | succ n _ ih => rw [add, ih]
  | pred n _ ih =>
    have hh := add (n - 1)
    simp only [sub_add_cancel] at hh
    omega

private theorem boundary_eq {x y : X} (hc : Cover x y) :
    x.r + (2 : ℝ) ^ x.n * cost (y.n - x.n) = y.r := by
  have hn := cover_grade hc
  let z : X := ⟨y.n, x.r + (2 : ℝ) ^ x.n * cost (y.n - x.n)⟩
  have hxz : x ≤ z := Or.inr ⟨hn, le_rfl⟩
  have hzy : z ≤ y := by
    obtain h | h := hc.1
    · omega
    · exact Or.inl ⟨rfl, h.2⟩
  rcases hc.2.2 z hxz hzy with h | h
  · exact (hn.ne (congrArg X.n h).symm).elim
  · exact congrArg X.r h

private def row (f : X ≃ₜ X) (n : ℤ) (r : ℝ) : ℝ := (f ⟨n, r⟩).r

private theorem transport (f : X ≃ₜ X) (hf : f base = base) (n k : ℤ) (r : ℝ) (hk : 0 < k) :
    row f n r + (2 : ℝ) ^ n * cost k = row f (n + k) (r + (2 : ℝ) ^ n * cost k) := by
  let a : X := ⟨n, r⟩
  let b : X := ⟨n + k, r + (2 : ℝ) ^ n * cost k⟩
  have hc : Cover a b := boundary (by dsimp [a, b]; omega) (by simp [a, b])
  have h := boundary_eq (map_cover f hc)
  simpa [fix_height f hf _, a, b, row] using h

private theorem rows_eq (f : X ≃ₜ X) (hf : f base = base) (n : ℤ) : row f n = row f 0 := by
  have hcost1 : cost 1 = 0 := by norm_num [cost]
  have add (n : ℤ) : row f (n + 1) = row f n := by
    funext r
    have h := transport f hf n 1 r (by decide)
    rw [hcost1, mul_zero, add_zero, add_zero] at h
    exact h.symm
  induction n using Int.inductionOn' with
  | b => exact 0
  | zero => rfl
  | succ n _ ih => rw [add, ih]
  | pred n _ ih =>
    have h := add (n - 1)
    simp only [sub_add_cancel] at h
    exact h.symm.trans ih

private theorem row_cont (f : X ≃ₜ X) (hf : f base = base) : Continuous (row f 0) := by
  have hm : StrictMono (row f 0) := by
    intro x y hxy
    let a : X := ⟨0, x⟩
    let b : X := ⟨0, y⟩
    have hab : a ≤ b := Or.inl ⟨rfl, hxy.le⟩
    have hn : (f a).n = (f b).n := (fix_height f hf a).trans (fix_height f hf b).symm
    have h₁ : (f a).r ≤ (f b).r := by
      rcases mono_of_homeo f hab with h | h
      · exact h.2
      · omega
    exact h₁.lt_of_ne fun hr ↦ hxy.ne (congrArg X.r (f.injective (extX hn hr)))
  have hs : Surjective (row f 0) := by
    intro y
    obtain ⟨x, hx⟩ := f.surjective (⟨0, y⟩ : X)
    have hn : x.n = 0 := (fix_height f hf x).symm.trans (congrArg X.n hx)
    exact ⟨x.r, by simpa only [row, ← hn] using congrArg X.r hx⟩
  exact (hm.orderIsoOfSurjective _ hs).continuous

private theorem fix_row (f : X ≃ₜ X) (hf : f base = base) : row f 0 = id := by
  let g := row f 0
  let H : AddSubgroup ℝ := {
    carrier := {d | ∀ t, g (t + d) = g t + d}
    zero_mem' := by simp only [mem_ofPred_eq, add_zero, implies_true]
    add_mem' := by
      intro d e hd he t
      change g (t + (d + e)) = g t + (d + e)
      rw [← add_assoc, he, hd, add_assoc]
    neg_mem' := by
      intro d hd t
      have hh := hd (t + -d)
      simp only [neg_add_cancel_right] at hh
      linarith }
  have hc (k : ℤ) (hk : 0 < k) : cost k ∈ H := by
    intro t
    have h := transport f hf 0 k t hk
    simpa only [g, zero_add, zpow_zero, one_mul, rows_eq f hf k] using h.symm
  have hc2 : (12 : ℝ) + 6 * Real.sqrt 2 ∈ H := by
    have := H.neg_mem (hc 2 (by decide))
    convert this using 1
    norm_num [cost]
  have hc3 : (60 : ℝ) + 24 * Real.sqrt 2 ∈ H := by
    have := H.neg_mem (hc 3 (by decide))
    convert this using 1
    norm_num [cost]
  have h12 : (12 : ℝ) ∈ H := by
    have := H.sub_mem hc3 (H.nsmul_mem hc2 4)
    convert this using 1
    ring
  have h6s : 6 * Real.sqrt 2 ∈ H := by
    have := H.sub_mem (H.nsmul_mem hc2 5) hc3
    convert this using 1
    ring
  have hirr : Irrational ((6 * Real.sqrt 2) / 12) := by
    have heq : (6 * Real.sqrt 2) / 12 = Real.sqrt 2 * ((1 / 2 : ℚ) : ℝ) := by
      push_cast; ring
    rw [heq]
    exact irrational_sqrt_two.mul_ratCast (by norm_num)
  have hd : Dense (H : Set ℝ) :=
    (dense_addSubgroupClosure_pair_iff.mpr hirr).mono
      ((AddSubgroup.closure_le H).mpr (pair_subset h6s h12))
  apply Continuous.ext_on hd (row_cont f hf) continuous_id
  intro t ht
  have hh := (show ∀ r, g (r + t) = g r + t from ht) 0
  have hg : g 0 = 0 := congrArg X.r hf
  simpa only [id_eq, zero_add, hg] using hh

private theorem fixes (f : X ≃ₜ X) (hf : f base = base) (x : X) : f x = x := by
  apply extX (fix_height f hf x)
  change row f x.n x.r = x.r
  rw [rows_eq f hf, fix_row f hf]
  rfl

private theorem cont_of_mono {f : X → X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

private def affF (m : ℤ) (s : ℝ) (x : X) : X := ⟨x.n + m, (2 : ℝ) ^ m * x.r + s⟩

private theorem aff_mono (m : ℤ) (s : ℝ) : Monotone (affF m s) := by
  intro x y h
  have h2m : (0 : ℝ) < (2 : ℝ) ^ m := by positivity
  rcases h with ⟨hn, hr⟩ | ⟨hn, hr⟩
  · exact Or.inl ⟨by simp only [affF, hn], by dsimp only [affF]; nlinarith⟩
  · refine Or.inr ⟨by dsimp only [affF]; omega, ?_⟩
    dsimp only [affF]
    rw [show y.n + m - (x.n + m) = y.n - x.n by omega,
      show (2 : ℝ) ^ (x.n + m) = (2 : ℝ) ^ m * (2 : ℝ) ^ x.n by
        rw [add_comm, zpow_add₀ (by norm_num)]]
    nlinarith

private def aff (m : ℤ) (s : ℝ) : X ≃ₜ X where
  toFun := affF m s
  invFun := affF (-m) (-((2 : ℝ) ^ (-m) * s))
  left_inv x := extX (by simp only [affF, add_neg_cancel_right, zpow_neg]) (by
    dsimp only [affF]
    rw [mul_add, ← mul_assoc, ← zpow_add₀ (by norm_num), neg_add_cancel, zpow_zero, one_mul]
    ring)
  right_inv x := extX (by simp only [affF, zpow_neg, neg_add_cancel_right]) (by
    dsimp only [affF]
    rw [mul_add, mul_neg, ← mul_assoc, ← mul_assoc, ← zpow_add₀ (by norm_num), add_neg_cancel,
      zpow_zero, one_mul]
    ring)
  continuous_toFun := cont_of_mono (aff_mono _ _)
  continuous_invFun := cont_of_mono (aff_mono _ _)

private def visit (x : X) : X ≃ₜ X := aff x.n x.r

private theorem visit_base (x : X) : visit x base = x :=
  extX (by simp [visit, aff, affF, base]) (by simp [visit, aff, affF, base])

private theorem unique : UniquelyHomogeneousSpace X := by
  refine ⟨fun x y ↦ ⟨(visit x).symm.trans (visit y), ?_, ?_⟩⟩
  · change visit y ((visit x).symm x) = y
    have hh : (visit x).symm x = base := (visit x).symm_apply_eq.mpr (visit_base x).symm
    rw [hh, visit_base]
  · intro g hg
    let f := ((visit x).trans g).trans (visit y).symm
    have hf : f base = base := by
      change (visit y).symm (g (visit x base)) = base
      rw [visit_base, hg]
      exact (visit y).symm_apply_eq.mpr (visit_base y).symm
    apply Homeomorph.ext
    intro z
    have h := fixes f hf ((visit x).symm z)
    simpa [f] using congrArg (visit y) h

private theorem t0Space : T0Space X :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

private theorem not_countable : ¬CountableHomeomorphismGroup X := by
  intro h
  have _ := h.out
  have hinj : Injective (fun r : ℝ ↦ aff 0 r) := by
    intro r s he
    simpa [aff, affF, base] using congrArg (fun g : X ≃ₜ X ↦ (g base).r) he
  exact (_root_.not_countable (α := ℝ)) hinj.countable

private theorem not_abelian : ¬AbelianHomeomorphismGroup X := by
  intro h
  have hcomm := congrArg (fun g : X ≃ₜ X ↦ (g base).r) (h.out (aff 1 0) (aff 0 1))
  change (aff 0 1 (aff 1 0 base)).r = (aff 1 0 (aff 0 1 base)).r at hcomm
  norm_num [aff, affF, base] at hcomm

/-- Solution to TBE-OP-5035. -/
theorem proved : HomeomorphismGroupsRowMUA3x022NotCountableHomeomorphismGroupAndNotAbelianHD1A568 :=
  ⟨X, inferInstance, not_abelian, not_countable, t0Space, unique⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5035

end
end _Consolidated_005

-- Source: TbeOp5043.lean
section _Consolidated_006

/-!
# Solution to TBE-OP-5043

Resolves `HomeomorphismGroupsRowMUA3x030HomogeneousAndNotBihomogeneousAndMetrizable` in the
affirmative by constructing a metrizable, homogeneous, non-bihomogeneous orbit space
`IrrationalShiftOrbit.Space` inside the separable metrizable space
`Y = (ℤ → C(ℝ, ℝ)) × (AddCircle 1 × AddCircle 1)`.

* Let `t : ℕ → ℕ` be a rapidly growing sequence of integers with `dist (√2 * t j) ℤ < 1 / (j + 2)`
  (via Dirichlet's pigeonhole principle).
* Define `F₀ : ℤ → C(ℝ, ℝ)` recursively so that `F₀ k = 0` for `k ≤ 0`, `F₀ 1` drops to
  `1 / (j + 2)` on `[t j - j, t j + j]` and equals `1` outside `(t j - j - 1, t j + j + 1)`, and
  for `k ≥ 2`, `F₀ k` copies `F₀ (k - 1) (· - t j)` on `[t j - j, t j + j]`.
* The space `Space` is the orbit of `(F₀, 0, 0)` under the commuting group of ambient
  homeomorphisms `Sⁿ ∘ Tₛ` (shifting the `ℤ`-index by `n` and translating `ℝ` by `s` together with
  the irrational flow `(s, √2 s) mod 1` on `AddCircle 1 × AddCircle 1`).
* `Space` is metrizable (subspace of `Y`) and homogeneous (an orbit of ambient homeomorphisms).
* Every continuous path in `Space` lifts via the irrational flow on `𝕋²` to a bounded real
  parameter `t(s)`, forcing the level `n` to be constant; thus the orbits `Pₙ` of `Tₛ` are the
  exact path-components of `Space`.
* By construction `P₁ ⊆ closure P₀` (along `t j`) while `P₀ ∩ closure P₁ = ∅` (since `F(1)(0) = 0`
  on `P₁` and `> 0` on `P₀`), so no autohomeomorphism can swap a point of `P₀` with a point of `P₁`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5043

open Set Filter Topology Function
open TopologyByExample.OpenProblems.FrontierMined

namespace IrrationalShiftOrbit

/-- Pigeonhole lemma: for any `B ≥ 1` and `N ≥ 1`, there exist `q ≥ B` and `p : ℤ` such that
`|√2 * q - p| < 1 / N`. -/
theorem exists_dirichlet_step (B N : ℕ) (_hB : 1 ≤ B) (hN : 1 ≤ N) :
    ∃ (q : ℕ) (p : ℤ), B ≤ q ∧ |Real.sqrt 2 * (q : ℝ) - (p : ℝ)| < 1 / (N : ℝ) := by
  let f : Fin (N + 1) → Fin N := fun i ↦
    ⟨Nat.floor ((N : ℝ) * Int.fract (Real.sqrt 2 * ((i.val * B : ℕ) : ℝ))), by
      have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
      have hlt : (N : ℝ) * Int.fract (Real.sqrt 2 * ((i.val * B : ℕ) : ℝ)) < (N : ℝ) := by
        have h1 := Int.fract_lt_one (Real.sqrt 2 * ((i.val * B : ℕ) : ℝ))
        nlinarith
      exact (Nat.floor_lt (by positivity)).2 hlt⟩
  have hcard : Fintype.card (Fin N) < Fintype.card (Fin (N + 1)) := by simp only [Fintype.card_fin,
      lt_add_iff_pos_right, Order.lt_one_iff]
  obtain ⟨i, j, hij, hfeq⟩ := Fintype.exists_ne_map_eq_of_card_lt f hcard
  wlog hlt : i.val < j.val generalizing i j
  · exact this j i hij.symm hfeq.symm (by omega)
  let a : ℕ := i.val * B
  let b : ℕ := j.val * B
  let q : ℕ := (j.val - i.val) * B
  have hqB : B ≤ q := by
    have : 1 ≤ j.val - i.val := by omega
    simpa only [ge_iff_le, one_mul] using Nat.mul_le_mul_right B this
  have hqeq : (q : ℝ) = (b : ℝ) - (a : ℝ) := by
    have hle : a ≤ b := Nat.mul_le_mul_right B hlt.le
    have : q = b - a := by dsimp only [q, b, a]; exact Nat.sub_mul j.val i.val B
    rw [this, Nat.cast_sub hle]
  let xi : ℝ := Real.sqrt 2 * (a : ℝ)
  let xj : ℝ := Real.sqrt 2 * (b : ℝ)
  have hfl : Nat.floor ((N : ℝ) * Int.fract xi) = Nat.floor ((N : ℝ) * Int.fract xj) :=
    congrArg Fin.val hfeq
  have hNpos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have h1 : (Nat.floor ((N : ℝ) * Int.fract xi) : ℝ) ≤ (N : ℝ) * Int.fract xi :=
    Nat.floor_le (by positivity)
  have h2 : (N : ℝ) * Int.fract xi < (Nat.floor ((N : ℝ) * Int.fract xi) : ℝ) + 1 :=
    Nat.lt_floor_add_one _
  have h3 : (Nat.floor ((N : ℝ) * Int.fract xj) : ℝ) ≤ (N : ℝ) * Int.fract xj :=
    Nat.floor_le (by positivity)
  have h4 : (N : ℝ) * Int.fract xj < (Nat.floor ((N : ℝ) * Int.fract xj) : ℝ) + 1 :=
    Nat.lt_floor_add_one _
  rw [hfl] at h1 h2
  have hdiff : |(N : ℝ) * (Int.fract xj - Int.fract xi)| < 1 := by
    rw [abs_lt]
    constructor <;> linarith
  rw [abs_mul, abs_of_pos hNpos] at hdiff
  let p : ℤ := ⌊xj⌋ - ⌊xi⌋
  refine ⟨q, p, hqB, ?_⟩
  have hval : Real.sqrt 2 * (q : ℝ) - (p : ℝ) = Int.fract xj - Int.fract xi := by
    rw [hqeq]
    simp only [p, xj, xi, Int.cast_sub, Int.fract]
    ring
  rw [hval, lt_div_iff₀ hNpos]
  linarith

/-- Rapidly growing sequence `tSeq j` of positive integers with
`dist (√2 * tSeq j, ℤ) < 1 / (j + 2)`. -/
noncomputable def dirichletSeq : ℕ → ℕ × ℤ :=
  Nat.rec
    (let h := exists_dirichlet_step 64 2 (by omega) (by omega)
     (Classical.choose h, Classical.choose (Classical.choose_spec h)))
    (fun j cur ↦
      let h := exists_dirichlet_step (cur.1 + 2 * j + 10) (j + 3) (by omega) (by omega)
      (Classical.choose h, Classical.choose (Classical.choose_spec h)))

/-- The integer shift `tSeq j`. -/
noncomputable def tSeq (j : ℕ) : ℕ := (dirichletSeq j).1

/-- The nearest integer to `√2 * tSeq j`. -/
noncomputable def pSeq (j : ℕ) : ℤ := (dirichletSeq j).2

private theorem tSeq_zero_ge : 64 ≤ tSeq 0 :=
  (Classical.choose_spec (Classical.choose_spec
    (exists_dirichlet_step 64 2 (by omega) (by omega)))).1

private theorem tSeq_step_ge (j : ℕ) : tSeq j + 2 * j + 10 ≤ tSeq (j + 1) :=
  (Classical.choose_spec (Classical.choose_spec
    (exists_dirichlet_step ((dirichletSeq j).1 + 2 * j + 10) (j + 3) (by omega) (by omega)))).1

private theorem dirichlet_approx (j : ℕ) :
    |Real.sqrt 2 * (tSeq j : ℝ) - (pSeq j : ℝ)| < 1 / ((j + 2 : ℕ) : ℝ) := by
  cases j with
  | zero =>
    exact (Classical.choose_spec (Classical.choose_spec
      (exists_dirichlet_step 64 2 (by omega) (by omega)))).2
  | succ k =>
    exact (Classical.choose_spec (Classical.choose_spec
      (exists_dirichlet_step ((dirichletSeq k).1 + 2 * k + 10) (k + 3) (by omega) (by omega)))).2

/-- Left outer endpoint `tSeq j - j - 1` of the `j`-th bump interval. -/
noncomputable def Lpt (j : ℕ) : ℝ := (tSeq j : ℝ) - (j : ℝ) - 1

/-- Right outer endpoint `tSeq j + j + 1` of the `j`-th bump interval. -/
noncomputable def Rpt (j : ℕ) : ℝ := (tSeq j : ℝ) + (j : ℝ) + 1

private theorem tSeq_ge_linear (j : ℕ) : 2 * j + 64 ≤ tSeq j := by
  induction j with
  | zero => simpa only [mul_zero, zero_add] using tSeq_zero_ge
  | succ k ih =>
    have hstep := tSeq_step_ge k
    omega

private theorem Rpt_add_four_lt_Lpt_succ (j : ℕ) : Rpt j + 4 ≤ Lpt (j + 1) := by
  have hstep : ((tSeq j + 2 * j + 10 : ℕ) : ℝ) ≤ (tSeq (j + 1) : ℝ) := by
    exact_mod_cast tSeq_step_ge j
  simp only [Rpt, Lpt, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one] at hstep ⊢
  linarith

private theorem Rpt_lt_Lpt_of_lt {i j : ℕ} (hij : i < j) : Rpt i + 4 ≤ Lpt j := by
  induction j with
  | zero => omega
  | succ k ih =>
    rcases Nat.lt_or_eq_of_le (Nat.lt_succ_iff.1 hij) with hlt | rfl
    · have h1 := ih hlt
      have h2 := Rpt_add_four_lt_Lpt_succ k
      have hLR : Lpt k ≤ Rpt k := by
        simp only [Lpt, Rpt]; linarith
      linarith
    · exact Rpt_add_four_lt_Lpt_succ i

private theorem Lpt_gt_succ (j : ℕ) : (j : ℝ) + 1 < Lpt j := by
  have h := tSeq_ge_linear j
  have h' : ((2 * j + 64 : ℕ) : ℝ) ≤ (tSeq j : ℝ) := by exact_mod_cast h
  simp only [Lpt, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat] at h' ⊢
  linarith

/-- Piecewise-linear tent function supported in `(Lpt j, Rpt j)` and equal to `1` on
`[tSeq j - j, tSeq j + j]`. -/
noncomputable def tent (j : ℕ) (x : ℝ) : ℝ :=
  max 0 (min 1 (min (x - Lpt j) (Rpt j - x)))

private theorem continuous_tent (j : ℕ) : Continuous (tent j) := by
  unfold tent
  fun_prop

private theorem tent_nonneg (j : ℕ) (x : ℝ) : 0 ≤ tent j x :=
  le_max_left _ _

private theorem tent_le_one (j : ℕ) (x : ℝ) : tent j x ≤ 1 :=
  max_le (by norm_num) (min_le_left _ _)

private theorem tent_eq_zero_of_not_mem {j : ℕ} {x : ℝ} (hx : x ∉ Ioo (Lpt j) (Rpt j)) :
    tent j x = 0 := by
  simp only [mem_Ioo, not_and_or, not_lt] at hx
  unfold tent
  rcases hx with hle | hge
  · have : min 1 (min (x - Lpt j) (Rpt j - x)) ≤ 0 :=
      (min_le_right _ _).trans ((min_le_left _ _).trans (by linarith))
    exact max_eq_left this
  · have : min 1 (min (x - Lpt j) (Rpt j - x)) ≤ 0 :=
      (min_le_right _ _).trans ((min_le_right _ _).trans (by linarith))
    exact max_eq_left this

private theorem tent_eq_one_of_mem_inner {j : ℕ} {x : ℝ}
    (h1 : (tSeq j : ℝ) - (j : ℝ) ≤ x) (h2 : x ≤ (tSeq j : ℝ) + (j : ℝ)) :
    tent j x = 1 := by
  unfold tent Lpt Rpt
  have ha : 1 ≤ x - ((tSeq j : ℝ) - (j : ℝ) - 1) := by linarith
  have hb : 1 ≤ (tSeq j : ℝ) + (j : ℝ) + 1 - x := by linarith
  have hc : 1 ≤ min (x - ((tSeq j : ℝ) - (j : ℝ) - 1))
      ((tSeq j : ℝ) + (j : ℝ) + 1 - x) := le_min ha hb
  rw [min_eq_left hc, max_eq_right (by norm_num)]

private theorem interval_disjoint {i j : ℕ} {x : ℝ}
    (hi : x ∈ Ioo (Lpt i) (Rpt i)) (hj : x ∈ Ioo (Lpt j) (Rpt j)) : i = j := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have := Rpt_lt_Lpt_of_lt hlt; linarith [hi.2, hj.1]
  · have := Rpt_lt_Lpt_of_lt hgt; linarith [hj.2, hi.1]

open Classical in
/-- Base function `F₀(1)`: equals `1 / (j + 2)` on `[tSeq j - j, tSeq j + j]` and `1` outside
the disjoint bump intervals `(Lpt j, Rpt j)`. -/
noncomputable def baseFn (x : ℝ) : ℝ :=
  if h : ∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j) then
    let j := Classical.choose h
    (1 - tent j x) + tent j x * (1 / ((j + 2 : ℕ) : ℝ))
  else 1

open Classical in
/-- Recursive step building `F₀(k + 1)` from `F₀(k)` by pasting shifted copies on each bump. -/
noncomputable def stepFn (g : ℝ → ℝ) (x : ℝ) : ℝ :=
  if h : ∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j) then
    let j := Classical.choose h
    (1 - tent j x) + tent j x * g (x - (tSeq j : ℝ))
  else 1

/-- Positive-level sequence `posFn n` (`posFn 0 = baseFn`, `posFn (n + 1) = stepFn (posFn n)`). -/
noncomputable def posFn : ℕ → ℝ → ℝ
  | 0 => baseFn
  | n + 1 => stepFn (posFn n)

private theorem baseFn_eq_on {j : ℕ} {x : ℝ} (hx : x ∈ Ioo (Lpt j) (Rpt j)) :
    baseFn x = (1 - tent j x) + tent j x * (1 / ((j + 2 : ℕ) : ℝ)) := by
  classical
  have hex : ∃ i : ℕ, x ∈ Ioo (Lpt i) (Rpt i) := ⟨j, hx⟩
  simp only [baseFn, hex, ↓reduceDIte]
  have hcho : Classical.choose hex = j := interval_disjoint (Classical.choose_spec hex) hx
  rw [hcho]

private theorem baseFn_eq_one {x : ℝ} (hx : ∀ j : ℕ, x ∉ Ioo (Lpt j) (Rpt j)) :
    baseFn x = 1 := by
  classical
  have hnot : ¬∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j) := by
    rintro ⟨j, hj⟩; exact hx j hj
  simp only [baseFn, hnot, ↓reduceDIte]

private theorem stepFn_eq_on (g : ℝ → ℝ) {j : ℕ} {x : ℝ} (hx : x ∈ Ioo (Lpt j) (Rpt j)) :
    stepFn g x = (1 - tent j x) + tent j x * g (x - (tSeq j : ℝ)) := by
  classical
  have hex : ∃ i : ℕ, x ∈ Ioo (Lpt i) (Rpt i) := ⟨j, hx⟩
  simp only [stepFn, hex, ↓reduceDIte]
  have hcho : Classical.choose hex = j := interval_disjoint (Classical.choose_spec hex) hx
  rw [hcho]

private theorem stepFn_eq_one (g : ℝ → ℝ) {x : ℝ} (hx : ∀ j : ℕ, x ∉ Ioo (Lpt j) (Rpt j)) :
    stepFn g x = 1 := by
  classical
  have hnot : ¬∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j) := by
    rintro ⟨j, hj⟩; exact hx j hj
  simp only [stepFn, hnot, ↓reduceDIte]

private theorem exists_nbhd_at_most_one_interval (x₀ : ℝ) :
    (∃ j : ℕ, ∀ x ∈ Ioo (x₀ - 1) (x₀ + 1), ∀ i : ℕ, x ∈ Ioo (Lpt i) (Rpt i) → i = j) ∨
    (∀ x ∈ Ioo (x₀ - 1) (x₀ + 1), ∀ i : ℕ, x ∉ Ioo (Lpt i) (Rpt i)) := by
  by_cases hex : ∃ j : ℕ, ∃ x ∈ Ioo (x₀ - 1) (x₀ + 1), x ∈ Ioo (Lpt j) (Rpt j)
  · left
    obtain ⟨j, x₁, hx₁, hx₁j⟩ := hex
    refine ⟨j, fun x hx i hxi ↦ ?_⟩
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := Rpt_lt_Lpt_of_lt hlt
      linarith [hx.1, hx.2, hx₁.1, hx₁.2, hxi.2, hx₁j.1]
    · have := Rpt_lt_Lpt_of_lt hgt
      linarith [hx.1, hx.2, hx₁.1, hx₁.2, hxi.1, hx₁j.2]
  · right
    intro x hx i hxi
    exact hex ⟨i, x, hx, hxi⟩

private theorem continuous_baseFn : Continuous baseFn := by
  rw [continuous_iff_continuousAt]
  intro x₀
  rcases exists_nbhd_at_most_one_interval x₀ with ⟨j, hj⟩ | hnone
  · let g : ℝ → ℝ := fun x ↦ (1 - tent j x) + tent j x * (1 / ((j + 2 : ℕ) : ℝ))
    have hg : Continuous g := by
      dsimp only [g]; exact (continuous_const.sub (continuous_tent j)).add
        ((continuous_tent j).mul continuous_const)
    refine hg.continuousAt.congr ?_
    have hnb : Ioo (x₀ - 1) (x₀ + 1) ∈ 𝓝 x₀ :=
      isOpen_Ioo.mem_nhds (by constructor <;> linarith)
    filter_upwards [hnb] with x hx
    by_cases hxj : x ∈ Ioo (Lpt j) (Rpt j)
    · rw [baseFn_eq_on hxj]
    · rw [baseFn_eq_one (fun i hxi ↦ hxj ((hj x hx i hxi) ▸ hxi))]
      simp only [Nat.cast_add, Nat.cast_ofNat, one_div, tent_eq_zero_of_not_mem hxj, sub_zero,
          zero_mul, add_zero, g]
  · refine (continuousAt_const (y := (1 : ℝ))).congr ?_
    have hnb : Ioo (x₀ - 1) (x₀ + 1) ∈ 𝓝 x₀ :=
      isOpen_Ioo.mem_nhds (by constructor <;> linarith)
    filter_upwards [hnb] with x hx
    exact (baseFn_eq_one (hnone x hx)).symm

private theorem continuous_stepFn {g : ℝ → ℝ} (hg : Continuous g) : Continuous (stepFn g) := by
  rw [continuous_iff_continuousAt]
  intro x₀
  rcases exists_nbhd_at_most_one_interval x₀ with ⟨j, hj⟩ | hnone
  · let f : ℝ → ℝ := fun x ↦ (1 - tent j x) + tent j x * g (x - (tSeq j : ℝ))
    have hf : Continuous f := by
      dsimp only [f]
      exact (continuous_const.sub (continuous_tent j)).add
        ((continuous_tent j).mul (hg.comp (continuous_id.sub continuous_const)))
    refine hf.continuousAt.congr ?_
    have hnb : Ioo (x₀ - 1) (x₀ + 1) ∈ 𝓝 x₀ :=
      isOpen_Ioo.mem_nhds (by constructor <;> linarith)
    filter_upwards [hnb] with x hx
    by_cases hxj : x ∈ Ioo (Lpt j) (Rpt j)
    · rw [stepFn_eq_on g hxj]
    · rw [stepFn_eq_one g (fun i hxi ↦ hxj ((hj x hx i hxi) ▸ hxi))]
      simp only [tent_eq_zero_of_not_mem hxj, sub_zero, zero_mul, add_zero, f]
  · refine (continuousAt_const (y := (1 : ℝ))).congr ?_
    have hnb : Ioo (x₀ - 1) (x₀ + 1) ∈ 𝓝 x₀ :=
      isOpen_Ioo.mem_nhds (by constructor <;> linarith)
    filter_upwards [hnb] with x hx
    exact (stepFn_eq_one g (hnone x hx)).symm

/-- Each positive-level function `posFn n` is continuous. -/
theorem continuous_posFn (n : ℕ) : Continuous (posFn n) := by
  induction n with
  | zero => exact continuous_baseFn
  | succ k ih => exact continuous_stepFn ih

private theorem posFn_lower_bound (n : ℕ) :
    ∀ (R : ℕ) (x : ℝ), x ≤ (R : ℝ) + 1 → 1 / ((R + 2 : ℕ) : ℝ) ≤ posFn n x := by
  induction n with
  | zero =>
    intro R x hx
    change 1 / ((R + 2 : ℕ) : ℝ) ≤ baseFn x
    by_cases hex : ∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j)
    · obtain ⟨j, hxj⟩ := hex
      rw [baseFn_eq_on hxj]
      have hjle : j ≤ R := by
        by_contra hgt
        push Not at hgt
        have h1 : (R : ℝ) + 1 < (j : ℝ) + 1 := by exact_mod_cast Nat.succ_lt_succ hgt
        have h2 := Lpt_gt_succ j
        linarith [hxj.1]
      have hinv : 1 / ((R + 2 : ℕ) : ℝ) ≤ 1 / ((j + 2 : ℕ) : ℝ) := by
        refine one_div_le_one_div_of_le (by positivity) ?_
        exact_mod_cast Nat.add_le_add_right hjle 2
      have hinv1 : 1 / ((R + 2 : ℕ) : ℝ) ≤ 1 := by
        rw [div_le_one (by positivity)]; exact_mod_cast Nat.le_add_left 1 (R + 1)
      have ht0 := tent_nonneg j x
      have ht1 := tent_le_one j x
      nlinarith
    · rw [baseFn_eq_one (fun j hj ↦ hex ⟨j, hj⟩)]
      rw [div_le_one (by positivity)]
      exact_mod_cast Nat.le_add_left 1 (R + 1)
  | succ k ih =>
    intro R x hx
    change 1 / ((R + 2 : ℕ) : ℝ) ≤ stepFn (posFn k) x
    by_cases hex : ∃ j : ℕ, x ∈ Ioo (Lpt j) (Rpt j)
    · obtain ⟨j, hxj⟩ := hex
      rw [stepFn_eq_on (posFn k) hxj]
      have hjle : j ≤ R := by
        by_contra hgt
        push Not at hgt
        have h1 : (R : ℝ) + 1 < (j : ℝ) + 1 := by exact_mod_cast Nat.succ_lt_succ hgt
        have h2 := Lpt_gt_succ j
        linarith [hxj.1]
      have hshift : x - (tSeq j : ℝ) ≤ (R : ℝ) + 1 := by
        have hR : (j : ℝ) ≤ (R : ℝ) := by exact_mod_cast hjle
        have := hxj.2; unfold Rpt at this; linarith
      have hg := ih R (x - (tSeq j : ℝ)) hshift
      have hinv1 : 1 / ((R + 2 : ℕ) : ℝ) ≤ 1 := by
        rw [div_le_one (by positivity)]; exact_mod_cast Nat.le_add_left 1 (R + 1)
      have ht0 := tent_nonneg j x
      have ht1 := tent_le_one j x
      nlinarith
    · rw [stepFn_eq_one (posFn k) (fun j hj ↦ hex ⟨j, hj⟩)]
      rw [div_le_one (by positivity)]
      exact_mod_cast Nat.le_add_left 1 (R + 1)

private theorem posFn_pos (n : ℕ) (x : ℝ) : 0 < posFn n x := by
  let R : ℕ := Nat.ceil (max x 0)
  have hx : x ≤ (R : ℝ) + 1 := by
    have h1 : x ≤ max x 0 := le_max_left x 0
    have h2 : max x 0 ≤ (R : ℝ) := Nat.le_ceil _
    linarith
  exact lt_of_lt_of_le (by positivity) (posFn_lower_bound n R x hx)

/-- The base sequence of continuous functions `F0 : ℤ → C(ℝ, ℝ)`. -/
noncomputable def F0 (k : ℤ) : C(ℝ, ℝ) :=
  if 0 < k then ⟨posFn (k - 1).toNat, continuous_posFn _⟩ else 0

/-- The ambient separable metrizable space `(ℤ → C(ℝ, ℝ)) × (AddCircle 1 × AddCircle 1)`. -/
abbrev Ambient : Type := (ℤ → C(ℝ, ℝ)) × (AddCircle (1 : ℝ) × AddCircle (1 : ℝ))

/-- Translation homeomorphism `T_s` on `Ambient`. -/
noncomputable def transAmb (s : ℝ) : Ambient ≃ₜ Ambient where
  toFun p :=
    (fun k ↦ ⟨fun x ↦ p.1 k (x + s), (p.1 k).continuous.comp (continuous_id.add continuous_const)⟩,
      (p.2.1 + (s : AddCircle (1 : ℝ)), p.2.2 + ((Real.sqrt 2 * s : ℝ) : AddCircle (1 : ℝ))))
  invFun p :=
    (fun k ↦ ⟨fun x ↦ p.1 k (x - s), (p.1 k).continuous.comp (continuous_id.sub continuous_const)⟩,
      (p.2.1 - (s : AddCircle (1 : ℝ)), p.2.2 - ((Real.sqrt 2 * s : ℝ) : AddCircle (1 : ℝ))))
  left_inv p := by
    cases p with | mk F uv =>
      cases uv with | mk u v =>
        refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun x ↦ by simp) ?_
        simp only [add_sub_cancel_right]
  right_inv p := by
    cases p with | mk F uv =>
      cases uv with | mk u v =>
        refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun x ↦ by simp) ?_
        simp only [sub_add_cancel]
  continuous_toFun := by
    refine Continuous.prodMk ?_ ?_
    · refine continuous_pi fun k ↦ ?_
      have h1 : Continuous (fun q : Ambient × ℝ ↦ q.1.1 k (q.2 + s)) :=
        continuous_eval.comp
          (((continuous_apply k).comp (continuous_fst.comp continuous_fst)).prodMk
            (continuous_snd.add continuous_const))
      exact ContinuousMap.continuous_of_continuous_uncurry _ h1
    · exact ((continuous_fst.comp continuous_snd).add continuous_const).prodMk
        ((continuous_snd.comp continuous_snd).add continuous_const)
  continuous_invFun := by
    refine Continuous.prodMk ?_ ?_
    · refine continuous_pi fun k ↦ ?_
      have h1 : Continuous (fun q : Ambient × ℝ ↦ q.1.1 k (q.2 - s)) :=
        continuous_eval.comp
          (((continuous_apply k).comp (continuous_fst.comp continuous_fst)).prodMk
            (continuous_snd.sub continuous_const))
      exact ContinuousMap.continuous_of_continuous_uncurry _ h1
    · exact ((continuous_fst.comp continuous_snd).sub continuous_const).prodMk
        ((continuous_snd.comp continuous_snd).sub continuous_const)

/-- Index-shift homeomorphism `S^n` on `Ambient`. -/
noncomputable def shiftAmb (n : ℤ) : Ambient ≃ₜ Ambient where
  toFun p := (fun k ↦ p.1 (k - n), p.2)
  invFun p := (fun k ↦ p.1 (k + n), p.2)
  left_inv p := Prod.ext (funext fun k ↦ by simp only [add_sub_cancel_right]) rfl
  right_inv p := Prod.ext (funext fun k ↦ by simp only [sub_add_cancel]) rfl
  continuous_toFun :=
    (continuous_pi fun k ↦ (continuous_apply (k - n)).comp continuous_fst).prodMk continuous_snd
  continuous_invFun :=
    (continuous_pi fun k ↦ (continuous_apply (k + n)).comp continuous_fst).prodMk continuous_snd

/-- Basepoint `(F0, (0, 0))` in `Ambient`. -/
noncomputable def baseAmb : Ambient := (F0, (0, 0))

/-- Orbit parametrization `(n, t) ↦ S^n (T_t baseAmb)`. -/
noncomputable def orbitPt (n : ℤ) (t : ℝ) : Ambient :=
  shiftAmb n (transAmb t baseAmb)

/-- The homogeneous non-bihomogeneous metrizable space: the orbit of `baseAmb`. -/
abbrev Space : Type := {p : Ambient // ∃ (n : ℤ) (t : ℝ), p = orbitPt n t}

/-- `Space` is metrizable (as a subspace of the metrizable space `Ambient`). -/
theorem metrizable : TopologicalSpace.MetrizableSpace Space := by
  have : SecondCountableTopology Space :=
    (Topology.IsInducing.mk (f := (Subtype.val : Space → Ambient)) rfl).secondCountableTopology
  exact TopologicalSpace.metrizableSpace_of_t3_secondCountable Space

private theorem transAmb_orbitPt (s : ℝ) (n : ℤ) (t : ℝ) :
    transAmb s (orbitPt n t) = orbitPt n (t + s) := by
  refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun x ↦ ?_) ?_
  · change F0 (k - n) ((x + s) + t) = F0 (k - n) (x + (t + s))
    congr 1; ring
  · refine Prod.ext ?_ ?_
    · change (0 + (t : AddCircle (1 : ℝ))) + (s : AddCircle (1 : ℝ)) =
        0 + ((t + s : ℝ) : AddCircle (1 : ℝ))
      simp only [zero_add, QuotientAddGroup.mk_add]
    · change (0 + ((Real.sqrt 2 * t : ℝ) : AddCircle (1 : ℝ))) +
          ((Real.sqrt 2 * s : ℝ) : AddCircle (1 : ℝ)) =
        0 + ((Real.sqrt 2 * (t + s) : ℝ) : AddCircle (1 : ℝ))
      have hmul : Real.sqrt 2 * (t + s) = Real.sqrt 2 * t + Real.sqrt 2 * s := by ring
      rw [hmul]
      simp only [zero_add, QuotientAddGroup.mk_add]

private theorem shiftAmb_orbitPt (m n : ℤ) (t : ℝ) :
    shiftAmb m (orbitPt n t) = orbitPt (n + m) t := by
  refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun x ↦ ?_) rfl
  simp only [shiftAmb, add_comm, orbitPt, transAmb, baseAmb, Homeomorph.homeomorph_mk_coe,
      Equiv.coe_fn_mk, zero_add, sub_sub, ContinuousMap.coe_mk]

/-- `Space` is homogeneous, being an orbit of ambient homeomorphisms. -/
theorem homogeneous : HomogeneousSpace Space := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨nx, tx, hx⟩ := x.property
  obtain ⟨ny, ty, hy⟩ := y.property
  let Φ : Ambient ≃ₜ Ambient := (transAmb (ty - tx)).trans (shiftAmb (ny - nx))
  have hmem : ∀ p : Space, Φ p.val ∈ {q : Ambient | ∃ n t, q = orbitPt n t} := fun p ↦ by
    obtain ⟨n, t, hp⟩ := p.property
    refine ⟨n + (ny - nx), t + (ty - tx), ?_⟩
    change shiftAmb (ny - nx) (transAmb (ty - tx) p.val) = _
    rw [hp, transAmb_orbitPt, shiftAmb_orbitPt]
  have hmem_inv : ∀ p : Space, Φ.symm p.val ∈ {q : Ambient | ∃ n t, q = orbitPt n t} := fun p ↦ by
    obtain ⟨n, t, hp⟩ := p.property
    refine ⟨n + (-(ny - nx)), t + (-(ty - tx)), ?_⟩
    have hinv : Φ.symm p.val = transAmb (-(ty - tx)) (shiftAmb (-(ny - nx)) p.val) := by
      refine Prod.ext (funext fun k ↦ ContinuousMap.ext fun z ↦ ?_) ?_
      · simp only [transAmb, sub_eq_add_neg, QuotientAddGroup.mk_add, QuotientAddGroup.mk_neg,
          neg_add_rev, neg_neg, shiftAmb, Homeomorph.symm_trans_apply,
          Homeomorph.homeomorph_mk_coe_symm, Equiv.symm_mk, Equiv.coe_fn_mk, ContinuousMap.coe_mk,
          Homeomorph.homeomorph_mk_coe, Φ]
      · refine Prod.ext ?_ ?_
        · simp only [transAmb, sub_eq_add_neg, QuotientAddGroup.mk_add, QuotientAddGroup.mk_neg,
            neg_add_rev, neg_neg, shiftAmb, Homeomorph.symm_trans_apply,
            Homeomorph.homeomorph_mk_coe_symm, Equiv.symm_mk, Equiv.coe_fn_mk,
            Homeomorph.homeomorph_mk_coe, Φ]
        · change p.val.2.2 - ((Real.sqrt 2 * (ty - tx) : ℝ) : AddCircle (1 : ℝ)) =
            p.val.2.2 + ((Real.sqrt 2 * -(ty - tx) : ℝ) : AddCircle (1 : ℝ))
          rw [mul_neg, QuotientAddGroup.mk_neg, sub_eq_add_neg]
    rw [hinv, hp, shiftAmb_orbitPt, transAmb_orbitPt]
  refine ⟨⟨⟨fun p ↦ ⟨Φ p.val, hmem p⟩, fun p ↦ ⟨Φ.symm p.val, hmem_inv p⟩,
    fun p ↦ Subtype.ext (Φ.symm_apply_apply p.val),
    fun p ↦ Subtype.ext (Φ.apply_symm_apply p.val)⟩,
    Continuous.subtype_mk (Φ.continuous.comp continuous_subtypeVal) _,
    Continuous.subtype_mk (Φ.symm.continuous.comp continuous_subtypeVal) _⟩, ?_⟩
  apply Subtype.ext
  change shiftAmb (ny - nx) (transAmb (ty - tx) x.val) = y.val
  rw [hx, hy, transAmb_orbitPt, shiftAmb_orbitPt]
  have hn : nx + (ny - nx) = ny := by omega
  have ht : tx + (ty - tx) = ty := by ring
  rw [hn, ht]

/-- Point `orbitPt n t` viewed as an element of `Space`. -/
noncomputable def mkSpace (n : ℤ) (t : ℝ) : Space :=
  ⟨orbitPt n t, n, t, rfl⟩

private theorem orbitPt_eval_zero (n : ℤ) (t : ℝ) (k : ℤ) :
    (orbitPt n t).1 k 0 = F0 (k - n) t := by
  simp only [orbitPt, shiftAmb, transAmb, baseAmb, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
      zero_add, ContinuousMap.coe_mk]

private theorem F0_eq_zero_of_le {k : ℤ} (hk : k ≤ 0) (x : ℝ) : F0 k x = 0 := by
  have hnot : ¬(0 < k) := by omega
  simp only [F0, hnot, ↓reduceIte, ContinuousMap.zero_apply]

private theorem F0_pos_of_pos {k : ℤ} (hk : 0 < k) (x : ℝ) : 0 < F0 k x := by
  simp only [F0, hk, ↓reduceIte, ContinuousMap.coe_mk]
  exact posFn_pos _ x

private theorem F0_lower_bound {k : ℤ} (hk : 0 < k) (R : ℕ) {x : ℝ} (hx : x ≤ (R : ℝ) + 1) :
    1 / ((R + 2 : ℕ) : ℝ) ≤ F0 k x := by
  simp only [F0, hk, ↓reduceIte, ContinuousMap.coe_mk]
  exact posFn_lower_bound _ R x hx

private theorem level_unique {n₁ n₂ : ℤ} {t₁ t₂ : ℝ} (h : orbitPt n₁ t₁ = orbitPt n₂ t₂) :
    n₁ = n₂ := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h1 := congrArg (fun p : Ambient ↦ p.1 n₂ 0) h
    rw [orbitPt_eval_zero, orbitPt_eval_zero, sub_self, F0_eq_zero_of_le le_rfl] at h1
    linarith [F0_pos_of_pos (k := n₂ - n₁) (by omega) t₁]
  · have h1 := congrArg (fun p : Ambient ↦ p.1 n₁ 0) h
    rw [orbitPt_eval_zero, orbitPt_eval_zero, sub_self, F0_eq_zero_of_le le_rfl] at h1
    linarith [F0_pos_of_pos (k := n₁ - n₂) (by omega) t₂]

/-- Lift a continuous path `σ : I → AddCircle 1` to a continuous path `u : I → ℝ`. -/
private theorem exists_lift_addCircle (σ : unitInterval → AddCircle (1 : ℝ)) (hσ : Continuous σ) :
    ∃ u : unitInterval → ℝ, Continuous u ∧ ∀ s : unitInterval, (u s : AddCircle (1 : ℝ)) = σ s := by
  have hne_half : (0 : AddCircle (1 : ℝ)) ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ)) := by
    intro h
    rw [eq_comm, QuotientAddGroup.eq_zero_iff] at h
    obtain ⟨m, hm⟩ := h
    have h1 : (m : ℝ) = -1 / 2 := by simpa only [zsmul_eq_mul, mul_one] using hm
    have h2 : (2 * m : ℤ) = -1 := by
      have : ((2 * m : ℤ) : ℝ) = (-1 : ℤ) := by push_cast; linarith
      exact_mod_cast this
    omega
  let diff : unitInterval × unitInterval → AddCircle (1 : ℝ) := fun p ↦ σ p.2 - σ p.1
  have hdiff_cont : Continuous diff :=
    (hσ.comp continuous_snd).sub (hσ.comp continuous_fst)
  have hUopen : IsOpen {x : AddCircle (1 : ℝ) | x ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ))} :=
    isClosed_singleton.isOpen_compl
  have hdiag : ∀ s : unitInterval,
      ∃ δ > 0, ∀ a b : unitInterval, |a.val - s.val| < δ → |b.val - s.val| < δ →
        σ b - σ a ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ)) := fun s ↦ by
    have hmem : diff (s, s) ∈ {x : AddCircle (1 : ℝ) | x ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ))} := by
      simpa only [ne_eq, sub_self, mem_ofPred_eq, diff] using hne_half
    have hpre := Metric.isOpen_iff.1 (hUopen.preimage hdiff_cont) (s, s) hmem
    obtain ⟨δ, hδ, hball⟩ := hpre
    refine ⟨δ, hδ, fun a b ha hb ↦ hball (a := (a, b)) ?_⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    exact ⟨by simpa only [Subtype.dist_eq, Real.dist_eq] using ha,
      by simpa only [Subtype.dist_eq, Real.dist_eq] using hb⟩
  choose δf hδpos hδprop using hdiag
  let balls : unitInterval → Set unitInterval := fun s ↦ {t | |t.val - s.val| < δf s / 2}
  have hbo : ∀ s, IsOpen (balls s) := fun s ↦ by
    have : balls s = Metric.ball s (δf s / 2) := by
      ext t; simp only [mem_ofPred_eq, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, balls]
    rw [this]; exact Metric.isOpen_ball
  have hbcov : (univ : Set unitInterval) ⊆ ⋃ s, balls s := fun s _ ↦
    mem_iUnion.2 ⟨s, by simp [balls]; linarith [hδpos s]⟩
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover balls hbo hbcov
  have hFne : F.Nonempty := by
    obtain ⟨s, hs, _⟩ := mem_iUnion₂.1 (hFcov (mem_univ (0 : unitInterval)))
    exact ⟨s, hs⟩
  let ε : ℝ := F.inf' hFne fun s ↦ δf s / 2
  have hεpos : 0 < ε := (Finset.lt_inf'_iff hFne).2 fun s _ ↦ by linarith [hδpos s]
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  have hNpos : 0 < N := by
    have : (0 : ℝ) < 1 / ε := by positivity
    have : (0 : ℝ) < (N : ℝ) := lt_trans this hN
    exact_mod_cast this
  have hNinv : (1 : ℝ) / (N : ℝ) < ε := by
    have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    rw [div_lt_iff₀ hNposR]
    have := (div_lt_iff₀ hεpos).1 hN
    linarith
  have hsmall : ∀ a b : unitInterval, |a.val - b.val| ≤ 1 / (N : ℝ) →
      σ b - σ a ≠ ((-1 / 2 : ℝ) : AddCircle (1 : ℝ)) := by
    intro a b hab
    obtain ⟨s, hsF, has⟩ := mem_iUnion₂.1 (hFcov (mem_univ a))
    have hεle : ε ≤ δf s / 2 := Finset.inf'_le (f := fun s ↦ δf s / 2) hsF
    have ha : |a.val - s.val| < δf s := by
      have : |a.val - s.val| < δf s / 2 := has
      linarith [hδpos s]
    have hb : |b.val - s.val| < δf s := by
      have h1 : |a.val - s.val| < δf s / 2 := has
      have htri : |b.val - s.val| ≤ |b.val - a.val| + |a.val - s.val| := by
        simpa only [sub_add_sub_cancel] using abs_add_le (b.val - a.val) (a.val - s.val)
      rw [abs_sub_comm] at hab
      linarith
    exact hδprop s a b ha hb
  -- Stepwise lift on grid points k / N
  let e : AddCircle (1 : ℝ) ≃ Ico (-1 / 2 : ℝ) (-1 / 2 + 1) := AddCircle.equivIco (1 : ℝ) (-1 / 2)
  let gridPt : ℕ → unitInterval := fun k ↦
    ⟨min 1 ((k : ℝ) / (N : ℝ)),
      ⟨le_min (by norm_num) (by positivity), min_le_left _ _⟩⟩
  let u0 : ℝ := (e (σ 0)).val
  let uGrid : ℕ → ℝ := Nat.rec u0 fun k cur ↦
    cur + (e (σ (gridPt (k + 1)) - σ (gridPt k))).val
  have huGrid_coe : ∀ k,
      (QuotientAddGroup.mk (uGrid k) : AddCircle (1 : ℝ)) = σ (gridPt k) := fun k ↦ by
    induction k with
    | zero =>
      have hg0 : gridPt 0 = 0 := Subtype.ext (by simp [gridPt])
      rw [hg0]
      exact AddCircle.coe_equivIco (p := (1 : ℝ)) (a := -1 / 2)
    | succ k ih =>
      have hstep : uGrid (k + 1) = uGrid k + (e (σ (gridPt (k + 1)) - σ (gridPt k))).val := rfl
      rw [hstep, QuotientAddGroup.mk_add, ih,
        AddCircle.coe_equivIco (p := (1 : ℝ)) (a := -1 / 2), add_sub_cancel]
  let idxOf : unitInterval → ℕ := fun s ↦ min (N - 1) (Nat.floor (s.val * (N : ℝ)))
  let u : unitInterval → ℝ := fun s ↦
    uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val
  have hu_coe : ∀ s : unitInterval,
      (QuotientAddGroup.mk (u s) : AddCircle (1 : ℝ)) = σ s := fun s ↦ by
    change (QuotientAddGroup.mk
      (uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val) : AddCircle (1 : ℝ)) = σ s
    rw [QuotientAddGroup.mk_add, huGrid_coe, AddCircle.coe_equivIco, add_sub_cancel]
  have hu_eq_on : ∀ k < N, ∀ s : unitInterval,
      (k : ℝ) / (N : ℝ) ≤ s.val → s.val ≤ ((k + 1 : ℕ) : ℝ) / (N : ℝ) →
      u s = uGrid k + (e (σ s - σ (gridPt k))).val := by
    intro k hk s hs1 hs2
    have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    have hgk : (gridPt k).val = (k : ℝ) / (N : ℝ) :=
      min_eq_right ((div_le_one hNposR).2 (by exact_mod_cast hk.le))
    have hgkp1 : (gridPt (k + 1)).val = ((k + 1 : ℕ) : ℝ) / (N : ℝ) :=
      min_eq_right ((div_le_one hNposR).2 (by exact_mod_cast hk))
    by_cases hlt : s.val < ((k + 1 : ℕ) : ℝ) / (N : ℝ)
    · have hfl : Nat.floor (s.val * (N : ℝ)) = k := by
        rw [Nat.floor_eq_iff (by have := s.property.1; positivity)]
        exact ⟨(div_le_iff₀ hNposR).1 hs1, by
          have := (lt_div_iff₀ hNposR).1 hlt; push_cast at this; linarith⟩
      have hidx : idxOf s = k := by
        dsimp only [idxOf]; rw [hfl]; omega
      rw [show u s = uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val from rfl, hidx]
    · have hseq : s.val = ((k + 1 : ℕ) : ℝ) / (N : ℝ) := le_antisymm hs2 (not_lt.1 hlt)
      have hsg : s = gridPt (k + 1) := Subtype.ext (hseq.trans hgkp1.symm)
      by_cases hlast : k + 1 = N
      · have hidx : idxOf s = k := by
          dsimp only [idxOf]
          have h1 : s.val * (N : ℝ) = (N : ℝ) := by
            rw [hseq, hlast, div_mul_cancel₀ _ (ne_of_gt hNposR)]
          rw [h1, Nat.floor_natCast]; omega
        rw [show u s = uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val from rfl, hidx]
      · have hfl : Nat.floor (s.val * (N : ℝ)) = k + 1 := by
          have h1 : s.val * (N : ℝ) = ((k + 1 : ℕ) : ℝ) := by
            rw [hseq, div_mul_cancel₀ _ (ne_of_gt hNposR)]
          rw [h1, Nat.floor_natCast]
        have hidx : idxOf s = k + 1 := by
          dsimp only [idxOf]; rw [hfl]; omega
        rw [show u s = uGrid (idxOf s) + (e (σ s - σ (gridPt (idxOf s)))).val from rfl,
          hidx, hsg, sub_self]
        have he0 : (e (0 : AddCircle (1 : ℝ))).val = 0 := by
          have hmem : (0 : ℝ) ∈ Ico (-1 / 2 : ℝ) (-1 / 2 + 1) := by constructor <;> norm_num
          simpa [e] using AddCircle.equivIco_coe_of_mem (p := (1 : ℝ)) (a := -1 / 2) hmem
        rw [he0, add_zero]
  -- Continuity of u via pasting on the N closed subintervals
  have hu_cont : Continuous u := by
    have hNposR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    let seg : Fin N → Set unitInterval := fun k ↦
      {s | (k.val : ℝ) / (N : ℝ) ≤ s.val ∧ s.val ≤ ((k.val + 1 : ℕ) : ℝ) / (N : ℝ)}
    have hseg_closed : ∀ k : Fin N, IsClosed (seg k) := fun k ↦
      (isClosed_le continuous_const continuous_subtypeVal).inter
        (isClosed_le continuous_subtypeVal continuous_const)
    have hseg_cont : ∀ k : Fin N, ContinuousOn u (seg k) := fun k ↦ by
      have hgk : (gridPt k.val).val = (k.val : ℝ) / (N : ℝ) :=
        min_eq_right ((div_le_one hNposR).2 (by exact_mod_cast k.isLt.le))
      have hf_cont : ContinuousOn (fun s ↦ uGrid k.val + (e (σ s - σ (gridPt k.val))).val)
          (seg k) := by
        intro s hs
        have hdist : |(gridPt k.val).val - s.val| ≤ 1 / (N : ℝ) := by
          rw [hgk, abs_le]
          have h1 := hs.1; have h2 := hs.2
          have : ((k.val + 1 : ℕ) : ℝ) / (N : ℝ) = (k.val : ℝ) / (N : ℝ) + 1 / (N : ℝ) := by
            push_cast; ring
          constructor <;> linarith
        have hne := hsmall (gridPt k.val) s hdist
        have hc1 : ContinuousAt (fun x : AddCircle (1 : ℝ) ↦ (e x).val) (σ s - σ (gridPt k.val)) :=
          continuousAt_subtypeVal.comp (AddCircle.continuousAt_equivIco (1 : ℝ) (-1 / 2) hne)
        have hc2 : ContinuousAt (fun t ↦ σ t - σ (gridPt k.val)) s :=
          (hσ.sub continuous_const).continuousAt
        exact (continuousAt_const.add
          (hc1.comp (f := fun t ↦ σ t - σ (gridPt k.val)) hc2)).continuousWithinAt
      exact hf_cont.congr fun s hs ↦ hu_eq_on k.val k.isLt s hs.1 hs.2
    have hcov : (univ : Set unitInterval) = ⋃ k : Fin N, seg k := by
      ext s
      simp only [mem_univ, mem_iUnion, true_iff]
      let k0 : ℕ := min (N - 1) (Nat.floor (s.val * (N : ℝ)))
      have hk0 : k0 < N := by omega
      refine ⟨⟨k0, hk0⟩, ?_, ?_⟩
      · have hle : (k0 : ℝ) ≤ (Nat.floor (s.val * (N : ℝ)) : ℝ) := by
          exact_mod_cast Nat.min_le_right _ _
        have hfl : (Nat.floor (s.val * (N : ℝ)) : ℝ) ≤ s.val * (N : ℝ) :=
          Nat.floor_le (by have := s.property.1; positivity)
        exact (div_le_iff₀ hNposR).2 (hle.trans hfl)
      · dsimp only
        by_cases hlt : Nat.floor (s.val * (N : ℝ)) < N - 1
        · have hk0eq : k0 = Nat.floor (s.val * (N : ℝ)) := by omega
          rw [hk0eq]
          have h1 := Nat.lt_floor_add_one (s.val * (N : ℝ))
          rw [le_div_iff₀ hNposR]; push_cast; linarith
        · have hk0eq : k0 = N - 1 := by omega
          have h1 : k0 + 1 = N := by omega
          rw [h1, div_self (ne_of_gt hNposR)]
          exact s.property.2
    rw [continuous_iff_isClosed]
    intro F hF
    have hpre : u ⁻¹' F = ⋃ k : Fin N, (seg k ∩ u ⁻¹' F) := by
      ext s
      have hs : s ∈ ⋃ k : Fin N, seg k := hcov ▸ mem_univ s
      simp only [mem_preimage, mem_iUnion, mem_inter_iff]
      constructor
      · intro h; obtain ⟨k, hk⟩ := mem_iUnion.1 hs; exact ⟨k, hk, h⟩
      · rintro ⟨_, _, h⟩; exact h
    rw [hpre]
    exact isClosed_iUnion_of_finite fun k ↦ (hseg_cont k).preimage_isClosed_of_isClosed
      (hseg_closed k) hF
  exact ⟨u, hu_cont, hu_coe⟩

/-- A continuous path in `Space` stays within a single level `n`. -/
private theorem level_eq_of_joined {n₁ n₂ : ℤ} {t₁ t₂ : ℝ}
    (hjoin : Joined (mkSpace n₁ t₁) (mkSpace n₂ t₂)) : n₁ = n₂ := by
  obtain ⟨γ⟩ := hjoin
  have hex : ∀ s : unitInterval, ∃ n : ℤ, ∃ t : ℝ, (γ s).val = orbitPt n t := fun s ↦
    (γ s).property
  choose m t hmt using hex
  have hσ1 : Continuous fun s : unitInterval ↦ (γ s).val.2.1 :=
    (continuous_fst.comp continuous_snd).comp (continuous_subtypeVal.comp γ.continuous)
  have hσ2 : Continuous fun s : unitInterval ↦ (γ s).val.2.2 :=
    (continuous_snd.comp continuous_snd).comp (continuous_subtypeVal.comp γ.continuous)
  obtain ⟨u, hu_cont, hu_eq⟩ := exists_lift_addCircle _ hσ1
  obtain ⟨v, hv_cont, hv_eq⟩ := exists_lift_addCircle _ hσ2
  have hint1 : ∀ s : unitInterval, ∃ k₁ : ℤ, u s - t s = (k₁ : ℝ) := fun s ↦ by
    have h1 : (u s : AddCircle (1 : ℝ)) = (t s : AddCircle (1 : ℝ)) := by
      rw [hu_eq s, hmt s]; simp only [orbitPt, shiftAmb, transAmb, baseAmb,
          Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, zero_add]
    rw [← sub_eq_zero, ← QuotientAddGroup.mk_sub, QuotientAddGroup.eq_zero_iff] at h1
    obtain ⟨k₁, hk₁⟩ := h1
    exact ⟨k₁, by simpa only [zsmul_eq_mul, mul_one] using hk₁.symm⟩
  have hint2 : ∀ s : unitInterval, ∃ k₂ : ℤ, v s - Real.sqrt 2 * t s = (k₂ : ℝ) := fun s ↦ by
    have h2 : (v s : AddCircle (1 : ℝ)) = ((Real.sqrt 2 * t s : ℝ) : AddCircle (1 : ℝ)) := by
      rw [hv_eq s, hmt s]; simp only [orbitPt, shiftAmb, transAmb, baseAmb,
          Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, zero_add]
    rw [← sub_eq_zero, ← QuotientAddGroup.mk_sub, QuotientAddGroup.eq_zero_iff] at h2
    obtain ⟨k₂, hk₂⟩ := h2
    exact ⟨k₂, by simpa only [zsmul_eq_mul, mul_one] using hk₂.symm⟩
  choose k₁ hk₁ using hint1
  choose k₂ hk₂ using hint2
  let w : unitInterval → ℝ := fun s ↦ v s - Real.sqrt 2 * u s
  have hw_cont : Continuous w := hv_cont.sub (continuous_const.mul hu_cont)
  have hw_eq : ∀ s : unitInterval, w s = (k₂ s : ℝ) - Real.sqrt 2 * (k₁ s : ℝ) := fun s ↦ by
    have h1 := hk₁ s; have h2 := hk₂ s
    dsimp only [w]; linear_combination h2 - Real.sqrt 2 * h1
  have hw_const : ∀ s : unitInterval, w s = w 0 := by
    intro s
    by_contra hne
    have hcnt : (range w).Countable := by
      refine (countable_range fun p : ℤ × ℤ ↦ (p.1 : ℝ) - Real.sqrt 2 * (p.2 : ℝ)).mono ?_
      rintro _ ⟨r, rfl⟩
      exact ⟨(k₂ r, k₁ r), (hw_eq r).symm⟩
    have hconn : IsConnected (range w) := isConnected_range hw_cont
    have hIoo_not_cnt : ∀ {a b : ℝ}, a < b → ¬(Icc a b).Countable := fun {a b} hab hc ↦ by
      have h1 : (Ioo a b).Countable := hc.mono Ioo_subset_Icc_self
      have hle : Cardinal.mk (Ioo a b) ≤ Cardinal.aleph0 :=
        Cardinal.mk_le_aleph0_iff.2 h1.to_subtype
      rw [Cardinal.mk_Ioo_real hab] at hle
      exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hIoo_not_cnt hlt (hcnt.mono (hconn.isPreconnected.Icc_subset ⟨s, rfl⟩ ⟨0, rfl⟩))
    · exact hIoo_not_cnt hgt (hcnt.mono (hconn.isPreconnected.Icc_subset ⟨0, rfl⟩ ⟨s, rfl⟩))
  have hk₁_const : ∀ s : unitInterval, k₁ s = k₁ 0 := fun s ↦ by
    have hEq := hw_const s
    rw [hw_eq s, hw_eq 0] at hEq
    by_contra hne
    have hdiff : (k₁ s : ℝ) - (k₁ 0 : ℝ) ≠ 0 := sub_ne_zero.2 (Int.cast_injective.ne hne)
    have hrat : Real.sqrt 2 = (((k₂ s - k₂ 0 : ℤ) / (k₁ s - k₁ 0 : ℤ) : ℚ) : ℝ) := by
      push_cast
      rw [eq_div_iff hdiff]
      linarith
    exact irrational_sqrt_two ⟨((k₂ s - k₂ 0 : ℤ) / (k₁ s - k₁ 0 : ℤ) : ℚ), hrat.symm⟩
  have ht_cont : Continuous t := by
    have heq : t = fun s ↦ u s - (k₁ 0 : ℝ) := funext fun s ↦ by
      have h1 := hk₁ s; rw [hk₁_const s] at h1; linarith
    rw [heq]
    exact hu_cont.sub continuous_const
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn ht_cont.continuousOn
  let R : ℕ := Nat.ceil (max M 0)
  have ht_le : ∀ s : unitInterval, t s ≤ (R : ℝ) + 1 := fun s ↦ by
    have h1 : |t s| ≤ M := by simpa only [Real.norm_eq_abs] using hM s (mem_univ s)
    have h2 : t s ≤ max M 0 := (le_abs_self _).trans (h1.trans (le_max_left M 0))
    have h3 : max M 0 ≤ (R : ℝ) := Nat.le_ceil _
    linarith
  -- Show m is bounded above on the compact unit interval
  let Uopen : ℤ → Set unitInterval := fun k ↦ {s | 0 < (γ s).val.1 k 0}
  have hUo : ∀ k : ℤ, IsOpen (Uopen k) := fun k ↦ by
    have hcont : Continuous fun s : unitInterval ↦ (γ s).val.1 k 0 :=
      (continuous_eval_const (0 : ℝ)).comp
        ((continuous_apply k).comp (continuous_fst.comp (continuous_subtypeVal.comp γ.continuous)))
    exact (isOpen_Ioi (a := (0 : ℝ))).preimage hcont
  have hUcov : (univ : Set unitInterval) ⊆ ⋃ k : ℤ, Uopen k := fun s _ ↦ by
    refine mem_iUnion.2 ⟨m s + 1, ?_⟩
    change 0 < (γ s).val.1 (m s + 1) 0
    rw [hmt s, orbitPt_eval_zero]
    exact F0_pos_of_pos (by omega) (t s)
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover Uopen hUo hUcov
  have hFne : F.Nonempty := by
    obtain ⟨k, hk, _⟩ := mem_iUnion₂.1 (hFcov (mem_univ 0))
    exact ⟨k, hk⟩
  let Mmax : ℤ := F.max' hFne
  have hm_lt : ∀ s : unitInterval, m s < Mmax := fun s ↦ by
    obtain ⟨k, hkF, hks⟩ := mem_iUnion₂.1 (hFcov (mem_univ s))
    have hpos : 0 < F0 (k - m s) (t s) := by
      have : 0 < (γ s).val.1 k 0 := hks
      rwa [hmt s, orbitPt_eval_zero] at this
    have hkm : m s < k := by
      by_contra hle; push Not at hle
      rw [F0_eq_zero_of_le (by omega)] at hpos
      linarith
    exact lt_of_lt_of_le hkm (Finset.le_max' F k hkF)
  -- Since m s < Mmax, m attains a maximum value mmax on unitInterval
  classical
  have hS_ne : (range (fun s : unitInterval ↦ (Mmax - m s).toNat)).Nonempty :=
    ⟨(Mmax - m 0).toNat, 0, rfl⟩
  let dmin : ℕ := Nat.find hS_ne
  obtain ⟨smax, hsmax⟩ := Nat.find_spec hS_ne
  let mmax : ℤ := m smax
  have hm_le_mmax : ∀ s : unitInterval, m s ≤ mmax := fun s ↦ by
    have hle : dmin ≤ (Mmax - m s).toNat := Nat.find_min' hS_ne ⟨s, rfl⟩
    have h3 : (Mmax - mmax).toNat = dmin := hsmax
    have h1 := hm_lt s
    have h2 := hm_lt smax
    omega
  -- C = {s | m s = mmax} is nonempty and clopen in unitInterval
  let C : Set unitInterval := {s | m s = mmax}
  have hC_ne : C.Nonempty := ⟨smax, rfl⟩
  have hC_eq_zero : C = {s | (γ s).val.1 mmax 0 = 0} := by
    ext s
    simp only [C, mem_ofPred_eq]
    rw [hmt s, orbitPt_eval_zero]
    constructor
    · intro h; rw [h]; exact F0_eq_zero_of_le (by omega) _
    · intro h
      have hle := hm_le_mmax s
      by_contra hne
      linarith [F0_pos_of_pos (k := mmax - m s) (by omega) (t s)]
  have hC_eq_lt : C = {s | (γ s).val.1 mmax 0 < 1 / ((R + 2 : ℕ) : ℝ)} := by
    ext s
    simp only [C, mem_ofPred_eq]
    rw [hmt s, orbitPt_eval_zero]
    constructor
    · intro h; rw [h, F0_eq_zero_of_le (by omega)]; positivity
    · intro h
      have hle := hm_le_mmax s
      by_contra hne
      have hlb := F0_lower_bound (k := mmax - m s) (by omega) R (ht_le s)
      linarith
  have heval_cont : Continuous fun s : unitInterval ↦ (γ s).val.1 mmax 0 :=
    (continuous_eval_const (0 : ℝ)).comp
      ((continuous_apply mmax).comp (continuous_fst.comp (continuous_subtypeVal.comp γ.continuous)))
  have hC_clopen : IsClopen C :=
    ⟨hC_eq_zero ▸ isClosed_eq heval_cont continuous_const,
      hC_eq_lt ▸ isOpen_Iio.preimage heval_cont⟩
  have hC_univ : C = univ := isClopen_iff.1 hC_clopen |>.resolve_left hC_ne.ne_empty
  have h0C : m 0 = mmax := by
    have : (0 : unitInterval) ∈ C := hC_univ ▸ trivial
    exact this
  have h1C : m 1 = mmax := by
    have : (1 : unitInterval) ∈ C := hC_univ ▸ trivial
    exact this
  have hn1 : m 0 = n₁ := level_unique ((hmt 0).symm.trans (congrArg Subtype.val γ.source))
  have hn2 : m 1 = n₂ := level_unique ((hmt 1).symm.trans (congrArg Subtype.val γ.target))
  rw [← hn1, ← hn2, h0C, h1C]

private theorem joined_of_same_level (n : ℤ) (t₁ t₂ : ℝ) :
    Joined (mkSpace n t₁) (mkSpace n t₂) := by
  let f : unitInterval → Space := fun s ↦ mkSpace n ((1 - s.val) * t₁ + s.val * t₂)
  have hf_cont : Continuous f := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · refine continuous_pi fun k ↦ ?_
      have h1 : Continuous fun q : unitInterval × ℝ ↦
          F0 (k - n) (q.2 + ((1 - q.1.val) * t₁ + q.1.val * t₂)) := by
        have hq1 : Continuous fun q : unitInterval × ℝ ↦ q.1.val :=
          continuous_subtypeVal.comp continuous_fst
        exact (F0 (k - n)).continuous.comp (continuous_snd.add
          (((continuous_const.sub hq1).mul continuous_const).add
            (hq1.mul continuous_const)))
      exact ContinuousMap.continuous_of_continuous_uncurry _ h1
    · have hlin : Continuous fun s : unitInterval ↦ (1 - s.val) * t₁ + s.val * t₂ :=
        ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      refine Continuous.prodMk ?_ ?_
      · exact continuous_const.add (QuotientAddGroup.continuous_mk.comp hlin)
      · exact continuous_const.add
          (QuotientAddGroup.continuous_mk.comp (continuous_const.mul hlin))
  exact ⟨⟨⟨f, hf_cont⟩, by simp [f], by simp [f]⟩⟩

private theorem mkSpace_one_mem_closure_level_zero :
    mkSpace 1 0 ∈ closure {p : Space | ∃ t : ℝ, p = mkSpace 0 t} := by
  let seq : ℕ → Space := fun j ↦ mkSpace 0 (tSeq j : ℝ)
  have hmem : ∀ j, seq j ∈ {p : Space | ∃ t : ℝ, p = mkSpace 0 t} := fun j ↦ ⟨(tSeq j : ℝ), rfl⟩
  suffices htend : Tendsto seq atTop (𝓝 (mkSpace 1 0)) from
    mem_closure_of_tendsto htend (Eventually.of_forall hmem)
  rw [tendsto_subtype_rng, nhds_prod_eq, tendsto_prod_iff']
  refine ⟨?_, ?_⟩
  · rw [tendsto_pi_nhds]
    intro k
    rw [ContinuousMap.tendsto_iff_tendstoLocallyUniformly,
      tendstoLocallyUniformly_iff_forall_isCompact]
    intro K hKc
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    obtain ⟨M, hM⟩ := hKc.isBounded.subset_closedBall (0 : ℝ)
    let N0 : ℕ := max (Nat.ceil (max M 0)) (Nat.ceil (1 / ε)) + 2
    filter_upwards [eventually_ge_atTop N0] with j hj x hxK
    have hxM : |x| ≤ M := by
      have := hM hxK
      simpa only [ge_iff_le, Metric.mem_closedBall, dist_zero_right, Real.norm_eq_abs] using this
    have hxj : |x| ≤ (j : ℝ) := by
      have h1 : M ≤ max M 0 := le_max_left M 0
      have h2 : max M 0 ≤ (Nat.ceil (max M 0) : ℝ) := Nat.le_ceil _
      have h3 : (Nat.ceil (max M 0) : ℝ) ≤ (j : ℝ) := by
        exact_mod_cast (show Nat.ceil (max M 0) ≤ j by omega)
      linarith
    have hx_in : (tSeq j : ℝ) + x ∈ Ioo (Lpt j) (Rpt j) := by
      have h1 := abs_le.1 hxj
      unfold Lpt Rpt; constructor <;> linarith
    have htent1 : tent j ((tSeq j : ℝ) + x) = 1 :=
      tent_eq_one_of_mem_inner (by linarith [(abs_le.1 hxj).1]) (by linarith [(abs_le.1 hxj).2])
    change dist (F0 (k - 1) (x + 0)) (F0 (k - 0) (x + (tSeq j : ℝ))) < ε
    rw [add_zero, sub_zero, add_comm x (tSeq j : ℝ)]
    by_cases hk : k ≤ 0
    · rw [F0_eq_zero_of_le (by omega), F0_eq_zero_of_le (by omega), dist_self]
      exact hε
    · by_cases hk1 : k = 1
      · subst hk1
        rw [F0_eq_zero_of_le (by omega)]
        change dist (0 : ℝ) (baseFn ((tSeq j : ℝ) + x)) < ε
        rw [baseFn_eq_on hx_in, htent1]
        simp only [sub_self, zero_add, one_mul, Real.dist_eq, zero_sub, abs_neg]
        rw [abs_of_pos (by positivity)]
        have hlt : 1 / ε < ((j + 2 : ℕ) : ℝ) := by
          have h1 : 1 / ε ≤ (Nat.ceil (1 / ε) : ℝ) := Nat.le_ceil _
          have h2 : (Nat.ceil (1 / ε) : ℝ) < ((j + 2 : ℕ) : ℝ) := by
            exact_mod_cast (by omega : Nat.ceil (1 / ε) < j + 2)
          linarith
        exact (div_lt_iff₀ (by positivity)).2 (by
          have := (div_lt_iff₀ hε).1 hlt; linarith)
      · have hpos1 : 0 < k - 1 := by omega
        have hpos0 : 0 < k := by omega
        have htoNat : (k - 1).toNat = (k - 1 - 1).toNat + 1 := by omega
        change dist (F0 (k - 1) x) (F0 k ((tSeq j : ℝ) + x)) < ε
        simp only [F0, hpos1, hpos0, ↓reduceIte, ContinuousMap.coe_mk, htoNat, posFn]
        rw [stepFn_eq_on _ hx_in, htent1]
        simp only [sub_self, zero_add, one_mul, add_sub_cancel_left, dist_self]
        exact hε
  · rw [nhds_prod_eq, tendsto_prod_iff']
    refine ⟨?_, ?_⟩
    · have heq : (fun j : ℕ ↦ (seq j).val.2.1) = fun _ ↦ (0 : AddCircle (1 : ℝ)) :=
        funext fun j ↦ by
        change (0 : AddCircle (1 : ℝ)) + ((tSeq j : ℝ) : AddCircle (1 : ℝ)) = 0
        rw [zero_add, QuotientAddGroup.eq_zero_iff]
        exact ⟨(tSeq j : ℤ), by simp only [zsmul_eq_mul, Int.cast_natCast, mul_one]⟩
      change Tendsto (fun j ↦ (seq j).val.2.1) atTop (𝓝 ((0 : AddCircle (1 : ℝ)) + (0 : ℝ)))
      rw [heq, QuotientAddGroup.mk_zero, add_zero]
      exact tendsto_const_nhds
    · change Tendsto (fun j ↦ (0 : AddCircle (1 : ℝ)) +
          ((Real.sqrt 2 * (tSeq j : ℝ) : ℝ) : AddCircle (1 : ℝ))) atTop
        (𝓝 ((0 : AddCircle (1 : ℝ)) + ((Real.sqrt 2 * 0 : ℝ) : AddCircle (1 : ℝ))))
      simp only [zero_add, mul_zero]
      have heq : (fun j : ℕ ↦ ((Real.sqrt 2 * (tSeq j : ℝ) : ℝ) : AddCircle (1 : ℝ))) =
          fun j ↦ ((Real.sqrt 2 * (tSeq j : ℝ) - (pSeq j : ℝ) : ℝ) : AddCircle (1 : ℝ)) :=
        funext fun j ↦ by
          rw [QuotientAddGroup.mk_sub]
          have hp0 : ((pSeq j : ℝ) : AddCircle (1 : ℝ)) = 0 := by
            rw [QuotientAddGroup.eq_zero_iff]
            exact ⟨pSeq j, by simp only [zsmul_eq_mul, mul_one]⟩
          rw [hp0, sub_zero]
      rw [heq]
      have hzero : Tendsto (fun j : ℕ ↦ Real.sqrt 2 * (tSeq j : ℝ) - (pSeq j : ℝ)) atTop (𝓝 0) := by
        rw [Metric.tendsto_atTop]
        intro ε hε
        obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
        refine ⟨N, fun j hj ↦ ?_⟩
        rw [Real.dist_eq, sub_zero]
        refine lt_trans (dirichlet_approx j) ?_
        have hlt : 1 / ε < ((j + 2 : ℕ) : ℝ) := by
          have : (N : ℝ) < ((j + 2 : ℕ) : ℝ) := by exact_mod_cast (by omega : N < j + 2)
          linarith
        exact (div_lt_iff₀ (by positivity)).2 (by have := (div_lt_iff₀ hε).1 hlt; linarith)
      have hcont_mk : Continuous (fun r : ℝ ↦ (r : AddCircle (1 : ℝ))) :=
        QuotientAddGroup.continuous_mk
      have hres := hcont_mk.continuousAt.tendsto.comp hzero
      rw [QuotientAddGroup.mk_zero] at hres
      exact hres

/-- `Space` is not bihomogeneous: no autohomeomorphism can swap `mkSpace 0 0` and `mkSpace 1 0`. -/
theorem not_bihomogeneous : ¬BihomogeneousSpace Space := by
  intro hbi
  obtain ⟨h, h01, h10⟩ := hbi.out (mkSpace 0 0) (mkSpace 1 0)
  let P0 : Set Space := {p : Space | ∃ t : ℝ, p = mkSpace 0 t}
  let P1 : Set Space := {p : Space | ∃ t : ℝ, p = mkSpace 1 t}
  have hP0_img : h '' P0 ⊆ P1 := by
    rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
    have hj : Joined (mkSpace 0 0) (mkSpace 0 t) := joined_of_same_level 0 0 t
    have hj' : Joined (mkSpace 1 0) (h (mkSpace 0 t)) := by
      rw [← h01]
      exact ⟨(Classical.choice hj).map h.continuous⟩
    obtain ⟨n, u, hnu⟩ := (h (mkSpace 0 t)).property
    have hEq : h (mkSpace 0 t) = mkSpace n u := Subtype.ext hnu
    rw [hEq] at hj'
    have hn : 1 = n := level_eq_of_joined hj'
    exact ⟨u, hn ▸ hEq⟩
  have hcl_mem : mkSpace 0 0 ∈ closure P1 := by
    have h1 : mkSpace 1 0 ∈ closure P0 := mkSpace_one_mem_closure_level_zero
    have h2 : h (mkSpace 1 0) ∈ closure (h '' P0) :=
      image_closure_subset_closure_image h.continuous ⟨mkSpace 1 0, h1, rfl⟩
    rw [h10] at h2
    exact closure_mono hP0_img h2
  have hF1_closed : IsClosed {p : Space | p.val.1 1 0 = 0} :=
    isClosed_eq ((continuous_eval_const (0 : ℝ)).comp
      ((continuous_apply (1 : ℤ)).comp (continuous_fst.comp continuous_subtypeVal)))
      continuous_const
  have hP1_sub : P1 ⊆ {p : Space | p.val.1 1 0 = 0} := by
    rintro _ ⟨t, rfl⟩
    change (orbitPt 1 t).1 1 0 = 0
    rw [orbitPt_eval_zero]
    exact F0_eq_zero_of_le (by omega) t
  have h0_zero : (mkSpace 0 0).val.1 1 0 = 0 := by
    have hmem : mkSpace 0 0 ∈ {p : Space | p.val.1 1 0 = 0} :=
      hF1_closed.closure_eq ▸ closure_mono hP1_sub hcl_mem
    exact hmem
  have h0_pos : 0 < (mkSpace 0 0).val.1 1 0 := by
    change 0 < (orbitPt 0 0).1 1 0
    rw [orbitPt_eval_zero]
    exact F0_pos_of_pos (by omega) 0
  linarith

end IrrationalShiftOrbit

/-- TBE-OP-5043 holds: `IrrationalShiftOrbit.Space` is a metrizable, `T0`, homogeneous space that
is not bihomogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x030HomogeneousAndNotBihomogeneousAndMetrizable :=
  ⟨IrrationalShiftOrbit.Space, inferInstance,
    IrrationalShiftOrbit.not_bihomogeneous,
    IrrationalShiftOrbit.homogeneous,
    IrrationalShiftOrbit.metrizable,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5043

end
end _Consolidated_006

-- Source: TbeOp5053.lean
section _Consolidated_007

/-!
# TBE-OP-5053: a compact $T_0$ space with open homeomorphism orbits is $T_1$

We disprove `FrontierMined.HomeomorphismGroupsRowMUA3x040OpenOrbitsAndNotT1AndCompact`: there is
no compact $T_0$ space with open homeomorphism orbits that fails to be $T_1$. If all orbits are
open, each orbit is also closed (its complement is a union of orbits), so it contains a closed
point, as every nonempty closed subset of a compact $T_0$ space does. Homeomorphisms map closed
points to closed points, so every point of the orbit is closed.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5053

open Set TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5053 fails: every compact $T_0$ space with open homeomorphism orbits is $T_1$. -/
theorem disproved :
    ¬FrontierMined.HomeomorphismGroupsRowMUA3x040OpenOrbitsAndNotT1AndCompact := by
  rintro ⟨X, _, _, ho, _, h1⟩
  refine h1 ⟨fun y ↦ ?_⟩
  set O : Set X := {z | ∃ h : X ≃ₜ X, h y = z} with hO
  have hOc : IsClosed O := by
    refine isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun z hz ↦ ?_)
    refine ⟨{w | ∃ h : X ≃ₜ X, h z = w}, ?_, ho.out z, ⟨Homeomorph.refl X, rfl⟩⟩
    rintro w ⟨k, rfl⟩ ⟨h, hh⟩
    exact hz ⟨h.trans k.symm, by simp [hh]⟩
  obtain ⟨x₀, ⟨h, rfl⟩, hx₀⟩ := hOc.exists_closed_singleton ⟨y, Homeomorph.refl X, rfl⟩
  have := h.symm.isClosedMap _ hx₀
  simpa only [image_singleton, Homeomorph.symm_apply_apply] using this

end TopologyByExample.OpenProblems.Solutions.TbeOp5053

end
end _Consolidated_007

-- Source: TbeOp5054.lean
section _Consolidated_008

/-!
# TBE-OP-5054: a connected `T₀` space with infinitely many orbits and no HFPP

We prove `HomeomorphismGroupsRowMUA3x041NotFinitelyManyOrbitsAndNotHomeomorphismFixHF6291A`:
there exists a connected `T₀` space with infinitely many homeomorphism orbits that fails the
homeomorphism fixed-point property.

Witness: `Topology.WithUpperSet (ℕ ×ₗ ℤ)`, the Alexandrov upper-set topology on the
lexicographic product `ℕ ×ₗ ℤ`. Because `ℕ ×ₗ ℤ` is linearly ordered, any two nonempty open
(upper) sets meet at the maximum of two witnesses, so the space is connected (and `T₀`). The
order automorphism `(n, k) ↦ (n, k + 1)` is a fixed-point-free homeomorphism. Any
autohomeomorphism is an order isomorphism of `ℕ ×ₗ ℤ`, hence preserves the relation "the closed
interval between `x` and `y` is finite", which holds iff `x` and `y` share the same `ℕ`-coordinate;
the induced order automorphism of `ℕ` is the identity, so every homeomorphism preserves the
`ℕ`-coordinate and there are infinitely many orbits.

Standard construction; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5054

private abbrev Sp : Type := WithUpperSet (ℕ ×ₗ ℤ)

private theorem preconnected : PreconnectedSpace Sp :=
  (preconnectedSpace_iff_clopen (α := Sp)).2 fun U hU ↦ by
    by_cases hU' : U.Nonempty
    · right
      by_contra hne
      obtain ⟨x, hx⟩ := hU'
      obtain ⟨y, hy⟩ := Set.nonempty_compl.2 hne
      have hUo : IsUpperSet U := (IsUpperSet.isOpen_iff_isUpperSet (α := Sp)).1 hU.isOpen
      have hCo : IsUpperSet Uᶜ :=
        (IsUpperSet.isOpen_iff_isUpperSet (α := Sp)).1 hU.isClosed.isOpen_compl
      exact hCo (le_max_right x y) hy (hUo (le_max_left x y) hx)
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hU')

private def orderIsoOfHomeo (h : Sp ≃ₜ Sp) : (ℕ ×ₗ ℤ) ≃o (ℕ ×ₗ ℤ) where
  toEquiv := (WithUpperSet.ofUpperSet.symm.trans h.toEquiv).trans WithUpperSet.ofUpperSet
  map_rel_iff' := by
    intro a b
    have hmono : ∀ (g : Sp ≃ₜ Sp) (x y : Sp), x ≤ y → g x ≤ g y := fun g x y hxy ↦
      IsUpperSet.specializes_iff_le.mp ((IsUpperSet.specializes_iff_le.mpr hxy).map g.continuous)
    constructor
    · intro hab
      have h1 : WithUpperSet.ofUpperSet.symm a ≤ WithUpperSet.ofUpperSet.symm b := by
        simpa using hmono h.symm (h (WithUpperSet.ofUpperSet.symm a))
          (h (WithUpperSet.ofUpperSet.symm b)) hab
      exact h1
    · intro hab
      exact hmono h (WithUpperSet.toUpperSet a) (WithUpperSet.toUpperSet b) hab

private theorem finite_Icc_iff (x y : ℕ ×ₗ ℤ) :
    (Icc (min x y) (max x y)).Finite ↔ (ofLex x).1 = (ofLex y).1 := by
  have aux : ∀ a b : ℕ ×ₗ ℤ, a ≤ b → ((Icc a b).Finite ↔ (ofLex a).1 = (ofLex b).1) := by
    intro a b hab
    constructor
    · intro hfin
      by_contra hne
      have hlt : (ofLex a).1 < (ofLex b).1 := by
        rcases Prod.Lex.le_iff.1 hab with h1 | ⟨h1, _⟩
        · exact h1
        · exact absurd h1 hne
      let f : ℕ → ℕ ×ₗ ℤ := fun k ↦ toLex ((ofLex a).1, (ofLex a).2 + (k : ℤ))
      have hinj : Injective f := fun k₁ k₂ hk ↦ by
        have := congrArg (fun p : ℕ ×ₗ ℤ ↦ (ofLex p).2) hk
        dsimp only [ofLex_toLex, f] at this
        omega
      have hsub : range f ⊆ Icc a b := by
        rintro _ ⟨k, rfl⟩
        refine ⟨?_, ?_⟩
        · exact Prod.Lex.le_iff.2 (Or.inr ⟨rfl, by dsimp only [ofLex_toLex, f]; omega⟩)
        · exact Prod.Lex.le_iff.2 (Or.inl hlt)
      exact Set.infinite_range_of_injective hinj (hfin.subset hsub)
    · intro heq
      have hsub : Icc a b ⊆
          (fun z : ℤ ↦ toLex ((ofLex a).1, z)) '' Icc (ofLex a).2 (ofLex b).2 := by
        intro z ⟨haz, hzb⟩
        have hz1 : (ofLex z).1 = (ofLex a).1 := by
          have h1 : (ofLex a).1 ≤ (ofLex z).1 := by
            rcases Prod.Lex.le_iff.1 haz with h | ⟨h, _⟩ <;> omega
          have h2 : (ofLex z).1 ≤ (ofLex b).1 := by
            rcases Prod.Lex.le_iff.1 hzb with h | ⟨h, _⟩ <;> omega
          omega
        refine ⟨(ofLex z).2, ⟨?_, ?_⟩, ?_⟩
        · rcases Prod.Lex.le_iff.1 haz with h | ⟨_, h⟩
          · omega
          · exact h
        · rcases Prod.Lex.le_iff.1 hzb with h | ⟨_, h⟩
          · omega
          · exact h
        · apply ofLex.injective
          exact Prod.ext hz1.symm rfl
      exact ((Set.finite_Icc (ofLex a).2 (ofLex b).2).image _).subset hsub
  rcases le_total x y with hxy | hyx
  · rw [min_eq_left hxy, max_eq_right hxy]
    exact aux x y hxy
  · rw [min_eq_right hyx, max_eq_left hyx, eq_comm]
    exact aux y x hyx

private theorem fst_eq_of_homeo (h : Sp ≃ₜ Sp) (x : Sp) :
    (ofLex (WithUpperSet.ofUpperSet (h x))).1 = (ofLex (WithUpperSet.ofUpperSet x)).1 := by
  let e := orderIsoOfHomeo h
  have hsame : ∀ a b : ℕ ×ₗ ℤ, (ofLex (e a)).1 = (ofLex (e b)).1 ↔ (ofLex a).1 = (ofLex b).1 := by
    intro a b
    rw [← finite_Icc_iff, ← finite_Icc_iff]
    have himg : e '' Icc (min a b) (max a b) = Icc (min (e a) (e b)) (max (e a) (e b)) := by
      have hmin : e (min a b) = min (e a) (e b) := by
        rcases le_total a b with h | h
        · rw [min_eq_left h, min_eq_left (e.monotone h)]
        · rw [min_eq_right h, min_eq_right (e.monotone h)]
      have hmax : e (max a b) = max (e a) (e b) := by
        rcases le_total a b with h | h
        · rw [max_eq_right h, max_eq_right (e.monotone h)]
        · rw [max_eq_left h, max_eq_left (e.monotone h)]
      rw [← hmin, ← hmax]
      ext z
      simp only [mem_image, mem_Icc]
      constructor
      · rintro ⟨w, ⟨hw1, hw2⟩, rfl⟩
        exact ⟨e.monotone hw1, e.monotone hw2⟩
      · rintro ⟨hz1, hz2⟩
        exact ⟨e.symm z, ⟨by simpa using e.symm.monotone hz1, by simpa using e.symm.monotone hz2⟩,
          e.apply_symm_apply z⟩
    rw [← himg]
    exact Set.finite_image_iff e.injective.injOn
  let f : ℕ → ℕ := fun n ↦ (ofLex (e (toLex (n, 0)))).1
  let g : ℕ → ℕ := fun n ↦ (ofLex (e.symm (toLex (n, 0)))).1
  have hf_mono : StrictMono f := by
    intro m n hmn
    have hlt : e (toLex (m, 0)) < e (toLex (n, 0)) :=
      e.strictMono (Prod.Lex.lt_iff.2 (Or.inl hmn))
    have hle : f m ≤ f n := by
      dsimp only [f]
      rcases Prod.Lex.lt_iff.1 hlt with h | ⟨h, _⟩ <;> omega
    have hne : f m ≠ f n := fun heq ↦ hmn.ne ((hsame _ _).1 heq)
    omega
  have hg_mono : StrictMono g := by
    intro m n hmn
    have hlt : e.symm (toLex (m, 0)) < e.symm (toLex (n, 0)) :=
      e.symm.strictMono (Prod.Lex.lt_iff.2 (Or.inl hmn))
    have hle : g m ≤ g n := by
      dsimp only [g]
      rcases Prod.Lex.lt_iff.1 hlt with h | ⟨h, _⟩ <;> omega
    have hne : g m ≠ g n := by
      intro heq
      have := (hsame (e.symm (toLex (m, 0))) (e.symm (toLex (n, 0)))).2 heq
      simp only [OrderIso.apply_symm_apply, ofLex_toLex] at this
      exact hmn.ne this
    omega
  have hgf : ∀ n, g (f n) = n := by
    intro n
    have h1 : (ofLex (e (toLex (n, 0)))).1 = (ofLex (e (e.symm (toLex (f n, 0))))).1 := by
      rw [e.apply_symm_apply]; rfl
    exact ((hsame (toLex (n, 0)) (e.symm (toLex (f n, 0)))).1 h1).symm
  have hf_id : ∀ n, f n = n := fun n ↦ by
    have h1 : n ≤ f n := hf_mono.id_le n
    have h2 : f n ≤ g (f n) := hg_mono.id_le (f n)
    rw [hgf] at h2
    omega
  set a := WithUpperSet.ofUpperSet x
  have hblk : (ofLex a).1 = (ofLex (toLex ((ofLex a).1, 0))).1 := rfl
  have hres := (hsame a (toLex ((ofLex a).1, 0))).2 hblk
  have hres' : (ofLex (WithUpperSet.ofUpperSet (h x))).1 = f (ofLex a).1 := by
    simpa [e, f, orderIsoOfHomeo, a] using hres
  rw [hres', hf_id]

private theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Sp := by
  intro ⟨hfin⟩
  let q : Quotient (homeoOrbitSetoid Sp) → ℕ :=
    Quotient.lift (fun x : Sp ↦ (ofLex (WithUpperSet.ofUpperSet x)).1)
      (fun x y ⟨h, hxy⟩ ↦ by rw [← hxy, fst_eq_of_homeo])
  have hsurj : Surjective q := fun n ↦ ⟨Quotient.mk _ (WithUpperSet.toUpperSet (toLex (n, 0))), rfl⟩
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ) (Finite.of_surjective q hsurj)

private def shiftOrder : (ℕ ×ₗ ℤ) ≃o (ℕ ×ₗ ℤ) where
  toFun p := toLex ((ofLex p).1, (ofLex p).2 + 1)
  invFun p := toLex ((ofLex p).1, (ofLex p).2 - 1)
  left_inv p := by apply ofLex.injective; exact Prod.ext rfl (by simp)
  right_inv p := by apply ofLex.injective; exact Prod.ext rfl (by simp)
  map_rel_iff' := by
    intro a b
    simp only [Prod.Lex.le_iff]
    constructor <;> rintro (h | ⟨h1, h2⟩)
    · exact Or.inl h
    · exact Or.inr ⟨h1, by dsimp only [Equiv.coe_fn_mk, ofLex_toLex] at h2; omega⟩
    · exact Or.inl h
    · exact Or.inr ⟨h1, by dsimp only [Equiv.coe_fn_mk, ofLex_toLex]; omega⟩

private theorem not_hfpp : ¬HomeomorphismFixedPointProperty Sp := by
  intro h
  let sh : Sp ≃ₜ Sp :=
    { toEquiv :=
        (WithUpperSet.ofUpperSet.trans shiftOrder.toEquiv).trans WithUpperSet.ofUpperSet.symm
      continuous_toFun := by
        rw [continuous_def]
        intro U hU
        rw [IsUpperSet.isOpen_iff_isUpperSet] at hU ⊢
        intro a b hab ha
        exact hU (shiftOrder.monotone hab) ha
      continuous_invFun := by
        rw [continuous_def]
        intro U hU
        rw [IsUpperSet.isOpen_iff_isUpperSet] at hU ⊢
        intro a b hab ha
        exact hU (shiftOrder.symm.monotone hab) ha }
  obtain ⟨x, hx⟩ := h.out sh
  have h2 := congrArg (fun y : Sp ↦ (ofLex (WithUpperSet.ofUpperSet y)).2) hx
  simp only [shiftOrder, WithUpperSet.ofUpperSet_symm, Homeomorph.homeomorph_mk_coe,
      Equiv.trans_apply, Equiv.coe_fn_mk, WithUpperSet.ofUpperSet_toUpperSet, ofLex_toLex,
      add_eq_left, one_ne_zero, sh] at h2

/-- Solution to TBE-OP-5054. -/
theorem proved : HomeomorphismGroupsRowMUA3x041NotFinitelyManyOrbitsAndNotHomeomorphismFixHF6291A :=
  ⟨Sp, inferInstance, preconnected, not_finitelyManyOrbits, not_hfpp, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5054

end
end _Consolidated_008

-- Source: TbeOp5061.lean
section _Consolidated_009

/-!
# TBE-OP-5061: a compact-open, SLH, Hausdorff space that is not countable dense homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA4x048CompactOpenHomeoGroupAndStronglyLocallyHomoH1F7774`.
The witness is the generalized Cantor cube `X := I → Bool`, where `I := {A : Set ℕ // A ∈ 𝒰}` for
a fixed non-principal ultrafilter `𝒰 := Ultrafilter.of Filter.cofinite` on `ℕ`:

* `X` is compact and Hausdorff (`T2Space`, hence `T0Space`), so `Homeo(X)` is a compact-open
  topological group by Arens's theorem (`HomeoGroups.compact_t2_compactOpenHomeoGroup`).
* `X` is strongly locally homogeneous: every basic clopen cylinder `U = {y | ∀ i ∈ F, y i = x i}`
  admits the clopen-supported involution `z ↦ (if z ∈ U then z ⊕ a ⊕ b else z)` sending `a ↦ b`.
* `X` is not countable dense homogeneous:
  - By Fichtenholz–Kantorovich on `E = Finset ℕ × Finset (Finset ℕ)`, `X` has an explicit
    countable dense sequence `e : E → X`.
  - Modifying `e` via `d (k, n) A := if n ∈ A.val then e k A else false` produces a countable
    dense subset `D₁ := insert (const true) (range d)` in which no nontrivial sequence converges
    to `const true` (using the ultrafilter property of `𝒰`).
  - On the other hand, adding finite XORs of the coordinate indicators `cs m A := decide (A = A_m)`
    (for `A_m = {m}ᶜ ∈ 𝒰`) to `range e` produces a countable dense subset `D₂` in which every point
    is the limit of a nontrivial sequence in `D₂`.
  - Hence no autohomeomorphism can map `D₁` onto `D₂`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5061

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5061 holds: `UltrafilterCantorCube.Cube` is a compact Hausdorff (hence compact-open),
strongly locally homogeneous space that is not countable dense homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x048CompactOpenHomeoGroupAndStronglyLocallyHomoH1F7774 :=
  ⟨UltrafilterCantorCube.Cube, inferInstance,
    HomeoGroups.compact_t2_compactOpenHomeoGroup,
    UltrafilterCantorCube.not_cdh,
    UltrafilterCantorCube.slh,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5061

end
end _Consolidated_009

-- Source: TbeOp5065.lean
section _Consolidated_010

/-!
# Strong local homogeneity in a non-`T₁` space with a compact-open homeomorphism group

A node at rational height carries a set of branch marks strictly below that height. The
topology has the strict upper cones as a basis. The cone through a node admits supported
height changes and changes of branch marks. For continuity of inversion, two test nodes
in different branches give an upper bound on the position of a common predecessor.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5065

/-- A node of the tree of branch histories at rational heights. -/
structure Node where
  /-- Height at which the history ends. -/
  height : ℚ
  /-- Rational heights at which the marked branch was taken. -/
  marks : Set ℚ
  below : marks ⊆ Iio height

private theorem node_eq {a b : Node} (h : a.height = b.height) (hm : a.marks = b.marks) :
    a = b := by
  cases a
  cases b
  cases h
  cases hm
  rfl

/-- Truncation of a node's branch history at a prescribed height. -/
def cut (a : Node) (t : ℚ) : Node :=
  ⟨t, a.marks ∩ Iio t, inter_subset_right⟩

instance : PartialOrder Node where
  le a b := a.height ≤ b.height ∧ a.marks = b.marks ∩ Iio a.height
  le_refl a := ⟨le_rfl, (inter_eq_left.mpr a.below).symm⟩
  le_trans a b c hab hbc := by
    refine ⟨hab.1.trans hbc.1, ?_⟩
    rw [hab.2, hbc.2, inter_assoc, inter_eq_right.mpr (Iio_subset_Iio hab.1)]
  le_antisymm a b hab hba := by
    have hh := le_antisymm hab.1 hba.1
    exact node_eq hh (by rw [hab.2, hh, inter_eq_left.mpr b.below])

private theorem le_def {a b : Node} :
    a ≤ b ↔ a.height ≤ b.height ∧ a.marks = b.marks ∩ Iio a.height :=
  Iff.rfl

private theorem lt_def {a b : Node} :
    a < b ↔ a.height < b.height ∧ a.marks = b.marks ∩ Iio a.height := by
  constructor
  · intro h
    obtain ⟨hh, hm⟩ := le_def.mp h.le
    refine ⟨hh.lt_of_ne ?_, hm⟩
    intro he
    exact h.ne (node_eq he (hm.trans (by rw [he, inter_eq_left.mpr b.below])))
  · rintro ⟨hh, hm⟩
    exact lt_of_le_not_ge (le_def.mpr ⟨hh.le, hm⟩) fun h ↦
      hh.not_ge (le_def.mp h).1

private theorem cut_le (a : Node) {t : ℚ} (h : t ≤ a.height) : cut a t ≤ a :=
  le_def.mpr ⟨h, rfl⟩

/-- Truncation at a strictly smaller height is a strict predecessor. -/
theorem cut_lt (a : Node) {t : ℚ} (h : t < a.height) : cut a t < a :=
  lt_def.mpr ⟨h, rfl⟩

private theorem lower_le {a b c : Node} (ha : a ≤ c) (hb : b ≤ c)
    (hh : a.height ≤ b.height) : a ≤ b := by
  refine le_def.mpr ⟨hh, ?_⟩
  rw [(le_def.mp ha).2, (le_def.mp hb).2, inter_assoc,
    inter_eq_right.mpr (Iio_subset_Iio hh)]

private theorem lower_total {a b c : Node} (ha : a ≤ c) (hb : b ≤ c) :
    a ≤ b ∨ b ≤ a :=
  (le_total a.height b.height).imp (lower_le ha hb) (lower_le hb ha)

private theorem node_between {a b : Node} (h : a < b) : ∃ c, a < c ∧ c < b := by
  obtain ⟨t, hat, htb⟩ := exists_between (lt_def.mp h).1
  refine ⟨cut b t, ?_, cut_lt b htb⟩
  exact lt_of_le_of_ne (lower_le h.le (cut_le b htb.le) hat.le)
    (fun he ↦ hat.ne (congrArg Node.height he))

/-- The strict upper cone through a node. -/
def cone (a : Node) : Set Node := Ioi a

instance : TopologicalSpace Node where
  IsOpen U := ∀ x ∈ U, ∃ a, a < x ∧ cone a ⊆ U
  isOpen_univ := fun x _ ↦ ⟨cut x (x.height - 1), cut_lt x (by linarith), subset_univ _⟩
  isOpen_inter := by
    intro U V hU hV x hx
    obtain ⟨a, ha, haU⟩ := hU x hx.1
    obtain ⟨b, hb, hbV⟩ := hV x hx.2
    rcases lower_total ha.le hb.le with hab | hba
    · exact ⟨b, hb, fun z hz ↦ ⟨haU (hab.trans_lt hz), hbV hz⟩⟩
    · exact ⟨a, ha, fun z hz ↦ ⟨haU hz, hbV (hba.trans_lt hz)⟩⟩
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, haU⟩ := hS U hU x hxU
    exact ⟨a, ha, haU.trans (subset_sUnion_of_mem hU)⟩

private theorem open_iff {U : Set Node} :
    IsOpen U ↔ ∀ x ∈ U, ∃ a, a < x ∧ cone a ⊆ U :=
  Iff.rfl

/-- Strict upper cones form open sets. -/
theorem isOpen_cone (a : Node) : IsOpen (cone a) := by
  intro x hx
  obtain ⟨c, hac, hcx⟩ := node_between hx
  exact ⟨c, hcx, fun _ hz ↦ hac.trans hz⟩

private theorem specializes_iff {a b : Node} : a ⤳ b ↔ b ≤ a := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    have hc (t : ℚ) (ht : t < b.height) : cut b t < a :=
      h _ (isOpen_cone _) (cut_lt b ht)
    have hh : b.height ≤ a.height := by
      by_contra! hn
      obtain ⟨t, hat, htb⟩ := exists_between hn
      exact hat.not_gt (lt_def.mp (hc t htb)).1
    refine le_def.mpr ⟨hh, ?_⟩
    ext t
    by_cases ht : t < b.height
    · obtain ⟨r, htr, hrb⟩ := exists_between ht
      have hm := Set.ext_iff.mp (lt_def.mp (hc r hrb)).2 t
      simpa only [mem_inter_iff, mem_Iio, ht, and_true, cut, htr] using hm
    · have hnb : t ∉ b.marks := fun htb ↦ ht (b.below htb)
      simp only [hnb, mem_inter_iff, mem_Iio, ht, and_false]
  · intro h U hU hbu
    obtain ⟨c, hc, hcu⟩ := open_iff.mp hU b hbu
    exact hcu (hc.trans_le h)

instance : T0Space Node := by
  refine (t0Space_iff_inseparable Node).mpr fun a b h ↦ ?_
  obtain ⟨hab, hba⟩ := inseparable_iff_specializes_and.mp h
  exact le_antisymm (specializes_iff.mp hba) (specializes_iff.mp hab)

/-- The tree has distinct comparable points, so its topology is not `T₁`. -/
theorem not_t1 : ¬T1Space Node := by
  intro h
  let a : Node := ⟨0, ∅, empty_subset _⟩
  have hlt : cut a (-1) < a := cut_lt a (by norm_num [a])
  exact hlt.ne (specializes_iff_eq.mp (specializes_iff.mpr hlt.le)).symm

private theorem homeomorph_mono (f : Node ≃ₜ Node) : Monotone f :=
  fun _ _ h ↦ specializes_iff.mp ((specializes_iff.mpr h).map f.continuous)

private theorem homeomorph_strictMono (f : Node ≃ₜ Node) : StrictMono f :=
  (homeomorph_mono f).strictMono_of_injective f.injective

private theorem continuous_orderIso (e : Node ≃o Node) : Continuous e := by
  refine continuous_def.mpr fun U hU ↦ open_iff.mpr fun x hx ↦ ?_
  obtain ⟨a, ha, haU⟩ := open_iff.mp hU (e x) hx
  refine ⟨e.symm a, e.symm_apply_lt.mpr ha, fun y hy ↦ haU ?_⟩
  change a < e y
  simpa only [e.apply_symm_apply] using e.strictMono hy

private def orderHomeo (e : Node ≃o Node) : Node ≃ₜ Node :=
  ⟨e.toEquiv, continuous_orderIso e, continuous_orderIso e.symm⟩

private def relabel (e : ℚ ≃o ℚ) (a : Node) : Node :=
  ⟨e a.height, e '' a.marks, fun _ ⟨_t, ht, he⟩ ↦ he ▸ e.strictMono (a.below ht)⟩

private theorem relabel_le_iff (e : ℚ ≃o ℚ) {a b : Node} :
    relabel e a ≤ relabel e b ↔ a ≤ b := by
  rw [le_def, le_def]
  change e a.height ≤ e b.height ∧ e '' a.marks = e '' b.marks ∩ Iio (e a.height) ↔ _
  have hio : e '' Iio a.height = Iio (e a.height) := by
    ext t
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact e.strictMono hs
    · intro ht
      exact ⟨e.symm t, e.symm_apply_lt.mpr ht, e.apply_symm_apply _⟩
  rw [← hio, ← image_inter e.injective, e.le_iff_le,
    (image_injective.mpr e.injective).eq_iff]

private def relabelIso (e : ℚ ≃o ℚ) : Node ≃o Node where
  toFun := relabel e
  invFun := relabel e.symm
  left_inv a := node_eq (e.symm_apply_apply _) (by
    change e.symm '' (e '' a.marks) = _
    rw [image_image]
    simp only [OrderIso.symm_apply_apply, image_id'])
  right_inv a := node_eq (e.apply_symm_apply _) (by
    change e '' (e.symm '' a.marks) = _
    rw [image_image]
    simp only [OrderIso.apply_symm_apply, image_id'])
  map_rel_iff' := relabel_le_iff e

private def toggle (D : Set ℚ) (a : Node) : Node :=
  ⟨a.height, a.marks ∆ (D ∩ Iio a.height),
    fun t ht ↦ (show t ∈ a.marks \ (D ∩ Iio a.height) ∨
      t ∈ (D ∩ Iio a.height) \ a.marks from ht).elim (fun h ↦ a.below h.1) (fun h ↦ h.1.2)⟩

private theorem toggle_involutive (D : Set ℚ) : Function.Involutive (toggle D) :=
  fun _a ↦ node_eq rfl (symmDiff_symmDiff_cancel_right _ _)

private theorem toggle_mono (D : Set ℚ) : Monotone (toggle D) := by
  intro a b hab
  obtain ⟨hh, hm⟩ := le_def.mp hab
  refine le_def.mpr ⟨hh, ?_⟩
  change a.marks ∆ (D ∩ Iio a.height) = (b.marks ∆ (D ∩ Iio b.height)) ∩ Iio a.height
  rw [hm]
  ext t
  have hsub : t ∈ Iio a.height → t ∈ Iio b.height := fun ht ↦ Iio_subset_Iio hh ht
  simp only [symmDiff, mem_union, Set.mem_sdiff, mem_inter_iff]
  tauto

private def toggleIso (D : Set ℚ) : Node ≃o Node where
  toFun := toggle D
  invFun := toggle D
  left_inv := toggle_involutive D
  right_inv := toggle_involutive D
  map_rel_iff' := by
    intro a b
    change toggle D a ≤ toggle D b ↔ a ≤ b
    refine ⟨fun h ↦ ?_, fun h ↦ toggle_mono D h⟩
    have hm := toggle_mono D h
    rw [toggle_involutive D a, toggle_involutive D b] at hm
    exact hm

private theorem freeze_below_relabel {e : ℚ ≃o ℚ} (a : Node)
    (h : ∀ t ≤ a.height, e t = t) : relabelIso e a = a := by
  refine node_eq (h _ le_rfl) ?_
  exact image_congr (fun t ht ↦ h t (a.below ht).le) |>.trans (image_id _)

private theorem freeze_below_toggle (D : Set ℚ) (a : Node) (h : Disjoint D (Iio a.height)) :
    toggleIso D a = a := by
  refine node_eq rfl ?_
  change a.marks ∆ (D ∩ Iio a.height) = a.marks
  rw [Set.disjoint_iff_inter_eq_empty.mp h]
  exact symmDiff_bot _

private theorem heightMove (a b c : ℚ) (hab : a < b) (hac : a < c) :
    ∃ e : ℚ ≃o ℚ, (∀ t ≤ a, e t = t) ∧ e b = c := by
  let d := (c - a) / (b - a)
  have hd : 0 < d := div_pos (sub_pos.mpr hac) (sub_pos.mpr hab)
  let f (t : ℚ) := if t ≤ a then t else a + d * (t - a)
  have hf : StrictMono f := by
    intro t u htu
    by_cases hua : u ≤ a
    · simpa [f, hua, htu.le.trans hua] using htu
    · rw [show f u = a + d * (u - a) by simp [f, hua]]
      by_cases hta : t ≤ a
      · rw [show f t = t by simp only [hta, ↓reduceIte, f]]
        linarith [mul_pos hd (sub_pos.mpr (lt_of_not_ge hua))]
      · rw [show f t = a + d * (t - a) by simp only [hta, ↓reduceIte, f]]
        exact add_lt_add_right (mul_lt_mul_of_pos_left (sub_lt_sub_right htu _) hd) _
  have hs : Function.Surjective f := by
    intro t
    by_cases ht : t ≤ a
    · exact ⟨t, by simp only [ht, ↓reduceIte, f]⟩
    · have hpos := div_pos (sub_pos.mpr (lt_of_not_ge ht)) hd
      refine ⟨a + (t - a) / d, ?_⟩
      have hn : ¬a + (t - a) / d ≤ a := by linarith
      simp only [f, ite_eq_right hn, add_sub_cancel_left]
      field_simp [hd.ne']
      ring
  refine ⟨hf.orderIsoOfSurjective f hs, fun t ht ↦ ite_eq_left ht, ?_⟩
  change f b = c
  simp only [f, ite_eq_right hab.not_ge, d]
  field_simp [(sub_pos.mpr hab).ne']
  ring

private theorem cone_move_global {a b c : Node} (hab : a < b) (hac : a < c) :
    ∃ e : Node ≃o Node, e a = a ∧ e b = c := by
  obtain ⟨f, hf, hfbc⟩ := heightMove a.height b.height c.height (lt_def.mp hab).1 (lt_def.mp hac).1
  let b' := relabelIso f b
  have hea := freeze_below_relabel a hf
  have hbb : b'.height = c.height := hfbc
  have hab' : a < b' := hea ▸ (relabelIso f).strictMono hab
  let D := b'.marks ∆ c.marks
  have hD : Disjoint D (Iio a.height) := by
    rw [Set.disjoint_left]
    intro t ht hta
    have h₁ := Set.ext_iff.mp (lt_def.mp hab').2 t
    have h₂ := Set.ext_iff.mp (lt_def.mp hac).2 t
    simp only [mem_inter_iff, hta, and_true] at h₁ h₂
    have he : t ∈ b'.marks ↔ t ∈ c.marks := h₁.symm.trans h₂
    simp only [symmDiff, mem_union, Set.mem_sdiff, he, and_not_self, or_self, D] at ht
  have hDb : D ⊆ Iio b'.height := by
    intro t ht
    exact (show t ∈ b'.marks \ c.marks ∨ t ∈ c.marks \ b'.marks from ht).elim
      (fun h ↦ b'.below h.1) (fun h ↦ hbb ▸ c.below h.1)
  refine ⟨(relabelIso f).trans (toggleIso D), ?_, ?_⟩
  · change toggleIso D (relabelIso f a) = a
    rw [hea]
    exact freeze_below_toggle D a hD
  · refine node_eq hbb ?_
    change b'.marks ∆ (D ∩ Iio b'.height) = c.marks
    rw [inter_eq_left.mpr hDb]
    exact symmDiff_symmDiff_cancel_left _ _

private theorem cone_mem_image_iff (e : Node ≃o Node) {a : Node} (ha : e a = a) (x : Node) :
    e x ∈ cone a ↔ x ∈ cone a := by
  change a < e x ↔ a < x
  conv_lhs => rw [← ha]
  exact e.lt_iff_lt

private noncomputable def localMap (e : Node ≃o Node) (a : Node) (x : Node) : Node := by
  classical
  exact if x ∈ cone a then e x else x

private theorem localMap_mono (e : Node ≃o Node) {a : Node} (ha : e a = a) :
    Monotone (localMap e a) := by
  classical
  intro x y hxy
  simp only [localMap]
  by_cases hy : y ∈ cone a
  · rw [ite_eq_left hy]
    by_cases hx : x ∈ cone a
    · rw [ite_eq_left hx]
      exact e.monotone hxy
    · rw [ite_eq_right hx]
      have hxa : x ≤ a := by
        rcases lower_total hxy (show a < y from hy).le with h | h
        · exact h
        · exact (lt_or_eq_of_le h).elim (fun hlt ↦ (hx hlt).elim) (fun he ↦ he.symm.le)
      exact hxa.trans ((cone_mem_image_iff e ha y).mpr hy : a < e y).le
  · have hx : x ∉ cone a := fun hx ↦ hy ((show a < x from hx).trans_le hxy)
    simpa only [hx, ↓reduceIte, hy, ge_iff_le] using hxy

private noncomputable def localIso (e : Node ≃o Node) {a : Node} (ha : e a = a) :
    Node ≃o Node := by
  classical
  have hsa : e.symm a = a := e.symm_apply_eq.mpr ha.symm
  have hleft (x : Node) : localMap e.symm a (localMap e a x) = x := by
    by_cases hx : x ∈ cone a
    · simp only [localMap, hx, ↓reduceIte, (cone_mem_image_iff e ha x).mpr hx,
        OrderIso.symm_apply_apply]
    · simp only [localMap, hx, ↓reduceIte]
  have hright (x : Node) : localMap e a (localMap e.symm a x) = x := by
    by_cases hx : x ∈ cone a
    · simp only [localMap, hx, ↓reduceIte, (cone_mem_image_iff e.symm hsa x).mpr hx,
        OrderIso.apply_symm_apply]
    · simp only [localMap, hx, ↓reduceIte]
  exact {
    toFun := localMap e a
    invFun := localMap e.symm a
    left_inv := hleft
    right_inv := hright
    map_rel_iff' := by
      intro x y
      change localMap e a x ≤ localMap e a y ↔ x ≤ y
      exact ⟨fun h ↦ by simpa only [hleft] using localMap_mono e.symm hsa h,
        fun h ↦ localMap_mono e ha h⟩ }

/-- The strict upper cones admit supported homeomorphisms moving any point to any other. -/
theorem slh : StronglyLocallyHomogeneousSpace Node := by
  classical
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨a, ha, haW⟩ := open_iff.mp hW x hx
  refine ⟨cone a, isOpen_cone a, ha, haW, fun b hb c hc ↦ ?_⟩
  obtain ⟨e, hea, heb⟩ := cone_move_global hb hc
  refine ⟨orderHomeo (localIso e hea), ?_, fun z hz ↦ ?_⟩
  · change localMap e a b = c
    simp only [localMap, hb, ↓reduceIte, heb]
  · change localMap e a z = z
    simp only [localMap, hz, ↓reduceIte]

private def branch (a : Node) (right : Bool) (d : ℚ) (hd : 0 < d) : Node :=
  ⟨a.height + d, a.marks ∪ (if right then {a.height} else ∅), by
    intro t ht
    rcases ht with h | h
    · exact (a.below h).trans (lt_add_of_pos_right _ hd)
    · by_cases hr : right
      · have he : t = a.height := by simpa only [hr, ↓reduceIte, mem_singleton_iff] using h
        exact he ▸ lt_add_of_pos_right _ hd
      · simp only [hr, Bool.false_eq_true, ↓reduceIte, mem_empty_iff_false] at h⟩

private theorem lt_branch (a : Node) (right : Bool) (d : ℚ) (hd : 0 < d) :
    a < branch a right d hd := by
  refine lt_def.mpr ⟨lt_add_of_pos_right _ hd, ?_⟩
  ext t
  have hnot : t = a.height → ¬t < a.height := by rintro rfl; exact lt_irrefl _
  by_cases hr : right <;> simp [branch, hr] <;> grind [Node.below]

private theorem branch_lt_branch (a : Node) (right : Bool) {d e : ℚ} (hd : 0 < d)
    (he : 0 < e) (hde : d < e) : branch a right d hd < branch a right e he := by
  refine lt_def.mpr ⟨add_lt_add_right hde _, ?_⟩
  exact (inter_eq_left.mpr (branch a right d hd).below).symm

private theorem continuous_eval (x : Node) :
    let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
    Continuous (fun f : Node ≃ₜ Node ↦ f x) := by
  let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
  have he : Continuous (fun f : C(Node, Node) ↦ f x) := continuous_eval_const x
  have hc : Continuous (Homeomorph.toContinuousMap : (Node ≃ₜ Node) → C(Node, Node)) :=
    continuous_induced_dom
  exact he.comp hc

private theorem continuous_eval_joint :
    let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
    Continuous (fun p : (Node ≃ₜ Node) × Node ↦ p.1 p.2) := by
  let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun ⟨f, x⟩ hx ↦ ?_
  obtain ⟨a, ha, haU⟩ := open_iff.mp hU (f x) hx
  have hax : f.symm a < x := by
    simpa only [Homeomorph.symm_apply_apply] using homeomorph_strictMono f.symm ha
  obtain ⟨b, hab, hbx⟩ := node_between hax
  have hfab : a < f b := by
    simpa only [Homeomorph.apply_symm_apply] using homeomorph_strictMono f hab
  refine mem_nhds_iff.mpr ⟨((fun g : Node ≃ₜ Node ↦ g b) ⁻¹' cone a) ×ˢ cone b, ?_,
    ((isOpen_cone a).preimage (continuous_eval b)).prod (isOpen_cone b), ⟨hfab, hbx⟩⟩
  intro ⟨g, y⟩ hy
  exact haU ((show a < g b from hy.1).trans (homeomorph_strictMono g hy.2))

private theorem continuous_inverse_eval_joint :
    let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
    Continuous (fun p : (Node ≃ₜ Node) × Node ↦ p.1.symm p.2) := by
  let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun ⟨f, x⟩ hx ↦ ?_
  obtain ⟨q, hq, hqU⟩ := open_iff.mp hU (f.symm x) hx
  have hfx : f q < x := by
    simpa only [Homeomorph.apply_symm_apply] using homeomorph_strictMono f hq
  obtain ⟨a, hqa, hax⟩ := node_between hfx
  let left := branch a false 1 zero_lt_one
  let right := branch a true 1 zero_lt_one
  let l := f.symm (branch a false 2 (by norm_num))
  let r := f.symm (branch a true 2 (by norm_num))
  have hl : left < f l := by
    simpa [l, left] using branch_lt_branch a false zero_lt_one (by norm_num : (0 : ℚ) < 2)
      (by norm_num : (1 : ℚ) < 2)
  have hr : right < f r := by
    simpa [r, right] using branch_lt_branch a true zero_lt_one (by norm_num : (0 : ℚ) < 2)
      (by norm_num : (1 : ℚ) < 2)
  have hql : q < l := by
    have h := hqa.trans ((lt_branch a false 1 zero_lt_one).trans hl)
    simpa only [gt_iff_lt, Homeomorph.symm_apply_apply] using homeomorph_strictMono f.symm h
  have hqr : q < r := by
    have h := hqa.trans ((lt_branch a true 1 zero_lt_one).trans hr)
    simpa only [gt_iff_lt, Homeomorph.symm_apply_apply] using homeomorph_strictMono f.symm h
  let L := (fun g : Node ≃ₜ Node ↦ g l) ⁻¹' cone left
  let R := (fun g : Node ≃ₜ Node ↦ g r) ⁻¹' cone right
  refine mem_nhds_iff.mpr ⟨(L ∩ R) ×ˢ cone a, ?_, ?_, ⟨⟨hl, hr⟩, hax⟩⟩
  · intro ⟨g, y⟩ hy
    apply hqU
    have hgl := homeomorph_mono g hql.le
    have hgr := homeomorph_mono g hqr.le
    have hll : left ≤ g l := (show left < g l from hy.1.1).le
    have hrr : right ≤ g r := (show right < g r from hy.1.2).le
    have hh : (g q).height ≤ a.height := by
      by_contra! hn
      have h₁ := Set.ext_iff.mp (le_def.mp hgl).2 a.height
      have h₂ := Set.ext_iff.mp (le_def.mp hgr).2 a.height
      have h₃ := Set.ext_iff.mp (le_def.mp hll).2 a.height
      have h₄ := Set.ext_iff.mp (le_def.mp hrr).2 a.height
      have hleft : a.height ∉ left.marks := by
        simp only [left, branch, Bool.false_eq_true, ite_eq_right, not_false_eq_true, union_empty]
        exact fun ha ↦ (lt_irrefl _ : ¬a.height < a.height) (a.below ha)
      have hright : a.height ∈ right.marks := by simp only [branch, ↓reduceIte, union_singleton,
          mem_insert_iff, true_or, right]
      have hfor : a.height < left.height := lt_add_of_pos_right _ zero_lt_one
      have hfrr : a.height < right.height := hfor
      simp only [mem_inter_iff, mem_Iio, hn, hfor, hfrr, and_true, hleft, hright,
        false_iff, true_iff] at h₁ h₂ h₃ h₄
      exact h₃ (h₁.mp (h₂.mpr h₄))
    have hga : g q ≤ a := lower_le hgl ((lt_branch a false 1 zero_lt_one).le.trans hll) hh
    have hgy : g q < y := hga.trans_lt hy.2
    change q < g.symm y
    simpa only [Homeomorph.symm_apply_apply] using homeomorph_strictMono g.symm hgy
  · exact (((isOpen_cone left).preimage (continuous_eval l)).inter
      ((isOpen_cone right).preimage (continuous_eval r))).prod (isOpen_cone a)

/-- Composition and inversion are continuous for the compact-open topology on this tree. -/
theorem compactOpen : CompactOpenHomeoGroup Node := by
  let : TopologicalSpace (Node ≃ₜ Node) := compactOpenHomeoTopology Node
  constructor
  · rw [continuous_induced_rng]
    apply ContinuousMap.continuous_of_continuous_uncurry
    change Continuous (fun p : ((Node ≃ₜ Node) × (Node ≃ₜ Node)) × Node ↦
      p.1.2 (p.1.1 p.2))
    exact continuous_eval_joint.comp
      ((continuous_snd.comp continuous_fst).prodMk
        (continuous_eval_joint.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)))
  · rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ continuous_inverse_eval_joint

open FrontierMined

/-- The rational-height branching tree resolves TBE-OP-5065. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x052CompactOpenHomeoGroupAndStronglyLocallyHomoH0D1E82 :=
  ⟨Node, inferInstance, compactOpen, slh, inferInstance, not_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5065

end
end _Consolidated_010

-- Source: TbeOp5088.lean
section _Consolidated_011

/-!
# Solution to TBE-OP-5088

Resolves `HomeomorphismGroupsRowMUA3x075NotCompactOpenHomeoGroupAndOpenOrbitsAndCompact` in the
affirmative using the compact, `T1`, homogeneous space `CoFiniteCantorFibers.Space = ℤ × (ℕ → Bool)`
where a nonempty set `U` is open iff every vertical slice `{c | (n, c) ∈ U}` is open in the Cantor
space `ℕ → Bool` and all but finitely many fibers `{n} × univ` are contained in `U`.

* `Space` is compact, `T1` (hence `T0`), and homogeneous (hence `OpenOrbitsSpace`).
* `Space` fails `CompactOpenHomeoGroup`: inversion is not continuous at `id` for the subbasic open
  set `M(univ ×ˢ {c₀}, {(0, c₁)}ᶜ)`, because any finite collection of compact-open constraints
  `M(Kᵢ, Uᵢ)` misses infinitely many fibers `m₀, m₁, ...` and allows a Hilbert-hotel homeomorphism
  splitting a small clopen cylinder `B₀ = B₀' ⊔ B₀''` around `c₁` in fiber `0`, mapping
  `{0} × B₀'' ≃ₜ {0} × B₀`, `{0} × B₀' ≃ₜ {m₀} × univ` (sending `(0, c₁) ↦ (m₀, c₀)`), and
  shifting `{mₖ} × univ ↦ {mₖ₊₁} × univ`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5088

open Set Filter Topology Function
open TopologyByExample.OpenProblems.FrontierMined

namespace CoFiniteCantorFibers

/-- The Cantor fiber `ℕ → Bool`. -/
abbrev Cantor : Type := ℕ → Bool

/-- Underlying carrier `ℤ × (ℕ → Bool)` with the co-finite-fiber Cantor topology. -/
structure Space where
  /-- Fiber index in `ℤ`. -/
  row : ℤ
  /-- Point in the Cantor fiber `ℕ → Bool`. -/
  col : Cantor

/-- The set of fiber indices where `U` omits at least one point. -/
def badRows (U : Set Space) : Set ℤ :=
  {n : ℤ | ∃ c : Cantor, ⟨n, c⟩ ∉ U}

/-- Vertical slice of `U` at fiber `n`. -/
def slice (U : Set Space) (n : ℤ) : Set Cantor :=
  {c : Cantor | ⟨n, c⟩ ∈ U}

/-- Openness predicate for `Space`. -/
def isFiberOpen (U : Set Space) : Prop :=
  U = ∅ ∨ ((badRows U).Finite ∧ ∀ n : ℤ, IsOpen (slice U n))

/-- The co-finite-fiber Cantor topology on `Space`. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen := isFiberOpen
  isOpen_univ := Or.inr ⟨by simp [badRows], fun _ ↦ isOpen_univ⟩
  isOpen_inter U V hU hV := by
    by_cases hemp : U ∩ V = ∅
    · exact Or.inl hemp
    · have hUne : U ≠ ∅ := fun h ↦ hemp (by simp only [h, empty_subset, inf_of_le_left])
      have hVne : V ≠ ∅ := fun h ↦ hemp (by simp only [h, empty_subset, inf_of_le_right])
      obtain ⟨hUb, hUs⟩ := hU.resolve_left hUne
      obtain ⟨hVb, hVs⟩ := hV.resolve_left hVne
      refine Or.inr ⟨(hUb.union hVb).subset ?_, fun n ↦ (hUs n).inter (hVs n)⟩
      rintro n ⟨c, hc⟩
      by_cases h1 : ⟨n, c⟩ ∈ U
      · exact Or.inr ⟨c, fun h2 ↦ hc ⟨h1, h2⟩⟩
      · exact Or.inl ⟨c, h1⟩
  isOpen_sUnion ℱ hℱ := by
    by_cases hemp : ⋃₀ ℱ = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U₀, hU₀ℱ, hxU₀⟩ := ne_empty_iff_nonempty.1 hemp
      have hU₀ne : U₀ ≠ ∅ := ne_empty_iff_nonempty.2 ⟨x, hxU₀⟩
      obtain ⟨hU₀b, _⟩ := (hℱ U₀ hU₀ℱ).resolve_left hU₀ne
      refine Or.inr ⟨hU₀b.subset ?_, fun n ↦ ?_⟩
      · rintro n ⟨c, hc⟩
        exact ⟨c, fun hmem ↦ hc ⟨U₀, hU₀ℱ, hmem⟩⟩
      · have heq : slice (⋃₀ ℱ) n = ⋃ U ∈ ℱ, slice U n := by
          ext c; simp only [slice, mem_sUnion, mem_ofPred_eq, mem_iUnion, exists_prop]
        rw [heq]
        refine isOpen_biUnion fun U hUℱ ↦ ?_
        rcases hℱ U hUℱ with rfl | ⟨_, hUs⟩
        · simp only [slice, mem_empty_iff_false, ofPred_false, isOpen_empty]
        · exact hUs n

/-- `Space` is `T1` (hence `T0`). -/
instance instT1Space : T1Space Space where
  t1 x := by
    rw [← isOpen_compl_iff]
    refine Or.inr ⟨(finite_singleton x.row).subset ?_, fun n ↦ ?_⟩
    · rintro n ⟨c, hc⟩
      have heq : (⟨n, c⟩ : Space) = x := by
        by_contra hne; exact hc hne
      exact congrArg Space.row heq
    · by_cases hn : n = x.row
      · subst hn
        have heq : slice ({x}ᶜ) x.row = ({x.col}ᶜ : Set Cantor) := by
          cases x with | mk xr xc => ext c; simp only [slice, mem_compl_iff, mem_singleton_iff,
              Space.mk.injEq, true_and, mem_ofPred_eq]
        rw [heq]
        exact isClosed_singleton.isOpen_compl
      · have heq : slice ({x}ᶜ) n = univ := by
          ext c
          simp only [slice, mem_compl_iff, mem_singleton_iff, mem_univ, iff_true]
          intro h; exact hn (congrArg Space.row h)
        rw [heq]
        exact isOpen_univ

/-- Every fiber embedding `c ↦ ⟨n, c⟩` is continuous. -/
theorem continuous_fiber (n : ℤ) : Continuous (fun c : Cantor ↦ (⟨n, c⟩ : Space)) := by
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | ⟨_, hUs⟩
  · exact isOpen_empty
  · exact hUs n

/-- `Space` is compact. -/
instance instCompactSpace : CompactSpace Space := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_⟩
  let x₀ : Space := ⟨0, fun _ ↦ false⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_univ x₀))
  have hU₀ne : U i₀ ≠ ∅ := ne_empty_iff_nonempty.2 ⟨x₀, hi₀⟩
  obtain ⟨hbad, _⟩ := (hUo i₀).resolve_left hU₀ne
  have hrow_cov : ∀ n : ℤ, ∃ t : Finset ι,
      ∀ c : Cantor, ∃ i ∈ t, (⟨n, c⟩ : Space) ∈ U i := fun n ↦ by
    have hVopen : ∀ i : ι, IsOpen ((fun c : Cantor ↦ (⟨n, c⟩ : Space)) ⁻¹' U i) := fun i ↦
      (hUo i).preimage (continuous_fiber n)
    have hVcov : (univ : Set Cantor) ⊆ ⋃ i, (fun c : Cantor ↦ (⟨n, c⟩ : Space)) ⁻¹' U i :=
      fun c _ ↦ by
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ ⟨n, c⟩))
        exact mem_iUnion.2 ⟨i, hi⟩
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _ hVopen hVcov
    refine ⟨t, fun c ↦ ?_⟩
    obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht (mem_univ c))
    exact ⟨i, hi, hci⟩
  choose rowFin hrowFin using hrow_cov
  refine ⟨insert i₀ (hbad.toFinset.biUnion rowFin), fun x _ ↦ ?_⟩
  by_cases hx : x.row ∈ badRows (U i₀)
  · obtain ⟨i, hi, hxi⟩ := hrowFin x.row x.col
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem
      (Finset.mem_biUnion.2 ⟨x.row, hbad.mem_toFinset.2 hx, hi⟩), hxi⟩
  · have hmem : x ∈ U i₀ := by
      by_contra hnot
      exact hx ⟨x.col, hnot⟩
    exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ _, hmem⟩

/-- `Space` is homogeneous (hence has open orbits). -/
theorem homogeneous : HomogeneousSpace Space := by
  refine ⟨fun x y ↦ ?_⟩
  let dx : ℤ := y.row - x.row
  let g : Cantor → Cantor := fun c k ↦ xor (c k) (xor (x.col k) (y.col k))
  have hg_cont : Continuous g :=
    continuous_pi fun k ↦
      (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (xor (x.col k) (y.col k)))).comp
        (continuous_apply k)
  have hg_invol : Involutive g := fun c ↦ funext fun k ↦ by
    change xor (xor (c k) (xor (x.col k) (y.col k))) (xor (x.col k) (y.col k)) = c k
    cases c k <;> cases x.col k <;> cases y.col k <;> rfl
  let f : Space → Space := fun z ↦ ⟨z.row + dx, g z.col⟩
  let finv : Space → Space := fun z ↦ ⟨z.row - dx, g z.col⟩
  have hf_left : LeftInverse finv f := fun z ↦ by
    cases z with | mk n c => simp only [add_sub_cancel_right, hg_invol c, finv, f]
  have hf_right : RightInverse finv f := fun z ↦ by
    cases z with | mk n c => simp only [sub_add_cancel, hg_invol c, f, finv]
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with rfl | ⟨hUb, hUs⟩
    · exact isOpen_empty
    · refine Or.inr ⟨(hUb.preimage (add_left_injective dx).injOn).subset ?_, fun n ↦ ?_⟩
      · rintro n ⟨c, hc⟩
        exact ⟨g c, hc⟩
      · have heq : slice (f ⁻¹' U) n = g ⁻¹' slice U (n + dx) := rfl
        rw [heq]
        exact (hUs (n + dx)).preimage hg_cont
  have hfinv_cont : Continuous finv := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with rfl | ⟨hUb, hUs⟩
    · exact isOpen_empty
    · refine Or.inr ⟨(hUb.preimage (sub_left_injective (b := dx)).injOn).subset ?_, fun n ↦ ?_⟩
      · rintro n ⟨c, hc⟩
        exact ⟨g c, hc⟩
      · have heq : slice (finv ⁻¹' U) n = g ⁻¹' slice U (n - dx) := rfl
        rw [heq]
        exact (hUs (n - dx)).preimage hg_cont
  refine ⟨⟨⟨f, finv, hf_left, hf_right⟩, hf_cont, hfinv_cont⟩, ?_⟩
  change (⟨x.row + (y.row - x.row), g x.col⟩ : Space) = y
  cases y with | mk yn yc =>
    simp only [Space.mk.injEq, add_sub_cancel, true_and]
    funext k
    change xor (x.col k) (xor (x.col k) (yc k)) = yc k
    cases x.col k <;> cases yc k <;> rfl

/-- Constant-`false` point of `Cantor`. -/
def c0 : Cantor := fun _ ↦ false

/-- Constant-`true` point of `Cantor`. -/
def c1 : Cantor := fun _ ↦ true

private theorem isCompact_zeroSlice : IsCompact {x : Space | x.col = c0} := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  have h0 : (⟨0, c0⟩ : Space) ∈ {x : Space | x.col = c0} := rfl
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov h0)
  have hU₀ne : U i₀ ≠ ∅ := ne_empty_iff_nonempty.2 ⟨⟨0, c0⟩, hi₀⟩
  obtain ⟨hbad, _⟩ := (hUo i₀).resolve_left hU₀ne
  have hex : ∀ n : ℤ, ∃ i : ι, (⟨n, c0⟩ : Space) ∈ U i := fun n ↦
    mem_iUnion.1 (hcov rfl)
  choose idx hidx using hex
  refine ⟨insert i₀ (hbad.toFinset.image idx), fun x hx ↦ ?_⟩
  have hxcol : x.col = c0 := hx
  by_cases hrow : x.row ∈ badRows (U i₀)
  · refine mem_iUnion₂.2 ⟨idx x.row, Finset.mem_insert_of_mem
      (Finset.mem_image.2 ⟨x.row, hbad.mem_toFinset.2 hrow, rfl⟩), ?_⟩
    cases x with | mk n c => simp only at hxcol; subst hxcol; exact hidx n
  · have hmem : x ∈ U i₀ := by
      by_contra hnot
      exact hrow ⟨x.col, hnot⟩
    exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ _, hmem⟩

private theorem isClosed_slice_of_isCompact {K : Set Space} (hK : IsCompact K) (n : ℤ) :
    IsClosed (slice K n) := by
  have hKc : IsCompact (slice K n) := by
    refine isCompact_of_finite_subcover fun {ι} V hVo hcov ↦ ?_
    let W : ι → Set Space := fun i ↦ {x : Space | x.row ≠ n ∨ x.col ∈ V i}
    have hWo : ∀ i, IsOpen (W i) := fun i ↦ by
      refine Or.inr ⟨(finite_singleton n).subset ?_, fun m ↦ ?_⟩
      · rintro m ⟨c, hc⟩
        by_contra hne
        exact hc (Or.inl hne)
      · by_cases hm : m = n
        · subst hm
          have heq : slice (W i) m = V i := by ext c; simp only [slice, ne_eq, mem_ofPred_eq,
              not_true_eq_false, false_or, ofPred_mem_eq, W]
          rw [heq]; exact hVo i
        · have heq : slice (W i) m = univ := by ext c; simp only [slice, ne_eq, mem_ofPred_eq, hm,
            not_false_eq_true, true_or, ofPred_true, mem_univ, W]
          rw [heq]; exact isOpen_univ
    by_cases hι : Nonempty ι
    · obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo (fun x hx ↦ by
        by_cases hrow : x.row = n
        · have hc : x.col ∈ slice K n := by
            cases x with | mk r c => simp only at hrow; subst hrow; exact hx
          obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hc)
          exact mem_iUnion.2 ⟨i, Or.inr hi⟩
        · obtain ⟨i⟩ := hι
          exact mem_iUnion.2 ⟨i, Or.inl hrow⟩)
      refine ⟨t, fun c hc ↦ ?_⟩
      obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht hc)
      exact mem_iUnion₂.2 ⟨i, hi, hci.resolve_left (by simp)⟩
    · refine ⟨∅, fun c hc ↦ ?_⟩
      obtain ⟨i, _⟩ := mem_iUnion.1 (hcov hc)
      exact (hι ⟨i⟩).elim
  exact hKc.isClosed

/-- Basic clopen cylinder `{c | ∀ j < N, c j = true}` around `c1`. -/
def cyl (N : ℕ) : Set Cantor :=
  {c : Cantor | ∀ j < N, c j = true}

/-- Upper half-cylinder `{c ∈ cyl N | c N = true}` containing `c1`. -/
def cylTrue (N : ℕ) : Set Cantor :=
  {c : Cantor | ∀ j ≤ N, c j = true}

/-- Lower half-cylinder `{c ∈ cyl N | c N = false}`. -/
def cylFalse (N : ℕ) : Set Cantor :=
  {c : Cantor | (∀ j < N, c j = true) ∧ c N = false}

private theorem isClopen_cyl (N : ℕ) : IsClopen (cyl N) := by
  have heq : cyl N = ⋂ j : Fin N, (fun c : Cantor ↦ c j.val) ⁻¹' {true} := by
    ext c
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h j ↦ h j.val j.isLt, fun h j hj ↦ h ⟨j, hj⟩⟩
  rw [heq]
  exact ⟨isClosed_iInter fun j ↦ (isClosed_discrete {true}).preimage (continuous_apply j.val),
    isOpen_iInter_of_finite fun j ↦ (isOpen_discrete {true}).preimage (continuous_apply j.val)⟩

private theorem isClopen_cylTrue (N : ℕ) : IsClopen (cylTrue N) := by
  have heq : cylTrue N = cyl (N + 1) := by
    ext c; simp only [cylTrue, cyl, mem_ofPred_eq, Nat.lt_succ_iff]
  rw [heq]; exact isClopen_cyl (N + 1)

private theorem isClopen_cylFalse (N : ℕ) : IsClopen (cylFalse N) := by
  have heq : cylFalse N = cyl N ∩ (fun c : Cantor ↦ c N) ⁻¹' {false} := by
    ext c; simp only [cylFalse, mem_ofPred_eq, cyl, mem_inter_iff, mem_preimage, mem_singleton_iff]
  rw [heq]
  exact (isClopen_cyl N).inter
    ⟨(isClosed_discrete {false}).preimage (continuous_apply N),
      (isOpen_discrete {false}).preimage (continuous_apply N)⟩

/-- Continuous shift mapping `cylFalse N` bijectively onto `cyl N`. -/
def alphaFwd (N : ℕ) (c : Cantor) : Cantor :=
  fun j ↦ if j < N then true else c (j + 1)

/-- Inverse of `alphaFwd N`, mapping `cyl N` bijectively onto `cylFalse N`. -/
def alphaInv (N : ℕ) (c : Cantor) : Cantor :=
  fun j ↦ if j < N then true else if j = N then false else c (j - 1)

/-- Continuous shift+flip mapping `cylTrue N` bijectively onto `univ` and `c1 ↦ c0`. -/
def betaFwd (N : ℕ) (c : Cantor) : Cantor :=
  fun j ↦ !(c (j + N + 1))

/-- Inverse of `betaFwd N`, mapping `univ` bijectively onto `cylTrue N` and `c0 ↦ c1`. -/
def betaInv (N : ℕ) (d : Cantor) : Cantor :=
  fun j ↦ if j ≤ N then true else !(d (j - (N + 1)))

private theorem continuous_alphaFwd (N : ℕ) : Continuous (alphaFwd N) :=
  continuous_pi fun j ↦ by
    dsimp only [alphaFwd]
    split_ifs
    · exact continuous_const
    · exact continuous_apply (j + 1)

private theorem continuous_alphaInv (N : ℕ) : Continuous (alphaInv N) :=
  continuous_pi fun j ↦ by
    dsimp only [alphaInv]
    split_ifs
    · exact continuous_const
    · exact continuous_const
    · exact continuous_apply (j - 1)

private theorem continuous_betaFwd (N : ℕ) : Continuous (betaFwd N) :=
  continuous_pi fun j ↦
    (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply (j + N + 1))

private theorem continuous_betaInv (N : ℕ) : Continuous (betaInv N) :=
  continuous_pi fun j ↦ by
    dsimp only [betaInv]
    split_ifs
    · exact continuous_const
    · exact (continuous_of_discreteTopology (f := Bool.not)).comp
        (continuous_apply (j - (N + 1)))

private theorem alphaFwd_mem {N : ℕ} {c : Cantor} : alphaFwd N c ∈ cyl N :=
  fun j hj ↦ by simp only [alphaFwd, hj, ↓reduceIte]

private theorem alphaInv_mem {N : ℕ} {c : Cantor} : alphaInv N c ∈ cylFalse N :=
  ⟨fun j hj ↦ by simp [alphaInv, hj], by simp [alphaInv]⟩

private theorem alphaInv_alphaFwd {N : ℕ} {c : Cantor} (hc : c ∈ cylFalse N) :
    alphaInv N (alphaFwd N c) = c := by
  funext j
  by_cases hj : j < N
  · simp only [alphaInv, hj, ↓reduceIte, hc.1 j hj]
  · by_cases hje : j = N
    · subst hje; simp only [alphaInv, lt_self_iff_false, ↓reduceIte, hc.2]
    · have hgt : ¬j - 1 < N := by omega
      have hadd : j - 1 + 1 = j := by omega
      simp only [alphaInv, hj, ↓reduceIte, hje, alphaFwd, hgt, hadd]

private theorem alphaFwd_alphaInv {N : ℕ} {c : Cantor} (hc : c ∈ cyl N) :
    alphaFwd N (alphaInv N c) = c := by
  funext j
  by_cases hj : j < N
  · simp only [alphaFwd, hj, ↓reduceIte, hc j hj]
  · have h1 : ¬j + 1 < N := by omega
    have h2 : j + 1 ≠ N := by omega
    simp only [alphaFwd, hj, ↓reduceIte, alphaInv, h1, h2, add_tsub_cancel_right]

private theorem betaInv_mem {N : ℕ} {d : Cantor} : betaInv N d ∈ cylTrue N :=
  fun j hj ↦ by simp only [betaInv, hj, ↓reduceIte]

private theorem betaInv_betaFwd {N : ℕ} {c : Cantor} (hc : c ∈ cylTrue N) :
    betaInv N (betaFwd N c) = c := by
  funext j
  by_cases hj : j ≤ N
  · simp only [betaInv, hj, ↓reduceIte, hc j hj]
  · have hadd : j - (N + 1) + N + 1 = j := by omega
    simp only [betaInv, hj, ↓reduceIte, betaFwd, hadd, Bool.not_not]

private theorem betaFwd_betaInv {N : ℕ} {d : Cantor} :
    betaFwd N (betaInv N d) = d := by
  funext j
  have h1 : ¬j + N + 1 ≤ N := by omega
  have h2 : j + N + 1 - (N + 1) = j := by omega
  simp only [betaFwd, betaInv, h1, ↓reduceIte, h2, Bool.not_not]

open Classical in
/-- Hilbert-hotel homeomorphism splitting `cyl N` at row `0` into rows `M, M + 1, ...` (`M > 0`). -/
noncomputable def hilbertHotelFun (N : ℕ) (M : ℤ) (x : Space) : Space :=
  if x.row = 0 then
    if x.col ∈ cylFalse N then ⟨0, alphaFwd N x.col⟩
    else if x.col ∈ cylTrue N then ⟨M, betaFwd N x.col⟩
    else x
  else if M ≤ x.row then ⟨x.row + 1, x.col⟩
  else x

open Classical in
/-- Inverse of `hilbertHotelFun N M` (for `0 < M`). -/
noncomputable def hilbertHotelInv (N : ℕ) (M : ℤ) (x : Space) : Space :=
  if x.row = 0 then
    if x.col ∈ cyl N then ⟨0, alphaInv N x.col⟩
    else x
  else if x.row = M then ⟨0, betaInv N x.col⟩
  else if M < x.row then ⟨x.row - 1, x.col⟩
  else x

private theorem hilbertHotel_left_inv (N : ℕ) {M : ℤ} (hM : 0 < M) :
    LeftInverse (hilbertHotelInv N M) (hilbertHotelFun N M) := by
  intro x
  cases x with | mk n c =>
    by_cases hn0 : n = 0
    · subst hn0
      by_cases hF : c ∈ cylFalse N
      · simp only [hilbertHotelInv, hilbertHotelFun, ↓reduceIte, hF, alphaFwd_mem,
          alphaInv_alphaFwd hF]
      · by_cases hT : c ∈ cylTrue N
        · have hM0 : M ≠ 0 := ne_of_gt hM
          simp only [hilbertHotelInv, hilbertHotelFun, ↓reduceIte, hF, hT, hM0, betaInv_betaFwd hT]
        · have hC : c ∉ cyl N := fun hc ↦ by
            cases hN : c N
            · exact hF ⟨hc, hN⟩
            · exact hT fun j hj ↦ by
                rcases lt_or_eq_of_le hj with hlt | rfl
                · exact hc j hlt
                · exact hN
          simp only [hilbertHotelInv, hilbertHotelFun, ↓reduceIte, hF, hT, hC]
    · by_cases hle : M ≤ n
      · have h1 : n + 1 ≠ 0 := by omega
        have h2 : n + 1 ≠ M := by omega
        have h3 : M < n + 1 := by omega
        simp only [hilbertHotelInv, hilbertHotelFun, hn0, ↓reduceIte, hle, h1, h2, h3,
            add_sub_cancel_right]
      · have h1 : n ≠ M := by omega
        have h2 : ¬M < n := by omega
        simp only [hilbertHotelInv, hilbertHotelFun, hn0, ↓reduceIte, hle, h1, h2]

private theorem hilbertHotel_right_inv (N : ℕ) {M : ℤ} (hM : 0 < M) :
    RightInverse (hilbertHotelInv N M) (hilbertHotelFun N M) := by
  intro x
  cases x with | mk n c =>
    by_cases hn0 : n = 0
    · subst hn0
      by_cases hC : c ∈ cyl N
      · simp only [hilbertHotelFun, hilbertHotelInv, ↓reduceIte, hC, alphaInv_mem,
          alphaFwd_alphaInv hC]
      · have hF : c ∉ cylFalse N := fun h ↦ hC h.1
        have hT : c ∉ cylTrue N := fun h ↦ hC fun j hj ↦ h j hj.le
        simp only [hilbertHotelFun, hilbertHotelInv, ↓reduceIte, hC, hF, hT]
    · by_cases hnM : n = M
      · subst hnM
        have hT : betaInv N c ∈ cylTrue N := betaInv_mem
        have hF : betaInv N c ∉ cylFalse N := fun h ↦ by
          have := hT N le_rfl; rw [h.2] at this; exact Bool.noConfusion this
        simp only [hilbertHotelFun, hilbertHotelInv, hn0, ↓reduceIte, hF, hT, betaFwd_betaInv]
      · by_cases hgt : M < n
        · have h1 : n - 1 ≠ 0 := by omega
          have h2 : M ≤ n - 1 := by omega
          simp only [hilbertHotelFun, hilbertHotelInv, hn0, ↓reduceIte, hnM, hgt, h1, h2,
              sub_add_cancel]
        · have hle : ¬M ≤ n := by omega
          simp only [hilbertHotelFun, hilbertHotelInv, hn0, ↓reduceIte, hnM, hgt, hle]

private theorem continuous_hilbertHotelFun (N : ℕ) (M : ℤ) :
    Continuous (hilbertHotelFun N M) := by
  classical
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | ⟨hUb, hUs⟩
  · exact isOpen_empty
  · refine Or.inr ⟨?_, fun n ↦ ?_⟩
    · have hsub : badRows (hilbertHotelFun N M ⁻¹' U) ⊆
          ({0} ∪ badRows U ∪ ((· + 1) ⁻¹' badRows U)) := by
        rintro n ⟨c, hc⟩
        by_cases hn0 : n = 0
        · exact Or.inl (Or.inl hn0)
        · by_cases hle : M ≤ n
          · right
            have heq : hilbertHotelFun N M ⟨n, c⟩ = ⟨n + 1, c⟩ := by
              simp only [hilbertHotelFun, hn0, ↓reduceIte, hle]
            exact ⟨c, heq ▸ hc⟩
          · left; right
            have heq : hilbertHotelFun N M ⟨n, c⟩ = ⟨n, c⟩ := by
              simp only [hilbertHotelFun, hn0, ↓reduceIte, hle]
            exact ⟨c, heq ▸ hc⟩
      exact (((finite_singleton 0).union hUb).union
        (hUb.preimage (add_left_injective (1 : ℤ)).injOn)).subset hsub
    · by_cases hn0 : n = 0
      · subst hn0
        have heq : slice (hilbertHotelFun N M ⁻¹' U) 0 =
            (cylFalse N ∩ alphaFwd N ⁻¹' slice U 0) ∪
            (cylTrue N ∩ betaFwd N ⁻¹' slice U M) ∪
            ((cyl N)ᶜ ∩ slice U 0) := by
          ext c
          simp only [slice, mem_preimage, mem_union, mem_inter_iff, mem_compl_iff]
          by_cases hF : c ∈ cylFalse N
          · have hT : c ∉ cylTrue N := fun h ↦ by
              have := h N le_rfl; rw [hF.2] at this; exact Bool.noConfusion this
            have hC : c ∈ cyl N := hF.1
            simp only [hilbertHotelFun, ↓reduceIte, mem_ofPred_eq, hF, true_and, hT, false_and,
                or_false, hC, not_true_eq_false]
          · by_cases hT : c ∈ cylTrue N
            · have hC : c ∈ cyl N := fun j hj ↦ hT j hj.le
              simp only [hilbertHotelFun, ↓reduceIte, mem_ofPred_eq, hF, hT, false_and, true_and,
                  false_or, hC, not_true_eq_false, or_false]
            · have hC : c ∉ cyl N := fun hc ↦ by
                cases hN : c N
                · exact hF ⟨hc, hN⟩
                · exact hT fun j hj ↦ by
                    rcases lt_or_eq_of_le hj with hlt | rfl
                    · exact hc j hlt
                    · exact hN
              simp only [hilbertHotelFun, ↓reduceIte, mem_ofPred_eq, hF, hT, false_and, or_self,
                  hC, not_false_eq_true, true_and, false_or]
        rw [heq]
        exact (((isClopen_cylFalse N).isOpen.inter ((hUs 0).preimage (continuous_alphaFwd N))).union
          ((isClopen_cylTrue N).isOpen.inter ((hUs M).preimage (continuous_betaFwd N)))).union
          ((isClopen_cyl N).isClosed.isOpen_compl.inter (hUs 0))
      · by_cases hle : M ≤ n
        · have heq : slice (hilbertHotelFun N M ⁻¹' U) n = slice U (n + 1) := by
            ext c; simp only [slice, mem_preimage, hilbertHotelFun, hn0, ↓reduceIte, hle,
                mem_ofPred_eq]
          rw [heq]; exact hUs (n + 1)
        · have heq : slice (hilbertHotelFun N M ⁻¹' U) n = slice U n := by
            ext c; simp only [slice, mem_preimage, hilbertHotelFun, hn0, ↓reduceIte, hle,
                mem_ofPred_eq]
          rw [heq]; exact hUs n

private theorem continuous_hilbertHotelInv (N : ℕ) (M : ℤ) :
    Continuous (hilbertHotelInv N M) := by
  classical
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | ⟨hUb, hUs⟩
  · exact isOpen_empty
  · refine Or.inr ⟨?_, fun n ↦ ?_⟩
    · have hsub : badRows (hilbertHotelInv N M ⁻¹' U) ⊆
          ({0, M} ∪ badRows U ∪ ((· - 1) ⁻¹' badRows U)) := by
        rintro n ⟨c, hc⟩
        by_cases hn0 : n = 0
        · exact Or.inl (Or.inl (Or.inl hn0))
        · by_cases hnM : n = M
          · exact Or.inl (Or.inl (Or.inr hnM))
          · by_cases hgt : M < n
            · right
              have heq : hilbertHotelInv N M ⟨n, c⟩ = ⟨n - 1, c⟩ := by
                simp only [hilbertHotelInv, hn0, ↓reduceIte, hnM, hgt]
              exact ⟨c, heq ▸ hc⟩
            · left; right
              have heq : hilbertHotelInv N M ⟨n, c⟩ = ⟨n, c⟩ := by
                simp only [hilbertHotelInv, hn0, ↓reduceIte, hnM, hgt]
              exact ⟨c, heq ▸ hc⟩
      exact (((((finite_singleton 0).union (finite_singleton M)).union hUb).union
        (hUb.preimage (sub_left_injective (b := (1 : ℤ))).injOn))).subset hsub
    · by_cases hn0 : n = 0
      · subst hn0
        have heq : slice (hilbertHotelInv N M ⁻¹' U) 0 =
            (cyl N ∩ alphaInv N ⁻¹' slice U 0) ∪ ((cyl N)ᶜ ∩ slice U 0) := by
          ext c
          by_cases hC : c ∈ cyl N <;> simp [slice, hilbertHotelInv, hC]
        rw [heq]
        exact ((isClopen_cyl N).isOpen.inter ((hUs 0).preimage (continuous_alphaInv N))).union
          ((isClopen_cyl N).isClosed.isOpen_compl.inter (hUs 0))
      · by_cases hnM : n = M
        · have hM0 : M ≠ 0 := hnM ▸ hn0
          have heq : slice (hilbertHotelInv N M ⁻¹' U) n = betaInv N ⁻¹' slice U 0 := by
            ext c; simp only [slice, hnM, mem_preimage, hilbertHotelInv, hM0, ↓reduceIte,
                mem_ofPred_eq, preimage_ofPred_eq]
          rw [heq]
          exact (hUs 0).preimage (continuous_betaInv N)
        · by_cases hgt : M < n
          · have heq : slice (hilbertHotelInv N M ⁻¹' U) n = slice U (n - 1) := by
              ext c; simp only [slice, mem_preimage, hilbertHotelInv, hn0, ↓reduceIte, hnM, hgt,
                  mem_ofPred_eq]
            rw [heq]; exact hUs (n - 1)
          · have heq : slice (hilbertHotelInv N M ⁻¹' U) n = slice U n := by
              ext c; simp only [slice, mem_preimage, hilbertHotelInv, hn0, ↓reduceIte, hnM, hgt,
                  mem_ofPred_eq]
            rw [heq]; exact hUs n

/-- `Space` fails `CompactOpenHomeoGroup` (inversion is discontinuous at `id`). -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Space := by
  classical
  intro hco
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  let K : Set Space := {x : Space | x.col = c0}
  let W : Set Space := ({⟨0, c1⟩} : Set Space)ᶜ
  have hKc : IsCompact K := isCompact_zeroSlice
  have hWo : IsOpen W := isClosed_singleton.isOpen_compl
  let Nset : Set (Space ≃ₜ Space) :=
    Homeomorph.toContinuousMap ⁻¹' {f : C(Space, Space) | MapsTo f K W}
  have hNopen : IsOpen Nset :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hKc hWo).preimage continuous_induced_dom
  have hidN : (Homeomorph.refl Space).symm ∈ Nset := fun x hx heq ↦ by
    have hcol : x.col = c1 := congrArg Space.col heq
    have h0 : c0 0 = c1 0 := congrFun (hx.symm.trans hcol) 0
    exact Bool.noConfusion h0
  have hinv_open : IsOpen ((Homeomorph.symm) ⁻¹' Nset) :=
    hNopen.preimage hco.continuous_symm
  rw [isOpen_induced_iff] at hinv_open
  obtain ⟨Ω, hΩo, hΩeq⟩ := hinv_open
  have hidΩ : (Homeomorph.refl Space).toContinuousMap ∈ Ω := by
    have : Homeomorph.refl Space ∈ (Homeomorph.symm) ⁻¹' Nset := hidN
    rwa [← hΩeq] at this
  rw [ContinuousMap.compactOpen_eq] at hΩo
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set Space) (U : Set Space) ↦ {f : C(Space, Space) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨ℬ, ⟨hℬfin, hℬsub⟩, rfl⟩, hidℬ, hℬΩ⟩ := hbasis.isOpen_iff.1 hΩo _ hidΩ
  have hgen : ∀ S ∈ ℬ, ∃ (Ki Ui : Set Space),
      IsCompact Ki ∧ IsOpen Ui ∧ MapsTo id Ki Ui ∧
      S = {f : C(Space, Space) | MapsTo f Ki Ui} := by
    intro S hS
    obtain ⟨Ki, hKi, Ui, hUi, hSeq⟩ := hℬsub hS
    have hmap : MapsTo id Ki Ui := by
      have hidS : (Homeomorph.refl Space).toContinuousMap ∈ S := hidℬ S hS
      rw [← hSeq] at hidS
      exact hidS
    exact ⟨Ki, Ui, hKi, hUi, hmap, hSeq.symm⟩
  choose genK genU hgenK hgenU hgenMaps hgenEq using hgen
  have hopen_c1 : ∀ S : ℬ, ∃ V : Set Cantor, IsOpen V ∧ c1 ∈ V ∧
      (c1 ∈ slice (genU S.val S.property) 0 → V ⊆ slice (genU S.val S.property) 0) ∧
      (c1 ∉ slice (genU S.val S.property) 0 → Disjoint V (slice (genK S.val S.property) 0)) := by
    intro S
    by_cases hc1 : c1 ∈ slice (genU S.val S.property) 0
    · rcases hgenU S.val S.property with hEmpty | ⟨_, hUs⟩
      · exfalso; rw [hEmpty] at hc1; exact hc1
      · exact ⟨slice (genU S.val S.property) 0, hUs 0, hc1,
          fun _ ↦ Subset.rfl, fun h ↦ (h hc1).elim⟩
    · have hc1notK : c1 ∉ slice (genK S.val S.property) 0 := fun hK0 ↦
        hc1 (hgenMaps S.val S.property hK0)
      have hcl : IsClosed (slice (genK S.val S.property) 0) :=
        isClosed_slice_of_isCompact (hgenK S.val S.property) 0
      exact ⟨(slice (genK S.val S.property) 0)ᶜ, hcl.isOpen_compl, hc1notK,
        fun h ↦ (hc1 h).elim, fun _ ↦ disjoint_compl_left⟩
  choose Vc hVco hVc1 hVcIn hVcOut using hopen_c1
  have : Finite ℬ := hℬfin.to_subtype
  let Vall : Set Cantor := ⋂ S : ℬ, Vc S
  have hVallo : IsOpen Vall := isOpen_iInter_of_finite hVco
  have hc1Vall : c1 ∈ Vall := mem_iInter.2 hVc1
  obtain ⟨F, t, ht, hFt⟩ := (isOpen_pi_iff.1 hVallo) c1 hc1Vall
  let N : ℕ := F.sup id + 1
  have hcyl_sub : cyl N ⊆ Vall := by
    intro c hc
    refine hFt fun j hj ↦ ?_
    have hjN : j < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hj)
    change c j ∈ t j
    rw [hc j hjN]
    exact (ht j hj).2
  have hbad_fin : (⋃ S : ℬ, if genU S.val S.property = ∅ then ∅
      else badRows (genU S.val S.property)).Finite := by
    refine finite_iUnion fun S ↦ ?_
    split_ifs with hE
    · exact finite_empty
    · exact ((hgenU S.val S.property).resolve_left hE).1
  let M : ℤ := (hbad_fin.toFinset.sup fun z : ℤ ↦ z.natAbs : ℕ) + 1
  have hMpos : 0 < M := by positivity
  have hMfresh : ∀ S : ℬ, genU S.val S.property ≠ ∅ →
      ∀ m : ℤ, M ≤ m → m ∉ badRows (genU S.val S.property) := by
    intro S hne m hm hmbad
    have hmem : m ∈ hbad_fin.toFinset := hbad_fin.mem_toFinset.2
      (mem_iUnion.2 ⟨S, by simp only [hne, ↓reduceIte, hmbad]⟩)
    have hle : m.natAbs ≤ hbad_fin.toFinset.sup fun z : ℤ ↦ z.natAbs :=
      Finset.le_sup (f := fun z : ℤ ↦ z.natAbs) hmem
    have : m ≤ (hbad_fin.toFinset.sup fun z : ℤ ↦ z.natAbs : ℕ) := by
      have := Int.le_natAbs (a := m)
      omega
    omega
  let h : Space ≃ₜ Space :=
    { toFun := hilbertHotelFun N M
      invFun := hilbertHotelInv N M
      left_inv := hilbertHotel_left_inv N hMpos
      right_inv := hilbertHotel_right_inv N hMpos
      continuous_toFun := continuous_hilbertHotelFun N M
      continuous_invFun := continuous_hilbertHotelInv N M }
  have hh_mem : h.toContinuousMap ∈ ⋂₀ ℬ := by
    intro S hS
    rw [hgenEq S hS]
    intro x hxK
    let S' : ℬ := ⟨S, hS⟩
    have hUne : genU S hS ≠ ∅ := ne_empty_iff_nonempty.2 ⟨x, hgenMaps S hS hxK⟩
    cases x with | mk n c =>
      by_cases hn0 : n = 0
      · subst hn0
        by_cases hF : c ∈ cylFalse N
        · have hC : c ∈ cyl N := hF.1
          have hc1U : c1 ∈ slice (genU S hS) 0 := by
            by_contra hnot
            have hdisj := hVcOut S' hnot
            exact Set.disjoint_left.1 hdisj (mem_iInter.1 (hcyl_sub hC) S') hxK
          have hmemV : alphaFwd N c ∈ Vc S' := mem_iInter.1 (hcyl_sub alphaFwd_mem) S'
          have : hilbertHotelFun N M ⟨0, c⟩ = ⟨0, alphaFwd N c⟩ := by
            simp only [hilbertHotelFun, ↓reduceIte, hF]
          change hilbertHotelFun N M ⟨0, c⟩ ∈ genU S hS
          rw [this]
          exact hVcIn S' hc1U hmemV
        · by_cases hT : c ∈ cylTrue N
          · have : hilbertHotelFun N M ⟨0, c⟩ = ⟨M, betaFwd N c⟩ := by
              simp only [hilbertHotelFun, ↓reduceIte, hF, hT]
            change hilbertHotelFun N M ⟨0, c⟩ ∈ genU S hS
            rw [this]
            by_contra hnot
            exact hMfresh S' hUne M le_rfl ⟨betaFwd N c, hnot⟩
          · have : hilbertHotelFun N M ⟨0, c⟩ = ⟨0, c⟩ := by
              simp only [hilbertHotelFun, ↓reduceIte, hF, hT]
            change hilbertHotelFun N M ⟨0, c⟩ ∈ genU S hS
            rw [this]
            exact hgenMaps S hS hxK
      · by_cases hle : M ≤ n
        · have : hilbertHotelFun N M ⟨n, c⟩ = ⟨n + 1, c⟩ := by
            simp only [hilbertHotelFun, hn0, ↓reduceIte, hle]
          change hilbertHotelFun N M ⟨n, c⟩ ∈ genU S hS
          rw [this]
          by_contra hnot
          exact hMfresh S' hUne (n + 1) (by omega) ⟨c, hnot⟩
        · have : hilbertHotelFun N M ⟨n, c⟩ = ⟨n, c⟩ := by
            simp only [hilbertHotelFun, hn0, ↓reduceIte, hle]
          change hilbertHotelFun N M ⟨n, c⟩ ∈ genU S hS
          rw [this]
          exact hgenMaps S hS hxK
  have hh_in_N : h.symm ∈ Nset := by
    have : h ∈ (Homeomorph.symm) ⁻¹' Nset := by
      rw [← hΩeq]
      exact hℬΩ hh_mem
    exact this
  have hmc0_K : (⟨M, c0⟩ : Space) ∈ K := rfl
  have hinv_mc0 : h.symm ⟨M, c0⟩ = ⟨0, c1⟩ := by
    change hilbertHotelInv N M ⟨M, c0⟩ = ⟨0, c1⟩
    have hM0 : M ≠ 0 := ne_of_gt hMpos
    simp only [hilbertHotelInv, hM0, ↓reduceIte]
    congr 1
    funext j
    by_cases hj : j ≤ N <;> simp [betaInv, c0, c1, hj]
  have hmemW : h.symm ⟨M, c0⟩ ∈ W := hh_in_N hmc0_K
  rw [hinv_mc0] at hmemW
  exact hmemW rfl

end CoFiniteCantorFibers

/-- TBE-OP-5088 holds: `CoFiniteCantorFibers.Space` is a compact, `T0`, homogeneous (hence
open-orbits) space whose homeomorphism group is not a topological group in the compact-open
topology. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x075NotCompactOpenHomeoGroupAndOpenOrbitsAndCompact := by
  have : HomogeneousSpace CoFiniteCantorFibers.Space := CoFiniteCantorFibers.homogeneous
  exact ⟨CoFiniteCantorFibers.Space, inferInstance,
    inferInstance,
    CoFiniteCantorFibers.not_compactOpenHomeoGroup,
    HomeoGroups.homogeneous_openOrbits,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5088

end
end _Consolidated_011

-- Source: TbeOp5090.lean
section _Consolidated_012

/-!
# TBE-OP-5090: finite homeomorphism group and open orbits force homogeneity in $T_0$ spaces

We disprove
`FrontierMined.HomeomorphismGroupsRowMUA3x077FiniteHomeomorphismGroupAndNotHomogeneousAnHC090CA`:
a $T_0$ space with a finite homeomorphism group and open homeomorphism orbits is discrete, hence
homogeneous. Fix a point `x`; its orbit `O` is open and finite. If `y = g x` lies in `O`, is
distinct from `x`, and every open set containing `x` contains `y`, then iterating the
specialization `g x ⤳ x` along the finite order of `g` gives `x ⤳ g x`, so `x` and `y` are
inseparable, contradicting $T_0$. Hence each `y ∈ O \ {x}` is excluded by an open neighbourhood
of `x`, and `{x}` is the intersection of `O` with finitely many open sets.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5090

open Set Topology TopologyByExample TopologyByExample.OpenProblems TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.FrontierMined

/-- In a `T₀` space with a finite homeomorphism group and open orbits, every point is isolated. -/
theorem isOpen_singleton_of_finiteHomeo_openOrbits {X : Type} [TopologicalSpace X] [T0Space X]
    [FiniteHomeomorphismGroup X] [OpenOrbitsSpace X] (x : X) : IsOpen ({x} : Set X) := by
  have htor : TorsionHomeomorphismGroup X := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  set O : Set X := {y | ∃ h : X ≃ₜ X, h x = y} with hO
  have hOfin : O.Finite := by
    have : Finite (X ≃ₜ X) := FiniteHomeomorphismGroup.out
    convert finite_range (fun h : X ≃ₜ X ↦ h x) using 1
    ext y
    simp only [hO, mem_ofPred_eq, mem_range]
  have hsep : ∀ y ∈ O \ {x}, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ y ∉ V := by
    rintro y ⟨⟨g, rfl⟩, hne⟩
    by_contra hcon
    push Not at hcon
    have hs : g x ⤳ x := specializes_iff_forall_open.2 fun s hs hxs ↦ hcon s hs hxs
    have hstep : ∀ k : ℕ, (g : X → X)^[k + 1] x ⤳ (g : X → X)^[k] x := fun k ↦ by
      have := hs.map (g.continuous.iterate k)
      rwa [← Function.iterate_succ_apply] at this
    have hchain : ∀ k : ℕ, (g : X → X)^[k + 1] x ⤳ g x := by
      intro k
      induction k with
      | zero => exact specializes_rfl
      | succ k ih => exact (hstep (k + 1)).trans ih
    obtain ⟨n, hn, hiter⟩ := htor.out g
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hn
    have h1 : x ⤳ g x := by
      have := hchain m
      rw [show m + 1 = 0 + m + 1 by omega, hiter] at this
      exact this
    exact hne (mem_singleton_iff.2 (h1.antisymm hs).symm.eq)
  choose! V hVo hxV hyV using hsep
  have heq : ({x} : Set X) = O ∩ ⋂ y ∈ O \ {x}, V y := by
    ext z
    simp only [mem_singleton_iff, mem_inter_iff, mem_iInter]
    constructor
    · rintro rfl
      exact ⟨⟨Homeomorph.refl X, rfl⟩, fun y hy ↦ hxV y hy⟩
    · rintro ⟨hzO, hz⟩
      by_contra hzx
      exact hyV z ⟨hzO, hzx⟩ (hz z ⟨hzO, hzx⟩)
  rw [heq]
  exact (OpenOrbitsSpace.out x).inter ((hOfin.sdiff).isOpen_biInter fun y hy ↦ hVo y hy)

/-- TBE-OP-5090 fails: a `T₀` space with a finite homeomorphism group and open orbits is discrete,
hence homogeneous. -/
theorem disproved :
    ¬HomeomorphismGroupsRowMUA3x077FiniteHomeomorphismGroupAndNotHomogeneousAnHC090CA := by
  rintro ⟨X, _, _, hnh, _, _⟩
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.2
    isOpen_singleton_of_finiteHomeo_openOrbits
  classical
  exact hnh ⟨fun a b ↦ ⟨discreteHomeomorph (Equiv.swap a b), by simp [discreteHomeomorph]⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5090

end
end _Consolidated_012

-- Source: TbeOp5098.lean
section _Consolidated_013

/-!
# Solution to TBE-OP-5098

Resolves `HomeomorphismGroupsRowMUA3x085HomogeneousAndHomeomorphismFixedPointProperHF3C4D3` in the
affirmative by constructing the rational open long ray
`RationalOpenLongRay.Space := (ω₁ ×ₗ [0, 1)_ℚ) \ {(0, 0)}` with its order topology:

* `T0Space Space`: immediate from `OrderTopology Space` on a linear order.
* `¬PreconnectedSpace Space`: the cut `{(⊥, q) | q² < 1 / 2}` is a nonempty proper clopen subset
  (since `√(1 / 2)` is irrational).
* `HomogeneousSpace Space`: given `x, y : Space`, choose `γ > max (fst x) (fst y)`; the initial
  segments `(-∞, x)`, `(-∞, y)` and the open intervals `(x, (γ, 0))`, `(y, (γ, 0))` are all
  countable, nonempty, densely ordered linear orders without endpoints, so Cantor's back-and-forth
  theorem (`Order.iso_of_countable_dense`) yields an order-isomorphism sending `x ↦ y` and fixing
  `[(γ, 0), ∞)` pointwise.
* `HomeomorphismFixedPointProperty Space`: for any `h : Space ≃ₜ Space`, each initial segment
  `I(α) = {p | fst p < α}` is countable and every countable set has a bounded first coordinate in
  `ω₁`, so a countable-sup closure ordinal `λ < ω₁` satisfies `h '' I(λ) = I(λ)`. Because `(λ, 0)`
  is the unique point of `closure (I(λ)) \ I(λ)`, `h` fixes `(λ, 0)`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample Prod.Lex

namespace RationalOpenLongRay

/-- The half-open rational interval `[0, 1) ∩ ℚ`. -/
abbrev Q0 : Type := Ico (0 : ℚ) 1

/-- The rational number `0` in `[0, 1) ∩ ℚ`. -/
def qZero : Q0 := ⟨0, le_rfl, zero_lt_one⟩

/-- The rational number `1 / 2` in `[0, 1) ∩ ℚ`. -/
def qHalf : Q0 := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The rational number `3 / 4` in `[0, 1) ∩ ℚ`. -/
def qThreeQuarters : Q0 := ⟨3 / 4, by norm_num, by norm_num⟩

/-- The rational open long ray `(ω₁ ×ₗ [0, 1)_ℚ) \ {(⊥, 0)}`. -/
@[ext]
structure Space where
  /-- The underlying pair in `ω₁ ×ₗ [0, 1)_ℚ`. -/
  val : OmegaOne ×ₗ Q0
  /-- Strict positivity: excludes the least element `(⊥, 0)`. -/
  pos : toLex ((⊥ : OmegaOne), qZero) < val

/-- First coordinate in `ω₁`. -/
def fst (p : Space) : OmegaOne := (ofLex p.val).1

/-- Second coordinate in `[0, 1) ∩ ℚ`. -/
def snd (p : Space) : Q0 := (ofLex p.val).2

/-- Smart constructor from `(α, q)` with `toLex (⊥, 0) < toLex (α, q)`. -/
def mkPair (α : OmegaOne) (q : Q0) (h : toLex ((⊥ : OmegaOne), qZero) < toLex (α, q)) : Space :=
  ⟨toLex (α, q), h⟩

/-- Linear order on `Space` induced by the lexicographic order on `ω₁ ×ₗ [0, 1)_ℚ`. -/
noncomputable instance instLinearOrder : LinearOrder Space :=
  LinearOrder.lift' Space.val (fun _ _ h ↦ Space.ext h)

/-- Order topology on `Space`. -/
noncomputable instance instTopologicalSpace : TopologicalSpace Space :=
  Preorder.topology Space

/-- `Space` carries its order topology. -/
instance instOrderTopology : OrderTopology Space := ⟨rfl⟩

private theorem lt_iff (p q : Space) :
    p < q ↔ fst p < fst q ∨ (fst p = fst q ∧ snd p < snd q) := by
  change p.val < q.val ↔ _
  rcases toLex.surjective p.val with ⟨⟨a, s⟩, hp⟩
  rcases toLex.surjective q.val with ⟨⟨b, t⟩, hq⟩
  simp only [fst, snd, ← hp, ← hq, ofLex_toLex, toLex_lt_toLex]

private theorem le_iff (p q : Space) :
    p ≤ q ↔ fst p < fst q ∨ (fst p = fst q ∧ snd p ≤ snd q) := by
  change p.val ≤ q.val ↔ _
  rcases toLex.surjective p.val with ⟨⟨a, s⟩, hp⟩
  rcases toLex.surjective q.val with ⟨⟨b, t⟩, hq⟩
  simp only [fst, snd, ← hp, ← hq, ofLex_toLex, toLex_le_toLex]

private theorem pos_iff (α : OmegaOne) (q : Q0) :
    toLex ((⊥ : OmegaOne), qZero) < toLex (α, q) ↔ ⊥ < α ∨ (α = ⊥ ∧ (0 : ℚ) < q.val) := by
  rw [toLex_lt_toLex]
  constructor
  · rintro (h | ⟨h1, h2⟩)
    · exact Or.inl h
    · exact Or.inr ⟨h1.symm, h2⟩
  · rintro (h | ⟨h1, h2⟩)
    · exact Or.inl h
    · exact Or.inr ⟨h1.symm, h2⟩

/-- Any pair `(α, q)` with `⊥ < α` is strictly above `(⊥, 0)`. -/
theorem mk_pos_of_gt_bot {α : OmegaOne} (hα : ⊥ < α) (q : Q0) :
    toLex ((⊥ : OmegaOne), qZero) < toLex (α, q) :=
  (pos_iff α q).2 (Or.inl hα)

/-- Any pair `(α, q)` with `0 < q` is strictly above `(⊥, 0)`. -/
theorem mk_pos_of_qpos (α : OmegaOne) {q : Q0} (hq : (0 : ℚ) < q.val) :
    toLex ((⊥ : OmegaOne), qZero) < toLex (α, q) := by
  rcases eq_or_lt_of_le (bot_le (a := α)) with h | h
  · exact (pos_iff α q).2 (Or.inr ⟨h.symm, hq⟩)
  · exact (pos_iff α q).2 (Or.inl h)

/-- Helper point `(α, 0)` for `⊥ < α`. -/
def ofPosOrd (α : OmegaOne) (hα : ⊥ < α) : Space :=
  mkPair α qZero (mk_pos_of_gt_bot hα qZero)

/-- `Space` has no least element. -/
instance instNoMinOrder : NoMinOrder Space where
  exists_lt p := by
    rcases eq_or_lt_of_le (bot_le (a := fst p)) with h | h
    · have hpos : (0 : ℚ) < (snd p).val := by
        have hp := p.pos
        rcases toLex.surjective p.val with ⟨⟨a, s⟩, heq⟩
        have ha : a = ⊥ := by simpa only [fst, ← heq, ofLex_toLex] using h.symm
        subst ha
        rw [← heq, pos_iff] at hp
        rcases hp with hlt | ⟨_, hq⟩
        · exact absurd hlt (lt_irrefl _)
        · simpa only [snd, ← heq, ofLex_toLex, gt_iff_lt] using hq
      let q' : Q0 := ⟨(snd p).val / 2, by linarith, by linarith [(snd p).property.2]⟩
      refine ⟨mkPair ⊥ q' (mk_pos_of_qpos ⊥ (by dsimp only [q']; linarith)), ?_⟩
      rw [lt_iff]
      right
      refine ⟨by simpa only [fst, mkPair, ofLex_toLex] using h, ?_⟩
      change (snd p).val / 2 < (snd p).val
      linarith
    · refine ⟨mkPair ⊥ qHalf (mk_pos_of_qpos ⊥ (by norm_num [qHalf])), ?_⟩
      rw [lt_iff]
      exact Or.inl (by simpa only [fst, mkPair, ofLex_toLex] using h)

/-- `Space` has no greatest element. -/
instance instNoMaxOrder : NoMaxOrder Space where
  exists_gt p := by
    refine ⟨ofPosOrd (Order.succ (fst p)) (Order.bot_lt_succ _), ?_⟩
    rw [lt_iff]
    exact Or.inl (Order.lt_succ (fst p))

/-- `Space` is densely ordered. -/
instance instDenselyOrdered : DenselyOrdered Space where
  dense p q hpq := by
    rw [lt_iff] at hpq
    rcases hpq with hlt | ⟨heq, hqlt⟩
    · let s' : Q0 := ⟨((snd p).val + 1) / 2,
        by linarith [(snd p).property.1], by linarith [(snd p).property.2]⟩
      have hspos : (0 : ℚ) < s'.val := by dsimp only [s']; linarith [(snd p).property.1]
      refine ⟨mkPair (fst p) s' (mk_pos_of_qpos (fst p) hspos), ?_, ?_⟩
      · rw [lt_iff]; right
        refine ⟨by simp only [fst, mkPair, ofLex_toLex], ?_⟩
        change (snd p).val < ((snd p).val + 1) / 2
        linarith [(snd p).property.2]
      · rw [lt_iff]; left
        simpa only [fst, mkPair, ofLex_toLex] using hlt
    · let s' : Q0 := ⟨((snd p).val + (snd q).val) / 2,
        by linarith [(snd p).property.1, (snd q).property.1],
        by linarith [(snd p).property.2, (snd q).property.2]⟩
      have hspos : (0 : ℚ) < s'.val := by
        dsimp only [s']; have h1 : (snd p).val < (snd q).val := hqlt
        linarith [(snd p).property.1]
      refine ⟨mkPair (fst p) s' (mk_pos_of_qpos (fst p) hspos), ?_, ?_⟩
      · rw [lt_iff]; right
        refine ⟨by simp only [fst, mkPair, ofLex_toLex], ?_⟩
        change (snd p).val < ((snd p).val + (snd q).val) / 2
        have h1 : (snd p).val < (snd q).val := hqlt
        linarith
      · rw [lt_iff]; right
        refine ⟨by simpa only [fst, mkPair, ofLex_toLex] using heq, ?_⟩
        change ((snd p).val + (snd q).val) / 2 < (snd q).val
        have h1 : (snd p).val < (snd q).val := hqlt
        linarith

private theorem sq_ne_half (q : ℚ) : q ^ 2 ≠ 1 / 2 := by
  intro h
  have h2 : ((2 * q : ℚ) : ℝ) ^ 2 = 2 := by
    have : (2 * q) ^ 2 = (2 : ℚ) := by linarith
    exact_mod_cast this
  have hsq : |((2 * q : ℚ) : ℝ)| = Real.sqrt 2 := by
    rw [← Real.sqrt_sq_eq_abs, h2]
  have hirr := irrational_sqrt_two
  rw [← hsq] at hirr
  rcases le_or_gt (0 : ℚ) (2 * q) with hge | hlt
  · rw [abs_of_nonneg (by exact_mod_cast hge)] at hirr
    exact hirr ⟨2 * q, rfl⟩
  · rw [abs_of_neg (by exact_mod_cast hlt)] at hirr
    exact hirr ⟨-(2 * q), by push_cast; rfl⟩

/-- `Space` is not preconnected: the cut `{(⊥, q) | q² < 1 / 2}` is nonempty, proper, and clopen. -/
theorem not_preconnected : ¬PreconnectedSpace Space := by
  intro hpc
  let U : Set Space := {p | fst p = ⊥ ∧ (snd p).val ^ 2 < 1 / 2}
  have hU_open : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    intro p hp
    have hq0 : (0 : ℚ) ≤ (snd p).val := (snd p).property.1
    have hq1 : (snd p).val < 1 := (snd p).property.2
    have hqsq : (snd p).val ^ 2 < 1 / 2 := hp.2
    let δ : ℚ := min ((1 - (snd p).val) / 2) ((1 / 2 - (snd p).val ^ 2) / 4)
    have hδpos : 0 < δ := lt_min (by linarith) (by linarith)
    have hδ1 : δ ≤ (1 - (snd p).val) / 2 := min_le_left _ _
    have hδ2 : δ ≤ (1 / 2 - (snd p).val ^ 2) / 4 := min_le_right _ _
    let q' : Q0 := ⟨(snd p).val + δ, by linarith, by linarith⟩
    let b : Space := mkPair ⊥ q' (mk_pos_of_qpos ⊥ (by dsimp only [q']; linarith))
    have hpb : p < b := by
      rw [lt_iff]; right
      refine ⟨by simpa only [fst, mkPair, ofLex_toLex, b] using hp.1, ?_⟩
      change (snd p).val < (snd p).val + δ; linarith
    refine Filter.mem_of_superset (isOpen_Iio.mem_nhds hpb) fun z hz ↦ ?_
    have hzlt : z < b := hz
    rw [lt_iff] at hzlt
    rcases hzlt with h1 | ⟨h1, h2⟩
    · exact absurd (show fst z < ⊥ from h1) (not_lt_of_ge bot_le)
    · refine ⟨h1, ?_⟩
      have hzq : (snd z).val < (snd p).val + δ := h2
      have hzq0 : 0 ≤ (snd z).val := (snd z).property.1
      have hδle1 : δ ≤ 1 := by linarith
      have hsq : ((snd p).val + δ) ^ 2 < 1 / 2 := by nlinarith
      nlinarith
  have hUc_open : IsOpen Uᶜ := by
    rw [isOpen_iff_mem_nhds]
    intro p hp
    by_cases hbot : fst p = ⊥
    · have hge : 1 / 2 ≤ (snd p).val ^ 2 := by
        by_contra hlt; push Not at hlt; exact hp ⟨hbot, hlt⟩
      have hgt : 1 / 2 < (snd p).val ^ 2 :=
        lt_of_le_of_ne hge (sq_ne_half (snd p).val).symm
      have hqpos : 0 < (snd p).val := by
        have h0 := (snd p).property.1
        rcases eq_or_lt_of_le h0 with h | h
        · rw [← h] at hgt; norm_num at hgt
        · exact h
      have hq1 : (snd p).val < 1 := (snd p).property.2
      let δ : ℚ := min ((snd p).val / 2) (((snd p).val ^ 2 - 1 / 2) / 3)
      have hδpos : 0 < δ := lt_min (by linarith) (by linarith)
      have hδ1 : δ ≤ (snd p).val / 2 := min_le_left _ _
      have hδ2 : δ ≤ ((snd p).val ^ 2 - 1 / 2) / 3 := min_le_right _ _
      let q' : Q0 := ⟨(snd p).val - δ, by linarith, by linarith⟩
      let a : Space := mkPair ⊥ q' (mk_pos_of_qpos ⊥ (by dsimp only [q']; linarith))
      have hap : a < p := by
        rw [lt_iff]; right
        refine ⟨by simpa only [fst, mkPair, ofLex_toLex, a] using hbot.symm, ?_⟩
        change (snd p).val - δ < (snd p).val; linarith
      refine Filter.mem_of_superset (isOpen_Ioi.mem_nhds hap) fun z hz ↦ ?_
      intro hzU
      have haz : a < z := hz
      rw [lt_iff] at haz
      rcases haz with h1 | ⟨_, h2⟩
      · exact absurd (hzU.1 ▸ (show ⊥ < fst z from h1)) (lt_irrefl _)
      · have hzq : (snd p).val - δ < (snd z).val := h2
        have hsub_pos : 0 < (snd p).val - δ := by linarith
        have hsq : 1 / 2 < ((snd p).val - δ) ^ 2 := by nlinarith
        nlinarith [hzU.2]
    · let a : Space := mkPair ⊥ qThreeQuarters
        (mk_pos_of_qpos ⊥ (by norm_num [qThreeQuarters]))
      have hap : a < p := by
        rw [lt_iff]; left
        exact lt_of_le_of_ne bot_le (Ne.symm hbot)
      refine Filter.mem_of_superset (isOpen_Ioi.mem_nhds hap) fun z hz ↦ ?_
      intro hzU
      have haz : a < z := hz
      rw [lt_iff] at haz
      rcases haz with h1 | ⟨_, h2⟩
      · exact absurd (hzU.1 ▸ (show ⊥ < fst z from h1)) (lt_irrefl _)
      · have hzq : (3 / 4 : ℚ) < (snd z).val := h2
        nlinarith [hzU.2]
  have hne1 : (univ ∩ U).Nonempty :=
    ⟨mkPair ⊥ qHalf (mk_pos_of_qpos ⊥ (by norm_num [qHalf])), trivial,
      by simp [U, mkPair, fst, snd, qHalf]; norm_num⟩
  have hne2 : (univ ∩ Uᶜ).Nonempty :=
    ⟨mkPair ⊥ qThreeQuarters (mk_pos_of_qpos ⊥ (by norm_num [qThreeQuarters])), trivial,
      by simp [U, mkPair, fst, snd, qThreeQuarters]; norm_num⟩
  obtain ⟨z, _, hz1, hz2⟩ := hpc.isPreconnected_univ U Uᶜ hU_open hUc_open
    (fun z _ ↦ em (z ∈ U)) hne1 hne2
  exact hz2 hz1

private theorem countable_Iio_fst (α : OmegaOne) : ({p : Space | fst p < α}).Countable := by
  let f : {p : Space | fst p < α} → Iio α × Q0 := fun p ↦ (⟨fst p.val, p.property⟩, snd p.val)
  have hfinj : Function.Injective f := by
    rintro ⟨p, hp⟩ ⟨q, hq⟩ heq
    apply Subtype.ext
    apply Space.ext
    have h1 : fst p = fst q := congrArg (fun z : Iio α × Q0 ↦ z.1.val) heq
    have h2 : snd p = snd q := congrArg (fun z : Iio α × Q0 ↦ z.2) heq
    rcases toLex.surjective p.val with ⟨⟨a, s⟩, hpv⟩
    rcases toLex.surjective q.val with ⟨⟨b, t⟩, hqv⟩
    simp only [fst, snd, ← hpv, ← hqv, ofLex_toLex] at h1 h2
    rw [← hpv, ← hqv, h1, h2]
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  have : Countable {p : Space | fst p < α} := hfinj.countable
  exact Set.to_countable _

private theorem countable_Iic_fst (α : OmegaOne) : ({p : Space | fst p ≤ α}).Countable :=
  (countable_Iio_fst (Order.succ α)).mono fun _ hp ↦
    lt_of_le_of_lt hp (Order.lt_succ α)

/-- `Space` is homogeneous: Cantor's back-and-forth theorem yields an order-automorphism sending
any `x` to any `y` while fixing a tail pointwise. -/
theorem homogeneous : HomogeneousSpace Space := by
  constructor
  intro x y
  let γ : OmegaOne := Order.succ (max (fst x) (fst y))
  have hγpos : ⊥ < γ := Order.bot_lt_succ _
  let cut : Space := ofPosOrd γ hγpos
  have hx_lt : x < cut := by
    rw [lt_iff]; left
    exact (le_max_left (fst x) (fst y)).trans_lt (Order.lt_succ _)
  have hy_lt : y < cut := by
    rw [lt_iff]; left
    exact (le_max_right (fst x) (fst y)).trans_lt (Order.lt_succ _)
  have hL_props : ∀ z : Space,
      Countable (Iio z) ∧ DenselyOrdered (Iio z) ∧ NoMinOrder (Iio z) ∧
        NoMaxOrder (Iio z) ∧ Nonempty (Iio z) := fun z ↦ by
    have hcnt : (Iio z).Countable := (countable_Iic_fst (fst z)).mono fun p hp ↦ by
      have hp' : p < z := hp
      rw [lt_iff] at hp'
      rcases hp' with h | ⟨h, _⟩
      · exact h.le
      · exact h.le
    refine ⟨hcnt.to_subtype, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun a b hab ↦ ?_⟩
      obtain ⟨c, hac, hcb⟩ := exists_between (show a.val < b.val from hab)
      exact ⟨⟨c, hcb.trans b.property⟩, hac, hcb⟩
    · refine ⟨fun a ↦ ?_⟩
      obtain ⟨c, hca⟩ := exists_lt a.val
      exact ⟨⟨c, hca.trans a.property⟩, hca⟩
    · refine ⟨fun a ↦ ?_⟩
      obtain ⟨c, hac, hcz⟩ := exists_between (show a.val < z from a.property)
      exact ⟨⟨c, hcz⟩, hac⟩
    · obtain ⟨c, hcz⟩ := exists_lt z
      exact ⟨⟨c, hcz⟩⟩
  have hM_props : ∀ z : Space, z < cut →
      Countable (Ioo z cut) ∧ DenselyOrdered (Ioo z cut) ∧ NoMinOrder (Ioo z cut) ∧
        NoMaxOrder (Ioo z cut) ∧ Nonempty (Ioo z cut) := fun z hzc ↦ by
    have hcnt : (Ioo z cut).Countable := (countable_Iic_fst γ).mono fun p hp ↦ by
      have hp2 : p < cut := hp.2
      rw [lt_iff] at hp2
      rcases hp2 with h | ⟨h, _⟩
      · exact h.le
      · exact h.le
    refine ⟨hcnt.to_subtype, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun a b hab ↦ ?_⟩
      obtain ⟨c, hac, hcb⟩ := exists_between (show a.val < b.val from hab)
      exact ⟨⟨c, a.property.1.trans hac, hcb.trans b.property.2⟩, hac, hcb⟩
    · refine ⟨fun a ↦ ?_⟩
      obtain ⟨c, hzc', hca⟩ := exists_between (show z < a.val from a.property.1)
      exact ⟨⟨c, hzc', hca.trans a.property.2⟩, hca⟩
    · refine ⟨fun a ↦ ?_⟩
      obtain ⟨c, hac, hcc⟩ := exists_between (show a.val < cut from a.property.2)
      exact ⟨⟨c, a.property.1.trans hac, hcc⟩, hac⟩
    · obtain ⟨c, hzc', hcc⟩ := exists_between hzc
      exact ⟨⟨c, hzc', hcc⟩⟩
  obtain ⟨_, _, _, _, _⟩ := hL_props x
  obtain ⟨_, _, _, _, _⟩ := hL_props y
  obtain ⟨_, _, _, _, _⟩ := hM_props x hx_lt
  obtain ⟨_, _, _, _, _⟩ := hM_props y hy_lt
  obtain ⟨eL⟩ := Order.iso_of_countable_dense (Iio x) (Iio y)
  obtain ⟨eM⟩ := Order.iso_of_countable_dense (Ioo x cut) (Ioo y cut)
  classical
  let fwd : Space → Space := fun p ↦
    if h1 : p < x then (eL ⟨p, h1⟩).val
    else if h2 : p = x then y
    else if h3 : p < cut then (eM ⟨p, lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2), h3⟩).val
    else p
  let bwd : Space → Space := fun p ↦
    if h1 : p < y then (eL.symm ⟨p, h1⟩).val
    else if h2 : p = y then x
    else if h3 : p < cut then (eM.symm ⟨p, lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2), h3⟩).val
    else p
  have hmono : StrictMono fwd := by
    intro a b hab
    dsimp only [fwd]
    by_cases ha1 : a < x
    · simp only [ha1, ↓reduceDIte]
      by_cases hb1 : b < x
      · simp only [hb1, ↓reduceDIte]
        exact eL.strictMono (show (⟨a, ha1⟩ : Iio x) < ⟨b, hb1⟩ from hab)
      · simp only [hb1, ↓reduceDIte]
        by_cases hb2 : b = x
        · simp only [hb2, ↓reduceDIte]
          exact (eL ⟨a, ha1⟩).property
        · simp only [hb2, ↓reduceDIte]
          by_cases hb3 : b < cut
          · simp only [hb3, ↓reduceDIte]
            exact (eL ⟨a, ha1⟩).property.trans
              (eM ⟨b, lt_of_le_of_ne (not_lt.1 hb1) (Ne.symm hb2), hb3⟩).property.1
          · simp only [hb3, ↓reduceDIte]
            exact (eL ⟨a, ha1⟩).property.trans (hy_lt.trans_le (not_lt.1 hb3))
    · simp only [ha1, ↓reduceDIte]
      have hnb1 : ¬(b < x) := not_lt_of_ge ((not_lt.1 ha1).trans hab.le)
      simp only [hnb1, ↓reduceDIte]
      by_cases ha2 : a = x
      · simp only [ha2, ↓reduceDIte]
        have hnb2 : b ≠ x := ne_of_gt (ha2 ▸ hab)
        simp only [hnb2, ↓reduceDIte]
        by_cases hb3 : b < cut
        · simp only [hb3, ↓reduceDIte]
          exact (eM ⟨b, lt_of_le_of_ne (not_lt.1 hnb1) (Ne.symm hnb2), hb3⟩).property.1
        · simp only [hb3, ↓reduceDIte]
          exact hy_lt.trans_le (not_lt.1 hb3)
      · simp only [ha2, ↓reduceDIte]
        have hxa : x < a := lt_of_le_of_ne (not_lt.1 ha1) (Ne.symm ha2)
        have hnb2 : b ≠ x := ne_of_gt (hxa.trans hab)
        simp only [hnb2, ↓reduceDIte]
        by_cases ha3 : a < cut
        · simp only [ha3, ↓reduceDIte]
          by_cases hb3 : b < cut
          · simp only [hb3, ↓reduceDIte]
            exact eM.strictMono
              (show (⟨a, hxa, ha3⟩ : Ioo x cut) < ⟨b, hxa.trans hab, hb3⟩ from hab)
          · simp only [hb3, ↓reduceDIte]
            exact (eM ⟨a, hxa, ha3⟩).property.2.trans_le (not_lt.1 hb3)
        · simp only [ha3, ↓reduceDIte]
          have hnb3 : ¬(b < cut) := not_lt_of_ge ((not_lt.1 ha3).trans hab.le)
          simp only [hnb3, ↓reduceDIte]
          exact hab
  have hleft : Function.LeftInverse bwd fwd := by
    intro p
    dsimp only [bwd, fwd]
    by_cases h1 : p < x
    · simp only [h1, ↓reduceDIte]
      have hq : (eL ⟨p, h1⟩).val < y := (eL ⟨p, h1⟩).property
      simp only [hq, ↓reduceDIte]
      exact congrArg Subtype.val (eL.symm_apply_apply ⟨p, h1⟩)
    · simp only [h1, ↓reduceDIte]
      by_cases h2 : p = x
      · subst h2
        simp only [lt_irrefl, ↓reduceDIte]
      · simp only [h2, ↓reduceDIte]
        by_cases h3 : p < cut
        · simp only [h3, ↓reduceDIte]
          have hxp : x < p := lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2)
          have hq1 : ¬((eM ⟨p, hxp, h3⟩).val < y) :=
            not_lt_of_gt (eM ⟨p, hxp, h3⟩).property.1
          have hq2 : (eM ⟨p, hxp, h3⟩).val ≠ y :=
            ne_of_gt (eM ⟨p, hxp, h3⟩).property.1
          have hq3 : (eM ⟨p, hxp, h3⟩).val < cut :=
            (eM ⟨p, hxp, h3⟩).property.2
          simp only [hq1, hq2, hq3, ↓reduceDIte]
          exact congrArg Subtype.val (eM.symm_apply_apply ⟨p, hxp, h3⟩)
        · simp only [h3, ↓reduceDIte]
          have hp1 : ¬(p < y) := not_lt_of_gt (hy_lt.trans_le (not_lt.1 h3))
          have hp2 : p ≠ y := ne_of_gt (hy_lt.trans_le (not_lt.1 h3))
          simp only [hp1, hp2, ↓reduceDIte]
  have hright : Function.RightInverse bwd fwd := by
    intro p
    dsimp only [fwd, bwd]
    by_cases h1 : p < y
    · simp only [h1, ↓reduceDIte]
      have hq : (eL.symm ⟨p, h1⟩).val < x := (eL.symm ⟨p, h1⟩).property
      simp only [hq, ↓reduceDIte]
      exact congrArg Subtype.val (eL.apply_symm_apply ⟨p, h1⟩)
    · simp only [h1, ↓reduceDIte]
      by_cases h2 : p = y
      · subst h2
        simp only [lt_irrefl, ↓reduceDIte]
      · simp only [h2, ↓reduceDIte]
        by_cases h3 : p < cut
        · simp only [h3, ↓reduceDIte]
          have hyp : y < p := lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2)
          have hq1 : ¬((eM.symm ⟨p, hyp, h3⟩).val < x) :=
            not_lt_of_gt (eM.symm ⟨p, hyp, h3⟩).property.1
          have hq2 : (eM.symm ⟨p, hyp, h3⟩).val ≠ x :=
            ne_of_gt (eM.symm ⟨p, hyp, h3⟩).property.1
          have hq3 : (eM.symm ⟨p, hyp, h3⟩).val < cut :=
            (eM.symm ⟨p, hyp, h3⟩).property.2
          simp only [hq1, hq2, hq3, ↓reduceDIte]
          exact congrArg Subtype.val (eM.apply_symm_apply ⟨p, hyp, h3⟩)
        · simp only [h3, ↓reduceDIte]
          have hp1 : ¬(p < x) := not_lt_of_gt (hx_lt.trans_le (not_lt.1 h3))
          have hp2 : p ≠ x := ne_of_gt (hx_lt.trans_le (not_lt.1 h3))
          simp only [hp1, hp2, ↓reduceDIte]
  let e : Space ≃o Space :=
    { toEquiv := ⟨fwd, bwd, hleft, hright⟩
      map_rel_iff' := hmono.le_iff_le }
  refine ⟨e.toHomeomorph, ?_⟩
  change fwd x = y
  simp only [lt_self_iff_false, ↓reduceDIte, fwd]

/-- `Space` has the homeomorphism fixed-point property: every autohomeomorphism fixes `(λ, 0)` at
some countable limit ordinal `λ < ω₁` closed under `h` and `h.symm`. -/
theorem hfpp : HomeomorphismFixedPointProperty Space := by
  constructor
  intro h
  have hstep : ∀ α : OmegaOne, ∃ β : OmegaOne, α < β ∧
      ∀ p : Space, fst p < α → fst (h p) < β ∧ fst (h.symm p) < β := fun α ↦ by
    have hcnt1 : (h '' {p : Space | fst p < α}).Countable := (countable_Iio_fst α).image h
    have hcnt2 : (h.symm '' {p : Space | fst p < α}).Countable :=
      (countable_Iio_fst α).image h.symm
    obtain ⟨c1, hc1⟩ := OmegaOne.bddAbove_of_countable (hcnt1.image fst)
    obtain ⟨c2, hc2⟩ := OmegaOne.bddAbove_of_countable (hcnt2.image fst)
    let β : OmegaOne := Order.succ (max α (max c1 c2))
    refine ⟨β, (le_max_left _ _).trans_lt (Order.lt_succ _), fun p hp ↦ ?_⟩
    have h1 : fst (h p) ≤ c1 := hc1 ⟨h p, ⟨p, hp, rfl⟩, rfl⟩
    have h2 : fst (h.symm p) ≤ c2 := hc2 ⟨h.symm p, ⟨p, hp, rfl⟩, rfl⟩
    exact ⟨(h1.trans ((le_max_left c1 c2).trans (le_max_right α _))).trans_lt (Order.lt_succ _),
      (h2.trans ((le_max_right c1 c2).trans (le_max_right α _))).trans_lt (Order.lt_succ _)⟩
  choose step hstep_gt hstep_bd using hstep
  let seq : ℕ → OmegaOne := Nat.rec (Order.succ ⊥) fun _ cur ↦ step cur
  have hseq_lt : ∀ n, seq n < seq (n + 1) := fun n ↦ hstep_gt (seq n)
  have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
  let lam : OmegaOne := sSup (range seq)
  have hseq_le : ∀ n, seq n ≤ lam := fun n ↦ le_csSup hbdd ⟨n, rfl⟩
  have hseq_lt_lam : ∀ n, seq n < lam := fun n ↦ (hseq_lt n).trans_le (hseq_le (n + 1))
  have hlam_pos : ⊥ < lam := (Order.bot_lt_succ ⊥).trans (hseq_lt_lam 0)
  have hex_gt : ∀ β < lam, ∃ n, β < seq n := by
    intro β hβ
    by_contra h
    push Not at h
    have hle : lam ≤ β := csSup_le ⟨seq 0, 0, rfl⟩ (by rintro _ ⟨n, rfl⟩; exact h n)
    exact not_lt_of_ge hle hβ
  let I : Set Space := {p : Space | fst p < lam}
  have hI_img : h '' I = I := by
    ext q
    constructor
    · rintro ⟨p, hp, rfl⟩
      obtain ⟨n, hn⟩ := hex_gt (fst p) hp
      exact (hstep_bd (seq n) p hn).1.trans (hseq_lt_lam (n + 1))
    · intro hq
      refine ⟨h.symm q, ?_, h.apply_symm_apply q⟩
      obtain ⟨n, hn⟩ := hex_gt (fst q) hq
      exact (hstep_bd (seq n) q hn).2.trans (hseq_lt_lam (n + 1))
  let p0 : Space := ofPosOrd lam hlam_pos
  have hbd_eq : closure I \ I = {p0} := by
    ext q
    simp only [Set.mem_sdiff, mem_singleton_iff]
    constructor
    · rintro ⟨hqcl, hqnot⟩
      have hge : lam ≤ fst q := not_lt.1 hqnot
      by_contra hne
      have hp0q : p0 < q := by
        rw [lt_iff]
        rcases eq_or_lt_of_le hge with heq | hlt
        · right
          refine ⟨heq, ?_⟩
          have h0le : (0 : ℚ) ≤ (snd q).val := (snd q).property.1
          rcases eq_or_lt_of_le h0le with h0 | h0
          · exfalso
            apply hne
            apply Space.ext
            rcases toLex.surjective q.val with ⟨⟨a, s⟩, hqv⟩
            simp only [fst, snd, ← hqv, ofLex_toLex] at heq h0
            have hs : s = qZero := Subtype.ext h0.symm
            rw [← hqv, ← heq, hs]; rfl
          · exact h0
        · exact Or.inl hlt
      obtain ⟨z, hzp, hzI⟩ := (mem_closure_iff.1 hqcl) (Ioi p0) isOpen_Ioi hp0q
      have hlt : p0 < z := hzp
      rw [lt_iff] at hlt
      rcases hlt with h1 | ⟨h1, _⟩
      · exact not_lt_of_ge (le_of_lt (show lam < fst z from h1)) hzI
      · exact not_lt_of_ge (le_of_eq (show lam = fst z from h1)) hzI
    · rintro rfl
      refine ⟨?_, lt_irrefl lam⟩
      rw [mem_closure_iff_nhds]
      intro U hU
      obtain ⟨a, b, ⟨hap0, hp0b⟩, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset (a := p0)).1 hU
      have hal : fst a < lam := by
        rw [lt_iff] at hap0
        rcases hap0 with h1 | ⟨_, h2⟩
        · exact h1
        · exact absurd (show (snd a).val < 0 from h2) (not_lt_of_ge (snd a).property.1)
      obtain ⟨n, hn⟩ := hex_gt (fst a) hal
      have hseq_mono : ∀ m, seq 0 ≤ seq m := fun m ↦ by
        induction m with
        | zero => exact le_rfl
        | succ k ih => exact ih.trans (hseq_lt k).le
      have hsn_pos : ⊥ < seq n := (Order.bot_lt_succ ⊥).trans_le (hseq_mono n)
      let z : Space := ofPosOrd (seq n) hsn_pos
      refine ⟨z, hsub ⟨?_, ?_⟩, ?_⟩
      · rw [lt_iff]; exact Or.inl hn
      · exact (lt_iff z p0 |>.2 (Or.inl (hseq_lt_lam n))).trans hp0b
      · exact hseq_lt_lam n
  have hfix : h '' {p0} = {p0} := by
    rw [← hbd_eq, image_sdiff h.injective, h.image_closure I, hI_img]
  have hmem : h p0 ∈ ({p0} : Set Space) := hfix ▸ ⟨p0, rfl, rfl⟩
  exact ⟨p0, hmem⟩

end RationalOpenLongRay

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5098

open FrontierMined in
/-- Affirmative solution to TBE-OP-5098: `RationalOpenLongRay.Space` is `T₀`, homogeneous, not
preconnected, and has the homeomorphism fixed-point property. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x085HomogeneousAndHomeomorphismFixedPointProperHF3C4D3 :=
  ⟨RationalOpenLongRay.Space, inferInstance,
    RationalOpenLongRay.not_preconnected,
    RationalOpenLongRay.hfpp,
    RationalOpenLongRay.homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5098

end
end _Consolidated_013

-- Source: TbeOp5099.lean
section _Consolidated_014

/-!
# Solution to TBE-OP-5099

Resolves `HomeomorphismGroupsRowMUA3x086BihomogeneousAndHomeomorphismFixedPointPropH322326` in the
affirmative by constructing the countable-support `Σ`-product `SigmaCube` of `ℕ → Bool` copies of
the Hilbert cube `ℕ → unitInterval`.

* `SigmaCube` is a dense proper subspace of the compact Hausdorff product
  `(ℕ → Bool) → HilbertCube`, hence is `T2` (and `T0`) and non-compact.
* Coordinatewise application of Keller's theorem (`hilbertCube_bihomogeneous`) on the countable
  union of supports shows `SigmaCube` is bihomogeneous.
* Every continuous self-map `f : SigmaCube → SigmaCube` leaves invariant a closed subcube supported
  on a countably infinite coordinate set `Ainf`, which is homeomorphic to the Hilbert cube and
  therefore has the fixed-point property by Brouwer/Tychonoff (`fixedPointProperty_hilbertCube`).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5099

open Set Filter Topology Function
open TopologyByExample.OpenProblems.FrontierMined

namespace SigmaHilbertCube

/-- Uncountable index type `ℕ → Bool` in `Type`. -/
abbrev Idx : Type := ℕ → Bool

/-- The Hilbert cube fiber `ℕ → unitInterval`. -/
abbrev Fiber : Type := ℕ → unitInterval

/-- Basepoint `0` in `Fiber`. -/
def basePt : Fiber := fun _ ↦ 0

/-- Constant-`1` point in `Fiber`, distinct from `basePt`. -/
def onePt : Fiber := fun _ ↦ 1

private theorem onePt_ne_basePt : onePt ≠ basePt := by
  intro h
  have h0 : (1 : unitInterval) = 0 := congrFun h 0
  have h1 : (1 : ℝ) = 0 := congrArg Subtype.val h0
  norm_num at h1

private theorem not_countable_idx : ¬(univ : Set Idx).Countable := by
  intro hc
  have : Countable Idx := Set.countable_univ_iff.1 hc
  obtain ⟨e, he⟩ := exists_surjective_nat Idx
  let d : Idx := fun n ↦ !(e n n)
  obtain ⟨n, hn⟩ := he d
  have hnn : e n n = !(e n n) := congrFun hn n
  cases h : e n n <;> simp [h] at hnn

/-- The `Σ`-product of `Idx` copies of the Hilbert cube: functions with countable support. -/
abbrev SigmaCube : Type :=
  {f : Idx → Fiber // {i : Idx | f i ≠ basePt}.Countable}

/-- `SigmaCube` is not compact, being a dense proper subspace of the compact Hausdorff cube. -/
theorem not_compact : ¬CompactSpace SigmaCube := by
  classical
  intro hcomp
  let p1 : Idx → Fiber := fun _ ↦ onePt
  have hrange_compact : IsCompact (range (Subtype.val : SigmaCube → (Idx → Fiber))) :=
    isCompact_range continuous_subtypeVal
  have hrange_closed : IsClosed (range (Subtype.val : SigmaCube → (Idx → Fiber))) :=
    hrange_compact.isClosed
  have hp1_not_mem : p1 ∉ range (Subtype.val : SigmaCube → (Idx → Fiber)) := by
    rintro ⟨⟨f, hf⟩, hfeq⟩
    have hsup : {i : Idx | f i ≠ basePt} = univ := by
      ext i
      have hi : f i = onePt := congrFun hfeq i
      simp only [ne_eq, mem_ofPred_eq, hi, onePt_ne_basePt, not_false_eq_true, mem_univ]
    rw [hsup] at hf
    exact not_countable_idx hf
  have hp1_mem_clos : p1 ∈ closure (range (Subtype.val : SigmaCube → (Idx → Fiber))) := by
    rw [mem_closure_iff]
    intro U hUo hp1U
    rw [isOpen_pi_iff] at hUo
    obtain ⟨F, V, hV, hFV⟩ := hUo p1 hp1U
    let g : Idx → Fiber := fun i ↦ if i ∈ F then onePt else basePt
    have hg_cnt : {i : Idx | g i ≠ basePt}.Countable := by
      refine F.countable_toSet.mono fun i hi ↦ ?_
      by_contra hni
      have hni' : i ∉ F := by simpa only [SetLike.mem_coe] using hni
      exact hi (by simp only [hni', ↓reduceIte, g])
    refine ⟨g, hFV fun i hi ↦ ?_, ⟨⟨g, hg_cnt⟩, rfl⟩⟩
    change g i ∈ V i
    have hi' : i ∈ F := by simpa only [SetLike.mem_coe] using hi
    rw [show g i = onePt by simp only [hi', ↓reduceIte, g]]
    exact (hV i hi').2
  exact hp1_not_mem (hrange_closed.closure_eq ▸ hp1_mem_clos)

/-- `SigmaCube` is bihomogeneous via coordinatewise Hilbert-cube homeomorphisms on the countable
union of supports. -/
theorem bihomogeneous : BihomogeneousSpace SigmaCube := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let S : Set Idx := {i | x.val i ≠ basePt} ∪ {i | y.val i ≠ basePt}
  have hS : S.Countable := x.property.union y.property
  have hex : ∀ i : Idx, ∃ hi : Fiber ≃ₜ Fiber,
      hi (x.val i) = y.val i ∧ hi (y.val i) = x.val i ∧
      (i ∉ S → hi = Homeomorph.refl Fiber) := by
    intro i
    by_cases hi : i ∈ S
    · obtain ⟨h, hxy, hyx⟩ := PolishSpaces.hilbertCube_bihomogeneous.out (x.val i) (y.val i)
      exact ⟨h, hxy, hyx, fun hni ↦ (hni hi).elim⟩
    · have hx0 : x.val i = basePt := by
        by_contra hne; exact hi (Or.inl hne)
      have hy0 : y.val i = basePt := by
        by_contra hne; exact hi (Or.inr hne)
      exact ⟨Homeomorph.refl Fiber, by simp [hx0, hy0], by simp [hx0, hy0], fun _ ↦ rfl⟩
  choose h hhxy hhyx hhid using hex
  have hsupp : ∀ z : SigmaCube, {i : Idx | h i (z.val i) ≠ basePt}.Countable := fun z ↦ by
    refine (hS.union z.property).mono fun i hi ↦ ?_
    by_cases hiS : i ∈ S
    · exact Or.inl hiS
    · right
      change h i (z.val i) ≠ basePt at hi
      rwa [hhid i hiS] at hi
  have hsupp_inv : ∀ z : SigmaCube, {i : Idx | (h i).symm (z.val i) ≠ basePt}.Countable :=
      fun z ↦ by
    refine (hS.union z.property).mono fun i hi ↦ ?_
    by_cases hiS : i ∈ S
    · exact Or.inl hiS
    · right
      change (h i).symm (z.val i) ≠ basePt at hi
      rwa [hhid i hiS] at hi
  let toF : SigmaCube → SigmaCube := fun z ↦ ⟨fun i ↦ h i (z.val i), hsupp z⟩
  let invF : SigmaCube → SigmaCube := fun z ↦ ⟨fun i ↦ (h i).symm (z.val i), hsupp_inv z⟩
  have hleft : LeftInverse invF toF := fun z ↦
    Subtype.ext <| funext fun i ↦ (h i).symm_apply_apply _
  have hright : RightInverse invF toF := fun z ↦
    Subtype.ext <| funext fun i ↦ (h i).apply_symm_apply _
  have hcont : Continuous toF :=
    Continuous.subtype_mk (continuous_pi fun i ↦
      (h i).continuous.comp ((continuous_apply i).comp continuous_subtypeVal)) _
  have hcont_inv : Continuous invF :=
    Continuous.subtype_mk (continuous_pi fun i ↦
      (h i).symm.continuous.comp ((continuous_apply i).comp continuous_subtypeVal)) _
  refine ⟨⟨⟨toF, invF, hleft, hright⟩, hcont, hcont_inv⟩, ?_, ?_⟩
  · exact Subtype.ext <| funext fun i ↦ hhxy i
  · exact Subtype.ext <| funext fun i ↦ hhyx i

/-- Subcube of `SigmaCube` supported on a given subset `A ⊆ Idx`. -/
def subcube (A : Set Idx) : Set SigmaCube :=
  {z : SigmaCube | ∀ i ∉ A, z.val i = basePt}

private theorem isClosed_subcube (A : Set Idx) : IsClosed (subcube A) := by
  have heq : subcube A = ⋂ i : {i : Idx // i ∉ A},
      {z : SigmaCube | z.val i.val = basePt} := by
    ext z
    simp only [subcube, ne_eq, mem_ofPred_eq, mem_iInter, Subtype.forall]
  rw [heq]
  exact isClosed_iInter fun i ↦
    isClosed_eq ((continuous_apply i.val).comp continuous_subtypeVal) continuous_const

open Classical in
/-- Homeomorphism between `A → Fiber` and `subcube A` for any countable `A ⊆ Idx`. -/
noncomputable def subcubeEquiv (A : Set Idx) (hA : A.Countable) :
    (A → Fiber) ≃ₜ subcube A where
  toFun g :=
    ⟨⟨fun i ↦ if hi : i ∈ A then g ⟨i, hi⟩ else basePt, hA.mono fun i hi ↦ by
      simp only [Set.mem_ofPred_eq] at hi
      by_contra hni
      simp only [hni, ↓reduceDIte, ne_eq, not_true_eq_false] at hi⟩,
      fun i hni ↦ by simp only [hni, ↓reduceDIte]⟩
  invFun z i := z.val.val i.val
  left_inv g := funext fun ⟨i, hi⟩ ↦ by simp only [hi, ↓reduceDIte]
  right_inv z := Subtype.ext <| Subtype.ext <| funext fun i ↦ by
    by_cases hi : i ∈ A
    · simp only [hi, ↓reduceDIte, ne_eq]
    · simp only [hi, ↓reduceDIte, ne_eq, z.property i hi]
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _) _
    by_cases hi : i ∈ A
    · simp only [hi, ↓reduceDIte]
      exact continuous_apply (⟨i, hi⟩ : A)
    · simp only [hi, ↓reduceDIte]
      exact continuous_const
  continuous_invFun := continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp continuous_subtypeVal)

private theorem exists_countable_dense_subcube (A : Set Idx) (hA : A.Countable) :
    ∃ D : Set SigmaCube, D.Countable ∧ D ⊆ subcube A ∧ subcube A ⊆ closure D := by
  have : Countable A := hA.to_subtype
  have : TopologicalSpace.SeparableSpace (A → Fiber) := inferInstance
  obtain ⟨D0, hD0c, hD0d⟩ := TopologicalSpace.exists_countable_dense (A → Fiber)
  let e := subcubeEquiv A hA
  let D : Set SigmaCube := (Subtype.val ∘ e) '' D0
  refine ⟨D, hD0c.image _, ?_, ?_⟩
  · rintro _ ⟨g, _, rfl⟩
    exact (e g).property
  · intro z hz
    rw [mem_closure_iff]
    intro U hUo hzU
    have hVopen : IsOpen ((Subtype.val ∘ e) ⁻¹' U) :=
      hUo.preimage (continuous_subtypeVal.comp e.continuous)
    have hVne : ((Subtype.val ∘ e) ⁻¹' U).Nonempty := by
      refine ⟨e.symm ⟨z, hz⟩, ?_⟩
      change (e (e.symm ⟨z, hz⟩)).val ∈ U
      simpa only [Homeomorph.apply_symm_apply] using hzU
    obtain ⟨g, hgU, hgD0⟩ := hD0d.inter_open_nonempty _ hVopen hVne
    exact ⟨e g, hgU, g, hgD0, rfl⟩

/-- Countably infinite base subset of `Idx`. -/
def baseIdxSet : Set Idx :=
  range fun n : ℕ ↦ fun k : ℕ ↦ decide (k = n)

private theorem baseIdxSet_countable : baseIdxSet.Countable :=
  countable_range _

private theorem baseIdxSet_infinite : baseIdxSet.Infinite := by
  refine infinite_range_of_injective fun m n h ↦ ?_
  have hm : decide (m = m) = decide (m = n) := congrFun h m
  simpa only [decide_true, true_eq_decide_iff] using hm

/-- `SigmaCube` has the fixed-point property (for all continuous self-maps). -/
theorem fixedPointProperty : FixedPointProperty SigmaCube := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let step : {A : Set Idx // A.Countable} →
      {A : Set Idx // A.Countable} × {D : Set SigmaCube // D.Countable} := fun ⟨A, hA⟩ ↦
    let hD := Classical.choose_spec (exists_countable_dense_subcube A hA)
    let D := Classical.choose (exists_countable_dense_subcube A hA)
    let A' : Set Idx := A ∪ ⋃ z ∈ D, {i : Idx | (f z).val i ≠ basePt}
    have hA' : A'.Countable := hA.union (hD.1.biUnion fun z _ ↦ (f z).property)
    (⟨A', hA'⟩, ⟨D, hD.1⟩)
  let recA : ℕ → {A : Set Idx // A.Countable} :=
    Nat.rec ⟨baseIdxSet, baseIdxSet_countable⟩ fun _ cur ↦ (step cur).1
  let A : ℕ → Set Idx := fun n ↦ (recA n).val
  let D : ℕ → Set SigmaCube := fun n ↦ (step (recA n)).2.val
  have hA_cnt : ∀ n, (A n).Countable := fun n ↦ (recA n).property
  have hA_mono_step : ∀ n, A n ⊆ A (n + 1) := fun n ↦ subset_union_left
  have hA_mono : Monotone A := monotone_nat_of_le_succ hA_mono_step
  have hD_clos : ∀ n, subcube (A n) ⊆ closure (D n) := fun n ↦
    (Classical.choose_spec (exists_countable_dense_subcube (A n) (hA_cnt n))).2.2
  have hD_map : ∀ n, ∀ z ∈ D n, ∀ i ∉ A (n + 1), (f z).val i = basePt := fun n z hz i hi ↦ by
    by_contra hne
    exact hi (Or.inr (mem_biUnion hz hne))
  let Ainf : Set Idx := ⋃ n, A n
  have hAinf_cnt : Ainf.Countable := countable_iUnion hA_cnt
  have hAinf_inf : Ainf.Infinite :=
    baseIdxSet_infinite.mono (subset_iUnion A 0)
  let Dinf : Set SigmaCube := ⋃ n, D n
  have hK_clos : subcube Ainf ⊆ closure Dinf := by
    intro z hz
    rw [mem_closure_iff]
    intro U hUo hzU
    rw [isOpen_induced_iff] at hUo
    obtain ⟨W, hWo, rfl⟩ := hUo
    obtain ⟨F, V, hV, hFV⟩ := (isOpen_pi_iff.1 hWo) z.val hzU
    have hexN : ∀ i ∈ F, ∃ n : ℕ, i ∈ Ainf → i ∈ A n := fun i _ ↦ by
      by_cases hi : i ∈ Ainf
      · obtain ⟨n, hn⟩ := mem_iUnion.1 hi
        exact ⟨n, fun _ ↦ hn⟩
      · exact ⟨0, fun h ↦ (hi h).elim⟩
    choose idxN hidxN using hexN
    let N : ℕ := F.attach.sup fun x ↦ idxN x.val x.property
    have hFN : ∀ i ∈ F, i ∈ Ainf → i ∈ A N := fun i hiF hiInf ↦ by
      have hle : idxN i hiF ≤ N :=
        Finset.le_sup (f := fun x : {x // x ∈ F} ↦ idxN x.val x.property)
          (Finset.mem_attach F ⟨i, hiF⟩)
      exact hA_mono hle (hidxN i hiF hiInf)
    let zN : SigmaCube :=
      ⟨fun i ↦ if i ∈ A N then z.val i else basePt,
        (hA_cnt N).mono fun i hi ↦ by
          by_contra hni
          exact hi (by simp only [hni, ↓reduceIte])⟩
    have hzN_sub : zN ∈ subcube (A N) := fun i hni ↦ by simp only [hni, ↓reduceIte, zN]
    have hzN_U : zN ∈ Subtype.val ⁻¹' W := by
      refine hFV fun i hiF ↦ ?_
      change zN.val i ∈ V i
      by_cases hiInf : i ∈ Ainf
      · have hiN : i ∈ A N := hFN i hiF hiInf
        simp only [zN, hiN, ↓reduceIte]
        exact (hV i hiF).2
      · have hzi : z.val i = basePt := hz i hiInf
        have hniN : i ∉ A N := fun h ↦ hiInf (mem_iUnion.2 ⟨N, h⟩)
        simp only [zN, hniN, ↓reduceIte, ← hzi]
        exact (hV i hiF).2
    have hzN_cl : zN ∈ closure (D N) := hD_clos N hzN_sub
    obtain ⟨d, hdU, hdD⟩ := mem_closure_iff.1 hzN_cl (Subtype.val ⁻¹' W)
      (hWo.preimage continuous_subtypeVal) hzN_U
    exact ⟨d, hdU, mem_iUnion.2 ⟨N, hdD⟩⟩
  have hf_inv : ∀ z ∈ subcube Ainf, f z ∈ subcube Ainf := fun z hz ↦ by
    have hfD : f '' Dinf ⊆ subcube Ainf := by
      rintro _ ⟨d, hd, rfl⟩ i hni
      obtain ⟨n, hdn⟩ := mem_iUnion.1 hd
      exact hD_map n d hdn i fun h ↦ hni (mem_iUnion.2 ⟨n + 1, h⟩)
    have hcl : f z ∈ closure (f '' Dinf) :=
      image_closure_subset_closure_image hf ⟨z, hK_clos hz, rfl⟩
    exact (isClosed_subcube Ainf).closure_eq ▸ closure_mono hfD hcl
  let fK : subcube Ainf → subcube Ainf := fun z ↦ ⟨f z.val, hf_inv z.val z.property⟩
  have hfK_cont : Continuous fK :=
    Continuous.subtype_mk (hf.comp continuous_subtypeVal) _
  have : Infinite Ainf := hAinf_inf.to_subtype
  have : Countable Ainf := hAinf_cnt.to_subtype
  let : Encodable Ainf := Encodable.ofCountable Ainf
  let : Denumerable Ainf := Denumerable.ofEncodableOfInfinite Ainf
  let e1 : (Ainf → Fiber) ≃ₜ subcube Ainf := subcubeEquiv Ainf hAinf_cnt
  let e2 : Ainf ≃ ℕ := Denumerable.eqv Ainf
  let e3 : (Ainf × ℕ) ≃ ℕ := (Equiv.prodCongr e2 (Equiv.refl ℕ)).trans Nat.pairEquiv
  let eProd : (ℕ → unitInterval) ≃ₜ (Ainf → Fiber) :=
    { toFun := fun g a n ↦ g (e3 (a, n))
      invFun := fun g k ↦ g (e3.symm k).1 (e3.symm k).2
      left_inv := fun g ↦ funext fun k ↦ by simp only [Prod.mk.eta, Equiv.apply_symm_apply]
      right_inv := fun g ↦ funext fun a ↦ funext fun n ↦ by simp only [Equiv.symm_apply_apply]
      continuous_toFun := continuous_pi fun a ↦ continuous_pi fun n ↦ continuous_apply _
      continuous_invFun := continuous_pi fun k ↦
        (continuous_apply (e3.symm k).2).comp (continuous_apply (e3.symm k).1) }
  let e : (ℕ → unitInterval) ≃ₜ subcube Ainf := eProd.trans e1
  let g : (ℕ → unitInterval) → (ℕ → unitInterval) := fun x ↦ e.symm (fK (e x))
  have hg_cont : Continuous g := e.symm.continuous.comp (hfK_cont.comp e.continuous)
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out g hg_cont
  refine ⟨(e x).val, ?_⟩
  have heq : fK (e x) = e x := by
    have := congrArg e hx
    simpa [g] using this
  exact congrArg Subtype.val heq

end SigmaHilbertCube

/-- TBE-OP-5099 holds: the `Σ`-product `SigmaHilbertCube.SigmaCube` is a non-compact, `T0`,
bihomogeneous space with the fixed-point property (hence the homeomorphism fixed-point property). -/
theorem proved :
    HomeomorphismGroupsRowMUA3x086BihomogeneousAndHomeomorphismFixedPointPropH322326 := by
  have : FixedPointProperty SigmaHilbertCube.SigmaCube := SigmaHilbertCube.fixedPointProperty
  exact ⟨SigmaHilbertCube.SigmaCube, inferInstance,
    SigmaHilbertCube.bihomogeneous,
    SigmaHilbertCube.not_compact,
    HomeoGroups.fixedPointProperty_hfpp,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5099

end
end _Consolidated_014

-- Source: TbeOp5105.lean
section _Consolidated_015

/-!
# TBE-OP-5105: a homogeneous $T_0$ space with HFPP that is not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42`.
The witness is the pseudo-arc `PseudoArcConstruction.Space`:

* It has the fixed-point property (`PolishSpaces.pseudoArc_fixedPointProperty`), hence the
  homeomorphism fixed-point property (`HomeoGroups.fixedPointProperty_hfpp`).
* It is homogeneous by Bing's theorem (`PolishSpaces.pseudoArc_homogeneous`).
* It is not strongly locally homogeneous: in any nondegenerate indecomposable continuum, every
  composant is dense yet proper, so any proper open neighbourhood `U` of `x` avoiding a point `y`
  outside `composant x` meets `composant y`; a homeomorphism supported in `U` fixes `y` and hence
  preserves `composant y`, so it cannot map a point of `U ∩ composant y` to `x`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5105

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5105 holds: the pseudo-arc is a homogeneous $T_0$ space with the homeomorphism
fixed-point property that is not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42 := by
  let P := PseudoArcConstruction.Space
  have : FixedPointProperty P := PolishSpaces.pseudoArc_fixedPointProperty
  have : HomogeneousSpace P := PolishSpaces.pseudoArc_homogeneous
  have : IndecomposableSpace P := PolishSpaces.pseudoArc_indecomposable
  exact ⟨P, inferInstance, HomeoGroups.fixedPointProperty_hfpp, inferInstance,
    not_slh_of_indecomposable this, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5105

end
end _Consolidated_015

-- Source: TbeOp5114.lean
section _Consolidated_016

/-!
# TBE-OP-5114: a compact homogeneous $T_0$ space is $T_1$

We disprove `FrontierMined.HomeomorphismGroupsRowMUA3x101HomogeneousAndNotT1AndCompact`: there is no
compact homogeneous $T_0$ space that fails to be $T_1$. In a compact $T_0$ space every nonempty
closed set contains a closed point; in particular the space has a closed point, and since
homeomorphisms map closed points to closed points and act transitively, every point is closed.

A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5114

open Set TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5114 fails: every compact homogeneous $T_0$ space is $T_1$. -/
theorem disproved :
    ¬FrontierMined.HomeomorphismGroupsRowMUA3x101HomogeneousAndNotT1AndCompact := by
  rintro ⟨X, _, _, hh, _, h1⟩
  refine h1 ⟨fun y ↦ ?_⟩
  obtain ⟨x₀, -, hx₀⟩ := isClosed_univ.exists_closed_singleton ⟨y, mem_univ y⟩
  obtain ⟨h, rfl⟩ := hh.out x₀ y
  simpa only [image_singleton] using h.isClosedMap _ hx₀

end TopologyByExample.OpenProblems.Solutions.TbeOp5114

end
end _Consolidated_016
