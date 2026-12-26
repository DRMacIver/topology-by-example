/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import all TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.OpenProblems.Resolved.Basic
public import TopologyByExample.OpenProblems.Resolved.Wobble
public import Mathlib.NumberTheory.Real.Irrational
import TopologyByExample.Theorems.StripDimension
import TopologyByExample.Theorems.MarkedSheetsSections
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesOrderDim
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic

/-!
# A one-dimensional set in space whose complement has no one-dimensional crossing

Let `v : ℝ → ℝ²` be continuous at the irrational numbers and oscillate over a small square at
every rational number. The set `spiral` consists of the points `(u, t)` of `ℝ² × ℝ` with `t`
irrational and `u - v t` not a rational point of the plane. The homeomorphism
`(u, t) ↦ (u - v t, t)` over the irrational levels shows that it has covering dimension one.

A closed set `K` disjoint from `spiral` that meets every irrational level between `0` and `1` has
covering dimension at least two: by Baire's theorem `K` contains the curve
`t ↦ (q + v t, t)` over the irrational numbers of an interval, for some rational point `q`, and the
closure of this curve contains a square at every rational level of the interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.WobblingLines

/-- The first coordinate of the oscillating plane curve. -/
noncomputable def v₁ : ℝ → ℝ := wobble osc₁

/-- The second coordinate of the oscillating plane curve. -/
noncomputable def v₂ : ℝ → ℝ := wobble osc₂

theorem continuousAt_v₁ {t : ℝ} (ht : Irrational t) : ContinuousAt v₁ t :=
  continuousAt_wobble abs_osc₁_le continuousAt_osc₁ ht

theorem continuousAt_v₂ {t : ℝ} (ht : Irrational t) : ContinuousAt v₂ t :=
  continuousAt_wobble abs_osc₂_le continuousAt_osc₂ ht

/-- The points at irrational levels that do not lie on a rational translate of the curve. -/
def spiral : Set (Fin 3 → ℝ) :=
  {x | Irrational (x 2) ∧
    ¬ ((∃ a : ℚ, x 0 - v₁ (x 2) = a) ∧ ∃ b : ℚ, x 1 - v₂ (x 2) = b)}

