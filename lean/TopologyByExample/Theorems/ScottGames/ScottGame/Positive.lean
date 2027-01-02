/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Reflection
public import TopologyByExample.Theorems.ScottGames.ScottGame.Covers
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.FirstCountableScottOrder
import all TopologyByExample.Theorems.PointGames

/-!
# Countable character at a winning point under MA(ℵ₁)

We use the game to reduce the question to ℵ₁ possible replies. The
countable covering lemma then yields first countability at the point.
For the Scott dcpo result we use the choice and sobriety theorems in
TopologyByExample.Theorems.FirstCountableScottSobriety at PR 3098.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SetTheory

namespace TopologyByExample.ScottGame

variable {X : Type*} [TopologicalSpace X]

section

variable [LocallyCompactSpace X]

/-- The obstruction already follows in ZFC at one winning point of an
arbitrary locally compact space. No assumption on the order is needed. -/
theorem TraceBases.obstruction {x : X} {u : Moves X} (h : TraceBases x u)
    (hx : ¬(𝓝 x).IsCountablyGenerated) :
    ∃ K U : Set X, K ∈ 𝓝 x ∧ IsCompact K ∧ IsOpen U ∧ K ⊆ U ∧
      ∃ f : OmegaOne × ℕ → X, (∀ i, f i ∈ K) ∧
        ¬∃ z : ℕ → X, (∀ n, z n ∈ U) ∧ ∀ i, ∃ n, SpecLE (z n) (f i) := by
  classical
  obtain ⟨g, hg⟩ := h.reflect hx
  by_contra hn
  apply hg
  apply h.countable_trace
  intro A ha
  obtain ⟨K, hK, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x _ (interior_mem_nhds.mpr ha)
  have hxK := mem_of_mem_nhds hK
  let f (i) := if g i ∈ K then g i else x
  have hf (i) : f i ∈ K := by unfold f; split <;> assumption
  have he : ∃ z : ℕ → X, (∀ n, z n ∈ interior A) ∧ ∀ i, ∃ n, SpecLE (z n) (f i) :=
    by_contra fun hn' ↦ hn ⟨K, interior A, hK, hk, isOpen_interior, hs, f, hf, hn'⟩
  obtain ⟨z, hz, h'⟩ := he
  refine ⟨K, hK, z, fun n ↦ interior_subset (hz n), ?_⟩
  rintro _ ⟨hy, i, rfl⟩
  simpa only [f, ite_eq_left hy] using h' i

end

variable [ScottTopologySpace X]

section

variable [CoreCompactSpace X]

private theorem omega_card : #(OmegaOne × ℕ) = ℵ₁ := by simp [OmegaOne, Cardinal.mul_eq_left]

/-- At one winning point of a core-compact Scott space, MA(ℵ₁)
gives a countable neighbourhood base. No directed completeness is used. -/
theorem countable_at (ma : MartinsAxiomKappa ℵ₁) {x : X} {u : Moves X}
    (h : TraceBases x u) : (𝓝 x).IsCountablyGenerated :=
  h.of_small_traces fun f ↦ h.countable_trace (range f) (cover_at ma omega_card.le f x)

/-- MA(ℵ₁) promotes the actual point game of the project to first countability. -/
theorem first_countable_core (ma : MartinsAxiomKappa ℵ₁) [WSpace X] :
    FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨u, hu, hw⟩ := WSpace.out x
  exact countable_at ma (traceBases_of_winning hu hw)

/-- In this setting a winning strategy can always be replaced by one which
ignores the history, assuming MA(ℵ₁). -/
theorem w_iff_first (ma : MartinsAxiomKappa ℵ₁) :
    WSpace X ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ first_countable_core ma, fun _ ↦ WSpace.of_first⟩

end

variable [LocallyCompactSpace X] [WSpace X]

/-- The locally compact case is the one needed for PR 3098. -/
theorem first_countable (ma : MartinsAxiomKappa ℵ₁) : FirstCountableTopology X := by
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  exact first_countable_core ma

/-- The full increasing choice theorem follows under MA(ℵ₁). -/
theorem choices (ma : MartinsAxiomKappa ℵ₁) (G : ℕ → Set X)
    (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i))
    {O : Set X} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ x : ℕ → X, x 0 ∈ O ∧ (∀ i, x i ∈ G i) ∧ ∀ i, SpecLE (x i) (x (i + 1)) := by
  have : FirstCountableTopology X := first_countable ma
  exact FirstCountableScott.exists_chain G ho hd hO hne

/-- The Baire conclusion also holds in each closed subspace. -/
theorem completely_baire [DSpace X] (ma : MartinsAxiomKappa ℵ₁) {A : Set X}
    (ha : IsClosed A) : BaireSpace A := by
  have : FirstCountableTopology X := first_countable ma
  exact FirstCountableScott.baireSpace_of_isClosed ha

/-- The positive answer in the vocabulary of Topology by Example. -/
theorem sober [DSpace X] (ma : MartinsAxiomKappa ℵ₁) : SoberSpace X := by
  have : FirstCountableTopology X := first_countable ma
  exact FirstCountableScott.soberSpace

omit [ScottTopologySpace X] in
/-- The positive answer using Mathlib's Scott topology of a partial order. -/
theorem sober_dcpo [PartialOrder X] [IsScott X univ] (ma : MartinsAxiomKappa ℵ₁)
    (hd : ∀ D : Set X, D.Nonempty → DirectedOn (· ≤ ·) D → ∃ s, IsLUB D s) :
    SoberSpace X := by
  have : ScottTopologySpace X := FirstCountableScott.scottTopologySpace
  have : DSpace X := FirstCountableScott.dSpace hd
  exact sober ma

end TopologyByExample.ScottGame
