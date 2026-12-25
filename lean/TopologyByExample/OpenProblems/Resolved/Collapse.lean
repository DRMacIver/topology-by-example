/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThinCuts
public import TopologyByExample.OpenProblems.Resolved.Stack
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.ThresholdBlock
import Mathlib.Tactic

/-!
# Collapsing a closed set to a point

We compare the dimensions of a compact Hausdorff space with those of the quotient space in which a
closed subset is identified to a point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Collapse

open ClosedUnions Brouwer

variable {X : Type}

/-- The identification of the points of a set. -/
def collapse (A : Set X) : Setoid X where
  r x y := x = y ∨ x ∈ A ∧ y ∈ A
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | h)
      · exact .inl rfl
      · exact .inr h.symm
    · rintro x y z (rfl | h) (rfl | h')
      · exact .inl rfl
      · exact .inr h'
      · exact .inr h
      · exact .inr ⟨h.1, h'.2⟩

/-- The quotient space. -/
def Quo (A : Set X) : Type := Quotient (collapse A)

variable {A : Set X}

/-- The quotient map. -/
def mk (A : Set X) (x : X) : Quo A := Quotient.mk (collapse A) x

theorem mk_eq {x y : X} : mk A x = mk A y ↔ x = y ∨ x ∈ A ∧ y ∈ A := Quotient.eq

theorem surjective_mk : Function.Surjective (mk A) := Quotient.mk_surjective

theorem eq_of_mk {x y : X} (hx : x ∉ A) (h : mk A x = mk A y) : x = y :=
  (mk_eq.1 h).resolve_right fun h ↦ hx h.1

variable [TopologicalSpace X]

instance : TopologicalSpace (Quo A) := inferInstanceAs (TopologicalSpace (Quotient _))

theorem continuous_mk : Continuous (mk A) := continuous_quotient_mk'

variable [CompactSpace X] [T2Space X]

instance : CompactSpace (Quo A) := inferInstanceAs (CompactSpace (Quotient _))

theorem t2Space (hA : IsClosed A) : T2Space (Quo A) :=
  t2Space_quotient (collapse A) ((isClosed_eq continuous_fst continuous_snd).union
    ((hA.preimage continuous_fst).inter (hA.preimage continuous_snd)))

theorem isClosedMap_mk (hA : IsClosed A) : IsClosedMap (mk A) :=
  have := t2Space hA
  continuous_mk.isClosedMap

/-- Images of closed sets have no larger dimension. -/
theorem cut_image (hA : IsClosed A) {k : ℕ} : ∀ {F : Set X}, Cut k F → Cut k (mk A '' F) := by
  induction k with
  | zero =>
    intro F h
    rw [show F = ∅ from h, image_empty]
    rfl
  | succ k ih =>
    intro F h
    have key : ∀ P Q : Set (Quo A), IsClosed P → IsClosed Q → Disjoint P Q →
        (∀ x ∈ A, mk A x ∉ Q) → ∃ P' Q' : Set (Quo A), IsClosed P' ∧ IsClosed Q' ∧
          mk A '' F ⊆ P' ∪ Q' ∧ Disjoint P' Q ∧ Disjoint Q' P ∧ Cut k (mk A '' F ∩ (P' ∩ Q')) := by
      intro P Q hP hQ hPQ hAQ
      obtain ⟨P', Q', hP', hQ', hF, h1, h2, h3⟩ := h (mk A ⁻¹' P ∪ A) (mk A ⁻¹' Q)
        ((hP.preimage continuous_mk).union hA) (hQ.preimage continuous_mk)
        ((hPQ.preimage _).union_left (disjoint_left.2 hAQ))
      have h2' {x} (hx : x ∈ Q') : x ∉ A := fun h ↦ h2.le_bot ⟨hx, .inr h⟩
      refine ⟨_, _, isClosedMap_mk hA _ hP', isClosedMap_mk hA _ hQ', ?_, ?_, ?_, (ih h3).mono ?_⟩
      · rw [← image_union]
        exact image_mono hF
      · refine disjoint_left.2 ?_
        rintro _ ⟨x, hx, rfl⟩ hxQ
        exact h1.le_bot ⟨hx, hxQ⟩
      · refine disjoint_left.2 ?_
        rintro _ ⟨x, hx, rfl⟩ hxP
        exact h2.le_bot ⟨hx, .inl hxP⟩
      · rintro _ ⟨⟨x, hx, rfl⟩, ⟨y, hy, hyx⟩, ⟨z, hz, hzx⟩⟩
        obtain rfl := eq_of_mk (h2' hz) hzx
        obtain rfl := eq_of_mk (h2' hz) hyx.symm
        exact ⟨z, ⟨hx, hy, hz⟩, rfl⟩
    intro P Q hP hQ hPQ
    by_cases hAQ : ∀ x ∈ A, mk A x ∉ Q
    · exact key P Q hP hQ hPQ hAQ
    · push Not at hAQ
      obtain ⟨a, ha, haQ⟩ := hAQ
      obtain ⟨P', Q', h1, h2, h3, h4, h5, h6⟩ := key Q P hQ hP hPQ.symm fun x hx hxP ↦
        hPQ.le_bot ⟨hxP, mk_eq.2 (.inr ⟨ha, hx⟩) ▸ haQ⟩
      exact ⟨Q', P', h2, h1, by rwa [union_comm], h5, h4, by rwa [inter_comm Q' P']⟩

/-- Preimages of sets which do not contain the point `A` have no larger dimension. -/
theorem cut_preimage (hA : IsClosed A) {k : ℕ} : ∀ {F : Set (Quo A)}, IsClosed F →
    (∀ x ∈ A, mk A x ∉ F) → Cut k F → Cut k (mk A ⁻¹' F) := by
  induction k with
  | zero =>
    intro F _ _ h
    rw [show F = ∅ from h, preimage_empty]
    rfl
  | succ k ih =>
    intro F hF hAF h P Q hP hQ hPQ
    have hFc := hF.preimage (continuous_mk (A := A))
    obtain ⟨P', Q', hP', hQ', h1, h2, h3, h4⟩ := h _ _
      (isClosedMap_mk hA _ (hP.inter hFc)) (isClosedMap_mk hA _ (hQ.inter hFc)) (by
        refine disjoint_left.2 ?_
        rintro _ ⟨x, ⟨hx, hxF⟩, rfl⟩ ⟨y, ⟨hy, hyF⟩, h⟩
        exact hPQ.le_bot ⟨hx, eq_of_mk (fun h ↦ hAF y h hyF) h ▸ hy⟩)
    refine ⟨mk A ⁻¹' (P' ∩ F), mk A ⁻¹' (Q' ∩ F), (hP'.inter hF).preimage continuous_mk,
      (hQ'.inter hF).preimage continuous_mk, fun x hx ↦ (h1 hx).imp (fun h ↦ ⟨h, hx⟩)
        fun h ↦ ⟨h, hx⟩, ?_, ?_, (ih (hF.inter (hP'.inter hQ')) (fun x hx h ↦ hAF x hx h.1)
          h4).mono ?_⟩
    · exact disjoint_left.2 fun x hx hxQ ↦ h2.le_bot ⟨hx.1, x, ⟨hxQ, hx.2⟩, rfl⟩
    · exact disjoint_left.2 fun x hx hxQ ↦ h3.le_bot ⟨hx.1, x, ⟨hxQ, hx.2⟩, rfl⟩
    · exact fun x hx ↦ ⟨hx.1, hx.2.1.1, hx.2.2.1⟩

/-- Closed sets which do not contain the point `A` embed in the space. -/
theorem exists_lift (hA : IsClosed A) {F : Set (Quo A)} (hF : IsClosed F)
    (hAF : ∀ x ∈ A, mk A x ∉ F) :
    ∃ s : F → X, IsInducing s ∧ (∀ y, mk A (s y) = y) ∧ range s = mk A ⁻¹' F := by
  have := t2Space hA
  have : CompactSpace (mk A ⁻¹' F) :=
    isCompact_iff_compactSpace.1 (hF.preimage continuous_mk).isCompact
  let f : mk A ⁻¹' F → F := fun x ↦ ⟨mk A x.val, x.property⟩
  have hf : Continuous f := (continuous_mk.comp continuous_subtypeVal).subtype_mk _
  have hfb : Function.Bijective f := by
    refine ⟨fun x y h ↦ Subtype.ext (eq_of_mk (fun hx ↦ hAF _ hx x.property)
      (congrArg Subtype.val h)), fun y ↦ ?_⟩
    obtain ⟨x, hx⟩ := surjective_mk y.val
    exact ⟨⟨x, by rw [mem_preimage, hx]; exact y.property⟩, Subtype.ext hx⟩
  let e := (Equiv.ofBijective f hfb).toHomeomorphOfContinuousClosed hf hf.isClosedMap
  refine ⟨fun y ↦ (e.symm y).val, IsInducing.subtypeVal.comp e.symm.isInducing,
    fun y ↦ congrArg Subtype.val (e.apply_symm_apply y), ?_⟩
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact (e.symm y).property
  · exact fun hx ↦ ⟨e ⟨x, hx⟩, congrArg Subtype.val (e.symm_apply_apply ⟨x, hx⟩)⟩

/-- The small inductive dimension increases at most by one. -/
theorem small_quo (hA : IsClosed A) {n : ℕ} (h : SmallInductiveDimLe (n + 1) X) :
    SmallInductiveDimLe (n + 2) (Quo A) := by
  have := t2Space hA
  intro y O hO hy
  obtain ⟨x, rfl⟩ := surjective_mk y
  by_cases hx : x ∈ A
  · obtain ⟨V, hV, hxV, hVO⟩ : ∃ V, IsOpen V ∧ mk A x ∈ V ∧ closure V ⊆ O := by
      obtain ⟨V, hV, h1, h2⟩ := normal_exists_closure_subset (isClosed_singleton (x := mk A x)) hO
        (singleton_subset_iff.2 hy)
      exact ⟨V, hV, h1 rfl, h2⟩
    refine ⟨V, hV, hxV, subset_closure.trans hVO, ?_⟩
    obtain ⟨s, hs, -⟩ := exists_lift hA (F := frontier V) isClosed_frontier fun x' hx' h ↦ by
      rw [mk_eq.2 (.inr ⟨hx', hx⟩), hV.frontier_eq] at h
      exact h.2 hxV
    exact ThresholdBlock.small_of_isInducing hs h
  · obtain ⟨V, hV, h1, h2⟩ := normal_exists_closure_subset (isClosed_singleton (x := x))
      ((hO.preimage continuous_mk).inter hA.isOpen_compl) (singleton_subset_iff.2 ⟨hy, hx⟩)
    obtain ⟨V', hV', hxV', hVV, h3⟩ := h x V hV (h1 rfl)
    have hc : closure V' ⊆ mk A ⁻¹' O ∩ Aᶜ := (closure_mono hVV).trans h2
    have hpre : mk A ⁻¹' (mk A '' V') = V' := by
      refine subset_antisymm ?_ (subset_preimage_image _ _)
      rintro z ⟨w, hw, hwz⟩
      exact eq_of_mk (hc (subset_closure hw)).2 hwz ▸ hw
    have hVo : IsOpen (mk A '' V') :=
      isQuotientMap_quotient_mk'.isOpen_preimage.1 (by exact hpre.symm ▸ hV')
    have hfr : ∀ z, mk A z ∈ frontier (mk A '' V') → z ∈ frontier V' := by
      intro z hz
      rw [hVo.frontier_eq] at hz
      rw [hV'.frontier_eq]
      have h4 : closure (mk A '' V') ⊆ mk A '' closure V' :=
        closure_minimal (image_mono subset_closure) (isClosedMap_mk hA _ isClosed_closure)
      obtain ⟨w, hw, hwz⟩ := h4 hz.1
      exact ⟨eq_of_mk (hc hw).2 hwz ▸ hw, fun h ↦ hz.2 ⟨z, h, rfl⟩⟩
    refine ⟨mk A '' V', hVo, ⟨x, hxV', rfl⟩, ?_, ?_⟩
    · rintro _ ⟨w, hw, rfl⟩
      exact (hc (subset_closure hw)).1
    · obtain ⟨s, hs, hs1, hs2⟩ := exists_lift hA (F := frontier (mk A '' V')) isClosed_frontier
        fun x' hx' h ↦ (hc (frontier_subset_closure (hfr x' h))).2 hx'
      have h4 (y) : s y ∈ frontier V' := hfr _ (by rw [hs1]; exact y.property)
      have h5 : IsInducing fun y ↦ (⟨s y, h4 y⟩ : frontier V') :=
        IsInducing.of_comp (hs.continuous.subtype_mk _) continuous_subtypeVal hs
      exact Solutions.TbeOp1242.smallInductiveDimLe_mono (ThresholdBlock.small_of_isInducing h5 h3)
        n.le_succ

/-- A continuum in the quotient space which contains the point `A` is covered by continua which
meet `A`. -/
theorem exists_continuum (hA : IsClosed A) {K : Set (Quo A)} (hK : IsClosed K)
    (hKp : IsPreconnected K) {a x : X} (ha : a ∈ A) (haK : mk A a ∈ K) (hx : mk A x ∈ K) :
    ∃ S, IsCompact S ∧ IsPreconnected S ∧ S ⊆ mk A ⁻¹' K ∧ x ∈ S ∧ (S ∩ A).Nonempty := by
  have hMc := hK.preimage (continuous_mk (A := A))
  have hM : CompactSpace (mk A ⁻¹' K) := isCompact_iff_compactSpace.1 hMc.isCompact
  let x' : mk A ⁻¹' K := ⟨x, hx⟩
  let S := connectedComponent x'
  refine ⟨Subtype.val '' S, isClosed_connectedComponent.isCompact.image continuous_subtypeVal,
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn, ?_,
    ⟨x', mem_connectedComponent, rfl⟩, ?_⟩
  · rintro _ ⟨y, -, rfl⟩
    exact y.property
  by_contra hSA
  have h1 : (Subtype.val ⁻¹' A : Set (mk A ⁻¹' K)) ∩
      ⋂ s : { s : Set (mk A ⁻¹' K) // IsClopen s ∧ x' ∈ s }, s.val = ∅ := by
    rw [← connectedComponent_eq_iInter_isClopen]
    exact eq_empty_of_forall_notMem fun y hy ↦ hSA ⟨y, ⟨y, hy.2, rfl⟩, hy.1⟩
  obtain ⟨t, ht⟩ := (hA.preimage continuous_subtypeVal).isCompact.elim_finite_subfamily_closed _
    (fun s ↦ s.property.1.1) (disjoint_iff_inter_eq_empty.2 h1)
  let W : Set (mk A ⁻¹' K) := ⋂ s ∈ t, s.val
  have hW : IsClopen W := isClopen_biInter_finset fun s _ ↦ s.property.1
  have hWA {y : mk A ⁻¹' K} (hy : y ∈ W) : y.val ∉ A := fun h ↦ ht.le_bot ⟨h, hy⟩
  have hcl {F : Set (mk A ⁻¹' K)} (hF : IsClosed F) : IsClosed (mk A '' (Subtype.val '' F)) :=
    isClosedMap_mk hA _ (hMc.isClosedEmbedding_subtypeVal.isClosedMap _ hF)
  obtain ⟨y, -, ⟨_, ⟨w, hw, rfl⟩, hwy⟩, ⟨_, ⟨v, hv, rfl⟩, hvy⟩⟩ :=
    isPreconnected_closed_iff.1 hKp _ _ (hcl hW.1) (hcl hW.compl.1) (fun y hy ↦ by
      obtain ⟨z, rfl⟩ := surjective_mk y
      by_cases hz : (⟨z, hy⟩ : mk A ⁻¹' K) ∈ W
      · exact .inl ⟨z, ⟨_, hz, rfl⟩, rfl⟩
      · exact .inr ⟨z, ⟨_, hz, rfl⟩, rfl⟩)
      ⟨_, hx, x, ⟨x', mem_iInter₂.2 fun s _ ↦ s.property.2, rfl⟩, rfl⟩
      ⟨_, haK, a, ⟨⟨a, haK⟩, fun h ↦ hWA h ha, rfl⟩, rfl⟩
  exact hv (Subtype.ext (eq_of_mk (hWA hw) (hwy.trans hvy.symm)) ▸ hw)

/-- The Dimensionsgrad does not become larger than one. -/
theorem dg_two_quo (hA : IsClosed A) (h : Dg 2 (univ : Set X)) :
    Dg 2 (univ : Set (Quo A)) := by
  have := t2Space hA
  rw [dg_two_iff] at h ⊢
  have key : ∀ P Q : Set (Quo A), IsClosed P → IsClosed Q → Disjoint P Q →
      (∀ x ∈ A, mk A x ∉ Q) → ∃ C : Set (Quo A), IsClosed C ∧ Disjoint C P ∧ Disjoint C Q ∧
        Cut 1 C ∧ ∀ K, IsCompact K → IsPreconnected K → (K ∩ P).Nonempty → (K ∩ Q).Nonempty →
          (K ∩ C).Nonempty := by
    intro P Q hP hQ hPQ hAQ
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := h (mk A ⁻¹' P ∪ A) (mk A ⁻¹' Q)
      ((hP.preimage continuous_mk).union hA) (hQ.preimage continuous_mk)
      ((hPQ.preimage _).union_left (disjoint_left.2 hAQ))
    refine ⟨mk A '' C, isClosedMap_mk hA _ hC, ?_, ?_, cut_image hA h3, ?_⟩
    · refine disjoint_left.2 ?_
      rintro _ ⟨x, hx, rfl⟩ hxP
      exact h1.le_bot ⟨hx, .inl hxP⟩
    · refine disjoint_left.2 ?_
      rintro _ ⟨x, hx, rfl⟩ hxQ
      exact h2.le_bot ⟨hx, hxQ⟩
    · rintro K hK hKp ⟨p, hpK, hpP⟩ ⟨r, hrK, hrQ⟩
      obtain ⟨p, rfl⟩ := surjective_mk p
      obtain ⟨r, rfl⟩ := surjective_mk r
      by_cases haK : ∃ a ∈ A, mk A a ∈ K
      · obtain ⟨a, ha, haK⟩ := haK
        obtain ⟨S, hS, hSp, hSK, hrS, b, hbS, hb⟩ :=
          exists_continuum hA hK.isClosed hKp ha haK hrK
        obtain ⟨z, hz, hzC⟩ := h4 S hS hSp ⟨b, hbS, .inr hb⟩ ⟨r, hrS, hrQ⟩
        exact ⟨_, hSK hz, z, hzC, rfl⟩
      · push Not at haK
        obtain ⟨s, hs, hs1, hs2⟩ := exists_lift hA hK.isClosed haK
        have := isCompact_iff_compactSpace.1 hK
        have := isPreconnected_iff_preconnectedSpace.1 hKp
        obtain ⟨z, hz, hzC⟩ := h4 (range s) (isCompact_range hs.continuous)
          (isPreconnected_range hs.continuous) ⟨p, by rw [hs2]; exact hpK, .inl hpP⟩
            ⟨r, by rw [hs2]; exact hrK, hrQ⟩
        rw [hs2] at hz
        exact ⟨_, hz, z, hzC, rfl⟩
  intro P Q hP hQ hPQ
  by_cases hAQ : ∀ x ∈ A, mk A x ∉ Q
  · exact key P Q hP hQ hPQ hAQ
  · push Not at hAQ
    obtain ⟨a, ha, haQ⟩ := hAQ
    obtain ⟨C, h1, h2, h3, h4, h5⟩ := key Q P hQ hP hPQ.symm fun x hx hxP ↦
      hPQ.le_bot ⟨hxP, mk_eq.2 (.inr ⟨ha, hx⟩) ▸ haQ⟩
    exact ⟨C, h1, h3, h2, h4, fun K hK hKp hKP hKQ ↦ h5 K hK hKp hKQ hKP⟩

end TopologyByExample.OpenProblems.Resolved.Collapse
