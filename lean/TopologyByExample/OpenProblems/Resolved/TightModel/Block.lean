/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Switch

/-!
# Failures of insertion along a translated branch

A stationary set of possible ordinals must have infinitely many
witnesses below one node and in its bound. We formulate this test
entirely in the ground model. The failures for one promise are
described by an internal relation on the tree and the ordinals.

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

variable {c : ZFSet.{u}}

/-- Any stationary projection of possible entries is hit infinitely often
by a bound above their witnesses. -/
def Thick : Prop :=
  ∀ R ∈ V, R ⊆ ZFSet.prod B.T (aleph1In V) →
    (∀ y i, ZFSet.pair y i ∈ R → ∃ s ∈ B.T, s ⊆ y ∧ ZFSet.pair s i ∈ B.X) →
    IsStationaryIn V (ran R) → ∃ t ∈ B.T,
      Set.Infinite {i | i ∈ aleph1In V ∧ ZFSet.pair t i ∈ B.A ∧
        ∃ y ∈ B.T, y ⊆ t ∧ ZFSet.pair y i ∈ R}

/-- Prefix changes coded for bounded elementarity. -/
def changes := ZFSet.sep (fun x ↦ ∃ v ∈ B.T, ∃ d ∈ B.T, ∃ y ∈ B.T,
  x = ZFSet.pair v (ZFSet.pair d y) ∧ Change (V := V) v d y)
    (ZFSet.prod B.T (ZFSet.prod B.T B.T))

/-- The change table belongs to the ground model. -/
theorem changes_mem : B.changes ∈ V := by
  have ht := B.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  have h₂ : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega _)
  have hc : Definable3 V (Change (V := V)) := by unfold Change; zfdef
  exact sep_mem_of_definable (by zfdef [hc]) (prod_mem ht (prod_mem ht ht))

/-- Reading the change table. -/
theorem mem_changes (hv : v ∈ B.T) (hd : d ∈ B.T) (hy : y ∈ B.T) (hle : dom v ⊆ dom d) :
    ZFSet.pair v (ZFSet.pair d y) ∈ B.changes ↔ y = replacePrefix v d := by
  rw [← B.change_iff hv hd hy hle]
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hv, ZFSet.pair_mem_prod.mpr ⟨hd, hy⟩⟩, v, hv, d, hd, y, hy, rfl, h⟩⟩
  obtain ⟨-, _, -, _, -, _, -, he, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, heq⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact h

/-- Pairs of a pattern and a label long enough to distinguish its translations. -/
def lengths := ZFSet.sep (fun x ↦ ∃ u ∈ b3FinSubsetsIn V B.T, ∃ s ∈ B.T, x = ZFSet.pair u s ∧
  ∀ v ∈ u, ∀ j ∈ aleph1In V, j ∈ dom v → j ∈ dom s)
    (ZFSet.prod (b3FinSubsetsIn V B.T) B.T)

/-- The length comparison table belongs to the ground model. -/
theorem lengths_mem : B.lengths ∈ V := by
  have ht := B.tree
  have hu := b3FinSubsetsIn_mem ht
  have ho : aleph1In V ∈ V := aleph1In_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hu ht)

/-- Reading the length comparison table. -/
theorem mem_lengths (hu : u ∈ b3FinSubsetsIn V B.T) (hs : s ∈ B.T) :
    ZFSet.pair u s ∈ B.lengths ↔ Fits u s := by
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hs⟩, u, hu, s, hs, rfl, fun v hv _ _ ↦ @h v hv _⟩⟩
  obtain ⟨-, _, -, _, -, he, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  intro v hv j hj
  exact h v hv j (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (B.souslin.isOrdinal_dom (((mem_finSubsetsIn_iff B.tree).mp hu).1 hv))) hj

/-- The node y is obtained by prefix change from a cone on which
every surviving row rejects a single long label for i. -/
def Block (p b u f a v c y i : ZFSet.{u}) : Prop :=
  ∃ d ∈ B.T, (∀ x ∈ c, x ∈ d) ∧ (∀ x ∈ b, x ∈ d) ∧
    ZFSet.pair v (ZFSet.pair d y) ∈ B.changes ∧
    ∃ s ∈ B.T, ZFSet.pair s i ∈ B.X ∧ (∀ x ∈ s, x ∈ y) ∧ ZFSet.pair u s ∈ B.lengths ∧
      ∀ r ∈ B.T, (∀ x ∈ d, x ∈ r) → ∀ z ∈ B.table.toScheme.sets,
        ZFSet.pair r z ∈ f → Avoid a p z → ZFSet.pair s i ∈ z

/-- The internal relation of rejected labels. -/
def bans (p b u f a v c : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ y ∈ B.T, ∃ i ∈ aleph1In V, x = ZFSet.pair y i ∧ B.Block p b u f a v c y i)
    (ZFSet.prod B.T (aleph1In V))

/-- The relation is in the model. -/
theorem bans_mem (hp : p ∈ V) (hb : b ∈ V) (hu : u ∈ V) (hf : f ∈ V)
    (ha : a ∈ V) (hv : v ∈ V) (hc : c ∈ V) : B.bans p b u f a v c ∈ V := by
  have ht := B.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hx := B.points
  have hg := B.changes_mem
  have hl := B.lengths_mem
  have hs := B.table.toScheme.sets_mem
  have hd : Definable2 V (B.Block p b u f a v c) := by unfold Block Avoid; zfdef
  exact sep_mem_of_definable (by zfdef [hd]) (prod_mem ht ho)

/-- Recover witnesses directly from the relation. -/
theorem mem_bans : ZFSet.pair y i ∈ B.bans p b u f a v c ↔
    y ∈ B.T ∧ i ∈ aleph1In V ∧ B.Block p b u f a v c y i := by
  refine ⟨fun h ↦ ?_, fun ⟨hy, hi, h⟩ ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hi⟩, _, hy, _, hi, rfl, h⟩⟩
  obtain ⟨-, _, hy, _, hi, he, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hy, hi, h⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
