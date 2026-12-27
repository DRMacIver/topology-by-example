/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GridChains
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Data.Fintype.Lattice
import Mathlib.Topology.Algebra.GroupWithZero
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith

/-!
# Pairs of paths in a graph and maps into four-dimensional space

Let two copies of a finite graph be mapped to a compact metric space `X`, and let `f : X × X → ℝ⁴`
be continuous. A certain chain of quadruples of cells is an obstruction to `f` having different
values at `(p, p')` and `(q, q')` whenever `p, p', q, q'` lie in the four cells of a quadruple in
the chain.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.GraphProduct

/-- A continuous map of a graph to a space. -/
structure Paths (G : Gr) (X : Type) [TopologicalSpace X] where
  /-- The images of the vertices. -/
  pt : G.V → X
  /-- The images of the edges, parametrized by the unit interval. -/
  path : G.E → ℝ → X
  /-- The paths are continuous. -/
  cont : ∀ e, Continuous (path e)
  /-- The paths begin at the first vertex. -/
  zero : ∀ e, path e 0 = pt (G.s e)
  /-- The paths end at the last vertex. -/
  one : ∀ e, path e 1 = pt (G.t e)

section Top

variable {G : Gr} {X : Type} [TopologicalSpace X] (R : Paths G X)

/-- The image of a cell. -/
def Paths.carrier : G.Cell → Set X
  | .inl v => {R.pt v}
  | .inr e => R.path e '' Icc 0 1

/-- The map of the divided graph. -/
noncomputable def Paths.half : Paths G.half X where
  pt v := v.elim R.pt fun e ↦ R.path e (1 / 2)
  path e s := R.path e.1 (if e.2 then (1 + s) / 2 else s / 2)
  cont e := by
    rcases e with ⟨e, b⟩
    cases b
    · exact (R.cont e).comp (continuous_id.div_const 2)
    · exact (R.cont e).comp ((continuous_const.add continuous_id).div_const 2)
  zero e := by
    rcases e with ⟨e, b⟩
    cases b
    · change R.path e (0 / 2) = R.pt (G.s e)
      rw [zero_div, R.zero]
    · change R.path e ((1 + 0) / 2) = R.path e (1 / 2)
      rw [add_zero]
  one e := by
    rcases e with ⟨e, b⟩
    cases b
    · rfl
    · change R.path e ((1 + 1) / 2) = R.pt (G.t e)
      rw [← R.one]
      norm_num

theorem Paths.carrier_mono {x y : G.Cell} (h : G.Inc1 x y) : R.carrier x ⊆ R.carrier y := by
  obtain ⟨v, e, rfl, rfl, h | h⟩ := h
  · rintro _ rfl
    exact ⟨0, ⟨le_rfl, zero_le_one⟩, by rw [R.zero, h]⟩
  · rintro _ rfl
    exact ⟨1, ⟨zero_le_one, le_rfl⟩, by rw [R.one, h]⟩

theorem Paths.carrier_nonempty (x : G.Cell) : (R.carrier x).Nonempty := by
  rcases x with v | e
  · exact ⟨_, rfl⟩
  · exact ⟨_, 0, ⟨le_rfl, zero_le_one⟩, rfl⟩

theorem Paths.isCompact_carrier (x : G.Cell) : IsCompact (R.carrier x) := by
  rcases x with v | e
  · exact isCompact_singleton
  · exact isCompact_Icc.image (R.cont e)

theorem Paths.carrier_half {x : G.half.Cell} {y : G.Cell} (h : G.car x = some y) :
    R.half.carrier x ⊆ R.carrier y := by
  rcases x with (v | e) | ⟨e, b⟩
  · cases h
    rintro _ rfl
    rfl
  · cases h
  · cases h
    rintro _ ⟨s, ⟨hs, hs'⟩, rfl⟩
    refine ⟨if b then (1 + s) / 2 else s / 2, ?_, rfl⟩
    split_ifs <;> constructor <;> linarith

end Top

variable {G : Gr} {X : Type} [MetricSpace X]

/-- Points of an edge whose parameters differ by at most `δ` have distance less than `ε`. -/
def Paths.Fine (R : Paths G X) (δ ε : ℝ) : Prop :=
  ∀ e, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, |s - t| ≤ δ → dist (R.path e s) (R.path e t) < ε

theorem Paths.Fine.half {R : Paths G X} {δ ε : ℝ} (h : R.Fine δ ε) : R.half.Fine (2 * δ) ε := by
  rintro ⟨e, b⟩ s ⟨hs, hs'⟩ t ⟨ht, ht'⟩ hst
  rw [abs_le] at hst
  cases b
  · refine h e (s / 2) ⟨by linarith, by linarith⟩ (t / 2) ⟨by linarith, by linarith⟩ ?_
    rw [abs_le]
    constructor <;> linarith [hst.1, hst.2]
  · refine h e ((1 + s) / 2) ⟨by linarith, by linarith⟩ ((1 + t) / 2)
      ⟨by linarith, by linarith⟩ ?_
    rw [abs_le]
    constructor <;> linarith [hst.1, hst.2]

