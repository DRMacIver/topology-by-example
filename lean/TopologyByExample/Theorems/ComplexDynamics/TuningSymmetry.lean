/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.TuningShifts
public import MLC.Crossing

/-!
# Reflection in shrinking tuning systems

The conjugate of a prime copy meeting the real line must be the
same copy, since distinct prime copies are disjoint. This forces
reflection symmetry through every level of a real tuning word.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function MLC MLC.Crossing Metric

namespace TopologyByExample.Tuning

variable {T : TuningData}

/-- A single real point in the range ensures the tuning commutes with
complex conjugation, provided reflection permutes the tuning maps. -/
theorem commute_of_real_point {κ : T.P → T.P}
    (hκ : ∀ j x, T.τ (κ j) (conjM x) = conjM (T.τ j x))
    {i : T.P} {x : M} (hx : conjM (T.τ i x) = T.τ i x) :
    Function.Commute (T.τ i) conjM := by
  have he : κ i = i := by
    by_contra hn
    exact disjoint_left.mp (T.disj (κ i) i hn) ⟨conjM x, (hκ i x).trans hx⟩ ⟨x, rfl⟩
  intro y
  rw [← hκ, he]

/-- Symmetry of a word follows from symmetry of all its letters. -/
theorem commute_comp_conjM {w : List T.P} (hw : ∀ i ∈ w, Function.Commute (T.τ i) conjM) :
    Function.Commute (T.comp w) conjM := by
  induction w with
  | nil => exact fun _ ↦ rfl
  | cons i w ih =>
    intro y
    have h := ih fun j hj ↦ hw j (List.mem_cons_of_mem i hj)
    change T.τ i (T.comp w (conjM y)) = conjM (T.τ i (T.comp w y))
    rw [h y, hw i List.mem_cons_self _]

/-- A shrinking itinerary in reflection-invariant letters selects a real parameter. -/
theorem real_of_itinerary {l : ℕ → T.P} {c : M}
    (hs : Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    (hl : ∀ n, Function.Commute (T.τ (l n)) conjM) (hc : T.Itin c l) : conjM c = c := by
  refine (tendsto_diam_iff T l).mp hs c (conjM c) hc fun n ↦ ?_
  have h : Function.Commute (T.comp (T.pre l n)) conjM := by
    apply commute_comp_conjM
    intro i hi
    obtain ⟨m, -, rfl⟩ := List.mem_map.mp hi
    exact hl m
  obtain ⟨x, hx⟩ := hc n
  exact ⟨conjM x, (h x).trans (congrArg conjM hx)⟩

/-- Any finite discrete alphabet of distinct reflection-invariant
letters codes into the real infinitely renormalisable locus. -/
theorem exists_real_coding
    (hs : ∀ l, Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    {A : Type*} [TopologicalSpace A] [DiscreteTopology A] [CompactSpace A]
    {ι : A → T.P} (hi : Injective ι) (hr : ∀ a, Function.Commute (T.τ (ι a)) conjM) :
    ∃ F : (ℕ → A) → M, IsClosedEmbedding F ∧
      (∀ x, T.InfRen (F x)) ∧ (∀ x, conjM (F x) = F x) ∧
      (∀ x, F x = T.τ (ι (x 0)) (F (fun n ↦ x (n + 1)))) := by
  obtain ⟨F, hf, hin, hit, hshift⟩ := exists_closedEmbedding_of_shrinking hs hi
  exact ⟨F, hf, hin, fun x ↦ real_of_itinerary (hs (ι ∘ x)) (fun k ↦ hr (x k)) (hit x),
    hshift⟩

end TopologyByExample.Tuning
