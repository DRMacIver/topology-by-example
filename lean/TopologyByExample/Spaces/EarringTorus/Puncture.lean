/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Lift
public import TopologyByExample.Theorems.LeafBundle003
import all TopologyByExample.Theorems.LeafBundle003

/-!
# Projection after puncturing the rim

On the n-th compactified line, translate the real coordinate by t/(s-t)
until time s. At and beyond time s collapse everything to infinity.
The only possible discontinuity occurs at infinity at time s.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology unitInterval
open scoped OnePoint

namespace TopologyByExample.EarringTorus

/-- The Hawaiian earring in coordinates straightened by inversion. -/
abbrev Lines := OnePoint (ℕ × ℝ)

variable (n : ℕ) (s : I)

/-- Select the n-th compactified line and translate before the cutoff. -/
def branch (p : I × Lines) : OnePoint ℝ :=
  p.2.elim ∞ fun q ↦ if q.1 = n ∧ p.1 < s then
    ((q.2 + p.1.val / (s.val - p.1.val) : ℝ) : OnePoint ℝ) else ∞

/-- The inverse translation escapes to infinity at the cutoff. -/
def back (p : I × ℝ) : Lines :=
  if p.1 = s then ∞ else ↑(n, p.2 - p.1.val / (s.val - p.1.val))

theorem continuous_back (hs : 0 < s) : Continuous (back n s) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t,y⟩
  by_cases ht : t = s
  · subst t
    rw [ContinuousAt, show back n s (s,y) = ∞ by simp [back],
      OnePoint.hasBasis_nhds_infty.tendsto_right_iff]
    rintro C ⟨-, hC⟩
    let : CompactSpace C := isCompact_iff_compactSpace.mp hC
    let B := {p : (I × ℝ) × C | (p.1.2 - p.2.val.2) * (s.val - p.1.1.val) = p.1.1.val}
    have hb : IsClosed B := isClosed_eq (by fun_prop) (by fun_prop)
    have hu : (s,y) ∉ Prod.fst '' B := by
      rintro ⟨⟨⟨_,_⟩,z⟩, hz, he⟩
      cases he
      have heq : (y - z.val.2) * (s.val - s.val) = s.val := hz
      exact hs.ne (Subtype.ext (by simpa using heq))
    filter_upwards [(isClosedMap_fst_of_compactSpace _ hb).isOpen_compl.mem_nhds hu]
      with p hp
    unfold back
    split_ifs with he
    · exact Or.inr rfl
    refine Or.inl ⟨_, ?_, rfl⟩
    intro hx
    apply hp
    refine ⟨(p, ⟨_, hx⟩), ?_, rfl⟩
    change (p.2 - (p.2 - p.1.val / (s.val - p.1.val))) * (s.val - p.1.val) = p.1.val
    rw [sub_sub_cancel, div_mul_cancel₀ _ (sub_ne_zero.mpr (fun h ↦ he (Subtype.ext h.symm)))]
  have hne : s.val - t.val ≠ 0 := sub_ne_zero.mpr (fun h ↦ ht (Subtype.ext h.symm))
  refine (show ContinuousAt (fun p : I × ℝ ↦
      ((n, p.2 - p.1.val / (s.val - p.1.val)) : Lines)) (t,y) from by fun_prop).congr ?_
  filter_upwards [(isClosed_singleton (x := s)).isOpen_compl.preimage
    continuous_fst |>.mem_nhds (x := (t,y)) ht] with p hp
  exact (ite_eq_right hp).symm

theorem branch_finite (t : I) (y : ℝ) (ht : t < s) :
    ContinuousAt (branch n s) (t, ↑(n,y)) := by
  refine ((IsOpenEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe).continuousAt_iff
    (x := (t, (n,y)))).mp ?_
  have hne : s.val - t.val ≠ 0 := sub_ne_zero.mpr (ne_of_gt ht)
  refine (show ContinuousAt (fun p : I × ℕ × ℝ ↦
      ((p.2.2 + p.1.val / (s.val - p.1.val) : ℝ) : OnePoint ℝ)) (t,n,y) from by
    fun_prop).congr ?_
  filter_upwards [((isOpen_Iio.preimage continuous_fst).mem_nhds (x := (t,n,y)) ht),
    ((isOpen_discrete {n}).preimage continuous_snd.fst).mem_nhds (x := (t,n,y)) rfl] with p hp he
  exact (ite_eq_left ⟨he, hp⟩).symm

private theorem branch_aux (p : I × Lines) :
    (∃ t : I, ∃ y : ℝ, t < s ∧ p = (t, ↑(n,y))) ∨ branch n s p = ∞ := by
  obtain ⟨t, e⟩ := p
  induction e using OnePoint.rec with
  | infty => exact .inr rfl
  | coe q =>
    by_cases h : q.1 = n ∧ t < s
    · exact .inl ⟨t, q.2, h.2, congrArg (fun k ↦ (t, (↑(k,q.2) : Lines))) h.1⟩
    · exact .inr (ite_eq_right h)

