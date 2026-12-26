/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MeasuredTrees.Poset
public import TopologyByExample.Forcing.MeasuredTrees.Section

/-!
# Restrictions and sections in models

The masses which are arithmetical in a family of sets of natural numbers are closed under
restriction to arithmetical closed sets. The masses of the sections of an arithmetical relation, and
the set of the sequences with large sections, are arithmetical.

* `ArR.sec`, `ArR.mass₂`, `ar_large`: sections of arithmetical relations.
* `restrict_mem`: closure under restriction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.MeasuredTrees

open Forcing.PartitionTight

variable {𝒩 : Set (Set ℕ)} {m l : List Bool → ℝ} {C : Set (List Bool)} {u s : List Bool}
  {W : List Bool → List Bool → Prop} {ε : ℝ} (h𝒩 : ArithClosed 𝒩)

include h𝒩

private theorem ArR.nought {α : Type*} [Primcodable α] : ArR 𝒩 fun _ : α ↦ (0 : ℝ) :=
  ((ArR.rat h𝒩).comp h𝒩 (f := fun _ : α ↦ ((0 : ℕ), (0 : ℕ))) (.const _)).congr
    fun _ ↦ by simp [MeasuredTrees.rat]

/-- The masses of the sections of an arithmetical relation. -/
theorem ArR.sec (hW : Ar 𝒩 fun p : List Bool × List Bool ↦ W p.1 p.2) (hl : ArR 𝒩 l) :
    ArR 𝒩 fun p : List Bool × List Bool × ℕ ↦ sec W l p.1 p.2.1 p.2.2 := by
  classical
  refine (ArR.sumAt h𝒩 (f := fun t v ↦ if W t v then l v else 0) ?_).congr fun p ↦ ?_
  · exact ArR.ite h𝒩 (R := fun p : List Bool × List Bool ↦ W p.1 p.2) hW (hl.comp h𝒩 .snd)
      (ArR.nought h𝒩)
  · unfold MeasuredTrees.sec
    exact sumAt_congr fun v _ _ ↦ by congr

/-- The product mass over the levels. -/
theorem ArR.mass₂ (hW : Ar 𝒩 fun p : List Bool × List Bool ↦ W p.1 p.2) (hm : ArR 𝒩 m)
    (hl : ArR 𝒩 l) : ArR 𝒩 fun k : ℕ ↦ mass₂ W m l [] [] k := by
  have h1 : ArR 𝒩 fun p : ℕ × List Bool ↦ m p.2 * MeasuredTrees.sec W l p.2 [] p.1 :=
    ArR.mul h𝒩 (hm.comp h𝒩 .snd) ((ArR.sec h𝒩 hW hl).comp h𝒩
      (f := fun p : ℕ × List Bool ↦ (p.2, [], p.1)) (by arith h𝒩))
  exact (ArR.sumAt h𝒩 (f := fun k t ↦ m t * MeasuredTrees.sec W l t [] k) h1).comp h𝒩
    (f := fun k : ℕ ↦ (k, [], k)) (by arith h𝒩)

/-- The set of the sequences with large sections. -/
theorem ar_large (hW : Ar 𝒩 fun p : List Bool × List Bool ↦ W p.1 p.2) (hl : ArR 𝒩 l)
    {q : ℕ × ℕ} (hε : 1 - ε = rat q) : Ar 𝒩 fun t ↦ t ∈ large W l u s ε := by
  have h1 : ArR 𝒩 fun _ : List Bool × ℕ ↦ rat q * l s :=
    ArR.mul h𝒩 ((ArR.rat h𝒩).comp h𝒩 (f := fun _ : List Bool × ℕ ↦ q) (.const q))
      (hl.comp h𝒩 (f := fun _ : List Bool × ℕ ↦ s) (.const s))
  have h2 : Ar 𝒩 fun p : List Bool × ℕ ↦ rat q * l s ≤ sec W l p.1 s p.2 :=
    ArR.le h𝒩 h1 ((ArR.sec h𝒩 hW hl).comp h𝒩
      (f := fun p : List Bool × ℕ ↦ (p.1, s, p.2)) (by arith h𝒩))
  refine Ar.of_iff (R := fun t ↦ u <+: t → ∀ k, t.length = s.length + k →
    rat q * l s ≤ sec W l t s k) (by arith h𝒩 [h2]) fun t ↦ ?_
  rw [← hε]
  exact Iff.rfl

theorem ArR.restrict (hm : ArR 𝒩 m) (hC : Ar 𝒩 fun t ↦ t ∈ C) : ArR 𝒩 (restrict m C) := by
  classical
  have h1 : ArR 𝒩 (C.indicator m) := (ArR.ite h𝒩 hC hm (ArR.nought h𝒩)).congr fun t ↦ by
    rw [Set.indicator_apply]
  have h2 : ArR 𝒩 fun p : List Bool × ℕ ↦ MeasuredTrees.sumAt (C.indicator m) p.1 p.2 :=
    (ArR.sumAt h𝒩 (f := fun _ : Unit ↦ C.indicator m) (h1.comp h𝒩 .snd)).comp h𝒩
      (f := fun p : List Bool × ℕ ↦ ((), p.1, p.2)) (by arith h𝒩)
  exact ArR.iInf h𝒩 h2

/-- **The masses of a model are closed under restriction** to the closed sets of the model. -/
theorem restrict_mem (hm : m ∈ masses 𝒩) (hC : Closed C) (hCA : Ar 𝒩 fun t ↦ t ∈ C) :
    restrict m C ∈ masses 𝒩 := ⟨hm.1.restrict hC, hm.2.restrict h𝒩 hCA⟩

end TopologyByExample.MeasuredTrees
