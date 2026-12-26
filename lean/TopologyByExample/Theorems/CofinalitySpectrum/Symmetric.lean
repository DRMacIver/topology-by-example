/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Growth
public import TopologyByExample.Theorems.CofinalitySpectrum.Stages

/-!
# Cuts with equal cofinalities

Record a sequence of nested intervals in the first two coordinates of a word. At the end,
keep a common upper prefix on which every left endpoint precedes every right endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

namespace Tree

variable {B X : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]
  {T : Tree B X} {κ : Cardinal.{u}}

/-- Two sequences of the same length approaching a cut have an interpolant. -/
theorem symmetric (hT : T.Treetops κ) (hB : Below B κ) (hκ : ℵ₀ ≤ κ)
    (a b : Stage κ → X) (ha : Monotone a) (hb : Antitone b)
    (h : ∀ i j, a i ≤ b j) : ∃ x, (∀ i, a i ≤ x) ∧ ∀ i, x ≤ b i := by
  let P (i : Stage κ) (A : Set (Entry X)) := ∀ r ∈ A, r.x ≤ a i ∧ b i ≤ r.y
  let Q (A : Set (Entry X)) := ∀ r ∈ A, ∀ s ∈ A, r.x ≤ s.y
  have hp (i) : Requirements κ (P i) := by
    apply Test.requirements _ hκ
    exact Test.one (Q := fun r : Entry X ↦ r.x ≤ a i ∧ b i ≤ r.y)
      (.and (.le (.a .x) (.a (.param (a i)))) (.le (.a (.param (b i))) (.a .y)))
  have ht : Test Q :=
    Test.two (Q := fun r s : Entry X ↦ r.x ≤ s.y) (.le (.a .x) (.b .y))
  let e (i : Stage κ) : Entry X := ⟨a i, b i, a i, b i⟩
  have weak : ∀ ⦃i j⦄, i < j → ∀ A, P i A → P j A := by
    intro i j hij A hi r hr
    exact ⟨(hi r hr).1.trans (ha hij.le), (hb hij.le).trans (hi r hr).2⟩
  have next : ∀ i A, P i A → P i (insert (e i) A) := by
    rintro i A hi r (rfl | hr)
    · exact ⟨le_rfl, le_rfl⟩
    exact hi r hr
  have compat : ∀ i A, P i A → Q A := by
    intro i A hi r hr s hs
    exact (hi r hr).1.trans ((h i i).trans (hi s hs).2)
  obtain ⟨z, hz, hq, he⟩ := grow hT hB (stage_size _).le stage_small e P hp weak next ht compat
  obtain ⟨i₀⟩ := stage_nonempty hκ
  let v := a i₀
  have hn : (Entry.x '' {r ∈ z.used | v = v}).Nonempty :=
    ⟨_, e i₀, ⟨he i₀, rfl⟩, rfl⟩
  obtain ⟨x, ⟨r, ⟨hr, _⟩, rfl⟩, hm⟩ :=
    (T.extrema z hz _ _ (.param v) .x v hn).2
  exact ⟨r.x, fun i ↦ hm ⟨e i, ⟨he i, rfl⟩, rfl⟩, fun i ↦ hq r hr (e i) (he i)⟩

end Tree

end TopologyByExample.CofinalitySpectrum
