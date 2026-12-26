/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Separation.Regular
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import Mathlib.Tactic

/-!
# Boundary bumping and limits of continua

Boundary bumping for relatively open parts of a subcontinuum, and the limit of a family of
connected sets along an ultrafilter in a compact Hausdorff space, which is again connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ContinuumTools

variable {X : Type*} [TopologicalSpace X]

/-- Boundary bumping for a relatively open part of a subcontinuum. -/
public theorem bump [T2Space X] {Q O : Set X} (hQ : IsCompact Q) (hQc : IsConnected Q)
    (hO : IsOpen O) (hne : ¬ Q ⊆ O) {z : X} (hzQ : z ∈ Q) (hzO : z ∈ O) :
    ∃ C ⊆ closure O ∩ Q, IsCompact C ∧ IsConnected C ∧ z ∈ C ∧ ∃ w ∈ C, w ∉ O := by
  have : CompactSpace Q := isCompact_iff_compactSpace.1 hQ
  have : ConnectedSpace Q := isConnected_iff_connectedSpace.1 hQc
  let U : Set Q := Subtype.val ⁻¹' O
  have hU : IsOpen U := hO.preimage continuous_subtypeVal
  have hUne : U ≠ univ := fun h ↦ hne fun y hy ↦ by
    have : (⟨y, hy⟩ : Q) ∈ U := h ▸ mem_univ _
    exact this
  have hz : (⟨z, hzQ⟩ : Q) ∈ closure U := subset_closure hzO
  obtain ⟨w, hw, hw'⟩ := DoubleMidset.boundary_bumping hU hUne hz
  let C := Subtype.val '' connectedComponentIn (closure U) ⟨z, hzQ⟩
  have hCc : IsConnected C :=
    (isConnected_connectedComponentIn_iff.2 hz).image _ continuous_subtypeVal.continuousOn
  have hsub : C ⊆ closure O ∩ Q := by
    rintro _ ⟨y, hy, rfl⟩
    refine ⟨?_, y.property⟩
    have h2 := image_closure_subset_closure_image (continuous_subtypeVal (p := (· ∈ Q)))
      (mem_image_of_mem _ (connectedComponentIn_subset _ _ hy))
    exact closure_mono (image_preimage_subset _ _) h2
  have hcl : closure C ⊆ closure O ∩ Q :=
    closure_minimal hsub (isClosed_closure.inter hQ.isClosed)
  exact ⟨closure C, hcl, hQ.of_isClosed_subset isClosed_closure fun y hy ↦ (hcl hy).2, hCc.closure,
    subset_closure ⟨_, mem_connectedComponentIn hz, rfl⟩, w, subset_closure ⟨w, hw, rfl⟩, hw'.2⟩

/-- Components of closed sets are closed. -/
public theorem isClosed_component {F : Set X} (hF : IsClosed F) (z : X) :
    IsClosed (connectedComponentIn F z) := by
  by_cases hz : z ∈ F
  · exact isClosed_of_closure_subset (isPreconnected_connectedComponentIn.closure
      |>.subset_connectedComponentIn (subset_closure (mem_connectedComponentIn hz))
        (closure_minimal (connectedComponentIn_subset _ _) hF))
  · rw [connectedComponentIn_eq_empty hz]; exact isClosed_empty

