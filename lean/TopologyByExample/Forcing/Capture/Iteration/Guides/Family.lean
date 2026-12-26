/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Consistent

/-!
# Legitimacy of requests already accepted

Eventual truths pass up to a higher level. The family accepting any given
finite list of requests witnesses their joint consistency.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

variable {R T : ZFSet.{u} → Prop}

namespace Ultra

variable (h : Ultra V U)
include h

/-- All filter members consist of natural numbers. -/
theorem nat (ha : A ∈ U) : A ⊆ ZFSet.omega :=
  ((mem_powersetIn omega_mem).mp (h.sub ha)).2

/-- Eventual assertions weaken on the alphabet. -/
theorem mono (hr : Large U R) (he : ∀ l ∈ ZFSet.omega, R l → T l) : Large U T := by
  obtain ⟨A, ha, hh⟩ := hr
  exact ⟨_, ha, fun l hl ↦ he l (h.nat ha hl) (hh l hl)⟩

/-- Finite intersections of eventual assertions. -/
theorem finite {t : Set ZFSet.{u}} {F : ZFSet.{u} → ZFSet.{u} → Prop}
    (ht : t.Finite) (hf : ∀ z ∈ t, Large U (F z)) : Large U (fun l ↦ ∀ z ∈ t, F z l) := by
  induction t, ht using Set.Finite.induction_on with
  | empty => exact ⟨_, h.top, by simp⟩
  | @insert x t _ _ ih =>
    obtain ⟨a, ha, ha'⟩ := hf x (Set.mem_insert _ _)
    obtain ⟨b, hb, hb'⟩ := ih fun z hz ↦ hf z (Set.mem_insert_of_mem _ hz)
    refine ⟨_, h.inter a ha b hb, ?_⟩
    rintro l hl z (rfl | hz)
    · exact ha' l (ZFSet.mem_inter.mp hl).1
    exact hb' l (ZFSet.mem_inter.mp hl).2 z hz

/-- If an assertion holds eventually, the opposite cannot. -/
theorem disjoint (hr : Large U R) (ht : Large U fun l ↦ ¬ R l) : False := by
  obtain ⟨_, _, he, hn⟩ := h.both hr ht
  exact hn he

/-- An internal letter set belongs to the filter just when it contains a member. -/
theorem mem_iff (ha : A ∈ powersetIn V ZFSet.omega) :
    A ∈ U ↔ Large U (fun l ↦ l ∈ A) :=
  ⟨fun he ↦ ⟨A, he, fun _ hh ↦ hh⟩, h.of_large ha⟩

end Ultra

namespace Family

variable (h : Family V S B Ω π P D)
include h

/-- Filter values belong to the model. -/
theorem value (ha : α ∈ Ω) : apply D α ∈ V :=
  ((mem_powersetIn (powersetIn_mem omega_mem)).mp (apply_mem_codomain h.func ha)).1

/-- A large assertion at one level pulls back to a large assertion. -/
theorem lift (hβ : β ∈ Ω) (hα : α ∈ Ω) (he : α ⊆ β) (hr : Large (apply D α) R) :
    Large (apply D β) fun l ↦ R (down π β α l) := by
  obtain ⟨A, ha, hh⟩ := hr
  obtain ⟨A', ha', hh'⟩ := h.pull β hβ α hα he A ha
  exact ⟨_, ha', fun l hl ↦ hh _ (hh' l hl)⟩

/-- Internal letter sets can be tested at any higher level. -/
theorem lift_iff (hβ : β ∈ Ω) (hα : α ∈ Ω) (he : α ⊆ β)
    (ha : A ∈ powersetIn V ZFSet.omega) :
    Large (apply D β) (fun l ↦ down π β α l ∈ A) ↔ A ∈ apply D α := by
  refine ⟨fun h' ↦ ((h.ultra _ hα).ultra _ ha).resolve_right fun hn ↦ ?_, h.pull β hβ α hα he A⟩
  obtain ⟨l, _, hy, hn⟩ := (h.ultra _ hβ).both h' (h.pull β hβ α hα he _ hn)
  exact (ZFSet.mem_sdiff.mp hn).2 hy

/-- Realized schemes are jointly consistent. -/
theorem consistent_of_contains (hp : Positive S B P) (hs : C ⊆ ZFSet.prod Ω B)
    (hc : Contains S D C) : Consistent S B Ω π P C where
  sub := hs
  joint t ht ha β hβ he := by
    have hh : ∀ z ∈ t, Large (apply D β) (holds π β z) := by
      intro z hz
      obtain ⟨y, hy, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ha z hz)
      obtain ⟨α, hα, g, -, rfl⟩ := ZFSet.mem_prod.mp (hs hy)
      have hsub : α ⊆ β := by simpa only [level, unpack_pair] using he _ hz
      exact (h.ultra _ hβ).mono (h.lift hβ hα hsub (hc _ _ hy u hu)) fun l _ hh ↦
        holds_inst.mpr hh
    obtain ⟨A, ha', hf⟩ := (h.ultra _ hβ).finite ht hh
    exact hp.mono (h.positive β hβ A ha') fun l _ hl ↦ hf l hl

/-- Cofinal initial requests make a level filter nonprincipal. -/
theorem free (hα : α ∈ Ω)
    (he : ∀ n ∈ ZFSet.omega, Large (apply D α) (fun l ↦ n ∈ l)) :
    Narrow.IsUltra V (apply D α) := by
  have hu := h.ultra _ hα
  refine ⟨hu.top, hu.sub, fun A ha n hn ↦ ?_, hu.inter, hu.ultra⟩
  exact hu.both (he n hn) (R := fun l ↦ n ∈ l) (T := fun l ↦ l ∈ A) ⟨_, ha, fun _ h ↦ h⟩

end Family

end TopologyByExample.Forcing.CaptureGuides
