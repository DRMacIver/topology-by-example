/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SparseTwin047
import Mathlib.Tactic.TypeStar

/-!
# Subsequences at cluster points in pseudoradial spaces

If a sequence clusters in an open set, it has a subsequence converging
somewhere in that open set. Apply pseudoradiality to the union of the
singleton closures of terms in a tail, together with the complement of
the open set. The lifted net takes values in the original sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.RadialMore.Pseudo

variable {X : Type*} [TopologicalSpace X] {u : ℕ → X}

-- An index tending to infinity makes the linear order countably cofinal.
private theorem extract {I : Type*} [LinearOrder I] [Nonempty I] {f : I → ℕ}
    (hf : Tendsto f atTop atTop) {x : X} (hx : Tendsto (u ∘ f) atTop (𝓝 x)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  choose k hk using fun n ↦ eventually_atTop.mp (hf.eventually (eventually_ge_atTop n))
  have ht : Tendsto k atTop atTop := by
    refine tendsto_atTop.mpr fun i ↦ ?_
    filter_upwards [eventually_gt_atTop (f i)] with n hn
    exact le_of_not_gt fun h ↦ hn.not_ge (hk n i h.le)
  obtain ⟨ψ, hψ, hm⟩ := strictMono_subseq_of_tendsto_atTop (hf.comp ht)
  exact ⟨_, hm, (hx.comp ht).comp hψ.tendsto_atTop⟩

variable [Pseudo X] {U V : Set X}

/-- A cluster point in an open set yields a subsequence converging in that set.
The limit need not be the original cluster point. -/
theorem subsequence_in_open (ho : IsOpen U) {p : X} (hp : p ∈ U)
    (hc : MapClusterPt p atTop u) :
    ∃ x ∈ U, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  by_cases h : ∃ᶠ n in atTop, u n ⤳ p
  · obtain ⟨φ, hφ, hs⟩ := extraction_of_frequently_atTop h
    exact ⟨p, hp, φ, hφ, tendsto_nhds.mpr fun W hw hpw ↦
      Eventually.of_forall fun n ↦ (hs n).mem_open hw hpw⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (not_frequently.mp h)
  let D := {x | ∃ n ≥ m, u n ⤳ x} ∪ Uᶜ
  have hnc : ¬ IsClosed D := by
    intro hd
    have hmem : p ∈ D := by
      by_contra hn
      obtain ⟨n, h₁, h₂⟩ := ((mapClusterPt_iff_frequently.mp hc _
        (hd.isOpen_compl.mem_nhds hn)).and_eventually (eventually_ge_atTop m)).exists
      exact h₁ (Or.inl ⟨n, h₂, specializes_refl _⟩)
    obtain ⟨n, hn, he⟩ := hmem.resolve_right (fun hh ↦ hh hp)
    exact hm n hn he
  by_contra! bad
  apply hnc
  apply Pseudo.out
  intro S _ _ _ hs x ht
  by_contra hn
  have hx : x ∈ U := by_contra fun hh ↦ hn (Or.inr hh)
  choose f hf hs' using fun i : S ↦ show ∃ n ≥ m, i.val ∈ U → u n ⤳ i.val by
    by_cases hi : i.val ∈ U
    · obtain ⟨n, hnm, he⟩ := (hs i.property).resolve_right (fun hh ↦ hh hi)
      exact ⟨n, hnm, fun _ ↦ he⟩
    exact ⟨m, le_rfl, fun h ↦ (hi h).elim⟩
  have hlim : Tendsto (u ∘ f) atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun W hw hxw ↦ ?_
    filter_upwards [ht (ho.mem_nhds hx), ht (hw.mem_nhds hxw)] with i hi hi'
    exact (hs' i hi).mem_open hw hi'
  have hft : Tendsto f atTop atTop := by
    refine tendsto_atTop.mpr fun k ↦ ?_
    let F := ⋃ n ∈ Finset.Ico m k, closure ({u n} : Set X)
    have hF : IsClosed F := isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
    have hxn : x ∉ F := by
      intro hxf
      obtain ⟨n, hn', hnx⟩ := mem_iUnion₂.mp hxf
      exact hn (Or.inl ⟨n, (Finset.mem_Ico.mp hn').1, specializes_iff_mem_closure.mpr hnx⟩)
    filter_upwards [hlim (hF.isOpen_compl.mem_nhds hxn)] with i hi
    exact le_of_not_gt fun hlt ↦ hi (mem_iUnion₂.mpr
      ⟨f i, Finset.mem_Ico.mpr ⟨hf i, hlt⟩, subset_closure rfl⟩)
  obtain ⟨φ, hφ, he⟩ := extract hft hlim
  exact bad x hx φ hφ he

/-- A sequence eventually in a set way below an open set has a subsequence
converging to a point of that open set. -/
theorem subsequence_of_wayBelow (h : WayBelowOpen V U) (ho : IsOpen U)
    (hu : ∀ᶠ n in atTop, u n ∈ V) :
    ∃ x ∈ U, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  obtain ⟨x, hx, hc⟩ := h.exists_mapClusterPt hu
  exact subsequence_in_open ho hx hc

/-- Countable compactness suffices for sequential compactness. -/
theorem seqCompactSpace [CountablyCompactSpace X] : SeqCompactSpace X := by
  constructor
  intro u hu
  obtain ⟨x, hx, hc⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt u
    (Eventually.of_forall hu)
  exact subsequence_in_open isOpen_univ hx hc

end TopologyByExample.RadialMore.Pseudo
