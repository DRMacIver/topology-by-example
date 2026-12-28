/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitSizes
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.CompactBounded
import Mathlib.Order.Interval.Set.Nat

/-!
# Incidence spaces on growing intervals of natural numbers

In one system each vertex meets a finite interval moving to the
right. In the other the intervals start at zero and one vertex
meets the entire line. In both spaces the finite neighbourhoods
of vertices have unbounded sizes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.GrowingIntervals

/-- Vertices and isolated points of the incidence space. -/
inductive Space (hub : Bool)
  /-- Vertex number i. -/
  | vertex (i : ℕ)
  /-- Isolated point number j. -/
  | pt (j : ℕ)
deriving Countable

open Space

variable {v : Bool}

/-- The interval at a vertex. In the second system the zeroth vertex sees all points. -/
def incident (v : Bool) (i : ℕ) : Set ℕ :=
  if v then if i = 0 then univ else Icc 0 (i+1) else Icc i (2*i+1)

theorem self_mem (v : Bool) (i : ℕ) : i ∈ incident v i := by
  cases v with
  | false => simp [incident]; omega
  | true => cases i <;> simp [incident]

instance (v : Bool) : Nonempty (Space v) := ⟨pt 0⟩

instance (v : Bool) : Nontrivial (Space v) := ⟨pt 0, vertex 0, by simp⟩

instance (v : Bool) : TopologicalSpace (Space v) where
  IsOpen U := ∀ i, vertex i ∈ U → ∀ j ∈ incident v i, pt j ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hu hw i hi j hj := ⟨hu i hi.1 j hj, hw i hi.2 j hj⟩
  isOpen_sUnion _ h i hi j hj := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hi
    exact mem_sUnion.mpr ⟨_, hu, h _ hu _ hx _ hj⟩

/-- The smallest open neighbourhood of vertex i. -/
def star (v : Bool) (i : ℕ) : Set (Space v) :=
  insert (vertex i) (pt '' incident v i)

theorem vertex_mem {i j : ℕ} : vertex j ∈ star v i ↔ j = i := by simp [star]

theorem pt_mem {i j : ℕ} : pt j ∈ star v i ↔ j ∈ incident v i := by simp [star]

theorem open_star (v : Bool) (i : ℕ) : IsOpen (star v i) := by
  intro j hj k hk
  exact pt_mem.mpr (vertex_mem.mp hj ▸ hk)

theorem open_pt (j : ℕ) : IsOpen ({pt j} : Set (Space v)) := fun _ h ↦ by simp at h

theorem minimal {i : ℕ} {U : Set (Space v)} (ho : IsOpen U) (hi : vertex i ∈ U) :
    star v i ⊆ U := insert_subset hi (image_subset_iff.mpr fun _ h ↦ ho _ hi _ h)

theorem submaximal (v : Bool) : SubmaximalSpace (Space v) := by
  intro D hd _ _ j _
  obtain ⟨_, he, hx⟩ := hd.inter_open_nonempty _ (open_pt j) (singleton_nonempty _)
  exact (mem_singleton_iff.mp he) ▸ hx

