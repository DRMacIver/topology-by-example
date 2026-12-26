/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Filter
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Fubini
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Requests

/-!
# Positive sections below a condition

For a Borel relation on parameters and cone coordinates, positivity over
a condition can be tested in either order. In particular a condition
consisting of parameters with positive sections admits a refinement deciding
the relation positively at one prescribedly fresh tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n m D p x : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Conjoining a fixed statement to a positive test. -/
theorem positive_and_const {T : ZFSet.{u} → Prop} {P : Prop} :
    Positive V X m (ZFSet.sep (fun x ↦ P ∧ T x) (tuples V X m)) ↔
      P ∧ Positive V X m (ZFSet.sep T (tuples V X m)) := by
  constructor
  · intro h
    obtain ⟨_, -, -, -, hx⟩ := h _ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    exact ⟨(ZFSet.mem_sep.mp hx).2.1, positive_mono h fun _ hz ↦
      ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hz).1, (ZFSet.mem_sep.mp hz).2.2⟩⟩
  rintro ⟨hp, h⟩
  exact positive_mono h fun _ hz ↦ ZFSet.mem_sep.mpr
    ⟨(ZFSet.mem_sep.mp hz).1, hp, (ZFSet.mem_sep.mp hz).2⟩

/-- Joint positivity with a restriction on the second variable, by first
testing positivity in the first variable. -/
theorem joint_over_iff (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hp : p ∈ borel V X n)
    (h : BorelPair V X m n R) :
    (JointPositive V X m n fun x z ↦ z ∈ p ∧ R x z) ↔
      Positive V X n (ZFSet.sep (SectionPositive V X m (fun z x ↦ R x z)) p) := by
  have hb := (BorelPair.right hx hn hp).and h hx
  rw [hb.jointPositive_iff hx hr hs hf hm hn, hb.fubini hx hr hs hf hm hn]
  refine iff_of_eq (congrArg (Positive V X n) (ZFSet.ext fun z ↦ ?_))
  rw [ZFSet.mem_sep, ZFSet.mem_sep, SectionPositive, positive_and_const]
  exact and_iff_right_of_imp fun h ↦ borel_sub hx (trans omega_mem hn) hp h.1

/-- Testing in the other order produces many parameter tuples with positive
answers below the condition. -/
theorem joint_over_fibres (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hp : p ∈ borel V X n)
    (h : BorelPair V X m n R) :
    (JointPositive V X m n fun x z ↦ z ∈ p ∧ R x z) ↔
      Positive V X m (ZFSet.sep (fun x ↦ Positive V X n (ZFSet.sep (R x) p))
        (tuples V X m)) := by
  rw [((BorelPair.right hx hn hp).and h hx).jointPositive_iff hx hr hs hf hm hn]
  refine iff_of_eq (congrArg (Positive V X m) (ZFSet.ext fun x ↦ ?_))
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ iff_of_eq (congrArg (Positive V X n) (ZFSet.ext fun z ↦ ?_))
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_iff_right_of_imp fun h ↦ borel_sub hx (trans omega_mem hn) hp h.1

end TopologyByExample.Forcing.CaptureTraces

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureVertices CaptureFrame CaptureStart Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n m D p x : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {G : Set ZFSet.{u}}
  (C : PositiveCone V X n)

/-- An old countable set is avoided by the generic tuple. -/
theorem eventually_avoids (hr : X ⊆ omegaFunsIn V)
    (hg : IsGeneric C.poset G) (hd : D ∈ cntSubsetsIn V X) :
    ∀ᶠ z in C.filter hg, CaptureVertices.Avoids n z D := by
  by_contra hn
  obtain ⟨p, hp, h⟩ := (C.sets.eventually_iff hg).mp
    ((C.eventually_not hg (test_avoids C.ground hr C.arity hd)).mpr hn)
  obtain ⟨hm, hs, hc⟩ := (mem_cntSubsetsIn C.ground).mp hd
  obtain ⟨z, -, -, ha, hz⟩ := C.pos (hg.subset hp) D hm hs hc
  exact h z hz ha

/-- For each fixed tuple its entries avoid the generic tuple. -/
theorem eventually_disjoint (hr : X ⊆ omegaFunsIn V) (hg : IsGeneric C.poset G)
    (hm : m ∈ ZFSet.omega) (hx : x ∈ tuples V X m) :
    ∀ᶠ z in C.filter hg, CaptureVertices.Avoids m x (ran z) := by
  refine ((C.eventually_tuple hg).and
    (C.eventually_avoids hr hg (tuple_exclusions C.ground hm hx))).mono ?_
  rintro z ⟨hz, ha⟩ i hi h
  obtain ⟨j, hj, he⟩ := (CohenSymmetry.range_iff ((mem_tuples C.ground C.arity).mp hz)).mp h
  exact ha _ hj ((CohenSymmetry.range_iff ((mem_tuples C.ground hm).mp hx)).mpr ⟨_, hi, he.symm⟩)

/-- A family of positive sections gives a positive answer at a fresh parameter. -/
theorem refine_section (hr : X ⊆ omegaFunsIn V) (hs : Sections V X) (hf : FreshSections V X)
    (hm : m ∈ ZFSet.omega) (h : BorelPair V X m n R) (hp : p ∈ C.poset.P)
    (ha : ∀ z ∈ p, SectionPositive V X m (fun z x ↦ R x z) z) (hd : D ∈ cntSubsetsIn V X) :
    ∃ q ∈ C.poset.P, C.poset.Le q p ∧ ∃ x ∈ tuples V X m,
      Distinct m x ∧ CaptureVertices.Avoids m x D ∧ ∀ z ∈ q, R x z := by
  have hb := C.borel_of_mem hp
  have hpos := (joint_over_iff C.ground hr hs hf hm C.arity hb h).mpr
    (positive_mono (C.pos hp) fun z hz ↦ ZFSet.mem_sep.mpr ⟨hz, ha z hz⟩)
  have h' := (joint_over_fibres C.ground hr hs hf hm C.arity hb h).mp hpos
  obtain ⟨hdm, hds, hdc⟩ := (mem_cntSubsetsIn C.ground).mp hd
  obtain ⟨x, hx, dx, ax, hx'⟩ := h' _ hdm hds hdc
  have hle := (C.restrict_le hp (h.fibre C.ground hm C.arity hx)).mpr (ZFSet.mem_sep.mp hx').2
  exact ⟨_, hle.mem_left, hle, _, hx, dx, ax, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩

end TopologyByExample.Forcing.PositiveCone
