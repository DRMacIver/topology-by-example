/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Templates
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Preserves
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Simultaneous rank bounds for sign requirements

Choose the common basis and exam for each finite request. Their ranks
give a countable bound beyond which grading implies the required
positive intersection. Reflect these bounds to obtain a club of stages
handling all requests made from earlier data.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open Filter TransitiveModel Capture.Trace CaptureVertices CaptureTraces CaptureFrame Germ Program
open Check (scope atoms BasisAt)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X m r q : ZFSet.{u}} {N : Device.{u}}
  (C : PositiveCone V X m) (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X)
  (hcc : TraceCCC V X) (hc : CHIn V) (hr : Ranked V (tests V X S) r) (hn : N.Correct q)

include h hs hf hcc hc hr hn

/-- Each available finite request has a sufficient rank bound. -/
theorem exists_bound (ξ) (hξ : ξ ∈ aleph1In V) (u) (hu : u ∈ templates (tests V X S) r ξ) :
    ∃ η ∈ aleph1In V, Preserves C S (tests V X S) r N q u η := by
  classical
  by_cases hsu : Suitable S (tests V X S) u
  · obtain ⟨W, g, A, c, H, d, n, rfl⟩ := cases_template hu
    obtain ⟨⟨⟨hw, hg⟩, ha, -⟩, hb, hd, hn'⟩ := mem_templates.mp hu
    simp only [Suitable, scope, atoms, fields, key, unpack_pair] at hsu
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
    have hH (x) (hx : x ∈ H) : BasisAt S (tests V X S) W (unpack x).1 ∧
        (unpack x).2 ∈ tests V X S := by
      refine ⟨hsu.2.2 x hx, ?_⟩
      obtain ⟨v, -, e, he, rfl⟩ := ZFSet.mem_prod.mp (hb.2 hx)
      rw [unpack_pair]
      exact early_sub he
    let _ : Fintype {x // x ∈ A} := ha.1.fintype
    let _ : Fintype {x // x ∈ H} := hb.1.fintype
    let a := (Fintype.equivFin {x // x ∈ A}).symm
    let b := (Fintype.equivFin {x // x ∈ H}).symm
    obtain ⟨v, hv, hv', e, he, hex⟩ := C.motive_test h hs hf hcc hc (early_sub hw) hsu.1
      (binary_row (h.algebra hs) (early_sub hg)) (motive a b hsu.2.1 hH) d n (bits a c)
    obtain ⟨η, hη, hvη, heη⟩ := exists_mem_aleph1In_above (hr.rank hv) (hr.rank he)
    refine ⟨η, hη, fun _ U hu hu' t ht hready Z _ hgrade ↦ ?_⟩
    have hguide := (PositiveCone.guiding_iff (C := C) h hs hu).mp hu'
    have hh := decode a b hsu.2.1 hH hn hready
    simp only [scope, key, unpack_pair] at hgrade
    have hpass := hgrade _ (mem_early.mpr ⟨hv, hvη⟩) hv' _ (mem_early.mpr ⟨he, heη⟩) t ht
    refine (C.positivity h hs hf).mono (hex t ht U hguide hh.1 hh.2 Z hpass) ?_
    exact fun _ _ h ↦ encode a b hsu.2.1 hH hn h.1 h.2
  exact ⟨ξ, hξ, fun h ↦ (hsu h).elim⟩

/-- On a club, every request from earlier data works with the earlier grading alone. -/
theorem closure (hq : q ∈ V) :
    ∀ᶠ δ in clubs V, ∀ u ∈ templates (tests V X S) r δ,
      Preserves C S (tests V X S) r N q u δ := by
  have hd := preserves_def C (h.frame hs) (h.stored hc) hr N hq
  have he := (growth hr).reflect hd (exists_bound C h hs hf hcc hc hr hn)
  filter_upwards [club_limit V, he] with δ hδ he u hu
  obtain ⟨ξ, hξ, hp⟩ := he _ hu
  exact hp.mono hr (sub_stage hδ.1 hξ)

end TopologyByExample.Forcing.CaptureSmall.JointCheck
