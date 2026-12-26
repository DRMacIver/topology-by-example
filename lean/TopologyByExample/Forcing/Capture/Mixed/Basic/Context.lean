/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Interval
public import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# Parameters for elementary models along the horizontal system

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ κ : ZFSet.{u}}

open PPointLimit

variable {θ : ZFSet.{u}}

namespace Layout

variable {L : Layout M}

/-- The lift of a countable model to the current cut. -/
abbrev view (L : Layout M) {hi : i ∈ L.δ} {G : Set ZFSet.{u}}
    (_ : IsGeneric (L.hor hi) G) (K : ZFSet.{u}) :=
  genericSubmodel (L.hor hi) K G

/-- The parameters and size bounds needed in the vertical arguments. -/
structure Context (L : Layout M) (X : ZFSet.{u}) : Prop where
  /-- The parameter set is internal. -/
  mem : X ∈ M.carrier
  /-- There are just countably many parameters. -/
  countable : IsCountableIn M.carrier X
  /-- All horizontal cuts are ccc. -/
  ccc : ∀ {i} (hi : i ∈ L.δ), HasCCC M.carrier (L.hor hi)
  /-- Lifts are elementary. -/
  model : ∀ {i} {hi : i ∈ L.δ} {G} (hg : IsGeneric (L.hor hi) G) {θ K},
    Model M.carrier θ K → X ⊆ K → i ∈ K →
    Model (L.world hg).carrier θ (L.view hg K)
  /-- The lift contains the original model as a subset. -/
  sub : ∀ {i} {hi : i ∈ L.δ} {G} (hg : IsGeneric (L.hor hi) G) {θ K},
    Model M.carrier θ K → X ⊆ K → i ∈ K → K ⊆ L.view hg K
  /-- The binary relations and their power set are small enough. -/
  pairs : ∀ {i} {hi : i ∈ L.δ} {G} (hg : IsGeneric (L.hor hi) G) {θ K},
    Model M.carrier θ K → X ⊆ K → i ∈ K →
    binPairs (L.world hg).carrier ∈ L.view hg K ∧
      powersetIn (L.world hg).carrier (binPairs (L.world hg).carrier) ∈
        heredCardLtIn (L.world hg).carrier θ
  /-- Order data, including names for successors already formed here. -/
  data : ∀ {i} {hi : i ∈ L.δ} {G} (hg : IsGeneric (L.hor hi) G) {θ K},
    Model M.carrier θ K → X ⊆ K → i ∈ K →
    ∀ {j}, j ∈ L.δ → j ∈ K → j ⊆ insert i i →
    ∀ {P : ForcingPoset (L.world hg).carrier}, L.Live G j P →
    P.P ∈ L.view hg K ∧ P.le ∈ L.view hg K ∧ P.one ∈ L.view hg K ∧
      powersetIn (L.world hg).carrier P.P ∈ heredCardLtIn (L.world hg).carrier θ
  /-- The horizontal orders at model cuts belong to the model. -/
  horizontal : ∀ {θ K}, Model M.carrier θ K → X ⊆ K → ∀ {i} (hi : i ∈ L.δ), i ∈ K →
    (L.hor hi).P ∈ K ∧ (L.hor hi).le ∈ K ∧ (L.hor hi).one ∈ K ∧
      powersetIn M.carrier (L.hor hi).P ∈ heredCardLtIn M.carrier θ
  /-- The tables of codes are parameters. -/
  tables : ∀ {K}, X ⊆ K → L.δ ∈ K ∧ L.E ∈ K ∧ L.T ∈ K ∧ L.names ∈ K

/-- The model conditions and all dense traces at a long limit, in
the universe of the supremum of the model cuts. -/
def Bounded (L : Layout M) (X : ZFSet.{u}) {i} (hi : i ∈ L.δ) :=
  ∀ G, ∀ hg : IsGeneric (L.hor hi) G, Limit i → ¬Short (L.world hg).carrier i →
    ∀ θ K, Model M.carrier θ K → X ⊆ K → i ∈ K →
    ∀ j, ∀ hj : j ∈ L.δ, ∀ hs : j ⊆ i, K ∩ i ⊆ j →
      let N := L.view hg K
      let P := L.order hg
      let U := L.old hg hj hs
      let W := (L.world ((L.cut hj hi hs).generic hg)).carrier
      P.P ∩ N ∈ W ∧ P.P ∩ N ⊆ U.P ∧
      ∃ Z ∈ W, IsCountableIn W Z ∧
        ∀ z, z ∈ Z ↔ ∃ D ∈ N, D ⊆ P.P ∧ P.IsDense D ∧ z = D ∩ N

/-- The corresponding transfer for the successor order, which is
already constructed before the last horizontal step. -/
def TransferNext (L : Layout M) (X : ZFSet.{u}) {j} (hj : j ∈ L.δ)
    (hi : insert j j ∈ L.δ) :=
  ∀ G, ∀ hg : IsGeneric (L.hor hi) G, ∀ θ K, Model M.carrier θ K → X ⊆ K →
    insert j j ∈ K → j ∈ K →
      let P := L.order hg
      let N := genericSubmodel (L.hor hj) K (part (L.hor hj) G)
      let N' := genericSubmodel (L.hor hi) K G
      (∀ p ∈ P.P, p ∈ N' → p ∈ N) ∧
        ∀ p, IsNGenericIn (L.world hg).carrier P N p → IsNGenericIn (L.world hg).carrier P N' p

end Layout

end TopologyByExample.Forcing.CaptureMixed
