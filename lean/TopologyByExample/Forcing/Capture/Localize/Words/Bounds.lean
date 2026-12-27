/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Names
public import TopologyByExample.Forcing.Capture.Localize.Words.Pure

/-!
# Bounds for discrepancies and for actual words

Separate the exact bound on changes of a pure answer, for a fixed
pattern, from the eventual bound on the word in a generic extension.
The latter bound does not depend on a choice of pattern, condition
or tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- The lower word is the pure projection of the upper one. -/
structure Projects (I : C.Iter f i) (J : C.Iter f j) (s X m H E F : ZFSet.{u}) : Prop where
  /-- The projected word is a Borel name. -/
  names : Names I.poset X m H F
  /-- Each letter gives the corresponding pure answer. -/
  iff : ∀ G, IsGeneric I.poset G → ∀ t ∈ tuples M.carrier X m, ∀ a ∈ H,
    Happens (apply F a) G t ↔ Answer J i s (apply E a) G t

/-- Outside the list every actual answer is already a prefix answer. -/
def Safe (I : C.Iter f i) (J : C.Iter f j) (H E F L t p : ZFSet.{u}) :=
  ∀ a ∈ H, a ∉ L → ∀ q ∈ J.poset.P, J.poset.Le q p → At (apply E a) q t →
    CaptureEvents.Forces I.poset (apply F a) (restrict q i) t

/-- One matching condition for each tuple, enforcing every coordinate of
the bound without strengthening the prefix. -/
def Exact (I : C.Iter f i) (J : C.Iter f j) (s T H E F L : ZFSet.{u}) :=
  ∀ t ∈ T, ∃ p ∈ J.poset.P, restrict p i = ∅ ∧ Matches i j s p C.indices ∧ Safe I J H E F L t p

/-- Exact localization along a segment, for patterns in any extension
having the same countable subsets of old sets. -/
def Strong (I : C.Iter f i) (J : C.Iter f j) (X : ZFSet.{u}) :=
  ∀ (N : Set ZFSet.{u}) [TransitiveModel N], FixedCounts M.carrier N →
    ∀ s ∈ N, C.Pattern i s → ∀ m ∈ ZFSet.omega, ∀ c, Budget M.carrier c →
    ∀ Y H, Alphabet M.carrier Y H → ∀ E, Names J.poset X m H E →
    ∀ F, Projects I J s X m H E F →
      ∃ L, Slim M.carrier Y c L ∧ Exact I J s (tuples M.carrier X m) H E F L

/-- Every pattern gives a word at the lower cut. -/
def HasProjection (I : C.Iter f i) (J : C.Iter f j) (X : ZFSet.{u}) :=
  ∀ (N : Set ZFSet.{u}) [TransitiveModel N], FixedCounts M.carrier N →
    ∀ s ∈ N, C.Pattern i s → ∀ m ∈ ZFSet.omega, ∀ Y H, Alphabet M.carrier Y H →
    ∀ E, Names J.poset X m H E → ∃ F, Projects I J s X m H E F

/-- An eventual ground bound for the word in every generic. -/
def Global (J : C.Iter f j) (X : ZFSet.{u}) :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ c, Budget M.carrier c → ∀ Y H, Alphabet M.carrier Y H →
    ∀ E, Names J.poset X m H E → ∃ L, Slim M.carrier Y c L ∧
      ∀ G, IsGeneric J.poset G → ∀ t ∈ tuples M.carrier X m,
        ∀ᶠ n in Filter.atTop, ∀ y, ZFSet.pair (zfNat n) y ∈ H →
          Happens (apply E (ZFSet.pair (zfNat n) y)) G t → ZFSet.pair (zfNat n) y ∈ L

end TopologyByExample.Forcing.CaptureWords
