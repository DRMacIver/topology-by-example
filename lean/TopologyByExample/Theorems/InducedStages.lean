/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftStages
public import Mathlib.Algebra.Group.Pi.Basic
public import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.Algebra.Group.Commute.Hom
import Mathlib.Basic.Countable.Basic
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat

/-!
# Stages in restricted products

Stages with disjoint commuting conjugates restrict to their union and
transport along embeddings. A countable product restricted to finite
supports admits such stages by bounding both the support and the stage
required at each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Copies.Stages

variable {G W : Type*} [Group G] [Group W]

/-- Restrict the stages to their union. Both conjugators lie in it. -/
theorem restrict (T : Stages G) (N : Subgroup G) (h : ∀ g, g ∈ N ↔ ∃ n, g ∈ T.H n) :
    ∃ R : Stages N, ∀ x : N, ∃ n, x ∈ R.H n := by
  let R : Stages N := {
    H n := (T.H n).comap N.subtype
    mono := fun _ _ hij ↦ Subgroup.comap_mono (T.mono hij)
    a n := ⟨T.a n, (h _).mpr ⟨_, T.ha n⟩⟩
    b n := ⟨T.b n, (h _).mpr ⟨_, T.hb n⟩⟩
    ha n := T.ha n
    hb n := T.hb n
    comm n x hx y hy := Subtype.ext (T.comm n x.val hx y.val hy)
    disj n x hx hy := Subtype.ext (T.disj n x.val hx hy)
    diag n x hx := Subtype.ext (T.diag n x.val hx) }
  exact ⟨R, fun x ↦ (h _).mp x.property⟩

/-- The image under an injective homomorphism is exhausted by the images of the stages. -/
theorem embed (T : Stages G) (h : ∀ x : G, ∃ n, x ∈ T.H n)
    (f : G →* W) (hf : Function.Injective f) :
    ∃ R : Stages W, ∀ w, w ∈ f.range ↔ ∃ n, w ∈ R.H n := by
  let R : Stages W := {
    H n := (T.H n).map f
    mono := fun _ _ hij ↦ Subgroup.map_mono (T.mono hij)
    a n := f (T.a n)
    b n := f (T.b n)
    ha n := ⟨_, T.ha n, rfl⟩
    hb n := ⟨_, T.hb n, rfl⟩
    comm := by
      rintro n _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      simpa only [map_mul, map_inv] using (T.comm n x hx y hy).map f
    disj := by
      rintro n _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
      have key : y = T.a n * x * (T.a n)⁻¹ := hf (by simpa only [map_mul, map_inv] using he)
      rw [T.disj n x hx (key ▸ hy), map_one]
    diag := by
      rintro n _ ⟨x, hx, rfl⟩
      simpa only [map_mul, map_inv] using congrArg f (T.diag n x hx) }
  refine ⟨R, fun w ↦ ?_⟩
  constructor
  · rintro ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := h x
    exact ⟨n, x, hn, rfl⟩
  · rintro ⟨n, x, -, he⟩
    exact ⟨x, he⟩

section Product

variable {I : Type*} (T : Stages G) (B : Subgroup (I → G))
  (hB : ∀ x, x ∈ B ↔ {i | x i ≠ 1}.Finite) (c : I → ℕ) (hc : Function.Injective c)

private def productStage (n : ℕ) : Subgroup B where
  carrier := {x | ∀ i, x.val i ∈ T.H n ∧ (n < c i → x.val i = 1)}
  one_mem' := fun _ ↦ ⟨(T.H n).one_mem, fun _ ↦ rfl⟩
  mul_mem' := by
    intro x y hx hy i
    refine ⟨(T.H n).mul_mem (hx i).1 (hy i).1, fun hi ↦ ?_⟩
    change x.val i * y.val i = 1
    rw [(hx i).2 hi, (hy i).2 hi, mul_one]
  inv_mem' := by
    intro x hx i
    refine ⟨(T.H n).inv_mem (hx i).1, fun hi ↦ ?_⟩
    change (x.val i)⁻¹ = 1
    rw [(hx i).2 hi, inv_one]

private def cutoff (hB : ∀ x, x ∈ B ↔ {i | x i ≠ 1}.Finite) (hc : Function.Injective c)
    (n : ℕ) (g : G) : B := by
  refine ⟨fun i ↦ if c i ≤ n then g else 1, (hB _).mpr ?_⟩
  refine ((finite_Iic n).preimage hc.injOn).subset fun i hi ↦ ?_
  exact le_of_not_gt fun h ↦ hi (ite_eq_right (not_le.mpr h))

