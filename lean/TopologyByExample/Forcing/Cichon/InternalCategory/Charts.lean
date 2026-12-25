/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Binary

/-!
# Lifting word maps to internal reals

A countable chart supplies a table of pairs of finite graphs. Given a
real, take the union of the target graphs whose source occurs as a
prefix. This operation uses only separation and union in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet BooleanCategory Cylinder

variable (X Y : Word → Word)

/-- The pairs of words specifying a change of representation. -/
def chart : ZFSet.{u} :=
  range fun s => pair (graph (X s)) (graph (Y s))

theorem chart_fixed : Fixed (chart.{u} X Y) :=
  Fixed.range fun _ => (fixed _).pair (fixed _)

/-- The graph assembled from all applicable entries of the chart. -/
def recode (f : ZFSet.{u}) : ZFSet.{u} :=
  ⋃₀ (ZFSet.sep (fun b => ∃ a ∈ dom (chart X Y), pair a b ∈ chart X Y ∧ a ⊆ f)
    (ran (chart X Y)))

/-- The reals have exactly corresponding prefixes. -/
def Along (f g : ZFSet.{u}) : Prop :=
  ∀ s, graph (X s) ⊆ f ↔ graph (Y s) ⊆ g

theorem chart_entry (s : Word) : pair (graph (X s)) (graph (Y s)) ∈ chart.{u} X Y :=
  mem_range.mpr ⟨s, rfl⟩

variable {X Y} {N : Set ZFSet.{u}} [TransitiveModel N] {f z : ZFSet.{u}}

theorem recode_mem (hc : chart X Y ∈ N) (hf : f ∈ N) : recode X Y f ∈ N := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hp : Definable1 N (fun b => ∃ a ∈ dom (chart X Y), pair a b ∈ chart X Y ∧ a ⊆ f) :=
    ((Delta0Pred.bex_const ht (dom_mem hc) ((Delta0Pred.pair_mem_const ht hn hc 0 2).and
      (Delta0Pred.subset ht hn 0 1))).spec hf).toDefinable
  exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hp (ran_mem hc))

theorem mem_recode :
    z ∈ recode X Y f ↔ ∃ s, graph (X s) ⊆ f ∧ z ∈ graph (Y s) := by
  constructor
  · intro hz
    obtain ⟨b, hb, hz⟩ := mem_sUnion.mp hz
    obtain ⟨_, a, _, he, ha⟩ := mem_sep.mp hb
    obtain ⟨s, hs⟩ := mem_range.mp he
    obtain ⟨rfl, rfl⟩ := pair_inj.mp hs
    exact ⟨s, ha, hz⟩
  · rintro ⟨s, hs, hz⟩
    have he := chart_entry.{u} X Y s
    exact mem_sUnion.mpr ⟨_, mem_sep.mpr ⟨mem_ran.mpr ⟨_, he⟩, _,
      mem_dom.mpr ⟨_, he⟩, he, hs⟩, hz⟩

theorem along_definable (hc : chart X Y ∈ N) : Definable2 N (Along X Y) := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hp := Delta0Pred.ball_const ht (dom_mem hc) (Delta0Pred.ball_const ht (ran_mem hc)
    ((Delta0Pred.pair_mem_const ht hn hc 1 0).imp
      ((Delta0Pred.subset ht hn 1 2).iff (Delta0Pred.subset ht hn 0 3))))
  refine hp.toDefinable.of_iff fun ρ _ => ⟨fun h s => ?_, fun h a _ b _ he => ?_⟩
  · have he := chart_entry.{u} X Y s
    exact h _ (mem_dom.mpr ⟨_, he⟩) _ (mem_ran.mpr ⟨_, he⟩) he
  · obtain ⟨s, hs⟩ := mem_range.mp he
    obtain ⟨rfl, rfl⟩ := pair_inj.mp hs
    exact h s

end TopologyByExample.Forcing.Reflection.Cantor
