/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.All
public import TopologyByExample.Forcing.NoNewReals.NameChain
public import TopologyByExample.Forcing.Proper.CountableGeneric

/-!
# The interval assertion for towers of models

Write the assertion using least Boolean covers. This avoids a
separate coding of all the quotient forcings in all the extensions.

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
open NoNewReals (IsChain)

/-- The common master conditions for a collection of models. -/
def masters (P : ForcingPoset V) (T : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∀ K ∈ T, IsNGenericIn V P K p) P.P

/-- Unpack the common master requirement. -/
theorem mem_masters : p ∈ masters P T ↔ p ∈ P.P ∧ ∀ K ∈ T, IsNGenericIn V P K p :=
  ZFSet.mem_sep

/-- The membership relation is definable. -/
theorem def_master (P : ForcingPoset V) :
    Definable2 V fun K p ↦ IsNGenericIn V P K p := by
  exact definable2_isNGenericIn P

/-- The set of master conditions belongs to the model. -/
theorem masters_mem (P : ForcingPoset V) (ht : T ∈ V) : masters P T ∈ V :=
  sep_mem_of_definable (by zfdef [def_master P]) P.P_mem

/-- Masterhood is a regular open property. -/
theorem masters_value (P : ForcingPoset V) (T : ZFSet.{u}) : Value P (masters P T) := by
  refine ⟨ZFSet.sep_subset, ?_, ?_⟩
  · intro p q hl hp
    exact mem_masters.mpr ⟨hl.mem_left, fun K hk ↦ ⟨hl.mem_left,
      fun D hd hs hv r hr ↦ ((mem_masters.mp hp).2 K hk).2 D hd hs hv r (hr.trans hl)⟩⟩
  intro p hp
  obtain ⟨hp', hv⟩ := mem_cover.mp hp
  refine mem_masters.mpr ⟨hp', fun K hk ↦ ⟨hp', fun D hd hs hh r hr ↦ ?_⟩⟩
  obtain ⟨a, ha, q, hq, hqr, hqa⟩ := hv r hr.mem_left hr
  obtain ⟨b, hb, s, hS, hsq, hsb⟩ := ((mem_masters.mp ha).2 K hk).2 D hd hs hh q hqa
  exact ⟨_, hb, _, hS, hsq.trans hqr, hsb⟩

/-- A generic meets the model parts of the dense sets. -/
def Meets (P : ForcingPoset V) (K : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  ∀ D ∈ K, D ⊆ P.P → P.IsDense D → Hit G (D ∩ K)

/-- A collection of lifted models. -/
def Lifts (P : ForcingPoset V) (G : Set ZFSet.{u}) (T T' : ZFSet.{u}) :=
  ∀ x, x ∈ T' ↔ ∃ K ∈ T, x = genericSubmodel P K G

/-- Every condition in the models can be put into a generic which
is generic over all the models, whenever the given prefix already is. -/
def Interval (P Q : ForcingPoset V) (T : ZFSet.{u}) :=
  ∀ p ∈ Q.P, (∀ K ∈ T, p ∈ K) →
    masters P T ∩ shadow P Q p ⊆ cover P Q (masters Q T ∩ shadow Q Q p)

namespace Layout

/-- The interval assertion at an endpoint. The parameter set `X`
is fixed before selecting any tower or any endpoints. -/
def TowerLaw (L : Layout M) (X : ZFSet.{u}) {i} (hi : i ∈ L.δ) :=
  ∀ G, ∀ hg : IsGeneric (L.hor hi) G, ∀ j, ∀ hj : j ∈ L.δ, ∀ hs : j ⊆ i,
    ∀ θ T T', IsChain M.carrier θ T → (∀ K ∈ T, X ⊆ K ∧ i ∈ K ∧ j ∈ K) →
      Lifts (L.hor hi) G T T' → Interval (L.old hg hj hs) (L.order hg) T'

/-- The unchanged master and intersection tests after passing to a later cut. -/
def Transfer (L : Layout M) (X : ZFSet.{u}) {i} (hi : i ∈ L.δ) :=
  ∀ G, ∀ hg : IsGeneric (L.hor hi) G, ∀ j, ∀ hj : j ∈ L.δ, ∀ hs : j ⊆ i,
    ∀ θ K, Model M.carrier θ K → X ⊆ K → i ∈ K → j ∈ K →
      let P := L.old hg hj hs
      let N := genericSubmodel (L.hor hj) K (part (L.hor hj) G)
      let N' := genericSubmodel (L.hor hi) K G
      N ⊆ N' ∧ (∀ p ∈ P.P, p ∈ N' → p ∈ N) ∧
        ∀ p, IsNGenericIn (L.world hg).carrier P N p ↔ IsNGenericIn (L.world hg).carrier P N' p

end Layout

end TopologyByExample.Forcing.CaptureMixed
