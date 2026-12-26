/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Induction
public import TopologyByExample.Forcing.Capture.Steps.Cone.Sections
public import TopologyByExample.Forcing.Capture.Frame.Events.Replacement

/-!
# Generic positivity is read by positive sections

A jointly Borel reading commutes with testing positivity. For the forward
direction use a uniform support for the thin sections and the fact that
the generic avoids each old finite tuple. Conversely a dense refinement
provides a fresh witness outside any given ground countable set. The ccc
covers new countable sets by old ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame CaptureEvents

variable {M : CTM.{u}} {X m n E A : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {C : PositiveCone M.carrier X n}
variable {D : ZFSet.{u}}

/-- When the generic lies in the set of positive sections, one old
parameter avoiding any given countable exclusion is accepted by it. -/
theorem fresh_parameter (C : PositiveCone M.carrier X n) (hr : X ⊆ omegaFunsIn M.carrier)
    (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hm : m ∈ ZFSet.omega) (h : BorelPair M.carrier X m n R) (hg : IsGeneric C.poset G)
    (hp : ∀ᶠ z in C.filter hg, SectionPositive M.carrier X m (fun z x ↦ R x z) z)
    (hd : D ∈ cntSubsetsIn M.carrier X) :
    ∃ x ∈ tuples M.carrier X m, Distinct m x ∧ CaptureVertices.Avoids m x D ∧
      ∀ᶠ z in C.filter hg, R x z := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ C.ground _ hv
  have hu := C.domain_mem
  have hd' := trans (cntSubsetsIn_mem C.ground) hd
  let Good (q : ZFSet.{u}) := ∃ x ∈ tuples M.carrier X m,
    Distinct m x ∧ CaptureVertices.Avoids m x D ∧ ∀ z ∈ q,
      x ∈ tuples M.carrier X m ∧ z ∈ tuples M.carrier X n ∧ R x z
  have hdef : Definable1 M.carrier Good := by
    unfold Good
    zfdef [definable_distinct, definable_avoids, h.definable C.ground hm C.arity]
  obtain ⟨p, hpg, hps⟩ := (C.sets.eventually_iff hg).mp hp
  obtain ⟨q, hqg, ⟨x, hx, dx, ax, hR⟩, -⟩ := hg.meets_definable_denseBelow hpg hdef
    fun r hrc hrp ↦ by
      obtain ⟨q, hq, hqr, x, hx, dx, ax, hh⟩ := C.refine_section hr hs hf hm h hrc
        (fun _ hz ↦ hps _ (C.sets.subset hrp hz)) hd
      exact ⟨_, hq, hqr, _, hx, dx, ax, fun z hz ↦ ⟨hx, C.tuple hq hz, hh _ hz⟩⟩
  exact ⟨_, hx, dx, ax, q, hqg, fun z hz ↦ (hR z hz).2.2⟩

/-- The positivity computation is valid for any family with the given
pointwise reading, including sections with further fixed parameters. -/
theorem positive_iff (C : PositiveCone M.carrier X n) (hr : X ⊆ omegaFunsIn M.carrier)
    (hc : TraceCCC M.carrier X) (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hm : m ∈ ZFSet.omega) (h : BorelPair M.carrier X m n R) (hg : IsGeneric C.poset G)
    (ha : ∀ x ∈ tuples M.carrier X m, x ∈ A ↔ ∀ᶠ z in C.filter hg, R x z) :
    Positive (M.extend _ hg).carrier X m A ↔
      ∀ᶠ z in C.filter hg, SectionPositive M.carrier X m (fun z x ↦ R x z) z := by
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := hg.base_subset
  have ht := tuples_ext hsub C.ground hm
  constructor
  · intro hp
    obtain ⟨-, D, hd, hD⟩ := h.swap.sections C.ground hr hs hf C.arity hm
    obtain ⟨hDm, hDx, hDc⟩ := (mem_cntSubsetsIn (hsub C.ground)).mp
      (Replacement.countable_mono hsub C.ground hd)
    obtain ⟨x, hx, dx, ax, hxa⟩ := hp _ hDm hDx hDc
    rw [ht] at hx
    refine ((C.eventually_tuple hg).and
      ((C.eventually_disjoint hr hg hm hx).and ((ha x hx).mp hxa))).mono ?_
    exact fun z hz ↦ hD z hz.1 _ hx dx ax hz.2.1 hz.2.2
  intro hp D hd hs' hc'
  obtain ⟨B, hb, hbx, hbc, hdb⟩ := cover (C.ccc hc) hg C.ground hd hs' hc'
  obtain ⟨x, hx, dx, ax, hh⟩ := C.fresh_parameter hr hs hf hm h hg hp
    ((mem_cntSubsetsIn C.ground).mpr ⟨hb, hbx, hbc⟩)
  exact ⟨x, ht.symm ▸ hx, dx, ax.mono hdb, (ha x hx).mpr hh⟩

theorem Reading.positive_iff (h : C.Reading m E R)
    (hr : X ⊆ omegaFunsIn M.carrier) (hc : TraceCCC M.carrier X)
    (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hm : m ∈ ZFSet.omega) (he : Code C.poset (tuples M.carrier X m) E)
    (hg : IsGeneric C.poset G) :
    Positive (M.extend _ hg).carrier X m (CaptureEvents.eval (tuples M.carrier X m) E G) ↔
      ∀ᶠ z in C.filter hg, SectionPositive M.carrier X m (fun z x ↦ R x z) z :=
  C.positive_iff hr hc hs hf hm h.joint hg (fun _ hx ↦ h.eval he hg hx)

/-- A name can be positive in an extension exactly when its reading
is jointly positive over the base. -/
theorem Reading.possible_positive (h : C.Reading m E R)
    (hr : X ⊆ omegaFunsIn M.carrier) (hc : TraceCCC M.carrier X)
    (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hm : m ∈ ZFSet.omega) (he : Code C.poset (tuples M.carrier X m) E) :
    (∃ G, ∃ hg : IsGeneric C.poset G,
      Positive (M.extend _ hg).carrier X m (CaptureEvents.eval (tuples M.carrier X m) E G)) ↔
      JointPositive M.carrier X m n (fun x z ↦ z ∈ C.base ∧ R x z) := by
  have hb : C.base ∈ C.poset.P := C.poset.one_mem_P
  rw [joint_over_iff C.ground hr hs hf hm C.arity C.base_borel h.joint,
    ← C.possible hb (h.joint.swap.sections C.ground hr hs hf C.arity hm).1]
  exact exists_congr fun G ↦ exists_congr fun hg ↦
    (h.positive_iff hr hc hs hf hm he hg).trans (and_iff_right hg.one_mem).symm

end TopologyByExample.Forcing.PositiveCone
