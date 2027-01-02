/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.AgreementSequences
public import TopologyByExample.Forcing.Logic.Statement
public import TopologyByExample.Forcing.Internal.RelabelSequences
public import TopologyByExample.Forcing.Internal.RelabelFamilies

/-!
# Model comparison for topological principles

Each principle tests a single space and quantifies over all spaces.
For a fixed space below the sequence cutoff the test gives the same
answer in both models. A global principle may still change because
the upper model has more spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

theorem _root_.TopologyByExample.Forcing.Relabel.small {M : Set ZFSet.{u}} [TransitiveZF M]
    {X : ZFSet.{u}} (e : Relabel M X) : Small M (e.image X) ↔ Small M X :=
  e.injection (powersetIn_mem omega_mem)

/-- The local test of a global principle. Its correctness theorem uses
exactly the same carrier and open sets in both models. -/
structure SpaceLaw (P : ZFProperty.{u}) where
  /-- Evaluate this principle on one carrier and its topology. -/
  test : (M : Set ZFSet.{u}) → [TransitiveZF M] → ZFSet.{u} → ZFSet.{u} → Prop
  spec : ∀ M [TransitiveZF M], P M ↔ ForSpaces M (test M)
  agrees : ∀ {M N} [TransitiveZF M] [TransitiveZF N] {e : Agreement M N} {X τ},
    e.OnSpace X τ → e.Bounded (powersetIn M X) → IsTopology M X τ →
      (test N X τ ↔ test M X τ)
  invariant : ∀ {M} [TransitiveZF M] {X τ} (e : Relabel M X),
    τ ∈ powersetIn M (powersetIn M X) → (test M (e.image X) (e.family τ) ↔ test M X τ)

/-- The local test of T and its preservation under agreement. -/
def T.law : SpaceLaw.{u} T where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.compact, h.small, h.seqCompact]
  invariant e h := by
    rw [e.compact h, e.hausdorff h, e.small, e.seqCompact h]

/-- The local test of A and its preservation under agreement. -/
def A.law : SpaceLaw.{u} A where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.compact, h.tight, h.sequential]
  invariant e h := by
    rw [e.compact h, e.hausdorff h, e.tight h, e.sequential h]

/-- The local test of V and its preservation under agreement. -/
def V.law : SpaceLaw.{u} V where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.compact, h.separable, h.seqCompact, h.small]
  invariant e h := by
    rw [e.compact h, e.hausdorff h, e.separable h, e.seqCompact h, e.small]

/-- The local test of K and its preservation under agreement. -/
def K.law : SpaceLaw.{u} K where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.compact, h.hereditary, h.perfectlyNormal]
  invariant e h := by
    rw [e.compact h, e.hausdorff h, e.hereditary h, e.perfectlyNormal h]

/-- The local test of L and its preservation under agreement. -/
def L.law : SpaceLaw.{u} L where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.compact, h.perfectlyNormal, h.separable]
  invariant e h := by
    rw [e.compact h, e.hausdorff h, e.perfectlyNormal h, e.separable h]

/-- The local test of N and its preservation under agreement. -/
def N.law : SpaceLaw.{u} N where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.perfectlyNormal, h.countablyCompact, h.compact]
  invariant e h := by
    rw [e.perfectlyNormal h, e.countablyCompact h, e.compact h]

/-- The local test of B and its preservation under agreement. -/
def B.law : SpaceLaw.{u} B where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.compact, h.completelyNormal, h.seqCompact]
  invariant e h := by
    rw [e.compact h, e.hausdorff h, e.completelyNormal h, e.seqCompact h]

/-- The local test of J and its preservation under agreement. -/
def J.law : SpaceLaw.{u} J where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.compact, h.separable, h.completelyNormal, h.tight]
  invariant e h := by
    rw [e.compact h, e.hausdorff h, e.separable h, e.completelyNormal h, e.tight h]

/-- The local test of Al and its preservation under agreement. -/
def Al.law : SpaceLaw.{u} Al where
  test := _
  spec _ _ := Iff.rfl
  agrees h _ _ := by simp only [h.alphaTwo, h.alphaOne]
  invariant e h := by
    rw [e.alphaTwo h, e.alphaOne h]

/-- The local test of F and its preservation under agreement. -/
def F.law : SpaceLaw.{u} F where
  test := _
  spec _ _ := Iff.rfl
  agrees {_ _} _ _ {e} {_ _} h _ _ := by
    rw [h.normal, h.firstCountable, h.carrier.powerset, e.aleph1]
    refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
      forall₂_congr fun D hd ↦ ?_
    rw [(h.carrier.part hd).injection aleph1In_mem, h.expansion hd]
  invariant e h := by
    rw [e.normal h, e.t1 h, e.firstCountable h, e.forall_power]
    refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
      forall₂_congr fun D hd ↦ ?_
    rw [e.complement_open h hd, e.discrete h hd, e.expansion h hd]
    exact imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
      imp_congr ((e.part hd).injection aleph1In_mem) Iff.rfl

/-- The local test of I and its preservation under agreement. -/
def I.law : SpaceLaw.{u} I where
  test := _
  spec _ _ := Iff.rfl
  agrees {_ _} _ _ {e} {_ _} h _ _ := by
    simp only [e.finite h.carrier.mem, h.compact, e.naturals.functions h.carrier.mem,
      e.betaSequence, h.piCharacter, h.nontrivial]
  invariant e h := by
    rw [e.finite, e.compact h, e.hausdorff h, e.exists_sequences, e.exists_image,
      e.nontrivial h]
    refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
    exact or_congr (exists_congr fun _ ↦ and_congr_right fun hf ↦ e.betaSequence h hf)
      (or_congr (exists_congr fun _ ↦ and_congr_right fun hx ↦ e.piCharacter h hx) Iff.rfl)

end TopologyByExample.Forcing.Internal