theorem Paths.Fine.carrier {R : Paths G X} {δ ε : ℝ} (h : R.Fine δ ε) (hδ : 1 ≤ δ) (hε : 0 < ε)
    {x : G.Cell} {p q : X} (hp : p ∈ R.carrier x) (hq : q ∈ R.carrier x) : dist p q < ε := by
  rcases x with v | e
  · rw [show p = q from hp.trans hq.symm, dist_self]
    exact hε
  · obtain ⟨s, hs, rfl⟩ := hp
    obtain ⟨t, ht, rfl⟩ := hq
    refine h e s hs t ht (le_trans ?_ hδ)
    rw [abs_le]
    constructor <;> linarith [hs.1, hs.2, ht.1, ht.2]

theorem Paths.exists_fine (R : Paths G X) {ε : ℝ} (hε : 0 < ε) : ∃ δ, 0 < δ ∧ R.Fine δ ε := by
  have h1 : ∀ e, ∃ δ, 0 < δ ∧ ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, |s - t| ≤ δ →
      dist (R.path e s) (R.path e t) < ε := by
    intro e
    have h2 := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).uniformContinuousOn_of_continuous
      (R.cont e).continuousOn
    obtain ⟨δ, h3, h4⟩ := Metric.uniformContinuousOn_iff.1 h2 ε hε
    exact ⟨δ / 2, half_pos h3, fun s hs t ht h ↦ h4 s hs t ht (h.trans_lt (half_lt_self h3))⟩
  choose δ h2 h3 using h1
  obtain ⟨d, h4, h5⟩ : ∃ d, 0 < d ∧ ∀ e, d ≤ δ e := by
    rcases isEmpty_or_nonempty G.E with h | h
    · exact ⟨1, one_pos, fun e ↦ (h.false e).elim⟩
    · obtain ⟨e, he⟩ := Finite.exists_min δ
      exact ⟨δ e, h2 e, he⟩
  exact ⟨d, h4, fun e s hs t ht h ↦ h3 e s hs t ht (h.trans (h5 e))⟩

