/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.JoinExtend
import TopologyByExample.OpenProblems.Resolved.Polyhedron

/-!
# The join of two polyhedra is a polyhedron

The topological join of the realizations of two finite simplicial complexes is homeomorphic to the
realization of the join of the complexes, by `[a, b, t] ↦ ((1 - t) a, t b)`. The join does not
depend on the order of the factors.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.JoinDim

open QagtPartQ1

variable {m n : ℕ} {K₁ : Set (Finset (Fin m))} {K₂ : Set (Finset (Fin n))}
  {L₁ L₂ : Type} [t₁ : TopologicalSpace L₁] [t₂ : TopologicalSpace L₂]

theorem compactSpace_of_polyhedron (e₁ : L₁ ≃ₜ GeomRealization K₁) : CompactSpace L₁ := by
  have hsub : GeomRealization K₁ ⊆ Icc 0 1 := by
    rintro x ⟨h0, h1, -⟩
    refine ⟨h0, fun i ↦ ?_⟩
    rw [Pi.one_apply, ← h1]
    exact Finset.single_le_sum (fun j _ ↦ h0 j) (Finset.mem_univ i)
  have hcl : IsClosed (GeomRealization K₁) := by
    have h : GeomRealization K₁ = ({x | ∀ i, 0 ≤ x i} ∩ {x | ∑ i, x i = 1}) ∩
        ⋃ s ∈ K₁, {x : Fin m → ℝ | ∀ i, i ∉ s → x i = 0} := by
      ext x
      simp only [mem_inter_iff, mem_iUnion, mem_ofPred_eq, exists_prop]
      constructor
      · rintro ⟨h0, h1, s, hs, h⟩
        exact ⟨⟨h0, h1⟩, s, hs, fun i hi ↦ by_contra fun h' ↦ hi (h i h')⟩
      · rintro ⟨⟨h0, h1⟩, s, hs, h⟩
        exact ⟨h0, h1, s, hs, fun i hi ↦ by_contra fun h' ↦ hi (h i h')⟩
    rw [h]
    refine IsClosed.inter (IsClosed.inter ?_ ?_) ((toFinite K₁).isClosed_biUnion fun s _ ↦ ?_)
    · simp only [ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)
    · exact isClosed_eq (by fun_prop) continuous_const
    · simp only [ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_apply i) continuous_const
  have := isCompact_iff_compactSpace.1 (isCompact_Icc.of_isClosed_subset hcl hsub)
  exact e₁.symm.compactSpace

