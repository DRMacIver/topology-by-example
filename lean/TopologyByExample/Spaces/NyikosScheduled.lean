/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosStageData

/-!
# Scheduled countable sets and ladder centres

The delayed enumeration is used at every nonzero block boundary. Every
countable subset is therefore handled at a stage strictly beyond its support.
The extra stage conditions below tie the actual topology to that enumeration
and to the fixed guessing ladder system.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- The actual countable set scheduled at a nonzero block boundary. -/
def scheduled (E : StripEnumeration) (a : OmegaOne) (ha : 0 < a.toOrd.val) : Set Point :=
  physicalEquiv ⁻¹' E.listed ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩

/-- The scheduled set has a strict physical bound before the new block. -/
theorem scheduled_bounded (E : StripEnumeration) (a : OmegaOne) (ha : 0 < a.toOrd.val) :
    ∃ b < blockCoordinate a 0, ∀ x ∈ scheduled E a ha, (physicalEquiv x).1 < b := by
  obtain ⟨b, hb, hE⟩ := E.bounded ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩
  exact ⟨b, hb, fun x hx ↦ hE hx⟩

/-- Every point scheduled at a block already belongs to its earlier carrier. -/
theorem scheduled_before (E : StripEnumeration) (a : OmegaOne) (ha : 0 < a.toOrd.val) :
    scheduled E a ha ⊆ {x | x.1 < a} := by
  obtain ⟨b, hb, h⟩ := scheduled_bounded E a ha
  intro x hx
  exact (blockCoordinate_lt_start_iff x.1 a x.2.1).1 ((h x hx).trans hb)

/-- No countable subset is lost by passing from limit ordinals to block indices. -/
theorem exists_scheduled (E : StripEnumeration) (A : Set Point) (hA : A.Countable) :
    ∃ a : OmegaOne, ∃ ha : 0 < a.toOrd.val, scheduled E a ha = A := by
  obtain ⟨b, hb⟩ := E.enumerates (physicalEquiv '' A) (hA.image physicalEquiv)
  obtain ⟨a, ha, hab⟩ := exists_blockStart b
  refine ⟨a, ha, ?_⟩
  dsimp only [scheduled]
  rw [hab, hb]
  exact preimage_image_eq A physicalEquiv.injective

namespace StageDatum

variable {a : OmegaOne} (d : StageDatum a)

/-- The current stage fulfils its scheduled separation and specified ladder requirements. -/
structure Selected (E : StripEnumeration) (G : GuessingLadderSystem) : Prop where
  closed_cover : ∀ ha : 0 < a.toOrd.val, IsClosed (d.point ⁻¹' scheduled E a ha) →
    scheduled E a ha ⊆ (d.record zIndex).carrier
  relative_cover : ∀ (ha : 0 < a.toOrd.val) k,
    scheduled E a ha ⊆ {x | x.2.2 < k} →
    IsClosed ((fun x : {x : d.Space | x.val.2.2 < k} ↦ x.val.val) ⁻¹' scheduled E a ha) →
      scheduled E a ha ⊆ (d.record zIndex).carrier ∨
        scheduled E a ha ⊆ (d.record (wIndex k)).carrier
  centres : ∀ (ha : 0 < a.toOrd.val) (j : NewIndex) (m n : ℕ), m ≤ n →
    ∀ i : Fin (j.2 + 1),
      physicalEquiv.symm
        ((G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩).point
          (tripleEquiv (j, n)), i.val) ∈ d.neighbourhood j m

end StageDatum

end TopologyByExample.NyikosDowker