/-- Chains whose existence is impossible: the boundary of each one is the sum of the previous one
and its mirror image, the first one consists of an odd number of points, and on the cells of these
chains the two values of the map have distance at least `m`. -/
structure Bad (R R' : Paths G X) (Φ : X × X → Fin 4 → ℝ) (m : ℝ) (c : ℕ → G.Quad → ZMod 2) :
    Prop where
  bd : ∀ k < 4, G.bd (c (k + 1)) = c k + c k ∘ G.nu
  eps : G.eps (c 0) ≠ 0
  far : ∀ k ≤ 4, ∀ t, c k t ≠ 0 → ∀ p ∈ R.carrier t.1, ∀ p' ∈ R'.carrier t.2.1,
    ∀ q ∈ R.carrier t.2.2.1, ∀ q' ∈ R'.carrier t.2.2.2, m ≤ dist (Φ (p, p')) (Φ (q, q'))

theorem Bad.half {R R' : Paths G X} {Φ : X × X → Fin 4 → ℝ} {m : ℝ} {c : ℕ → G.Quad → ZMod 2}
    (h : Bad R R' Φ m c) : Bad R.half R'.half Φ m fun k ↦ G.sd (c k) where
  bd k hk := by rw [Gr.bd_sd, h.bd k hk, Gr.sd_add, Gr.sd_nu]
  eps := by
    rw [Gr.eps_sd]
    exact h.eps
  far k hk t ht p hp p' hp' q hq q' hq' := by
    obtain ⟨y, h1, h2, h3, h4, h5⟩ := Gr.sd_ne_zero ht
    exact h.far k hk y h1 p (R.carrier_half h2 hp) p' (R'.carrier_half h3 hp') q
      (R.carrier_half h4 hq) q' (R'.carrier_half h5 hq')

theorem Bad.false_of_fine {R R' : Paths G X} {Φ : X × X → Fin 4 → ℝ} {m ε : ℝ}
    {c : ℕ → G.Quad → ZMod 2} (h : Bad R R' Φ m c) (hε : 0 < ε)
    (hΦ : ∀ p p' q q', dist p q < ε → dist p' q' < ε → dist (Φ (p, p')) (Φ (q, q')) < m / 2)
    {δ : ℝ} (hδ : 1 ≤ δ) (hR : R.Fine δ ε) (hR' : R'.Fine δ ε) : False := by
  let pos : ℕ → G.Quad → Prop := fun i t ↦ ∃ hi : i < 4, ∀ p ∈ R.carrier t.1,
    ∀ p' ∈ R'.carrier t.2.1, ∀ q ∈ R.carrier t.2.2.1, ∀ q' ∈ R'.carrier t.2.2.2,
    Φ (q, q') ⟨i, hi⟩ < Φ (p, p') ⟨i, hi⟩
  refine h.eps (G.system.eps_eq_zero (pos := pos) ?_ ?_ 4 c h.bd ?_)
  · rintro i t u htu ⟨hi, h1⟩
    refine ⟨hi, fun p hp p' hp' q hq q' hq' ↦ ?_⟩
    obtain ⟨x, x', y, y'⟩ := t
    obtain ⟨z, z', w, w'⟩ := u
    rcases htu with ⟨h2, h3⟩ | ⟨h2, h3, h4⟩ | ⟨h2, h3, h4, h5⟩ | ⟨h2, h3, h4, h5⟩
    · cases h3
      exact h1 p (R.carrier_mono h2 hp) p' hp' q hq q' hq'
    · cases h2
      cases h4
      exact h1 p hp p' (R'.carrier_mono h3 hp') q hq q' hq'
    · cases h2
      cases h3
      cases h5
      exact h1 p hp p' hp' q (R.carrier_mono h4 hq) q' hq'
    · cases h2
      cases h3
      cases h4
      exact h1 p hp p' hp' q hq q' (R'.carrier_mono h5 hq')
  · rintro i t ⟨hi, h1⟩ ⟨_, h2⟩
    obtain ⟨p, hp⟩ := R.carrier_nonempty t.1
    obtain ⟨p', hp'⟩ := R'.carrier_nonempty t.2.1
    obtain ⟨q, hq⟩ := R.carrier_nonempty t.2.2.1
    obtain ⟨q', hq'⟩ := R'.carrier_nonempty t.2.2.2
    exact lt_asymm (h1 p hp p' hp' q hq q' hq') (h2 q hq q' hq' p hp p' hp')
  · intro k hk t ht
    obtain ⟨p, hp⟩ := R.carrier_nonempty t.1
    obtain ⟨p', hp'⟩ := R'.carrier_nonempty t.2.1
    obtain ⟨q, hq⟩ := R.carrier_nonempty t.2.2.1
    obtain ⟨q', hq'⟩ := R'.carrier_nonempty t.2.2.2
    have h1 := h.far k hk t ht p hp p' hp' q hq q' hq'
    have hm : 0 < m := by
      have := (dist_nonneg).trans_lt (hΦ p p' p p' (by rwa [dist_self]) (by rwa [dist_self]))
      linarith
    obtain ⟨⟨i, hi4⟩, hi⟩ : ∃ i, m ≤ dist (Φ (p, p') i) (Φ (q, q') i) := by
      by_contra! h2
      exact absurd ((dist_pi_lt_iff hm).2 h2) (not_lt.2 h1)
    have near : ∀ r ∈ R.carrier t.1, ∀ r' ∈ R'.carrier t.2.1,
        |Φ (r, r') ⟨i, hi4⟩ - Φ (p, p') ⟨i, hi4⟩| < m / 2 := fun r hr r' hr' ↦
      (dist_le_pi_dist _ _ ⟨i, hi4⟩).trans_lt (hΦ r r' p p' (hR.carrier hδ hε hr hp)
        (hR'.carrier hδ hε hr' hp'))
    have near' : ∀ r ∈ R.carrier t.2.2.1, ∀ r' ∈ R'.carrier t.2.2.2,
        |Φ (r, r') ⟨i, hi4⟩ - Φ (q, q') ⟨i, hi4⟩| < m / 2 := fun r hr r' hr' ↦
      (dist_le_pi_dist _ _ ⟨i, hi4⟩).trans_lt (hΦ r r' q q' (hR.carrier hδ hε hr hq)
        (hR'.carrier hδ hε hr' hq'))
    refine ⟨i, hi4, ?_⟩
    rw [Real.dist_eq] at hi
    rcases le_abs.1 hi with h2 | h2
    · refine .inl ⟨hi4, fun r hr r' hr' u hu u' hu' ↦ ?_⟩
      have h3 := abs_lt.1 (near r hr r' hr')
      have h4 := abs_lt.1 (near' u hu u' hu')
      linarith [h3.1, h4.2]
    · refine .inr ⟨hi4, fun r hr r' hr' u hu u' hu' ↦ ?_⟩
      have h3 := abs_lt.1 (near' r hr r' hr')
      have h4 := abs_lt.1 (near u hu u' hu')
      linarith [h3.1, h4.2]

theorem Bad.false_of_pow {Φ : X × X → Fin 4 → ℝ} {m ε : ℝ} (hε : 0 < ε)
    (hΦ : ∀ p p' q q', dist p q < ε → dist p' q' < ε → dist (Φ (p, p')) (Φ (q, q')) < m / 2)
    (n : ℕ) : ∀ (G : Gr) (R R' : Paths G X) (c : ℕ → G.Quad → ZMod 2) (δ : ℝ), Bad R R' Φ m c →
      1 ≤ 2 ^ n * δ → R.Fine δ ε → R'.Fine δ ε → False := by
  induction n with
  | zero =>
    intro G R R' c δ h h1 h2 h3
    rw [pow_zero, one_mul] at h1
    exact h.false_of_fine hε hΦ h1 h2 h3
  | succ n ih =>
    intro G R R' c δ h h1 h2 h3
    exact ih G.half R.half R'.half _ (2 * δ) h.half (by rwa [← mul_assoc, ← pow_succ]) h2.half
      h3.half

/-- There is no map to four-dimensional space which has different values at `(p, p')` and `(q, q')`
for all points of the cells of the given chains. -/
theorem chains_false [CompactSpace X] (R R' : Paths G X) {Φ : X × X → Fin 4 → ℝ}
    (hΦ : Continuous Φ) (c : ℕ → G.Quad → ZMod 2)
    (hbd : ∀ k < 4, G.bd (c (k + 1)) = c k + c k ∘ G.nu) (heps : G.eps (c 0) ≠ 0)
    (hne : ∀ k ≤ 4, ∀ t, c k t ≠ 0 → ∀ p ∈ R.carrier t.1, ∀ p' ∈ R'.carrier t.2.1,
      ∀ q ∈ R.carrier t.2.2.1, ∀ q' ∈ R'.carrier t.2.2.2, Φ (p, p') ≠ Φ (q, q')) : False := by
  let S : Set G.Quad := {t | ∃ k ≤ 4, c k t ≠ 0}
  let K : Set ((X × X) × X × X) := ⋃ t ∈ S, (R.carrier t.1 ×ˢ R'.carrier t.2.1) ×ˢ
    (R.carrier t.2.2.1 ×ˢ R'.carrier t.2.2.2)
  have hK : IsCompact K := (toFinite S).isCompact_biUnion fun t _ ↦
    ((R.isCompact_carrier _).prod (R'.isCompact_carrier _)).prod
      ((R.isCompact_carrier _).prod (R'.isCompact_carrier _))
  have hf : Continuous fun z : (X × X) × X × X ↦ dist (Φ z.1) (Φ z.2) :=
    (hΦ.comp continuous_fst).dist (hΦ.comp continuous_snd)
  obtain ⟨m, hm, h1⟩ : ∃ m, 0 < m ∧ ∀ z ∈ K, m ≤ dist (Φ z.1) (Φ z.2) := by
    rcases K.eq_empty_or_nonempty with h | h
    · exact ⟨1, one_pos, fun z hz ↦ by simp [h] at hz⟩
    · obtain ⟨z, hz, h2⟩ := hK.exists_isMinOn h hf.continuousOn
      refine ⟨_, ?_, fun w hw ↦ h2 hw⟩
      obtain ⟨t, ⟨k, hk, ht⟩, hz'⟩ := mem_iUnion₂.1 hz
      exact dist_pos.2 (hne k hk t ht _ hz'.1.1 _ hz'.1.2 _ hz'.2.1 _ hz'.2.2)
  obtain ⟨ε, hε, h2⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hΦ) (m / 2) (half_pos hm)
  obtain ⟨δ, hδ, h3⟩ := R.exists_fine hε
  obtain ⟨δ', hδ', h4⟩ := R'.exists_fine hε
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (min δ δ')⁻¹ (one_lt_two (α := ℝ))
  have h5 : 0 < min δ δ' := lt_min hδ hδ'
  refine Bad.false_of_pow hε (fun p p' q q' h h' ↦ h2 (max_lt h h')) n G R R' c (min δ δ')
    ⟨hbd, heps, fun k hk t ht p hp p' hp' q hq q' hq' ↦ h1 ((p, p'), q, q') ?_⟩ ?_
    (fun e s hs t ht h ↦ h3 e s hs t ht (h.trans (min_le_left _ _)))
    fun e s hs t ht h ↦ h4 e s hs t ht (h.trans (min_le_right _ _))
  · exact mem_iUnion₂.2 ⟨t, ⟨k, hk, ht⟩, ⟨hp, hp'⟩, hq, hq'⟩
  · rw [← inv_mul_cancel₀ h5.ne']
    exact mul_le_mul_of_nonneg_right hn.le h5.le

end TopologyByExample.OpenProblems.Resolved.GraphProduct
