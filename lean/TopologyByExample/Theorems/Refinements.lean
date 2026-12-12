/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PolLocalMetric
public import TopologyByExample.Spaces.MysiorPlane
public import Mathlib.Topology.Order.LeftRightNhds
public import TopologyByExample.Spaces.RudinPart03
public import Mathlib.Topology.ShrinkingLemma

/-!
# Open cover refinements

Work with sets of open sets, so repetitions never affect the order at a point.
A sequence of refinements allows the stage to depend on the point. For properties
needing a single good cover only the first stage matters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open cover subordinate to a given family. -/
structure OpenRefinement (U V : Set (Set X)) : Prop where
  /-- Members are open. -/
  isOpen : ∀ v ∈ V, IsOpen v
  /-- The family covers. -/
  cover : ⋃₀ V = univ
  /-- Each member lies in an original member. -/
  refines : ∀ v ∈ V, ∃ u ∈ U, v ⊆ u

/-- Every open cover has a sequence of open refinements satisfying a condition. -/
class CoverRefinable (X : Type*) [TopologicalSpace X]
    (P : (ℕ → Set (Set X)) → Prop) : Prop where
  /-- Existence of the sequence. -/
  refineCover : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
    ∃ V : ℕ → Set (Set X), (∀ n, OpenRefinement U (V n)) ∧ P V

/-- Every open cover has a point-countable open refinement. -/
abbrev MetaLindelofSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, {v ∈ V 0 | x ∈ v}.Countable

/-- Every open cover has a locally countable open refinement. -/
abbrev ParaLindelofSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, ∃ t ∈ 𝓝 x, {v ∈ V 0 | (v ∩ t).Nonempty}.Countable

/-- Every open cover has a star-finite open refinement. -/
abbrev StronglyParacompactSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ t ∈ V 0, {v ∈ V 0 | (v ∩ t).Nonempty}.Finite

/-- Every open cover has a disjoint open refinement. -/
abbrev UltraparacompactSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, {v ∈ V 0 | x ∈ v}.Subsingleton

/-- Every open cover has a sequence of open refinements attaining order one at each point. -/
abbrev SubparacompactSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Subsingleton

/-- Every open cover has a sequence of open refinements attaining finite order at each point. -/
abbrev SubmetacompactSpace (X : Type*) [TopologicalSpace X] :=
  CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Finite

/-- Every open cover admits an open shrinking indexed by the original sets. -/
class ShrinkingSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The closure of each new set lies in the corresponding old one. -/
  shrink : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
    ∃ W : Set X → Set X, (∀ u ∈ U, IsOpen (W u) ∧ closure (W u) ⊆ u) ∧
      ∀ x, ∃ u ∈ U, x ∈ W u

namespace Refinements

variable {U V : Set (Set X)} {P : (ℕ → Set (Set X)) → Prop}
  {Q : (ℕ → Set (Set Y)) → Prop}

omit [TopologicalSpace X] in
/-- Choose a member containing a specified point. -/
theorem member (h : ⋃₀ U = univ) (x : X) : ∃ u ∈ U, x ∈ u :=
  mem_sUnion.mp (h.symm ▸ mem_univ x)

