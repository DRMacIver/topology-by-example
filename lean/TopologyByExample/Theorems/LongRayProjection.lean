/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.AcyclicFactor

/-!
# Projection off the long ray preserves homology without a homotopy left inverse

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LongRayProjection

noncomputable section

open Function

variable (X : Type) [TopologicalSpace X]

/-- Every singular chain uses only a bounded initial segment of the ray. -/
theorem integral (n : ℕ) :
    Bijective (singularHomologyMap ℤ (ContinuousMap.fst : C(X × LongRay, X)) n) := by
  have h := LocalHomotopy.acyclic_of_weak LocalHomotopy.longRay_weak
  have := h.pathConnected
  exact AcyclicFactor.bijective ℤ X h.vanish n

theorem rational (n : ℕ) :
    Bijective (singularHomologyMap ℚ (ContinuousMap.fst : C(X × LongRay, X)) n) := by
  have := LocalHomotopy.acyclic_of_weak LocalHomotopy.longRay_weak
  have h : RationallyAcyclicSpace LongRay := CWComplexes.acyclic_rationallyAcyclic
  have := h.pathConnected
  exact AcyclicFactor.bijective ℚ X h.vanish n

/-- A left inverse up to homotopy would contract each fibre. -/
theorem no_left [Nonempty X] (g : C(X, X × LongRay)) :
    ¬ (g.comp ContinuousMap.fst).Homotopic (ContinuousMap.id _) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  let i : C(LongRay, X × LongRay) := ⟨fun a ↦ (x, a), continuous_const.prodMk continuous_id⟩
  have k := (ContinuousMap.Homotopic.refl (ContinuousMap.snd : C(X × LongRay, LongRay))).comp
    (h.symm.comp (ContinuousMap.Homotopic.refl i))
  exact HomotopyMore.longRay ((contractible_iff_id_nullhomotopic LongRay).mpr ⟨(g x).2, k⟩)

end

end TopologyByExample.LongRayProjection
