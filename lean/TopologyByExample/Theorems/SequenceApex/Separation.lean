/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceApex.Basic
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.UrysohnsLemma

/-!
# Complete regularity from punctured ambient spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

variable {I X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] [T2Space Z]
  {j : X → Z} {s : X → I → ℕ → Z}

namespace Trace

variable (h : Trace j s)
include h

/-- An ambient convergent sequence together with its limit forms a closed
set. Its trace in the refined space is discrete. -/
theorem sequentially_discrete : SequentiallyDiscreteSpace X := by
  refine ⟨fun f x hf ↦ ?_⟩
  have hc : IsClosed (j '' insert x (range f)) := by
    rw [image_insert_eq, ← range_comp]
    exact ((h.continuous.tendsto x).comp hf).isCompact_insert_range.isClosed
  obtain ⟨O, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp
    (h.external hc).2 x (mem_insert _ _)
  have hx : x ∈ O := (show x ∈ O ∩ insert x (range f) by rw [he]; rfl).1
  exact (hf.eventually (ho.mem_nhds hx)).mono fun n hn ↦
    show f n ∈ ({x} : Set X) from he ▸ ⟨hn, Or.inr (mem_range_self n)⟩

private theorem cutoff [Finite I] {x : X} {O : Set Z} (ho : IsOpen O)
    (ht : Tails (s x) O) [NormalSpace ({j x}ᶜ : Set Z)] :
    ∃ g : Z → unitInterval, g (j x) = 0 ∧ (∀ z, z ≠ j x → z ∉ O → g z = 1) ∧
      (∀ V, IsOpen V → IsOpen ({j x}ᶜ ∩ g ⁻¹' V)) ∧
      Tails (s x) ({j x}ᶜ ∩ g ⁻¹' {0}) := by
  classical
  let P : Set Z := {j x}ᶜ
  let v : P → Z := Subtype.val
  choose N hN using fun i ↦ eventually_atTop.mp (ht i)
  let R (i : I) := insert (j x) (range fun n ↦ s x i (n + N i))
  have hr : IsClosed (⋃ i, R i) := isClosed_iUnion_of_finite fun i ↦
    ((tendsto_add_atTop_iff_nat (N i)).mpr (h.tend x i)).isCompact_insert_range.isClosed
  have hd : Disjoint (v ⁻¹' ⋃ i, R i) (v ⁻¹' Oᶜ) := by
    refine disjoint_left.mpr fun z hz hn ↦ hn ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    obtain ⟨n, he⟩ := hi.resolve_left z.property
    rw [← he]
    exact hN i _ (Nat.le_add_left _ _)
  obtain ⟨f, hzero, hone, hbound⟩ := exists_continuous_zero_one_of_isClosed
    (hr.preimage continuous_subtypeVal) (ho.isClosed_compl.preimage continuous_subtypeVal) hd
  let g (z : Z) : unitInterval := if hz : z ∈ P then ⟨f ⟨z, hz⟩, hbound _⟩ else 0
  have hg (z : P) : (g z.val : ℝ) = f z := by simp [g, z.property]
  refine ⟨g, dite_eq_right (show j x ∉ P from fun hn ↦ hn rfl), ?_, ?_, ?_⟩
  · intro z hz hn
    exact Subtype.ext ((hg ⟨z, hz⟩).trans (hone (show (⟨z, hz⟩ : P) ∈ v ⁻¹' Oᶜ from hn)))
  · intro V hv
    have c : Continuous (g ∘ v) := by
      apply continuous_induced_rng.mpr
      exact f.continuous.congr fun z ↦ (hg z).symm
    rw [show {j x}ᶜ ∩ g ⁻¹' V = v '' ((g ∘ v) ⁻¹' V) by
      rw [preimage_comp, image_preimage_eq_inter_range, inter_comm, Subtype.range_val]]
    exact isOpen_compl_singleton.isOpenMap_subtypeVal _ (hv.preimage c)
  intro i
  refine (eventually_ge_atTop (N i)).mono fun n hn ↦ ?_
  have hz : s x i n ∈ P := fun he ↦ h.away x i n ⟨x, (show s x i n = j x from he).symm⟩
  refine ⟨hz, Subtype.ext ((hg ⟨_, hz⟩).trans (hzero ?_))⟩
  exact mem_iUnion.mpr ⟨i, Or.inr ⟨n - N i, by simp only [Nat.sub_add_cancel hn]⟩⟩

/-- Finitely many sequences suffice for complete regularity whenever
the ambient space is Hausdorff and its punctures are normal. -/
theorem completely_regular [Finite I] (hn : ∀ x : X, NormalSpace ({j x}ᶜ : Set Z)) :
    CompletelyRegularSpace X := by
  refine completelyRegularSpace_iff_isOpen.mpr fun x U hu hx ↦ ?_
  obtain ⟨O, ho, ht, hs⟩ := (h.opens _).mp hu x hx
  have := hn x
  obtain ⟨g, hzero, hone, hop, htail⟩ := h.cutoff ho ht
  refine ⟨g ∘ j, continuous_def.mpr fun V hv ↦ (h.opens _).mpr fun y hy ↦ ?_, hzero, ?_⟩
  · refine ⟨_, hop V hv, ?_, fun _ hm ↦ hm.2⟩
    by_cases he : y = x
    · subst y
      exact fun i ↦ (htail i).mono fun n hm ↦ ⟨hm.1, show g (s x i n) ∈ V by
        rw [show g (s x i n) = 0 from hm.2, ← hzero]; exact hy⟩
    exact fun i ↦ (h.tend y i).eventually
      ((hop V hv).mem_nhds (show j y ∈ _ from ⟨h.injective.ne he, hy⟩))
  exact fun y hy ↦ hone _ (h.injective.ne fun he ↦ hy (he.symm ▸ hx)) fun hm ↦ hy (hs hm)

end Trace

end TopologyByExample.SequenceApex
