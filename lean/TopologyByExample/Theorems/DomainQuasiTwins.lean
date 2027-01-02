/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.QuasiForward
import Mathlib.Tactic.Linarith

/-!
# A Scott space with a pair of points at each distinguished label

Each point has a real parameter controlling the sizes of its finite
coordinate sets. These determine which labels may carry a tag.
For first countability we assume that each admissible product contains
only countably many distinguished labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.QuasiTwins

/-- A little more room than the largest allowed coordinate. -/
abbrev Alphabet (i : ℕ) := Fin ((i + 2) ^ (i + 1) + 1)

/-- A choice of one letter at every coordinate. -/
abbrev Label := ∀ i, Alphabet i

/-- Only countably many distinguished labels lie in a product of proper subsets. -/
def Thin (A : Set Label) : Prop :=
  ∀ T : (i : ℕ) → Finset (Alphabet i), (∀ i, T i ≠ Finset.univ) →
    {a : Label | a ∈ A ∧ ∀ i, a i ∈ T i}.Countable

/-- At zero the bound is one. Increasing the parameter allows
an arbitrarily large factor of growth at late coordinates. -/
def cap (i : ℕ) (t : ℝ) : ℕ := (i + 2) ^ ⌊(i + 1 : ℝ) * t⌋₊

/-- A point consists of a parameter, a nonempty finite set at each
coordinate and a set of tags, all of the same colour. -/
@[ext] structure Space (A : Set Label) where
  /-- The size parameter. -/
  t : ℝ
  /-- The allowed letters. -/
  T : (i : ℕ) → Finset (Alphabet i)
  /-- The tags present. -/
  R : Set (A × Bool)
  low : 0 ≤ t
  high : t < 1
  nonempty : ∀ i, (T i).Nonempty
  bound : ∀ i, (T i).card ≤ cap i t
  fits : ∀ p ∈ R, ∀ i, p.1.val i ∈ T i
  mono : ∃ c, ∀ p ∈ R, p.2 = c

variable {A : Set Label}

/-- A neighbourhood prescribes finitely many coordinate inclusions,
a bound on the parameter and absence of finitely many tags. -/
def N (x : Space A) (r : ℝ) (n : ℕ) (F : Finset (A × Bool)) : Set (Space A) :=
  {y | y.t < r ∧ (∀ i < n, y.T i ⊆ x.T i) ∧ ∀ p ∈ F, p ∉ y.R}

instance : TopologicalSpace (Space A) where
  IsOpen U := ∀ x ∈ U, ∃ r n F, x.t < r ∧ (∀ p ∈ F, p ∉ x.R) ∧ N x r n F ⊆ U
  isOpen_univ x _ := ⟨1, 0, ∅, x.high, by simp, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    classical
    obtain ⟨r, n, F, hr, hf, hs⟩ := hu x hx.1
    obtain ⟨s, m, G, ht, hg, hk⟩ := hv x hx.2
    refine ⟨min r s, max n m, F ∪ G, lt_min hr ht, ?_, ?_⟩
    · intro p hp
      exact (Finset.mem_union.mp hp).elim (hf p) (hg p)
    · rintro y ⟨hy, hl, hy'⟩
      exact ⟨hs ⟨lt_of_lt_of_le hy (min_le_left _ _),
        fun i hi ↦ hl i (hi.trans_le (le_max_left _ _)),
        fun p hp ↦ hy' p (Finset.mem_union_left _ hp)⟩,
        hk ⟨lt_of_lt_of_le hy (min_le_right _ _),
        fun i hi ↦ hl i (hi.trans_le (le_max_right _ _)),
        fun p hp ↦ hy' p (Finset.mem_union_right _ hp)⟩⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨r, n, F, hr, hf, hk⟩ := hs U hu x hx
    exact ⟨r, n, F, hr, hf, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_N (x : Space A) (r : ℝ) (n : ℕ) (F : Finset (A × Bool)) :
    IsOpen (N x r n F) := by
  rintro y ⟨hy, ht, hf⟩
  exact ⟨r, n, F, hy, hf, fun _ hz ↦ ⟨hz.1, fun i hi ↦
    (hz.2.1 i hi).trans (ht i hi), hz.2.2⟩⟩

theorem basic {x : Space A} {U : Set (Space A)} (hu : U ∈ 𝓝 x) :
    ∃ r n F, x.t < r ∧ (∀ p ∈ F, p ∉ x.R) ∧ N x r n F ⊆ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨r, n, F, hr, hf, hk⟩ := ho x hx
  exact ⟨r, n, F, hr, hf, hk.trans hv⟩

end TopologyByExample.QuasiTwins
