/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Site
public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Tables
public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.Board

/-!
# Simultaneous data in the universe of the supremum

Only the auxiliary models at the listed cuts are used. In particular
the supremum itself need not belong to the base elementary model.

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
  {A B C D E F H K L N T X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

namespace Site

variable (s : Site Λ X)

/-- Order projections at the supremum are complete. -/
theorem cut (ha : a ∈ s.I) : Cut (s.old ha) s.ambient :=
  between (Λ.old_live s.here (s.indices ha) (s.inside ha)) (Λ.live s.here)
    (s.indices ha) s.hσ (s.inside ha)

/-- The orders at all listed cuts appear in an internal table. -/
theorem orders : Listed s.world.carrier s.I fun _ ha ↦ record (s.old ha) := by
  refine ⟨_, (Λ.previous_name s.hσ).value s.here, fun j hj ↦ ?_⟩
  exact (Λ.previous_value (Λ.empty s.here) (s.cuts hj)).trans
    (Λ.old_live s.here (s.indices hj) (s.inside hj)).code

/-- Simultaneous availability of the base models. -/
theorem bases : Listed s.world.carrier s.I fun _ ha ↦ Λ.view (s.local_gen ha) s.K := by
  have hk := s.data.model.elem.1
  obtain ⟨f, hf, he⟩ := listed_views s.here s.internal_I s.indices s.cuts
    (F := fun _ ↦ s.K) (by zfdef) (fun _ _ ↦ hk)
  refine ⟨_, hf, fun j hj ↦ (he j hj).trans ?_⟩
  exact congrArg (genericSubmodel _ _) ((Λ.cut (s.indices hj) s.hσ (s.inside hj)).part_part s.G)

/-- Simultaneous availability of the auxiliary models. -/
theorem outers : Listed s.world.carrier s.I fun a ha ↦ Λ.view (s.local_gen ha) (apply s.n a) := by
  have hn := s.data.tower.mem
  obtain ⟨f, hf, he⟩ := listed_views s.here s.internal_I s.indices s.cuts (F := apply s.n)
    (by zfdef [apply_def (V := M.carrier), apply_internal])
    (fun _ hj ↦ apply_mem hn (trans s.internal_I hj))
  refine ⟨_, hf, fun j hj ↦ (he j hj).trans ?_⟩
  exact congrArg (genericSubmodel _ _) ((Λ.cut (s.indices hj) s.hσ (s.inside hj)).part_part s.G)

/-- Simultaneous availability of the remaining master requirements. -/
theorem rests : Listed s.world.carrier s.I fun a ha ↦
    window (Λ.hor (s.indices ha)) (part (Λ.hor (s.indices ha)) s.G) s.n a s.i := by
  obtain ⟨f, hf, he⟩ := listed_families s.here s.internal_I s.indices s.cuts
    (F := fun j ↦ seg s.n j s.i) (def_segment s.data.tower.mem (trans Λ.mem s.hi))
    (fun _ hj ↦ (s.data.chain (s.member hj) s.hi).mem)
    (fun _ hj ↦ (s.data.chain (s.member hj) s.hi).countable)
  refine ⟨_, hf, fun j hj ↦ (he j hj).trans ?_⟩
  exact congrArg (family _ · _) ((Λ.cut (s.indices hj) s.hσ (s.inside hj)).part_part s.G)

/-- The order itself is dense. -/
theorem has_task : ∃ z, z ∈ s.Z := by
  have hp := (s.data.base.data s.hg s.data.model s.data.sub s.endpoint s.hi s.endpoint
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (Λ.live s.hg)).1
  exact ⟨_, (s.duties _).mpr ⟨_, hp, fun _ h ↦ h, fun _ h ↦ ⟨_, h, .refl h⟩, rfl⟩⟩

/-- The board of simultaneous choices at the model cuts. -/
def board : Board s.ambient s.I s.U s.Z where
  old := fun _ ha ↦ s.old ha
  base := fun _ ha ↦ Λ.view (s.local_gen ha) s.K
  aux := fun a ha ↦ Λ.view (s.local_gen ha) (apply s.n a)
  rest := fun a ha ↦ window (Λ.hor (s.indices ha)) (part (Λ.hor (s.indices ha)) s.G) s.n a s.i
  cuts := subset_genericExtension _ s.here.one_mem s.internal_I
  count := HasInjectionIn.in_larger_model s.count_I (subset_genericExtension _ s.here.one_mem)
  points := s.seen
  sub := s.included
  duties := s.internal
  small := s.countable
  task := s.has_task
  orders := s.orders
  models := s.bases
  outers := s.outers
  tower := s.rests
  normal := fun _ ha ↦ (Λ.old_live s.here (s.indices ha) (s.inside ha)).normal
  cut := fun _ ha ↦ s.cut ha
  between := fun _ ha _ hb hab ↦
    (Λ.old_live s.here (s.indices hb) (s.inside hb)).cut hab
      (Λ.old_live s.here (s.indices ha) (s.inside ha)).code

end Site

end TopologyByExample.Forcing.CaptureNoNew