/-- The limit along an ultrafilter of connected subsets of a compact Hausdorff space is a
continuum. It contains all limits of points of the sets, and lies in each closed set which contains
almost all of the sets. -/
public theorem exists_limit [CompactSpace X] [T2Space X] {ι : Type*} (U : Ultrafilter ι)
    (K : ι → Set X) (hK : ∀ᶠ i in U, IsPreconnected (K i)) {a : ι → X} {x : X}
    (ha : ∀ᶠ i in U, a i ∈ K i) (hax : Tendsto a U (𝓝 x)) :
    ∃ L : Set X, IsCompact L ∧ IsConnected L ∧
      (∀ (b : ι → X) (z : X), (∀ᶠ i in U, b i ∈ K i) → Tendsto b U (𝓝 z) → z ∈ L) ∧
      ∀ F : Set X, IsClosed F → (∀ᶠ i in U, K i ⊆ F) → L ⊆ F := by
  let L : Set X := {z | ∀ O ∈ 𝓝 z, ∀ᶠ i in U, (O ∩ K i).Nonempty}
  have hmem (b : ι → X) (z : X) (hb : ∀ᶠ i in U, b i ∈ K i) (hz : Tendsto b U (𝓝 z)) : z ∈ L := by
    intro O hO
    filter_upwards [hb, hz.eventually hO] with i h h'
    exact ⟨b i, h', h⟩
  have hL : IsClosed L := by
    refine isClosed_of_closure_subset fun z hz O hO ↦ ?_
    obtain ⟨O', hO', hO'o, hz'⟩ := mem_nhds_iff.1 hO
    obtain ⟨w, hw, hwL⟩ := mem_closure_iff_nhds.1 hz O' (hO'o.mem_nhds hz')
    filter_upwards [hwL O' (hO'o.mem_nhds hw)] with i hi
    exact hi.mono (inter_subset_inter_left _ hO')
  have hdisj {C : Set X} (hC : IsClosed C) (hCL : Disjoint C L) :
      ∀ᶠ i in U, Disjoint (K i) C := by
    refine hC.isCompact.induction_on (p := fun s ↦ ∀ᶠ i in U, Disjoint (K i) s) ?_ ?_ ?_ ?_
    · exact Eventually.of_forall fun i ↦ disjoint_empty _
    · exact fun s t hst h ↦ h.mono fun i hi ↦ hi.mono_right hst
    · exact fun s t hs ht ↦ (hs.and ht).mono fun i hi ↦ hi.1.union_right hi.2
    · intro z hz
      have hz' : z ∉ L := disjoint_left.1 hCL hz
      obtain ⟨O, hO, h⟩ : ∃ O ∈ 𝓝 z, ¬ ∀ᶠ i in U, (O ∩ K i).Nonempty := by
        by_contra! h; exact hz' h
      refine ⟨O, mem_nhdsWithin_of_mem_nhds hO, ?_⟩
      filter_upwards [Ultrafilter.eventually_not.2 h] with i hi
      exact (disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 hi)).symm
  refine ⟨L, hL.isCompact, ⟨⟨x, hmem a x ha hax⟩, ?_⟩, hmem, fun F hF h ↦ ?_⟩
  · rw [isPreconnected_iff_subset_of_disjoint_closed]
    intro u v hu hv huv hd
    by_contra! h
    obtain ⟨z, hz, hzu⟩ := not_subset.1 h.1
    obtain ⟨w, hw, hwv⟩ := not_subset.1 h.2
    have hd' : Disjoint (L ∩ u) (L ∩ v) := disjoint_left.2 fun y hy hy' ↦
      (hd ▸ (⟨hy.1, hy.2, hy'.2⟩ : y ∈ L ∩ (u ∩ v)) : y ∈ (∅ : Set X))
    obtain ⟨O, P, hO, hP, hOu, hPv, hOP⟩ := normal_separation (hL.inter hu) (hL.inter hv) hd'
    have h1 := hdisj (hO.union hP).isClosed_compl (disjoint_left.2 fun y hy hyL ↦ hy
      ((huv hyL).imp (fun h ↦ hOu ⟨hyL, h⟩) fun h ↦ hPv ⟨hyL, h⟩))
    obtain ⟨i, hi, hi', hiz, hiw⟩ := (hK.and (h1.and ((hz P (hP.mem_nhds
      (hPv ⟨hz, (huv hz).resolve_left hzu⟩))).and (hw O (hO.mem_nhds
      (hOu ⟨hw, (huv hw).resolve_right hwv⟩)))))).exists
    obtain ⟨y, -, hyO, hyP⟩ := hi O P hO hP (disjoint_compl_right_iff_subset.1 hi')
      (by rwa [inter_comm]) (by rwa [inter_comm])
    exact disjoint_left.1 hOP hyO hyP
  · intro z hz
    by_contra hzF
    obtain ⟨i, hi, w, hw, hw'⟩ := (h.and (hz _ (hF.isOpen_compl.mem_nhds hzF))).exists
    exact hw (hi hw')

end TopologyByExample.OpenProblems.Resolved.ContinuumTools
