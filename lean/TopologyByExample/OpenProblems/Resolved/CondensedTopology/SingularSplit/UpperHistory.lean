/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.UpperStage
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An internal history for cofinally many coded products

The final generic set and the ground coding of a single cylinder
determine an array of lists by separation. At every stage carrying
a full product, this gives a block over the preceding extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A κ L : ZFSet.{u}}

/-- Collect a definable family of lists as an internal array of arrays. -/
theorem collect (hκ : κ ∈ V) (hL : L ∈ V) (hA : A ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable3 V R) :
    ∃ W ∈ V, ∀ β ∈ L, ∀ i ∈ κ, ∀ z, z ∈ apply (apply W β) i ↔ z ∈ A ∧ R β i z := by
  let S (β U : ZFSet.{u}) := ∀ i ∈ κ, ∀ z ∈ A, z ∈ apply U i ↔ R β i z
  have hs : Definable2 V S := by unfold S; zfdef [hr]
  have hp := powersetIn_mem hA
  obtain ⟨W, hw, hf, h⟩ := exists_selector_of_definable hL (funsIn_mem hκ hp) hs (by
    intro β hβ
    have hb := trans hL hβ
    let T (i u : ZFSet.{u}) := ∀ z ∈ A, z ∈ u ↔ R β i z
    have ht : Definable2 V T := by unfold T; zfdef [hr]
    obtain ⟨U, hu, hg, he⟩ := exists_selector_of_definable hκ hp ht (by
      intro i hi
      have him := trans hκ hi
      have hd : Definable1 V (R β i) := by zfdef [hr]
      exact ⟨_, (mem_powersetIn hA).2 ⟨sep_mem_of_definable hd hA, ZFSet.sep_subset⟩,
        fun _ hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩)
    exact ⟨_, (mem_funsIn hκ hp).2 ⟨hu, hg⟩, he⟩)
  refine ⟨W, hw, fun β hβ i hi z ↦ ?_⟩
  have hu := ((mem_funsIn hκ hp).1 (apply_mem_codomain hf hβ)).2
  have hsub := ((mem_powersetIn hA).1 (apply_mem_codomain hu hi)).2
  exact ⟨fun hz ↦ ⟨hsub hz, (h β hβ i hi z (hsub hz)).1 hz⟩,
    fun hz ↦ (h β hβ i hi z hz.1).2 hz.2⟩

variable {M : CTM.{u}} (J : Vertical M) (D : Memory M.carrier)

/-- The singleton tests give a history of lists in the final extension. -/
theorem tests {G : Set ZFSet.{u}} (hG : IsGeneric J.final G) :
    ∃ W ∈ (M.extend _ hG).carrier, ∀ β ∈ J.frame.L, ∀ i ∈ alephOmegaIn M.carrier, ∀ z,
      z ∈ apply (apply W β) i ↔ z ∈ ZFSet.prod ZFSet.omega rndBinSeqs ∧
        code (aleph1In M.carrier) i z ∈ J.frame.coord (genericSet J.final G) β := by
  let N := (M.extend _ hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hW := hs J.frame.W_mem
  have hd := hs aleph1In_mem
  have hg : genericSet J.final G ∈ N := genericSet_mem_genericExtension _ hG.toIsFilter
  have h0 := empty_mem N
  refine collect (hs alephOmegaIn_mem) (hs J.frame.L_mem) (prod_mem omega_mem rndBinSeqs_mem)
    (R := fun β i z ↦ code (aleph1In M.carrier) i z ∈ J.frame.coord (genericSet J.final G) β) ?_
  let R (β i z : ZFSet.{u}) :=
    code (aleph1In M.carrier) i z ∈ J.frame.W ∧
      ∃ p ∈ genericSet J.final G, ZFSet.pair β (code (aleph1In M.carrier) i z) ∈ p
  have hr : Definable3 N R := by
    unfold R code entry tag
    zfdef
  exact hr.of_iff fun _ _ ↦ by simp only [R, FSFrame.coord, ZFSet.mem_sep]

/-- Every cut has a later full block. -/
theorem history_of_cofinal
    (h : ∀ β ∈ J.frame.L, ∃ γ, ∃ hγ : γ ∈ J.frame.L, β ⊆ γ ∧ Round J D γ hγ)
    (G : Set ZFSet.{u}) (hg : IsGeneric J.final G) :
    ∃ W ∈ (M.extend _ hg).carrier, J.History G (alephOmegaIn M.carrier) W := by
  obtain ⟨W, hw, hu⟩ := tests J hg
  refine ⟨W, hw, fun β hβ hK ↦ ?_⟩
  obtain ⟨γ, hγ, hb, hr⟩ := h β hβ
  have hH : IsGeneric (J.cut hγ) (J.frame.res G γ) :=
    J.frame.iter_generic_restrict J.mem J.func (ZFSet.mem_insert _ _)
      (ZFSet.mem_insert_of_mem _ hγ) (J.frame.L_ord.isTransitive _ hγ) hg
  exact ⟨M.extend _ hH, J.mono hb hK hH, γ, hγ, stage hr hg hH (hu γ hγ)⟩

/-- The initial stage may serve a different purpose. All later stages supply products. -/
theorem history (h : ∀ β, ∀ hβ : β ∈ J.frame.L, β ≠ ∅ → Round J D β hβ)
    (G : Set ZFSet.{u}) (hg : IsGeneric J.final G) :
    ∃ W ∈ (M.extend _ hg).carrier, J.History G (alephOmegaIn M.carrier) W := by
  refine history_of_cofinal J D (fun β hβ ↦ ?_) G hg
  have hlim := isLimitOrdinal_of_isCardinalIn J.frame.L_mem J.regular.1.1 J.regular.1.2.1
  have hγ := hlim.2.2 β hβ
  exact ⟨_, hγ, fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx,
    h _ hγ fun he ↦ ZFSet.notMem_empty β (he ▸ ZFSet.mem_insert _ _)⟩

assert_standard_axioms history

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper
