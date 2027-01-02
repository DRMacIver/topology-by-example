/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Supports
public import TopologyByExample.Theorems.AlphaTriple.Orthogonal
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProfile

/-!
# The five ideals of successful unions of rows

A fixed sequence of converging sets gives five ideals on its set
of labels. Membership tests the whole property on the union of the
specified rows, allowing arbitrary new arrays there. To distinguish
this from capture of the specified rows themselves we use a separate
definition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open Triple

/-- The support specified by a set of labels. -/
def block {X : Type*} (s : ℕ → Set X) (L : Set ℕ) := ⋃ i ∈ L, s i

/-- The whole selection problem, restricted to a union of rows. -/
def success {X : Type*} [TopologicalSpace X] (x : X) (s : ℕ → Set X) (k : Kind) :
    Set (Set ℕ) :=
  {L | SelectsOn k x (block s L)}

/-- Cofinite amalgamation for converging sets meeting each row
only finitely. -/
def BaseOne {X : Type*} [TopologicalSpace X] (x : X) (s : ℕ → Set X) : Prop :=
  ∀ t, Rows x t → (∀ n i, (s i ∩ t n).Finite) →
    ∃ A, Converges x A ∧ ∀ n, (t n \ A).Finite

/-- The local disjoint subunion condition. -/
def SubunionsOn (B : Set (Set ℕ)) (L : Set ℕ) : Prop :=
  ∀ a : ℕ → Set ℕ, (∀ n, a n ⊆ L) → (∀ n, a n ∈ B) → Pairwise (Disjoint on a) →
    ∃ S : Set ℕ, S.Infinite ∧ (⋃ n ∈ S, a n) ∈ B

/-- An ideal is Fréchet when each positive set has an infinite subset
almost disjoint from every member of the ideal. -/
def Frechet (B : Set (Set ℕ)) : Prop :=
  ∀ L ∉ B, ∃ S ⊆ L, S.Infinite ∧ Triple.Orthogonal B S

/-- The restrictions on simultaneous success for the five properties. -/
structure Laws (W : Kind → Set (Set ℕ)) : Prop where
  /-- Ideals are allowed to be improper. -/
  ideal : ∀ k, WeakLaw (W k)
  /-- Selection weakens along the hierarchy. -/
  nested : ∀ k l : Kind, k.index ≤ l.index → W k ⊆ W l
  /-- On every successful half-level support the first ideal admits
  infinite subunions of disjoint families. -/
  subunions : ∀ L ∈ W .half, SubunionsOn (W .one) L
  /-- Failure of the third property persists on a full infinite subarray. -/
  third : Frechet (W .three)
  /-- Failure of the fourth property persists on a full infinite subarray. -/
  fourth : Frechet (W .four)

variable {X : Type*} {s : ℕ → Set X} {L M : Set ℕ}

theorem block_mono (h : L ⊆ M) : block s L ⊆ block s M :=
  iUnion₂_subset fun i hi ↦ subset_iUnion₂_of_subset i (h hi) Subset.rfl

theorem block_union (s : ℕ → Set X) (L M : Set ℕ) :
    block s (L ∪ M) = block s L ∪ block s M := by
  refine Subset.antisymm ?_
    (union_subset (block_mono subset_union_left) (block_mono subset_union_right))
  refine iUnion₂_subset fun i hi ↦ ?_
  rcases hi with hi | hi
  · exact fun _ h ↦ .inl (mem_iUnion₂.mpr ⟨i, hi, h⟩)
  exact fun _ h ↦ .inr (mem_iUnion₂.mpr ⟨i, hi, h⟩)

theorem row_subset {i} (h : i ∈ L) : s i ⊆ block s L :=
  subset_iUnion₂_of_subset i h Subset.rfl

theorem disjoint_block (hs : Pairwise (Disjoint on s)) (h : Disjoint L M) :
    Disjoint (block s L) (block s M) := by
  apply disjoint_left.mpr
  intro a ha hb
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp ha
  obtain ⟨j, hj, hn⟩ := mem_iUnion₂.mp hb
  exact disjoint_left.mp (hs (show i ≠ j from fun e ↦ disjoint_left.mp h (e ▸ hi) hj)) hm hn

variable [TopologicalSpace X] {x : X}

theorem law (hs : Rows x s) (k : Kind) : WeakLaw (success x s k) := by
  refine ⟨fun h h' ↦ SelectsOn.mono h' (block_mono h), fun {L M} h g ↦ ?_,
    fun hf ↦ (hs.finite_union hf).selectsOn _⟩
  change SelectsOn _ _ (block _ _)
  rw [block_union]
  exact SelectsOn.union h g

theorem nested (x : X) (s : ℕ → Set X) (k l : Kind) (h : k.index ≤ l.index) :
    success x s k ⊆ success x s l :=
  fun _ h' ↦ SelectsOn.weaken h' h

end TopologyByExample.Alpha.RowSpectrum
