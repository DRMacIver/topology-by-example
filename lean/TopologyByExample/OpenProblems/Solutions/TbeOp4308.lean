/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.Theorems.CompactHausdorffExamples

/-!
# TBE-OP-4308: `A(κ)`, `#κ > 𝔠`, closed in a countably tight compactum homogeneous at its points

We prove `RecentProgress3Part1.AlexandroffAboveContinuumClosedHomogeneousAtPointsCountablyTight`,
answering Problem 6.6 of A. V. Arhangel'skii and J. van Mill, *Topological homogeneity*, in
*Recent Progress in General Topology III* (2014), as printed there: for `τ > 𝔠`, the one-point
compactification `A(τ)` of a discrete space of size `τ` is a closed subspace of a compact
Hausdorff space `X` of countable tightness that is homogeneous at the points of `A(τ)` (any two
of them are exchanged by some homeomorphism of `X`; nothing is required of the homeomorphism on
the rest of `A(τ)`).

Take `X = A(D)^ℤ` for a discrete `D` with `#D = 2^𝔠`, and send `a ∈ A(D)` to the sequence with
`∞` at the negative indices, `a` at `0` and a fixed `c ∈ D` at the positive indices. This is a
closed embedding; the shift sends the image of `∞` to the image of `c`, and a transposition of
`D` acting at coordinate `0` sends the image of `c` to the image of any other `d ∈ D`. The space
`X` is a countable power of a Corson compactum, hence Corson compact, hence countably tight.

For the question as printed the answer is elementary. The construction was proposed by OpenAI's
Codex; no published source recording this answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

open Set Topology Cardinal OnePoint
open TopologyByExample.CompactHausdorff

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4308

private theorem tight_power {Y : Type} [TopologicalSpace Y]
    [h : CorsonCompactSpace Y] : CountablyTightSpace (ℤ → Y) := by
  obtain ⟨_, _, Γ, f, hf, hSupp⟩ := h.out
  let g (x : ℤ → Y) (p : ℤ × Γ) := f (x p.1) p.2
  have hg : Continuous g := continuous_pi fun p ↦
    (continuous_apply p.2).comp (hf.continuous.comp (continuous_apply p.1))
  have inj : Function.Injective g := by
    intro x y hxy
    funext n
    apply hf.injective
    funext γ
    exact congrFun hxy (n, γ)
  have : CorsonCompactSpace (ℤ → Y) := by
    refine ⟨inferInstance, inferInstance, ℤ × Γ, g, (hg.isClosedEmbedding inj).isEmbedding, ?_⟩
    intro x
    have hc := countable_iUnion fun n : ℤ ↦ (hSupp (x n)).image (Prod.mk n)
    apply hc.mono
    rintro ⟨n, γ⟩ hp
    apply mem_iUnion.2
    exact ⟨n, γ, hp, rfl⟩
  have : FrechetUrysohnSpace (ℤ → Y) := corsonCompact_frechetUrysohn
  exact sequential_countablyTight

variable {κ : Type} [TopologicalSpace κ] [DiscreteTopology κ]

private def slice (c : κ) (a : OnePoint κ) (n : ℤ) : OnePoint κ :=
  if n = 0 then a else if 0 < n then (c : OnePoint κ) else ∞

private theorem embedding_slice (c : κ) : IsClosedEmbedding (slice c) := by
  apply Continuous.isClosedEmbedding
  · apply continuous_pi
    intro n
    by_cases hn : n = 0
    · simp only [slice, hn, ite_true]
      exact continuous_id
    · simpa [slice, hn] using
        (continuous_const (y := if 0 < n then (c : OnePoint κ) else ∞))
  · intro a b hab
    simpa [slice] using congrFun hab 0

private noncomputable def relabel (a b : κ) : OnePoint κ ≃ₜ OnePoint κ := by
  classical
  let h : κ ≃ₜ κ := ⟨Equiv.swap a b, continuous_of_discreteTopology, continuous_of_discreteTopology⟩
  exact h.onePointCongr

private theorem relabel_apply (a b : κ) : relabel a b (a : OnePoint κ) = (b : OnePoint κ) := by
  classical
  change ((Equiv.swap a b a : κ) : OnePoint κ) = _
  rw [Equiv.swap_apply_left]

private theorem move_infty (c : κ) (a : OnePoint κ) :
    ∃ h : (ℤ → OnePoint κ) ≃ₜ (ℤ → OnePoint κ), h (slice c ∞) = slice c a := by
  cases a using OnePoint.rec with
  | infty => exact ⟨Homeomorph.refl _, rfl⟩
  | coe a =>
    let shift : (ℤ → OnePoint κ) ≃ₜ (ℤ → OnePoint κ) :=
      (Homeomorph.piCongrLeft (Y := fun _ : ℤ ↦ OnePoint κ) (Equiv.addRight 1)).symm
    let perm (n : ℤ) := if n = 0 then relabel c a else Homeomorph.refl (OnePoint κ)
    refine ⟨shift.trans (Homeomorph.piCongrRight perm), ?_⟩
    funext n
    change perm n (slice c ∞ (n + 1)) = slice c (a : OnePoint κ) n
    rcases lt_trichotomy n 0 with hn | rfl | hn
    · have hle : ¬ 0 < n + 1 := by omega
      simp [perm, slice, hn.ne, hn.not_gt, hle]
    · simp [perm, slice, relabel_apply]
    · have hpos : 0 < n + 1 := by omega
      simp [perm, slice, hn, hpos, hpos.ne', hn.ne']

/-- A discrete set of size strictly above the continuum has a one-point compactification
embedded as a closed subspace of a countably tight compactum in a single ambient orbit. -/
public theorem proved :
    RecentProgress3Part1.AlexandroffAboveContinuumClosedHomogeneousAtPointsCountablyTight := by
  let κ := Set ℝ
  let : TopologicalSpace κ := ⊥
  let : DiscreteTopology κ := ⟨rfl⟩
  let c : κ := ∅
  have : EberleinCompactSpace (OnePoint κ) := fort_eberleinCompact
  have : CorsonCompactSpace (OnePoint κ) := eberleinCompact_corsonCompact
  refine ⟨κ, inferInstance, ℤ → OnePoint κ, inferInstance, slice c, inferInstance, ?_,
    inferInstance, inferInstance, tight_power, embedding_slice c, ?_⟩
  · change 𝔠 < #(Set ℝ)
    rw [Cardinal.mk_set, Cardinal.mk_real]
    exact Cardinal.cantor 𝔠
  · intro a b
    obtain ⟨h, ha⟩ := move_infty c a
    obtain ⟨k, hb⟩ := move_infty c b
    exact ⟨h.symm.trans k, by simp [← ha, hb]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4308

