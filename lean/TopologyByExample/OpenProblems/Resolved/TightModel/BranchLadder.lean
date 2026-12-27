/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Finite
public import TopologyByExample.OpenProblems.Resolved.TightModel.Local
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Merging
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Splice

/-!
# Increasing bounds along branches

A positive entry pairs a tree label with an ordinal. Smallness of a
countable collection of entries is expressed by dense coverage of its
traces modulo finite exceptions. The table of bounds will come from a
name for a P-ideal as in the stationary-domain argument of Dow and Tall.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

/-- The data needed from a name for a P-ideal on a stationary domain. -/
structure BranchLadder (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The fixed tree. -/
  T : ZFSet.{u}
  /-- The possible positive entries. -/
  X : ZFSet.{u}
  /-- Membership table for the bounds indexed by the tree. -/
  A : ZFSet.{u}
  /-- The tree is internal. -/
  tree : T ∈ V
  /-- The table of labels is internal. -/
  points : X ∈ V
  /-- The membership table is internal. -/
  graph : A ∈ V
  /-- The reading tree is Souslin. -/
  souslin : IsBinarySouslinTreeIn V T
  /-- Closure under merging nodes, for the prefix substitutions. -/
  merging : Merging T
  /-- A label and its ordinal. -/
  sub : X ⊆ ZFSet.prod T (aleph1In V)
  /-- Each bound has entries strictly below the height of its node. -/
  below : ∀ t ∈ T, ∀ i ∈ aleph1In V, ZFSet.pair t i ∈ A → i ∈ dom t
  /-- The bounds on any branch increase modulo finite sets. -/
  inc : ∀ s ∈ T, ∀ t ∈ T, s ⊆ t →
    Set.Finite {i | i ∈ aleph1In V ∧ ZFSet.pair s i ∈ A ∧ ZFSet.pair t i ∉ A}

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

/-- Comparability by extension of labels. -/
def Match (s t : ZFSet.{u}) : Prop := s ⊆ t ∨ t ⊆ s

/-- Comparability descends to shorter reading nodes. -/
theorem shorten (hs : s ∈ B.T) (ht : t ∈ B.T) (hd : d ∈ B.T)
    (htd : t ⊆ d) (hm : Match s d) : Match s t := by
  rcases hm with h | h
  · rcases (isOrdinal_aleph1In.mem (B.souslin.isOrdinal_dom hs)).mem_trichotomous
      (isOrdinal_aleph1In.mem (B.souslin.isOrdinal_dom ht)) with e | e | e
    · left
      intro x hx
      obtain ⟨i, hi, b, -, rfl⟩ := (bin_of_mem B.souslin hs).cases hx
      exact (bin_of_mem B.souslin ht).mem_of_subset (bin_of_mem B.souslin hd)
        htd ((isOrdinal_aleph1In.mem (B.souslin.isOrdinal_dom ht)).isTransitive _ e hi) (h hx)
    · left
      intro x hx
      obtain ⟨i, hi, b, -, rfl⟩ := (bin_of_mem B.souslin hs).cases hx
      exact (bin_of_mem B.souslin ht).mem_of_subset (bin_of_mem B.souslin hd)
        htd (e ▸ hi) (h hx)
    right
    intro x hx
    obtain ⟨i, hi, b, -, rfl⟩ := (bin_of_mem B.souslin ht).cases hx
    exact (bin_of_mem B.souslin hs).mem_of_subset (bin_of_mem B.souslin hd)
      h ((isOrdinal_aleph1In.mem (B.souslin.isOrdinal_dom hs)).isTransitive _ e hi) (htd hx)
  exact .inr fun _ hx ↦ h (htd hx)

/-- All possible positive entries outside the bound at one comparable
node, or on the finite omission list. -/
def Reject (w e s i : ZFSet.{u}) : Prop :=
  ∃ t ∈ w, Match s t ∧ (i ∈ e ∨ ZFSet.pair t i ∉ B.A)

/-- Simultaneous restriction at the nodes in w, omitting e. -/
def mask (w e : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ s ∈ B.T, ∃ i ∈ aleph1In V, x = ZFSet.pair s i ∧ B.Reject w e s i) B.X

/-- Membership criterion for a pair. -/
theorem mem_mask : ZFSet.pair s i ∈ B.mask w e ↔
    ZFSet.pair s i ∈ B.X ∧ B.Reject w e s i := by
  rw [mask, ZFSet.mem_sep]
  refine and_congr_right fun hx ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨t, -, j, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨hs, hi⟩ := ZFSet.pair_mem_prod.mp (B.sub hx)
  exact ⟨s, hs, i, hi, rfl, h⟩

/-- Only positive entries can be forbidden. -/
theorem mask_sub : B.mask w e ⊆ B.X := ZFSet.sep_subset

/-- The mask is internal for internal parameters. -/
theorem mask_mem (hw : w ∈ V) (he : e ∈ V) : B.mask w e ∈ V := by
  have ht := B.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  have ha := B.graph
  unfold mask Reject Match
  exact sep_mem_of_definable (by zfdef) B.points

/-- At one reading node a finite exceptional set covers the entire
positive trace not covered by the bound. -/
def Covered (p d e : ZFSet.{u}) : Prop :=
  ∀ s ∈ B.T, ∀ i ∈ aleph1In V, ZFSet.pair s i ∈ B.X → ZFSet.pair s i ∈ p →
    Match s d → i ∈ e ∨ ZFSet.pair d i ∈ B.A

/-- Dense coverage is the positive admission test. -/
def Small (p : ZFSet.{u}) : Prop :=
  ∀ s ∈ B.T, ∃ d ∈ B.T, s ⊆ d ∧ ∃ e ∈ b3FinSubsetsIn V (aleph1In V), B.Covered p d e

/-- The smallness test is internal. -/
theorem small_def : Definable1 V B.Small := by
  have ht := B.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hf := b3FinSubsetsIn_mem ho
  have ha := B.graph
  have hx := B.points
  unfold Small Covered Match
  zfdef

/-- Smallness is hereditary on the positive entries. -/
theorem small_mono (h : B.Small p) (hs : ∀ x ∈ q, x ∈ B.X → x ∈ p) : B.Small q := by
  intro s hst
  obtain ⟨d, hd, hsd, e, he, hc⟩ := h s hst
  exact ⟨_, hd, hsd, _, he, fun t ht i hi hx hq ↦ hc t ht i hi hx (hs _ hq hx)⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
