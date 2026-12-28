/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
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

theorem digit_injective : Function.Injective digit.{u} := by
  have hn : zfNat.{u} 0 ≠ zfNat 1 := fun h => Nat.zero_ne_one (zfNat_injective h)
  rintro (_ | _) (_ | _) h
  · rfl
  · exact (hn h).elim
  · exact (hn h.symm).elim
  · rfl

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

theorem node_func (v : Fin n → Bool) : IsFunc (zfNat n) (zfNat 2) (node.{u} v) := by
  constructor
  · intro z hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    exact pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, digit_mem _⟩
  intro z hz
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz)
  have hi := zfNat_mem_iff.mp hz
  refine ⟨_, node_entry v ⟨i, hi⟩, fun y hy => ?_⟩
  obtain ⟨j, he⟩ := mem_range.mp hy
  obtain ⟨ha, hb⟩ := pair_inj.mp he
  have hh : j = ⟨i, hi⟩ := Fin.ext (zfNat_injective ha)
  exact hh ▸ hb.symm

theorem node_binary (v : Fin n → Bool) : node.{u} v ∈ rndBinSeqs :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, node_func _⟩

theorem node_injective (n : ℕ) : Function.Injective (node.{u} (n := n)) := by
  intro v w he
  funext i
  have h := node_entry.{u} v i
  rw [he] at h
  exact digit_injective (((node_func w).2 _ (zfNat_mem_iff.mpr i.isLt)).unique h (node_entry _ _))

theorem node_onto {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) :
    ∃ n, ∃ v : Fin n → Bool, node v = s := by
  obtain ⟨a, ha, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha
  have he (i : Fin n) : ∃ b : Bool, pair (zfNat i.val) (digit b) ∈ s := by
    obtain ⟨z, hz, _⟩ := hf.2 _ (zfNat_mem_iff.mpr i.isLt)
    rcases mem_zfNat_two.mp (pair_mem_prod.mp (hf.1 hz)).2 with rfl | rfl
    · exact ⟨false, hz⟩
    · exact ⟨true, hz⟩
  choose v hv using he
  refine ⟨n, v, ZFSet.ext fun z => ⟨?_, ?_⟩⟩
  · intro hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    exact hv i
  · intro hz
    obtain ⟨a, ha, b, _, rfl⟩ := mem_prod.mp (hf.1 hz)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha)
    have hi := zfNat_mem_iff.mp ha
    rw [(hf.2 _ ha).unique hz (hv ⟨i, hi⟩)]
    exact node_entry _ _

theorem level_iff (T : ZFSet.{u}) (v : Fin n → Bool) : v ∈ cantorLevelSet T n ↔ node v ∈ T := by
  classical
  rw [cantorLevelSet, Finset.mem_filter, and_iff_right (Finset.mem_univ _)]
  suffices ZFSet.sep (fun p => ∃ i : Fin n, p = pair (zfNat i.val) (digit (v i)))
      (prod (zfNat n) (zfNat 2)) = node.{u} v from iff_of_eq (congrArg (· ∈ T) this)
  ext z
  rw [mem_sep]
  exact ⟨fun ⟨_, i, he⟩ => mem_range.mpr ⟨i, he.symm⟩,
    fun hz => ⟨(node_func v).1 hz, (mem_range.mp hz).imp fun _ he => he.symm⟩⟩

end TopologyByExample.Forcing.Reflection.NullTrees
