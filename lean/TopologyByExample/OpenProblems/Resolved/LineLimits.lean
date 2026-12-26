/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Sequences
import Mathlib.Tactic

/-!
# Common limits of a set of rational points and its complement on a horizontal line

Let `U` be a set of points of the plane with rational coordinates such that the closures of `U` and
of its complement in the rational points both meet the horizontal line of height `y`, where `y` is
irrational. The line is connected, so it contains a point of both closures. We choose sequences in
`U` and in the complement converging to this point, and record this for all sets `U` at once, where
the sets `U` are indexed by the irrational numbers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LineLimits

/-- The point of the plane with the given rational coordinates. -/
@[expose] def plane (d : ℚ × ℚ) : ℝ × ℝ := (d.1, d.2)

theorem denseRange_plane : DenseRange plane :=
  Rat.denseRange_cast.prodMap Rat.denseRange_cast

/-- A set `S` of rational points *converges* to a point `a` of the plane. -/
@[expose] def Converges (S : Set (ℚ × ℚ)) (a : ℝ × ℝ) : Prop :=
  ∀ ε > 0, {d ∈ S | ε ≤ dist (plane d) a}.Finite

/-- A point in the closure of `U` which is not a rational point is the limit of an infinite set
contained in `U`. -/
theorem exists_converges {U : Set (ℚ × ℚ)} {a : ℝ × ℝ} (ha : a ∈ closure (plane '' U))
    (hna : ∀ d, plane d ≠ a) : ∃ S ⊆ U, S.Infinite ∧ Converges S a := by
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 ha
  choose d hdU hd using hu
  have hlim' : Tendsto (fun n ↦ plane (d n)) atTop (𝓝 a) := by
    simpa only [hd] using hlim
  refine ⟨range d, range_subset_iff.2 hdU, fun hf ↦ ?_, fun ε hε ↦ ?_⟩
  · have hf' : (plane '' range d).Finite := hf.image _
    have : a ∈ plane '' range d := hf'.isClosed.mem_of_tendsto hlim'
      (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n))
    obtain ⟨x, -, hx⟩ := this
    exact hna x hx
  · have h := Metric.tendsto_atTop.1 hlim' ε hε
    obtain ⟨N, hN⟩ := h
    refine ((finite_lt_nat N).image d).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, not_le.1 fun hNn ↦ (hN n hNn).not_ge hn, rfl⟩

/-- For every set `U` of rational points and every irrational height there is a point of this
height and a set of rational points converging to it that meets `U` and the complement of `U` in
infinite sets, unless one of the closures misses the horizontal line of this height. -/
theorem exists_limit (U : Set (ℚ × ℚ)) {y : ℝ} (hy : Irrational y) :
    ∃ (x : ℝ) (S : Set (ℚ × ℚ)), Converges S (x, y) ∧
      ((∃ s, (s, y) ∈ closure (plane '' U)) → (∃ s, (s, y) ∈ closure (plane '' Uᶜ)) →
        (S ∩ U).Infinite ∧ (S ∩ Uᶜ).Infinite) := by
  by_cases h : (∃ s, (s, y) ∈ closure (plane '' U)) ∧ ∃ s, (s, y) ∈ closure (plane '' Uᶜ)
  · obtain ⟨⟨s, hs⟩, t, ht⟩ := h
    have hc : Continuous fun x : ℝ ↦ (x, y) := by fun_prop
    have hcov : (univ : Set ℝ) ⊆ (fun x ↦ (x, y)) ⁻¹' closure (plane '' U) ∪
        (fun x ↦ (x, y)) ⁻¹' closure (plane '' Uᶜ) := by
      intro x _
      rw [← preimage_union, ← closure_union, ← image_union, union_compl_self, image_univ]
      exact denseRange_plane _
    obtain ⟨x, -, hx1, hx2⟩ := isPreconnected_closed_iff.1 (isPreconnected_univ (α := ℝ)) _ _
      (isClosed_closure.preimage hc) (isClosed_closure.preimage hc) hcov ⟨s, mem_univ _, hs⟩
      ⟨t, mem_univ _, ht⟩
    have hne : ∀ d, plane d ≠ (x, y) := fun d hd ↦ hy ⟨d.2, congrArg Prod.snd hd⟩
    obtain ⟨S, hSU, hS, hSa⟩ := exists_converges hx1 hne
    obtain ⟨T, hTU, hT, hTa⟩ := exists_converges hx2 hne
    refine ⟨x, S ∪ T, fun ε hε ↦ ?_, fun _ _ ↦ ⟨hS.mono fun d hd ↦ ⟨Or.inl hd, hSU hd⟩,
      hT.mono fun d hd ↦ ⟨Or.inr hd, hTU hd⟩⟩⟩
    refine ((hSa ε hε).union (hTa ε hε)).subset ?_
    rintro d ⟨hd | hd, h⟩
    · exact Or.inl ⟨hd, h⟩
    · exact Or.inr ⟨hd, h⟩
  · exact ⟨0, ∅, fun ε _ ↦ by simp, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩

/-- The irrational heights. -/
abbrev Height : Type := {y : ℝ // Irrational y}

/-- The irrational numbers index all sets of rational points. -/
theorem exists_index : ∃ f : Height → Set (ℚ × ℚ), Function.Surjective f := by
  have h1 : #(Set (ℚ × ℚ)) = 𝔠 := by
    rw [mk_set, mk_eq_aleph0, two_power_aleph0]
  have h2 : 𝔠 ≤ #Height := by
    have h : #(range ((↑) : ℚ → ℝ)) < #ℝ := by
      rw [mk_real]
      exact (mk_range_le.trans mk_le_aleph0).trans_lt aleph0_lt_continuum
    have := mk_compl_of_infinite _ h
    rw [mk_real] at this
    exact this.ge
  obtain ⟨e⟩ := h1.trans_le h2
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

end TopologyByExample.OpenProblems.Resolved.LineLimits
