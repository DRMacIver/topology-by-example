/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Crossing.Suslinian
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Light maps on closed subspaces and path connected neighbourhoods

A monotone projection detecting a light map on a closed set embeds that set.
For real maps with countable level sets at a dense set of heights, the intermediate
value theorem also gives a countable set meeting every nondegenerate continuum.
These two observations apply to individual fibres, with no requirement that
the height functions vary continuously from one fibre to another.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Crossing

variable {X : Type} [TopologicalSpace X]

private theorem preconnected_trace {F K : Set X} (h : K ⊆ F) (hc : IsPreconnected K) :
    IsPreconnected ((Subtype.val : F → X) ⁻¹' K) := by
  rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_inter_range,
    Subtype.range_coe, inter_eq_self_of_subset_left h]
  exact hc

/-- In a locally connected perfectly normal compact space, any closed subset
admitting a light map into a second-countable Hausdorff space has a countable base. -/
theorem secondCountable_of_light [CompactSpace X] [PerfectlyNormalSpace X]
    [LocallyConnectedSpace X] {F : Set X} (hF : IsClosed F)
    {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z] [T2Space Z]
    {g : F → Z} (hg : Continuous g) (hl : ∀ r, IsTotallyDisconnected (g ⁻¹' {r})) :
    SecondCountableTopology F := by
  obtain ⟨B, cb, -, hb⟩ := exists_countable_basis Z
  let : Countable B := cb.to_subtype
  choose U ho he using fun V : B ↦
    isOpen_induced_iff.mp ((hb.isOpen V.property).preimage hg)
  obtain ⟨q, hq, hc, hs⟩ := monotone_projection (insert Fᶜ (range U))
    ((countable_range _).insert _) (by
      rintro _ (rfl | ⟨V, rfl⟩)
      · exact hF.isOpen_compl
      · exact ho V)
  have ref (a b : F) (e : q a = q b) : g a = g b := by
    by_contra hn
    obtain ⟨V, hv, ha, hsub⟩ := hb.exists_subset_of_mem_open
      (show g a ∈ ({g b}ᶜ : Set Z) from hn) isClosed_singleton.isOpen_compl
    have he' (x : F) : x.val ∈ U ⟨V, hv⟩ ↔ g x ∈ V :=
      Set.ext_iff.mp (he ⟨V, hv⟩) x
    exact hsub ((he' b).mp (hs _ (mem_insert_of_mem _ (mem_range_self ⟨V, hv⟩))
      a b e ((he' a).mpr ha))) rfl
  have hinj : Function.Injective (fun a : F ↦ q a.val) := by
    intro a b e
    have hsub : q ⁻¹' {q a.val} ⊆ F := by
      intro x hx
      by_contra hn
      exact hs _ (mem_insert _ _) x a.val hx hn a.property
    exact hl (g a) _ (fun x hx ↦ ref x a hx) (preconnected_trace hsub (hc _)) rfl (Eq.symm e)
  let : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  exact ((hq.comp continuous_subtypeVal).isClosedEmbedding hinj).isEmbedding.secondCountableTopology

/-- Mark the inverse image of a prescribed countable dense set of heights. If
each selected level is countable and the function is light, there are countably
many marks and they meet every nontrivial connected subset. -/
theorem countable_meeting_of_light {Z : Type*} [TopologicalSpace Z] {g : Z → ℝ}
    (hg : Continuous g) (hl : ∀ r, IsTotallyDisconnected (g ⁻¹' {r}))
    {S : Set ℝ} (cs : S.Countable) (ds : Dense S) (hs : ∀ r ∈ S, (g ⁻¹' {r}).Countable) :
    (g ⁻¹' S).Countable ∧ ∀ K : Set Z, IsPreconnected K → K.Nontrivial →
      (g ⁻¹' S ∩ K).Nonempty := by
  rw [← biUnion_preimage_singleton]
  refine ⟨cs.biUnion hs, ?_⟩
  intro K hc hn
  have hex : ∃ a ∈ K, ∃ b ∈ K, g a < g b := by
    by_contra! h
    obtain ⟨x, hx⟩ := hn.nonempty
    exact hn.not_subsingleton (hl (g x) K
      (fun z hz ↦ le_antisymm (h x hx z hz) (h z hz x hx)) hc)
  obtain ⟨a, ha, b, hb, he⟩ := hex
  obtain ⟨r, hr, h₁, h₂⟩ := ds.exists_between he
  obtain ⟨x, hx, e⟩ := hc.intermediate_value ha hb hg.continuousOn
    (show r ∈ Icc (g a) (g b) from ⟨h₁.le, h₂.le⟩)
  exact ⟨x, mem_biUnion hr (show x ∈ g ⁻¹' {r} from e), hx⟩

/-- A light real function with countable level sets on a dense set admits a
countable set meeting every nontrivial connected subset. -/
theorem exists_countable_meeting_of_light {Z : Type*} [TopologicalSpace Z] {g : Z → ℝ}
    (hg : Continuous g) (hl : ∀ r, IsTotallyDisconnected (g ⁻¹' {r}))
    (hd : Dense {r | (g ⁻¹' {r}).Countable}) :
    ∃ D : Set Z, D.Countable ∧ ∀ K : Set Z, IsPreconnected K → K.Nontrivial →
      (D ∩ K).Nonempty := by
  obtain ⟨S, hs, cs, ds⟩ := hd.exists_countable_dense_subset
  exact ⟨g ⁻¹' S, countable_meeting_of_light hg hl cs ds fun _ hr ↦ hs hr⟩

/-- A countable subset meeting all nondegenerate subcontinua. -/
@[expose] def HasCountableTransversal (F : Set X) : Prop :=
  ∃ D : Set X, D ⊆ F ∧ D.Countable ∧ ∀ K : Set X, K ⊆ F → IsCompact K →
    IsConnected K → K.Nontrivial → (D ∩ K).Nonempty

/-- A light real function whose level sets are countable at a dense set
of heights gives a countable transversal. -/
theorem HasCountableTransversal.of_light {F : Set X} {g : F → ℝ} (hg : Continuous g)
    (hl : ∀ r, IsTotallyDisconnected (g ⁻¹' {r}))
    (hd : Dense {r | (g ⁻¹' {r}).Countable}) : HasCountableTransversal F := by
  obtain ⟨D, cd, hit⟩ := exists_countable_meeting_of_light hg hl hd
  refine ⟨Subtype.val '' D, Subtype.coe_image_subset _ _, cd.image _, ?_⟩
  rintro K hs - hc ⟨a, ha, b, hb, hn⟩
  obtain ⟨x, hx, hmem⟩ := hit _ (preconnected_trace hs hc.isPreconnected)
    ⟨⟨a, hs ha⟩, ha, ⟨b, hs hb⟩, hb, fun e ↦ hn (congrArg Subtype.val e)⟩
  exact ⟨x.val, mem_image_of_mem _ hx, hmem⟩

/-- Countable transversals within individual fibres ensure the Suslinian condition. -/
theorem HasSuslinianFibres.of_countable_transversals {Y : Type*} {p : X → Y}
    (h : ∀ y, HasCountableTransversal (p ⁻¹' {y})) : HasSuslinianFibres p := by
  intro y 𝒞 h𝒞 hd
  obtain ⟨D, -, cd, hit⟩ := h y
  let : Countable D := cd.to_subtype
  have hex (K : 𝒞) : ∃ x : D, x.val ∈ K.val := by
    obtain ⟨hs, hk, hc, hn⟩ := h𝒞 K.val K.property
    obtain ⟨x, hx, hmem⟩ := hit _ hs hk hc hn
    exact ⟨⟨x, hx⟩, hmem⟩
  choose f hf using hex
  apply countable_coe_iff.mp
  apply Function.Injective.countable (f := f)
  intro A B he
  by_contra hn
  exact disjoint_left.mp (hd A.property B.property (fun e ↦ hn (Subtype.ext e)))
    (hf A) (he.symm ▸ hf B)

variable [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X] [LocallyConnectedSpace X]

/-- A closed subset with a countable transversal has a countable base in a
locally connected perfectly normal compact Hausdorff space. -/
theorem HasCountableTransversal.secondCountable {F : Set X} (h : HasCountableTransversal F)
    (hF : IsClosed F) : SecondCountableTopology F := by
  obtain ⟨D, -, cd, hit⟩ := h
  let A (x : X) := ({x} : Set X)ᶜ
  obtain ⟨q, hq, hc, hs⟩ := monotone_projection (insert Fᶜ (A '' D))
    ((cd.image _).insert _) (by
      rintro _ (rfl | ⟨x, -, rfl⟩)
      · exact hF.isOpen_compl
      · exact isClosed_singleton.isOpen_compl)
  refine (inducing_singletons hq hq.isClosedMap (S := F) ?_).secondCountableTopology
  intro x hx z e
  by_contra hn
  have hsub : q ⁻¹' {q x} ⊆ F := by
    intro a ha
    by_contra ha'
    exact hs _ (mem_insert _ _) a x ha ha' hx
  obtain ⟨a, ha, he⟩ := hit _ hsub (isClosed_singleton.preimage hq).isCompact
    ⟨⟨x, rfl⟩, hc _⟩ ⟨z, e, x, rfl, hn⟩
  have hpt (b) (hb : q b = q x) : b = a := by
    by_contra hba
    exact hs _ (mem_insert_of_mem _ (mem_image_of_mem A ha))
      b a (hb.trans (Eq.symm he)) hba rfl
  exact hn ((hpt z e).trans (hpt x rfl).symm)

variable {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] {p : X → Y}

/-- Under open colouring, a countable transversal for each fibre suffices
for local path connectedness of the source. -/
theorem locallyPathConnectedSpace_of_countable_transversals (oca : SetTheory.OCA)
    (hp : Continuous p) (h : ∀ y, HasCountableTransversal (p ⁻¹' {y})) :
    LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_of_suslinian_subcontinua oca hp
    (.of_countable_transversals h) ?_
  intro y K hk _ _
  let : SecondCountableTopology ↥(p ⁻¹' {y}) :=
    (h y).secondCountable (isClosed_singleton.preimage hp)
  exact (IsEmbedding.inclusion hk).secondCountableTopology

/-- Open colouring suffices for local path connectedness if each fibre has a
light real function with countable level sets at a dense set of heights. -/
theorem locallyPathConnectedSpace_of_light_heights (oca : SetTheory.OCA) (hp : Continuous p)
    (h : ∀ y, ∃ g : ↥(p ⁻¹' {y}) → ℝ, Continuous g ∧
      (∀ r, IsTotallyDisconnected (g ⁻¹' {r})) ∧ Dense {r | (g ⁻¹' {r}).Countable}) :
    LocallyPathConnectedSpace X := by
  apply locallyPathConnectedSpace_of_countable_transversals oca hp
  intro y
  obtain ⟨g, hg, hl, hd⟩ := h y
  exact .of_light hg hl hd

/-- Each fibre may separately admit a countable-to-one continuous map to the line. -/
theorem locallyPathConnectedSpace_of_countable_heights (oca : SetTheory.OCA) (hp : Continuous p)
    (h : ∀ y, ∃ g : ↥(p ⁻¹' {y}) → ℝ, Continuous g ∧ ∀ r, (g ⁻¹' {r}).Countable) :
    LocallyPathConnectedSpace X := by
  apply locallyPathConnectedSpace_of_light_heights oca hp
  intro y
  obtain ⟨g, hg, hc⟩ := h y
  exact ⟨g, hg, fun r ↦ (hc r).isTotallyDisconnected, dense_univ.mono fun r _ ↦ hc r⟩

end TopologyByExample.Crossing
