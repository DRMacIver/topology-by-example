/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Chart
public import TopologyByExample.OpenProblems.Resolved.TightModel.Decisive
public import TopologyByExample.OpenProblems.Resolved.TightModel.Switch
public import TopologyByExample.OpenProblems.Resolved.TightModel.Translations

/-!
# Initial segment substitution for level coordinates

Repeated changes of prefix compose when the heights increase.
The graph of substitution is definable even off the tree.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

/-- Prefix substitution uses only ground sets. -/
theorem subst_mem (hv : v ∈ V) (ht : t ∈ V) : replacePrefix v t ∈ V :=
  splice_mem hv ht (dom_mem hv)

/-- Definability of prefix substitution. -/
theorem def_subst : Definable3 V (fun y a b ↦ y = replacePrefix a b) := by
  have h₂ : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega _)
  have h : DefinablePred V (fun ρ ↦ ∀ w ∈ V, w ∈ ρ 0 ↔
      w ∈ ρ 1 ∨ (w ∈ ρ 2 ∧ ¬ (w ∈ ρ 2 ∧ ∃ i ∈ dom (ρ 1), ∃ b ∈ zfNat 2,
        w = ZFSet.pair i b))) := by zfdef
  refine h.of_iff fun ρ hv ↦ ?_
  have he (w : ZFSet.{u}) : (w ∈ ρ 1 ∨ (w ∈ ρ 2 ∧ ¬ (w ∈ ρ 2 ∧
      ∃ i ∈ dom (ρ 1), ∃ b ∈ zfNat 2, w = ZFSet.pair i b))) ↔
      w ∈ replacePrefix (ρ 1) (ρ 2) := by
    simp only [replacePrefix, ZFSet.mem_union, ZFSet.mem_sdiff, restrictBin, ZFSet.mem_sep]
  constructor
  · intro hh
    exact ZFSet.ext fun w ↦ ⟨fun hw ↦ (he w).mp ((hh _ (trans (hv 0) hw)).mp hw),
      fun hw ↦ (hh _ (trans (subst_mem (hv 1) (hv 2)) hw)).mpr ((he w).mpr hw)⟩
  · intro hh w _
    rw [he w, hh]

/-- Apply the prefix lemmas for a tree with empty ladder. -/
def bare (hm : Merging D.T) : BranchLadder V where
  T := D.T
  X := ∅
  A := ∅
  tree := D.tree
  points := empty_mem _
  graph := empty_mem _
  souslin := D.souslin
  merging := hm
  sub := ZFSet.empty_subset _
  below := fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  inc := fun _ _ _ _ _ ↦ Set.finite_empty.subset fun _ h ↦
    (ZFSet.notMem_empty _ h.2.1).elim

/-- The new node on a given level. -/
theorem change_level (hm : Merging D.T) (hv : v ∈ level D.T α)
    (ht : t ∈ level D.T β) (hab : α ⊆ β) : replacePrefix v t ∈ level D.T β := by
  obtain ⟨hv', rfl⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨ht', rfl⟩ := ZFSet.mem_sep.mp ht
  exact ZFSet.mem_sep.mpr ⟨(D.bare hm).shifted hv' ht' hab, (D.bare hm).shift_dom hv' ht' hab⟩

/-- Raise a node's type to its own level. -/
theorem own (ht : t ∈ D.T) : t ∈ level D.T (dom t) := ZFSet.mem_sep.mpr ⟨ht, rfl⟩

/-- A prefix replacement by a longer prefix overwrites the first one. -/
theorem overwrite (hm : Merging D.T) (hw : w ∈ D.T) (hv : v ∈ D.T) (ht : t ∈ D.T)
    (hvw : dom v ⊆ dom w) (hwt : dom w ⊆ dom t) :
    replacePrefix w (replacePrefix v t) = replacePrefix w t := by
  have hu := (D.bare hm).shifted hv ht fun _ h ↦ hwt (hvw h)
  have he := (D.bare hm).shift_dom hv ht (fun _ h ↦ hwt (hvw h))
  have h₁ := (D.bare hm).shifted hw hu (he.symm ▸ hwt)
  have h₂ := (D.bare hm).shifted hw ht hwt
  apply ZFSet.ext
  intro x
  by_cases hx : x ∈ replacePrefix w (replacePrefix v t) ∨ x ∈ replacePrefix w t
  · obtain ⟨i, b, rfl⟩ : ∃ i b, x = ZFSet.pair i b := by
      rcases hx with hx | hx
      · obtain ⟨i, -, b, -, he⟩ := (bin_of_mem D.souslin h₁).cases hx
        exact ⟨i, b, he⟩
      obtain ⟨i, -, b, -, he⟩ := (bin_of_mem D.souslin h₂).cases hx
      exact ⟨i, b, he⟩
    rw [(D.bare hm).shift_bits hu, (D.bare hm).shift_bits ht, (D.bare hm).shift_bits ht]
    have hv' : ZFSet.pair i b ∈ v → i ∈ dom v := fun h ↦ mem_dom.mpr ⟨_, h⟩
    have h' : i ∈ dom v → i ∈ dom w := fun h ↦ hvw h
    tauto
  exact ⟨fun h ↦ (hx (.inl h)).elim, fun h ↦ (hx (.inr h)).elim⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
