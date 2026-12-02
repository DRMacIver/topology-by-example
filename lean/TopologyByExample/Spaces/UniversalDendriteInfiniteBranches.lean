/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniversalDendriteBranchCuts
public import TopologyByExample.Spaces.UniversalDendriteSubcontinua

/-!
# Countably infinite branching on a continuumwise-dense set

Repeated attachments at a retained port give infinitely many distinct connected
components after that point is removed. Local connectedness and separability
give the matching countable bound. Every nondegenerate subcontinuum contains
one of these retained ports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- Times at which an actual new interval is attached at the given limit point. -/
def centerTimes (c : Space) : Set ℕ := {n | armCenter n = c}

/-- A retained rational port is the center of infinitely many actual attachments. -/
theorem infinite_centerTimes (k i : ℕ) :
    (centerTimes (retained k ((stage k).port i))).Infinite := by
  apply infinite_of_not_bddAbove
  rintro ⟨N, hN⟩
  obtain ⟨n, hn, hc⟩ := armCenter_at_retained_port k i (N + 1)
  have hnN := hN hc
  omega

/-- An arm tip differs from the center at which that arm was attached. -/
theorem armTip_ne_center {c : Space} (n : centerTimes c) : armTip n.val ≠ c := by
  intro he
  have hn : armCenter n.val = c := n.property
  have hc := pointBoundary_armRegion n.val
  rw [hn] at hc
  exact hc.not_mem (Eq.mp (congrArg (fun x : Space ↦ x ∈ armRegion n.val) he)
    (armTip_mem_armRegion n.val))

/-- The component of a retained arm tip in the puncture at its common center. -/
def tipComponent (c : Space) (n : centerTimes c) : ConnectedComponents ({c}ᶜ : Set Space) :=
  ConnectedComponents.mk ⟨armTip n.val, armTip_ne_center n⟩

/-- Distinct arms at a common center give distinct components of its puncture. -/
theorem injective_tipComponent (c : Space) : Function.Injective (tipComponent c) := by
  intro m n he
  apply Subtype.ext
  by_contra hmn
  have hn : armCenter n.val = c := n.property
  have hcut := pointBoundary_armRegion n.val
  rw [hn] at hcut
  have hconn : (⟨armTip m.val, armTip_ne_center m⟩ : ({c}ᶜ : Set Space)) ∈
      connectedComponent (⟨armTip n.val, armTip_ne_center n⟩ : ({c}ᶜ : Set Space)) :=
    ConnectedComponents.coe_eq_coe'.mp he
  have hmN : armTip m.val ∈ armRegion n.val :=
    hcut.isClopen_puncture.connectedComponent_subset (armTip_mem_armRegion n.val) hconn
  have hdis : Disjoint (armRegion m.val) (armRegion n.val) := by
    rcases lt_or_gt_of_ne hmn with hlt | hlt
    · exact disjoint_armRegion_of_lt hlt (m.property.trans n.property.symm)
    · exact (disjoint_armRegion_of_lt hlt (n.property.trans m.property.symm)).symm
  exact disjoint_left.mp hdis (armTip_mem_armRegion m.val) hmN

/-- Removing a retained rational port leaves infinitely many connected components. -/
theorem infinite_components_at_port (k i : ℕ) :
    Infinite (ConnectedComponents ({retained k ((stage k).port i)}ᶜ : Set Space)) := by
  let : Infinite (centerTimes (retained k ((stage k).port i))) :=
    infinite_coe_iff.mpr (infinite_centerTimes k i)
  exact Infinite.of_injective (tipComponent _) (injective_tipComponent _)

/-- Every puncture of the constructed dendrite has at most countably many components. -/
theorem countable_components (c : Space) : Countable (ConnectedComponents ({c}ᶜ : Set Space)) :=
  countable_puncture_components c

/-- Retained rational ports have countably infinitely many complementary components. -/
theorem countably_infinite_components_at_port (k i : ℕ) :
    Countable (ConnectedComponents ({retained k ((stage k).port i)}ᶜ : Set Space)) ∧
      Infinite (ConnectedComponents ({retained k ((stage k).port i)}ᶜ : Set Space)) :=
  ⟨countable_components _, infinite_components_at_port k i⟩

/-- Every nondegenerate subcontinuum contains a point with countably infinite branching. -/
theorem subcontinuum_contains_infinite_order_point {C : Set Space} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hCn : ¬C.Subsingleton) :
    ∃ c ∈ C, Countable (ConnectedComponents ({c}ᶜ : Set Space)) ∧
      Infinite (ConnectedComponents ({c}ᶜ : Set Space)) := by
  obtain ⟨c, hc, hport⟩ := retainedPorts_meets_subcontinuum hCc hC hCn
  obtain ⟨k, i, rfl⟩ := mem_iUnion.mp hport
  exact ⟨_, hc, countably_infinite_components_at_port k i⟩

end TopologyByExample.UniversalDendriteConstruction
