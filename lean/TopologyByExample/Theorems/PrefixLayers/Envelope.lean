/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Exhaust
public import TopologyByExample.Theorems.PrefixLayers.Tails

/-!
# Simultaneous clopen bounds for the traces of closed sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

/-- Every family indexed by I admits a common eventual upper bound. -/
def Dominated (I : Type) : Prop :=
  ∀ a : I → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ i, ∀ᶠ n in atTop, a i n ≤ g n

namespace Diagram

open Space

variable (d : Diagram I K)

/-- Decide membership of every tip by eventual membership of its labels. -/
def Coding : Prop :=
  ∀ A : Set I, ∃ P : Set (List Bool), ∀ i, ∀ᶠ n in atTop, d.key i n ∈ P ↔ i ∈ A

variable [ZeroDimensionalSpace K] [CompactSpace K] [PerfectlyNormalSpace K]

/-- All tips outside F eventually see their entire regions included, even
though one clopen choice has to work for every tip using the layer. -/
theorem envelope (hb : Dominated I) {F G : Set d.Space}
    (hf : IsClosed F) (hg : IsClosed G) (hd : Disjoint F G) :
    ∃ V : List Bool → Set K,
      (∀ s, IsClopen (V s) ∧ d.fibre s ⁻¹' G ⊆ V s ∧ V s ⊆ (d.fibre s ⁻¹' F)ᶜ) ∧
        ∀ i, tip i ∉ F → ∀ᶠ n in atTop, d.region i ⊆ V (d.key i n) := by
  choose E he hc using fun s ↦ clopen_exhaust (d.trace_closed hf s)
    (d.trace_closed hg s) (hd.preimage (d.fibre s))
  have ha (i n) : ∃ m, d.region i ⊆ (d.fibre (d.key i n) ⁻¹' F)ᶜ →
      ∀ r ≥ m, d.region i ⊆ E (d.key i n) r := by
    by_cases h : d.region i ⊆ (d.fibre (d.key i n) ⁻¹' F)ᶜ
    · obtain ⟨m, hm⟩ := hc _ _ (d.clopen i).isClosed.isCompact h
      exact ⟨m, fun _ ↦ hm⟩
    exact ⟨0, fun h' ↦ (h h').elim⟩
  choose a ha using ha
  obtain ⟨g, hg'⟩ := hb a
  refine ⟨fun s ↦ E s (g s.length), fun s ↦ he s _, fun i hi ↦ ?_⟩
  filter_upwards [hg' i, d.tail_misses hf i hi] with n hn ht
  rw [d.length]
  exact ha i n (fun _ hx ↦ ht _ hx) _ hn

end Diagram

end

end TopologyByExample.PrefixLayers
