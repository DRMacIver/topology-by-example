/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Products of Alexandrov spaces with ultraconnected spaces

Projection to the first factor sends disjoint closed sets to disjoint
closed sets. It also sends the set of fibres contained in an open set
to an open set, and each fibre lies in a member of any finite open cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.UltraconnectedProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The projection is closed whenever its target has a least open
neighbourhood at each point. -/
theorem closed [AlexandrovDiscrete X] : IsClosedMap (Prod.fst : X × Y → X) := by
  intro D hd
  have he : Prod.fst '' D = ⋃ y : Y, (fun x ↦ (x, y)) ⁻¹' D := by
    ext x
    exact ⟨fun ⟨(_, y), hy, rfl⟩ ↦ mem_iUnion.mpr ⟨y, hy⟩, fun hx ↦ by
      obtain ⟨y, hy⟩ := mem_iUnion.mp hx
      exact ⟨(x, y), hy, rfl⟩⟩
  rw [he]
  exact isClosed_iUnion fun _ ↦ hd.preimage (continuous_id.prodMk continuous_const)

/-- Disjoint closed sets have disjoint projections along an ultraconnected factor. -/
theorem disjoint [UltraconnectedSpace Y] {D E : Set (X × Y)}
    (hd : IsClosed D) (he : IsClosed E) (h : Disjoint D E) :
    Disjoint (Prod.fst '' D) (Prod.fst '' E) := by
  rw [disjoint_left]
  rintro _ ⟨⟨x, y⟩, hy, rfl⟩ ⟨⟨x', z⟩, hz, hx⟩
  change x' = x at hx
  subst x'
  obtain ⟨w, hyw, hzw⟩ := UltraconnectedSpace.exists_specializes y z
  exact disjoint_left.mp h
    ((specializes_prod.mpr ⟨specializes_rfl, hyw⟩).mem_closed hd hy)
    ((specializes_prod.mpr ⟨specializes_rfl, hzw⟩).mem_closed he hz)

/-- Normality passes to the product. -/
theorem normal [AlexandrovDiscrete X] [UltraconnectedSpace Y] [NormalSpace X] :
    NormalSpace (X × Y) := by
  constructor
  intro D E hd he h
  exact (normal_separation (closed _ hd) (closed _ he) (disjoint hd he h)).preimage
    continuous_fst |>.mono (subset_preimage_image _ _) (subset_preimage_image _ _)

/-- So does pseudonormality. -/
theorem pseudonormal [AlexandrovDiscrete X] [UltraconnectedSpace Y] [PseudonormalSpace X] :
    PseudonormalSpace (X × Y) := by
  constructor
  intro D E hc hd he h
  have hs := PseudonormalSpace.out (hc.image Prod.fst) (closed _ hd) (closed _ he)
    (disjoint hd he h)
  exact (hs.preimage continuous_fst).mono (subset_preimage_image _ _) (subset_preimage_image _ _)

/-- A nonempty countable closed set in one factor reflects pseudonormality
of the product to the other factor. -/
theorem reflect [PseudonormalSpace (X × Y)] {K : Set Y} (hk : IsClosed K)
    (hn : K.Nonempty) (hc : K.Countable) : PseudonormalSpace X := by
  obtain ⟨y, hy⟩ := hn
  constructor
  intro D E hD hd he h
  have hdis : Disjoint (D ×ˢ K) (E ×ˢ K) :=
    disjoint_left.mpr fun _ hp hq ↦ disjoint_left.mp h hp.1 hq.1
  have hs := PseudonormalSpace.out (hD.prod hc) (hd.prod hk) (he.prod hk) hdis
  exact (hs.preimage (show Continuous (fun x : X ↦ (x, y)) from
    continuous_id.prodMk continuous_const)).mono (fun _ hx ↦ ⟨hx, hy⟩) fun _ hx ↦ ⟨hx, hy⟩

