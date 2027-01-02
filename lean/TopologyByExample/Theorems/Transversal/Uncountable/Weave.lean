/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Basic
public import TopologyByExample.Theorems.Transversal.Paths.Cones
import all TopologyByExample.Theorems.Transversal.Paths.Basic
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Interleaving paths in a grid of words

An extra path picks a copy of the grid. Reading the odd bits
recovers the original word. Doubling the length of every word
corresponds to reading the even entries of the height bounds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

open CardinalCharacteristics

/-- Use the even positions for the first path. -/
def weave (a z : Path) (i : ℕ) := if i % 2 = 0 then a (i / 2) else z (i / 2)

theorem weave_even (a z : Path) (i : ℕ) : weave a z (2 * i) = a i := by
  simp [weave]

theorem weave_odd (a z : Path) (i : ℕ) : weave a z (2 * i + 1) = z i := by
  unfold weave
  rw [ite_eq_right (by omega : ¬ (2 * i + 1) % 2 = 0), show (2 * i + 1) / 2 = i by omega]

variable {I : Type}

/-- Combining the code for a coordinate and an arbitrary path gives an embedding of sets. -/
def codedPair (b : I ↪ Path) : I × Path ↪ Path where
  toFun p := weave (b p.1) p.2
  inj' := by
    intro p q h
    change weave _ _ = weave _ _ at h
    apply Prod.ext
    · apply b.injective
      exact funext fun n ↦ by simpa only [weave_even] using congrFun h (2 * n)
    exact funext fun n ↦ by simpa only [weave_odd] using congrFun h (2 * n + 1)

/-- Double the word length, preserving the height. -/
def strand (a : Path) (x : D) : D :=
  (word (weave a (extend x.1)) (2 * x.1.1), x.2)

theorem strand_injective (a : Path) : Injective (strand a) := by
  rintro ⟨⟨n, p⟩, h⟩ ⟨⟨m, q⟩, k⟩ he
  have hl : 2 * n = 2 * m := congrArg (fun z : D ↦ z.1.1) he
  have hk : h = k := congrArg Prod.snd he
  have heq : n = m := by omega
  subst m k
  suffices p = q by rw [this]
  funext i
  have ht := congrArg (fun z : D ↦ extend z.1 (2 * i.val + 1)) he
  have hi : 2 * i.val + 1 < 2 * n := by omega
  change extend (word (weave a (extend ⟨n, p⟩)) (2 * n)) (2 * i.val + 1) =
    extend (word (weave a (extend ⟨n, q⟩)) (2 * n)) (2 * i.val + 1) at ht
  simpa only [word, Paths.extend, dite_eq_left hi, weave_odd, dite_eq_left i.isLt] using ht

/-- A cone at an interleaved path pulls back to the original cone. -/
theorem strand_cone (a z : Path) (x : D) (n : ℕ) :
    strand a x ∈ cone (weave a z) (2 * n) ↔ x ∈ cone z n := by
  constructor
  · intro h
    have hl : 2 * n ≤ 2 * x.1.1 := h.1
    refine ⟨by omega, fun j hj ↦ ?_⟩
    have h' := h.2 (2 * j + 1) (by omega)
    have hk : 2 * j + 1 < 2 * x.1.1 := by omega
    simpa only [strand, word, Paths.extend, dite_eq_left hk, weave_odd] using h'
  intro h
  have hl := h.1
  refine ⟨show 2 * n ≤ 2 * x.1.1 by omega, fun j hj ↦ ?_⟩
  have hk : j < 2 * x.1.1 := by omega
  change extend (word (weave a (extend x.1)) (2 * x.1.1)) j = _
  have he : extend (word (weave a (extend x.1)) (2 * x.1.1)) j =
      weave a (extend x.1) j := dite_eq_left hk
  rw [he, weave, weave, h.2 (j / 2) (by omega)]

/-- A different choice of even bits excludes the entire strand from
one cone at the given path. -/
theorem strand_avoids {a b : Path} (hne : a ≠ b) (z : Path) :
    ∃ n, ∀ x, strand a x ∉ cone (weave b z) n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine ⟨2 * i + 1, fun x hx ↦ hi ?_⟩
  have h := hx.2 (2 * i) (Nat.lt_succ_self _)
  have hk : 2 * i < 2 * x.1.1 := hx.1
  simpa only [strand, word, Paths.extend, dite_eq_left hk, weave_even] using h

/-- Passing to even numbered values of the scale preserves its properties. -/
theorem even_scale {f : BoundingIndex → ℕ → ℕ} (h : Scale f) :
    Scale (fun i n ↦ f i (2 * n)) := by
  refine ⟨fun i _ _ he ↦ h.strict i (by omega), h.pos, fun i j he ↦ ?_, ?_⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (h.increasing i j he)
    exact (eventually_ge_atTop N).mono fun n hn ↦ hN (2 * n) (by omega)
  rintro ⟨g, hg⟩
  apply h.unbounded
  refine ⟨g, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact (hg _ (mem_range_self i)).mono fun n hn ↦
    ((h.strict i).monotone (by omega : n ≤ 2 * n)).trans hn

end TopologyByExample.Alpha.Transversal.UncountableCutoff
