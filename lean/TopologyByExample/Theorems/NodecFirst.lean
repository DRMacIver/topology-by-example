/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDensePart
public import TopologyByExample.Theorems.DiscreteCoversSize
import TopologyByExample.Theorems.NodecOrder
import TopologyByExample.Theorems.IndiscreteDenseSets
import TopologyByExample.Theorems.DimensionSmallClasses
import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Countable dimension in first countable nodec spaces

A nonempty hyperconnected open set contains a point maximal for
specialisation. In a T₀ space a countable local base there cuts
out just that point, leaving countably many discrete sets. A
disjoint open family of these sets suffices up to a discrete
remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]

private theorem piece [T0Space X] (h : NodecSpace X) {P : Set X}
    (hi : IsIrreducible P) : ∃ A : ℕ → Set X, (∀ n, A n ⊆ P) ∧
      (∀ n, IsDiscrete (A n)) ∧ ∀ y ∈ P, ∃ n, y ∈ A n := by
  have hm : ∃ x ∈ P, ∀ y ∈ P, y ⤳ x → x = y := by
    by_cases ho : ∃ x ∈ P, ¬ IsClosed ({x} : Set X)
    · obtain ⟨x, hx, hn⟩ := ho
      refine ⟨x, hx, fun y _ hy ↦ ?_⟩
      have hxy : SpecLE x y := specializes_iff_mem_closure.mp hy
      exact SpecLE.antisymm hxy (h.maximal_of_not_closed hn hxy)
    push Not at ho
    obtain ⟨x, hx⟩ := hi.1
    exact ⟨x, hx, fun y hy hs ↦ (ho y hy).closure_subset (specializes_iff_mem_closure.mp hs)⟩
  obtain ⟨x, hx, hm⟩ := hm
  obtain ⟨B, hB, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  let A : ℕ → Set X
    | 0 => {x}
    | n + 1 => P \ B n
  refine ⟨A, ?_, ?_, fun y hy ↦ ?_⟩
  · rintro (_ | n)
    · exact singleton_subset_iff.mpr hx
    exact sdiff_subset
  · rintro (_ | n)
    · exact subsingleton_singleton.isDiscrete
    have ho := (hB n).2
    have hsub : P ⊆ closure (B n) :=
      (subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 ho
        ⟨x, hx, (hB n).1⟩).trans (closure_mono inter_subset_right)
    have hn : IsNowhereDense (frontier (B n)) := by
      rw [← frontier_compl]
      exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier ho.isClosed_compl)
    refine (iff_discrete.mp h _ hn).mono ?_
    rw [ho.frontier_eq]
    exact fun _ h ↦ ⟨hsub h.1, h.2⟩
  by_cases hn : ∃ n, y ∉ B n
  · obtain ⟨n, hn⟩ := hn
    exact ⟨n+1, hy, hn⟩
  push Not at hn
  have he := hm y hy (specializes_iff_forall_open.mpr fun U hu hx ↦ by
    obtain ⟨n, hs⟩ := hb.mem_iff.mp (hu.mem_nhds hx)
    exact hs (hn n))
  exact ⟨0, he.symm⟩

/-- Every first countable T₀ nodec space is σ-discrete. -/
theorem sigmaDiscrete [T0Space X] (h : NodecSpace X) : SigmaDiscreteSpace X := by
  obtain ⟨M, hm, hd, -, he⟩ := h.disjoint_cover
  choose A hs ha hc using fun P : M ↦ h.piece (hm _ P.property).2
  let D : ℕ → Set X
    | 0 => (⋃₀ M)ᶜ
    | n + 1 => ⋃ P, A P n
  refine ⟨D, eq_univ_iff_forall.mpr fun x ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases hx : x ∈ ⋃₀ M
    · obtain ⟨P, hP, hxP⟩ := hx
      obtain ⟨n, hn⟩ := hc ⟨P, hP⟩ x hxP
      exact ⟨n+1, mem_iUnion.mpr ⟨⟨P, hP⟩, hn⟩⟩
    exact ⟨0, hx⟩
  rintro (_ | n)
  · exact he
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain ⟨P, hxP⟩ := mem_iUnion.mp hx
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (ha P n) x hxP
  refine ⟨_, hu.inter (hm _ P.property).1, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨⟨(he.symm.subset rfl).1, hs P n hxP⟩, hx⟩)⟩
  rintro y ⟨⟨hy, hyp⟩, hy'⟩
  obtain ⟨Q, hyq⟩ := mem_iUnion.mp hy'
  have hpq : P = Q := Subtype.ext (by_contra fun hne ↦
    disjoint_left.mp (hd P.property Q.property hne) hyp (hs Q n hyq))
  exact he.subset ⟨hy, hpq ▸ hyq⟩

/-- A first countable nodec space is countable-dimensional. -/
theorem countableDimensional (h : NodecSpace X) : CountableDimensionalSpace X := by
  have := (KolmogorovQuotient.firstCountableTopology_iff (X := X)).mpr inferInstance
  have := h.kolmogorov.sigmaDiscrete
  exact KolmogorovQuotient.countableDimensional_iff.mp SigmaDiscreteSpace.countableDimensional

end TopologyByExample.NodecSpace
