/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Function
public import Mathlib.Topology.Bornology.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Bounded forward orbits

A fixed closed bounded set containing every bounded orbit gives a closed description of
the locus of bounded orbits. The criterion also works for a moving initial point in a
family of maps. Only the finite iterates need to depend continuously on the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Bornology

namespace TopologyByExample

variable {X Y : Type*} [Bornology X] [Bornology Y]

/-- The points with bounded forward orbit under a self-map. -/
def boundedOrbitSet (f : X → X) : Set X :=
  {x | IsBounded (range fun n : ℕ ↦ f^[n] x)}

variable {f : X → X} {x : X} {s : Set X}

omit [Bornology X] in
/-- The full orbit consists of the starting point and the orbit from the first iterate. -/
theorem range_iterate_eq_insert (f : X → X) (x : X) :
    (range fun n : ℕ ↦ f^[n] x) = insert x (range fun n : ℕ ↦ f^[n] (f x)) := by
  ext y
  constructor
  · rintro ⟨_ | n, rfl⟩
    · exact mem_insert _ _
    · exact Or.inr ⟨n, rfl⟩
  · rintro (rfl | ⟨n, rfl⟩)
    · exact ⟨0, rfl⟩
    · exact ⟨n + 1, rfl⟩

/-- Complete invariance of the bounded orbit locus. -/
theorem map_mem_boundedOrbitSet_iff : f x ∈ boundedOrbitSet f ↔ x ∈ boundedOrbitSet f := by
  simp only [boundedOrbitSet, mem_ofPred_eq]
  rw [range_iterate_eq_insert f x, isBounded_insert]

/-- Removing any finite prefix preserves boundedness. -/
theorem iterate_mem_boundedOrbitSet_iff (n : ℕ) :
    f^[n] x ∈ boundedOrbitSet f ↔ x ∈ boundedOrbitSet f := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', map_mem_boundedOrbitSet_iff, ih]

/-- A bounded forward invariant set consists of points with bounded orbits. -/
theorem subset_boundedOrbitSet (hs : IsBounded s) (hf : MapsTo f s s) :
    s ⊆ boundedOrbitSet f := by
  intro x hx
  apply hs.subset
  rintro _ ⟨n, rfl⟩
  exact hf.iterate n hx

/-- A semiconjugacy carrying bounded sets to bounded sets preserves bounded orbits. -/
theorem mapsTo_boundedOrbitSet {g : Y → Y} {u : X → Y} (h : Semiconj u f g)
    (hu : ∀ s : Set X, IsBounded s → IsBounded (u '' s)) :
    MapsTo u (boundedOrbitSet f) (boundedOrbitSet g) := by
  intro x hx
  apply (hu _ hx).subset
  rintro _ ⟨n, rfl⟩
  exact ⟨_, ⟨n, rfl⟩, h.iterate_right n x⟩

/-- An a priori bound on the locus turns boundedness into a test on finite iterates. -/
theorem mem_boundedOrbitSet_iff_forall (hs : IsBounded s) (h : boundedOrbitSet f ⊆ s) :
    x ∈ boundedOrbitSet f ↔ ∀ n : ℕ, f^[n] x ∈ s := by
  refine ⟨fun hx n ↦ h ((iterate_mem_boundedOrbitSet_iff n).2 hx), fun hx ↦ ?_⟩
  apply hs.subset
  rintro _ ⟨n, rfl⟩
  exact hx n

/-- For a family of self-maps and initial points, a common closed bounded test set makes
the locus of parameters with bounded orbit closed. -/
theorem isClosed_setOf_mem_boundedOrbitSet [TopologicalSpace X] {P : Type*}
    [TopologicalSpace P] {F : P → X → X} {a : P → X}
    (hc : ∀ n : ℕ, Continuous fun p ↦ (F p)^[n] (a p)) (hs : IsClosed s)
    (hb : IsBounded s) (h : ∀ p, a p ∈ boundedOrbitSet (F p) → ∀ n : ℕ, (F p)^[n] (a p) ∈ s) :
    IsClosed {p | a p ∈ boundedOrbitSet (F p)} := by
  have heq : {p | a p ∈ boundedOrbitSet (F p)} =
      ⋂ n : ℕ, (fun p ↦ (F p)^[n] (a p)) ⁻¹' s := by
    ext p
    simp only [mem_ofPred_eq, mem_iInter, mem_preimage]
    refine ⟨h p, fun hp ↦ ?_⟩
    apply hb.subset
    rintro _ ⟨n, rfl⟩
    exact hp n
  rw [heq]
  exact isClosed_iInter fun n ↦ hs.preimage (hc n)

/-- For a continuous map, a compact bounded trap containing the locus makes it compact. -/
theorem isCompact_boundedOrbitSet [TopologicalSpace X] [T2Space X] (hf : Continuous f)
    (hs : IsCompact s) (hb : IsBounded s) (h : boundedOrbitSet f ⊆ s) :
    IsCompact (boundedOrbitSet f) := by
  apply hs.of_isClosed_subset _ h
  exact isClosed_setOf_mem_boundedOrbitSet (F := fun _ ↦ f) (a := id) (fun n ↦ hf.iterate n)
    hs.isClosed hb fun _ hx ↦ (mem_boundedOrbitSet_iff_forall hb h).1 hx

end TopologyByExample
