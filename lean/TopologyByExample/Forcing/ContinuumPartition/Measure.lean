/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Supercompact
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Measuring definable families of ordinals

Push a fine κ-complete ultrafilter on the small subsets of κ forward by
the supremum map. A predicate holds almost everywhere if it holds at the
suprema of a measure-one family. The resulting notion contains every tail
and admits intersections indexed by any ordinal below κ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TriplePartition

open ZFSet TransitiveModel

/-- The part of supercompactness used in the partition argument. -/
structure Measure (M : Set ZFSet.{u}) [TransitiveModel M] (κ U : ZFSet.{u}) : Prop where
  mem : κ ∈ M
  large : omega ∈ κ
  regular : IsRegularCardinalIn M κ
  ultra : IsNormalFineKappaCompleteUltrafilterIn M κ κ U

/-- A property holds at the suprema of a measure-one family. -/
def Large (U : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ∃ D ∈ U, ∀ x ∈ D, P (sUnion x)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U α : ZFSet.{u}}
  {P Q : ZFSet.{u} → Prop}

theorem Large.mono (h : Large U P) (hq : ∀ x, P x → Q x) : Large U Q :=
  let ⟨D, hd, hp⟩ := h
  ⟨D, hd, fun _ hx ↦ hq _ (hp _ hx)⟩

namespace Measure

theorem witness (m : Measure M κ U) (h : Large U P) : ∃ β ∈ κ, P β := by
  obtain ⟨D, hd, hp⟩ := h
  obtain ⟨x, hx⟩ := m.ultra.nonempty_of_mem hd
  exact ⟨sUnion x, sUnion_mem_of_mem_pKappaKappa m.mem m.large m.regular
    ((m.ultra.mem_subset_pKappaLambda m.mem m.mem hd).2 hx), hp _ hx⟩

theorem meet (m : Measure M κ U) (h : Large U P) (g : Large U Q) :
    Large U fun x ↦ P x ∧ Q x := by
  obtain ⟨D, hd, hp⟩ := h
  obtain ⟨E, he, hq⟩ := g
  exact ⟨D ∩ E, m.ultra.inter_mem _ hd _ he,
    fun x hx ↦ ⟨hp x (mem_inter.mp hx).1, hq x (mem_inter.mp hx).2⟩⟩

theorem tail (m : Measure M κ U) (ha : α ∈ κ) : Large U fun x ↦ α ∈ x := by
  have hm := trans m.mem ha
  obtain ⟨β, hβ, h⟩ := exists_bound_lt_of_regular m.mem m.regular m.large (singleton_mem hm)
    (fun _ hx ↦ (mem_singleton.mp hx).symm ▸ ha) ⟨omega, m.large, isCountableIn_singleton hm⟩
  exact ⟨_, m.ultra.fine β hβ, fun _ hx ↦ mem_sUnion.mpr
    ⟨β, (mem_sep.mp hx).2, h α (mem_singleton.mpr rfl)⟩⟩

theorem decide (m : Measure M κ U) (hp : Definable1 M P) :
    Large U P ∨ Large U (fun x ↦ ¬ P x) := by
  have hb := pKappaLambdaIn_mem m.mem m.mem
  let D := ZFSet.sep (fun x ↦ P (sUnion x)) (pKappaLambdaIn M κ κ)
  have hd : D ∈ M := sep_mem_of_definable (by zfdef [hp]) hb
  rcases m.ultra.ultra _ ((mem_powersetIn hb).mpr ⟨hd, sep_subset⟩) with h | h
  · exact .inl ⟨_, h, fun _ hx ↦ (mem_sep.mp hx).2⟩
  exact .inr ⟨_, h, fun _ hx he ↦ (mem_sdiff.mp hx).2 (mem_sep.mpr ⟨(mem_sdiff.mp hx).1, he⟩)⟩

theorem all (m : Measure M κ U) (ha : α ∈ κ) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (h : ∀ i ∈ α, Large U (R i)) :
    Large U (fun x ↦ ∀ i ∈ α, R i x) := by
  have hd : Definable2 M fun i D ↦ ∀ x ∈ D, R i (sUnion x) := by zfdef [hr]
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable (trans m.mem ha) m.ultra.mem hd h
  exact ⟨_, m.ultra.kappa_complete α ha g hg hgf,
    fun _ hx i hi ↦ he i hi _ ((mem_sep.mp hx).2 i hi)⟩

end Measure

end TopologyByExample.Forcing.TriplePartition