/-- If all nonempty closed subsets of one factor are uncountable, the same
holds in the product, giving pseudonormality. -/
theorem no_countable_closed (h : ∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable) :
    PseudonormalSpace (X × Y) := by
  constructor
  intro D E hc hd _ _
  have hempty : D = ∅ := by
    by_contra hn
    obtain ⟨⟨x, y⟩, hy⟩ := ne_empty_iff_nonempty.mp hn
    let i : Y → X × Y := fun z ↦ (x, z)
    exact h (i ⁻¹' D) (hd.preimage (continuous_const.prodMk continuous_id)) ⟨y, hy⟩
      (hc.preimage (show Function.Injective i from fun _ _ he ↦ congrArg Prod.snd he))
  subst D
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩

/-- The second factor supplies precisely one possible obstruction to reflecting
pseudonormality. -/
theorem pseudonormal_iff [AlexandrovDiscrete X] [UltraconnectedSpace Y] :
    PseudonormalSpace (X × Y) ↔
      PseudonormalSpace X ∨ ∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable := by
  refine ⟨fun _ ↦ or_iff_not_imp_left.mpr fun hn K hk hne hc ↦ ?_,
    fun h ↦ h.elim (fun _ ↦ pseudonormal) no_countable_closed⟩
  exact hn (reflect hk hne hc)

/-- A finite open cover of an ultraconnected space contains the whole space. -/
theorem one_member [Nonempty Y] [UltraconnectedSpace Y] {ι : Type*} [Finite ι]
    (U : ι → Set Y) (ho : ∀ i, IsOpen (U i)) (hc : ∀ y, ∃ i, y ∈ U i) :
    ∃ i, ∀ y, y ∈ U i := by
  by_contra! h
  choose y hy using h
  have aux (s : Set ι) (hs : s.Finite) : ∃ z : Y, ∀ i ∈ s, y i ⤳ z := by
    induction s, hs using Set.Finite.induction_on with
    | empty => exact ⟨Classical.arbitrary Y, fun _ h ↦ h.elim⟩
    | @insert a s _ _ ih =>
      obtain ⟨u, hu⟩ := ih
      obtain ⟨z, ha, hz⟩ := UltraconnectedSpace.exists_specializes (y a) u
      refine ⟨z, fun i hi ↦ ?_⟩
      rcases hi with rfl | h
      · exact ha
      exact (hu i h).trans hz
  obtain ⟨z, hz⟩ := aux univ finite_univ
  obtain ⟨i, hi⟩ := hc z
  exact hy i ((hz i (mem_univ i)).mem_open (ho i) hi)

/-- For a finite cover of a product, the open sets consisting of the
fibres contained in each member still cover the base. -/
theorem dimension [AlexandrovDiscrete X] [Nonempty Y] [UltraconnectedSpace Y]
    {n : ℕ} (hd : CoveringDimLe X n) : CoveringDimLe (X × Y) n := by
  intro m U ho hc
  let V (i : Fin m) := ⋂ y : Y, (fun x ↦ (x, y)) ⁻¹' U i
  have hv (i) : IsOpen (V i) :=
    isOpen_iInter fun _ ↦ (ho i).preimage (continuous_id.prodMk continuous_const)
  have hcov : (⋃ i, V i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := one_member (fun i ↦ (fun y ↦ (x, y)) ⁻¹' U i)
      (fun i ↦ (ho i).preimage (continuous_const.prodMk continuous_id))
      (fun y ↦ by
        change ∃ i, (x, y) ∈ U i
        exact mem_iUnion.mp (hc.symm ▸ mem_univ (x, y)))
    exact mem_iUnion.mpr ⟨i, mem_iInter.mpr hi⟩
  obtain ⟨W, hw, hs, hu, he⟩ := hd m V hv hcov
  refine ⟨fun i ↦ Prod.fst ⁻¹' W i, fun i ↦ (hw i).preimage continuous_fst, ?_, ?_,
    fun p ↦ he p.1⟩
  · exact fun i p hp ↦ mem_iInter.mp (hs i hp) p.2
  · rw [← preimage_iUnion, hu, preimage_univ]

/-- The bound on covering dimension by one passes to the product. -/
theorem dimension_one [AlexandrovDiscrete X] [Nonempty Y] [UltraconnectedSpace Y]
    [h : DimAtMostOneSpace X] : DimAtMostOneSpace (X × Y) := ⟨dimension h.out⟩

end TopologyByExample.UltraconnectedProduct
