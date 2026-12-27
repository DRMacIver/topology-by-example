/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Context
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Window

/-!
# A model with auxiliary models at its cuts

All parameters are chosen in the original ground model. Each
auxiliary model contains the base model and the part of the tower
strictly below its own index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

/-- An elementary model with an associated tower of auxiliary models. -/
structure Bundle (Λ : Layout M) (X θ θ' K n : ZFSet.{u}) : Prop where
  base : Λ.Context X
  model : Model M.carrier θ K
  sub : X ⊆ K
  tower : Tower M.carrier θ' Λ.δ (insert K X) K n

namespace Bundle

variable (h : Bundle Λ X θ θ' K n)

include h

/-- All model cuts are in the domain of the tower. -/
theorem entry (hi : i ∈ Λ.δ) (hk : i ∈ K) : ZFSet.pair i (apply n i) ∈ n :=
  pair_apply_mem h.tower.func ((h.tower.dom_iff i).mpr ⟨hk, ZFSet.mem_insert_of_mem _ hi⟩)

/-- The model at a cut is elementary. -/
theorem aux (hi : i ∈ Λ.δ) (hk : i ∈ K) : Model M.carrier θ' (apply n i) :=
  h.tower.model _ _ (h.entry hi hk)

/-- The base model is a member of each auxiliary model. -/
theorem mem (hi : i ∈ Λ.δ) (hk : i ∈ K) : K ∈ apply n i :=
  h.tower.sub _ _ (h.entry hi hk) (ZFSet.mem_insert _ _)

/-- Every member of the base model is in every auxiliary model. -/
theorem subset (hi : i ∈ Λ.δ) (hk : i ∈ K) : K ⊆ apply n i :=
  (h.aux hi hk).countable_subset (h.mem hi hk) h.model.elem.2.1

/-- All parameters belong to every auxiliary model. -/
theorem params (hi : i ∈ Λ.δ) (hk : i ∈ K) : X ⊆ apply n i :=
  fun _ hx ↦ h.subset hi hk (h.sub hx)

/-- Every member of the indicated segment contains all parameters
and all elements of the base model. -/
theorem member (hn : N ∈ seg n a i) : X ⊆ N ∧ K ⊆ N := by
  obtain ⟨j, -, -, hj⟩ := mem_seg.mp hn
  have hs := h.tower.subset_model h.model.elem.2.1 (ZFSet.mem_insert _ _) hj
  exact ⟨fun _ hx ↦ hs (h.sub hx), hs⟩

/-- The segment is a coherent chain. -/
theorem chain (ha : a ∈ K) (hi : i ∈ Λ.δ) :
    NoNewReals.IsChain M.carrier θ' (seg n a i) :=
  h.tower.isChain Λ.ord h.model.elem.2.1 (ZFSet.mem_insert _ _) ha
    (ZFSet.mem_insert_of_mem _ hi) (trans Λ.mem hi)

/-- The lifted model at the endpoint. -/
theorem lift_aux {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hk : i ∈ K) :
    Model (Λ.world hg).carrier θ' (Λ.view hg (apply n i)) :=
  h.base.model hg (h.aux hi hk) (h.params hi hk) (h.subset hi hk hk)

/-- Base model lifted at the indicated cut. -/
theorem lift_model {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hk : i ∈ K) :
    Model (Λ.world hg).carrier θ (Λ.view hg K) :=
  h.base.model hg h.model h.sub hk

/-- The lifted base model belongs to the lifted auxiliary model. -/
theorem lift_mem {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hk : i ∈ K) :
    Λ.view hg K ∈ Λ.view hg (apply n i) := by
  obtain ⟨hp, -, ho, -⟩ :=
    h.base.horizontal (h.aux hi hk) (h.params hi hk) hi (h.subset hi hk hk)
  exact view_mem _ hg.one_mem (h.aux hi hk) hp ho (h.mem hi hk)

/-- All lifted base model members are available at the outer level. -/
theorem lift_subset {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hk : i ∈ K) :
    Λ.view hg K ⊆ Λ.view hg (apply n i) :=
  view_mono _ hg.one_mem (h.subset hi hk)

/-- The lifted earlier segment belongs to the auxiliary model at the endpoint. -/
theorem lift_segment {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hk : i ∈ K)
    (ha : a ∈ K) : window (Λ.hor hi) G n a i ∈ Λ.view hg (apply n i) := by
  obtain ⟨hp, -, ho, -⟩ :=
    h.base.horizontal (h.aux hi hk) (h.params hi hk) hi (h.subset hi hk hk)
  exact family_mem hg (h.aux hi hk) hp ho
    (seg_mem (h.aux hi hk) (h.subset hi hk ha) (h.tower.part _ _ (h.entry hi hk)))
    (h.chain ha hi).countable

/-- The first model of the remaining segment is among the master requirements. -/
theorem first {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hk : i ∈ K)
    (hij : i ∈ j) : Λ.view hg (apply n i) ∈ window (Λ.hor hi) G n i j :=
  (lifts_family _ _ _ _).mpr ⟨_, mem_seg.mpr ⟨_, hij, fun _ hx ↦ hx, h.entry hi hk⟩, rfl⟩

/-- It is the least model in the lifted remaining segment. -/
theorem least {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G) (hk : i ∈ K)
    (hn : N ∈ window (Λ.hor hi) G n i j) : Λ.view hg (apply n i) ⊆ N := by
  obtain ⟨N', hn', rfl⟩ := (lifts_family _ _ _ _).mp hn
  obtain ⟨k, -, hs, he⟩ := mem_seg.mp hn'
  exact view_mono _ hg.one_mem (h.tower.mono Λ.ord (h.entry hi hk) he hs)

end Bundle

end TopologyByExample.Forcing.CaptureNoNew
