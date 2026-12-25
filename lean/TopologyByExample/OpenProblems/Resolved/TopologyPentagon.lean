/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Bounds.OrderIso
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Pentagons in posets of group topologies

The poset of all Hausdorff group topologies on an abelian group has no pentagon: there are no
elements `a < b` and `c` such that `{a, c}` and `{b, c}` have the same supremum and the same
infimum. This is the modular law for group topologies on abelian groups. We also show how a family
of subgroups gives a group topology.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.TopologyPentagon

/-- The poset has elements `a < b` and `c` such that the pairs `{a, c}` and `{b, c}` have the same
supremum and the same infimum. -/
def Pentagon (P : Type*) [PartialOrder P] : Prop :=
  ∃ a b c s i : P, a < b ∧ IsLUB {a, c} s ∧ IsLUB {b, c} s ∧ IsGLB {a, c} i ∧ IsGLB {b, c} i

theorem Pentagon.map {P Q : Type*} [PartialOrder P] [PartialOrder Q] (e : P ≃o Q)
    (h : Pentagon P) : Pentagon Q := by
  obtain ⟨a, b, c, s, i, hab, h1, h2, h3, h4⟩ := h
  refine ⟨e a, e b, e c, e s, e i, e.lt_iff_lt.2 hab, ?_, ?_, ?_, ?_⟩ <;>
    rw [← image_pair]
  exacts [e.isLUB_image'.2 h1, e.isLUB_image'.2 h2, e.isGLB_image'.2 h3, e.isGLB_image'.2 h4]

