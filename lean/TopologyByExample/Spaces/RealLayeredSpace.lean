/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup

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
  simp_all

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
    simp [he] at hh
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
    simp at hh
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
    simpa [cost] using (transport f hf n 1 r (by decide)).symm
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
    zero_mem' := by simp
    add_mem' := by
      intro d e hd he t
      change g (t + (d + e)) = g t + (d + e)
      rw [←add_assoc, he, hd, add_assoc]
    neg_mem' := by
      intro d hd t
      have hh := hd (t + -d)
      simp at hh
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
  simpa [hg, g] using hh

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
  · exact Or.inl ⟨by simp [shiftF, hn], by dsimp [shiftF]; linarith⟩
  · refine Or.inr ⟨by dsimp [shiftF]; omega, ?_⟩
    dsimp [shiftF]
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
    simpa [shift, shiftF, base] using congrArg (fun g : X ≃ₜ X => (g base).r) he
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
    have hxz : x ≤ z := Or.inr ⟨by dsimp [z, n]; omega, le_max_left _ _⟩
    have hyz : y ≤ z := Or.inr ⟨by dsimp [z, n]; omega, le_max_right _ _⟩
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
  · dsimp [z, n]; omega
  · exact le_sub_iff_add_le.mp (min_le_left _ _)
  · dsimp [z, n]; omega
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
  simp [shift, shiftF]

end TopologyByExample.Spaces.RealLayeredSpace
