/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Translations

/-!
# The internal table for the stationary-domain forcing

A rule on a pattern reads the finite set of translated nodes and
forbids the union of their respective failures. A common finite
exception set can exclude additional ordinals.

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

/-- The formula for membership in a prescribed mask. -/
def IsMask (w e z : ZFSet.{u}) : Prop :=
  ∀ s ∈ B.T, ∀ i ∈ aleph1In V, ZFSet.pair s i ∈ z ↔
    ZFSet.pair s i ∈ B.X ∧ B.Reject w e s i

/-- Extensionality of the mask test. -/
theorem mask_iff (hz : z ⊆ B.X) : B.IsMask w e z ↔ z = B.mask w e := by
  constructor
  · intro h
    ext x
    by_cases hx : x ∈ B.X
    · obtain ⟨s, hs, i, hi, rfl⟩ := ZFSet.mem_prod.mp (B.sub hx)
      rw [B.mem_mask]
      exact h s hs i hi
    exact iff_of_false (fun h ↦ hx (hz h)) (fun h ↦ hx (B.mask_sub h))
  rintro rfl s - i -
  exact B.mem_mask

/-- The formula is internal. -/
theorem mask_def : Definable3 V B.IsMask := by
  have ha := B.graph
  have hT := B.tree
  have hx := B.points
  have ho : aleph1In V ∈ V := aleph1In_mem
  unfold IsMask Reject Match
  zfdef

/-- The row formula includes the condition that the nodes of the
pattern have all reached their prescribed heights. -/
def Rule (u d z : ZFSet.{u}) : Prop :=
  (∀ v ∈ u, ∀ i ∈ aleph1In V, i ∈ dom v → i ∈ dom d) ∧
    ∃ w ∈ powersetIn V B.T, (∀ t ∈ B.T, t ∈ w ↔ ∃ v ∈ u, Change (V := V) v d t) ∧
      ∃ e ∈ b3FinSubsetsIn V (aleph1In V), B.IsMask w e z

/-- The internal row formula. -/
theorem rule_def : Definable3 V B.Rule := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have h₂ : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega _)
  have hT := B.tree
  have hp := powersetIn_mem hT
  have hf := b3FinSubsetsIn_mem ho
  have hc : Definable3 V (Change (V := V)) := by unfold Change; zfdef
  unfold Rule
  zfdef [hc, B.mask_def]

/-- The row formula gives exactly the simultaneous restrictions. -/
theorem rule_iff (hu : u ∈ b3FinSubsetsIn V B.T) (hd : d ∈ B.T) (hz : z ⊆ B.X) :
    B.Rule u d z ↔ Fits u d ∧ ∃ e ∈ b3FinSubsetsIn V (aleph1In V),
      z = B.mask (B.targets u d) e := by
  have hs := ((mem_finSubsetsIn_iff B.tree).mp hu).1
  constructor
  · rintro ⟨h, w, hw, ht, e, he, hm⟩
    have hw' := ((mem_powersetIn B.tree).mp hw).2
    have heq : w = B.targets u d := by
      ext t
      constructor
      · exact fun h ↦ ZFSet.mem_sep.mpr ⟨hw' h, (ht t (hw' h)).mp h⟩
      intro h
      exact (ht t (ZFSet.mem_sep.mp h).1).mpr (ZFSet.mem_sep.mp h).2
    refine ⟨fun v hv i hi ↦ h v hv i ?_ hi, e, he, heq ▸ (B.mask_iff hz).mp hm⟩
    exact isOrdinal_aleph1In.isTransitive.mem_trans hi (B.souslin.isOrdinal_dom (hs hv))
  rintro ⟨h, e, he, rfl⟩
  have hw := B.targets_mem (trans (b3FinSubsetsIn_mem B.tree) hu) (trans B.tree hd)
  refine ⟨fun v hv _ _ h' ↦ h v hv h', _, (mem_powersetIn B.tree).mpr
    ⟨hw, ZFSet.sep_subset⟩, ?_, e, he, (B.mask_iff hz).mpr rfl⟩
  exact fun _ h ↦ ZFSet.mem_sep.trans (and_iff_right h)

/-- The table of triples (pattern, reading node, restriction). -/
def rules := ZFSet.sep (fun r ↦ ∃ u ∈ b3FinSubsetsIn V B.T, ∃ d ∈ B.T, ∃ z ∈ powersetIn V B.X,
    r = ZFSet.pair u (ZFSet.pair d z) ∧ B.Rule u d z)
  (ZFSet.prod (b3FinSubsetsIn V B.T) (ZFSet.prod B.T (powersetIn V B.X)))

/-- The table belongs to the model. -/
theorem rules_mem : B.rules ∈ V := by
  have hu := b3FinSubsetsIn_mem B.tree
  have ht := B.tree
  have hx := powersetIn_mem B.points
  exact sep_mem_of_definable (by zfdef [B.rule_def]) (prod_mem hu (prod_mem ht hx))

/-- Extract a finite omission set from a table entry. -/
theorem read_rule (hz : z ⊆ B.X) (h : ZFSet.pair u (ZFSet.pair d z) ∈ B.rules) :
    u ∈ b3FinSubsetsIn V B.T ∧ d ∈ B.T ∧ Fits u d ∧
      ∃ e ∈ b3FinSubsetsIn V (aleph1In V), z = B.mask (B.targets u d) e := by
  obtain ⟨-, v, hv, t, ht, y, -, he, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact ⟨hv, ht, (B.rule_iff hv ht hz).mp h⟩

/-- Every finite set of omissions may be used in a row. -/
theorem row (hu : u ∈ b3FinSubsetsIn V B.T) (hd : d ∈ B.T) (h : Fits u d)
    (he : e ∈ b3FinSubsetsIn V (aleph1In V)) :
    B.mask (B.targets u d) e ∈ powersetIn V B.X ∧
      ZFSet.pair u (ZFSet.pair d (B.mask (B.targets u d) e)) ∈ B.rules := by
  have hw := B.targets_mem (trans (b3FinSubsetsIn_mem B.tree) hu) (trans B.tree hd)
  have hm := B.mask_mem hw (trans (b3FinSubsetsIn_mem aleph1In_mem) he)
  have hz := (mem_powersetIn B.points).mpr ⟨hm, B.mask_sub⟩
  exact ⟨hz, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨hu, ZFSet.pair_mem_prod.mpr ⟨hd, hz⟩⟩, u, hu, d, hd, _, hz, rfl,
      (B.rule_iff hu hd B.mask_sub).mpr ⟨h, e, he, rfl⟩⟩⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
