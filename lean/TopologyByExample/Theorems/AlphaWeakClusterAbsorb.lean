/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCsNetwork
public import TopologyByExample.Theorems.AlphaNetworkLimits
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaNetworkLimits

/-!
# Consequences of countable cs*-character without separation

Enlarge the absorbing sets by the intersection of the neighbourhoods
of their centre. Now they also detect sequences with finite range,
so both countability conclusions hold without separation axioms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.CountableCsStar

open SigmaLocallyFiniteKNetwork

variable {X : Type*} [TopologicalSpace X] [Space .four X]

private theorem family (h : CountableCsStar X) (x : X) :
    ∃ B : ℕ → Set X, (∀ n, Absorbs x (B n)) ∧ Antitone B ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U := by
  obtain ⟨B, -, ha, hf, hu⟩ := h.base x
  refine ⟨fun n ↦ B n ∪ saturation {x}, fun n ↦ ⟨subset_union_right, fun S hs ↦
    (hf S hs n).subset (sdiff_subset_sdiff_right subset_union_left)⟩,
    fun _ _ hab ↦ union_subset_union_left _ (ha hab), ?_⟩
  intro U ho hx
  obtain ⟨n, hn⟩ := hu U ho hx
  exact ⟨n, union_subset hn (sInter_subset_of_mem ⟨ho, singleton_subset_iff.mpr hx⟩)⟩

/-- Enlarged absorbing sets detect all sequences, including those with finite range. -/
theorem weak_of_sequential [SequentialSpace X] (h : CountableCsStar X) : RadialMore.Weak X := by
  choose B hb hm href using h.family
  refine ⟨B, fun x n ↦ (hb x n).1 (mem_saturation_singleton x), hm,
    fun U ↦ ⟨fun ho x hx ↦ href x U ho hx, fun hu ↦ isClosed_compl_iff.mp ?_⟩⟩
  refine IsSeqClosed.isClosed fun _ x hf he hx ↦ ?_
  obtain ⟨n, hn⟩ := hu x hx
  obtain ⟨i, hi⟩ := (hb x n).meets he
  exact hf i (hn hi)

/-- In the Fréchet–Urysohn case these sets are neighbourhoods. -/
theorem first_of_frechet [FrechetUrysohnSpace X] (h : CountableCsStar X) :
    FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨B, hb, -, href⟩ := h.family x
    suffices (𝓝 x).HasBasis (fun _ : ℕ ↦ True) B from this.isCountablyGenerated
    refine ⟨fun T ↦ ⟨fun ht ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset ?_ hn⟩⟩
    · obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp ht
      obtain ⟨n, he⟩ := href U ho hx
      exact ⟨n, trivial, he.trans hU⟩
    rw [← mem_interior_iff_mem_nhds, interior_eq_compl_closure_compl]
    intro h
    obtain ⟨f, hf, he⟩ := mem_closure_iff_seq_limit.mp h
    obtain ⟨i, hi⟩ := (hb n).meets he
    exact hf i hi

/-- All three conclusions hold with no separation requirement. -/
theorem unrestricted (h : CountableCsStar X) :
    Space .one X ∧ (SequentialSpace X → RadialMore.Weak X) ∧
      (FrechetUrysohnSpace X → FirstCountableTopology X) :=
  ⟨h.alphaOne, fun _ ↦ h.weak_of_sequential, fun _ ↦ h.first_of_frechet⟩

end TopologyByExample.Alpha.CountableCsStar
