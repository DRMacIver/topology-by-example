/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Adjacent
public import TopologyByExample.Wip.LiphamComplexity.Positions
public import TopologyByExample.Wip.LiphamComplexity.Mixing
import Mathlib.Tactic.Choose

/-!
# The reaping number obstruction

For an analytic space with localized cuts and connectedness after finite deletions
of marks, the reaping number is ℵ₁. This applies already to the analytic intermediate
carrier in the odometer construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Cardinal CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] {d : ℕ → X}

theorem Anchors.refine_colours [SecondCountableTopology X] [T2Space X]
    (a : Anchors d) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) :
    ∃ D : OmegaOne → Set (Set ℕ), (∀ α, (D α).Countable) ∧
      ∀ c ∈ a.colours b, ∃ α, ∃ A ∈ D α, A.Infinite ∧
        ∀ i ∈ A, ∃ j ∈ Ico i (a.stop i), c j = b := by
  obtain ⟨M, he, h⟩ := a.decompose b ht
  have hex (α : OmegaOne) : ∃ D : Set (Set ℕ), D.Countable ∧
      ∀ c ∈ M α, ∃ A ∈ D, A.Infinite ∧
        ∀ i ∈ A, ∃ j ∈ Ico i (a.stop i), c j = b := by
    rcases h α with h' | ⟨p, U, V, h', hp, hu, hv, ha⟩
    · rw [h']
      exact ⟨∅, countable_empty, fun _ h ↦ h.elim⟩
    obtain ⟨D, hc, hh⟩ := a.index_sets b hx hp hu hv ha
    rw [h']
    exact ⟨D, hc, by rintro _ ⟨z, rfl⟩; exact hh z⟩
  choose D hc hh using hex
  refine ⟨D, hc, fun c hmem ↦ ?_⟩
  obtain ⟨α, hα⟩ := mem_iUnion.mp (he.symm.subset hmem)
  exact ⟨α, hh α c hα⟩

private theorem card_le {D : OmegaOne → Set (Set ℕ)}
    (hc : ∀ α, (D α).Countable) : #(⋃ α, D α) ≤ ℵ₁ := by
  have hω : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  calc #(⋃ α, D α) ≤ Cardinal.sum (fun α ↦ #(D α)) := mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : OmegaOne ↦ (ℵ₀ : Cardinal)) :=
      Cardinal.sum_le_sum _ _ fun α ↦ mk_le_aleph0_iff.mpr (hc α)
    _ = #OmegaOne * ℵ₀ := by simp
    _ = ℵ₁ := by rw [hω, Cardinal.mul_eq_left aleph0_lt_aleph_one.le
      aleph0_lt_aleph_one.le aleph0_ne_zero]

/-- All the localized cuts of a fixed countable family can be split when
the reaping number is larger than ℵ₁. -/
theorem split_of_reaping [SecondCountableTopology X] [T2Space X]
    (hr : ℵ₁ < reapingNumber) (a : ℕ → Anchors d)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) :
    ∃ c : Colouring, ∀ n b, c ∉ (a n).colours b := by
  choose D hc hh using fun n b ↦ (a n).refine_colours b hx ht
  let E (α : OmegaOne) := ⋃ n, ⋃ b, D n b α
  have he : #(⋃ α, E α) ≤ ℵ₁ :=
    card_le fun α ↦ countable_iUnion fun n ↦ countable_iUnion fun b ↦ hc n b α
  obtain ⟨c, h⟩ := Reaping.intervals (he.trans_lt hr) fun n ↦ (a n).stop
  refine ⟨c, fun n b hc' ↦ ?_⟩
  obtain ⟨α, A, ha, hi, hs⟩ := hh n b c hc'
  have hmem : A ∈ ⋃ α, E α :=
    mem_iUnion.mpr ⟨α, mem_iUnion₂.mpr ⟨n, b, ha⟩⟩
  obtain ⟨i, him, he'⟩ := h A hmem hi n (!b)
  obtain ⟨j, hj, hj'⟩ := hs i him
  exact (Bool.not_eq_self b).mp ((he' j hj).symm.trans hj')

/-- The reaping number lower bound on the number of analytic pieces used
to witness a localized construction. -/
theorem HasLocalizedCuts.reaping_eq [SecondCountableTopology X] [T2Space X]
    (h : HasLocalizedCuts d)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) : reapingNumber = ℵ₁ := by
  obtain ⟨A, hc, ha⟩ := h
  obtain ⟨a, hmem, -⟩ := ha (fun _ ↦ false)
  obtain ⟨g, rfl⟩ := hc.exists_eq_range ⟨a, hmem⟩
  refine le_antisymm (le_of_not_gt fun hlt ↦ ?_) aleph_one_le_reapingNumber
  obtain ⟨c, hh⟩ := split_of_reaping hlt g hx ht
  obtain ⟨_, ⟨n, rfl⟩, b, hb⟩ := ha c
  exact hh n b hb

theorem HasLocalizedCuts.reaping_eq_of_polish [PolishSpace X] [Nontrivial X]
    [BiconnectedSpace X] (h : HasLocalizedCuts d) (hn : ¬HasDispersionPoint X) :
    reapingNumber = ℵ₁ :=
  h.reaping_eq (fun _ hf _ ↦
    isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hn hf)
      isClosed_univ.analyticSet

open PolishBiconnectedVL

/-- The intermediate analytic set alone already forces the reaping number
to be ℵ₁. -/
theorem reaping_eq_of_mixing_pairs {M : Set K} (ha : AnalyticSet M) (hd : D ⊆ M)
    (hm : Mixes M) (hp : HasPairs M) : reapingNumber = ℵ₁ := by
  let d : ℕ → M := fun n ↦ ⟨markedPt n, hd (mem_range_self n)⟩
  have hc : AdmitsPairs (Subtype.val : M → K) d := by
    intro c
    obtain ⟨J, he, b, hb⟩ := hp c
    refine ⟨J, b, fun x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := (he.subset ⟨hx, x.property⟩).2
    exact ⟨n, Subtype.ext hn.symm, hb n (hn ▸ hx)⟩
  exact (hc.localized continuous_subtypeVal (fun _ ↦ rfl)).reaping_eq
    (hm.connected_off_marks (fun _ ↦ rfl)) (analytic_subspace_iff.mpr ha)

end TopologyByExample.LiphamComplexity
