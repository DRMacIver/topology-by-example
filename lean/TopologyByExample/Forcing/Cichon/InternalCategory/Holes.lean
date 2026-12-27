/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Codes
public import TopologyByExample.Forcing.Cichon.InternalCategory.Links
public import TopologyByExample.Forcing.Cichon.Reflection.BitTable

/-!
# Reading the holes in a binary tree

A complete block word is declared open if some prefix of its binary
encoding lies outside the tree. This gives dense open sets even when
the given tree is not assumed closed under initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet BooleanCategory Cylinder

/-- The table of binary words at the coordinates testing their Baire preimages. -/
def holeChart : ZFSet.{u} :=
  BitTable.table (fun p : ℕ × Word => graph (encode p.2))
    (fun p => testIndex p.1 p.2)

theorem holeChart_fixed : Fixed holeChart.{u} :=
  BitTable.fixed (fun _ => fixed _) _

/-- Binary words with an initial segment outside the given tree. -/
def holes (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ u ∈ rndBinSeqs, u ⊆ t ∧ u ∉ T) rndBinSeqs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

theorem holes_mem (hT : T ∈ N) : holes T ∈ N := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hr : rndBinSeqs ∈ N := rndBinSeqs_mem
  refine TransitiveModel.sep_mem_of_definable (P := fun t =>
    ∃ u ∈ rndBinSeqs, u ⊆ t ∧ u ∉ T) ?_ hr
  exact (Delta0Pred.bex_const ht hr
    ((Delta0Pred.subset ht hn 0 1).and (Delta0Pred.mem_const hT 0).not)).toDefinable

/-- A dense open test at each coordinate avoiding all linked points in the body. -/
theorem code_of_tree (hh : holeChart ∈ N) (hT : T ∈ N) (hd : IsNowhereDenseTree T) :
    ∃ a, Inside N a ∧ (wordCode a).Dense ∧
      ∀ (f y : ZFSet.{u}), Links f y → InTreeBody y T →
        ∀ x, ReadsReal f x → (wordCode a).Misses x := by
  have hi : Function.Injective (fun p : ℕ × Word => testIndex p.1 p.2) :=
    fun _ _ he => Prod.ext (testIndex_injective he).1 (testIndex_injective he).2
  obtain ⟨c, hc, he⟩ := BitTable.onto hh hi (holes_mem hT)
  obtain ⟨a, ha, hr⟩ := readsReal_inside hc
  have hp (n : ℕ) (s : Word) : graph (encode s) ∈ holes T ↔ wordCode a n s :=
    he.read hr (n, s)
  refine ⟨a, ha, ?_, ?_⟩
  · intro n s
    obtain ⟨u, hu, hs, ht⟩ := hd.2 _ (binary_graph (binary_encode s))
    obtain ⟨t, hv⟩ := extension hu
    have hpref := (prefix_iff.{u} (encode s) (encode t)).mp fun _ hz => hv (hs hz)
    exact ⟨t, (prefix_encode s t).mp hpref, (hp n t).mp (mem_sep.mpr
      ⟨binary_graph (binary_encode t), u, hu, hv, ht⟩)⟩
  · intro f y hl hb x hx
    refine ⟨0, fun n _ => ?_⟩
    rintro ⟨s, hs, hg⟩
    obtain ⟨_, u, hu, hu', ht⟩ := mem_sep.mp ((hp n s).mpr hs)
    have hk := (hl s).mp ((begins_iff hx _).mpr hg)
    exact ht (hb u hu fun _ hz => hk (hu' hz))

end TopologyByExample.Forcing.Reflection.Cantor
