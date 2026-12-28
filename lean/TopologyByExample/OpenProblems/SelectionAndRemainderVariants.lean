/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Character of discrete extensions and approachability of selected limits

The character in TBE-OP-0951 is bounded below by ℵ₀. The first variant
uses the same convention for discrete extensions. The second asks for countable
approachability via clopen sets in the sense of Gutev, *Extension of hyperspace
selections*, arXiv:2310.19085v2, p. 27.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.SelectionAndRemainderVariants

/-- Bella's Question 3.2 with infinite cardinal invariants [qagt-v36n2-p69-bella, p. 72].
Can every infinite H-Lindelöf space occur as the remainder of a dense discrete subspace
of an H-Lindelöf space of the same size and character? -/
def BellaHLindelofRemainderInfiniteCharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → QagtPartQ2.IsHLindelof X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      QagtPartQ2.IsHLindelof Y ∧ IsEmbedding e ∧ Dense (range e)ᶜ ∧ IsDiscrete (range e)ᶜ ∧
      #Y = #X ∧ max ℵ₀ (topCharacter Y) = max ℵ₀ (topCharacter X)

/-- Gutev's Problem 4.15 [hart-van-mill-simon-2014-recent-progress-iii, p. 557].
In a Hausdorff space with a clopen π-base, is every nontrivial sequence limit selected
at the whole space by a continuous selection countably approachable? -/
def GutevSelectedLimitClopenApproach : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X) (x : ℕ → X),
    T2Space X →
    (∃ P : Set (Set X), (∀ U ∈ P, IsClopen U ∧ U.Nonempty) ∧
      ∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) →
    (∀ n, x n ≠ p) → Tendsto x atTop (𝓝 p) →
    (∃ f : VietorisHyperspace X → X, Continuous f ∧ (∀ F, f F ∈ F.val) ∧
      ∀ h : IsClosed (univ : Set X) ∧ (univ : Set X).Nonempty, f ⟨univ, h⟩ = p) →
    ∃ S : ℕ → Set X, (∀ n, IsClopen (S n) ∧ (S n).Nonempty ∧ p ∉ S n) ∧
      Pairwise (fun i j ↦ Disjoint (S i) (S j)) ∧ ∀ U ∈ 𝓝 p, ∀ᶠ n in atTop, S n ⊆ U

end TopologyByExample.OpenProblems.SelectionAndRemainderVariants
