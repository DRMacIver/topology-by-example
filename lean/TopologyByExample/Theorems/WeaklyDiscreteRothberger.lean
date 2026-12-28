/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversProd
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CpFanIndexed
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.SparseTwin013
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.DeltaRothberger

/-!
# Rothberger selections for weakly σ-discrete spaces

Cover the successive discrete layers on separate infinite subsequences.
After the preceding layers have been covered, what remains of the next
one is closed and discrete. Countable extent suffices to finish that layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeaklySigmaDiscreteSpace

open CoverGames

variable {X : Type*} [TopologicalSpace X] [WeaklySigmaDiscreteSpace X]

/-- Countable extent makes each successive remainder countable. -/
theorem rothberger (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    Wins .point .one .sequence X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · exact markov_of_countable.strategic.selection
  obtain ⟨D, hd, hc, hu⟩ := out (X := X)
  apply Wins.of_selections
  intro U ho
  choose V hm hv using fun n (x : X) ↦ pick x (U n) (ho n)
  let F (n : ℕ) := ⋃ i < n, D i
  let A (n : ℕ) := {S : Set X // IsOpen S ∧ F n ⊆ S}
  have step (n : ℕ) (S : A n) : ∃ e : ℕ → X, F (n + 1) \ S.val ⊆ range e := by
    apply countable_iff_exists_subset_range.mp
    refine countableExtent_iff.mp he _ ((hc _).sdiff S.property.1) ((hd n).mono ?_)
    rintro x ⟨hx, hx'⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hlt
    · exact hxi
    exact (hx' (S.property.2 (mem_iUnion₂.mpr ⟨i, hlt, hxi⟩))).elim
  choose e he' using step
  let next (n : ℕ) (S : A n) : A (n + 1) :=
    ⟨S.val ∪ ⋃ i, V (Nat.pair n i) (e n S i),
      S.property.1.union (isOpen_iUnion fun i ↦ (ho _).2.1 _ (hm _ _)), by
        intro x hx
        by_cases h : x ∈ S.val
        · exact .inl h
        obtain ⟨i, rfl⟩ := he' n S ⟨hx, h⟩
        exact .inr (mem_iUnion.mpr ⟨i, hv _ _⟩)⟩
  let S : ∀ n, A n := Nat.rec ⟨∅, isOpen_empty, by simp [F]⟩ next
  let q (m : ℕ) := V m (e m.unpair.1 (S m.unpair.1) m.unpair.2)
  have hs (n : ℕ) : (S n).val ⊆ ⋃ m, q m := by
    induction n with
    | zero => exact empty_subset _
    | succ n ih =>
      refine union_subset ih (iUnion_subset fun i ↦ ?_)
      have eq : q (Nat.pair n i) = V (Nat.pair n i) (e n (S n) i) := by
        unfold q
        rw [Nat.unpair_pair]
      rw [← eq]
      exact subset_iUnion q _
  refine ⟨fun m ↦ {q m}, fun m ↦ ⟨singleton_subset_iff.mpr (hm _ _), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃ i, D i)
  obtain ⟨m, hx⟩ := mem_iUnion.mp
    (hs (n + 1) ((S _).property.2 (mem_iUnion₂.mpr ⟨n, Nat.lt_succ_self _, hn⟩)))
  exact ⟨_, mem_iUnion.mpr ⟨m, rfl⟩, singleton_subset_iff.mpr hx⟩

/-- Each finite power is weakly σ-discrete. -/
theorem fin (n : ℕ) : WeaklySigmaDiscreteSpace (Fin n → X) := by
  induction n with
  | zero =>
    have := SigmaClosedDiscreteSpace.of_discrete (X := Fin 0 → X)
    exact SigmaClosedDiscreteSpace.weaklySigmaDiscrete
  | succ n ih =>
    have := prod (X := X) (Y := Fin n → X)
    refine of_injective (f := fun x : Fin (n + 1) → X ↦ (x 0, Fin.tail x))
      ((continuous_apply _).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)) ?_
    intro x y h
    funext i
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · exact congrArg Prod.fst h
    exact congrFun (congrArg Prod.snd h) j

/-- On an ω-Lindelöf space, apply the selection to each finite power. -/
theorem omegaRothberger (h : CountableSubcover .omega X) :
    Wins .omega .one .sequence X := by
  apply SelectionPrinciples.omegaRothberger_of_finite_powers
  intro n
  have := h.lindelof_pi (Fin n)
  have := fin (X := X) n
  exact rothberger countableExtent_of_lindelofSpace

end TopologyByExample.WeaklySigmaDiscreteSpace
