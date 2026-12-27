/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Requested
public import TopologyByExample.Forcing.Capture.Signs.Small.CompareTables
public import TopologyByExample.Forcing.Capture.Signs.Small.Recognize

/-!
# Decisions already made by a family of requests

A provisional collection of tables is required to respect the
decisions already made by earlier requests. On every such decision
its assertion of largeness agrees with the final filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

variable {C D' A : ZFSet.{u}}

/-- A proposed system of large sets respects earlier decisions. -/
def Pledge (S B Ω π C D : ZFSet.{u}) :=
  ∀ α ∈ Ω, (∀ a ∈ apply D α, a ⊆ ZFSet.omega) ∧ ∀ g ∈ B, ∀ t ∈ S,
    (Requested S B Ω π C α (row g t) → Large (apply D α) (row g t)) ∧
    (Requested S B Ω π C α (fun l ↦ ¬ row g t l) → ¬ Large (apply D α) (row g t))

/-- A proposed pair of tables gives the result of comparison at
every common level. -/
def Coherent (S A Ω π D E Q : ZFSet.{u}) :=
  (∀ i ∈ A, ∀ j ∈ A, ∀ x ∈ S, ∀ y ∈ S, ∀ γ ∈ Ω, height i ⊆ γ → height j ⊆ γ →
    (same E i j x y ↔ Large (apply D γ) fun l ↦ read π γ i x l = read π γ j y l)) ∧
  ∀ i ∈ A, ∀ x ∈ S, ∀ y ∈ S, fixed Q i x y ↔ Fixed D i x y

theorem Codes.coherent (K : Context V S X B Ω π P I) (H : Family V S B Ω π P D)
    (h : Codes V S B Ω π D E Q) : Coherent S (indices S B Ω) Ω π D E Q :=
  ⟨fun _ hi _ hj _ hx _ hy _ hγ ha hb ↦ (h.fact.1 _ hi _ hj _ hx _ hy).trans
    (match_iff K H hi hj hx hy hγ ha hb), h.fact.2⟩

theorem pledge (K : Context V S X B Ω π P I)
    (H : Family V S B Ω π P D) (hc : Contains S D C) : Pledge S B Ω π C D := by
  intro α hα
  refine ⟨fun _ ha ↦ (H.ultra _ hα).nat ha, fun g hg t ht ↦ ?_⟩
  constructor
  · rintro ⟨β, hβ, hs, b, _, hb, u, hu, he⟩
    have hg' := trans K.stored.tests hg
    have ht' := trans K.stored.domain ht
    exact (change H hα hβ hs (R := row g t) (by unfold row; zfdef)).mp
      ((H.ultra _ hβ).mono (hc β b hb _ hu) he)
  rintro ⟨β, hβ, hs, b, _, hb, u, hu, he⟩ h
  exact (H.ultra _ hβ).disjoint (H.lift hβ hα hs h)
    ((H.ultra _ hβ).mono (hc β b hb _ hu) he)

theorem Pledge.row_iff (h : Pledge S B Ω π C D) (h' : Pledge S B Ω π C D')
    (hα : α ∈ Ω) (hg : g ∈ B) (ht : t ∈ S) (hd : Decided S B Ω π α g C) :
    Large (apply D α) (row g t) ↔ Large (apply D' α) (row g t) := by
  have he := (h _ hα).2 _ hg _ ht
  have he' := (h' _ hα).2 _ hg _ ht
  rcases hd.for_param ht with hh | hh
  · exact iff_of_true (he.1 hh) (he'.1 hh)
  exact iff_of_false (he.2 hh) (he'.2 hh)

theorem Pledge.large_iff (h : Pledge S B Ω π C D)
    (hα : α ∈ Ω) (he : ∀ l ∈ ZFSet.omega, row g t l ↔ R l) :
    Large (apply D α) (row g t) ↔ Large (apply D α) R := by
  constructor
  · rintro ⟨a, ha, hh⟩
    exact ⟨_, ha, fun _ hl ↦ (he _ ((h _ hα).1 _ ha hl)).mp (hh _ hl)⟩
  rintro ⟨a, ha, hh⟩
  exact ⟨_, ha, fun _ hl ↦ (he _ ((h _ hα).1 _ ha hl)).mpr (hh _ hl)⟩

/-- The decisions available for all earlier rows. -/
def Locked (S B Ω π C L δ : ZFSet.{u}) :=
  ∀ α ∈ Ω, α ∈ δ → ∀ g ∈ L, Decided S B Ω π α g C

theorem Locked.agree (h : Locked S B Ω π C L δ) (hs : L ⊆ B)
    (hd : Pledge S B Ω π C D) (hd' : Pledge S B Ω π C D') (hα : α ∈ Ω) (ha : α ∈ δ)
    (ht : t ∈ S) (he : Diagram.Old L R t) :
    Large (apply D α) R ↔ Large (apply D' α) R := by
  obtain ⟨g, hg, he⟩ := he
  exact (hd.large_iff hα he).symm.trans
    ((hd.row_iff hd' hα (hs hg) ht (h _ hα ha _ hg)).trans (hd'.large_iff hα he))

end Levels

end TopologyByExample.Forcing.CaptureSmall
