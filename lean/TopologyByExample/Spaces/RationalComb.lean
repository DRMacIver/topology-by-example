/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# The rational comb

The rational comb is the subspace `(ℝ × ℚ) ∪ ({0} × ℝ)` of the plane: the horizontal lines at
rational heights together with the vertical axis.

* It is arc connected: the axis is a copy of the line, each horizontal line is attached to it,
  and two points at the same height lie on a common horizontal line (or coincide).
* The rational points `ℚ × ℚ` form a countable dispersion set. Off them, a point at rational
  height has irrational abscissa and a point at irrational height lies on the axis. A
  preconnected set of such points has constant abscissa, since every nondegenerate interval
  contains a nonzero rational; and then constant height, since a nondegenerate interval of
  heights would contain both a rational and an irrational height, putting the point at rational
  height on the axis, hence at a rational point.
* It is not Baire: it is the union of the axis and the countably many horizontal lines, which
  are closed and have empty interior.

The example is elementary and is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- The rational comb `(ℝ × ℚ) ∪ ({0} × ℝ)` in the plane. -/
abbrev RationalComb : Type := {p : ℝ × ℝ // (∃ q : ℚ, p.2 = q) ∨ p.1 = 0}

namespace RationalComb

/-- The point of the axis at height `y`. -/
def axisPt (y : ℝ) : RationalComb := ⟨(0, y), Or.inr rfl⟩

/-- The point `(x, q)` on the horizontal line at the rational height `q`. -/
def linePt (q : ℚ) (x : ℝ) : RationalComb := ⟨(x, q), Or.inl ⟨q, rfl⟩⟩

lemma continuous_val : Continuous (Subtype.val : RationalComb → ℝ × ℝ) := continuous_subtypeVal

lemma continuous_axisPt : Continuous axisPt :=
  (continuous_const.prodMk continuous_id).subtype_mk _

lemma continuous_linePt (q : ℚ) : Continuous (linePt q) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace RationalComb := by
  have : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  refine injectivelyPathConnectedSpace_of_section
      (fun p : RationalComb ↦ p.val.2) axisPt continuous_axisPt
    (fun _ ↦ rfl) fun p p' hpp' hne ↦ ?_
  obtain ⟨⟨x, y⟩, hp⟩ := p
  obtain ⟨⟨x', y'⟩, hp'⟩ := p'
  dsimp only at hpp' hp hp'
  subst hpp'
  have hxx : x ≠ x' := fun h ↦ hne (by subst h; rfl)
  rcases hp with ⟨q, rfl⟩ | rfl
  · obtain ⟨c, hc⟩ := InjectivelyPathConnectedSpace.exists_injective_path x x' hxx
    refine ⟨(c.map (continuous_linePt q)).cast rfl rfl, ?_, fun t ↦ rfl⟩
    intro s t hst
    exact hc (congrArg (fun z : RationalComb ↦ z.val.1) hst)
  · rcases hp' with ⟨q, rfl⟩ | rfl
    · obtain ⟨c, hc⟩ := InjectivelyPathConnectedSpace.exists_injective_path (0 : ℝ) x' hxx
      refine ⟨(c.map (continuous_linePt q)).cast rfl rfl, ?_, fun t ↦ rfl⟩
      intro s t hst
      exact hc (congrArg (fun z : RationalComb ↦ z.val.1) hst)
    · exact (hxx rfl).elim

/-- A preconnected set of reals with two distinct points contains a nonzero rational and an
irrational. -/
lemma exists_of_isPreconnected {S : Set ℝ} (hS : IsPreconnected S) {a b : ℝ} (ha : a ∈ S)
    (hb : b ∈ S) (hab : a ≠ b) :
    (∃ q : ℚ, q ≠ 0 ∧ (q : ℝ) ∈ S) ∧ ∃ z ∈ S, Irrational z := by
  wlog hlt : a < b generalizing a b
  · exact this hb ha hab.symm (lt_of_le_of_ne (not_lt.1 hlt) hab.symm)
  have hsub : Icc a b ⊆ S := hS.ordConnected.out ha hb
  obtain ⟨q₁, hq₁a, hq₁b⟩ := exists_rat_btwn hlt
  obtain ⟨q₂, hq₂a, hq₂b⟩ := exists_rat_btwn hq₁a
  obtain ⟨z, hz, hza, hzb⟩ := exists_irrational_btwn hlt
  refine ⟨?_, z, hsub ⟨hza.le, hzb.le⟩, hz⟩
  by_cases h1 : q₁ = 0
  · refine ⟨q₂, fun h2 ↦ ?_, hsub ⟨hq₂a.le, (hq₂b.trans hq₁b).le⟩⟩
    have : (q₂ : ℝ) < q₁ := hq₂b
    simp [h1, h2] at this
  · exact ⟨q₁, h1, hsub ⟨hq₁a.le, hq₁b.le⟩⟩

theorem hasCountableDispersionSet : HasCountableDispersionSet RationalComb := by
  let D : Set RationalComb := range fun r : ℚ × ℚ ↦ linePt r.2 r.1
  refine ⟨D, countable_range _, fun t htD ht ↦ ?_⟩
  -- Points off `D`: rational height forces an irrational abscissa, and irrational height forces
  -- the axis.
  have hoff : ∀ p ∈ t, ∀ a b : ℚ, p.val ≠ ((a : ℝ), (b : ℝ)) := by
    rintro p hp a b h
    exact htD hp ⟨(a, b), Subtype.ext h.symm⟩
  have hfst : ∀ p ∈ t, ∀ a : ℚ, a ≠ 0 → p.val.1 ≠ a := by
    rintro ⟨⟨x, y⟩, hxy⟩ hp a ha (rfl : x = a)
    rcases hxy with ⟨b, hb⟩ | h
    · exact hoff _ hp a b (Prod.ext rfl hb)
    · have h' : (a : ℝ) = 0 := h
      exact ha (by exact_mod_cast h')
  -- The abscissa is constant on `t`.
  have hconst1 : ∀ p ∈ t, ∀ p' ∈ t, p.val.1 = p'.val.1 := by
    intro p hp p' hp'
    by_contra hne
    have hpre : IsPreconnected ((fun z : RationalComb ↦ z.val.1) '' t) :=
      ht.image _ (continuous_fst.comp continuous_val).continuousOn
    obtain ⟨⟨q, hq0, z, hz, hzq⟩, -⟩ :=
      exists_of_isPreconnected hpre (mem_image_of_mem _ hp) (mem_image_of_mem _ hp') hne
    exact hfst z hz q hq0 hzq
  -- The height is constant on `t`.
  have hconst2 : ∀ p ∈ t, ∀ p' ∈ t, p.val.2 = p'.val.2 := by
    intro p hp p' hp'
    by_contra hne
    have hpre : IsPreconnected ((fun z : RationalComb ↦ z.val.2) '' t) :=
      ht.image _ (continuous_snd.comp continuous_val).continuousOn
    obtain ⟨⟨q, -, w, hw, hwq⟩, _, ⟨u, hu, rfl⟩, hirr⟩ :=
      exists_of_isPreconnected hpre (mem_image_of_mem _ hp) (mem_image_of_mem _ hp') hne
    -- `u` has irrational height, so lies on the axis; then `w` has abscissa `0`.
    have hu0 : u.val.1 = 0 := by
      rcases u.property with ⟨b, hb⟩ | h
      · exact (hirr ⟨b, hb.symm⟩).elim
      · exact h
    have hw0 : w.val.1 = ((0 : ℚ) : ℝ) := by rw [hconst1 w hw u hu, hu0]; simp
    exact hoff w hw 0 q (Prod.ext hw0 hwq)
  intro p hp p' hp'
  exact Subtype.ext (Prod.ext (hconst1 p hp p' hp') (hconst2 p hp p' hp'))

/-- The pieces of the comb: the axis (`none`) and the horizontal lines. -/
def piece : Option ℚ → Set RationalComb
  | none => {p | p.val.1 = 0}
  | some q => {p | p.val.2 = q}

lemma isClosed_piece (i : Option ℚ) : IsClosed (piece i) := by
  cases i with
  | none => exact isClosed_eq (continuous_fst.comp continuous_val) continuous_const
  | some q => exact isClosed_eq (continuous_snd.comp continuous_val) continuous_const

lemma iUnion_piece : ⋃ i, piece i = univ := by
  refine eq_univ_of_forall fun p ↦ mem_iUnion.2 ?_
  rcases p.property with ⟨q, hq⟩ | h
  · exact ⟨some q, hq⟩
  · exact ⟨none, h⟩

/-- A set is not a neighbourhood of a point of the comb if points of the comb outside it come
arbitrarily close to that point in the plane. -/
lemma notMem_nhds_of {F : Set RationalComb} {p : RationalComb}
    (h : ∀ ε > 0, ∃ z : RationalComb, dist z.val p.val < ε ∧ z ∉ F) : F ∉ 𝓝 p := by
  intro hF
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hF
  obtain ⟨z, hz, hzF⟩ := h ε hε
  exact hzF (hball hz)

lemma interior_piece (i : Option ℚ) : interior (piece i) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun p hp ↦
    notMem_nhds_of ?_ (mem_interior_iff_mem_nhds.1 hp)
  intro ε hε
  have hp' := interior_subset hp
  obtain ⟨⟨x, y⟩, hxy⟩ := p
  cases i with
  | none =>
    -- Move off the axis to a nearby rational height.
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show y < y + ε / 2 by linarith)
    refine ⟨linePt r (ε / 2), ?_, ?_⟩
    · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [linePt]
      refine max_lt ?_ ?_
      · change |ε / 2 - x| < ε
        have : x = 0 := hp'
        rw [this, sub_zero, abs_of_pos (by linarith)]
        linarith
      · rw [abs_of_pos (by linarith)]
        linarith
    · change ¬(ε / 2 = 0)
      linarith
  | some q =>
    -- Move to a nearby rational height different from `q`.
    have hyq : y = q := hp'
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show y < y + ε / 2 by linarith)
    refine ⟨linePt r x, ?_, ?_⟩
    · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [linePt, sub_self, abs_zero]
      refine max_lt hε ?_
      rw [abs_of_pos (by linarith)]
      linarith
    · change ¬((r : ℝ) = q)
      linarith

theorem not_baireSpace : ¬BaireSpace RationalComb := by
  intro _
  have : Nonempty RationalComb := ⟨axisPt 0⟩
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed isClosed_piece iUnion_piece
  simp [interior_piece] at hi

end RationalComb

end TopologyByExample
