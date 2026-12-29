/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Good

/-!
# The capture and network alternatives are incompatible

Choose local witnesses at the identity for all members of the network.
Their union accumulates at the identity. An injective convergent sequence
in that union must converge to the identity while eventually escaping
each member of the capturing family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

open scoped Pointwise

/-- Increasing capture by closed sets with sequentially dense complements
rules out a network whose members have sequences escaping in every
neighborhood of the identity. -/
theorem incompatible {G : Type} [Group G] [TopologicalSpace G] [Countable G]
    [IsTopologicalGroup G] [T2Space G] (hr : QagtPartQ3.IsRemotelySequentialSpace G)
    (P : ℕ → Set G) (hc : ∀ n, IsClosed (P n)) (ha : Monotone P)
    (hd : ∀ n, ∀ F : Set G, IsSeqClosed F → (P n)ᶜ ⊆ F → F = univ)
    (ht : ∀ s : ℕ → G, Tendsto s atTop (𝓝 (1 : G)) →
      ∃ i, ∀ᶠ n in atTop, s n ∈ P i)
    (H : ℕ → Set G) (_he : ∀ i, 1 ∈ H i)
    (hn : ∀ V ∈ 𝓝 (1 : G), ∃ i, H i ⊆ V)
    (hu : ∀ i, ∀ V ∈ 𝓝 (1 : G), ∃ d : ℕ → G, (∀ n, d n ∈ H i ∩ V) ∧
      ∀ x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 x)) : False := by
  obtain ⟨U, hU⟩ := shrinking (1 : G)
  obtain ⟨k, hk⟩ := ht (fun _ ↦ 1) tendsto_const_nhds
  have h1 : (1 : G) ∈ P k := hk.exists.choose_spec
  have hD := not_diagonalizes P ha hd ht
  choose B hb hB he using fun i ↦
    good_all (hc (max i k)) (hd _) (escapes hr hD _ (hu i)) 1 (U i) (hU.nhds i)
  have hcl : (1 : G) ∈ closure (⋃ i, B i) := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨V, hv, hvv⟩ := exists_nhds_one_split hw
    obtain ⟨i, hi⟩ := hn V hv
    obtain ⟨_, hV, hm⟩ := mem_closure_iff_nhds.mp (he i) _ hv
    obtain ⟨b, hb', d, hd', rfl⟩ := mem_mul.mp hm
    have hdv : d⁻¹ ∈ V := hi (mem_inv.mp hd')
    exact ⟨b, by simpa using hvv _ hV _ hdv, mem_iUnion.mpr ⟨i, hb'⟩⟩
  have hnc : ¬ IsClosed (⋃ i, B i) := by
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp (h.closure_eq.subset hcl)
    exact (hb i hi).2 (ha (le_max_right i k) h1)
  obtain ⟨s, x, hi, hs, hl⟩ := hr _ hnc
  choose r hh using fun n ↦ mem_iUnion.mp (hs n)
  have hrt := NoSeq.crosses hB hi hl hh
  have hx := hU.limit hrt (fun n ↦ (hb _ (hh n)).1) hl
  subst x
  obtain ⟨m, hm⟩ := ht s hl
  obtain ⟨n, hn', hmn⟩ := (hm.and (hrt.eventually (eventually_ge_atTop m))).exists
  exact (hb _ (hh n)).2 (ha (hmn.trans (le_max_left _ _)) hn')

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
