/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTransfers
import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Compact neighbourhoods in the topology of pointwise convergence

Finite interpolation makes the projection of a basic neighbourhood onto any
unused coordinate surjective. In particular, for noncompact path connected
targets, one compact neighbourhood already forces the domain to be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- On a finite T₁ domain all maps are continuous and a locally compact target
gives a locally compact function space. -/
theorem locallyCompact_of_finite (hx : Finite X) (ht : T1Space X) (hy : LocallyCompactSpace Y) :
    LocallyCompactSpace (PointwiseFunctionSpace X Y) :=
  discreteHomeomorph.isOpenEmbedding.locallyCompactSpace

/-- Evaluation at a suitable coordinate takes any neighbourhood onto the
entire target. -/
theorem exists_surjective_eval [Infinite X] [CompletelyRegularSpace X] [T1Space X]
    [PathPreconnectedSpace Y] {f : PointwiseFunctionSpace X Y}
    {U : Set (PointwiseFunctionSpace X Y)} (hu : U ∈ 𝓝 f) :
    ∃ x : X, (fun g : PointwiseFunctionSpace X Y ↦ g.toFun x) '' U = univ := by
  obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds hu
  obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset s
  have hsub : (s : Set X) ⊆ {x}ᶜ := fun y hy h ↦ hx ((show y = x from h) ▸ hy)
  refine ⟨x, eq_univ_of_forall fun b ↦ ?_⟩
  have : PathConnectedSpace Y := ⟨⟨b⟩, PathPreconnectedSpace.joined⟩
  obtain ⟨g, hg, hb⟩ := exists_interpolant_on s.finite_toSet f.toFun b
    isClosed_singleton.isOpen_compl hsub
  exact ⟨g, hs g (fun y hy ↦ by rw [hg y hy]; exact mem_of_mem_nhds (hv y)),
    hb x (not_not.mpr rfl)⟩

/-- Infinite Tychonoff domains and noncompact path connected targets give
nowhere locally compact function spaces. -/
theorem finite_or_compact_or_nowhereLocallyCompact (hx : CompletelyRegularSpace X)
    (ht : T1Space X) (hy : PathPreconnectedSpace Y) :
    Finite X ∨ CompactSpace Y ∨ NowhereLocallyCompactSpace (PointwiseFunctionSpace X Y) := by
  refine or_iff_not_imp_left.mpr fun hi ↦ or_iff_not_imp_left.mpr fun hn ↦ ?_
  have : Infinite X := not_finite_iff_infinite.mp hi
  constructor
  intro K hK
  apply eq_empty_iff_forall_notMem.mpr
  intro f hf
  obtain ⟨x, he⟩ := exists_surjective_eval (mem_interior_iff_mem_nhds.mp hf)
  exact hn ⟨he ▸ hK.image (continuous_eval x)⟩

/-- Even weak local compactness forces the domain to be finite when the
path connected target is noncompact. -/
theorem finite_or_compact_of_weaklyLocallyCompact (hx : CompletelyRegularSpace X)
    (ht : T1Space X) (hy : PathPreconnectedSpace Y)
    (hc : WeaklyLocallyCompactSpace (PointwiseFunctionSpace X Y)) :
    Finite X ∨ CompactSpace Y := by
  rcases finite_or_compact_or_nowhereLocallyCompact hx ht hy with h | h | h
  · exact .inl h
  · exact .inr h
  cases isEmpty_or_nonempty Y with
  | inl he => exact .inr inferInstance
  | inr he =>
    let f : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X he.some⟩
    obtain ⟨K, hK, hmem⟩ := exists_compact_mem_nhds f
    exact False.elim ((h.out K hK).le (mem_interior_iff_mem_nhds.mpr hmem))

/-- For a Tychonoff domain, its real pointwise function space is locally
compact exactly when the domain is finite. -/
theorem locallyCompact_real_iff [CompletelyRegularSpace X] [T1Space X] :
    LocallyCompactSpace (PointwiseFunctionSpace X ℝ) ↔ Finite X :=
  ⟨fun _ ↦ (finite_or_compact_of_weaklyLocallyCompact (X := X) (Y := ℝ)
      inferInstance inferInstance inferInstance inferInstance).resolve_right
        (not_compactSpace_iff.mpr inferInstance),
    fun h ↦ locallyCompact_of_finite h inferInstance inferInstance⟩

end TopologyByExample.PointwiseFunctionSpace
