/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle10
public import TopologyByExample.Theorems.SetTheoretic.Bundle11

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle07`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.HewittCondensedCorkscrew
section _Consolidated_001

/-!
# Hewitt's condensed corkscrew

A separate Tychonoff corkscrew has its two ideal points attached to each
ordered pair of points. The induced topology on the ordinary points is the
final topology for the resulting corkscrew maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.HewittCondensedCorkscrew
open DoubleJones
open TychonoffCorkscrew (gluing)

/-- Ordinary points in the ordinal-indexed family of corkscrews. -/
@[ext] structure Space where
  /-- Index of the corkscrew containing the point before attachment. -/
  index : OmegaOne
  /-- Normalized level in the corkscrew. -/
  level : ℤ
  /-- Plank coordinate at this level. -/
  coord : DeletedTychonoffPlank

/-- The underlying set has cardinality aleph one. -/
theorem cardinality : #Space = aleph 1 := by
  let e : Space ≃ OmegaOne × ℤ × DeletedTychonoffPlank :=
    ⟨fun x ↦ (x.index, x.level, x.coord), fun x ↦ ⟨x.1, x.2.1, x.2.2⟩,
      fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, mk_prod, mk_int, OrdinalCardinalities.omegaOne,
    OrdinalCardinalities.deletedTychonoff]
  simp only [lift_uzero]
  rw [mul_eq_right (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero,
    mul_eq_self (aleph0_le_aleph _)]

/-- A fixed bijection enumerating ordered pairs of ordinary points by countable ordinals. -/
noncomputable def pairs : OmegaOne ≃ Space × Space := Classical.choice (Cardinal.eq.mp (by
  rw [mk_prod, lift_uzero, cardinality, OrdinalCardinalities.omegaOne,
    mul_eq_self (aleph0_le_aleph _)]))

/-- The ordinary representative in its own corkscrew. -/
def ordinary (x : Space) : TychonoffCorkscrew.Space := .point x.level x.coord

/-- The map from a corkscrew attaches its two ends to its assigned ordered pair. -/
noncomputable def copy (i : OmegaOne) : TychonoffCorkscrew.Space → Space
  | .neg => (pairs i).2
  | .pos => (pairs i).1
  | .point k y => ⟨i, k, y⟩

@[simp] theorem copy_ordinary (x : Space) : copy x.index (ordinary x) = x := rfl

noncomputable instance : TopologicalSpace Space where
  IsOpen s := ∀ i, IsOpen (copy i ⁻¹' s)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h k i := (h i).inter (k i)
  isOpen_sUnion S h i := by rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ h s hs i

instance : Nontrivial Space :=
  ⟨⟨⟨⊥, 0, DeletedTychonoffPlank.mkCoe ⊥ (0 : ℕ)⟩,
    ⟨⊥, 1, DeletedTychonoffPlank.mkCoe ⊥ (0 : ℕ)⟩,
    fun h ↦ (by norm_num : (0 : ℤ) ≠ 1) (congrArg Space.level h)⟩⟩

/-- Open sets are determined by their preimages on the complete corkscrews. -/
theorem isOpen_iff {s : Set Space} : IsOpen s ↔ ∀ i, IsOpen (copy i ⁻¹' s) := Iff.rfl

/-- Closed sets are determined by their preimages on the complete corkscrews. -/
theorem isClosed_iff {s : Set Space} : IsClosed s ↔ ∀ i, IsClosed (copy i ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- Each complete corkscrew maps continuously into the condensed one. -/
theorem continuous_copy (i : OmegaOne) : Continuous (copy i) :=
  continuous_def.mpr fun _ hs ↦ isOpen_iff.mp hs i

/-- The ambient definition uses open traces on the original corkscrews and
requires every end attached to a chosen ordinary point also to be chosen. -/
def AmbientOpen (U : Set (OmegaOne × TychonoffCorkscrew.Space)) : Prop :=
  (∀ i, IsOpen (Prod.mk i ⁻¹' U)) ∧ ∀ i t, ((copy i t).index, ordinary (copy i t)) ∈ U → (i,t) ∈ U

/-- The final topology agrees with the subspace topology coming from the
ambient family with its attachment condition. -/
theorem isOpen_iff_ambient_trace (s : Set Space) : IsOpen s ↔
    ∃ U : Set (OmegaOne × TychonoffCorkscrew.Space), AmbientOpen U ∧
      (fun x : Space ↦ (x.index, ordinary x)) ⁻¹' U = s := by
  constructor
  · intro hs
    exact ⟨(fun z ↦ copy z.1 z.2) ⁻¹' s, ⟨isOpen_iff.mp hs, fun _ _ h ↦ h⟩, rfl⟩
  · rintro ⟨U, ⟨hU, hA⟩, rfl⟩
    intro i
    let V := Prod.mk i ⁻¹' U
    let W := copy i ⁻¹' ((fun x : Space ↦ (x.index, ordinary x)) ⁻¹' U)
    have hWV : W ⊆ V := fun t h ↦ hA i t h
    have hf : (V \ W).Finite := by
      apply (show ({DoubleJones.Space.neg, .pos} : Set TychonoffCorkscrew.Space).Finite by
        simp).subset
      rintro (_ | _ | ⟨k,y⟩) ht
      · simp
      · simp
      · exact (ht.2 ht.1).elim
    change IsOpen W
    have he : V \ (V \ W) = W := by
      ext t
      exact ⟨fun h ↦ by_contra fun hn ↦ h.2 ⟨h.1, hn⟩,
        fun h ↦ ⟨hWV h, fun ht ↦ ht.2 h⟩⟩
    rw [← he]
    exact (hU i).sdiff hf.isClosed

/-- A singleton has at most one ordinary point and the two ideal points as
representatives in any given corkscrew. -/
instance : T1Space Space := by
  constructor
  intro x
  apply isClosed_iff.mpr
  intro i
  apply Set.Finite.isClosed
  apply (show ({ordinary x, DoubleJones.Space.neg, .pos} : Set TychonoffCorkscrew.Space).Finite by
    simp).subset
  rintro (_ | _ | ⟨k,y⟩) h
  · simp
  · simp
  · change Space.mk i k y = x at h
    exact Or.inl (congrArg ordinary h)

/-- Each original corkscrew maps closed sets to closed sets, even when one of
its ends is attached to an ordinary point in the same corkscrew. -/
theorem isClosedMap_copy (i : OmegaOne) : IsClosedMap (copy i) := by
  classical
  intro C hC
  apply isClosed_iff.mpr
  intro j
  let E := (copy j ⁻¹' (copy i '' C))
  let B := if j = i then C else ∅
  have hBE : B ⊆ E := by
    by_cases h : j = i
    · subst j
      change (if i = i then C else ∅) ⊆ copy i ⁻¹' (copy i '' C)
      simp only [↓reduceIte]
      exact fun _ hx ↦ mem_image_of_mem (copy i) hx
    · simp [B, h]
  have hb : IsClosed B := by dsimp [B]; split <;> simp [hC]
  have hf : (E \ B).Finite := by
    apply (show ({DoubleJones.Space.neg, .pos, ordinary (copy i .neg), ordinary (copy i .pos)} :
        Set TychonoffCorkscrew.Space).Finite by simp).subset
    rintro (_ | _ | ⟨k,y⟩) hx
    · simp
    · simp
    · obtain ⟨u, hu, he⟩ := hx.1
      cases u with
      | neg => exact Or.inr (Or.inr (Or.inl (congrArg ordinary he).symm))
      | pos => exact Or.inr (Or.inr (Or.inr (congrArg ordinary he).symm))
      | point l z =>
        change Space.mk i l z = Space.mk j k y at he
        cases he
        exact (hx.2 (by simpa [B] using hu)).elim
  change IsClosed E
  simpa only [union_sdiff_cancel hBE] using hb.union hf.isClosed

/-- A quadrant remains a closed embedded deleted Tychonoff plank. -/
theorem closedEmbedding_chart (i : OmegaOne) (n : ℤ) :
    IsClosedEmbedding (copy i ∘ gluing.chart n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    ((continuous_copy i).comp (gluing.continuous_chart n)) _
    ((isClosedMap_copy i).comp (gluing.closedEmbedding_chart n).isClosedMap)
  exact fun a b h ↦ congrArg Space.coord h

/-- Each ordered pair is the image of the two ideal points of one copy, so
every continuous real-valued function is constant. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  let i := pairs.symm (x,y)
  have h := TychonoffCorkscrew.ideal_values_eq (f.continuous.comp (continuous_copy i))
  simpa [i, copy, Function.comp_def] using h.symm

/-- The closed plank obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦
  DeletedTychonoffPlank.not_countablyParacompactSpace
    (closedEmbedding_chart ⊥ 0).countablyParacompactSpace

/-- The closed plank obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  DeletedTychonoffPlank.not_metacompactSpace
    (closedEmbedding_chart ⊥ 0).metacompactSpace

/-- The embedded plank obstructs first countability. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  intro _
  let _ := (closedEmbedding_chart ⊥ 0).isInducing.firstCountableTopology
  exact DeletedTychonoffPlank.not_sequentialSpace inferInstance

end TopologyByExample.HewittCondensedCorkscrew

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HewittBands
section _Consolidated_002

/-!
# The closed plank bands of Hewitt's condensed corkscrew

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The topological disjoint sum of countably metacompact spaces is countably metacompact. -/
theorem countablyMetacompactSpace_sigma {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] (h : ∀ i, CountablyMetacompactSpace (Y i)) :
    CountablyMetacompactSpace (Σ i, Y i) := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  have hcover (i : ι) : ⋃₀ ((preimage (Sigma.mk i)) '' U) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (Sigma.mk i x) : Sigma.mk i x ∈ ⋃₀ U)
    exact mem_sUnion_of_mem hxu (mem_image_of_mem (preimage (Sigma.mk i)) hu)
  choose V ho hVc hf hr using fun i ↦ (h i).pointFinite_refinement
    (preimage (Sigma.mk i) '' U) (hUc.image _) (by
      rintro _ ⟨u, hu, rfl⟩; exact (hUo _ hu).preimage continuous_sigmaMk) (hcover i)
  let W (v : Σ i, V i) : Set (Σ i, Y i) := Sigma.mk v.1 '' v.2.val
  refine ⟨range W, forall_mem_range.mpr (fun ⟨i,v⟩ ↦ isOpenMap_sigmaMk _ (ho i v v.property)),
    ?_, ?_, ?_⟩
  · apply eq_univ_of_forall
    rintro ⟨i, x⟩
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hVc i ▸ mem_univ x : x ∈ ⋃₀ V i)
    exact mem_sUnion_of_mem (mem_image_of_mem (Sigma.mk i) hx)
      (mem_range_self (f := W) ⟨i, v, hv⟩)
  · rintro ⟨i,x⟩
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hf i x).image (fun v ↦ W ⟨i,v⟩)).subset
    rintro _ ⟨⟨_, ⟨k, v⟩, rfl⟩, ⟨w, hw, he⟩, rfl⟩
    cases he
    exact ⟨v, hw, rfl⟩
  · rintro _ ⟨⟨i, v⟩, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hr i v v.property
    exact ⟨u, hu, image_subset_iff.mpr hsub⟩

namespace HewittCondensedCorkscrew
open DoubleJones
open TychonoffCorkscrew (gluing)

/-- The disjoint union of one fixed quadrant from each original corkscrew. -/
noncomputable def bandMap (n : ℤ) (x : Σ _ : OmegaOne, DeletedTychonoffPlank) : Space :=
  copy x.1 (gluing.chart n x.2)

/-- Each band has exactly the topology of the disjoint sum of its quadrants. -/
theorem closedEmbedding_bandMap (n : ℤ) : IsClosedEmbedding (bandMap n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_sigma fun i ↦ (closedEmbedding_chart i n).continuous)
  · rintro ⟨i, y⟩ ⟨j, z⟩ h
    exact Sigma.ext (congrArg Space.index h) (heq_of_eq (congrArg Space.coord h))
  · intro C hC
    apply isClosed_iff.mpr
    intro i
    let B := gluing.chart n '' ((@Sigma.mk OmegaOne (fun _ ↦ DeletedTychonoffPlank) i) ⁻¹' C)
    let F := copy i ⁻¹' (bandMap n '' C)
    have hb : IsClosed B := (gluing.closedEmbedding_chart n).isClosedMap _
      (hC.preimage continuous_sigmaMk)
    have hbf : B ⊆ F := by
      rintro _ ⟨y, hy, rfl⟩
      exact ⟨⟨i,y⟩, hy, rfl⟩
    have hf : (F \ B).Finite := by
      apply (show ({DoubleJones.Space.neg, .pos} : Set TychonoffCorkscrew.Space).Finite by
        simp).subset
      rintro (_ | _ | ⟨k, y⟩) hx
      · simp
      · simp
      · obtain ⟨⟨j,z⟩, hz, he⟩ := hx.1
        change Space.mk j (gluing.slot n z) z = Space.mk i k y at he
        cases he
        exact (hx.2 ⟨_, hz, rfl⟩).elim
    change IsClosed F
    simpa only [union_sdiff_cancel hbf] using hb.union hf.isClosed

/-- The integer bands cover all ordinary points. -/
theorem iUnion_band : ⋃ n, range (bandMap n) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨t, ht⟩ := gluing.surjective_quotient (ordinary x)
  cases t with
  | neg => contradiction
  | pos => contradiction
  | layer n y => exact mem_iUnion.mpr ⟨n, ⟨x.index,y⟩, congrArg (copy x.index) ht⟩

/-- Each band misses an entire further quadrant in any nonempty open set. -/
theorem nowhereDense_band (n : ℤ) : IsNowhereDense (range (bandMap n)) := by
  rw [IsNowhereDense, (closedEmbedding_bandMap n).isClosed_range.closure_eq]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  let i := pairs.symm (x,x)
  have hpos : copy i .pos ∈ interior (range (bandMap n)) := by simpa [i, copy] using hx
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp (isOpen_interior.preimage (continuous_copy i))).2.2 hpos
  let m := max N (n+2)
  let y := DeletedTychonoffPlank.mkCoe ⊥ (0 : ℕ)
  obtain ⟨⟨j,z⟩, he⟩ := interior_subset (hN m (le_max_left ..) y)
  have hcoord := congrArg Space.coord he
  change z = y at hcoord
  subst z
  have hs := gluing.nearby (congrArg Space.level he)
  have := le_max_right N (n+2)
  omega

/-- The condensed corkscrew is a countable union of nowhere dense sets. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  rw [← iUnion_band]
  exact isMeagre_iUnion fun n ↦ (nowhereDense_band n).isMeagre

/-- Each band is a disjoint sum of countably metacompact planks. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let e := Equiv.intEquivNat.symm
  refine countablyMetacompactSpace_of_countable_closed_cover (fun k ↦ range (bandMap (e k)))
    (fun k ↦ (closedEmbedding_bandMap _).isClosed_range) ?_ (fun k ↦ ?_)
  · exact (e.surjective.iUnion_comp (g := fun n ↦ range (bandMap n))).trans iUnion_band
  · exact (Homeomorph.countablyMetacompactSpace_iff
      (closedEmbedding_bandMap _).isEmbedding.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦ DeletedTychonoffPlank.countablyMetacompactSpace)

end HewittCondensedCorkscrew
end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HewittCompactSets
section _Consolidated_003

/-!
# Compact sets in Hewitt's condensed corkscrew

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.HewittCondensedCorkscrew
open DoubleJones

/-- A set meeting each original corkscrew in at most one ordinary point is closed. -/
theorem isClosed_of_injOn_index {s : Set Space} (h : s.InjOn Space.index) : IsClosed s := by
  apply isClosed_iff.mpr
  intro i
  let A := s ∩ Space.index ⁻¹' {i}
  have hA : A.Subsingleton := fun _ hx _ hy ↦ h hx.1 hy.1 (hx.2.trans hy.2.symm)
  apply Set.Finite.isClosed
  apply (((hA.finite.image ordinary).insert DoubleJones.Space.neg).insert .pos).subset
  rintro (_ | _ | ⟨k,y⟩) ht
  · simp
  · simp
  · exact Or.inr (Or.inr ⟨⟨i,k,y⟩, ⟨ht, rfl⟩, rfl⟩)

/-- A compact set meets only finitely many of the original ordinary parts. -/
theorem finite_indices_of_isCompact {K : Set Space} (hK : IsCompact K) :
    (Space.index '' K).Finite := by
  classical
  let I := Space.index '' K
  choose f hKf hf using fun i : I ↦ i.property
  have hi : (range f).InjOn Space.index := by
    rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ he
    exact congrArg f (Subtype.ext ((hf i).symm.trans (he.trans (hf j))))
  have hc := isClosed_of_injOn_index hi
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s, isClosed_of_injOn_index (hi.mono hs), inter_eq_left.mpr hs⟩
  have hfin := (hK.of_isClosed_subset hc (range_subset_iff.mpr hKf)).finite hd
  apply (hfin.image Space.index).subset
  intro i hi
  exact ⟨f ⟨i,hi⟩, mem_range_self _, hf _⟩

private theorem isolate_in_copy (i : OmegaOne) {s : Set Space} (hs : s.Nonempty)
    (hsi : s ⊆ range (copy i)) :
    ∃ x ∈ s, ∃ U ∈ 𝓝 x, U ∩ s ⊆ {x} := by
  classical
  let E : Set Space := {copy i .neg, copy i .pos}
  have he : E.Finite := by simp [E]
  by_cases h : s ⊆ E
  · obtain ⟨x, hx⟩ := hs
    obtain ⟨U, hU, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp
      (he.subset h).isDiscrete x hx
    exact ⟨x, hx, U, hU.mem_nhds (hu ▸ (mem_singleton x) : x ∈ U ∩ s).1, hu.subset⟩
  obtain ⟨p, hp⟩ := sdiff_nonempty.mpr h
  obtain ⟨t, rfl⟩ := hsi hp.1
  let _ := TychonoffCorkscrew.scatteredSpace
  obtain ⟨z, hz, W, hW, hw⟩ := ScatteredSpace.exists_isolated
    (s := copy i ⁻¹' (s \ E)) ⟨t, hp⟩
  obtain ⟨V, hVW, hV, hzV⟩ := mem_nhds_iff.mp hW
  let O := kernImage (copy i) V
  have hO : IsOpen O := isClosedMap_iff_kernImage.mp (isClosedMap_copy i) hV
  have hzo : copy i z ∈ O := by
    intro w hh
    cases w with
    | neg => exact (hz.2 (Or.inl hh.symm)).elim
    | pos => exact (hz.2 (Or.inr hh.symm)).elim
    | point k y =>
      cases z with
      | neg => exact (hz.2 (Or.inl rfl)).elim
      | pos => exact (hz.2 (Or.inr rfl)).elim
      | point l t =>
        have he : (DoubleJones.Space.point k y : TychonoffCorkscrew.Space) = .point l t :=
          congrArg ordinary hh
        exact he.symm ▸ hzV
  refine ⟨copy i z, hz.1, O ∩ Eᶜ, (hO.inter he.isClosed.isOpen_compl).mem_nhds ⟨hzo, hz.2⟩, ?_⟩
  rintro a ⟨⟨ha, hne⟩, has⟩
  obtain ⟨w, rfl⟩ := hsi has
  exact congrArg (copy i) (hw ⟨hVW (ha rfl), has, hne⟩)

private theorem isolate_in_finite_copies (F : Finset OmegaOne) {s : Set Space}
    (hs : s.Nonempty) (hsub : s ⊆ ⋃ i ∈ F, range (copy i)) :
    ∃ x ∈ s, ∃ U ∈ 𝓝 x, U ∩ s ⊆ {x} := by
  classical
  induction F using Finset.induction_on generalizing s with
  | empty => exact (hs.ne_empty (by simpa using hsub)).elim
  | insert i F _ ih =>
    by_cases h : s ⊆ range (copy i)
    · exact isolate_in_copy i hs h
    have hsub' : s \ range (copy i) ⊆ ⋃ j ∈ F, range (copy j) := by
      intro y hy
      obtain ⟨j,hj,hg⟩ := mem_iUnion₂.mp (hsub hy.1)
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hy.2 hg).elim
      · exact mem_iUnion₂.mpr ⟨j,hj,hg⟩
    obtain ⟨x,hx,U,hu,hsU⟩ := ih (sdiff_nonempty.mpr h) hsub'
    refine ⟨x, hx.1, U ∩ (range (copy i))ᶜ, inter_mem hu
      ((isClosedMap_copy i).isClosed_range.isOpen_compl.mem_nhds hx.2), ?_⟩
    exact fun _ hz ↦ hsU ⟨hz.1.1, hz.2, hz.1.2⟩

/-- Every compact subspace of the condensed corkscrew is scattered. -/
theorem scatteredSpace_of_isCompact {K : Set Space} (hK : IsCompact K) : ScatteredSpace K := by
  classical
  let F := (finite_indices_of_isCompact hK).toFinset
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  have hsub : ((↑) : K → Space) '' s ⊆ ⋃ i ∈ F, range (copy i) := by
    rintro _ ⟨a, _, rfl⟩
    exact mem_iUnion₂.mpr ⟨a.val.index,
      (by simpa [F] using mem_image_of_mem Space.index a.property),
      ordinary a.val, rfl⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, U, hu, hUs⟩ := isolate_in_finite_copies F (hs.image _) hsub
  exact ⟨a, ha, Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu,
    fun b hb ↦ Subtype.ext (hUs ⟨hb.1, mem_image_of_mem _ hb.2⟩)⟩

/-- Every path in the condensed corkscrew is constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  let K := range p
  let _ := scatteredSpace_of_isCompact (isCompact_range p.continuous)
  let q (t : unitInterval) : K := ⟨p t, mem_range_self t⟩
  have hq : Continuous q := p.continuous.subtype_mk _
  have hs := (isPreconnected_range hq).subsingleton
  have he := congrArg Subtype.val (hs (mem_range_self (f := q) 0) (mem_range_self (f := q) 1))
  simpa [q] using he

end TopologyByExample.HewittCondensedCorkscrew

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.HewittNeighbourhoods
section _Consolidated_004

/-!
# Neighbourhoods in Hewitt's condensed corkscrew

Starting with a set of ordinary points, add a specified neighbourhood of
each end attached to a point already reached. This describes both open
neighbourhoods and closed neighbourhoods of controlled size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.HewittCondensedCorkscrew

/-- One of the two ends before attachment. -/
def tip : Bool → TychonoffCorkscrew.Space
  | false => .neg | true => .pos

/-- The ordinary point to which the indicated end is attached. -/
noncomputable def anchor (i : OmegaOne) (b : Bool) := copy i (tip b)

/-- Ordinary points reached by starting with a seed in each copy and
successively adding the indicated parts of every attached corkscrew. -/
inductive Reached (S : OmegaOne → Set TychonoffCorkscrew.Space)
    (T : OmegaOne → Bool → Set TychonoffCorkscrew.Space) : Space → Prop
  | seed (x : Space) (hx : ordinary x ∈ S x.index) : Reached S T x
  | child (x : Space) (b : Bool) (hp : Reached S T (anchor x.index b))
      (ht : ordinary x ∈ T x.index b) : Reached S T x

/-- The set of points reached after finitely many steps of the construction. -/
def grow (S : OmegaOne → Set TychonoffCorkscrew.Space)
    (T : OmegaOne → Bool → Set TychonoffCorkscrew.Space) : Set Space := {x | Reached S T x}

variable {S S' : OmegaOne → Set TychonoffCorkscrew.Space}
variable {T T' : OmegaOne → Bool → Set TychonoffCorkscrew.Space}

/-- A set containing the seeds and closed under the attachment steps contains
all points reached. -/
theorem grow_subset {U : Set Space} (hs : ∀ x, ordinary x ∈ S x.index → x ∈ U)
    (ht : ∀ x b, anchor x.index b ∈ U → ordinary x ∈ T x.index b → x ∈ U) :
    grow S T ⊆ U := by
  intro x hx
  change Reached S T x at hx
  induction hx with
  | seed x h => exact hs x h
  | child x b _ h ih => exact ht x b ih h

/-- Increasing the seeds or available attachment neighbourhoods increases the result. -/
theorem grow_mono (hs : ∀ i, S i ⊆ S' i) (ht : ∀ i b, T i b ⊆ T' i b) :
    grow S T ⊆ grow S' T' :=
  grow_subset (fun x h ↦ .seed x (hs _ h)) (fun x b h h' ↦ .child x b h (ht _ _ h'))

/-- In a single corkscrew only its seed and the two parts attached at its own
ends can contribute to the result. -/
theorem preimage_grow (hs : ∀ i b, tip b ∉ S i)
    (ht : ∀ i b c, tip c ∈ T i b ↔ c = b) (i : OmegaOne) :
    copy i ⁻¹' grow S T = S i ∪ ⋃ b, ⋃ (_ : anchor i b ∈ grow S T), T i b := by
  have htip (b : Bool) : tip b ∈ copy i ⁻¹' grow S T ↔
      tip b ∈ S i ∪ ⋃ c, ⋃ (_ : anchor i c ∈ grow S T), T i c := by
    constructor
    · intro h
      exact Or.inr (mem_iUnion₂.mpr ⟨b, h, (ht i b b).mpr rfl⟩)
    · rintro (h | h)
      · exact (hs i b h).elim
      · obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.mp h
        exact (ht i c b).mp hbc ▸ hc
  ext t
  cases t with
  | neg => exact htip false
  | pos => exact htip true
  | point k y =>
    constructor
    · intro hx
      cases (show Reached S T ⟨i,k,y⟩ from hx) with
      | seed _ h => exact Or.inl h
      | child _ b h ht => exact Or.inr (mem_iUnion₂.mpr ⟨b, h, ht⟩)
    · rintro (h | h)
      · exact Reached.seed _ h
      · obtain ⟨b, hb, ht⟩ := mem_iUnion₂.mp h
        exact Reached.child _ b hb ht

/-- Open seeds and open end neighbourhoods produce an open set. -/
theorem isOpen_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (ho : ∀ i, IsOpen (S i)) (hTo : ∀ i b, IsOpen (T i b)) : IsOpen (grow S T) := by
  apply isOpen_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (ho i).union (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hTo i b)

/-- Closed seeds and closed end neighbourhoods give a closed set, since
each individual corkscrew has only two ends. -/
theorem isClosed_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (hc : ∀ i, IsClosed (S i)) (hTc : ∀ i b, IsClosed (T i b)) : IsClosed (grow S T) := by
  apply isClosed_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (hc i).union (isClosed_iUnion_of_finite fun b ↦
    isClosed_iUnion_of_finite fun _ ↦ hTc i b)

private theorem tip_injective : Function.Injective tip := by
  rintro (_ | _) (_ | _) h <;> first | rfl | cases h

/-- Each open neighbourhood of a point contains a closed neighbourhood obtained
by successively shrinking seeds and the two end neighbourhoods on every copy. -/
instance regularSpace : RegularSpace Space := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨U, hUW, hu, hx⟩ := mem_nhds_iff.mp hW
  let P := copy x.index ⁻¹' U \ {tip false, tip true}
  have hP : IsOpen P := ((isOpen_iff.mp hu) _).sdiff
    (show ({tip false, tip true} : Set _).Finite by simp).isClosed
  have hxP : ordinary x ∈ P := ⟨hx, by simp [ordinary, tip]⟩
  obtain ⟨V, ⟨hxV, hv⟩, hVP⟩ := (hasBasis_opens_closure _).mem_iff.mp (hP.mem_nhds hxP)
  let S (i : OmegaOne) := if i = x.index then V else ∅
  let C (i : OmegaOne) := closure (S i)
  have hs i : IsOpen (S i) := by dsimp [S]; split <;> simp [hv]
  have hC i : C i ⊆ copy i ⁻¹' U \ {tip false, tip true} := by
    by_cases hi : i = x.index
    · subst i; simpa [C, S] using hVP
    · simp [C, S, hi]
  let bound (i : OmegaOne) (b : Bool) := {tip (!b)}ᶜ ∩
    (if anchor i b ∈ U then copy i ⁻¹' U else univ)
  have hbound i b : bound i b ∈ 𝓝 (tip b) := by
    have hd : tip b ≠ tip (!b) := fun h ↦ by cases b <;> cases tip_injective h
    refine inter_mem (isOpen_compl_singleton.mem_nhds hd) ?_
    by_cases hb : anchor i b ∈ U
    · simpa [hb] using ((isOpen_iff.mp hu) i).mem_nhds hb
    · simp [hb]
  choose T hT hTb using fun i b ↦ (hasBasis_opens_closure _).mem_iff.mp (hbound i b)
  have htc (i : OmegaOne) (b c : Bool) : tip c ∈ closure (T i b) ↔ c = b := by
    constructor
    · intro h
      have hne := (hTb i b h).1
      cases b <;> cases c <;> first | rfl | exact (hne rfl).elim
    · rintro rfl
      exact subset_closure (hT i c).1
  have hto i b c : tip c ∈ T i b ↔ c = b :=
    ⟨fun h ↦ (htc i b c).mp (subset_closure h), fun h ↦ h ▸ (hT i b).1⟩
  have htip i b : tip b ∉ C i := fun h ↦ (hC i h).2 (by cases b <;> simp)
  have hcl : IsClosed (grow C (fun i b ↦ closure (T i b))) :=
    isClosed_grow htip htc (fun _ ↦ isClosed_closure) (fun _ _ ↦ isClosed_closure)
  have hop : IsOpen (grow S T) :=
    isOpen_grow (fun i b h ↦ htip i b (subset_closure h)) hto hs (fun i b ↦ (hT i b).2)
  have hxin : x ∈ grow S T := Reached.seed _ (by simpa [S] using hxV)
  refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
    (grow_mono (fun _ ↦ subset_closure) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
  apply Subset.trans _ hUW
  apply grow_subset (fun y h ↦ (hC y.index h).1)
  intro y b hb hy
  simpa only [hb, ↓reduceIte, mem_preimage, copy_ordinary] using (hTb y.index b hy).2

end TopologyByExample.HewittCondensedCorkscrew

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.HewittOpenSets
section _Consolidated_005

/-!
# Disjoint open sets in Hewitt's condensed corkscrew

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.HewittCondensedCorkscrew
open DoubleJones
open TychonoffCorkscrew (gluing)
open DeletedTychonoffPlank (mkCoe)

/-- A chosen isolated point of the original corkscrew in each integer quadrant. -/
noncomputable def site (n : ℤ) := gluing.chart n (mkCoe ⊥ (0 : ℕ))

private theorem site_eq (n : ℤ) : site n = .point n (mkCoe ⊥ (0 : ℕ)) := by
  simp [site, DoubleJones.Data.chart, DoubleJones.Data.slot, TychonoffCorkscrew.gluing,
    DeletedTychonoffPlank.mkCoe]

theorem isOpen_singleton_site (n : ℤ) : IsOpen {site n} := by
  have ho : IsOpen ({mkCoe ⊥ (0 : ℕ)} : Set DeletedTychonoffPlank) := by
    simpa only [image_singleton] using DeletedTychonoffPlank.isOpenEmbedding_mkCoe_zero.isOpenMap _
      (SuccOrder.isOpen_singleton_bot (α := OmegaOne))
  rw [show {site n} = gluing.chart n '' {mkCoe ⊥ (0 : ℕ)} from by simp [site]]
  exact gluing.isOpen_chart_image ho (disjoint_left.mpr fun _ h ↦ h ▸ OnePoint.coe_ne_infty 0)
    (disjoint_left.mpr fun _ h ↦ h ▸ OnePoint.coe_ne_infty ⊥) n

private noncomputable def seed (x : Space) (i : OmegaOne) : Set TychonoffCorkscrew.Space := by
  classical exact if i = x.index then {ordinary x} else ∅

private theorem seed_iff {x y : Space} : ordinary y ∈ seed x y.index ↔ y = x := by
  classical
  simp only [seed]
  split_ifs with h
  · constructor
    · intro he
      exact Space.ext h (DoubleJones.Space.point.inj he).1 (DoubleJones.Space.point.inj he).2
    · rintro rfl; rfl
  · simp [show y ≠ x from fun e ↦ h (e ▸ rfl)]

private theorem tip_not_seed (x : Space) (i : OmegaOne) (b : Bool) : tip b ∉ seed x i := by
  classical
  unfold seed
  split <;> cases b <;> simp [ordinary, tip]

private theorem isOpen_seed (x : Space) (h : IsOpen {ordinary x}) (i : OmegaOne) :
    IsOpen (seed x i) := by classical unfold seed; split <;> simp [h]

private theorem isClosed_seed (x : Space) (i : OmegaOne) : IsClosed (seed x i) := by
  classical unfold seed; split <;> simp

private structure Tails where
  region : Bool → Set TychonoffCorkscrew.Space
  open_region : ∀ b, IsOpen (region b)
  tips : ∀ b c, tip c ∈ region b ↔ c = b
  unique : ∀ {b c t}, t ∈ region b → t ∈ region c → b = c
  avoids : ∀ b, site 0 ∉ region b

private noncomputable def tails : Tails := Classical.choice (by
  classical
  obtain ⟨L, R, hl, hr, hL, hR, hd⟩ := t2_separation (show tip false ≠ tip true by intro h; cases h)
  let A (b : Bool) := (if b then R else L) \ {site 0}
  have hm (b : Bool) : tip b ∈ A b := by
    cases b
    · exact ⟨hL, by simp [site_eq, tip]⟩
    · exact ⟨hR, by simp [site_eq, tip]⟩
  have hu {b c : Bool} {t : TychonoffCorkscrew.Space} (hb : t ∈ A b) (hc : t ∈ A c) : b = c := by
    cases b <;> cases c <;> first | rfl | exact (disjoint_left.mp hd hb.1 hc.1).elim |
      exact (disjoint_left.mp hd hc.1 hb.1).elim
  exact ⟨⟨A, fun b ↦ by
    cases b <;> simp [A, hl.sdiff isClosed_singleton, hr.sdiff isClosed_singleton],
    fun b c ↦ ⟨fun h ↦ hu (hm c) h, fun h ↦ h ▸ hm b⟩, hu, fun _ h ↦ h.2 rfl⟩⟩)

private noncomputable def region (x : Space) := grow (seed x) (fun _ ↦ tails.region)

private theorem mem_region (x : Space) : x ∈ region x := Reached.seed x (seed_iff.mpr rfl)

private theorem open_region {x : Space} (h : IsOpen {ordinary x}) : IsOpen (region x) :=
  isOpen_grow (tip_not_seed x) (fun _ ↦ tails.tips) (isOpen_seed x h) (fun _ ↦ tails.open_region)

private theorem distinct_roots {x y : Space} (hx : ordinary x = site 0)
    (hy : ordinary y = site 0) {z : Space} (hz : z ∈ region x) (hz' : z ∈ region y) : x = y := by
  change Reached (seed x) _ z at hz
  induction hz with
  | seed z h =>
    have he := seed_iff.mp h
    subst z
    cases (show Reached (seed y) _ x from hz') with
    | seed _ h => exact seed_iff.mp h
    | child _ b _ ht => exact (tails.avoids b (hx ▸ ht)).elim
  | child z b _ ht ih =>
    cases (show Reached (seed y) _ z from hz') with
    | seed _ h =>
      have he := seed_iff.mp h
      exact (tails.avoids b ((he ▸ hy) ▸ ht)).elim
    | child _ c hc ht' =>
      obtain rfl := tails.unique ht ht'
      exact ih hc

/-- Uncountably many disjoint open regions grow from isolated ordinary seeds,
one centrally located in each original corkscrew. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let root (i : OmegaOne) := copy i (site 0)
  have ho i : ordinary (root i) = site 0 := rfl
  let A i := region (root i)
  have hD {i j : OmegaOne} (h : i ≠ j) : Disjoint (A i) (A j) :=
    disjoint_left.mpr fun _ hi hj ↦ h (congrArg Space.index (distinct_roots (ho i) (ho j) hi hj))
  have hinj : Function.Injective A := fun i j h ↦ by
    by_contra ne
    exact disjoint_left.mp (hD ne) (mem_region (root i)) (h ▸ mem_region (root i))
  intro h
  have hc := h (range A) (forall_mem_range.mpr fun i ↦
    ⟨open_region (ho i ▸ isOpen_singleton_site 0), root i, mem_region _⟩) (by
      rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ he
      exact hD (fun h ↦ he (h ▸ rfl)))
  exact not_countable_univ (countable_of_injective_of_countable_image hinj.injOn
    (by simpa only [image_univ] using hc))

private theorem root_not_mem_other {x y : Space} (hx : ordinary x = site 0) (hne : x ≠ y) :
    x ∉ region y := by
  intro h
  cases (show Reached (seed y) _ x from h) with
  | seed _ h => exact hne (seed_iff.mp h)
  | child _ b _ ht => exact tails.avoids b (hx ▸ ht)

/-- Inside a region grown from a central seed, the complement of another
single-seed region is relatively open. The two tail pieces of each copy are
disjoint, leaving only the second seed to remove from an unselected piece. -/
private theorem open_region_sdiff (x y : Space) (hx : ordinary x = site 0) :
    IsOpen (region x \ region y) := by
  apply isOpen_iff.mpr
  intro i
  rw [preimage_sdiff, region, region, preimage_grow (tip_not_seed x) (fun _ ↦ tails.tips),
    preimage_grow (tip_not_seed y) (fun _ ↦ tails.tips)]
  apply isOpen_iff_mem_nhds.mpr
  rintro t ⟨ht, hnot⟩
  rcases ht with hs | ht
  · have hopen := isOpen_seed x (hx ▸ isOpen_singleton_site 0) i
    apply mem_of_superset (hopen.mem_nhds hs)
    intro u hu
    have he : seed x i ⊆ {ordinary x} := by classical unfold seed; split <;> simp
    have hut : u = t := (he hu).trans (he hs).symm
    exact hut ▸ ⟨Or.inl hs, hnot⟩
  · obtain ⟨b, hb, ht⟩ := mem_iUnion₂.mp ht
    have hn : anchor i b ∉ region y := fun h ↦ hnot (Or.inr (mem_iUnion₂.mpr ⟨b,h,ht⟩))
    apply mem_of_superset (((tails.open_region b).sdiff (isClosed_seed y i)).mem_nhds
      ⟨ht, fun h ↦ hnot (Or.inl h)⟩)
    intro u hu
    refine ⟨Or.inr (mem_iUnion₂.mpr ⟨b,hb,hu.1⟩), ?_⟩
    rintro (h | h)
    · exact hu.2 h
    · obtain ⟨c,hc,hu'⟩ := mem_iUnion₂.mp h
      exact hn ((tails.unique hu.1 hu') ▸ hc)

/-- The central seed has an open neighbourhood containing no connected open
neighbourhood of the seed. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  let x := copy ⊥ (site 0)
  have hx : ordinary x = site 0 := rfl
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    x _ ((open_region (hx ▸ isOpen_singleton_site 0)).mem_nhds (mem_region x))
  let i := pairs.symm (x,x)
  have hp : copy i .pos ∈ V := by simpa [i,copy] using hxV
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp (hVo.preimage (continuous_copy i))).2.2 hp
  let n := max N 1
  let y := copy i (site n)
  have hy : y ∈ V := hN n (le_max_left ..) _
  have hne : x ≠ y := by
    intro he
    have hz := congrArg Space.level he
    change (copy ⊥ (site 0)).level = (copy i (site n)).level at hz
    rw [site_eq,site_eq] at hz
    change (0 : ℤ) = n at hz
    have := le_max_right N 1
    omega
  have hoy : IsOpen (region y) := open_region (isOpen_singleton_site n)
  have hsd := open_region_sdiff x y hx
  have hxy := root_not_mem_other hx hne
  have hcov : V ⊆ (region x \ region y) ∪ region y := by
    intro z hz
    by_cases h : z ∈ region y
    exacts [Or.inr h, Or.inl ⟨hVU hz,h⟩]
  have hsmall := hVc.isPreconnected.subset_left_of_subset_union hsd hoy disjoint_sdiff_left
    hcov ⟨x, hxV, mem_region x, hxy⟩
  exact (hsmall hy).2 (mem_region y)

end TopologyByExample.HewittCondensedCorkscrew

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
section _Consolidated_006

/-!
# Eight non-countably-metacompact dispersion-free biconnected spaces under diamond

Applying `MillerConeBlowUp` (under `Diamond`, which implies the continuum hypothesis) to eight
separable, totally disconnected, non-countably-metacompact fibres built from
`NyikosDowker.Space` realises all eight non-countably-metacompact rows in the Hausdorff
dispersion-free biconnected cluster of the 28-property study:

1. `MillerNyikosBlowUp`: completely normal, not countably metacompact
   (`1111111110100000100100000000`).
2. `MillerNyikosCantorBlowUp`: normal, not completely normal, not countably metacompact
   (`1111111100100000100100000000`).
3. `MillerNyikosSorgenfreyBlowUp`: completely regular, not normal, not countably metacompact
   (`1111111000100000100100000000`).
4. `MillerNyikosDeletedCorkscrewBlowUp`: regular, functionally Hausdorff, not completely regular,
   not countably metacompact (`1111110000100000100100000000`).
5. `MillerNyikosCorkscrewBlowUp`: regular, not functionally Hausdorff, not strongly connected,
   not countably metacompact (`1111010000100000100100000000`).
6. `MillerNyikosRationalKBlowUp`: functionally Hausdorff, not regular, not countably metacompact
   (`1111100000100000100100000000`).
7. `MillerNyikosUrysohnBlowUp`: Urysohn, not functionally Hausdorff, not regular, not strongly
   connected, not countably metacompact (`1111000000100000100100000000`).
8. `MillerNyikosNonUrysohnBlowUp`: Hausdorff, not Urysohn, not strongly connected, not countably
   metacompact (`1110000000100000100100000000`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample

open OrdinalCombinatorics

/-! ### Helper for non-countably-metacompact sums with `NyikosDowker.Space` -/

private theorem not_countablyMetacompactSpace_sum_nyikos {Y : Type*} [TopologicalSpace Y]
    (hdiam : Diamond) : ¬CountablyMetacompactSpace (NyikosDowker.Space hdiam ⊕ Y) := by
  intro h
  have hc : IsClosedEmbedding (Sum.inl : NyikosDowker.Space hdiam → NyikosDowker.Space hdiam ⊕ Y) :=
    IsClosedEmbedding.inl
  exact NyikosDowker.physical_not_countablyMetacompactSpace _ _ hc.countablyMetacompactSpace

private theorem not_completelyNormalSpace_sum_inr {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬CompletelyNormalSpace Y) : ¬CompletelyNormalSpace (X ⊕ Y) :=
  fun hcn ↦ h (completelyNormalSpace_sum_iff.mp hcn).2

private theorem not_normalSpace_sum_inr {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ¬NormalSpace Y) : ¬NormalSpace (X ⊕ Y) :=
  fun hn ↦ h (normalSpace_sum_iff.mp hn).2

private theorem not_completelyRegularSpace_sum_inr {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬CompletelyRegularSpace Y) : ¬CompletelyRegularSpace (X ⊕ Y) :=
  fun hcr ↦ h (completelyRegularSpace_sum_iff.mp hcr).2

private theorem not_functionallyHausdorffSpace_sum_inr {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬FunctionallyHausdorffSpace Y) :
    ¬FunctionallyHausdorffSpace (X ⊕ Y) :=
  fun hfh ↦ h (functionallyHausdorffSpace_sum_iff.mp hfh).2

private theorem not_regularSpace_sum_inr {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ¬RegularSpace Y) : ¬RegularSpace (X ⊕ Y) :=
  fun hreg ↦ h (regularSpace_sum_iff.mp hreg).2

private theorem not_t25Space_sum_inr {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ¬T25Space Y) : ¬T25Space (X ⊕ Y) :=
  fun ht ↦ h (t25Space_sum_iff.mp ht).2

/-! ### Space 1: Completely normal, biconnected, dispersion-free, not countably metacompact -/

/-- The Miller cone blow-up over Nyikos's diamond Dowker space. -/
abbrev MillerNyikosBlowUp (hdiam : Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis (NyikosDowker.Space hdiam)

namespace MillerNyikosBlowUp

theorem nonempty (hdiam : Diamond) : Nonempty (MillerNyikosBlowUp hdiam) := inferInstance
theorem nontrivial (hdiam : Diamond) : Nontrivial (MillerNyikosBlowUp hdiam) := inferInstance
theorem t2Space (hdiam : Diamond) : T2Space (MillerNyikosBlowUp hdiam) := inferInstance
theorem completelyNormalSpace (hdiam : Diamond) :
    CompletelyNormalSpace (MillerNyikosBlowUp hdiam) := inferInstance
theorem biconnectedSpace (hdiam : Diamond) : BiconnectedSpace (MillerNyikosBlowUp hdiam) :=
  MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hdiam : Diamond) :
    ¬HasDispersionPoint (MillerNyikosBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosBlowUp hdiam) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    (NyikosDowker.physical_not_countablyMetacompactSpace _ _)

end MillerNyikosBlowUp

/-! ### Space 2: Normal, not completely normal, biconnected, dispersion-free, ¬CM -/

/-- The Miller cone blow-up over `NyikosDowker.Space hdiam ⊕ CantorContinuumCube`. -/
abbrev MillerNyikosCantorBlowUp (hdiam : Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis (NyikosDowker.Space hdiam ⊕ CantorContinuumCube)

namespace MillerNyikosCantorBlowUp

theorem nonempty (hdiam : Diamond) : Nonempty (MillerNyikosCantorBlowUp hdiam) := inferInstance
theorem nontrivial (hdiam : Diamond) : Nontrivial (MillerNyikosCantorBlowUp hdiam) := inferInstance
theorem t2Space (hdiam : Diamond) : T2Space (MillerNyikosCantorBlowUp hdiam) := inferInstance
theorem normalSpace (hdiam : Diamond) : NormalSpace (MillerNyikosCantorBlowUp hdiam) :=
  inferInstance
theorem not_completelyNormalSpace (hdiam : Diamond) :
    ¬CompletelyNormalSpace (MillerNyikosCantorBlowUp hdiam) :=
  MillerConeBlowUp.not_completelyNormalSpace_of_not
    (not_completelyNormalSpace_sum_inr CantorContinuumCube.not_completelyNormalSpace)
theorem biconnectedSpace (hdiam : Diamond) : BiconnectedSpace (MillerNyikosCantorBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ CantorContinuumCube) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hdiam : Diamond) :
    ¬HasDispersionPoint (MillerNyikosCantorBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosCantorBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosCantorBlowUp hdiam) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    (not_countablyMetacompactSpace_sum_nyikos hdiam)

end MillerNyikosCantorBlowUp

/-! ### Space 3: Completely regular, not normal, biconnected, dispersion-free, ¬CM -/

/-- The Miller cone blow-up over `NyikosDowker.Space hdiam ⊕ (SorgenfreyLine × SorgenfreyLine)`. -/
abbrev MillerNyikosSorgenfreyBlowUp (hdiam : Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis
    (NyikosDowker.Space hdiam ⊕ (SorgenfreyLine × SorgenfreyLine))

namespace MillerNyikosSorgenfreyBlowUp

theorem nonempty (hdiam : Diamond) : Nonempty (MillerNyikosSorgenfreyBlowUp hdiam) := inferInstance
theorem nontrivial (hdiam : Diamond) : Nontrivial (MillerNyikosSorgenfreyBlowUp hdiam) :=
  inferInstance
theorem t2Space (hdiam : Diamond) : T2Space (MillerNyikosSorgenfreyBlowUp hdiam) := inferInstance
theorem completelyRegularSpace (hdiam : Diamond) :
    CompletelyRegularSpace (MillerNyikosSorgenfreyBlowUp hdiam) := inferInstance
theorem not_normalSpace (hdiam : Diamond) :
    ¬NormalSpace (MillerNyikosSorgenfreyBlowUp hdiam) :=
  MillerConeBlowUp.not_normalSpace_of_not
    (not_normalSpace_sum_inr SorgenfreyLine.not_normalSpace_prod)
theorem biconnectedSpace (hdiam : Diamond) :
    BiconnectedSpace (MillerNyikosSorgenfreyBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕ (SorgenfreyLine × SorgenfreyLine)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hdiam : Diamond) :
    ¬HasDispersionPoint (MillerNyikosSorgenfreyBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosSorgenfreyBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosSorgenfreyBlowUp hdiam) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    (not_countablyMetacompactSpace_sum_nyikos hdiam)

end MillerNyikosSorgenfreyBlowUp

/-! ### Space 4: Regular, functionally Hausdorff, ¬CR, biconnected, dispersion-free, ¬CM -/

/-- The Miller cone blow-up over `NyikosDowker.Space hdiam ⊕ DeletedSorgenfreyCorkscrew`. -/
abbrev MillerNyikosDeletedCorkscrewBlowUp (hdiam : Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis
    (NyikosDowker.Space hdiam ⊕ DeletedSorgenfreyCorkscrew hdiam.continuum_hypothesis)

namespace MillerNyikosDeletedCorkscrewBlowUp

theorem nonempty (hdiam : Diamond) : Nonempty (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  inferInstance
theorem nontrivial (hdiam : Diamond) : Nontrivial (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  inferInstance
theorem t2Space (hdiam : Diamond) : T2Space (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  inferInstance
theorem regularSpace (hdiam : Diamond) :
    RegularSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) := inferInstance
theorem functionallyHausdorffSpace (hdiam : Diamond) :
    FunctionallyHausdorffSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) := inferInstance
theorem not_completelyRegularSpace (hdiam : Diamond) :
    ¬CompletelyRegularSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  MillerConeBlowUp.not_completelyRegularSpace_of_not
    (not_completelyRegularSpace_sum_inr DeletedSorgenfreyCorkscrew.not_completelyRegularSpace)
theorem biconnectedSpace (hdiam : Diamond) :
    BiconnectedSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕ DeletedSorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hdiam : Diamond) :
    ¬HasDispersionPoint (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosDeletedCorkscrewBlowUp hdiam) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    (not_countablyMetacompactSpace_sum_nyikos hdiam)

end MillerNyikosDeletedCorkscrewBlowUp

/-! ### Space 5: Regular, ¬FH, ¬SC, biconnected, dispersion-free, ¬CM -/

/-- The Miller cone blow-up over `NyikosDowker.Space hdiam ⊕ SorgenfreyCorkscrew`. -/
abbrev MillerNyikosCorkscrewBlowUp (hdiam : Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis
    (NyikosDowker.Space hdiam ⊕ SorgenfreyCorkscrew hdiam.continuum_hypothesis)

namespace MillerNyikosCorkscrewBlowUp

theorem nonempty (hdiam : Diamond) : Nonempty (MillerNyikosCorkscrewBlowUp hdiam) := inferInstance
theorem nontrivial (hdiam : Diamond) : Nontrivial (MillerNyikosCorkscrewBlowUp hdiam) :=
  inferInstance
theorem t2Space (hdiam : Diamond) : T2Space (MillerNyikosCorkscrewBlowUp hdiam) := inferInstance
theorem regularSpace (hdiam : Diamond) : RegularSpace (MillerNyikosCorkscrewBlowUp hdiam) :=
  inferInstance
theorem not_functionallyHausdorffSpace (hdiam : Diamond) :
    ¬FunctionallyHausdorffSpace (MillerNyikosCorkscrewBlowUp hdiam) :=
  MillerConeBlowUp.not_functionallyHausdorffSpace_of_not
    (not_functionallyHausdorffSpace_sum_inr SorgenfreyCorkscrew.not_functionallyHausdorffSpace)
theorem biconnectedSpace (hdiam : Diamond) :
    BiconnectedSpace (MillerNyikosCorkscrewBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕ SorgenfreyCorkscrew hdiam.continuum_hypothesis) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hdiam : Diamond) :
    ¬HasDispersionPoint (MillerNyikosCorkscrewBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosCorkscrewBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosCorkscrewBlowUp hdiam) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    (not_countablyMetacompactSpace_sum_nyikos hdiam)

end MillerNyikosCorkscrewBlowUp

/-! ### Space 6: Functionally Hausdorff, ¬Regular, biconnected, dispersion-free, ¬CM -/

/-- The Miller cone blow-up over `NyikosDowker.Space hdiam ⊕ RationalKSpace`. -/
abbrev MillerNyikosRationalKBlowUp (hdiam : Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis (NyikosDowker.Space hdiam ⊕ RationalKSpace)

namespace MillerNyikosRationalKBlowUp

theorem nonempty (hdiam : Diamond) : Nonempty (MillerNyikosRationalKBlowUp hdiam) := inferInstance
theorem nontrivial (hdiam : Diamond) : Nontrivial (MillerNyikosRationalKBlowUp hdiam) :=
  inferInstance
theorem functionallyHausdorffSpace (hdiam : Diamond) :
    FunctionallyHausdorffSpace (MillerNyikosRationalKBlowUp hdiam) := inferInstance
theorem not_regularSpace (hdiam : Diamond) :
    ¬RegularSpace (MillerNyikosRationalKBlowUp hdiam) :=
  MillerConeBlowUp.not_regularSpace_of_not
    (not_regularSpace_sum_inr RationalKSpace.not_regularSpace)
theorem biconnectedSpace (hdiam : Diamond) :
    BiconnectedSpace (MillerNyikosRationalKBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ RationalKSpace) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hdiam : Diamond) :
    ¬HasDispersionPoint (MillerNyikosRationalKBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosRationalKBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosRationalKBlowUp hdiam) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    (not_countablyMetacompactSpace_sum_nyikos hdiam)

end MillerNyikosRationalKBlowUp

/-! ### Space 7: Urysohn, ¬FH, ¬Regular, ¬SC, biconnected, dispersion-free, ¬CM -/

/-- The Miller cone blow-up over `NyikosDowker.Space ⊕ (SorgenfreyCorkscrew ⊕ RationalKSpace)`. -/
abbrev MillerNyikosUrysohnBlowUp (hdiam : Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis
    (NyikosDowker.Space hdiam ⊕
      (SorgenfreyCorkscrew hdiam.continuum_hypothesis ⊕ RationalKSpace))

namespace MillerNyikosUrysohnBlowUp

theorem nonempty (hdiam : Diamond) : Nonempty (MillerNyikosUrysohnBlowUp hdiam) := inferInstance
theorem nontrivial (hdiam : Diamond) : Nontrivial (MillerNyikosUrysohnBlowUp hdiam) := inferInstance
theorem t25Space (hdiam : Diamond) : T25Space (MillerNyikosUrysohnBlowUp hdiam) := inferInstance
theorem not_functionallyHausdorffSpace (hdiam : Diamond) :
    ¬FunctionallyHausdorffSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_functionallyHausdorffSpace_of_not
    (not_functionallyHausdorffSpace_sum_inr fun hfh ↦
      SorgenfreyCorkscrew.not_functionallyHausdorffSpace
        (functionallyHausdorffSpace_sum_iff.mp hfh).1)
theorem not_regularSpace (hdiam : Diamond) :
    ¬RegularSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_regularSpace_of_not
    (not_regularSpace_sum_inr (not_regularSpace_sum_inr RationalKSpace.not_regularSpace))
theorem biconnectedSpace (hdiam : Diamond) :
    BiconnectedSpace (MillerNyikosUrysohnBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace
      (SorgenfreyCorkscrew hdiam.continuum_hypothesis ⊕ RationalKSpace) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  let _ : TotallyDisconnectedSpace
      (NyikosDowker.Space hdiam ⊕
        (SorgenfreyCorkscrew hdiam.continuum_hypothesis ⊕ RationalKSpace)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hdiam : Diamond) :
    ¬HasDispersionPoint (MillerNyikosUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    (not_countablyMetacompactSpace_sum_nyikos hdiam)

end MillerNyikosUrysohnBlowUp

/-! ### Space 8: Hausdorff, ¬Urysohn, ¬SC, biconnected, dispersion-free, ¬CM -/

/-- The Miller cone blow-up over `NyikosDowker.Space hdiam ⊕ NonUrysohn`. -/
abbrev MillerNyikosNonUrysohnBlowUp (hdiam : Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis (NyikosDowker.Space hdiam ⊕ NonUrysohn)

namespace MillerNyikosNonUrysohnBlowUp

theorem nonempty (hdiam : Diamond) : Nonempty (MillerNyikosNonUrysohnBlowUp hdiam) := inferInstance
theorem nontrivial (hdiam : Diamond) : Nontrivial (MillerNyikosNonUrysohnBlowUp hdiam) :=
  inferInstance
theorem t2Space (hdiam : Diamond) : T2Space (MillerNyikosNonUrysohnBlowUp hdiam) := inferInstance
theorem not_t25Space (hdiam : Diamond) : ¬T25Space (MillerNyikosNonUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_t25Space_of_not
    (not_t25Space_sum_inr NonUrysohn.not_t25Space)
theorem biconnectedSpace (hdiam : Diamond) :
    BiconnectedSpace (MillerNyikosNonUrysohnBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ NonUrysohn) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hdiam : Diamond) :
    ¬HasDispersionPoint (MillerNyikosNonUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosNonUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosNonUrysohnBlowUp hdiam) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    (not_countablyMetacompactSpace_sum_nyikos hdiam)

end MillerNyikosNonUrysohnBlowUp

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.MillerPowerBlowUps
section _Consolidated_007

/-!
# Three Miller cone blow-ups under the continuum hypothesis

The continuum power of the discrete naturals is separable and fails countable
metacompactness. Inserting its sum with the Sorgenfrey plane or a Jones corkscrew
as a closed fibre preserves that failure and the specified separation obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Topology TopologicalSpace Cardinal
namespace TopologyByExample

local instance : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace

private theorem badSum {Y : Type*} [TopologicalSpace Y] :
    ¬CountablyMetacompactSpace (NaturalsContinuumPower ⊕ Y) := by
  intro h
  have hc : IsClosedEmbedding (Sum.inl : NaturalsContinuumPower → NaturalsContinuumPower ⊕ Y) :=
    IsClosedEmbedding.inl
  exact NaturalsPowerMetacompact.not_countablyMetacompactContinuum hc.countablyMetacompactSpace

private theorem not_normalSpace_sum_inr_m007 {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ¬NormalSpace Y) : ¬NormalSpace (X ⊕ Y) :=
  fun hn ↦ h (normalSpace_sum_iff.mp hn).2

private theorem not_completelyRegularSpace_sum_inr_m007 {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬CompletelyRegularSpace Y) : ¬CompletelyRegularSpace (X ⊕ Y) :=
  fun hcr ↦ h (completelyRegularSpace_sum_iff.mp hcr).2

private theorem not_functionallyHausdorffSpace_sum_inr_m007 {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬FunctionallyHausdorffSpace Y) :
    ¬FunctionallyHausdorffSpace (X ⊕ Y) :=
  fun hfh ↦ h (functionallyHausdorffSpace_sum_iff.mp hfh).2

/-- The Miller cone blow-up over `NaturalsContinuumPower ⊕ (SorgenfreyLine × SorgenfreyLine)`. -/
abbrev MillerPowerSorgenfreyBlowUp (hch : continuum.{0} = aleph 1) : Type :=
  MillerConeBlowUp hch
    (NaturalsContinuumPower ⊕ (SorgenfreyLine × SorgenfreyLine))

namespace MillerPowerSorgenfreyBlowUp

theorem nonempty (hch : continuum.{0} = aleph 1) :
    Nonempty (MillerPowerSorgenfreyBlowUp hch) := inferInstance
theorem nontrivial (hch : continuum.{0} = aleph 1) : Nontrivial (MillerPowerSorgenfreyBlowUp hch) :=
  inferInstance
theorem t2Space (hch : continuum.{0} = aleph 1) :
    T2Space (MillerPowerSorgenfreyBlowUp hch) := inferInstance
theorem completelyRegularSpace (hch : continuum.{0} = aleph 1) :
    CompletelyRegularSpace (MillerPowerSorgenfreyBlowUp hch) := inferInstance
theorem not_normalSpace (hch : continuum.{0} = aleph 1) :
    ¬NormalSpace (MillerPowerSorgenfreyBlowUp hch) :=
  MillerConeBlowUp.not_normalSpace_of_not
    (not_normalSpace_sum_inr_m007 SorgenfreyLine.not_normalSpace_prod)
theorem biconnectedSpace (hch : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerPowerSorgenfreyBlowUp hch) := by
  let _ : TotallyDisconnectedSpace
      (NaturalsContinuumPower ⊕ (SorgenfreyLine × SorgenfreyLine)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hch : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerPowerSorgenfreyBlowUp hch) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hch : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerPowerSorgenfreyBlowUp hch) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hch : continuum.{0} = aleph 1) :
    ¬CountablyMetacompactSpace (MillerPowerSorgenfreyBlowUp hch) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    badSum

end MillerPowerSorgenfreyBlowUp

/-- The Miller cone blow-up over `NaturalsContinuumPower ⊕ DeletedSorgenfreyCorkscrew`. -/
abbrev MillerPowerDeletedCorkscrewBlowUp (hch : continuum.{0} = aleph 1) : Type :=
  MillerConeBlowUp hch
    (NaturalsContinuumPower ⊕ DeletedSorgenfreyCorkscrew hch)

namespace MillerPowerDeletedCorkscrewBlowUp

theorem nonempty (hch : continuum.{0} = aleph 1) :
    Nonempty (MillerPowerDeletedCorkscrewBlowUp hch) :=
  inferInstance
theorem nontrivial (hch : continuum.{0} = aleph 1) :
    Nontrivial (MillerPowerDeletedCorkscrewBlowUp hch) :=
  inferInstance
theorem t2Space (hch : continuum.{0} = aleph 1) : T2Space (MillerPowerDeletedCorkscrewBlowUp hch) :=
  inferInstance
theorem regularSpace (hch : continuum.{0} = aleph 1) :
    RegularSpace (MillerPowerDeletedCorkscrewBlowUp hch) := inferInstance
theorem functionallyHausdorffSpace (hch : continuum.{0} = aleph 1) :
    FunctionallyHausdorffSpace (MillerPowerDeletedCorkscrewBlowUp hch) := inferInstance
theorem not_completelyRegularSpace (hch : continuum.{0} = aleph 1) :
    ¬CompletelyRegularSpace (MillerPowerDeletedCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_completelyRegularSpace_of_not
    (not_completelyRegularSpace_sum_inr_m007 DeletedSorgenfreyCorkscrew.not_completelyRegularSpace)
theorem biconnectedSpace (hch : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerPowerDeletedCorkscrewBlowUp hch) := by
  let _ : TotallyDisconnectedSpace
      (NaturalsContinuumPower ⊕ DeletedSorgenfreyCorkscrew hch) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hch : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerPowerDeletedCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hch : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerPowerDeletedCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hch : continuum.{0} = aleph 1) :
    ¬CountablyMetacompactSpace (MillerPowerDeletedCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    badSum

end MillerPowerDeletedCorkscrewBlowUp

/-- The Miller cone blow-up over `NaturalsContinuumPower ⊕ SorgenfreyCorkscrew`. -/
abbrev MillerPowerCorkscrewBlowUp (hch : continuum.{0} = aleph 1) : Type :=
  MillerConeBlowUp hch
    (NaturalsContinuumPower ⊕ SorgenfreyCorkscrew hch)

namespace MillerPowerCorkscrewBlowUp

theorem nonempty (hch : continuum.{0} = aleph 1) :
    Nonempty (MillerPowerCorkscrewBlowUp hch) := inferInstance
theorem nontrivial (hch : continuum.{0} = aleph 1) : Nontrivial (MillerPowerCorkscrewBlowUp hch) :=
  inferInstance
theorem t2Space (hch : continuum.{0} = aleph 1) :
    T2Space (MillerPowerCorkscrewBlowUp hch) := inferInstance
theorem regularSpace (hch : continuum.{0} = aleph 1) :
    RegularSpace (MillerPowerCorkscrewBlowUp hch) :=
  inferInstance
theorem not_functionallyHausdorffSpace (hch : continuum.{0} = aleph 1) :
    ¬FunctionallyHausdorffSpace (MillerPowerCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_functionallyHausdorffSpace_of_not
    (not_functionallyHausdorffSpace_sum_inr_m007 SorgenfreyCorkscrew.not_functionallyHausdorffSpace)
theorem biconnectedSpace (hch : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerPowerCorkscrewBlowUp hch) := by
  let _ : TotallyDisconnectedSpace
      (NaturalsContinuumPower ⊕ SorgenfreyCorkscrew hch) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hch : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerPowerCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hch : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerPowerCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hch : continuum.{0} = aleph 1) :
    ¬CountablyMetacompactSpace (MillerPowerCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    badSum

end MillerPowerCorkscrewBlowUp

end TopologyByExample

end

end _Consolidated_007
