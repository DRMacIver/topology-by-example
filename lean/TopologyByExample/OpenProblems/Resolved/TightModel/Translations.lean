/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BranchLadder
public import TopologyByExample.OpenProblems.Resolved.TightModel.Level
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Splice

/-!
# Finite patterns of translated nodes

Labels in a pattern act by replacing a prefix of the reading node.
Merging gives the new node. The input and output nodes have the same
height. The graphs used for the rows are first order.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

/-- A pattern fits at a node if its prefixes have already been read. -/
def Fits (u d : ZFSet.{u}) : Prop := ∀ v ∈ u, dom v ⊆ dom d

/-- The prefix replacement relation, tested on nodes of T. -/
def Change (v d t : ZFSet.{u}) : Prop :=
  ∀ i ∈ aleph1In V, ∀ b ∈ zfNat 2, ZFSet.pair i b ∈ t ↔
    ZFSet.pair i b ∈ v ∨ (ZFSet.pair i b ∈ d ∧ i ∉ dom v)

/-- The replacement acts on the original tree. -/
theorem shifted (hv : v ∈ B.T) (hd : d ∈ B.T) (hle : dom v ⊆ dom d) :
    replacePrefix v d ∈ B.T := Merging.replacePrefix_mem B.merging B.souslin hv hd hle

/-- The height is unchanged. -/
theorem shift_dom (hv : v ∈ B.T) (hd : d ∈ B.T) (hle : dom v ⊆ dom d) :
    dom (replacePrefix v d) = dom d :=
  (splice_bin (bin_of_mem B.souslin hv) (bin_of_mem B.souslin hd) hle).dom_eq

/-- Coordinate calculation for the translated reading. -/
theorem shift_bits (hd : d ∈ B.T) :
    ZFSet.pair i b ∈ replacePrefix v d ↔ ZFSet.pair i b ∈ v ∨
      (ZFSet.pair i b ∈ d ∧ i ∉ dom v) := mem_splice (bin_of_mem B.souslin hd)

/-- The prefix substitution preserves extension. -/
theorem shift_mono (hd : d ∈ B.T) (hr : r ∈ B.T) (h : d ⊆ r)
    (hv : v ∈ B.T) (hle : dom v ⊆ dom d) : replacePrefix v d ⊆ replacePrefix v r := by
  intro x hx
  obtain ⟨i, -, b, -, rfl⟩ := (bin_of_mem B.souslin (B.shifted hv hd hle)).cases hx
  rw [B.shift_bits hd] at hx
  exact (B.shift_bits hr).mpr (hx.imp_right fun p ↦ ⟨h p.1, p.2⟩)

/-- The graph agrees with the actual replacement on nodes. -/
theorem change_iff (hv : v ∈ B.T) (hd : d ∈ B.T) (ht : t ∈ B.T)
    (hle : dom v ⊆ dom d) : Change (V := V) v d t ↔ t = replacePrefix v d := by
  refine ⟨fun he ↦ ?_, ?_⟩
  · have hw := B.shifted hv hd hle
    ext x
    constructor
    · intro hx
      obtain ⟨i, hi, b, hb, rfl⟩ := (bin_of_mem B.souslin ht).cases hx
      exact (B.shift_bits hd).mpr
        ((he i (isOrdinal_aleph1In.isTransitive.mem_trans hi (B.souslin.isOrdinal_dom ht))
          b hb).mp hx)
    intro hx
    obtain ⟨i, hi, b, hb, rfl⟩ := (bin_of_mem B.souslin hw).cases hx
    exact (he i (isOrdinal_aleph1In.isTransitive.mem_trans hi (B.souslin.isOrdinal_dom hw))
      b hb).mpr ((B.shift_bits hd).mp hx)
  rintro rfl i - b -
  exact B.shift_bits hd

/-- Nodes read using a finite pattern. -/
def targets (u d : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ ∃ v ∈ u, Change (V := V) v d t) B.T

/-- Reading a pattern is internal. -/
theorem targets_mem (hu : u ∈ V) (hd : d ∈ V) : B.targets u d ∈ V := by
  have h₂ : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega _)
  have ho : aleph1In V ∈ V := aleph1In_mem
  unfold targets Change
  exact sep_mem_of_definable (by zfdef) B.tree

/-- The target set is the image under prefix substitution. -/
theorem mem_targets (hu : u ⊆ B.T) (hd : d ∈ B.T) (hle : Fits u d) :
    t ∈ B.targets u d ↔ ∃ v ∈ u, t = replacePrefix v d := by
  constructor
  · intro ht
    obtain ⟨ht, v, hv, h⟩ := ZFSet.mem_sep.mp ht
    exact ⟨v, hv, (B.change_iff (hu hv) hd ht (hle _ hv)).mp h⟩
  rintro ⟨v, hv, rfl⟩
  have ht := B.shifted (hu hv) hd (hle _ hv)
  exact ZFSet.mem_sep.mpr ⟨ht, v, hv, (B.change_iff (hu hv) hd ht (hle _ hv)).mpr rfl⟩

/-- A finite pattern yields only finitely many targets. -/
theorem finite_targets (hu : u ∈ b3FinSubsetsIn V B.T) (hd : d ∈ B.T) (hle : Fits u d) :
    B.targets u d ∈ b3FinSubsetsIn V (level B.T (dom d)) := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff B.tree).mp hu
  apply (mem_finSubsetsIn_iff (level_mem B.tree (B.souslin.isOrdinal_dom hd))).mpr
  constructor
  · intro t ht
    obtain ⟨v, hv, rfl⟩ := (B.mem_targets hs hd hle).mp ht
    exact ZFSet.mem_sep.mpr ⟨B.shifted (hs hv) hd (hle _ hv),
      B.shift_dom (hs hv) hd (hle _ hv)⟩
  exact (hf.image (fun v ↦ replacePrefix v d)).subset fun t ht ↦ by
    obtain ⟨v, hv, rfl⟩ := (B.mem_targets hs hd hle).mp ht
    exact ⟨v, hv, rfl⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
