/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.OpenProblems.Resolved.CrookedSeparators
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# A partition with nested subcontinua

This strengthens Deklan Webster's `exists_nested_separator` in
`CrookedSeparators`. At each application of the same crooked step,
preserve the sign on both complementary open sets of the previous
strip. Their increasing unions witness that the final set is itself
a partition. The argument showing nestedness is taken from that file.

The original proof was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster. This adaptation was
written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol

open CoversOfHereditarilyIndecomposables
open CoversOfHereditarilyIndecomposables renaming Sep → Strip

variable {A : Type*} [TopologicalSpace A]

/-- Any two intersecting subcontinua in this set are nested. -/
@[expose] public def NestedOn (Z : Set A) : Prop :=
  ∀ K L : Set A, K ⊆ Z → L ⊆ Z → IsCompact K → IsCompact L → IsPreconnected K →
    IsPreconnected L → (K ∩ L).Nonempty → K ⊆ L ∨ L ⊆ K

private theorem next_strip {E F : Set A} (S : Strip E F) (v : C(A, ℝ)) :
    ∃ T : Strip E F, (∀ x, S.u x < -S.r → T.u x < -T.r) ∧
      (∀ x, S.r < S.u x → T.r < T.u x) ∧ Crooked T.nhd v := by
  let L := {x | S.u x < -S.r}
  let R := {x | S.r < S.u x}
  let U : Strip L R := ⟨S.u, S.r, S.pos, fun _ h ↦ h, fun _ h ↦ h⟩
  obtain ⟨T, -, ht⟩ := U.exists_next v
  exact ⟨⟨T.u, T.r, T.pos, fun x h ↦ T.left x (S.left x h), fun x h ↦ T.right x (S.right x h)⟩,
    T.left, T.right, ht⟩

/-- A form of Bing's separator theorem for use with essential families. -/
public theorem nested_partition [CompactSpace A] [MetrizableSpace A] {E F : Set A}
    (hE : IsClosed E) (hF : IsClosed F) (hEF : Disjoint E F) :
    ∃ Z : Set A, IsPartitionBetween Z E F ∧ NestedOn Z := by
  have hT : NormalSpace A := by
    let := metrizableSpaceMetric A
    infer_instance
  have hS : SecondCountableTopology A := by
    let := metrizableSpaceMetric A
    infer_instance
  -- the sequence
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hE hF hEF
  let S₀ : Strip E F := ⟨⟨fun x ↦ 2 * f x - 1, by fun_prop⟩, 1 / 2, by norm_num, fun x hx ↦ by
    simp only [ContinuousMap.coe_mk, hf0 hx, Pi.zero_apply]; norm_num, fun x hx ↦ by
    simp only [ContinuousMap.coe_mk, hf1 hx, Pi.one_apply]; norm_num⟩
  choose N hL hR hNc using fun (n : ℕ) (S : Strip E F) ↦ next_strip S (denseSeq C(A, ℝ) n)
  let S (n : ℕ) : Strip E F := Nat.rec (motive := fun _ ↦ Strip E F) S₀ (fun n T ↦ N n T) n
  let L (n) := {x | (S n).u x < -(S n).r}
  let R (n) := {x | (S n).r < (S n).u x}
  have hleft : Monotone L := monotone_nat_of_le_succ fun n x ↦ hL n (S n) x
  have hright : Monotone R := monotone_nat_of_le_succ fun n x ↦ hR n (S n) x
  have hcl (n) : IsClosed (S n).nhd := isClosed_le (by fun_prop) continuous_const
  refine ⟨⋂ n, (S n).nhd, ?_, ?_⟩
  · refine ⟨isClosed_iInter hcl, ⋃ n, L n, ⋃ n, R n, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact isOpen_iUnion fun n ↦ isOpen_lt (S n).u.continuous continuous_const
    · exact isOpen_iUnion fun n ↦ isOpen_lt continuous_const (S n).u.continuous
    · refine disjoint_left.mpr fun x hx hy ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      obtain ⟨m, hm⟩ := mem_iUnion.mp hy
      have h₁ : (S (max n m)).u x < -(S (max n m)).r := hleft (le_max_left n m) hn
      have h₂ : (S (max n m)).r < (S (max n m)).u x := hright (le_max_right n m) hm
      exact h₁.not_ge ((neg_le_self (S (max n m)).pos.le).trans h₂.le)
    · exact fun x hx ↦ mem_iUnion.mpr ⟨0, (S 0).left x hx⟩
    · exact fun x hx ↦ mem_iUnion.mpr ⟨0, (S 0).right x hx⟩
    · rw [compl_iInter, ← iUnion_union_distrib]
      congr 1
      funext n
      ext x
      simp only [L, R, CoversOfHereditarilyIndecomposables.Sep.nhd, mem_union,
        mem_compl_iff, mem_ofPred_eq, not_le, lt_abs]
      grind
  · intro K L hK hL hKc hLc hKp hLp ⟨c, hcK, hcL⟩
    by_contra! h
    obtain ⟨⟨x, hxK, hxL⟩, ⟨y, hyL, hyK⟩⟩ := And.imp not_subset.1 not_subset.1 h
    obtain ⟨g₁, hg₁, hg₁', hg₁I⟩ := exists_continuous_zero_one_of_isClosed hLc.isClosed
      (isClosed_singleton (x := x)) (disjoint_singleton_right.2 hxL)
    obtain ⟨g₂, hg₂, hg₂', hg₂I⟩ := exists_continuous_zero_one_of_isClosed hKc.isClosed
      (isClosed_singleton (x := y)) (disjoint_singleton_right.2 hyK)
    let v : C(A, ℝ) := ⟨fun z ↦ 1 / 2 - g₁ z / 2 + g₂ z / 2, by fun_prop⟩
    obtain ⟨n, hw⟩ := (denseRange_denseSeq C(A, ℝ)).exists_dist_lt v
      (show (0 : ℝ) < 0.05 by norm_num)
    have hw (z) : |v z - denseSeq C(A, ℝ) n z| < 0.05 := by
      rw [← Real.dist_eq]
      exact (ContinuousMap.dist_apply_le_dist z).trans_lt hw
    refine disjoint_left.1 (hNc n (S n) K L (fun z hz ↦ mem_iInter.1 (hK hz) (n + 1))
      (fun z hz ↦ mem_iInter.1 (hL hz) (n + 1)) hKp hLp x hxK y hyL ?_ ?_ (fun z hz ↦ ?_)
      fun z hz ↦ ?_) hcK hcL
    · have h1 : g₁ x = 1 := hg₁' rfl
      have h2 : g₂ x = 0 := hg₂ hxK
      have h3 := (abs_lt.1 (hw x)).1
      simp only [v, ContinuousMap.coe_mk, h1, h2] at h3
      linarith
    · have h1 : g₁ y = 0 := hg₁ hyL
      have h2 : g₂ y = 1 := hg₂' rfl
      have h3 := (abs_lt.1 (hw y)).2
      simp only [v, ContinuousMap.coe_mk, h1, h2] at h3
      norm_num at *
      linarith
    · have h1 := (hg₁I z).1
      have h2 : g₂ z = 0 := hg₂ hz
      have h3 := (abs_lt.1 (hw z)).1
      simp only [v, ContinuousMap.coe_mk, h2] at h3
      norm_num at *
      linarith
    · have h1 : g₁ z = 0 := hg₁ hz
      have h2 := (hg₂I z).1
      have h3 := (abs_lt.1 (hw z)).2
      simp only [v, ContinuousMap.coe_mk, h1] at h3
      norm_num at *
      linarith

end TopologyByExample.OpenProblems.Resolved.VanMillPol
