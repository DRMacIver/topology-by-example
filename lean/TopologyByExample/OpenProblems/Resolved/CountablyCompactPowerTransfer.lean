/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import all TopologyByExample.OpenProblems.Resolved.EscapePowers

/-!
# Reducing the Scarborough–Stone problem to one power

For each free ultrafilter retain one factor on which a bad sequence has no
limit along that ultrafilter. A power of the countable-support product of
the retained factors maps continuously onto the resulting product.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal
open TopologyByExample.OpenProblems.Solutions.EscapePowers

namespace TopologyByExample.OpenProblems.Resolved.CountablyCompactPowerTransfer

/-- The existence of a single bad power indexed by the families of subsets of
the naturals is equivalent to failure of the Scarborough–Stone assertion. -/
public theorem scarboroughStone :
    EncyclopediaAndHandbook.ZfcSingleSeqCompactSpacePowerTwoPowCNotCountCompact ↔
      ¬ SetTheoreticFlagship.ScarboroughStoneProblem := by
  constructor
  · rintro ⟨S, t, I, ht, hs, -, hn⟩ h
    exact hn (h I (fun _ => S) fun _ => ⟨inferInstance, inferInstance, hs⟩)
  · intro hn
    classical
    by_contra bad
    apply hn
    intro ι X t hx
    apply isCountablyCompact_univ_iff.mp
    apply IsCountablyCompact.of_seq_clusterPt
    intro x _
    by_contra h
    let P := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ atTop}
    have obstruct (p : P) :
        ∃ i, ∀ z : X i, ¬ Tendsto (fun n => x n i) (p.val : Filter ℕ) (𝓝 z) := by
      by_contra! hl
      choose z hz using hl
      exact h ⟨z, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
        ⟨p.val, p.property, tendsto_pi_nhds.mpr hz⟩⟩
    choose i hi using obstruct
    let Y (p : P) := X (i p)
    let : ∀ p, TopologicalSpace (Y p) := fun p => t (i p)
    have : ∀ p, T2Space (Y p) := fun p => (hx (i p)).1
    have : ∀ p, CompletelyRegularSpace (Y p) := fun p => (hx (i p)).2.1
    have : ∀ p, T35Space (Y p) := fun p => ⟨⟩
    have : ∀ p, SeqCompactSpace (Y p) := fun p => (hx (i p)).2.2
    let s (n : ℕ) (p : P) : Y p := x n (i p)
    let b : ∀ p, Y p := s 0
    have hpow : CountablyCompactSpace (Set (Set ℕ) → Supported b) := by
      by_contra hc
      exact bad ⟨Supported b, inferInstance, Set (Set ℕ), inferInstance, seqSupported b,
        by rw [mk_set, mk_set_nat], hc⟩
    let code : P → Set (Set ℕ) := fun p => {A | A ∈ p.val}
    have hinj : Function.Injective code :=
      fun _ _ he => Subtype.ext (Ultrafilter.ext fun A => Set.ext_iff.mp he A)
    have := transfer b hinj
    obtain ⟨y, -, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt s (by simp)
    obtain ⟨p, hp, ht⟩ := mapClusterPt_iff_ultrafilter.mp hy
    exact hi ⟨p, hp⟩ _ (tendsto_pi_nhds.mp ht ⟨p, hp⟩)

end TopologyByExample.OpenProblems.Resolved.CountablyCompactPowerTransfer
