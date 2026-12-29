/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Flip
public import TopologyByExample.Forcing.Boolean.SeparateName
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# The name of the sequence of bits

Test the order of the iterand using the restriction of the full generic filter.
Separation on names gives a single name for the resulting subset of the length.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel TreePoset ForcingPoset

variable {M : CTM.{u}} (B : Book M) {G : Set ZFSet.{u}} {β : ZFSet.{u}}

private def readBit (β O f g : ZFSet.{u}) :=
  Bit O (fun k i ↦ k ∈ O ∧ i ∈ O ∧
    ∃ t ∈ apply (apply f β) (ZFSet.pair k i), t ∈ g ∧ dom t ⊆ β)
    (fun i ↦ i ∈ O ∧ ∃ p ∈ g, ZFSet.pair β i ∈ p)

private theorem uniform_readBit : Uniform.{u} fun _ _ e ↦ readBit (e 0) (e 1) (e 2) (e 3) := by
  unfold readBit Bit HasIncompatible
  uform_auto

/-- The name for the positions carrying a positive bit. -/
noncomputable def bitName : (B.poset B.index_top).Name :=
  let P := B.poset B.index_top
  (P.checkName aleph2In_mem).separate
    (fun | 0 => P.checkName aleph1In_mem | 1 => P.checkName B.mem | _ + 2 => P.genericName)
    uniform_readBit

/-- Evaluating the name recovers the bit at each stage. -/
theorem mem_bitName (hg : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier) :
    β ∈ B.bitName.eval hg ↔ B.StageBit G β := by
  rw [bitName, Name.eval_separate, Name.eval_checkName, ZFSet.mem_sep, and_iff_right hβ]
  let P := B.poset B.index_top
  change readBit β ((P.checkName aleph1In_mem).eval hg) ((P.checkName B.mem).eval hg)
    (P.genericName.eval hg) ↔ _
  rw [Name.eval_checkName, Name.eval_checkName, Name.eval_genericName]
  unfold readBit StageBit FilterBit
  have hmem {p} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hg.subset
  refine iff_of_eq (congrArg₂ (Bit _) (funext fun k ↦ funext fun i ↦ propext ?_)
    (funext fun i ↦ propext ?_))
  · have hi := B.index_lt hβ
    have hs := B.subset_of_mem B.index_top hβ
    have hG := res_generic B.index_top hi hs hg
    rw [relAt, mem_fsEvalRel]
    have hres {t} : t ∈ B.gset β (B.res G β) ↔ t ∈ genericSet P G ∧ dom t ⊆ β := by
      rw [mem_gset hi hG, hmem]
      exact and_congr_right fun ht ↦ (mem_fsDomain_iff_dom_subset (B.index_mem hi)
        aleph2In_mem hs).trans (and_iff_right (hg.subset ht))
    simp only [hres]
  · simp only [hmem, mem_coord]

end TopologyByExample.Forcing.Book
