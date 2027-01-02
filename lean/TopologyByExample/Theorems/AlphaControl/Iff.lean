/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Disjoint
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# Exact positive coding criterion on arbitrary supports

Under α₄, existence of a cofinal Polish family of converging sets is
equivalent to a sequence of disjoint countable tests. The latter produces
α₁ and a family with clopen membership coding every converging set up to
inclusion, of any cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Control

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- A positive family with Polish parameter space and open membership,
cofinal for countable converging subsets of D. -/
def PolishPositive (x : X) (D : Set X) : Prop :=
  ∃ (P : Type) (_ : TopologicalSpace P) (_ : PolishSpace P) (B : P → Set X),
    (∀ z ∈ D, IsOpen {p | z ∈ B p}) ∧ (∀ p, Converges x (B p)) ∧
      ∀ A ⊆ D, A.Countable → Converges x A → ∃ p, A ⊆ B p

/-- With positive codes, α₄ yields disjoint countable tests. -/
theorem PolishPositive.disjointTests (hc : PolishPositive x D) (h : SelectsOn .four x D) :
    DisjointTests x D := by
  obtain ⟨P, t, hp, B, ho, hf, hcov⟩ := hc
  apply disjointTests_of_countable ho hf _ (h.countablyTested_of_four_positive ho hf hcov)
  intro A ha hA hl
  obtain ⟨p, hpa⟩ := hcov A ha hA hl
  exact ⟨p, mem_univ _, hpa⟩

/-- Disjoint countable tests suffice for the strongest selection property. -/
theorem DisjointTests.one (h : DisjointTests x D) : SelectsOn .one x D := by
  obtain ⟨E, -, -, he⟩ := h
  exact CountablyTested.selectsOn ⟨E, he⟩

private theorem four_of_one (h : SelectsOn .one x D) : SelectsOn .four x D := by
  intro s hs hd _
  obtain ⟨A, ha, hc, hi, ht, hcap⟩ := h s hs hd (by intro e; cases e)
  refine ⟨A, ha, hc, hi, ht, all_infinite fun n ↦ ?_⟩
  obtain ⟨z, hz, hn⟩ := ((hs n).2.1.sdiff (hcap n)).nonempty
  exact ⟨z, hz, by_contra fun he ↦ hn ⟨hz, he⟩⟩

/-- Specialising clopen positive codes to countable sets gives Polish
positive codes. -/
theorem ClopenPositive.polish (hc : ClopenPositive x D) : PolishPositive x D := by
  obtain ⟨B, ho, hf, hcov⟩ := hc
  exact ⟨Param, inferInstance, inferInstance, B, fun z hz ↦ (ho z hz).isOpen,
    fun p ↦ (hf p).2, fun A ha _ hl ↦ hcov A ha hl⟩

/-- Three equivalent descriptions of the selection and coding behaviour
at a point on an arbitrary support. -/
theorem positive_control_iff (x : X) (D : Set X) :
    ((SelectsOn .four x D ∧ PolishPositive x D) ↔ DisjointTests x D) ∧
    ((SelectsOn .one x D ∧ ClopenPositive x D) ↔ DisjointTests x D) :=
  ⟨⟨fun h ↦ h.2.disjointTests h.1, fun h ↦ ⟨four_of_one h.one, h.clopen.polish⟩⟩,
    ⟨fun h ↦ h.2.polish.disjointTests (four_of_one h.1), fun h ↦ ⟨h.one, h.clopen⟩⟩⟩

end TopologyByExample.Alpha.Control
