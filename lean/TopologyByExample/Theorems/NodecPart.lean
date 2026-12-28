/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.Irreducible
import TopologyByExample.Theorems.TorontoStudyT1
import Mathlib.Tactic.TypeStar

/-!
# Compact subsets and open hyperconnected subspaces of a nodec space

Only finitely many points in a compact set need fail to have a
hyperconnected open neighbourhood. This allows connected sets through
a given point to be localised, with no separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- The union of all hyperconnected open sets. -/
def hyperconnectedPart (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ IsPreirreducible V}

/-- The hyperconnected part is open. -/
theorem open_part : IsOpen (hyperconnectedPart X) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro x ⟨V, hv, hx, hp⟩
  exact mem_of_superset (hv.mem_nhds hx) fun y hy ↦ ⟨V, hv, hy, hp⟩

private theorem nowhereDense_of_preirreducible {D : Set X}
    (hd : IsPreirreducible D) (hs : D ⊆ (hyperconnectedPart X)ᶜ) : IsNowhereDense D :=
  isNowhereDense_iff_forall_notMem_nhds.mpr fun _ hx h ↦
    hs hx ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr h, hd.closure.interior⟩

/-- A point outside the hyperconnected part of a nodec space is closed. -/
theorem singleton_closed (h : NodecSpace X) {x : X}
    (hx : x ∉ hyperconnectedPart X) : IsClosed ({x} : Set X) :=
  h _ (nowhereDense_of_preirreducible isPreirreducible_singleton
    (singleton_subset_iff.mpr hx))

private theorem nowhereDense_of_discrete {D : Set X}
    (hd : IsDiscrete D) (hs : D ⊆ (hyperconnectedPart X)ᶜ) : IsNowhereDense D := by
  refine isNowhereDense_iff_forall_notMem_nhds.mpr fun x hx hn ↦ ?_
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hux : x ∈ U := (show x ∈ U ∩ D from he.symm ▸ mem_singleton x).1
  have hcl : closure ({x} : Set X) ∈ 𝓝 x := by
    rw [← he]
    exact mem_of_superset (inter_mem (hu.mem_nhds hux) hn) hu.inter_closure
  exact hs hx ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hcl,
    isPreirreducible_singleton.closure.interior⟩

/-- In each compact set only finitely many points lack an open
hyperconnected neighbourhood in the ambient nodec space. -/
theorem finite_outside_part (h : NodecSpace X) {K : Set X} (hk : IsCompact K) :
    (K \ hyperconnectedPart X).Finite := by
  let A := K \ hyperconnectedPart X
  by_contra hn
  have : Infinite A := Set.Infinite.to_subtype hn
  have : T1Space A := by
    refine ⟨fun x ↦ ?_⟩
    rw [← preimage_image_eq {x} Subtype.val_injective, image_singleton]
    exact (h.singleton_closed x.property.2).preimage continuous_subtypeVal
  obtain ⟨B, hb, hm⟩ := TorontoStudy.discrete_or_cofinite A
  let D : Set X := Subtype.val '' B
  have hs : D ⊆ A := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have ha : D ⊆ (hyperconnectedPart X)ᶜ := fun _ hx ↦ (hs hx).2
  have hd : IsNowhereDense D := by
    rcases hm with hd | hc
    · exact nowhereDense_of_discrete
        ((isDiscrete_iff_discreteTopology.mpr hd).image IsInducing.subtypeVal) ha
    have : Infinite B := hb.to_subtype
    have hp : IsPreirreducible B := isPreirreducible_iff_preirreducibleSpace.mpr
      (HasCofiniteTopology.hyperconnected (not_finite_iff_infinite.mpr inferInstance))
    exact nowhereDense_of_preirreducible (hp.image _ continuous_subtypeVal.continuousOn) ha
  have hc := hk.of_isClosed_subset (h D hd) (hs.trans sdiff_subset)
  exact hb.image Subtype.val_injective.injOn (hc.finite (iff_discrete.mp h _ hd))

/-- Small compact connected sets through a point lie in the
hyperconnected part apart from that point. -/
theorem small_connected (h : NodecSpace X) (x : X) :
    ∃ U ∈ 𝓝 x, ∀ K : Set X, IsCompact K → K ⊆ U → x ∈ K →
      IsPreconnected K → ∀ y ∈ K, y ≠ x → y ∈ hyperconnectedPart X := by
  let O := hyperconnectedPart X
  have ho : IsOpen O := open_part
  have hb : IsNowhereDense (frontier O) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier ho.isClosed_compl)
  have hu := h _ (hb.mono (sdiff_subset (t := {x})))
  refine ⟨_, hu.isOpen_compl.mem_nhds (by simp), ?_⟩
  intro K hk hku hx hs y hy hne
  by_contra hn
  have hyc : y ∉ closure O := fun hm ↦ hku hy
    ⟨by rw [ho.frontier_eq]; exact ⟨hm, hn⟩, hne⟩
  let F := (K \ O) \ {y}
  have hf : F.Finite := (h.finite_outside_part hk).subset sdiff_subset
  have hc : IsClosed F := by
    simpa using hf.isClosed_biUnion (f := fun z ↦ ({z} : Set X))
      (fun z hz ↦ h.singleton_closed hz.1.2)
  have hyo : y ∈ (closure O ∪ F)ᶜ := fun hh ↦ hh.elim hyc fun hyf ↦ hyf.2 rfl
  have hcov : K ⊆ (closure O ∪ F)ᶜ ∪ {y}ᶜ := by
    intro z _
    by_cases he : z = y
    · exact Or.inl (he.symm ▸ hyo)
    exact Or.inr he
  obtain ⟨z, hz, hz', hzy⟩ := hs _ _ (isClosed_closure.union hc).isOpen_compl
    (h.singleton_closed hn).isOpen_compl hcov ⟨y, hy, hyo⟩ ⟨x, hx, hne.symm⟩
  exact hz' (.inr ⟨⟨hz, fun hi ↦ hz' (.inl (subset_closure hi))⟩, hzy⟩)

/-- The closure of an open set is relatively clopen on the
hyperconnected part, hence contains each connected subset meeting it. -/
theorem subset_closure_of_part {S V : Set X} (hs : S ⊆ hyperconnectedPart X)
    (hc : IsPreconnected S) (hv : IsOpen V) (hm : (S ∩ V).Nonempty) : S ⊆ closure V := by
  have haa : S ⊆ interior (closure V) ∪ (closure V)ᶜ := by
    intro y hy
    by_cases h : y ∈ closure V
    · obtain ⟨U, ho, hu, hp⟩ := hs hy
      have hm := mem_closure_iff.mp h U ho hu
      have hsub := subset_closure_inter_of_isPreirreducible_of_isOpen hp hv hm
      exact Or.inl (interior_maximal (hsub.trans (closure_mono inter_subset_right)) ho hu)
    exact Or.inr h
  obtain ⟨y, hy, hvy⟩ := hm
  intro z hz
  by_contra hn
  obtain ⟨w, _, hw, hnw⟩ := hc _ _ isOpen_interior isClosed_closure.isOpen_compl haa
    ⟨y, hy, interior_maximal subset_closure hv hvy⟩ ⟨z, hz, hn⟩
  exact hnw (interior_subset hw)

end TopologyByExample.NodecSpace