theorem branch_continuousAt (hs : 0 < s) (p : I × Lines) (hp : p ≠ (s, ∞)) :
    ContinuousAt (branch n s) p := by
  rcases branch_aux n s p with ⟨t, y, ht, rfl⟩ | h
  · exact branch_finite n s t y ht
  rw [ContinuousAt, h, OnePoint.hasBasis_nhds_infty.tendsto_right_iff]
  rintro C ⟨-, hC⟩
  let F : I × ℝ → I × Lines := fun q ↦ (q.1, back n s q)
  have hF : IsClosed (F '' (Iic s ×ˢ C)) :=
    (((isClosed_Iic (a := s)).isCompact.prod hC).image
      (continuous_fst.prodMk (continuous_back n s hs))).isClosed
  have hu : p ∉ F '' (Iic s ×ˢ C) := by
    rintro ⟨⟨t,y⟩, ⟨ht,-⟩, rfl⟩
    change t ≤ s at ht
    rcases ht.eq_or_lt with rfl | ht
    · exact hp (by simp [F, back])
    · change branch n s (t, back n s (t,y)) = ∞ at h
      simp only [back, ht.ne, ↓reduceIte] at h
      exact OnePoint.coe_ne_infty _ ((ite_eq_left ⟨rfl, ht⟩).symm.trans h)
  filter_upwards [hF.isOpen_compl.mem_nhds hu] with q hq
  rcases branch_aux n s q with ⟨t, y, ht, rfl⟩ | he
  · refine Or.inl ⟨y + t.val / (s.val - t.val), ?_, (ite_eq_left ⟨rfl, ht⟩).symm⟩
    intro hx
    apply hq
    refine ⟨(t, _), ⟨ht.le, hx⟩, ?_⟩
    simp [F, back, ht.ne]
  · exact Or.inr he

open HomeoGroups

theorem earring_infty : earringHomeomorph ∞ = HawaiianEarring.origin :=
  OnePoint.equivOfIsEmbeddingOfRangeEq_apply_infty _ _ _ _

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)

/-- The translated circle projection, collapsing the collar and the original space. -/
def cut : Data a (OnePoint ℝ) where
  onBase _ := ∞
  onCollar _ _ := ∞
  onSheet t z := branch n s (t, earringHomeomorph.symm z)
  bottom _ := rfl
  periodic _ := rfl
  along t := by
    rw [← earring_infty, Homeomorph.symm_apply_apply]
    rfl
  last z := by
    rcases branch_aux n s (1, earringHomeomorph.symm z) with ⟨t, _, ht, he⟩ | he
    · exact ((ne_of_lt ht) ((congrArg Prod.fst he).symm.trans
        (le_antisymm (congrArg Prod.fst he ▸ ht.le) s.property.2))).elim
    · exact he

variable [CompactSpace K] [T2Space K]

/-- The translated projection is continuous away from the designated point on the rim. -/
theorem continuousOn_cut (hs : 0 < s) :
    ContinuousOn (cut n s a).lift {rim a s}ᶜ := by
  rw [(quotient_glue a).continuousOn_isOpen_iff isClosed_singleton.isOpen_compl]
  have heq : (cut n s a).lift ∘ glue a = (cut n s a).raw :=
    funext (cut n s a).lift_glue
  rw [heq]
  rintro (y | p | ⟨t,z⟩) hp <;> apply ContinuousAt.continuousWithinAt
  · exact (IsOpenEmbedding.inl.continuousAt_iff (x := y)).mp continuousAt_const
  · exact ((IsOpenEmbedding.inr.comp IsOpenEmbedding.inl).continuousAt_iff
      (x := p)).mp continuousAt_const
  · refine ((IsOpenEmbedding.inr.comp IsOpenEmbedding.inr).continuousAt_iff
      (x := (t,z))).mp ?_
    have hn : (t, earringHomeomorph.symm z) ≠ (s, ∞) := by
      intro he
      have hz := earringHomeomorph.symm.injective
        ((congrArg Prod.snd he).trans (earringHomeomorph.symm_apply_apply ∞).symm)
      apply hp
      change sheet a t z = rim a s
      rw [show t = s from congrArg Prod.fst he, hz, earring_infty, sheet_origin]
    have hc := (branch_continuousAt n s hs _ hn).comp (x := (t,z))
      (continuous_fst.prodMk (earringHomeomorph.symm.continuous.comp continuous_snd)).continuousAt
    exact hc

end TopologyByExample.EarringTorus
