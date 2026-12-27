/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Closed
public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Finite-codimensional selections on closed pieces of constant rank

Project a countable family of test vectors to the quotients. If the
images span, some finite subset is a basis, giving a complement of
the right dimension. On a piece of constant finite codimension,
disjointness of this candidate subspace suffices for complementarity.
In particular a separable Banach target and constant finite codimension
suffice for a nowhere-zero selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Module

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- In complementary finite dimension and codimension, disjointness
is equivalent to spanning the whole space. -/
theorem disjoint_iff_sup_eq_top_of_finrank {H W : Submodule ℝ E}
    [FiniteDimensional ℝ W] [FiniteDimensional ℝ (E ⧸ H)]
    (hd : finrank ℝ W = finrank ℝ (E ⧸ H)) :
    Disjoint H W ↔ H ⊔ W = ⊤ := by
  have he := LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (f := H.mkQ.domRestrict W) hd
  rwa [LinearMap.injective_domRestrict_iff, Submodule.ker_mkQ, disjoint_comm,
    ← LinearMap.range_eq_top, LinearMap.range_domRestrict, Submodule.map_mkQ_eq_top] at he

/-- If the images of a family span a finite-dimensional quotient, a
finite subfamily spans a complement to the kernel. -/
theorem exists_finite_complement_of_span {ι : Type*} {H : Submodule ℝ E}
    [FiniteDimensional ℝ (E ⧸ H)] {e : ι → E}
    (he : Submodule.span ℝ (range (H.mkQ ∘ e)) = ⊤) :
    ∃ s : Finset ι, IsCompl H (Submodule.span ℝ (e '' (s : Set ι))) := by
  classical
  obtain ⟨κ, a, -, ha, hli⟩ := exists_linearIndependent' ℝ (H.mkQ ∘ e)
  have : Finite κ := hli.finite
  let : Fintype κ := Fintype.ofFinite _
  have hi : LinearIndependent ℝ (e ∘ a) := LinearIndependent.of_comp H.mkQ hli
  let W := Submodule.span ℝ (range (e ∘ a))
  have : FiniteDimensional ℝ W := FiniteDimensional.span_of_finite ℝ (finite_range _)
  have hs : H ⊔ W = ⊤ := by
    rw [← Submodule.map_mkQ_eq_top, show W = _ from rfl, Submodule.map_span, ← range_comp]
    exact ha.trans he
  have hd : finrank ℝ W = finrank ℝ (E ⧸ H) := by
    have hd' := finrank_span_eq_card hli
    rw [ha, he, finrank_top] at hd'
    exact (finrank_span_eq_card hi).trans hd'.symm
  refine ⟨(finite_range a).toFinset, ?_⟩
  rw [Finite.coe_toFinset, ← range_comp]
  exact ⟨(disjoint_iff_sup_eq_top_of_finrank hd).mpr hs, codisjoint_iff.mpr hs⟩

/-- A dense set maps to a spanning set in every finite-dimensional
separated quotient. -/
theorem span_quotient_of_dense {ι : Type*} {H : Submodule ℝ E}
    [FiniteDimensional ℝ (E ⧸ H)] (hcl : IsClosed (H : Set E))
    {e : ι → E} (he : DenseRange e) :
    Submodule.span ℝ (range (H.mkQ ∘ e)) = ⊤ := by
  let : IsClosed (H : Set E) := hcl
  have hd : DenseRange (H.mkQ ∘ e) :=
    H.mkQ_surjective.denseRange.comp he H.mkQL.continuous
  let S := Submodule.span ℝ (range (H.mkQ ∘ e))
  exact Submodule.eq_top_iff'.mpr fun y ↦
    closure_minimal Submodule.subset_span S.isClosed_of_finiteDimensional (hd y)

