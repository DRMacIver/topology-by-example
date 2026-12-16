/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Theorems.SparseTwin074`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LowerSetWellOrder
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.RadialSequentiallyDiscrete
section _Consolidated_002

/-!
# Radial sequentially discrete spaces are countable dense homogeneous

Every radial, sequentially discrete topological space `X` is vacuously countable dense
homogeneous (`CountableDenseHomogeneousSpace X`): any countable dense subset `D ⊆ X` must equal
`Set.univ`.

Indeed, if `x ∉ D`, then `x ∈ closure D`, so radiality yields a nonempty well-ordered subset
`S ⊆ D` converging to `x`. Because `S ⊆ D` is countable, `(S, ≤)` either has a greatest element
`m` (yielding a constant sequence `n ↦ m` converging to `x`) or has no greatest element (allowing
a cofinal sequence `u : ℕ → S` converging to `x`). In either case sequential discreteness forces
`x ∈ S ⊆ D`, a contradiction. Hence every countable dense subset equals `Set.univ`, and the
identity homeomorphism maps any two of them onto each other.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In a radial, sequentially discrete space, every countable dense subset is the whole space. -/
theorem eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [hRad : RadialSpace X] [hSD : SequentiallyDiscreteSpace X]
    {D : Set X} (hDcnt : D.Countable) (hDdense : Dense D) : D = univ := by
  apply eq_univ_of_forall
  intro x
  by_contra hxD
  have hxcl : x ∈ closure D := hDdense x
  obtain ⟨S, hSne, hLin, hWF, hSD_sub, hTend⟩ := hRad.out D x hxcl
  let _ : Nonempty S := hSne
  let _ : LinearOrder S := hLin
  let _ : WellFoundedLT S := hWF
  have hScnt : Countable S := (hDcnt.mono hSD_sub).to_subtype
  by_cases htop : ∃ m : S, ∀ s : S, s ≤ m
  · obtain ⟨m, hm⟩ := htop
    have hconst : Tendsto (fun _ : ℕ ↦ m.val) atTop (𝓝 x) := by
      refine hTend.comp (tendsto_atTop_atTop.2 fun b ↦ ⟨0, fun _ _ ↦ hm b⟩)
    obtain ⟨n, hn⟩ := (hSD.eventually_eq_of_tendsto _ x hconst).exists
    exact hxD (hSD_sub (hn ▸ m.property))
  · push Not at htop
    obtain ⟨e, he⟩ := exists_surjective_nat S
    have hgt : ∀ s : S, ∃ t : S, s < t := fun s ↦ by
      obtain ⟨t, hts⟩ := htop s
      exact ⟨t, hts⟩
    choose next hnext using hgt
    let u : ℕ → S := Nat.rec (e 0) (fun n prev ↦ next (max prev (e (n + 1))))
    have hu_mono : ∀ n, u n ≤ u (n + 1) := fun n ↦
      (le_max_left (u n) (e (n + 1))).trans (hnext _).le
    have hu_ge_e : ∀ n, e n ≤ u n := fun n ↦ by
      cases n with
      | zero => exact le_rfl
      | succ k => exact (le_max_right (u k) (e (k + 1))).trans (hnext _).le
    have hu_cofinal : Tendsto u atTop atTop := by
      refine tendsto_atTop_atTop.2 fun s ↦ ?_
      obtain ⟨N, rfl⟩ := he s
      refine ⟨N, fun n hn ↦ (hu_ge_e N).trans ?_⟩
      exact (monotone_nat_of_le_succ hu_mono) hn
    have hseq : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x) := hTend.comp hu_cofinal
    obtain ⟨n, hn⟩ := (hSD.eventually_eq_of_tendsto _ x hseq).exists
    exact hxD (hSD_sub (hn ▸ (u n).property))

/-- Every radial, sequentially discrete topological space is countable dense homogeneous. -/
theorem radial_sequentiallyDiscrete_countableDenseHomogeneous {X : Type*} [TopologicalSpace X]
    [RadialSpace X] [SequentiallyDiscreteSpace X] : CountableDenseHomogeneousSpace X :=
  ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ⟨Homeomorph.refl X, by
    rw [eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete h1c h1d,
      eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete h2c h2d]
    simp⟩⟩

end TopologyByExample

end
end _Consolidated_002
