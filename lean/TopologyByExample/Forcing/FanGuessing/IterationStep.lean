/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuessing.Iteration
public import TopologyByExample.Forcing.FanGuessing.Predictive

/-!
# Iterations as predictive extensions

A countable support iteration of length `ω₂` over a model of CH is a predictive extension, if its
iterands satisfy the isomorphism condition, its coordinates read functions which can be moved, and
it has the Laver property. This is the theorem on predictions in a form which can be used for a
further step after the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel StageReflect ProperIteration MillerReflect
open PPointLimit LaverHitting.Successor Unpredictable Runs DiamondModels

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {B Sh : ZFSet.{u}}

/-- **An iteration is a predictive extension.** -/
theorem predictiveExtension_iteration (hG : IsGeneric (full S) G) (hAll : AllPic S)
    (hCH : CHIn M.carrier) (hI : Invariant S ∅) (hS : SubsetsOf S B) (hB : B ∈ M.carrier)
    (hBc : IsCountableIn M.carrier B) (hSh : Sh ∈ M.carrier)
    (hread : ∀ A, IsGeneric (full S) A → ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega,
      ∃ l ∈ ZFSet.omega, DiamondModels.Reads Sh (coord A γ) n l ∧
        ∀ l' ∈ ZFSet.omega, DiamondModels.Reads Sh (coord A γ) n l' → l' = l)
    (hloc : ProperPreservation.Localizes M.carrier M.carrier (finalModel hG).carrier)
    (hground : ∀ D ∈ (finalModel hG).carrier, (∀ a ∈ ZFSet.omega, ∀ s ∈ finSeqs ZFSet.omega,
      ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair a t ∈ D ∧ s ⊆ t) →
        ∃ c ∈ M.carrier, ZFSet.IsFunc ZFSet.omega ZFSet.omega c ∧
          ∀ a ∈ ZFSet.omega, ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair a s ∈ D ∧ s ⊆ c)
    (hcan : ∀ Λ I, IsTable M.carrier Λ I → CanRead S B Sh Λ I G) :
    PredictiveExtension M.carrier (finalModel hG).carrier where
  subset := ground_subset hG
  aleph1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  ch := hCH
  localizes := hloc
  ground := hground
  predicts Y hY hYi F hF K hK ps hps hex := by
    obtain ⟨Λ, I, hT⟩ := exists_table hCH
    exact exists_predicting hG hAll hCH hI hS hB hBc hSh hread hT hloc (hcan Λ I hT) hY hYi hF hK
      hps hex

end TopologyByExample.Forcing.Capturing
