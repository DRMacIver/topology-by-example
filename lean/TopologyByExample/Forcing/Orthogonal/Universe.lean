/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Orthogonal.Defs
public import TopologyByExample.Forcing.Orthogonal.Principle
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Expressing weak separation by a sentence

Weak separation in a transitive model is given by a closed sentence of set theory.
In the universe it expresses weak separation for families of subsets of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

/-- A closed sentence expressing weak separation in every transitive model. -/
theorem WeakSeparationIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ WeakSeparationIn M :=
  HasSentence.of_uniform (by
    unfold WeakSeparationIn WeaklySeparates Hechler.Often
    uform_auto)

open Set UniverseCode

private noncomputable abbrev W : UniverseCode OmegaOne (aleph1In (univ : Set ZFSet.{0})) :=
  ord aleph1In_univ

private theorem weaklySeparates_iff {B : ZFSet.{0}} {X : OmegaOne → Set ℕ}
    (hX : ∀ i n, ZFSet.pair (W.enc i) (nat.enc n) ∈ B ↔ n ∈ X i) (d : Set OmegaOne) (H : Set ℕ) :
    WeaklySeparates (aleph1In (univ : Set ZFSet.{0})) B (W.subsetCode d) (nat.subsetCode H) ↔
      (∀ i ∈ d, (H ∩ X i).Finite) ∧
        ∀ i, (X i).Infinite → (∀ j ∈ d, (X i ∩ X j).Finite) → (H ∩ X i).Infinite := by
  unfold WeaklySeparates Hechler.Often
  simp only [W.all_subset_iff, W.all_iff, nat_often_iff, nat.enc_mem, hX, not_infinite]
  rfl

/-- In the universe of all sets the internal principle has its usual meaning. -/
theorem WeakSeparationIn.univ_iff :
    WeakSeparationIn (univ : Set ZFSet.{0}) ↔ WeakSeparation := by
  constructor
  · intro h X d
    let B := (W.pairs nat).subsetCode {p | p.2 ∈ X p.1}
    have hB : B ⊆ ZFSet.prod (aleph1In (univ : Set ZFSet.{0})) ZFSet.omega :=
      mem_powersetIn_univ.mp ((W.pairs nat).pow.mem _)
    have hX (i n) : ZFSet.pair (W.enc i) (nat.enc n) ∈ B ↔ n ∈ X i :=
      (W.pairs nat).enc_mem (a := (i, n))
    obtain ⟨H, -, hH, hs⟩ := h B (mem_univ _) hB _ (mem_univ _)
      (mem_powersetIn_univ.mp (W.pow.mem d))
    obtain ⟨H, rfl⟩ := (nat.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hH)
    exact ⟨H, (weaklySeparates_iff hX d H).mp hs⟩
  · intro h B _ _ d _ hd
    obtain ⟨d, rfl⟩ := (W.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hd)
    let X (i : OmegaOne) := {n | ZFSet.pair (W.enc i) (nat.enc n) ∈ B}
    obtain ⟨H, hs⟩ := h X d
    exact ⟨_, mem_univ _, mem_powersetIn_univ.mp (nat.pow.mem H),
      (weaklySeparates_iff (X := X) (fun _ _ ↦ Iff.rfl) d H).mpr hs⟩

end TopologyByExample.Forcing