theorem nonempty_homeomorph_join (h₁ : IsSimplicialComplex m K₁) (h₂ : IsSimplicialComplex n K₂)
    [CompactSpace L₁] [CompactSpace L₂] (e₁ : L₁ ≃ₜ GeomRealization K₁)
    (e₂ : L₂ ≃ₜ GeomRealization K₂) :
    Nonempty (@Homeomorph (TopJoin L₁ L₂) (GeomRealization (joinC K₁ K₂))
      (topJoinTop t₁ t₂) _) := by
  classical
  let _ := topJoinTop t₁ t₂
  let f : L₁ × L₂ × unitInterval → GeomRealization (joinC K₁ K₂) := fun z ↦
    ⟨Fin.append (fun i ↦ (1 - (z.2.2 : ℝ)) * (e₁ z.1).val i)
      (fun j ↦ (z.2.2 : ℝ) * (e₂ z.2.1).val j), by
      obtain ⟨a0, a1, s, hs, has⟩ := (e₁ z.1).property
      obtain ⟨b0, b1, r, hr, hbr⟩ := (e₂ z.2.1).property
      refine (append_mem _ _).2 ⟨fun i ↦ mul_nonneg (sub_nonneg.2 z.2.2.property.2) (a0 i),
        fun j ↦ mul_nonneg z.2.2.property.1 (b0 j), ?_,
        ⟨s, hs, fun i hi ↦ has i (right_ne_zero_of_mul hi)⟩,
        r, hr, fun j hj ↦ hbr j (right_ne_zero_of_mul hj)⟩
      rw [← Finset.mul_sum, ← Finset.mul_sum, a1, b1]
      ring⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_append.comp
      ((continuous_pi fun i ↦ ?_).prodMk (continuous_pi fun j ↦ ?_))) _
    · have : Continuous fun z : L₁ × L₂ × unitInterval ↦ (e₁ z.1).val i :=
        (continuous_apply i).comp (continuous_subtypeVal.comp (e₁.continuous.comp continuous_fst))
      exact (continuous_const.sub (continuous_subtypeVal.comp
        (continuous_snd.comp continuous_snd))).mul this
    · have : Continuous fun z : L₁ × L₂ × unitInterval ↦ (e₂ z.2.1).val j :=
        (continuous_apply j).comp (continuous_subtypeVal.comp
          (e₂.continuous.comp (continuous_fst.comp continuous_snd)))
      exact (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd)).mul this
  have hl : ∀ z i, left (f z).val i = (1 - (z.2.2 : ℝ)) * (e₁ z.1).val i := fun z i ↦ by
    simp only [left, f, Fin.append_left]
  have hr : ∀ z j, right (f z).val j = (z.2.2 : ℝ) * (e₂ z.2.1).val j := fun z j ↦ by
    simp only [right, f, Fin.append_right]
  have hsum : ∀ z, ∑ j, right (f z).val j = (z.2.2 : ℝ) := by
    intro z
    simp only [hr]
    rw [← Finset.mul_sum, (e₂ z.2.1).property.2.1, mul_one]
  have hrel : ∀ z z', topJoinRel L₁ L₂ z z' → f z = f z' := by
    rintro ⟨a, b, t⟩ ⟨a', b', t'⟩ (⟨h, h', h3⟩ | ⟨h, h', h3⟩)
    · simp only at h h' h3
      subst h h' h3
      refine Subtype.ext ?_
      simp [f]
    · simp only at h h' h3
      subst h h' h3
      refine Subtype.ext ?_
      simp [f]
  let F : TopJoin L₁ L₂ → GeomRealization (joinC K₁ K₂) := Quot.lift f hrel
  have hF : Continuous F := continuous_coinduced_dom.2 hf
  have hinj : Function.Injective F := by
    rintro ⟨z⟩ ⟨z'⟩ h
    change f z = f z' at h
    have ht : z.2.2 = z'.2.2 := Subtype.ext (by rw [← hsum z, ← hsum z', h])
    have h1 : z.2.2 ≠ 1 → z.1 = z'.1 := by
      intro hne
      refine e₁.injective (Subtype.ext (funext fun i ↦ ?_))
      have := hl z i
      rw [h, hl z' i, ← ht] at this
      exact (mul_left_cancel₀ (sub_ne_zero.2 fun h' ↦ hne (Subtype.ext h'.symm)) this).symm
    have h2 : z.2.2 ≠ 0 → z.2.1 = z'.2.1 := by
      intro hne
      refine e₂.injective (Subtype.ext (funext fun j ↦ ?_))
      have := hr z j
      rw [h, hr z' j, ← ht] at this
      exact (mul_left_cancel₀ (fun h' ↦ hne (Subtype.ext h')) this).symm
    by_cases h0 : z.2.2 = 0
    · exact Quot.sound (.inl ⟨h0, ht ▸ h0, h1 (by rw [h0]; exact zero_ne_one)⟩)
    by_cases h1' : z.2.2 = 1
    · exact Quot.sound (.inr ⟨h1', ht ▸ h1', h2 h0⟩)
    · exact congrArg _ (Prod.ext (h1 h1') (Prod.ext (h2 h0) ht))
  have hsurj : Function.Surjective F := by
    intro z
    obtain ⟨h0, h0', hs, ⟨a, ha, has⟩, b, hb, hbs⟩ := (mem_iff z.val).1 z.property
    have hnr : 0 ≤ ∑ j, right z.val j := Finset.sum_nonneg fun j _ ↦ h0' j
    have hnl : 0 ≤ ∑ i, left z.val i := Finset.sum_nonneg fun i _ ↦ h0 i
    -- the coordinates, which are arbitrary when the corresponding part vanishes
    obtain ⟨x, hx⟩ : ∃ x : L₁, ∀ i, left z.val i = (∑ i, left z.val i) * (e₁ x).val i := by
      rcases hnl.eq_or_lt with h | h
      · refine ⟨e₁.symm (Polyhedron.vert h₁ ⟨0, h₁.1⟩), fun i ↦ ?_⟩
        rw [← h, zero_mul]
        exact (Finset.sum_eq_zero_iff_of_nonneg fun i _ ↦ h0 i).1 h.symm i (Finset.mem_univ _)
      · refine ⟨e₁.symm ⟨fun i ↦ left z.val i / ∑ i, left z.val i,
          fun i ↦ div_nonneg (h0 i) h.le, ?_, a, ha,
          fun i hi ↦ has i fun h' ↦ hi (by simp only [h', zero_div])⟩, fun i ↦ ?_⟩
        · rw [← Finset.sum_div, div_self h.ne']
        · rw [e₁.apply_symm_apply, mul_div_cancel₀ _ h.ne']
    obtain ⟨y, hy⟩ : ∃ y : L₂, ∀ j, right z.val j = (∑ j, right z.val j) * (e₂ y).val j := by
      rcases hnr.eq_or_lt with h | h
      · refine ⟨e₂.symm (Polyhedron.vert h₂ ⟨0, h₂.1⟩), fun j ↦ ?_⟩
        rw [← h, zero_mul]
        exact (Finset.sum_eq_zero_iff_of_nonneg fun j _ ↦ h0' j).1 h.symm j (Finset.mem_univ _)
      · refine ⟨e₂.symm ⟨fun j ↦ right z.val j / ∑ j, right z.val j,
          fun j ↦ div_nonneg (h0' j) h.le, ?_, b, hb,
          fun j hj ↦ hbs j fun h' ↦ hj (by simp only [h', zero_div])⟩, fun j ↦ ?_⟩
        · rw [← Finset.sum_div, div_self h.ne']
        · rw [e₂.apply_symm_apply, mul_div_cancel₀ _ h.ne']
    let w : L₁ × L₂ × unitInterval := (x, y, ⟨∑ j, right z.val j, hnr, by linarith⟩)
    refine ⟨Quot.mk _ w, Subtype.ext ?_⟩
    change (f w).val = z.val
    rw [← append_left_right (f w).val, ← append_left_right z.val]
    congr 1
    · funext i
      rw [hl, hx i, eq_sub_of_add_eq hs]
    · funext j
      rw [hr]
      exact (hy j).symm
  have hc : CompactSpace (TopJoin L₁ L₂) :=
    Quot.compactSpace
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective F ⟨hinj, hsurj⟩) hF⟩

/-- The join does not depend on the order of the factors. -/
theorem nonempty_homeomorph_swap : Nonempty
    (@Homeomorph (TopJoin L₁ L₂) (TopJoin L₂ L₁) (topJoinTop t₁ t₂) (topJoinTop t₂ t₁)) := by
  have key : ∀ (A B : Type) [tA : TopologicalSpace A] [tB : TopologicalSpace B],
      ∃ F : TopJoin A B → TopJoin B A,
        @Continuous _ _ (topJoinTop tA tB) (topJoinTop tB tA) F ∧
        ∀ z : A × B × unitInterval, F (Quot.mk _ z) =
          Quot.mk _ (z.2.1, z.1, unitInterval.symm z.2.2) := by
    intro A B tA tB
    let _ := topJoinTop tA tB
    let _ := topJoinTop tB tA
    refine ⟨Quot.lift (fun z ↦ Quot.mk _ (z.2.1, z.1, unitInterval.symm z.2.2)) ?_, ?_,
      fun z ↦ rfl⟩
    · rintro z z' (⟨h, h', h3⟩ | ⟨h, h', h3⟩)
      · exact Quot.sound (.inr ⟨by simp [h], by simp [h'], h3⟩)
      · exact Quot.sound (.inl ⟨by simp [h], by simp [h'], h3⟩)
    · refine continuous_coinduced_dom.2 ?_
      have : Continuous fun z : A × B × unitInterval ↦
          ((z.2.1, z.1, unitInterval.symm z.2.2) : B × A × unitInterval) :=
        (continuous_fst.comp continuous_snd).prodMk (continuous_fst.prodMk
          (unitInterval.continuous_symm.comp (continuous_snd.comp continuous_snd)))
      exact continuous_coinduced_rng.comp this
  obtain ⟨F, hF, hF'⟩ := key L₁ L₂
  obtain ⟨G, hG, hG'⟩ := key L₂ L₁
  let _ := topJoinTop t₁ t₂
  let _ := topJoinTop t₂ t₁
  refine ⟨Homeomorph.mk ⟨F, G, ?_, ?_⟩ hF hG⟩
  · rintro ⟨z⟩
    rw [hF', hG', unitInterval.symm_symm]
  · rintro ⟨z⟩
    rw [hG', hF', unitInterval.symm_symm]

end TopologyByExample.OpenProblems.Resolved.JoinDim
