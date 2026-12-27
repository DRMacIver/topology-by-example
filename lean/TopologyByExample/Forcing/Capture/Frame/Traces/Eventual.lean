/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Atomic
public import TopologyByExample.Forcing.Capture.Frame.Traces.Words
public import TopologyByExample.Forcing.Capture.Steps.Cone.Eventual

/-!
# Eventual inclusion in a list as a Borel test

Each letter test is Borel. Eventual inclusion of the value of a
Borel word in a fixed list is a countable union of countable
intersections of these tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing Filter
open Capture.Trace (Alphabet)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X m Y H F L : ZFSet.{u}}

namespace CaptureTraces

open CaptureVertices (def_app app_mem graph)

/-- Membership of a word's letter in a given list is a Borel test. -/
theorem Words.test_letter (hf : Words V X m Y H F) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hv : W ⊆ V) (ha : Alphabet W Y H) (i : ℕ) (L : ZFSet.{u}) :
    Test V X m fun t ↦ ZFSet.pair (zfNat i) (apply (apply F t) (zfNat i)) ∈ L := by
  have hy := hv ha.values
  have hv := trans (omega_mem (M := V)) hm
  have hi := zfNat_mem_omega.{u} i
  have hb (y) (hy : y ∈ slice H i) :=
    (hf.fibres _ hi y (ZFSet.pair_mem_prod.mp (ha.sub hy)).2).and
      (Test.const hx hv (ZFSet.pair (zfNat i) y ∈ L)) hx hv
  refine (CaptureFrame.finite_ex hx hv (ha.finite i) hb).of_iff fun t ht ↦ ?_
  exact ⟨fun ⟨_, _, e, h⟩ ↦ e.symm ▸ h,
    fun h ↦ ⟨_, hf.allowed _ ht (graph (hf.value hy ht) hi), rfl, h⟩⟩

/-- Eventual inclusion of the function coded by a single word in a list. -/
def EventuallyIn (F L : ZFSet.{u}) : Prop :=
  ∀ᶠ n in atTop, apply F (zfNat n) ∈ slice L n

/-- Eventual inclusion is definable with both the word and the list free. -/
theorem def_eventuallyIn : Definable2 V EventuallyIn := by
  have hd : Definable2 V fun F L ↦ ∃ k ∈ ZFSet.omega.{u},
      ∀ i ∈ ZFSet.omega, k ⊆ i → ZFSet.pair i (apply F i) ∈ L := by
    zfdef [def_app, app_mem]
  exact hd.of_iff fun _ _ ↦ (PositiveCone.eventually_nat_iff
    (P := fun i ↦ ZFSet.pair i (apply _ i) ∈ _)).symm

/-- The tuples at which a Borel word is eventually in a fixed list form a Borel set. -/
theorem Words.test_eventuallyIn (hf : Words V X m Y H F) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hs : W ⊆ V) (ha : Alphabet W Y H) (hl : L ∈ V) :
    Test V X m (fun t ↦ EventuallyIn (apply F t) L) := by
  let R (i t : ZFSet.{u}) := ZFSet.pair i (apply (apply F t) i) ∈ L
  let S (k i t : ZFSet.{u}) := k ⊆ i → R i t
  have hw := omega_mem (M := V)
  have hv := trans hw hm
  have hF := hf.mem
  have hd : Definable2 V fun k t ↦ ∀ i ∈ ZFSet.omega, S k i t := by
    unfold S R
    zfdef [def_app, app_mem]
  refine (Test.ex hx hv hw isCountableIn_omega hd ?_).of_iff fun t _ ↦
    (PositiveCone.eventually_nat_iff (P := fun i ↦ R i t)).symm
  intro k hk
  have hkv := trans hw hk
  have hs' : Definable2 V (S k) := by unfold S R; zfdef [def_app, app_mem]
  refine Test.all hx hv hw isCountableIn_omega hs' fun i hi ↦ ?_
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  exact (Test.const hx hv _).imp (hf.test_letter hx hm hs ha n L) hx hv

end CaptureTraces

end TopologyByExample.Forcing
