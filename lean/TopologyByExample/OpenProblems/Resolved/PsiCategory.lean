/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.Predictors
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Small Ψ-spaces without property (a)

Code branches from a nonmeagre set in Baire space by their finite initial segments.
Include all eventually constant branches, and require the closed discrete selector
to hit those branches at arbitrarily large labels according to their eventual values.
By category, it must then hit some branch infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PsiCategory

noncomputable section


open Opit2Ch01To17 PiNat
open CardinalCharacteristics (meagreUniformityNumber)

private theorem misses_finitely {A : Set (Set ℕ)} (a : A) (U : Set (ℕ ⊕ A))
    (ho : @IsOpen _ (psiTopology A) U) (ha : Sum.inr a ∈ U) :
    (a.val \ (Sum.inl ⁻¹' U)).Finite := by
  induction ho with
  | basic B hB =>
    rcases hB with ⟨n, rfl⟩ | ⟨b, F, rfl⟩
    · cases ha
    rcases ha with ha | ⟨_, _, _, ha⟩
    · cases ha
      exact F.finite_toSet.subset fun i hi ↦ by
        by_contra h
        exact hi.2 (.inr ⟨i, hi.1, h, rfl⟩)
    · cases ha
  | univ => simp
  | inter V W _ _ hv hw =>
    rw [preimage_inter, sdiff_inter]
    exact (hv ha.1).union (hw ha.2)
  | sUnion S _ hs =>
    obtain ⟨V, hv, ha⟩ := ha
    exact (hs V hv ha).subset (sdiff_subset_sdiff_right
      (preimage_mono (subset_sUnion_of_mem hv)))

private theorem hit {A : Set (Set ℕ)} (ha : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hp : @HasPropertyA (ℕ ⊕ A) (psiTopology A)) (r : A → ℕ) :
    ∃ D : Set ℕ, ∀ a : A, (a.val ∩ D).Finite ∧ ∃ i ∈ a.val ∩ D, r a ≤ i := by
  let : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  let V (a : A) : Set (ℕ ⊕ A) :=
    {Sum.inr a} ∪ {p | ∃ n ∈ a.val, n ∉ Finset.range (r a) ∧ p = Sum.inl n}
  let 𝒰 : Set (Set (ℕ ⊕ A)) := range V ∪ range (fun n : ℕ ↦ {Sum.inl n})
  have hU : ∀ U ∈ 𝒰, IsOpen U := by
    rintro _ (⟨a, rfl⟩ | ⟨n, rfl⟩)
    · exact isOpen_generateFrom_of_mem (.inr ⟨a, Finset.range (r a), rfl⟩)
    · exact isOpen_generateFrom_of_mem (.inl ⟨n, rfl⟩)
  have hc : ⋃₀ 𝒰 = Set.univ := by
    refine eq_univ_of_forall ?_
    rintro (n | a)
    · exact ⟨_, Or.inr (mem_range_self n), rfl⟩
    · exact ⟨_, Or.inl (mem_range_self a), Or.inl rfl⟩
  have hd : Dense (range (Sum.inl : ℕ → ℕ ⊕ A)) := by
    rintro (n | a)
    · exact subset_closure (mem_range_self n)
    rw [mem_closure_iff]
    intro U ho hu
    obtain ⟨i, hi, hi'⟩ := ((ha.1 _ a.property).sdiff (misses_finitely a U ho hu)).nonempty
    exact ⟨Sum.inl i, by_contra fun h ↦ hi' ⟨hi, h⟩, mem_range_self i⟩
  obtain ⟨E, he, hcl, -, hs⟩ := hp 𝒰 hU hc _ hd
  refine ⟨Sum.inl ⁻¹' E, fun a ↦ ⟨?_, ?_⟩⟩
  · have hnot : Sum.inr a ∉ E := fun h ↦ by obtain ⟨_, he⟩ := he h; cases he
    simpa using misses_finitely a Eᶜ hcl.isOpen_compl hnot
  · have hstar : Sum.inr a ∈ starSet E 𝒰 := hs.symm ▸ mem_univ _
    obtain ⟨U, ⟨hU, x, hx, hxU⟩, haU⟩ := hstar
    obtain ⟨i, rfl⟩ := he hx
    rcases hU with ⟨b, rfl⟩ | ⟨n, rfl⟩
    · simp only [V, mem_union, mem_singleton_iff, Sum.inr.injEq, mem_ofPred_eq,
        reduceCtorEq, and_false, exists_const, or_false] at haU
      subst b
      rcases hxU with heq | ⟨j, hj, hr, heq⟩
      · cases heq
      cases heq
      exact ⟨i, ⟨hj, hx⟩, not_lt.mp (mt Finset.mem_range.mpr hr)⟩
    · cases haU

private abbrev Baire := ℕ → ℕ

private def branch (e : List ℕ ≃ ℕ) (x : Baire) : Set ℕ := range fun n ↦ e (res x n)

variable {x y : Baire}

private theorem branch_inf (e : List ℕ ≃ ℕ) (x : Baire) : (branch e x).Infinite := by
  refine infinite_range_of_injective fun n m h ↦ ?_
  simpa only [res_length] using congrArg List.length (e.injective h)

private theorem finite_common (e : List ℕ ≃ ℕ) (h : x ≠ y) :
    (branch e x ∩ branch e y).Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  refine ((finite_Iic i).image fun n ↦ e (res x n)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, m, hm⟩
  have hnm : m = n := by simpa only [res_length] using congrArg List.length (e.injective hm)
  subst m
  exact ⟨n, le_of_not_gt fun h ↦ hi (res_eq_res.mp (e.injective hm).symm h), rfl⟩

private theorem branch_inj (e : List ℕ ≃ ℕ) : Function.Injective (branch e) := by
  intro x y h
  by_contra hn
  have hf := finite_common e hn
  rw [h, inter_self] at hf
  exact branch_inf e y hf

private theorem tail_dense (n : ℕ) : Dense {x : Baire | ∀ᶠ i in atTop, x i = n} := by
  intro x
  let y (k i : ℕ) := if i < k then x i else n
  have hy : Tendsto y atTop (𝓝 x) := tendsto_pi_nhds.mpr fun i ↦
    tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun k hk ↦ (ite_eq_left hk).symm)
  exact mem_closure_of_tendsto hy (Eventually.of_forall fun k ↦
    (eventually_ge_atTop k).mono fun i hi ↦ ite_eq_right (not_lt.mpr hi))

private theorem threshold (e : List ℕ ≃ ℕ) (A : Set (Set ℕ)) :
    ∃ r : A → ℕ, ∀ (a : A) (x : Baire) (n : ℕ), a.val = branch e x →
      (∀ᶠ i in atTop, x i = n) → r a = n := by
  classical
  let P (a : A) (n : ℕ) := ∃ x : Baire, a.val = branch e x ∧ ∀ᶠ i in atTop, x i = n
  refine ⟨fun a ↦ if h : ∃ n, P a n then h.choose else 0, fun a x n he hx ↦ ?_⟩
  have h : ∃ n, P a n := ⟨n, x, he, hx⟩
  simp only [dite_eq_left h]
  obtain ⟨y, hy, hv⟩ := h.choose_spec
  obtain rfl := branch_inj e (he.symm.trans hy)
  obtain ⟨i, hi, hj⟩ := (hv.and hx).exists
  exact hi.symm.trans hj

private theorem hits_open (e : List ℕ ≃ ℕ) (D : Set ℕ) (n : ℕ) :
    IsOpen {x : Baire | ∃ i ∈ branch e x ∩ D, n ≤ i} := by
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨_, ⟨⟨k, rfl⟩, hi⟩, hn⟩
  refine ⟨cylinder x k, ?_, isOpen_cylinder (fun _ ↦ ℕ) x k, fun _ _ ↦ rfl⟩
  intro y hy
  rw [cylinder_eq_res] at hy
  exact ⟨_, ⟨⟨k, congrArg e hy⟩, hi⟩, hn⟩

/-- Property (a) can fail below 𝔡 whenever non(ℳ) is strictly smaller than 𝔡. -/
public theorem not_of_nonmeagre (h : meagreUniformityNumber < dominatingNumber) :
    ¬ GomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA := by
  obtain ⟨S, hs, hc⟩ : meagreUniformityNumber ∈
      {κ | ∃ S : Set Baire, ¬ IsMeagre S ∧ #S = κ} :=
    csInf_mem ⟨_, Set.univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  choose Q hQ hQc hQd using fun n ↦ (tail_dense n).exists_countable_dense_subset
  let X := S ∪ ⋃ n, Q n
  obtain ⟨e⟩ : Nonempty (List ℕ ≃ ℕ) := inferInstance
  let A := branch e '' X
  have ha : CardinalCharacteristics.IsAlmostDisjointFamily A := by
    constructor
    · rintro _ ⟨x, -, rfl⟩
      exact branch_inf e x
    · rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hne
      exact finite_common e (mt (congrArg (branch e)) hne)
  have hA : #A < dominatingNumber := by
    refine mk_image_le.trans_lt (lt_of_le_of_lt ((mk_union_le _ _).trans ?_) h)
    have hω := aleph0_lt_aleph_one.le.trans
      CardinalCharacteristics.aleph_one_le_meagreUniformityNumber
    exact add_le_of_le hω hc.le ((le_aleph0_iff_set_countable.mpr (countable_iUnion hQc)).trans hω)
  intro hp
  obtain ⟨r, hr⟩ := threshold e A
  obtain ⟨D, hD⟩ := hit ha (hp A ha hA) r
  let O (n : ℕ) := {x : Baire | ∃ i ∈ branch e x ∩ D, n ≤ i}
  have hd (n : ℕ) : Dense (O n) := by
    refine (hQd n).mono ?_
    intro x hx
    let a : A := ⟨_, mem_image_of_mem (branch e) (show x ∈ X from
      .inr (mem_iUnion.mpr ⟨n, hx⟩))⟩
    exact hr a x n rfl (hQ n hx) ▸ (hD a).2
  refine hs (mem_of_superset (countable_iInter_mem.mpr
    (fun n ↦ residual_of_dense_open (hits_open e D n) (hd n))) ?_)
  intro x hx hxS
  let a : A := ⟨_, mem_image_of_mem (branch e) (show x ∈ X from .inl hxS)⟩
  obtain ⟨k, hk⟩ := (hD a).1.bddAbove
  obtain ⟨i, hi, hn⟩ := mem_iInter.mp hx (k + 1)
  exact (Nat.not_succ_le_self k) (hn.trans (hk hi))

/-- In the Cohen model, the family for problem 2223 has size ℵ₁. -/
public theorem not_op2223 (h : Forcing.CategoryHypotheses true false) :
    ¬ GomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA := by
  obtain ⟨hu, hd⟩ := Predictors.cardinals h
  exact not_of_nonmeagre (hu.trans_lt hd)

end

end TopologyByExample.OpenProblems.Resolved.PsiCategory
