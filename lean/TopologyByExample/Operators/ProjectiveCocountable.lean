/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PrivateCocountableExtension
public import TopologyByExample.Theorems.ProjectiveCopies

/-!
# Countable exceptional families in co-countable extensions

For a Lindelöf base, any open set containing the base contains all
but countably many whole copies. This determines metrizable images
up to the contribution of countably many copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

open LadderTree (I)

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]

/-- Cover a target by one image and a countable family of further images
of the same witness. -/
theorem Projectively.Stable.of_copies {ι : Type*} {P : ∀ Z : Type, [TopologicalSpace Z] → Prop}
    (hst : Stable P) (h : Projectively P X) {J : Set ι} (hj : J.Countable)
    {g : X → N} {f : ι → X → N} (hg : Continuous g) (hf : ∀ j, Continuous (f j))
    (hc : ∀ y, (∃ x, g x = y) ∨ ∃ j ∈ J, ∃ x, f j x = y) : Projectively P N := by
  have := hj.to_subtype
  obtain ⟨a, ha⟩ := exists_surjective_nat (Option J)
  let p (r : Option J) := r.elim g (fun j ↦ f j.val)
  refine hst.of_images h (fun i ↦ p (a i)) ?_ fun y ↦ ?_
  · intro i
    cases a i with
    | none => exact hg
    | some j => exact hf j.val
  rcases hc y with ⟨x, rfl⟩ | ⟨j, hJ, x, rfl⟩
  · obtain ⟨i, hi⟩ := ha none
    exact ⟨i, x, congrArg (fun r ↦ p r x) hi⟩
  obtain ⟨i, hi⟩ := ha (some ⟨j, hJ⟩)
  exact ⟨i, x, congrArg (fun r ↦ p r x) hi⟩

variable [Nonempty X] [LindelofSpace X]

namespace PrivateCocountableExtension

/-- An open neighbourhood of the base misses at most countably many copies. -/
theorem countable_exceptions {U : Set (PrivateCocountableExtension X N)} (hu : IsOpen U)
    (hb : ∀ x, base x ∈ U) : {j | ∃ n, copy j n ∉ U}.Countable := by
  choose W hw hx hJ using fun x ↦ (isOpen_iff.mp hu).2.2 x (hb x)
  obtain ⟨a, ha⟩ := isLindelof_univ.indexed_countable_subcover W hw
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine (countable_iUnion (fun i ↦ hJ (a i))).mono fun j hj ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ha (mem_univ j.1))
  exact mem_iUnion.mpr ⟨i, hi, hj⟩

/-- Outside countably many copies, a continuous metrizable image is determined
by the restriction to the base. -/
theorem countable_disagreement {Z : Type*} [MetricSpace Z]
    {f : PrivateCocountableExtension X N → Z} (hf : Continuous f) :
    {j : X × I | ∃ n, f (copy j n) ≠ f (base j.1)}.Countable := by
  let g : PrivateCocountableExtension X N → Z := f ∘ base ∘ proj
  have hg : Continuous g := hf.comp (continuous_base.comp continuous_proj)
  let U (n : ℕ) := {p | dist (f p) (g p) < 1 / ((n : ℝ) + 1)}
  have hu (n) : IsOpen (U n) := isOpen_lt (hf.dist hg) continuous_const
  have hb (n x) : base x ∈ U n := by
    change dist (f (base x)) (f (base x)) < _
    rw [dist_self]
    positivity
  refine (countable_iUnion (fun n ↦ countable_exceptions (hu n) (hb n))).mono ?_
  rintro j ⟨y, hy⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hy)
  exact mem_iUnion.mpr ⟨n, y, hn.le.not_gt⟩

end PrivateCocountableExtension

namespace CocountableExtension

/-- An open neighbourhood of the nonempty base misses at most countably many
copies, including free copies. -/
theorem countable_exceptions {U : Set (CocountableExtension X N)} (hu : IsOpen U)
    (hb : ∀ x, base x ∈ U) : (missed U).Countable := by
  choose W hw hx hJ using fun x ↦ hu.2.2 x (hb x)
  obtain ⟨a, ha⟩ := isLindelof_univ.indexed_countable_subcover W hw
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine (countable_iUnion (fun i ↦ hJ (a i))).mono ?_
  rintro ⟨_ | x, α⟩ hj
  · exact mem_iUnion.mpr ⟨0, hj, mem_over_none⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ha (mem_univ x))
  exact mem_iUnion.mpr ⟨i, hj, mem_over_some.mpr hi⟩

omit [LindelofSpace X] [Nonempty X] in
/-- Free copies force any continuous Hausdorff image to collapse the base. -/
theorem constant_on_base [Nonempty N] {Z : Type*} [TopologicalSpace Z] [T2Space Z]
    {f : CocountableExtension X N → Z} (hf : Continuous f) (x y : X) :
    f (base x) = f (base y) := by
  by_contra h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  obtain ⟨A, _, _, ha⟩ := (hu.preimage hf).2.2 x hx
  obtain ⟨B, _, _, hb⟩ := (hv.preimage hf).2.2 y hy
  refine not_countable_univ (((countable_slice ha none).union
    (countable_slice hb none)).mono fun a _ ↦ ?_)
  let n := Classical.arbitrary N
  by_cases hm : f (copy (none, a) n) ∈ U
  · exact Or.inr ⟨⟨n, disjoint_left.mp hd hm⟩, mem_over_none⟩
  exact Or.inl ⟨⟨n, hm⟩, mem_over_none⟩

/-- A metrizable image is constant on the base and on all but countably many copies. -/
theorem countable_disagreement [Nonempty N] {Z : Type*} [MetricSpace Z]
    {f : CocountableExtension X N → Z} (hf : Continuous f) (x₀ : X) :
    {j | ∃ n, f (copy j n) ≠ f (base x₀)}.Countable := by
  let U (n : ℕ) := {p | dist (f p) (f (base x₀)) < 1 / ((n : ℝ) + 1)}
  have hu (n) : IsOpen (U n) := isOpen_lt (hf.dist continuous_const) continuous_const
  have hb (n x) : base x ∈ U n := by
    change dist (f (base x)) (f (base x₀)) < _
    rw [constant_on_base hf x x₀, dist_self]
    positivity
  refine (countable_iUnion (fun n ↦ countable_exceptions (hu n) (hb n))).mono ?_
  rintro j ⟨y, hy⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hy)
  exact mem_iUnion.mpr ⟨n, y, hn.le.not_gt⟩

omit [LindelofSpace X] [Nonempty X] in
/-- A Hausdorff image is constant on the base. If the base is Lindelöf, a metrizable image takes
the same value on all but countably many copies. -/
theorem exceptional_copies [Nonempty N] :
    (∀ (Z : Type*) [TopologicalSpace Z] [T2Space Z] (f : CocountableExtension X N → Z),
      Continuous f → ∀ x y : X, f (base x) = f (base y)) ∧
    ([LindelofSpace X] → ∀ (Z : Type*) [MetricSpace Z] (f : CocountableExtension X N → Z),
      Continuous f → ∀ x : X, {j | ∃ n, f (copy j n) ≠ f (base x)}.Countable) :=
  ⟨fun _ _ _ _ hf x y ↦ constant_on_base hf x y, fun _ _ _ hf x ↦
    have : Nonempty X := ⟨x⟩
    countable_disagreement hf x⟩

end CocountableExtension

end TopologyByExample
