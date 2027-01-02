/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.TipTails
import all TopologyByExample.Theorems.AlphaPsiFrechet
import all TopologyByExample.Theorems.AlphaQuotients.TipTails

/-!
# A quotient-free test for pseudonormality

For each sequence of distinct tips, cut each converging trace to
a tail. Pseudonormality means that the cuts can be made so that
every neighbourhood of infinity contains all sufficiently late
tails in their entirety.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.Orthogonal

variable {I : Type} (A : Data I) {k : Kind} {S : Set I}


open _root_.OnePoint

/-- Pseudonormality of the puncture is uniform convergence of
suitably trimmed traces to infinity. -/
theorem pseudonormal_iff_uniform_tails :
    PseudonormalSpace A.Space ↔
      ∀ e : ℕ → I, Injective e → ∃ g : ℕ → ℕ, (∀ n, n ≤ g n) ∧
        ∀ U ∈ 𝓝 (∞ : A.compactum), ∀ᶠ n in atTop, ∀ k ∈ A.trace (e n), g n < k →
          (↑(A.pt k) : A.compactum) ∈ U := by
  classical
  constructor
  · intro hp e he
    obtain ⟨g, hg, hx⟩ := A.escaping_of_pseudonormal hp e he
    refine ⟨g, hg, fun U hu ↦ ?_⟩
    let T := {k | (↑(A.pt k) : A.compactum) ∉ U}
    have hb : Psi.Bounded (range A.trace) T := by
      apply (Psi.bounded_iff A.almostDisjoint).mpr
      intro hm
      obtain ⟨_, hz, k, hk, rfl⟩ := mem_closure_iff_nhds.mp hm U hu
      exact hk hz
    obtain ⟨F, hf⟩ := hb
    obtain ⟨N, hN⟩ := hf.bddAbove
    have hall (a : range A.trace) : ∀ᶠ n in atTop,
        ∀ k ∈ A.trace (e n), g n < k → k ∉ a.val := by
      obtain ⟨i, hi⟩ := a.property
      rw [← hi]
      exact hx i
    filter_upwards [eventually_ge_atTop N, (eventually_all_finset F).mpr
      fun a _ ↦ hall a] with n hn ht k hk hk'
    by_contra hm
    apply hk'.not_ge
    refine le_trans (hN ⟨hm, ?_⟩) (hn.trans (hg n))
    intro hz
    obtain ⟨a, ha, hka⟩ := mem_iUnion₂.mp hz
    exact ht a ha k hk hk' hka
  intro h
  apply A.pseudonormal_of_escaping
  intro e he
  obtain ⟨g, hg, hh⟩ := h e he
  refine ⟨g, hg, fun i ↦ ?_⟩
  let a : range A.trace := ⟨A.trace i, mem_range_self i⟩
  have hb : Psi.Bounded (range A.trace) (A.trace i) :=
    ⟨{a}, finite_empty.subset fun _ hk ↦
      (hk.2 (mem_iUnion₂.mpr ⟨a, Finset.mem_singleton_self _, hk.1⟩)).elim⟩
  have hu := isClosed_closure.isOpen_compl.mem_nhds
    ((Psi.bounded_iff A.almostDisjoint).mp hb)
  filter_upwards [hh _ hu] with n hn k hk hk' hm
  exact hn k hk hk' (subset_closure (mem_image_of_mem _ hm))

end TopologyByExample.PsiPartitions.Data
