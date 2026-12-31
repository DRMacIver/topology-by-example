/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionFanImage
public import TopologyByExample.Theorems.LocalLoopsDimension
import TopologyByExample.Operators.QuotientTests
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.DispersionLightDimension
import all TopologyByExample.Theorems.LocalSimpleNonNormal
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Paths and squares in coherent spaces with countable dispersion

Countable fan tightness forces the images of intervals and squares to be
Hausdorff under either compact generation or pseudoradiality. Loop erasure
then produces embedded arcs, and semilocal simple connectivity gives a basis
of simply connected Hausdorff neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DispersionFan

universe u

variable {X : Type u} [TopologicalSpace X]

open scoped unitInterval

variable [HasCountableDispersionSet X] [h : FanTightness .fin X] [hk : CoherentSpace X]

omit [HasCountableDispersionSet X] h in
private theorem closed [T1Space X] (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X) :
    ClosedOff X := by
  rcases hp with hp | hp
  · exact closedOff_of_pseudoradial
  exact closedOff_of_compactlyGenerated

/-- Compact Hausdorff locally path connected images are Hausdorff
when the source is first countable. -/
theorem hausdorff_image [T1Space X]
    (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X)
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [T2Space A]
    [FirstCountableTopology A] [LocallyPathConnectedSpace A]
    {f : A → X} (hf : Continuous f) : T2Space (range f) :=
  t2_range (closed hp) hf

private theorem arcs_of_injective [T1Space X]
    (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X)
    {Y : Type*} [TopologicalSpace Y] [PathPreconnectedSpace Y] {i : Y → X}
    (hi : Continuous i) (hi' : Injective i) : ArcConnectedSpace Y := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  refine ⟨fun x y hne ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  have := hausdorff_image hp (hi.comp p.continuous)
  let j : range p → range (i ∘ p) := fun t ↦ ⟨i t.val, by
    obtain ⟨u, hu⟩ := t.property
    exact ⟨u, congrArg i hu⟩⟩
  have : T2Space (range p) := T2Space.of_injective_continuous (f := j)
    (fun _ _ e ↦ Subtype.ext (hi' (congrArg Subtype.val e)))
    ((hi.comp continuous_subtypeVal).subtype_mk _)
  let a : range p := ⟨x, 0, p.source⟩
  let b : range p := ⟨y, 1, p.target⟩
  let r : Path a b :=
    ⟨⟨_, p.continuous.rangeFactorization⟩, Subtype.ext p.source, Subtype.ext p.target⟩
  obtain ⟨q, hq, -⟩ := PathLoopErasure.path_contains_injective r
    (fun e ↦ hne (congrArg Subtype.val e))
  exact ⟨q.map continuous_subtypeVal,
    IsEmbedding.subtypeVal.comp (q.continuous.isClosedEmbedding hq).isEmbedding⟩

/-- Path connected spaces in this class are arc connected. -/
theorem arcs [T1Space X] (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X)
    [PathPreconnectedSpace X] : ArcConnectedSpace X :=
  arcs_of_injective hp continuous_id injective_id

/-- Apply loop erasure inside open path components. -/
theorem local_arcs [T1Space X] (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X)
    [LocallyPathConnectedSpace X] : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, ⟨hvo, hvx, hvp⟩, hs⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp
    (hu.mem_nhds hx)
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hvp
  exact ⟨V, hvo, hvx, hs, arcs_of_injective hp continuous_subtypeVal Subtype.val_injective⟩

open MonotoneLight

/-- Factoring through the Hausdorff image reduces the square test to the
one-dimensional Hausdorff case. -/
theorem square [T1Space X] (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X) :
    SquareTest X := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  intro f
  have := hausdorff_image hp f.continuous
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range f.continuous)
  let i := ContinuousMap.subtypeVal (range f)
  have : DimAtMostOneSpace (range f) := dimension i
    (fun x _ hs _ _ hy _ hz ↦ Subtype.ext
      ((show i _ = x from hs hy).trans (show i _ = x from hs hz).symm))
  have : WeakHausdorffSpace (range f) :=
    ⟨fun _ _ _ _ _ hg ↦ (isCompact_range hg).isClosed⟩
  let p : C(I × I, range f) := ⟨_, f.continuous.rangeFactorization⟩
  obtain ⟨Y, t, h₂, hn, g, q, hl, he⟩ := SquareTest.of_curve CurveRank.of_weak p
  refine ⟨Y, t, h₂, hn, g, i.comp q, ?_, congrArg i.comp he⟩
  intro x S hS hconn a ha b hb
  have hsub : S ⊆ q ⁻¹' {q a} := fun z hz ↦ Subtype.ext
    ((show i (q z) = x from hS hz).trans (show i (q a) = x from hS ha).symm)
  exact hl _ S hsub hconn ha hb

/-- Local arc connectivity and the square test give Hausdorff neighbourhoods. -/
theorem locallyHausdorff [T1Space X] (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X)
    [LocallyPathConnectedSpace X] (hs : LocalHomotopy.SemiSimple X) :
    LocallyHausdorffSpace X := by
  have := local_arcs hp
  exact (square hp).locallyHausdorff hs

/-- The square test in the Kolmogorov quotient gives local simple connectivity. -/
theorem localSimple [hr : R0Space X] (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X)
    [LocallyPathConnectedSpace X] (hs : LocalHomotopy.SemiSimple X) :
    LocalHomotopy.LocalSimple X := by
  have := SeparationQuotient.t1Space_iff.mpr hr
  have := KolmogorovQuotient.coherentSpace_iff.mpr hk
  have := KolmogorovQuotient.hasCountableDispersionSet_of (X := X)
  have := FanTightness.of_isEmbedding KolmogorovQuotient.isEmbedding_mkSection h
  have := LocalSimpleNonNormal.locallyPathConnected_quotient (X := X)
  have ht := square (hp.imp QuotientTests.pseudo_separation.mpr
    QuotientTests.generated_separation.mpr)
  exact LocalSimpleNonNormal.localSimple_of_quotient
    (ht.localSimple (LocalSimpleNonNormal.semiSimple_quotient hs))

end TopologyByExample.DispersionFan
