/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp4422.Perturb
public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Weight

/-!
# Choosing a proper subgroup meeting every basic open set

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

open Ordinal Topology

private theorem bounded_word {I D : Type} [LinearOrder I] [CommGroup D] (f : I → D)
    {S : Set I} {w : D} (hw : w ∈ Subgroup.closure (f '' S)) :
    w = 1 ∨ ∃ i ∈ S, w ∈ Subgroup.closure (f '' Iic i) := by
  induction hw using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨i, hi, rfl⟩ := hg
    exact Or.inr ⟨i, hi, Subgroup.subset_closure ⟨i, le_rfl, rfl⟩⟩
  | one => exact Or.inl rfl
  | mul a b _ _ ha hb =>
    rcases ha with rfl | ⟨i, hi, hai⟩
    · simpa using hb
    rcases hb with rfl | ⟨j, hj, hbj⟩
    · simpa using Or.inr ⟨i, hi, hai⟩
    rcases le_total i j with h | h
    · exact Or.inr ⟨j, hj, Subgroup.mul_mem _ (Subgroup.closure_mono
        (image_mono (Iic_subset_Iic.mpr h)) hai) hbj⟩
    · exact Or.inr ⟨i, hi, Subgroup.mul_mem _ hai (Subgroup.closure_mono
        (image_mono (Iic_subset_Iic.mpr h)) hbj)⟩
  | inv a _ ha =>
    rcases ha with rfl | ⟨i, hi, hai⟩
    · simp
    · exact Or.inr ⟨i, hi, Subgroup.inv_mem _ hai⟩

private theorem choose_dense {I G D : Type} [LinearOrder I] [WellFoundedLT I]
    [CommGroup G] [CommGroup D] (F : G →* D) (U : I → Set G)
    (hne : ∀ i, (U i).Nonempty) (x : D) (hx : x ≠ 1)
    (step : ∀ (i : I) (v : Iio i → G), x ∉ Subgroup.closure (range (F ∘ v)) →
      ∃ g ∈ U i, x ∉ Subgroup.closure (range (F ∘ v)) ⊔ Subgroup.zpowers (F g)) :
    ∃ g : I → G, (∀ i, g i ∈ U i) ∧ x ∉ Subgroup.closure (range (F ∘ g)) := by
  classical
  have choice (i : I) (v : Iio i → G) : ∃ g ∈ U i, x ∉ Subgroup.closure (range (F ∘ v)) →
      x ∉ Subgroup.closure (range (F ∘ v)) ⊔ Subgroup.zpowers (F g) := by
    by_cases h : x ∈ Subgroup.closure (range (F ∘ v))
    · obtain ⟨g, hg⟩ := hne i
      exact ⟨g, hg, fun hh ↦ (hh h).elim⟩
    · obtain ⟨g, hg, hh⟩ := step i v h
      exact ⟨g, hg, fun _ ↦ hh⟩
  choose select hmem hs using choice
  let g : I → G := wellFounded_lt.fix fun i prev ↦ select i (fun j ↦ prev _ j.property)
  have rule (i : I) : g i = select i (fun j ↦ g j.val) := WellFounded.fix_eq ..
  refine ⟨g, fun i ↦ by rw [rule]; exact hmem .., ?_⟩
  have prefix_free (i : I) : x ∉ Subgroup.closure ((F ∘ g) '' Iic i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      let v : Iio i → G := fun j ↦ g j.val
      have before : x ∉ Subgroup.closure (range (F ∘ v)) := by
        intro hit
        change x ∈ Subgroup.closure (range fun j : Iio i ↦ (F ∘ g) j.val) at hit
        rw [← image_eq_range] at hit
        rcases bounded_word _ hit with h | ⟨j, hj, h⟩
        · exact hx h
        · exact ih j hj h
      have good := hs i v before
      have he : select i v = g i := (rule i).symm
      rw [he] at good
      intro hit
      apply good
      refine ((Subgroup.closure_le _).mpr ?_ : Subgroup.closure ((F ∘ g) '' Iic i) ≤
        Subgroup.closure (range (F ∘ v)) ⊔ Subgroup.zpowers (F (g i))) hit
      rintro _ ⟨j, hj, rfl⟩
      rcases lt_or_eq_of_le hj with h | rfl
      · exact Subgroup.mem_sup_left (Subgroup.subset_closure ⟨⟨j, h⟩, rfl⟩)
      · exact Subgroup.mem_sup_right (Subgroup.mem_zpowers _)
  intro hit
  rw [← image_univ] at hit
  rcases bounded_word _ hit with h | ⟨i, _, h⟩
  · exact hx h
  · exact prefix_free i h

/-- A precompact torsion abelian group at a cardinal of uncountable cofinality has a proper
dense subgroup whenever its weight is at most its cardinality. -/
theorem proper_dense {G : Type} [CommGroup G] [TopologicalSpace G] {κ : Cardinal}
    (hg : IsPrecompactGroup G) (hc : ℵ₀ < κ.ord.cof) (ht : ∀ g : G, IsOfFinOrder g)
    (hsize : #G = κ) (hw : topWeight G ≤ κ) :
    ∃ H : Subgroup G, Dense (H : Set G) ∧ (H : Set G) ≠ Set.univ := by
  classical
  have hκ := hc.trans_le (cof_ord_le _)
  obtain ⟨p, hp, hs⟩ := large_prime hsize hc ht
  let : Fact p.Prime := ⟨hp⟩
  obtain ⟨B, hB, hl⟩ := suitable_quotient hκ ht hp hs
  let F := QuotientGroup.mk' B
  have sur : Surjective F := QuotientGroup.mk'_surjective B
  have tf (y : G ⧸ B) : IsOfFinOrder y := by
    obtain ⟨z, rfl⟩ := sur y
    obtain ⟨n, hn, hz⟩ := isOfFinOrder_iff_pow_eq_one.mp (ht z)
    exact isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, by rw [← map_pow, hz, map_one]⟩
  have : Nontrivial (layer (G ⧸ B) p) := one_lt_iff_nontrivial.mp
    ((one_lt_aleph0.trans hκ).trans_le hB)
  obtain ⟨x, hx⟩ := exists_ne (1 : layer (G ⧸ B) p)
  have hne : x.val ≠ 1 := fun hh ↦ hx (Subtype.ext hh)
  obtain ⟨β, hβ, hβw⟩ := TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight G
  let I := {u : β // u.val.Nonempty}
  let U (i : I) := i.val.val
  have hi : #I ≤ κ := (mk_le_of_injective Subtype.val_injective).trans (hβw.le.trans hw)
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt I
  obtain ⟨g, hgU, hskip⟩ := choose_dense F U (fun i ↦ i.property) x.val hne (fun i v h ↦
    extend_open hg F sur hc hB hl tf _ (closure_small hκ tf (mk_range_le.trans_lt
      ((mk_Iio_lt i hord).trans_le hi))) h x.property (hβ.isOpen i.val.property) i.property)
  let H := (Subgroup.closure (range (F ∘ g))).comap F
  refine ⟨H, hβ.dense_iff.mpr ?_, ?_⟩
  · intro u hu hne'
    let i : I := ⟨⟨u, hu⟩, hne'⟩
    exact ⟨g i, hgU i, Subgroup.subset_closure ⟨i, rfl⟩⟩
  · intro hall
    obtain ⟨z, hz⟩ := sur x.val
    apply hskip
    rw [← hz]
    exact (show z ∈ (H : Set G) by rw [hall]; exact mem_univ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp4422
