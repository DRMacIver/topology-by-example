/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.Fusion

/-!
# Recovering a trace from a path

Take the upward closure of the chosen conditions among the model
conditions. It meets every listed trace. A condition obtained by
fusion witnesses the required uniform projection.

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

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

/-- Upward closure and the dense-set tests within two indicated sets. -/
structure Solution (P : ForcingPoset V) (U Z p f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  sub : f ⊆ U
  start : p ∈ f
  up : ∀ q ∈ f, ∀ r ∈ U, P.Le q r → r ∈ f
  meets : ∀ z ∈ Z, ∃ q ∈ z, q ∈ f

namespace Board

variable {s : Board P I U Z} {ha : a ∈ I}

/-- The trace of the path is the upward closure of the chosen points. -/
theorem Path.solution (r : Path s) (hr : s.Realizes Q D) :
    ∃ f, Solution P U Z (r.point 0) f ∧
      r.piece 0 ⊆ cover (s.old _ (r.mark 0)) P (bounds P f) := by
  have hd : Definable3 V fun p _ q ↦ P.Le p q := by zfdef [definable_le P]
  obtain ⟨f, hf, he⟩ := r.collect s.points hd
  obtain ⟨p, hp, hs, hl⟩ := r.fuse hr
  have hb : p ∈ bounds P f := by
    refine mem_bounds.mpr ⟨hp, fun q hq ↦ ?_⟩
    obtain ⟨m, h⟩ := ((he q).mp hq).2
    exact (hl m).trans h
  have hpoint (m : ℕ) := (he _).mpr ⟨(r.good m).point, m, .refl (s.sub (r.good m).point)⟩
  refine ⟨_, ⟨hf, fun _ h ↦ ((he _).mp h).1, hpoint 0, ?_, ?_⟩, ?_⟩
  · intro q hq u hu l
    obtain ⟨m, h⟩ := ((he q).mp hq).2
    exact (he _).mpr ⟨hu, m, h.trans l⟩
  · intro z hz
    obtain ⟨m, hm⟩ := r.meets z hz
    exact ⟨_, hm, hpoint m⟩
  rw [← hs]
  exact shadow_sub _ _ hb

/-- Simultaneous extension in the universe containing the data of the run. -/
theorem solve (hm : s.CanMove) (hr : s.Realizes Q D) (hs : s.Start ha g p) :
    ∃ f, Solution P U Z p f ∧ Projects (s.old a ha) P (s.rest a ha) g f := by
  obtain ⟨r, he, he', hv⟩ := path hm hs.full
  obtain ⟨f, hf, hh⟩ := r.solution hr
  rw [he'] at hf
  rw [hv] at hh
  subst a
  exact ⟨_, hf, hh⟩

end Board

/-- A solution is absolute upwards. -/
theorem Solution.later (h : Solution P U Z p f) (hw : V ⊆ W) :
    Solution (later P hw) U Z p f :=
  ⟨hw h.mem, h.sub, h.start, h.up, h.meets⟩

/-- Recover a trace in a larger order when all its model conditions
are old and the listed duties include all its dense traces. -/
theorem Solution.trace (h : Solution P U Z p f) (hc : Cut P Q)
    (hu : U = Q.P ∩ K) (hb : U ⊆ P.P)
    (hz : ∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → D ∩ K ∈ Z) : Trace Q K f := by
  subst U
  refine ⟨fun _ hv ↦ ZFSet.mem_inter.mp (h.sub hv), ?_, ?_⟩
  · intro q hq r hr hl
    have hh := ZFSet.mem_inter.mpr ⟨hl.mem_right, hr⟩
    exact h.up _ hq _ hh ((hc.le (hb (h.sub hq)) (hb hh)).mp hl)
  intro D hd hs hD
  obtain ⟨q, hq, hf⟩ := h.meets _ (hz D hd hs hD)
  exact ⟨_, (ZFSet.mem_inter.mp hq).1, hf⟩

/-- The projection conclusion passes to any later complete superorder. -/
theorem Projects.weaken (h : Projects P Q T g f) (hc : Cut P Q) (hc' : Cut Q R) :
    Projects P R T g f := by
  unfold Projects
  rw [← hc.project hc']
  refine fun _ hp ↦ cover_mono P Q (fun q hq ↦ ?_) (h hp)
  obtain ⟨hq, hh⟩ := mem_bounds.mp hq
  exact mem_cover.mpr ⟨hq, fun r hr hl ↦ ⟨r, mem_bounds.mpr
    ⟨hc'.sub hr, fun _ hv ↦ hc'.mono (hl.trans (hh _ hv))⟩, .refl (hc'.sub hr)⟩⟩

end TopologyByExample.Forcing.CaptureNoNew
