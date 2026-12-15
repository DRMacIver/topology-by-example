/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Lower-set topologies on large well-orders

On a linear order, take the lower sets as open sets. Any two points are comparable for the
specialisation order, so two separated sets cannot both be nonempty, and the space is completely
normal. Every basis contains the smallest open neighbourhood `Iic x` of each point `x`, so the
weight is at least the cardinality. Homeomorphisms preserve the order, hence on a well-order they
are the identity.

* If the order is well-founded, the least point of any nonempty subspace is dense in it, so the
  space is hereditarily separable.
* If the order is conversely well-founded, every open set containing the greatest point of a
  nonempty subset contains the whole subset, so every subset is compact and the space is
  hereditarily Lindelöf.

The well-order `Big` has cardinality `2 ^ 2 ^ 𝔠`.

The declarations are in the namespace `TopologyByExample.LowerSetWellOrder`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.LowerSetWellOrder

/-- The topology on a preorder whose open sets are the lower sets. -/
@[instance_reducible]
def lowerTop (α : Type*) [Preorder α] : TopologicalSpace α where
  IsOpen U := IsLowerSet U
  isOpen_univ := isLowerSet_univ
  isOpen_inter _ _ hU hV := hU.inter hV
  isOpen_sUnion _ hS := isLowerSet_sUnion hS

section General

variable {X : Type*} [LinearOrder X] [TopologicalSpace X]
  (hX : ∀ U : Set X, IsOpen U ↔ IsLowerSet U)
include hX

theorem isOpen_Iic (x : X) : IsOpen (Iic x) := (hX _).2 fun _ _ hba ha ↦ hba.trans ha

theorem le_iff_mem_closure {a b : X} : a ≤ b ↔ b ∈ closure {a} := by
  constructor
  · intro hab
    rw [mem_closure_iff]
    intro U hU hbU
    exact ⟨a, (hX U).1 hU hab hbU, rfl⟩
  · intro h
    obtain ⟨c, hc, rfl⟩ := mem_closure_iff.1 h _ (isOpen_Iic hX b) self_mem_Iic
    exact hc

theorem completelyNormalSpace : CompletelyNormalSpace X := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · simp
  rcases t.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
  · simp
  exfalso
  rcases le_total a b with h | h
  · exact hst.ne_of_mem (closure_mono (singleton_subset_iff.2 ha)
      ((le_iff_mem_closure hX).1 h)) hb rfl
  · exact hts.ne_of_mem ha (closure_mono (singleton_subset_iff.2 hb)
      ((le_iff_mem_closure hX).1 h)) rfl

theorem not_weightAtMostContinuum (hc : 𝔠 < #X) : ¬WeightAtMostContinuum X := by
  rintro ⟨B, hB, hBc⟩
  have hb : ∀ x : X, ∃ b ∈ B, x ∈ b ∧ b ⊆ Iic x := fun x ↦
    hB.exists_subset_of_mem_open self_mem_Iic (isOpen_Iic hX x)
  choose b hbB hxb hbx using hb
  have hbeq : ∀ x, b x = Iic x := fun x ↦
    (hbx x).antisymm fun y hy ↦ (hX _).1 (hB.isOpen (hbB x)) hy (hxb x)
  have hinj : Function.Injective fun x ↦ (⟨b x, hbB x⟩ : B) := by
    intro x y h
    have h' : b x = b y := congrArg Subtype.val h
    rw [hbeq, hbeq] at h'
    exact Iic_injective h'
  exact absurd ((mk_le_of_injective hinj).trans hBc) (not_le.2 hc)

theorem hereditarilySeparableSpace [WellFoundedLT X] : HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨⟨∅, countable_empty, fun x ↦ x.property.elim⟩⟩
  set m := wellFounded_lt.min S hne
  have hm : m ∈ S := wellFounded_lt.min_mem S hne
  refine ⟨⟨{⟨m, hm⟩}, countable_singleton _, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro V hV ⟨y, hy⟩
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hV
  refine ⟨⟨m, hm⟩, ?_, rfl⟩
  exact (hX U).1 hU (not_lt.1 (wellFounded_lt.not_lt_min S y.property)) hy

theorem separableSpace [WellFoundedLT X] : SeparableSpace X := by
  rcases isEmpty_or_nonempty X with hE | ⟨⟨x⟩⟩
  · exact ⟨⟨∅, countable_empty, fun x ↦ hE.elim x⟩⟩
  set m := wellFounded_lt.min univ ⟨x, trivial⟩
  refine ⟨⟨{m}, countable_singleton _, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U hU ⟨y, hy⟩
  exact ⟨m, (hX U).1 hU (not_lt.1 (wellFounded_lt.not_lt_min univ (mem_univ y))) hy, rfl⟩

theorem hereditarilyLindelofSpace [WellFoundedGT X] : HereditarilyLindelofSpace X := by
  refine ⟨fun t _ ↦ IsCompact.isLindelof ?_⟩
  rcases t.eq_empty_or_nonempty with rfl | hne
  · exact isCompact_empty
  set M := wellFounded_gt.min t hne
  have hM : M ∈ t := wellFounded_gt.min_mem t hne
  intro f _ hf
  refine ⟨M, hM, ?_⟩
  have hle : f ≤ 𝓝 M := by
    refine hf.trans fun N hN ↦ ?_
    obtain ⟨U, hUN, hU, hMU⟩ := mem_nhds_iff.1 hN
    exact mem_principal.2 fun y hy ↦
      hUN ((hX U).1 hU (not_lt.1 (wellFounded_gt.not_lt_min t hy)) hMU)
  rw [ClusterPt, inf_of_le_right hle]
  infer_instance

theorem rigidSpace [WellFoundedLT X] : RigidSpace X := by
  have hmono : ∀ h : X ≃ₜ X, StrictMono h := fun h ↦ by
    refine Monotone.strictMono_of_injective (fun a b hab ↦ ?_) h.injective
    rw [le_iff_mem_closure hX] at hab ⊢
    exact map_mem_closure h.continuous hab (by simp)
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  have h1 : x ≤ h x := (hmono h).id_le x
  have h2 : x ≤ h.symm x := (hmono h.symm).id_le x
  have h3 : h x ≤ x := by simpa using (hmono h).monotone h2
  exact le_antisymm h3 h1

end General

/-- A well-order of cardinality `2 ^ 2 ^ 𝔠`. -/
abbrev Big : Type := (#(Set (Set ℝ))).ord.ToType

theorem mk_big : #Big = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by
  rw [mk_ord_toType, mk_set, mk_set, mk_real]

theorem two_pow_continuum_lt_mk_big : (2 : Cardinal) ^ 𝔠 < #Big := mk_big ▸ cantor _

theorem continuum_lt_mk_big : 𝔠 < #Big := (cantor 𝔠).trans two_pow_continuum_lt_mk_big

end TopologyByExample.LowerSetWellOrder
