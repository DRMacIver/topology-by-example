/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ChangeBasis
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula

/-!
# The graph of a change of basis

Restrict the output relation to configurations and integer positions.
The arithmetic program computes the input position. Read a label from
the original graph at that position.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace Language Walsh Germ TreePoset CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B f : ZFSet.{u}}

/-- Read a graph known on every parameter and integer position. -/
theorem Germ.array_of_relation {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (a : Algebra S B) (hω : ZFSet.omega ∈ B) (hr : Listing S B R)
    (hf : ∀ u, u ∈ f ↔ u ∈ S ∧ ∃ t ∈ S, ∃ n ∈ ZFSet.omega, ∃ z ∈ S,
      u = ZFSet.pair (ZFSet.pair t n) z ∧ R t n z) :
    Germ.Array S B f ∧ ∀ t ∈ S, ∀ n ∈ ZFSet.omega, R t n (atLetter f t n) := by
  obtain ⟨g, hg, he⟩ := array_of_listing a hω hr
  suffices f = g by rw [this]; exact ⟨hg, he⟩
  refine ZFSet.ext fun u ↦ (hf u).trans ?_
  constructor
  · rintro ⟨-, t, ht, n, hn, z, hz, rfl, h⟩
    obtain ⟨_, _, unique⟩ := hr.unique t ht n hn
    exact (hg.at_iff ht hn).mpr ((unique _ ⟨hg.name ht hn, he t ht n hn⟩).trans
      (unique _ ⟨hz, h⟩).symm)
  intro hu
  obtain ⟨x, hx, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hg.func.1 hu)
  obtain ⟨t, ht, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ⟨a.pair (a.pair ht (a.nat hn)) hz, _, ht, _, hn, _, hz, rfl,
    (hg.at_iff ht hn).mp hu ▸ he _ ht _ hn⟩

namespace Program

/-- Admissible arguments to the rational cut program. -/
def entries (S : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ p : (ℕ × ℕ × Finset ℕ) × Fraction, entry p.1 p.2 = x) S

theorem entries_test (m : Language.{u}) : entries m.space ∈ m.tests :=
  (m.encoded ((ℕ × ℕ × Finset ℕ) × Fraction)).test

/-- Parameters for both programs. -/
def changeToken (k S : ZFSet.{u}) (r : ℕ) :=
  ZFSet.pair (ZFSet.pair k (zfNat r)) (ZFSet.pair S (entries S))

theorem changeToken_mem {k : ZFSet.{u}} {m : Language.{u}}
    (hs : Stored V m.space m.tests) (hk : k ∈ V) (r : ℕ) : changeToken k m.space r ∈ V :=
  pair_mem (pair_mem hk (trans omega_mem (zfNat_mem_omega r)))
    (pair_mem hs.domain (trans hs.tests (entries_test m)))

namespace Selection

variable {m : Language.{u}} [Numerical m] {a : Selection.{u}} {w : Reindex.{u}}
  {k t v e z : ZFSet.{u}} {r : ℕ}

/-- A single label read at the selected position. -/
def labelAt (a : Selection.{u}) (k r v e t n z : ZFSet.{u}) :=
  ∃ j ∈ ZFSet.omega,
    a.graph (unpack k).1 (input e t v t ∅) (ZFSet.pair (ZFSet.pair r n) j) ∧
      row v (ZFSet.pair t j) z

/-- Query for the new graph, with the configuration as the last argument. -/
def labels (a : Selection.{u}) : Requirement.{u} where
  test _ _ v e c u := ∃ t ∈ (unpack (unpack c).2).1, ∃ n ∈ ZFSet.omega,
    ∃ z ∈ (unpack (unpack c).2).1, u = ZFSet.pair (ZFSet.pair t n) z ∧
      a.labelAt (unpack (unpack c).1).1 (unpack (unpack c).1).2 v e t n z
  uniform := by
    unfold labelAt input row
    uform [left, right, a.position.use]

/-- The graph formula reads the designated label. -/
theorem Computes.label_iff (h : a.Computes k w) (hv : Germ.Array S B v)
    (ht : t ∈ S) (e z : ZFSet.{u}) (r n : ℕ) :
    a.labelAt k (zfNat r) v e t (zfNat n) z ↔ seq v t (w v e t r n) = z := by
  constructor
  · rintro ⟨j, hj, he, hz⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    rw [(h.index ..).mp he]
    exact (hv.at_iff ht hj).mp hz
  exact fun h' ↦ ⟨_, zfNat_mem_omega _, (h.index ..).mpr rfl, (hv.at_iff ht
    (zfNat_mem_omega _)).mpr h'⟩

end Selection

end Program

end TopologyByExample.Forcing.CaptureSmall
