/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LinkedWords
import Mathlib.Data.Finset.Union

/-!
# A finite obstruction to extending an intersection

For a fixed last index k, call a set F of earlier indices bad if no
word at the next level lies in the corresponding open sets and Uₖ.
For each piece in a finite cover of the current words, retain one bad
F having a witness in the piece for the smaller open sets Wᵢ, if any.

Suppose w witnesses such a bad intersection and w' witnesses the one
retained for its piece. The word w'w⁻¹xₖ lies in Uₖ. If w⁻¹xₖ is small
at each retained index, the word also lies in every open set for the
retained intersection, a contradiction.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.WeakPrecaliber

variable {G : Type} [Group G] [TopologicalSpace G]

theorem shrink [IsTopologicalGroup G] {U : Set G} (ho : IsOpen U) {x : G} (hx : x ∈ U) :
    ∃ W V : Set G, IsOpen W ∧ x ∈ W ∧ V ∈ 𝓝 (1 : G) ∧
      (∀ w ∈ W, ∀ v ∈ V, w * v ∈ U) ∧ ∀ v ∈ V, v * x ∈ U := by
  have h : {p : G × G | p.1 * p.2 ∈ U} ∈ 𝓝 (x, 1) :=
    (ho.preimage continuous_mul).mem_nhds (by simpa)
  obtain ⟨W, Y, hw, hxw, hy, hy1, hm⟩ := mem_nhds_prod_iff'.mp h
  have hv : {v : G | v * x ∈ U} ∈ 𝓝 (1 : G) :=
    (ho.preimage (continuous_mul_const _)).mem_nhds (by simpa)
  refine ⟨W, Y ∩ {v | v * x ∈ U}, hw, hxw, inter_mem (hy.mem_nhds hy1) hv, ?_,
    fun _ h => h.2⟩
  exact fun w hw v hv => hm (show (w, v) ∈ W ×ˢ Y from ⟨hw, hv.1⟩)

variable {I : Type} [LinearOrder I]

/-- The finite set R controls the addition of index k to any earlier intersection. -/
theorem finite_obstruction {B : Set I} {k : I} (hk : k ∈ B) (x : I → G)
    (U W V : I → Set G) (n : ℕ)
    (hm : ∀ i, ∀ w ∈ W i, ∀ v ∈ V i, w * v ∈ U i)
    (hu : ∀ v ∈ V k, v * x k ∈ U k)
    (hc : SmallCover (fun p => p.1 * p.2⁻¹) (V k) (words n (x '' B))) :
    ∃ R : Finset I, (∀ i ∈ R, i ∈ B ∧ i < k) ∧
      ∀ F : Finset I, (∀ i ∈ F, i ∈ B ∧ i < k) →
      ∀ w ∈ words n (x '' B), (∀ i ∈ F, w ∈ W i) →
      (∀ i ∈ R, w⁻¹ * x k ∈ V i) →
      ∃ z ∈ words (n + 1) (x '' B), z ∈ U k ∧ ∀ i ∈ F, z ∈ U i := by
  classical
  obtain ⟨D, T, hd, ht⟩ := hc
  let Bad (a : G) (F : Finset I) :=
    (∀ i ∈ F, i ∈ B ∧ i < k) ∧
    (∃ w ∈ words n (x '' B), w ∈ D a ∧ ∀ i ∈ F, w ∈ W i) ∧
    ¬ ∃ z ∈ words (n + 1) (x '' B), z ∈ U k ∧ ∀ i ∈ F, z ∈ U i
  have pick (a : G) : ∃ F : Finset I, (∀ i ∈ F, i ∈ B ∧ i < k) ∧
      ((∃ F, Bad a F) → Bad a F) := by
    by_cases h : ∃ F, Bad a F
    · obtain ⟨F, hf⟩ := h
      exact ⟨F, hf.1, fun _ => hf⟩
    · exact ⟨∅, by simp, fun h' => (h h').elim⟩
  choose f hf hbad using pick
  refine ⟨T.biUnion f, ?_, ?_⟩
  · intro i hi
    obtain ⟨a, _, hai⟩ := Finset.mem_biUnion.mp hi
    exact hf a i hai
  intro F hF w hw hW hR
  by_contra hn
  obtain ⟨a, ha, hwa⟩ := ht w hw
  obtain ⟨_, ⟨u, hul, hua, huw⟩, hno⟩ :=
    hbad a ⟨F, hF, ⟨w, hw, hwa, hW⟩, hn⟩
  refine hno ⟨_, word_step hul hw (mem_image_of_mem x hk), hu _ ((hd a).2 u hua w hwa), ?_⟩
  intro i hi
  rw [mul_assoc]
  exact hm i u (huw i hi) _ (hR i (Finset.mem_biUnion.mpr ⟨a, ha, hi⟩))

end TopologyByExample.OpenProblems.Resolved.WeakPrecaliber
