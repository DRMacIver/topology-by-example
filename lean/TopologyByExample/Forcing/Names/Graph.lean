/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Image
public import TopologyByExample.Forcing.Names.Valuation
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# A function with ground arguments and named values

For an index set `I` and names `σ i`, the name for the graph of
`i ↦ val G (σ i)` has only top-condition entries. No choice, decision
of names, or mixing lemma is needed. The family of pairs is separate
so a symmetric system can check invariance of that family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P I one g z : ZFSet.{u}}
  {σ : ZFSet.{u} → ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Pair each ground argument with its named output. -/
def graphEntries (one I : ZFSet.{u}) (σ : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} :=
  imageOf I fun i ↦ opairName one (check one i) (σ i)

theorem mem_graphEntries :
    z ∈ graphEntries one I σ ↔ ∃ i ∈ I, z = opairName one (check one i) (σ i) :=
  mem_imageOf

theorem graphEntries_mem (ho : one ∈ M) (hi : I ∈ M) (hg : g ∈ M) :
    graphEntries one I (apply g) ∈ M := by
  unfold graphEntries opairName upairName
  zfmem

theorem graphEntries_id_mem (ho : one ∈ M) (hi : I ∈ M) :
    graphEntries one I id ∈ M := by
  unfold graphEntries opairName upairName id
  zfmem

/-- A name for a function on a fixed ground set. -/
def graphName (one I : ZFSet.{u}) (σ : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (graphEntries one I σ) {one}

theorem graphName_mem (ho : one ∈ M) (he : graphEntries one I σ ∈ M) :
    graphName one I σ ∈ M :=
  prod_mem he (singleton_mem ho)

theorem isName_graphName (ho : one ∈ P) (hn : ∀ i ∈ I, IsName P (σ i)) :
    IsName P (graphName one I σ) := by
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨t, ht, _, hp, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain rfl := ZFSet.mem_singleton.mp hp
  obtain ⟨i, hi, rfl⟩ := mem_graphEntries.mp ht
  exact ⟨_, _, rfl, ho, isName_opairName ho (isName_check ho i) (hn i hi)⟩

theorem mem_val_graphName (ho : one ∈ G) :
    z ∈ val G (graphName one I σ) ↔ ∃ i ∈ I, z = ZFSet.pair i (val G (σ i)) := by
  rw [mem_val]
  constructor
  · rintro ⟨t, p, ht, _, rfl⟩
    obtain ⟨i, hi, rfl⟩ := mem_graphEntries.mp (ZFSet.pair_mem_prod.mp ht).1
    exact ⟨i, hi, by rw [val_opairName ho, val_check ho]⟩
  · rintro ⟨i, hi, rfl⟩
    exact ⟨_, one, ZFSet.pair_mem_prod.mpr ⟨mem_graphEntries.mpr ⟨i, hi, rfl⟩,
      ZFSet.mem_singleton.mpr rfl⟩, ho, by rw [val_opairName ho, val_check ho]⟩

theorem val_graphName_eq {X f : ZFSet.{u}} (ho : one ∈ G) (hf : ZFSet.IsFunc I X f)
    (he : ∀ i ∈ I, val G (σ i) = apply f i) : val G (graphName one I σ) = f := by
  ext z
  rw [mem_val_graphName ho]
  constructor
  · rintro ⟨i, hi, rfl⟩
    rw [he i hi]
    exact pair_apply_mem_of_isFunc hf hi
  · intro hz
    obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ⟨i, hi, by rw [he i hi, (pair_mem_iff_apply_eq hf hi).mp hz]⟩

/-- Valuation on an entire ground set of names has a graph in the full extension. -/
theorem valuation_graph {Q : ForcingPoset M} (ho : Q.one ∈ G) (hi : I ∈ M)
    (hn : ∀ t ∈ I, IsName Q.P t) :
    ∃ e ∈ genericExtension M Q.P G, ∀ t ∈ I, ∀ y, ZFSet.pair t y ∈ e ↔ val G t = y := by
  refine ⟨_, ⟨_, graphName_mem Q.one_mem (graphEntries_id_mem Q.one_mem hi),
    isName_graphName Q.one_mem_P hn, rfl⟩, fun t ht y ↦ ?_⟩
  rw [mem_val_graphName ho]
  constructor
  · rintro ⟨t', _, h⟩
    obtain ⟨rfl, h⟩ := ZFSet.pair_inj.mp h
    exact h.symm
  · exact fun h ↦ ⟨t, ht, congrArg (ZFSet.pair t) h.symm⟩

end TopologyByExample.Forcing
