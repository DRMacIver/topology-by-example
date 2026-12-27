/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Capture.Frame.Configurations.SwapCode

/-!
# Measurability of transposition

For each variable split into the three cases of the transposition. The
transformed variables are again Borel, so every transformed family can
be evaluated using the same expression.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (unpack Ternary Read)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S m : ZFSet.{u}}

/-- Transposition by two vertex-valued variables yields another such variable. -/
theorem exchange_variable (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hm : m ∈ V)
    (a b v : Variable V X m) :
    ∃ w : Variable V X m, ∀ t ∈ tuples V X m,
      w.get t = exchange (a.get t) (b.get t) (v.get t) := by
  have ha := a.mem
  have hb := b.mem
  have hv := v.mem
  have hd : Definable2 V fun t y ↦ Exchanged (a.get t) (b.get t) (v.get t) y := by
    unfold Exchanged Variable.get
    zfdef [def_app, app_mem]
  refine Variable.of_def hx hm (hd.of_iff fun _ _ ↦ exchanged_iff)
    (fun _ ht ↦ exchange_mem (a.vertex ht) (b.vertex ht) (v.vertex ht)) fun j hj k hk ↦ ?_
  have h₁ := v.eq a hx hr hm
  have h₂ := v.eq b hx hr hm
  have head := h₁.and (b.coord _ hj _ hk) hx hm
  have tail := (h₂.and (a.coord _ hj _ hk) hx hm).or
    ((h₂.not hx hm).and (v.coord _ hj _ hk) hx hm) hx hm
  refine (head.or ((h₁.not hx hm).and tail hx hm) hx hm).of_iff fun t _ ↦ ?_
  unfold exchange Variable.get
  split_ifs <;> grind

namespace Base

variable (h : Base V X S)
include h

/-- The transposed values of a family form a family. -/
theorem swap_family (hm : m ∈ V) (a b e : Family V X m) :
    ∃ d : Family V X m, ∀ t ∈ tuples V X m,
      run d t = swap X (run a t) (run b t) (run e t) := by
  cases a with
  | node _ g =>
    exact ⟨e, fun _ ht ↦ (swap_id fun he ↦ h.infinite he.1 (h.run_small g ht).1).symm⟩
  | label a =>
    cases b with
    | node _ g =>
      exact ⟨e, fun _ ht ↦ (swap_id fun he ↦ h.infinite he.2 (h.run_small g ht).1).symm⟩
    | label b =>
      obtain ⟨d, hd⟩ := realize e (exchange_variable h.mem_X h.reals hm a b)
      refine ⟨d, fun t ht ↦ ?_⟩
      change run d t = swap X (a.get t) (b.get t) (run e t)
      rw [swap_eq (a.vertex ht) (b.vertex ht), hd _ ht]
      exact (h.move_eval e _ _ (fun v ↦ v.vertex ht)).symm

/-- The graph of transposition is a Borel relation on every power. -/
theorem swap_test (hm : m ∈ V) (a b c : Family V X m) :
    Test V X m fun t ↦ (unpack (run c t)).2 =
      swap X (run a t) (run b t) (unpack (run c t)).1 := by
  refine h.unpack_test hm c (Q := fun t x y ↦ y = swap X (run a t) (run b t) x) fun x y ↦ ?_
  obtain ⟨d, hd⟩ := h.swap_family hm a b x
  exact (h.eq_families hm y d).of_iff fun _ ht ↦ by rw [hd _ ht]

/-- The graph of transposition is a test of three configurations. -/
theorem graph_test : Ternary S (tests V X S) fun y d z ↦
    (unpack z).2 = swap X y d (unpack z).1 := by
  have ht := h.ternary h.def_graph fun _ hm a b c ↦
    (h.swap_test (trans omega_mem hm) a b c).of_iff fun _ ht ↦
      (and_iff_right (h.run_mem c ht)).symm
  exact Read.of_iff h.domain ht fun _ hρ ↦ and_iff_right (hρ 2)

end Base

end TopologyByExample.Forcing.CaptureFrame
