/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DenseIntervalTips
public import TopologyByExample.Axioms.CichonDiagram
import TopologyByExample.Theorems.CohenAndRandomTopology

/-!
# Strong star-compactness of a dense interval with added points

The traces of neighbourhoods assigned to the added points form a
family of ℵ₁ dense open sets of the interval. A common point suffices
for the star selection. A cover by ℵ₁ closed nowhere dense sets gives
the converse obstruction by taking complements of finite unions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.DenseIntervalTips

open Space StarCover CardinalCharacteristics

theorem stronglyStarCompact (hcov : ¬ meagreCoveringNumber = ℵ₁) :
    StronglyStarCompact Space := by
  intro 𝒰 ho hc
  choose U hu hm using covered hc
  let W (i : Index) := old ⁻¹' U (tip i)
  have hd : Dense (⋂ i, W i) :=
    CohenAndRandomTopology.not_meagreCoveringNumber_eq_aleph_one_polish_baire_aleph_one
      hcov crowded_interval (show #Index ≤ ℵ₁ from (mk_out _).le)
      (fun i ↦ (ho _ (hu (tip i))).1) (fun i ↦ (ho _ (hu _)).2 i (hm (tip i)))
  obtain ⟨x, hx⟩ := hd.nonempty
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun y ↦ old ⁻¹' U (old y))
    (fun y ↦ (ho _ (hu _)).1) (fun y _ ↦ mem_iUnion.mpr ⟨y, hm (old y)⟩)
  refine ⟨_, (s.finite_toSet.image old).insert (old x), eq_univ_of_forall ?_⟩
  rintro (y | i)
  · obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    exact mem_star.mpr ⟨_, hu (old z), hy, old z, mem_insert_of_mem _ ⟨z, hz, rfl⟩, hm _⟩
  exact mem_star.mpr ⟨_, hu (tip i), hm _, old x, mem_insert _ _, mem_iInter.mp hx i⟩

private theorem pieces {M : Set I} (hm : IsMeagre M) :
    ∃ F : ℕ → Set I, (∀ i, IsClosed (F i) ∧ IsNowhereDense (F i)) ∧ M ⊆ ⋃ i, F i := by
  obtain ⟨S, hd, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨g, hg⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun i ↦ closure (g i), fun i ↦ ⟨isClosed_closure, ?_⟩, fun x hx ↦ ?_⟩
  · rcases (show g i ∈ insert ∅ S from hg.symm ▸ mem_range_self i) with h | h
    · exact (show IsNowhereDense (g i) from h.symm ▸ isNowhereDense_empty).closure
    exact (hd _ h).closure
  obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hs hx)
  obtain ⟨i, rfl⟩ := hg.subset (mem_insert_of_mem _ hv)
  exact mem_iUnion.mpr ⟨i, subset_closure hxv⟩

private theorem family (hcov : meagreCoveringNumber = ℵ₁) :
    ∃ F : Index → Set I, (∀ i, IsClosed (F i) ∧ IsNowhereDense (F i)) ∧
      ∀ x, ∃ i, x ∈ F i := by
  have hne : {κ | ∃ S : Set (Set I), (∀ M ∈ S, IsMeagre M) ∧ ⋃₀ S = univ ∧ #S = κ}.Nonempty := by
    refine ⟨_, range (fun x : I ↦ ({x} : Set I)), ?_, eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨{x}, mem_range_self x, mem_singleton _⟩, rfl⟩
    rintro _ ⟨x, rfl⟩
    exact (isClosed_isNowhereDense_iff_compl.mpr
      ⟨isClosed_singleton.isOpen_compl, dense_compl_singleton x⟩).2.isMeagre
  obtain ⟨S, hm, he, hc⟩ := csInf_mem hne
  have hs : #S = ℵ₁ := hc.trans ((meagreCoveringNumberOf_eq_baire I crowded_interval).trans hcov)
  have : Infinite S := aleph0_le_mk_iff.mp (hs.symm ▸ aleph0_lt_aleph_one.le)
  have hk : #(S × ℕ) = #Index := by
    rw [mk_prod, mk_nat, lift_id, lift_id, mk_mul_aleph0_eq, hs]
    exact (mk_out _).symm
  obtain ⟨e⟩ := Cardinal.eq.mp hk
  choose F hd ht using fun M : S ↦ pieces (hm _ M.property)
  refine ⟨fun i ↦ F (e.symm i).1 (e.symm i).2, fun i ↦ hd _ _, fun x ↦ ?_⟩
  obtain ⟨M, hM, hx⟩ := mem_sUnion.mp (he.symm.subset (mem_univ x))
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ht ⟨M, hM⟩ hx)
  exact ⟨e (⟨M, hM⟩, i), by simpa using hi⟩

