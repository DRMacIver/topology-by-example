/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NestedSides
public import TopologyByExample.Theorems.StarCovering

/-!
# Closed marks on disjoint open bands

Removing a closed set of marks from the complements of the nested sides
gives an open cover together with the bands. A finite selection misses
an entire band and therefore misses its marks even after taking the star.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.StarCover

namespace TopologyByExample.NestedSides

variable {X : Type*} [TopologicalSpace X] (s : NestedSides X)

/-- A closed set carried by a disjoint family of bounded open sets,
meeting members arbitrarily far along the chain, obstructs star-compactness. -/
theorem not_starCompact {M : Set (Set X)} (hd : M.PairwiseDisjoint id)
    (hm : ∀ U ∈ M, IsOpen U ∧ ∃ F ∈ s.sides, Disjoint U F)
    {D : Set X} (hc : IsClosed D) (hsub : D ⊆ ⋃₀ M)
    (hfar : ∀ F ∈ s.sides, ∃ U ∈ M, U ⊆ F ∧ (D ∩ U).Nonempty) :
    ¬ StarCompact X := by
  classical
  intro hs
  let U : M ⊕ s.sides → Set X := Sum.elim Subtype.val fun F ↦ F.valᶜ \ D
  have ho : ∀ i, IsOpen (U i)
    | .inl V => (hm _ V.property).1
    | .inr F => (s.closed _ F.property).1.isOpen_compl.sdiff hc
  have cov (x : X) : ∃ i, x ∈ U i := by
    by_cases hx : x ∈ D
    · obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hsub hx)
      exact ⟨.inl ⟨V, hv⟩, hxv⟩
    obtain ⟨F, hF, hxF⟩ := s.misses x
    exact ⟨.inr ⟨F, hF⟩, hxF, hx⟩
  have bounded : ∀ i, ∃ F ∈ s.sides, Disjoint (U i) F
    | .inl V => (hm _ V.property).2
    | .inr F => ⟨F.val, F.property, disjoint_compl_left.mono_left sdiff_subset⟩
  obtain ⟨t, hfin, hstar⟩ := FamilyStar.elim hs U ho cov
  obtain ⟨F, hF, hmiss⟩ : ∃ F ∈ s.sides, ∀ i ∈ t, Disjoint (U i) F := by
    have htf : t.Finite := hfin
    clear hfin hstar
    induction t, htf using Set.Finite.induction_on with
    | empty =>
      obtain ⟨F₀, hf₀⟩ := s.inhabited
      exact ⟨F₀, hf₀, by simp⟩
    | @insert i S _ _ ih =>
      obtain ⟨F, hF, hf⟩ := ih
      obtain ⟨G, hg, hi⟩ := bounded i
      rcases s.chain.total hF hg with h | h
      · exact ⟨F, hF, forall_mem_insert.mpr ⟨hi.mono_right h, hf⟩⟩
      exact ⟨G, hg, forall_mem_insert.mpr ⟨hi, fun j hj ↦ (hf j hj).mono_right h⟩⟩
  obtain ⟨V, hv, hVF, p, hp, hpv⟩ := hfar F hF
  obtain ⟨i, hi, j, hj, x, hx, hx'⟩ := hstar p
  cases i with
  | inl W =>
    have he : W.val = V := by_contra fun h ↦ disjoint_left.mp (hd W.property hv h) hi hpv
    exact disjoint_left.mp (hmiss j hj) hx' (hVF (he ▸ (show x ∈ W.val from hx)))
  | inr G => exact hi.2 hp

end TopologyByExample.NestedSides
