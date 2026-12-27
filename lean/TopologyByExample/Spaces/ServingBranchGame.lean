/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ServingBranchTopology
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A block selection for compact covers

In each infinite block choose one member per round to serve the finite
lists from a countable family. Add a countable controlling family for these
choices before starting the next block. Each fixed finite list eventually
stops gaining members, so some block serves the whole list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.ServingBranch

open SplitBranch CoverGames

variable {X : Type} [Levels X] [Family X] [Countable X]

private theorem block (T : Set (Branch X)) (ht : T ⊆ branches) (hc : T.Countable)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .compact (U n)) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ U n) ∧
      ∀ s : Finset (Branch X), ↑s ⊆ T → Serves V s := by
  let A := {s : Finset (Branch X) | ↑s ⊆ T}
  have : Countable A := (countable_lists hc).to_subtype
  have : Nonempty A := ⟨∅, by simp [A]⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (A × Finset X)
  have pick (n : ℕ) : ∃ V ∈ U n, carrier (e n).1.val (e n).2 ⊆ V :=
    (hu n).2.2.2 _ (compact_carrier ((show (↑(e n).1.val : Set (Branch X)) ⊆ T
      from (e n).1.property).trans ht) _)
  choose V hv hw using pick
  refine ⟨V, hv, fun s hs F ↦ ?_⟩
  obtain ⟨n, hn⟩ := he (⟨s, hs⟩, F)
  exact ⟨n, by simpa only [hn] using hw n⟩

private theorem stable {α : Type} (s : Finset α) {R : ℕ → Set α} (h : Monotone R) :
    ∃ i, ∀ a ∈ s, a ∈ R (i + 1) → a ∈ R i := by
  suffices ∀ᶠ i in atTop, ∀ a ∈ s, a ∈ R (i + 1) → a ∈ R i from this.exists
  apply (eventually_all_finite s.finite_toSet).mpr
  intro a _
  by_cases ha : ∃ j, a ∈ R j
  · obtain ⟨j, hj⟩ := ha
    exact (eventually_ge_atTop j).mono fun _ hi _ ↦ h hi hj
  exact Eventually.of_forall fun _ he ↦ (ha ⟨_, he⟩).elim

private theorem select (h : Good (branches (X := X))) (U : ℕ → Set (Set X))
    (hu : ∀ n, Legal .compact (U n)) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ U n) ∧ ∀ K, IsCompact K → ∃ n, K ⊆ V n := by
  let e := Nat.pairEquiv
  let C := {T : Set (Branch X) // T ⊆ branches ∧ T.Countable}
  have step (i : ℕ) (R : C) :
      ∃ (Q : C) (V : ℕ → Set X), R.val ⊆ Q.val ∧ (∀ n, V n ∈ U (e (i, n))) ∧
        (∀ s : Finset (Branch X), ↑s ⊆ R.val → Serves V s) ∧ Controls branches Q.val V := by
    obtain ⟨V, hv, hs⟩ := block _ R.property.1 R.property.2 (fun n ↦ U (e (i, n)))
      fun _ ↦ hu _
    have ho (n) : IsOpen (V n) := (hu _).2.1 _ (hv n)
    obtain ⟨T, ht, hc, hT⟩ := h.control V (available_of_isOpen ho)
    exact ⟨⟨R.val ∪ T, union_subset R.property.1 ht, R.property.2.union hc⟩,
      V, subset_union_left, hv, hs, hT.mono subset_union_right⟩
  choose f v hf hv hs hc using step
  let R : ℕ → C := Nat.rec ⟨∅, empty_subset _, countable_empty⟩ f
  have hm : Monotone fun i ↦ (R i).val := monotone_nat_of_le_succ fun i ↦ hf i (R i)
  let W (p : ℕ × ℕ) := v p.1 (R p.1) p.2
  refine ⟨fun n ↦ W (e.symm n), ?_, fun K hK ↦ ?_⟩
  · intro n
    simpa only [W, Prod.mk.eta, Equiv.apply_symm_apply] using
      hv (e.symm n).1 (R (e.symm n).1) (e.symm n).2
  obtain ⟨s, hsub, F, hF⟩ := h.compact_small hK
  obtain ⟨i, hi⟩ := stable s hm
  have hserve : Serves (v i (R i)) s := by
    refine hc i (R i) s hsub fun u hu ht ↦ hs i (R i) u ?_
    exact fun B hB ↦ hi B (hu hB) (ht hB)
  obtain ⟨n, hn⟩ := hserve F
  refine ⟨e (i, n), ?_⟩
  simpa only [W, Equiv.symm_apply_apply] using hF.trans hn

/-- A family with countable tests yields the k-Rothberger property. -/
theorem Good.kRothberger (h : Good (branches (X := X))) :
    Wins .compact .one .sequence X := by
  classical
  choose! V hv hc using select h
  refine ⟨fun U n ↦ {V U n}, ?_, ?_⟩
  · intro U W n he
    rw [show U = W from funext fun i ↦ he i trivial]
  intro U hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩, fun K hk ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.ServingBranch
