/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Tests.JointOps
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Recognize

/-!
# Tracking parameters of a finite joint request

The parameter of each test can be paired with other parameters on
either side. Thus a finite family of tests can be read with one
parameter, using only earlier test codes. For a moving variable we
track its countable support as well as its graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open Capture.Trace Germ Program
open Diagram (Tracked Name Field)

variable {V : Set ZFSet.{u}} {S X B L W W' v f t x : ZFSet.{u}}
  {R T : ZFSet.{u} → Prop} {F F' : Name.{u}} {G : Field.{u}}

/-- Presentation of a letter event by an earlier row. -/
def Prior (S L : ZFSet.{u}) (R : ZFSet.{u} → Prop) (t : ZFSet.{u}) :=
  ∃ g ∈ L, ∀ z ∈ S, row g t z ↔ R z

/-- Presentation of a variable together with a list of possible values. -/
def Names (S B L W : ZFSet.{u}) (F : Name.{u}) (t : ZFSet.{u}) :=
  (∃ f ∈ L, f ∈ arraysOn S B S ∧ ∀ z ∈ S, atLetter f t z = F z) ∧
  ∃ v ∈ L, Basis S B W v ∧ ∀ z ∈ S, F z ∈ Set.range (seq v t)

/-- Presentation of a numerical field together with its basis. -/
def Reads (S B L W : ZFSet.{u}) (G : Field.{u}) (t : ZFSet.{u}) :=
  ∃ v ∈ L, Basis S B W v ∧ seq v t = G.1 ∧ ∃ e ∈ L,
    ∀ z ∈ S, series e (ZFSet.pair t z) = G.2 z

private theorem track (a : Domain S) (k : JointOps S B L)
    (ht : t ∈ S) (h : R t)
    (hp : ∀ {q : ZFSet.{u} → ZFSet.{u}}, Expr S q → JointPull S B L q →
      ∀ u ∈ S, R (q u) → R u) : Tracked S R := by
  refine ⟨⟨_, ht, h⟩, fun _ hx _ hy he ↦ hp (.left .var) k.left _ (a.pair hx hy) ?_,
    fun _ hx _ hy he ↦ hp (.right .var) k.right _ (a.pair hx hy) ?_⟩ <;>
    simpa only [unpack_pair]

theorem Prior.track (h : Prior S L R t) (a : Domain S) (k : JointOps S B L) (ht : t ∈ S) :
    Tracked S (Prior S L R) := by
  apply JointCheck.track a k ht h
  rintro q _ hp u hu ⟨g, hg, he⟩
  obtain ⟨g', hg', he'⟩ := hp.prior g hg
  exact ⟨_, hg', fun _ hz ↦ (he' _ hu _ hz).trans (he _ hz)⟩

theorem Names.track (h : Names S B L W F t) (D : Frame V S X B) (k : JointOps S B L)
    (ht : t ∈ S) : Tracked S (Names S B L W F) := by
  apply JointCheck.track D.alg.toDomain k ht h
  rintro q hq hp u hu ⟨⟨g, hg, ha, he⟩, v, hv, hb, hh⟩
  obtain ⟨g', hg', ha', he'⟩ := hp.array g hg ha
  obtain ⟨v', hv', hb', hh'⟩ := hp.natural.basis D hq hv hb
  exact ⟨⟨_, hg', ha', fun _ hz ↦ (he' _ hu _ hz).trans (he _ hz)⟩, _, hv', hb',
    fun z hz ↦ by rw [hh' _ hu]; exact hh _ hz⟩

theorem Reads.track (h : Reads S B L W G t) (D : Frame V S X B) (k : JointOps S B L)
    (ht : t ∈ S) : Tracked S (Reads S B L W G) := by
  apply JointCheck.track D.alg.toDomain k ht h
  rintro q hq hp u hu ⟨v, hv, hb, he, e, hg, hh⟩
  obtain ⟨v', hv', hb', he'⟩ := hp.natural.basis D hq hv hb
  obtain ⟨g', hg', hh'⟩ := hp.field e hg
  exact ⟨_, hv', hb', (he' _ hu).trans he, _, hg',
    fun _ hz ↦ (hh' _ hu _ hz).trans (hh _ hz)⟩

/-- The prior constraints can be combined into one earlier test. -/
theorem Prior.and (a : Domain S) (k : JointOps S B L)
    (h : Tracked S (Prior S L R)) (h' : Tracked S (Prior S L T)) :
    Tracked S (Prior S L fun z ↦ R z ∧ T z) := by
  obtain ⟨t, ht, ⟨g, hg, he⟩, f, hf, he'⟩ := (h.and a h').point
  exact Prior.track ⟨_, k.basic.inter _ hg _ hf,
    fun _ hz ↦ ZFSet.mem_inter.trans (and_congr (he _ hz) (he' _ hz))⟩ a k ht

theorem Prior.top (a : Domain S) (k : JointOps S B L) :
    Tracked S (Prior S L fun _ ↦ True) :=
  Prior.track ⟨_, k.basic.full, fun _ hz ↦ iff_true_intro (a.pair a.empty hz)⟩ a k a.empty

/-- Testing equality of two available names uses only an earlier row. -/
theorem Names.equal (a : Domain S) (k : JointOps S B L)
    (h : Tracked S (Names S B L W F)) (h' : Tracked S (Names S B L W' F')) :
    Tracked S (Prior S L fun z ↦ F z = F' z) := by
  obtain ⟨t, ht, ⟨f, hf, hf', he⟩, _⟩ := h.point
  obtain ⟨x, hx, ⟨g, hg, hg', he'⟩, _⟩ := h'.point
  obtain ⟨b, hb, hh⟩ := k.compare _ hf hf' _ hg hg'
  exact Prior.track ⟨_, hb, fun _ hz ↦ by rw [hh _ ht _ hx _ hz, he _ hz, he' _ hz]⟩ a k
    (a.pair ht hx)

/-- Pair the parameter of the support list with that of the name. -/
theorem Names.pair (D : Frame V S X B) (k : JointOps S B L)
    (hf : f ∈ L) (ha : f ∈ arraysOn S B S) (hx : x ∈ S)
    (hv : v ∈ L) (hb : Basis S B W v) (ht : t ∈ S)
    (hs : ∀ z ∈ S, atLetter f x z ∈ Set.range (seq v t)) :
    Tracked S (Names S B L W (atLetter f x)) := by
  obtain ⟨g, hg, hg', he⟩ := k.right.array f hf ha
  obtain ⟨u, hu, hu', he'⟩ := k.left.natural.basis D (.left .var) hv hb
  have hp := D.alg.pair ht hx
  refine Names.track ⟨⟨_, hg, hg', fun _ hz ↦ ?_⟩, _, hu, hu', fun _ hz ↦ ?_⟩ D k hp
  · simpa only [unpack_pair] using he _ hp _ hz
  rw [he' _ hp, unpack_pair]
  exact hs _ hz

end TopologyByExample.Forcing.CaptureSmall.JointCheck
