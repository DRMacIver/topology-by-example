/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverDegrees
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.CoverGames

/-!
# The k-network weight

This invariant lies between network weight and weight. It equals the former
when compacta are finite and the latter in a locally compact space. Closing
a k-network under finite unions supplies an upper bound on the k-Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

open CoverGames

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}

/-- The least infinite cardinal bounding the size of a k-network. -/
def kNetworkWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ (sInf {k | ∃ N : Set (Set X), IsKNetwork N ∧ #N ≤ k})

/-- The infinite minimum for k-network weight. -/
theorem aleph0_le_kNetworkWeight (X : Type u) [TopologicalSpace X] :
    ℵ₀ ≤ kNetworkWeight X := le_max_left _ _

/-- Test k-network weight against an infinite bound. -/
theorem kNetworkWeight_le_iff (hκ : ℵ₀ ≤ κ) :
    kNetworkWeight X ≤ κ ↔ ∃ N : Set (Set X), IsKNetwork N ∧ #N ≤ κ := by
  constructor
  · intro h
    obtain ⟨B, hb, hm⟩ := exists_basis_mk_le_weight X
    have hS : {k | ∃ N : Set (Set X), IsKNetwork N ∧ #N ≤ k}.Nonempty :=
      ⟨_, B, IsKNetwork.of_basis hb, hm⟩
    obtain ⟨N, hn, he⟩ := csInf_mem hS
    exact ⟨N, hn, he.trans ((le_max_right _ _).trans h)⟩
  · exact fun h ↦ max_le hκ (csInf_le (OrderBot.bddBelow _) h)

/-- There is a k-network witnessing the defining bound. -/
theorem exists_kNetwork_mk_le_kNetworkWeight (X : Type u) [TopologicalSpace X] :
    ∃ N : Set (Set X), IsKNetwork N ∧ #N ≤ kNetworkWeight X :=
  (kNetworkWeight_le_iff (aleph0_le_kNetworkWeight X)).mp le_rfl

/-- Countable k-network weight is precisely existence of a countable k-network. -/
theorem kNetworkWeight_eq_aleph0_iff :
    kNetworkWeight X = ℵ₀ ↔ CountableKNetwork X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_kNetworkWeight X), kNetworkWeight_le_iff le_rfl]
  constructor
  · rintro ⟨N, hn, hm⟩
    exact ⟨N, le_aleph0_iff_set_countable.mp hm, hn⟩
  · intro h
    obtain ⟨N, hm, hn⟩ := h.out
    exact ⟨N, hn, le_aleph0_iff_set_countable.mpr hm⟩

/-- A k-network already tests all singletons. -/
theorem networkWeight_le_kNetworkWeight (X : Type u) [TopologicalSpace X] :
    networkWeight X ≤ kNetworkWeight X := by
  obtain ⟨N, hn, hm⟩ := exists_kNetwork_mk_le_kNetworkWeight X
  exact (networkWeight_le_iff (aleph0_le_kNetworkWeight X)).mpr ⟨N, hn.network, hm⟩

/-- An open base is a k-network by compactness. -/
theorem kNetworkWeight_le_weight (X : Type u) [TopologicalSpace X] :
    kNetworkWeight X ≤ weight X := by
  obtain ⟨N, hn, hm⟩ := exists_basis_mk_le_weight X
  exact (kNetworkWeight_le_iff (aleph0_le_weight X)).mpr ⟨N, IsKNetwork.of_basis hn, hm⟩

/-- In an anticompact space any network is a k-network. -/
theorem kNetworkWeight_le_networkWeight (X : Type u) [TopologicalSpace X] [AnticompactSpace X] :
    kNetworkWeight X ≤ networkWeight X := by
  obtain ⟨N, hn, hm⟩ := exists_network_mk_le_networkWeight X
  exact (kNetworkWeight_le_iff (aleph0_le_networkWeight X)).mpr
    ⟨N, IsKNetwork.of_anticompact hn, hm⟩

/-- Form finite unions, including the empty union. -/
def finiteUnions (N : Set (Set X)) : Set (Set X) :=
  {A | ∃ F ⊆ N, F.Finite ∧ A = ⋃₀ F}

omit [TopologicalSpace X] in
/-- Taking finite unions preserves any infinite bound on the cardinality. -/
theorem mk_finiteUnions_le {N : Set (Set X)} (hκ : ℵ₀ ≤ κ) (h : #N ≤ κ) :
    #(finiteUnions N) ≤ κ := by
  classical
  let f (s : Finset N) := ⋃ A ∈ s, A.val
  refine le_trans (b := #(range f)) (mk_le_mk_of_subset ?_)
    (mk_range_le.trans (mk_finset_le_of_le hκ h))
  rintro _ ⟨F, hf, hfin, rfl⟩
  let g : F → N := fun A ↦ ⟨A.val, hf A.property⟩
  have := hfin.to_subtype
  refine ⟨(finite_range g).toFinset, ?_⟩
  simp only [f, Set.Finite.mem_toFinset, biUnion_range, g, sUnion_eq_iUnion]

/-- In a locally compact space the interiors of finite unions from a
k-network form an open base. -/
theorem weight_le_kNetworkWeight (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    weight X ≤ kNetworkWeight X := by
  have hκ := aleph0_le_kNetworkWeight X
  obtain ⟨N, hn, hm⟩ := exists_kNetwork_mk_le_kNetworkWeight X
  refine (weight_le_iff hκ).mpr ⟨interior '' finiteUnions N, ?_,
    mk_image_le.trans (mk_finiteUnions_le hκ hm)⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦ ?_
  · rintro _ ⟨_, _, rfl⟩
    exact isOpen_interior
  obtain ⟨K, hc, hi, hs⟩ := exists_compact_subset ho hx
  obtain ⟨F, hf, hfin, hK, hU⟩ := hn K hc U ho hs
  exact ⟨_, mem_image_of_mem interior (show ⋃₀ F ∈ finiteUnions N from ⟨F, hf, hfin, rfl⟩),
    interior_mono hK hi, interior_subset.trans hU⟩

private theorem degree_le_of_network {N : Set (Set X)} {k : Kind}
    (hκ : ℵ₀ ≤ κ) (hm : #N ≤ κ)
    (hn : ∀ s : Set X, k.target s → ∀ U, IsOpen U → s ⊆ U →
      ∃ F ⊆ N, F.Finite ∧ s ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U) :
    coverDegree k X ≤ κ := by
  refine (coverDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  let A := {a ∈ finiteUnions N | ∃ u ∈ U, a ⊆ u}
  choose f hf he using fun a : A ↦ a.property.2
  have ha : #A ≤ κ := (mk_le_mk_of_subset (show A ⊆ finiteUnions N from
    fun _ h ↦ h.1)).trans (mk_finiteUnions_le hκ hm)
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans ha, fun s hs ↦ ?_⟩
  obtain ⟨u, hm, hu⟩ := hu s hs
  obtain ⟨F, hf, hfin, hK, hU⟩ := hn s hs u (ho _ hm) hu
  let a : A := ⟨⋃₀ F, ⟨F, hf, hfin, rfl⟩, u, hm, hU⟩
  exact ⟨_, mem_range_self (f := f) a, hK.trans (he a)⟩

/-- For a k-cover choose a member above each eligible finite union from the k-network. -/
theorem kLindelofDegree_le_kNetworkWeight (X : Type u) [TopologicalSpace X] :
    kLindelofDegree X ≤ kNetworkWeight X := by
  obtain ⟨N, hn, hm⟩ := exists_kNetwork_mk_le_kNetworkWeight X
  exact degree_le_of_network (k := .compact) (aleph0_le_kNetworkWeight X) hm hn

/-- For an ω-cover use finite unions from an ordinary network. -/
theorem omegaLindelofDegree_le_networkWeight (X : Type u) [TopologicalSpace X] :
    omegaLindelofDegree X ≤ networkWeight X := by
  obtain ⟨N, hn, hm⟩ := exists_network_mk_le_networkWeight X
  refine degree_le_of_network (k := .omega) (aleph0_le_networkWeight X) hm ?_
  intro s hs U ho hU
  choose f hf hx hu using fun x : s ↦ hn x.val U ho (hU x.property)
  have := (show s.Finite from hs).to_subtype
  exact ⟨range f, range_subset_iff.mpr hf, finite_range _,
    fun _ h ↦ mem_sUnion.mpr ⟨_, mem_range_self _, hx ⟨_, h⟩⟩,
    sUnion_subset (forall_mem_range.mpr hu)⟩

/-- Taking inverse images preserves a k-network under an inducing map. -/
theorem kNetworkWeight_le_of_isInducing {f : X → Y} (hf : IsInducing f) :
    kNetworkWeight X ≤ kNetworkWeight Y := by
  obtain ⟨N, hn, hm⟩ := exists_kNetwork_mk_le_kNetworkWeight Y
  exact (kNetworkWeight_le_iff (aleph0_le_kNetworkWeight Y)).mpr
    ⟨_, hn.preimage hf, mk_image_le.trans hm⟩

/-- Monotonicity on subspaces. -/
theorem kNetworkWeight_le_of_isEmbedding {f : X → Y} (hf : IsEmbedding f) :
    kNetworkWeight X ≤ kNetworkWeight Y := kNetworkWeight_le_of_isInducing hf.toIsInducing

/-- Homeomorphism invariance of k-network weight. -/
theorem kNetworkWeight_homeomorph (e : X ≃ₜ Y) : kNetworkWeight X = kNetworkWeight Y :=
  le_antisymm (kNetworkWeight_le_of_isEmbedding e.isEmbedding)
    (kNetworkWeight_le_of_isEmbedding e.symm.isEmbedding)

end TopologyByExample.Cardinals
