/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsSize
public import TopologyByExample.Spaces.DiamondRowsClosures
public import TopologyByExample.Theorems.PiBases

/-!
# Uncountable local π-character in every nonempty power

Outside the closure of the union of the countable open sets, every local
π-base projects to uncountable sets after restriction to a neighbourhood.
A single column can split countably many such sets simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

namespace Construction

variable (C : Construction)

/-- The union of the countable open sets is countable. -/
theorem small_open_union :
    (⋃₀ {U : Set C.Space | IsOpen U ∧ U.Countable}).Countable := by
  have := C.hereditarilyLindelof
  let B := {U : Set C.Space | IsOpen U ∧ U.Countable}
  have hl := HereditarilyLindelofSpace.isLindelof (⋃₀ B)
  obtain ⟨D, hd, hh⟩ := hl.elim_countable_subcover (fun b : B ↦ b.val)
    (fun b ↦ b.property.1) (by
      intro x hx
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
      exact mem_iUnion.mpr ⟨⟨U, hu⟩, hx⟩)
  exact (hd.biUnion fun b _ ↦ b.property.2).mono hh

/-- In each nonempty power there is a point without a countable local π-base. -/
theorem not_pi (J : Type) [Nonempty J] : ¬ CountablePiCharacter (J → C.Space) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  have : Uncountable C.Space := C.matched.uncountable
  let U := ⋃₀ {V : Set C.Space | IsOpen V ∧ V.Countable}
  let W := (closure U)ᶜ
  have hw : IsOpen W := isClosed_closure.isOpen_compl
  obtain ⟨x, -, hx⟩ := not_subset.mp (fun hh ↦
    not_countable_univ ((C.countable_closure C.small_open_union).mono hh))
  let p := fun z : J → C.Space ↦ z j
  have ho : IsOpenMap p := isOpenMap_eval j
  intro hc
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := hc.out (fun _ ↦ x)
  let D := {V ∈ B | V ⊆ p ⁻¹' W}
  have hd : D.Countable := hn.mono (fun _ h ↦ h.1)
  have hu (V) (hv : V ∈ D) : ¬ (p '' V).Countable := by
    intro h
    obtain ⟨z, hz⟩ := (hb V hv.1).2
    exact hv.2 hz (subset_closure (mem_sUnion.mpr
      ⟨_, ⟨ho V (hb V hv.1).1, h⟩, mem_image_of_mem p hz⟩))
  have hl := hd.biUnion fun V hv ↦ (C.missing (hu V hv) false).union (C.missing (hu V hv) true)
  obtain ⟨i, -, hi⟩ := not_subset.mp (fun h ↦ not_countable_univ (hl.mono h))
  have he : Continuous (fun y : C.Space ↦ y.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  let A := W ∩ {y : C.Space | y.val i = x.val i}
  have ha : IsOpen A := hw.inter ((isOpen_discrete {x.val i}).preimage he)
  have hp : IsOpen (p ⁻¹' A) := ha.preimage (continuous_apply j)
  obtain ⟨V, hv, hs⟩ := hr _ hp ⟨hx, rfl⟩
  have hdv : V ∈ D := ⟨hv, fun z hz ↦ (hs hz).1⟩
  apply hi
  refine mem_biUnion hdv ?_
  cases h : x.val i
  · right
    rintro _ ⟨z, hz, rfl⟩ hn
    exact Bool.noConfusion (((hs hz).2.trans h).symm.trans hn)
  · left
    rintro _ ⟨z, hz, rfl⟩ hn
    exact Bool.noConfusion (((hs hz).2.trans h).symm.trans hn)

end Construction

end TopologyByExample.DiamondRows
