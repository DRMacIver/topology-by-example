/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Outcomes
public import TopologyByExample.Theorems.ScottGames.ScottGame.Replies
public import TopologyByExample.Theorems.ScottGames.ScottGame.Cantor

/-!
# Seeing all earlier compact pieces

The neighbourhood player can inspect the entire sequence of earlier
compact sets. We only ask for a single point of the intersection above
the parent. Even with this concession the statement splits. In the
example every refinement of the original test piece has a compact
antichain of strong anchors mapping onto Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.WAnchors

open FirstCountableScott ScottGame Batches SetTheory Forcing CardinalCharacteristics

/-- All previous compact sets may be used in deciding what to ask for.
Each reply is required to contain some point above d. -/
@[expose] def WholePassage : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [LocallyCompactSpace X] [WSpace X] (d : X),
    ∃ σ : Strategy X, (∀ n a, σ n a ∈ 𝓝 d) ∧
      ∀ K : ℕ → Set X, IsCompact (K 0) → (∀ n, Restricts (K (n + 1)) (K n)) →
        (∀ n, ∃ m ∈ K n, SpecLE d m) → (∀ n, K n ⊆ σ n (fun i ↦ K i)) →
          ∃ z, SpecLE d z ∧ ∀ n, z ∈ K n

theorem whole_of_sobriety (so : Sobriety) : WholePassage := by
  intro X _ _ _ _ _ d
  have : FirstCountableTopology X := equivalences.2.2.1.mp so X
  obtain ⟨σ, hu, hw⟩ := (wins_of_first (x := d) (P := fun _ ↦ True) inferInstance)
  refine ⟨σ, hu, fun K hk hr hm he ↦ ?_⟩
  have hne (i) : (K i).Nonempty := by
    obtain ⟨y, hy, _⟩ := hm i
    exact ⟨y, hy⟩
  obtain ⟨z, hz⟩ := Restricts.intersection _ hk hne hr
  exact ⟨z, (passage_iff _ hk hr).mpr (hw _ fun n ↦ ⟨trivial, he n⟩) z hz, hz⟩

theorem no_whole (hn : ¬Sobriety) : ¬WholePassage := by
  let := ofFailure hn
  have := Passage.lc
  have := Passage.win
  intro h
  obtain ⟨σ, hu, he⟩ := h Passage.Space Passage.d
  obtain ⟨_, start, rfl⟩ := Passage.inhabited
  obtain ⟨v, hv, _, hn⟩ := Passage.adaptive start (fun _ _ _ ↦ univ)
    (fun _ _ _ ↦ univ_mem) (fun n a ↦ σ n fun i ↦ (a i).tree.carrier)
    (fun _ _ ↦ hu _ _)
  obtain ⟨x, hx, hx'⟩ := he (fun n ↦ (v n).tree.carrier) (Passage.push (v 0).p).compact
    (fun n ↦ (hv (n + 1)).1.step.restricts) (fun n ↦ ⟨_, Passage.marked (v n)⟩)
    (fun n ↦ (hv n).2)
  exact hn x hx' hx

/-- The comparison can fail even with full feedback about earlier sets. -/
def wholeSplit : SplitByConsistentHypotheses WholePassage :=
  split (fun ma ↦ whole_of_sobriety (positive ma).1)
    fun hl ↦ no_whole (Luzin.negative_of_luzin hl).1

/-- All five universal versions of PR 3098 are equivalent to one
another and to the original question. All directions hold in ZFC. -/
theorem stage_iff :
    (Sobriety ↔ StrongSelection) ∧ (Sobriety ↔ Preparation) ∧
    (Sobriety ↔ Refinement) ∧ (Sobriety ↔ MarkPassage) ∧ (Sobriety ↔ WholePassage) :=
  ⟨⟨strong_of_sobriety, fun h ↦ by_contra fun hn ↦ no_strong hn h⟩,
    ⟨prepare_of_sobriety, fun h ↦ by_contra fun hn ↦ no_prepare hn h⟩,
    ⟨refine_of_sobriety, fun h ↦ by_contra fun hn ↦ no_refine hn h⟩,
    ⟨passage_of_sobriety, fun h ↦ by_contra fun hn ↦ no_passage hn h⟩,
    ⟨whole_of_sobriety, fun h ↦ by_contra fun hn ↦ no_whole hn h⟩⟩

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

theorem no_singleton : ¬piece.HasSingleton := by
  intro h
  obtain ⟨x, hs, he⟩ := h.universal
  obtain ⟨c, _, hd, hx⟩ := he _ persists
  exact no_mark ⟨x, ⟨c, trivial, hd, hx⟩, hs V⟩

/-- The scarcity in the example is specific to compatibility.
There are Cantor many strong anchors outside the required upper cone. -/
theorem many_wrong_anchors :
    ∃ M ⊆ piece.carrier, IsCompact M ∧ IsAntichain SpecLE M ∧
      (∀ x ∈ M, piece.Strong V x ∧ ¬SpecLE (point none) x) ∧
      ∃ f : M → ℕ → Bool, Continuous f ∧ Function.Surjective f := by
  have : T0Space Y := DSpace.t0
  obtain ⟨M, hm, hk, ha, _, hg, he⟩ := Piece.antichain_of_no_singleton no_singleton V
    (fun _ ↦ univ) (fun _ ↦ isOpen_univ) (fun _ r _ ↦ by simpa using r.nonempty)
  refine ⟨M, hm, hk, ha, fun x hx ↦ ⟨(hg x hx).1, ?_⟩, he⟩
  exact fun h ↦ no_mark ⟨x, ⟨point none, trivial, specLE_refl _, h⟩, (hg x hx).1⟩

end TopologyByExample.WAnchors
