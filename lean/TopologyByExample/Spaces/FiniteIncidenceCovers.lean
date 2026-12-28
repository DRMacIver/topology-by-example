/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteIncidenceIntersections
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# No countable selection from the cover by least neighbourhoods

A countable selection misses a vertex and the singleton face below it.
The vertex witnesses failure of the closure and density conditions. The
face witnesses failure of the star condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteIncidence
open Point Cardinal

/-- The full incidence space on a continuum of vertices. -/
abbrev RealSpace := Full ℝ

variable {X : Type*}

/-- The singleton face below a vertex. -/
def singletonFace (x : X) : Face (fun _ : Finset X ↦ True) :=
  ⟨{x}, Finset.singleton_nonempty _, trivial⟩

/-- The closed discrete set of all faces contains a copy of the vertex set. -/
theorem closedDiscreteContinuum :
    ∃ A : Set RealSpace, IsClosed A ∧ IsDiscrete A ∧ 𝔠 ≤ #A := by
  let A := range (face : Face (fun _ : Finset ℝ ↦ True) → RealSpace)
  refine ⟨A, closed_discrete_faces.1, closed_discrete_faces.2, ?_⟩
  rw [← mk_real]
  refine mk_le_of_injective (f := fun x : ℝ ↦
    (⟨face (singletonFace x), mem_range_self _⟩ : A)) ?_
  intro x y h
  have e := congrArg Subtype.val (face.inj (congrArg Subtype.val h))
  simpa [singletonFace] using e

/-- Use every least neighbourhood, including the singleton vertices. -/
def cover (X : Type*) : Set (Set (Full X)) := range Ici

/-- Principal upper sets are open. -/
theorem open_cover : ∀ U ∈ cover X, IsOpen U :=
  forall_mem_range.mpr fun _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    fun _ _ hab ha ↦ le_trans ha hab

/-- Every point lies in its own least neighbourhood. -/
theorem cover_univ : ⋃₀ cover X = Set.univ :=
  eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨Ici x, mem_range_self _, self_mem_Ici⟩

variable [Uncountable X] {V : Set (Set (Full X))}

/-- The selected union has countably many vertices. -/
theorem missed_vertex (hs : V ⊆ cover X) (hc : V.Countable) :
    ∃ x : X, vertex x ∉ ⋃₀ V := by
  have hu : (⋃₀ V).Countable := hc.sUnion fun U hu ↦ by
    obtain ⟨a, rfl⟩ := hs hu
    exact (finite_above a).countable
  by_contra! h
  have hv : (vertex ⁻¹' ⋃₀ V).Countable := hu.preimage fun _ _ e ↦ vertex.inj e
  exact Set.not_countable_univ (hv.mono fun x _ ↦ h x)

/-- The missed vertex is outside even the closure of the selected union. -/
theorem not_dense_union (hs : V ⊆ cover X) (hc : V.Countable) : ¬ Dense (⋃₀ V) := by
  obtain ⟨x, hx⟩ := missed_vertex hs hc
  exact fun h ↦ hx (vertex_mem h x)

/-- A countable selection cannot cover by closures. -/
theorem missed_closures (hs : V ⊆ cover X) (hc : V.Countable) :
    ∃ a, ∀ U ∈ V, a ∉ closure U := by
  obtain ⟨x, hx⟩ := missed_vertex hs hc
  refine ⟨vertex x, fun U hu h ↦ ?_⟩
  obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp h _ (open_vertex x) rfl
  exact hx (mem_sUnion.mpr ⟨U, hu, (mem_singleton_iff.mp ha) ▸ ha'⟩)

/-- The sole cover member containing the singleton face of a missed vertex
is disjoint from the selected union. -/
theorem missed_star (hs : V ⊆ cover X) (hc : V.Countable) :
    StarCover.star (⋃₀ V) (cover X) ≠ Set.univ := by
  obtain ⟨x, hx⟩ := missed_vertex hs hc
  intro he
  have hm : face (singletonFace x) ∈ StarCover.star (⋃₀ V) (cover X) := by
    rw [he]
    exact mem_univ _
  obtain ⟨a, ha, b, hb, hb'⟩ := StarCover.mem_star_range.mp hm
  rw [eq_of_le_face ha, above_face] at hb'
  have hbv : b ≤ vertex x := by
    rcases hb' with rfl | ⟨y, hy, rfl⟩
    · exact Or.inr (Finset.mem_singleton_self _)
    have : y = x := Finset.mem_singleton.mp hy
    rw [this]
  exact hx (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp
    (isOpen_sUnion fun U hu ↦ open_cover U (hs hu)) hbv hb)

/-- No countable subfamily has covering star. -/
theorem not_starLindelof : ¬ StarCover.StarLindelof (Full X) := by
  intro h
  obtain ⟨V, hs, hc, he⟩ := h (cover X) open_cover cover_univ
  exact missed_star hs hc he

/-- No countable subfamily covers by closures. -/
theorem not_almostLindelof : ¬ AlmostLindelofSpace (Full X) := by
  intro h
  obtain ⟨V, hs, hc, he⟩ := h (cover X) open_cover cover_univ
  obtain ⟨a, ha⟩ := missed_closures hs hc
  obtain ⟨U, hu, hm⟩ := he a
  exact ha _ hu hm

/-- No countable subfamily has dense union. -/
theorem not_weaklyLindelof : ¬ WeaklyLindelofSpace (Full X) := by
  intro h
  obtain ⟨V, hs, hc, hd⟩ := WeaklyLindelofSpace.out (cover X) open_cover cover_univ
  exact not_dense_union hs hc hd

end TopologyByExample.FiniteIncidence
