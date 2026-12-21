/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Sheets.Base
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.GenericPoints
public import Mathlib.Topology.Baire.Lemmas
import TopologyByExample.Theorems.DenseInjectiveSequence

/-!
# Neighbourhoods and separation in the space of sheets

Each original point is under at least two sheets. Thus the interior of
the closure of a set in one sheet never acquires an original point.
This allows regular open neighbourhoods to be taken inside that sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Sheets

open Space

variable (A : FibreChain.Data)

instance : Nontrivial (Space A) := (oldEmbedding A).injective.nontrivial

/-- Every closed set contains the projections of its points. Separate
two disjoint closed sets on the original metrizable space and lift. -/
theorem normal : NormalSpace (Space A) where
  normal K L hk hl hd := by
    let : MetricSpace A.carrier := metrizableSpaceMetric A.carrier
    obtain ⟨U, V, hu, hv, hku, hlv, h⟩ := normal_separation
      (hk.preimage (oldEmbedding A).continuous) (hl.preimage (oldEmbedding A).continuous)
      (hd.preimage old)
    exact ⟨_, _, hu.preimage (continuous_p A), hv.preimage (continuous_p A),
      fun z hz ↦ hku ((specializes_old z).mem_closed hk hz),
      fun z hz ↦ hlv ((specializes_old z).mem_closed hl hz), h.preimage p⟩

/-- A focal point would project to a common specialisation in the base. -/
theorem noFocal : ¬HasFocalPoint (Space A) := by
  rintro ⟨z, hz⟩
  obtain ⟨x, hx⟩ := exists_ne (p z)
  exact hx ((hz (old x)).map (continuous_p A)).eq

/-- The open sheets separate their points from all other layers. -/
theorem t0 : T0Space (Space A) := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  have hmem (i : Label A) :=
    inseparable_iff_forall_isOpen.mp h _ (copyEmbedding i).isOpen_range
  cases x <;> cases y
  · exact congrArg old ((oldEmbedding A).isInducing.inseparable_iff.mp h).eq
  · rename_i x j t
    obtain ⟨_, he⟩ := (hmem j).mpr (mem_range_self t)
    cases he
  · rename_i i t y
    obtain ⟨_, he⟩ := (hmem i).mp (mem_range_self t)
    cases he
  · rename_i i t j u
    obtain ⟨_, he⟩ := (hmem i).mp (mem_range_self t)
    have hij := (copy.inj he).1
    subst j
    exact congrArg (copy i) ((copyEmbedding i).isInducing.inseparable_iff.mp h).eq

/-- An isolated point would project to an isolated point in the connected base. -/
theorem noIsolated : ¬HasIsolatedPoint (Space A) := by
  rintro ⟨⟨z, hz⟩⟩
  exact not_isOpen_singleton_of_preconnected (p z) (by simpa using open_p A _ hz)

