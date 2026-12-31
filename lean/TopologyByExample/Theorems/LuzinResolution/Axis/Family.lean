/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Diagonal
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A family indexed by all sets of reals

For each set of reals, keep just the sites with a matching
membership label. Distinct sets of reals disagree on an entire
block of tests, including for every open patch and every map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Selection

/-- The positions available to rule out a prescribed mapping. -/
def targets {L : Set ℝ} (g : C(Points L, ℝ)) (U : Patch) (D E : Set ℝ) (same : Prop) :=
  {y ∈ E ∩ U.val | (y ∈ D → same) ∧
    ((∃ p, displaced g y p) → ∃ p, displaced g y p ∧ pos p ∉ D)}

/-- Each member is a subset of the master set of sites. Every
test has uncountably many suitable targets. -/
structure Family (L : Set ℝ) (E : Set ℝ → Set ℝ) : Prop where
  /-- The master set is thin. -/
  thin : Thin L
  /-- All master sites are interior. -/
  inside : Throughout L
  /-- Each choice only removes sites. -/
  sub : ∀ i, E i ⊆ L
  /-- Off-diagonal maps must hit too many sites at ordinary positions. -/
  tests : ∀ i j g U, ¬ (targets (L := L) g U (E i) (E j) (i = j)).Countable

private noncomputable def mark (i : Set ℝ) (r : ℝ) : ℝ := by
  classical
  exact if r ∈ i then 1 else 0

private theorem distinguish (i j : Set ℝ) :
    ∃ r, mark j r = mark i r → i = j := by
  by_contra! h
  refine (h 0).2 (Set.ext fun x ↦ ?_)
  by_cases hi : x ∈ i <;> by_cases hj : x ∈ j
  · exact iff_of_true hi hj
  · have hh := (h x).1
    simp [mark, hi, hj] at hh
  · have hh := (h x).1
    simp [mark, hi, hj] at hh
  exact iff_of_false hi hj

/-- The diagonal construction provides all these choices at once. -/
theorem family (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ L E, Family L E := by
  obtain ⟨L, ht, hu⟩ := master ch
  obtain ⟨F, hf⟩ := enumerate ch ht
  obtain ⟨d, hm, hi, hn⟩ := diagonal hu F
  let y (a) := pos (d a).1
  let active (i : Set ℝ) (a) := (F a).2.2.2.1 = mark i (F a).2.2.1
  let E (i : Set ℝ) := y '' {a | active i a}
  refine ⟨L, E, ht, hu, fun i x hx ↦ ?_, ?_⟩
  · obtain ⟨a, -, rfl⟩ := hx
    exact (hm a).1.1
  intro i j g U hc
  obtain ⟨r, hr⟩ := distinguish i j
  choose a ha using fun t : ℝ ↦ hf (g, U, r, mark j r, t)
  have ha' : Injective a := by
    intro t s he
    exact congrArg (fun u : Test L ↦ u.2.2.2.2) <|
      (ha t).symm.trans ((congrArg F he).trans (ha s))
  have hall : (univ : Set ℝ).Countable := by
    refine (hc.preimage (hi.comp ha')).mono fun t _ ↦ ?_
    have hp := hm (a t)
    rw [ha] at hp
    have haj : active j (a t) := by unfold active; rw [ha]
    refine ⟨⟨⟨a t, haj, rfl⟩, hp.1.2⟩, ?_, fun hd ↦ ?_⟩
    · rintro ⟨b, hb, he⟩
      have he' : b = a t := hi he
      subst b
      change active i (a t) at hb
      unfold active at hb
      rw [ha] at hb
      exact hr hb
    obtain ⟨p, hd', he⟩ := hp.2.2 hd
    refine ⟨p, hd', ?_⟩
    rintro ⟨b, _, hb⟩
    exact hn (a t) b (he.symm.trans hb.symm)
  obtain ⟨x, hx⟩ := (hall.dense_compl ℝ).nonempty
  exact hx (mem_univ _)

variable {L : Set ℝ} {E : Set ℝ → Set ℝ} (h : Family L E)
include h

theorem Family.member (i : Set ℝ) : Thin (E i) :=
  thin_iff.mpr fun K hk he ↦ (thin_iff.mp h.thin K hk he).mono
    (inter_subset_inter (h.sub i) Subset.rfl)

theorem Family.throughout (i : Set ℝ) : Throughout (E i) :=
  ⟨h.inside.isOpen, (h.sub i).trans h.inside.sub, h.inside.bound, fun V hs ho hn hc ↦
    h.tests i i 0 ⟨V, hs, ho, hn⟩ (hc.mono fun _ hx ↦ hx.1)⟩

end Selection

end Axis

end TopologyByExample.LuzinResolution
