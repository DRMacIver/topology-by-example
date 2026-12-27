/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Sizes
public import TopologyByExample.Forcing.Capture.Steps.Cone.Guide
public import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.Capture.Frame.Configurations.Blocks

/-!
# Coding positive conditions by reals

The cylinders of a finite power are countable, so the rank bound for
generated σ-algebras applies directly. Under CH each cone and each of
its guides can be indexed by reals inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n U : ZFSet.{u}}

/-- Under CH a finite power has at most ℵ₁ Borel sets. -/
theorem CaptureTraces.borel_size (hx : X ∈ V) (hn : n ∈ ZFSet.omega) (hc : CHIn V) :
    HasInjectionIn V (borel V X n) (aleph1In V) :=
  generated_size (CaptureEvents.cylinders_basis hx (trans omega_mem hn)) hc
    (smallIn_of_isCountableIn (cylinders_mem _ hx _ (trans omega_mem hn))
      (cylinders_count hx hn))

namespace PositiveCone

variable (C : PositiveCone V X n)

/-- The bound for Borel sets applies to any cone. -/
theorem size (hc : CHIn V) : HasInjectionIn V C.poset.P (aleph1In V) :=
  hasInjectionIn_trans C.poset.P_mem (borel_mem _ C.ground _ C.arity_mem) aleph1In_mem
    (hasInjectionIn_of_subset C.poset.P_mem fun _ hp ↦ C.borel_of_mem hp)
    (borel_size C.ground C.arity hc)

/-- Conditions can be coded by reals. -/
theorem size_reals (hc : CHIn V) : HasInjectionIn V C.poset.P (powersetIn V ZFSet.omega) :=
  hasInjectionIn_trans C.poset.P_mem aleph1In_mem (powersetIn_mem omega_mem) (C.size hc)
    (hasInjectionIn_aleph1_of_not_isCountableIn (powersetIn_mem omega_mem)
      not_isCountableIn_powersetIn_omega)

/-- A guide can be coded using the same bound as the conditions. -/
theorem Guide.size_reals {C : PositiveCone V X n} (h : C.Guide U) (hc : CHIn V) :
    HasInjectionIn V U (powersetIn V ZFSet.omega) :=
  hasInjectionIn_trans h.mem C.poset.P_mem (powersetIn_mem omega_mem)
    (hasInjectionIn_of_subset h.mem fun _ hp ↦ h.filter.subset hp) (C.size_reals hc)

end PositiveCone

end TopologyByExample.Forcing
