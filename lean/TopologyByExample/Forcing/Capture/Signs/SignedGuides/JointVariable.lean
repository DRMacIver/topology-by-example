/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointFeasible
public import TopologyByExample.Forcing.Capture.Signs.Projections.JointStation
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Demand

/-!
# Adjoining a variable to a finite joint request

If the germ already occurs, require equality with its earlier
representative and keep the same sign. Otherwise it differs on a
filter member from each previous variable and may be adjoined
directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Filter Capture.Trace Germ JointCheck
open Diagram (Tracked Name Matches Separated Compatible)
open Levels (Moving Wanted)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B L W W' U Y Z k f x : ZFSet.{u}} {R : ZFSet.{u} → Prop}
  {F : Name.{u}} {σ : Name.{u} → Prop} (p : JointStation V S X B U k)

namespace JointStation

/-- The sign specified by a presentation of the germ. -/
def prefers (Z : ZFSet.{u}) (F : Name.{u}) :=
  ∃ f ∈ arraysOn S B S, ∃ x ∈ S, Large U (fun z ↦ atLetter f x z = F z) ∧
    Wanted S (arraysOn S B S) p.E p.Q p.s p.w p.c k Z f x

theorem compatible (Z : ZFSet.{u}) : Compatible U (p.prefers Z) := by
  intro F G he
  have h {F G : Name.{u}} (he : ∀ᶠ z in p.letters.filter, F z = G z)
      (hp : p.prefers Z F) : p.prefers Z G := by
    obtain ⟨f, hf, x, hx, hl, hh⟩ := hp
    exact ⟨f, hf, x, hx, (p.letters.large _).mpr
      ((((p.letters.large _).mp hl).and he).mono fun _ h ↦ h.1.trans h.2), hh⟩
  have he' := (p.letters.large _).mp he
  exact ⟨h he', h (he'.mono fun _ h ↦ h.symm)⟩

theorem prefers_iff (hZ : Z ∈ B) (hf : f ∈ arraysOn S B S) (hx : x ∈ S) :
    p.prefers Z (atLetter f x) ↔ Wanted S (arraysOn S B S) p.E p.Q p.s p.w p.c k Z f x := by
  constructor
  · rintro ⟨g, hg, y, hy, he, z, hz, hl⟩
    exact ⟨z, hz, p.book.same_tagged p.frame.alg hg hf hy hx (p.frame.alg.sub hZ hz)
      ((p.tables.eq hg hf hy hx).mpr he) hl⟩
  exact fun h ↦ ⟨f, hf, x, hx, (p.letters.large _).mpr (Eventually.of_forall fun _ ↦ rfl), h⟩

include p in
theorem decide_prior (ho : JointOps S B L) (h : Tracked S (Prior S L R)) :
    Large U R ∨ Large U (fun z ↦ ¬ R z) := by
  obtain ⟨t, ht, g, hg, he⟩ := h.point
  have hr : Unary S B R := Read.of_iff p.frame.alg.toDomain
    ((binary_row p.frame.alg (ho.basic.sub hg)).app (.const ht) (.var 0))
    (fun _ hρ ↦ he _ (hρ 0))
  rw [p.letters.large, p.letters.large]
  exact p.decisions.decide _ hr

include p in
theorem escape (ho : JointOps S B L) (hf : f ∈ L) (ha : f ∈ arraysOn S B S)
    (hx : x ∈ S) (hm : Moving S p.Q f x) (y) (hy : y ∈ S) :
    Large U fun z ↦ atLetter f x z ≠ y := by
  have a := p.frame.alg.toDomain
  obtain ⟨g, hg, hh⟩ := ho.constant _ hf ha
  have hp : Prior S L (fun z ↦ atLetter f x z = y) (ZFSet.pair x y) :=
    ⟨g, hg, hh _ hx _ hy⟩
  exact (p.decide_prior ho (hp.track a ho (a.pair hx hy))).resolve_left
    fun he ↦ hm ⟨_, hy, (p.tables.fix ha hx hy).mpr he⟩

end JointStation

include p in
theorem JointCheck.Adds.name (ho : JointOps S B L) (hc : Compatible U σ)
    (hw' : W' ∈ L) (hy' : W' ⊆ Y) (h : Moves S B L W' U F) :
    Adds S B L Y U Z σ (Matches σ Z F) := by
  rintro R ⟨W, hw, hn, hy, T, ht, hl, A, ha, hs, hm, H, hh, d, n, hf, hr⟩
  have a := p.frame.alg.toDomain
  have he G (hg : G ∈ A) := Names.equal a ho h.code (hm _ hg).code
  by_cases eq : ∃ G ∈ A, Large U fun z ↦ F z = G z
  · obtain ⟨G, hg, hg'⟩ := eq
    refine ⟨W, hw, hn, hy, _, Prior.and a ho ht (he G hg), (p.letters.large _).mpr
      (((p.letters.large _).mp hl).and ((p.letters.large _).mp hg')), A, ha, hs, hm,
      H, hh, d, n, hf, ?_⟩
    intro z hz ht ha hh
    exact ⟨hr z hz ht.1 ha hh, (iff_of_eq (congrArg (fun x ↦ x ∈ Z) ht.2)).trans
      ((ha _ hg).trans (hc _ _ hg').symm)⟩
  have hne G (hg : G ∈ A) : Large U fun z ↦ F z ≠ G z :=
    (p.decide_prior ho (he G hg)).resolve_left fun hh ↦ eq ⟨G, hg, hh⟩
  have h₁ : W ⊆ W ∪ W' := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have h₂ : W' ⊆ W ∪ W' := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  refine ⟨_, ho.basic.union _ hw _ hw', fun _ h ↦ h₁ (hn h), fun _ h ↦
    (ZFSet.mem_union.mp h).elim (fun h ↦ hy h) (fun h ↦ hy' h), T, ht, hl, insert F A,
    ha.insert F, ?_, ?_, H, hh, d, n, fun _ hg ↦ (hf _ hg).enlarge h₁ le_rfl p.frame ho, ?_⟩
  · rintro G (rfl | hg) G' (rfl | hg') hgg
    · exact (hgg rfl).elim
    · exact hne _ hg'
    · obtain ⟨b, hb, he⟩ := hne _ hg
      exact ⟨b, hb, fun _ hz ↦ (he _ hz).symm⟩
    exact hs _ hg _ hg' hgg
  · rintro G (rfl | hg)
    · exact h.enlarge h₂ p.frame ho
    exact (hm _ hg).enlarge h₁ p.frame ho
  exact fun _ hz ht ha hh ↦ ⟨hr _ hz ht (fun _ hg ↦ ha _ (Set.mem_insert_of_mem _ hg)) hh,
    ha _ (Set.mem_insert _ _)⟩

end TopologyByExample.Forcing.CaptureSmall
