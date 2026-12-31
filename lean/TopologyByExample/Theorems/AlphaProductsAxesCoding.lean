/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsStrongSystem

/-!
# Coding countably many matrices by a pair of matrices

A row-finite support of height h will be admissible on sides b ≤ h
and a test on sides b > h. Encode the side as part of the column
index to use the simultaneous selection theorem for two matrices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Cardinal

namespace TopologyByExample.Alpha.Axes

open TopologyByExample.Alpha.Matrix Crossed
open PowerMatrices (Near)

/-- A matrix support indexed by (a,i) has height a. -/
abbrev Supports (I : Type) := ℕ × I → Set D

/-- Keep track of the side in each coordinate of a countable power. -/
abbrev Tuple := ℕ → ℕ → D

/-- Countably many candidates in each of countably many rows. -/
abbrev Candidates := ℕ × ℕ → Tuple

/-- The common origin in the matrix coordinates. -/
abbrev origin : D := (0, 0)

/-- Encode the side in the column, preserving the origin. -/
def pack (b : ℕ) (y : D) : D :=
  if y = origin then origin else (y.1, Nat.pair b y.2)

/-- Discard the side tag. -/
def unpack (y : D) : D := (y.1, (Nat.unpair y.2).2)

/-- The side tag, equal to zero at the origin. -/
def tag (y : D) : ℕ := (Nat.unpair y.2).1

/-- Recovering the original cell does not require remembering the side. -/
theorem unpack_pack (b : ℕ) (y : D) : unpack (pack b y) = y := by
  by_cases h : y = origin
  · subst y
    rfl
  simp [pack, h, unpack]

/-- Away from the origin the side is recovered as well. -/
theorem tag_pack (b : ℕ) {y : D} (h : y ≠ origin) : tag (pack b y) = b := by
  simp [pack, h, tag]

/-- The coordinate assigned to one particular side. -/
def coord (k b : ℕ) : Strong.Coord := (Nat.pair k b, false)

/-- All relevant coordinates are on the first of the two coded sides. -/
def encode (x : Tuple) : Strong.Tuple
  | (_, true) => origin
  | (n, false) => pack (Nat.unpair n).2 (x (Nat.unpair n).1 (Nat.unpair n).2)

/-- The encoded matrix cell occupies its assigned coordinate. -/
theorem encode_coord (x : Tuple) (k b : ℕ) : encode x (coord k b) = pack b (x k b) := by
  simp only [coord, encode, Nat.unpair_pair]

variable {I : Type} (P : Supports I)

/-- Each earlier support supplies an admissible part and a testing part. -/
def tagged : Strong.Supports (ℕ × I)
  | false, j => {d | unpack d ∈ P j ∧ tag d ≤ j.1}
  | true, j => {d | unpack d ∈ P j ∧ j.1 < tag d}

/-- Feasibility of all the coded requests in each row. -/
def Possible (x : Tuple) (s : Candidates) : Prop :=
  Strong.Feasible (tagged P) (encode x) (encode ∘ s)

/-- An old admissible set on side b. -/
def Old (b : ℕ) (A : Set D) : Prop :=
  A.Finite ∨ (∃ n, A = row n) ∨ ∃ j : ℕ × I, b ≤ j.1 ∧ A = P j

/-- Singleton requests guarantee convergence inside any old admissible set. -/
def Stable (x : Tuple) (u : ℕ → Tuple) : Prop :=
  ∀ k b d, ∀ᶠ n in atTop, Near {d} (x k b) (u n k b)

/-- Decode the singleton requests. -/
theorem stable_of_encode {x : Tuple} {u : ℕ → Tuple}
    (h : Strong.Stable (encode x) (encode ∘ u)) : Stable x u := by
  intro k b d
  have hh := h (coord k b) (pack b d)
  simp only [comp_apply, encode_coord] at hh
  refine hh.mono fun n hn ↦ ?_
  rcases hn with he | ⟨he, hn⟩
  · exact .inl (by simpa only [unpack_pack] using congrArg unpack he)
  refine .inr ⟨?_, fun h ↦ hn (congrArg _ (mem_singleton_iff.mp h))⟩
  have he' : pack b (x k b) = pack b origin := he
  simpa only [unpack_pack] using congrArg unpack he'

/-- Decoding a previously protected coordinate gives a set admissible
on the appropriate side. A spurious lower support can supply only the origin. -/
theorem old_of_encode {x : Tuple} {k b : ℕ} {A : Set D}
    (ha : Strong.Basic (tagged P) (encode x) (coord k b) A) :
    ∃ B, Old P b B ∧ ∀ y : D, pack b y ∈ A → y ∈ B := by
  rcases ha with rfl | ⟨n, rfl⟩ | ⟨j, rfl⟩
  · refine ⟨{x k b}, .inl (finite_singleton _), fun y hy ↦ ?_⟩
    have h := mem_singleton_iff.mp hy
    rw [encode_coord] at h
    exact mem_singleton_iff.mpr (by simpa only [unpack_pack] using congrArg unpack h)
  · refine ⟨row n, .inr (.inl ⟨n, rfl⟩), fun y hy ↦ ?_⟩
    exact unpack_pack b y ▸ (show unpack (pack b y) ∈ row n from hy)
  by_cases hj : b ≤ j.1
  · refine ⟨P j, .inr (.inr ⟨j, hj, rfl⟩), fun y hy ↦ ?_⟩
    simpa only [unpack_pack] using show unpack (pack b y) ∈ P j from hy.1
  refine ⟨{origin}, .inl (finite_singleton _), fun y hy ↦ ?_⟩
  by_contra hn
  exact hj ((tag_pack b (show y ≠ origin from hn)) ▸
    (show tag (pack b y) ≤ j.1 from hy.2))

/-- A sequence meeting the finite restrictions either uses an old set
on a coordinate or uses each new block along its designated subsequence.
In the latter case the coordinate is eventually nonzero. -/
def Resolves (x : Tuple) (s : Candidates) (Q : ℕ → Set D) : Prop :=
  ∃ v : ℕ → ℕ × ℕ, StrictMono (fun n ↦ (v n).1) ∧ Stable x (s ∘ v) ∧
    ∀ k b, (∃ A, Old P b A ∧ ∀ᶠ n in atTop, s (v n) k b ∈ A) ∨
      ((∀ᶠ n in atTop, s (v n) k b ≠ origin) ∧
        ∀ a, ∀ᶠ t in atTop, s (v (Nat.pair a t)) k b ∈ Q a)

end TopologyByExample.Alpha.Axes
