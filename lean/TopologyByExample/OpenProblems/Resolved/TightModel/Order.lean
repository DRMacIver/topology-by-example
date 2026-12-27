/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Finite
public import TopologyByExample.OpenProblems.Resolved.TightModel.Restrictions
public import TopologyByExample.OpenProblems.Resolved.TightModel.Rows
public import TopologyByExample.OpenProblems.Resolved.TightModel.RuleTable
import TopologyByExample.Forcing.NoNewReals.Chain

/-!
# The forcing for one family of branch bounds

The order carries the parameters needed for the two-model argument.
At a countable level the finite simultaneous restrictions form a
countable directed set.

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

/-- Data recovered from the tag of any ticket. -/
def tag := ZFSet.pair B.T (ZFSet.pair (powersetIn V B.X) (ZFSet.pair B.rules B.A))

/-- A branch ladder determines an internal table of tests. -/
def table : Table V where
  T := B.T
  tree := B.tree
  X := B.X
  U := b3FinSubsetsIn V B.T
  rules := B.rules
  tag := B.tag
  points := B.points
  supports := b3FinSubsetsIn_mem B.tree
  tests := B.rules_mem
  data := pair_mem B.tree (pair_mem (powersetIn_mem B.points) (pair_mem B.rules_mem B.graph))
  small := fun _ p ↦ B.Small p
  formula := by zfdef [B.small_def]
  mono := fun _ _ _ _ _ hs _ _ h ↦ B.small_mono h hs

/-- The forcing with countably many labels and promises, for use before the tree. -/
abbrev poset := B.table.forcing.poset

/-- The restrictions used during fusion at height δ. -/
def masks (δ : ZFSet.{u}) :=
  ZFSet.sep (fun z ↦ ∃ w ∈ b3FinSubsetsIn V (level B.T δ),
    ∃ e ∈ b3FinSubsetsIn V δ, B.IsMask w e z) (powersetIn V B.X)

/-- The family of restrictions is internal. -/
theorem masks_mem (hδ : δ ∈ aleph1In V) : B.masks δ ∈ V := by
  have h₁ := b3FinSubsetsIn_mem (level_mem B.tree hδ)
  have h₂ := b3FinSubsetsIn_mem (trans aleph1In_mem hδ)
  exact sep_mem_of_definable (by zfdef [B.mask_def]) (powersetIn_mem B.points)

/-- Every restriction has a finite representation. -/
theorem of_masks (hz : z ∈ B.masks δ) :
    ∃ w ∈ b3FinSubsetsIn V (level B.T δ), ∃ e ∈ b3FinSubsetsIn V δ, z = B.mask w e := by
  obtain ⟨hs, w, hw, e, he, hm⟩ := ZFSet.mem_sep.mp hz
  exact ⟨w, hw, e, he, (B.mask_iff ((mem_powersetIn B.points).mp hs).2).mp hm⟩

/-- Every finite restriction is available. -/
theorem mask_in (hδ : δ ∈ aleph1In V) (hw : w ∈ b3FinSubsetsIn V (level B.T δ))
    (he : e ∈ b3FinSubsetsIn V δ) : B.mask w e ∈ B.masks δ := by
  have hm := B.mask_mem (trans (b3FinSubsetsIn_mem (level_mem B.tree hδ)) hw)
    (trans (b3FinSubsetsIn_mem (trans aleph1In_mem hδ)) he)
  exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn B.points).mpr ⟨hm, B.mask_sub⟩,
    _, hw, _, he, (B.mask_iff B.mask_sub).mpr rfl⟩

