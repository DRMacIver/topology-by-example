/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Tags

/-!
# Agreement on common coordinates

In the isomorphism argument for simultaneous forcing with promises, each
point has an ordinal coordinate label and a countable ordinal value.
Fixing the common labels makes the combined condition unchanged on every
coordinate belonging to the model on that side.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

variable {D : Scheme V} {I θ K L h t x y p i β : ZFSet.{u}}

/-- An isomorphism fixing the forcing and the common labels. -/
structure Pair (D : Scheme V) (I θ K L h : ZFSet.{u}) : Prop where
  /-- The submodels and their isomorphism. -/
  iso : IsoPair V θ K L h
  /-- Identification of positive entries and promise entries. -/
  coords : Coordinates D I
  /-- The forcing is in the first model. -/
  left : D.system.poset.P ∈ K
  /-- The isomorphism preserves the forcing. -/
  fixed : apply h D.system.poset.P = D.system.poset.P
  /-- Shared coordinate labels are fixed. -/
  common : FixesLabels I K L h

namespace Pair

variable (H : Pair D I θ K L h)

include H

/-- The image is a condition on the right. -/
theorem image (hp : p ∈ side D.system K) : apply h p ∈ side D.system L := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  exact ZFSet.mem_inter.mpr ⟨H.iso.image hk, H.fixed ▸ (H.iso.mem_iff hk H.left).mp hc⟩

/-- Isomorphism with the two sides reversed. -/
theorem reverse : ∃ g, Pair D I θ L K g ∧ ∀ x ∈ K, apply g (apply h x) = x := by
  obtain ⟨g, hg, hi⟩ := H.iso.symm
  refine ⟨g, ⟨hg, H.coords, H.fixed ▸ H.iso.image H.left, ?_, ?_⟩, hi⟩
  · simpa only [H.fixed] using hi _ H.left
  intro i hiI hiL hiK
  simpa only [H.common i hiI hiK hiL] using hi i hiK

/-- The left condition is a countable subset of the submodel. -/
theorem subset (hp : p ∈ side D.system K) : p ⊆ K :=
  H.iso.model₁.countable_subset (ZFSet.mem_inter.mp hp).1
    (D.system.mem_conds.mp (ZFSet.mem_inter.mp hp).2).2.2.1

/-- The two components of a positive entry are in the corresponding submodel. -/
theorem point_mem (hp : p ∈ side D.system K) (ht : ZFSet.pair i β ∈ p) :
    i ∈ K ∧ β ∈ K := H.iso.model₁.unpair (H.subset hp ht)

/-- A countable ordinal in the left model is fixed. -/
theorem value (hb : β ∈ aleph1In V) (hk : β ∈ K) : apply h β = β :=
  H.iso.fix hk (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hb)

/-- The isomorphism transports a positive entry by moving only its label. -/
theorem map_point (hp : p ∈ side D.system K) (hi : i ∈ K) (hb : β ∈ aleph1In V)
    (hk : β ∈ K) :
    ZFSet.pair i β ∈ p ↔ ZFSet.pair (apply h i) β ∈ apply h p := by
  have he := H.iso.mem_iff (H.iso.model₁.pair hi hk) (ZFSet.mem_inter.mp hp).1
  rwa [H.iso.map_pair hi hk, H.value hb hk] at he

/-- Combining the conditions does not add any points on a left coordinate. -/
theorem left_eq (hp : p ∈ side D.system K) (hi : i ∈ I) (hk : i ∈ K)
    (hb : β ∈ aleph1In V) :
    ZFSet.pair i β ∈ both h p ↔ ZFSet.pair i β ∈ p := by
  refine ⟨fun ht ↦ ?_, fun ht ↦ ZFSet.mem_union.mpr (.inl ht)⟩
  rcases ZFSet.mem_union.mp ht with ht | ht
  · exact ht
  have hq := H.image hp
  have hs := H.iso.model₂.countable_subset (ZFSet.mem_inter.mp hq).1
    (D.system.mem_conds.mp (ZFSet.mem_inter.mp hq).2).2.2.1
  obtain ⟨hil, hbl⟩ := H.iso.model₂.unpair (hs ht)
  have hbk := H.iso.mem_left hbl (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hb)
  rw [H.map_point hp hk hb hbk, H.common i hi hk hil]
  exact ht

/-- Combining the conditions does not add any points on a right coordinate. -/
theorem right_eq (hp : p ∈ side D.system K) (hi : i ∈ I) (hl : i ∈ L)
    (hb : β ∈ aleph1In V) :
    ZFSet.pair i β ∈ both h p ↔ ZFSet.pair i β ∈ apply h p := by
  obtain ⟨g, hg, hi'⟩ := H.reverse
  have he := hg.left_eq (H.image hp) hi hl hb
  rw [both, hi' p (ZFSet.mem_inter.mp hp).1, ZFSet.mem_union, or_comm, ← ZFSet.mem_union] at he
  exact he

/-- The code of the parameters is shared. -/
theorem tag : D.tag ∈ K ∧ apply h D.tag = D.tag := by
  obtain ⟨-, h₁, -, h₂⟩ := H.coords.fixed H.iso H.left H.fixed
  exact ⟨h₁, h₂⟩

/-- Components of a fixed parameter pair are fixed as well. -/
theorem unpair_fixed (hm : ZFSet.pair x y ∈ K)
    (he : apply h (ZFSet.pair x y) = ZFSet.pair x y) :
    (x ∈ K ∧ apply h x = x) ∧ (y ∈ K ∧ apply h y = y) := by
  obtain ⟨hx, hy⟩ := H.iso.model₁.unpair hm
  rw [H.iso.map_pair hx hy] at he
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
  exact ⟨⟨hx, h₁⟩, hy, h₂⟩

end Pair

end TopologyByExample.Forcing.ENS
