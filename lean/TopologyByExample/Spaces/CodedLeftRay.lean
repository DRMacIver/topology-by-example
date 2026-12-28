/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A left-ray refinement of a set of reals

Index a set of reals by the countable ordinals and make initial segments
open. The first point in each member of a countable real basis witnesses
hereditary separability. Closed neighbourhoods of sufficiently late points
then contain real neighbourhoods, an obstruction to zero-dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CodedLeftRay

/-- The countable ordinals, with their topology specified below. -/
structure Space where
  /-- Position in the well ordering. -/
  idx : OmegaOne

private theorem idx_injective : Function.Injective Space.idx :=
  fun ⟨_⟩ ⟨_⟩ h ↦ congrArg Space.mk h

/-- The set of points has size ℵ₁. -/
theorem cardinality : #Space = aleph 1 :=
  (mk_congr (show Space ≃ OmegaOne from ⟨Space.idx, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩)).trans
    OrdinalCardinalities.omegaOne

instance : Uncountable Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_eq cardinality.symm)

/-- Assign a distinct real number to each ordinal. -/
def code : Space ↪ ℝ :=
  Classical.choice (show #Space ≤ #ℝ by
    rw [cardinality, mk_real]
    exact aleph_one_le_continuum)

/-- A real neighbourhood intersected with the segment up to the given point
must be contained in each open neighbourhood of the point. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set ℝ, IsOpen V ∧ code x ∈ V ∧
    ∀ y, y.idx ≤ x.idx → code y ∈ V → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨A, ha, hx', hA⟩ := hu x hx.1
    obtain ⟨B, hb, hx'', hB⟩ := hv x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hx', hx''⟩,
      fun y hy hz ↦ ⟨hA y hy hz.1, hB y hy hz.2⟩⟩
  isOpen_sUnion F hf x hx := by
    obtain ⟨U, hu, hxu⟩ := hx
    obtain ⟨V, hv, hx', hs⟩ := hf U hu x hxu
    exact ⟨V, hv, hx', fun y hy hz ↦ mem_sUnion_of_mem (hs y hy hz) hu⟩

/-- Giving the points their real codes is a continuous injection. -/
theorem continuous_code : Continuous code :=
  continuous_def.mpr fun U hu _ hx ↦ ⟨U, hu, hx, fun _ _ h ↦ h⟩

/-- The metric topology of the codes is coarser. -/
theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨induced code inferInstance, continuous_iff_le_induced.mp continuous_code, ?_⟩
  let : TopologicalSpace Space := induced code inferInstance
  exact (show IsEmbedding code from ⟨⟨rfl⟩, code.injective⟩).metrizableSpace

private theorem open_segment (b : OmegaOne) : IsOpen {y : Space | y.idx ≤ b} :=
  fun _ hx ↦ ⟨univ, isOpen_univ, trivial, fun _ hy _ ↦ hy.trans hx⟩

/-- The open initial segments are countable neighbourhoods. -/
theorem locallyCountable : LocallyCountableSpace Space :=
  ⟨fun x ↦ ⟨_, (open_segment x.idx).mem_nhds (le_refl x.idx),
    (OmegaOne.countable_Iic _).preimage idx_injective⟩⟩

