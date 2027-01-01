/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Branch
public import Mathlib.Topology.Semicontinuity.Basic
import all TopologyByExample.Spaces.PsiBranches

/-!
# Encoding lower semicontinuous functions by disjoint rows

Write a relatively open set of branches as a union of shortest
cylinders. Refine each cylinder to a length encoding its row and
at least the requested depth. Each path in the open set is hit, and
every path is hit only finitely often. Applying this to positive
level sets encodes arbitrarily large coordinate values as long
prefixes in disjoint rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal

variable {T : Set Bits}

private theorem shorter {x y : Bits} {n m : ℕ}
    (h : prefixCode x n = prefixCode y n) (hm : m ≤ n) :
    prefixCode x m = prefixCode y m :=
  branches.code_eq (PiNat.mem_cylinder_iff.mpr fun _ hi ↦ prefixCode_agree h (hi.trans_le hm))

private theorem pack {U : Set T} (ho : IsOpen U) (j m : ℕ) :
    ∃ A : Set ℕ, (∀ p ∈ A, (Nat.unpair (FullTree.repr p).2).1 = j) ∧
      (∀ x : T, (A ∩ (branches T).trace x).Finite) ∧
      (∀ x : T, (A ∩ (branches T).trace x).Nonempty → x ∈ U) ∧
      ∀ x ∈ U, ∃ k ≥ m, prefixCode x.val k ∈ A := by
  classical
  let P (x : T) (t : ℕ) := ∀ y : T, prefixCode y.val t = prefixCode x.val t → y ∈ U
  have hs (x : U) : ∃ t, P x.val t ∧ ∀ k, P x.val k → t ≤ k := by
    have he : ∃ t, P x.val t := (branches.eventually_codes ho x.property).exists
    exact ⟨Nat.find he, Nat.find_spec he, fun _ h ↦ Nat.find_min' he h⟩
  choose t ht hmin using hs
  let L (k : ℕ) := Nat.pair j (Nat.pair m k)
  have hL (k) : k ≤ L k := (Nat.right_le_pair _ _).trans (Nat.right_le_pair _ _)
  let p (x : U) := prefixCode x.val.val (L (t x))
  have hu (x : T) (y : U) (h : p y ∈ (branches T).trace x) :
      x ∈ U ∧ ∀ k, P x k → t y ≤ k := by
    obtain ⟨n, hn⟩ := h
    obtain rfl : n = L (t y) := prefixCode_length hn
    refine ⟨ht y x (shorter hn (hL _)), fun k hk ↦ ?_⟩
    by_contra! hlt
    exact hlt.not_ge (hmin y k fun z hz ↦ hk z
      (hz.trans (shorter hn.symm (hlt.le.trans (hL _)))))
  refine ⟨range p, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    simp only [p, FullTree.repr_length, L, Nat.unpair_pair]
  · intro x
    by_cases hx : x ∈ U
    · let a : U := ⟨x, hx⟩
      refine ((finite_Iic (t a)).image (prefixCode x.val ∘ L)).subset ?_
      rintro _ ⟨⟨y, rfl⟩, hy⟩
      refine ⟨t y, (hu x y hy).2 _ (ht a), ?_⟩
      obtain ⟨n, hn⟩ := hy
      obtain rfl : n = L (t y) := prefixCode_length hn
      exact hn
    refine finite_empty.subset ?_
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    exact (hx (hu x y hy).1).elim
  · rintro x ⟨_, ⟨y, rfl⟩, hy⟩
    exact (hu x y hy).1
  intro x hx
  let a : U := ⟨x, hx⟩
  exact ⟨L (t a), (Nat.left_le_pair _ _).trans (Nat.right_le_pair _ _), mem_range_self a⟩

/-- Encode the first j + 1 coordinate values at level j of a matrix
whose rows are pairwise disjoint and meet each labelled branch finitely.
The rows may be finite. -/
theorem encode {g : T → ℕ → ℕ} (hg : ∀ i, LowerSemicontinuous fun x ↦ g x i) :
    ∃ S : ℕ → Set ℕ, Pairwise (Disjoint on S) ∧
      (∀ j, Avoids (range (branches T).trace) (S j)) ∧
      ∀ i j, i ≤ j → ∀ x : T, ∀ m < g x i, ∃ k ≥ m, prefixCode x.val k ∈ S j := by
  choose A ha hf hu hh using fun j i m ↦ pack ((hg i).isOpen_preimage m) j m
  let S (j) := ⋃ i ∈ Iic j, ⋃ m, A j i m
  have hn (j) (p : ℕ) (h : p ∈ S j) : (Nat.unpair (FullTree.repr p).2).1 = j := by
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
    obtain ⟨m, hm⟩ := mem_iUnion.mp hi
    exact ha j i m p hm
  refine ⟨S, fun j k h ↦ disjoint_left.mpr fun p hp h' ↦
    h ((hn j p hp).symm.trans (hn k p h')), ?_, ?_⟩
  · rintro j _ ⟨x, rfl⟩
    refine ((finite_Iic j).biUnion fun i _ ↦ (finite_Iio (g x i)).biUnion
      fun m _ ↦ hf j i m x).subset ?_
    intro p hp
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hp.1
    obtain ⟨m, hm⟩ := mem_iUnion.mp hi'
    exact mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr
      ⟨m, hu j i m x ⟨p, hm, hp.2⟩, hm, hp.2⟩⟩
  intro i j hij x m hm
  obtain ⟨k, hk, hp⟩ := hh j i m x hm
  exact ⟨k, hk, mem_iUnion₂.mpr ⟨i, hij, mem_iUnion.mpr ⟨m, hp⟩⟩⟩

end TopologyByExample.Alpha.Branch
