/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Tree
public import TopologyByExample.Forcing.CohenSymmetry.Coding
public import TopologyByExample.Forcing.CohenSymmetry.Statement

/-!
# Reading and writing pairs of columns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

open Coding

variable {α : Type} {I O X L : ZFSet.{0}} (e : Coding α I)

/-- The entries in one column read as sets of integers. -/
def entries (X c : ZFSet.{0}) (i : α) : Set ℕ :=
  {n | Matrix X (e.enc i) c (zfNat n)}

/-- Encode the entries of a single column with a specified label. -/
def columnCode (A : α → Set ℕ) (c : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.range fun z : {z : α × ℕ // z.2 ∈ A z.1} ↦
    ZFSet.pair (e.enc z.val.1) (ZFSet.pair c (zfNat z.val.2))

theorem columnCode_iff (A : α → Set ℕ) (i : α) (c d : ZFSet.{0}) (n : ℕ) :
    Matrix (columnCode e A c) (e.enc i) d (zfNat n) ↔ c = d ∧ n ∈ A i := by
  constructor
  · intro h
    obtain ⟨⟨⟨j, m⟩, hm⟩, he⟩ := ZFSet.mem_range.mp h
    obtain ⟨hij, h'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hd, hmn⟩ := ZFSet.pair_inj.mp h'
    obtain rfl := e.inj hij
    obtain rfl := zfNat_injective hmn
    exact ⟨hd, hm⟩
  rintro ⟨rfl, hn⟩
  exact ZFSet.mem_range.mpr ⟨⟨(i, n), hn⟩, rfl⟩

theorem matrix_union (X Y i c n : ZFSet.{0}) :
    Matrix (X ∪ Y) i c n ↔ Matrix X i c n ∨ Matrix Y i c n :=
  ZFSet.mem_union

/-- Both prescribed columns can be represented by a single matrix. -/
theorem encode_pair (A B : α → Set ℕ) :
    ∃ X, entries e X ∅ = A ∧ entries e X {∅} = B := by
  have h : (∅ : ZFSet.{0}) ≠ {∅} := zfNat_zero_ne_zfNat_one
  refine ⟨columnCode e A ∅ ∪ columnCode e B {∅}, ?_, ?_⟩
  · ext i n
    change Matrix _ _ _ _ ↔ _
    simp [matrix_union, columnCode_iff, h.symm]
  ext i n
  change Matrix _ _ _ _ ↔ _
  simp [matrix_union, columnCode_iff, h]


theorem entries_subset {i : α} {E : Set ℕ} {c : ZFSet.{0}} :
    (∀ n ∈ ZFSet.omega, Matrix X (e.enc i) c n → n ∈ reals.enc E) ↔ entries e X c i ⊆ E := by
  constructor
  · exact fun h n hn ↦ naturals.mem_image.mp (h _ (zfNat_mem_omega n) hn)
  intro h z hz hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
  exact naturals.mem_image.mpr (h (show n ∈ entries e X c i from hx))

/-- Reformulate the cofinal trace condition in terms of sets of integers. -/
theorem captures_iff [LinearOrder α]
    (ho : ∀ i j, ZFSet.pair (e.enc i) (e.enc j) ∈ O ↔ i ≤ j) :
    CapturesTwo (powersetIn Set.univ ZFSet.omega) I O X L ↔
    ∀ E : Set ℕ, (∀ i, ∃ j ≥ i, entries e X ∅ j ⊆ E ∨ entries e X {∅} j ⊆ E) →
      reals.enc E ∈ L := by
  constructor
  · intro h E he
    apply h _ (reals.mem E)
    intro z hz
    obtain ⟨i, rfl⟩ := e.onto _ hz
    obtain ⟨j, hj, hj'⟩ := he i
    exact ⟨_, e.mem j, (ho i j).mpr hj, hj'.imp (entries_subset e).mpr (entries_subset e).mpr⟩
  intro h z hz he
  obtain ⟨E, rfl⟩ := reals.onto _ hz
  apply h E
  intro i
  obtain ⟨y, hy, hij, hy'⟩ := he _ (e.mem i)
  obtain ⟨j, rfl⟩ := e.onto _ hy
  exact ⟨j, (ho i j).mp hij, hy'.imp (entries_subset e).mp (entries_subset e).mp⟩

end TopologyByExample.Forcing.CohenSymmetry
