/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeCarrier
public import TopologyByExample.Wip.Conj5DiscreteReduction

/-!
# Two disjoint closed discrete dispersion sets in Lipham's existence question

The countable graph refinement preserves the disjointness of dispersion
sets when two are already available. In the alternative case, the
restoration theorem removes at most one point and gives a free ultrafilter
on a countable set in the remaining space. The trace of each nondegenerate
connected subset of this space belongs to the ultrafilter, so any
two have infinitely many common marked points. Apply the refinement and
then the two-coordinate construction to obtain the required pair.

This proves the two-core equivalence from the connectedness study with
a modified construction. It can change the space. Neither existence
nor nonexistence is asserted.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Spikes Conj5Restoration OpenProblems.FrontierMined

variable {X : Type} [TopologicalSpace X] [PolishSpace X]

/-- The candidate in the existence question can be required to carry a pair
of disjoint closed discrete countable dispersion sets. -/
def TwoDiscrete : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
    BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧ ∃ D E : Set Y,
      Disjoint D E ∧ D.Countable ∧ E.Countable ∧ IsClosed D ∧ IsClosed E ∧
      IsDiscrete D ∧ IsDiscrete E ∧
      IsTotallyDisconnected Dᶜ ∧ IsTotallyDisconnected Eᶜ

private theorem of_pair [BiconnectedSpace X] [Nontrivial X] (hd : ¬HasDispersionPoint X)
    {D E : Set X} (hc : D.Countable) (he : E.Countable) (hde : Disjoint D E)
    (ht : IsTotallyDisconnected Dᶜ) (hu : IsTotallyDisconnected Eᶜ) : TwoDiscrete := by
  let s : Bool → Set X := fun i ↦ if i then E else D
  have hcount : (⋃ i, s i).Countable := countable_iUnion fun i ↦ by
    cases i
    · exact hc
    · exact he
  have htd (i) : IsTotallyDisconnected (s i)ᶜ := by
    cases i
    · exact ht
    · exact hu
  obtain ⟨Y, _, _, _, _, hn, f, _, hb, _, _, _, h⟩ := refine_family hd s hcount htd
  obtain ⟨h₀, c₀, d₀⟩ := h false
  obtain ⟨h₁, c₁, d₁⟩ := h true
  exact ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance, hn, f ⁻¹' D, f ⁻¹' E,
    hde.preimage f, hc.preimage hb.injective, he.preimage hb.injective,
    c₀, c₁, d₀, d₁, h₀, h₁⟩

private theorem of_subspace [BiconnectedSpace X] (h : TwoCores (X := X)) : TwoDiscrete := by
  obtain ⟨C, hg, D, E, hc, he, _, _, hde, ht, hu⟩ := h
  obtain ⟨_, hconn, hn, hd⟩ := hg.profile
  have : Nontrivial C := hn.coe_sort
  have : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hconn.isPreconnected
  have aux {A : Set X} (ha : IsTotallyDisconnected (C \ A)) :
      IsTotallyDisconnected (Subtype.val ⁻¹' A : Set C)ᶜ := by
    rw [← IsEmbedding.subtypeVal.isTotallyDisconnected_image, ← preimage_compl,
      image_preimage_eq_inter_range, Subtype.range_coe, inter_comm, ← sdiff_eq]
    exact ha
  exact of_pair hd (hc.preimage Subtype.val_injective) (he.preimage Subtype.val_injective)
    (hde.preimage Subtype.val) (aux ht) (aux hu)

omit [PolishSpace X] in
private theorem shared_normal {C D : Set X} {U : Ultrafilter D} (hn : NormalForm C D U)
    {Y : Type} [TopologicalSpace Y] {f : Y → X} (hf : Continuous f)
    (hi : Function.Injective f) (hs : range f ⊆ C) :
    Shared (f ⁻¹' D) := by
  intro M N hm hmn hn' hnn
  have large {A : Set Y} (ha : IsPreconnected A) (han : A.Nontrivial) :
      (Subtype.val ⁻¹' (f '' A) : Set D) ∈ U :=
    hn.trace_mem ((image_subset_range f A).trans hs) (ha.image f hf.continuousOn) (han.image hi)
  have hi' := infinite_of_mem_free hn.2.2.1
    (Filter.inter_mem (large hm hmn) (large hn' hnn))
  rw [← preimage_inter, ← image_inter hi] at hi'
  have hu := hi'.nontrivial.image Subtype.val_injective
  rw [image_preimage_eq_inter_range, Subtype.range_coe, ← image_inter_preimage] at hu
  obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hxy⟩ := hu
  exact ⟨x, hx, y, hy, fun e ↦ hxy (congrArg f e)⟩

omit [PolishSpace X] in
private theorem Shared.disperses {T : Set X} (h : Shared T) : IsTotallyDisconnected Tᶜ := by
  intro C hc hpre
  apply not_nontrivial_iff.mp
  intro hn
  obtain ⟨x, ⟨hx, _⟩, ht⟩ := (h C C hpre hn hpre hn).nonempty
  exact hc hx ht

private theorem of_normal [BiconnectedSpace X] {C D : Set X} {U : Ultrafilter D}
    (hg : Good C) (h : NormalForm C D U) : TwoDiscrete := by
  obtain ⟨_, hconn, hn, hd⟩ := hg.profile
  have : Nontrivial C := hn.coe_sort
  have : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hconn.isPreconnected
  have hT := shared_normal h (continuous_subtypeVal (p := (· ∈ C)))
    Subtype.val_injective (by rw [Subtype.range_coe])
  have hc : (Subtype.val ⁻¹' D : Set C).Countable := h.1.preimage Subtype.val_injective
  obtain ⟨Y, _, _, _, _, _, f, hf, hb, _, hcl, hdis⟩ := refine_dispersion hd hc hT.disperses
  have hm : Shared (f ⁻¹' (Subtype.val ⁻¹' D)) :=
    shared_normal h (continuous_subtypeVal.comp hf)
      (Subtype.val_injective.comp hb.injective) (by rintro _ ⟨x, rfl⟩; exact (f x).property)
  obtain ⟨W, _, _, _, _, S, P, Q, hc', hcl', hdis', _, hpq, hw, hp, hq⟩ :=
    exists_three_sets (hc.preimage hb.injective) hcl hdis hm
  have closed {A} (ha : A ⊆ S ∪ P ∪ Q) : IsClosed A := by
    obtain ⟨R, hr, rfl⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hdis' A ha
    exact hr.inter hcl'
  have hP : P ⊆ S ∪ P ∪ Q := subset_union_right.trans subset_union_left
  exact ⟨W, inferInstance, inferInstance, inferInstance, hw.biconnected, hw.no_dispersion,
    P, Q, hpq, hc'.mono hP, hc'.mono subset_union_right, closed hP, closed subset_union_right,
    hdis'.mono hP, hdis'.mono subset_union_right, hp, hq⟩

/-- TBE-OP-0169 is equivalent to the existence of a witness with two disjoint
closed discrete countable dispersion sets. -/
theorem lipham_iff_two_discrete : LiphamPolishBiconnectedNoDispersion ↔ TwoDiscrete := by
  constructor
  · rintro ⟨X, _, _, _, _, _, hd⟩
    rcases two_cores_or_free_ultrafilter hd with h | ⟨_, _, hg, _, _, h⟩
    · exact of_subspace h
    exact of_normal hg h
  · rintro ⟨X, _, _, hn, hb, hd, _⟩
    exact ⟨X, inferInstance, hn, inferInstance, inferInstance, hb, hd⟩

end TopologyByExample.Conj5Bridge
