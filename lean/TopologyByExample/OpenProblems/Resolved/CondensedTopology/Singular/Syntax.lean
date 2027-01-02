/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Submodels.HTheta
public import TopologyByExample.Forcing.Definability.InductiveClosure
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Hereditarily countable sets over atoms in a transitive model

Close the atoms under internal countable subsets. A sufficiently large regular
cardinal gives an ambient set for the inductive closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Syntax

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B x : ZFSet.{u}}

/-- Start with atoms and close under sets that are countable in the model. -/
def Rule (V : Set ZFSet.{u}) (A C x : ZFSet.{u}) : Prop :=
  x ∈ A ∨ (IsCountableIn V x ∧ x ⊆ C)

theorem exists_closure (hA : A ∈ V) :
    ∃ W, ∃ I ∈ V, InductiveClosure V I (Rule V A) W ∧ A ⊆ I ∧
      ∀ x ∈ V, IsCountableIn V x → x ⊆ I → x ∈ I := by
  obtain ⟨θ, ht, hr, ho, ha⟩ := exists_regular_uncountable_cardinal_with hA
  have hi := heredCardLtIn_mem ht
  have hd : Definable2 V (Rule V A) := by
    unfold Rule
    zfdef [definable1_isCountableIn (M := V)]
  obtain ⟨W, hw⟩ := inductiveClosure hi hd
  refine ⟨W, _, hi, hw, heredCardLtIn_isTransitive ht hr.1 _ ha, ?_⟩
  intro x hx hc hs
  have he := hr.1.1.isTransitive _ ho omega_mem_aleph1In
  exact mem_heredCardLtIn_of_subset ht hr he hx hs ⟨_, he, hc⟩

/-- The closure of the atom set under internal countable subsets. -/
def W (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if h : A ∈ V then (exists_closure h).choose else ∅

private theorem closure (hA : A ∈ V) :
    ∃ I ∈ V, InductiveClosure V I (Rule V A) (W V A) ∧ A ⊆ I ∧
      ∀ x ∈ V, IsCountableIn V x → x ⊆ I → x ∈ I := by
  rw [W, dite_eq_left hA]
  exact (exists_closure hA).choose_spec

theorem W_mem (hA : A ∈ V) : W V A ∈ V := by
  obtain ⟨_, _, h, _⟩ := closure hA
  exact h.mem

theorem atom_mem (hA : A ∈ V) (ha : x ∈ A) : x ∈ W V A := by
  obtain ⟨_, _, h, hs, _⟩ := closure hA
  exact h.step _ h.mem (fun _ h ↦ h) _ (hs ha) (.inl ha)

theorem of_countable (hA : A ∈ V) (hx : x ∈ V) (hm : IsCountableIn V x)
    (hsub : x ⊆ W V A) : x ∈ W V A := by
  obtain ⟨_, _, h, _, hs⟩ := closure hA
  exact h.step x hx hsub _ (hs _ hx hm (fun _ hy ↦ h.sub (hsub hy))) (.inr ⟨hm, fun _ hy ↦ hy⟩)

theorem cases_mem (hA : A ∈ V) (hx : x ∈ W V A) :
    x ∈ A ∨ (IsCountableIn V x ∧ x ⊆ W V A) := by
  obtain ⟨I, _, h, _⟩ := closure hA
  refine h.ind (fun y ↦ y ∈ A ∨ (IsCountableIn V y ∧ y ⊆ W V A)) ?_ x hx
  rintro C _ hs _ y _ (ha | ⟨hc, hy⟩)
  · exact .inl ha
  · exact .inr ⟨hc, fun _ ht ↦ hs (hy ht)⟩

theorem countable_of_not_atom (hA : A ∈ V) (hx : x ∈ W V A) (hn : x ∉ A) :
    IsCountableIn V x := ((cases_mem hA hx).resolve_left hn).1

theorem subset_of_not_atom (hA : A ∈ V) (hx : x ∈ W V A) (hn : x ∉ A) :
    x ⊆ W V A := ((cases_mem hA hx).resolve_left hn).2

theorem W_mono (hA : A ∈ V) (hB : B ∈ V) (hab : A ⊆ B) : W V A ⊆ W V B := by
  intro y
  induction y using ZFSet.inductionOn with | _ y ih
  intro hy
  rcases cases_mem hA hy with h | ⟨hc, hs⟩
  · exact atom_mem hB (hab h)
  · exact of_countable hB (trans (W_mem hA) hy) hc fun z hz ↦ ih z hz (hs hz)

theorem ordinal_mem (hA : A ∈ V) (hα : x ∈ aleph1In V) : x ∈ W V A := by
  induction x using ZFSet.inductionOn with | _ x ih
  exact of_countable hA (trans aleph1In_mem hα) (isCountableIn_of_mem_aleph1In hα)
    fun z hz ↦ ih z hz (isOrdinal_aleph1In.isTransitive _ hα hz)

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Syntax
