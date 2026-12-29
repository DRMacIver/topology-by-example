/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Tails

/-!
# Infinitely many approximations in a bounded part of a list

Choose a countable limit ordinal closed under the choices of approximating segments. Any finite
set of forbidden indices meets that ordinal in a bounded subset. A single cutoff for the tests
of agreement works for all the remaining segments, since there are only countably many of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B H n f I J δ i : ZFSet.{u}}

private theorem many_of_segments {S : ZFSet.{u} → ZFSet.{u} → Prop}
    (hH : H ∈ V) (hn : n ∈ ZFSet.omega) (hf : f ∈ V) (hI : I ∈ V)
    (hi : i ∈ J) (hiV : i ∈ V) (hs : I ⊆ J) (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ)
    (hl : ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β) (hb : I ⊆ δ) (ho : ∀ j ∈ I, S i j)
    (ha : ∀ α ∈ δ, Approx V H n f (tail I α) (apply f i)) :
    Many V S H n J f := by
  have hd := def_approxAt hH (trans omega_mem hn) hf
  obtain ⟨ξ, hξ, hw⟩ := exists_countable_bound (trans aleph1In_mem hδ)
    (isCountableIn_of_mem_aleph1In hδ)
    (R := fun α ξ ↦ ApproxAt V H n f (tail I α) (apply f i) ξ)
    (by unfold tail; zfdef [hd]) ha
  refine ⟨i, hi, ξ, hξ, fun D hD he F hF ↦ ?_⟩
  obtain ⟨α, hα, hh⟩ := exists_bound_of_finite (K := F ∩ δ)
    ((finite_of_mem_finSubsetsIn aleph1In_mem hF).subset fun _ hx ↦ (ZFSet.mem_inter.mp hx).1)
    (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) hδ h0 hl
  obtain ⟨β, hβ, hx⟩ := hw α hα
  obtain ⟨j, hj, hjβ, hm⟩ := hx D hD fun d hd h ↦ he d hd (mem_aleph1In_trans hξ h hβ)
  obtain ⟨hj, hαj⟩ := mem_tail.mp hj
  exact ⟨j, hs hj, mem_aleph1In_trans hξ hjβ hβ, ho j hj,
    fun h ↦ ZFSet.mem_asymm hαj (hh (ZFSet.mem_inter.mpr ⟨h, hb hj⟩)), hm⟩

