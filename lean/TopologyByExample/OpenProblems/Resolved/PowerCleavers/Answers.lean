/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MetricCleavers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cleaving spaces of small density

When consecutive cardinals have the same power set size, one can realize the
larger cardinal as a space cleavable over Cantor space with a dense subset of
the smaller cardinality. We apply this on either side of the power of ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.PowerCleavers

open Set Cardinal TopologicalSpace EncyclopediaAndHandbook

private theorem example_of_le {κ μ : Cardinal.{0}} (hi : ℵ₀ ≤ μ) (hlt : μ < κ)
    (hp : (2 : Cardinal) ^ κ ≤ 2 ^ μ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (S : Set X), #X = κ ∧ #S = μ ∧ Dense S ∧
      T35Space X ∧ IsCleavableOver X (ℕ → Bool) := by
  have : Infinite κ.out := aleph0_le_mk_iff.mp ((hi.trans hlt.le).trans (mk_out κ).ge)
  have : Infinite μ.out := aleph0_le_mk_iff.mp (hi.trans (mk_out μ).ge)
  obtain ⟨t, S, hS, hd, ht, _, hc⟩ := MetricCleavers.cleavingSpace κ.out μ.out
    (by simpa only [mk_out] using hlt.le) (by simpa only [mk_out] using hp)
  exact ⟨κ.out, t, S, mk_out κ, hS.trans (mk_out μ), hd, ht, hc⟩

/-- TBE-OP-4063. A dense subset of size continuum can have strictly larger closure. -/
theorem largeClosure (h : (2 : Cardinal.{0}) ^ ℵ₀ ≤ ℵ₁ ∧
    (2 : Cardinal.{0}) ^ aleph 2 ≤ 2 ^ ℵ₁) :
    ¬ CleavableOverSeparableMetricClosureSizeC := by
  have hlt : (ℵ₁ : Cardinal.{0}) < aleph 2 := aleph_lt_aleph.mpr one_lt_two
  obtain ⟨X, t, S, hx, hs, hd, ht, hc⟩ := example_of_le (aleph0_le_aleph 1) hlt h.2
  intro H
  have hb := H X (ℕ → Bool) inferInstance inferInstance inferInstance hc S
    (hs.le.trans aleph_one_le_continuum)
  rw [hd.closure_eq, mk_univ, hx] at hb
  exact hlt.not_ge (hb.trans h.1)

/-- TBE-OP-4062. A space larger than the power set of the continuum can have
density at most the cardinality of that power set. -/
theorem smallDensity (h : (2 : Cardinal.{0}) ^ ℵ₀ ≤ ℵ₁ ∧
    (2 : Cardinal.{0}) ^ ℵ₁ ≤ aleph 2 ∧ (2 : Cardinal.{0}) ^ aleph 3 ≤ 2 ^ aleph 2) :
    ¬ CleavableOverSeparableMetricCardGeTwoPowCDensity := by
  have hlt : aleph.{0} 2 < aleph 3 := aleph_lt_aleph.mpr (by
    exact_mod_cast (show (2 : ℕ) < 3 by decide))
  obtain ⟨X, t, S, hx, hs, hd, ht, hc⟩ := example_of_le (aleph0_le_aleph 2) hlt h.2.2
  intro H
  have he : (𝔠 : Cardinal.{0}) = ℵ₁ := le_antisymm h.1 aleph_one_le_continuum
  have hb := H X (ℕ → Bool) inferInstance inferInstance inferInstance hc
    (by rw [he, hx]; exact h.2.1.trans hlt.le)
  have hd' : topDensity X ≤ aleph 2 := by
    unfold topDensity
    apply csInf_le'
    exact ⟨S, hd, hs⟩
  rw [← hb, hx] at hd'
  exact hlt.not_ge hd'

assert_standard_axioms largeClosure
assert_standard_axioms smallDensity

end TopologyByExample.OpenProblems.Resolved.PowerCleavers
