/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.RetractGames

/-!
# Countable deletions preserve Menger and Rothberger selection

For each point choose an old open witness inside a prescribed refined
neighbourhood except for countably many points. A selection of finitely
many witnesses per turn leaves only countably many points to cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

variable {X : Type} [TopologicalSpace X] {r : Size}

/-- A strategy on the refinement works for all original open covers. -/
theorem point_original {m : Memory} (h : Wins .point r m (CountableDeletion X)) :
    Wins .point r m X := by
  refine h.simulate (image mk) ?_ (retract_sim continuousOut (fun _ ↦ rfl))
  rintro _ ⟨x, rfl⟩
  exact ⟨mk x, image_singleton⟩

private theorem singleton_allowed {A : Type*} (a : A) : r.allows {a} := by
  cases r with
  | one => exact ⟨a, rfl⟩
  | fin => exact finite_singleton _

private theorem allowed_countable {A : Type*} {s : Set A} (h : r.allows s) : s.Countable := by
  cases r with
  | one =>
    obtain ⟨_, rfl⟩ := h
    exact countable_singleton _
  | fin => exact Set.Finite.countable h

/-- Use the original selection principle on even turns and cover the
countable exceptional set on odd turns. -/
theorem point_refined (h : Wins .point r .sequence X) :
    Wins .point r .sequence (CountableDeletion X) := by
  classical
  suffices hs : ∀ U : ℕ → Set (Set (CountableDeletion X)), (∀ n, Legal .point (U n)) →
      ∃ F : ℕ → Set (Set (CountableDeletion X)), (∀ n, F n ⊆ U n ∧ r.allows (F n)) ∧
        Covers .point (⋃ n, F n) by
    choose! F hm hf using hs
    exact ⟨F, fun U V _ he ↦ by rw [show U = V from funext fun i ↦ he i trivial],
      fun U hu ↦ ⟨hm U hu, hf U hu⟩⟩
  intro U hu
  rcases isEmpty_or_nonempty X with he | he
  · choose u hm using fun n ↦ (hu n).1
    refine ⟨fun n ↦ {u n}, fun n ↦ ⟨singleton_subset_iff.mpr (hm n), singleton_allowed _⟩, ?_⟩
    rintro _ ⟨x, _⟩
    exact (he.false (out x)).elim
  choose V hv hx using fun n (x : X) ↦ pick (mk x) (U n) (hu n)
  choose W hw hwx C hc ht using fun n x ↦
    isOpenIff.mp ((hu n).2.1 _ (hv n x)) (mk x) (hx n x)
  obtain ⟨F, -, hf⟩ := h.out
  let T (n : ℕ) := range (W (2*n))
  obtain ⟨hf', hs⟩ := hf T fun n ↦ by
    refine ⟨range_nonempty _, forall_mem_range.mpr (hw _), fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨_, mem_range_self x, singleton_subset_iff.mpr (hwx _ x)⟩
  choose! y hy using fun n w (h : w ∈ F T n) ↦ (hf' n).1 h
  let E := ⋃ n, ⋃ w ∈ F T n, C (2*n) (y n w)
  have hE : E.Countable :=
    countable_iUnion fun n ↦ (allowed_countable (hf' n).2).biUnion fun _ _ ↦ hc _ _
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hE
  let A (n : ℕ) := (V (2*n) ∘ y n) '' F T n
  let R (n : ℕ) := if n % 2 = 0 then A (n / 2) else {V n (g (n / 2))}
  refine ⟨R, fun n ↦ ?_, ?_⟩
  · unfold R
    split
    · rename_i hn
      have he : 2 * (n / 2) = n := by omega
      refine ⟨image_subset_iff.mpr ?_, push_size _ (hf' _).2⟩
      intro w _
      simp only [mem_preimage, comp_apply, he]
      exact hv _ _
    exact ⟨singleton_subset_iff.mpr (hv _ _), singleton_allowed _⟩
  rintro _ ⟨p, rfl⟩
  by_cases hmem : out p ∈ E
  · obtain ⟨n, hn⟩ := hg hmem
    refine ⟨_, mem_iUnion.mpr ⟨2*n+1, ?_⟩, singleton_subset_iff.mpr (hx (2*n+1) (out p))⟩
    simp only [R, show (2*n+1) % 2 ≠ 0 by omega, ite_false, show (2*n+1) / 2 = n by omega, hn]
    exact mem_singleton _
  obtain ⟨u, hu, hp⟩ := hs {out p} ⟨out p, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  refine ⟨_, mem_iUnion.mpr ⟨2*n, ?_⟩, singleton_subset_iff.mpr (ht (2*n) (y n u) p
    ((hy n u hn).symm ▸ singleton_subset_iff.mp hp)
    (fun e ↦ hmem (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨u, hn, e⟩⟩)))⟩
  simpa [R, A] using mem_image_of_mem (V (2*n) ∘ y n) hn

/-- Both the Rothberger and Menger properties are unchanged. -/
theorem point_iff : Wins .point r .sequence (CountableDeletion X) ↔ Wins .point r .sequence X :=
  ⟨point_original, point_refined⟩

/-- Countable deletions preserve Rothberger selection on every space. -/
theorem rothberger_of_original (h : Wins .point .one .sequence X) :
    Wins .point .one .sequence (CountableDeletion X) := point_refined h

/-- A Markov Menger strategy would force every relatively compact piece
to be finite, and hence force the space to be countable. -/
theorem not_markovMenger [Uncountable X] : ¬Wins .point .fin .current (CountableDeletion X) := by
  intro h
  have := sigmaRelative_of_markov h
  have hc := countable_image (X := CountableDeletion X) continuous_id
    (fun _ hs ↦ isClosedOfCountable hs)
  rw [range_id, countable_univ_iff] at hc
  exact not_countable (α := X) hc

end TopologyByExample.CountableDeletion
