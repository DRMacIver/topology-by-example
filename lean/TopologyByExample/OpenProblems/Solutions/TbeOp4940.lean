/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# TBE-OP-4940: compact-open inversion can fail on a disjoint sum

We prove `disproved : ¬ TransferSumCompactOpenHomeoGroup`. Let `L` be a convergent sequence with
its limit (`OnePoint ℕ`) and `R` a countably infinite discrete space; both homeomorphism groups
are topological groups in the compact-open topology. On `L ⊕ R` the homeomorphisms `shift n`
fix every point of index below `n` and the limit, shift the tail of `L` one step forward, send
the `n`-th point of `R` to the `n`-th point of `L` and shift the tail of `R` one step back. They
converge to the identity in the compact-open topology, but every inverse sends a point of the
compact open set `L` out of `L`, so inversion is not continuous.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4940

open Set Filter Topology
open scoped _root_.OnePoint
open HomeoGroups

private abbrev Space := OnePoint ℕ ⊕ ℕ

private def left (j : ℕ) : Space := Sum.inl (j : OnePoint ℕ)

private def right (j : ℕ) : Space := Sum.inr j

private def limitPoint : Space := Sum.inl ∞

private theorem tendsto_left : Tendsto left atTop (𝓝 limitPoint) := by
  apply (continuous_inl.tendsto (∞ : OnePoint ℕ)).comp
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] using
    (OnePoint.tendsto_coe_infty (X := ℕ))

private def join (a b : ℕ → Space) : Space → Space :=
  Sum.elim (fun p ↦ p.elim limitPoint a) b

private theorem continuous_join {a b : ℕ → Space} (ha : Tendsto a atTop (𝓝 limitPoint)) :
    Continuous (join a b) :=
  (OnePoint.continuous_iff_from_nat _ |>.2 ha).sumElim continuous_of_discreteTopology

private def grow (a : ℕ → Space) (n j : ℕ) : Space :=
  if j < n then a j else a (j + 1)

private def shrink (a b : ℕ → Space) (n j : ℕ) : Space :=
  if j < n then a j else if j = n then b n else a (j - 1)

private def forward (n : ℕ) := join (grow left n) (shrink right left n)

private def backward (n : ℕ) := join (shrink left right n) (grow right n)

