/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LefschetzWeights
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Local additivity of the Lefschetz number

Extend the Lefschetz number linearly from the span of the test vectors
to the whole space of test values. Restriction of a vector to a region
gives a finitely additive assignment depending only on fixed-point germs
in the region. No uniqueness or integrality is claimed for this extension.
The additivity formula for a partition into matching germs is independent
of the choice of extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Lefschetz

/-- A finitely additive assignment of Lefschetz contributions to regions,
depending only on the fixed-point germs there. -/
structure Index (X : Type*) [TopologicalSpace X] where
  /-- The local contribution of a map on a region. -/
  eval : Set X → C(X, X) → ℚ
  /-- The total contribution is the Lefschetz number. -/
  total (f) : eval univ f = number f
  /-- Contributions add over disjoint regions. -/
  union (f) {U V} (hd : Disjoint U V) : eval (U ∪ V) f = eval U f + eval V f
  /-- Matching fixed-point germs give equal contributions. -/
  congr {U} {f g : C(X, X)} (h : ∀ x ∈ U, (f x ≠ x ∧ g x ≠ x) ∨ f =ᶠ[𝓝 x] g) :
    eval U f = eval U g
  /-- A region free of fixed points contributes zero. -/
  zero {U} {f : C(X, X)} (h : ∀ x ∈ U, f x ≠ x) : eval U f = 0

variable {X : Type*} [TopologicalSpace X]

/-- Split the Lefschetz number across a region and its complement. -/
theorem Index.partition (I : Index X) (f : C(X, X)) (U : Set X) :
    I.eval U f + I.eval Uᶜ f = number f := by
  rw [← I.union f disjoint_compl_right, union_compl_self, I.total]

/-- A region containing the fixed points accounts for the whole Lefschetz number. -/
theorem Index.support (I : Index X) {f : C(X, X)} {U : Set X}
    (h : ∀ x, f x = x → x ∈ U) : I.eval U f = number f := by
  have hz : I.eval Uᶜ f = 0 := I.zero fun x hx he ↦ hx (h x he)
  simpa only [hz, add_zero] using I.partition f U

private theorem factor {V W : Type*} [AddCommGroup V] [Module ℚ V]
    [AddCommGroup W] [Module ℚ W] (p : V →ₗ[ℚ] W) (q : V →ₗ[ℚ] ℚ)
    (h : ∀ v, p v = 0 → q v = 0) : ∃ L : W →ₗ[ℚ] ℚ, ∀ v, L (p v) = q v := by
  obtain ⟨i, hi⟩ := p.rangeRestrict.exists_rightInverse_of_surjective p.range_rangeRestrict
  obtain ⟨L, hL⟩ := (q.comp i).exists_extend
  refine ⟨L, fun v ↦ ?_⟩
  have he : p (i (p.rangeRestrict v)) = p v :=
    congrArg Subtype.val (LinearMap.congr_fun hi (p.rangeRestrict v))
  have hz := h (i (p.rangeRestrict v) - v) (by rw [map_sub, he, sub_self])
  rw [map_sub, sub_eq_zero] at hz
  exact (LinearMap.congr_fun hL (p.rangeRestrict v)).trans hz

/-- Compact nonempty CW-complexes admit an additive assignment on all regions. -/
theorem exists_index (X : Type*) [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    [Nonempty X] : Nonempty (Index X) := by
  classical
  obtain ⟨L, hL⟩ := factor (Finsupp.linearCombination ℚ (tests (X := X)))
    (Finsupp.linearCombination ℚ number) (fun w ↦ number_of_test_relation w)
  let R (U : Set X) (f : C(X, X)) (x : X) : Test x → ℚ := if x ∈ U then tests f x else 0
  refine ⟨⟨fun U f ↦ L (R U f), ?_, ?_, ?_, ?_⟩⟩
  · intro f
    have he : R univ f = tests f := funext fun x ↦ ite_eq_left (mem_univ x)
    rw [he]
    simpa only [Finsupp.linearCombination_single, one_smul] using hL (Finsupp.single f 1)
  · intro f U V hd
    rw [← map_add]
    refine congrArg L (funext fun x ↦ ?_)
    by_cases hx : x ∈ U
    · have hv := disjoint_left.mp hd hx
      simp [R, hx, hv]
    simp [R, hx]
  · intro U f g h
    refine congrArg L (funext fun x ↦ ?_)
    by_cases hx : x ∈ U
    · rcases h x hx with ⟨hf, hg⟩ | he
      · simp only [R, tests_zero hf, tests_zero hg]
      simp only [R, tests_eq he]
    simp [R, hx]
  · intro U f h
    suffices R U f = 0 by rw [this, map_zero]
    refine funext fun x ↦ ?_
    by_cases hx : x ∈ U
    · simp [R, hx, tests_zero (h x hx)]
    simp [R, hx]

/-- Two maps partition the fixed points of a third, with matching germs. -/
@[expose] def LocalSum (f g h : C(X, X)) : Prop :=
  ∀ x : X, (f x ≠ x ∧ g x ≠ x ∧ h x ≠ x) ∨
    (f =ᶠ[𝓝 x] g ∧ h x ≠ x) ∨ (f =ᶠ[𝓝 x] h ∧ g x ≠ x)

/-- Add the Lefschetz numbers of two maps accounting for complementary parts of
the fixed-point set, with equality of germs near the respective fixed points. -/
theorem LocalSum.number_eq_add [CompactSpace X] [CWComplexSpace X] [Nonempty X]
    {a b c : C(X, X)} (hs : LocalSum a b c) : number a = number b + number c := by
  obtain ⟨I⟩ := exists_index X
  let U := {x | b x = x}
  have hu {x} (hx : b x = x) : a =ᶠ[𝓝 x] b ∧ c x ≠ x := by
    rcases hs x with h | h | h
    · exact (h.2.1 hx).elim
    · exact h
    exact (h.2 hx).elim
  have hb : I.eval U a = number b :=
    (I.congr (g := b) fun _ hx ↦ Or.inr (hu hx).1).trans (I.support fun _ hx ↦ hx)
  have hc : I.eval Uᶜ a = number c := by
    refine (I.congr (g := c) ?_).trans (I.support fun x hx hb ↦ (hu hb).2 hx)
    intro x hx
    rcases hs x with h | h | h
    · exact Or.inl ⟨h.1, h.2.2⟩
    · exact Or.inl ⟨fun he ↦ hx (h.1.self_of_nhds.symm.trans he), h.2⟩
    exact Or.inr h.1
  rw [← I.partition a U, hb, hc]

end TopologyByExample.Lefschetz
