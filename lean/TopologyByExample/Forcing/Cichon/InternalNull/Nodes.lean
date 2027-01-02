/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Cichon.Reflection.Charts

/-!
# Binary nodes and the internal level counts

A word in a finite product of copies of Bool is represented by its
finite graph. These graphs enumerate precisely the nodes used to count
the levels of the internal trees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
Codex (OpenAI's AI model) adapted the proofs to the shared coding of words
under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open ZFSet

/-- The von Neumann natural corresponding to a bit. -/
def digit (b : Bool) : ZFSet.{u} := if b then zfNat 1 else ∅

theorem digit_mem (b : Bool) : digit.{u} b ∈ zfNat 2 := by
  cases b
  · exact zfNat_mem_iff.mpr (by decide : 0 < 2)
  · exact zfNat_mem_iff.mpr (by decide : 1 < 2)

theorem digit_injective : Function.Injective digit.{u} :=
  fun _ _ h ↦ rnd_bool_eq_of_zf h

variable {n : ℕ}

/-- The graph representing a finite binary word. -/
def node (v : Fin n → Bool) : ZFSet.{u} :=
  range fun i => pair (zfNat i.val) (digit (v i))

theorem node_fixed (v : Fin n → Bool) : Fixed (node.{u} v) := by
  refine Fixed.range fun i => (Fixed.nat _).pair ?_
  cases v i
  · exact Fixed.nat 0
  · exact Fixed.nat 1

theorem node_entry (v : Fin n → Bool) (i : Fin n) :
    pair (zfNat i.val) (digit (v i)) ∈ node.{u} v :=
  mem_range.mpr ⟨i, rfl⟩

/-- The graph used for reflection is the usual coding of finite binary words. -/
theorem node_eq_rndOfFinBool (v : Fin n → Bool) : node.{u} v = rndOfFinBool v := by
  ext z
  rw [node, mem_range, rndOfFinBool, mem_zfFinSeq_iff]
  exact exists_congr fun _ ↦ eq_comm

theorem node_func (v : Fin n → Bool) : IsFunc (zfNat n) (zfNat 2) (node.{u} v) := by
  rw [node_eq_rndOfFinBool]
  exact rndOfFinBool_isFunc v

theorem node_binary (v : Fin n → Bool) : node.{u} v ∈ rndBinSeqs := by
  rw [node_eq_rndOfFinBool]
  exact rndOfFinBool_mem_binSeqs v

theorem node_injective (n : ℕ) : Function.Injective (node.{u} (n := n)) := by
  intro v w h
  rw [node_eq_rndOfFinBool, node_eq_rndOfFinBool] at h
  exact rndOfFinBool_injective h

theorem node_onto {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) :
    ∃ n, ∃ v : Fin n → Bool, node v = s := by
  obtain ⟨a, ha, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool hf
  exact ⟨n, v, node_eq_rndOfFinBool v⟩

theorem level_iff (T : ZFSet.{u}) (v : Fin n → Bool) : v ∈ cantorLevelSet T n ↔ node v ∈ T := by
  rw [node_eq_rndOfFinBool]
  exact mem_rndLevelSet

end TopologyByExample.Forcing.Reflection.NullTrees
