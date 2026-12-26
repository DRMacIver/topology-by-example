/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Tests

/-!
# Inverse images under measurable maps

It suffices to check inverse images of generators. In particular, maps into
a finite power of the vertex set are measurable once all their coordinate
values are measurable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q B G f A X m n : ZFSet.{u}}

/-- Inverse image relative to the specified domain. -/
def pre (P f A : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun t ↦ apply f t ∈ A) P

/-- The subfamily whose inverse images belong to the given σ-algebra. -/
theorem inverse_closed (hp : P ∈ V) (hb : B ∈ V) (h : SigmaClosed V P B)
    (hq : Q ∈ V) (hf : f ∈ V) (hff : ZFSet.IsFunc P Q f) :
    ∃ C ∈ V, SigmaClosed V Q C ∧ ∀ A, A ∈ C ↔ A ∈ V ∧ A ⊆ Q ∧ pre P f A ∈ B := by
  let R (A : ZFSet.{u}) := ∃ D ∈ B, ∀ t ∈ P, t ∈ D ↔ apply f t ∈ A
  have hr : Definable1 V R := by unfold R; zfdef [def_app, app_mem]
  let C := ZFSet.sep R (powersetIn V Q)
  have he (A) : R A ↔ pre P f A ∈ B := by
    refine ⟨fun ⟨D, hd, he⟩ ↦ ?_, fun h ↦ ⟨_, h, fun _ ht ↦
      ZFSet.mem_sep.trans (and_iff_right ht)⟩⟩
    have e : pre P f A = D := by
      ext t
      rw [pre, ZFSet.mem_sep]
      exact ⟨fun ⟨ht, h⟩ ↦ (he _ ht).mpr h, fun hx ↦
        ⟨h.sub _ hd hx, (he _ (h.sub _ hd hx)).mp hx⟩⟩
    exact e.symm ▸ hd
  have hc (A) : A ∈ C ↔ A ∈ V ∧ A ⊆ Q ∧ pre P f A ∈ B := by
    unfold C
    rw [ZFSet.mem_sep, mem_powersetIn hq, he, and_assoc]
  refine ⟨_, sep_mem_of_definable hr (powersetIn_mem hq),
    ⟨fun _ h ↦ ((hc _).mp h).2.1, fun A ha ↦ ?_, fun D hd hs hdc ↦ ?_⟩, hc⟩
  · obtain ⟨ha, -, hA⟩ := (hc _).mp ha
    refine (hc _).mpr ⟨neg_mem _ hq _ ha, ZFSet.sep_subset, ?_⟩
    have e : pre P f (neg Q A) = neg P (pre P f A) := by
      ext t
      rw [pre, ZFSet.mem_sep, mem_neg, mem_neg, pre, ZFSet.mem_sep]
      exact and_congr_right fun ht ↦ by
        rw [and_iff_right ht, and_iff_right (apply_mem_codomain hff ht)]
    rw [e]
    exact h.compl _ hA
  refine (hc _).mpr ⟨sUnion_mem hd, fun t ht ↦ ?_, ?_⟩
  · obtain ⟨A, ha, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact ((hc _).mp (hs ha)).2.1 ht
  have hr' : Definable2 V fun A t ↦ apply f t ∈ A := by zfdef [def_app, app_mem]
  have e : pre P f (ZFSet.sUnion D) = ZFSet.sep (fun t ↦ ∃ A ∈ D, apply f t ∈ A) P := by
    ext t
    rw [pre, ZFSet.mem_sep, ZFSet.mem_sUnion, ZFSet.mem_sep]
  rw [e]
  exact h.indexed hp hd hdc hr' fun _ ha ↦ ((hc _).mp (hs ha)).2.2

/-- Measurability on an arbitrary generated σ-algebra. -/
theorem inverse_generated (hp : P ∈ V) (hb : B ∈ V) (h : SigmaClosed V P B)
    (hq : Q ∈ V) (hf : f ∈ V) (hff : ZFSet.IsFunc P Q f)
    (hg : ∀ A ∈ G, A ∈ V ∧ A ⊆ Q ∧ pre P f A ∈ B) (ha : A ∈ generated V Q G) :
    pre P f A ∈ B := by
  obtain ⟨C, hc, hC, he⟩ := inverse_closed hp hb h hq hf hff
  exact ((he _).mp (((mem_generated hq).mp ha).2.2 C hc hC
    fun _ h ↦ (he _).mpr (hg _ h))).2.2

/-- A function between powers whose output coordinates pass all coordinate tests. -/
def Readable (V : Set ZFSet.{u}) [TransitiveModel V] (X m n f : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, ∀ j ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
    Test V X n fun t ↦ apply (apply (apply f t) i) j = k

/-- Measurability of all coordinates implies measurability of the entire map. -/
theorem Test.pull {R : ZFSet.{u} → Prop} (h : Test V X m R)
    (hx : X ∈ V) (hm : m ∈ V) (hn : n ∈ V) (hf : f ∈ V)
    (hff : ZFSet.IsFunc (tuples V X n) (tuples V X m) f) (hr : Readable V X m n f) :
    Test V X n (fun t ↦ R (apply f t)) := by
  have hg (A) (ha : A ∈ cylinders V X m) :
      A ∈ V ∧ A ⊆ tuples V X m ∧ pre (tuples V X n) f A ∈ borel V X n := by
    obtain ⟨ha, hs, i, hi, j, hj, k, hk, he⟩ := (mem_cylinders hx hm).mp ha
    exact ⟨ha, hs, (hr i hi j hj k hk).of_iff fun _ ht ↦
      (he _ (apply_mem_codomain hff ht)).symm⟩
  have h' := inverse_generated (tuples_mem _ hx _ hn) (borel_mem _ hx _ hn)
    (borel_closed hx hn) (tuples_mem _ hx _ hm) hf hff hg h
  exact (show Test V X n (fun t ↦ apply f t ∈ ZFSet.sep R (tuples V X m)) from h').of_iff
    fun _ ht ↦ ZFSet.mem_sep.trans (and_iff_right (apply_mem_codomain hff ht))

end TopologyByExample.Forcing.CaptureTraces
