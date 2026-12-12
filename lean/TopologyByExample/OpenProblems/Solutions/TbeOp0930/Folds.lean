/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Folding maps on hereditarily indecomposable continua

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

variable {X : Type*} [TopologicalSpace X]

/-- The hereditary indecomposability predicate gives the nesting condition for
compact connected sets, including singletons. -/
theorem nested_of_hi (h : IsHereditarilyIndecomposable X) : HasNestedSubcontinua X := by
  have := h.1.2.2.2
  intro A B hA hAc hB hBc hmeet
  by_contra! hn
  obtain ⟨a, ha, ha'⟩ := not_subset.mp hn.1
  obtain ⟨b, hb, hb'⟩ := not_subset.mp hn.2
  let K := A ∪ B
  have hK : IsCompact K := hA.union hB
  have hcon : IsConnected K :=
    (show IsConnected A from ⟨⟨a, ha⟩, hAc⟩).union hmeet ⟨⟨b, hb⟩, hBc⟩
  have hnon : K.Nontrivial :=
    ⟨a, Or.inl ha, b, Or.inr hb, fun he ↦ ha' (he ▸ hb)⟩
  obtain ⟨hc, hind⟩ := h.2 K hK hcon hnon
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hi := hK.isClosed.isClosedEmbedding_subtypeVal
  refine hind ⟨hc, Subtype.val ⁻¹' A, Subtype.val ⁻¹' B,
    (hA.isClosed.preimage continuous_subtypeVal).isCompact,
    IsConnected.preimage_of_isClosedMap ⟨⟨a, ha⟩, hAc⟩ Subtype.val_injective hi.isClosedMap
      (fun x hx ↦ ⟨⟨x, Or.inl hx⟩, rfl⟩), ?_,
    (hB.isClosed.preimage continuous_subtypeVal).isCompact,
    IsConnected.preimage_of_isClosedMap ⟨⟨b, hb⟩, hBc⟩ Subtype.val_injective hi.isClosedMap
      (fun x hx ↦ ⟨⟨x, Or.inr hx⟩, rfl⟩), ?_, ?_⟩
  · exact fun he ↦ hb' (show (⟨b, Or.inr hb⟩ : K) ∈ Subtype.val ⁻¹' A by rw [he]; trivial)
  · exact fun he ↦ ha' (show (⟨a, Or.inl ha⟩ : K) ∈ Subtype.val ⁻¹' B by rw [he]; trivial)
  · exact eq_univ_of_forall fun x ↦ x.property

variable [CompactSpace X] [T2Space X]

