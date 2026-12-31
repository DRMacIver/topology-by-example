/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Lower
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import Mathlib.Order.Sum.Order
import TopologyByExample.Theorems.OrderRealizationCW
import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
import TopologyByExample.Theorems.SparseTwin031

/-!
# Contractible joins of finite order complexes

The order complex of an ordinal sum is the simplicial join. When the
upper complex is acyclic and the lower complex is nonempty, the whole
complex is acyclic and simply connected by McCord's theorem and the
finite-space calculation. Hurewicz and Whitehead give contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open McCord

/-- In the upper-set topology an ordinal sum with a nonempty lower
summand and an acyclic upper summand is acyclic and simply connected. -/
theorem ordinal_sum (α : Type*) [PartialOrder α] [Finite α] [Nonempty α]
    {β : Type*} [PartialOrder β] [Finite β] (h : AcyclicSpace (WithUpperSet β)) :
    AcyclicSpace (WithUpperSet (α ⊕ₗ β)) ∧ SimplyConnectedSpace (WithUpperSet (α ⊕ₗ β)) := by
  have : Finite (α ⊕ₗ β) := Finite.of_equiv (α ⊕ β) toLex
  let _ : TopologicalSpace β := Topology.upperSet β
  let _ : TopologicalSpace (α ⊕ₗ β) := Topology.upperSet (α ⊕ₗ β)
  let f : β → α ⊕ₗ β := Sum.inrₗ
  have hf : Injective f := toLex.injective.comp Sum.inr_injective
  let e : β ≃o range f :=
    { toEquiv := Equiv.ofInjective f hf
      map_rel_iff' := Sum.Lex.inr_le_inr_iff }
  have ha : AcyclicSpace (range f) := (Homeomorph.acyclicSpace_iff
    (Topology.IsUpperSet.WithUpperSetHomeomorph.trans (FinitePoset.homeomorphOfOrderIso e))).mp h
  have hl : ∀ x ∉ range f, ∀ y ∈ range f, x < y := by
    rintro x hx _ ⟨b, rfl⟩
    obtain ⟨a | a, rfl⟩ := toLex.surjective x
    · exact Sum.Lex.inl_lt_inr _ _
    · exact (hx ⟨a, rfl⟩).elim
  obtain ⟨a⟩ := ‹Nonempty α›
  have hn : Sum.inlₗ a ∉ range f := by
    rintro ⟨b, hb⟩
    exact Sum.inr_ne_inl (toLex.injective hb)
  obtain ⟨ha', hs⟩ := below_acyclic ha hl ⟨_, hn⟩
  let d := Topology.IsUpperSet.WithUpperSetHomeomorph (α := α ⊕ₗ β)
  exact ⟨(Homeomorph.acyclicSpace_iff d).mpr ha', (Homeomorph.simplyConnectedSpace_iff d).mpr hs⟩

/-- The simplicial join of a nonempty finite order complex with an acyclic
finite order complex is contractible. -/
theorem join_contractible {α β : Type*} [PartialOrder α] [PartialOrder β]
    [Fintype α] [Fintype β] [Nonempty α] (h : AcyclicSpace (Realization β)) :
    ContractibleSpace (Realization (α ⊕ₗ β)) := by
  obtain ⟨ha, hs⟩ := ordinal_sum α (Realization.acyclicSpace_iff.mp h)
  have := Realization.simplyConnectedSpace_iff.mpr hs
  have := hurewiczAcyclic _ (Realization.acyclicSpace_iff.mpr ha) this
  have : CompactSpace (Realization (α ⊕ₗ β)) := compactSpace_realization
  exact CWComplexes.cw_compact_simplyConnected_aspherical_contractible

end TopologyByExample.ConeSquare
