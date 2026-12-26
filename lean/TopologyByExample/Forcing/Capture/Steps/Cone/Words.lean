/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.GuideValues
public import TopologyByExample.Forcing.Capture.Steps.Cone.Lists
public import TopologyByExample.Forcing.Capture.Steps.Cone.Array

/-!
# Discrepancies for word names on a cone

Read every entry of the word as a Borel predicate on the parameters
and the cone. For a fixed guide, one list then works for all tuples.
Any list missing only finitely many relevant entries can be used in
its place by making finitely many decisions in the guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel PartitionForcing CaptureTraces CaptureVertices CaptureFrame
open CaptureEvents CaptureLists
open Capture.Trace (Alphabet Budget Large)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}} {X Y H m n E U : ZFSet.{u}}
  {c : ℕ → ℕ}
variable (C : PositiveCone V.carrier X n)

/-- The same readings of the array can be used for every guide and budget. -/
theorem read_guided (hmv : M ⊆ V.carrier) (hc : TraceCCC V.carrier X)
    (hm : m ∈ ZFSet.omega) (ha : Alphabet M Y H) (he : Names C.poset X m H E) :
    ∃ T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V.carrier T ∧
      (∀ a ∈ H, C.Reading m (apply E a) fun x z ↦ T z a x) ∧
      ∀ U, C.Captures M U → ∀ c, Budget M c → ∃ L, Slim V.carrier Y c L ∧
        ∀ t ∈ tuples V.carrier X m, Large U fun z ↦
          ∀ a ∈ H, T z a t → a ∈ L ∨ Large U (fun w ↦ T w a t) := by
  obtain ⟨T, hd, hr, ht⟩ := C.read_array hmv hc hm ha he
  exact ⟨T, hd, hr, fun _ hl _ hw ↦ hl _ hm _ hw _ _ ha _ hd (fun _ h ↦ (hr _ h).joint)
    (fun z _ x _ j _ y y' _ _ ↦ ht z x j y y')⟩

/-- At the chosen guide one list works simultaneously at all parameters.
For each replacement missing only finitely many relevant letters, a
condition in the guide enforces the discrepancy estimate. -/
theorem words (hmv : M ⊆ V.carrier) (hc : TraceCCC V.carrier X) (hm : m ∈ ZFSet.omega)
    (hg : C.Guide U) (hl : C.Captures M U) (hw : Budget M c)
    (ha : Alphabet M Y H) (he : Names C.poset X m H E) :
    ∃ L, Slim V.carrier Y c L ∧ ∀ t ∈ tuples V.carrier X m, ∀ D,
      ((L ∩ H) \ D).toSet.Finite → ∃ p ∈ U,
        ∀ K, IsGeneric C.poset K → p ∈ K →
          ∀ a ∈ H, a ∉ D → Happens (apply E a) K t →
            ∃ q ∈ U, CaptureEvents.Forces C.poset (apply E a) q t := by
  obtain ⟨T, -, hr, ht⟩ := C.read_guided hmv hc hm ha he
  obtain ⟨L, hL, hh⟩ := ht U hl _ hw
  refine ⟨_, hL, fun t ht D hd ↦ ?_⟩
  obtain ⟨p, hp, hp'⟩ := hh t ht
  obtain ⟨q, hq, hqp, hq'⟩ := hg.finite_refine hp hd (T := fun a z ↦ T z a t)
    (fun _ h ↦ (hr _ (ZFSet.mem_inter.mp (ZFSet.mem_sdiff.mp h).1).2).joint.fibre
      C.ground hm C.arity ht)
  refine ⟨_, hq, fun K hK hqK a ha han hh ↦
    (hg.forces_iff hm (he.borel _ ha).toCode (hr _ ha) ht).mpr ?_⟩
  have hv := ((hr _ ha).reads t ht _ hK).mp hh
  obtain ⟨z, hz, hv⟩ := ((C.sets.eventually_mem hK hqK).and hv).exists
  rcases hp' _ (hqp hz) _ ha hv with h | h
  · exact (hq' _ (ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_inter.mpr ⟨h, ha⟩, han⟩) _ hz).mp hv
  exact h

end TopologyByExample.Forcing.PositiveCone
