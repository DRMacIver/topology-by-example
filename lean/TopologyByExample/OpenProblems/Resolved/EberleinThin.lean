/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.OpenProblems.Resolved.EberleinPoset

/-!
# Zero-dimensional subspaces of Eberlein compacta under Martin's axiom

Under `MA(ℵ₁)` every nonmetrizable Eberlein compactum has a closed zero-dimensional subspace which
is not metrizable. Represent the compactum in `c₀(Γ)` and choose points `x α` and distinct
coordinates `i α`, for `α < ω₁`, with `x α (i α) ≠ 0`. By a generic choice there is an uncountable
set of indices for which every coordinate projection of the chosen points is nowhere dense in the
line. The closure of these points is totally disconnected, and it is not separable, because all
points of a separable subspace vanish outside a countable set of coordinates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.EberleinMartin

open SetTheory

/-- A compact Hausdorff totally disconnected space is zero-dimensional. -/
theorem zeroDimensional_of_totallyDisconnected {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [TotallyDisconnectedSpace X] : ZeroDimensionalSpace X := inferInstance

/-- A compact subset of a product of lines, all of whose nonconstant coordinate projections have
no interval, is totally disconnected. -/
theorem totallyDisconnected_of_projections {K Γ : Type*} [TopologicalSpace K] {e : K → Γ → ℝ}
    (he : Continuous e) (hi : Function.Injective e) {L : Set K}
    (h : ∀ γ, ∀ a b : ℝ, a < b → ∃ y ∈ Icc a b, ∀ x ∈ L, e x γ ≠ y) :
    TotallyDisconnectedSpace L := by
  refine ⟨fun t _ ht x hx y hy ↦ Subtype.ext (hi (funext fun γ ↦ ?_))⟩
  have hc : Continuous fun z : L ↦ e z γ :=
    (continuous_apply γ).comp (he.comp continuous_subtypeVal)
  have ho := (ht.image _ hc.continuousOn).ordConnected
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · obtain ⟨v, hv, hL⟩ := h γ _ _ hlt
    obtain ⟨z, -, hz⟩ := ho.out (mem_image_of_mem _ hx) (mem_image_of_mem _ hy) hv
    exact hL z z.property hz
  · obtain ⟨v, hv, hL⟩ := h γ _ _ hlt
    obtain ⟨z, -, hz⟩ := ho.out (mem_image_of_mem _ hy) (mem_image_of_mem _ hx) hv
    exact hL z z.property hz

/-- A closed subspace of a compact set in a product of lines is metrizable if all its points vanish
outside a common countable set of coordinates. -/
theorem metrizableSpace_of_vanish {K Γ : Type*} [TopologicalSpace K] [CompactSpace K]
    {e : K → Γ → ℝ} (he : IsEmbedding e) {L : Set K} (hL : IsClosed L) {A : Set Γ}
    (hA : A.Countable) (h0 : ∀ x ∈ L, ∀ γ ∉ A, e x γ = 0) : MetrizableSpace L := by
  have : CompactSpace L := isCompact_iff_compactSpace.1 hL.isCompact
  have : Countable A := hA.to_subtype
  let g : L → (A → ℝ) := fun x γ ↦ e x γ
  have hg : Continuous g := continuous_pi fun γ ↦
    (continuous_apply γ.val).comp (he.continuous.comp continuous_subtypeVal)
  have hgi : Function.Injective g := fun x y hxy ↦ Subtype.ext (he.injective (funext fun γ ↦ by
    by_cases hγ : γ ∈ A
    · exact congrFun hxy ⟨γ, hγ⟩
    · rw [h0 x x.property γ hγ, h0 y y.property γ hγ]))
  exact (hg.isClosedEmbedding hgi).isEmbedding.metrizableSpace

/-- Under `MA(ℵ₁)` every nonmetrizable Eberlein compactum has a closed zero-dimensional
nonmetrizable subspace. -/
theorem exists_zeroDimensional (hMA : MartinsAxiomKappa ℵ₁) {K : Type} [TopologicalSpace K]
    (hK : EberleinCompactSpace K) (hm : ¬ MetrizableSpace K) :
    ∃ L : Set K, IsClosed L ∧ ZeroDimensionalSpace L ∧ ¬ MetrizableSpace L := by
  classical
  obtain ⟨hcomp, ht2, Γ, e, he, hc0⟩ := hK.out
  have hsupp (x : K) : {γ | e x γ ≠ 0}.Countable := by
    have hsub : {γ | e x γ ≠ 0} ⊆ ⋃ n : ℕ, {γ | 1 / ((n : ℝ) + 1) ≤ |e x γ|} := fun γ hγ ↦ by
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hγ)
      exact mem_iUnion.2 ⟨n, hn.le⟩
    exact (countable_iUnion fun n : ℕ ↦ (hc0 x _ (by positivity)).countable).mono hsub
  have hmet (L : Set K) (hL : IsClosed L) (A : Set Γ) (hA : A.Countable)
      (h0 : ∀ x ∈ L, ∀ γ ∉ A, e x γ = 0) : MetrizableSpace L :=
    metrizableSpace_of_vanish he hL hA h0
  let A : Set Γ := {γ | ∃ x, e x γ ≠ 0}
  have hA : ¬ A.Countable := fun hA ↦ by
    have := hmet univ isClosed_univ A hA fun x _ γ hγ ↦ by
      by_contra hne
      exact hγ ⟨x, hne⟩
    exact hm (Homeomorph.Set.univ K).symm.isEmbedding.metrizableSpace
  have hO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨i⟩ : Nonempty (OmegaOne ↪ A) := by
    rw [← Cardinal.le_def, hO, aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact hA
  choose x hx using fun α ↦ (i α).property
  let Γ₀ : Set Γ := ⋃ α, {γ | e (x α) γ ≠ 0}
  have hΓ₀ : #Γ₀ ≤ ℵ₁ := by
    refine (mk_iUnion_le _).trans ?_
    rw [hO]
    refine (mul_le_mul' le_rfl (ciSup_le' (a := ℵ₁) fun α ↦ ?_)).trans
      (mul_eq_self aleph0_lt_aleph_one.le).le
    exact ((le_aleph0_iff_set_countable).2 (hsupp (x α))).trans aleph0_lt_aleph_one.le
  obtain ⟨S, hS, hthin⟩ := exists_thin hMA (f := fun α ↦ e (x α)) (fun α ↦ hc0 (x α)) hΓ₀
  let L : Set K := closure (x '' S)
  have hL : IsClosed L := isClosed_closure
  have hcl (γ : Γ) (Z : Set ℝ) (hZ : IsClosed Z) (h : ∀ α ∈ S, e (x α) γ ∈ Z) :
      ∀ y ∈ L, e y γ ∈ Z :=
    closure_minimal (t := {y | e y γ ∈ Z}) (by rintro _ ⟨α, hα, rfl⟩; exact h α hα)
      (hZ.preimage ((continuous_apply γ).comp he.continuous))
  have : CompactSpace L := isCompact_iff_compactSpace.1 hL.isCompact
  refine ⟨L, hL, ?_, fun hmL ↦ ?_⟩
  · have : TotallyDisconnectedSpace L := by
      refine totallyDisconnected_of_projections he.continuous he.injective fun γ a b hab ↦ ?_
      by_cases hγ : γ ∈ Γ₀
      · obtain ⟨c, d, hac, hcd, hdb, hav⟩ := hthin γ hγ a b hab
        refine ⟨(c + d) / 2, ⟨by linarith, by linarith⟩, fun y hy hy' ↦ ?_⟩
        refine hcl γ (Ioo c d)ᶜ isOpen_Ioo.isClosed_compl hav y hy ?_
        rw [hy']
        constructor <;> linarith
      · have h0 : ∀ y ∈ L, e y γ = 0 := hcl γ {0} isClosed_singleton fun α _ ↦ by
          by_contra hne
          exact hγ (mem_iUnion.2 ⟨α, hne⟩)
        by_cases ha : a = 0
        · exact ⟨b, right_mem_Icc.2 hab.le, fun y hy h ↦ by
            rw [h0 y hy] at h; exact hab.ne (ha.trans h)⟩
        · exact ⟨a, left_mem_Icc.2 hab.le, fun y hy h ↦ ha (h ▸ h0 y hy)⟩
    exact zeroDimensional_of_totallyDisconnected
  · let := metrizableSpaceMetric L
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense L
    let B : Set Γ := ⋃ d ∈ D, {γ | e (d : K) γ ≠ 0}
    have hB : B.Countable := hDc.biUnion fun d _ ↦ hsupp d
    have h0 (γ : Γ) (hγ : γ ∉ B) (y : L) : e (y : K) γ = 0 := by
      have hcl' : IsClosed {y : L | e (y : K) γ = 0} :=
        isClosed_eq ((continuous_apply γ).comp (he.continuous.comp continuous_subtypeVal))
          continuous_const
      refine closure_minimal (fun d hd ↦ ?_) hcl' (hDd y)
      by_contra hne
      exact hγ (mem_biUnion hd hne)
    refine hS (((hB.preimage_of_injOn (f := fun α ↦ (i α : Γ)) ?_)).mono fun α hα ↦ ?_)
    · exact (Subtype.val_injective.comp i.injective).injOn
    · by_contra hne
      exact hx α (h0 _ hne ⟨x α, subset_closure (mem_image_of_mem _ hα)⟩)

end TopologyByExample.OpenProblems.Resolved.EberleinMartin
