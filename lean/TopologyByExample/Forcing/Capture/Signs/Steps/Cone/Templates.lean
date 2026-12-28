/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Tests.JointCheck
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Motive

/-!
# Reading finite sign templates

Enumerate the two finite sets in a template. The internal predicates
then give the hypotheses of the positive-intersection theorem. Its
conclusion is read back without reference to the enumerations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel Capture.Trace Germ Program
open Check (scope older atoms yes BasisAt basis_iff)

variable {S B W g A c H q t U Z z : ZFSet.{u}} {n p d r : ℕ} {N : Device.{u}}
  (a : Fin n ≃ {x // x ∈ A}) (b : Fin p ≃ {x // x ∈ H})
  (ha : ∀ x ∈ A, (unpack x).1 ∈ arraysOn S B S ∧ BasisAt S B W (unpack x).2)
  (hb : ∀ x ∈ H, BasisAt S B W (unpack x).1 ∧ (unpack x).2 ∈ B)

/-- Enumerate both finite lists as a simultaneous family of sign requests. -/
def motive : JointMotive S B W n p where
  names i := (unpack (a i).val).1
  arrays i := (ha _ (a i).property).1
  lists i := (unpack (a i).val).2
  listed i := basis_iff.mp (ha _ (a i).property).2
  bases j := (unpack (b j).val).1
  valid j := basis_iff.mp (hb _ (b j).property).1
  tables j := (unpack (b j).val).2
  written j := (hb _ (b j).property).2

open Classical in
/-- Read the requested bits in the chosen enumeration. -/
def bits (c : ZFSet.{u}) (i : Fin n) := decide ((a i).val ∈ c)

/-- Recover the numerical bounds and variable requirements from the code. -/
theorem decode (hn : N.Correct q)
    (h : Ready S N q (key W g A c H (zfNat d) (zfNat r)) t U) :
    Large U (row g t) ∧ (motive a b ha hb).Ready U t d := by
  simp only [Ready, key, older, atoms, fields, CaptureSmall.Check.bound, unpack_pair] at h
  obtain ⟨h₀, hs, hi, hm, hw, hf⟩ := h
  refine ⟨h₀, ?_, ?_, ?_, ?_, ?_⟩
  · intro z hz i
    obtain ⟨l, hl, he⟩ := hs _ (a i).property z hz
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    exact ⟨l, he⟩
  · obtain ⟨P, hp, hh⟩ := hi
    refine ⟨_, hp, fun z hz i j he ↦ a.injective (Subtype.ext ?_)⟩
    exact hh z hz _ (a i).property _ (a j).property he
  · exact fun i ↦ hm _ (a i).property
  · obtain ⟨P, hp, hh⟩ := hw
    exact ⟨_, hp, fun z hz j ↦ (hn.bounded ..).mp (hh z hz _ (b j).property)⟩
  intro k
  obtain ⟨P, hp, hh⟩ := hf _ (zfNat_mem_omega k)
  exact ⟨_, hp, fun z hz j ↦ (hn.faint ..).mp (hh z hz _ (b j).property)⟩

/-- A successful simultaneous request satisfies every item in the template. -/
theorem encode (hn : N.Correct q) (hg : row g t z)
    (h : (motive a b ha hb).Meets t Z (bits a c) r z) :
    Works N q (key W g A c H (zfNat d) (zfNat r)) t Z z := by
  classical
  simp only [Works, key, older, atoms, yes, fields, tolerance, unpack_pair]
  refine ⟨hg, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := a.surjective ⟨x, hx⟩
    rw [← show (a i).val = x from congrArg Subtype.val hi]
    exact (h.1 i).trans decide_eq_true_iff
  intro x hx
  obtain ⟨j, hj⟩ := b.surjective ⟨x, hx⟩
  rw [← show (b j).val = x from congrArg Subtype.val hj]
  exact (hn.pass ..).mpr (h.2 j)

end TopologyByExample.Forcing.CaptureSmall.JointCheck
