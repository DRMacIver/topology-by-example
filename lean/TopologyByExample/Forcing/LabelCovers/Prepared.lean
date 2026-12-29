/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.CoverBound
public import TopologyByExample.Forcing.LabelCovers.ShortLists

/-!
# Preparing a finite cover with earlier representatives

A countable family of labels suffices for all covers. Close a countable ordinal under choices
of intervals of matching petals for those labels, and then take a term whose petal lies above
the ordinal. A finite cover of its label can now be realized by representatives in the intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B R H I J p r k f : ZFSet.{u}}

/-- Prepare a term and finitely many covering labels for the backwards choice of petals. -/
theorem Petals.prepare (h : Petals V R I p r k) (hR : R ∈ V) (ht : Blocks V R)
    (hb : Good V B H) (hJ : J ∈ V) (hIJ : I ⊆ J)
    (hf : f ∈ V) (hff : ZFSet.IsFunc J B f) (hh : ∀ i ∈ J, apply f i ⊆ apply H i) :
    ∃ δ ∈ aleph1In V, ∅ ∈ δ ∧ ∃ i ∈ I, δ ∈ i ∧ (∀ x ∈ apply p i \ r, δ ∈ x) ∧
      ∃ F ∈ finSubsetsIn V (aleph1In V), Covers f F (apply f i) ∧
        ∀ j ∈ F, ∀ α ∈ δ, ∃ η ∈ δ, HasMatch V R H I p r f j α η := by
  obtain ⟨γ, hγ, he⟩ := h.matches ht hb hf fun _ hi ↦ apply_mem_codomain hff (hIJ hi)
  have hT := tail_mem h.mem hγ
  have hTI : tail I γ ⊆ I := fun _ hi ↦ (mem_tail.mp hi).1
  obtain ⟨β, hβ, hc⟩ := hb.cover_bound hT (fun _ hi ↦ h.sub (hTI hi)) hJ
    (fun _ hi ↦ hIJ (hTI hi)) hf hff fun i hi ↦ hh i (hIJ (hTI hi))
  have hβV := trans aleph1In_mem hβ
  have hK := inter_mem hT hβV
  have hcnt := isCountableIn_of_subset hK hβV (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (isCountableIn_of_mem_aleph1In hβ)
  have hm := def_match hR hb.marks h.mem h.family h.base hf
  obtain ⟨δ, hδ, h0, -, hd⟩ := closed_point (V := V)
    (R := fun α ξ ↦ ∀ j ∈ tail I γ ∩ β, ∃ η ∈ ξ, HasMatch V R H I p r f j α η)
    (by zfdef [hm]) fun α hα ↦ by
      have hαV := trans aleph1In_mem hα
      exact exists_countable_bound hK hcnt (R := fun j η ↦ HasMatch V R H I p r f j α η)
        (by zfdef [hm]) fun j hj ↦ he j (ZFSet.mem_inter.mp hj).1 α hα
  obtain ⟨ξ, hξ, hx⟩ := h.high δ hδ
  obtain ⟨ζ, hζ, hδζ, hξζ⟩ := bound_pair hδ hξ
  obtain ⟨i, hiT, hζi⟩ := tail_cofinal h.sub h.cofinal hγ ζ hζ
  have hi := hTI hiT
  obtain ⟨F, hF, hFK, hcov⟩ := hc i hiT
  refine ⟨δ, hδ, h0, i, hi, mem_aleph1In_trans (h.sub hi) hδζ hζi,
    hx i hi (mem_aleph1In_trans (h.sub hi) hξζ hζi), F, hF, hcov, fun j hj α hα ↦ ?_⟩
  obtain ⟨θ, hθ, ht⟩ := hd α hα
  obtain ⟨η, hη, hw⟩ := ht j (hFK hj)
  exact ⟨η, mem_aleph1In_trans hδ hη hθ, hw⟩

end TopologyByExample.Forcing.LabelCovers
