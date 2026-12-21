/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval
public import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Connected neighbourhoods and contraction of the shared interval extension

Every old point has connected neighbourhoods formed by adding the common
interval and the relevant private intervals. To contract the space, first
collapse the private intervals onto their attachment points. After shrinking
the common interval to a point, all remaining points are specializations
of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SharedInterval

open Space

variable {K : Type} [TopologicalSpace K] (D : Set K)

private theorem connected_E {U : Set K} {x : K} (hx : x ∈ U) : IsConnected (E D U) := by
  have hit {F : Set (Space D)} (hf : IsClosed F) (h : (E D U ∩ F).Nonempty) :
      ∃ y ∈ U, old y ∈ F := by
    obtain ⟨z, hz, hzf⟩ := h
    cases z with
    | old y => exact ⟨y, hz, hzf⟩
    | strip i t =>
      cases i with
      | none => exact ⟨x, hx, (common D t x).mem_closed hf hzf⟩
      | some d => exact ⟨d.val, hz, (private_strip d t).mem_closed hf hzf⟩
  refine ⟨⟨old x, hx⟩, isPreconnected_closed_iff.mpr ?_⟩
  intro A B ha hb hcov hA hB
  rcases hcov (show strip none 0 ∈ E D U from trivial) with h | h
  · obtain ⟨y, hy, hyb⟩ := hit hb hB
    exact ⟨old y, hy, (common D 0 y).mem_closed ha h, hyb⟩
  · obtain ⟨y, hy, hya⟩ := hit ha hA
    exact ⟨old y, hy, hya, (common D 0 y).mem_closed hb h⟩

/-- The common interval connects the old points in every expanded neighbourhood. -/
theorem locallyConnected : LocallyConnectedSpace (Space D) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun z W hw ↦ ?_
  obtain ⟨V, hvw, hv, hz⟩ := mem_nhds_iff.mp hw
  cases z with
  | old x =>
    exact ⟨_, (subset_E hv hz).trans hvw, open_E D hv.1, hz,
      connected_E D (show x ∈ old ⁻¹' V from hz)⟩
  | strip i t =>
    have : LocallyPathConnectedSpace I :=
      (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    obtain ⟨U, huv, hu, ht, hc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance t (strip i ⁻¹' V)
        ((hv.2.1 i).mem_nhds hz)
    exact ⟨strip i '' U, (image_subset_iff.mpr huv).trans hvw,
      (stripEmbedding i).isOpenMap _ hu, ⟨t, ht, rfl⟩,
      hc.image _ (stripEmbedding i).continuous.continuousOn⟩

private def move : I × Space D → Space D
  | (_, old x) => old x
  | (t, strip none s) => strip none (t * s)
  | (_, strip (some d) _) => old d.val

private theorem continuous_move : Continuous (move D) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_iff_forall_mem_open.mpr ?_
  let A : Set (I × Space D) := Prod.snd ⁻¹' E D (old ⁻¹' W)
  have ha : IsOpen A := (open_E D hw.1).preimage continuous_snd
  have hsub (x : K) (hx : old x ∈ W) : A ⊆ move D ⁻¹' W := by
    rintro ⟨t, y | ⟨i, s⟩⟩ hy
    · exact hy
    · cases i with
      | none => exact hw.2.2.1 x hx (t * s)
      | some d => exact hy
  rintro ⟨t, x | ⟨i, s⟩⟩ hz
  · exact ⟨A, hsub x hz, ha, hz⟩
  cases i with
  | some d => exact ⟨A, hsub d.val hz, ha, hz⟩
  | none =>
    let f : I × I → I × Space D := Prod.map id (strip none)
    have hf : IsOpenEmbedding f := IsOpenEmbedding.id.prodMap (stripEmbedding none)
    have ho : IsOpen (f ⁻¹' (move D ⁻¹' W)) :=
      (hw.2.1 none).preimage continuous_mul
    exact ⟨_, image_preimage_subset f _, hf.isOpenMap _ ho, ⟨(t, s), hz, rfl⟩⟩

/-- A contraction through the old points and the common interval. -/
theorem contractible : ContractibleSpace (Space D) := by
  let m (t : I) : C(Space D, Space D) :=
    ⟨fun z ↦ move D (t, z), (continuous_move D).comp (continuous_const.prodMk continuous_id)⟩
  have h₁ : (ContinuousMap.id (Space D)).Homotopic (m 1) := by
    apply SpecializationContractions.homotopic_of_specializes
    rintro (x | ⟨i, s⟩)
    · exact specializes_rfl
    cases i with
    | none =>
      change strip none s ⤳ (strip none (1 * s) : Space D)
      rw [one_mul]
    | some d => exact private_strip d s
  have h : (m 0).Homotopic (m 1) :=
    ⟨{ toFun := move D
       continuous_toFun := continuous_move D
       map_zero_left := fun _ ↦ rfl
       map_one_left := fun _ ↦ rfl }⟩
  have h₀ : (ContinuousMap.const (Space D) (strip none 0)).Homotopic (m 0) := by
    apply SpecializationContractions.homotopic_of_specializes
    rintro (x | ⟨i, s⟩)
    · exact common D 0 x
    cases i with
    | none =>
      change strip none 0 ⤳ (strip none (0 * s) : Space D)
      rw [zero_mul]
    | some d => exact common D 0 d.val
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨_, (h₁.trans h.symm).trans h₀.symm⟩

end TopologyByExample.SharedInterval
