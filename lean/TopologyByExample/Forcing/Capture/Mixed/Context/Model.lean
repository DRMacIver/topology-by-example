/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Height
public import TopologyByExample.Forcing.Capture.Mixed.Context.Table
public import TopologyByExample.Forcing.PPoint.LimitMaster

/-!
# An elementary model with the data of a forcing order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- Closure and size hypotheses for working with the forcing relation
inside the elementary submodel. -/
structure Knows (P : ForcingPoset V) (θ K : ZFSet.{u}) : Prop extends Model V θ K where
  /-- The conditions belong to the model. -/
  points : P.P ∈ K
  /-- The order relation belongs to the model. -/
  order : P.le ∈ K
  /-- The top condition belongs to the model. -/
  top : P.one ∈ K
  /-- Subsets of the forcing form a small enough set. -/
  pow : powersetIn V P.P ∈ heredCardLtIn V θ

/-- Every condition of a ccc forcing is a master condition. -/
theorem ccc_master (hc : HasCCC V P) (hk : Model V θ K) (hp : P.P ∈ K)
    (hl : P.le ∈ K) (hq : q ∈ P.P) : IsNGenericIn V P K q := by
  refine ⟨hq, fun D hd hs hh r hr ↦ ?_⟩
  obtain ⟨A, ha, hm, hd'⟩ := elemSubmodel_exists_maxAntichain_in hk.mem hk.regular
    hk.elem.2.2 P hp hl hd hs hh
  obtain ⟨a, haa, hv⟩ := hm.2 r hr.mem_left
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hd' haa,
    hk.countable_subset ha (hc _ (hk.trans ha) hm.1) haa⟩, hv⟩

namespace Knows

variable {P : ForcingPoset M.carrier} (h : Knows P θ K)
include h

/-- Every old parameter occurs in the lift. -/
theorem sub (hg : IsGeneric P G) : K ⊆ genericSubmodel P K G :=
  fun _ hx ↦ (mem_genericSubmodel_iff P hg.one_mem).mpr
    ⟨_, h.toModel.check_mem h.top hx, isName_check P.one_mem_P _, val_check hg.one_mem _⟩

/-- At a master generic the lift acquires no new elements of any old
set in the model. -/
theorem ground (hg : IsGeneric P G) (hm : IsNGenericIn M.carrier P K p) (hp : p ∈ G)
    (ha : A ∈ K) (hx : x ∈ genericSubmodel P K G) (hxa : x ∈ A) : x ∈ K := by
  obtain ⟨a, hka, hn, rfl⟩ := (mem_genericSubmodel_iff P hg.one_mem).mp hx
  exact genericSubmodel_val_mem_ground M P h.mem h.regular h.toModel.omega h.pow h.elem
    h.points h.order h.top ha hka hn hm hg hp hxa

/-- A ccc lift is elementary. -/
theorem lift (hc : HasCCC M.carrier P) (hg : IsGeneric P G) :
    Model (M.extend P hg).carrier θ (genericSubmodel P K G) :=
  NoNewReals.model_extend hg (ccc_aleph1In_eq M P hc hg) h.toModel h.points h.order h.pow
    (ccc_master hc h.toModel h.points h.order P.one_mem_P) hg.one_mem

/-- Specialisation of the old-set property to a ccc forcing. -/
theorem old (hc : HasCCC M.carrier P) (hg : IsGeneric P G) (ha : A ∈ K)
    (hx : x ∈ genericSubmodel P K G) (hxa : x ∈ A) : x ∈ K :=
  h.ground hg (ccc_master hc h.toModel h.points h.order P.one_mem_P) hg.one_mem ha hx hxa

end Knows

/-- Forming a model containing the vertical data in a horizontal extension. -/
theorem vertical_data {L : Layout M} (h : Height L α) {hi : i ∈ L.δ}
    (hg : IsGeneric (L.hor hi) G) (hk : Model M.carrier θ K) (hn : L.names ∈ K)
    (hm : Model (L.world hg).carrier θ (L.view hg K))
    (hb : bound (L.world hg).carrier α ∈ L.view hg K)
    (hj : j ∈ L.δ) (hjk : j ∈ K) (hs : j ⊆ insert i i)
    {P : ForcingPoset (L.world hg).carrier} (hp : L.Live G j P) :
    Knows P θ (L.view hg K) := by
  have hc : L.code j ∈ K := L.name_at hj ▸ model_apply hk hn hjk
  have hv := (mem_genericSubmodel_iff _ hg.one_mem).mpr
    ⟨_, hc, L.name_before hi hj hs, hp.code⟩
  obtain ⟨h₁, h₂, h₃⟩ := model_record hm hv
  exact ⟨hm, h₁, h₂, h₃,
    hm.hered (model_power hm h₁ hb (power_sub P.P_mem
      (subset_genericExtension _ hg.one_mem h.mem) h.ord (h.vertical hj hp)))⟩

end TopologyByExample.Forcing.CaptureMixed
