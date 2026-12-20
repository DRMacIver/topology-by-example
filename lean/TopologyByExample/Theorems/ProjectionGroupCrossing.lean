/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupSizes
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# Abelian homeomorphism groups of sums

An orbit that crosses a clopen partition in a space with commuting
homeomorphisms consists of a single pair of points. Conversely, if each
point of every such orbit is fixed under all homeomorphisms preserving
the partition, checking commutativity reduces to the two pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.IndependentProjection

open HomeoGroups OpenProblems.Solutions.ClopenTranslationSwap

variable {Z X Y : Type*} [TopologicalSpace Z] [TopologicalSpace X] [TopologicalSpace Y]

/-- Points carried across a partition are fixed by the stabiliser of its sides. -/
@[expose] def FixedCrossings (A : Set Z) : Prop :=
  ∀ (z : Z) (g : Z ≃ₜ Z), ¬(g z ∈ A ↔ z ∈ A) →
    ∀ h : Z ≃ₜ Z, (∀ w, h w ∈ A ↔ w ∈ A) → h z = z

variable {A : Set Z}

private theorem FixedCrossings.compl (hf : FixedCrossings A) : FixedCrossings Aᶜ := by
  intro z g hg h hh
  apply hf z g (fun he ↦ hg (not_congr he)) h
  intro w
  exact not_iff_not.mp (hh w)

private theorem not_two_steps (ha : IsClopen A) (hf : FixedCrossings A)
    (h : Z ≃ₜ Z) {z : Z} (hz : z ∈ A) (hh : h z ∈ A) : h (h z) ∈ A := by
  by_contra hn
  let T := A ∩ h ⁻¹' (A ∩ h ⁻¹' Aᶜ)
  have ht : IsClopen T :=
    ha.inter ((ha.inter (ha.compl.preimage h.continuous)).preimage h.continuous)
  have hd (w) (hw : w ∈ T) : h w ∉ T := fun he ↦ hw.2.2 he.2.1
  let k := clopenSwap h T ht hd
  have hfix (w) (hw : w ∉ A) : k w = w := by
    apply clopenSwap_apply_of_not_mem
    · exact fun he ↦ hw he.1
    · exact fun he ↦ hw (h.apply_symm_apply w ▸ he.2.1)
  have hp (w) : k w ∈ A ↔ w ∈ A := by
    constructor
    · exact fun he ↦ by_contra fun hm ↦ hm (hfix w hm ▸ he)
    · exact fun hw ↦ by_contra fun hm ↦ hm ((k.injective (hfix (k w) hm)).symm ▸ hw)
  have e : k z = z := hf z (h.trans h) (fun he ↦ hn (he.mpr hz)) k hp
  have hzt : z ∈ T := ⟨hz, hh, hn⟩
  exact hd z hzt (e.symm.trans (clopenSwap_apply_of_mem h T ht hd hzt) ▸ hzt)

/-- Every square stabilises the two sides of the partition. -/
theorem FixedCrossings.square (hf : FixedCrossings A) (ha : IsClopen A)
    (h : Z ≃ₜ Z) (z : Z) : h (h z) ∈ A ↔ z ∈ A := by
  by_cases hm : h z ∈ A
  · refine ⟨fun he ↦ ?_, fun he ↦ not_two_steps ha hf h he hm⟩
    simpa using not_two_steps ha hf h.symm he (by simpa)
  have hn : h (h z) ∈ Aᶜ ↔ z ∈ Aᶜ := by
    refine ⟨fun he ↦ ?_, fun he ↦ not_two_steps ha.compl hf.compl h he hm⟩
    simpa using not_two_steps ha.compl hf.compl h.symm he (by simpa)
  exact not_iff_not.mp hn

