/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedWindows
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# A diagonal selection of windows

Double intersections let finite selections from a sequence of covers be
replaced by successive windows with common endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X] {W : ℕ → ℕ → Set (Set X)}

private def double (W : ℕ → ℕ → Set (Set X)) (i : ℕ) :=
  ⋃ j, ⋃ k, pairs (W i j) (W j k)

private theorem legal_double (h : Windows W) (i : ℕ) : Legal .omega (double W i) := by
  refine legal_of ?_ ?_ ?_
  · intro w hw
    obtain ⟨j, k, hw'⟩ := mem_iUnion₂.mp hw
    obtain ⟨u, hu, v, hv, rfl⟩ := mem_pairs.mp hw'
    exact (h.good _ _ _ hu).1.inter (h.good _ _ _ hv).1
  · intro hw
    obtain ⟨j, k, hw'⟩ := mem_iUnion₂.mp hw
    obtain ⟨u, hu, v, hv, he⟩ := mem_pairs.mp hw'
    exact (h.good _ _ _ hu).2 (eq_univ_of_univ_subset (he.symm.subset.trans inter_subset_left))
  · intro F hF
    obtain ⟨j, u, hu, hFu⟩ := h.catches i F hF
    obtain ⟨k, v, hv, hFv⟩ := h.catches j F hF
    exact ⟨u ∩ v, mem_iUnion₂.mpr ⟨j, k, mem_pairs.mpr ⟨u, hu, v, hv, rfl⟩⟩,
      subset_inter hFu hFv⟩

omit [TopologicalSpace X] in
private theorem bounds (i : ℕ) (D : Set (Set X)) (hs : D ⊆ double W i) (hf : D.Finite) :
    ∃ b : ℕ, ∀ w ∈ D, ∃ j k, k ≤ b ∧ w ∈ pairs (W i j) (W j k) := by
  choose! j k hm using fun w (hw : w ∈ D) ↦ mem_iUnion₂.mp (hs hw)
  obtain ⟨b, hb⟩ := (hf.image k).bddAbove
  exact ⟨b, fun w hw ↦ ⟨_, _, hb (mem_image_of_mem _ hw), hm w hw⟩⟩

private theorem cutoffs (b : ℕ → ℕ) :
    ∃ m : ℕ → ℕ, StrictMono m ∧ (∀ n i, i < m n → b i ≤ m (n + 1)) ∧
      ∀ i, ∃ n, m n ≤ i ∧ i < m (n + 1) := by
  let step (s : ℕ) := max (s + 1) ((Finset.range s).sup b)
  let m : ℕ → ℕ := Nat.rec 0 (fun _ t ↦ step t)
  have hm : StrictMono m := strictMono_nat_of_lt_succ fun n ↦
    show m n < step (m n) from lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left ..)
  refine ⟨m, hm, fun n i hi ↦ ?_, fun i ↦ ?_⟩
  · exact (Finset.le_sup (f := b) (Finset.mem_range.mpr hi)).trans (le_max_right ..)
  · suffices ∀ t, i < m t → ∃ n, m n ≤ i ∧ i < m (n + 1) from
      this (i + 1) ((Nat.lt_succ_self _).trans_le (hm.id_le _))
    intro t
    induction t with
    | zero => exact fun he ↦ (Nat.not_lt_zero i he).elim
    | succ n ih =>
      intro hi
      exact (le_or_gt (m n) i).elim (fun hn ↦ ⟨n, hn, hi⟩) ih

/-- Under the ω-Menger property we can choose successive windows forming
an ω-cover. -/
theorem Windows.diagonal (h : Windows W) (hs : Wins .omega .fin .sequence X) :
    ∃ m : ℕ → ℕ, StrictMono m ∧ Covers .omega (⋃ n, W (m n) (m (n + 1))) := by
  obtain ⟨D, -, hd⟩ := hs.out
  obtain ⟨hf, hc⟩ := hd _ (legal_double h)
  choose b hb using fun i ↦ bounds i _ (hf i).1 (hf i).2
  obtain ⟨m, hm, ha, hr⟩ := cutoffs b
  refine ⟨m, hm, fun F hF ↦ ?_⟩
  obtain ⟨w, hw, hFw⟩ := hc F hF
  obtain ⟨i, hi⟩ := mem_iUnion.mp hw
  obtain ⟨j, k, hk, hW⟩ := hb i w hi
  obtain ⟨u, hu, v, hv, rfl⟩ := mem_pairs.mp hW
  obtain ⟨n, hn, hn'⟩ := hr i
  rcases le_total j (m (n + 1)) with hj | hj
  · exact ⟨u, mem_iUnion.mpr ⟨n, h.enlarge hn hj hu⟩, hFw.trans inter_subset_left⟩
  · exact ⟨v, mem_iUnion.mpr ⟨n + 1, h.enlarge hj (hk.trans (ha _ i hn')) hv⟩,
      hFw.trans inter_subset_right⟩

end TopologyByExample.PolarizedCovers
