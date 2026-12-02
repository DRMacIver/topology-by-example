/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClopenSeparation
public import TopologyByExample.Spaces.NyikosSeparationData

/-!
# New separation records at a Nyikos stage

The countable set scheduled at the current stage is strictly bounded in the
first coordinate. If it is closed, a bounded clopen set `Z` contains it.
Otherwise, for each finite height below which it is relatively closed, a bounded
open set `W` contains it and has closed trace below that height. The unused
records are empty, as in the original recursive construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- Open initial rectangles give open initial first-coordinate strips. -/
theorem isOpen_first_lt {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (b : OmegaOne) : IsOpen {x : InitialStrip a | x.val.1 < b} := by
  have he : {x : InitialStrip a | x.val.1 < b} =
      ⋃ k : ℕ, {x | x.val.1 < b ∧ x.val.2 < k} := by
    ext x
    constructor
    · intro hx
      exact mem_iUnion.2 ⟨x.val.2 + 1, hx, Nat.lt_succ_self _⟩
    · intro hx
      obtain ⟨k, hk⟩ := mem_iUnion.1 hx
      exact hk.1
  rw [he]
  exact isOpen_iUnion (hrect b)

/-- Open initial rectangles give open finite-height strips. -/
theorem isOpen_height_lt {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (k : ℕ) : IsOpen {x : InitialStrip a | x.val.2 < k} := by
  convert hrect a k using 1
  ext x
  exact (and_iff_right x.property).symm

/-- The exact `Z` and `W` records introduced for the current listed set. -/
structure NewSeparators {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (A : Set (InitialStrip a)) where
  /-- The globally clopen separation record. -/
  z : SeparationSet a
  /-- The separation record for each finite-height strip. -/
  w : ℕ → SeparationSet a
  z_cut : z.cut = none
  w_cut : ∀ k, (w k).cut = some k
  z_contains : IsClosed A → A ⊆ z.carrier
  z_empty : ¬ IsClosed A → z.carrier = ∅
  w_height : ∀ k, (w k).carrier ⊆ {x | x.val.2 < k}
  w_contains : ∀ k, ¬ IsClosed A → A ⊆ {x | x.val.2 < k} →
    IsClosed ((Subtype.val : {x : InitialStrip a | x.val.2 < k} → InitialStrip a) ⁻¹' A) →
      A ⊆ (w k).carrier
  w_empty : ∀ k, IsClosed A → (w k).carrier = ∅

/-- The new bounded separation records exist at every countable well-behaved stage. -/
theorem exists_newSeparators {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    [T2Space (InitialStrip a)] [WeaklyLocallyCompactSpace (InitialStrip a)]
    [ZeroDimensionalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (A : Set (InitialStrip a)) (b : OmegaOne) (hb : b < a)
    (hAb : A ⊆ {x | x.val.1 < b}) : Nonempty (NewSeparators A) := by
  classical
  have hz : ∃ Z : Set (InitialStrip a), IsClopen Z ∧ Z ⊆ {x | x.val.1 < b} ∧
      (IsClosed A → A ⊆ Z) ∧ (¬ IsClosed A → Z = ∅) := by
    by_cases hA : IsClosed A
    · obtain ⟨Z, hZ, hAZ, hZb⟩ := exists_clopen_separator_of_countable_locallyCompact
        hA (isOpen_first_lt hrect b) hAb
      exact ⟨Z, hZ, hZb, fun _ ↦ hAZ, fun hn ↦ (hn hA).elim⟩
    · exact ⟨∅, isClopen_empty, empty_subset _, fun h ↦ (hA h).elim, fun _ ↦ rfl⟩
  obtain ⟨Z, hZ, hZb, hAZ, hZempty⟩ := hz
  have hw (k : ℕ) : ∃ W : Set (InitialStrip a), IsOpen W ∧
      W ⊆ {x | x.val.2 < k} ∩ {x | x.val.1 < b} ∧
      IsOpen {x | x.val.2 < k ∧ x ∉ W} ∧
      (¬ IsClosed A → A ⊆ {x | x.val.2 < k} →
        IsClosed ((Subtype.val : {x : InitialStrip a | x.val.2 < k} → InitialStrip a) ⁻¹' A) →
          A ⊆ W) ∧ (IsClosed A → W = ∅) := by
    by_cases hA : ¬ IsClosed A ∧ A ⊆ {x | x.val.2 < k} ∧
        IsClosed ((Subtype.val : {x : InitialStrip a | x.val.2 < k} → InitialStrip a) ⁻¹' A)
    · obtain ⟨W, hW, hAW, hWH, hWc⟩ :=
        exists_relatively_clopen_separator_of_countable_locallyCompact
          (isOpen_height_lt hrect k) (isOpen_first_lt hrect b) hA.2.2 hA.2.1 hAb
      exact ⟨W, hW, hWH, hWc, fun _ _ _ ↦ hAW, fun h ↦ (hA.1 h).elim⟩
    · refine ⟨∅, isOpen_empty, empty_subset _, ?_, ?_, fun _ ↦ rfl⟩
      · simpa only [mem_empty_iff_false, not_false_eq_true, and_true] using isOpen_height_lt hrect k
      · intro h₁ h₂ h₃
        exact (hA ⟨h₁, h₂, h₃⟩).elim
  choose W hWo hWb hWc hAW hWempty using hw
  refine ⟨{
    z := {
      carrier := Z
      bound := b
      below := hb
      support := fun _ hx ↦ hZb hx
      cut := none
      isOpen := hZ.isOpen
      closed := hZ.isClosed }
    w := fun k ↦ {
      carrier := W k
      bound := b
      below := hb
      support := fun _ hx ↦ (hWb k hx).2
      cut := some k
      isOpen := hWo k
      closed := hWc k }
    z_cut := rfl
    w_cut := fun _ ↦ rfl
    z_contains := hAZ
    z_empty := hZempty
    w_height := fun k _ hx ↦ (hWb k hx).1
    w_contains := hAW
    w_empty := hWempty }⟩

end TopologyByExample.NyikosDowker