variable {X : Type*} [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
  [CompleteSpace E] {H : X → Submodule ℝ E}

/-- A lower hemicontinuous field of closed finite-codimensional
subspaces admits a nowhere-zero selection when the quotients share
a countable spanning family and the codimension is constant on each
member of a countable closed cover. -/
theorem exists_nonzero_selection_of_countable_quotient_span {ι κ : Type*}
    [Countable ι] [Countable κ] (hi : ¬ FiniteDimensional ℝ E)
    (hH : LowerHemicontinuous fun x ↦ (H x : Set E)) (hcl : ∀ x, IsClosed (H x : Set E))
    (hfin : ∀ x, FiniteDimensional ℝ (E ⧸ H x)) {e : ι → E}
    (he : ∀ x, Submodule.span ℝ (range ((H x).mkQ ∘ e)) = ⊤)
    {s : κ → Set X} (hs : ∀ j, IsClosed (s j)) (hcover : ∀ x, ∃ j, x ∈ s j)
    {n : κ → ℕ} (hd : ∀ j x, x ∈ s j → finrank ℝ (E ⧸ H x) = n j) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ H x ∧ g x ≠ 0 := by
  let U (a : Finset ι) := Submodule.span ℝ (e '' (a : Set ι))
  have hU (a : Finset ι) : FiniteDimensional ℝ (U a) :=
    FiniteDimensional.span_of_finite ℝ (a.finite_toSet.image e)
  let I := {p : κ × Finset ι // finrank ℝ (U p.2) = n p.1}
  refine exists_nonzero_selection_of_finite_complements hH hcl hi
    (s := fun p : I ↦ s p.val.1) (fun p ↦ hs _) (W := fun p ↦ U p.val.2) (fun p ↦ hU _)
    (fun p x hx h ↦ ?_) (fun x ↦ ?_)
  · have heq := p.property.trans (hd p.val.1 x hx).symm
    exact ⟨h, codisjoint_iff.mpr ((disjoint_iff_sup_eq_top_of_finrank heq).mp h)⟩
  · obtain ⟨j, hj⟩ := hcover x
    obtain ⟨a, ha⟩ := exists_finite_complement_of_span (he x)
    have hdim : finrank ℝ (U a) = n j :=
      ((H x).quotientEquivOfIsCompl (U a) ha).finrank_eq.symm.trans (hd j x hj)
    exact ⟨⟨(j, a), hdim⟩, hj, ha⟩

/-- For separable targets the spanning-family hypothesis is automatic. -/
theorem exists_nonzero_selection_of_closed_rank_cover [SeparableSpace E] {κ : Type*}
    [Countable κ] (hi : ¬ FiniteDimensional ℝ E)
    (hH : LowerHemicontinuous fun x ↦ (H x : Set E)) (hcl : ∀ x, IsClosed (H x : Set E))
    (hfin : ∀ x, FiniteDimensional ℝ (E ⧸ H x))
    {s : κ → Set X} (hs : ∀ j, IsClosed (s j)) (hcover : ∀ x, ∃ j, x ∈ s j)
    {n : κ → ℕ} (hd : ∀ j x, x ∈ s j → finrank ℝ (E ⧸ H x) = n j) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ H x ∧ g x ≠ 0 :=
  exists_nonzero_selection_of_countable_quotient_span hi hH hcl hfin
    (fun x ↦ span_quotient_of_dense (hcl x) (denseRange_denseSeq E)) hs hcover hd

/-- A field of fixed finite codimension in a separable Banach space
has a continuous nowhere-zero selection. -/
theorem exists_nonzero_selection_of_constant_codimension [SeparableSpace E]
    (hi : ¬ FiniteDimensional ℝ E)
    (hH : LowerHemicontinuous fun x ↦ (H x : Set E)) (hcl : ∀ x, IsClosed (H x : Set E))
    (hfin : ∀ x, FiniteDimensional ℝ (E ⧸ H x))
    {n : ℕ} (hd : ∀ x, finrank ℝ (E ⧸ H x) = n) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ H x ∧ g x ≠ 0 :=
  exists_nonzero_selection_of_closed_rank_cover hi hH hcl hfin
    (s := fun _ : Unit ↦ univ) (fun _ ↦ isClosed_univ) (fun _ ↦ ⟨(), mem_univ _⟩)
    (n := fun _ ↦ n) (fun _ x _ ↦ hd x)

end TopologyByExample.Banach
