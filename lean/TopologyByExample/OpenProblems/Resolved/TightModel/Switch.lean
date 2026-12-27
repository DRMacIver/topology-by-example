/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Patterns
public import TopologyByExample.OpenProblems.Resolved.TightModel.Preserve

/-!
# Changing back from a translated cone

For a fixed source and target of equal length the two prefix changes
are inverse. All readings that extend a label longer than the target
prefixes agree. This permits the stationary argument to use an ordinary
relation in the ground model.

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

/-- The translated node contains its new prefix. -/
theorem prefix_sub (v d : ZFSet.{u}) : v ⊆ replacePrefix v d :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

/-- A shorter initial segment has shorter domain. -/
theorem dom_sub {x y : ZFSet.{u}} (h : x ⊆ y) : dom x ⊆ dom y := by
  intro i hi
  obtain ⟨b, hb⟩ := mem_dom.mp hi
  exact mem_dom.mpr ⟨b, h hb⟩

/-- Changing a prefix back to the original one recovers the node. -/
theorem switch (hv : v ∈ B.T) (hc : x ∈ B.T) (hd : d ∈ B.T)
    (he : dom v = dom x) (hx : x ⊆ d) :
    d = replacePrefix x (replacePrefix v d) := by
  have hle : dom v ⊆ dom d := he.symm ▸ dom_sub hx
  apply B.recover hd (B.shifted hv hd hle) hc (B.shift_dom hv hd hle).symm hx
  intro i b hi hn
  rw [← he]
  exact of_not_not fun h ↦ hn ((B.shift_bits hd).mpr (.inr ⟨hi, h⟩))

/-- A node comparable with the label, and at least as long, extends it. -/
theorem contains (hs : s ∈ B.T) (h : dom s ⊆ dom t)
    (hm : Match s t) : s ⊆ t := by
  rcases hm with hm | hm
  · exact hm
  exact TreePoset.subset_of_dom (TreePoset.tree_isFunction B.souslin hs)
    (fun _ h ↦ h) hm h

/-- Two simultaneous readings which both pass through the same label
coincide if the label includes all modified coordinates. -/
theorem coincide (hd : d ∈ B.T) (hs : s ∈ B.T) (hv : v ∈ B.T) (hw : w ∈ B.T)
    (hvs : dom v ⊆ dom s) (hws : dom w ⊆ dom s) (hle : dom s ⊆ dom d)
    (hsv : s ⊆ replacePrefix v d) (hsw : Match s (replacePrefix w d)) :
    replacePrefix w d = replacePrefix v d := by
  have hvd : dom v ⊆ dom d := fun _ h ↦ hle (hvs h)
  have hwd : dom w ⊆ dom d := fun _ h ↦ hle (hws h)
  have hw' := B.shifted hw hd hwd
  have hv' := B.shifted hv hd hvd
  have hs' := B.contains hs (by rw [B.shift_dom hw hd hwd]; exact hle) hsw
  have hsub : replacePrefix w d ⊆ replacePrefix v d := by
    intro p hp
    obtain ⟨i, -, b, -, rfl⟩ := (bin_of_mem B.souslin hw').cases hp
    by_cases hi : i ∈ dom s
    · exact hsv ((bin_of_mem B.souslin hs).mem_of_subset (bin_of_mem B.souslin hw') hs' hi hp)
    have hb := ((B.shift_bits hd).mp hp).resolve_left fun h ↦
      hi (hws (mem_dom.mpr ⟨b, h⟩))
    exact (B.shift_bits hd).mpr (.inr ⟨hb.1, fun h ↦ hi (hvs h)⟩)
  exact TreePoset.eq_of_dom (TreePoset.tree_isFunction B.souslin hv') hsub (fun _ h ↦ h)
    ((B.shift_dom hw hd hwd).trans (B.shift_dom hv hd hvd).symm)

/-- A rejected long label is rejected on every reading through it. -/
theorem reject_at (hu : u ∈ b3FinSubsetsIn V B.T) (hv : v ∈ u) (hd : d ∈ B.T)
    (hs : s ∈ B.T) (h : Fits u s) (hle : dom s ⊆ dom d) (hsv : s ⊆ replacePrefix v d)
    (hx : ZFSet.pair s i ∈ B.mask (B.targets u d) e) :
    i ∈ e ∨ ZFSet.pair (replacePrefix v d) i ∉ B.A := by
  have hus := ((mem_finSubsetsIn_iff B.tree).mp hu).1
  have hud : Fits u d := fun y hy _ h' ↦ hle (h y hy h')
  obtain ⟨-, y, hy, hm, hn⟩ := B.mem_mask.mp hx
  obtain ⟨w, hw, rfl⟩ := (B.mem_targets hus hd hud).mp hy
  rwa [← B.coincide hd hs (hus hv) (hus hw) (h _ hv) (h _ hw) hle hsv hm]

end BranchLadder

end TopologyByExample.Forcing.TreePromises
