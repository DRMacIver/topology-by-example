/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TwoOpenPoints
public import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# Compact tests of a pseudocircle in a two-point extension

For a countable T₁ input and compact Hausdorff parameter space, any two
distinct original fibres can be separated inside the old-point locus. This gives
a map to the pseudocircle compatible with the four specified values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwoOpenPoints

open Pseudocircle

variable {X Z : Type*} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]

/-- Restriction on how a closed subspace of a parameter space can
be partitioned into closed sets indexed by the original space. -/
def PartitionTest (X Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ C : Set Z, IsClosed C → ∀ F : X → Set C, (∀ u, IsClosed (F u)) →
    (Pairwise fun u v ↦ Disjoint (F u) (F v)) → (∀ z, ∃ u, z ∈ F u) →
    ∀ D : Set C, IsPreconnected D → IsCompact D → {u | (D ∩ F u).Nonempty}.Subsingleton

/-- Countable partitions pass the test by Sierpiński's theorem. -/
theorem partitionTest_countable {X Z : Type*} [Countable X] [TopologicalSpace Z] [T2Space Z] :
    PartitionTest X Z := by
  intro C _ F hf hd hc D hp hk
  exact hp.subsingleton_setOf_inter_nonempty hf hd hk (fun v _ ↦ mem_iUnion.mpr (hc v))

private theorem split_partition (F : X → Set Z) (hf : ∀ u, IsClosed (F u))
    (hpart : ∀ D : Set Z, IsPreconnected D → IsCompact D →
      {u | (D ∩ F u).Nonempty}.Subsingleton)
    {x y : X} (hne : x ≠ y) :
    ∃ A : Set Z, IsClopen A ∧ F x ⊆ A ∧ Disjoint (F y) A := by
  have step (z : F x) : ∃ V : Set Z, IsClopen V ∧ z.val ∈ V ∧ Disjoint (F y) V := by
    have h : Disjoint (F y) (connectedComponent z.val) := by
      refine disjoint_left.mpr fun w hw hm ↦ hne ?_
      have hi := hpart (connectedComponent z.val) isPreconnected_connectedComponent
        isClosed_connectedComponent.isCompact
      exact hi ⟨z.val, mem_connectedComponent, z.property⟩ ⟨w, hm, hw⟩
    rw [connectedComponent_eq_iInter_isClopen] at h
    obtain ⟨s, hs⟩ := (hf y).isCompact.elim_finite_subfamily_closed _
      (fun V : {V : Set Z // IsClopen V ∧ z.val ∈ V} ↦ V.property.1.isClosed) h
    exact ⟨⋂ V ∈ s, V.val, isClopen_biInter_finset fun V _ ↦ V.property.1,
      mem_iInter₂.mpr fun V _ ↦ V.property.2, hs⟩
  choose V hv hm hs using step
  obtain ⟨s, h⟩ := (hf x).isCompact.elim_finite_subcover V (fun z ↦ (hv z).isOpen)
    fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hm _⟩
  exact ⟨_, isClopen_biUnion_finset fun z _ ↦ hv z, h,
    disjoint_iUnion_right.mpr fun z ↦ disjoint_iUnion_right.mpr fun _ ↦ hs z⟩

variable [TopologicalSpace X] [T1Space X]

private theorem split_fibres (h : PartitionTest X Z) {f : Z → TwoOpenPoints X} (hf : Continuous f)
    {x y : X} (hne : x ≠ y) :
    ∃ A B : Set Z, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      A ∪ B = f ⁻¹' range old ∧ f ⁻¹' {old x} ⊆ A ∧ f ⁻¹' {old y} ⊆ B := by
  let C := f ⁻¹' range old
  have hc : IsClosed C := isClosedEmbedding_old.isClosed_range.preimage hf
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc.isCompact
  let F (u : X) : Set C := {w | f w.val = old u}
  have hF (u : X) : IsClosed (F u) := by
    have h := isClosedEmbedding_old.isClosedMap {u} isClosed_singleton
    rw [image_singleton] at h
    exact h.preimage (hf.comp continuous_subtypeVal)
  have hd : Pairwise fun u v ↦ Disjoint (F u) (F v) :=
    fun _ _ h ↦ disjoint_left.mpr fun _ hs ht ↦ h (old.inj (Eq.trans (Eq.symm hs) ht))
  have hm (w : C) : ∃ u, w ∈ F u := by
    obtain ⟨u, hu⟩ := w.property
    exact ⟨u, hu.symm⟩
  obtain ⟨U, hu, hx, hy⟩ := split_partition F hF (h C hc F hF hd hm) hne
  have hcl := hc.isClosedEmbedding_subtypeVal.isClosedMap
  refine ⟨_, _, hcl U hu.isClosed, hcl Uᶜ hu.isOpen.isClosed_compl, ?_, ?_, ?_, ?_⟩
  · exact disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  · rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  · intro z hz
    have hzc : z ∈ C := ⟨x, Eq.symm hz⟩
    exact ⟨⟨z, hzc⟩, hx hz, rfl⟩
  · intro z hz
    have hzc : z ∈ C := ⟨y, Eq.symm hz⟩
    exact ⟨⟨z, hzc⟩, fun hu ↦ disjoint_left.mp hy hz hu, rfl⟩

/-- A compact Hausdorff family can be recoloured continuously, fixing
all values in the given four-point diagram. -/
theorem recolour_of_partitionTest (h : PartitionTest X Z) {f : Z → TwoOpenPoints X}
    (hf : Continuous f) {x y : X} (hne : x ≠ y) :
    ∃ g : C(Z, Pseudocircle), ∀ z a, f z = corners x y a → g z = a := by
  classical
  obtain ⟨A, B, ha, hb, hd, he, hx, hy⟩ := split_fibres h hf hne
  let g (z : Z) := match f z with
    | tip false => b₀
    | tip true => b₁
    | old _ => if z ∈ A then a₀ else a₁
  have htip (z : Z) (b : Bool) (hz : f z = tip b) :
      g z = if b then b₁ else b₀ := by cases b <;> simp [g, hz]
  have hold (z : Z) (u : X) (hz : f z = old u) :
      g z = if z ∈ A then a₀ else a₁ := by simp [g, hz]
  have hg : Continuous g := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
    change g z ∈ U at hz
    cases h : f z with
    | tip b =>
      refine Filter.mem_of_superset (((isOpen_tip b).preimage hf).mem_nhds h) fun v hv ↦ ?_
      change g v ∈ U
      exact ((htip z b h).trans (htip v b hv).symm) ▸ hz
    | old u =>
      rw [hold z u h] at hz
      have hlow : IsLow (if z ∈ A then a₀ else a₁) := by split <;> trivial
      have high (w : Z) (b : Bool) (hw : f w = tip b) : g w ∈ U := by
        apply Pseudocircle.isOpen_iff.mp hu _ hz
        exact le_def.mpr (Or.inr ⟨hlow, by rw [htip w b hw]; split <;> trivial⟩)
      by_cases hza : z ∈ A
      · rw [ite_eq_left hza] at hz
        have hn : z ∉ B := fun hzb ↦ disjoint_left.mp hd hza hzb
        refine Filter.mem_of_superset (hb.isOpen_compl.mem_nhds hn) fun w hw ↦ ?_
        change g w ∈ U
        cases h' : f w with
        | tip b => exact high w b h'
        | old v =>
          have hw' : w ∈ A ∪ B := he.symm ▸ (show w ∈ f ⁻¹' range old from ⟨v, h'.symm⟩)
          rwa [hold w v h', ite_eq_left (hw'.resolve_right hw)]
      · rw [ite_eq_right hza] at hz
        refine Filter.mem_of_superset (ha.isOpen_compl.mem_nhds hza) fun w hw ↦ ?_
        change g w ∈ U
        cases h' : f w with
        | tip b => exact high w b h'
        | old v => rwa [hold w v h', ite_eq_right hw]
  refine ⟨⟨g, hg⟩, fun z a hz ↦ ?_⟩
  change g z = a
  cases a with
  | a₀ => exact (hold z x hz).trans (ite_eq_left (hx hz))
  | a₁ =>
    exact (hold z y hz).trans
      (ite_eq_right fun hm ↦ disjoint_left.mp hd hm (hy hz))
  | b₀ => exact htip z false hz
  | b₁ => exact htip z true hz

/-- The compact Hausdorff test for a countable T₁ space. -/
theorem recolour [Countable X] {f : Z → TwoOpenPoints X} (hf : Continuous f)
    {x y : X} (hne : x ≠ y) :
    ∃ g : C(Z, Pseudocircle), ∀ z a, f z = corners x y a → g z = a :=
  recolour_of_partitionTest partitionTest_countable hf hne

end TopologyByExample.TwoOpenPoints
