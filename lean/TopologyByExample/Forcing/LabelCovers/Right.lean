/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Locate
public import TopologyByExample.Forcing.LabelCovers.Unbounded

/-!
# Preservation of approximation by later terms

For the term approximated by every compatible tail, choose the countable cut above the entire
condition. The lower part of any strengthening still extends this condition, and the petals
of the terms compatible with that lower part are valid attachments. They furnish bounded
approximations compatible with the whole strengthening.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R B H J I n f p r k i t : ZFSet.{u}}

private theorem Petals.approx_high (h : Petals V R I p r k) (hR : R ∈ V)
    (hi : i ∈ I) (htr : r ⊆ t)
    (ha : ∀ γ ∈ aleph1In V,
      Approx V H n f (compatibleTail (poset hR) I p t γ) (apply f i))
    {η : ZFSet.{u}} (hη : η ∈ aleph1In V) :
    Approx V H n f (LabelCovers.high V (tail I i) k (Attached V R p t) η) (apply f i) := by
  obtain ⟨α, hα, hh⟩ := h.high η hη
  obtain ⟨γ, hγ, hαγ, hiγ⟩ := bound_pair hα (h.sub hi)
  refine (ha γ hγ).mono fun j hj ↦ ?_
  obtain ⟨hj, hγj, hc⟩ := ZFSet.mem_sep.mp hj
  have hj1 := h.sub hj
  refine ZFSet.mem_sep.mpr
    ⟨mem_tail.mpr ⟨hj, mem_aleph1In_trans hj1 hiγ hγj⟩, _, h.finite hj,
      fun x hx ↦ ZFSet.mem_asymm (hh j hj (mem_aleph1In_trans hj1 hαγ hγj) x hx),
      h.size j hj, ?_, fun x hx ↦ ?_⟩
  · exact subset_mem_poset (union_mem_poset hc) fun _ hy ↦
      ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hy).imp_right fun hz ↦ (ZFSet.mem_sdiff.mp hz).1)
  · by_cases hr : x ∈ r
    · exact ZFSet.mem_union.mpr (.inl (htr hr))
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨hx, hr⟩))

/-- The finite free set poset satisfies the criterion for matches among later terms. -/
theorem Good.hits_right (h : Good V B H) (hR : R ∈ V) (ht : Blocks V R) :
    Hits (poset hR) B H (fun i j ↦ i ∈ j) := by
  intro n hn J hJ hs hu f hf hff p hp hpf
  obtain ⟨I, hIJ, r, k, he⟩ := exists_petals hJ hs hu hp hpf (R := R)
    fun _ hi ↦ apply_mem_codomain hpf hi
  obtain ⟨i, hi, ha⟩ := h.compatible_tails hR ht hn he.mem he.sub he.cofinal hf
    (fun _ hi ↦ apply_mem_codomain hff (hIJ hi)) hp
  have hiP := apply_mem_codomain hpf (hIJ hi)
  obtain ⟨α, hα, hpi⟩ := bound_fin (mem_poset.mp hiP).1
  obtain ⟨δ, hδ, hαδ, hw⟩ := (h.dense n hn).locate hR ht h.mem h.marks
    (trans omega_mem hn) (tail_mem he.mem (he.sub hi))
    (fun _ hj ↦ he.sub (mem_tail.mp hj).1) hf hp hα
  obtain ⟨ξ, hξ, hδξ, hd⟩ := hw _ (apply_mem_codomain hff (hIJ hi))
  refine ⟨i, hIJ hi, _, hiP, .refl hiP, ξ, hξ, fun t ht hti D hD hhigh ↦ ?_⟩
  have htP : t ∩ δ ∈ (poset hR).P :=
    subset_mem_poset ht fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  have hiT : apply p i ⊆ t ∩ δ := fun _ hx ↦ ZFSet.mem_inter.mpr
    ⟨(le_iff.mp hti).2.2 hx, mem_aleph1In_trans hδ (hpi hx) hαδ⟩
  have htail := ha _ htP (le_iff.mpr ⟨htP, hiP, hiT⟩)
  obtain ⟨j, hj, hjδ, hm, hc⟩ := hd t ht ⟨k, he.nat, fun η hη ↦
    he.approx_high hR hi (fun _ hx ↦ hiT (he.root i hi hx)) htail (mem_aleph1_trans hη hδ)⟩
    D hD hhigh
  obtain ⟨hj, hij⟩ := mem_tail.mp hj
  exact ⟨j, hIJ hj, mem_aleph1In_trans hξ hjδ hδξ, hij, hm, hc⟩

end TopologyByExample.Forcing.LabelCovers
