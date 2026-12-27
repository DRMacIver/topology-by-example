/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerBlocks

/-!
# Countable dense sets without injective convergent sequences

Every injective sequence in the dense family has a subsequence
alternating in one coordinate. This forbids a limit anywhere in a
power of a T₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal

variable {X I : Type} [TopologicalSpace X] [T1Space X]

theorem Blocks.Reads.diverges {a b : X} {u : ℕ → I → X}
    (hu : Blocks.Reads a b u) (he : a ≠ b) (x : I → X) : ¬Tendsto u atTop (𝓝 x) := by
  classical
  intro ht
  obtain ⟨i, h⟩ := hu {n | n % 2 = 0}
  have hv := (continuous_apply i).continuousAt.tendsto.comp ht
  have avoid (z : X) (hz : x i ≠ z) : ∃ N, ∀ n ≥ N, u n i ≠ z :=
    eventually_atTop.mp (hv.eventually
      (isClosed_singleton.isOpen_compl.eventually_mem (show x i ∈ ({z} : Set X)ᶜ from hz)))
  by_cases hx : x i = a
  · obtain ⟨N, hN⟩ := avoid b (hx ▸ he)
    exact hN (2 * N + 1) (by omega) ((h _).trans (ite_eq_right (by simp)))
  obtain ⟨N, hN⟩ := avoid a hx
  exact hN (2 * N) (by omega) ((h _).trans (ite_eq_left (by simp)))

variable [Nontrivial X] [SeparableSpace X]

theorem divergent_dense (h : #I = 𝔠) :
    ∃ D : Set (I → X), D.Countable ∧ Dense D ∧
      ∀ u : ℕ → I → X, Injective u → (∀ n, u n ∈ D) →
        ∀ x : I → X, ¬Tendsto u atTop (𝓝 x) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨D, hc, hd, hm⟩ := Blocks.dense_rows a b h
  refine ⟨D, hc, hd, fun u hi hu x ht ↦ ?_⟩
  obtain ⟨φ, hφ, he⟩ := hm u hi hu
  exact he.diverges hab x (ht.comp hφ.tendsto_atTop)

theorem continuum_not_seq_compact (h : #I = 𝔠) : ¬SeqCompactSpace (I → X) := by
  intro hs
  have : Infinite I := aleph0_le_mk_iff.mp (h ▸ aleph0_le_continuum)
  obtain ⟨D, -, hd, hn⟩ := divergent_dense (X := X) h
  have : Infinite D := hd.infinite.to_subtype
  let e := Infinite.natEmbedding D
  let u (n : ℕ) := (e n).val
  have hu : Injective u := Subtype.val_injective.comp e.injective
  obtain ⟨x, -, φ, hφ, ht⟩ := hs.isSeqCompact_univ (x := u) fun _ ↦ mem_univ _
  exact hn _ (hu.comp hφ.injective) (fun _ ↦ Subtype.property _) x ht

theorem SplitSet.no_seq (A : SplitSet) (I : Type) (h : #I = 𝔠) :
    ¬SeqCompactSpace (I → A.Point) := by
  have := A.nontrivial
  have := OpenProblems.Solutions.TbeOp0149.separableSpace A.oscillates
  exact continuum_not_seq_compact h

end TopologyByExample.SplitPower