theorem not_finite_orbits (v : Bool) : ¬ FinitelyManyOrbitsSpace (Space v) := by
  have hs (n : ℕ) : (star v (n+1)).ncard = n+4 := by
    have hf : (incident v (n+1)).Finite := by
      cases v <;> simp [incident]
    rw [star, ncard_insert_of_notMem (by simp) (hf.image _),
      ncard_image_of_injective _ (show Function.Injective (pt (hub := v)) from
        fun _ _ h ↦ Space.pt.inj h)]
    cases v <;> simp [incident]
    omega
  refine NeighbourhoodSize.infinite_orbits (κ := fun n ↦ #(star v (n+1)))
    (p := fun n ↦ vertex (n+1)) ?_ ?_
  · intro i j hij
    have h : Nat.card (star v (i+1)) = Nat.card (star v (j+1)) :=
      congrArg Cardinal.toNat hij
    rw [Nat.card_coe_set_eq, Nat.card_coe_set_eq, hs, hs] at h
    omega
  exact fun n ↦ ⟨⟨_, open_star _ _, vertex_mem.mpr rfl, le_rfl⟩,
    fun _ ho hx ↦ mk_le_mk_of_subset (minimal ho hx)⟩

private def base : Space false → Set (Space false)
  | vertex i => star false i
  | pt j => {pt j}

private theorem open_base : ∀ x, IsOpen (base x)
  | vertex i => open_star _ i
  | pt j => open_pt j

private theorem mem_base : ∀ x, x ∈ base x
  | vertex _ => vertex_mem.mpr rfl
  | pt _ => mem_singleton _

theorem locallyFiniteBase : HasLocallyFiniteBase (Space false) := by
  have : LocallyFiniteSpace (Space false) := by
    constructor
    rintro (i | j)
    · refine ⟨_, (open_star false i).mem_nhds (vertex_mem.mpr rfl), ?_⟩
      exact ((finite_Icc i (2*i+1)).image pt).insert _
    exact ⟨_, (open_pt j).mem_nhds rfl, finite_singleton _⟩
  apply HasPointFiniteBase.locallyFiniteBase
  refine ⟨range base, isTopologicalBasis_of_isOpen_of_nhds (forall_mem_range.mpr open_base) ?_, ?_⟩
  · intro x U hx hu
    refine ⟨base x, mem_range_self x, mem_base x, ?_⟩
    cases x with
    | vertex => exact minimal hu hx
    | pt => exact singleton_subset_iff.mpr hx
  intro x
  suffices {y | x ∈ base y}.Finite by
    refine (this.image base).subset ?_
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    exact ⟨y, hy, rfl⟩
  cases x with
  | vertex i =>
    refine (finite_singleton (vertex i)).subset ?_
    rintro (k | k) hk
    · exact congrArg vertex (vertex_mem.mp hk).symm
    contradiction
  | pt j =>
    refine (((finite_Iic j).image vertex).insert (pt j)).subset ?_
    rintro (k | k) hk
    · exact .inr ⟨k, (pt_mem.mp hk).1, rfl⟩
    exact .inl (mem_singleton_iff.mp hk).symm

theorem connected : PreconnectedSpace (Space false) := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have eq (i j : ℕ) (hj : j ∈ incident false i) : vertex i ∈ U ↔ pt j ∈ U :=
    ⟨fun h ↦ hu.2 i h j hj, fun h ↦ by_contra fun hn ↦ hu.1.isOpen_compl i hn j hj h⟩
  have hv (i : ℕ) : vertex i ∈ U ↔ vertex 0 ∈ U := by
    induction i with
    | zero => rfl
    | succ i ih =>
      exact (eq _ _ (self_mem _ _)).trans
        ((eq i (i+1) (by simp [incident]; omega)).symm.trans ih)
  have he : ∀ z, z ∈ U ↔ vertex 0 ∈ U
    | vertex i => hv i
    | pt j => (eq _ _ (self_mem _ _)).symm.trans (hv j)
  by_cases hx : vertex 0 ∈ U
  · exact .inr (eq_univ_of_forall fun x ↦ (he x).mpr hx)
  exact .inl (eq_empty_of_forall_notMem fun x h ↦ hx ((he x).mp h))

private theorem hits {U : Set (Space true)} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ i, pt i ∈ U := by
  obtain ⟨(i | i), hi⟩ := hn
  · exact ⟨i, hu i hi i (self_mem _ _)⟩
  exact ⟨i, hi⟩

theorem superconnected : SuperconnectedSpace (Space true) := by
  constructor
  intro S _ _ hs
  refine ⟨vertex 0, fun U hu ↦ mem_closure_iff.mpr fun V hv hx ↦ ?_⟩
  obtain ⟨j, hj⟩ := hits (hs _ hu).1 (hs _ hu).2
  exact ⟨_, hv _ hx j (by simp [incident]), hj⟩

theorem compactBounded : CompactBoundedSpace (Space true) := by
  refine CompactBoundedSpace.of_compact_dense (K := star true 0) ?_ ?_
  · refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (vertex_mem.mpr rfl))
    exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr ⟨i, by simp, minimal (ho i) hi h⟩⟩
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨j, hj⟩ := hits hu hn
  exact ⟨pt j, hj, pt_mem.mpr (by simp [incident])⟩

theorem stronglyStarCompact : StarCover.StronglyStarCompact (Space true) := by
  intro S ho hc
  have hv (i : ℕ) : ∃ U ∈ S, vertex i ∈ U ∧ pt 0 ∈ U := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm.subset (mem_univ (vertex i)))
    exact ⟨U, hu, hx, ho _ hu i hx 0 (by cases i <;> simp [incident])⟩
  refine ⟨{pt 0}, finite_singleton _, eq_univ_of_forall fun z ↦ StarCover.mem_star.mpr ?_⟩
  cases z with
  | vertex i =>
    obtain ⟨U, hu, hx, hm⟩ := hv i
    exact ⟨U, hu, hx, _, rfl, hm⟩
  | pt j =>
    obtain ⟨U, hu, hx, hm⟩ := hv 0
    exact ⟨U, hu, ho _ hu _ hx j (by simp [incident]), _, rfl, hm⟩

end TopologyByExample.GrowingIntervals
