/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Positive

/-!
# Recovering the parameters of the stationary-domain forcing

The second component of a positive entry is an ordinal. The second
component of a ticket is a Kuratowski pair and fails transitivity.
A bounded formula therefore suffices to recover the tag.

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

variable {θ K : ZFSet.{u}}

/-- A ticket can be detected by the failure of transitivity in its second component. -/
def Sign (x : ZFSet.{u}) : Prop :=
  ∃ a ∈ x, ∃ b ∈ a, ∃ c ∈ a, x = ZFSet.pair b c ∧ ∃ d ∈ c, ∃ y ∈ d, y ∉ c

/-- Each ticket has the distinguishing property. -/
theorem sign_ticket : Sign (B.table.ticket b u f a) := by
  let v := ZFSet.pair B.tag (ZFSet.pair (ZFSet.pair (ZFSet.pair b u) f) a)
  have h : B.tag ∉ v := fst_notMem_pair _ _
  exact ⟨_, ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inl rfl),
    v, ZFSet.mem_pair.mpr (.inr rfl), rfl, _, ZFSet.mem_pair.mpr (.inl rfl),
    _, ZFSet.mem_singleton.mpr rfl, h⟩

/-- A positive entry passes the transitivity test. -/
theorem plain (hx : x ∈ B.X) : ¬ Sign x := by
  obtain ⟨s, -, i, hi, rfl⟩ := ZFSet.mem_prod.mp (B.sub hx)
  rintro ⟨_, -, _, -, _, -, he, d, hd, y, hy, hn⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hn ((isOrdinal_aleph1In.mem hi).isTransitive _ hd hy)

/-- The empty pattern gives a ticket in the forcing. -/
theorem ticket_exists : ∃ p ∈ B.poset.P, ∃ x ∈ p, Sign x := by
  let F := ZFSet.sep (fun r ↦ ZFSet.pair ∅ r ∈ B.rules) B.table.testsAt
  have he := B.rules_mem
  have h₀ : (∅ : ZFSet.{u}) ∈ V := empty_mem _
  have hF : F ∈ B.table.families := (mem_powersetIn B.table.testsAt_mem).mpr
    ⟨sep_mem_of_definable (by zfdef) B.table.testsAt_mem, ZFSet.sep_subset⟩
  have hu := empty_fin B.tree
  have hT := (souslinTree_empty_and_inj B.tree B.souslin).1
  have hc : B.table.Full ∅ F := by
    intro x hx _
    obtain ⟨hz, hr⟩ := B.row hu hx (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
      (empty_fin aleph1In_mem)
    exact ⟨x, hx, fun _ h ↦ h, _, hz,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩, hr⟩⟩
  have h := B.table.issue B.poset.one_mem_P hT hu hF (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hc
  exact ⟨_, h.mem_left, _, ZFSet.mem_insert _ _, B.sign_ticket⟩

/-- All required parameters follow from membership of the poset. -/
theorem parameters (H : Model V θ K) (hp : B.poset.P ∈ K) :
    B.table.Present K ∧ B.X ∈ K ∧ B.A ∈ K := by
  have hn : ∃ x, x ∈ K := ⟨_, hp⟩
  obtain ⟨p, hk, hc, x, hx, hm⟩ := pick_bounded H hp (R := fun p ↦ ∃ x ∈ p, Sign x)
    (by unfold Sign; bdef hn) B.ticket_exists
  have h := B.table.forcing.mem_conds.mp hc
  have hxk := H.countable_subset hk h.2.2.1 hx
  rcases show B.table.Admit x p from h.2.2.2 _ hx with
    ⟨hx, -⟩ | ⟨b, -, u, -, f, -, a, -, rfl, -⟩
  · exact (B.plain hx hm).elim
  obtain ⟨hX, h'⟩ := H.unpair hxk
  obtain ⟨hD, -⟩ := H.unpair h'
  obtain ⟨hT, h'⟩ := H.unpair hD
  obtain ⟨hS, h'⟩ := H.unpair h'
  obtain ⟨hR, hA⟩ := H.unpair h'
  exact ⟨⟨hp, hT, hS, hR⟩, hX, hA⟩

/-- All nodes below the height belong to the submodel. -/
theorem node_mem (H : Model V θ K) (hp : B.poset.P ∈ K) (ht : t ∈ B.T)
    (hd : dom t ∈ Model.height V K) : t ∈ K :=
  TreePoset.level_subset H (TreePoset.mem_trees.mpr ⟨B.tree, B.souslin⟩)
    (B.parameters H hp).1.tree ht (ZFSet.mem_inter.mp hd).1

/-- An internal finite set of target nodes and omissions gives an internal mask. -/
theorem mask_internal (H : Model V θ K) (hp : B.poset.P ∈ K)
    (hw : w ∈ K) (he : e ∈ K) : B.mask w e ∈ K := by
  obtain ⟨hP, hx, ha⟩ := B.parameters H hp
  have ht : B.T ∈ K := hP.tree
  have ho := H.aleph1 hp
  have hn : ∃ x, x ∈ K := ⟨_, hp⟩
  have hz := (mem_powersetIn B.points).mpr ⟨B.mask_mem (H.trans hw) (H.trans he), B.mask_sub⟩
  have hd : BDef K (fun ρ ↦ B.IsMask w e (ρ 0)) := by
    unfold IsMask Reject Match
    simp only [iff_iff_implies_and_implies]
    change BDef K (fun ρ ↦ ∀ s ∈ B.T, ∀ i ∈ aleph1In V,
      (ZFSet.pair s i ∈ ρ 0 → ZFSet.pair s i ∈ B.X ∧ ∃ t ∈ w,
        ((∀ x ∈ s, x ∈ t) ∨ (∀ x ∈ t, x ∈ s)) ∧ (i ∈ e ∨ ZFSet.pair t i ∉ B.A)) ∧
      (ZFSet.pair s i ∈ B.X ∧ (∃ t ∈ w,
        ((∀ x ∈ s, x ∈ t) ∨ (∀ x ∈ t, x ∈ s)) ∧ (i ∈ e ∨ ZFSet.pair t i ∉ B.A)) →
          ZFSet.pair s i ∈ ρ 0))
    bdef hn
  obtain ⟨z, hzk, hzs, h⟩ := pick_bounded H hP.sets (R := B.IsMask w e) hd
    ⟨_, hz, (B.mask_iff B.mask_sub).mpr rfl⟩
  rwa [(B.mask_iff ((mem_powersetIn B.points).mp hzs).2).mp h] at hzk

end BranchLadder

end TopologyByExample.Forcing.TreePromises
