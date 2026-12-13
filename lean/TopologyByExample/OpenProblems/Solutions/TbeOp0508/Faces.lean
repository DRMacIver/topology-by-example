/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Filling faces of a finite cube

A point on the upper surface has at least one coordinate equal to one. On the
face supported on a finite set of coordinates, the least of those coordinates
gives the cone parameter. The cone on the boundary is thus the face itself.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {ι Y : Type} {s : Finset ι}

/-- The upper surface of the coordinate cube supported on `s`. -/
def face (s : Finset ι) : Set (ι → I) :=
  {x | (∀ i, i ∉ s → x i = 0) ∧ ∃ i ∈ s, x i = 1}

/-- The boundary of the upper surface inside its coordinate cube. -/
def rim (s : Finset ι) : Set (ι → I) :=
  {x | x ∈ face s ∧ ∃ i ∈ s, x i = 0}

private theorem isClosed_some_coord (s : Finset ι) (c : I) :
    IsClosed {x : ι → I | ∃ i ∈ s, x i = c} := by
  have he : {x : ι → I | ∃ i ∈ s, x i = c} = ⋃ i ∈ s, {x : ι → I | x i = c} := by
    ext x
    simp
  rw [he]
  exact isClosed_biUnion_finset fun i _ ↦ isClosed_eq (continuous_apply i) continuous_const

/-- The faces are closed. -/
theorem isClosed_face (s : Finset ι) : IsClosed (face s) := by
  rw [face, ofPred_and]
  refine IsClosed.inter ?_ (isClosed_some_coord s 1)
  change IsClosed {x : ι → I | ∀ i, i ∉ s → x i = 0}
  simp only [ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

/-- The boundaries are closed. -/
theorem isClosed_rim (s : Finset ι) : IsClosed (rim s) :=
  (isClosed_face s).inter (isClosed_some_coord s 0)

/-- An upper face of positive dimension has a nonempty boundary. -/
theorem rim_nonempty (hs : 2 ≤ s.card) : (rim s).Nonempty := by
  classical
  obtain ⟨i, hi, j, hj, hij⟩ := Finset.one_lt_card.mp hs
  refine ⟨fun k ↦ if i = k then 1 else 0, ⟨?_, i, hi, ite_eq_left rfl⟩, j, hj, ite_eq_right hij⟩
  exact fun k hk ↦ ite_eq_right (fun he : i = k ↦ hk (he ▸ hi))

private noncomputable def blend (t a : I) : I :=
  ⟨t.val + (1 - t.val) * a.val,
    add_nonneg t.property.1 (mul_nonneg (sub_nonneg.mpr t.property.2) a.property.1),
    by linarith [mul_le_mul_of_nonneg_left a.property.2 (sub_nonneg.mpr t.property.2)]⟩

private theorem blend_zero_left (a : I) : blend 0 a = a := by
  apply Subtype.ext
  change (0 : ℝ) + (1 - 0) * a.val = a.val
  ring

private theorem blend_one_right (t : I) : blend t 1 = 1 := by
  apply Subtype.ext
  change t.val + (1 - t.val) * 1 = 1
  ring

private theorem blend_zero_right (t : I) : blend t 0 = t := by
  apply Subtype.ext
  change t.val + (1 - t.val) * 0 = t.val
  ring

private theorem blend_ge (t a : I) : t ≤ blend t a :=
  le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr t.property.2) a.property.1)

