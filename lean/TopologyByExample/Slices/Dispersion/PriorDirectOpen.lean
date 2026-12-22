/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Choices
public import TopologyByExample.Slices.Dispersion.Indices
import all TopologyByExample.Slices.Dispersion.Sierpinski
import all TopologyByExample.Slices.Dispersion.Open
import all TopologyByExample.Slices.Dispersion.InsertBases
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Direct examples from open and closed extensions

An extremal point rules out local and global arc connectedness. Its deletion
leaves the connected input space, so these constructions have no cut point.
In the open extension the old points form a dense open subspace with the
same α₁, Baire, dimension, dispersion and weight signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.PilotPriorDirect

open Pilot CWComplexes LocalHomotopy PolishSpaces Refinements

open SpecializationContractions

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem dimension_iff {f : X → Y} (hf : IsEmbedding f) {y : Y}
    (hy : range f = {y}ᶜ) : CountableDimensionalSpace Y ↔ CountableDimensionalSpace X := by
  refine ⟨fun _ ↦ countableDimensionalSpace_of_isEmbedding hf, fun h ↦ ?_⟩
  let A : ℕ → Set Y
    | 0 => {y}
    | _ + 1 => range f
  refine CountableDimensionalSpace.of_cover A (fun z _ ↦ mem_iUnion.mpr ?_) ?_
  · rcases eq_or_ne z y with rfl | hn
    · exact ⟨0, rfl⟩
    · exact ⟨1, by change z ∈ range f; rw [hy]; exact hn⟩
  rintro (_ | n)
  · change CountableDimensionalSpace ({y} : Set Y)
    exact countableDimensional_of_subsingleton
  exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff hf.toHomeomorph).mp h

private theorem no_local {x y : X} (h : x ⤳ y) (hne : x ≠ y) :
    ¬ LocallyArcConnectedSpace X := by
  intro ha
  obtain ⟨U, hu, hy, _, harc⟩ := ha.exists_open y univ isOpen_univ trivial
  let a : U := ⟨x, h.mem_open hu hy⟩
  let b : U := ⟨y, hy⟩
  exact PilotSierpinski.no_arc ((subtype_specializes_iff a b).mpr h)
    (fun e ↦ hne (congrArg Subtype.val e)) harc

private theorem open_alpha : Alpha.Space .one (OpenExtension X) ↔ AlphaOne X := by
  refine ⟨fun _ ↦ alphaOne_iff.mpr (Alpha.of_embedding OpenExtension.isEmbedding_some),
    fun h ↦ alphaOne_iff.mp ?_⟩
  rintro (_ | x) s hs
  · refine ⟨⋃ n, s n, Subset.rfl, countable_iUnion fun n ↦ (hs n).1,
      (hs 0).2.1.mono (subset_iUnion _ 0), fun U hu ↦ ?_, fun n ↦ ?_⟩
    · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      have : U = Set.univ := univ_subset_iff.mp
        ((OpenExtension.eq_univ_of_isOpen_of_point_mem ho hx).symm.subset.trans hv)
      simp [this]
    · simp [sdiff_eq_empty.mpr (subset_iUnion s n)]
  obtain ⟨A, ha, hn⟩ := Replacement.trace OpenExtension.isEmbedding_some h
    (Or.inl (mem_range_self x)) s (fun n ↦ (hs n).1) (fun n ↦ (hs n).2.2)
  let C := (⋃ n, s n) ∩ A
  have hfin (n : ℕ) : (s n \ C).Finite := by
    refine ((hn n).insert OpenExtension.point).subset ?_
    rintro z ⟨hz, hz'⟩
    rcases eq_or_ne z OpenExtension.point with rfl | hne
    · exact Or.inl rfl
    · exact Or.inr ⟨⟨hz, by rw [OpenExtension.range_some]; exact hne⟩,
        fun hza ↦ hz' ⟨mem_iUnion.mpr ⟨n, hz⟩, hza⟩⟩
  refine ⟨C, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    ((hs 0).2.1.sdiff (hfin 0)).mono ?_, fun U hu ↦ (ha U hu).subset ?_, hfin⟩
  · exact fun _ hz ↦ by_contra fun h ↦ hz.2 ⟨hz.1, h⟩
  · exact fun _ hz ↦ ⟨hz.1.2, hz.2⟩

private theorem open_pi [Nonempty X] :
    CountablePiWeight (OpenExtension X) ↔ CountablePiWeight X := by
  constructor
  · intro h
    obtain ⟨B, ⟨ho, hp⟩, hc⟩ := h.out
    let f : X → OpenExtension X := OpenExtension.some
    refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.preimage f)⟩
    · rintro _ ⟨b, hb, rfl⟩
      obtain ⟨_, hx, ⟨x, rfl⟩⟩ :=
        Dense.inter_open_nonempty (OpenExtension.denseRange_some (X := X)) _ (ho _ hb).1
          (ho _ hb).2
      exact ⟨(ho _ hb).1.preimage OpenExtension.continuous_some, x, hx⟩
    intro U hu hne
    obtain ⟨b, hb, hsub⟩ := hp (f '' U) (OpenExtension.isOpen_image_some hu) (hne.image _)
    refine ⟨f ⁻¹' b, mem_image_of_mem _ hb, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, he⟩ := hsub hx
    exact OpenExtension.some_injective he ▸ hy
  intro h
  refine CountablePiWeight.extend OpenExtension.isOpenEmbedding_some OpenExtension.point ?_
  rintro (_ | x)
  · exact Or.inl rfl
  · exact Or.inr (mem_range_self x)

