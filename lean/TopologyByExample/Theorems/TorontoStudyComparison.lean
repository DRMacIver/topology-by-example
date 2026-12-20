/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableToronto
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Three invariants distinguishing the Toronto models

Together with cardinality, the T₀ and T₁ axioms and the existence
of an isolated point distinguish all the countably infinite models,
and the non-T₁ models of any infinite cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoStudy

open scoped Ordinal

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [Infinite X]

/-- The three unordered models have different combinations of T₀, T₁
and existence of isolated points. -/
public theorem unordered_properties :
    (DiscreteTopology X → T1Space X ∧ HasIsolatedPoint X) ∧
    (HasCofiniteTopology X → T1Space X ∧ ¬ HasIsolatedPoint X) ∧
    (IndiscreteTopology X → ¬ T0Space X ∧ ¬ T1Space X ∧ ¬ HasIsolatedPoint X) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  refine ⟨fun _ ↦ ⟨inferInstance, x, isOpen_discrete _⟩, fun hc ↦
    ⟨HasCofiniteTopology.t1, ?_⟩, fun hd ↦ ?_⟩
  · rintro ⟨y, hy⟩
    have hf := (hc.out _).mp hy ⟨y, rfl⟩
    exact infinite_univ ((finite_singleton y).union hf |>.subset (by simp))
  · obtain ⟨y, hy⟩ := exists_ne x
    have ht : ¬ T0Space X := fun _ ↦ hy (Inseparable.all y x).eq
    refine ⟨ht, fun _ ↦ ht inferInstance, ?_⟩
    rintro ⟨z, hz⟩
    obtain ⟨w, hw⟩ := exists_ne z
    exact hw ((Inseparable.all w z).specializes.mem_open hz rfl)

