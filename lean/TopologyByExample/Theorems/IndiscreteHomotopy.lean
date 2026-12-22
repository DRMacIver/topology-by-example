/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Theorems.ArtinianFiniteUnit
public import TopologyByExample.Theorems.ArtinianQuotient
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.CompactCircleCriteria
import TopologyByExample.Theorems.CurveHomologyTransfer

/-!
# Properties preserved under replacement by nonempty indiscrete fibres

If the Kolmogorov quotients of two spaces are homeomorphic, they have the
same open-set lattice and the same homotopy type. Pointed contractions and
homotopy units lift as well. We combine these facts to cover products with
an indiscrete factor and adjoining indistinguishable copies of one point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace (Opens)

namespace TopologyByExample.FibreInvariants

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every point admits a contraction fixing it. -/
abbrev Pointed (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, (ContinuousMap.id X).HomotopicRel (ContinuousMap.const X x) {x}

/-- Pointed contractions are invariant under homeomorphisms. -/
theorem Pointed.congr (e : X ≃ₜ Y) : Pointed X ↔ Pointed Y :=
  ⟨PointedContractions.all_of_retract ⟨e.symm, e.symm.continuous⟩ ⟨e, e.continuous⟩
      e.right_inv,
    PointedContractions.all_of_retract ⟨e, e.continuous⟩ ⟨e.symm, e.symm.continuous⟩
      e.left_inv⟩

/-- Include both directions of an equivalence in a conjunction of implications. -/
abbrev Both (p q : Prop) (rest : Prop) : Prop := (p → q) ∧ (q → p) ∧ rest

private theorem step {p q rest : Prop} (h : p ↔ q) (hr : rest) : Both p q rest :=
  ⟨h.mp, h.mpr, hr⟩

/-- Agreement on the homotopy, dimension and finiteness properties below. -/
abbrev Agree (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  Both (AbelianFundamentalGroupSpace X) (AbelianFundamentalGroupSpace Y) <|
  Both (AcyclicSpace X) (AcyclicSpace Y) <|
  Both (AsphericalSpace X) (AsphericalSpace Y) <|
  Both (ContractibleSpace X) (ContractibleSpace Y) <|
  Both (DimAtMostOneSpace X) (DimAtMostOneSpace Y) <|
  Both (EulerCharacteristicZeroSpace X) (EulerCharacteristicZeroSpace Y) <|
  Both (FiniteFundamentalGroupSpace X) (FiniteFundamentalGroupSpace Y) <|
  Both (Finite (Opens X)) (Finite (Opens Y)) <|
  Both (AdmitsHSpaceStructure X) (AdmitsHSpaceStructure Y) <|
  Both (Pointed X) (Pointed Y) <|
  Both (RationallyAcyclicSpace X) (RationallyAcyclicSpace Y) <|
  Both (SimplyConnectedSpace X) (SimplyConnectedSpace Y) <|
  Both (TorsionFreeFundamentalGroupSpace X) (TorsionFreeFundamentalGroupSpace Y) <|
  Both (TorsionFreeHomologySpace X) (TorsionFreeHomologySpace Y) <|
  Both (TrivialFirstHomologySpace X) (TrivialFirstHomologySpace Y) <|
  (LocalHomotopy.WeakContractible X → LocalHomotopy.WeakContractible Y) ∧
  (LocalHomotopy.WeakContractible Y → LocalHomotopy.WeakContractible X)

private theorem via {p q r s : Prop} (hx : r ↔ p) (e : r ↔ s) (hy : s ↔ q) : p ↔ q :=
  hx.symm.trans (e.trans hy)

open KolmogorovQuotient

/-- All these properties depend only on the Kolmogorov quotient up to homeomorphism. -/
theorem of_equiv (e : SeparationQuotient X ≃ₜ SeparationQuotient Y) : Agree X Y := by
  refine step (via abelianFundamentalGroupSpace_iff
    (Homeomorph.abelianFundamentalGroupSpace_iff e) abelianFundamentalGroupSpace_iff) ?_
  refine step (via acyclicSpace_iff
    (Homeomorph.acyclicSpace_iff e) acyclicSpace_iff) ?_
  refine step (via asphericalSpace_iff
    (Homeomorph.asphericalSpace_iff e) asphericalSpace_iff) ?_
  refine step (via contractible_iff
    (Homeomorph.contractibleSpace_iff e) contractible_iff) ?_
  refine step (via dimAtMostOneSpace_iff
    (Homeomorph.dimAtMostOneSpace_iff e) dimAtMostOneSpace_iff) ?_
  refine step (via eulerCharacteristicZeroSpace_iff
    (Homeomorph.eulerCharacteristicZeroSpace_iff e) eulerCharacteristicZeroSpace_iff) ?_
  refine step (via finiteFundamentalGroupSpace_iff
    (Homeomorph.finiteFundamentalGroupSpace_iff e) finiteFundamentalGroupSpace_iff) ?_
  refine step (via finiteOpens_iff
    (FiniteOpens.invariant e) finiteOpens_iff) ?_
  refine step (via admitsHSpace_iff
    (Homeomorph.admitsHSpaceStructure_iff e) admitsHSpace_iff) ?_
  refine step (via pointed_iff
    (Pointed.congr e) pointed_iff) ?_
  refine step (via rationallyAcyclicSpace_iff
    (Homeomorph.rationallyAcyclicSpace_iff e) rationallyAcyclicSpace_iff) ?_
  refine step (via simplyConnectedSpace_iff
    (Homeomorph.simplyConnectedSpace_iff e) simplyConnectedSpace_iff) ?_
  refine step (via torsionFreeFundamentalGroupSpace_iff
    (Homeomorph.torsionFreeFundamentalGroupSpace_iff e) torsionFreeFundamentalGroupSpace_iff) ?_
  refine step (via torsionFreeHomologySpace_iff
    (Homeomorph.torsionFreeHomologySpace_iff e) torsionFreeHomologySpace_iff) ?_
  refine step (via trivialFirstHomologySpace_iff
    (Homeomorph.trivialFirstHomologySpace_iff e) trivialFirstHomologySpace_iff) ?_
  have h := via weakContractible_iff (LocalHomotopy.WeakContractible.congr e) weakContractible_iff
  exact ⟨h.mp, h.mpr⟩

/-- A nonempty indiscrete factor has no effect on these properties. -/
theorem prod [IndiscreteTopology Y] [Nonempty Y] : Agree (X × Y) X :=
  of_equiv (separationQuotientProdIndiscreteEquiv X Y)

/-- Adding a single duplicate preserves all these properties. -/
theorem duplicate : Agree (SinglePointBlowUp X) X :=
  of_equiv (SinglePointBlowUp.separationQuotientEquiv X)

/-- Adding an arbitrary set of duplicates preserves all these properties. -/
theorem blowUp {X I : Type u} [TopologicalSpace X] : Agree (SinglePointBlowUpBy X I) X :=
  of_equiv (SinglePointBlowUpBy.separationQuotientEquiv X I)

end TopologyByExample.FibreInvariants
