/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UrysohnsLemma

/-!
# Countably many continuous separators for compacta

Close a countable basis under finite unions. Given a compact set in an open set, first
cover it by a finite union of basis elements inside the open set. Shrink this union around
the compact set and repeat to obtain a second finite union whose closure lies in the first.
Urysohn functions for such nested pairs of finite unions give the desired sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.DendriteTheory

/-- A single sequence of continuous functions separates every compact set from the
complement of every open neighbourhood. -/
theorem exists_compact_bumps (X : Type*) [TopologicalSpace X] [SecondCountableTopology X]
    [T4Space X] :
    ∃ g : ℕ → X → ℝ, (∀ n, Continuous (g n)) ∧ (∀ n x, g n x ∈ Icc (0 : ℝ) 1) ∧
      ∀ (K U : Set X), IsCompact K → IsOpen U → K ⊆ U →
        ∃ n, (∀ z ∈ K, g n z = 0) ∧ ∀ z ∉ U, g n z = 1 := by
  classical
  let B := countableBasis X
  let V (s : Finset B) : Set X := ⋃ b ∈ s, (b : Set X)
  have hV (s : Finset B) : IsOpen (V s) :=
    isOpen_biUnion fun b _ ↦ isOpen_of_mem_countableBasis b.property
  have cover (K U : Set X) (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
      ∃ s, K ⊆ V s ∧ V s ⊆ U := by
    let I := {b : B // (b : Set X) ⊆ U}
    have hcov : K ⊆ ⋃ b : I, (b.val : Set X) := by
      intro x hx
      obtain ⟨b, hb, hxb, hbu⟩ :=
        (isBasis_countableBasis X).exists_subset_of_mem_open (hKU hx) hU
      exact mem_iUnion.mpr ⟨⟨⟨b, hb⟩, hbu⟩, hxb⟩
    obtain ⟨s, hs⟩ := hK.elim_finite_subcover _ (fun b : I ↦
      isOpen_of_mem_countableBasis b.val.property) hcov
    refine ⟨s.image Subtype.val, hs.trans ?_, ?_⟩
    · exact iUnion₂_subset fun b hb ↦ subset_biUnion_of_mem (Finset.mem_image_of_mem _ hb)
    · refine iUnion₂_subset fun b hb ↦ ?_
      obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hb
      exact a.property
  let P := {p : Finset B × Finset B // closure (V p.1) ⊆ V p.2}
  have : Nonempty P := ⟨⟨(∅, ∅), by simp [V]⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat P
  have sep (n : ℕ) := exists_continuous_zero_one_of_isClosed
    (isClosed_closure (s := V (e n).val.1)) (hV (e n).val.2).isClosed_compl
    (disjoint_compl_right.mono_left (e n).property)
  choose g hg₀ hg₁ hgr using sep
  refine ⟨fun n ↦ g n, fun n ↦ (g n).continuous, hgr, ?_⟩
  intro K U hK hU hKU
  obtain ⟨t, hKt, ht⟩ := cover K U hK hU hKU
  obtain ⟨W, hW, hKW, hWt⟩ := hK.exists_isOpen_closure_subset ((hV t).mem_nhdsSet.mpr hKt)
  obtain ⟨s, hKs, hs⟩ := cover K W hK hW hKW
  obtain ⟨n, hn⟩ := he ⟨(s, t), (closure_mono hs).trans hWt⟩
  refine ⟨n, fun z hz ↦ hg₀ n ?_, fun z hz ↦ hg₁ n ?_⟩
  · rw [hn]
    exact subset_closure (hKs hz)
  · rw [hn]
    exact fun h ↦ hz (ht h)

end TopologyByExample.DendriteTheory