omit [TopologicalSpace X] in
private theorem order_facts [LinearOrder X] [WellFoundedLT X] (h : (#X).ord = typeLT X) :
    (∀ x : X, ∃ y, x < y) ∧ ∃ x : X, ∀ y, x ≤ y := by
  constructor
  · intro x
    by_contra! hm
    have hu : Iic x = Set.univ := eq_univ_of_forall hm
    have hl := mk_Iic_lt x h (aleph0_le_mk X)
    rw [hu, mk_univ] at hl
    exact (lt_irrefl _) hl
  · obtain ⟨x, _, hx⟩ := wellFounded_lt.has_min (Set.univ : Set X) univ_nonempty
    exact ⟨x, fun y ↦ not_lt.mp (hx y trivial)⟩

/-- The upper topology of an infinite initial ordinal is T₀,
fails T₁ and has no isolated point. -/
public theorem upper_properties [LinearOrder X] [WellFoundedLT X] [Topology.IsUpperSet X]
    (h : (#X).ord = typeLT X) : T0Space X ∧ ¬ T1Space X ∧ ¬ HasIsolatedPoint X := by
  have hg := (order_facts h).1
  refine ⟨(t0Space_iff_inseparable X).mpr ?_, ?_, ?_⟩
  · intro x y hxy
    obtain ⟨ha, hb⟩ := inseparable_iff_specializes_and.mp hxy
    exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hb)
      (Topology.IsUpperSet.specializes_iff_le.mp ha)
  · intro ht
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨y, hy⟩ := hg x
    exact hy.ne' (Topology.IsUpperSet.specializes_iff_le.mpr hy.le).eq
  · rintro ⟨x, hx⟩
    obtain ⟨y, hy⟩ := hg x
    exact hy.ne' (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hx hy.le rfl)

/-- The lower topology of an infinite initial ordinal is T₀,
fails T₁ and has an isolated point. -/
public theorem lower_properties [LinearOrder X] [WellFoundedLT X] [Topology.IsLowerSet X]
    (h : (#X).ord = typeLT X) : T0Space X ∧ ¬ T1Space X ∧ HasIsolatedPoint X := by
  obtain ⟨hg, x, hx⟩ := order_facts h
  refine ⟨(t0Space_iff_inseparable X).mpr ?_, ?_, ?_⟩
  · intro a b hab
    obtain ⟨ha, hb⟩ := inseparable_iff_specializes_and.mp hab
    exact le_antisymm (Topology.IsLowerSet.specializes_iff_le.mp ha)
      (Topology.IsLowerSet.specializes_iff_le.mp hb)
  · intro ht
    obtain ⟨y, hy⟩ := hg x
    exact hy.ne (Topology.IsLowerSet.specializes_iff_le.mpr hy.le).eq
  · refine ⟨x, Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr ?_⟩
    rintro a b hab rfl
    exact le_antisymm hab (hx _)

omit [Infinite X] in
private theorem order_match [LinearOrder X] [LinearOrder Y]
    [Topology.IsUpperSet X] [Topology.IsUpperSet Y] (e : X ≃o Y) : Nonempty (X ≃ₜ Y) :=
  ⟨⟨e.toEquiv, continuous_def.mpr fun _ hu ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun {_ _} h hx ↦
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (e.monotone h) hx,
    continuous_def.mpr fun _ hu ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun {_ _} h hx ↦
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (e.symm.monotone h) hx⟩⟩

variable [Infinite Y] [TorontoSpace X] [TorontoSpace Y]

private theorem order_case [T0Space X] [T0Space Y] (hx : ¬ T1Space X) (hy : ¬ T1Space Y)
    (he : #X = #Y) (hi : HasIsolatedPoint X ↔ HasIsolatedPoint Y) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨_, _, ex, ox⟩ := TorontoOrder.classification hx
    (not_finite_iff_infinite.mpr inferInstance)
  obtain ⟨_, _, ey, oy⟩ := TorontoOrder.classification hy
    (not_finite_iff_infinite.mpr inferInstance)
  have et : typeLT X = typeLT Y := by rw [← ex, ← ey, he]
  obtain ⟨f⟩ := Ordinal.type_eq.mp et
  let e : X ≃o Y := OrderIso.ofRelIsoLT f
  rcases ox with ox | ox <;> rcases oy with oy | oy
  · exact order_match e
  · exact ((upper_properties ex).2.2 (hi.mpr (lower_properties ey).2.2)).elim
  · exact ((upper_properties ey).2.2 (hi.mp (lower_properties ex).2.2)).elim
  · exact order_match (X := Xᵒᵈ) (Y := Yᵒᵈ) e.dual

private theorem countable_t1 [T1Space X] [Countable X] :
    HasIsolatedPoint X ↔ DiscreteTopology X := by
  refine ⟨fun _ ↦ TorontoSpace.discrete_of_countable_isolated, fun h ↦ ?_⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact ⟨x, isOpen_discrete _⟩

/-- In the countable or non-T₁ case, three properties suffice to
identify the homeomorphism type at a fixed infinite cardinal. -/
public theorem homeomorphic_iff (he : #X = #Y) (hx : Countable X ∨ ¬ T1Space X) :
    Nonempty (X ≃ₜ Y) ↔ (T0Space X ↔ T0Space Y) ∧ (T1Space X ↔ T1Space Y) ∧
      (HasIsolatedPoint X ↔ HasIsolatedPoint Y) := by
  constructor
  · rintro ⟨e⟩
    exact ⟨Homeomorph.t0Space_iff e, Homeomorph.t1Space_iff e, Homeomorph.hasIsolatedPoint_iff e⟩
  rintro ⟨h₀, h₁, hi⟩
  obtain ⟨e⟩ := Cardinal.eq.mp he
  by_cases h : T0Space X
  · have : T0Space Y := h₀.mp h
    by_cases ht : T1Space X
    · have : T1Space Y := h₁.mp ht
      have : Countable X := hx.resolve_right (not_not.mpr ht)
      have : Countable Y := e.countable_iff.mp inferInstance
      have hd := countable_t1.symm.trans (hi.trans countable_t1)
      by_cases hdx : DiscreteTopology X
      · have := hd.mp hdx
        exact ⟨⟨e, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩
      have := TorontoSpace.cofinite_of_countable hdx
      have := TorontoSpace.cofinite_of_countable (mt hd.mpr hdx)
      exact ⟨HasCofiniteTopology.homeomorph e⟩
    exact order_case ht (mt h₁.mpr ht) he hi
  have := TorontoSpace.indiscrete_of_not_t0 h (not_finite_iff_infinite.mpr inferInstance)
  have := TorontoSpace.indiscrete_of_not_t0 (mt h₀.mpr h)
    (not_finite_iff_infinite.mpr inferInstance)
  exact ⟨⟨e, continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩⟩

end TorontoStudy
end TopologyByExample
