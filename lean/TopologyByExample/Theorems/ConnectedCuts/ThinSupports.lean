/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PathLimits

/-!
# Supports covered by finitely many path limits

The sum of finitely many rooted path limits and a finitely supported
function has two useful properties. Its support is covered up to a finite
error by finitely many path limits. On each path limit its values are
constant up to a finite error. We keep these two properties explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

/-- A function has the constant value `c` off finitely many points of the
support of `u`. -/
def ConstantAlong (u A : Full) (c : Scalar) : Prop :=
  {x ∈ support u | A x ≠ c}.Finite

/-- Two conditions on a finite union of paths, stable under sums. -/
structure Thin (P : Set Full) (A : Full) : Prop where
  /-- There is a finite cover up to a finite error. -/
  cover : ∃ D ⊆ P, D.Finite ∧ ∃ E : Set V, E.Finite ∧
    ∀ x ∈ support A, x ∉ E → ∃ u ∈ D, x ∈ support u
  /-- There is a limiting value on every individual support. -/
  along : ∀ u ∈ P, ∃ c, ConstantAlong u A c

variable {P : Set Full} {A B u : Full} {a b : Scalar}

theorem ConstantAlong.add (ha : ConstantAlong u A a) (hb : ConstantAlong u B b) :
    ConstantAlong u (A + B) (a + b) := by
  refine (Set.Finite.union ha hb).subset ?_
  rintro x ⟨hx, hn⟩
  by_cases he : A x = a
  · exact .inr ⟨hx, fun he' ↦ hn (congrArg₂ (· + ·) he he')⟩
  exact .inl ⟨hx, he⟩

theorem Thin.add (ha : Thin P A) (hb : Thin P B) : Thin P (A + B) := by
  constructor
  · obtain ⟨D, hd, hf, E, he, hm⟩ := ha.cover
    obtain ⟨D', hd', hf', E', he', hm'⟩ := hb.cover
    refine ⟨D ∪ D', union_subset hd hd', hf.union hf', E ∪ E', he.union he',
      fun x hx hn ↦ ?_⟩
    by_cases h : A x = 0
    · have hh : B x ≠ 0 := fun he ↦ hx (by simp [h, he])
      obtain ⟨u, hu, hv⟩ := hm' x hh (fun h ↦ hn (.inr h))
      exact ⟨u, .inr hu, hv⟩
    obtain ⟨u, hu, hv⟩ := hm x h (fun h ↦ hn (.inl h))
    exact ⟨u, .inl hu, hv⟩
  · intro u hu
    obtain ⟨a, ha⟩ := ha.along u hu
    obtain ⟨b, hb⟩ := hb.along u hu
    exact ⟨a + b, ha.add hb⟩

theorem Thin.packet (P : Set Full) (f : Packet) : Thin P f where
  cover := ⟨∅, empty_subset _, finite_empty, support f, f.hasFiniteSupport,
    fun _ h hn ↦ (hn h).elim⟩
  along _ _ := ⟨0, Set.Finite.subset f.hasFiniteSupport (fun _ h ↦ h.2)⟩

theorem Thin.zero (P : Set Full) : Thin P 0 := packet P 0

theorem Thin.of_mem (hp : ∀ u ∈ P, ∀ v ∈ P, u ≠ v → (support u ∩ support v).Finite)
    (h : A ∈ P) : Thin P A where
  cover := ⟨{A}, singleton_subset_iff.mpr h, finite_singleton _, ∅, finite_empty,
    fun _ hx _ ↦ ⟨A, rfl, hx⟩⟩
  along u hu := by
    by_cases he : u = A
    · subst u
      exact ⟨1, finite_empty.subset fun x hx ↦ hx.2 ((bit_cases _).resolve_left hx.1)⟩
    exact ⟨0, hp u hu A h he⟩

theorem Network.Potentials.thin {X I : Type*} {d : Network X I} [TopologicalSpace X]
    (p : d.Potentials) {R : Set X} (h : A ∈ p.traces R) : Thin (p.traces R) A :=
  Thin.of_mem (fun _ hu _ hv ↦ p.traces_almost_disjoint hu hv) h

end TopologyByExample.ConnectedCuts.Boolean