/-- Only countably many restrictions occur at one height. -/
theorem masks_count (hδ : δ ∈ aleph1In V) : IsCountableIn V (B.masks δ) := by
  let W := b3FinSubsetsIn V (level B.T δ)
  let F := b3FinSubsetsIn V δ
  have hw : W ∈ V := b3FinSubsetsIn_mem (level_mem B.tree hδ)
  have hf : F ∈ V := b3FinSubsetsIn_mem (trans aleph1In_mem hδ)
  have hc : IsCountableIn V W := isCountableIn_nsvFinSubsetsIn (level_mem B.tree hδ)
    (level_count B.tree B.souslin hδ)
  have hd : IsCountableIn V F := isCountableIn_nsvFinSubsetsIn (trans aleph1In_mem hδ)
    (isCountableIn_of_mem_aleph1In hδ)
  let P (x z : ZFSet.{u}) := ∃ w ∈ W, ∃ e ∈ F, x = ZFSet.pair w e ∧
    z ∈ powersetIn V B.X ∧ B.IsMask w e z
  have hx := powersetIn_mem B.points
  have hP : Definable2 V P := by unfold P; zfdef [B.mask_def]
  have hu (x) (h : x ∈ ZFSet.prod W F) : ∃! z, z ∈ V ∧ P x z := by
    obtain ⟨w, h₁, e, h₂, rfl⟩ := ZFSet.mem_prod.mp h
    have hm := B.mask_mem (trans hw h₁) (trans hf h₂)
    refine ⟨_, ⟨hm, _, h₁, _, h₂, rfl, (mem_powersetIn B.points).mpr ⟨hm, B.mask_sub⟩,
      (B.mask_iff B.mask_sub).mpr rfl⟩, ?_⟩
    rintro z ⟨-, u, -, f, -, he, hz, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (B.mask_iff ((mem_powersetIn B.points).mp hz).2).mp h
  obtain ⟨I, hi, hcount, hm⟩ := NoNewReals.exists_countable_image hP (prod_mem hw hf)
    (isCountableIn_prod hw hf hc hd) hu
  refine isCountableIn_of_subset (B.masks_mem hδ) hi ?_ hcount
  intro z hz
  obtain ⟨hs, w, h₁, e, h₂, h⟩ := ZFSet.mem_sep.mp hz
  exact (hm _).mpr ⟨trans hx hs, _, ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩,
    w, h₁, e, h₂, rfl, hs, h⟩

/-- The empty restriction is admissible. -/
theorem empty_fin {A : ZFSet.{u}} (hA : A ∈ V) : ∅ ∈ b3FinSubsetsIn V A :=
  (mem_finSubsetsIn_iff hA).mpr ⟨ZFSet.empty_subset _,
    Set.finite_empty.subset fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩

/-- Larger sets of targets and omissions only add forbidden points. -/
theorem mask_mono (hu : u ⊆ w) (he : e ⊆ f) : B.mask u e ⊆ B.mask w f := by
  intro x hx
  obtain ⟨hx, s, hs, i, hi, rfl, t, ht, h, h'⟩ := ZFSet.mem_sep.mp hx
  exact B.mem_mask.mpr ⟨hx, t, hu ht, h, h'.imp_left fun h ↦ he h⟩

/-- The directed family used for a pair of isomorphic models. -/
theorem limits {θ K L h : ZFSet.{u}} (H : IsoPair V θ K L h) (hp : B.poset.P ∈ K)
    (he : apply h B.poset.P = B.poset.P) :
    Limits B.table.forcing θ K L h (B.masks (Model.height V K)) := by
  have hδ := H.model₁.height_mem
  have h₁ := level_mem B.tree hδ
  have h₂ := trans aleph1In_mem hδ
  refine ⟨H, hp, he, B.masks_mem hδ, ⟨_, B.mask_in hδ (empty_fin h₁) (empty_fin h₂)⟩, ?_⟩
  intro z hz y hy
  obtain ⟨u, hu, e, he, rfl⟩ := B.of_masks hz
  obtain ⟨v, hv, f, hf, rfl⟩ := B.of_masks hy
  exact ⟨_, B.mask_in hδ (fin_union h₁ hu hv) (fin_union h₂ he hf),
    B.mask_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
      (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
    B.mask_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
      (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
