/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.IndependentRows
public import TopologyByExample.Theorems.CompleteProperties
import Mathlib.Order.Zorn

/-!
# A maximal family of binary separators

For a pair of sets, separate their closed traces in the old space.
On a row outside both sets use its independent label. Select as many
columns as possible while leaving a full finite pattern, up to a small
exceptional set, in each nonempty finite cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccEnvelope

variable {Y : Type}

/-- Points prescribed to lie on the positive side. -/
def pos : Column Y → Set (Space Y)
  | .inl p => p.1
  | .inr _ => ∅

/-- Points prescribed to lie on the negative side. -/
def neg : Column Y → Set (Space Y)
  | .inl p => p.2
  | .inr _ => ∅

variable [TopologicalSpace Y]

/-- The two prescribed sides are disjoint with closed traces on the original space. -/
def Valid (i : Column Y) : Prop :=
  Disjoint (pos i) (neg i) ∧ IsClosed (base ⁻¹' pos i) ∧ IsClosed (base ⁻¹' neg i)

variable [UltranormalSpace Y]

/-- The intended clopen trace on the original space. -/
def trace : Column Y → Set Y
  | .inl p => by
    classical
    exact if h : Valid (Sum.inl p) then
      (UltranormalSpace.out _ _ h.2.1 h.2.2 (h.1.preimage base)).choose else ∅
  | .inr _ => ∅

theorem trace_spec {i : Column Y} (h : Valid i) :
    IsClopen (trace i) ∧ base ⁻¹' pos i ⊆ trace i ∧ base ⁻¹' neg i ⊆ (trace i)ᶜ := by
  cases i with
  | inl p =>
    rw [trace, dite_eq_left h]
    exact (UltranormalSpace.out _ _ h.2.1 h.2.2 (h.1.preimage base)).choose_spec
  | inr n => simp [trace, pos, neg, isClopen_empty]

variable [Uncountable Y]

/-- The positive side of a column on the enlarged carrier. -/
def side (i : Column Y) : Set (Space Y) :=
  {x | Sum.elim (fun y ↦ y ∈ trace i)
    (fun d ↦ extra d ∈ pos i ∨ (extra d ∉ neg i ∧ label d i = true)) x}

theorem base_side (i : Column Y) (y : Y) : base y ∈ side i ↔ y ∈ trace i := Iff.rfl

theorem extra_side (i : Column Y) (d : Row Y) :
    extra d ∈ side i ↔ extra d ∈ pos i ∨ (extra d ∉ neg i ∧ label d i = true) := Iff.rfl

theorem pos_subset {i : Column Y} (h : Valid i) : pos i ⊆ side i := by
  rintro (y | d) hy
  · exact (trace_spec h).2.1 hy
  exact (extra_side i d).mpr (Or.inl hy)

theorem neg_subset {i : Column Y} (h : Valid i) : neg i ⊆ (side i)ᶜ := by
  rintro (y | d) hy
  · exact (trace_spec h).2.2 hy
  intro hn
  rcases (extra_side i d).mp hn with hm | hm
  · exact disjoint_left.mp h.1 hm hy
  exact hm.1 hy

/-- The points on the same sides as `x` in finitely many columns. -/
def cell (x : Space Y) (t : Finset (Column Y)) : Set (Space Y) :=
  {z | ∀ i ∈ t, z ∈ side i ↔ x ∈ side i}

/-- Every occupied cell contains a finite pattern off a small set. -/
structure Good (F : Set (Column Y)) : Prop where
  /-- Every column in the family is admissible. -/
  valid : ∀ i ∈ F, Valid i
  /-- Each cell contains the rows with some finite pattern, up to a small set. -/
  pattern : ∀ (x : Space Y) (t : Finset (Column Y)), (t : Set (Column Y)) ⊆ F →
    ∃ (s : Finset (Column Y)) (p : Column Y → Bool) (H : Set (Row Y)),
      (s : Set (Column Y)) ⊆ F ∧ Few H ∧
        (∀ i ∈ s, p i = true ↔ x ∈ side i) ∧
        ∀ d ∉ H, (∀ i ∈ s, label d i = p i) → extra d ∈ cell x t

theorem exists_maximal :
    ∃ F : Set (Column Y), Good F ∧ ∀ G, Good G → F ⊆ G → G ⊆ F := by
  have h0 : Good (∅ : Set (Column Y)) := by
    refine ⟨fun _ h ↦ h.elim, fun x t ht ↦
      ⟨∅, fun _ ↦ false, ∅, by simp, few_of_countable countable_empty, by simp, ?_⟩⟩
    exact fun _ _ _ i hi ↦ (ht hi).elim
  have hun (c : Set (Set (Column Y))) (hc : c ⊆ {F | Good F})
      (hd : IsChain (· ⊆ ·) c) (hn : c.Nonempty) : Good (⋃₀ c) := by
    constructor
    · intro i hi
      obtain ⟨F, hf, hif⟩ := mem_sUnion.mp hi
      exact (show Good F from hc hf).valid i hif
    intro x t ht
    obtain ⟨F, hf, htf⟩ := hd.directedOn.exists_mem_subset_of_finite_of_subset_sUnion
      hn t.finite_toSet ht
    obtain ⟨s, p, H, hs, hh, hp, he⟩ := (show Good F from hc hf).pattern x t htf
    exact ⟨s, p, H, hs.trans (subset_sUnion_of_mem hf), hh, hp, he⟩
  obtain ⟨F, _, hm⟩ := zorn_subset_nonempty {F : Set (Column Y) | Good F}
    (fun c hc hd hn ↦ ⟨⋃₀ c, hun c hc hd hn, fun _ hf ↦ subset_sUnion_of_mem hf⟩) ∅ h0
  exact ⟨F, hm.1, fun _ hg hs ↦ hm.2 hg hs⟩

/-- A maximal family of columns preserving the pattern condition. -/
def family (Y : Type) [TopologicalSpace Y] [UltranormalSpace Y] [Uncountable Y] :
    Set (Column Y) := (exists_maximal (Y := Y)).choose

theorem good : Good (family Y) := (exists_maximal (Y := Y)).choose_spec.1

end CccEnvelope

end TopologyByExample.Independence
