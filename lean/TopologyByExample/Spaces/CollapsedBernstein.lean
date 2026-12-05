/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Theorems.ClosedDiscreteSubset
public import TopologyByExample.Theorems.CollapseDispersion

/-!
# Collapsing a closed discrete set in Bernstein's connected set

Identifying the points of an infinite closed discrete subset produces a nonmetrizable,
perfectly normal space. Connectedness, local connectedness, and total path disconnectedness
survive the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Collapsing a nonempty closed subset of a totally path-disconnected T₁ space
preserves total path disconnectedness. Off the collapsed point every path is locally constant,
and the fibre of any point reached there is both open and closed in the interval. -/
theorem Collapse.totallyPathDisconnectedSpace {X : Type*} [TopologicalSpace X] [T1Space X]
    [TotallyPathDisconnectedSpace X] {A : Set X} (hA : IsClosed A) (hne : A.Nonempty) :
    TotallyPathDisconnectedSpace (Collapse A) where
  eq_of_joined a b hab := by
    obtain ⟨p, hp⟩ := hne
    let := t1Space hA
    let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    obtain ⟨γ⟩ := hab
    let e := (isOpenEmbedding_compl hA).isEmbedding.toHomeomorph
    let V := range (fun x : ↥(Aᶜ) ↦ mk A x.val)
    have hV : IsOpen V := (isOpenEmbedding_compl hA).isOpen_range
    by_cases h : ∃ s : unitInterval, γ s ∈ V
    · obtain ⟨s, hs⟩ := h
      let K := γ ⁻¹' ({γ s} : Set (Collapse A))
      have hclosed : IsClosed K := isClosed_singleton.preimage γ.continuous
      have hopen : IsOpen K := by
        rw [isOpen_iff_mem_nhds]
        intro t ht
        have ht' : γ t = γ s := ht
        have htV : t ∈ γ ⁻¹' V := show γ t ∈ V from ht'.symm ▸ hs
        refine Filter.mem_of_superset
          (pathComponentIn_mem_nhds ((hV.preimage γ.continuous).mem_nhds htV)) ?_
        intro u hu
        have huV := pathComponentIn_subset hu
        let lift : ↥(γ ⁻¹' V) → X := fun v ↦ (e.symm ⟨γ v.val, v.property⟩).val
        have hlift : Continuous lift := continuous_subtypeVal.comp (e.symm.continuous.comp
          ((γ.continuous.comp continuous_subtypeVal).subtype_mk _))
        have hj : JoinedIn (γ ⁻¹' V) t u := hu
        have he := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.joined_subtype.map hlift)
        have hinj : e.symm ⟨γ t, htV⟩ = e.symm ⟨γ u, huV⟩ := Subtype.ext he
        have heq : γ t = γ u := congrArg Subtype.val (e.symm.injective hinj)
        exact heq.symm.trans ht'
      have hall := IsClopen.eq_univ ⟨hclosed, hopen⟩ (show K.Nonempty from ⟨s, rfl⟩)
      have hzero : γ 0 = γ s := (hall ▸ Set.mem_univ (0 : unitInterval) : (0 : unitInterval) ∈ K)
      have hone : γ 1 = γ s := (hall ▸ Set.mem_univ (1 : unitInterval) : (1 : unitInterval) ∈ K)
      simpa using hzero.trans hone.symm
    · have hconst (s : unitInterval) : γ s = mk A p := by
        by_contra hs
        exact h ⟨s, by rw [show V = _ from range_compl hp]; exact hs⟩
      simpa using (hconst 0).trans (hconst 1).symm

namespace CollapsedBernstein

/-- The Bernstein set contains an infinite closed discrete subset. -/
theorem exists_set :
    ∃ A : Set BernsteinPlane.carrier, A.Infinite ∧ IsClosed A ∧ IsDiscrete A := by
  obtain ⟨A, _, _, hi, hc, hd⟩ := exists_countable_infinite_closed_discrete_containing
    (X := BernsteinPlane.carrier) (fun h ↦ by
      let := h
      exact BernsteinPlane.not_sigmaCompactSpace inferInstance) (Classical.arbitrary _)
  exact ⟨A, hi, hc, hd⟩

/-- An infinite closed discrete subset of the planar Bernstein set. -/
def collapsedSet : Set BernsteinPlane.carrier := exists_set.choose

private theorem spec :
    collapsedSet.Infinite ∧ IsClosed collapsedSet ∧ IsDiscrete collapsedSet :=
  exists_set.choose_spec

/-- Bernstein's connected set with the chosen subset identified to a point. -/
abbrev Space := Collapse collapsedSet

instance : T1Space Space := Collapse.t1Space spec.2.1
instance : PerfectlyNormalSpace Space := Collapse.perfectlyNormalSpace spec.2.1
instance : ConnectedSpace Space := by
  let : ConnectedSpace BernsteinPlane.carrier := ⟨inferInstance⟩
  exact Collapse.surjective_mk.connectedSpace Collapse.continuous_mk
instance : LocallyConnectedSpace Space := by
  let := BernsteinPlane.locallyConnectedSpace
  exact Collapse.isQuotientMap_mk.isCoinducing.locallyConnectedSpace
instance : TotallyPathDisconnectedSpace Space := by
  let := BernsteinPlane.totally_path_disconnected
  exact Collapse.totallyPathDisconnectedSpace spec.2.1 spec.1.nonempty

/-- The collapsed point has no countable local base, so the quotient is nonmetrizable. -/
theorem not_metrizableSpace : ¬ MetrizableSpace Space := by
  intro h
  let := h
  let : Infinite BernsteinPlane.carrier :=
    Cardinal.infinite_iff.mpr (BernsteinPlane.cardinal_carrier ▸ Cardinal.aleph0_lt_continuum.le)
  let : ConnectedSpace BernsteinPlane.carrier := ⟨inferInstance⟩
  apply Collapse.not_firstCountableTopology spec.2.1 (Set.Subset.refl collapsedSet)
    spec.1 spec.2.1 spec.2.2 _ (inferInstance : FirstCountableTopology Space)
  rw [interior_eq_empty_of_isDiscrete spec.2.2]
  exact Set.disjoint_empty _

end CollapsedBernstein
end TopologyByExample
