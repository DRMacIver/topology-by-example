/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeSpace
public import TopologyByExample.OpenProblems.Resolved.LargeGuessed
public import TopologyByExample.OpenProblems.Resolved.LargeSplit

/-!
# The space of a ladder family has no butterfly points

If the closures of two open sets U and V in the space of a ladder family have a common point z,
then they have infinitely many common points. Take an index α which has no ladder and is closed
under a function which chooses, for every basic neighbourhood of z described before α, smaller
basic sets inside U and inside V. Then the parts of U and V described before α are near with
respect to the members before α. The member with index α is zero, so for every number t the
slices of these parts on which the coordinate with index α is equal to t are near with respect to
the whole family, and this gives a common point of the closures at which this coordinate is t.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {Ω Λ : Type} [LinearOrder Ω] {η : Ω → ℕ → Ω} {g : Ω → (Ω → I) → ℝ}

omit [LinearOrder Ω] in
/-- In a neighbourhood of a point of the closure of an open set W there are basic subsets of W. -/
theorem exists_poly_inside [CompactSpace (Spc g)] {W : Set (Spc g)} (hW : IsOpen W) {z : Spc g}
    (hz : z ∈ closure W) (q : MvPolynomial (Ω × Bool) ℝ) :
    ∃ p, 0 < poly g q z → (∃ w, 0 < poly g p w) ∧ ∀ w, 0 < poly g p w → w ∈ W ∧ 0 < poly g q w := by
  by_cases h : 0 < poly g q z
  · have hO : IsOpen {w | 0 < poly g q w} := isOpen_lt continuous_const (poly g q).continuous
    obtain ⟨w, hw, hwW⟩ := mem_closure_iff.mp hz _ hO h
    obtain ⟨p, h1, h2⟩ := exists_poly_pos (hW.inter hO) (z := w) ⟨hwW, hw⟩
    exact ⟨p, fun _ => ⟨⟨w, h1⟩, h2⟩⟩
  · exact ⟨0, fun h' => (h h').elim⟩

/-- The points of the cube in basic sets inside W which are described before α. -/
def inside (g : Ω → (Ω → I) → ℝ) (α : Ω) (W : Set (Spc g)) : Set (Ω → I) :=
  {x | ∃ p, Within (Iio α) p.vars ∧ (∀ w, 0 < poly g p w → w ∈ W) ∧ x ∈ Pos g p}

theorem setDep_inside (hg : LadderFam η g) (α : Ω) (W : Set (Spc g)) :
    SetDep (Iio α) (inside g α W) := fun x y hxy ⟨p, h1, h2, h3⟩ =>
  ⟨p, h1, h2, setDep_pos (hg.dep_Iio α) h1 x y hxy h3⟩

theorem pt_mem_of_inside {α : Ω} {W : Set (Spc g)} {x : Ω → I} (hx : x ∈ inside g α W) :
    pt g x ∈ W := by
  obtain ⟨p, -, h2, h3⟩ := hx
  exact h2 _ (by rw [poly_pt]; exact h3)

omit [LinearOrder Ω] in
/-- A polynomial which describes a neighbourhood of a point by finitely many members. -/
theorem exists_poly_close (z : Spc g) (H : Finset (Ω × Bool)) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : MvPolynomial (Ω × Bool) ℝ, (∀ i ∈ q.vars, i ∈ H) ∧ 0 < poly g q z ∧
      ∀ w, 0 < poly g q w → ∀ i ∈ H, |w.val i - z.val i| < ε := by
  classical
  let q : MvPolynomial (Ω × Bool) ℝ := MvPolynomial.C (ε ^ 2) -
    ∑ i ∈ H, (MvPolynomial.X i - MvPolynomial.C (z.val i)) ^ 2
  have hq (w : Spc g) : poly g q w = ε ^ 2 - ∑ i ∈ H, (w.val i - z.val i) ^ 2 := by
    unfold poly
    simp only [q, map_sub, map_sum, map_pow, MvPolynomial.aeval_X, MvPolynomial.aeval_C,
      ContinuousMap.sub_apply, ContinuousMap.sum_apply, ContinuousMap.pow_apply]
    rfl
  refine ⟨q, ?_, ?_, fun w hw i hi => ?_⟩
  · have h1 : q ∈ MvPolynomial.supported ℝ (H : Set (Ω × Bool)) := by
      refine sub_mem (Subalgebra.algebraMap_mem _ _) (sum_mem fun i hi => pow_mem (sub_mem
        (MvPolynomial.X_mem_supported.mpr hi) (Subalgebra.algebraMap_mem _ _)) 2)
    exact fun i hi => MvPolynomial.mem_supported.mp h1 hi
  · rw [hq]
    simp only [sub_self]
    simpa using pow_pos hε 2
  · rw [hq] at hw
    have h1 := Finset.single_le_sum (f := fun i => (w.val i - z.val i) ^ 2)
      (fun i _ => sq_nonneg _) hi
    exact abs_lt_of_sq_lt_sq (by linarith) hε.le

