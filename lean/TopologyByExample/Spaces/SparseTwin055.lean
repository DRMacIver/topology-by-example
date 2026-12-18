/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
import Mathlib.Topology.Covering.Basic
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# `TopologyByExample.Spaces.SparseTwin055`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.RealLayeredSpace
section _Consolidated_001

/-!
# An uncountable uniquely homogeneous space

Give each integer level its own ordered copy of ℝ. For a positive gap `k`, the points
above `(n, t)` on level `n+k` start at the coordinate `t + cost k`. These offsets are
strictly subadditive, so this starting point is an order cover. No two points on the
same level form an order cover, since a real interval has midpoints. Consequently any
homeomorphism of the upper-set topology preserves the partition into levels: a comparable
pair spans two different levels exactly when the interval it determines contains a cover.

An automorphism fixing the origin induces an increasing bijection of ℤ fixing zero, so
it preserves every level. It acts on each real coordinate by an increasing bijection.
The offset for one level is zero, forcing these bijections to be the same map. Offsets
for two and three levels are −1 and −2−√2. The common map therefore commutes with a
dense subgroup of translations. By continuity it is a translation, and since it fixes
zero, it is the identity. Translations act transitively and there are uncountably many.

The example is T₀ and need not satisfy a Hausdorff hypothesis. The problem concerns
arbitrary topological spaces.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
The additional profile results were written by Codex (OpenAI's AI model) working
under the direction of David R. MacIver, who reviews them and is responsible for them.
-/
@[expose] public section

open Topology TopologicalSpace Set Function
noncomputable section
namespace TopologyByExample.Spaces.RealLayeredSpace

/-- Level offset function for the real layered space. -/
public def cost (k : ℤ) : ℝ :=
  -((k : ℝ) - 1) - ((k : ℝ) - 1) * ((k : ℝ) - 2) * Real.sqrt 2 / 2

/-- A direct step has smaller offset than any path through an intermediate level. -/
private theorem subcost {i j : ℤ} (hi : 0 < i) (hj : 0 < j) :
    cost (i + j) < cost i + cost j := by
  have hi' : 1 ≤ (i : ℝ) := by exact_mod_cast (show 1 ≤ i by omega)
  have hj' : 1 ≤ (j : ℝ) := by exact_mod_cast (show 1 ≤ j by omega)
  have hh : 0 ≤ ((i : ℝ) * j - 1) * Real.sqrt 2 :=
    mul_nonneg (sub_nonneg.mpr ((one_mul (1 : ℝ)) ▸ mul_le_mul hi' hj' (by norm_num) (by linarith)))
      (Real.sqrt_nonneg _)
  unfold cost
  push_cast
  linarith

/-- The real layered space: integer levels of `ℝ` with an upper-set order topology. -/
public structure X where
  /-- Integer level index. -/
  n : ℤ
  /-- Real coordinate within the level. -/
  r : ℝ

private theorem extX {x y : X} (h : x.n = y.n) (h' : x.r = y.r) : x = y := by
  cases x
  cases y
  simp_all only

public instance : PartialOrder X where
  le x y := (x.n = y.n ∧ x.r ≤ y.r) ∨ (x.n < y.n ∧ x.r + cost (y.n - x.n) ≤ y.r)
  le_refl _ := Or.inl ⟨rfl, le_rfl⟩
  le_trans x y z h k := by
    rcases h with ⟨hn, hr⟩ | ⟨hn, hr⟩ <;> rcases k with ⟨kn, kr⟩ | ⟨kn, kr⟩
    · exact Or.inl ⟨hn.trans kn, hr.trans kr⟩
    · exact Or.inr ⟨hn ▸ kn, by rw [hn]; linarith⟩
    · exact Or.inr ⟨kn ▸ hn, by rw [←kn]; linarith⟩
    · have h := subcost (i := y.n - x.n) (j := z.n - y.n) (by omega) (by omega)
      rw [show y.n - x.n + (z.n - y.n) = z.n - x.n by omega] at h
      exact Or.inr ⟨hn.trans kn, by linarith⟩
  le_antisymm x y h k := by
    rcases h with ⟨hn, hr⟩ | ⟨hn, hr⟩ <;> rcases k with ⟨kn, kr⟩ | ⟨kn, kr⟩
    · exact extX hn (le_antisymm hr kr)
    all_goals omega

public instance : TopologicalSpace X := Topology.upperSet X
public instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem mono_of_homeo (f : X ≃ₜ X) : Monotone f := fun _ _ h =>
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private def Cover (x y : X) : Prop := x ≤ y ∧ x ≠ y ∧
  ∀ z, x ≤ z → z ≤ y → z = x ∨ z = y

private theorem grades {x y : X} (h : x ≤ y) : x.n ≤ y.n := by
  rcases h with ⟨h, _⟩ | ⟨h, _⟩ <;> omega

private theorem boundary {x y : X} (hn : x.n < y.n) (hr : x.r + cost (y.n - x.n) = y.r) :
    Cover x y := by
  refine ⟨Or.inr ⟨hn, hr.le⟩, fun h => hn.ne (congrArg X.n h), ?_⟩
  intro z hxz hzy
  rcases hxz with ⟨a, b⟩ | ⟨a, b⟩ <;> rcases hzy with ⟨c, d⟩ | ⟨c, d⟩
  · omega
  · exact Or.inl (extX a.symm (by rw [←a] at d; linarith))
  · exact Or.inr (extX c (by rw [c] at b; linarith))
  · have h := subcost (i := z.n - x.n) (j := y.n - z.n) (by omega) (by omega)
    rw [show z.n - x.n + (y.n - z.n) = y.n - x.n by omega] at h
    linarith

private theorem cover_grade {x y : X} (h : Cover x y) : x.n < y.n := by
  rcases h.1 with ⟨hn, hr⟩ | ⟨hn, _⟩
  · have hlt : x.r < y.r := lt_of_le_of_ne hr fun he => h.2.1 (extX hn he)
    let z : X := ⟨x.n, (x.r + y.r)/2⟩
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

/-- Comparable points on different levels bound a cover, a homeomorphism invariant. -/
private theorem diff_grade (f : X ≃ₜ X) {x y : X} (h : x ≤ y) (hn : x.n < y.n) :
    (f x).n < (f y).n := by
  let z : X := ⟨y.n, x.r + cost (y.n - x.n)⟩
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

private def level (f : X ≃ₜ X) (n : ℤ) := (f ⟨n, 0⟩).n

private theorem map_grade (f : X ≃ₜ X) (x : X) : (f x).n = level f x.n :=
  same_grade f (y := ⟨x.n, 0⟩) rfl

private theorem level_mono (f : X ≃ₜ X) : StrictMono (level f) := by
  intro m n h
  let a : X := ⟨m, 0⟩
  let b : X := ⟨n, cost (n - m)⟩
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

private def base := (⟨0, 0⟩ : X)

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

private theorem boundary_eq {x y : X} (hc : Cover x y) : x.r + cost (y.n - x.n) = y.r := by
  have hn := cover_grade hc
  let z : X := ⟨y.n, x.r + cost (y.n - x.n)⟩
  have hxz : x ≤ z := Or.inr ⟨hn, le_rfl⟩
  have hzy : z ≤ y := by
    obtain h | h := hc.1
    · omega
    · exact Or.inl ⟨rfl, h.2⟩
  rcases hc.2.2 z hxz hzy with h | h
  · exact (hn.ne (congrArg X.n h).symm).elim
  · exact congrArg X.r h

private def row (f : X ≃ₜ X) (n : ℤ) (r : ℝ) := (f ⟨n, r⟩).r

/-- The least point above a point on a specified higher level is intrinsic. -/
private theorem transport (f : X ≃ₜ X) (hf : f base = base) (n k : ℤ) (r : ℝ) (hk : 0 < k) :
    row f n r + cost k = row f (n + k) (r + cost k) := by
  let a : X := ⟨n, r⟩
  let b : X := ⟨n + k, r + cost k⟩
  have hc : Cover a b := boundary (by dsimp [a, b]; omega) (by simp [a, b])
  have h := boundary_eq (map_cover f hc)
  simpa [fix_height f hf _, a, b, row] using h

private theorem rows_eq (f : X ≃ₜ X) (hf : f base = base) (n : ℤ) : row f n = row f 0 := by
  have add (n : ℤ) : row f (n + 1) = row f n := by
    funext r
    simpa only [cost, Int.cast_one, sub_self, neg_zero, zero_mul, zero_div,
        add_zero] using (transport f hf n 1 r (by decide)).symm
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
    exact h₁.lt_of_ne (fun hr => hxy.ne (congrArg X.r (f.injective (extX hn hr))))
  have hs : Surjective (row f 0) := by
    intro y
    obtain ⟨x, hx⟩ := f.surjective (⟨0, y⟩ : X)
    have hn : x.n = 0 := (fix_height f hf x).symm.trans (congrArg X.n hx)
    exact ⟨x.r, by simpa [row, ←hn] using congrArg X.r hx⟩
  exact (hm.orderIsoOfSurjective _ hs).continuous

/-- Two incommensurable offsets force the common coordinate map fixing zero to be the identity. -/
private theorem fix_row (f : X ≃ₜ X) (hf : f base = base) : row f 0 = id := by
  let g := row f 0
  let H : AddSubgroup ℝ := {
    carrier := {d | ∀ t, g (t + d) = g t + d}
    zero_mem' := by simp only [mem_ofPred_eq, add_zero, implies_true]
    add_mem' := by
      intro d e hd he t
      change g (t + (d + e)) = g t + (d + e)
      rw [←add_assoc, he, hd, add_assoc]
    neg_mem' := by
      intro d hd t
      have hh := hd (t + -d)
      simp only [neg_add_cancel_right] at hh
      linarith }
  have hc (k : ℤ) (hk : 0 < k) : cost k ∈ H := by
    intro t
    simpa only [g, zero_add, rows_eq f hf k] using (transport f hf 0 k t hk).symm
  have h₁ : (1 : ℝ) ∈ H := by
    have := H.neg_mem (hc 2 (by decide))
    norm_num [cost] at this
    exact this
  have h₂ : Real.sqrt 2 ∈ H := by
    have := H.sub_mem (H.neg_mem (hc 3 (by decide))) (H.add_mem h₁ h₁)
    convert this using 1
    norm_num [cost]
  have hd : Dense (H : Set ℝ) :=
    (dense_addSubgroupClosure_pair_iff.mpr (by simpa using irrational_sqrt_two :
      Irrational (Real.sqrt 2 / 1))).mono ((AddSubgroup.closure_le H).mpr (pair_subset h₂ h₁))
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
  continuous_def.mpr fun _ hu => Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

private def shiftF (n : ℤ) (r : ℝ) (x : X) : X := ⟨x.n + n, x.r + r⟩

private theorem shift_mono (n : ℤ) (r : ℝ) : Monotone (shiftF n r) := by
  intro x y h
  rcases h with ⟨hn, hr⟩ | ⟨hn, hr⟩
  · exact Or.inl ⟨by simp only [shiftF, hn], by dsimp only [shiftF]; linarith⟩
  · refine Or.inr ⟨by dsimp only [shiftF]; omega, ?_⟩
    dsimp only [shiftF]
    rw [show y.n + n - (x.n + n) = y.n - x.n by omega]
    linarith

private def shift (n : ℤ) (r : ℝ) : X ≃ₜ X where
  toFun := shiftF n r
  invFun := shiftF (-n) (-r)
  left_inv x := extX (by simp [shiftF]) (by simp [shiftF])
  right_inv x := extX (by simp [shiftF]) (by simp [shiftF])
  continuous_toFun := cont_of_mono (shift_mono _ _)
  continuous_invFun := cont_of_mono (shift_mono _ _)

private def visit (x : X) := shift x.n x.r
private theorem visit_base (x : X) : visit x base = x := by
  apply extX <;> simp [visit, shift, shiftF, base]

/-- The real layered space is uniquely homogeneous. -/
public theorem unique : UniquelyHomogeneousSpace X := by
  refine ⟨fun x y => ⟨(visit x).symm.trans (visit y), ?_, ?_⟩⟩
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

/-- The real layered space is `T₀`. -/
public theorem t0Space : T0Space X :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

/-- The homeomorphism group of the real layered space is uncountable. -/
public theorem not_countableHomeomorphismGroup : ¬ CountableHomeomorphismGroup X := by
  intro h
  let := h.out
  have hinj : Injective (fun r : ℝ => shift 0 r) := by
    intro r s he
    simpa only [shift, neg_zero, base, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, shiftF,
        add_zero, zero_add] using congrArg (fun g : X ≃ₜ X => (g base).r) he
  exact (not_countable (α := ℝ)) hinj.countable

/-- A countable cofinal set meets every nonempty open upper set. -/
public theorem separable : SeparableSpace X := by
  let f (p : ℤ × ℕ) : X := ⟨p.1, p.2⟩
  refine ⟨range f, countable_range _, fun x ↦ mem_closure_iff.mpr fun U ho hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_gt x.r
  have he : x ≤ f (x.n, n) := Or.inl ⟨rfl, hn.le⟩
  exact ⟨_, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ho he hx, mem_range_self _⟩

/-- One can choose the real coordinate on a later level above both offsets. -/
public theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    let n := max x.n y.n + 1
    let z : X := ⟨n, max (x.r + cost (n - x.n)) (y.r + cost (n - y.n))⟩
    have hxz : x ≤ z := Or.inr ⟨by dsimp only [z, n]; omega, le_max_left _ _⟩
    have hyz : y ≤ z := Or.inr ⟨by dsimp only [z, n]; omega, le_max_right _ _⟩
    exact ⟨z, trivial, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu hxz hx,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv hyz hy⟩

/-- Every pair of points has a common lower bound on an earlier level. -/
public theorem ultraconnected : UltraconnectedSpace X := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  let n := min x.n y.n - 1
  let z : X := ⟨n, min (x.r - cost (x.n - n)) (y.r - cost (y.n - n))⟩
  refine ⟨z, Topology.IsUpperSet.specializes_iff_le.mpr (Or.inr ⟨?_, ?_⟩),
    Topology.IsUpperSet.specializes_iff_le.mpr (Or.inr ⟨?_, ?_⟩)⟩
  · dsimp only [z, n]; omega
  · exact le_sub_iff_add_le.mp (min_le_left _ _)
  · dsimp only [z, n]; omega
  exact le_sub_iff_add_le.mp (min_le_right _ _)

/-- The unique homeomorphisms sending the origin to prescribed points are translations,
so the homeomorphism group is abelian. -/
public theorem abelian : AbelianHomeomorphismGroup X where
  out f g := by
    have he (h : X ≃ₜ X) : h = visit (h base) :=
      (unique.out base (h base)).unique rfl (visit_base _)
    rw [he f, he g]
    apply Homeomorph.ext
    intro x
    apply extX <;> simp [visit, shift, shiftF, add_right_comm]

/-- Translation by a fixed real number preserves each level. -/
public theorem exists_translation (r : ℝ) :
    ∃ f : X ≃ₜ X, ∀ x, f x = ⟨x.n, x.r + r⟩ := by
  refine ⟨shift 0 r, fun x ↦ ?_⟩
  simp only [shift, neg_zero, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, shiftF, add_zero]

end TopologyByExample.Spaces.RealLayeredSpace

end
end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.SharpLayeredSpace
section _Consolidated_002

/-!
# A uniquely homogeneous T₀ space with nonabelian homeomorphism group

Place eight points indexed by ℤ/8 at each integer level. The point `(n + 1, j)` covers
`(n, i)` when `i + j ∈ {0, 1, 2, 4}` modulo eight. All points separated by at least
two levels are comparable. Give the resulting partial order the topology of upper sets.

The level shift and the rotations that alternate direction between even and odd levels
act transitively. They do not commute. To prove uniqueness, it suffices to show that
the stabilizer of the origin is trivial. Two points on the same level always have a
common cover, so every automorphism fixing the origin preserves integer levels. On
two consecutive levels the incidence relation recovers adjacency in the eight-cycle
with step three: two vertices have a unique common neighbor exactly at difference ±3.
An automorphism fixing zero on one side must therefore preserve or reverse the cycle.
The set of neighbors of zero on the other side excludes reversal. The incidence
relation then fixes the entire second level. This propagates in both directions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
The additional profile results were written by Codex (OpenAI's AI model) working
under the direction of David R. MacIver, who reviews them and is responsible for them.
-/
@[expose] public section

open Topology TopologicalSpace Set Function

namespace TopologyByExample.Spaces.SharpLayeredSpace

/-- Eight-element cyclic coordinate `ℤ / 8ℤ` on each level. -/
public abbrev C := Fin 8
/-- Incidence relation between consecutive levels in the sharp layered space. -/
public def E (i j : C) : Prop := i + j = 0 ∨ i + j = 1 ∨ i + j = 2 ∨ i + j = 4
private instance (i j : C) : Decidable (E i j) := by unfold E; infer_instance

private theorem E_comm (i j : C) : E i j ↔ E j i := by unfold E; rw [add_comm]

/-- Recognize the edges of an eight-cycle by counting common neighbors. -/
private theorem diff_color : ∀ i j : C,
    (∃! k : C, E i k ∧ E j k) ↔ j = i + 3 ∨ j = i - 3 := by unfold ExistsUnique; decide

/-- Fixing zero on one side of the bipartite incidence graph fixes both sides. -/
private theorem rigid {p q : C → C} (hp : Injective p) (hq : Bijective q)
    (he : ∀ i j, E (p i) (q j) ↔ E i j) (h₀ : p 0 = 0) : (∀ i, p i = i) ∧ ∀ i, q i = i := by
  have step (i j : C) (h : j = i + 3 ∨ j = i - 3) : p j = p i + 3 ∨ p j = p i - 3 := by
    obtain ⟨w, hw, hu⟩ := (diff_color i j).mpr h
    apply (diff_color _ _).mp
    refine ⟨q w, ⟨(he ..).mpr hw.1, (he ..).mpr hw.2⟩, ?_⟩
    intro k hk
    obtain ⟨l, rfl⟩ := hq.surjective k
    exact congrArg q (hu l ⟨(he ..).mp hk.1, (he ..).mp hk.2⟩)
  have next (a b c : C) (h : b = a + 3) (h' : c = b + 3) (ε : C)
      (hn : ε = 1 ∨ ε = -1) (ha : p a = ε * a) (hb : p b = ε * b) : p c = ε * c := by
    have hs := step b c (Or.inl h')
    have hne : p c ≠ p a := fun heq => by
      have := hp heq
      have h3 : ∀ a b c : C, b = a + 3 → c = b + 3 → c ≠ a := by decide
      exact h3 _ _ _ h h' this
    rw [hb] at hs
    rw [ha] at hne
    have test : ∀ (a b c ε v : C), b = a + 3 → c = b + 3 → (ε = 1 ∨ ε = -1) →
        (v = ε * b + 3 ∨ v = ε * b - 3) → v ≠ ε * a → v = ε * c := by decide
    exact test _ _ _ _ _ h h' hn hs hne
  obtain ⟨ε, hε, hp3⟩ : ∃ ε : C, (ε = 1 ∨ ε = -1) ∧ p 3 = ε * 3 := by
    have hh := step 0 3 (Or.inl rfl)
    rw [h₀] at hh
    rcases hh with hh | hh
    · exact ⟨1, Or.inl rfl, by simpa only [Fin.isValue, one_mul, zero_add] using hh⟩
    · exact ⟨-1, Or.inr rfl, by simpa only [Fin.isValue, neg_mul, one_mul, zero_sub] using hh⟩
  have h0 : p 0 = ε * 0 := by simpa only [Fin.isValue, mul_zero] using h₀
  have h6 := next 0 3 6 rfl rfl ε hε h0 hp3
  have h1 := next 3 6 1 rfl rfl ε hε hp3 h6
  have h4 := next 6 1 4 rfl rfl ε hε h6 h1
  have h7 := next 1 4 7 rfl rfl ε hε h1 h4
  have h2 := next 4 7 2 rfl rfl ε hε h4 h7
  have h5 := next 7 2 5 rfl rfl ε hε h7 h2
  have hpε (i : C) : p i = ε * i := by fin_cases i <;> assumption
  have hpi (i : C) : p i = i := by
    rcases hε with rfl | rfl
    · simpa only [Fin.isValue, one_mul] using hpε i
    · exfalso
      have impossible : ∀ j : C, ¬ ∀ t : C, E (-t) j ↔ E t 0 := by decide
      apply impossible (q 0)
      intro t
      simpa only [Fin.isValue, hpε, neg_mul, one_mul] using he t 0
  refine ⟨hpi, fun j => ?_⟩
  have sep : ∀ a b : C, (∀ t : C, E t a ↔ E t b) → a = b := by decide
  exact sep _ _ (fun t => by simpa only [hpi] using he t j)


/-- The sharp layered space: integer levels of `ℤ/8` with an upper-set order topology. -/
public structure X where
  /-- Integer level index. -/
  n : ℤ
  /-- Cyclic coordinate in `ℤ / 8ℤ`. -/
  i : C
  deriving DecidableEq

private theorem extX {x y : X} (h : x.n = y.n) (h' : x.i = y.i) : x = y := by
  cases x
  cases y
  simp_all only

public instance : PartialOrder X where
  le x y := x = y ∨ (y.n = x.n + 1 ∧ E x.i y.i) ∨ x.n + 1 < y.n
  le_refl _ := Or.inl rfl
  le_trans x y z h k := by
    rcases h with rfl | h <;> rcases k with rfl | k
    · exact Or.inl rfl
    · exact Or.inr k
    · exact Or.inr h
    · exact Or.inr (Or.inr (by rcases h with h | h <;> rcases k with k | k <;> omega))
  le_antisymm x y h k := by
    rcases h with h | h
    · exact h
    rcases k with k | k
    · exact k.symm
    rcases h with h | h <;> rcases k with k | k <;> omega

public instance : TopologicalSpace X := Topology.upperSet X
public instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem mono_of_homeo (f : X ≃ₜ X) : Monotone f := fun _ _ h =>
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private def Cover (x y : X) : Prop := x ≤ y ∧ x ≠ y ∧
  ∀ z, x ≤ z → z ≤ y → z = x ∨ z = y

private theorem cover_iff (x y : X) : Cover x y ↔ y.n = x.n + 1 ∧ E x.i y.i := by
  constructor
  · rintro ⟨h, hne, hnear⟩
    rcases h with heq | hh | hh
    · exact (hne heq).elim
    · exact hh
    · have common : ∀ i j : C, ∃ k, E i k ∧ E k j := by decide
      obtain ⟨k, hk, hk'⟩ := common x.i y.i
      let z : X := ⟨x.n + 1, k⟩
      have hxz : x ≤ z := Or.inr (Or.inl ⟨rfl, hk⟩)
      have hzy : z ≤ y := by
        by_cases hn : y.n = z.n + 1
        · exact Or.inr (Or.inl ⟨hn, hk'⟩)
        · exact Or.inr (Or.inr (by dsimp only [z] at *; omega))
      rcases hnear z hxz hzy with h | h <;> have := congrArg X.n h <;> dsimp [z] at this <;> omega
  · rintro ⟨hn, he⟩
    refine ⟨Or.inr (Or.inl ⟨hn, he⟩), fun h => by have := congrArg X.n h; omega, ?_⟩
    intro z hxz hzy
    rcases hxz with h | h
    · exact Or.inl h.symm
    rcases hzy with h' | h'
    · exact Or.inr h'
    rcases h with h | h <;> rcases h' with h' | h' <;> omega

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

/-- Images of points on one level share a level, because they share an upper cover. -/
private theorem level (f : X ≃ₜ X) (n : ℤ) (i : C) : (f ⟨n, i⟩).n = (f ⟨n, 0⟩).n := by
  have common : ∀ i : C, ∃ j, E i j ∧ E 0 j := by decide
  obtain ⟨j, hij, hj⟩ := common i
  let z : X := ⟨n + 1, j⟩
  have h₁ := ((cover_iff _ _).mp (map_cover f ((cover_iff ⟨n, i⟩ z).mpr ⟨rfl, hij⟩))).1
  have h₂ := ((cover_iff _ _).mp (map_cover f ((cover_iff ⟨n, 0⟩ z).mpr ⟨rfl, hj⟩))).1
  omega

private theorem height (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (x : X) : (f x).n = x.n := by
  have add (n : ℤ) : (f ⟨n + 1, 0⟩).n = (f ⟨n, 0⟩).n + 1 := by
    exact ((cover_iff _ _).mp (map_cover f ((cover_iff _ _).mpr ⟨rfl, show E 0 0 by decide⟩))).1
  obtain ⟨n, i⟩ := x
  rw [level f n i]
  change (f ⟨n, 0⟩).n = n
  induction n using Int.inductionOn' with
  | b => exact 0
  | zero => exact congrArg X.n hf
  | succ n _ ih => rw [add, ih]
  | pred n _ ih =>
    have h := add (n - 1)
    simp only [sub_add_cancel, Fin.isValue] at h
    omega

private theorem hcard (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (n : ℤ) :
    Bijective (fun i : C => (f ⟨n, i⟩).i) := by
  apply Finite.injective_iff_bijective.mp
  intro i j hij
  have hn : (f ⟨n, i⟩).n = (f ⟨n, j⟩).n := (height f hf ⟨n, i⟩).trans (height f hf ⟨n, j⟩).symm
  exact congrArg X.i (f.injective (extX hn hij))

private theorem edges (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (n : ℤ) (i j : C) :
    E (f ⟨n, i⟩).i (f ⟨n + 1, j⟩).i ↔ E i j := by
  let a : X := ⟨n, i⟩
  let b : X := ⟨n + 1, j⟩
  change E (f a).i (f b).i ↔ E a.i b.i
  constructor
  · intro h
    have hn : (f b).n = (f a).n + 1 := by rw [height f hf _, height f hf _]
    have hc := map_cover f.symm ((cover_iff _ _).mpr ⟨hn, h⟩)
    have hc' : Cover a b := by simpa only [Homeomorph.symm_apply_apply] using hc
    exact ((cover_iff _ _).mp hc').2
  · intro h
    exact ((cover_iff _ _).mp (map_cover f ((cover_iff a b).mpr ⟨rfl, h⟩))).2

/-- A point stabilizer is trivial. Start at zero and propagate to each neighboring level. -/
private theorem fixes (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) : ∀ x, f x = x := by
  rintro ⟨n, i⟩
  apply extX (height f hf _)
  suffices H : ∀ i : C, (f ⟨n, i⟩).i = i from H i
  induction n using Int.inductionOn' with
  | b => exact 0
  | zero => exact (rigid (hcard f hf 0).injective (hcard f hf 1) (edges f hf 0)
      (congrArg X.i hf)).1
  | succ n _ hn => exact (rigid (hcard f hf n).injective (hcard f hf (n + 1))
      (edges f hf n) (hn 0)).2
  | pred n _ hn =>
    have he (i j : C) : E (f ⟨n, i⟩).i (f ⟨n - 1, j⟩).i ↔ E i j := by
      rw [E_comm (f ⟨n, i⟩).i _, E_comm i]
      simpa only [sub_add_cancel] using edges f hf (n - 1) j i
    exact (rigid (hcard f hf n).injective (hcard f hf (n - 1)) he (hn 0)).2

private theorem cont_of_mono {f : X → X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu => Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

private def shiftF (d : ℤ) (x : X) : X := ⟨x.n + d, x.i⟩

private theorem shift_mono (d : ℤ) : Monotone (shiftF d) := by
  intro a b h
  rcases h with rfl | ⟨h, h'⟩ | h
  · exact le_rfl
  · exact Or.inr (Or.inl ⟨by dsimp only [shiftF]; omega, h'⟩)
  · exact Or.inr (Or.inr (by dsimp only [shiftF]; omega))

private def shift (d : ℤ) : X ≃ₜ X where
  toFun := shiftF d
  invFun := shiftF (-d)
  left_inv x := extX (by simp only [shiftF, add_neg_cancel_right]) rfl
  right_inv x := extX (by simp only [shiftF, neg_add_cancel_right]) rfl
  continuous_toFun := cont_of_mono (shift_mono _)
  continuous_invFun := cont_of_mono (shift_mono _)

private def twistF (d : C) (x : X) : X := ⟨x.n, x.i + if Even x.n then d else -d⟩

private theorem twist_mono (d : C) : Monotone (twistF d) := by
  intro x y h
  rcases h with rfl | ⟨hn, h'⟩ | h
  · exact le_rfl
  · refine Or.inr (Or.inl ⟨hn, ?_⟩)
    have hh : (twistF d x).i + (twistF d y).i = x.i + y.i := by
      dsimp only [twistF]
      simp only [hn, Int.even_add_one]
      by_cases h : Even x.n <;> simp [h] <;> abel
    simpa only [E, hh] using h'
  · exact Or.inr (Or.inr h)

private def twist (d : C) : X ≃ₜ X where
  toFun := twistF d
  invFun := twistF (-d)
  left_inv x := extX rfl (by by_cases h : Even x.n <;> simp [twistF, h])
  right_inv x := extX rfl (by by_cases h : Even x.n <;> simp [twistF, h])
  continuous_toFun := cont_of_mono (twist_mono _)
  continuous_invFun := cont_of_mono (twist_mono _)

private def base := (⟨0, 0⟩ : X)
private def visit (x : X) : X ≃ₜ X := (twist x.i).trans (shift x.n)

private theorem visit_base (x : X) : visit x base = x := by
  apply extX <;> simp [visit, base, twist, shift, twistF, shiftF]

/-- The sharp layered space is uniquely homogeneous. -/
public theorem unique : UniquelyHomogeneousSpace X := by
  refine ⟨fun x y => ⟨(visit x).symm.trans (visit y), ?_, ?_⟩⟩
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

/-- The homeomorphism group of the sharp layered space is nonabelian. -/
public theorem noncomm : ¬ AbelianHomeomorphismGroup X := by
  intro h
  have he := congrArg (fun g : X ≃ₜ X => (g base).i) (h.out (shift 1) (twist 1))
  exact (by decide : (7 : C) ≠ 1) he

/-- The sharp layered space is `T₀`. -/
public theorem t0Space : T0Space X :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

/-- There are just eight points on each integer level. -/
public theorem countable : Countable X :=
  Injective.countable (f := fun x : X ↦ (x.n, x.i)) fun _ _ h ↦
    extX (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- Any two nonempty open sets contain all points of each sufficiently high level. -/
public theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    let z : X := ⟨max x.n y.n + 2, 0⟩
    refine ⟨z, trivial, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu ?_ hx,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv ?_ hy⟩
    · exact Or.inr (Or.inr (by dsimp only [Fin.isValue, z]; omega))
    exact Or.inr (Or.inr (by dsimp only [Fin.isValue, z]; omega))

/-- Any two points have a common lower bound two levels below the lower one. -/
public theorem ultraconnected : UltraconnectedSpace X := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  let z : X := ⟨min x.n y.n - 2, 0⟩
  refine ⟨z, ?_, ?_⟩ <;> apply Topology.IsUpperSet.specializes_iff_le.mpr <;>
    exact Or.inr (Or.inr (by dsimp [z]; omega))

/-- The upward shift specialises to the identity but its inverse does not. -/
public theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hi : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hs : shift 2 ⤳ Homeomorph.refl X := by
    rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi]
    intro z
    change shift 2 z ⤳ z
    exact Topology.IsUpperSet.specializes_iff_le.mpr (Or.inr (Or.inr
      (show z.n + 1 < z.n + 2 by omega)))
  have he := hs.map h.continuous_symm
  rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi] at he
  have hb : base ≤ (shift 2).symm base := Topology.IsUpperSet.specializes_iff_le.mp (he base)
  rcases hb with hh | ⟨hh, -⟩ | hh
  · exact (by decide : (0 : ℤ) ≠ -2) (congrArg X.n hh)
  · exact (by decide : (-2 : ℤ) ≠ 0 + 1) hh
  exact (by decide : ¬(0 : ℤ) + 1 < -2) hh

end TopologyByExample.Spaces.SharpLayeredSpace

end
end _Consolidated_002
