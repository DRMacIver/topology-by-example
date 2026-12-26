/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks

/-!
# Orders with closed initial segments in proper closed sets

All compact subsets have compact initial segments. A countable k-network
then bounds the cardinality of a compact T₁ subspace. On a proper closed
set even a countable network suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every proper closed set has closed strict initial segments in the given order. -/
def HasClosedInitialSegments {X α : Type*} [TopologicalSpace X] [Preorder α] (r : X → α) : Prop :=
  ∀ F : Set X, IsClosed F → F ≠ Set.univ → ∀ a, IsClosed (F ∩ r ⁻¹' Iio a)

namespace HasClosedInitialSegments

variable {X Y α : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder α]
  {r : X → α}

omit [TopologicalSpace X] in
/-- A countable family that distinguishes each point from all its predecessors
bounds the cardinality of the ordered set. -/
theorem countable_of_separates (hi : Function.Injective r) {K : Set X}
    {N : Set (Set X)} (hc : N.Countable)
    (h : ∀ x ∈ K, ∃ U ∈ N, x ∈ U ∧ ∀ y ∈ K, r y < r x → y ∉ U) : K.Countable := by
  choose U hU hx hs using fun x : K ↦ h x x.property
  let V : K → N := fun x ↦ ⟨U x, hU x⟩
  have := hc.to_subtype
  refine countable_coe_iff.mp (Function.Injective.countable (f := V) ?_)
  intro x y he
  have he' : U x = U y := congrArg Subtype.val he
  rcases lt_trichotomy (r x) (r y) with hlt | heq | hlt
  · exact (hs y x x.property hlt (he' ▸ hx x)).elim
  · exact Subtype.ext (hi heq)
  · exact (hs x y y.property hlt (he'.symm ▸ hx y)).elim

/-- Each proper closed set meets any continuous image of a space with
a countable network in only countably many points. -/
theorem countable_inter_range_of_network (hr : HasClosedInitialSegments r)
    (hi : Function.Injective r) {F : Set X} (hF : IsClosed F) (hn : F ≠ Set.univ)
    {p : Y → X} (hp : Continuous p) {N : Set (Set Y)} (hc : N.Countable)
    (hN : Cardinals.IsNetwork N) :
    (F ∩ range p).Countable := by
  refine countable_of_separates hi (hc.image (Set.image p)) ?_
  rintro _ ⟨hx, t, rfl⟩
  have ho := (hr F hF hn (r (p t))).isOpen_compl.preimage hp
  obtain ⟨U, hu, ht, hs⟩ := hN t _ ho (fun h ↦ (lt_irrefl _ h.2))
  refine ⟨_, mem_image_of_mem _ hu, mem_image_of_mem _ ht, ?_⟩
  rintro _ ⟨hy, -⟩ hlt ⟨z, hz, rfl⟩
  exact hs hz ⟨hy, hlt⟩

/-- In particular every proper closed set has countable intersection
with any second countable image. -/
theorem countable_inter_range [SecondCountableTopology Y] (hr : HasClosedInitialSegments r)
    (hi : Function.Injective r) {F : Set X} (hF : IsClosed F) (hn : F ≠ Set.univ)
    {p : Y → X} (hp : Continuous p) : (F ∩ range p).Countable := by
  obtain ⟨N, hc, -, hN⟩ := exists_countable_basis Y
  exact hr.countable_inter_range_of_network hi hF hn hp hc (IsKNetwork.of_basis hN).network

/-- Every initial segment of a compact subspace is compact. -/
theorem compact_initial (hr : HasClosedInitialSegments r) {K : Set X} (hK : IsCompact K)
    (a : α) : IsCompact (K ∩ r ⁻¹' Iio a) := by
  classical
  rcases (K ∩ r ⁻¹' Iio a).eq_empty_or_nonempty with h | ⟨x, hx⟩
  · rw [h]
    exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hs
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
  have hc := hK.inter_right (hr _ (ho i).isClosed_compl (compl_ne_univ.mpr ⟨x, hi⟩) a)
  obtain ⟨S, hS⟩ := hc.elim_finite_subcover U ho (fun _ h ↦ hs ⟨h.1, h.2.2⟩)
  refine ⟨insert i S, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hS ⟨hy.1, h, hy.2⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

/-- A compact T₁ subspace with a countable k-network is countable. -/
theorem countable_compact [T1Space X] (hr : HasClosedInitialSegments r)
    (hi : Function.Injective r) {K : Set X} (hK : IsCompact K) [CountableKNetwork K] :
    K.Countable := by
  obtain ⟨N, hc, hN⟩ := CountableKNetwork.out (X := K)
  apply countable_of_separates hi ((countable_ofPred_finite_subset hc).image
    fun S ↦ (Subtype.val '' ⋃₀ S : Set X)ᶜ)
  intro x hx
  let S : Set K := Subtype.val ⁻¹' (r ⁻¹' Iio (r x))
  have hS : IsCompact S := by
    rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_val, inter_comm]
    exact hr.compact_initial hK (r x)
  obtain ⟨T, hT, ht, hs, hm⟩ := hN S hS _ (isOpen_compl_singleton (x := (⟨x, hx⟩ : K)))
    (fun y hy he ↦ (lt_irrefl _ (show r x < r x by rwa [show y = ⟨x, hx⟩ from he] at hy)))
  refine ⟨_, mem_image_of_mem _ (show T ∈ {t | t.Finite ∧ t ⊆ N} from ⟨ht, hT⟩), ?_, ?_⟩
  · rintro ⟨y, hy, he⟩
    exact hm hy (Subtype.ext he)
  · exact fun y hy hlt h ↦ h ⟨⟨y, hy⟩, hs hlt, rfl⟩

end HasClosedInitialSegments

end TopologyByExample
