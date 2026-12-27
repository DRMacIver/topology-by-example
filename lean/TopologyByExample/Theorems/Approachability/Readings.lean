/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.LowerCopy
public import TopologyByExample.Theorems.Approachability.GapTransfer

/-!
# Countable families of partial maps with observable bounded graphs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch

/-- Indices of bounded tests for values below the target cut. -/
structure Scale (T L : Type) where
  /-- Target ordinal. -/
  top : L
  /-- Lower boundary for the indices of tests. -/
  start : L
  /-- Individuals used to encode possible outputs. -/
  keys : Set T
  /-- For each test index, the value denoted by a key. -/
  decode : L → T → L

/-- A partial map on words of a specified arity, presented by its graph. -/
structure Reading (T L : Type) where
  /-- Number of inputs. -/
  arity : ℕ
  /-- The relation between an input word and a value. -/
  graph : List T → L → Prop

variable {T L : Type} [LinearOrder T] [LinearOrder L] {M : Frame T}
    {D : ℕ → Query} {p : List T} {b : T} {s : Scale T L} {r : Reading T L}

/-- The map takes values below the target and for each cut its graph
can be tested on the corresponding keys by one primitive relation. -/
structure Recorded (M : Frame T) (s : Scale T L) (r : Reading T L) : Prop where
  unique : ∀ v, Inside M.carrier v → ∀ x y, r.graph v x → r.graph v y → x = y
  below : ∀ v, Inside M.carrier v → ∀ y, r.graph v y → y < s.top
  test : ∀ d, s.start < d → d < s.top →
    ∃ (j : ℕ) (u w : List T), Inside M.carrier u ∧ Inside M.carrier w ∧
      ∀ x ∈ s.keys, ∀ v, v.length = r.arity → Inside M.carrier v →
        (M.rel j (u ++ x :: v ++ w) ↔ r.graph v (s.decode d x))

/-- A cofinal family of values obtained by applying countably many
recorded maps to tuples in H. -/
def Reaches (s : Scale T L) (M : Frame T) (H : Set T) : Prop :=
  ∃ F : Set (Reading T L), F.Countable ∧ (∀ r ∈ F, Recorded M s r) ∧
    ∀ i < s.top, ∃ r ∈ F, ∃ v, v.length = r.arity ∧ Inside H v ∧ ∃ y, r.graph v y ∧ i ≤ y

/-- Apply an old reading to a computed tuple. -/
def Reading.along (M : Frame T) (D : ℕ → Query) (p : List T) (r : Reading T L)
    (a : Sketch) : Reading T L :=
  ⟨a.arity, fun v y ↦ ∃ w, a.Computes M D p v w ∧ r.graph w y⟩

theorem Recorded.along_unique (hr : Recorded M s r) (hc : Covers M D p b)
    (a : Sketch) (v) (hv : Inside (Iio b) v) (x y)
    (hx : (r.along M D p a).graph v x) (hy : (r.along M D p a).graph v y) : x = y := by
  obtain ⟨w, hw, he⟩ := hx
  obtain ⟨z, hz, hf⟩ := hy
  obtain rfl := hw.unique hz
  exact hr.unique _ (hw.inside hc.params (hv.mono hc.sub)) _ _ he hf

end TopologyByExample.Approachability
