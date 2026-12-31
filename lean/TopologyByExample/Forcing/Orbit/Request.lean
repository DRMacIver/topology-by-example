/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Readings
public import TopologyByExample.Forcing.OrbitTarget.Formula
public import TopologyByExample.Forcing.OrbitFree.Formula
public import TopologyByExample.Forcing.OrbitReals.Cone

/-!
# The common request over an orbit of the filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel TreePoset CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X R D π N z j e C A α g h F H S k L : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

/-- The parameter for one of the factors. At the separation stages we
need the positive labels, at the free-set stages the combined relation.
The two other kinds of factors ignore this input. -/
@[expose] def request (V : Set ZFSet.{u}) [TransitiveModel V]
    (X A C F D z j k H : ZFSet.{u}) : ZFSet.{u} := open Classical in
  if k = zfNat 2 then
    OrbitTarget.target V (OrbitReals.read (aleph1In V) D H) C z (readings V X A F H)
  else
    OrbitFree.amalgam V (OrbitReals.read (aleph1In V) D H) C j (readings V X A F H)

theorem request_mem (hx : X ∈ V) (ha : A ∈ V) (hc : C ∈ V) (hf : F ∈ V) (hd : D ∈ V)
    (hz : z ∈ V) (hj : j ∈ V) (k : ZFSet.{u}) (hh : H ∈ V) :
    request V X A C F D z j k H ∈ V := by
  have hb := OrbitReals.read_mem aleph1In_mem hd hh
  have hs := readings_mem hx ha hf hh
  unfold request
  split
  · exact OrbitTarget.target_mem hb hc hz hs
  exact OrbitFree.amalgam_mem hb hc hj hs

private theorem mem_request {x : ZFSet.{u}} :
    x ∈ request V X A C F D z j k H ↔
      (k = zfNat 2 → x ∈ OrbitTarget.target V (OrbitReals.read W D H) C z (readings V X A F H)) ∧
      (k ≠ zfNat 2 → x ∈ OrbitFree.amalgam V (OrbitReals.read W D H) C j (readings V X A F H)) := by
  by_cases h : k = zfNat 2 <;> simp [request, h]

theorem term_request : Term.{u} fun V _ ρ ↦
    request V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) := by
  refine Term.of_mem (fun _ _ _ h ↦ request_mem (h 0) (h 1) (h 2) (h 3) (h 4) (h 5)
    (h 6) _ (h 8)) ?_
  simp only [mem_request]
  uform_auto [OrbitTarget.term_target, OrbitFree.term_amalgam, OrbitReals.term_read, term_readings]

end TopologyByExample.Forcing.Orbit
