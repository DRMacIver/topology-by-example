/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.Coordinate
import TopologyByExample.Forcing.Tracked.Construction
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The completed path space in an extension

Use recursion in the larger model. The recursion has the old space of paths
and the old table as parameters. At each height the previous decisions
agree on that space, so the next layer of coordinates can be chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y s i A B C D : ZFSet.{u}}

private def NextLayer (W : Set ZFSet.{u}) [TransitiveModel W] (K H a F D : ZFSet.{u}) : Prop :=
  ∃ B ∈ powersetIn W (powersetIn W (paths W)), IsBase W F a B ∧
    ∀ s ∈ branches W, dom s ⊆ a → ExtendsColour W K H a B s (apply D s)

private theorem def_layer {K : ZFSet.{u}} (hK : K ∈ W) (hH : H ∈ W) :
    Definable3 W (NextLayer W K H) := by
  have hk := paths_mem (V := W)
  have hR := branches_mem (V := W)
  have hP := powersetIn_mem hk
  have hPP := powersetIn_mem hP
  have hF := finSubsetsIn_mem hP
  have hw := omega_mem (M := W)
  unfold NextLayer IsBase IsTest ExtendsColour read
  zfdef

private theorem partial_solution (hsub : V ⊆ W) (ho : aleph1In W = aleph1In V) (hH : H ∈ V)
    (ha : a ∈ V) (hao : ZFSet.IsOrdinal a) (hF : F ∈ W) (hf : ZFSet.IsFunc a (tables W) F)
    (h : ∀ b ∈ a, NextLayer W (paths V) H b (restrict F b) (apply F b)) :
    Splits W F a ∧ Agrees V W H F a := by
  have hw (b) (hb : b ∈ a) : ∀ s ∈ nodes W b,
      ExtendsColour W (paths V) H b (base W F b) s (apply (apply F b) s) := by
    obtain ⟨B, hB, he, ht⟩ := h b hb
    have hm := hsub (trans ha hb)
    have hs : b ⊆ dom F := by rw [dom_eq_of_isFunc hf]; exact hao.subset_of_mem hb
    have he' := he.eq (restrict_mem hF hm) hm hB
    rw [base_restrict W (isFunction_of_isFunc hf) hs] at he'
    rw [← he']
    exact fun s hs ↦ ht s (mem_nodes.mp hs).1 (mem_nodes.mp hs).2
  refine ⟨⟨hF, fun b hb s hs ↦ (hw b hb s hs).1, fun b hb s hs ↦ (hw b hb s hs).2.1⟩,
    hsub, ho, hH, hF, ha, ?_⟩
  exact fun b hb s hs ↦ (hw b hb s ((nodes_eq ho b).symm ▸ hs)).2.2

/-- Rebuild a table of coordinates with the same readings on the old space. -/
theorem exists_extension (hsub : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (h0 : Splits V H (aleph1In V)) (hr : Labelled V H) :
    ∃ F, Splits W F (aleph1In W) ∧ Agrees V W H F (aleph1In W) := by
  have hm : aleph1In W ∈ V := ho.symm ▸ aleph1In_mem
  have hstep : ∀ a ∈ aleph1In W, ∀ F ∈ W, ZFSet.IsFunc a (tables W) F →
      (∀ b ∈ a, NextLayer W (paths V) H b (restrict F b) (apply F b)) →
      ∃ D ∈ tables W, NextLayer W (paths V) H a F D := by
    intro a ha F hF hf h
    obtain ⟨hs, g⟩ := partial_solution hsub ho h0.mem (trans hm ha)
      (isOrdinal_aleph1In.mem ha) hF hf h
    obtain ⟨D, hd, ht⟩ := g.table h0 hr hs ha
    have ha' := trans aleph1In_mem ha
    exact ⟨_, hd, _, base_power hF ha', basis_code hF ha',
      fun s hs h' ↦ ht s (mem_nodes.mpr ⟨hs, h'⟩)⟩
  obtain ⟨F, hF, h⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In
    tables_mem tables_empty (def_layer (hsub paths_mem) (hsub h0.mem)) hstep
  obtain ⟨hF', hf⟩ := (mem_funsIn aleph1In_mem tables_mem).mp hF
  exact ⟨F, partial_solution hsub ho h0.mem hm isOrdinal_aleph1In hF' hf h⟩

end TopologyByExample.Forcing.Tracked
