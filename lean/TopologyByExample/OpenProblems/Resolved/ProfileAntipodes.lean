/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePatch
import TopologyByExample.OpenProblems.Resolved.Rainbow
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Finite covers of the Cantor cube

A finite cover by sets stable under sequential convergence outside countable
sets has a member containing two patterns which disagree except on a countable
set. Apply Borsuk–Ulam to the sign patterns of polynomials whose coefficients
vary over a sphere.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactGraph


open Solutions.CantorOrbit OrbitZeros Cardinal

private theorem common {ι : Type} [Fintype ι] {k : ℕ} (hk : Fintype.card ι = k)
    (g : ι → Sphere (2 ^ k) → ℝ) (hg : ∀ i, Continuous (g i))
    (ho : ∀ i x, g i (antipode x) = -g i x) : ∃ x, ∀ i, g i x = 0 := by
  let a : Fin (k + 1) := ⟨k, Nat.lt_succ_self k⟩
  let χ : ι → Supports (k + 1) := fun _ ↦ ⟨{a}, Finset.singleton_nonempty _⟩
  have hm (j) : mult χ Finset.univ j ≤ 2 ^ j.val := by
    by_cases h : a = j
    · subst j
      change _ ≤ 2 ^ k
      have hle := Finset.card_filter_le (s := Finset.univ) (fun i ↦ peak (χ i) = a)
      exact hle.trans (by rw [Finset.card_univ, hk]; exact Nat.lt_two_pow_self.le)
    · simp [mult, peak, χ, h]
  let u (i : ι) (x : Block (k + 1)) := g i (x a)
  have hu (i j x) : u i (flip j x) = if j ∈ (χ i).val then -u i x else u i x := by
    by_cases h : a = j
    · subst j
      simp [u, Solutions.CantorOrbit.flip, χ, ho]
    · simp [u, Solutions.CantorOrbit.flip, χ, h, Ne.symm h]
  obtain ⟨x, hx⟩ := OrbitZeros.exists_zero χ hm u (fun i ↦ (hg i).comp (continuous_apply a)) hu
  exact ⟨x a, hx⟩

private theorem odd {d : ℕ} (C : Set (Sphere d)) (hC : IsClosed C)
    (ha : ∀ x ∈ C, antipode x ∉ C) :
    ∃ g : Sphere d → ℝ, Continuous g ∧ (∀ x, g (antipode x) = -g x) ∧ ∀ x ∈ C, g x ≠ 0 := by
  have hc : Continuous (antipode : Sphere d → Sphere d) :=
    Continuous.subtype_mk continuous_subtypeVal.neg _
  obtain ⟨u, h₀, h₁, _⟩ := exists_continuous_zero_one_of_isClosed hC
    (hC.preimage hc) (disjoint_left.mpr fun x hx ↦ ha x hx)
  refine ⟨fun x ↦ u x - u (antipode x), u.continuous.sub (u.continuous.comp hc),
    fun x ↦ by simp, fun x hx ↦ ?_⟩
  have hu : u (antipode x) = 1 := h₁ (show antipode x ∈ antipode ⁻¹' C by
    simpa only [mem_preimage, antipode_antipode] using hx)
  change u x - u (antipode x) ≠ 0
  rw [hu, show u x = 0 from h₀ hx]
  norm_num


/-- Some member of every finite cover by stable sets contains a pair differing off a
countable set. -/
public theorem avoid {ι : Type} (A : ι → Set Pattern) (ha : ∀ i, Stable (A i))
    (hp : ∀ i, ∀ p ∈ A i, ∀ q ∈ A i, ¬ {α | p α = q α}.Countable) (s : Finset ι) :
    ∃ x, x ∉ ⋃ i ∈ s, A i := by
  classical
  have he : #OmegaOne ≤ #ℝ := by
    rw [OrdinalCardinalities.omegaOne, mk_real]
    exact aleph_one_le_continuum
  obtain ⟨r⟩ := he
  let d := 2 ^ s.card
  let C (i : s) : Set (Sphere d) := {x | signs r x.val ∈ A i.val}
  have hC (i) : IsClosed (C i) := by
    apply IsSeqClosed.isClosed
    intro u x hu ht
    exact ha i.val (fun n ↦ signs r (u n).val) (signs r x.val) hu
      (converge r.injective x.property ((continuous_subtypeVal.tendsto x).comp ht))
  have hc (i) (x) (hx : x ∈ C i) : antipode x ∉ C i := by
    intro h
    exact hp i.val _ hx _ h (opposite r.injective x.property)
  choose g hg ho hn using fun i ↦ odd (C i) (hC i) (hc i)
  obtain ⟨x, hx⟩ := common (Fintype.card_coe s) g hg ho
  refine ⟨signs r x.val, fun h ↦ ?_⟩
  obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp h
  exact hn ⟨i, hi⟩ x hix (hx _)

assert_standard_axioms avoid

end TopologyByExample.OpenProblems.Resolved.CompactGraph
