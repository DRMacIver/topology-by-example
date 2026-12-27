/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Schedule
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Along

/-!
# Transporting fusion schedules

Two pools of conditions and paths correspond by an isomorphism.
Pull any countable schedule back to the first pool. Executing that
schedule yields a run in the second pool too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open ProperIteration

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

open CaptureVertices (app_mem def_app)

/-- Corresponding series of conditions. -/
def Mirrors (h Q Q' : ZFSet.{u}) := ∀ q, q ∈ Q' ↔ ∃ p ∈ Q, apply h p = q

/-- A correspondence of two sets of conditions and two sets of paths. -/
structure Bridge (V : Set ZFSet.{u}) [TransitiveModel V] (N N' X Y h : ZFSet.{u}) : Prop where
  map_mem : h ∈ V
  left : N ∈ V
  right : N' ∈ V
  source : X ∈ V
  target : Y ∈ V
  forth : ∀ p ∈ N, apply h p ∈ N'
  back : ∀ q ∈ N', ∃ p ∈ N, apply h p = q
  up : ∀ B ∈ b3FinSubsetsIn V X, ∃ C ∈ b3FinSubsetsIn V Y, Along h B C
  down : ∀ C ∈ b3FinSubsetsIn V Y, ∃ B ∈ b3FinSubsetsIn V X, Along h B C
  grow : ∀ ⦃B C D E⦄, Along h B C → Along h D E → (B ⊆ D ↔ C ⊆ E)
  order : ∀ p ∈ N, ∀ q ∈ N, Further p q ↔ Further (apply h p) (apply h q)
  free : ∀ p ∈ N, ∀ ⦃B C⦄, Along h B C → (Clear p B ↔ Clear (apply h p) C)

namespace Bridge

variable (J₀ : Bridge V N N' X Y h)
include J₀

/-- The image of a series is an internal set. -/
theorem image (hq : Q ∈ V) (hs : Q ⊆ N) : ∃ Q' ∈ V, Q' ⊆ N' ∧ Mirrors h Q Q' := by
  have hv := J₀.map_mem
  have hd : Definable1 V fun q ↦ ∃ p ∈ Q, apply h p = q := by zfdef [def_app, app_mem]
  refine ⟨_, sep_mem_of_definable hd J₀.right, ZFSet.sep_subset, fun q ↦ ?_⟩
  rw [ZFSet.mem_sep]
  exact ⟨And.right, fun hh ↦ ⟨by obtain ⟨p, hp, rfl⟩ := hh; exact J₀.forth _ (hs hp), hh⟩⟩

/-- A schedule in the second pool gives a schedule in the first. -/
theorem pull (hd : Schedule V N' Y D) :
    ∃ E, Schedule V N X E ∧ ∀ ⦃p Q⦄, Run V N X E p ∅ Q →
      ∃ Q', Mirrors h Q Q' ∧ Run V N' Y D (apply h p) ∅ Q' := by
  let R (d p B : ZFSet.{u}) := ∃ C ∈ b3FinSubsetsIn V Y, Along h B C ∧
    ZFSet.pair (apply h p) C ∈ d
  have hv := J₀.map_mem
  have hy := b3FinSubsetsIn_mem J₀.target
  have hr : Definable3 V R := by unfold R; zfdef [def_along hv, def_app, app_mem]
  obtain ⟨E, he, hE⟩ := schedule J₀.left J₀.source hd.mem hd.count hr
      fun d hd' p hp B hb hc ↦ by
    obtain ⟨C, hc', hbc⟩ := J₀.up _ hb
    obtain ⟨u, hu, hle, F, hf, hcf, huf, hud⟩ := hd.dense _ hd' _ (J₀.forth _ hp)
      C hc' ((J₀.free _ hp hbc).mp hc)
    obtain ⟨q, hq, rfl⟩ := J₀.back u hu
    obtain ⟨A, ha, haf⟩ := J₀.down _ hf
    exact ⟨_, hq, (J₀.order _ hq _ hp).mpr hle, _, ha, (J₀.grow hbc haf).mpr hcf,
      (J₀.free _ hq haf).mpr huf, _, hf, haf, hud⟩
  refine ⟨_, he, fun p Q hQ ↦ ?_⟩
  obtain ⟨Q', hv', hs, hm⟩ := J₀.image hQ.mem hQ.sub
  have hi {q} (hq : q ∈ Q) := (hm (apply h q)).mpr ⟨q, hq, rfl⟩
  refine ⟨_, hm, hv', hs, hi hQ.start, ?_, ?_, ?_⟩
  · intro a ha b hb
    obtain ⟨x, hx, rfl⟩ := (hm _).mp ha
    obtain ⟨y, hy, rfl⟩ := (hm _).mp hb
    obtain ⟨z, hz, hzx, hzy⟩ := hQ.directed x hx y hy
    exact ⟨_, hi hz, (J₀.order _ (hQ.sub hz) _ (hQ.sub hx)).mp hzx,
      (J₀.order _ (hQ.sub hz) _ (hQ.sub hy)).mp hzy⟩
  · intro a ha
    obtain ⟨x, hx, rfl⟩ := (hm _).mp ha
    exact (J₀.free _ (hQ.sub hx) along_empty).mp (hQ.protects x hx)
  intro d hd' a ha
  obtain ⟨x, hx, rfl⟩ := (hm _).mp ha
  obtain ⟨q, hq, hqx, B, -, ⟨C, hc, hbc, hqd⟩, hh⟩ := hE hQ _ hd' _ hx
  refine ⟨_, hi hq, (J₀.order _ (hQ.sub hq) _ (hQ.sub hx)).mp hqx, C, hc, hqd,
    fun r hr ↦ ?_⟩
  obtain ⟨y, hy, rfl⟩ := (hm _).mp hr
  exact (J₀.free _ (hQ.sub hy) hbc).mp (hh y hy)

end Bridge

end TopologyByExample.Forcing.CaptureMarks
