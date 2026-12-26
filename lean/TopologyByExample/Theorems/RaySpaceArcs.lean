/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.RaySpace
public import TopologyByExample.Theorems.RayResolutionCompactCones
public import TopologyByExample.Theorems.RayResolutionAscendingLoop
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Arcs, circles and compact sets in the ray space operator

The ray space of a T₀ space is arc connected exactly when the original
space is ultraconnected. For general spaces, one must also examine
indistinguishable pairs. A nonempty arc connected ray space is weakly
contractible. On ray spaces the compact Hausdorff subspace test is
equivalent to the absence of continuous injective circles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RaySpace

variable {X : Type*} [TopologicalSpace X]

attribute [local instance] rayOrder

/-- For an arbitrary input one needs ultraconnectedness and a strict
specialisation below each indistinguishable pair of distinct points. -/
theorem arcConnected_iff_specializes :
    ArcConnectedSpace (RaySpace X) ↔ UltraconnectedSpace X ∧
      ∀ x y : X, x ≠ y → Inseparable x y → ∃ z, x ⤳ z ∧ ¬ z ⤳ x := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  apply (RayResolution.arcConnectedSpace_iff (P := X)).trans
  constructor
  · intro h
    have hl {x z : X} (hz : z ≤ x) : x ⤳ z :=
      hz.elim (fun he ↦ he ▸ specializes_rfl) (fun hm ↦ hm.1)
    constructor
    · intro x y
      obtain ⟨z, hx, hy⟩ := h x y
      exact ⟨z, hl hx, hl hy⟩
    intro x y hne he
    obtain ⟨z, hx, hy⟩ := h x y
    refine ⟨z, hl hx, ?_⟩
    rcases hx with rfl | hx
    · exact hy.elim (fun h ↦ (hne h).elim)
        (fun hy ↦ (hy.2 (inseparable_iff_specializes_and.mp he).1).elim)
    exact hx.2
  rintro ⟨h, hs⟩ x y
  by_cases e : x = y
  · exact ⟨x, le_rfl, e.le⟩
  by_cases he : Inseparable x y
  · obtain ⟨z, hz, hn⟩ := hs x y e he
    obtain ⟨-, hyx⟩ := inseparable_iff_specializes_and.mp he
    exact ⟨z, .inr ⟨hz, hn⟩, .inr ⟨hyx.trans hz, fun h ↦ hn (h.trans hyx)⟩⟩
  obtain ⟨z, hx, hy⟩ := h x y
  by_cases ha : z ⤳ x
  · exact ⟨x, le_rfl, .inr ⟨hy.trans ha,
      fun h ↦ he (inseparable_iff_specializes_and.mpr ⟨h, hy.trans ha⟩)⟩⟩
  by_cases hb : z ⤳ y
  · exact ⟨y, .inr ⟨hx.trans hb,
      fun h ↦ he (inseparable_iff_specializes_and.mpr ⟨hx.trans hb, h⟩)⟩, le_rfl⟩
  exact ⟨z, .inr ⟨hx, ha⟩, .inr ⟨hy, hb⟩⟩

/-- Over T₀ spaces the common-lower-bound criterion is ultraconnectedness. -/
theorem arcConnected_iff [T0Space X] :
    ArcConnectedSpace (RaySpace X) ↔ UltraconnectedSpace X := by
  rw [arcConnected_iff_specializes]
  exact and_iff_left (fun _ _ hne he ↦ (hne he.eq).elim)

/-- The compact Hausdorff test excludes precisely the injective circles. -/
theorem noSimpleClosedCurve_iff :
    NoSimpleClosedCurve (RaySpace X) ↔ CompactTests.KThree (RaySpace X) :=
  RayResolution.noSimpleClosedCurve_iff_kThree (P := X)

/-- For ray spaces passing the compact Hausdorff test, injective path
connectedness is equivalent to arc connectedness. -/
theorem injectivelyPathConnected_iff [CompactTests.KThree (RaySpace X)] :
    InjectivelyPathConnectedSpace (RaySpace X) ↔ ArcConnectedSpace (RaySpace X) := by
  have : WellFoundedGT X := RayResolution.kThree_iff.mp
    (inferInstanceAs (CompactTests.KThree (RaySpace X)))
  exact RayResolution.injectivelyPathConnectedSpace_iff (P := X)

/-- If the input is nonempty and the ray space is arc connected,
then the ray space is weakly contractible. -/
theorem weakContractible_of_arc [Nonempty X] [ArcConnectedSpace (RaySpace X)] :
    LocalHomotopy.WeakContractible (RaySpace X) := by
  have : ArcConnectedSpace (RayResolution.Space X) :=
    inferInstanceAs (ArcConnectedSpace (RaySpace X))
  exact RayResolution.weakContractible_of_arc (P := X)

/-- The ray space is σ-compact if and only if the input is countable. -/
theorem sigmaCompact_iff : SigmaCompactSpace (RaySpace X) ↔ Countable X :=
  RayResolution.sigmaCompact_iff (P := X)

end TopologyByExample.RaySpace
