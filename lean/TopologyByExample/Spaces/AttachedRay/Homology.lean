/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedRay.Stages
public import TopologyByExample.Theorems.CompactVanishing
import all TopologyByExample.Theorems.CWAcyclicProducts

/-!
# Vanishing results for a ray with repeated attachments

Mayer–Vietoris gives a surjection in each positive degree from the homology of
the two pieces of each finite stretch. The corresponding van Kampen argument
gives simple connectivity. Compact support then removes the length bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.AttachedRay

variable {K : Type} [TopologicalSpace K] (b : K)

/-- A zero positive-degree homology group stays zero along the ray. -/
theorem vanish (R : Type) [CommRing R] (n : ℕ) (hn : 1 ≤ n)
    (h : Subsingleton (SingularHomology R K n)) :
    Subsingleton (SingularHomology R (Space b) n) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  refine CompactVanishing.vanish R m
    (compact_stages b (fun Y [_] ↦ Subsingleton (SingularHomology R Y (m + 1))) h ?_ ?_)
  · intro Y Z _ _ e hz
    exact (homotopyEquivSingularHomologyEquiv R e _).toEquiv.subsingleton
  · intro Y _ U V hu hv hc hi hU hV
    exact (AcyclicProducts.mv_surjective R hu hv hc m fun hm ↦
      contractible_singularHomology_subsingleton R (Nat.pos_of_ne_zero hm)).subsingleton

/-- Repeating a simply connected attachment preserves simple connectivity. -/
theorem simply [SimplyConnectedSpace K] : SimplyConnectedSpace (Space b) := by
  refine CompactVanishing.simply
    (compact_stages b (fun Y [_] ↦ SimplyConnectedSpace Y) inferInstance ?_ ?_)
  · exact fun e ↦ e.simplyConnectedSpace_iff.mpr
  · intro Y _ U V hu hv hc hi hU hV
    exact CWManifolds.simplyConnected_of_open_simplyConnected_cover hu hv hc

/-- Repeating an acyclic attachment preserves acyclicity. -/
theorem acyclic [h : AcyclicSpace K] : AcyclicSpace (Space b) := by
  have := h.pathConnected
  exact ⟨inferInstance, fun n hn ↦ vanish b ℤ n hn (h.vanish n hn)⟩

/-- Repeating a rationally acyclic attachment preserves rational acyclicity. -/
theorem rational [h : RationallyAcyclicSpace K] : RationallyAcyclicSpace (Space b) := by
  have := h.pathConnected
  exact ⟨inferInstance, fun n hn ↦ vanish b ℚ n hn (h.vanish n hn)⟩

/-- The same argument in degree one alone needs no acyclicity. -/
theorem first [h : TrivialFirstHomologySpace K] : TrivialFirstHomologySpace (Space b) :=
  ⟨vanish b ℤ 1 le_rfl h.out⟩

end TopologyByExample.AttachedRay
