/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart04

/-!
# A weak point with dismantlable complement

Suppose both the strict upper set of a point and the subspace obtained by deleting
the point are dismantlable. The deletion preserves the homotopy type
of the order complex and leaves a contractible realization. All nine weak
homotopy coordinates then agree with those of a point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology Set
open TopologyByExample.McCord.Realization

namespace TopologyByExample.FinitePoset

theorem HomotopyValues.Agrees.of_weakComparison {v : HomotopyValues}
    {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (h : v.Agrees Z) (e : WeakComparison Z Y) : v.Agrees Y where
  simplyConnected := e.simplyConnectedSpace_iff.symm.trans h.simplyConnected
  aspherical := e.asphericalSpace_iff.symm.trans h.aspherical
  abelianFundamentalGroup := e.abelianFundamentalGroupSpace_iff.symm.trans h.abelianFundamentalGroup
  finiteFundamentalGroup := e.finiteFundamentalGroupSpace_iff.symm.trans h.finiteFundamentalGroup
  torsionFreeFundamentalGroup :=
    e.torsionFreeFundamentalGroupSpace_iff.symm.trans h.torsionFreeFundamentalGroup
  acyclic := e.acyclicSpace_iff.symm.trans h.acyclic
  rationallyAcyclic := e.rationallyAcyclicSpace_iff.symm.trans h.rationallyAcyclic
  torsionFreeHomology := e.torsionFreeHomologySpace_iff.symm.trans h.torsionFreeHomology
  trivialFirstHomology := e.trivialFirstHomologySpace_iff.symm.trans h.trivialFirstHomology

namespace Code

variable {c : Code}

theorem contractible_mask_realization {ups : List ℕ} (hu : c.upsOK ups = true)
    {s : Set c.Space} {m : ℕ} (hs : ∀ x : c.Space, x ∈ c.maskSet m ↔ x ∈ s)
    (y : c.Space) {steps : List (ℕ × ℕ)}
    (h : c.checkDismantle ups m steps (2 ^ y.val) = true) :
    ContractibleSpace (OfFinite s) := by
  have hd := dismantles_of_checkDismantle hu _ _ _ h
  rw [maskSet_two_pow] at hd
  have hset : (↑(c.maskSet m) : Set c.Space) = s := Set.ext hs
  subst s
  have := hd.contractibleSpace
  have : ContractibleSpace (WithUpperSet ↥(c.maskSet m)) :=
    (Homeomorph.contractibleSpace_iff
      (homeomorphOfOrderEquiv WithUpperSet.toUpperSet (fun _ _ ↦ Iff.rfl))).mp this
  let : Fintype ↥(c.maskSet m) := Fintype.ofFinite _
  exact contractibleSpace_of_upperSet

theorem agrees_of_weak_point
    (x : c.Space) (hupper : ContractibleSpace (OfFinite (Ioi x)))
    (hrest : ContractibleSpace (OfFinite ↑(({x} : Set c.Space)ᶜ))) :
    HomotopyValues.contractible.Agrees c.Space := by
  have : ContractibleSpace (OfFinite c.Space) :=
    (CWComplexes.contractibleSpace_iff_of_homotopyEquiv
      (homotopyEquivDeleteOfContractibleUpper x hupper)).mpr hrest
  let : Fintype c.Space := Fintype.ofFinite _
  exact ((HomotopyValues.agrees_contractible (OfFinite c.Space)).of_weakComparison
    (weakComparison (α := c.Space))).of_homeomorph
      (homeomorphOfOrderEquiv WithUpperSet.toUpperSet (fun _ _ ↦ Iff.rfl))

end Code

end TopologyByExample.FinitePoset