/-- Restrict a countable basis of the reals to the initial segment. -/
theorem firstCountable : FirstCountableTopology Space where
  nhds_generated_countable x := by
    have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
    have hb : (𝓝 x).HasBasis (fun B : countableBasis ℝ ↦ code x ∈ B.val)
        (fun B ↦ {y : Space | y.idx ≤ x.idx} ∩ code ⁻¹' B.val) := by
      constructor
      intro U
      constructor
      · intro hu
        obtain ⟨O, hs, ho, hx⟩ := mem_nhds_iff.mp hu
        obtain ⟨V, hv, hx', hV⟩ := ho _ hx
        obtain ⟨B, hb, hx'', hB⟩ :=
          (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx' hv
        exact ⟨⟨B, hb⟩, hx'', fun y hy ↦ hs (hV _ hy.1 (hB hy.2))⟩
      rintro ⟨B, hx, hsub⟩
      have ho := ((isBasis_countableBasis ℝ).isOpen B.property).preimage continuous_code
      exact Filter.mem_of_superset (((open_segment x.idx).inter ho).mem_nhds
        ⟨le_refl x.idx, hx⟩) hsub
    exact hb.isCountablyGenerated

/-- Every nonempty subset has an isolated least point. -/
theorem scattered : ScatteredSpace Space := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hs
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := wellFounded_lt.has_min _ (hs.image Space.idx)
  refine ⟨x, hx, _, (open_segment x.idx).mem_nhds (le_refl x.idx), ?_⟩
  intro y hy
  exact idx_injective (le_antisymm hy.1 (le_of_not_gt (hm _ ⟨y, hy.2, rfl⟩)))

private theorem basic {A : Set Space} {U : Set A} (hu : IsOpen U) {x : A} (hx : x ∈ U) :
    ∃ B : countableBasis ℝ, code x.val ∈ B.val ∧
      ∀ y : A, y.val.idx ≤ x.val.idx → code y.val ∈ B.val → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨W, hw, hx', hs⟩ := hv _ hx
  obtain ⟨B, hb, hx'', hsub⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx' hw
  exact ⟨⟨B, hb⟩, hx'', fun y hy hz ↦ hs _ hy (hsub hz)⟩

/-- Select the first point of each subspace in each basic real open set. -/
theorem hereditarilySeparable : HereditarilySeparableSpace Space := by
  constructor
  intro A
  let I := {B : countableBasis ℝ | ∃ x : A, code x.val ∈ B.val}
  have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  have pick (B : I) : ∃ x : A, code x.val ∈ B.val.val ∧
      ∀ y : A, code y.val ∈ B.val.val → x.val.idx ≤ y.val.idx := by
    let S := {x : A | code x.val ∈ B.val.val}
    have hne : S.Nonempty := B.property
    obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ :=
      wellFounded_lt.has_min _ (hne.image fun z ↦ z.val.idx)
    exact ⟨x, hx, fun y hy ↦ le_of_not_gt (hm _ ⟨y, hy, rfl⟩)⟩
  choose x hx hm using pick
  refine ⟨range x, countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨y, hy⟩
  obtain ⟨B, hb, hs⟩ := basic hu hy
  let b : I := ⟨B, y, hb⟩
  exact ⟨x b, hs _ (hm b y hb) (hx b), mem_range_self _⟩

/-- A zero-dimensional subspace is countable. -/
theorem countable_of_zeroDimensional (A : Set Space) [ZeroDimensionalSpace A] :
    A.Countable := by
  have := hereditarilySeparable.out A
  obtain ⟨S, hs, hd⟩ := exists_countable_dense A
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hs.image fun x ↦ x.val.idx)
  let T := {x : A | b < x.val.idx}
  have bound (x : T) : ∃ B : countableBasis ℝ, code x.val.val ∈ B.val ∧
      ∀ y : A, code y.val ∈ B.val → y.val.idx ≤ x.val.val.idx := by
    obtain ⟨U, hu, hx, hsub⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
        (inferInstance : ZeroDimensionalSpace A)).exists_subset_of_mem_open
        (show x.val ∈ Subtype.val ⁻¹' {y : Space | y.idx ≤ x.val.val.idx} from
          le_refl x.val.val.idx)
        ((open_segment _).preimage continuous_subtypeVal)
    obtain ⟨B, hB, hBU⟩ := basic hu.isOpen hx
    refine ⟨B, hB, fun y hy ↦ hsub ?_⟩
    by_contra hn
    have ho := ((isBasis_countableBasis ℝ).isOpen B.property).preimage
      (continuous_code.comp (continuous_subtypeVal (p := (· ∈ A))))
    obtain ⟨z, ⟨hz, hz'⟩, hzs⟩ :=
      hd.inter_open_nonempty _ (ho.inter hu.isClosed.isOpen_compl) ⟨y, hy, hn⟩
    exact hz' (hBU _ ((hb (mem_image_of_mem _ hzs)).trans x.property.le) hz)
  choose B hx hmax using bound
  have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  have hi : Function.Injective B := by
    intro x y h
    apply Subtype.ext
    apply Subtype.ext
    apply idx_injective
    exact le_antisymm (hmax y x.val (h ▸ hx x)) (hmax x y.val (h.symm ▸ hx y))
  have : Countable T := hi.countable
  refine ((OmegaOne.countable_Iic b).preimage idx_injective |>.union
    (countable_range fun x : T ↦ x.val.val)).mono fun x hx' ↦ ?_
  rcases le_or_gt x.idx b with h | h
  · exact .inl h
  exact .inr ⟨⟨⟨x, hx'⟩, h⟩, rfl⟩

/-- The space cannot be covered by countably many zero-dimensional subspaces. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace Space := by
  rintro ⟨A, he, ha⟩
  apply not_countable_univ (α := Space)
  rw [← he]
  exact countable_iUnion fun n ↦ @countable_of_zeroDimensional (A n) (ha n)

end TopologyByExample.CodedLeftRay
