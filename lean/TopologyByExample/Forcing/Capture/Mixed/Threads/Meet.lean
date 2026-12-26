/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Threads.Thread

/-!
# Restricting a thread to a possible old condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- Restrict to conditions which can still occur jointly with the given point. -/
def slice (P : ForcingPoset V) (X p : ZFSet.{u}) :=
  ZFSet.sep (fun q ↦ ∃ r ∈ X, P.Le r q ∧ P.Le r p) P.P

/-- Membership is witnessed by a possible common refinement. -/
theorem mem_slice : q ∈ slice P X p ↔ ∃ r ∈ X, P.Le r q ∧ P.Le r p :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨_, _, h, _⟩ ↦ h.mem_right)

/-- The restricted thread is included in the principal thread. -/
theorem slice_principal (P : ForcingPoset V) (X p : ZFSet.{u}) :
    slice P X p ⊆ principal P p := by
  intro _ hx
  obtain ⟨_, -, hrq, hrp⟩ := mem_slice.mp hx
  exact mem_principal.mpr ⟨_, hrq.mem_left, hrp, hrq⟩

namespace Thread

variable (hx : Thread P D X)
include hx

/-- Restriction does not introduce any new possible conditions. -/
theorem slice_sub (p : ZFSet.{u}) : slice P X p ⊆ X := by
  intro _ hv
  obtain ⟨_, hr, hl, -⟩ := mem_slice.mp hv
  exact hx.up hl hr

/-- Restriction to a possible point is again a thread. -/
theorem restrict (s : System P D) (hp : p ∈ X) : Thread P D (slice P X p) := by
  have hpv := trans hx.mem hp
  have hxm := hx.mem
  refine ⟨sep_mem_of_definable (by zfdef [definable_le P]) P.P_mem,
    ZFSet.sep_subset, mem_slice.mpr ⟨_, hp, P.le_one _ (hx.sub hp), .refl (hx.sub hp)⟩,
    ?_, ?_⟩
  · intro _ _ hl hv
    obtain ⟨_, hr, hrq, hrp⟩ := mem_slice.mp hv
    exact mem_slice.mpr ⟨_, hr, hrq.trans hl, hrp⟩
  intro A ha
  obtain ⟨Q, h, rfl⟩ := s.atCut _ ha
  intro q hq hv
  obtain ⟨r, hr, hrq, hrp⟩ := mem_slice.mp hv
  obtain ⟨R, k, g, hr'⟩ := s.above h (hx.sub hr)
  obtain ⟨a, ha, har, hw⟩ := hx.refine k hr' hr
  have haq := (k.le ha (g.sub hq)).mp ((k.mono har).trans hrq)
  obtain ⟨b, hb, hbq, hb'⟩ := g.below hq ⟨a, ha, haq, .refl ha⟩
  refine ⟨_, hb, h.mono hbq, fun c hc hcb ↦ ?_⟩
  obtain ⟨d, hd, hdc, hda⟩ := hb' _ hc ((h.le hc hb).mp hcb)
  exact mem_slice.mpr ⟨_, hw _ hd hda, k.mono hdc, (k.mono (hda.trans har)).trans hrp⟩

/-- A subthread can be tested by the old points it rules out. -/
theorem disjoint (s : System P D) (hp : p ∈ X) (hn : p ∉ Y) :
    ¬ ∃ Z, Thread P D Z ∧ Z ⊆ slice P X p ∧ Z ⊆ Y := by
  rintro ⟨_, hz, hs, ht⟩
  exact hn (ht (hz.contains s (hx.sub hp) (fun _ hv ↦ slice_principal _ _ _ (hs hv))))

/-- An actual condition is compatible with a thread exactly when it is listed in it. -/
theorem compatible (s : System P D) (hp : p ∈ P.P) :
    (∃ Z, Thread P D Z ∧ Z ⊆ principal P p ∧ Z ⊆ X) ↔ p ∈ X := by
  refine ⟨?_, fun hv ↦ ⟨_, hx.restrict s hv, slice_principal _ _ _, hx.slice_sub p⟩⟩
  rintro ⟨_, hz, hs, ht⟩
  exact ht (hz.contains s hp hs)

end Thread

end TopologyByExample.Forcing.CaptureThreads
