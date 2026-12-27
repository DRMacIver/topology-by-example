/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionClosureLimits
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Data.Set.Countable

/-!
# A separation obstruction from the singletons and doubletons

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

/-- An uncountable array of crossing convergent families, with their
limits forming a closed discrete set. -/
structure Edges (D X : Type) [TopologicalSpace X] where
  /-- The limit points, indexed by the vertices. -/
  v : D → X
  /-- Distinct vertices. -/
  inj : Injective v
  /-- All subsets of vertices are closed. -/
  closed : ∀ S, IsClosed (v '' S)
  /-- A point assigned to each pair. -/
  pair : D → D → X
  /-- The assignment is symmetric. -/
  symm : ∀ i j, pair i j = pair j i
  /-- In each row the points converge cofinitely to the vertex. -/
  near : ∀ i U, IsOpen U → v i ∈ U → {j | pair i j ∉ U}.Finite

namespace Edges

variable {D X : Type} [TopologicalSpace X] (E : Edges D X)

/-- An open set meeting infinitely many vertices has all but countably
many vertices in its closure. -/
theorem outside {U : Set X} (hu : IsOpen U) (hi : (E.v ⁻¹' U).Infinite) :
    {i | E.v i ∉ closure U}.Countable := by
  let f := hi.natEmbedding _
  have h (n : ℕ) := E.near (f n).val _ hu (f n).property
  refine (countable_iUnion fun n ↦ (h n).countable).mono ?_
  intro i he
  by_contra hn
  have hsub : range f ⊆ Subtype.val ⁻¹' {j | E.pair i j ∉ (closure U)ᶜ} := by
    rintro _ ⟨n, rfl⟩
    change E.pair i (f n).val ∉ (closure U)ᶜ
    rw [E.symm]
    exact fun h' ↦ hn (mem_iUnion.mpr ⟨n, fun ho ↦ h' (subset_closure ho)⟩)
  exact (infinite_range_of_injective f.injective)
    (((E.near i _ isClosed_closure.isOpen_compl he).preimage
      Subtype.val_injective.injOn).subset hsub)

/-- Restrict the closure criterion to uncountable sets of vertices. -/
def family : OrdinalFunction.ClosureFamily D X where
  p := E.v
  inj := E.inj
  closed := E.closed
  large _ ho hu := E.outside ho (fun h ↦ hu h.countable)

include E in
/-- Countably infinitely many vertices cannot be separated from all
remaining vertices when the latter are uncountable. -/
theorem not_pseudonormal [Uncountable D] : ¬PseudonormalSpace X := by
  intro h
  let f : ℕ ↪ D := Infinite.natEmbedding D
  have hd : Disjoint (E.v '' range f) (E.v '' (range f)ᶜ) := by
    rw [disjoint_left]
    rintro _ ⟨i, hi, rfl⟩ ⟨j, hj, hh⟩
    exact hj (E.inj hh ▸ hi)
  obtain ⟨U, V, hu, hv, hs, ht, hd'⟩ :=
    h.out ((countable_range f).image E.v) (E.closed _) (E.closed _) hd
  have hi : (E.v ⁻¹' U).Infinite :=
    (infinite_range_of_injective f.injective).mono fun _ hx ↦ hs (mem_image_of_mem _ hx)
  apply not_countable_univ (α := D)
  refine ((countable_range f).union (E.outside hu hi)).mono ?_
  intro i _
  by_cases he : i ∈ range f
  · exact .inl he
  refine .inr fun hh ↦ ?_
  obtain ⟨y, hyv, hyu⟩ := mem_closure_iff.mp hh _ hv (ht (mem_image_of_mem _ he))
  exact disjoint_left.mp hd' hyu hyv

end Edges

end TopologyByExample.FiniteLevels
