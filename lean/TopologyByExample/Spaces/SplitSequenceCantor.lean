/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceCompact
public import TopologyByExample.Spaces.SplitSequenceSize
public import TopologyByExample.Operators.Product

/-!
# Compact Cantor fibres

Code each direction by a binary sequence and use its cylinders as patches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Cardinal

/-- The common fibre in the compact version. -/
abbrev Bits := ℕ → Bool

theorem bits_size : #Bits = 𝔠 := by
  rw [Bits, mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0]

variable {X : Type}

theorem codes (h : #X ≤ 𝔠) : Nonempty (Direction X ↪ Bits) :=
  (Direction.size h).trans_eq bits_size.symm

/-- The first n bits in a binary sequence. -/
def block (n : ℕ) (x : Bits) : Fin n → Bool := fun i ↦ x i.val

/-- Cylinders given by the first n bits of a direction's code. -/
def cylinders (e : Direction X ↪ Bits) : Data X Bits where
  patch d n := (block n) ⁻¹' {block n (e d)}
  clopen d n := by
    have hc : Continuous (block n) := continuous_pi fun i ↦ continuous_apply i.val
    exact ⟨isClosed_singleton.preimage hc, (isOpen_discrete _).preimage hc⟩
  inhabited d _ := ⟨e d, rfl⟩
  apart d g h := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (e.injective.ne h)
    refine ⟨i + 1, fun n hn ↦ disjoint_left.mpr fun a ha hb ↦ hi ?_⟩
    have hd : block n a = block n (e d) := ha
    have hg : block n a = block n (e g) := hb
    exact congrFun (hd.symm.trans hg) ⟨i, hn⟩

/-- The Cantor version for an alphabet of size at most the continuum. -/
def cantor (h : #X ≤ 𝔠) : Data X Bits := cylinders (codes h).some

theorem bits_developable : Develop.Developable Bits := Develop.metric

theorem cantor_weight (h : #X ≤ 𝔠) : WeightAtMostContinuum (cantor h).Space := by
  have := bits_developable
  exact (cantor h).weight h bits_size.le

theorem cantor_local (h : #X ≤ 𝔠) : LocallyCompactSpace (cantor h).Space :=
  (cantor h).locallyCompact

end TopologyByExample.SplitSequences.Data