/-- The poset of the Hausdorff group topologies. -/
abbrev HausdorffGroupTopology (G : Type*) [Group G] : Type _ :=
  {t : TopologicalSpace G // @IsTopologicalGroup G t _ ∧ @T2Space G t}

section Compare

variable {G : Type*} [Group G]

theorem nhds_one_le {t t' : TopologicalSpace G} (h : t ≤ t') {U : Set G} (hU : U ∈ @nhds G t' 1) :
    U ∈ @nhds G t 1 := (le_iff_nhds _ _).1 h 1 hU

theorem le_of_nhds_one {t t' : TopologicalSpace G} (ht : @IsTopologicalGroup G t _)
    (ht' : @IsTopologicalGroup G t' _) (h : ∀ U ∈ @nhds G t' 1, U ∈ @nhds G t 1) : t ≤ t' := by
  refine (le_iff_nhds _ _).2 fun x ↦ ?_
  rw [← @map_mul_left_nhds_one G t _ _ x, ← @map_mul_left_nhds_one G t' _ _ x]
  exact map_mono h

theorem exists_sq {t : TopologicalSpace G} (ht : @IsTopologicalGroup G t _) {U : Set G}
    (hU : U ∈ @nhds G t 1) : ∃ V ∈ @nhds G t 1, V⁻¹ = V ∧ V * V ⊆ U := by
  obtain ⟨V, hV, -, h1, h2⟩ := exists_closed_nhds_one_inv_eq_mul_subset hU
  exact ⟨V, hV, h1, h2⟩

/-- A family of subgroups that is directed downwards and invariant under conjugation is a base of
neighbourhoods for a group topology. -/
theorem exists_topology_of_subgroups {ι : Type*} [Nonempty ι] (A : ι → Subgroup G)
    (hdir : ∀ i j, ∃ k, A k ≤ A i ⊓ A j) (hconj : ∀ i g, ∃ j, ∀ x ∈ A j, g * x * g⁻¹ ∈ A i) :
    ∃ τ : TopologicalSpace G, @IsTopologicalGroup G τ _ ∧
      ∀ U, U ∈ @nhds G τ 1 ↔ ∃ i, (A i : Set G) ⊆ U := by
  let 𝓑 : GroupFilterBasis G :=
    { sets := range fun i ↦ (A i : Set G)
      nonempty := range_nonempty _
      inter_sets := by
        rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
        obtain ⟨k, hk⟩ := hdir i j
        exact ⟨_, ⟨k, rfl⟩, hk⟩
      one' := by
        rintro _ ⟨i, rfl⟩
        exact one_mem _
      mul' := by
        rintro _ ⟨i, rfl⟩
        exact ⟨_, ⟨i, rfl⟩, by simp⟩
      inv' := by
        rintro _ ⟨i, rfl⟩
        exact ⟨_, ⟨i, rfl⟩, fun x hx ↦ inv_mem hx⟩
      conj' := by
        rintro g _ ⟨i, rfl⟩
        obtain ⟨j, hj⟩ := hconj i g
        exact ⟨_, ⟨j, rfl⟩, hj⟩ }
  refine ⟨𝓑.topology, 𝓑.isTopologicalGroup, fun U ↦ ?_⟩
  rw [𝓑.nhds_one_hasBasis.mem_iff]
  constructor
  · rintro ⟨_, ⟨i, rfl⟩, h⟩
    exact ⟨i, h⟩
  · rintro ⟨i, h⟩
    exact ⟨_, ⟨i, rfl⟩, h⟩

end Compare

/-- The finest group topology that is coarser than two given ones, on an abelian group. -/
theorem exists_sup {A : Type*} [CommGroup A] {a c : TopologicalSpace A}
    (ha : @IsTopologicalGroup A a _) (hc : @IsTopologicalGroup A c _) :
    ∃ q : TopologicalSpace A, @IsTopologicalGroup A q _ ∧
      ∀ U, U ∈ @nhds A q 1 ↔ ∃ V ∈ @nhds A a 1, ∃ W ∈ @nhds A c 1, V * W ⊆ U := by
  let 𝓑 : GroupFilterBasis A :=
    { sets := {U | ∃ V ∈ @nhds A a 1, ∃ W ∈ @nhds A c 1, U = V * W}
      nonempty := ⟨_, univ, univ_mem, univ, univ_mem, rfl⟩
      inter_sets := by
        rintro _ _ ⟨V, hV, W, hW, rfl⟩ ⟨V', hV', W', hW', rfl⟩
        exact ⟨_, ⟨V ∩ V', inter_mem hV hV', W ∩ W', inter_mem hW hW', rfl⟩,
          subset_inter (mul_subset_mul inter_subset_left inter_subset_left)
            (mul_subset_mul inter_subset_right inter_subset_right)⟩
      one' := by
        rintro _ ⟨V, hV, W, hW, rfl⟩
        exact ⟨1, @mem_of_mem_nhds A a _ _ hV, 1, @mem_of_mem_nhds A c _ _ hW, mul_one 1⟩
      mul' := by
        rintro _ ⟨V, hV, W, hW, rfl⟩
        obtain ⟨V', hV', -, h1⟩ := exists_sq ha hV
        obtain ⟨W', hW', -, h2⟩ := exists_sq hc hW
        refine ⟨_, ⟨V', hV', W', hW', rfl⟩, ?_⟩
        rw [mul_mul_mul_comm]
        exact mul_subset_mul h1 h2
      inv' := by
        rintro _ ⟨V, hV, W, hW, rfl⟩
        obtain ⟨V', hV', h1, h1'⟩ := exists_sq ha hV
        obtain ⟨W', hW', h2, h2'⟩ := exists_sq hc hW
        refine ⟨_, ⟨V', hV', W', hW', rfl⟩, ?_⟩
        have k1 : V' ⊆ V := (subset_mul_left V' (@mem_of_mem_nhds A a _ _ hV')).trans h1'
        have k2 : W' ⊆ W := (subset_mul_left W' (@mem_of_mem_nhds A c _ _ hW')).trans h2'
        change V' * W' ⊆ (V * W)⁻¹
        rw [← Set.inv_subset, mul_inv, h1, h2]
        exact mul_subset_mul k1 k2
      conj' := by
        rintro g _ ⟨V, hV, W, hW, rfl⟩
        exact ⟨_, ⟨V, hV, W, hW, rfl⟩, fun x hx ↦ by simpa using hx⟩ }
  refine ⟨𝓑.topology, 𝓑.isTopologicalGroup, fun U ↦ ?_⟩
  rw [𝓑.nhds_one_hasBasis.mem_iff]
  constructor
  · rintro ⟨_, ⟨V, hV, W, hW, rfl⟩, h⟩
    exact ⟨V, hV, W, hW, h⟩
  · rintro ⟨V, hV, W, hW, h⟩
    exact ⟨_, ⟨V, hV, W, hW, rfl⟩, h⟩

/-- The poset of the Hausdorff group topologies on an abelian group has no pentagon. -/
theorem not_pentagon (A : Type*) [CommGroup A] : ¬ Pentagon (HausdorffGroupTopology A) := by
  rintro ⟨a, b, c, s, i, hab, h1, h2, h3, h4⟩
  refine hab.not_ge ?_
  -- the supremum
  obtain ⟨q, hq, hqU⟩ := exists_sup a.property.1 c.property.1
  have has : a ≤ s := h1.1 (by simp)
  have hcs : c ≤ s := h1.1 (by simp)
  have hbs : b ≤ s := h2.1 (by simp)
  have hqs : q ≤ s.val := le_of_nhds_one hq s.property.1 fun U hU ↦ by
    obtain ⟨V, hV, -, hVU⟩ := exists_sq s.property.1 hU
    exact (hqU U).2 ⟨V, nhds_one_le has hV, V, nhds_one_le hcs hV, hVU⟩
  let q' : HausdorffGroupTopology A := ⟨q, hq, t2Space_antitone hqs s.property.2⟩
  have haq : a ≤ q' := le_of_nhds_one a.property.1 hq fun U hU ↦ by
    obtain ⟨V, hV, W, hW, h⟩ := (hqU U).1 hU
    exact mem_of_superset hV ((subset_mul_left V (@mem_of_mem_nhds A c.val _ _ hW)).trans h)
  have hcq : c ≤ q' := le_of_nhds_one c.property.1 hq fun U hU ↦ by
    obtain ⟨V, hV, W, hW, h⟩ := (hqU U).1 hU
    exact mem_of_superset hW ((subset_mul_right W (@mem_of_mem_nhds A a.val _ _ hV)).trans h)
  have hsq : s ≤ q' := h1.2 (by
    rintro _ (rfl | rfl)
    exacts [haq, hcq])
  -- the infimum
  let m : HausdorffGroupTopology A := ⟨b.val ⊓ c.val, isTopologicalGroup_inf b.property.1
    c.property.1,
    t2Space_antitone inf_le_left b.property.2⟩
  have hmb : m ≤ b := inf_le_left (a := b.val)
  have hmc : m ≤ c := inf_le_right (a := b.val)
  have hbc : m ≤ i := h4.2 (by
    rintro _ (rfl | rfl)
    exacts [hmb, hmc])
  have hia : i ≤ a := h3.1 (by simp)
  refine le_of_nhds_one b.property.1 a.property.1 fun U hU ↦ ?_
  obtain ⟨U', hU', -, hUU⟩ := exists_sq a.property.1 hU
  have h5 : U' ∈ @nhds A (b.val ⊓ c.val) 1 := nhds_one_le (hbc.trans hia) hU'
  rw [@nhds_inf A b.val c.val 1] at h5
  obtain ⟨V, hV, W, hW, hVW⟩ := mem_inf_iff_superset.1 h5
  obtain ⟨V', hV', hVi, hVV⟩ := exists_sq b.property.1 hV
  have h6 : (U' ∩ V') * W ∈ @nhds A b.val 1 := nhds_one_le (hbs.trans hsq)
    ((hqU _).2 ⟨_, inter_mem hU' (nhds_one_le hab.le hV'), W, hW, Subset.rfl⟩)
  refine mem_of_superset (inter_mem hV' h6) ?_
  rintro _ ⟨hz, u, ⟨hu, hu'⟩, w, hw, rfl⟩
  refine hUU (mul_mem_mul hu (hVW ⟨?_, hw⟩))
  have h7 : u⁻¹ ∈ V' := by rwa [← hVi, Set.inv_mem_inv]
  have h8 := hVV (mul_mem_mul h7 hz)
  rwa [inv_mul_cancel_left] at h8

end TopologyByExample.OpenProblems.Resolved.TopologyPentagon
