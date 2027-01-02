/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCharacter.Bases
import all TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Cardinals.SpacesAdvanced

/-!
# Refinement from a compact set through the point

On a compact set, closed neighbourhoods separating x from the other
nonisolated points leave at worst a compact set of isolated exceptions.
Such a set is finite and open, so an outer base of the compact set
transfers the same approximation to the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Cardinals

universe u

variable {X ι : Type u} [TopologicalSpace X] {x : X} {K : Set X} {κ : Cardinal.{u}}

/-- A base at a compact set, with a cardinal bound on its size. -/
def OuterBase (K : Set X) (κ : Cardinal.{u}) : Prop :=
  ∃ B : Set (Set X), (∀ V ∈ B, V ∈ 𝓝ˢ K) ∧ (∀ U ∈ 𝓝ˢ K, ∃ V ∈ B, V ⊆ U) ∧ #B ≤ κ

/-- For infinite bounds, compact sets of countable character qualify. -/
theorem outerBase_of_countable (h : (𝓝ˢ K).IsCountablyGenerated) (hk : ℵ₀ ≤ κ) :
    OuterBase K κ := by
  obtain ⟨V, hv⟩ := (𝓝ˢ K).exists_antitone_basis
  refine ⟨range V, forall_mem_range.mpr hv.mem, fun U hu ↦ ?_,
    (le_aleph0_iff_set_countable.mpr (countable_range V)).trans hk⟩
  obtain ⟨i, hi⟩ := hv.mem_iff.mp hu
  exact ⟨_, mem_range_self i, hi⟩

private theorem isolated_remainder {A : Set X} (hc : IsCompact A)
    (hi : ∀ z ∈ A, z ∉ cbDerivedSet univ) : A.Finite ∧ IsOpen A := by
  have ho (z) (hz : z ∈ A) := not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp (hi z hz)
  exact ⟨hc.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun z hz ↦
    ⟨_, ho z hz, inter_eq_left.mpr (singleton_subset_iff.mpr hz)⟩),
    isOpen_iff_forall_mem_open.mpr fun z hz ↦
      ⟨_, singleton_subset_iff.mpr hz, ho z hz, mem_singleton _⟩⟩

/-- Finitely many of the closed neighbourhoods suffice up to an isolated,
finite error on K. -/
private theorem refine_compact (hc : IsCompact K) {V : ι → Set X}
    (hv : ∀ i, IsClosed (V i))
    (he : (K ∩ cbDerivedSet univ) ∩ (⋂ i, V i) ⊆ {x})
    {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset ι, ∃ A : Set X, A.Finite ∧ IsOpen A ∧
      K ⊆ (⋂ i ∈ F, V i)ᶜ ∪ U ∪ A := by
  let C := (K ∩ cbDerivedSet univ) \ U
  have hC : IsCompact C := (hc.inter_right isClosed_cbDerivedSet_univ).diff hu
  have hcov : C ⊆ ⋃ i, (V i)ᶜ := by
    intro z hz
    by_contra hn
    have he' : z = x := he ⟨hz.1, mem_iInter.mpr fun i ↦
      by_contra fun hi ↦ hn (mem_iUnion.mpr ⟨i, hi⟩)⟩
    exact hz.2 (he'.symm ▸ hx)
  obtain ⟨F, hf⟩ := hC.elim_finite_subcover _ (fun i ↦ (hv i).isOpen_compl) hcov
  let T := ⋂ i ∈ F, V i
  have ht : IsClosed T := isClosed_biInter fun i _ ↦ hv i
  obtain ⟨hfin, ho⟩ := isolated_remainder ((hc.inter_right ht).diff hu) (by
    intro z hz hd
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hf (show z ∈ C from ⟨⟨hz.1.1, hd⟩, hz.2⟩))
    exact hm (mem_iInter₂.mp hz.1.2 i hi))
  refine ⟨F, _, hfin, ho, fun z hz ↦ or_iff_not_imp_left.mpr fun hn ↦ ?_⟩
  exact ⟨⟨hz, by_contra fun h ↦ hn (.inl h)⟩, fun h ↦ hn (.inr h)⟩

/-- The sizes of an outer base and a separating family of closed
neighbourhoods bound the size of a base modulo finite. -/
theorem baseModFinite_of_compact (hk : ℵ₀ ≤ κ) (hx : x ∈ K)
    (hc : IsCompact K) (hb : OuterBase K κ) {V : ι → Set X}
    (hι : #ι ≤ κ) (hv : ∀ i, IsClosed (V i)) (hm : ∀ i, V i ∈ 𝓝 x)
    (he : (K ∩ cbDerivedSet univ) ∩ (⋂ i, V i) ⊆ {x}) :
    HasBaseModFinite x κ := by
  obtain ⟨B, hB, hr, hcard⟩ := hb
  let W (p : B × Finset ι) := p.1.val ∩ ⋂ i ∈ p.2, V i
  refine ⟨range W, ⟨forall_mem_range.mpr fun p ↦ inter_mem
    (mem_nhdsSet_iff_forall.mp (hB _ p.1.property) x hx)
    ((biInter_mem p.2.finite_toSet).mpr fun i _ ↦ hm i), fun U hU ↦ ?_⟩,
    mk_range_le.trans ?_⟩
  · obtain ⟨O, ho, hu, hxo⟩ := mem_nhds_iff.mp hU
    obtain ⟨F, A, hfin, ha, hs⟩ := refine_compact hc hv he hu hxo
    have hT : IsClosed (⋂ i ∈ F, V i) := isClosed_biInter fun i _ ↦ hv i
    obtain ⟨b, hb, hsub⟩ := hr _ (((hT.isOpen_compl.union hu).union ha).mem_nhdsSet.mpr hs)
    refine ⟨_, mem_range_self (⟨b, hb⟩, F), hfin.subset fun z hz ↦ ?_⟩
    exact (hsub hz.1.1).resolve_left fun h ↦ h.elim (fun h ↦ h hz.1.2) (fun h ↦ hz.2 (ho h))
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hcard ((mk_finset_le_max_aleph0 ι).trans (max_le hk hι))).trans_eq
    (mul_eq_self hk)

end TopologyByExample.Alpha
