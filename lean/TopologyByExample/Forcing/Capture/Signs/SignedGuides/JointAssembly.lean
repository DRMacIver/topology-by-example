/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointGroups

/-!
# Assembling the additional requirements into one test

Adjoin the two packed tests to the current state and pack once more.
Every row of the result is a tautology, an old row, a sign request or
an evaluation request. Thus any common property of these rows that
passes to supersets holds throughout the resulting test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel Capture.Trace Germ Program
open Levels (Numeric)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B D L A U E Q c C Y Z s w k q a b : ZFSet.{u}} {N : Device.{u}}
  {P : (ZFSet.{u} → Prop) → Prop}

/-- The four kinds of row to check before combining the requests. -/
structure Rows (N : Device.{u}) (S B L A C s w q k Y Z U E Q c : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) : Prop where
  /-- Tautologies are allowed. -/
  full : P fun _ ↦ True
  /-- A weaker request is allowed as well. -/
  mono : ∀ ⦃R T⦄, P R → (∀ z ∈ S, R z → T z) → P T
  /-- The earlier schemes. -/
  prior : ∀ g ∈ C, ∀ t ∈ S, P (row g t)
  /-- The applicable variable signs. -/
  signs : ∀ W ∈ L, ZFSet.omega ⊆ W → W ⊆ Y → ∀ v ∈ L, Basis S B W v →
    ∀ f ∈ L, f ∈ A → ∀ u ∈ S, P (Literal S A E Q s w c k Z v f u)
  /-- The applicable evaluation bounds. -/
  fields : ∀ W ∈ L, ZFSet.omega ⊆ W → W ⊆ Y → ∀ v ∈ L, Basis S B W v →
    ∀ e ∈ L, ∀ d ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ t ∈ S, P (Numeric N q U Z v e d n t)

namespace Rows

variable (h : Rows N S B L A C s w q k Y Z U E Q c P)
include h

theorem names (ha : Packs S (JointCheck.names S B L A Y) a (nameTest S A E Q s w c k Z)) :
    ∀ u ∈ S, P (row a u) := by
  refine ha.preserve h.full h.mono fun i hi u hu ↦ ?_
  obtain ⟨W, v, f, rfl⟩ := names_cases hi
  obtain ⟨⟨hw, hn, hy, hv, hb⟩, hf, hf'⟩ := mem_names.mp hi
  simpa only [nameTest, unpack_pair] using h.signs _ hw hn hy _ hv hb _ hf hf' _ hu

theorem numerical (hb : Packs S (JointCheck.numerical S B L Y) b (fieldTest N q U Z)) :
    ∀ t ∈ S, P (row b t) := by
  refine hb.preserve h.full h.mono fun i hi t ht ↦ ?_
  obtain ⟨W, v, e, d, n, rfl⟩ := numerical_cases hi
  obtain ⟨⟨hw, hn, hy, hv, hb⟩, he, hd, hn'⟩ := mem_numerical.mp hi
  simpa only [fieldTest, Levels.entry, unpack_pair] using h.fields _ hw hn hy _ hv hb _ he
    _ hd _ hn' _ ht

/-- One test enforces all requests and has only rows with the required property. -/
theorem assemble (alg : Algebra S B) (hs : Stored V S B) (hd : D ⊆ S)
    (hc : C ∈ V) (ht : IsCountableIn V C) (hc' : C ⊆ B)
    (ha : a ∈ B) (ha' : Packs S (JointCheck.names S B L A Y) a (nameTest S A E Q s w c k Z))
    (hb : b ∈ B) (hb' : Packs S (JointCheck.numerical S B L Y) b (fieldTest N q U Z)) :
    ∃ g ∈ B, (∀ t ∈ S, P (row g t)) ∧ (∀ f ∈ C, Stronger S g f D) ∧
      Requests N S B D L A s w q k Y Z U E Q c g := by
  have haV := trans hs.tests ha
  have hbV := trans hs.tests hb
  have hsub : insert a (insert b C) ⊆ B := by
    intro f hf
    rcases ZFSet.mem_insert_iff.mp hf with rfl | hf
    · exact ha
    rcases ZFSet.mem_insert_iff.mp hf with rfl | hf
    · exact hb
    exact hc' hf
  obtain ⟨g, hg, hp⟩ := hs.pack alg (insert_mem haV (insert_mem hbV hc))
    (isCountableIn_insert haV (insert_mem hbV hc) (isCountableIn_insert hbV hc ht))
    (R := row) (by unfold row; zfdef) (fun _ hf ↦ binary_row alg (hsub hf))
  refine ⟨g, hg, hp.preserve h.full h.mono ?_, fun _ hf ↦
    hp.refines hd (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hf)), ?_⟩
  · intro f hf
    rcases ZFSet.mem_insert_iff.mp hf with rfl | hf
    · exact h.names ha'
    rcases ZFSet.mem_insert_iff.mp hf with rfl | hf
    · exact h.numerical hb'
    exact h.prior _ hf
  intro W hw hn hy v hv hba
  have hh : W ∈ L ∧ ZFSet.omega ⊆ W ∧ W ⊆ Y ∧ v ∈ L ∧ Basis S B W v :=
    ⟨hw, hn, hy, hv, Check.basis_iff.mp hba⟩
  constructor
  · intro f hf hfa
    have hr := ha'.refines hd (mem_names.mpr ⟨hh, hf, hfa⟩)
    exact (hp.refines hd (ZFSet.mem_insert _ _)).trans (by simpa only [nameTest, unpack_pair]
      using hr)
  intro e he d hd' n hn'
  have hr := hb'.refines hd (mem_numerical.mpr ⟨hh, he, hd', hn'⟩)
  exact (hp.refines hd (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))).trans
    (by simpa only [fieldTest, Levels.entry, unpack_pair] using hr)

end Rows

end TopologyByExample.Forcing.CaptureSmall.JointCheck
