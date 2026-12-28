/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ClopenSwitch

/-!
# Extending a prescribed coloring

Switch the cuts that are incorrect in the next compact set. Every
such edge has an endpoint outside the previous set, so the previous
coloring is unchanged there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

theorem add_mark_correction (v b : Bits) {D : Set Coordinate} {i : Coordinate}
    (hi : i ∈ D) : v i + mark {j | j ∈ D ∧ v j ≠ b j} i = b i := by
  classical
  rw [mark_apply]
  rcases bit_cases (v i) with hv | hv <;> rcases bit_cases (b i) with hb | hb <;>
    simp [hi, hv, hb, ZModModule.add_self]

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X] [T2Space X]
  {p q : Coordinate → X}

theorem Matching.extend (h : Matching p q)
    (hc : IsClosed (range (pair p q))) (hd : IsDiscrete (range (pair p q)))
    {b : Bits} {K L : Set X} (hk : IsClosed K) (hl : IsCompact L)
    {f : X → Scalar} (hf : Continuous f) (ho : Correct p q b K f) :
    ∃ g : X → Scalar, Continuous g ∧ Correct p q b L g ∧ EqOn g f K := by
  let J := {i | i ∈ inside p q L ∧ delta p q f i ≠ b i}
  have hs : ∀ i ∈ J, p i ∈ K → q i ∉ K :=
    fun i hi hp hq ↦ hi.2 (ho i ⟨hp, hq⟩)
  obtain ⟨C, hC, hp, he⟩ := h.switch (J := J) hk (h.finite_inside hc hd hl)
    (fun _ hi ↦ hi.1) hs
  have ha : Continuous (fun x : Scalar × Scalar ↦ x.1 + x.2) :=
    continuous_of_discreteTopology
  refine ⟨f + label C, ha.comp (hf.prodMk (label_continuous hC)), ?_, ?_⟩
  · intro i hi
    rw [delta_add, Pi.add_apply, he i hi]
    exact add_mark_correction _ _ hi
  · intro x hx
    rw [Pi.add_apply, label_apply, ite_eq_right (disjoint_right.mp hp hx), add_zero]

end TopologyByExample.ConnectedCuts.Boolean
