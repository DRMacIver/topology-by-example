/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3190.Code
public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.BernsteinExtension

/-!
# One stage of the construction

Given a code `c` and a dense set `A ⊆ ℝ` (the part of the space built so far), `stage` produces a
`G_δ` set `G ⊇ A` and a countable set `T` disjoint from `A` such that `c` is not good for any
`X ⊋ A` with `X ⊆ G`, `X` disjoint from `T` and `ℚ ⊆ range c.d ⊆ X`. There are four cases:
a point of `range c.d` outside `A` is put into `T`; a trace of `A` encoded outside the target set,
or two traces of `A` with the same code, survive in `X` after extending the functions to a
`G_δ` set; and if the encoding is injective on the traces of `A`, the trace of
`t ↦ 1 / (t - x)` for a point `x ∈ X \ A` is a trace of `A` but not of `X`.

In the last case Krupski's proof cites a proposition of Marciszewski for the existence of such a
trace; here it is obtained directly from the pole of `t ↦ 1 / (t - x)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-- A function continuous on a dense subset of `ℝ` agrees there with a function continuous on a
`G_δ` superset. -/
theorem exists_gdelta_extension {A : Set ℝ} (hA : Dense A) {h : ℝ → ℝ}
    (hh : ContinuousOn h A) :
    ∃ G : Set ℝ, IsGδ G ∧ A ⊆ G ∧ ∃ g : ℝ → ℝ, ContinuousOn g G ∧ EqOn g h A := by
  classical
  obtain ⟨G, hG, hAG, g, hg, hgh⟩ := TbeOp4000.extend_dense_to_gdelta hA (A.domRestrict h)
    (continuousOn_iff_continuous_domRestrict.mp hh)
  refine ⟨G, hG, hAG, fun t ↦ if ht : t ∈ G then g ⟨t, ht⟩ else 0, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    convert hg using 1
    funext t
    simp [t.property]
  · intro t ht
    simp only [hAG ht, dite_true]
    exact hgh ⟨t, ht⟩

/-- No function continuous on a set containing `x` and the rationals equals `1 / (q - x)` at
every rational `q`. -/
theorem not_continuousOn_pole {X : Set ℝ} {x : ℝ} (hx : x ∈ X)
    (hQ : range ((↑) : ℚ → ℝ) ⊆ X) {h : ℝ → ℝ} (hh : ContinuousOn h X)
    (hq : ∀ q : ℚ, h q = 1 / ((q : ℝ) - x)) : False := by
  obtain ⟨δ, hδ, H⟩ := Metric.continuousWithinAt_iff.mp (hh x hx) 1 one_pos
  set r : ℝ := min δ (1 / (|h x| + 1)) with hr
  have hr0 : 0 < r := lt_min hδ (by positivity)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_add_of_pos_right x hr0)
  have hpos : 0 < (q : ℝ) - x := sub_pos.mpr hq1
  have hlt : (q : ℝ) - x < r := by linarith
  have hdist : dist (q : ℝ) x < δ := by
    rw [Real.dist_eq, abs_of_pos hpos]; exact hlt.trans_le (min_le_left _ _)
  have h1 := H (hQ ⟨q, rfl⟩) hdist
  rw [Real.dist_eq, hq q] at h1
  have hsmall : (q : ℝ) - x < 1 / (|h x| + 1) := hlt.trans_le (min_le_right _ _)
  have hbig : |h x| + 1 < 1 / ((q : ℝ) - x) := by
    rw [lt_div_iff₀ hpos]
    rw [lt_div_iff₀ (by positivity)] at hsmall
    linarith
  have := (abs_lt.mp h1).2
  linarith [le_abs_self (h x)]

/-- A function continuous on `X` gives a trace of `X`. -/
theorem mem_traces {X : Set ℝ} {h : ℝ → ℝ} (hh : ContinuousOn h X) (d : ℕ → ℝ) :
    h ∘ d ∈ traces X d := ⟨h, hh, rfl⟩

/-- A trace of a dense set `A` with all its points in `A` remains a trace of every `X` inside a
suitable `G_δ` superset of `A`. -/
theorem exists_gdelta_trace {A : Set ℝ} (hA : Dense A) {d : ℕ → ℝ} (hd : range d ⊆ A)
    {z : ℕ → ℝ} (hz : z ∈ traces A d) :
    ∃ G : Set ℝ, IsGδ G ∧ A ⊆ G ∧ ∀ X, X ⊆ G → z ∈ traces X d := by
  obtain ⟨h, hh, rfl⟩ := hz
  obtain ⟨G, hG, hAG, g, hg, hgh⟩ := exists_gdelta_extension hA hh
  refine ⟨G, hG, hAG, fun X hX ↦ ⟨g, hg.mono hX, ?_⟩⟩
  funext n
  exact hgh (hd ⟨n, rfl⟩)

/-- One stage of the construction: a `G_δ` set and a countable forbidden set defeating a code
for every proper enlargement of a dense set. -/
theorem stage (c : Code) {A : Set ℝ} (hA : Dense A) :
    ∃ G T : Set ℝ, IsGδ G ∧ A ⊆ G ∧ T.Countable ∧ Disjoint A T ∧
      ∀ X : Set ℝ, A ⊆ X → X ⊆ G → Disjoint X T → (∃ x ∈ X, x ∉ A) →
        range c.d ⊆ X → range ((↑) : ℚ → ℝ) ⊆ range c.d → ¬ Good c X := by
  by_cases hd : range c.d ⊆ A
  swap
  · -- A point of `range c.d` outside `A` is forbidden.
    obtain ⟨y, hy, hyA⟩ := not_subset.mp hd
    refine ⟨univ, {y}, IsGδ.univ, subset_univ _, countable_singleton y,
      disjoint_singleton_right.mpr hyA, fun X _ _ hXT _ hdX _ _ ↦ ?_⟩
    exact disjoint_singleton_right.mp hXT (hdX hy)
  by_cases hB : ∃ z ∈ traces A c.d, c.enc z ∉ c.S
  · -- A trace encoded outside the target set survives.
    obtain ⟨z, hz, hzS⟩ := hB
    obtain ⟨G, hG, hAG, hzG⟩ := exists_gdelta_trace hA hd hz
    refine ⟨G, ∅, hG, hAG, countable_empty, disjoint_empty _,
      fun X _ hXG _ _ _ _ hgood ↦ hzS ?_⟩
    rw [← hgood.2]
    exact ⟨z, hzG X hXG, rfl⟩
  push Not at hB
  by_cases hC : InjOn c.enc (traces A c.d)
  · -- The encoding is injective: use a function with a pole at a new point.
    refine ⟨univ, ∅, IsGδ.univ, subset_univ _, countable_empty, disjoint_empty _,
      fun X hAX _ _ hnew hdX hQ hgood ↦ ?_⟩
    obtain ⟨x, hxX, hxA⟩ := hnew
    let p : ℝ → ℝ := fun t ↦ 1 / (t - x)
    have hp : ContinuousOn p A := by
      refine continuousOn_const.div (continuousOn_id.sub continuousOn_const) ?_
      intro t ht
      exact sub_ne_zero.mpr fun he ↦ hxA (he ▸ ht)
    have hg : p ∘ c.d ∈ traces A c.d := mem_traces hp c.d
    have hgS := hB _ hg
    rw [← hgood.2] at hgS
    obtain ⟨z, hz, hze⟩ := hgS
    have hzA : z ∈ traces A c.d := traces_anti hAX c.d hz
    have hzg : z = p ∘ c.d := hC hzA hg hze
    obtain ⟨h, hh, hhz⟩ := hz
    refine not_continuousOn_pole hxX (hQ.trans hdX) hh fun q ↦ ?_
    obtain ⟨n, hn⟩ := hQ ⟨q, rfl⟩
    have := congrFun (hhz.trans hzg) n
    simp only [Function.comp_apply, hn] at this
    exact this
  · -- Two traces with the same code survive.
    simp only [InjOn, not_forall] at hC
    obtain ⟨z₁, hz₁, z₂, hz₂, he, hne⟩ := hC
    obtain ⟨G₁, hG₁, hAG₁, hz₁G⟩ := exists_gdelta_trace hA hd hz₁
    obtain ⟨G₂, hG₂, hAG₂, hz₂G⟩ := exists_gdelta_trace hA hd hz₂
    refine ⟨G₁ ∩ G₂, ∅, hG₁.inter hG₂, subset_inter hAG₁ hAG₂, countable_empty,
      disjoint_empty _, fun X _ hXG _ _ _ _ hgood ↦ hne ?_⟩
    exact hgood.1 (hz₁G X (hXG.trans inter_subset_left))
      (hz₂G X (hXG.trans inter_subset_right)) he

end TopologyByExample.OpenProblems.Solutions.TbeOp3190
