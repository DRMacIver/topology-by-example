/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteSupportExtension

/-!
# Separation and size of finite support extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X]

/-- Two distinct singleton supports give separated vertices with a common
generisation, the vertex of empty support. -/
theorem not_completelyNormal [Nontrivial X] :
    ¬ CompletelyNormalSpace (FiniteSupportExtension X) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have sep (x y : X) (hne : x ≠ y) :
      vertex {y} ∉ closure ({vertex {x}} : Set (FiniteSupportExtension X)) := by
    intro hy
    have hx := (specializes_iff_mem_closure.mpr hy).mem_open (isOpen_chart {y})
      (vertex_mem_chart.mpr (Finset.Subset.refl _))
    exact hne (by simpa using vertex_mem_chart.mp hx)
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := separatedNhds_iff_disjoint.2
    (completely_normal (disjoint_singleton_right.mpr (sep a b hab))
      (disjoint_singleton_left.mpr (sep b a hab.symm)))
  exact Set.disjoint_left.mp hd
    ((isOpen_iff.mp hu).2 _ (ha rfl) (vertex ∅) (Finset.empty_subset _))
    ((isOpen_iff.mp hv).2 _ (hb rfl) (vertex ∅) (Finset.empty_subset _))

/-- Over a discrete space, the isolated base points and the vertex charts
distinguish any two points. -/
theorem t0_of_discrete [DiscreteTopology X] : T0Space (FiniteSupportExtension X) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro (x | A) (y | B) h
  · exact ((h.mem_open_iff (isOpen_base_singleton x)).mp rfl : base y = base x).symm
  · cases (show vertex B = base x from (h.mem_open_iff (isOpen_base_singleton x)).mp rfl)
  · cases (show vertex A = base y from (h.mem_open_iff (isOpen_base_singleton y)).mpr rfl)
  · exact congrArg vertex (Finset.Subset.antisymm
      ((h.mem_open_iff (isOpen_chart B)).mpr (vertex_mem_chart.mpr (Finset.Subset.refl _)))
      ((h.mem_open_iff (isOpen_chart A)).mp (vertex_mem_chart.mpr (Finset.Subset.refl _))))

omit [TopologicalSpace X] in
/-- The finite support extension preserves countability. -/
theorem countable_of_countable [Countable X] : Countable (FiniteSupportExtension X) :=
  inferInstance

omit [TopologicalSpace X] in
/-- The original points witness infinitude. -/
theorem infinite_of_infinite (h : ¬ Finite X) : ¬ Finite (FiniteSupportExtension X) :=
  fun _ ↦ h (Finite.of_injective base (fun _ _ ↦ base.inj))

end TopologyByExample.FiniteSupportExtension
