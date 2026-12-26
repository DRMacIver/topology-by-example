/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups

/-!
# Small inductive dimension of compact Hausdorff spaces

We collect elementary facts: finite closed unions of zero-dimensional sets, open sets that separate
disjoint closed sets and have a boundary covered by finitely many closed sets of smaller dimension,
products with a zero-dimensional factor, and unions of two closed sets of dimension at most one with
a zero-dimensional intersection.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SmallInd

open Solutions.TbeOp1242 TierS.Op0081

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Bounds on the small inductive dimension pass to smaller subsets. -/
theorem mono_set {n : ℕ} {S T : Set X} (h : S ⊆ T) (hT : SmallInductiveDimLe n T) :
    SmallInductiveDimLe n S :=
  smallInductiveDimLe_of_embedding (IsEmbedding.inclusion h) hT

/-- A closed set covered by countably many closed zero-dimensional sets is zero-dimensional. -/
theorem zero_of_subset_iUnion [CompactSpace X] [T2Space X] {ι : Type} [Countable ι] {S : Set X}
    (hS : IsClosed S) (F : ι → Set X) (hF : ∀ i, IsClosed (F i)) (hSF : S ⊆ ⋃ i, F i)
    (h0 : ∀ i, SmallInductiveDimLe 0 (F i)) : SmallInductiveDimLe 0 S := by
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  refine smallInductiveDimLe_zero_iff.2 (zeroDimensionalSpace_of_iUnion_closed_countable
    (fun i ↦ ((↑) : S → X) ⁻¹' F i) (fun i ↦ (hF i).preimage continuous_subtypeVal) ?_ fun i ↦ ?_)
  · rw [← preimage_iUnion]
    exact eq_univ_of_forall fun x ↦ hSF x.property
  · refine smallInductiveDimLe_zero_iff.1 ((smallInductiveDimLe_subspace_iff S _).2 ?_)
    exact mono_set (image_preimage_subset _ _) (h0 i)

/-- In a compact Hausdorff space disjoint closed sets are separated by an open set whose boundary
is covered by finitely many closed sets of smaller dimension. -/
theorem exists_separation [CompactSpace X] [T2Space X] {n : ℕ} (h : SmallInductiveDimLe (n + 1) X)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ Disjoint (closure V) B ∧
      ∃ t : Finset X, ∃ K : X → Set X, (∀ x, IsClosed (K x)) ∧ frontier V ⊆ ⋃ x ∈ t, K x ∧
        ∀ x ∈ t, SmallInductiveDimLe n (K x) := by
  classical
  have key : ∀ x : X, ∃ W : Set X, IsOpen W ∧ (x ∈ A → x ∈ W ∧ Disjoint (closure W) B ∧
      SmallInductiveDimLe n (frontier W)) := by
    intro x
    by_cases hx : x ∈ A
    · obtain ⟨U, hU, hUc, hUB⟩ := exists_mem_nhds_isClosed_subset
        (hB.isOpen_compl.mem_nhds (disjoint_left.1 hAB hx))
      obtain ⟨W, hW, hxW, hWU, hf⟩ := h x (interior U) isOpen_interior
        (mem_interior_iff_mem_nhds.2 hU)
      refine ⟨W, hW, fun _ ↦ ⟨hxW, ?_, hf⟩⟩
      exact disjoint_left.2 fun y hy ↦
        hUB (closure_minimal (hWU.trans interior_subset) hUc hy)
    · exact ⟨∅, isOpen_empty, fun h ↦ (hx h).elim⟩
  choose W hW hW' using key
  obtain ⟨t, htA, hAt⟩ := hA.isCompact.elim_nhds_subcover W fun x hx ↦
    (hW x).mem_nhds (hW' x hx).1
  refine ⟨⋃ x ∈ t, W x, isOpen_biUnion fun x _ ↦ hW x, hAt, ?_, t, fun x ↦ frontier (W x),
    fun x ↦ isClosed_frontier, ?_, fun x hx ↦ (hW' x (htA x hx)).2.2⟩
  · rw [t.closure_biUnion]
    simp only [disjoint_iUnion_left]
    exact fun x hx ↦ (hW' x (htA x hx)).2.1
  · rintro y ⟨hy, hy'⟩
    rw [t.closure_biUnion] at hy
    simp only [mem_iUnion] at hy ⊢
    obtain ⟨x, hx, hyx⟩ := hy
    refine ⟨x, hx, hyx, fun h ↦ hy' ?_⟩
    have hsub : W x ⊆ ⋃ x ∈ t, W x := subset_biUnion_of_mem (u := W) hx
    exact interior_mono hsub h

/-- The separation by an open set with zero-dimensional boundary, inside a closed subset of
dimension at most one. -/
theorem exists_separation_in [CompactSpace X] [T2Space X] {F : Set X} (hF : IsClosed F)
    (h : SmallInductiveDimLe 1 F) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAF : A ⊆ F) (hAB : Disjoint A B) :
    ∃ W ⊆ F, IsClosed (F \ W) ∧ A ⊆ W ∧ Disjoint (closure W) B ∧ IsClosed (closure W \ W) ∧
      SmallInductiveDimLe 0 (closure W \ W : Set X) := by
  have : CompactSpace F := isCompact_iff_compactSpace.1 hF.isCompact
  obtain ⟨V, hV, hAV, hVB, t, K, hK, hVK, hK0⟩ := exists_separation h
    (hA.preimage (continuous_subtypeVal (p := (· ∈ F)))) (hB.preimage continuous_subtypeVal)
    (hAB.preimage _)
  have he := hF.isClosedEmbedding_subtypeVal
  have hcl : closure ((↑) '' V : Set X) = (↑) '' closure V := (he.closure_image_eq V)
  have hd : closure ((↑) '' V : Set X) \ (↑) '' V = (↑) '' (closure V \ V) := by
    rw [hcl, image_sdiff Subtype.val_injective]
  have hfr : closure V \ V = frontier V := by rw [frontier, hV.interior_eq]
  refine ⟨(↑) '' V, Subtype.coe_image_subset _ _, ?_, fun x hx ↦ ⟨⟨x, hAF hx⟩, hAV hx, rfl⟩,
    ?_, ?_, ?_⟩
  · have : F \ (↑) '' V = (↑) '' Vᶜ := by
      rw [compl_eq_univ_sdiff, image_sdiff Subtype.val_injective, image_univ, Subtype.range_coe]
    rw [this]
    exact he.isClosedMap _ hV.isClosed_compl
  · rw [hcl]
    rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ hB
    exact disjoint_left.1 hVB hx hB
  · rw [hd, hfr]
    exact he.isClosedMap _ isClosed_frontier
  · rw [hd, hfr]
    refine (smallInductiveDimLe_subspace_iff F _).1 ?_
    refine zero_of_subset_iUnion isClosed_frontier (fun x : t ↦ K x) (fun x ↦ hK x) ?_
      fun x ↦ hK0 x x.property
    rwa [iUnion_subtype]

/-- The union of two closed sets of dimension at most one with a zero-dimensional intersection has
dimension at most one. -/
theorem one_of_union [CompactSpace X] [T2Space X] {F₁ F₂ : Set X} (h₁ : IsClosed F₁)
    (h₂ : IsClosed F₂) (hc : F₁ ∪ F₂ = univ) (hd₁ : SmallInductiveDimLe 1 F₁)
    (hd₂ : SmallInductiveDimLe 1 F₂) (h0 : SmallInductiveDimLe 0 (F₁ ∩ F₂ : Set X)) :
    SmallInductiveDimLe 1 X := by
  intro x U hU hx
  obtain ⟨Z, hZ, hZc, hZU, hxZ⟩ : ∃ Z ⊆ F₁ ∩ F₂, IsClosed Z ∧ Z ⊆ U ∧
      IsClosed ((F₁ ∩ F₂) \ Z) ∧ (x ∈ F₁ ∩ F₂ → x ∈ Z) := by
    by_cases hx0 : x ∈ F₁ ∩ F₂
    · obtain ⟨C, hC, hxC, hCU, hfr⟩ := h0 ⟨x, hx0⟩ _ (hU.preimage continuous_subtypeVal) hx
      have hcl := isClopen_of_frontier_eq_empty hC hfr
      have he := (h₁.inter h₂).isClosedEmbedding_subtypeVal
      refine ⟨(↑) '' C, Subtype.coe_image_subset _ _, he.isClosedMap _ hcl.1, ?_, ?_,
        fun _ ↦ ⟨_, hxC, rfl⟩⟩
      · rintro _ ⟨y, hy, rfl⟩
        exact hCU hy
      · have : (F₁ ∩ F₂) \ (↑) '' C = (↑) '' Cᶜ := by
          rw [compl_eq_univ_sdiff, image_sdiff Subtype.val_injective, image_univ,
            Subtype.range_coe]
        rw [this]
        exact he.isClosedMap _ hcl.2.isClosed_compl
    · exact ⟨∅, empty_subset _, isClosed_empty, empty_subset _,
        by simpa using h₁.inter h₂, fun h ↦ (hx0 h).elim⟩
  obtain ⟨hZd, hxZ⟩ := hxZ
  have sep : ∀ F G : Set X, IsClosed F → F₁ ∩ F₂ = F ∩ G → SmallInductiveDimLe 1 F →
      (x ∈ G ∨ x ∈ F) →
      ∃ W ⊆ F, IsClosed (F \ W) ∧ Z ∪ ({x} ∩ F) ⊆ W ∧
        Disjoint (closure W) (((F₁ ∩ F₂) \ Z) ∪ (F \ U)) ∧ IsClosed (closure W \ W) ∧
        SmallInductiveDimLe 0 (closure W \ W : Set X) := by
    intro F G hF hFG hd hxGF
    refine exists_separation_in hF hd (hZc.union (isClosed_singleton.inter hF))
      (hZd.union (hF.sdiff hU)) (union_subset ?_ inter_subset_right) ?_
    · exact (hZ.trans hFG.subset).trans inter_subset_left
    · rw [disjoint_left]
      rintro y (hy | ⟨rfl, hyF⟩) (hy' | hy')
      · exact hy'.2 hy
      · exact hy'.2 (hZU hy)
      · exact hy'.2 (hxZ hy'.1)
      · exact hy'.2 hx
  have hx12 : x ∈ F₁ ∪ F₂ := hc ▸ mem_univ x
  obtain ⟨W₁, hW₁, hW₁c, hA₁, hB₁, hD₁, hD₁0⟩ := sep F₁ F₂ h₁ rfl hd₁ hx12.symm
  obtain ⟨W₂, hW₂, hW₂c, hA₂, hB₂, hD₂, hD₂0⟩ := sep F₂ F₁ h₂ (inter_comm _ _) hd₂ hx12
  have hVo : IsOpen ((F₁ \ W₁ ∪ F₂ \ W₂)ᶜ) := (hW₁c.union hW₂c).isOpen_compl
  have hV : (F₁ \ W₁ ∪ F₂ \ W₂)ᶜ ⊆ W₁ ∪ W₂ := by
    intro y hy
    rcases (hc ▸ mem_univ y : y ∈ F₁ ∪ F₂) with h | h
    · exact Or.inl (by_contra fun h' ↦ hy (Or.inl ⟨h, h'⟩))
    · exact Or.inr (by_contra fun h' ↦ hy (Or.inr ⟨h, h'⟩))
  refine ⟨(F₁ \ W₁ ∪ F₂ \ W₂)ᶜ, hVo, ?_, ?_, ?_⟩
  · rintro (⟨h, h'⟩ | ⟨h, h'⟩)
    · exact h' (hA₁ (Or.inr ⟨rfl, h⟩))
    · exact h' (hA₂ (Or.inr ⟨rfl, h⟩))
  · intro y hy
    by_contra hyU
    rcases hV hy with h | h
    · exact disjoint_left.1 hB₁ (subset_closure h) (Or.inr ⟨hW₁ h, hyU⟩)
    · exact disjoint_left.1 hB₂ (subset_closure h) (Or.inr ⟨hW₂ h, hyU⟩)
  · refine zero_of_subset_iUnion (ι := Bool) isClosed_frontier
      (fun b ↦ cond b (closure W₁ \ W₁) (closure W₂ \ W₂)) (by rintro (_ | _) <;> assumption) ?_
      (by rintro (_ | _) <;> assumption)
    rintro y ⟨hy, hy'⟩
    rw [hVo.interior_eq, notMem_compl_iff] at hy'
    have hy2 := closure_mono hV hy
    rw [closure_union] at hy2
    have hcl₁ : closure W₁ ⊆ F₁ := closure_minimal hW₁ h₁
    have hcl₂ : closure W₂ ⊆ F₂ := closure_minimal hW₂ h₂
    rw [mem_iUnion]
    rcases hy' with ⟨h, h'⟩ | ⟨h, h'⟩
    · refine ⟨true, ?_, h'⟩
      refine hy2.resolve_right fun h2 ↦ ?_
      exact disjoint_left.1 hB₂ h2 (Or.inl ⟨⟨h, hcl₂ h2⟩, fun hz ↦ h' (hA₁ (Or.inl hz))⟩)
    · refine ⟨false, ?_, h'⟩
      refine hy2.resolve_left fun h2 ↦ ?_
      exact disjoint_left.1 hB₁ h2 (Or.inl ⟨⟨hcl₁ h2, h⟩, fun hz ↦ h' (hA₂ (Or.inl hz))⟩)

/-- The product with a zero-dimensional space does not raise the small inductive dimension. -/
theorem prod_of_zero {n : ℕ} {E K : Type} [TopologicalSpace E] [TopologicalSpace K]
    (hE : SmallInductiveDimLe 0 E) (hK : SmallInductiveDimLe n K) :
    SmallInductiveDimLe n (E × K) := by
  induction n generalizing K with
  | zero =>
    rintro ⟨e, k⟩ U hU hx
    obtain ⟨A, B, hA, hB, heA, hkB, hAB⟩ := isOpen_prod_iff.1 hU e k hx
    obtain ⟨A', hA', heA', hAA, hfA⟩ := hE e A hA heA
    obtain ⟨B', hB', hkB', hBB, hfB⟩ := hK k B hB hkB
    refine ⟨A' ×ˢ B', hA'.prod hB', ⟨heA', hkB'⟩, (prod_mono hAA hBB).trans hAB, ?_⟩
    rw [frontier_prod_eq, hfA, hfB, prod_empty, empty_prod, union_empty]
  | succ n ih =>
    rintro ⟨e, k⟩ U hU hx
    obtain ⟨A, B, hA, hB, heA, hkB, hAB⟩ := isOpen_prod_iff.1 hU e k hx
    obtain ⟨A', hA', heA', hAA, hfA⟩ := hE e A hA heA
    obtain ⟨B', hB', hkB', hBB, hfB⟩ := hK k B hB hkB
    refine ⟨A' ×ˢ B', hA'.prod hB', ⟨heA', hkB'⟩, (prod_mono hAA hBB).trans hAB, ?_⟩
    rw [frontier_prod_eq, hfA, empty_prod, union_empty]
    let f : (closure A' ×ˢ frontier B' : Set (E × K)) → E × frontier B' :=
      fun x ↦ (x.val.1, ⟨x.val.2, x.property.2⟩)
    have hf : IsEmbedding f := by
      refine IsEmbedding.of_comp (g := Prod.map id Subtype.val) (by fun_prop) (by fun_prop) ?_
      exact IsEmbedding.subtypeVal
    exact smallInductiveDimLe_of_embedding hf (ih hfB)

/-- A subset of a product of a zero-dimensional set with another set. -/
theorem of_subset_prod {n : ℕ} {A : Set X} {B : Set Y} {S : Set (X × Y)} (hS : S ⊆ A ×ˢ B)
    (hA : SmallInductiveDimLe 0 A) (hB : SmallInductiveDimLe n B) : SmallInductiveDimLe n S := by
  let f : S → A × B := fun x ↦ (⟨x.val.1, (hS x.property).1⟩, ⟨x.val.2, (hS x.property).2⟩)
  have hf : IsEmbedding f := by
    refine IsEmbedding.of_comp (g := Prod.map Subtype.val Subtype.val) (by fun_prop)
      (by fun_prop) ?_
    exact IsEmbedding.subtypeVal
  exact smallInductiveDimLe_of_embedding hf (prod_of_zero hA hB)

/-- The product of two compact Hausdorff spaces of small inductive dimension at most one has small
inductive dimension at most two. -/
theorem prod_le_two [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    (hX : SmallInductiveDimLe 1 X) (hY : SmallInductiveDimLe 1 Y) :
    SmallInductiveDimLe 2 (X × Y) := by
  rintro ⟨x, y⟩ U hU hx
  obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := isOpen_prod_iff.1 hU x y hx
  obtain ⟨V, hV, hxV, hVA, hfV⟩ := hX x A hA hxA
  obtain ⟨W, hW, hyW, hWB, hfW⟩ := hY y B hB hyB
  refine ⟨V ×ˢ W, hV.prod hW, ⟨hxV, hyW⟩, (prod_mono hVA hWB).trans hAB, ?_⟩
  have hS : IsClosed (frontier (V ×ˢ W)) := isClosed_frontier
  have : CompactSpace (frontier (V ×ˢ W)) := isCompact_iff_compactSpace.1 hS.isCompact
  have hfr := frontier_prod_eq V W
  have hsub : ∀ T : Set X, SmallInductiveDimLe 1 T := fun T ↦
    smallInductiveDimLe_of_embedding IsEmbedding.subtypeVal hX
  have hsub' : ∀ T : Set Y, SmallInductiveDimLe 1 T := fun T ↦
    smallInductiveDimLe_of_embedding IsEmbedding.subtypeVal hY
  have hc₁ : IsClosed (frontier V ×ˢ closure W) := isClosed_frontier.prod isClosed_closure
  have hc₂ : IsClosed (closure V ×ˢ frontier W) := isClosed_closure.prod isClosed_frontier
  refine one_of_union (hc₁.preimage continuous_subtypeVal) (hc₂.preimage continuous_subtypeVal)
    ?_ ?_ ?_ ?_
  · refine eq_univ_of_forall fun z ↦ ?_
    exact (hfr.subset z.property).symm
  · refine (smallInductiveDimLe_subspace_iff _ _).2 (of_subset_prod (A := frontier V)
      (B := closure W) (image_preimage_subset _ _) hfV (hsub' _))
  · refine (smallInductiveDimLe_subspace_iff _ _).2 ?_
    have h : SmallInductiveDimLe 1 (frontier W ×ˢ closure V : Set (Y × X)) :=
      of_subset_prod Subset.rfl hfW (hsub _)
    have h' : SmallInductiveDimLe 1 (closure V ×ˢ frontier W : Set (X × Y)) := by
      let f : (closure V ×ˢ frontier W : Set (X × Y)) → (frontier W ×ˢ closure V : Set (Y × X)) :=
        fun z ↦ ⟨z.val.swap, z.property.2, z.property.1⟩
      have hf : IsEmbedding f := by
        refine IsEmbedding.of_comp (g := fun z ↦ z.val.swap) (by fun_prop) (by fun_prop) ?_
        exact IsEmbedding.subtypeVal
      exact smallInductiveDimLe_of_embedding hf h
    exact mono_set (image_preimage_subset _ _) h'
  · refine (smallInductiveDimLe_subspace_iff _ _).2 (of_subset_prod (A := frontier V)
      (B := frontier W) ?_ hfV hfW)
    rintro _ ⟨z, ⟨h1, h2⟩, rfl⟩
    exact ⟨h1.1, h2.2⟩

end TopologyByExample.OpenProblems.Resolved.SmallInd
