/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Disk
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# Countable dimension of the split disk

Restrict the base and the free directions to zero-dimensional sets. Retaining
the base and just one angular coordinate gives a metrizable subspace with
a zero-dimensional closed fibre and a zero-dimensional complement. By the
closed sum theorem this subspace has a clopen base. Its clopens pull back to
refine all sector neighbourhoods at the chosen centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwinCone

open FilippovDiskConstructions PolishSpaces

private def graph (B : Set ℂ) (A : Set S1) (p : ℂ) : Set (ℂ × S1) :=
  {z | z.1 ∈ B ∧ (z.1 = p → z.2 ∈ A) ∧ ∀ h : z.1 ≠ p, z.2 = unitDir p z.1 h}

private def fibre {B : Set ℂ} {A : Set S1} {p : ℂ} : Set (graph B A p) :=
  {z | z.val.1 = p}

variable {B : Set ℂ} {A : Set S1} {p : ℂ}

private theorem zero_fibre (ha : ZeroDimensionalSpace A) :
    ZeroDimensionalSpace (fibre (B := B) (A := A) (p := p)) := by
  let F := fibre (B := B) (A := A) (p := p)
  let f : F → A := fun z ↦ ⟨z.val.val.2, z.val.property.2.1 z.property⟩
  let g : A → ℂ × S1 := fun u ↦ (p, u.val)
  have hf : Continuous f := (continuous_snd.comp
    (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
  have hg : Continuous g := continuous_const.prodMk continuous_subtypeVal
  have he : g ∘ f = fun z : F ↦ z.val.val :=
    funext fun z ↦ Prod.ext (show p = z.val.val.1 from z.property.symm) rfl
  have hi : IsInducing (g ∘ f) := by
    rw [he]
    exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact (hi.of_comp hf hg).hasSmallInductiveDimensionLT ha

private theorem zero_off (hb : ZeroDimensionalSpace B) {U : Set (graph B A p)}
    (hu : U ⊆ fibreᶜ) : ZeroDimensionalSpace U := by
  let P := {x : B | x.val ≠ p}
  let f : U → P := fun z ↦ ⟨⟨z.val.val.1, z.val.property.1⟩, hu z.property⟩
  let g : P → ℂ × S1 := fun x ↦ (x.val.val, unitDir p x.val.val x.property)
  have hf : Continuous f := ((continuous_fst.comp
    (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _).subtype_mk _
  have h₁ : Continuous fun x : P ↦ x.val.val := continuous_subtypeVal.comp continuous_subtypeVal
  have h₂ := h₁.sub (continuous_const (y := p))
  have hg : Continuous g := h₁.prodMk ((h₂.div (Complex.continuous_ofReal.comp h₂.norm)
    fun x ↦ Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr
      (sub_ne_zero.mpr x.property))).subtype_mk _)
  have he : g ∘ f = fun z : U ↦ z.val.val :=
    funext fun z ↦ Prod.ext rfl (z.val.property.2.2 (hu z.property)).symm
  have hi : IsInducing (g ∘ f) := by
    rw [he]
    exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact (hi.of_comp hf hg).hasSmallInductiveDimensionLT
    (IsInducing.subtypeVal.hasSmallInductiveDimensionLT hb)

private theorem zero_graph (hb : ZeroDimensionalSpace B) (ha : ZeroDimensionalSpace A) :
    ZeroDimensionalSpace (graph B A p) := by
  let F := fibre (B := B) (A := A) (p := p)
  have hc : IsClosed F :=
    isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  obtain ⟨V, hv, he⟩ := hc.isGδ.eq_iInter_nat
  apply zeroDimensionalSpace_of_countable_isClosed_union (consSet F (fun n ↦ (V n)ᶜ))
  · rintro (_ | n)
    · exact hc
    · exact (hv n).isClosed_compl
  · rw [iUnion_consSet, ← compl_iInter, ← he, union_compl_self]
  · apply zeroDimensionalSpace_consSet (zero_fibre ha)
    intro n
    exact zero_off hb (compl_subset_compl.mpr (he.subset.trans (iInter_subset V n)))

private def piece (L B : Set ℂ) (A : Set S1) : Set (FilippovSet L) :=
  {z | z.val.1.val ∈ B ∧ ∀ p : L, z.val.1.val = p.val → z.val.2 p ∈ A}

private theorem zero_piece {L : Set ℂ} (hb : ZeroDimensionalSpace B)
    (ha : ZeroDimensionalSpace A) : ZeroDimensionalSpace (piece L B A) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  intro z U hz hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨hoff, hon⟩ := exists_basic_nbhd_subset hw (show z.val ∈ W from hz)
  by_cases h : z.val.val.1.val ∈ L
  · let a : L := ⟨_, h⟩
    obtain ⟨V, r, hv, hzv, hr, hsub⟩ := hon a rfl
    let f : piece L B A → graph B A a.val := fun w ↦
      ⟨(w.val.val.1.val, w.val.val.2 a), w.property.1, w.property.2 a,
        coord_eq_unitDir w.val a⟩
    have hf : Continuous f :=
      ((continuous_subtypeVal.comp (continuous_proj.comp continuous_subtypeVal)).prodMk
        ((continuous_apply a).comp (continuous_snd.comp
          (continuous_subtypeVal.comp continuous_subtypeVal)))).subtype_mk _
    let T := (Subtype.val : graph B A a.val → ℂ × S1) ⁻¹' (Metric.ball a.val r ×ˢ V)
    have ht : IsOpen T := (Metric.isOpen_ball.prod hv).preimage continuous_subtypeVal
    have : ZeroDimensionalSpace (graph B A a.val) := zero_graph hb ha
    obtain ⟨C, hc, hzc, hs⟩ := exists_isClopen_mem_of_isOpen ht
      (show f z ∈ T from ⟨Metric.mem_ball_self hr, hzv⟩)
    exact ⟨f ⁻¹' C, hc.preimage hf, hzc, fun _ hy ↦ hsub (hs hy)⟩
  · obtain ⟨r, hr, hsub⟩ := hoff h
    let f : piece L B A → B := fun w ↦ ⟨w.val.val.1.val, w.property.1⟩
    have hf : Continuous f :=
      (continuous_subtypeVal.comp (continuous_proj.comp continuous_subtypeVal)).subtype_mk _
    let T := (Subtype.val : B → ℂ) ⁻¹' Metric.ball z.val.val.1.val r
    have ht : IsOpen T := Metric.isOpen_ball.preimage continuous_subtypeVal
    obtain ⟨C, hc, hzc, hs⟩ := exists_isClopen_mem_of_isOpen ht
      (show f z ∈ T from Metric.mem_ball_self hr)
    exact ⟨f ⁻¹' C, hc.preimage hf, hzc, fun _ hy ↦ hsub (hs hy)⟩

/-- The Filippov disk is countable-dimensional for an arbitrary set of split points. -/
theorem filippovCountable (L : Set ℂ) : CountableDimensionalSpace (FilippovSet L) := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace ℂ :=
    (Homeomorph.countableDimensionalSpace_iff Complex.equivRealProdCLM.toHomeomorph).mpr
      prod_countableDimensional
  have : CountableDimensionalSpace S1 :=
    countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  obtain ⟨U, hu, hzu⟩ := CountableDimensionalSpace.out (X := ℂ)
  obtain ⟨V, hv, hzv⟩ := CountableDimensionalSpace.out (X := S1)
  refine ⟨fun n ↦ piece L (U (Nat.unpair n).1) (V (Nat.unpair n).2), ?_,
    fun _ ↦ zero_piece (hzu _) (hzv _)⟩
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ z.val.1.val)
  have hex : ∃ n, ∀ p : L, z.val.1.val = p.val → z.val.2 p ∈ V n := by
    by_cases h : z.val.1.val ∈ L
    · let a : L := ⟨_, h⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (z.val.2 a))
      exact ⟨n, fun p hp ↦ (show a = p from Subtype.ext hp) ▸ hn⟩
    · exact ⟨0, fun p hp ↦ (h (hp.symm ▸ p.property)).elim⟩
  obtain ⟨n, hn⟩ := hex
  refine mem_iUnion.mpr ⟨Nat.pair m n, ?_⟩
  rw [Nat.unpair_pair]
  exact ⟨hm, hn⟩

/-- Splitting the punctured open disk preserves countable dimension. -/
theorem diskCountable : CountableDimensionalSpace Disk := filippovCountable centres

end TopologyByExample.TwinCone
