/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Sequences

/-!
# Sequentially compact extremally disconnected spaces are locally connected

In an extremally disconnected space disjoint open sets have disjoint closures. In a sequentially
compact such space there is no strictly decreasing sequence `C₀ ⊋ C₁ ⊋ ⋯` of clopen sets: pick
`xₙ ∈ Cₙ \ Cₙ₊₁`, take a convergent subsequence, and separate the even-indexed and odd-indexed
differences `Cₙ \ Cₙ₊₁` into two disjoint open sets whose closures both contain the limit.
Hence every point `x` lies in a smallest clopen set `M`. Any two nonempty open subsets of `M`
meet, since otherwise the closure of one of them would be a clopen set whose removal from `M`
leaves a smaller clopen set containing `x`. So `U ∩ M` is a connected open neighbourhood of `x`
inside any open `U ∋ x`. No separation axiom is used.

Main result: `TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_seqCompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a sequentially compact extremally disconnected space, there is no strictly decreasing
sequence of clopen sets. -/
theorem false_of_strictAnti_isClopen [ExtremallyDisconnected X] [SeqCompactSpace X]
    (C : ℕ → Set X) (hC : ∀ n, IsClopen (C n)) (hsub : ∀ n, C (n + 1) ⊆ C n)
    (hne : ∀ n, (C n \ C (n + 1)).Nonempty) : False := by
  choose u hu using hne
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq u
  let D : ℕ → Set X := fun n ↦ C n \ C (n + 1)
  have hDo : ∀ n, IsOpen (D n) := fun n ↦ (hC n).isOpen.sdiff (hC (n + 1)).isClosed
  have hanti : Antitone C := antitone_nat_of_succ_le hsub
  have hdisj : ∀ n m, n < m → Disjoint (D n) (D m) := fun n m h ↦
    disjoint_left.2 fun z hz hz' ↦ hz.2 (hanti (Nat.succ_le_of_lt h) hz'.1)
  have hEO : Disjoint (⋃ k, D (φ (2 * k))) (⋃ k, D (φ (2 * k + 1))) := by
    refine disjoint_iUnion_left.2 fun k ↦ disjoint_iUnion_right.2 fun j ↦ ?_
    have hne : φ (2 * k) ≠ φ (2 * j + 1) := fun h ↦ by have := hφ.injective h; omega
    rcases lt_or_gt_of_ne hne with h | h
    · exact hdisj _ _ h
    · exact (hdisj _ _ h).symm
  have h2 : Tendsto (fun k : ℕ ↦ 2 * k) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ by simp only [id]; omega) tendsto_id
  have h2' : Tendsto (fun k : ℕ ↦ 2 * k + 1) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ by simp only [id]; omega) tendsto_id
  have hyE : y ∈ closure (⋃ k, D (φ (2 * k))) :=
    mem_closure_of_tendsto (hy.comp h2) (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hu _⟩)
  have hyO : y ∈ closure (⋃ k, D (φ (2 * k + 1))) :=
    mem_closure_of_tendsto (hy.comp h2') (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hu _⟩)
  exact disjoint_left.1 (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hEO
    (isOpen_iUnion fun _ ↦ hDo _) (isOpen_iUnion fun _ ↦ hDo _)) hyE hyO

/-- In a sequentially compact extremally disconnected space, every point lies in a smallest
clopen set. -/
theorem exists_minimal_isClopen [ExtremallyDisconnected X] [SeqCompactSpace X] (x : X) :
    ∃ M : Set X, IsClopen M ∧ x ∈ M ∧ ∀ D : Set X, IsClopen D → x ∈ D → M ⊆ D := by
  by_contra h
  push Not at h
  let S := {M : Set X // IsClopen M ∧ x ∈ M}
  have step : ∀ M : S, ∃ N : S, N.val ⊆ M.val ∧ (M.val \ N.val).Nonempty := by
    intro M
    obtain ⟨D, hD, hxD, hMD⟩ := h M.val M.property.1 M.property.2
    refine ⟨⟨M.val ∩ D, M.property.1.inter hD, M.property.2, hxD⟩, inter_subset_left, ?_⟩
    obtain ⟨z, hzM, hzD⟩ := not_subset.1 hMD
    exact ⟨z, hzM, fun hz ↦ hzD hz.2⟩
  choose g hg₁ hg₂ using step
  let seq : ℕ → S := fun n ↦ g^[n] ⟨univ, isClopen_univ, mem_univ x⟩
  refine false_of_strictAnti_isClopen (fun n ↦ (seq n).val) (fun n ↦ (seq n).property.1)
    (fun n ↦ ?_) (fun n ↦ ?_)
  · simp only [seq, Function.iterate_succ_apply']
    exact hg₁ _
  · simp only [seq, Function.iterate_succ_apply']
    exact hg₂ _

/-- A sequentially compact extremally disconnected space is locally connected. -/
theorem locallyConnectedSpace_of_extremallyDisconnected_seqCompact [ExtremallyDisconnected X]
    [SeqCompactSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x N hN
  obtain ⟨U, hUN, hUo, hxU⟩ := mem_nhds_iff.1 hN
  obtain ⟨M, hM, hxM, hmin⟩ := exists_minimal_isClopen x
  have hcl : ∀ Z : Set X, IsOpen Z → IsClopen (closure Z) := fun Z hZ ↦
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure Z hZ⟩
  have hyper : ∀ V W : Set X, IsOpen V → IsOpen W → V ⊆ M → W ⊆ M → V.Nonempty →
      W.Nonempty → (V ∩ W).Nonempty := by
    intro V W hV hW hVM hWM ⟨v, hv⟩ ⟨w, hw⟩
    by_contra hVW
    rw [not_nonempty_iff_eq_empty] at hVW
    have hdisj : Disjoint (closure V) (closure W) :=
      ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
        (disjoint_iff_inter_eq_empty.2 hVW) hV hW
    by_cases hxV : x ∈ closure V
    · have hxW : x ∉ closure W := fun h ↦ disjoint_left.1 hdisj hxV h
      exact (hmin _ (hM.diff (hcl W hW)) ⟨hxM, hxW⟩ (hWM hw)).2 (subset_closure hw)
    · exact (hmin _ (hM.diff (hcl V hV)) ⟨hxM, hxV⟩ (hVM hv)).2 (subset_closure hv)
  have hUMo : IsOpen (U ∩ M) := hUo.inter hM.isOpen
  refine ⟨U ∩ M, inter_subset_left.trans hUN, hUMo, ⟨hxU, hxM⟩, ⟨x, hxU, hxM⟩, ?_⟩
  intro P Q hP hQ _ hUP hUQ
  obtain ⟨z, ⟨hz, hzP⟩, -, hzQ⟩ := hyper _ _ (hUMo.inter hP) (hUMo.inter hQ)
    (fun z hz ↦ hz.1.2) (fun z hz ↦ hz.1.2) hUP hUQ
  exact ⟨z, hz, hzP, hzQ⟩

end TopologyByExample