/-- The irrational numbers as a space. -/
abbrev Irr : Type := {t : ℝ // Irrational t}

/-- Straightening the curves over the irrational levels. -/
noncomputable def straight (x : spiral) : ℝ × ℝ × Irr :=
  (x.val 0 - v₁ (x.val 2), x.val 1 - v₂ (x.val 2), ⟨x.val 2, x.property.1⟩)

theorem isInducing_straight : IsInducing straight := by
  have hv₁ : Continuous fun t : Irr ↦ v₁ t.val := continuous_iff_continuousAt.2 fun t ↦
    (continuousAt_v₁ t.property).comp continuous_subtypeVal.continuousAt
  have hv₂ : Continuous fun t : Irr ↦ v₂ t.val := continuous_iff_continuousAt.2 fun t ↦
    (continuousAt_v₂ t.property).comp continuous_subtypeVal.continuousAt
  have hc : ∀ i : Fin 3, Continuous fun x : spiral ↦ x.val i := fun i ↦
    (continuous_apply i).comp continuous_subtypeVal
  have h2 : Continuous fun x : spiral ↦ (⟨x.val 2, x.property.1⟩ : Irr) :=
    (hc 2).subtype_mk _
  have hs : Continuous straight :=
    ((hc 0).sub (hv₁.comp h2)).prodMk (((hc 1).sub (hv₂.comp h2)).prodMk h2)
  let back : ℝ × ℝ × Irr → (Fin 3 → ℝ) := fun p ↦
    ![p.1 + v₁ p.2.2.val, p.2.1 + v₂ p.2.2.val, p.2.2.val]
  have hb : Continuous back := by
    refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact continuous_fst.add (hv₁.comp continuous_snd.snd)
    · exact continuous_snd.fst.add (hv₂.comp continuous_snd.snd)
    · exact continuous_subtypeVal.comp continuous_snd.snd
  refine IsInducing.of_comp hs hb ?_
  have : back ∘ straight = Subtype.val := by
    funext x i
    fin_cases i <;> simp [back, straight]
  rw [this]
  exact IsInducing.subtypeVal

private theorem zeroDim_of_dense_compl {A : Set ℝ} (hA : Dense Aᶜ) : ZeroDimensionalSpace A :=
  PolishSpaces.zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
    (by simpa using hA)

private theorem dense_compl_irrational : Dense ({t : ℝ | Irrational t}ᶜ) := by
  have : ({t : ℝ | Irrational t}ᶜ) = range ((↑) : ℚ → ℝ) := by
    ext t
    simp [Irrational]
  rw [this]
  exact Rat.denseRange_cast

private theorem piece {S : Type} [TopologicalSpace S] {ι : S → spiral} (hι : IsInducing ι)
    {A B : Set ℝ} (hA : Dense Aᶜ) (hB : Dense Bᶜ)
    (h : ∀ s, (straight (ι s)).1 ∈ A ∧ (straight (ι s)).2.1 ∈ B) : ZeroDimensionalSpace S := by
  have : ZeroDimensionalSpace A := zeroDim_of_dense_compl hA
  have : ZeroDimensionalSpace B := zeroDim_of_dense_compl hB
  have : ZeroDimensionalSpace Irr := zeroDim_of_dense_compl dense_compl_irrational
  let f : S → A × B × Irr := fun s ↦
    (⟨_, (h s).1⟩, ⟨_, (h s).2⟩, (straight (ι s)).2.2)
  refine zeroDimensionalSpace_of_isInducing (f := f) ?_
  have hj : IsInducing (Prod.map (Subtype.val : A → ℝ)
      (Prod.map (Subtype.val : B → ℝ) (id : Irr → Irr))) :=
    IsInducing.subtypeVal.prodMap (IsInducing.subtypeVal.prodMap IsInducing.id)
  exact hj.of_comp_iff.1 (isInducing_straight.comp hι)

/-- The set `spiral` has covering dimension at most one. -/
theorem coveringDimLe_spiral : OpenProblems.CoveringDimLe 1 spiral := by
  rw [DimBasic.coveringDimLe_iff]
  let Z : Set spiral := {x | Irrational (straight x).1 ∧ Irrational (straight x).2.1}
  have hZ : ZeroDimensionalSpace Z :=
    piece (ι := Subtype.val) IsInducing.subtypeVal dense_compl_irrational dense_compl_irrational
      fun s ↦ s.property
  have hcs : Continuous straight := isInducing_straight.continuous
  have hZc : ZeroDimensionalSpace (Zᶜ : Set spiral) := by
    obtain ⟨e, he⟩ := exists_surjective_nat (ℚ ⊕ ℚ)
    let D : ℚ ⊕ ℚ → Set (Zᶜ : Set spiral) := Sum.elim
      (fun a ↦ {x | (straight x.val).1 = a}) (fun b ↦ {x | (straight x.val).2.1 = b})
    refine PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union (fun n ↦ D (e n))
      (fun n ↦ ?_) (eq_univ_of_forall fun x ↦ ?_) (fun n ↦ ?_)
    · rcases e n with a | b
      · exact isClosed_eq (hcs.comp continuous_subtypeVal).fst continuous_const
      · exact isClosed_eq (hcs.comp continuous_subtypeVal).snd.fst continuous_const
    · have hx : ¬ (Irrational (straight x.val).1 ∧ Irrational (straight x.val).2.1) := x.property
      simp only [not_and_or, Irrational, not_not, mem_range] at hx
      rcases hx with ⟨a, ha⟩ | ⟨b, hb⟩
      · obtain ⟨n, hn⟩ := he (Sum.inl a)
        exact mem_iUnion.2 ⟨n, by rw [hn]; exact ha.symm⟩
      · obtain ⟨n, hn⟩ := he (Sum.inr b)
        exact mem_iUnion.2 ⟨n, by rw [hn]; exact hb.symm⟩
    · have hsing : ∀ a : ℝ, Dense (({a} : Set ℝ)ᶜ) := fun a ↦ dense_compl_singleton a
      rcases e n with a | b
      · refine piece (ι := fun x : D (Sum.inl a) ↦ x.val.val)
          (IsInducing.subtypeVal.comp IsInducing.subtypeVal) (hsing a) dense_compl_irrational
          fun s ↦ ⟨s.property, ?_⟩
        rintro ⟨b, hb⟩
        exact s.val.val.property.2 ⟨⟨a, s.property⟩, ⟨b, hb.symm⟩⟩
      · refine piece (ι := fun x : D (Sum.inr b) ↦ x.val.val)
          (IsInducing.subtypeVal.comp IsInducing.subtypeVal) dense_compl_irrational (hsing b)
          fun s ↦ ⟨?_, s.property⟩
        rintro ⟨a, ha⟩
        exact s.val.val.property.2 ⟨⟨a, ha.symm⟩, ⟨b, s.property⟩⟩
  let _ : MetricSpace spiral := inferInstance
  exact (PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional Z Zᶜ (union_compl_self Z)).out

/-- The set `spiral` contains a closed segment, so it is not zero-dimensional. -/
theorem not_coveringDimLe_zero_spiral : ¬ OpenProblems.CoveringDimLe 0 spiral := by
  intro h
  have h2 := irrational_sqrt_two
  let f : (Fin 1 → unitInterval) → spiral := fun s ↦
    ⟨![√2 + v₁ √2, (s 0 : ℝ), √2], h2, fun hr ↦ by
      obtain ⟨⟨a, ha⟩, -⟩ := hr
      refine h2.ne_rat a ?_
      simpa using ha⟩
  have hc : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    fin_cases i
    · exact continuous_const
    · exact continuous_subtypeVal.comp (continuous_apply 0)
    · exact continuous_const
  have hi : Function.Injective f := fun s s' hs ↦ by
    have := congrFun (congrArg Subtype.val hs) 1
    funext i
    obtain rfl := Subsingleton.elim i 0
    exact Subtype.ext this
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval 0 (DimBasic.coveringDimLe_iff.1
    (DimBasic.coveringDimLe_of_isClosedEmbedding (hc.isClosedEmbedding hi) h))

/-- The rational translate of the curve through `q`. -/
noncomputable def curve (q : ℚ × ℚ) (t : ℝ) : Fin 3 → ℝ := ![q.1 + v₁ t, q.2 + v₂ t, t]

theorem continuousAt_curve (q : ℚ × ℚ) {t : ℝ} (ht : Irrational t) : ContinuousAt (curve q) t := by
  refine continuousAt_pi.2 fun i ↦ ?_
  fin_cases i
  · exact continuousAt_const.add (continuousAt_v₁ ht)
  · exact continuousAt_const.add (continuousAt_v₂ ht)
  · exact continuousAt_id

/-- The square in the closure of the curve at the rational level `p`. -/
noncomputable def square (q : ℚ × ℚ) (p : ℚ) (a b : ℝ) : Fin 3 → ℝ :=
  ![q.1 + (weight p * a + rest osc₁ p p), q.2 + (weight p * b + rest osc₂ p p), p]

/-- A closed set containing a curve over the irrational numbers near the rational `p` contains the
square at the level `p`. -/
theorem square_mem {K : Set (Fin 3 → ℝ)} (hK : IsClosed K) (q : ℚ × ℚ) (p : ℚ)
    (h : ∀ᶠ t in 𝓝 (p : ℝ), Irrational t → curve q t ∈ K) {a b : ℝ}
    (ha : a ∈ Icc (-1 : ℝ) 1) (hb : b ∈ Icc (-1 : ℝ) 1) : square q p a b ∈ K := by
  rw [← hK.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  have hne : ∀ r : ℚ, r ≠ p → (p : ℝ) ≠ r := fun r hr h ↦ hr (by exact_mod_cast h.symm)
  have c₁ := Metric.continuousAt_iff'.1 (continuousAt_rest abs_osc₁_le continuousAt_osc₁ p hne)
    (ε / 2) (half_pos hε)
  have c₂ := Metric.continuousAt_iff'.1 (continuousAt_rest abs_osc₂_le continuousAt_osc₂ p hne)
    (ε / 2) (half_pos hε)
  obtain ⟨δ, hδ, hall⟩ := Metric.eventually_nhds_iff.1 (h.and (c₁.and c₂))
  obtain ⟨t, hti, htp, hta, htb⟩ := exists_irrational_near p ha hb (half_pos hε)
    (lt_min hδ hε)
  obtain ⟨hm, h₁, h₂⟩ := hall (y := t) (by
    rw [Real.dist_eq]
    exact htp.trans_le (min_le_left _ _))
  refine ⟨curve q t, hm hti, ?_⟩
  rw [Real.dist_eq] at h₁ h₂
  have key : ∀ (x o r r' : ℝ), |o - x| < ε / 2 → |r' - r| < ε / 2 →
      |(weight p * x + r) - (weight p * o + r')| < ε := by
    intro x o r r' h1 h2
    have e : (weight p * x + r) - (weight p * o + r') = -(weight p * (o - x)) - (r' - r) := by ring
    rw [e]
    calc |-(weight p * (o - x)) - (r' - r)| ≤ |-(weight p * (o - x))| + |r' - r| := abs_sub _ _
      _ = weight p * |o - x| + |r' - r| := by rw [abs_neg, abs_mul, abs_of_pos (weight_pos p)]
      _ ≤ 1 * |o - x| + |r' - r| := by
          gcongr
          exact weight_le_one p
      _ < ε := by linarith
  refine (dist_pi_lt_iff hε).2 fun i ↦ ?_
  rw [Real.dist_eq]
  fin_cases i
  · have := key a (osc₁ (t - p)) _ _ hta h₁
    simpa [square, curve, v₁, wobble_eq abs_osc₁_le p t] using this
  · have := key b (osc₂ (t - p)) _ _ htb h₂
    simpa [square, curve, v₂, wobble_eq abs_osc₂_le p t] using this
  · have := htp.trans_le (min_le_right _ _)
    simpa [square, curve, abs_sub_comm] using this

/-- A closed set disjoint from `spiral` that meets all irrational levels between `0` and `1` has
covering dimension at least two. -/
theorem not_coveringDimLe_one_of_crossing {K : Set (Fin 3 → ℝ)} (hK : IsClosed K)
    (hd : Disjoint K spiral)
    (hl : ∀ t ∈ Ioo (0 : ℝ) 1, Irrational t → ∃ x ∈ K, x 2 = t) :
    ¬ OpenProblems.CoveringDimLe 1 K := by
  let S : ℚ × ℚ → Set ℝ := fun q ↦ {t | Irrational t ∧ curve q t ∈ K}
  let F : Option (ℚ × ℚ) → Set ℝ := fun o ↦ o.elim (Iic 0 ∪ Ici 1) fun q ↦ closure (S q)
  have hF : ∀ o, IsClosed (F o) := by
    rintro (_ | q)
    · exact isClosed_Iic.union isClosed_Ici
    · exact isClosed_closure
  have hcov : {t : ℝ | Irrational t} ⊆ ⋃ o, F o := by
    intro t ht
    by_cases h01 : t ∈ Ioo (0 : ℝ) 1
    · obtain ⟨x, hxK, rfl⟩ := hl t h01 ht
      have hx : x ∉ spiral := disjoint_left.1 hd hxK
      have hx' : (∃ a : ℚ, x 0 - v₁ (x 2) = a) ∧ ∃ b : ℚ, x 1 - v₂ (x 2) = b := by
        by_contra hcon
        exact hx ⟨ht, hcon⟩
      obtain ⟨⟨a, ha⟩, b, hb⟩ := hx'
      refine mem_iUnion.2 ⟨some (a, b), subset_closure ⟨ht, ?_⟩⟩
      have : curve (a, b) (x 2) = x := by
        funext i
        fin_cases i
        · simp [curve, ← ha]
        · simp [curve, ← hb]
        · simp [curve]
      rw [this]
      exact hxK
    · refine mem_iUnion.2 ⟨none, ?_⟩
      rw [mem_Ioo, not_and_or, not_lt, not_lt] at h01
      exact h01
  have hG : IsGδ {t : ℝ | Irrational t} := IsGδ.setOfPred_irrational
  have hdense := hG.dense_iUnion_interior_of_closed dense_irrational hF hcov
  obtain ⟨t, ht01, ht⟩ := hdense.inter_open_nonempty (Ioo (0 : ℝ) 1) isOpen_Ioo
    ⟨1 / 2, by norm_num, by norm_num⟩
  obtain ⟨o, ho⟩ := mem_iUnion.1 ht
  rcases o with _ | q
  · have := interior_subset ho
    rcases this with h | h
    · exact absurd ht01.1 (not_lt.2 h)
    · exact absurd ht01.2 (not_lt.2 h)
  obtain ⟨p, hp⟩ := Rat.denseRange_cast.exists_mem_open isOpen_interior ⟨t, ho⟩
  have hev : ∀ᶠ s in 𝓝 (p : ℝ), Irrational s → curve q s ∈ K := by
    filter_upwards [isOpen_interior.mem_nhds hp] with s hs hsi
    have hsc : s ∈ closure (S q) := interior_subset hs
    exact hK.mem_of_frequently_of_tendsto
      ((mem_closure_iff_frequently.1 hsc).mono fun r hr ↦ hr.2) (continuousAt_curve q hsi)
  have hI : ∀ s : unitInterval, 2 * (s : ℝ) - 1 ∈ Icc (-1 : ℝ) 1 := fun s ↦
    ⟨by linarith [s.property.1], by linarith [s.property.2]⟩
  let f : (Fin 2 → unitInterval) → K := fun s ↦
    ⟨square q p (2 * (s 0 : ℝ) - 1) (2 * (s 1 : ℝ) - 1), square_mem hK q p hev (hI _) (hI _)⟩
  have hw := weight_pos p
  refine DimBasic.not_coveringDimLe_one_of_square (f := f) ?_ ?_
  · refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    fin_cases i
    · change Continuous fun s : Fin 2 → unitInterval ↦
        (q.1 : ℝ) + (weight p * (2 * (s 0 : ℝ) - 1) + rest osc₁ p p)
      fun_prop
    · change Continuous fun s : Fin 2 → unitInterval ↦
        (q.2 : ℝ) + (weight p * (2 * (s 1 : ℝ) - 1) + rest osc₂ p p)
      fun_prop
    · exact continuous_const
  · intro s s' h
    have h0 := congrFun (congrArg Subtype.val h) 0
    have h1 := congrFun (congrArg Subtype.val h) 1
    funext i
    apply Subtype.ext
    fin_cases i
    · simp only [f, square, Matrix.cons_val_zero] at h0
      have h0' : weight p * (2 * (s 0 : ℝ) - 1) = weight p * (2 * (s' 0 : ℝ) - 1) := by linarith
      have := mul_left_cancel₀ hw.ne' h0'
      simpa using this
    · simp only [f, square, Matrix.cons_val_one, Matrix.cons_val_zero] at h1
      have h1' : weight p * (2 * (s 1 : ℝ) - 1) = weight p * (2 * (s' 1 : ℝ) - 1) := by linarith
      have := mul_left_cancel₀ hw.ne' h1'
      simpa using this

end TopologyByExample.OpenProblems.Resolved.WobblingLines
