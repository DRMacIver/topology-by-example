/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Combine
public import TopologyByExample.Forcing.Capture.Frame.Base.Meeting
public import TopologyByExample.Forcing.Capture.Frame.Base.Stored

/-!
# Finite intersections along a chain

A finite list of requests taken from a chain of schemes already follows from
finitely many requests of a single scheme on the chain. This both proves the
finite intersection property at limit stages and produces a filter base at the end.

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
variable {C g b : ZFSet.{u}}

/-- A single instance of a request implies the predicate on letters. -/
def Requires (S g : ZFSet.{u}) (R : ZFSet.{u} → Prop)
    (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∃ u ∈ S, ∀ l ∈ Y, row g u l → R l

/-- A refinement inherits individual requirements. -/
theorem Requires.refine {R : ZFSet.{u} → Prop} (h : Requires S g R Y)
    (he : Refines S (row b) (row g) Y) : Requires S b R Y := by
  obtain ⟨u, hu, hr⟩ := h
  obtain ⟨v, hv, he⟩ := he u hu
  exact ⟨_, hv, fun l hl hy ↦ hr l hl (he l hl hy)⟩

/-- On codes of schemes we use the order of refinement. -/
def Stronger (S b g : ZFSet.{u}) (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  Refines S (row b) (row g) Y

/-- A chain of schemes, including a starting scheme. -/
structure Chain (S B : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop) (C : ZFSet.{u})
    (Y : ZFSet.{u} := ZFSet.omega) : Prop where
  /-- All codes in the chain are tests. -/
  sub : C ⊆ B
  /-- Every scheme on the chain has positive finite intersections. -/
  valid : ∀ g ∈ C, Scheme S B P (row g)
  /-- The schemes are pairwise comparable. -/
  comp : Comparable (fun b g ↦ Stronger S b g Y) C
  /-- The chain has a member. -/
  exists_mem : ∃ g, g ∈ C

namespace Chain

/-- Finitely many requests along the chain can all be made at the same stage. -/
theorem common (h : Chain S B P C Y) {t : Set ZFSet.{u}} (ht : t.Finite)
    (he : ∀ z ∈ t, ∃ g ∈ C, Requires S g (E z) Y) :
    ∃ g ∈ C, ∀ z ∈ t, Requires S g (E z) Y := by
  induction t, ht using Set.Finite.induction_on with
  | empty =>
    obtain ⟨g, hg⟩ := h.exists_mem
    exact ⟨g, hg, by simp⟩
  | @insert x t _ _ ih =>
    obtain ⟨g, hg, hr⟩ := he x (Set.mem_insert _ _)
    obtain ⟨b, hb, hb'⟩ := ih fun z hz ↦ he z (Set.mem_insert_of_mem _ hz)
    rcases h.comp g hg b hb with hgb | hbg
    · refine ⟨g, hg, ?_⟩
      rintro z (rfl | hz)
      · exact hr
      · exact (hb' z hz).refine hgb
    · refine ⟨b, hb, ?_⟩
      rintro z (rfl | hz)
      · exact hr.refine hbg
      · exact hb' z hz

/-- All instances of a new family drawn from the chain respect the intersection law. -/
theorem joint (h : Chain S B P C Y) (hP : Positive S B P Y) (ht : Small S t)
    (he : ∀ z ∈ t, ∃ g ∈ C, Requires S g (E z) Y) : P (fun l ↦ ∀ z ∈ t, E z l) := by
  obtain ⟨g, hg, hh⟩ := h.common ht.1 he
  unfold Requires at hh
  choose! u hu hu' using hh
  obtain ⟨s, hs, hsu⟩ := ht.range u hu
  exact hP.mono ((h.valid g hg).joint s hs) fun l hl ha z hz ↦
    hu' z hz l hl (ha _ ((hsu _).mpr ⟨_, hz, rfl⟩))

/-- A uniform family implied by members of a chain gives another scheme. -/
theorem scheme (h : Chain S B P C Y) (hP : Positive S B P Y) (hE : Binary S B E)
    (he : ∀ z ∈ S, ∃ g ∈ C, Requires S g (E z) Y) : Scheme S B P E :=
  ⟨hE, fun _ ht ↦ h.joint hP ht fun z hz ↦ he z (ht.2 hz)⟩

end Chain

/-- Coding a scheme preserves the intersection law and gives equivalent requests. -/
theorem Scheme.code (h : Algebra S B) (hP : Positive S B P Y) (hΓ : Scheme S B P Γ) :
    Scheme S B P (row (Trace.code S Γ)) ∧ Refines S (row (Trace.code S Γ)) Γ Y ∧
      Refines S Γ (row (Trace.code S Γ)) Y :=
  ⟨⟨binary_row h hΓ.test.test, fun t ht ↦ hP.mono (hΓ.joint t ht) fun _ hl he u hu ↦
    (row_code h.toDomain (ht.2 hu) (h.sub hP.letters hl)).mpr (he u hu)⟩,
    fun u hu ↦ ⟨u, hu, fun _ hl ↦ (row_code h.toDomain hu (h.sub hP.letters hl)).mp⟩,
    fun u hu ↦ ⟨u, hu, fun _ hl ↦ (row_code h.toDomain hu (h.sub hP.letters hl)).mpr⟩⟩

end Trace

end TopologyByExample.Forcing.Capture