private theorem blend_inj {t a b : I} (ht : t ≠ 1) (h : blend t a = blend t b) : a = b := by
  have h' : t.val + (1 - t.val) * a.val = t.val + (1 - t.val) * b.val :=
    congrArg Subtype.val h
  have hn : 1 - t.val ≠ 0 := sub_ne_zero.mpr (fun he ↦ ht (Subtype.ext he.symm))
  exact Subtype.ext (mul_left_cancel₀ hn (add_left_cancel h'))

private theorem blend_preimage {t a : I} (h : t ≤ a) :
    ∃ b : I, blend t b = a := by
  by_cases ht : t = 1
  · have he : a = 1 := le_antisymm a.property.2 (ht ▸ h)
    exact ⟨1, (blend_one_right t).trans he.symm⟩
  have hn : 0 < 1 - t.val := sub_pos.mpr
    (lt_of_le_of_ne t.property.2 (fun he ↦ ht (Subtype.ext he)))
  refine ⟨⟨(a.val - t.val) / (1 - t.val), div_nonneg (sub_nonneg.mpr h) hn.le,
    (div_le_one hn).mpr (by linarith [a.property.2])⟩, ?_⟩
  apply Subtype.ext
  change t.val + (1 - t.val) * ((a.val - t.val) / (1 - t.val)) = a.val
  rw [mul_div_cancel₀ _ hn.ne', add_sub_cancel]

section Cone

variable [DecidableEq ι]

private noncomputable def cone (s : Finset ι) (u : I × ↥(rim s)) : ↥(face s) :=
  ⟨fun i ↦ if i ∈ s then blend u.1 (u.2.val i) else 0, by
    obtain ⟨i, hi, hx⟩ := u.2.property.1.2
    refine ⟨fun j hj ↦ ite_eq_right hj, i, hi, ?_⟩
    simp only [ite_eq_left hi, hx, blend_one_right]⟩

private theorem continuous_cone (s : Finset ι) : Continuous (cone s) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i ∈ s
  · simp only [ite_eq_left hi, blend]
    have ht : Continuous fun u : I × ↥(rim s) ↦ u.1.val := continuous_fst.subtypeVal
    have ha : Continuous fun u : I × ↥(rim s) ↦ (u.2.val i).val :=
      ((continuous_apply i).comp continuous_snd.subtypeVal).subtypeVal
    exact (ht.add ((continuous_const.sub ht).mul ha)).subtype_mk _
  · simp only [ite_eq_right hi]
    exact continuous_const

private theorem cone_zero (x : ↥(rim s)) : (cone s (0, x)).val = x.val := by
  ext1 i
  by_cases hi : i ∈ s
  · exact (ite_eq_left hi).trans (blend_zero_left _)
  · exact (ite_eq_right hi).trans (x.property.1.1 i hi).symm

private theorem time_le {u v : I × ↥(rim s)} (h : cone s u = cone s v) : u.1 ≤ v.1 := by
  obtain ⟨i, hi, he⟩ := v.2.property.2
  have e := congrFun (congrArg Subtype.val h) i
  simp only [cone, ite_eq_left hi, he, blend_zero_right] at e
  exact (blend_ge _ _).trans_eq e

private theorem cone_fiber {t : I} {x y : ↥(rim s)} (h : cone s (t, x) = cone s (t, y))
    (ht : t ≠ 1) : x = y := by
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : i ∈ s
  · have e := congrFun (congrArg Subtype.val h) i
    simp only [cone, ite_eq_left hi] at e
    exact blend_inj ht e
  · exact (x.property.1.1 i hi).trans (y.property.1.1 i hi).symm

private theorem cone_surj (hs : 2 ≤ s.card) : Function.Surjective (cone s) := by
  intro x
  obtain ⟨i, hi, hx⟩ := x.property.2
  obtain ⟨j, hj, hmin⟩ := s.exists_min_image x.val ⟨i, hi⟩
  let t := x.val j
  by_cases ht : t = 1
  · obtain ⟨y, hy⟩ := rim_nonempty hs
    refine ⟨(t, ⟨y, hy⟩), Subtype.ext (funext fun k ↦ ?_)⟩
    by_cases hk : k ∈ s
    · simp only [cone, ite_eq_left hk]
      have he : x.val k = 1 := le_antisymm (x.val k).property.2 (ht ▸ hmin k hk)
      rw [he]
      exact le_antisymm (blend t (y k)).property.2 (ht ▸ blend_ge t (y k))
    · exact (ite_eq_right hk).trans (x.property.1 k hk).symm
  have existsY (k : ι) : ∃ b : I, (k ∈ s → blend t b = x.val k) ∧ (k ∉ s → b = 0) := by
    by_cases hk : k ∈ s
    · obtain ⟨b, hb⟩ := blend_preimage (hmin k hk)
      exact ⟨b, fun _ ↦ hb, fun hn ↦ (hn hk).elim⟩
    · exact ⟨0, fun h ↦ (hk h).elim, fun _ ↦ rfl⟩
  choose y hy hy' using existsY
  have hr : y ∈ rim s :=
    ⟨⟨hy', i, hi, blend_inj ht ((hy i hi).trans (hx.trans (blend_one_right t).symm))⟩,
     j, hj, blend_inj ht ((hy j hj).trans (blend_zero_right t).symm)⟩
  refine ⟨(t, ⟨y, hr⟩), Subtype.ext (funext fun k ↦ ?_)⟩
  by_cases hk : k ∈ s
  · exact (ite_eq_left hk).trans (hy k hk)
  · exact (ite_eq_right hk).trans (x.property.1 k hk).symm

end Cone

/-- A contraction of the boundary map fills the whole face with the same control
on its values. -/
theorem extend_face [TopologicalSpace Y] (hs : 2 ≤ s.card) {f : (ι → I) → Y}
    {P : Y → Prop} (H : I × ↥(rim s) → Y) (hc : Continuous H)
    (h0 : ∀ x, H (0, x) = f x.val) (h1 : ∀ x y, H (1, x) = H (1, y))
    (hp : ∀ t x, P (H (t, x))) :
    ∃ g : (ι → I) → Y, ContinuousOn g (face s) ∧ EqOn g f (rim s) ∧
      ∀ x ∈ face s, P (g x) := by
  classical
  let : CompactSpace ↥(rim s) := isCompact_iff_compactSpace.mp (isClosed_rim s).isCompact
  have hq : IsQuotientMap (cone s) :=
    (continuous_cone s).isClosedMap.isQuotientMap (continuous_cone s) (cone_surj hs)
  let k := H ∘ Function.surjInv hq.surjective
  have hcomp : k ∘ cone s = H := by
    funext u
    suffices ∀ v, cone s v = cone s u → H v = H u from
      this _ (Function.surjInv_eq hq.surjective (cone s u))
    rintro ⟨t, x⟩ he
    obtain ⟨r, y⟩ := u
    have htr : t = r := le_antisymm (time_le he) (time_le he.symm)
    subst r
    by_cases ht : t = 1
    · subst t
      exact h1 x y
    · rw [cone_fiber he ht]
  have hk : Continuous k := hq.continuous_iff.mpr (hcomp.symm ▸ hc)
  let g := Function.extend Subtype.val k f
  have hg (x : ↥(face s)) : g x.val = k x := Subtype.val_injective.extend_apply k f x
  have he : (face s).domRestrict g = k := funext hg
  refine ⟨g, continuousOn_iff_continuous_domRestrict.mpr (he.symm ▸ hk), ?_, ?_⟩
  · intro x hx
    let y : ↥(rim s) := ⟨x, hx⟩
    exact (congrArg g (cone_zero y)).symm.trans
      ((hg _).trans ((congrFun hcomp (0, y)).trans (h0 y)))
  · intro x hx
    rw [hg ⟨x, hx⟩]
    exact hp _ _

end TopologyByExample.OpenProblems.Solutions.TbeOp0508
