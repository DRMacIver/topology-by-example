/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Last
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains

/-!
# The Boolean event of aligned traces

A master condition moves the generic trace under the isomorphism
when every common extension with a model condition also extends
its image. Equivalently the paired conditions corresponding to
the model part of each dense set are predense below it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignment

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- The aligned master conditions. -/
def aligned (P : ForcingPoset V) (K h : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ IsNGenericIn V P K p ∧ Moves P K h p) P.P

/-- The two requirements on a condition in the event. -/
theorem mem_aligned : p ∈ aligned P K h ↔ IsNGenericIn V P K p ∧ Moves P K h p :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ h.1.1)

/-- The event belongs to the universe. -/
theorem aligned_mem (P : ForcingPoset V) (hk : K ∈ V) (hh : h ∈ V) :
    aligned P K h ∈ V := by
  have hp := P.P_mem
  refine sep_mem_of_definable ?_ hp
  have he : Definable1 V (Moves P K h) := by
    have hd : Definable1 V fun p ↦
        ∀ a ∈ K, a ∈ P.P → ∀ v ∈ P.P, P.Le v p → P.Le v a → P.Le v (apply h a) := by
      zfdef [definable_le P, apply_def (V := V), apply_internal (V := V)]
    exact hd.of_iff fun _ _ ↦ ⟨fun h a ha hx v hv ↦ h a ha hx v hv.mem_left hv,
      fun h a ha hx v _ ↦ h a ha hx v⟩
  zfdef [def_master P, he]

/-- The event is decreasing. -/
theorem down (hl : P.Le q p) (hp : p ∈ aligned P K h) : q ∈ aligned P K h := by
  obtain ⟨hm, hv⟩ := mem_aligned.mp hp
  exact mem_aligned.mpr ⟨⟨hl.mem_left, fun D hd hs hh v hr ↦
    hm.2 D hd hs hh v (hr.trans hl)⟩, fun a ha hx v hr ↦ hv a ha hx v (hr.trans hl)⟩

/-- The event is regular open in a separative order. -/
theorem value (hn : Normal P) (K h : ZFSet.{u}) : Value P (aligned P K h) := by
  refine ⟨ZFSet.sep_subset, fun _ _ ↦ down, ?_⟩
  intro p hp
  obtain ⟨hp, hv⟩ := mem_cover.mp hp
  refine mem_aligned.mpr ⟨⟨hp, fun D hd hs hD v hr ↦ ?_⟩, fun a ha hx v hr h₁ ↦ ?_⟩
  · obtain ⟨x, hh, r, -, hrv, hrx⟩ := hv _ hr.mem_left hr
    obtain ⟨y, hy, w, hw, hwr, hwy⟩ := (mem_aligned.mp hh).1.2 _ hd hs hD _ hrx
    exact ⟨_, hy, _, hw, hwr.trans hrv, hwy⟩
  have h (u) (hu : P.Le u v) : ∃ r, P.Le r u ∧ P.Le r (apply h a) := by
    obtain ⟨x, hh, r, -, hru, hrx⟩ := hv _ hu.mem_left (hu.trans hr)
    exact ⟨_, hru, (mem_aligned.mp hh).2 _ ha hx _ hrx (hru.trans (hu.trans h₁))⟩
  obtain ⟨_, _, h'⟩ := h _ (.refl hr.mem_left)
  refine hn ⟨hr.mem_left, h'.mem_right, fun r _ hrv ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := h _ hrv
  exact ⟨_, hw.mem_left, hw, hw'⟩

/-- A simultaneous extension for a dense-set requirement. -/
def MeetsPair (P : ForcingPoset V) (K h p : ZFSet.{u}) :=
  ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ d ∈ D, d ∈ K ∧
    ∃ v ∈ P.P, P.Le v p ∧ P.Le v d ∧ P.Le v (apply h d)

/-- Simultaneous extension is definable. -/
theorem def_meetsPair (P : ForcingPoset V) (hk : K ∈ V) (hh : h ∈ V) :
    Definable1 V (MeetsPair P K h) := by
  have hp := P.P_mem
  unfold MeetsPair ForcingPoset.IsDense
  zfdef [definable_le P, apply_def (V := V), apply_internal (V := V)]

/-- Dense simultaneous extension implies membership in the event. -/
theorem of_dense (hn : Normal P) (H₀ : Action P θ K N h) (hp : p ∈ P.P)
    (hd : ∀ q, P.Le q p → MeetsPair P K h q) : p ∈ aligned P K h := by
  refine mem_aligned.mpr ⟨⟨hp, fun D hD hs he v hv ↦ ?_⟩, fun a ha hx v hv h₁ ↦ ?_⟩
  · obtain ⟨d, h', hk, r, hr, hrv, hrd, -⟩ := hd _ hv D hD hs he
    exact ⟨_, ZFSet.mem_inter.mpr ⟨h', hk⟩, _, hr, hrv, hrd⟩
  let D := ZFSet.sep (fun d ↦ P.Le d a ∨ ¬P.Compat d a) P.P
  have hm : D ∈ K := H₀.iso.model₁.sep H₀.points
    ((PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3
      ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))).not)
    [a, P.le, P.P] (by simp [ha, H₀.order, H₀.points]) (fun _ _ ↦ Iff.rfl)
  have hu : P.IsDense D := by
    intro q hq
    by_cases h : P.Compat q a
    · obtain ⟨r, hr, hrq, hra⟩ := h
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hr, .inl hra⟩, hrq⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hq, .inr h⟩, .refl hq⟩
  refine hn ⟨hv.mem_left, H₀.image ha hx, fun r _ hr ↦ ?_⟩
  obtain ⟨d, hh, hk, w, hw, hwr, hwd, hw'⟩ := hd _ (hr.trans hv) D hm ZFSet.sep_subset hu
  have hl := (ZFSet.mem_sep.mp hh).2.resolve_right (not_not.mpr
    ⟨_, hw, hwd, hwr.trans (hr.trans h₁)⟩)
  exact ⟨_, hw, hwr, hw'.trans (H₀.le hk ha hl)⟩

/-- A generic containing paired witnesses for all model dense sets
contains an aligned master. -/
theorem hit (hn : Normal P) (H₀ : Action P θ K N h) (hg : IsGeneric P G)
    (hG : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ d ∈ D, d ∈ K ∧ d ∈ G ∧ apply h d ∈ G) :
    Hit G (aligned P K h) := by
  have hm := H₀.iso
  obtain ⟨p, hp, hd⟩ := CapturePatterns.eventually_below hg
    (def_meetsPair _ hm.left.1 hm.map_mem) fun q hq D hD hs he ↦ by
      obtain ⟨d, hd, hk, h₁, h₂⟩ := hG _ hD hs he
      obtain ⟨v, hv, hvd, hvh⟩ := hg.directed h₁ h₂
      obtain ⟨w, hw, hwq, hwv⟩ := hg.directed hq hv
      exact ⟨_, hd, hk, _, hg.subset hw, hwq, hwv.trans hvd, hwv.trans hvh⟩
  exact ⟨_, hp, of_dense hn H₀ (hg.subset hp) fun _ h ↦ hd _ h.mem_left h⟩

end TopologyByExample.Forcing.CaptureAlignment
