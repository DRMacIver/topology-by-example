/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwiseGameBounds
public import TopologyByExample.Theorems.StrategicHemicompact
import TopologyByExample.Theorems.CoverPairs
import all TopologyByExample.Theorems.StrategicHemicompact
import all TopologyByExample.Theorems.FanCompactCovers
import all TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Single choices from finite responses in the k-cover game

A compact intersection of response closures can be swallowed by one member
of each actual cover. Lindelöfness leaves only countably many continuations
of the simulated game to visit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE

variable {X : Type*} [TopologicalSpace X]

private abbrev KMove (X : Type*) [TopologicalSpace X] := {U : Set (Set X) // Legal .compact U}

private def schedule (c : History X → KMove X → ℕ → KMove X)
    (U : ℕ → KMove X) : ℕ → History X
  | 0 => startHistory
  | n + 1 =>
    let s := schedule c U n.unpair.1
    nextHistory s (c s (U n.unpair.1) n.unpair.2)
termination_by n => n
decreasing_by exact Nat.lt_succ_of_le (Nat.unpair_left_le _)

private theorem schedule_eq (c : History X → KMove X → ℕ → KMove X)
    (U V : ℕ → KMove X) (n : ℕ) (h : ∀ i < n, U i = V i) :
    schedule c U n = schedule c V n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => simp only [schedule]
    | succ n =>
      have ht := Nat.lt_succ_of_le (Nat.unpair_left_le n)
      rw [schedule, schedule, ih _ ht (fun i hi ↦ h i (hi.trans ht)), h _ ht]

private theorem single_of_kernel (hm : Wins .compact .fin .history X)
    (hk : ∀ F : (ℕ → Set (Set X)) → ℕ → Set (Set X),
      (∀ U, (∀ n, Legal .compact (U n)) → ∀ n, F U n ⊆ U n ∧ (F U n).Finite) →
      ∀ s : History X, IsCompact (compactKernel F s.val.1 s.val.2)) :
    Wins .compact .one .history X := by
  classical
  have : LindelofSpace X := menger_lindelof hm.selection.point_finite
  obtain ⟨F, hF, hw⟩ := hm.out
  have hK := hk F (fun U hu ↦ (hw U hu).1)
  rcases isEmpty_or_nonempty (KMove X) with h | h
  · exact ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦
      isEmptyElim (α := KMove X) ⟨U 0, hu 0⟩⟩
  obtain ⟨a⟩ := h
  have : Nonempty (KMove X) := ⟨a⟩
  have step (s : History X) (U : KMove X) :
      ∃ u : Set X, ∃ c : ℕ → KMove X, u ∈ U.val ∧
        uᶜ ⊆ ⋃ j, (closure (resp F s.val.1 s.val.2 (c j).val))ᶜ := by
    obtain ⟨u, hu, he⟩ := U.property.2.2.2 _ (hK s)
    obtain ⟨c, hc⟩ := (U.property.2.1 u hu).isClosed_compl.isLindelof.indexed_countable_subcover
      (fun V : KMove X ↦ (closure (resp F s.val.1 s.val.2 V.val))ᶜ)
      (fun _ ↦ isClosed_closure.isOpen_compl)
      (by rw [← compl_iInter]; exact compl_subset_compl.mpr he)
    exact ⟨u, c, hu, hc⟩
  choose u c hu hc using step
  let legal (U : Set (Set X)) : KMove X := if h : Legal .compact U then ⟨U, h⟩ else a
  let p (U : ℕ → Set (Set X)) := schedule c (legal ∘ U)
  refine ⟨fun U n ↦ {u (p U n) (legal (U n))}, ?_, ?_⟩
  · intro U V n he
    have heq : p U n = p V n :=
      schedule_eq _ _ _ n fun i hi ↦ congrArg legal (he i hi.le)
    dsimp only
    rw [heq, he n le_rfl]
  intro U hU
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr ?_, _, rfl⟩, ?_⟩
  · simpa only [legal, hU n, ↓reduceDIte] using hu (p U n) (legal (U n))
  intro K hK
  by_contra! hn
  have h0 : startHistory ∈ range (p U) := ⟨0, by unfold p; rw [schedule]⟩
  apply escapes_history F (fun U V n h ↦ hF U V n h) (fun U h ↦ (hw U h).2) hK h0
  rintro _ ⟨n, rfl⟩
  obtain ⟨x, hx, he⟩ := not_subset.mp
    (hn _ (mem_iUnion.mpr ⟨n, mem_singleton _⟩))
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (p U n) (legal (U n)) he)
  refine ⟨c (p U n) (legal (U n)) j, fun hs ↦ hj (subset_closure (hs hx)),
    Nat.pair n j + 1, ?_⟩
  unfold p
  rw [schedule, Nat.unpair_pair]
  rfl

/-- Countable paracompactness permits single choices in the strategic k-Menger game. -/
theorem strategicKRothberger_of_countablyParacompact [CountablyParacompactSpace X]
    (hm : Wins .compact .fin .history X) : Wins .compact .one .history X := by
  have : LindelofSpace X := menger_lindelof hm.selection.point_finite
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  exact single_of_kernel hm fun _ hw s ↦ isCompact_kernel hw s.property

/-- It suffices that closed sets covered densely by finitely many members of
each open cover be compact. -/
theorem strategicKRothberger_of_finite_dense (hm : Wins .compact .fin .history X)
    (hd : ∀ S : Set X, IsClosed S → (∀ U : Set (Set X), Legal .point U →
      ∃ V ⊆ U, V.Finite ∧ S ⊆ closure (⋃₀ V)) → IsCompact S) :
    Wins .compact .one .history X := by
  refine single_of_kernel hm fun F hw s ↦ hd _ (isClosed_iInter fun _ ↦ isClosed_closure)
    (fun U hu ↦ ?_)
  by_cases he : univ ∈ unions U
  · obtain ⟨V, hv, hf, hV⟩ := he
    exact ⟨V, hv, hf, by rw [hV, closure_univ]; exact subset_univ _⟩
  have hl := unions_legal (k := .compact) (fun _ hs ↦ hs) hu he
  have hlegal (i) : Legal .compact (extend s.val.1 s.val.2 (unions U) i) := by
    rcases lt_or_ge i s.val.2 with hi | hi
    · rw [extend_of_lt hi]
      exact s.property i hi
    rw [extend_of_le hi]
    exact hl
  obtain ⟨hr, hf⟩ := hw _ hlegal s.val.2
  rw [extend_of_le le_rfl] at hr
  obtain ⟨V, hv, hfin, hs⟩ := flatten_finite hr hf
  exact ⟨V, hv, hfin, fun _ hx ↦ closure_mono hs (mem_iInter.mp hx ⟨_, hl⟩)⟩

/-- A collectionwise Hausdorff D-space with a winning finite-selection strategy
for k-covers has a winning single-selection strategy. -/
theorem strategicKRothberger_of_cwh_d [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (hm : Wins .compact .fin .history X) :
    Wins .compact .one .history X :=
  strategicKRothberger_of_finite_dense hm fun _ ↦ compact_of_finite_dense hd

end TopologyByExample.CoverGames
