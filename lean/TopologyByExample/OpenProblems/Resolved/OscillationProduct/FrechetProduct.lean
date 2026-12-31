/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.OscillationProduct.TailsGamma
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.DefinitionBridges

/-!
# Two Fréchet–Urysohn function spaces whose product fails the property

Choose the two shifts so that at any positive coordinate the two tail values
belong to disjoint cosets. A finite set in the sum lies inside an open set that
separates the sides at one such coordinate. Countably many of these sets fail
the ω-cover test on a matched pair with a sufficiently large cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillationProduct

open TopologicalSpace

open Solutions.MooreLSpace SelectionPrinciples PointwiseFunctionSpace

private abbrev X := Side 0
private abbrev Y := Side (z ⊥)

private theorem distinct {ξ : Ω} (hξ : ⊥ < ξ) (m n : ℕ) :
    m • z ξ ≠ z ⊥ + n • z ξ := by
  intro he
  let f : Fin 2 → Ω := ![⊥, ξ]
  have hf : Injective f := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [f, hξ.ne, hξ.ne']
  let c : Fin 2 → ℤ := ![-1, (m : ℤ) - n]
  have hs : ∑ i : Fin 2, c i • (z ∘ f) i = 0 := by
    simp only [Fin.sum_univ_two, c, f, Matrix.cons_val_zero, Matrix.cons_val_one,
      comp_apply, neg_smul, one_smul, sub_smul, natCast_zsmul, he]
    abel
  have h := Fintype.linearIndependent_iff.mp (independent.comp f hf) c hs 0
  norm_num [c] at h

private theorem tail_bound {d : Circle} (F : Set (Side d)) (h : F.Finite) :
    ∃ τ : Ω, ∀ ξ ≥ τ, ∀ x ∈ F, ∃ m : ℕ, x.val ξ = d + m • z ξ := by
  choose γ β hγ hβ he using fun x : Side d ↦ x.property
  obtain ⟨τ, ht⟩ := (h.image γ).bddAbove
  refine ⟨τ, fun ξ hξ x hx ↦ ?_⟩
  have hg : γ x ≤ ξ := (ht (mem_image_of_mem _ hx)).trans hξ
  rw [he, row, ite_eq_right hg.not_gt]
  exact ⟨_, rfl⟩

private def separating : Set (Set (X ⊕ Y)) :=
  {U | IsOpen U ∧ ∃ ξ, ∀ x : X, Sum.inl x ∈ U → ∀ y : Y, Sum.inr y ∈ U → x.val ξ ≠ y.val ξ}

private theorem avoid {U : Set (X ⊕ Y)} (hu : U ∈ separating) :
    ∃ ξ, ∀ (γ : Ω) (hγ : ⊥ < γ), ξ < γ →
      Sum.inl (pt 0 γ γ hγ le_rfl) ∈ U → Sum.inr (pt (z ⊥) γ γ hγ le_rfl) ∉ U := by
  obtain ⟨ξ, hs⟩ := hu.2
  refine ⟨ξ, fun γ hγ h hx hy ↦ hs _ hx _ hy ?_⟩
  simp only [pt, row, ite_eq_left h]

private theorem omega_cover : separating ∈ omegaCovers (X ⊕ Y) := by
  refine mem_omegaCovers_of_forall_finset_subset (fun _ h ↦ h.1) ?_ ?_
  · intro h
    obtain ⟨ξ, hs⟩ := avoid h
    obtain ⟨γ, hγ⟩ := exists_gt ξ
    exact hs γ (bot_le.trans_lt hγ) hγ (mem_univ _) (mem_univ _)
  intro F
  let L : Set X := Sum.inl ⁻¹' (F : Set (X ⊕ Y))
  let R : Set Y := Sum.inr ⁻¹' (F : Set (X ⊕ Y))
  have hl : L.Finite := F.finite_toSet.preimage Sum.inl_injective.injOn
  have hr : R.Finite := F.finite_toSet.preimage Sum.inr_injective.injOn
  obtain ⟨α, ha⟩ := tail_bound L hl
  obtain ⟨β, hb⟩ := tail_bound R hr
  obtain ⟨ξ, hξ⟩ := exists_gt (max α β)
  let f {d : Circle} (x : Side d) := x.val ξ
  have hd : Disjoint (f '' L) (f '' R) := by
    rw [Set.disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    obtain ⟨m, hm⟩ := ha ξ ((le_max_left _ _).trans hξ.le) x hx
    obtain ⟨n, hn⟩ := hb ξ ((le_max_right _ _).trans hξ.le) y hy
    rw [zero_add] at hm
    exact distinct (bot_le.trans_lt hξ) m n (hm.symm.trans (he.symm.trans hn))
  obtain ⟨U, V, hu, hv, hU, hV, hdis⟩ :=
    normal_separation (hl.image f).isClosed (hr.image f).isClosed hd
  let W : Set (X ⊕ Y) := {p | Sum.elim (fun x ↦ f x ∈ U) (fun y ↦ f y ∈ V) p}
  have hc (d : Circle) : Continuous (f (d := d)) :=
    (continuous_apply ξ).comp continuous_subtypeVal
  refine ⟨W, ⟨isOpen_sum_iff.mpr ⟨hu.preimage (hc _), hv.preimage (hc _)⟩, ξ, ?_⟩, ?_⟩
  · intro x hx y hy he
    exact Set.disjoint_left.mp hdis (show x.val ξ ∈ U from hx)
      (he.symm ▸ (show y.val ξ ∈ V from hy))
  · rintro (x | y) h
    · exact hU (mem_image_of_mem f (show x ∈ L from h))
    exact hV (mem_image_of_mem f (show y ∈ R from h))

/-- The sum of these two γ-spaces is not a γ-space. -/
theorem not_gamma_sum : ¬GerlitsNagy (Side 0 ⊕ Side (z ⊥)) := by
  intro h
  obtain ⟨V, hv, hγ⟩ := h (fun _ ↦ separating) (fun _ ↦ omega_cover)
  choose ξ hs using fun n ↦ avoid (hv n)
  obtain ⟨τ, ht⟩ := OmegaOne.bddAbove_of_countable (countable_range ξ)
  obtain ⟨γ, hg⟩ := exists_gt τ
  have hp : ⊥ < γ := bot_le.trans_lt hg
  let x : X ⊕ Y := .inl (pt 0 γ γ hp le_rfl)
  let y : X ⊕ Y := .inr (pt (z ⊥) γ γ hp le_rfl)
  apply hγ.2.infinite
  apply ((hγ.2.finite_missing x).union (hγ.2.finite_missing y)).subset
  rintro U hu
  obtain ⟨n, rfl⟩ := hu
  by_cases hx : x ∈ V n
  · exact .inr ⟨mem_range_self _, hs n γ hp ((ht (mem_range_self n)).trans_lt hg) hx⟩
  exact .inl ⟨mem_range_self _, hx⟩

/-- Negative ZFC answer to TBE-OP-0228. -/
theorem not_frechetCpProductFrechet : ¬TkachukCpOpenProblems.FrechetCpProductFrechet := by
  intro h
  have : FrechetUrysohnSpace (PointwiseFunctionSpace X ℝ) := frechet_iff_gerlitsNagy.mpr (gamma 0)
  have : FrechetUrysohnSpace (PointwiseFunctionSpace Y ℝ) :=
    frechet_iff_gerlitsNagy.mpr (gamma (z ⊥))
  have ex := cpSpaceHomeomorph (X := X)
  have ey := cpSpaceHomeomorph (X := Y)
  have := h X Y inferInstance inferInstance ex.isInducing.frechetUrysohnSpace
    ey.isInducing.frechetUrysohnSpace
  exact not_gamma_sum (frechet_prod_iff_gerlitsNagy_sum.mp
    (ex.prodCongr ey).symm.isInducing.frechetUrysohnSpace)

end TopologyByExample.OpenProblems.Resolved.OscillationProduct
