/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedFanWedge
public import TopologyByExample.Theorems.KnasterQuotientLindelof
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019

/-!
# A marked wedge of quotient fans with rational labels

The rational coordinate makes each arm meagre. Images of the basic open
sets before identification still give a network, even with the extra
convergence condition on the marks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedRationalFan

/-- A single quotient fan with rational labels. -/
abbrev Base := KnasterQuotient.Space ℚ

instance : Nontrivial Base := (KnasterQuotient.section_closed (X := ℚ)).injective.nontrivial
private instance : T1Space Base := KnasterQuotient.t1
private instance : NormalSpace Base := KnasterQuotient.normal_hereditary
private instance : ConnectedSpace Base :=
  { KnasterQuotient.dispersion (X := ℚ) with toNonempty := inferInstance }
private instance : FrechetUrysohnSpace Base := KnasterQuotient.frechet_first

/-- The dispersion point of the quotient fan. -/
def center : Base := (KnasterQuotient.dispersion (X := ℚ)).exists_point.choose

/-- A marked point away from the tip. -/
def label : Base := (exists_ne center).choose

/-- Impose ordinary convergence of the marked points to the tip. -/
abbrev Space := MarkedFanWedge.Space false center label

/-- The wedge is regular. -/
theorem regular : RegularSpace Space := inferInstance

/-- Points are closed. -/
theorem t1 : T1Space Space := inferInstance

/-- Removing the tip leaves a totally disconnected space. -/
theorem dispersion : HasDispersionPoint Space :=
  MarkedFanWedge.dispersion (KnasterQuotient.dispersion (X := ℚ)).exists_point.choose_spec

/-- Sequential closure detects closed sets. -/
theorem sequential : SequentialSpace Space := MarkedFanWedge.sequential

/-- The marks force a second stage of sequential closure. -/
theorem not_frechet : ¬FrechetUrysohnSpace Space := by
  apply MarkedFanWedge.not_frechet (exists_ne center).choose_spec
  intro h
  change IsOpen ({label} : Set Base) at h
  have he := IsClopen.eq_univ ⟨isClosed_singleton,h⟩ (singleton_nonempty _)
  obtain ⟨y,hy⟩ := exists_ne label
  exact hy (show y ∈ ({label} : Set Base) by rw [he]; trivial)

/-- The meagre quotient fans cover the wedge. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  have hm : IsMeagre (univ : Set Base) := by
    apply KnasterQuotient.meagre
    rw [← iUnion_of_singleton ℚ]
    exact isMeagre_iUnion fun x ↦
      (isClosed_singleton.isNowhereDense_iff.2 (interior_singleton x)).isMeagre
  refine (isMeagre_iUnion fun i ↦ (MarkedFanWedge.embedding
    (c := false) (x := center) (z := label) i).isInducing.isMeagre_image hm).mono ?_
  intro p _
  obtain ⟨i,y,rfl⟩ := MarkedFanWedge.all_arms p
  exact mem_iUnion.mpr ⟨i, y, mem_univ _, rfl⟩

/-- Images of basic open sets in the products give a countable network. -/
theorem network : CountableNetwork Space := by
  let f (i : ℕ) : ℚ × KnasterKuratowskiFan → Space :=
    MarkedFanWedge.arm i ∘ Collapse.mk (KnasterQuotient.fibre ℚ)
  have hf (i : ℕ) : Continuous (f i) :=
    (MarkedFanWedge.cont i).comp Collapse.continuous_mk
  obtain ⟨B,hc,_,hb⟩ := exists_countable_basis (ℚ × KnasterKuratowskiFan)
  refine ⟨⋃ i, Set.image (f i) '' B, countable_iUnion fun i ↦ hc.image _, ?_⟩
  intro p U ho hp
  obtain ⟨i,y,rfl⟩ := MarkedFanWedge.all_arms p
  obtain ⟨a,rfl⟩ := Collapse.surjective_mk y
  obtain ⟨s,hs,ha,hu⟩ := hb.exists_subset_of_mem_open
    (show a ∈ f i ⁻¹' U from hp) (ho.preimage (hf i))
  exact ⟨_, mem_iUnion.mpr ⟨i,mem_image_of_mem _ hs⟩, mem_image_of_mem _ ha,
    image_subset_iff.mpr hu⟩

end TopologyByExample.MarkedRationalFan
