/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Space
import all TopologyByExample.Theorems.Transversal.Paths.Basic

/-!
# The obstruction on the fibres over finite words

A scale term escapes the maximum of the chosen heights on infinitely
many levels. Its code selects a converging partial transversal. In the
opposite direction compactness of Cantor space rules out infinitely
many infinite fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

variable {f : BoundingIndex → ℕ → ℕ}

private theorem escape (hf : Scale f) (m : Word → ℕ) :
    ∃ i, {n | m (word (code f i) n) ≤ f i n}.Infinite := by
  have level (n : ℕ) : ∃ k, ∀ p : Fin n → Bool, m ⟨n, p⟩ ≤ k := by
    obtain ⟨k, hk⟩ := (finite_range fun p : Fin n → Bool ↦ m ⟨n, p⟩).bddAbove
    exact ⟨k, fun p ↦ hk (mem_range_self p)⟩
  choose g hg using level
  by_contra! hn
  apply hf.unbounded
  refine ⟨g, ?_⟩
  rintro _ ⟨i, rfl⟩
  obtain ⟨k, hk⟩ := (hn i).bddAbove
  filter_upwards [eventually_gt_atTop k] with n h
  exact le_of_not_gt fun he ↦ h.not_ge (hk (show m (word (code f i) n) ≤ f i n from
    (hg n _).trans he.le))

/-- Selecting one height over every word always permits an infinite
partial selection satisfying both tests. -/
theorem select_fibres (hf : Scale f) (m : Word → ℕ) :
    ∃ A, Confined A ∧ Bounded f A ∧ {p | (p, m p) ∈ A}.Infinite := by
  obtain ⟨i, hi⟩ := escape hf m
  let z := code f i
  let S := {n | m (word z n) ≤ f i n}
  let a (n) : D := (word z n, m (word z n))
  let A := a '' S
  have avoids (w) (hw : w ≠ z) : ∃ n, Disjoint A (cone w n) := by
    obtain ⟨n, hn⟩ := cone_disjoint hw
    refine ⟨n, disjoint_left.mpr ?_⟩
    rintro _ ⟨k, _, rfl⟩ h
    exact disjoint_left.mp hn h (word_mem z n k _ h.1)
  refine ⟨A, fun w hw ↦ avoids w (fun he ↦
    hf.infinite i (show z ∈ ScaleSets.finiteSupport from he ▸ hw)),
    ⟨fun w hw ↦ avoids w (fun he ↦ hw (.inr ⟨i, he.symm⟩)), fun j ↦ ?_⟩, ?_⟩
  · by_cases h : j = i
    · subst j
      refine ⟨0, ?_⟩
      rintro _ ⟨k, hk, rfl⟩ _
      exact hk
    obtain ⟨n, hn⟩ := avoids _ (hf.injective.ne h)
    exact ⟨n, fun _ hd hc ↦ (disjoint_left.mp hn hd hc).elim⟩
  have hin : Injective (word z) := fun _ _ h ↦ congrArg Sigma.fst h
  refine ((show S.Infinite from hi).image hin.injOn).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨n, hn, rfl⟩

private theorem long_words {W : Set Word} (h : W.Infinite) (n : ℕ) :
    ∃ p ∈ W, n ≤ p.1 := by
  by_contra! hn
  apply h
  refine ((finite_Iio n).biUnion fun k _ ↦
    finite_range (fun p : Fin k → Bool ↦ (⟨k, p⟩ : Word))).subset ?_
  rintro ⟨k, p⟩ hp
  exact mem_iUnion₂.mpr ⟨k, hn _ hp, p, rfl⟩

/-- Compactness forces an accumulation path of any infinite family of
words. The cone condition there precludes infinite fibres. -/
theorem finite_fibres {A : Set D} (hc : Confined A) (hb : Bounded f A) :
    {p | (fibre p ∩ A).Infinite}.Finite := by
  by_contra h
  choose p hp hl using long_words (show {p | (fibre p ∩ A).Infinite}.Infinite from h)
  obtain ⟨z, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq (extend ∘ p)
  have ex (k) : ∃ w, (fibre w ∩ A).Infinite ∧ fibre w ⊆ cone z k := by
    have hs := (PiNat.isOpen_cylinder (fun _ ↦ Bool) z k).eventually_mem
      (PiNat.self_mem_cylinder z _)
    obtain ⟨n, hn, hkn⟩ := ((ht.eventually hs).and (eventually_ge_atTop k)).exists
    refine ⟨p (φ n), hp _, ?_⟩
    rintro ⟨w, m⟩ (hw : w = p (φ n))
    subst w
    exact ⟨(hkn.trans (hφ.id_le n)).trans (hl _), PiNat.mem_cylinder_iff.mp hn⟩
  have meets (k) : ¬Disjoint A (cone z k) := by
    obtain ⟨w, hw, hs⟩ := ex k
    obtain ⟨d, hwd, hd⟩ := hw.nonempty
    exact not_disjoint_iff.mpr ⟨d, hd, hs hwd⟩
  have hz : z ∈ ScaleSets.finiteSupport ∪ range (code f) := by
    by_contra hn
    obtain ⟨k, hk⟩ := hb.1 z hn
    exact meets k hk
  rcases hz with hz | ⟨i, rfl⟩
  · obtain ⟨k, hk⟩ := hc z hz
    exact meets k hk
  obtain ⟨k, hk⟩ := hb.2 i
  obtain ⟨w, hw, hs⟩ := ex k
  apply hw
  refine ((finite_Iic (f i w.1)).image fun m ↦ (w, m)).subset ?_
  rintro ⟨u, m⟩ ⟨hu : u = w, hd⟩
  subst u
  exact ⟨m, hk _ hd (hs rfl), rfl⟩

end TopologyByExample.Alpha.Transversal.Paths
