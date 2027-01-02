/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SequentialScott.Compact

/-!
# The dcpo and the induced topology

The order restricts to an upper set and therefore stays directed complete.
The basis theorem proves that the induced topology has all Scott opens.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SequentialScott

open He HeDcpo

variable {X : Set HeDcpo}

theorem spec_sub {x y : X} : SpecLE x y ↔ x.val ≤ y.val := by
  rw [specLE_iff_specializes, ← spec_iff, specLE_iff_specializes,
    IsEmbedding.subtypeVal.isInducing.specializes_iff]

theorem Selected.dSpace (sel : Selected X) : DSpace X where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    let A := Subtype.val '' D
    have ha : A.Nonempty := hn.image _
    have ha' : DirectedOn (· ≤ ·) A := by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, h, h'⟩ := hd x hx y hy
      exact ⟨_, ⟨z, hz, rfl⟩, spec_sub.mp h, spec_sub.mp h'⟩
    obtain ⟨z, hl, _⟩ := complete A ha ha'
    obtain ⟨d, hd⟩ := hn
    have hz : z ∈ X := sel.upper (hl.1 ⟨d, hd, rfl⟩) d.property
    refine ⟨⟨z, hz⟩, ⟨fun x hx ↦ spec_sub.mpr (hl.1 ⟨x, hx, rfl⟩),
      fun y hy ↦ spec_sub.mpr (hl.2 ?_)⟩, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact spec_sub.mp (hy x hx)
    apply mem_closure_iff.mpr
    intro U ho
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    intro hu
    obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := hv.2 A ha ha' z hl hu
    exact ⟨x, hx', hx⟩

theorem Selected.scott (sel : Selected X) : ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd s hl hs ↦ ?_⟩
      obtain ⟨z, hz, hc⟩ := sel.dSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := (hl.2 z hz.1).antisymm (hz.2 s hl.1)
      rw [inter_comm]
      exact mem_closure_iff.mp hc U ho hs
    intro ho
    have hopen : ChainOpen X (Subtype.val '' U) := by
      refine ⟨?_, ?_, ?_⟩
      · rintro _ ⟨x, _, rfl⟩
        exact x.property
      · rintro _ z h ⟨x, hx, rfl⟩
        exact ⟨⟨z, sel.upper h x.property⟩, isSaturated_iff_forall_specLE.mp ho.1 x hx _
          (spec_sub.mpr h), rfl⟩
      rintro f hf hm _ hl ⟨z, hz, rfl⟩
      let g : ℕ → X := fun n ↦ ⟨f n, hf (mem_range_self n)⟩
      have hd : DirectedOn SpecLE (range g) := by
        rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
        exact ⟨g (max i j), mem_range_self _, spec_sub.mpr (hm (le_max_left _ _)),
          spec_sub.mpr (hm (le_max_right _ _))⟩
      have hs : IsSpecLUB (range g) z := by
        constructor
        · rintro _ ⟨i, rfl⟩
          exact spec_sub.mpr (hl.1 (mem_range_self i))
        intro y hy
        apply spec_sub.mpr
        apply hl.2
        rintro _ ⟨i, rfl⟩
        exact spec_sub.mp (hy (g i) (mem_range_self i))
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := ho.2 _ (range_nonempty _) hd z hs hz
      exact ⟨i, g i, hi, rfl⟩
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨s, F, hw, hs⟩ := hopen.basis sel (mem_image_of_mem _ hx)
    refine mem_of_superset (((open_W s F).preimage continuous_subtypeVal).mem_nhds
      (show x ∈ Subtype.val ⁻¹' W s F from hw)) ?_
    intro y hy
    obtain ⟨z, hz, he⟩ := hs ⟨y.property, hy⟩
    exact Subtype.ext he ▸ hz

end TopologyByExample.SequentialScott
