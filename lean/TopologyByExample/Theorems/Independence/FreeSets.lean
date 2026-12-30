/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.RegularRows

/-!
# Hajnal's free set theorem

Colour a large subset with κ colours. If none of the resulting free
classes has full size, the classes have cofinal sizes. Dominate all
these sizes at once by a single free set built from regular rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open Order

universe u

variable {X I : Type u} {κ : Cardinal.{u}}

private theorem free_above_family (F : X → Set X) (hκ : ℵ₀ ≤ κ)
    (hF : ∀ x, #(F x) ≤ κ) (hI : #I ≤ κ)
    (r : I → Cardinal) (hb : ∀ i, succ κ ≤ r i ∧ r i < #X) :
    ∃ D : Set X, (∀ i, r i ≤ #D) ∧ D.Pairwise (fun x y ↦ y ∉ F x) := by
  classical
  let J := Shrink.{u} (range r)
  let e : range r ≃ J := equivShrink _
  let s : J → Cardinal := Subtype.val ∘ e.symm
  let _ := LinearOrder.lift' s (Subtype.val_injective.comp e.symm.injective)
  have : WellFoundedLT J := InvImage.wf s wellFounded_lt
  have hJ : #J ≤ κ := (mk_le_of_surjective
    (e.surjective.comp (rangeFactorization_surjective (f := r)))).trans hI
  have hs : StrictMono s := fun _ _ h ↦ h
  have bounds (j : J) : succ κ ≤ s j ∧ s j < #X := by
    obtain ⟨i, hi⟩ := (e.symm j).property
    change r i = s j at hi
    rw [← hi]
    exact hb i
  obtain ⟨D, hd, hf⟩ := free_above_rows F hκ hF hJ s hs bounds
  refine ⟨D, fun i ↦ ?_, hf⟩
  simpa [s] using hd (e ⟨r i, mem_range_self i⟩)

private theorem large_class {S : Set X} (c : S → I) (hs : #S = #X)
    {μ : Cardinal} (hμ : ℵ₀ ≤ μ) (hi : #I ≤ μ) (hlt : μ < #X) :
    ∃ i, μ < #(c ⁻¹' {i}) := by
  by_contra! hn
  have hcov : (⋃ i, c ⁻¹' {i}) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨c x, rfl⟩
  have h := (mk_iUnion_le (fun i ↦ c ⁻¹' {i})).trans
    ((mul_le_mul' hi (ciSup_le' hn)).trans_eq (mul_eq_self hμ))
  rw [hcov, mk_univ, hs] at h
  exact hlt.not_ge h

/-- Hajnal's free set theorem. If each point forbids fewer than κ
neighbours and there are more than κ points, a subset of full size
avoids all forbidden incidences between distinct points. -/
theorem free_set (F : X → Set X) (hκ : ℵ₀ ≤ κ) (hx : κ < #X)
    (hF : ∀ x, #(F x) < κ) :
    ∃ D : Set X, #D = #X ∧ D.Pairwise (fun x y ↦ y ∉ F x) := by
  classical
  let I := κ.out
  have hi : #I = κ := mk_out _
  have : Nonempty I := nonempty_out (aleph0_pos.trans_le hκ).ne'
  obtain ⟨S, c, hs, hc⟩ := Hajnal.large_partial_coloring_of_bounds (I := I) F κ hκ hx
    (fun x ↦ (hF x).le) (fun x ↦ (hF x).trans_eq hi.symm)
  by_contra no
  have small (i : I) : #(c ⁻¹' {i}) < #X := by
    have h : (Subtype.val '' (c ⁻¹' {i})).Pairwise (fun x y ↦ y ∉ F x) := by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
      exact hc x y (fun he ↦ hne (congrArg Subtype.val he))
        ((mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm)
    have lt : #(Subtype.val '' (c ⁻¹' {i})) < #X :=
      lt_of_le_of_ne (mk_set_le _) fun he ↦ no ⟨_, he, h⟩
    rwa [mk_image_eq Subtype.val_injective] at lt
  obtain ⟨i, hlarge⟩ := large_class c hs hκ hi.le hx
  have hsucc := (succ_le_of_lt hlarge).trans_lt (small i)
  let r (j : I) := max (succ κ) #(c ⁻¹' {j})
  obtain ⟨D, hd, hf⟩ := free_above_family F hκ (fun x ↦ (hF x).le) hi.le r
    fun j ↦ ⟨le_max_left _ _, max_lt hsucc (small j)⟩
  have hkd := hlarge.le.trans ((le_max_right _ _).trans (hd i))
  have hlt := lt_of_le_of_ne (mk_set_le D) fun he ↦ no ⟨_, he, hf⟩
  obtain ⟨j, hj⟩ := large_class c hs (hκ.trans hkd) (hi.le.trans hkd) hlt
  exact hj.not_ge ((le_max_right _ _).trans (hd j))

end TopologyByExample.Independence