include hB hc in
private theorem cutoff_next (n : ℕ) (g : G) (hg : g ∈ T.H (n + 1)) :
    cutoff B c hB hc n g ∈ productStage T B c (n + 1) := by
  intro i
  change (if c i ≤ n then g else 1) ∈ T.H (n + 1) ∧
    (n + 1 < c i → (if c i ≤ n then g else 1) = 1)
  split
  · exact ⟨hg, fun hi ↦ (hi.not_ge (le_trans ‹c i ≤ n› (Nat.le_succ n))).elim⟩
  · exact ⟨(T.H _).one_mem, fun _ ↦ rfl⟩

private def productStages (hB : ∀ x, x ∈ B ↔ {i | x i ≠ 1}.Finite)
    (hc : Function.Injective c) : Stages B where
  H := productStage T B c
  mono := by
    intro m n hmn x hx i
    exact ⟨T.mono hmn (hx i).1, fun hi ↦ (hx i).2 (hmn.trans_lt hi)⟩
  a n := cutoff B c hB hc n (T.a n)
  b n := cutoff B c hB hc n (T.b n)
  ha n := cutoff_next T B hB c hc n _ (T.ha n)
  hb n := cutoff_next T B hB c hc n _ (T.hb n)
  comm := by
    intro n x hx y hy
    refine Subtype.ext (funext fun i ↦ ?_)
    change Commute (x.val i)
      ((if c i ≤ n then T.a n else 1) * y.val i * (if c i ≤ n then T.a n else 1)⁻¹)
    rcases le_or_gt (c i) n with hi | hi
    · rw [ite_eq_left hi]
      exact T.comm n _ (hx i).1 _ (hy i).1
    · rw [(hx i).2 hi]
      exact Commute.one_left _
  disj := by
    intro n x hx hy
    refine Subtype.ext (funext fun i ↦ ?_)
    rcases le_or_gt (c i) n with hi | hi
    · refine T.disj n _ (hx i).1 ?_
      have hh := (hy i).1
      change (if c i ≤ n then T.a n else 1) * x.val i *
        (if c i ≤ n then T.a n else 1)⁻¹ ∈ T.H n at hh
      rwa [ite_eq_left hi] at hh
    · exact (hx i).2 hi
  diag := by
    intro n x hx
    refine Subtype.ext (funext fun i ↦ ?_)
    change (if c i ≤ n then T.b n else 1) * x.val i * (if c i ≤ n then T.b n else 1)⁻¹ =
      x.val i * ((if c i ≤ n then T.a n else 1) * x.val i * (if c i ≤ n then T.a n else 1)⁻¹)
    rcases le_or_gt (c i) n with hi | hi
    · rw [ite_eq_left hi, ite_eq_left hi]
      exact T.diag n _ (hx i).1
    · simp [(hx i).2 hi]

/-- For a countable family of copies of the group, the restricted product has
exhaustive stages, obtained by bounding both support and coordinate stages. -/
theorem finiteSupport (h : ∀ x : G, ∃ n, x ∈ T.H n)
    {I : Type*} [Countable I] (B : Subgroup (I → G))
    (hB : ∀ x, x ∈ B ↔ {i | x i ≠ 1}.Finite) :
    ∃ R : Stages B, ∀ x : B, ∃ n, x ∈ R.H n := by
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat I
  refine ⟨productStages T B c hB hc, fun x ↦ ?_⟩
  choose l hl using h
  have hs := (hB _).mp x.property
  obtain ⟨n, hn⟩ := (hs.image (fun i ↦ max (c i) (l (x.val i)))).bddAbove
  refine ⟨n, fun i ↦ ?_⟩
  by_cases hi : x.val i = 1
  · exact ⟨hi.symm ▸ (T.H n).one_mem, fun _ ↦ hi⟩
  have hb : max (c i) (l (x.val i)) ≤ n := hn (mem_image_of_mem _ hi)
  exact ⟨T.mono (max_le_iff.mp hb).2 (hl _), fun he ↦ (he.not_ge (max_le_iff.mp hb).1).elim⟩

end Product

end TopologyByExample.Copies.Stages