private theorem pull (e : Y ≃ₜ X) (h : CoverRefinable X P)
    (hp : ∀ V, P V → Q (fun n ↦ Set.preimage e '' V n)) : CoverRefinable Y Q := by
  constructor
  intro A ho hc
  obtain ⟨V, hv, hpv⟩ := h.refineCover (Set.preimage e.symm '' A)
    (by rintro _ ⟨a, ha, rfl⟩; exact (ho a ha).preimage e.symm.continuous)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, hp V hpv⟩
  · rintro _ ⟨v, hv', rfl⟩
    exact ((hv n).isOpen v hv').preimage e.continuous
  · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨a, ha, rfl⟩, hsub⟩ := (hv n).refines v hv'
    exact ⟨a, ha, fun y hy ↦ by simpa using show e.symm (e y) ∈ a from hsub hy⟩

private theorem atPoint (e : Y ≃ₜ X) (V : Set (Set X)) (y : Y) :
    {w ∈ Set.preimage e '' V | y ∈ w} ⊆ Set.preimage e '' {v ∈ V | e y ∈ v} := by
  rintro _ ⟨⟨v, hv, rfl⟩, hy⟩
  exact ⟨v, ⟨hv, hy⟩, rfl⟩

private theorem meeting (e : Y ≃ₜ X) (V : Set (Set X)) (t : Set X) :
    {w ∈ Set.preimage e '' V | (w ∩ e ⁻¹' t).Nonempty} ⊆
      Set.preimage e '' {v ∈ V | (v ∩ t).Nonempty} := by
  rintro _ ⟨⟨v, hv, rfl⟩, y, hy, ht⟩
  exact ⟨v, ⟨hv, e y, hy, ht⟩, rfl⟩

private theorem metaL (e : Y ≃ₜ X) (h : MetaLindelofSpace X) : MetaLindelofSpace Y :=
  pull e h fun _ hv y ↦ ((hv (e y)).image _).mono (atPoint e _ y)

private theorem para (e : Y ≃ₜ X) (h : ParaLindelofSpace X) : ParaLindelofSpace Y :=
  pull e h fun V hv y ↦ by
    obtain ⟨t, ht, hc⟩ := hv (e y)
    exact ⟨_, e.continuous.continuousAt ht, (hc.image _).mono (meeting e _ t)⟩

private theorem strong (e : Y ≃ₜ X) (h : StronglyParacompactSpace X) :
    StronglyParacompactSpace Y :=
  pull e h fun V hv ↦ by
    rintro _ ⟨t, ht, rfl⟩
    exact ((hv t ht).image _).subset (meeting e _ t)

private theorem ultra (e : Y ≃ₜ X) (h : UltraparacompactSpace X) : UltraparacompactSpace Y :=
  pull e h fun _ hv y ↦ ((hv (e y)).image _).anti (atPoint e _ y)

private theorem subpara (e : Y ≃ₜ X) (h : SubparacompactSpace X) : SubparacompactSpace Y :=
  pull e h fun V hv y ↦ by
    obtain ⟨n, hn⟩ := hv (e y)
    exact ⟨n, (hn.image _).anti (atPoint e _ y)⟩

private theorem submeta (e : Y ≃ₜ X) (h : SubmetacompactSpace X) : SubmetacompactSpace Y :=
  pull e h fun V hv y ↦ by
    obtain ⟨n, hn⟩ := hv (e y)
    exact ⟨n, (hn.image _).subset (atPoint e _ y)⟩

private theorem shrinking (e : Y ≃ₜ X) (h : ShrinkingSpace X) : ShrinkingSpace Y := by
  constructor
  intro A ho hc
  obtain ⟨W, hw, hc'⟩ := h.shrink (Set.preimage e.symm '' A)
    (by rintro _ ⟨a, ha, rfl⟩; exact (ho a ha).preimage e.symm.continuous)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨fun a ↦ e ⁻¹' W (e.symm ⁻¹' a), fun a ha ↦ ?_, fun y ↦ ?_⟩
  · obtain ⟨hwo, hsub⟩ := hw _ (mem_image_of_mem _ ha)
    refine ⟨hwo.preimage e.continuous, ?_⟩
    rw [← e.preimage_closure]
    intro y hy
    simpa using show e.symm (e y) ∈ a from hsub hy
  · obtain ⟨_, ⟨a, ha, rfl⟩, hy⟩ := hc' (e y)
    exact ⟨a, ha, hy⟩

end Refinements

/-- Meta-Lindelöf spaces are preserved by homeomorphisms. -/
theorem Homeomorph.metaL_iff (e : X ≃ₜ Y) :
    MetaLindelofSpace X ↔ MetaLindelofSpace Y :=
  ⟨Refinements.metaL e.symm, Refinements.metaL e⟩

/-- Para-Lindelöf spaces are preserved by homeomorphisms. -/
theorem Homeomorph.para_iff (e : X ≃ₜ Y) :
    ParaLindelofSpace X ↔ ParaLindelofSpace Y :=
  ⟨Refinements.para e.symm, Refinements.para e⟩

/-- Subparacompact spaces are preserved by homeomorphisms. -/
theorem Homeomorph.subpara_iff (e : X ≃ₜ Y) :
    SubparacompactSpace X ↔ SubparacompactSpace Y :=
  ⟨Refinements.subpara e.symm, Refinements.subpara e⟩

/-- Strongly paracompact spaces are preserved by homeomorphisms. -/
theorem Homeomorph.strong_iff (e : X ≃ₜ Y) :
    StronglyParacompactSpace X ↔ StronglyParacompactSpace Y :=
  ⟨Refinements.strong e.symm, Refinements.strong e⟩

/-- Ultraparacompact spaces are preserved by homeomorphisms. -/
theorem Homeomorph.ultra_iff (e : X ≃ₜ Y) :
    UltraparacompactSpace X ↔ UltraparacompactSpace Y :=
  ⟨Refinements.ultra e.symm, Refinements.ultra e⟩

/-- Submetacompact spaces are preserved by homeomorphisms. -/
theorem Homeomorph.submeta_iff (e : X ≃ₜ Y) :
    SubmetacompactSpace X ↔ SubmetacompactSpace Y :=
  ⟨Refinements.submeta e.symm, Refinements.submeta e⟩

/-- Shrinking spaces are preserved by homeomorphisms. -/
theorem Homeomorph.shrinking_iff (e : X ≃ₜ Y) :
    ShrinkingSpace X ↔ ShrinkingSpace Y :=
  ⟨Refinements.shrinking e.symm, Refinements.shrinking e⟩

open Refinements

/-- A locally countable family is point-countable. -/
theorem meta_of_para [h : ParaLindelofSpace X] : MetaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨t, ht, hct⟩ := hp x
  apply hct.mono
  exact fun v h ↦ ⟨h.1, x, h.2, mem_of_mem_nhds ht⟩

/-- A locally finite refinement is locally countable. -/
theorem para_of_paracompact [h : ParacompactSpace X] : ParaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hvo, hvc, hf, hr⟩ := paracompactSpace_iff_sets.mp h U ho hc
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨hvo, hvc, hr⟩, fun x ↦ ?_⟩
  obtain ⟨t, ht, hft⟩ := locallyFinite_subtype_iff.mp hf x
  exact ⟨t, ht, hft.countable⟩

/-- A countable subcover is locally countable. -/
theorem para_of_lindelof [LindelofSpace X] : ParaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hs, hv, hc'⟩ := (isLindelof_univ (X := X)).elim_countable_subcover_image
    (c := id) ho (by simpa [sUnion_eq_biUnion] using hc.ge)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨fun v h ↦ ho v (hs h), ?_,
    fun v h ↦ ⟨v, hs h, Subset.rfl⟩⟩, fun x ↦ ⟨univ, univ_mem, hv.mono fun _ h ↦ h.1⟩⟩
  exact univ_subset_iff.mp (by simpa [sUnion_eq_biUnion] using hc')

/-- Metacompactness gives a refinement of finite order at every point. -/
theorem finite_refinement [MetacompactSpace X] {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ V, OpenRefinement U V ∧ ∀ x, {v ∈ V | x ∈ v}.Finite := by
  obtain ⟨V, hvo, hvc, hf, hr⟩ := MetacompactSpace.pointFinite_refinement U ho hc
  refine ⟨V, ⟨hvo, hvc, hr⟩, fun x ↦ ((hf x).image Subtype.val).subset ?_⟩
  exact fun v hv ↦ ⟨⟨v, hv.1⟩, hv.2, rfl⟩

/-- Point-finite refinements are point-countable. -/
theorem meta_of_metacompact [MetacompactSpace X] : MetaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hf⟩ := finite_refinement ho hc
  exact ⟨fun _ ↦ V, fun _ ↦ hv, fun x ↦ (hf x).countable⟩

/-- Repeat a point-finite refinement at every stage. -/
theorem submeta_of_metacompact [MetacompactSpace X] : SubmetacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hf⟩ := finite_refinement ho hc
  exact ⟨fun _ ↦ V, fun _ ↦ hv, fun x ↦ ⟨0, hf x⟩⟩

/-- Order one implies finite order. -/
theorem submeta_of_subpara [h : SubparacompactSpace X] : SubmetacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.finite⟩

/-- Repeat a disjoint refinement at every stage. -/
theorem subpara_of_ultra [h : UltraparacompactSpace X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- Disjoint refinements are star-finite. -/
theorem strong_of_ultra [h : UltraparacompactSpace X] : StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun t ht ↦ (finite_singleton t).subset ?_⟩
  rintro v ⟨hv', x, hx, hxt⟩
  exact hp x ⟨hv', hx⟩ ⟨ht, hxt⟩

/-- A star-finite open cover is locally finite. -/
theorem paracompact_of_strong [h : StronglyParacompactSpace X] : ParacompactSpace X := by
  apply paracompactSpace_iff_sets.mpr
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V 0, (hv 0).isOpen, (hv 0).cover, locallyFinite_subtype_iff.mpr ?_, (hv 0).refines⟩
  intro x
  obtain ⟨t, ht, hx⟩ := member (hv 0).cover x
  exact ⟨t, ((hv 0).isOpen t ht).mem_nhds hx, hp t ht⟩

/-- Refining first by relatively compact opens makes local finiteness suffice. -/
theorem strong_of_paracompact [h : ParacompactSpace X] [WeaklyLocallyCompactSpace X] :
    StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  let A := {v : Set X | IsOpen v ∧ (∃ u ∈ U, v ⊆ u) ∧ ∃ K, IsCompact K ∧ v ⊆ K}
  have ha : ⋃₀ A = univ := by
    refine univ_subset_iff.mp fun x _ ↦ ?_
    obtain ⟨u, hu, hx⟩ := member hc x
    obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
    exact mem_sUnion.mpr ⟨u ∩ interior K, ⟨(ho u hu).inter isOpen_interior,
      ⟨u, hu, inter_subset_left⟩, K, hk, inter_subset_right.trans interior_subset⟩,
      hx, mem_interior_iff_mem_nhds.mpr hxk⟩
  obtain ⟨V, hvo, hvc, hf, hr⟩ :=
    paracompactSpace_iff_sets.mp h A (fun _ h ↦ h.1) ha
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨hvo, hvc, ?_⟩, fun t ht ↦ ?_⟩
  · intro v hv
    obtain ⟨a, ⟨_, ⟨u, hu, hau⟩, _⟩, hva⟩ := hr v hv
    exact ⟨u, hu, hva.trans hau⟩
  · obtain ⟨a, ⟨_, _, K, hk, hak⟩, hta⟩ := hr t ht
    apply ((hf.finite_nonempty_inter_compact hk).image Subtype.val).subset
    rintro v ⟨hv, x, hx, hxt⟩
    exact ⟨⟨v, hv⟩, ⟨x, hx, hak (hta hxt)⟩, rfl⟩

/-- Shrink a locally finite refinement and group the resulting sets. -/
theorem shrinking_of_normal_paracompact [h : ParacompactSpace X] [NormalSpace X] :
    ShrinkingSpace X := by
  classical
  constructor
  intro U ho hc
  obtain ⟨V, hvo, hvc, hf, hr⟩ := paracompactSpace_iff_sets.mp h U ho hc
  obtain ⟨W, hw, hwo, hwc⟩ := exists_iUnion_eq_closure_subset
    (u := fun v : V ↦ (v : Set X)) (fun v ↦ hvo v v.property) hf.point_finite
    (by simpa [sUnion_eq_iUnion] using hvc)
  refine ⟨fun u ↦ ⋃ v : V, if (v : Set X) ⊆ u then W v else ∅, fun u _ ↦ ?_, fun x ↦ ?_⟩
  · refine ⟨isOpen_iUnion fun v ↦ ?_, ?_⟩
    · split
      · exact hwo _
      · exact isOpen_empty
    · have hf' : LocallyFinite (fun v : V ↦ if (v : Set X) ⊆ u then W v else ∅) := by
        apply hf.subset
        intro v
        split
        · exact subset_closure.trans (hwc v)
        · exact empty_subset _
      rw [hf'.closure_iUnion]
      refine iUnion_subset fun v ↦ ?_
      split
      · exact (hwc v).trans ‹_›
      · simp
  · obtain ⟨v, hx⟩ := mem_iUnion.mp (show x ∈ ⋃ v, W v by rw [hw]; trivial)
    obtain ⟨u, hu, hsub⟩ := hr v v.property
    exact ⟨u, hu, mem_iUnion.mpr ⟨v, by simpa [hsub] using hx⟩⟩

/-- Shrinking a two-element cover separates disjoint closed sets. -/
theorem normal_of_shrinking [h : ShrinkingSpace X] : NormalSpace X := by
  constructor
  intro s t hs ht hd
  have hc : ⋃₀ ({sᶜ, tᶜ} : Set (Set X)) = univ := by
    simp [← compl_inter, disjoint_iff_inter_eq_empty.mp hd]
  obtain ⟨W, hw, hcov⟩ := h.shrink _ (by
    rintro u (rfl | hu)
    · exact hs.isOpen_compl
    · exact (mem_singleton_iff.mp hu).symm ▸ ht.isOpen_compl) hc
  obtain ⟨ho, hc'⟩ := hw sᶜ (by simp)
  refine ⟨(closure (W sᶜ))ᶜ, W sᶜ, isClosed_closure.isOpen_compl, ho,
    fun x hx hcl ↦ hc' hcl hx, fun x hx ↦ ?_, disjoint_compl_left.mono_right subset_closure⟩
  obtain ⟨u, hu, hx'⟩ := hcov x
  rcases hu with rfl | hu
  · exact hx'
  · rw [mem_singleton_iff] at hu
    subst u
    exact False.elim ((hw tᶜ (by simp)).2 (subset_closure hx') hx)

/-- If two distinct closed points have a common point in any countable collection
of their neighbourhoods, order one cannot be attained everywhere. -/
theorem not_subpara_of_common_point [T1Space X] {p q : X} (hpq : p ≠ q)
    (h : ∀ A B : ℕ → Set X, (∀ n, A n ∈ 𝓝 p) → (∀ n, B n ∈ 𝓝 q) →
      ∃ x, ∀ n, x ∈ A n ∩ B n) : ¬ SubparacompactSpace X := by
  intro hs
  let U : Set (Set X) := {({p} : Set X)ᶜ, {q}ᶜ}
  have hc : ⋃₀ U = univ := by
    simp [U, ← compl_inter, disjoint_iff_inter_eq_empty.mp (disjoint_singleton.mpr hpq)]
  obtain ⟨V, hv, hp⟩ := hs.refineCover U (by
    rintro u (rfl | hu)
    · exact isClosed_singleton.isOpen_compl
    · rw [mem_singleton_iff.mp hu]
      exact isClosed_singleton.isOpen_compl) hc
  choose A ha hpa using fun n ↦ member (hv n).cover p
  choose B hb hqb using fun n ↦ member (hv n).cover q
  obtain ⟨x, hx⟩ := h A B (fun n ↦ ((hv n).isOpen _ (ha n)).mem_nhds (hpa n))
    (fun n ↦ ((hv n).isOpen _ (hb n)).mem_nhds (hqb n))
  obtain ⟨n, hn⟩ := hp x
  have he : A n = B n := hn ⟨ha n, (hx n).1⟩ ⟨hb n, (hx n).2⟩
  obtain ⟨u, hu, hsub⟩ := (hv n).refines _ (ha n)
  rcases hu with rfl | hu
  · exact hsub (hpa n) rfl
  · rw [mem_singleton_iff.mp hu, he] at hsub
    exact hsub (hqb n) rfl

/-- Countably many cofinite neighbourhoods cannot exhaust the isolated part. -/
theorem ModifiedFort.not_subparacompact :
    ¬ SubparacompactSpace (ModifiedFort ℝ) := by
  apply not_subpara_of_common_point (p := infty false) (q := infty true)
    (fun he ↦ Bool.false_ne_true (infty_inj.mp he))
  intro A B ha hb
  have hc : (⋃ n, ((some ⁻¹' A n)ᶜ ∪ (some ⁻¹' B n)ᶜ)).Countable :=
    countable_iUnion fun n ↦ ((mem_nhds_infty_iff.mp (ha n)).2.union
      (mem_nhds_infty_iff.mp (hb n)).2).countable
  obtain ⟨x, _, hx⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  refine ⟨some x, fun n ↦ ⟨?_, ?_⟩⟩
  · exact by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inl h⟩)
  · exact by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inr h⟩)

namespace OmegaOnePlusOneDoubledEndpoint

open WithOrigins _root_.OnePoint Order

private theorem tail (i : Bool) {U : Set OmegaOnePlusOneDoubledEndpoint}
    (hU : U ∈ 𝓝 (origin i)) : ∃ b, ∀ x ≥ b, embed x ∈ U := by
  rw [origin, nhds_mk] at hU
  have h : ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' (chart i ⁻¹' U) ∈
      coclosedCompact OmegaOne := by
    rw [← OnePoint.comap_coe_nhds_infty]
    exact preimage_mem_comap hU
  obtain ⟨b, hb⟩ := mem_atTop_sets.1 (atTop_le_cocompact (cocompact_le_coclosedCompact h))
  refine ⟨b, fun x hx ↦ ?_⟩
  rw [embed, mk_eq_mk_of_ne (OnePoint.coe_ne_infty x) false i]
  exact hb x hx

/-- The two endpoints have common tails beyond any countable set of bounds. -/
theorem not_subparacompact : ¬ SubparacompactSpace OmegaOnePlusOneDoubledEndpoint := by
  apply not_subpara_of_common_point (p := origin false) (q := origin true)
    (origin_injective.ne Bool.false_ne_true)
  intro A B ha hb
  choose a hA using fun n ↦ tail false (ha n)
  choose b hB using fun n ↦ tail true (hb n)
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable ((countable_range a).union (countable_range b))
  exact ⟨embed c, fun n ↦ ⟨hA n c (hc (Or.inl (mem_range_self n))),
    hB n c (hc (Or.inr (mem_range_self n)))⟩⟩

end OmegaOnePlusOneDoubledEndpoint

/-- Give each natural number a stage of its own and isolate free points from one another. -/
theorem StrongUltrafilter.subparacompact : SubparacompactSpace StrongUltrafilter := by
  classical
  constructor
  intro U ho hc
  choose u hu hxu using member hc
  have hclosed (n : ℕ) : IsClosed {nat n} := by
    apply isOpen_compl_iff.mp
    intro F _
    apply F.property
    simpa [preimage_compl] using (finite_singleton (nat n)).preimage nat_injective.injOn
  let D (n : ℕ) (x : StrongUltrafilter) : Set StrongUltrafilter :=
    match x with
    | .inl k => {nat k}
    | .inr F => insert (free F) (range nat) \ {nat n}
  have hD (n : ℕ) (x : StrongUltrafilter) : IsOpen (D n x) ∧ x ∈ D n x := by
    cases x with
    | inl k => exact ⟨isOpen_singleton_nat k, rfl⟩
    | inr F => exact ⟨(isOpen_insert_free_range_nat F).sdiff (hclosed n),
        mem_insert _ _, (nat_ne_free n F).symm⟩
  let W (n : ℕ) (x : StrongUltrafilter) := u x ∩ D n x
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (ho _ (hu x)).inter (hD n x).1
  · exact univ_subset_iff.mp fun x _ ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, hxu x, (hD n x).2⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨u x, hu x, inter_subset_left⟩
  · obtain ⟨n, hn⟩ : ∃ n, ∀ y, x ∈ D n y → x = y := by
      cases x with
      | inl k =>
        refine ⟨k, fun y hy ↦ ?_⟩
        cases y with
        | inl j => exact hy
        | inr F => exact (hy.2 rfl).elim
      | inr F =>
        refine ⟨0, fun y hy ↦ ?_⟩
        cases y with
        | inl j => exact hy
        | inr G =>
          rcases hy.1 with he | ⟨k, he⟩
          · exact he
          · exact (nat_ne_free k F he).elim
    have hs : ({W n x} : Set (Set StrongUltrafilter)).Subsingleton := subsingleton_singleton
    refine ⟨n, hs.anti ?_⟩
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    exact congrArg (W n) (hn y hy.2).symm

/-- A Lindelöf set containing all nonisolated points suffices for disjoint refinement
in a zero-dimensional space. -/
theorem ultra_of_lindelof_part [ZeroDimensionalSpace X] {s : Set X}
    (hs : IsLindelof s) (hi : ∀ x ∉ s, IsOpen {x}) : UltraparacompactSpace X := by
  classical
  constructor
  intro U ho hc
  let A := {v : Set X | IsClopen v ∧ ∃ u ∈ U, v ⊆ u}
  have ha (x : X) : ∃ v ∈ A, x ∈ v := by
    obtain ⟨u, hu, hx⟩ := member hc x
    obtain ⟨v, hv, hxv, hsub⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹_›).exists_subset_of_mem_open
        hx (ho u hu)
    exact ⟨v, ⟨hv, u, hu, hsub⟩, hxv⟩
  obtain ⟨V, hsub, hv, hcov⟩ := hs.elim_countable_subcover_image
    (c := id) (b := A) (fun _ h ↦ h.1.isOpen) (fun x _ ↦ by simpa using ha x)
  by_cases he : Nonempty X
  · obtain ⟨a, hA, _⟩ := ha he.some
    obtain ⟨f, hf⟩ := (hv.insert a).exists_eq_range (insert_nonempty _ _)
    have hfa (n : ℕ) : f n ∈ A := insert_subset hA hsub (hf.symm ▸ mem_range_self n)
    have hdf (n : ℕ) : IsOpen (disjointed f n) := by
      rw [disjointed_apply, Finset.sup_eq_iSup]
      exact (hfa n).1.isOpen.sdiff (isClosed_biUnion_finset fun i _ ↦ (hfa i).1.isClosed)
    have hd : s ⊆ ⋃ n, disjointed f n := by
      rw [iUnion_disjointed]
      intro x hx
      obtain ⟨v, hv', hxv⟩ := mem_iUnion₂.mp (hcov hx)
      obtain ⟨n, rfl⟩ := (show v ∈ range f by rw [← hf]; exact mem_insert_of_mem _ hv')
      exact mem_iUnion.mpr ⟨n, hxv⟩
    let R := (⋃ n, disjointed f n)ᶜ
    let B := range (disjointed f) ∪ (fun x ↦ ({x} : Set X)) '' R
    refine ⟨fun _ ↦ B, fun _ ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
    · rintro _ (⟨n, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact hdf n
      · exact hi x fun h ↦ hx (hd h)
    · refine univ_subset_iff.mp fun x _ ↦ mem_sUnion.mpr ?_
      by_cases hx : x ∈ R
      · exact ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.mp (not_not.mp hx)
        exact ⟨_, Or.inl (mem_range_self n), hn⟩
    · rintro _ (⟨n, rfl⟩ | ⟨x, _, rfl⟩)
      · obtain ⟨u, hu, hfu⟩ := (hfa n).2
        exact ⟨u, hu, (disjointed_le f n).trans hfu⟩
      · obtain ⟨u, hu, hx⟩ := member hc x
        exact ⟨u, hu, singleton_subset_iff.mpr hx⟩
    · rintro _ ⟨(⟨n, rfl⟩ | ⟨y, hy, rfl⟩), hx⟩ _ ⟨(⟨m, rfl⟩ | ⟨z, hz, rfl⟩), hx'⟩
      · by_cases h : n = m
        · rw [h]
        · exact (Set.disjoint_left.mp (disjoint_disjointed f h) hx hx').elim
      · exact (hz (mem_iUnion.mpr ⟨n, mem_singleton_iff.mp hx' ▸ hx⟩)).elim
      · exact (hy (mem_iUnion.mpr ⟨m, mem_singleton_iff.mp hx ▸ hx'⟩)).elim
      · rw [← mem_singleton_iff.mp hx, ← mem_singleton_iff.mp hx']
  · have := not_nonempty_iff.mp he
    exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp,
      univ_subset_iff.mp fun x ↦ isEmptyElim x, by simp⟩, isEmptyElim⟩

/-- Zero-dimensional Lindelöf spaces have disjoint open refinements. -/
theorem ultra_of_zero_lindelof [ZeroDimensionalSpace X] [LindelofSpace X] :
    UltraparacompactSpace X :=
  ultra_of_lindelof_part isLindelof_univ fun _ h ↦ (h trivial).elim

/-- The countable rational subspace contains all nonisolated points. -/
theorem MichaelLine.ultraparacompact : UltraparacompactSpace MichaelLine := by
  apply ultra_of_lindelof_part (s := {x | ¬ Irrational (toReal x)})
  · apply Set.Countable.isLindelof
    apply ((countable_range ((↑) : ℚ → ℝ)).preimage toReal.injective).mono
    intro x hx
    simpa [Irrational] using hx
  · exact fun _ hx ↦ isOpen_singleton (not_not.mp hx)

namespace Refinements

private theorem fibers [DiscreteTopology Y] {U : Set (Set (X × Y))}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    {P : Set (Set X) → Prop}
    (h : ∀ A, (∀ a ∈ A, IsOpen a) → ⋃₀ A = univ → ∃ V, OpenRefinement A V ∧ P V) :
    ∃ V : Y → Set (Set X), OpenRefinement U (⋃ y, (fun v ↦ v ×ˢ {y}) '' V y) ∧
      ∀ y, P (V y) := by
  let f (y : Y) (x : X) := (x, y)
  have hh (y : Y) : ∃ V, OpenRefinement (Set.preimage (f y) '' U) V ∧ P V :=
    h _ (by
      rintro _ ⟨u, hu, rfl⟩
      exact (ho _ hu).preimage (continuous_id.prodMk continuous_const))
      (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  choose V hv hp using hh
  refine ⟨V, ⟨?_, ?_, ?_⟩, hp⟩
  · intro w hw
    obtain ⟨y, v, hv', rfl⟩ := mem_iUnion.mp hw
    exact ((hv y).isOpen _ hv').prod (isOpen_discrete _)
  · refine univ_subset_iff.mp ?_
    rintro ⟨x, y⟩ _
    obtain ⟨v, hv', hx⟩ := member (hv y).cover x
    exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨y, _, hv', rfl⟩, hx, rfl⟩
  · intro w hw
    obtain ⟨y, v, hv', rfl⟩ := mem_iUnion.mp hw
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := (hv y).refines _ hv'
    refine ⟨u, hu, ?_⟩
    rintro ⟨x, z⟩ ⟨hx, hz⟩
    change z = y at hz
    subst z
    exact hsub hx

end Refinements

/-- Disjoint open refinements can be chosen separately on the open fibres. -/
theorem ultra_prod [h : UltraparacompactSpace X] [DiscreteTopology Y] :
    UltraparacompactSpace (X × Y) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := Refinements.fibers ho hc
    (P := fun V ↦ ∀ x, {v ∈ V | x ∈ v}.Subsingleton) (by
      intro A hao hac
      obtain ⟨V, hv, hp⟩ := h.refineCover A hao hac
      exact ⟨V 0, hv 0, hp⟩)
  refine ⟨fun _ ↦ _, fun _ ↦ hv, ?_⟩
  rintro ⟨x, y⟩
  apply ((hp y x).image (fun v ↦ v ×ˢ {y})).anti
  rintro w ⟨hw, hx⟩
  obtain ⟨z, v, hv', rfl⟩ := mem_iUnion.mp hw
  have he : y = z := hx.2
  subst z
  exact ⟨v, ⟨hv', hx.1⟩, rfl⟩

/-- Products with a discrete first factor also preserve ultraparacompactness. -/
theorem ultra_prod_left [DiscreteTopology X] [UltraparacompactSpace Y] :
    UltraparacompactSpace (X × Y) :=
  (Homeomorph.ultra_iff (_root_.Homeomorph.prodComm Y X)).mp ultra_prod

/-- Local countability can be checked inside the open fibres. -/
theorem para_prod [h : ParaLindelofSpace X] [DiscreteTopology Y] :
    ParaLindelofSpace (X × Y) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := Refinements.fibers ho hc
    (P := fun V ↦ ∀ x, ∃ t ∈ 𝓝 x, {v ∈ V | (v ∩ t).Nonempty}.Countable) (by
      intro A hao hac
      obtain ⟨V, hv, hp⟩ := h.refineCover A hao hac
      exact ⟨V 0, hv 0, hp⟩)
  refine ⟨fun _ ↦ _, fun _ ↦ hv, ?_⟩
  rintro ⟨x, y⟩
  obtain ⟨t, ht, hct⟩ := hp y x
  refine ⟨t ×ˢ {y}, prod_mem_nhds ht ((isOpen_discrete _).mem_nhds rfl), ?_⟩
  apply (hct.image (fun v ↦ v ×ˢ {y})).mono
  rintro w ⟨hw, ⟨a,b⟩, ha, hb⟩
  obtain ⟨z, v, hv', rfl⟩ := mem_iUnion.mp hw
  have he : z = y := (show b = z from ha.2).symm.trans hb.2
  subst z
  exact ⟨v, ⟨hv', a, ha.1, hb.1⟩, rfl⟩

/-- An open set containing the closed point of Sierpiński space is the whole space. -/
theorem sierpinski_ultra : UltraparacompactSpace Prop := by
  constructor
  intro U ho hc
  obtain ⟨u, hu, hx⟩ := member hc False
  have he : u = univ := by
    refine univ_subset_iff.mp fun p _ ↦ ?_
    have h : p ⤳ False := by
      rw [specializes_iff_nhds, nhds_false]
      exact le_top
    exact h.mem_open (ho _ hu) hx
  subst u
  refine ⟨fun _ ↦ {univ}, fun _ ↦ ⟨?_, by simp, ?_⟩, fun _ ↦ subsingleton_singleton.anti
    (fun _ h ↦ h.1)⟩
  · simp
  · exact fun _ _ ↦ ⟨_, hu, subset_univ _⟩

/-- The open partitions of Rudin's realcompactification give ultraparacompactness. -/
theorem RudinRealcompactification.ultraparacompact : UltraparacompactSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨p, hp⟩ := exists_open_partition_refinement (fun u : U ↦ (u : Set Space)) (by
    intro x
    obtain ⟨u, hu, hx⟩ := member hc x
    exact ⟨⟨u, hu⟩, hx⟩) (fun u ↦ ho u u.property)
  refine ⟨fun _ ↦ range p.cell, fun _ ↦ ⟨forall_mem_range.mpr p.isOpen,
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, p.mem x⟩, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu⟩ := hp x
    exact ⟨u, u.property, hu⟩
  · rintro x _ ⟨⟨y, rfl⟩, hy⟩ _ ⟨⟨z, rfl⟩, hz⟩
    exact (p.eq_or_disjoint y z).resolve_right fun h ↦ Set.disjoint_left.mp h hy hz

namespace Refinements

/-- In a countably compact set, the stars of finitely many points of a subset cover
that subset. An escaping sequence would have no cluster point. -/
private theorem finite_stars {s : Set X} (hs : IsCountablyCompact s) {d : Set X}
    (hd : d ⊆ s) {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ) :
    ∃ F : Finset X, (∀ x ∈ F, x ∈ d) ∧ ∀ y ∈ d, ∃ x ∈ F, ∃ v ∈ V, x ∈ v ∧ y ∈ v := by
  classical
  by_contra! h
  let T := {F : Finset X // ∀ x ∈ F, x ∈ d}
  choose x hx he using fun F : T ↦ h F.val F.property
  let F : ℕ → T := Nat.rec ⟨∅, by simp⟩ (fun _ t ↦
    ⟨insert (x t) t.val, by
      intro y hy
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact hx _
      · exact t.property y hy⟩)
  have hstep (n : ℕ) : (F (n+1)).val = insert (x (F n)) (F n).val := rfl
  have hmono : Monotone fun n ↦ (F n).val := monotone_nat_of_le_succ fun n ↦ by
    simp only [hstep]
    exact Finset.subset_insert _ _
  have honce (m n : ℕ) (hmn : m < n) (v) (hv : v ∈ V) (hm : x (F m) ∈ v) :
      x (F n) ∉ v := by
    apply he (F n) _ _ v hv hm
    apply hmono (Nat.succ_le_of_lt hmn)
    change x (F m) ∈ (F (m+1)).val
    rw [hstep]
    exact Finset.mem_insert_self _ _
  obtain ⟨a, _, ha⟩ := hs.seq_clusterPt (fun n ↦ x (F n))
    (Eventually.of_forall fun _ ↦ hd (hx _))
  obtain ⟨v, hv, hav⟩ := member hc a
  have hf := ha.frequently ((ho v hv).mem_nhds hav)
  rw [Nat.frequently_atTop_iff_infinite] at hf
  apply hf
  apply Set.Subsingleton.finite
  intro m hm n hn
  exact le_antisymm (le_of_not_gt fun h ↦ honce n m h v hv hn hm)
    (le_of_not_gt fun h ↦ honce m n h v hv hm hn)

/-- Countable order at a suitable stage for each point forces compactness
of every closed countably compact subspace. -/
private theorem compact_of_stages {s : Set X} (hs : IsCountablyCompact s) (hc : IsClosed s)
    (h : CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable) : IsCompact s := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover (insert sᶜ (range U))
    (forall_mem_insert.mpr ⟨hc.isOpen_compl, forall_mem_range.mpr ho⟩) (by
      rw [sUnion_insert, sUnion_range]
      exact eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr fun hx ↦ hu (not_not.mp hx))
  let D (n : ℕ) := {x ∈ s | {v ∈ V n | x ∈ v}.Countable}
  choose F hF hstars using fun n ↦ finite_stars hs (d := D n) (fun _ h ↦ h.1)
    (hv n).isOpen (hv n).cover
  let B := ⋃ n, ⋃ x ∈ F n, {v ∈ V n | x ∈ v}
  have hb : B.Countable := countable_iUnion fun n ↦
    (F n).countable_toSet.biUnion fun x hx ↦ (hF n x hx).2
  have hsub : ∀ v ∈ B, ∃ i, v ⊆ U i := by
    intro v hm
    obtain ⟨n, hn⟩ := mem_iUnion.mp hm
    obtain ⟨x, hx, hv', hxv⟩ := mem_iUnion₂.mp hn
    obtain ⟨_, (rfl | ⟨i, rfl⟩), hsub⟩ := (hv n).refines _ hv'
    · exact (hsub hxv (hF n x hx).1).elim
    · exact ⟨i, hsub⟩
  choose f hf using fun v : B ↦ hsub v v.property
  have := hb.to_subtype
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover (U := fun v ↦ U (f v)) (fun _ ↦ ho _) (by
    intro y hy
    obtain ⟨n, hn⟩ := hp y
    obtain ⟨x, hx, v, hv', hxv, hyv⟩ := hstars n y ⟨hy, hn⟩
    have hm : v ∈ B := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨x, hx, hv', hxv⟩⟩
    exact mem_iUnion.mpr ⟨⟨v, hm⟩, hf ⟨v, hm⟩ hyv⟩)
  refine ⟨t.image f, fun y hy ↦ ?_⟩
  obtain ⟨v, hv', hyv⟩ := mem_iUnion₂.mp (ht hy)
  exact mem_iUnion₂.mpr ⟨f v, Finset.mem_image_of_mem _ hv', hyv⟩

end Refinements

/-- A closed countably compact subset of a meta-Lindelöf space is compact. -/
theorem compact_of_meta [h : MetaLindelofSpace X] {s : Set X} (hc : IsClosed s)
    (hs : IsCountablyCompact s) : IsCompact s := by
  apply Refinements.compact_of_stages hs hc
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- A closed countably compact subset of a submetacompact space is compact. -/
theorem compact_of_submeta [h : SubmetacompactSpace X] {s : Set X} (hc : IsClosed s)
    (hs : IsCountablyCompact s) : IsCompact s := by
  apply Refinements.compact_of_stages hs hc
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

/-- Countably compact meta-Lindelöf spaces are compact. -/
theorem compactSpace_of_meta [MetaLindelofSpace X] [CountablyCompactSpace X] : CompactSpace X :=
  ⟨compact_of_meta isClosed_univ CountablyCompactSpace.isCountablyCompact_univ⟩

/-- Countably compact submetacompact spaces are compact. -/
theorem compactSpace_of_submeta [SubmetacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
  ⟨compact_of_submeta isClosed_univ CountablyCompactSpace.isCountablyCompact_univ⟩

private theorem ordinal_edge {f : OmegaOne → X} (hf : IsClosedEmbedding f) :
    IsClosed (range f) ∧ IsCountablyCompact (range f) ∧ ¬ IsCompact (range f) := by
  refine ⟨hf.isClosed_range, ?_, ?_⟩
  · rw [← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image hf.continuous
  · rw [← image_univ, ← hf.isEmbedding.isCompact_iff]
    exact fun h ↦ OmegaOne.not_compactSpace ⟨h⟩

/-- The closed top edge would have to be compact. -/
theorem DeletedTychonoffPlank.not_meta : ¬ MetaLindelofSpace DeletedTychonoffPlank := by
  intro h
  obtain ⟨hc, hs, hn⟩ := ordinal_edge isClosedEmbedding_mkCoe_infty
  exact hn (compact_of_meta hc hs)

/-- The top edge is closed and countably compact but not compact. -/
theorem DeletedTychonoffPlank.not_submeta : ¬ SubmetacompactSpace DeletedTychonoffPlank := by
  intro h
  obtain ⟨hc, hs, hn⟩ := ordinal_edge isClosedEmbedding_mkCoe_infty
  exact hn (compact_of_submeta hc hs)

/-- A closed plank chart carries a closed copy of the countable ordinals. -/
theorem TychonoffCorkscrew.not_submeta : ¬ SubmetacompactSpace Space := by
  intro h
  obtain ⟨hc, hs, hn⟩ := ordinal_edge
    ((closedEmbedding_chart 0).comp DeletedTychonoffPlank.isClosedEmbedding_mkCoe_infty)
  exact hn (compact_of_submeta hc hs)

/-- The final segment beyond a fixed point is closed and countably compact. -/
theorem OpenLongRay.not_meta : ¬ MetaLindelofSpace OpenLongRay := by
  intro h
  exact not_compactSpace_of_noMaxOrder (X := Ici (r 0))
    (isCompact_iff_compactSpace.mp (compact_of_meta isClosed_Ici (isCountablyCompact_Ici _)))

namespace Pol

private theorem generated_basis {x : Space} {U : Set Space}
    (ho : GenerateOpen (range initial) U) (hx : x ∈ U) :
    ∃ a, x ∈ initial a ∧ initial a ⊆ U := by
  induction ho with
  | basic u hu =>
    obtain ⟨a, rfl⟩ := hu
    exact ⟨a, hx, Subset.rfl⟩
  | univ =>
    obtain ⟨a, ha⟩ := exists_mem_initial x
    exact ⟨a, ha, subset_univ _⟩
  | inter u v _ _ ihu ihv =>
    obtain ⟨a, ha, hu⟩ := ihu hx.1
    obtain ⟨b, hb, hv⟩ := ihv hx.2
    exact ⟨min a b, fun n ↦ lt_min (ha n) (hb n), fun y hy ↦
      ⟨hu (fun n ↦ (hy n).trans_le (min_le_left _ _)),
       hv (fun n ↦ (hy n).trans_le (min_le_right _ _))⟩⟩
  | sUnion S _ ih =>
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, hs⟩ := ih u hu hxu
    exact ⟨a, ha, hs.trans (subset_sUnion_of_mem hu)⟩

/-- Restrict a finite prefix and impose one ordinal bound on all coordinates. -/
private def cylinder {k : ℕ} (p : Fin k → Level) (a : Level) : Set Space :=
  {y ∈ initial a | ∀ i : Fin k, y.coord i = p i}

private theorem local_basis {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ k a, x ∈ initial a ∧ cylinder (fun i : Fin k ↦ x.coord i) a ⊆ U := by
  let : TopologicalSpace Level := ⊥
  have h : U ∈ @nhds Space (induced Space.coord inferInstance ⊓ generateFrom (range initial)) x :=
    ho.mem_nhds hx
  rw [nhds_inf (t₁ := induced Space.coord inferInstance)
    (t₂ := generateFrom (range initial)), mem_inf_iff] at h
  obtain ⟨W, hw, Z, hz, hs⟩ := h
  obtain ⟨_, hw', ⟨A, ha, rfl⟩, hxw⟩ :=
    (@mem_nhds_iff Space (induced Space.coord inferInstance) _ _).mp hw
  obtain ⟨B, hb, hbo, hxb⟩ := (@mem_nhds_iff Space (generateFrom (range initial)) _ _).mp hz
  obtain ⟨a, hxa, hab⟩ := generated_basis hbo hxb
  obtain ⟨I, u, hi, hu⟩ := isOpen_pi_iff.mp ha _ hxw
  obtain ⟨k, hk⟩ := I.finite_toSet.bddAbove
  refine ⟨k+1, a, hxa, fun y hy ↦ hs.symm ▸ (show y ∈ W ∩ Z from ⟨hw' (hu ?_), hb (hab hy.1)⟩)⟩
  intro i hmem
  rw [show y.coord i = x.coord i from hy.2 ⟨i, Nat.lt_succ_of_le (hk hmem)⟩]
  exact (hi i hmem).2

/-- Diagonalise against all stages at once by escaping every bounded collection
of cylinder heights at each successive prefix. -/
private theorem not_stages :
    ¬ CoverRefinable Space (fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable) := by
  classical
  intro h
  obtain ⟨V, hv, hp⟩ := h.refineCover (range initial) (forall_mem_range.mpr isOpen_initial)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨a, ha⟩ := exists_mem_initial x
      exact mem_sUnion.mpr ⟨_, mem_range_self a, ha⟩)
  have : Nonempty Level := ⟨(⊥ : OmegaOne)⟩
  let D (k : ℕ) (p : Fin k → Level) (n : ℕ) := {a | ∃ v ∈ V n, cylinder p a ⊆ v}
  have step (k : ℕ) (p : Fin k → Level) :
      ∃ b : Level, ∀ n, BddAbove (D k p n) → ∀ a ∈ D k p n, a ≤ b := by
    choose! c hc using fun n (hn : BddAbove (D k p n)) ↦ hn
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range c)
    exact ⟨b, fun n hn a ha ↦ (hc n hn ha).trans (hb (mem_range_self n))⟩
  choose f hf using step
  let next (k : ℕ) (g : ∀ j, j < k → Level) := f k (fun i ↦ g i i.isLt)
  let x : Space := ⟨Nat.strongRec (motive := fun _ ↦ Level) next⟩
  obtain ⟨n, hn⟩ := hp x
  have hall : ∀ v ∈ V n, ∃ a, v ⊆ initial a := by
    intro v hv'
    obtain ⟨_, ⟨a, rfl⟩, hsub⟩ := (hv n).refines v hv'
    exact ⟨a, hsub⟩
  choose! c hc using hall
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hn.image c)
  obtain ⟨v, hv', hx⟩ := member (hv n).cover x
  obtain ⟨k, a, hxa, hsub⟩ := local_basis ((hv n).isOpen v hv') hx
  let p : Fin k → Level := fun i ↦ x.coord i
  have hbd : BddAbove (D k p n) := by
    refine ⟨max a b, ?_⟩
    rintro d ⟨w, hw, hwd⟩
    by_contra! hd
    have hxd : x ∈ initial d := fun i ↦ (hxa i).trans ((le_max_left a b).trans_lt hd)
    have hcw : c w ≤ b := hb (mem_image_of_mem c (show w ∈ {w ∈ V n | x ∈ w} from
      ⟨hw, hwd ⟨hxd, fun _ ↦ rfl⟩⟩))
    let y : Space := ⟨fun i ↦ if i = k then b else x.coord i⟩
    have hy : y ∈ cylinder p d := by
      constructor
      · intro i
        by_cases hi : i = k
        · simpa [y, hi] using (le_max_right a b).trans_lt hd
        · simpa [y, hi] using hxd i
      · intro i
        simp [y, p, i.isLt.ne]
    have hlt : y.coord k < c w := hc w hw (hwd hy) k
    exact hcw.not_gt (by simpa [y] using hlt)
  have he : x.coord k = f k p := Nat.strongRec_eq next k
  exact (hxa k).not_ge (he.symm ▸ hf k p n hbd a ⟨v, hv', hsub⟩)

/-- No point-countable refinement of the cover by the initial segments exists. -/
theorem not_meta : ¬ MetaLindelofSpace Space := by
  intro h
  apply not_stages
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- No sequence of refinements of the initial cover can attain finite order everywhere. -/
theorem not_submeta : ¬ SubmetacompactSpace Space := by
  intro h
  apply not_stages
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

end Pol

/-- Short oblique segments from uncountably many centres must meet a single
vertical neighbourhood near the axis. -/
theorem MysiorPlane.not_para : ¬ ParaLindelofSpace MysiorPlane := by
  classical
  intro h
  let U := {u : Set MysiorPlane | IsOpen u ∧ ∀ a b, axis a ∈ u → axis b ∈ u → a = b}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : vertical x = 0
    · refine ⟨basic (horizontal x) 1, ⟨isOpen_basic _ one_pos, fun a b ha hb ↦ ?_⟩, ?_⟩
      · exact ((axis_mem_basic_iff one_pos).mp ha).trans ((axis_mem_basic_iff one_pos).mp hb).symm
      · exact Or.inl ⟨rfl, by rw [hx, abs_zero]; exact one_pos⟩
    · refine ⟨{x}, ⟨isOpen_singleton hx, fun a b ha hb ↦ ?_⟩, rfl⟩
      exact congrArg horizontal ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)
  obtain ⟨V, hv, hp⟩ := h.refineCover U (fun _ h ↦ h.1) hc
  choose W hw haxis using fun x ↦ member (hv 0).cover (axis x)
  have hinj : Function.Injective W := by
    intro a b he
    obtain ⟨u, hu, hsub⟩ := (hv 0).refines _ (hw a)
    exact hu.2 a b (hsub (haxis a)) (hsub (he.symm ▸ haxis b))
  choose r hr hsub using fun x ↦ (hasBasis_axis x).mem_iff.mp
    (((hv 0).isOpen _ (hw x)).mem_nhds (haxis x))
  have count (x : ℝ) : ∃ e : ℝ, 0 < e ∧
      {a | (W a ∩ basic (x+1) e).Nonempty}.Countable := by
    obtain ⟨t, ht, hct⟩ := hp (axis (x+1))
    obtain ⟨e, he, hst⟩ := (hasBasis_axis (x+1)).mem_iff.mp ht
    refine ⟨e, he, (hct.preimage hinj).mono ?_⟩
    rintro a ⟨p, ha, hb⟩
    exact ⟨hw a, p, ha, hst hb⟩
  choose e he hct using count
  let S (n : ℕ) := {x | 1 / (n+1 : ℝ) < e x}
  choose D hd hdct hcl using fun n ↦ exists_countable_subset_mem_closure_inter_Ici (S n)
  apply not_countable_univ (α := ℝ)
  apply (countable_iUnion fun n ↦ (hdct n).biUnion fun x _ ↦ (hct x).insert x).mono
  intro a _
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (he a)
  let δ := min (r a) (1 / (n+1 : ℝ))
  have hdpos : 0 < δ := lt_min (hr a) (by positivity)
  obtain ⟨x, hx, hxd, hax⟩ := mem_closure_iff.mp (hcl n a hn)
    (Iio (a + δ)) isOpen_Iio (lt_add_of_pos_right _ hdpos)
  refine mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨x, hxd, ?_⟩⟩
  rcases (show a ≤ x from hax).eq_or_lt with hax | hax
  · exact Or.inl hax
  · have hlt : x - a < δ := by linarith [show x < a + δ from hx]
    have ht : 0 < x - a := sub_pos.mpr hax
    refine Or.inr ⟨point (x+1) (x-a),
      hsub a (Or.inr (Or.inl ⟨?_, ht, hlt.trans_le (min_le_left _ _)⟩)),
      Or.inl ⟨rfl, ?_⟩⟩
    · change x + 1 = a + 1 + (x-a)
      ring
    · change |x-a| < e x
      rw [abs_of_pos ht]
      exact (hlt.trans_le (min_le_right _ _)).trans (hd n hxd)

end TopologyByExample
