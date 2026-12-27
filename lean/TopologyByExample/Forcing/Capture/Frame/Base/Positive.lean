/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.SwapTests

/-!
# Positive finite intersections of requests

A request specifies a set of letters for each configuration. A scheme puts these
sets in a prospective filter. We can decide a family of binary questions at once
provided positivity can itself be tested uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y Y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Positivity on subsets of an alphabet. The ideal laws are imposed on arbitrary sets
of letters, including those outside the model. -/
structure Positive (S B : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop)
    (Y : ZFSet.{u} := ZFSet.omega) : Prop where
  /-- The alphabet is itself a test. -/
  letters : Y ∈ B
  /-- A positive set has a member. -/
  witness : ∀ ⦃R⦄, P R → ∃ l ∈ Y, R l
  /-- Positivity passes to supersets. -/
  mono : ∀ ⦃R T⦄, P R → (∀ l ∈ Y, R l → T l) → P T
  /-- A positive set covered by two sets makes one of the two positive. -/
  cover : ∀ ⦃R T U⦄, P R → (∀ l ∈ Y, R l → T l ∨ U l) → P T ∨ P U
  /-- Positivity can be tested uniformly in the parameters. -/
  test : ∀ ⦃G⦄, Binary S B G → Unary S B fun u ↦ P (G u)

/-- A family of requests with positive finite intersections. -/
structure Scheme (S B : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop)
    (Γ : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Each request is given by a uniform test. -/
  test : Binary S B Γ
  /-- Any finitely many of the requests can be met together on a positive set. -/
  joint : ∀ t, Small S t → P (fun l ↦ ∀ u ∈ t, Γ u l)

/-- Every old request follows from an individual new request. -/
def Refines (S : ZFSet.{u}) (Δ Γ : ZFSet.{u} → ZFSet.{u} → Prop)
    (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∀ u ∈ S, ∃ z ∈ S, ∀ l ∈ Y, Δ z l → Γ u l

/-- Requests are inherited along a chain. -/
theorem Refines.trans {Θ : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Refines S Θ Δ Y) (h' : Refines S Δ Γ Y) : Refines S Θ Γ Y := by
  intro u hu
  obtain ⟨z, hz, hz'⟩ := h' u hu
  obtain ⟨w, hw, hw'⟩ := h z hz
  exact ⟨_, hw, fun l hl he ↦ hz' l hl (hw' l hl he)⟩

namespace Scheme

/-- The letters meeting the specified finite lists of old requests, positive answers
and negative answers. -/
def meet (Γ E : ZFSet.{u} → ZFSet.{u} → Prop) (t p q l : ZFSet.{u}) : Prop :=
  (∀ u ∈ t, Γ u l) ∧ (∀ u ∈ p, E u l) ∧ ∀ u ∈ q, ¬ E u l

/-- Every choice of finitely many old requests is compatible with the answers. -/
def Accepts (S : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop)
    (Γ E : ZFSet.{u} → ZFSet.{u} → Prop) (_a p q : ZFSet.{u}) : Prop :=
  ∀ t, Small S t → P (meet Γ E t p q)

/-- Simultaneous acceptance is a test. -/
theorem accepts_test (F : Frame V S X B) (hP : Positive S B P Y) (hΓ : Scheme S B P Γ)
    (hE : Binary S B E) : Ternary S B (Accepts S P Γ E) := by
  have h := F.alg
  have hg : Binary S B (fun z ↦ meet Γ E (unpack z).1 (unpack (unpack z).2).1
      (unpack (unpack z).2).2) := by
    unfold meet
    trace_def h [hΓ.test, hE]
  have ht : Ternary S B (fun _ p q ↦ ∀ t ∈ S, Small S t →
      P (meet Γ E (unpack (ZFSet.pair t (ZFSet.pair p q))).1
        (unpack (unpack (ZFSet.pair t (ZFSet.pair p q))).2).1
        (unpack (unpack (ZFSet.pair t (ZFSet.pair p q))).2).2)) := by
    trace_def h [hP.test hg, F.small_unary]
  refine Read.of_iff h.toDomain ht fun ρ _ ↦ ?_
  simp only [unpack_pair]
  exact ⟨fun he t ht ↦ he t (ht.mem h.toDomain) ht, fun he t _ ht ↦ he t ht⟩

/-- The ideal law gives the extension axiom for binary decisions. -/
theorem accepts_rule (F : Frame V S X B) (hP : Positive S B P Y) (hΓ : Scheme S B P Γ)
    (hE : Binary S B E) : Rule S B (Accepts S P Γ E) where
  test := accepts_test F hP hΓ hE
  start _ _ t ht := hP.mono (hΓ.joint t ht) fun l _ he ↦ ⟨he, by simp⟩
  separate _ _ _ _ _ _ ha u hp hq := by
    obtain ⟨l, _, _, h₁, h₂⟩ := hP.witness (ha ∅ .empty)
    exact h₂ u hq (h₁ u hp)
  weaken _ _ _ _ _ _ _ _ ha hp hq t ht := hP.mono (ha t ht) fun _ _ he ↦
    ⟨he.1, fun u hu ↦ he.2.1 u (hp hu), fun u hu ↦ he.2.2 u (hq hu)⟩
  extend a p q _ _ _ ha x _ := by
    by_cases h : Accepts S P Γ E a (insert x p) q
    · exact .inl h
    unfold Accepts at h
    push Not at h
    obtain ⟨t, ht, hn⟩ := h
    right
    intro s hs
    refine (hP.cover (ha _ (ht.union hs)) ?_).resolve_left hn
    intro l _ he
    by_cases hx : E x l
    · refine .inl ⟨fun u hu ↦ he.1 _ (ZFSet.mem_union.mpr (.inl hu)), ?_, he.2.2⟩
      intro u hu
      rcases ZFSet.mem_insert_iff.mp hu with rfl | hu
      · exact hx
      · exact he.2.1 u hu
    · refine .inr ⟨fun u hu ↦ he.1 _ (ZFSet.mem_union.mpr (.inr hu)), he.2.1, ?_⟩
      intro u hu
      rcases ZFSet.mem_insert_iff.mp hu with rfl | hu
      · exact hx
      · exact he.2.2 u hu

end Scheme

end Trace

end TopologyByExample.Forcing.Capture