/-- A term with infinitely many earlier matches for each high test. -/
theorem Good.many_left (h : Good V B H) (hn : n ∈ ZFSet.omega)
    (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (hf : f ∈ V) (hff : ZFSet.IsFunc J (funsIn V n B) f) :
    Many V (fun i j ↦ j ∈ i) H n J f := by
  have hd := def_approx h.marks (trans omega_mem hn)
  obtain ⟨δ, hδ, h0, hl, hw⟩ := closed_point (V := V)
    (R := fun α β ↦ ∀ i ∈ tail J α, Approx V H n f (tail J α ∩ β) (apply f i))
    (by unfold tail; zfdef [hd]) fun α hα ↦
      (h.dense n hn).initial h.mem h.marks hn (tail_mem hJ hα)
        (fun _ hi ↦ hs (mem_tail.mp hi).1) hf
        fun _ hi ↦ apply_mem_codomain hff (mem_tail.mp hi).1
  obtain ⟨i, hi, hδi⟩ := hu δ hδ
  refine many_of_segments h.marks hn hf (inter_mem hJ (trans aleph1In_mem hδ))
    hi (trans hJ hi) (fun _ hj ↦ (ZFSet.mem_inter.mp hj).1) hδ h0 hl
    (fun _ hj ↦ (ZFSet.mem_inter.mp hj).2)
    (fun _ hj ↦ mem_aleph1In_trans (hs hi) (ZFSet.mem_inter.mp hj).2 hδi) fun α hα ↦ ?_
  obtain ⟨β, hβ, hb⟩ := hw α hα
  refine (hb i (mem_tail.mpr ⟨hi, mem_aleph1In_trans (hs hi) hα hδi⟩)).mono fun j hj ↦ ?_
  obtain ⟨hj, hjβ⟩ := ZFSet.mem_inter.mp hj
  obtain ⟨hj, hαj⟩ := mem_tail.mp hj
  exact mem_tail.mpr ⟨ZFSet.mem_inter.mpr ⟨hj, mem_aleph1In_trans hδ hjβ hβ⟩, hαj⟩

/-- A term with infinitely many later matches for each high test. -/
theorem Good.many_right (h : Good V B H) (hn : n ∈ ZFSet.omega)
    (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (hf : f ∈ V) (hff : ZFSet.IsFunc J (funsIn V n B) f) :
    Many V (fun i j ↦ i ∈ j) H n J f := by
  obtain ⟨γ, hγ, hh⟩ := (h.dense n hn).tails h.mem h.marks hn hJ hs hf
    fun _ hj ↦ apply_mem_codomain hff hj
  obtain ⟨i, hi, hγi⟩ := hu γ hγ
  have hiV := trans hJ hi
  have hd := def_approxAt h.marks (trans omega_mem hn) hf
  obtain ⟨δ, hδ, h0, hl, hw⟩ := closed_point (V := V)
    (R := fun α ξ ↦ ApproxAt V H n f (tail J (α ∪ i)) (apply f i) ξ)
    (by unfold tail; zfdef [hd]) fun α hα ↦ hh i hi hγi _
      (union_mem_of_isOrdinal isOrdinal_aleph1In hα (hs hi))
  refine many_of_segments h.marks hn hf (tail_mem (inter_mem hJ (trans aleph1In_mem hδ)) (hs hi))
    hi hiV (fun _ hj ↦ (ZFSet.mem_inter.mp (mem_tail.mp hj).1).1) hδ h0 hl
    (fun _ hj ↦ (ZFSet.mem_inter.mp (mem_tail.mp hj).1).2)
    (fun _ hj ↦ (mem_tail.mp hj).2) fun α hα ↦ ?_
  obtain ⟨β, hβ, hb⟩ := hw α hα
  refine ⟨β, isOrdinal_aleph1In.isTransitive _ hδ hβ, fun D hD he ↦ ?_⟩
  obtain ⟨j, hj, hjβ, hm⟩ := hb D hD he
  obtain ⟨hj, huj⟩ := mem_tail.mp hj
  have ho := isOrdinal_aleph1In.mem (hs hj)
  have hαj := (isOrdinal_aleph1In.mem
    (isOrdinal_aleph1In.isTransitive _ hδ hα)).mem_of_subset_of_mem ho
      (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) huj
  have hij := (isOrdinal_aleph1In.mem (hs hi)).mem_of_subset_of_mem ho
    (fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)) huj
  exact ⟨j, mem_tail.mpr ⟨mem_tail.mpr ⟨ZFSet.mem_inter.mpr
    ⟨hj, mem_aleph1In_trans hδ hjβ hβ⟩, hij⟩, hαj⟩, hjβ, hm⟩

/-- The earlier matching test on a cofinal subset of the original list. -/
theorem Good.many_left_subset (h : Good V B H) (hn : n ∈ ZFSet.omega)
    (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (_hI : I ∈ V) (hIJ : J ⊆ I) (hf : f ∈ V) (hff : ZFSet.IsFunc I (funsIn V n B) f) :
    Many V (fun i j ↦ j ∈ i) H n J f :=
  Many.of_restrict hff hIJ (h.many_left hn hJ hs hu (restrict_mem hf hJ)
    (isFunc_restrict_of_subset hff hIJ))

/-- The later matching test on a cofinal subset of the original list. -/
theorem Good.many_right_subset (h : Good V B H) (hn : n ∈ ZFSet.omega)
    (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (_hI : I ∈ V) (hIJ : J ⊆ I) (hf : f ∈ V) (hff : ZFSet.IsFunc I (funsIn V n B) f) :
    Many V (fun i j ↦ i ∈ j) H n J f :=
  Many.of_restrict hff hIJ (h.many_right hn hJ hs hu (restrict_mem hf hJ)
    (isFunc_restrict_of_subset hff hIJ))

end TopologyByExample.Forcing.LabelCovers