/-- Signs common to the extremal-point examples. -/
def extension (a b z p D s c w : Bool) : Signs :=
  ⟨a, b, z, p, true, D, false, true, s, c, true, true, w, false, true, false⟩

private theorem yes {P : Prop} (h : P) : P ↔ true = true := ⟨fun _ ↦ rfl, fun _ ↦ h⟩

private theorem no {P : Prop} (h : ¬ P) : P ↔ false = true := by simpa using h

private theorem extension_matches {a b z p D s c w : Bool} [ContractibleSpace X]
    (ha : Alpha.Space .one X ↔ a) (hb : BaireSpace X ↔ b)
    (hz : CountableDimensionalSpace X ↔ z) (hp : CountablePiWeight X ↔ p)
    (hd : HasCountableDispersionSet X ↔ D) (hs : StronglyParacompactSpace X ↔ s)
    (hc : SubparacompactSpace X ↔ c) (hw : WeightAtMostContinuum X ↔ w)
    {x y : X} (h : x ⤳ y) (hne : x ≠ y)
    (hf : FixedPointProperty X) (hn : ¬ HasCutPoint X) :
    (extension a b z p D s c w).Matches X := by
  have := contractible_simplyConnected (X := X)
  have := contractible_acyclic (X := X)
  simp only [extension, Signs.Matches, Bool.false_eq_true, iff_false, iff_true]
  exact ⟨ha, hb, hz, hp, acyclic_finitelyGeneratedHomology, hd, no_local h hne,
    semi_of_weak weak_of_contractible, hs, hc, simplyConnected_torsionFreeFundamentalGroup,
    acyclic_trivialFirstHomology, hw, PilotSierpinski.no_arc h hne, hf, hn⟩

/-- An open extension removes the cut point in all of the relevant bridge rows. -/
theorem open_witness (a b z p D w : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), (extension a b z p D true true w).Matches X := by
  obtain ⟨X, top, ha, hb, hz, hp, hd, -, -, -, hw, hsc, -, hf, x, -⟩ :=
    combine (a := a) (b := b) (z := z) (p := p) (D := D) (m := True)
      (s := True) (c := True) (F := True) (fun _ ↦ trivial) (fun _ ↦ trivial) (chooseWeight w)
  have := hf.mpr trivial
  have : ContractibleSpace (OpenExtension X) :=
    contractible_of_extremum OpenExtension.point (Or.inl OpenExtension.specializes_point)
  refine ⟨OpenExtension X, inferInstance, extension_matches (open_alpha.trans ha)
    (Iff.trans ⟨fun _ ↦ OpenExtension.isOpenEmbedding_some.baireSpace,
      fun _ ↦ openExtension_baire⟩ hb)
    ((dimension_iff OpenExtension.isEmbedding_some OpenExtension.range_some).trans hz)
    (open_pi.trans hp) (OpenExtension.dispersion_transfer.trans hd)
    (yes strong_of_paracompact)
    (yes open_subparacompact)
    (OpenExtension.weight_iff.trans hw)
    (OpenExtension.specializes_point (x : OpenExtension X)) (by simp)
    OpenExtension.fixed_of_fpp ?_⟩
  intro h
  obtain ⟨z, hn⟩ := h.exists_point
  apply hn
  cases z with
  | point =>
    rw [← OpenExtension.range_some]
    exact isPreconnected_range OpenExtension.continuous_some
  | coe x => exact OpenExtension.isPreconnected_of_point_mem (by simp)

private theorem closed_witness [T1Space X] [Nontrivial X] [PreconnectedSpace X]
    [SecondCountableTopology X] [EmbeddableInRealLine X] {s : Bool} (hs : CompactSpace X ↔ s) :
    (extension true true true true true s false true).Matches (ClosedExtension X) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have : ContractibleSpace (ClosedExtension X) := hyperconnected_isolated_contractible
  have hd : HasCountableDispersionSet (ClosedExtension X) :=
    (PointExtension.dispersion ClosedExtension.isEmbedding_some
      (by rw [ClosedExtension.range_some, compl_compl]; exact subsingleton_singleton)).mpr
        embeddableInRealLine_hasCountableDispersionSet
  refine extension_matches (yes (alphaOne_iff.mp alphaOne_of_firstCountable))
    (yes hyperconnected_isolated_baire)
    (yes ((dimension_iff ClosedExtension.isClosedEmbedding_some.isEmbedding
      ClosedExtension.range_some).mpr embeddableInRealLine_countableDimensional))
    (yes CountablePiWeight.of_second)
    (yes hd) (PilotClosed.stronglyParacompact_iff.trans hs)
    (no PilotClosed.not_subparacompact)
    (yes ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩)
    (ClosedExtension.point_specializes (x : ClosedExtension X)) (by simp)
    (ClosedExtension.fixed_of_fpp_or_t1 (Or.inr inferInstance)) ?_
  intro h
  obtain ⟨z, hn⟩ := h.exists_point
  apply hn
  cases z with
  | point =>
    rw [← ClosedExtension.range_some]
    exact isPreconnected_range ClosedExtension.continuous_some
  | coe x => exact ClosedExtension.isPreconnected_of_point_mem (by simp)

/-- The interval and line select the two strong paracompactness cases. -/
theorem closed_choice (s : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      (extension true true true true true s false true).Matches X := by
  cases s with
  | true =>
    have := unitInterval_embeddableInRealLine
    exact ⟨ClosedExtension unitInterval, inferInstance, closed_witness (yes inferInstance)⟩
  | false =>
    have := realLine_embeddableInRealLine
    exact ⟨ClosedExtension ℝ, inferInstance,
      closed_witness (no (not_compactSpace_iff.mpr inferInstance))⟩

end TopologyByExample.PilotPriorDirect
