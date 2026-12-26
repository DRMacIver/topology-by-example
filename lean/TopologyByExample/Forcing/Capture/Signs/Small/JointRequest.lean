/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.GradeRequest
public import TopologyByExample.Forcing.Capture.Signs.Small.Parameters

/-!
# Simultaneous choice for countably many tables

The conclusion secured by one dense family has a formula
in the model. This permits the choice of all the families for
a given countable set of tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {x y z W v : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

variable {R C : ZFSet.{u}} {s : Finset ℕ} {u : ℕ → ZFSet.{u}}

open Germ Partition

variable {E g b : ZFSet.{u}}

open Language Walsh Program

variable {Z : ZFSet.{u}} {a : ℕ × ℕ × ℕ} {m : Language.{u}} {f : Frame V S X B}

variable {H : ZFSet.{u}}

open Check

/-- A family of dense sets assigned to a pair of tests, the first
of which is to serve as a basis whenever possible. -/
def Duty (S B W R A z H : ZFSet.{u}) :=
  Dense S (sketches W) H ∧
    (Basis S B S (unpack z).1 → Secures S B W R A (unpack z).2 (unpack z).1 H)

theorem duty_def (f : Frame V S X B) (hs : Stored V S B) (hw : W ∈ V)
    (hr : R ∈ V) (ha : A ∈ V) : Definable2 V (Duty S B W R A) := by
  obtain ⟨N, k, hk, hn⟩ := Device.prepare f hs
  have hS := hs.domain
  have hB := hs.tests
  have hp := sketches_mem hw
  have hl : Definable2 V (Lit W R A) := by
    unfold Lit Paint Matches row
    zfdef [internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  have hd : Definable1 V (Dense S (sketches W)) := by unfold Dense row; zfdef
  have hc : Definable1 V (Comparable (sketches W)) := by unfold Comparable; zfdef
  have hf : Definable2 V (Fulfils S (sketches W)) := by unfold Fulfils Hit row; zfdef
  unfold Duty Secures
  simp only [← basis_iff, ← hn.accepts, Device.accepts, input]
  zfdef [basis_def hs, N.fourth.defn (V := V), hd, hc, hf, hl, internal_left.mem,
    internal_left.defn, internal_right.mem, internal_right.defn]

theorem duties (f : Frame V S X B) (hs : Stored V S B)
    (he : E ∈ V) (hsub : E ⊆ B) (hc : IsCountableIn V E)
    (hr : R ∈ B) (hf : ZFSet.IsFunc S ZFSet.omega R) (ha : A ∈ B) (hsep : Separates S A)
    (h : ∀ v ∈ E, Basis S B S v → ∀ t ∈ S, Fresh (core f) R (seq v t)) :
    ∃ C ∈ V, IsCountableIn V C ∧
      (∀ H ∈ C, H ∈ B ∧ Dense S (sketches (core f)) H) ∧
      ∀ v ∈ E, Basis S B S v → ∀ e ∈ E, ∃ H ∈ C, Secures S B (core f) R A e v H := by
  let m := language f
  let := numerical f hs
  have hd := duty_def f hs (Core.internal f hs) (trans hs.tests hr) (trans hs.tests ha)
  have hp := sketches_test f hs
  obtain ⟨F, hF, hff, hfr⟩ := exists_selector_of_definable (prod_mem he he) hs.tests hd
    fun z hz ↦ by
      obtain ⟨v, hv, e, he', rfl⟩ := ZFSet.mem_prod.mp hz
      simp only [Duty, unpack_pair]
      by_cases hb : Basis S B S v
      · obtain ⟨H, hH, hh⟩ := grade_request (m := m) (Core.test f) (Core.domain f)
          hp hr hf ha hsep (hsub he') hb (h _ hv hb)
        exact ⟨_, hH, hh.1, fun _ ↦ hh⟩
      exact ⟨_, full_test f.alg, fun _ ht p hp' ↦ ⟨p, hp', fun _ he ↦ he,
        f.alg.pair ht (f.alg.sub hp hp')⟩, fun h' ↦ (hb h').elim⟩
  refine ⟨_, ran_mem hF, countable_range (prod_mem he he)
    (isCountableIn_prod he he hc hc) hF hff, ?_, ?_⟩
  · intro H hH
    obtain ⟨z, hz, rfl⟩ := (CohenSymmetry.range_iff hff).mp hH
    exact ⟨apply_mem_codomain hff hz, (hfr _ hz).1⟩
  intro v hv hb e he
  have hz := ZFSet.pair_mem_prod.mpr ⟨hv, he⟩
  refine ⟨_, mem_ran.mpr ⟨_, graph hff hz⟩, ?_⟩
  have hh := (hfr _ hz).2
  rw [unpack_pair] at hh
  exact hh hb

end Origin

end TopologyByExample.Forcing.CaptureSmall