theorem LongOrder.noButterfly [WellFoundedLT Ω] (hΩ : LongOrder Ω Λ) (hg : LadderFam η g)
    [CompactSpace (Spc g)] : NoButterfly (Spc g) := by
  classical
  intro U V hU hV _ hfin
  by_contra hne
  obtain ⟨z, hzU, hzV⟩ := ne_empty_iff_nonempty.mp hne
  have : Nonempty Ω := hΩ.nontrivial.to_nonempty
  choose pU hpU using exists_poly_inside hU hzU
  choose pV hpV using exists_poly_inside hV hzV
  have hsmall (s : Finset (Ω × Bool)) : #s ≤ #Λ := (mk_le_aleph0 (α := s)).trans hΩ.aleph0_le
  choose b _ hb using fun q => hΩ.exists_bound (hsmall ((pU q).vars ∪ (pV q).vars))
    (fun i => i.val.1) (Classical.arbitrary Ω)
  choose h _ hh using fun ξ => hΩ.exists_bound (hΩ.mk_poly_le ξ)
    (fun r => b (MvPolynomial.rename Subtype.val r)) (Classical.arbitrary Ω)
  obtain ⟨α, haα, hα, hno⟩ := hΩ.exists_no_ladder h (Classical.arbitrary Ω)
  have hclosed (q : MvPolynomial (Ω × Bool) ℝ) (hq : Within (Iio α) q.vars) :
      Within (Iio α) ((pU q).vars ∪ (pV q).vars) := by
    obtain ⟨ξ, hξ, hqξ⟩ : ∃ ξ < α, ∀ i ∈ q.vars, i.1 ≤ ξ := by
      have hne : (insert (Classical.arbitrary Ω) (q.vars.image Prod.fst)).Nonempty :=
        Finset.insert_nonempty _ _
      refine ⟨Finset.max' _ hne, ?_, fun i hi => Finset.le_max' _ i.1
        (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hi))⟩
      rw [Finset.max'_lt_iff _ hne]
      intro ζ hζ
      rcases Finset.mem_insert.mp hζ with rfl | hζ
      · exact haα
      · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hζ
        exact hq i hi
    have h1 : q ∈ MvPolynomial.supported ℝ {i : Ω × Bool | i.1 ≤ ξ} :=
      MvPolynomial.mem_supported.mpr fun i hi => hqξ i hi
    rw [MvPolynomial.supported_eq_range_rename] at h1
    obtain ⟨r, rfl⟩ := h1
    exact fun i hi => (hb _ ⟨i, hi⟩).trans ((hh ξ r).trans (hα ξ hξ))
  have hzero (x : Ω → I) : g α x = 0 := by
    rcases hg α with h1 | ⟨f, ν, M, β, h1⟩
    · exact h1 x
    · exact (hno _ h1.ladder).elim
  have hnear : Near g (Iio α) (inside g α U) (inside g α V) := by
    intro H hH ε hε
    obtain ⟨q, h1, h2, h3⟩ := exists_poly_close z H (half_pos hε)
    have h4 := hclosed q fun i hi => hH i (h1 i hi)
    have hpoint {W : Set (Spc g)} {p : MvPolynomial (Ω × Bool) ℝ} (hp : Within (Iio α) p.vars)
        (h : (∃ w, 0 < poly g p w) ∧ ∀ w, 0 < poly g p w → w ∈ W ∧ 0 < poly g q w) :
        ∃ x ∈ inside g α W, ∀ i ∈ H, |Fam g i x - z.val i| < ε / 2 := by
      obtain ⟨x, hx⟩ := denseRange_pt.exists_mem_open
        (isOpen_lt continuous_const (poly g p).continuous) h.1
      refine ⟨x, ⟨p, hp, fun w hw => (h.2 w hw).1, ?_⟩, h3 _ (h.2 _ hx).2⟩
      rw [mem_ofPred_eq, poly_pt] at hx
      exact hx
    obtain ⟨x, hx, hx'⟩ := hpoint (fun i hi => h4 i (Finset.mem_union_left _ hi)) (hpU q h2)
    obtain ⟨y, hy, hy'⟩ := hpoint (fun i hi => h4 i (Finset.mem_union_right _ hi)) (hpV q h2)
    refine ⟨x, hx, y, hy, fun i hi => ?_⟩
    have h5 := abs_lt.mp (hx' i hi)
    have h6 := abs_lt.mp (hy' i hi)
    exact abs_lt.mpr ⟨by linarith [h5.1, h6.2], by linarith [h5.2, h6.1]⟩
  have hslice (t : I) : ∃ w ∈ closure U ∩ closure V, w.val (α, true) = (t : ℝ) := by
    obtain ⟨w, h1, h2⟩ := (hg.near_slice (setDep_inside hg α U) (setDep_inside hg α V)
      (fun x _ => hzero x) (fun x _ => hzero x) hnear t).closure_inter
    refine ⟨w, ⟨closure_mono ?_ h1, closure_mono ?_ h2⟩, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact pt_mem_of_inside hx.1
    · rintro _ ⟨x, hx, rfl⟩
      exact pt_mem_of_inside hx.1
    · have h3 : IsClosed {w : Spc g | coord g (α, true) w = (t : ℝ)} :=
        isClosed_eq (coord g (α, true)).continuous continuous_const
      refine closure_minimal ?_ h3 h1
      rintro _ ⟨x, hx, rfl⟩
      exact congrArg Subtype.val hx.2
  choose w hw hwt using hslice
  have : Infinite I := (Icc_infinite (zero_lt_one' ℝ)).to_subtype
  refine infinite_of_injective_forall_mem (f := w) (fun s t hst => ?_) hw hfin
  exact Subtype.ext (by rw [← hwt s, ← hwt t, hst])

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
