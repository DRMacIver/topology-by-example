/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Holes
public import TopologyByExample.Forcing.Cichon.InternalCategory.Values
public import TopologyByExample.Forcing.Cichon.Families.Collection

/-!
# Pulling closed nowhere dense sets back to Baire space

The preimage of a binary tree body is an internal meagre set. The same
bound on cardinality holds for the whole family of preimages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet

/-- A Baire point is linked to an internal point in the body of T. -/
def Body (N : Set ZFSet.{u}) [TransitiveModel N] (T f : ZFSet.{u}) : Prop :=
  ∃ y ∈ cantorRealsIn N, Links f y ∧ InTreeBody y T

/-- The internal Baire inverse image of the closed set. -/
def pull (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Body N T) (omegaFunsIn N)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T f y D K : ZFSet.{u}}

theorem body_definable (hc : chart id encode ∈ N) : Definable2 N (Body N) := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hl := along_definable hc
  have hp : Definable2 N InTreeBody := DefinablePred.ball_const ht rndBinSeqs_mem
    ((Delta0Pred.subset ht hn 0 1).toDefinable.imp (DefinablePred.mem hn 0 2))
  exact DefinablePred.bex_const ht cantorRealsIn_mem
    ((hl.reindex (fun | 0 => 2 | _ => 0)).and hp)

theorem mem_pull (hf : f ∈ omegaFunsIn N) (hy : y ∈ cantorRealsIn N) (hl : Links f y)
    (ht : InTreeBody y T) : f ∈ pull N T :=
  mem_sep.mpr ⟨hf, y, hy, hl, ht⟩

theorem pull_meagre (hh : holeChart ∈ N) (hT : T ∈ N) (hd : IsNowhereDenseTree T) :
    MeagreIn N (pull N T) := by
  obtain ⟨a, ha, he, hm⟩ := code_of_tree hh hT hd
  refine ⟨sep_subset, a, ha, fun f hf x hx => ?_⟩
  obtain ⟨_, y, _, hl, ht⟩ := mem_sep.mp hf
  exact ⟨he, hm f y hl ht x hx⟩

theorem pull_family (hc : chart id encode ∈ N) (hh : holeChart ∈ N)
    (hK : K ∈ N) (hs : Small N K D) (hd : ∀ T ∈ D, IsNowhereDenseTree T) :
    ∃ F, Small N K F ∧ (∀ S ∈ F, MeagreIn N S) ∧ ∀ T ∈ D, pull N T ∈ F := by
  obtain ⟨F, hf, he⟩ := hs.collect hK omegaFunsIn_mem (body_definable hc)
  refine ⟨F, hf, fun S hS => ?_, fun T hT => (he _).mpr ⟨T, hT, rfl⟩⟩
  obtain ⟨T, hT, rfl⟩ := (he S).mp hS
  exact pull_meagre hh (TransitiveModel.trans hs.1 hT) (hd T hT)

end TopologyByExample.Forcing.Reflection.Cantor
