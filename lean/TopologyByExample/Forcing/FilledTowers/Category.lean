/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Martin
import TopologyByExample.Forcing.FilledTowers.Permutations
import TopologyByExample.Forcing.TowerAutomorphisms.Category

/-!
# The uniformity of the meagre ideal after a mixed iteration

If tower forcings are used at all stages which are not successors, then in the last model `non(ℳ)`
is larger than `ℵ₁`. For a family of `ℵ₁` sets of natural numbers belongs to an earlier stage, and
two later consecutive permutations of the tower define a meagre set which contains the family.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting PartitionTight Encodable Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {G : Set ZFSet.{u}} {β ζ : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

include hG in
/-- There are infinitely many places at which a permutation takes a value taken earlier by the
preceding permutation. -/
theorem exists_match_lt (ok : D.Ok N.carrier) (ht : IsTower D B) (hζT : ζ ∈ D.T)
    (hβ : D.Prev ζ β) (m : ℕ) :
    ∃ i, m ≤ i ∧ ∃ j, j < i ∧ ∃ y, tow D G ζ i y ∧ tow D G β j y := by
  obtain ⟨f, hf⟩ := exists_perm ok ht hG hβ.1
  have hi := B.index_lt (ok.T_sub hζT)
  have hA := arithClosed_reals (V := St hG hi)
  obtain ⟨Q, hQ, hQf⟩ := exists_ar_pair hA (tow_mem_stage hG ok hi hβ.2.1)
  have h1 : Ar (reals (St hG hi)) fun n : ℕ ↦ Q (n.unpair.2, n.unpair.1) := by
    arith hA [hQ, Primrec.unpair]
  obtain ⟨i, hi, y, hy, hlt⟩ := exists_small hG ok ht hζT hβ (g := f.symm) (by
    refine mem_of_ar (h1.of_iff fun n ↦ ?_)
    rw [hQf, hf]
    exact ⟨fun h ↦ h ▸ f.symm_apply_apply _, fun h ↦ h ▸ f.apply_symm_apply _⟩) m
  exact ⟨i, hi, _, hlt, y, hy, (hf _ _).mpr (f.apply_symm_apply y)⟩

/-- **The uniformity of the meagre ideal.** In the last model each set of `ℵ₁` elements of Cantor
space is meagre. -/
theorem not_meagreUniformity (hT : D.T = limitStages N.carrier) (ok : D.Ok N.carrier)
    (hD : D.Full N.carrier) (ht : IsTower D B) :
    ¬ MeagreUniformityEqAleph1In (N.extend _ hG).carrier := by
  refine not_meagreUniformity_of_matches hG (tow D G)
    (exists_definable_tow ok B.index_top hG) fun α hα ↦ ?_
  obtain ⟨ζ, hζT, β, hαβ, hβ⟩ := exists_prev_above hT hα
  have hβ' := ok.T_sub hβ.1
  refine ⟨β, hβ', ζ, ok.T_sub hζT, exists_match_lt hG ok ht hζT hβ, fun S hS ↦
    coherent hG ok hD ht hβ.1 hζT hβ.2.1 ?_⟩
  exact st_mono hG (B.index_succ hβ') (B.index_succ hα)
    (fun z hz ↦ ZFSet.mem_insert_of_mem _ <| (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hαβ)
      ((B.index_ordinal (B.index_lt hβ')).isTransitive _ hαβ ·)) hS

/-- The free stages need not themselves add Cohen reals. -/
theorem not_meagreCovering (hT : D.T = limitStages N.carrier)
    (ok : D.Ok N.carrier) (ht : IsTower D B) :
    ¬ MeagreCoveringEqAleph1In (N.extend _ hG).carrier := by
  apply not_meagreCovering_of_cohen hG
  intro γ hγ
  obtain ⟨ζ, hζT, β, hγβ, hβ⟩ := exists_prev_above hT hγ
  have hζ := ok.T_sub hζT
  have hi := B.index_lt hζ
  obtain ⟨_, hh⟩ := exists_perm ok ht hG hζT
  refine ⟨ζ, hi, (B.index_ordinal hi).isTransitive _ hβ.2.1 hγβ, ?_⟩
  exact hasCohen_of_stems (tow_mem_stage hG ok hi hβ.2.1)
    (tow_mem_reals ok B.index_top hG (trans aleph2In_mem (ok.T_sub hβ.1)))
    (tow_mem_reals ok B.index_top hG (trans aleph2In_mem hζ))
    (fun _ _ _ h₁ h₂ ↦ ((hh _ _).mp h₁).symm.trans ((hh _ _).mp h₂))
    (exists_stem hG ok ht hζT hβ)

end TopologyByExample.Forcing.MixedTower
