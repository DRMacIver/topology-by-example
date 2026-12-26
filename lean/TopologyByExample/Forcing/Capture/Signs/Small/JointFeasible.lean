/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointTracked
public import TopologyByExample.Forcing.Capture.Signs.Small.ReduceNames

/-!
# Finite consequences of the joint requirements

A finite request uses one prior event, finitely many pairwise distinct
moving germs, and finitely many diffuse fields with common bounds.
To accommodate additional fields, enlarge the pool and the two
natural bounds. All the codes still have earlier presentations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open Filter Capture.Trace Germ Walsh Program
open Diagram (Tracked Name Field Near Matches Separated)

variable {V : Set ZFSet.{u}} {S X B L W W' U Y Z : ZFSet.{u}} {R T : ZFSet.{u} → Prop}
  {F : Name.{u}} {G : Field.{u}} {d n d' : ℕ} {σ : Name.{u} → Prop}

/-- A variable on an earlier countable support escaping every constant. -/
structure Moves (S B L W U : ZFSet.{u}) (F : Name.{u}) : Prop where
  /-- Presentation of the variable and a support. -/
  code : Tracked S (Names S B L W F)
  /-- The germ is moving. -/
  moves : ∀ x ∈ S, Large U fun z ↦ F z ≠ x

/-- A field of bounded weight and uniformly small coefficients along the filter. -/
structure Light (S B L W U : ZFSet.{u}) (d : ℕ) (G : Field.{u}) : Prop where
  /-- Presentation of the field and its basis. -/
  code : Tracked S (Reads S B L W G)
  /-- Degree and total weight bound. -/
  bounded : Large U fun z ↦ Weight (G.2 z) d d
  /-- Uniform bounds on individual coefficients. -/
  faint : ∀ n, Large U fun z ↦ ∀ s, |G.2 z s| ≤ threshold n

/-- A consequence of one finite request over an earlier permitted pool. -/
def Feasible (S B L Y U Z : ZFSet.{u}) (σ : Name.{u} → Prop) (R : ZFSet.{u} → Prop) :=
  ∃ W ∈ L, ZFSet.omega ⊆ W ∧ W ⊆ Y ∧
    ∃ T, Tracked S (Prior S L T) ∧ Large U T ∧
    ∃ A : Set (Name.{u}), A.Finite ∧ Separated U A ∧ (∀ F ∈ A, Moves S B L W U F) ∧
    ∃ H : Set (Field.{u}), H.Finite ∧ ∃ d n, (∀ G ∈ H, Light S B L W U d G) ∧
    ∀ z ∈ S, T z → (∀ F ∈ A, Matches σ Z F z) → (∀ G ∈ H, Near Z n G z) → R z

/-- Requirements that can be adjoined to any finite request. -/
def Adds (S B L Y U Z : ZFSet.{u}) (σ : Name.{u} → Prop) (R : ZFSet.{u} → Prop) :=
  ∀ T, Feasible S B L Y U Z σ T → Feasible S B L Y U Z σ fun z ↦ T z ∧ R z

theorem Moves.enlarge (h : Moves S B L W U F) (a : W ⊆ W') (D : Frame V S X B)
    (k : JointOps S B L) : Moves S B L W' U F := by
  obtain ⟨t, ht, hf, v, hv, hb, he⟩ := h.code.point
  exact ⟨Names.track ⟨hf, _, hv, ⟨hb.toArray, hb.inj, fun _ ht i ↦ a (hb.pool ht i)⟩, he⟩
    D k ht, h.moves⟩

theorem Light.enlarge (h : Light S B L W U d G) (a : W ⊆ W') (hd : d ≤ d')
    (D : Frame V S X B) (k : JointOps S B L) : Light S B L W' U d' G := by
  obtain ⟨t, ht, v, hv, hb, he⟩ := h.code.point
  refine ⟨Reads.track ⟨_, hv, ⟨hb.toArray, hb.inj, fun _ ht i ↦ a (hb.pool ht i)⟩, he⟩
    D k ht, ?_, h.faint⟩
  obtain ⟨b, hb, hh⟩ := h.bounded
  exact ⟨b, hb, fun _ hz ↦ (hh _ hz).mono hd (by exact_mod_cast hd)⟩

theorem Feasible.mono (h : Feasible S B L Y U Z σ R) (he : ∀ z ∈ S, R z → T z) :
    Feasible S B L Y U Z σ T := by
  obtain ⟨W, hw, hn, hy, P, hp, hl, A, ha, hs, hm, H, hh, d, n, hf, hr⟩ := h
  exact ⟨W, hw, hn, hy, P, hp, hl, A, ha, hs, hm, H, hh, d, n, hf,
    fun z hz a b c ↦ he _ hz (hr z hz a b c)⟩

theorem Adds.mono (h : Adds S B L Y U Z σ R) (he : ∀ z ∈ S, R z → T z) :
    Adds S B L Y U Z σ T :=
  fun _ ht ↦ (h _ ht).mono fun _ hz hh ↦ ⟨hh.1, he _ hz hh.2⟩

theorem Adds.top : Adds S B L Y U Z σ fun _ ↦ True :=
  fun _ h ↦ h.mono fun _ _ hx ↦ ⟨hx, trivial⟩

theorem Feasible.top (a : Domain S) (k : JointOps S B L) (p : LetterFilter U S)
    (hω : ZFSet.omega ⊆ Y) : Feasible S B L Y U Z σ fun _ ↦ True :=
  ⟨_, k.basic.nat, fun _ h ↦ h, hω, _, Prior.top a k,
    (p.large _).mpr (Eventually.of_forall fun _ ↦ trivial),
    ∅, Set.finite_empty, by simp [Separated], by simp, ∅, Set.finite_empty,
    0, 0, by simp, fun _ _ _ _ _ ↦ trivial⟩

theorem Adds.prior (a : Domain S) (k : JointOps S B L) (p : LetterFilter U S)
    (ho : Tracked S (Prior S L R)) (hr : Large U R) : Adds S B L Y U Z σ R := by
  rintro _ ⟨W, hw, hn, hy, P, hp, hl, A, ha, hs, hm, H, hh, d, n, hf, he⟩
  exact ⟨W, hw, hn, hy, _, Prior.and a k hp ho, (p.large _).mpr
    (((p.large _).mp hl).and ((p.large _).mp hr)), A, ha, hs, hm, H, hh, d, n, hf,
    fun _ hz h hu hv ↦ ⟨he _ hz h.1 hu hv, h.2⟩⟩

theorem Adds.field (D : Frame V S X B) (k : JointOps S B L) (hw' : W' ∈ L)
    (hy' : W' ⊆ Y) (h : Light S B L W' U d' G) : Adds S B L Y U Z σ (Near Z n G) := by
  rintro R ⟨W, hw, hn, hy, T, ht, hl, A, ha, hs, hm, H, hh, d, m, hf, he⟩
  have h₁ : W ⊆ W ∪ W' := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have h₂ : W' ⊆ W ∪ W' := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  refine ⟨_, k.basic.union _ hw _ hw', fun _ h ↦ h₁ (hn h), fun _ h ↦
    (ZFSet.mem_union.mp h).elim (fun h ↦ hy h) (fun h ↦ hy' h), T, ht, hl, A, ha, hs,
    fun _ h ↦ (hm _ h).enlarge h₁ D k, insert G H, hh.insert G, max d d', max m n, ?_, ?_⟩
  · rintro G' (rfl | hg)
    · exact h.enlarge h₂ (le_max_right ..) D k
    exact (hf _ hg).enlarge h₁ (le_max_left ..) D k
  intro z hz ht ha hh
  exact ⟨he _ hz ht ha fun _ hg ↦ (hh _ (Set.mem_insert_of_mem _ hg)).weaken (le_max_left ..),
    (hh _ (Set.mem_insert _ _)).weaken (le_max_right ..)⟩

end TopologyByExample.Forcing.CaptureSmall.JointCheck
