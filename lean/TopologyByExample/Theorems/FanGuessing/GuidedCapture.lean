/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.GuidedRun
public import TopologyByExample.Theorems.FanGuessing.Capture

/-!
# Prediction along paths implies capture

For a sequence of points, closure under a single function ensures that every finite trace
below the chosen ordinal occurs already in the initial segment. Dense tests then give
arbitrarily late fans with many levels at every limit point. For an individual point the
prediction succeeds eventually, which puts it in the base of a finite successor stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (exists_forall_lt)

variable {H : OmegaOne → ℕ} {T : OmegaOne → Prediction} {R : Run} {δ : OmegaOne}

private theorem exists_bound {P : Prediction} (hv : Valid H P δ) {t : Finset OmegaOne}
    (ht : ∀ a ∈ t, a < δ) : ∃ b < δ, ∀ a ∈ t, a < b := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨_, hv.below 0, by simp⟩
  | @insert a t _ ih =>
    obtain ⟨b, hb, hh⟩ := ih fun x hx ↦ ht x (Finset.mem_insert_of_mem hx)
    obtain ⟨c, hc, h⟩ := hv.limit _ (ht a (Finset.mem_insert_self _ _))
    refine ⟨max b c, max_lt hb hc, fun x hx ↦ ?_⟩
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact h.trans_le (le_max_right _ _)
    · exact (hh _ hx).trans_le (le_max_left _ _)

private theorem exists_closure (y : OmegaOne → Point) :
    ∃ g : OmegaOne → OmegaOne, ∀ b, ∀ t : Finset OmegaOne, (∀ a ∈ t, a < b) →
      ∀ s ∈ traces (range y) t, ∃ ξ < g b, trace t (y ξ) = s := by
  classical
  have h (b : OmegaOne) (n : ℕ) : ∃ ξ, (∃ η, {trace (decode b n).2 (y η)} = (decode b n).1) →
      {trace (decode b n).2 (y ξ)} = (decode b n).1 := by
    by_cases he : ∃ η, {trace (decode b n).2 (y η)} = (decode b n).1
    · exact ⟨_, fun _ ↦ he.choose_spec⟩
    · exact ⟨b, fun h ↦ (he h).elim⟩
  choose v hv using h
  choose g hg using fun b ↦ exists_forall_lt (countable_range (v b))
  refine ⟨g, fun b t ht s hs ↦ ?_⟩
  obtain ⟨hsub, _, ⟨η, rfl⟩, he⟩ := Finset.mem_filter.mp hs
  obtain ⟨n, hn⟩ := exists_decode_eq (E := {s}) (I := t)
    (by simpa using fun a ha ↦ ht a (Finset.mem_powerset.mp hsub ha)) ht
  have Hn := hv b n
  simp only [hn, Finset.singleton_inj] at Hn
  exact ⟨_, hg b _ (mem_range_self n), Hn ⟨η, he⟩⟩

private theorem captures (h : ∀ a, Follows H T R a) (hv : Valid H (T δ) δ)
    {y : OmegaOne → Point} (hy : ∀ ξ, y ξ ∈ space R)
    (htr : ∀ t : Finset OmegaOne, (∀ a ∈ t, a < δ) →
      ∀ s ∈ traces (range y) t, ∃ ξ < δ, trace t (y ξ) = s)
    (ht : ∀ m, ∃ n, test H R (range y) m (T δ).path n) :
    Captures (space R) δ (y '' Iio δ) := by
  classical
  apply captures_of_levels (fun a ↦ (h a).step)
  · rintro _ ⟨ξ, -, rfl⟩
    exact hy ξ
  intro x _ hx
  refine frequently_atTop.mpr fun m ↦ ?_
  obtain ⟨n, k, hk, r, -, hel, hf, he, hm⟩ := ht m
  have hL := (h δ).level_eq hv
  have hF : (R δ).fan k = (n, traces (range y) ((R δ).level n)) := by
    rw [(h δ).fans_eq, assigned, ite_eq_left hv, fans_eq hel hf, he, hL]
  have hlt := (h δ).step.continues.isLevel.lt n
  refine ⟨k, hk, ?_⟩
  rw [hF]
  constructor
  · intro s hs
    obtain ⟨ξ, hξ, hξs⟩ := htr _ hlt s hs
    exact ⟨y ξ, ⟨ξ, hξ, rfl⟩, hξs⟩
  · have hY : range y ⊆ points R δ := by
      rintro _ ⟨ξ, rfl⟩
      exact space_subset_points (hy ξ)
    rw [← hL] at hm
    exact (hm x (multiple_of_limit hx (image_subset_range _ _) hlt)).trans
      (Set.ncard_le_ncard (departures_subset_levels hY) finite_levels)

/-- **Prediction along paths implies the capturing principle.** -/
theorem Principle.capturingPrinciple (hg : Principle) : CapturingPrinciple := by
  obtain ⟨H, hH, T, ht⟩ := hg
  obtain ⟨R, h⟩ := exists_run H T
  have hs (a) := (h a).step
  have hG (a) := (hs a).isGood
  let F (d : OmegaOne) (k : ℕ) := (assigned H T d k).1
  refine ⟨space R, isClosed_space hG, ?_, fun y hy g ↦ ?_, fun x hx d ↦ ?_⟩
  · obtain ⟨x, hx, -⟩ := exists_mem_space (b := ⊥) (q := fun _ ↦ false) hG
      fun _ ha ↦ (not_lt_bot ha).elim
    exact ⟨x, hx⟩
  · obtain ⟨f, hf⟩ := exists_closure y
    obtain ⟨δ, hv, hc, -, htest, -⟩ := ht (test H R (range y))
      (dense_test hs hH (range y)) (fun _ _ ↦ ∅) (fun _ _ _ _ ↦ rfl)
      (fun _ _ ↦ Finset.empty_subset _) (fun b ↦ max (g b) (f b)) F
    refine ⟨δ, ⟨_, hv.below 0⟩, fun a ha ↦ (le_max_left _ _).trans_lt (hc _ ha),
      captures h hv hy ?_ htest⟩
    intro t hlt s hs
    obtain ⟨b, hb, htb⟩ := exists_bound hv hlt
    obtain ⟨ξ, hξ, he⟩ := hf b t htb s hs
    exact ⟨ξ, hξ.trans ((le_max_right _ _).trans_lt (hc b hb)), he⟩
  · let Φ (p : Path) (n : ℕ) := read (level R p n) x
    have hl : Local Φ := fun _ _ _ he ↦ congrArg (fun t ↦ read t x) (level_local R _ _ _ he)
    obtain ⟨δ, hv, hc, hslow, -, hm⟩ := ht (fun _ _ _ ↦ True)
      (fun _ ↦ ⟨fun _ _ _ _ ↦ rfl, fun p n ↦ ⟨p, n, le_rfl, fun _ _ ↦ rfl, trivial⟩⟩)
      Φ hl (fun p n ↦ read_subset (level_card hs p n) _) (fun _ ↦ d) F
    obtain ⟨i, hi⟩ := eventually_atTop.mp hm
    have hb : x ∈ (R (shift δ i)).base := by
      rw [(h _).base_eq δ i ⟨hv, hslow⟩ rfl, (h δ).level_eq hv]
      exact hi
    obtain ⟨z, hz, hz', hne⟩ := exists_split hG hx hb
    exact ⟨z, hz, hz'.mono ((hc _ (hv.below 0)).le.trans (le_shift δ i)), hne⟩

end TopologyByExample.Capturing.Guided
