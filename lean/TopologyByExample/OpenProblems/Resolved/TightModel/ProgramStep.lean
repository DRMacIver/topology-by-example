/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Program

/-!
# Preservation for the selection order and density of long labels

Model labels yield both the paired masters and extensions
placing a new high label over a prescribed tree node.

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

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

variable {A₀ : Deck V} {S : D.Filters} {u₀ : ZFSet.{u}}

variable {D} {Λ : Kit V} {I₀ : Index V D.allRows}

/-- Labels reaching arbitrarily far into every cone are dense. -/
def Tall (D : Chart V) (A₀ : Deck V) :=
  ∀ p ∈ A₀.lists, ∀ α ∈ aleph1In V, ∀ s ∈ D.T, ∃ q, A₀.poset.Le q p ∧
    ∃ i ∈ q, α ∈ A₀.ht i ∧ s ⊆ point (A₀.label i)

namespace Program

variable (P₀ : Program S I₀ Λ) (hτ : τ ∈ V) (H₀ : Suitable S I₀ Λ τ)
include P₀ H₀

/-- Place a new label on top of the given list, extending s. -/
theorem tall : Tall D (Λ.deck hτ) := by
  intro p hp α ha s hs
  have hv := trans (Λ.deck hτ).lists_mem hp
  have hu := trans aleph1In_mem ha
  obtain ⟨θ, K, N, hk⟩ := Indices.model_for [τ, p, α] (V := V) (by
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl
    · exact hτ
    · exact hv
    exact hu)
  have ht := hk τ (by simp)
  have hc := H₀.config N ht
  obtain ⟨l, ho, _, hsl⟩ := P₀.supply N hc.equipped (H₀.indexed N ht) s hs
  obtain ⟨m, hm⟩ := Λ.crown hτ N ht hc.ready ho
  have h := (hm.represents N hc.ready).append hp (Copies.subset_model N hp (hk p (by simp)))
  exact ⟨_, h, m, ZFSet.mem_insert _ _, hm.height.symm ▸ ZFSet.mem_inter.mpr
    ⟨hk α (by simp), ha⟩, by rwa [hm.label]⟩

/-- The concrete order has the required realization by paired masters. -/
theorem realizes : (Λ.copies hτ).Realizes D.T := by
  refine ⟨D.tree, D.souslin, ?_⟩
  intro θ K L h I' _ hl _ hf _
  obtain ⟨s, hs⟩ := level_nonempty D.tree D.souslin I'.model₁.height_mem
  have hs' := (ZFSet.mem_sep.mp hs).1
  obtain ⟨q, hq, x, hx, _⟩ := P₀.tall hτ H₀ _ (Λ.deck hτ).nil_mem _
    I'.model₁.height_mem s hs'
  obtain ⟨ht, he⟩ := Λ.recover hτ I' hl hf ((Λ.deck hτ).entry hq.mem_left hx)
  have hc := H₀.config I'.model₁ ht
  have hc' := H₀.config I'.model₂ (he ▸ I'.image ht)
  obtain ⟨l, ho, hz, _⟩ := P₀.supply I'.model₁ hc.equipped (H₀.indexed I'.model₁ ht) s hs'
  obtain ⟨m, n, hmn, hm⟩ := Λ.shared hτ I' (H₀.align I' ht he) hc.ready hc'.ready ho
  exact ⟨m, n, hmn, reflects P₀.merging P₀.rule (P₀.display hτ) I'.model₁ hm hc ht hl hz⟩

omit H₀ in
/-- Choose the tag once, before forcing. -/
theorem step : ∃ τ, ∃ hτ : τ ∈ V, Tall D (Λ.deck hτ) ∧ (Λ.copies hτ).Realizes D.T := by
  obtain ⟨t, ht, h⟩ := P₀.suitable
  exact ⟨t, ht, P₀.tall ht h, P₀.realizes ht h⟩

end Program

end Chart

end TopologyByExample.Forcing.LevelSelection
