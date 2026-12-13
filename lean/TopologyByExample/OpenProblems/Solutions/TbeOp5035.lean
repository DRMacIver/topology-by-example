/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
import Mathlib.Topology.Order.UpperLowerSetTopology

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
    simpa using this
  have h4j_ge1 : (1 : ℝ) ≤ (4 : ℝ) ^ j := by
    have := zpow_le_zpow_right₀ (show (1 : ℝ) ≤ 4 by norm_num) (show (0 : ℤ) ≤ j by omega)
    simpa using this
  have h3j_ge1 : (1 : ℝ) ≤ (3 : ℝ) ^ j := by
    have := zpow_le_zpow_right₀ (show (1 : ℝ) ≤ 3 by norm_num) (show (0 : ℤ) ≤ j by omega)
    simpa using this
  have h23i : (2 : ℝ) ^ i ≤ (3 : ℝ) ^ i := by
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (show (0 : ℤ) ≤ i by omega)
    simpa using pow_le_pow_left₀ (by norm_num) (show (2 : ℝ) ≤ 3 by norm_num) n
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
  cases x; cases y; simp_all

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
    have hxz : x ≤ z := Or.inl ⟨rfl, by dsimp [z]; linarith⟩
    have hzy : z ≤ y := Or.inl ⟨hn, by dsimp [z]; linarith⟩
    rcases h.2.2 z hxz hzy with he | he <;>
      have := congrArg X.r he <;> dsimp [z] at this <;> linarith
  · exact hn

private theorem map_cover (f : X ≃ₜ X) {x y : X} (h : Cover x y) : Cover (f x) (f y) := by
  refine ⟨mono_of_homeo f h.1, f.injective.ne h.2.1, ?_⟩
  intro z hxz hzy
  have h₁ : x ≤ f.symm z := by simpa using mono_of_homeo f.symm hxz
  have h₂ : f.symm z ≤ y := by simpa using mono_of_homeo f.symm hzy
  rcases h.2.2 _ h₁ h₂ with h | h
  · exact Or.inl (by simpa using congrArg f h)
  · exact Or.inr (by simpa using congrArg f h)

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
    simp [he] at hh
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
  have hab : a ≤ b := Or.inr ⟨h, by simp [a, b]⟩
  simpa only [map_grade f] using diff_grade f hab h

private def levels (f : X ≃ₜ X) : ℤ ≃o ℤ where
  toFun := level f
  invFun := level f.symm
  left_inv n := by
    have h := map_grade f.symm (f ⟨n, 0⟩)
    simpa [level] using h.symm
  right_inv n := by
    have h := map_grade f (f.symm ⟨n, 0⟩)
    simpa [level] using h.symm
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
    simp at hh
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
    simp at h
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
    exact ⟨x.r, by simpa [row, ← hn] using congrArg X.r hx⟩
  exact (hm.orderIsoOfSurjective _ hs).continuous

private theorem fix_row (f : X ≃ₜ X) (hf : f base = base) : row f 0 = id := by
  let g := row f 0
  let H : AddSubgroup ℝ := {
    carrier := {d | ∀ t, g (t + d) = g t + d}
    zero_mem' := by simp
    add_mem' := by
      intro d e hd he t
      change g (t + (d + e)) = g t + (d + e)
      rw [← add_assoc, he, hd, add_assoc]
    neg_mem' := by
      intro d hd t
      have hh := hd (t + -d)
      simp at hh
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
  simpa [hg, g] using hh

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
  · exact Or.inl ⟨by simp [affF, hn], by dsimp [affF]; nlinarith⟩
  · refine Or.inr ⟨by dsimp [affF]; omega, ?_⟩
    dsimp [affF]
    rw [show y.n + m - (x.n + m) = y.n - x.n by omega,
      show (2 : ℝ) ^ (x.n + m) = (2 : ℝ) ^ m * (2 : ℝ) ^ x.n by
        rw [add_comm, zpow_add₀ (by norm_num)]]
    nlinarith

private def aff (m : ℤ) (s : ℝ) : X ≃ₜ X where
  toFun := affF m s
  invFun := affF (-m) (-((2 : ℝ) ^ (-m) * s))
  left_inv x := extX (by simp [affF]) (by
    dsimp [affF]
    rw [mul_add, ← mul_assoc, ← zpow_add₀ (by norm_num), neg_add_cancel, zpow_zero, one_mul]
    ring)
  right_inv x := extX (by simp [affF]) (by
    dsimp [affF]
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
