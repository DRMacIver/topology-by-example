/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointAction
public import TopologyByExample.Forcing.Capture.Signs.Projections.JointStation

/-!
# Reading the signs and evaluation bounds from a successful answer

One scheme realized by the filter suffices for all the applicable
sign requests and numerical estimates. Use the closure of the earlier
tests under taking a column of a field to obtain every column bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Filter TransitiveModel Capture.Trace Language Walsh Germ Program Topology
open Levels (Valid Numeric Moving Wanted)

namespace JointCheck

/-- A single scheme realized in the guide answers all the requests. -/
def Answer (N : Device.{u}) (S B D L A s w q k Y Z U E Q c : ZFSet.{u}) :=
  ∃ b ∈ B, (∀ t ∈ S, Large U (row b t)) ∧ Requests N S B D L A s w q k Y Z U E Q c b

theorem answer_formula (N : Device.{u}) (S B D r δ A s w q k Y Z U E Q c : ℕ) :
    TreePoset.Uniform.{u} fun _ _ ρ ↦ Answer N (ρ S) (ρ B) (ρ D) (early (ρ B) (ρ r) (ρ δ))
      (ρ A) (ρ s) (ρ w) (ρ q) (ρ k) (ρ Y) (ρ Z) (ρ U) (ρ E) (ρ Q) (ρ c) := by
  unfold Answer Large row
  uform [requests_formula N]

end JointCheck

namespace JointStation

open JointCheck

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B D U k L W Y Z q e v t : ZFSet.{u}} {N : Device.{u}} {d : ℕ} {C : ℝ}
  (p : JointStation V S X B U k)

/-- A field satisfying the eventual bounds can use every requested tolerance. -/
theorem evaluates_small (hn : N.Correct q) {R : ZFSet.{u} → Series ℕ}
    (hr : ∀ z ∈ S, series e (ZFSet.pair t z) = R z)
    (hw : ∀ᶠ z in p.letters.filter, Weight (R z) d C) (hd : Diffuse p.letters.filter R)
    (hh : ∀ d ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, Large U (Numeric N q U Z v e d n t)) :
    ∀ ε > 0, ∀ᶠ z in p.letters.filter, |value (R z) (signs Z v t)| < ε := by
  obtain ⟨d', hd'⟩ := exists_nat_gt C
  let b := max d d'
  have hb : C ≤ (b : ℝ) := hd'.le.trans (by exact_mod_cast (le_max_right d d'))
  have hs : Valid N q U e t (zfNat b) := by
    constructor
    · apply (p.letters.large _).mpr
      filter_upwards [p.letters.support, hw] with z hz h
      rw [hn.bounded, hr _ hz]
      exact h.mono (le_max_left ..) hb
    intro m hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    apply (p.letters.large _).mpr
    filter_upwards [p.letters.support, hd _ (threshold_pos n)] with z hz h
    rw [hn.faint, hr _ hz]
    exact fun s ↦ (h s).le
  intro ε hε
  obtain ⟨n, hlt⟩ := (threshold_zero.eventually_lt_const hε).exists
  have h := (p.letters.large _).mp (hh _ (zfNat_mem_omega b) _ (zfNat_mem_omega n))
  filter_upwards [p.letters.support, h] with z hz h
  rw [← hr _ hz]
  exact ((hn.pass ..).mp (h hs)).trans hlt

/-- One scheme realized in the guide gives both row laws, when the columns of
the available tables are available. -/
theorem good (hn : N.Correct q) (hu : TestFilter B D U)
    (ho : ∀ n ∈ ZFSet.omega, RowPull S L fun x ↦ ZFSet.pair x n)
    (ha : Answer N S B D L (arraysOn S B S) p.s p.w q k Y Z U p.E p.Q p.c)
    (hZ : Z ∈ B) (hw : W ∈ L) (hω : ZFSet.omega ⊆ W) (hy : W ⊆ Y) :
    p.Good L W Z := by
  obtain ⟨b, _, hb, hh⟩ := ha
  have hr {R : ZFSet.{u} → Prop} (h : Requires S b R D) :=
    (p.letters.large R).mp (h.large hu.sub hb)
  constructor
  · intro v hv hv' t ht f hf hf' x hx hs y hy' he
    rcases he with h | ⟨hm, he⟩
    · have hl := (p.letters.large _).mp ((p.tables.fix hf' hx hy').mp h)
      exact hl.mono fun _ h ↦ by rw [h]
    have hw' : Wanted S (arraysOn S B S) p.E p.Q p.s p.w p.c k Z f x ↔ y ∈ Z := by
      have hl : p.Label f x y := .inr ⟨hm, he⟩
      refine ⟨?_, fun h ↦ ⟨y, h, hl⟩⟩
      rintro ⟨z, hz, h⟩
      exact (p.unique hf' hx).unique ⟨p.frame.alg.sub hZ hz, h⟩ ⟨hy', hl⟩ ▸ hz
    have hl := hr ((hh W hw hω hy v hv (Check.basis_iff.mpr hv')).1 f hf hf'
      _ (p.frame.alg.pair ht hx))
    simp only [Literal, unpack_pair] at hl
    exact hl.mono fun _ h ↦ (h (supported_iff.mpr hs) hm).trans hw'
  intro v hv hv' e he t ht n d C hw' hd
  obtain ⟨g, hg, heq⟩ := (ho _ (zfNat_mem_omega n)).series p.frame he
  refine p.evaluates_small (e := g) hn (fun _ hz ↦ heq _ (p.frame.alg.pair ht hz))
    hw' hd fun d hd n hn ↦ ?_
  exact Requires.large ((hh W hw hω hy v hv (Check.basis_iff.mpr hv')).2 g hg d hd n hn t ht)
    hu.sub hb

end JointStation

end TopologyByExample.Forcing.CaptureSmall
