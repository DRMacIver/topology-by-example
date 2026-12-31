/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RothbergerSelections
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Countably compact subsets without injective convergent sequences

Use the Rothberger selection on the ambient space. This produces a limit
in the ambient space, which is all that is needed to contradict the
absence of injective convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Countably compact subsets are finite, even if they are not closed. -/
theorem rothberger_finite_of_countablyCompact (hr : Wins .point .one .sequence X)
    (hn : ¬ HasNontrivialConvergentSequence X) (A : Set X) (ha : IsCountablyCompact A) :
    A.Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding A hi
  let u : ℕ → X := Subtype.val ∘ e
  have hc (φ : ℕ → ℕ) (_ : StrictMono φ) : ∃ x, MapClusterPt x atTop (u ∘ φ) := by
    obtain ⟨x, -, hx⟩ := ha.seq_clusterPt (u ∘ φ)
      (Eventually.of_forall fun n ↦ (e (φ n)).property)
    exact ⟨x, hx⟩
  obtain ⟨x, φ, hφ, ht⟩ := rothberger_subsequence hr hc
  exact hn ⟨u ∘ φ, x, (Subtype.val_injective.comp e.injective).comp hφ.injective, ht⟩

/-- Without an injective convergent sequence, a Rothberger space is anticompact. -/
theorem rothberger_anticompact (hr : Wins .point .one .sequence X)
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  ⟨fun A ha ↦ rothberger_finite_of_countablyCompact hr hn A ha.isCountablyCompact⟩

/-- The same argument gives strong KC in a T₁ space. -/
theorem rothberger_stronglyKC [T1Space X] (hr : Wins .point .one .sequence X)
    (hn : ¬ HasNontrivialConvergentSequence X) : StronglyKCSpace X :=
  ⟨fun A ha ↦ (rothberger_finite_of_countablyCompact hr hn A ha).isClosed⟩

end TopologyByExample.CoverGames
