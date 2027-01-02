/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Tests
import all TopologyByExample.Theorems.AlphaMoving.Quotients
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Moving selection on a space with compact labels

It suffices to test the label sets consisting of a converging
sequence and its limit. The sequence initially given in the
larger space can have arbitrarily many isolated terms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Labels.Model

variable {X K : Type*} [TopologicalSpace X] [T2Space X] [TopologicalSpace K]
  {e : K → X} {g : ℕ → K} {W : Kind → Set (Set ℕ)} {k : Kind}

theorem collapse (h : Model e g W) {D : Set X} (hd : IsCompact D)
    (hc : (𝓝ˢ (e ⁻¹' D)).IsCountablyGenerated) (hw : g ⁻¹' (e ⁻¹' D) ∈ W k)
    {a : X} (ha : a ∈ D) : Selects k (Collapse.mk D a) := by
  apply h.trace Collapse.continuous_mk (Collapse.isClosedMap_mk hd.isClosed)
    Collapse.surjective_mk <;> rw [collapse_fibre ha] <;> assumption

variable [T1Space K] [FirstCountableTopology K]

theorem motion_iff (h : Model e g W) : Motion.Level X k ↔
    ∀ (t : K) (F : Set K), t ∈ F → Converges t F → g ⁻¹' F ∈ W k := by
  rw [← Motion.sequence_iff]
  constructor
  · intro hs t F ht hf
    have hc := Fibres.countable_inside (K := univ) inferInstance (subset_univ _) ht hf
    have hk : IsCompact F := by simpa only [insert_eq_of_mem ht] using hf.isCompact_insert
    apply (h.read hk (countable_outer hk hc) ht).mp
    obtain ⟨z, hz, he⟩ := Fibres.enumerate hc ht hf
    have he' : e '' F = insert (e t) (range (e ∘ z)) := by
      rw [← he, image_insert_eq, ← range_comp]
    have aux (D : Set X) (hd : D = insert (e t) (range (e ∘ z))) :
        Selects k (Collapse.mk D (e t)) := by
      subst D
      exact hs _ _ ((h.embedding.continuous.tendsto t).comp hz)
    exact aux _ he'
  intro hw x z hz
  let D := insert x (range z)
  have hk : IsCompact D := hz.isCompact_insert_range
  have hd : Converges x D := by
    rw [show D = {x} ∪ range z from singleton_union.symm]
    exact Converges.union (fun _ _ ↦ (finite_singleton x).sdiff) (converges_range_of_tendsto hz)
  by_cases hx : x ∈ range e
  · obtain ⟨t, rfl⟩ := hx
    have hf : Converges t (e ⁻¹' D) :=
      (converges_image_iff h.embedding.isEmbedding rfl _).mp (hd.subset (image_preimage_subset _ _))
    have he := h.embedding.isProperMap.isCompact_preimage hk
    have hc := (((countable_range z).insert (e t)).preimage h.embedding.injective)
    exact h.collapse hk (countable_outer he hc) (hw _ _ (mem_insert _ _) hf) (mem_insert _ _)
  have hs := h.space_iff.mpr (fun t ↦ hw t {t} rfl (fun _ _ ↦ (finite_singleton t).sdiff))
  have hf := Finite.of_sdiff (hd _ ((h.isolated x hx).mem_nhds rfl)) (finite_singleton x)
  apply selects_of_finite_fibre Collapse.continuous_mk (Collapse.isClosedMap_mk hk.isClosed)
    Collapse.surjective_mk _ (fun a _ ↦ hs.out a)
  rwa [collapse_fibre (show x ∈ D from mem_insert _ _)]

end TopologyByExample.Alpha.Labels.Model