/-- The union in `X` of the components of `E` meeting `C`. -/
private def saturation (E C : Set X) : Set X :=
  (Subtype.val : E → X) '' (ConnectedComponents.mk ⁻¹'
    (ConnectedComponents.mk '' ((Subtype.val : E → X) ⁻¹' C)))

private theorem saturation_closed {E C : Set X} (hE : IsClosed E) (hC : IsClosed C) :
    IsClosed (saturation E C) := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  have hc := ConnectedComponents.continuous_coe (α := E)
  exact hE.isClosedEmbedding_subtypeVal.isClosedMap _
    (((hC.preimage continuous_subtypeVal).isCompact.image hc).isClosed.preimage hc)

omit [T2Space X] in
private theorem continuum_of_mem_saturation {E C : Set X} (hE : IsClosed E)
    {x : X} (hx : x ∈ saturation E C) :
    ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ x ∈ K ∧ K ⊆ E ∧ (K ∩ C).Nonempty := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  obtain ⟨z, ⟨y, hy, he⟩, rfl⟩ := hx
  refine ⟨Subtype.val '' connectedComponent z,
    isClosed_connectedComponent.isCompact.image continuous_subtypeVal,
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn,
    mem_image_of_mem _ mem_connectedComponent, ?_, y.val, ?_, hy⟩
  · rintro _ ⟨w, _, rfl⟩
    exact w.property
  · rw [← ConnectedComponents.coe_eq_coe.mp he]
    exact mem_image_of_mem _ mem_connectedComponent

private theorem expand_saturation {E C U : Set X} (hE : IsClosed E) (hC : IsClosed C)
    (hCE : C ⊆ E) (hU : IsOpen U) (hs : saturation E C ⊆ U) :
    ∃ A : Set X, IsClosed A ∧ C ⊆ A ∧ A ⊆ E ∧ A ⊆ U ∧ frontier A ⊆ frontier E := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  let v : E → X := Subtype.val
  have hc := ConnectedComponents.continuous_coe (α := E)
  have hd : ConnectedComponents.mk '' (v ⁻¹' C) ⊆ (ConnectedComponents.mk '' (v ⁻¹' Uᶜ))ᶜ := by
    intro t ht
    rintro ⟨z, hz, rfl⟩
    exact hz (hs ⟨z, ht, rfl⟩)
  obtain ⟨W, hW, hCW, hWU⟩ := exists_clopen_of_closed_subset_open
    ((hC.preimage continuous_subtypeVal).isCompact.image hc).isClosed
    ((hU.isClosed_compl.preimage continuous_subtypeVal).isCompact.image hc).isClosed.isOpen_compl hd
  let D : Set E := ConnectedComponents.mk ⁻¹' W
  have hD : IsClopen D := hW.preimage hc
  have hi := hE.isClosedEmbedding_subtypeVal.isClosedMap
  have hA := hi D hD.isClosed
  refine ⟨v '' D, hA, fun x hx ↦ ⟨⟨x, hCE hx⟩, hCW ⟨⟨x, hCE hx⟩, hx, rfl⟩, rfl⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨z, _, rfl⟩
    exact z.property
  · rintro _ ⟨z, hz, rfl⟩
    by_contra h
    exact hWU hz ⟨z, h, rfl⟩
  · rw [hA.frontier_eq, hE.frontier_eq]
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    refine ⟨z.property, fun he ↦ hn ?_⟩
    have ho := isOpen_interior (s := E) |>.inter (hi Dᶜ hD.compl.isClosed).isOpen_compl
    refine interior_maximal ?_ ho ?_
    · rintro x ⟨hx, hxn⟩
      refine ⟨⟨x, interior_subset hx⟩, ?_, rfl⟩
      exact of_not_not fun h ↦ hxn ⟨⟨x, interior_subset hx⟩, h, rfl⟩
    · exact ⟨he, fun ⟨y, hy, heq⟩ ↦ hy (Subtype.val_injective heq ▸ hz)⟩

private theorem disjoint_expansions (hn : HasNestedSubcontinua X)
    {E F C D : Set X} (hE : IsClosed E) (hF : IsClosed F) (hC : IsClosed C) (hD : IsClosed D)
    (hCE : C ⊆ E) (hDF : D ⊆ F) (hCF : Disjoint C F) (hDE : Disjoint D E) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧ C ⊆ A ∧ D ⊆ B ∧
      A ⊆ E ∧ B ⊆ F ∧ frontier A ⊆ frontier E ∧ frontier B ⊆ frontier F := by
  have hs : Disjoint (saturation E C) (saturation F D) := by
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨K, hk, hkc, hxk, hke, a, ha, hac⟩ := continuum_of_mem_saturation hE hx
    obtain ⟨L, hl, hlc, hxl, hlf, b, hb, hbd⟩ := continuum_of_mem_saturation hF hy
    rcases hn K L hk hkc hl hlc ⟨x, hxk, hxl⟩ with h | h
    · exact hCF.notMem_of_mem_left hac (hlf (h ha))
    · exact hDE.notMem_of_mem_left hbd (hke (h hb))
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := normal_separation
    (saturation_closed hE hC) (saturation_closed hF hD) hs
  obtain ⟨A, hA, hca, hae, hau, hfa⟩ := expand_saturation hE hC hCE hU hu
  obtain ⟨B, hB, hdb, hbf, hbv, hfb⟩ := expand_saturation hF hD hDF hV hv
  exact ⟨A, B, hA, hB, hd.mono hau hbv, hca, hdb, hae, hbf, hfa, hfb⟩

/-- To pass a fold whose upper and lower turning values are `c` and `d`,
mark the two outer regions and move the real coordinate by at most `δ`.
On the two boundaries this adjusted coordinate requests the appropriate endpoint. -/
theorem fold_regions (hn : HasNestedSubcontinua X) {f : X → ℝ} (hf : Continuous f)
    {d c δ : ℝ} (hδ : 0 < δ) (hgap : d + δ < c - δ) :
    ∃ (A B : Set X) (p : X → ℝ), IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      Continuous p ∧ (∀ x, |p x - f x| ≤ δ) ∧
      (∀ x, f x ≤ d → x ∈ A ∧ p x ≤ f x) ∧ (∀ x, c ≤ f x → x ∈ B ∧ f x ≤ p x) ∧
      (∀ x ∈ A, f x ≤ c) ∧ (∀ x ∈ B, d ≤ f x) ∧
      (∀ x ∈ frontier A, c ≤ p x) ∧ (∀ x ∈ frontier B, p x ≤ d) := by
  let E := {x | f x ≤ c - δ}
  let F := {x | d + δ ≤ f x}
  have he : IsClosed E := isClosed_le hf continuous_const
  have hh : IsClosed F := isClosed_le continuous_const hf
  have hc : IsClosed {x | f x ≤ d} := isClosed_le hf continuous_const
  have hd : IsClosed {x | c ≤ f x} := isClosed_le continuous_const hf
  obtain ⟨A, B, hA, hB, hdj, hca, hdb, hae, hbf, hfa, hfb⟩ :=
    disjoint_expansions hn he hh hc hd
      (fun x hx ↦ le_trans hx (by linarith : d ≤ c - δ))
      (fun x hx ↦ le_trans (by linarith : d + δ ≤ c) hx)
      (disjoint_left.mpr fun x hx hy ↦
        not_lt_of_ge hx (lt_of_lt_of_le (lt_add_of_pos_right _ hδ) hy))
      (disjoint_left.mpr fun x hx hy ↦ not_lt_of_ge hx (lt_of_le_of_lt hy (sub_lt_self _ hδ)))
  obtain ⟨u, hu, hv, hw⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_le hf (continuous_const (y := d + δ)))
    (isClosed_le (continuous_const (y := c - δ)) hf)
    (disjoint_left.mpr fun x hx hy ↦ not_le_of_gt hgap (le_trans hy hx))
  let p := fun x ↦ f x + (2 * u x - 1) * δ
  have hlo (x) (hx : f x ≤ d + δ) : p x = f x - δ := by
    have h : u x = 0 := hu hx
    dsimp [p]
    rw [h]
    ring
  have hhi (x) (hx : c - δ ≤ f x) : p x = f x + δ := by
    have h : u x = 1 := hv hx
    dsimp [p]
    rw [h]
    ring
  refine ⟨A, B, p, hA, hB, hdj, by unfold p; fun_prop, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    dsimp [p]
    rw [abs_le]
    constructor <;> nlinarith [(hw x).1, (hw x).2]
  · intro x hx
    exact ⟨hca hx, (hlo x (by linarith)).le.trans (sub_le_self _ hδ.le)⟩
  · intro x hx
    exact ⟨hdb hx, (le_add_of_nonneg_right hδ.le).trans (hhi x (by linarith)).ge⟩
  · exact fun x hx ↦ (show f x ≤ c - δ from hae hx).trans (sub_le_self _ hδ.le)
  · exact fun x hx ↦ (le_add_of_nonneg_right hδ.le).trans (hbf hx)
  · intro x hx
    have hx' : c - δ ≤ f x := by
      by_contra! h
      exact (hfa hx).2 (interior_maximal (fun _ hy ↦ le_of_lt hy)
        (isOpen_lt hf continuous_const) h)
    rw [hhi x hx']
    linarith
  · intro x hx
    have hx' : f x ≤ d + δ := by
      by_contra! h
      exact (hfb hx).2 (interior_maximal (fun _ hy ↦ le_of_lt hy)
        (isOpen_lt continuous_const hf) h)
    rw [hlo x hx']
    linarith

end TopologyByExample.OpenProblems.Bellamy
