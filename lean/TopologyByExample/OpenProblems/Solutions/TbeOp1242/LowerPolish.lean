/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.LowerLocal

/-!
# Countable sups are Polish; isolated points; Lemma 5

This file continues the lower-bound part of the formalization of M. G. Charalambous,
*Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76.

* `isGδ_range_graph`: the graph of a function between metrizable spaces that is continuous
  off a countable set is a `G_δ` (the paper's Lemma 1);
* `polishSpace_tauJ`: for a countable index set `S`, the plane with `tauJ data S` is Polish,
  since `z ↦ (z, (g α z)_{α ∈ S})` embeds it onto such a graph in `ℂ × (S → ℝ)`;
* `exists_isolated_tauJ` (property (β) of Theorem 1 (v)): every countable nonempty
  `tauJ data J`-closed set has an isolated point. It is closed for some `tauJ data S` with `S`
  countable (by the countable reduction), and a countable closed subset of a Polish space is a
  Baire space covered by its singletons;
* `not_largeInductiveDimLe_zero_E` (the paper's Lemma 5): `E α` with the topology of
  `tauJ data univ` does not have `Ind ≤ 0`, by item (v) of Theorem 1 applied to
  `τ' = tauJ data {α}ᶜ`.

The paper derives the Baire property from its Propositions 1 and 2 (the class `GT`); here we
use the graph embedding directly. The arguments are written in our own words.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### Lemma 1: graphs of almost continuous functions -/

/-- **Lemma 1.** The graph of a function that is continuous at every point outside a countable
set is a `G_δ`, provided the product is perfectly normal, `X` is `T₁` and `Y` is Hausdorff. -/
theorem isGδ_range_graph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X]
    [T2Space Y] [PerfectlyNormalSpace (X × Y)] (f : X → Y) {A : Set X} (hA : A.Countable)
    (hf : ∀ x ∉ A, ContinuousAt f x) : IsGδ (range fun x ↦ (x, f x)) := by
  have heq : range (fun x ↦ (x, f x)) =
      closure (range fun x ↦ (x, f x)) ∩ ⋂ a ∈ A, ({a} ×ˢ {f a}ᶜ)ᶜ := by
    refine Subset.antisymm (fun p hp ↦ ⟨subset_closure hp, ?_⟩) ?_
    · obtain ⟨x, rfl⟩ := hp
      refine mem_iInter₂.2 fun a _ ↦ ?_
      rintro ⟨hxa, hfa⟩
      exact hfa (by simp only [mem_singleton_iff] at hxa ⊢; rw [hxa])
    · rintro ⟨x, y⟩ ⟨hcl, hA'⟩
      refine ⟨x, ?_⟩
      simp only [Prod.mk.injEq, true_and]
      by_cases hxA : x ∈ A
      · by_contra hne
        exact mem_iInter₂.1 hA' x hxA ⟨rfl, fun h ↦ hne h.symm⟩
      · by_contra hne
        obtain ⟨u, v, hu, hv, hfu, hyv, huv⟩ := t2_separation hne
        have hnhds : (f ⁻¹' u) ×ˢ v ∈ 𝓝 (x, y) :=
          prod_mem_nhds ((hf x hxA).preimage_mem_nhds (hu.mem_nhds hfu)) (hv.mem_nhds hyv)
        obtain ⟨_, ⟨h1, h2⟩, ⟨z, rfl⟩⟩ := mem_closure_iff_nhds.1 hcl _ hnhds
        exact disjoint_left.1 huv h1 h2
  rw [heq]
  refine isClosed_closure.isGδ.inter (IsGδ.biInter hA fun a _ ↦ ?_)
  have : ({a} ×ˢ {f a}ᶜ : Set (X × Y))ᶜ = ({a}ᶜ ×ˢ univ) ∪ (univ ×ˢ {f a}) := by
    ext ⟨x, y⟩
    simp only [mem_compl_iff, mem_prod, mem_singleton_iff, mem_union, mem_univ, and_true,
      true_and, not_and, not_not]
    tauto
  rw [this]
  exact (isClosed_singleton.isOpen_compl.prod isOpen_univ).isGδ.union
    (isClosed_univ.prod isClosed_singleton).isGδ

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}
variable (data : ∀ α, ThmOneData (K α) C (a α))

/-! ### Countable sups are Polish -/

/-- The graph map of the functions `g α`, `α ∈ S`. -/
def graphMap (S : Set ι) (z : ℂ) : ℂ × (S → ℝ) := (z, fun α ↦ (data α.val).g z)

/-- The topology `tauJ data S` is induced by the graph map. -/
theorem tauJ_eq_induced_graphMap (S : Set ι) :
    tauJ data S = TopologicalSpace.induced (graphMap data S) inferInstance := by
  have hR : TopologicalSpace.induced (graphMap data S) inferInstance =
      (inferInstance : TopologicalSpace ℂ) ⊓
        ⨅ α : S, TopologicalSpace.induced (data α.val).g inferInstance := by
    change TopologicalSpace.induced (graphMap data S)
      (TopologicalSpace.induced Prod.fst inferInstance ⊓
        TopologicalSpace.induced Prod.snd (⨅ α : S,
          TopologicalSpace.induced (fun h : S → ℝ ↦ h α) inferInstance)) = _
    rw [induced_inf, induced_compose, induced_compose, induced_iInf]
    simp_rw [induced_compose]
    rw [show Prod.fst ∘ graphMap data S = id from rfl, induced_id]
    rfl
  rw [hR]
  refine le_antisymm (le_inf (tauJ_le data S) (le_iInf fun α ↦ ?_)) (le_inf inf_le_left
    (le_iInf₂ fun α hα ↦ le_inf inf_le_left (inf_le_right.trans
      (iInf_le (fun β : S ↦ TopologicalSpace.induced (data β.val).g inferInstance) ⟨α, hα⟩))))
  exact (tauJ_le_sigma data α.property).trans inf_le_right

/-- **Countable sups are Polish.** For countable `S`, the plane with `tauJ data S` is a Polish
space. -/
theorem polishSpace_tauJ {S : Set ι} (hS : S.Countable) : PolishSpace (TauSp data S) := by
  have : Countable S := hS.to_subtype
  let e : TauSp data S → ℂ × (S → ℝ) := graphMap data S
  have he : IsEmbedding e := by
    refine ⟨⟨tauJ_eq_induced_graphMap data S⟩, fun z w h ↦ ?_⟩
    exact congrArg Prod.fst h
  have hG : IsGδ (range e) := by
    refine isGδ_range_graph (fun z (α : S) ↦ (data α.val).g z)
      (hS.biUnion fun α _ ↦ (data α).D_countable) fun z hz ↦ ?_
    refine continuousAt_pi.2 fun α ↦ (data α.val).g_contAt z fun h ↦ hz ?_
    exact mem_iUnion₂.2 ⟨α.val, α.property, h⟩
  have : PolishSpace (range e) := hG.polishSpace
  exact he.toHomeomorph.isClosedEmbedding.polishSpace

/-! ### Property (β) -/

/-- In a Polish space every countable nonempty closed set has an isolated point. -/
theorem exists_isolated_of_polish {X : Type*} [TopologicalSpace X] [PolishSpace X] {F : Set X}
    (hFc : F.Countable) (hne : F.Nonempty) (hcl : IsClosed F) :
    ∃ x ∈ F, ∃ U : Set X, IsOpen U ∧ U ∩ F = {x} := by
  have : PolishSpace F := hcl.polishSpace
  have : Countable F := hFc.to_subtype
  have : Nonempty F := hne.to_subtype
  obtain ⟨x, hx⟩ := nonempty_interior_of_iUnion_of_closed (f := fun x : F ↦ ({x} : Set F))
    (fun _ ↦ isClosed_singleton) (iUnion_of_singleton F)
  have hint : interior ({x} : Set F) = {x} :=
    Subset.antisymm interior_subset (singleton_subset_iff.2 (by
      obtain ⟨y, hy⟩ := hx
      rwa [mem_singleton_iff.1 (interior_subset hy)] at hy))
  have hopen : IsOpen ({x} : Set F) := hint ▸ isOpen_interior
  obtain ⟨U, hU, hUx⟩ := isOpen_induced_iff.1 hopen
  refine ⟨x.val, x.property, U, hU, Subset.antisymm ?_ ?_⟩
  · rintro z ⟨hzU, hzF⟩
    have : (⟨z, hzF⟩ : F) ∈ ({x} : Set F) := hUx ▸ hzU
    rw [mem_singleton_iff] at this ⊢
    exact congrArg Subtype.val this
  · rintro z rfl
    have : x ∈ Subtype.val ⁻¹' U := hUx ▸ mem_singleton x
    exact ⟨this, x.property⟩

/-- **L3 (β).** Every countable nonempty `tauJ data J`-closed set has an isolated point. -/
theorem exists_isolated_tauJ {J : Set ι} {F : Set ℂ} (hFc : F.Countable) (hne : F.Nonempty)
    (hcl : IsClosed[tauJ data J] F) :
    ∃ x ∈ F, ∃ U : Set ℂ, IsOpen[tauJ data J] U ∧ U ∩ F = {x} := by
  obtain ⟨S, hSJ, hSc, hSo⟩ := exists_countable_isOpen_tauJ data
    (@IsClosed.isOpen_compl ℂ (tauJ data J) _ hcl)
  have := polishSpace_tauJ data hSc
  have hclS : IsClosed (X := TauSp data S) F := ⟨hSo⟩
  obtain ⟨x, hxF, U, hU, hUF⟩ := exists_isolated_of_polish (X := TauSp data S) hFc hne hclS
  exact ⟨x, hxF, U, isOpen_tauJ_mono data hSJ hU, hUF⟩

/-! ### Lemma 5 -/

/-- **L6 (Lemma 5).** `E α`, with the subspace topology of `tauJ data univ`, does not have
large inductive dimension `0`. -/
theorem not_largeInductiveDimLe_zero_E (hF : FamilyHyp K a) (α : ι) :
    ¬ @LargeInductiveDimLe 0 (data α).E
      (@instTopologicalSpaceSubtype ℂ (· ∈ (data α).E) (tauJ data univ)) := by
  have h := (data α).essential (tauJ data {α}ᶜ)
    (tauJ_le data _)
    (completelyNormalSpace_tauJ_prod data _) (fun x hx ↦ tendsto_seq_tauJ_compl data hF hx)
    (fun S hSc hne hcl ↦ exists_isolated_tauJ data hSc hne hcl)
  rwa [← tauJ_univ_eq] at h

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
