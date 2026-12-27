/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Interval
public import TopologyByExample.Forcing.Capture.Mixed.Context.Model
public import TopologyByExample.Forcing.NoNewReals.Eval

/-!
# Lifts of models and chains through the horizontal forcing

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

/-- The generic filter itself is in the lifted model. -/
theorem Knows.filter {P : ForcingPoset M.carrier} (hk : Knows P θ K) (hg : IsGeneric P G) :
    genericSet P G ∈ genericSubmodel P K G :=
  (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_,
    NoNewReals.gDot_mem_model hk.toModel hk.top hk.points, isName_gDot P.one_mem_P,
    val_gDot hg.toIsFilter⟩

/-- On any fixed set of names, evaluation is available in the lift. -/
theorem Knows.evaluation {P : ForcingPoset M.carrier} (hk : Knows P θ K)
    (hg : IsGeneric P G) (ha : A ∈ K) (hn : ∀ x ∈ A, IsName P.P x) :
    ∃ E ∈ genericSubmodel P K G, ∀ x ∈ A, ∀ y, ZFSet.pair x y ∈ E ↔ val G x = y := by
  obtain ⟨a, hc, hv, he⟩ := NoNewReals.exists_evalName hk.toModel hk.top ha hn
  refine ⟨_, (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, hc, hv, rfl⟩, fun x hx y ↦ ?_⟩
  rw [he G hg]
  exact ⟨fun ⟨z, _, h⟩ ↦ by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h; rfl,
    fun h ↦ ⟨_, hx, by rw [h]⟩⟩

/-- A set of names read at an earlier cut has the same values later on. -/
theorem view_sub (c : Cut P Q) (hg : IsGeneric Q G) :
    genericSubmodel P K (part P G) ⊆ genericSubmodel Q K G := by
  intro x hx
  obtain ⟨t, ht, hn, rfl⟩ := (mem_genericSubmodel_iff _ (c.generic hg).one_mem).mp hx
  exact (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, ht,
    (CaptureStages.lift (G := G) c hn).1, (CaptureStages.lift c hn).2.symm⟩

namespace Layout

variable {L : Layout M}

namespace Context

variable (h : L.Context X)
include h

/-- The submodel knows the horizontal order. -/
theorem knows (hk : Model M.carrier θ K) (hx : X ⊆ K) (hi : i ∈ L.δ) (hik : i ∈ K) :
    Knows (L.hor hi) θ K := by
  obtain ⟨hp, hl, ht, hb⟩ := h.horizontal hk hx hi hik
  exact ⟨hk, hp, hl, ht, hb⟩

/-- The lifted model knows every earlier vertical order at a model cut,
and the successor order if its index belongs to the model. -/
theorem vertical {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (hj : j ∈ L.δ) (hjk : j ∈ K) (hs : j ⊆ insert i i)
    {P : ForcingPoset (L.world hg).carrier} (hp : L.Live G j P) :
    Knows P θ (L.view hg K) := by
  obtain ⟨ha, hb, hc, hd⟩ := h.data hg hk hx hik hj hjk hs hp
  exact ⟨h.model hg hk hx hik, ha, hb, hc, hd⟩

/-- The pattern data at a model cut are in the ground model of parameters. -/
theorem pattern (hk : Model M.carrier θ K) (hx : X ⊆ K) (hi : i ∈ L.δ) (hik : i ∈ K) :
    (L.pat hi).P ∈ K ∧ (L.pat hi).le ∈ K ∧ (L.pat hi).one ∈ K :=
  model_record hk (L.tail hi ▸ model_apply hk (h.tables hx).2.2.1 hik)

/-- Lift a whole tower of elementary models at once. -/
theorem chain {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G)
    (ht : NoNewReals.IsChain M.carrier θ T) (hs : ∀ K ∈ T, X ⊆ K ∧ i ∈ K) :
    ∃ T', NoNewReals.IsChain (L.world hg).carrier θ T' ∧ Lifts (L.hor hi) G T T' := by
  have hn (K) (hk : K ∈ T) :=
    h.knows (ht.model K hk) (hs K hk).1 hi (hs K hk).2
  exact NoNewReals.exists_chain_extend hg (ccc_aleph1In_eq M _ (h.ccc hi) hg) ht
    (fun K hk ↦ (hn K hk).points) (fun K hk ↦ (hn K hk).order)
    (fun K hk ↦ (hn K hk).top) (fun K hk ↦ (hn K hk).pow) fun K hk ↦
      ⟨_, hg.one_mem, ccc_master (h.ccc hi) (ht.model K hk)
        (hn K hk).points (hn K hk).order (L.hor hi).one_mem_P⟩

end Context

end Layout

end TopologyByExample.Forcing.CaptureMixed
