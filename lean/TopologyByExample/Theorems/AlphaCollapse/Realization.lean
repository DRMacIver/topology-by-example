/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Read
public import TopologyByExample.Theorems.AlphaQuotients.Sequential
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Realizing arbitrary permitted collapse spectra

For every infinite block assigned to a term we use one compact
open slice of the graph. The whole source is sequential, and
if the last quotient passes the fourth property even the countable
power of the source is strongly Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open RowSpectrum CardinalCharacteristics

/-- A space based on a single sequence of nonisolated points.
Off the sequence and its limit all points are isolated. -/
structure Along.Model {X : Type*} [TopologicalSpace X] (x : X) (z : ℕ → X)
    (V : ℕ → Set X) : Prop extends SequenceBlocks x z V where
  /-- The starting point passes the strongest property. -/
  one : Selects .one x
  /-- Each term really is nonisolated. -/
  infinite : ∀ i, (V i).Infinite
  /-- No other limit points are needed. -/
  isolated : ∀ a ∉ Along.fibre x z univ, IsOpen ({a} : Set X)

namespace SequenceGraph

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] {y : Y} {r : Y → ℕ} {s : ℕ → Set Y}

theorem model (ho : ∀ b ≠ y, IsOpen ({b} : Set Y)) (he : ∀ i, r ⁻¹' {i} = s i)
    (hs : ∀ i, Converges y (s i)) (hi : ∀ i, (s i).Infinite) (hb : BaseOne y s) :
    Along.Model (apex y r) (tip y r) (slice y r) where
  toSequenceBlocks := blocks fun i ↦ (he i).symm ▸ hs i
  one := top ho he hs hb
  infinite i := slice_infinite y r i ((he i).symm ▸ hi i)
  isolated a ha := isolated r ho (by rw [← fibre] at ha; exact ha)

theorem power (r : Y → ℕ) (ho : ∀ b ≠ y, IsOpen ({b} : Set Y))
    (hp : StronglyFrechetUrysohn (ℕ → Y)) : StronglyFrechetUrysohn (ℕ → Source y r) := by
  have h := FirstFibres.pi (g := fun _ : ℕ ↦ project y r) fun _ ↦ first r ho
  exact (stronglyFrechetUrysohn_proper_iff h.proper h.onto h.first).mpr hp

end SequenceGraph

/-- The five ideal laws characterize the answers at the images of
the limit point of a sequence, simultaneously for all subsequences. -/
theorem Along.spectrum (h : pseudoIntersectionNumber = 𝔠) (W : Kind → Set (Set ℕ)) :
    Laws W ↔ ∃ (X : Type) (_ : TopologicalSpace X) (x : X) (z : ℕ → X) (V : ℕ → Set X),
      Countable X ∧ T2Space X ∧ SequentialSpace X ∧ Along.Model x z V ∧
      (univ ∈ W .four → StronglyFrechetUrysohn (ℕ → X)) ∧ Along.success x z = W := by
  constructor
  · intro hw
    obtain ⟨Y, t, y, s, hg, hs, hd, he, hb, hp, hw⟩ := (RowSpectrum.spectrum h W).mp hw
    obtain ⟨r, hr⟩ := SequenceGraph.partition hd he
    have := hg.hausdorff
    have := hg.countable
    have := hg.frechet
    have ht (i) := (hs i).2.2
    exact ⟨_, _, _, _, _, SequenceGraph.countable y r, inferInstance,
      (SequenceGraph.first r hg.isolated).sequential_iff.mpr inferInstance,
      SequenceGraph.model hg.isolated hr ht (fun i ↦ (hs i).2.1) hb,
      fun h ↦ SequenceGraph.power r hg.isolated (hp h).power,
      (SequenceGraph.read hg.isolated hr ht hb).trans hw⟩
  rintro ⟨X, t, x, z, V, _, _, _, hm, _, rfl⟩
  exact hm.laws hm.one (fun i ↦ to_countable _) hm.infinite

end TopologyByExample.Alpha