private theorem inverse_left (n : ℕ) : Function.LeftInverse (backward n) (forward n) := by
  rintro (p | j)
  · induction p using OnePoint.rec with
    | infty => rfl
    | coe j =>
      change backward n (grow left n j) = left j
      by_cases hj : j < n
      · simp [grow, hj, backward, join, left, shrink]
      · have hgt : n < j + 1 := by omega
        simp [grow, hj, backward, join, left, shrink, hgt.ne', hgt.not_gt]
  · change backward n (shrink right left n j) = right j
    rcases lt_trichotomy j n with hj | rfl | hj
    · simp [shrink, hj, backward, join, right, grow]
    · simp [shrink, backward, join, left]
    · have he : j - 1 + 1 = j := by omega
      have hge : ¬ j - 1 < n := by omega
      simp [shrink, hj.not_gt, hj.ne', backward, join, right, grow, hge, he]

private theorem inverse_right (n : ℕ) : Function.RightInverse (backward n) (forward n) := by
  rintro (p | j)
  · induction p using OnePoint.rec with
    | infty => rfl
    | coe j =>
      change forward n (shrink left right n j) = left j
      rcases lt_trichotomy j n with hj | rfl | hj
      · simp [shrink, hj, forward, join, left, grow]
      · simp [shrink, forward, join, right]
      · have he : j - 1 + 1 = j := by omega
        have hge : ¬ j - 1 < n := by omega
        simp [shrink, hj.not_gt, hj.ne', forward, join, left, grow, hge, he]
  · change forward n (grow right n j) = right j
    by_cases hj : j < n
    · simp [grow, hj, forward, join, right, shrink]
    · have hgt : n < j + 1 := by omega
      simp [grow, hj, forward, join, right, shrink, hgt.ne', hgt.not_gt]

private def shift (n : ℕ) : Space ≃ₜ Space where
  toFun := forward n
  invFun := backward n
  left_inv := inverse_left n
  right_inv := inverse_right n
  continuous_toFun := by
    apply continuous_join
    apply (tendsto_left.comp (tendsto_add_atTop_nat 1)).congr'
    filter_upwards [eventually_ge_atTop n] with j hj
    simp [grow, hj.not_gt]
  continuous_invFun := by
    apply continuous_join
    apply (tendsto_left.comp (tendsto_sub_atTop_nat 1)).congr'
    filter_upwards [eventually_gt_atTop n] with j hj
    simp [shrink, hj.not_gt, hj.ne']

private theorem tendsToIdentity :
    let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
    Tendsto shift atTop (𝓝 (Homeomorph.refl Space)) := by
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  have hi : IsInducing (Homeomorph.toContinuousMap : (Space ≃ₜ Space) → C(Space, Space)) := ⟨rfl⟩
  apply hi.tendsto_nhds_iff.mpr
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU hid
  have hKU : K ⊆ U := hid
  have hright : (right ⁻¹' K).Finite :=
    (Topology.IsClosedEmbedding.inr.isCompact_preimage hK).finite_of_discrete
  obtain ⟨b, hb⟩ := hright.bddAbove
  have hleft : ∀ᶠ j in atTop, left j ∈ K → left (j + 1) ∈ U := by
    by_cases hlim : limitPoint ∈ K
    · exact ((tendsto_left.comp (tendsto_add_atTop_nat 1)).eventually
        (hU.mem_nhds (hKU hlim))).mono fun _ hj _ ↦ hj
    · exact (tendsto_left.eventually (hK.isClosed.isOpen_compl.mem_nhds hlim)).mono
        fun _ hj h ↦ (hj h).elim
  obtain ⟨a, ha⟩ := eventually_atTop.1 hleft
  filter_upwards [eventually_ge_atTop a, eventually_gt_atTop b] with n han hbn
  intro z hz
  rcases z with p | j
  · induction p using OnePoint.rec with
    | infty => exact hKU hz
    | coe j =>
      change grow left n j ∈ U
      unfold grow
      split_ifs with hj
      · exact hKU hz
      · exact ha j (han.trans (le_of_not_gt hj)) hz
  · have hj : j < n := (hb (show j ∈ right ⁻¹' K from hz)).trans_lt hbn
    change shrink right left n j ∈ U
    simpa [shrink, hj, right] using hKU hz

private theorem inversion_fails : ¬ CompactOpenHomeoGroup Space := by
  intro h
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  let K := range (Sum.inl : OnePoint ℕ → Space)
  have hK : IsCompact K := isCompact_range continuous_inl
  have hU : IsOpen K := isOpen_range_inl
  have ht := (h.continuous_symm.tendsto (Homeomorph.refl Space)).comp tendsToIdentity
  have hi : IsInducing (Homeomorph.toContinuousMap : (Space ≃ₜ Space) → C(Space, Space)) := ⟨rfl⟩
  have ht' := hi.tendsto_nhds_iff.mp ht
  have hev := ContinuousMap.tendsto_nhds_compactOpen.mp ht' K hK K hU (fun _ hx ↦ hx)
  obtain ⟨n, hn⟩ := hev.exists
  have hy := hn (show left n ∈ K from mem_range_self (n : OnePoint ℕ))
  change shrink left right n n ∈ K at hy
  simp [shrink, right, K] at hy

/-- Inversion for the compact-open topology can fail on the sum of a compact Hausdorff
convergent sequence and a countably infinite discrete space. -/
public theorem disproved : ¬ FrontierMined.TransferSumCompactOpenHomeoGroup := fun h ↦
  inversion_fails (h (OnePoint ℕ) ℕ compact_t2_compactOpenHomeoGroup discrete_compactOpenHomeoGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp4940
