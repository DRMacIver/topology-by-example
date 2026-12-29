/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Theorems.MillerProductPrinciples
import TopologyByExample.Axioms.Independence.MillerPrinciples
import all TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part02
import Mathlib.Tactic

/-!
# Reaping families and simultaneous Zariski closures

A small reaping family gives a counterexample on the additive group
of the reals. Every member of the family has Zariski dense image.
Disjoint open sets would give a simultaneous splitting of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ReapingZariski

open Cardinal SelectionPrinciples
open Opit2Ch38To55

/-- The Miller principles refute simultaneous realization for families
of size strictly less than the continuum. -/
theorem op4955 (h : MillerPrinciples) :
    ¬ DikranjanShakhmatovRealisingAbelianZariskiClosuresLtContinuum := by
  intro H
  obtain ⟨B, hb, hi, hr⟩ := h.1
  have hc : #B < 𝔠 := hb.trans_lt
    ((Forcing.millerPrinciples_cardinals h).2.trans_le
      CardinalCharacteristics.dominatingNumber_le_continuum)
  let e : ℕ → Multiplicative ℝ := fun n ↦ Multiplicative.ofAdd (n : ℝ)
  have he : Function.Injective e := fun _ _ h' ↦ Nat.cast_injective (R := ℝ) h'
  let F (b : B) := e '' b.val
  have hs : #(Multiplicative ℝ) ≤ (2 : Cardinal) ^ 𝔠 :=
    (show #(Multiplicative ℝ) = 𝔠 from mk_real).trans_le (cantor 𝔠).le
  obtain ⟨t, _, ht, ha⟩ := H (Multiplicative ℝ) hs (range F) (mk_range_le.trans_lt hc)
  let _ := t
  have hd (b : B) : Dense (F b) := by
    rw [dense_iff_closure_eq, ha _ (mem_range_self b)]
    refine eq_univ_of_forall fun x A hA ↦ ?_
    have hB : (F b).Infinite := (hi _ b.property).image he.injOn
    exact Solutions.AbelianZariski.algebraic_eq_univ hB hA.1 hA.2 ▸ mem_univ x
  obtain ⟨U, V, hu, hv, h0, h1, hdj⟩ := t2_separation (he.ne (by decide : 0 ≠ 1))
  obtain ⟨b, hB, hh⟩ := hr (e ⁻¹' U)
  rcases hh with hh | hh
  · obtain ⟨_, hv', n, hn, rfl⟩ := (hd ⟨b, hB⟩).inter_open_nonempty V hv ⟨_, h1⟩
    exact Set.disjoint_left.mp hdj (hh hn) hv'
  · obtain ⟨_, hu', n, hn, rfl⟩ := (hd ⟨b, hB⟩).inter_open_nonempty U hu ⟨_, h0⟩
    exact Set.disjoint_left.mp hh hn hu'

end TopologyByExample.OpenProblems.Resolved.ReapingZariski