/-- A homeomorphism can be modified to preserve the partition without changing
its value at any point where it already preserves the side. -/
theorem FixedCrossings.restrict (hf : FixedCrossings A) (ha : IsClopen A) (h : Z ≃ₜ Z) :
    ∃ k : Z ≃ₜ Z, (∀ w, k w ∈ A ↔ w ∈ A) ∧
      ∀ w, (h w ∈ A ↔ w ∈ A) → k w = h w := by
  classical
  let T := {w | h w ∈ A ↔ w ∈ A}
  have ht : IsClopen T := by
    have e : T = (h ⁻¹' A ∩ A) ∪ (h ⁻¹' Aᶜ ∩ Aᶜ) := by
      ext w
      simp only [T, mem_union, mem_inter_iff, mem_preimage, mem_compl_iff, mem_ofPred_eq]
      tauto
    rw [e]
    exact ((ha.preimage h.continuous).inter ha).union
      ((ha.compl.preimage h.continuous).inter ha.compl)
  have he (w) : h w ∈ T ↔ w ∈ T := by
    change (h (h w) ∈ A ↔ h w ∈ A) ↔ _
    rw [hf.square ha]
    exact iff_comm
  have he' (w) : h.symm w ∈ T ↔ w ∈ T := by simpa using (he (h.symm w)).symm
  have glue (f : Z ≃ₜ Z) : Continuous (T.piecewise f id) :=
    Continuous.piecewise (fun _ hx ↦ by rw [ht.frontier_eq] at hx; exact hx.elim)
      f.continuous continuous_id
  let k : Z ≃ₜ Z :=
    { toFun := T.piecewise h id
      invFun := T.piecewise h.symm id
      left_inv := fun w ↦ by
        by_cases hw : w ∈ T <;> simp [piecewise, hw, he]
      right_inv := fun w ↦ by
        by_cases hw : w ∈ T <;> simp [piecewise, hw, he']
      continuous_toFun := glue h
      continuous_invFun := glue h.symm }
  refine ⟨k, fun w ↦ ?_, fun w hw ↦ piecewise_eq_of_mem T h id hw⟩
  change T.piecewise h id w ∈ A ↔ w ∈ A
  by_cases hw : w ∈ T
  · rw [piecewise_eq_of_mem T h id hw]
    exact hw
  rw [piecewise_eq_of_notMem T h id hw]
  rfl

/-- An orbit crossing the partition has just two elements. -/
theorem FixedCrossings.pair (hf : FixedCrossings A) (ha : IsClopen A)
    {z : Z} {g : Z ≃ₜ Z} (hg : ¬(g z ∈ A ↔ z ∈ A)) (h : Z ≃ₜ Z) :
    h z = z ∨ h z = g z := by
  by_cases he : h z ∈ A ↔ z ∈ A
  · obtain ⟨k, hp, hk⟩ := hf.restrict ha h
    exact Or.inl ((hk z he).symm.trans (hf z g hg k hp))
  have h' : (g.symm.trans h) (g z) ∈ A ↔ g z ∈ A := by
    rw [Homeomorph.trans_apply, g.symm_apply_apply]
    tauto
  have hg' : ¬(g.symm (g z) ∈ A ↔ g z ∈ A) := by
    rw [g.symm_apply_apply, iff_comm]
    exact hg
  obtain ⟨k, hp, hk⟩ := hf.restrict ha (g.symm.trans h)
  have eq := (hk _ h').symm.trans (hf _ g.symm hg' k hp)
  exact Or.inr (by simpa using eq)

private theorem commute_pair {z w : Z} (hne : w ≠ z) (hp : ∀ h : Z ≃ₜ Z, h z = z ∨ h z = w)
    (f g : Z ≃ₜ Z) : f (g z) = g (f z) := by
  have aux (h k : Z ≃ₜ Z) (hk : k z = w) : h w = z ∨ h w = w := by
    rw [← hk]
    exact (hp (k.trans h)).imp_right fun he ↦ he.trans hk.symm
  rcases hp f with hf | hf <;> rcases hp g with hg | hg
  · rw [hf, hg, hf]
  · have hfw := (aux f g hg).resolve_left fun he ↦
      hne
        (f.injective (he.trans hf.symm))
    rw [hf, hg, hfw]
  · have hgw := (aux g f hf).resolve_left fun he ↦
      hne
        (g.injective (he.trans hg.symm))
    rw [hf, hg, hf, hgw]
  · have hfw := (aux f g hg).resolve_right fun he ↦
      hne
        (f.injective (he.trans hf.symm))
    have hgw := (aux g f hf).resolve_right fun he ↦
      hne
        (g.injective (he.trans hg.symm))
    rw [hf, hg, hfw, hgw]

/-- With this fixed-point condition it suffices to check commutation on the stabiliser. -/
theorem FixedCrossings.abelian (hf : FixedCrossings A) (ha : IsClopen A)
    (hc : ∀ f g : Z ≃ₜ Z, (∀ z, f z ∈ A ↔ z ∈ A) →
      (∀ z, g z ∈ A ↔ z ∈ A) → ∀ z, f (g z) = g (f z)) : AbelianHomeomorphismGroup Z := by
  refine ⟨fun g f ↦ ?_⟩
  ext z
  change f (g z) = g (f z)
  by_cases hz : ∀ h : Z ≃ₜ Z, h z ∈ A ↔ z ∈ A
  · obtain ⟨p, hp, ep⟩ := hf.restrict ha f
    obtain ⟨q, hq, eq⟩ := hf.restrict ha g
    have e := hc p q hp hq z
    rw [ep _ (hz f), eq _ (hz g),
      ep (g z) ((hz (g.trans f)).trans (hz g).symm),
      eq (f z) ((hz (f.trans g)).trans (hz f).symm)] at e
    exact e
  obtain ⟨h, he⟩ := not_forall.mp hz
  exact commute_pair (z := z) (w := h z) (fun e ↦ he (by rw [e])) (hf.pair ha he) f g

/-- Commutativity on the sum is equivalent to commutativity on both summands
and the fixed-point condition at the partition. -/
theorem abelianHomeomorphismGroup_sum_iff_fixedCrossings (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] :
    AbelianHomeomorphismGroup (X ⊕ Y) ↔
      AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y ∧
        FixedCrossings (range (Sum.inl : X → X ⊕ Y)) := by
  constructor
  · intro _
    refine ⟨(sum_abelian_reflects (Y := Y)).1, (sum_abelian_reflects (X := X)).2, ?_⟩
    rintro (x | y) h he k hk
    · obtain ⟨f, g, rfl⟩ := exists_sumCongr_of_preserves k hk
      have eq : sumMapLeft f (h (Sum.inl x)) = h (sumMapLeft f (Sum.inl x)) :=
        congrArg (fun p : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ p (Sum.inl x))
          (AbelianHomeomorphismGroup.out h (sumMapLeft f))
      have hr : h (Sum.inl x) ∈ range Sum.inr := by
        rw [← compl_range_inl]
        exact fun hn ↦ he (iff_of_true hn (mem_range_self x))
      obtain ⟨y, hy⟩ := hr
      rw [← hy, sumMapLeft_inr, hy] at eq
      exact (h.injective eq).symm
    · obtain ⟨f, g, rfl⟩ := exists_sumCongr_of_preserves k hk
      have eq : sumMapRight g (h (Sum.inr y)) = h (sumMapRight g (Sum.inr y)) :=
        congrArg (fun p : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ p (Sum.inr y))
          (AbelianHomeomorphismGroup.out h (sumMapRight g))
      have hl : h (Sum.inr y) ∈ range Sum.inl := by
        by_contra hn
        exact he (iff_of_false hn (by simp))
      obtain ⟨x, hx⟩ := hl
      rw [← hx, sumMapRight_inl, hx] at eq
      exact (h.injective eq).symm
  rintro ⟨_, _, hf⟩
  apply hf.abelian isClopen_range_inl
  intro f g hp hq
  obtain ⟨p, r, rfl⟩ := exists_sumCongr_of_preserves f hp
  obtain ⟨q, s, rfl⟩ := exists_sumCongr_of_preserves g hq
  rintro (x | y)
  · exact congrArg Sum.inl (congrArg (fun h : X ≃ₜ X ↦ h x) (AbelianHomeomorphismGroup.out q p))
  · exact congrArg Sum.inr (congrArg (fun h : Y ≃ₜ Y ↦ h y) (AbelianHomeomorphismGroup.out s r))

/-- An abelian sum of torsion groups is torsion even for infinite clopen algebras. -/
theorem torsionHomeomorphismGroup_sum_of_abelian [AbelianHomeomorphismGroup (X ⊕ Y)]
    [TorsionHomeomorphismGroup X] [TorsionHomeomorphismGroup Y] :
    TorsionHomeomorphismGroup (X ⊕ Y) := by
  have hf := ((abelianHomeomorphismGroup_sum_iff_fixedCrossings X Y).mp inferInstance).2.2
  apply (torsionHomeomorphismGroup_sum_iff_returns X Y).mpr
  refine ⟨inferInstance, inferInstance, fun h ↦ ⟨2, by decide, ?_⟩⟩
  rw [pow_two]
  exact SetLike.ext fun z ↦ hf.square isClopen_range_inl h z

private theorem rigid_crossings [RigidSpace X] [RigidSpace Y] :
    FixedCrossings (range (Sum.inl : X → X ⊕ Y)) := by
  intro z _ _ k hk
  obtain ⟨f, g, rfl⟩ := exists_sumCongr_of_preserves k hk
  rw [RigidSpace.out f, RigidSpace.out g]
  cases z <;> rfl

/-- Any two rigid spaces have a sum with commuting homeomorphisms. -/
theorem abelianHomeomorphismGroup_sum_of_rigid [RigidSpace X] [RigidSpace Y] :
    AbelianHomeomorphismGroup (X ⊕ Y) :=
  (abelianHomeomorphismGroup_sum_iff_fixedCrossings X Y).mpr
    ⟨rigid_abelianHomeomorphismGroup, rigid_abelianHomeomorphismGroup, rigid_crossings⟩

/-- On a sum of two rigid spaces the square of every homeomorphism is the identity. -/
theorem square_eq_one_of_rigid [RigidSpace X] [RigidSpace Y] (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    h ^ 2 = 1 := by
  rw [pow_two]
  obtain ⟨f, g, he⟩ := exists_sumCongr_of_preserves (h * h)
    (rigid_crossings.square isClopen_range_inl h)
  rw [he, RigidSpace.out f, RigidSpace.out g]
  ext z
  cases z <;> rfl

end TopologyByExample.IndependentProjection
