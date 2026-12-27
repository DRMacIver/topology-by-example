/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Tests.JointOps
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.ChainEarly
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Settled

/-!
# Provisional choices for a stage of the guide construction

Suppose two guides realize the same state. On the club where the
state settles all earlier tests, the two sets of comparison tables
agree on earlier arrays. The same holds for the two sets of least
transversals and for the decisions on earlier numerical fields.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel Capture.Trace Germ Program
open Levels (Standard Agreement Valid)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B D L r A C U E Q c U' E' Q' c' f e δ t d q : ZFSet.{u}} {N : Device.{u}}

/-- A trial filter realizes the earlier state. Its tables record comparisons
of variables and transversals of least rank. -/
def Trial (S B D r A C U E Q c : ZFSet.{u}) :=
  TestFilter B D U ∧ (∀ g ∈ C, ∀ t ∈ S, Large U (row g t)) ∧
    (∀ f ∈ A, ∀ g ∈ A, ∀ x ∈ S, ∀ y ∈ S, same E f g x y ↔ Equal U f g x y) ∧
    (∀ f ∈ A, ∀ x ∈ S, ∀ y ∈ S, fixed Q f x y ↔ Principal U f x y) ∧
    Standard S B r A E c

/-- Any two trial filters agree on the earlier tests at the given stage. -/
def Agrees (S L U U' : ZFSet.{u}) :=
  ∀ g ∈ L, ∀ t ∈ S, ∀ R : ZFSet.{u} → Prop, (∀ z ∈ S, row g t z ↔ R z) →
    (Large U R ↔ Large U' R)

theorem large_congr {R T : ZFSet.{u} → Prop} (hu : TestFilter B D U) (hd : D ⊆ S)
    (he : ∀ z ∈ S, R z ↔ T z) : Large U R ↔ Large U T := by
  constructor
  · rintro ⟨a, ha, hh⟩
    exact ⟨a, ha, fun _ hz ↦ (he _ (hd (hu.sub _ ha hz))).mp (hh _ hz)⟩
  rintro ⟨a, ha, hh⟩
  exact ⟨a, ha, fun _ hz ↦ (he _ (hd (hu.sub _ ha hz))).mpr (hh _ hz)⟩

theorem Trial.agrees (h : Trial S B D r A C U E Q c) (h' : Trial S B D r A C U' E' Q' c')
    (hd : D ⊆ S) (hc : C ⊆ B) (hl : ∀ e ∈ L, Chain.Settled S B D C e) :
    Agrees S L U U' := by
  intro g hg t ht R he
  have hm : C ⊆ realized S B U :=
    fun _ hb ↦ ZFSet.mem_sep.mpr ⟨hc hb, h.2.1 _ hb⟩
  have hm' : C ⊆ realized S B U' :=
    fun _ hb ↦ ZFSet.mem_sep.mpr ⟨hc hb, h'.2.1 _ hb⟩
  exact (large_congr h.1 hd he).symm.trans
    (((hl _ hg).agree h.1 h'.1 hm hm' ht).trans (large_congr h'.1 hd he))

/-- The decisions on bounds and diffuseness cannot change. -/
theorem Agrees.valid (h : Agrees S L U U') (a : Domain S) (hm : JointMonitor S B L N q)
    (he : e ∈ L) (ht : t ∈ S) (hd : d ∈ ZFSet.omega) :
    Valid N q U e t d ↔ Valid N q U' e t d := by
  obtain ⟨g, hg, hh⟩ := hm.bounds _ he
  obtain ⟨b, hb, hb'⟩ := hm.sizes _ he
  exact and_congr (h g hg _ (a.pair ht (a.nat hd)) _ fun _ hz ↦ hh _ ht _ hz _ hd)
    (forall_congr' fun _ ↦ forall_congr' fun hn ↦ h b hb _ (a.pair ht (a.nat hn)) _
      fun _ hz ↦ hb' _ ht _ hz _ hn)

/-- Restricting the array ranks keeps the same initial segments. -/
theorem array_early (hr : Ranked V B r) (hf : f ∈ arraysOn S B S) :
    f ∈ early (arraysOn S B S) (restrict r (arraysOn S B S)) δ ↔ f ∈ early B r δ := by
  have hb := (ZFSet.mem_sep.mp hf).1
  rw [mem_early, mem_early, and_iff_right hf, and_iff_right hb,
    apply_restrict (isFunction_of_isFunc hr.inj.1) (by rw [dom_eq_of_isFunc hr.inj.1]; exact hb) hf]

/-- Comparison tables and their canonical transversals agree on all earlier arrays. -/
theorem Agrees.tables (h : Agrees S (early B r δ) U U') (a : Algebra S B)
    (hr : Ranked V B r) (hm : JointOps S B (early B r δ))
    (h₁ : Trial S B D r (arraysOn S B S) C U E Q c)
    (h₂ : Trial S B D r (arraysOn S B S) C U' E' Q' c') :
    Agreement S (arraysOn S B S) (restrict r (arraysOn S B S)) δ E Q c E' Q' c' := by
  let T := early (arraysOn S B S) (restrict r (arraysOn S B S)) δ
  have ht {f} (hf : f ∈ T) := (array_early hr (early_sub hf)).mp hf
  have he (f) (hf : f ∈ T) (g) (hg : g ∈ T) (x) (hx : x ∈ S) (y) (hy : y ∈ S) :
      same E f g x y ↔ same E' f g x y := by
    obtain ⟨b, hb, hh⟩ := hm.compare _ (ht hf) (early_sub hf) _ (ht hg) (early_sub hg)
    rw [h₁.2.2.1 _ (early_sub hf) _ (early_sub hg) _ hx _ hy,
      h₂.2.2.1 _ (early_sub hf) _ (early_sub hg) _ hx _ hy]
    exact h b hb _ (a.pair hx hy) _ (hh _ hx _ hy)
  refine ⟨he, ?_, fun _ hf ↦ Standard.agree a hr h₁.2.2.2.2 h₂.2.2.2.2 (early_sub hf)
    (he _ hf _ hf)⟩
  intro f hf x hx y hy
  obtain ⟨b, hb, hh⟩ := hm.constant _ (ht hf) (early_sub hf)
  rw [h₁.2.2.2.1 _ (early_sub hf) _ hx _ hy, h₂.2.2.2.1 _ (early_sub hf) _ hx _ hy]
  exact h b hb _ (a.pair hx hy) _ (hh _ hx _ hy)

end TopologyByExample.Forcing.CaptureSmall.JointCheck
