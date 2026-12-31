/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactFanWitnesses

/-!
# Simultaneous compact witnesses and selection

Common compact witnesses transfer both fan tightness properties. We obtain
such witnesses by countable tightness and ω-boundedness, or by compact
tests in a space of pointwise countable type.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactFan

variable {X : Type*} [TopologicalSpace X]

/-- Countably many countable sets have compact joint closure. -/
theorem Together.of_omega [CountablyTightSpace X]
    (ho : ∀ S : Set X, S.Countable → IsCompact (closure S)) : Together X := by
  intro x A ha
  choose D hd hc hx using fun n ↦ CountablyTightSpace.out (A n) x (ha n)
  let C := closure (⋃ n, D n)
  have hs (n : ℕ) : D n ⊆ C := (subset_iUnion D n).trans subset_closure
  have hm : x ∈ C := closure_mono (subset_iUnion D 0) (hx 0)
  refine ⟨C, ho _ (countable_iUnion hc), ⟨x, hm⟩, rfl, fun n ↦ ?_⟩
  rw [closure_subtype, Subtype.image_preimage_val]
  exact closure_mono (subset_inter (hs n) (hd n)) (hx n)

/-- Make selections on the compact subspace and map them back. -/
theorem Together.fan (h : Together X) {r : CoverGames.Size}
    (hf : ∀ K : Set X, IsCompact K → FanTightness r K) : FanTightness r X := by
  constructor
  intro x A ha
  obtain ⟨K, hk, p, rfl, hp⟩ := h x A ha
  obtain ⟨E, hs, he, hc⟩ := (hf K hk).out p _ hp
  refine ⟨fun n ↦ Subtype.val '' E n, fun n ↦ image_subset_iff.mpr (hs n),
    fun n ↦ CoverGames.Size.allows_image (he n) _, ?_⟩
  rw [← image_iUnion]
  exact (closure_subtype.mp hc)

/-- Compact test spaces are regular in both separation settings. -/
private theorem regular (h : R1Space X ∨ CompactTests.KOneHausdorff X)
    (K : Set X) (hk : IsCompact K) : RegularSpace K := by
  have := isCompact_iff_compactSpace.mp hk
  rcases h with h | h
  · infer_instance
  have := h.out K hk
  infer_instance

/-- On these compact subspaces countable tightness suffices. -/
private theorem strong [CountablyTightSpace X] (h : R1Space X ∨ CompactTests.KOneHausdorff X)
    (K : Set X) (hk : IsCompact K) : FanTightness .one K := by
  have := isCompact_iff_compactSpace.mp hk
  have := regular h K hk
  have := CountablyTightSpace.subtype K
  exact Alpha.CompactProducts.fan_regular

/-- Simultaneous witnesses from countable tightness and ω-boundedness. -/
theorem fan_omega [CountablyTightSpace X] (h : R1Space X ∨ CompactTests.KOneHausdorff X)
    (ho : ∀ S : Set X, S.Countable → IsCompact (closure S)) : FanTightness .one X :=
  (Together.of_omega ho).fan (strong h)

/-- Hausdorff compact subspaces suffice in a k₁-space of pointwise
countable type. -/
theorem fan_type [CountablyTightSpace X] [CompactlyCoherentSpace X]
    [CompactTests.KOneHausdorff X] (ht : PointwiseCountableType X) : FanTightness .one X := by
  have hf := strong (.inr (inferInstance : CompactTests.KOneHausdorff X))
  refine (Together.of_type ht ?_ fun K hk ↦ (hf K hk).of_strong).fan hf
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have := CompactTests.KOneHausdorff.regular K hk
  infer_instance

end TopologyByExample.CompactFan
