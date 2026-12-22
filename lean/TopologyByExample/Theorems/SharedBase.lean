/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SharedExtension

/-!
# Basic properties of the shared extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SharedExtension

variable {X : Type*}

instance [Countable X] : Countable (SharedExtension X) := by
  let f : SharedExtension X → (X ⊕ X) ⊕ ℕ
    | base x => .inl (.inl x)
    | leaf x => .inl (.inr x)
    | hub n => .inr n
  have hf : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f]
  exact hf.countable

variable [TopologicalSpace X]

instance [T0Space X] : T0Space (SharedExtension X) where
  t0 a b h := by
    cases a with
    | leaf x => exact ((h.mem_open_iff (open_leaf x)).mp rfl : b = leaf x).symm
    | hub n => exact ((h.mem_open_iff (open_hub n)).mp rfl : b = hub n).symm
    | base x =>
      cases b with
      | leaf y => exact (h.mem_open_iff (open_leaf y)).mpr rfl
      | hub n => exact (h.mem_open_iff (open_hub n)).mpr rfl
      | base y =>
        apply congrArg base
        apply inseparable_iff_eq.mp
        rw [inseparable_iff_specializes_and, specializes_iff_forall_open,
          specializes_iff_forall_open]
        exact ⟨fun _ ho hy ↦ (h.mem_open_iff (open_expand ho)).mpr hy,
          fun _ ho hx ↦ (h.mem_open_iff (open_expand ho)).mp hx⟩

instance : HasIsolatedPoint (SharedExtension X) := ⟨_, open_hub 0⟩

/-- Distinct hubs have disjoint open singletons. -/
theorem not_hyperconnected : ¬ PreirreducibleSpace (SharedExtension X) := by
  intro h
  obtain ⟨y, rfl, hy⟩ := nonempty_preirreducible_inter (open_hub (X := X) 0)
    (open_hub 1) (singleton_nonempty _) (singleton_nonempty _)
  simp at hy

private theorem isolated {a : SharedExtension X} {U : Set (SharedExtension X)}
    (ha : IsOpen {a}) (h : a ∈ closure U) : a ∈ U := by
  obtain ⟨_, rfl, hu⟩ := mem_closure_iff.mp h _ ha rfl
  exact hu

private theorem isolated_regular {a : SharedExtension X} (ha : IsOpen {a}) :
    IsRegularOpen {a} := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure ha)
  rintro (x | y | n) h
  · have ho := (show IsOpen (interior (closure {a})) from isOpen_interior).2 x h
    have h0 : hub 0 = a := isolated (open_hub 0) (interior_subset (ho.2 0))
    have h1 : hub 1 = a := isolated (open_hub 1) (interior_subset (ho.2 1))
    cases h0.trans h1.symm
  · exact isolated (open_leaf y) (interior_subset h)
  exact isolated (open_hub n) (interior_subset h)

private theorem expand_regular {S : Set X} (hs : IsOpen S) : IsRegularOpen (expand S) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_expand hs))
  rintro (x | y | n) h
  · have ho := (show IsOpen (interior (closure (expand S))) from isOpen_interior).2 x h
    exact isolated (a := leaf x) (U := expand S) (open_leaf x) (interior_subset ho.1)
  · exact isolated (open_leaf y) (interior_subset h)
  exact trivial

private theorem expand_subset {x : X} {U : Set (SharedExtension X)}
    (ho : IsOpen U) (hx : base x ∈ U) : expand (base ⁻¹' U) ⊆ U := by
  rintro (y | y | n) h
  · exact h
  · exact (ho.2 y h).1
  exact (ho.2 x hx).2 n

instance : SemiregularSpace (SharedExtension X) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (x | y | n) U hx hu
  · exact ⟨_, expand_regular hu.1, hx, expand_subset hu hx⟩
  · exact ⟨_, isolated_regular (open_leaf y), rfl, singleton_subset_iff.mpr hx⟩
  exact ⟨_, isolated_regular (open_hub n), rfl, singleton_subset_iff.mpr hx⟩

private theorem path_expand {S : Set X} {x : X} (hx : x ∈ S) : IsPathConnected (expand S) := by
  have join (n : ℕ) (y : X) (hy : y ∈ S) : JoinedIn (expand S) (hub n) (base y) :=
    (specializes_iff_forall_open.mpr (fun _ ho hb ↦ (ho.2 y hb).2 n)).joinedIn trivial hy
  refine ⟨hub 0, trivial, ?_⟩
  rintro (y | y | n) hy
  · exact join 0 y hy
  · refine (join 0 y hy).trans (JoinedIn.symm ?_)
    exact (specializes_iff_forall_open.mpr (fun _ ho hb ↦ (ho.2 y hb).1)).joinedIn hy hy
  exact (join 0 x hx).trans (join n x hx).symm

instance [Nonempty X] : PathPreconnectedSpace (SharedExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hu : expand (univ : Set X) = univ := eq_univ_of_forall fun z ↦ by cases z <;> trivial
  obtain ⟨a, _, h⟩ := path_expand (mem_univ x)
  exact ⟨fun y z ↦ (@h y (hu.symm ▸ mem_univ y)).joined.symm.trans
    (@h z (hu.symm ▸ mem_univ z)).joined⟩

instance : LocallyPathConnectedSpace (SharedExtension X) where
  path_connected_basis z := by
    refine ⟨fun S ↦ ⟨fun h ↦ ?_, ?_⟩⟩
    · obtain ⟨U, hs, ho, hz⟩ := mem_nhds_iff.mp h
      cases z with
      | base x =>
        exact ⟨_, ⟨(open_expand ho.1).mem_nhds hz, path_expand (x := x) hz⟩,
          (expand_subset ho hz).trans hs⟩
      | leaf y => exact ⟨_, ⟨(open_leaf y).mem_nhds rfl, isPathConnected_singleton _⟩,
          singleton_subset_iff.mpr (hs hz)⟩
      | hub n => exact ⟨_, ⟨(open_hub n).mem_nhds rfl, isPathConnected_singleton _⟩,
          singleton_subset_iff.mpr (hs hz)⟩
    rintro ⟨V, ⟨hv, _⟩, hs⟩
    exact Filter.mem_of_superset hv hs

end TopologyByExample.SharedExtension
