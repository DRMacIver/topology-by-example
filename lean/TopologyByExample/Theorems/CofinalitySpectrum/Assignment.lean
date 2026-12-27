/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Growth
public import TopologyByExample.Theorems.CofinalitySpectrum.Stages
public import TopologyByExample.Theorems.CofinalitySpectrum.Append

/-!
# Reading an assignment from an upper word

At the end of the recursion only the compatibility test on triples is kept. For each
vertex take the smallest of the bounds on that vertex occurring in the resulting word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

namespace Tree

open Edges

variable {B X : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]
  {T : Tree B X} {κ : Cardinal.{u}}

/-- Meet all prescribed pair thresholds while keeping every value below all bounds. -/
theorem assignment (hT : T.Treetops κ) (hB : Below B κ) (hκ : ℵ₀ ≤ κ)
    (b : Stage κ → X) (hb : StrictAnti b)
    (q : Stage κ → Stage κ → X) (hq : ∀ i j k, q i j ≤ b k) :
    ∃ v : Stage κ → X, (∀ i j, v i ≤ b j) ∧ ∀ i j, q i j ≤ v i ∨ q i j ≤ v j := by
  obtain ⟨f, hf, hm⟩ := schedule hκ
  let r (m) := edge b q m (f m).1 (f m).2
  have hr (m A) (h : Ready b q m A) : Ready b q m (insert (r m) A) :=
    h.add_edge hb (fun i j ↦ hq i j m) (hm m).1 (hm m).2
  obtain ⟨z, hz, hs, hz'⟩ := grow hT hB (stage_size _).le stage_small r (Ready b q)
    (fun i ↦ requirements hκ b q i (stage_closed_small hκ i))
    (fun _ _ hij _ h ↦ h.weak hb hij) hr safe_test (fun _ _ h ↦ h.safe)
  have hall (i j : Stage κ) : ∃ m, j ≤ m ∧ edge b q m i j ∈ z.used := by
    obtain ⟨m, he⟩ := hf (i, j)
    have h := (hm m).2
    have hv := hz' m
    unfold r at hv
    rw [he] at h hv
    exact ⟨m, h, hv⟩
  let D (i) := Entry.d '' {t ∈ z.used | t.x = b i}
  have hn (i) : (D i).Nonempty := by
    obtain ⟨m, _, h⟩ := hall i i
    exact ⟨b m, _, ⟨h, rfl⟩, rfl⟩
  choose v hv using fun i ↦ (T.extrema z hz _ _ .x .d (b i) (hn i)).1
  refine ⟨v, fun i j ↦ ?_, fun i j ↦ ?_⟩
  · obtain ⟨m, hm, h⟩ := hall i j
    exact ((hv i).2 ⟨_, ⟨h, rfl⟩, rfl⟩).trans (hb.antitone hm)
  · obtain ⟨m, _, h⟩ := hall i j
    obtain ⟨s, ⟨hs', hx⟩, hvi⟩ := (hv i).1
    obtain ⟨t, ⟨ht', hy⟩, hvj⟩ := (hv j).1
    rw [← hvi, ← hvj]
    exact hs _ h _ hs' _ ht' hx.symm hy.symm

end Tree

end TopologyByExample.CofinalitySpectrum
