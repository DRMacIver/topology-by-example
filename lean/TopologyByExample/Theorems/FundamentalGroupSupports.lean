/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.Topology.Sequences
import Mathlib.Tactic.TypeStar

/-!
# Compact supports for finitely many relations

Given finitely many loop classes, collect representatives and the homotopies
witnessing their products inside a single compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FreeCharts

open scoped unitInterval

universe u

/-- A continuous image of a compact sequential space. -/
@[expose] def SequentialSupport {X : Type u} [TopologicalSpace X] (K : Set X) : Prop :=
  ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : SequentialSpace Y)
    (f : Y → X), Continuous f ∧ range f = K

/-- Representatives and homotopies on a finite disjoint union of squares. -/
theorem sequential_relations {X : Type u} [TopologicalSpace X] (x : X)
    (S : Finset (FundamentalGroup X x)) :
    ∃ (p : FundamentalGroup X x → Path x x) (K : Set X), IsCompact K ∧ SequentialSupport K ∧
      (∀ a, FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (p a)) = a) ∧
      (∀ a ∈ S, ∀ t, p a t ∈ K) ∧
      ∀ a ∈ S, ∀ b ∈ S, a * b ∈ S →
        ∃ H : Path.Homotopy (p (a * b)) ((p b).trans (p a)), ∀ z, H z ∈ K := by
  choose p hp using fun a : FundamentalGroup X x ↦
    Path.Homotopic.Quotient.mk_surjective a.toPath
  have rel (a b : FundamentalGroup X x) :
      (p (a * b)).Homotopic ((p b).trans (p a)) := by
    apply Path.Homotopic.Quotient.eq.mp
    rw [hp, Path.Homotopic.Quotient.mk_trans, hp, hp]
    rfl
  let H (a b : FundamentalGroup X x) := Classical.choice (rel a b)
  let A := S ⊕ (S × S)
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  have : Finite A := inferInstanceAs (Finite (S ⊕ (S × S)))
  let f : A × I × I → X := fun z ↦ Sum.elim
    (fun a : S ↦ p a.val z.2.1) (fun ab : S × S ↦ H ab.1.val ab.2.val z.2) z.1
  have hf : Continuous f := by
    apply continuous_prod_of_discrete_left.mpr
    rintro (a | ab)
    · exact (p a.val).continuous.comp continuous_fst
    · exact (H ab.1.val ab.2.val).continuous
  refine ⟨p, range f, isCompact_range hf, ⟨_, _, inferInstance, inferInstance, f, hf, rfl⟩,
    fun a ↦ congrArg FundamentalGroup.fromPath (hp a), ?_, ?_⟩
  · exact fun a ha t ↦ ⟨(Sum.inl ⟨a, ha⟩, t, 0), rfl⟩
  · exact fun a ha b hb _ ↦ ⟨H a b, fun z ↦
      ⟨(Sum.inr (⟨a, ha⟩, ⟨b, hb⟩), z), rfl⟩⟩

/-- A finite part of the multiplication table of the fundamental group can be
realised by loops and homotopies all supported in a single compact set. -/
theorem finite_relations {X : Type*} [TopologicalSpace X] (x : X)
    (S : Finset (FundamentalGroup X x)) :
    ∃ (p : FundamentalGroup X x → Path x x) (K : Set X), IsCompact K ∧
      (∀ a, FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (p a)) = a) ∧
      (∀ a ∈ S, ∀ t, p a t ∈ K) ∧
      ∀ a ∈ S, ∀ b ∈ S, a * b ∈ S →
        ∃ H : Path.Homotopy (p (a * b)) ((p b).trans (p a)), ∀ z, H z ∈ K := by
  obtain ⟨p, K, hc, -, hp, hm, hrel⟩ := sequential_relations x S
  exact ⟨p, K, hc, hp, hm, hrel⟩

end TopologyByExample.FreeCharts
