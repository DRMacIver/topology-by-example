/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PeriodicComponents

/-!
# Uncountably many orbits of exponent two

Choose label multiplicities on a countable Boolean group to distinguish
continuum many clopen summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.Periodic

attribute [local instance] multCountable multInfinite

/-- One set of labels per binary sequence, with distinct spectra. -/
noncomputable def codes := (exists_many_labels (V 2)).choose

/-- Every code gives distinguishing multiplicities. -/
theorem codes_spec (i : ℕ → Bool) : Labels (codes i) :=
  (exists_many_labels (V 2)).choose_spec.1 i

/-- Each translation on a Boolean group is its own inverse. -/
theorem involutive (i : ℕ → Bool) (f : Point (codes i) ≃ₜ Point (codes i))
    (x : Point (codes i)) : f (f x) = x := by
  let a := (f ⟨1⟩).val
  have h : left (codes i) a ⟨1⟩ = f ⟨1⟩ := Point.ext (mul_one a)
  have hu := unique (sharp_boolean (codes_spec i) (fc_comm _) neg_two)
  rw [(hu.out ⟨1⟩ (f ⟨1⟩)).unique (rfl : f ⟨1⟩ = _) h]
  apply Point.ext
  change a * (a * x.val) = x.val
  exact (congrArg (fun b ↦ b * (a * x.val)) (neg_two a).symm).trans (inv_mul_cancel_left _ _)

/-- The incidence summands distinguished by spectra. -/
noncomputable def spectrum : System where
  I := ℕ → Bool
  G _ := V 2
  S := codes
  hyper i := hyperconnected (codes_spec i) (fc_comm _)
  sharp i := sharp_boolean (codes_spec i) (fc_comm _) neg_two
  power i f x := by
    change f (f (f (f (f (f x))))) = x
    rw [involutive, involutive, involutive]
  distinct i j e := (exists_many_labels (V 2)).choose_spec.2
    (spectrum_eq (codes_spec i) (codes_spec j) (fc_comm _) e)

/-- A dense set would have to meet uncountably many summands. -/
theorem notSeparable : ¬ SeparableSpace spectrum.total := by
  have hu : Uncountable (ℕ → Bool) := by
    constructor
    intro h
    obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨k, hk⟩ := he (fun n ↦ !(e n n))
    have hx := congrFun hk k
    simp at hx
  let : Uncountable spectrum.I := hu
  exact spectrum.nonsep

end TopologyByExample.Spaces.Incidence.Periodic