private theorem dense_inter {F : Index → Set I}
    (h : ∀ i, IsClosed (F i) ∧ IsNowhereDense (F i)) (A : Finset Index) :
    IsOpen (⋂ i ∈ A, (F i)ᶜ) ∧ Dense (⋂ i ∈ A, (F i)ᶜ) := by
  classical
  induction A using Finset.induction_on with
  | empty => simp
  | insert a A _ ih =>
    rw [Finset.set_biInter_insert]
    have ha := isClosed_isNowhereDense_iff_compl.mp (h a)
    exact ⟨ha.1.inter ih.1, ha.2.inter_of_isOpen_left ih.2 ha.1⟩

theorem not_stronglyStarCompact (hcov : meagreCoveringNumber = ℵ₁) :
    ¬ StronglyStarCompact Space := by
  classical
  intro h
  obtain ⟨F, hd, hm⟩ := family hcov
  have : Infinite Index := aleph0_le_mk_iff.mp
    (aleph0_lt_aleph_one.le.trans_eq (mk_out _).symm)
  have he : #(Finset Index × ℕ) ≤ #Index := by
    simp only [mk_prod, mk_nat, lift_uzero, mk_finset_of_infinite, mk_mul_aleph0_eq, le_refl]
  obtain ⟨e⟩ := he
  let f := tip ∘ e
  have hf : Injective f := tip_injective.comp e.injective
  let U (a : Finset Index × ℕ) := insert (f a) (old '' (⋂ i ∈ a.1, (F i)ᶜ))
  have ho (a) : IsOpen (U a) := by
    have hu : old ⁻¹' U a = ⋂ i ∈ a.1, (F i)ᶜ := by
      ext x
      simp [U, f]
    refine ⟨?_, fun _ _ ↦ ?_⟩ <;> rw [hu]
    · exact (dense_inter hd _).1
    exact (dense_inter hd _).2
  obtain ⟨A, ha, hit⟩ := PointStar.hit_discrete (b := .finite) h closed_extra discrete_extra hf
    (fun a ↦ extra_eq.symm ▸ mem_range_self (e a)) U ho (fun _ ↦ mem_insert _ _)
  choose g hg using hm
  have ht := (show A.Finite from ha).preimage old_injective.injOn
  let D := (ht.image g).toFinset
  have hh (n : ℕ) : f (D, n) ∈ A := by
    obtain ⟨z, hz, hzu⟩ := hit (D, n)
    rcases hzu with rfl | ⟨x, hx, rfl⟩
    · exact hz
    have hx' : g x ∈ D := Set.Finite.mem_toFinset _ |>.mpr ⟨x, hz, rfl⟩
    exact (mem_iInter₂.mp hx (g x) hx' (hg x)).elim
  exact infinite_range_of_injective (f := fun n : ℕ ↦ f (D, n))
    (fun _ _ he ↦ (Prod.mk.inj (hf he)).2)
    ((show A.Finite from ha).subset (range_subset_iff.mpr hh))

end TopologyByExample.DenseIntervalTips
