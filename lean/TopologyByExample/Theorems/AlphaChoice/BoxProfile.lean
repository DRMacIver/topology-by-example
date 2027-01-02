/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Boxes
public import TopologyByExample.Theorems.AlphaPointOverlap
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# The five α-properties as requirements on products of good choices

Each level specifies which rows to use and how much freedom to
leave on each. Disjoint inputs suffice. Using point-finite inputs
instead changes exactly one entry in the table, the test at α₁.₅,
which then gives α₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha

/-- Which sets of rows are admissible and how large each factor must be. -/
def Kind.rule : Kind → (Set ℕ → Prop) × Portion
  | .one => ((· = univ), .cofinite)
  | .half => (Set.Infinite, .cofinite)
  | .two => ((· = univ), .infinite)
  | .three => (Set.Infinite, .infinite)
  | .four => (Set.Infinite, .hit)

private theorem infinite_iff (p : ℕ → Prop) :
    {i | p i}.Infinite ↔ ∃ I : Set ℕ, I.Infinite ∧ ∀ i ∈ I, p i :=
  ⟨fun h ↦ ⟨_, h, fun _ hi ↦ hi⟩, fun ⟨_, h, he⟩ ↦ h.mono he⟩

private theorem all_iff (p : ℕ → Prop) :
    (∀ i, p i) ↔ ∃ I : Set ℕ, I = univ ∧ ∀ i ∈ I, p i := by
  refine ⟨fun h ↦ ⟨_, rfl, fun i _ ↦ h i⟩, ?_⟩
  rintro ⟨_, rfl, h⟩ i
  exact h i trivial

variable {X : Type*} {s : ℕ → Set X} {k : Kind}

/-- Factor a capture requirement into its two choices of size. -/
theorem captures_iff_rule {A : Set X} :
    Captures s A k ↔ ∃ I, k.rule.1 I ∧ ∀ i ∈ I, k.rule.2.Takes (s i) A := by
  cases k
  · exact all_iff _
  · exact infinite_iff _
  · exact all_iff _
  · exact infinite_iff _
  · exact infinite_iff _

variable [TopologicalSpace X] {x : X}

/-- Read an individual point-finite array as a family of partial diagonals. -/
theorem capture_iff_goodBox (hs : Rows x s) (hf : PointFinite s) :
    (∃ A, Converges x A ∧ Captures s A k) ↔
      ∃ I, k.rule.1 I ∧ GoodBox k.rule.2 x s I := by
  constructor
  · rintro ⟨A, ha, hc⟩
    obtain ⟨I, hi, he⟩ := captures_iff_rule.mp hc
    exact ⟨_, hi, rowIdeal.goodBox hf ⟨A, ha, he⟩⟩
  rintro ⟨I, hi, h⟩
  obtain ⟨A, ha, he⟩ := h.mem_rowIdeal hs
  exact ⟨A, ha, captures_iff_rule.mpr ⟨I, hi, he⟩⟩

/-- A single product criterion covers the five α-properties. -/
theorem selects_iff_goodBox :
    Selects k x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      ∃ I, k.rule.1 I ∧ GoodBox k.rule.2 x s I := by
  rw [selects_iff_disjoint]
  exact forall_congr' fun _ ↦ forall_congr' fun hs ↦ forall_congr' fun hd ↦
    capture_iff_goodBox hs (pointFinite_of_disjoint hd)

open scoped Classical in
/-- With point-finite incidence in place of disjointness, all rows
and infinitely many rows give the same test for cofinite factors. -/
theorem pointFinite_iff_goodBox :
    Selects (if k = .half then .one else k) x ↔
    ∀ s : ℕ → Set X, Rows x s → PointFinite s →
      ∃ I, k.rule.1 I ∧ GoodBox k.rule.2 x s I := by
  refine Iff.trans ?_ (forall_congr' fun _ ↦ forall_congr' fun hs ↦
    forall_congr' fun hf ↦ capture_iff_goodBox hs hf)
  split_ifs with he
  · subst k
    exact halfFor_pointFinite_iff.symm
  constructor
  · intro h s hs _
    obtain ⟨A, -, -, -, ha, hc⟩ := h _ hs fun h ↦ (he h).elim
    exact ⟨A, ha, hc⟩
  exact fun h ↦ selects_iff_disjoint.mpr fun s hs hd ↦ h s hs (pointFinite_of_disjoint hd)

end TopologyByExample.Alpha
