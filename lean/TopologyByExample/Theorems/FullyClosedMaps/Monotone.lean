/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullyClosedMaps.Triples
public import TopologyByExample.Theorems.Collectionwise

/-!
# Monotone normality and fully closed maps

Every triple in a fibre determines a basic open set in the cube.
Different fibres give disjoint open sets by the cross membership
property of monotone normality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FullyClosedMaps

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T3Space X] [T1Space Y] {f : X → Y}

/-- For any patch at a point there is a smaller one with this
property. Every other fibre meeting it is wholly in the patch. -/
private theorem shrink (hc : Continuous f) (hf : FullyClosed f)
    {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, f y ≠ f x → ∀ z, f z = f y → z ∈ U := by
  obtain ⟨C, hn, hC, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
  let F := (f '' C ∩ f '' Uᶜ) \ {f x}
  have hF : F.Finite :=
    (hf _ _ hC ho.isClosed_compl
      (disjoint_left.mpr fun z hz h ↦ h (hs hz))).subset sdiff_subset
  refine ⟨interior C \ f ⁻¹' F, isOpen_interior.sdiff (hF.isClosed.preimage hc),
    ⟨mem_interior_iff_mem_nhds.mpr hn, fun h ↦ h.2 rfl⟩, ?_⟩
  intro y hy he z hz
  exact by_contra fun h ↦ hy.2 ⟨⟨mem_image_of_mem f (interior_subset hy.1), z, h, hz⟩, he⟩

/-- For a monotonically normal domain, any choice of one point and
one patch per fibre gives open sets with a strong overlap property. -/
private theorem cross [MonotonicallyNormalSpace X] (hc : Continuous f) (hf : FullyClosed f)
    {S : Set Y} (e : S → X) (he : ∀ y, f (e y) = y.val)
    (a : S → X) (ha : ∀ y, f (a y) = y.val)
    (U : S → Set X) (ho : ∀ y, IsOpen (U y)) (hu : ∀ y, a y ∈ U y) :
    ∃ V : S → Set X, (∀ y, IsOpen (V y) ∧ a y ∈ V y) ∧
      ∀ x y, x ≠ y → (V x ∩ V y).Nonempty →
        e x ∈ U y ∨ e y ∈ U x := by
  obtain ⟨m, hm, hcross⟩ := MonotonicallyNormalSpace.operator (X := X)
  choose W hw hw' hs using fun y ↦ shrink hc hf (ho y) (hu y)
  refine ⟨fun y ↦ m (a y) (W y), fun y ↦ hm _ _ (hw y) (hw' y), ?_⟩
  intro x y hxy hi
  have hn : f (a x) ≠ f (a y) := by
    rw [ha, ha]
    exact fun h ↦ hxy (Subtype.ext h)
  rcases hcross _ _ (hw x) (hw' x) _ _ (hw y) (hw' y) hi with h|h
  · exact Or.inl (hs y _ h hn _ ((he _).trans (ha _).symm))
  exact Or.inr (hs x _ h (Ne.symm hn) _ ((he _).trans (ha _).symm))

/-- If a monotonically normal space has ccc cube, then all but
countably many fibres of a fully closed map have at most two points. -/
theorem countable_mn [MonotonicallyNormalSpace X] (hc : Continuous f) (hf : FullyClosed f)
    (hccc : ∀ S : Set (Set (X × X × X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : (largeFibres f).Countable := by
  let S := largeFibres f
  choose a b c ha hb hc' hab hac hbc using fun y : S ↦ y.property
  choose U V W hu hv hw hau hbv hcw huv huw hvw using
    fun y ↦ separate (hab y) (hac y) (hbc y)
  obtain ⟨A, ha', hA⟩ := cross hc hf a ha a ha U hu hau
  obtain ⟨B, hb', hB⟩ := cross hc hf a ha b hb V hv hbv
  obtain ⟨C, hc'', hC⟩ := cross hc hf a ha c hc' W hw hcw
  let D (y : S) := A y ×ˢ B y ×ˢ C y
  have hD (y) : IsOpen (D y) ∧ (D y).Nonempty :=
    ⟨(ha' y).1.prod ((hb' y).1.prod (hc'' y).1),
      (a y, b y, c y), (ha' y).2, (hb' y).2, (hc'' y).2⟩
  have hd : Pairwise (fun x y ↦ Disjoint (D x) (D y)) := by
    intro x y hxy
    refine disjoint_left.mpr fun p hx hy ↦ ?_
    have A' := hA x y hxy ⟨p.1, hx.1, hy.1⟩
    have B' := hB x y hxy ⟨p.2.1, hx.2.1, hy.2.1⟩
    have C' := hC x y hxy ⟨p.2.2, hx.2.2, hy.2.2⟩
    rcases C' with h | h
    · exact disjoint_left.mp (huv x)
        (A'.resolve_left fun h' ↦ disjoint_left.mp (huw y) h' h)
        (B'.resolve_left fun h' ↦ disjoint_left.mp (hvw y) h' h)
    exact disjoint_left.mp (huv y)
      (A'.resolve_right fun h' ↦ disjoint_left.mp (huw x) h' h)
      (B'.resolve_right fun h' ↦ disjoint_left.mp (hvw x) h' h)
  have hinj : Injective D := by
    intro x y h
    obtain ⟨p, hp⟩ := (hD x).2
    exact by_contra fun h' ↦ disjoint_left.mp (hd h') hp (h ▸ hp)
  have hCount : (range D).Countable := by
    refine hccc _ ?_ ?_
    · rintro _ ⟨y, rfl⟩
      exact hD y
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
    exact hd (fun he ↦ hxy (congrArg D he))
  have := hCount.to_subtype
  have hi : Injective (fun y ↦ (⟨D y, mem_range_self y⟩ : range D)) :=
    fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact countable_coe_iff.mp hi.countable

end TopologyByExample.FullyClosedMaps
