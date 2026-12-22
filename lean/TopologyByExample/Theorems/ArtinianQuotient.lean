/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.LeafBundle025
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.VectorQuotient

/-!
# Passing to the Kolmogorov quotient

Use the homotopy equivalence with the quotient to compare homotopy and
homology properties. A cut point lies alone in its fibre and is therefore
still a cut point after taking the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set SeparationQuotient
open TopologicalSpace (Opens)

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Weak contractibility is invariant under homotopy equivalence. -/
theorem LocalHomotopy.WeakContractible.of_equiv (e : ContinuousMap.HomotopyEquiv X Y)
    (h : LocalHomotopy.WeakContractible Y) : LocalHomotopy.WeakContractible X := by
  refine ⟨h.1.map e.invFun, fun n p ↦ ?_⟩
  obtain ⟨x, hx⟩ := (h.2 n (e.toFun.comp p)).comp_right e.invFun
  exact ⟨x, (e.left_inv.symm.comp (.refl p)).trans hx⟩

/-- Homotopy equivalences preserve finite generation of all fundamental groups. -/
theorem FinitelyGeneratedFundamentalGroupSpace.of_equiv (e : ContinuousMap.HomotopyEquiv X Y)
    (h : FinitelyGeneratedFundamentalGroupSpace Y) : FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := h.out (e x)
  let f := (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x).symm
  exact Group.fg_of_surjective (f := f.toMonoidHom) f.surjective

namespace KolmogorovQuotient

/-- The Kolmogorov quotient preserves and reflects simple connectivity. -/
theorem simplyConnectedSpace_iff : SimplyConnectedSpace (SeparationQuotient X) ↔
    SimplyConnectedSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact e.simplyConnectedSpace_iff.symm

/-- This also holds with the convention admitting the empty space. -/
theorem uniquePathClass_iff :
    (IsEmpty (SeparationQuotient X) ∨ SimplyConnectedSpace (SeparationQuotient X)) ↔
      IsEmpty X ∨ SimplyConnectedSpace X :=
  or_congr isEmpty_iff simplyConnectedSpace_iff

/-- The Kolmogorov quotient preserves and reflects weak contractibility. -/
theorem weakContractible_iff : LocalHomotopy.WeakContractible (SeparationQuotient X) ↔
    LocalHomotopy.WeakContractible X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact ⟨LocalHomotopy.WeakContractible.of_equiv e,
    LocalHomotopy.WeakContractible.of_equiv e.symm⟩

/-- The Kolmogorov quotient preserves and reflects commutativity of all fundamental groups. -/
theorem abelianFundamentalGroupSpace_iff :
    AbelianFundamentalGroupSpace (SeparationQuotient X) ↔ AbelianFundamentalGroupSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).symm

/-- The Kolmogorov quotient preserves and reflects finite generation of fundamental groups. -/
theorem finitelyGeneratedFundamentalGroupSpace_iff :
    FinitelyGeneratedFundamentalGroupSpace (SeparationQuotient X) ↔
      FinitelyGeneratedFundamentalGroupSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact ⟨FinitelyGeneratedFundamentalGroupSpace.of_equiv e,
    FinitelyGeneratedFundamentalGroupSpace.of_equiv e.symm⟩

/-- The Kolmogorov quotient preserves and reflects integral acyclicity. -/
theorem acyclicSpace_iff : AcyclicSpace (SeparationQuotient X) ↔ AcyclicSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.acyclicSpace_iff_of_homotopyEquiv e).symm

/-- The Kolmogorov quotient preserves and reflects rational acyclicity. -/
theorem rationallyAcyclicSpace_iff :
    RationallyAcyclicSpace (SeparationQuotient X) ↔ RationallyAcyclicSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e).symm

/-- The Kolmogorov quotient preserves and reflects finite generation of total homology. -/
theorem finitelyGeneratedHomologySpace_iff :
    FinitelyGeneratedHomologySpace (SeparationQuotient X) ↔ FinitelyGeneratedHomologySpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).symm

/-- The Kolmogorov quotient preserves and reflects vanishing Euler characteristic. -/
theorem eulerCharacteristicZeroSpace_iff :
    EulerCharacteristicZeroSpace (SeparationQuotient X) ↔ EulerCharacteristicZeroSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).symm

/-- The Kolmogorov quotient preserves and reflects dimension at most one. -/
theorem dimAtMostOneSpace_iff : DimAtMostOneSpace (SeparationQuotient X) ↔ DimAtMostOneSpace X :=
  ⟨fun h ↦ ⟨coveringDimLe_iff.mp h.out⟩, fun h ↦ ⟨coveringDimLe_iff.mpr h.out⟩⟩

/-- Finiteness of the topology is independent of the sizes of the fibres. -/
theorem finiteOpens_iff : Finite (Opens (SeparationQuotient X)) ↔ Finite (Opens X) := by
  let f (s : Opens (SeparationQuotient X)) : Opens X := ⟨_, s.isOpen.preimage continuous_mk⟩
  constructor
  · intro h
    apply Finite.of_surjective f
    intro s
    exact ⟨⟨mk '' s, isOpenMap_mk _ s.isOpen⟩,
      SetLike.coe_injective (preimage_image_mk_open s.isOpen)⟩
  intro h
  exact Finite.of_injective f fun _ _ he ↦ SetLike.coe_injective
    (preimage_injective.mpr surjective_mk (congrArg SetLike.coe he))

/-- Every cut point maps to a cut point of the quotient. -/
theorem cut_of_cut [PreconnectedSpace X] {p : X} (hp : ¬IsPreconnected ({p}ᶜ : Set X)) :
    ¬IsPreconnected ({mk p}ᶜ : Set (SeparationQuotient X)) := by
  have hf : mk ⁻¹' ({mk p} : Set (SeparationQuotient X)) = {p} := by
    rw [← image_singleton]
    exact (isClosed_or_isOpen_of_cut hp).elim preimage_image_mk_closed preimage_image_mk_open
  intro hc
  apply hp
  simpa only [preimage_compl, hf] using isPreconnected_preimage_mk hc

/-- Having a cut point descends to the Kolmogorov quotient. -/
theorem hasCutPoint_of [h : HasCutPoint X] : HasCutPoint (SeparationQuotient X) := by
  obtain ⟨p, hp⟩ := h.exists_point
  have := preconnectedSpace_iff.mpr (inferInstance : PreconnectedSpace X)
  exact ⟨mk p, cut_of_cut hp⟩

end KolmogorovQuotient

end TopologyByExample
