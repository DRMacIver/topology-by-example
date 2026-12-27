/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Tests.Joint
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointRecord
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Preserves
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Station

/-!
# Positivity of feasible requests

Pair the finitely many parameters into a single configuration.
The recorded template is earlier, so its sufficient rank bound has
already been met. Read each of its signs and field values back at the
original presentation to obtain positivity of the request.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel Capture.Trace CaptureTraces CaptureFrame Germ Program
open Check (scope older atoms yes)
open Diagram (Approved Compatible Tracked Name)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X m U Y Z r δ q : ZFSet.{u}}
  {C : PositiveCone V X m} {N : Device.{u}} {σ : Name.{u} → Prop} {R : ZFSet.{u} → Prop}

/-- Every available template has reached a sufficient rank bound. -/
def Closed (C : PositiveCone V X m) (S B r δ : ZFSet.{u}) (N : Device.{u}) (q : ZFSet.{u}) :=
  ∀ u ∈ templates B r δ, Preserves C S B r N q u δ

theorem Feasible.positive (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X)
    (hc : Closed C S (tests V X S) r δ N q) (hn : N.Correct q) (g : C.Guide U)
    (hz : Z ∈ tests V X S) (ha : Approved S (tests V X S) (early (tests V X S) r δ) Y Z)
    (hσ : Compatible U σ)
    (hR : Feasible S (tests V X S) (early (tests V X S) r δ) Y U Z σ R) :
    C.accepts R := by
  let B := tests V X S
  let L := early B r δ
  let a := (h.algebra hs).toDomain
  let p := g.letters h
  obtain ⟨W, hw, hω, hy, T, ho, ht, A, hA, hsep, hm, H, hH, d, n, hb, hr⟩ := hR
  have hN := Tracked.all a hA (p := Names S B L W) fun _ hF ↦ (hm _ hF).code
  have hF := Tracked.all a hH (p := Reads S B L W) fun _ hG ↦ (hb _ hG).code
  obtain ⟨t, ht', ⟨f, hg, he⟩, hN, hF⟩ := (ho.and a (hN.and a hF)).point
  obtain ⟨A', c, ha', hc', hv, hu, hd, hx, hN'⟩ := record_names p hσ hA hsep hm hN
  obtain ⟨H', hh', hw', hb', hf', hF'⟩ := record_fields p hn hH hb hF
  have ho' : Large U (row f t) := (p.large _).mpr
    ((p.support.and ((p.large _).mp ht)).mono fun _ h ↦ (he _ h.1).mpr h.2)
  have htst := hc _ (mem_templates.mpr ⟨⟨⟨hw, hg⟩, ha', hc'⟩, hh',
    zfNat_mem_omega d, zfNat_mem_omega n⟩)
  simp only [Preserves, Suitable, Ready, scope, older, atoms, fields, CaptureSmall.Check.bound, key,
    unpack_pair] at htst
  have hp := htst ⟨hω, hv, hw'⟩ U g.mem ((PositiveCone.guiding_iff h hs g.mem).mpr g)
    t ht' ⟨ho', hu, hd, hx, hb', hf'⟩ Z hz (ha _ hw hω hy)
  refine (C.positivity h hs hf).mono hp fun z hz h' ↦ ?_
  have hz' := h.tuples_sub C.arity (C.base_subset hz)
  simp only [Works, older, atoms, yes, fields, tolerance, unpack_pair] at h'
  exact hr _ hz' ((he _ hz').mp h'.1) (hN' _ _ hz' h'.2.1) (hF' _ _ _ hz' h'.2.2)

end TopologyByExample.Forcing.CaptureSmall.JointCheck