private theorem connected_preimage {U : Set A.carrier} (hc : IsConnected U) :
    IsConnected (p ⁻¹' U : Set (Space A)) := by
  obtain ⟨⟨x, hx⟩, hp⟩ := hc
  refine ⟨⟨old x, hx⟩, isPreconnected_closed_iff.mpr ?_⟩
  rintro F G hf hg hcov ⟨z, hz, hzf⟩ ⟨w, hw, hwg⟩
  obtain ⟨y, hy, hyf, hyg⟩ := isPreconnected_closed_iff.mp hp
    (old ⁻¹' F) (old ⁻¹' G) (hf.preimage (oldEmbedding A).continuous)
    (hg.preimage (oldEmbedding A).continuous) (fun a ha ↦ hcov (a := old a) ha)
    ⟨p z, hz, (specializes_old z).mem_closed hf hzf⟩
    ⟨p w, hw, (specializes_old w).mem_closed hg hwg⟩
  exact ⟨old y, hy, hyf, hyg⟩

/-- Every added point is connected to the original space by specialisation. -/
theorem connectedSpace : ConnectedSpace (Space A) := by
  apply connectedSpace_iff_univ.mpr
  exact connected_preimage A isConnected_univ

/-- Pullbacks of connected open neighbourhoods suffice at the original points.
On a sheet use local connectedness of its open domain. -/
theorem locallyConnected : LocallyConnectedSpace (Space A) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun z W hw ↦ ?_
  obtain ⟨V, hvw, hv, hz⟩ := mem_nhds_iff.mp hw
  cases z with
  | old x =>
    obtain ⟨U, hU, ho, hx, hc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x (old ⁻¹' V)
        (hv.1.mem_nhds hz)
    exact ⟨p ⁻¹' U, fun y hy ↦ hvw (hv.2.2 y (hU hy)), ho.preimage (continuous_p A), hx,
      connected_preimage A hc⟩
  | copy i x =>
    have : LocallyConnectedSpace (dom i) := (open_dom i).locallyConnectedSpace
    obtain ⟨U, hU, ho, hx, hc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x (copy i ⁻¹' V)
        ((hv.2.1 i).mem_nhds hz)
    exact ⟨copy i '' U, (image_subset_iff.mpr hU).trans hvw, (copyEmbedding i).isOpenMap _ ho,
      mem_image_of_mem _ hx, hc.image _ (copyEmbedding i).continuous.continuousOn⟩

/-- A countable base on the ground space and one on each of countably many sheets suffice. -/
theorem secondCountable : SecondCountableTopology (Space A) := by
  have : SecondCountableTopology A.carrier := secondCountableTopology_of_metrizable _
  let B : Set (Set (Space A)) := (Set.preimage p '' countableBasis A.carrier) ∪
    ⋃ i : Label A, Set.image (copy i) '' countableBasis (dom i)
  have hc : B.Countable := ((countable_countableBasis _).image _).union
    (countable_iUnion fun _ ↦ (countable_countableBasis _).image _)
  refine IsTopologicalBasis.secondCountableTopology ?_ hc
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ (⟨U, hu, rfl⟩ | h)
    · exact ((isBasis_countableBasis _).isOpen hu).preimage (continuous_p A)
    · obtain ⟨i, U, hu, rfl⟩ := mem_iUnion.mp h
      exact (copyEmbedding i).isOpenMap _ ((isBasis_countableBasis _).isOpen hu)
  · intro z U hz hu
    cases z with
    | old x =>
      obtain ⟨V, hv, hx, hs⟩ := (isBasis_countableBasis A.carrier).exists_subset_of_mem_open
        (show x ∈ old ⁻¹' U from hz) hu.1
      exact ⟨p ⁻¹' V, Or.inl (mem_image_of_mem _ hv), hx, fun y hy ↦ hu.2.2 y (hs hy)⟩
    | copy i x =>
      obtain ⟨V, hv, hx, hs⟩ := (isBasis_countableBasis (dom i)).exists_subset_of_mem_open
        (show x ∈ copy i ⁻¹' U from hz) (hu.2.1 i)
      exact ⟨copy i '' V, Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hv⟩),
        mem_image_of_mem _ hx, image_subset_iff.mpr hs⟩

variable {A}

private theorem copy_closure {i j : Label A} {t : dom j} {V : Set (dom i)}
    (h : copy j t ∈ closure (copy i '' V)) : i = j := by
  obtain ⟨_, ⟨_, rfl⟩, _, _, he⟩ := mem_closure_iff.mp h _
    (copyEmbedding j).isOpen_range (mem_range_self t)
  exact (copy.inj he).1

private theorem shrink_copy {i : Label A} {x : dom i} {U : Set (Space A)}
    (hu : IsOpen U) (hx : copy i x ∈ U) :
    ∃ V, IsOpen V ∧ copy i x ∈ V ∧ interior (closure V) ⊆ U := by
  obtain ⟨V, ⟨hv, ho⟩, hs⟩ := (hasBasis_opens_closure x).mem_iff.mp
    ((hu.2.1 i).mem_nhds hx)
  refine ⟨_, (copyEmbedding i).isOpenMap _ ho, mem_image_of_mem _ hv, ?_⟩
  intro z hz
  cases z with
  | old y =>
    obtain ⟨j, k, hj, hk, hne⟩ := two_labels y
    have label (l : Label A) (hl : y ∈ dom l) : i = l :=
      copy_closure (t := ⟨y, hl⟩) (interior_subset
        ((specializes_old (copy l ⟨y, hl⟩)).mem_open isOpen_interior hz))
    exact (hne ((label j hj).symm.trans (label k hk))).elim
  | copy j y =>
    have he := copy_closure (interior_subset hz)
    subst j
    apply hs
    rw [(copyEmbedding i).isEmbedding.closure_eq_preimage_closure_image]
    exact (show copy i y ∈ closure (copy i '' V) from interior_subset hz)

variable (A)

/-- Each old point is under two distinct sheets. Thus regularising an open subset of
one sheet adds no original points. -/
theorem semiregular : SemiregularSpace (Space A) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hr ↦ hr.isOpen) ?_)
  intro z U hz hu
  have small : ∃ V, IsOpen V ∧ z ∈ V ∧ interior (closure V) ⊆ U := by
    cases z with
    | copy i x => exact shrink_copy hu hz
    | old x =>
      obtain ⟨V, ⟨hv, ho⟩, hs⟩ := (hasBasis_opens_closure x).mem_iff.mp (hu.1.mem_nhds hz)
      refine ⟨p ⁻¹' V, ho.preimage (continuous_p A), hv, fun y hy ↦ hu.2.2 y ?_⟩
      exact hs ((continuous_p A).closure_preimage_subset V (interior_subset hy))
  obtain ⟨V, hv, hx, hs⟩ := small
  exact ⟨_, isRegularOpen_interior_closure V, interior_maximal subset_closure hv hx, hs⟩

private theorem meets_sheet {U : Set (Space A)} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ i : Label A, (copy i ⁻¹' U).Nonempty := by
  obtain ⟨z, hz⟩ := hn
  cases z with
  | copy i x => exact ⟨i, x, hz⟩
  | old x =>
    obtain ⟨i, _, hi, _⟩ := two_labels x
    exact ⟨i, ⟨x, hi⟩, hu.2.2 _ hz⟩

/-- The Baire property descends under the open projection. Conversely, every nonempty
open set meets a sheet, an open copy of an open subspace of the base. -/
theorem baire_iff : BaireSpace (Space A) ↔ BaireSpace A.carrier := by
  constructor
  · intro h
    have hq : IsOpenQuotientMap (p (A := A)) :=
      ⟨fun x ↦ ⟨old x, rfl⟩, continuous_p A, open_p A⟩
    exact hq.baireSpace
  · intro h
    refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
    obtain ⟨i, hi⟩ := meets_sheet A hu hn
    have : BaireSpace (dom i) := (open_dom i).baireSpace
    have hden : Dense (⋂ n, copy i ⁻¹' f n) :=
      dense_iInter_of_isOpen_nat (fun n ↦ (ho n).2.1 i)
        fun n ↦ (hd n).preimage (copyEmbedding i).isOpenMap
    obtain ⟨x, hx, hx'⟩ := hden.inter_open_nonempty _ (hu.2.1 i) hi
    exact ⟨copy i x, hx, mem_iInter.mpr fun n ↦ mem_iInter.mp hx' n⟩

end TopologyByExample.Sheets
