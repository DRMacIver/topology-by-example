/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.CurveRankCyclic
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CompactCircleCriteria
import all TopologyByExample.Theorems.QuotientDimensionOne
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.HomologyPairs

/-!
# Consequences of the classification by circles

The homological and group-theoretic consequences also apply to preregular
spaces through the homotopy equivalence with the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CurveRank

universe u

variable {X : Type u} [TopologicalSpace X]


open CWComplexes

private structure Criteria (X : Type u) [TopologicalSpace X] : Prop where
  abelian : PathPreconnectedSpace X → EulerCharacteristicZeroSpace X →
    AbelianFundamentalGroupSpace X
  euler : PathPreconnectedSpace X → AbelianFundamentalGroupSpace X →
    ¬FiniteFundamentalGroupSpace X → EulerCharacteristicZeroSpace X
  fg : AbelianFundamentalGroupSpace X → FinitelyGeneratedFundamentalGroupSpace X
  homology : PathPreconnectedSpace X → FinitelyGeneratedFundamentalGroupSpace X →
    FinitelyGeneratedHomologySpace X

private theorem criteria (ht : Test X) : Criteria X where
  abelian _ _ := abelian_of_euler ht
  euler _ _ := euler_of_abelian ht
  fg _ := fg_of_abelian ht
  homology _ _ := fg_homology ht

private theorem fg_of_equiv {Y : Type*} [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (h : FinitelyGeneratedFundamentalGroupSpace Y) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := h.out (e x)
  let i := (homotopyEquivFundamentalGroupMulEquiv e x).symm
  exact Group.fg_of_surjective (f := i.toMonoidHom) i.surjective

private theorem from_quotient (ht : Test (SeparationQuotient X)) : Criteria X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have h := criteria ht
  have hp := (KolmogorovQuotient.pathPreconnectedSpace_iff (X := X)).mpr
  have ha := abelianFundamentalGroupSpace_iff_of_homotopyEquiv e
  have he := eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e
  exact {
    abelian := fun p z ↦ ha.mpr (h.abelian (hp p) (he.mp z))
    euler := fun p a n ↦ he.mpr (h.euler (hp p) (ha.mp a)
      (mt KolmogorovQuotient.finiteFundamentalGroupSpace_iff.mp n))
    fg := fun a ↦ fg_of_equiv e (h.fg (ha.mp a))
    homology := fun p f ↦ (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      (h.homology (hp p) (fg_of_equiv e.symm f)) }

private theorem r1Criteria [R1Space X] [DimAtMostOneSpace X] : Criteria X := by
  have := KolmogorovQuotient.quotient_weak (X := X)
  have := KolmogorovQuotient.quotient_dim (X := X)
  exact from_quotient of_weak

private theorem r1DispersionCriteria [R1Space X] [HasCountableDispersionSet X] :
    Criteria X := by
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) :=
    ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩
  have := KolmogorovQuotient.hasCountableDispersionSet_of (X := X)
  exact from_quotient of_dispersion

section Weak

variable [WeakHausdorffSpace X] [DimAtMostOneSpace X]

/-- In the path connected weak Hausdorff case, Euler characteristic zero
implies abelian fundamental group. -/
theorem weak_abelian_of_euler [PathPreconnectedSpace X] [EulerCharacteristicZeroSpace X] :
    AbelianFundamentalGroupSpace X :=
  abelian_of_euler of_weak

/-- In the path connected weak Hausdorff case, an infinite abelian fundamental
group implies Euler characteristic zero. -/
theorem weak_euler_of_abelian [PathPreconnectedSpace X] [AbelianFundamentalGroupSpace X]
    (hn : ¬FiniteFundamentalGroupSpace X) : EulerCharacteristicZeroSpace X :=
  euler_of_abelian of_weak hn

/-- Abelian fundamental groups are finitely generated in the weak Hausdorff case. -/
theorem weak_fg_of_abelian [AbelianFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace X :=
  fg_of_abelian of_weak

/-- In the path connected weak Hausdorff case, finite generation of the
fundamental group implies finite generation of homology. -/
theorem weak_fg_homology [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedHomologySpace X :=
  fg_homology of_weak

end Weak

section Dispersion

variable [UniqueSequentialLimitsSpace X] [HasCountableDispersionSet X]

/-- Under countable dispersion and unique limits of sequences, vanishing Euler
characteristic gives abelian fundamental groups in the path connected case. -/
theorem dispersion_abelian_of_euler [PathPreconnectedSpace X] [EulerCharacteristicZeroSpace X] :
    AbelianFundamentalGroupSpace X :=
  abelian_of_euler of_dispersion

/-- For path connected spaces with countable dispersion and unique sequential
limits, an infinite abelian fundamental group forces Euler characteristic zero. -/
theorem dispersion_euler_of_abelian [PathPreconnectedSpace X] [AbelianFundamentalGroupSpace X]
    (hn : ¬FiniteFundamentalGroupSpace X) : EulerCharacteristicZeroSpace X :=
  euler_of_abelian of_dispersion hn

/-- Under countable dispersion and unique limits of sequences, abelian
fundamental groups are finitely generated. -/
theorem dispersion_fg_of_abelian [AbelianFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace X :=
  fg_of_abelian of_dispersion

/-- Under countable dispersion and unique limits of sequences, finite
generation passes to homology in the path connected case. -/
theorem dispersion_fg_homology [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : FinitelyGeneratedHomologySpace X :=
  fg_homology of_dispersion

end Dispersion

section Preregular

variable [R1Space X] [DimAtMostOneSpace X]

/-- Vanishing Euler characteristic forces commutativity of the fundamental group
for path connected preregular spaces of dimension at most one. -/
theorem r1_abelian_of_euler [PathPreconnectedSpace X] [EulerCharacteristicZeroSpace X] :
    AbelianFundamentalGroupSpace X :=
  r1Criteria.abelian inferInstance inferInstance

/-- An infinite abelian fundamental group forces Euler characteristic zero for
path connected preregular spaces of dimension at most one. -/
theorem r1_euler_of_abelian [PathPreconnectedSpace X] [AbelianFundamentalGroupSpace X]
    (hn : ¬FiniteFundamentalGroupSpace X) : EulerCharacteristicZeroSpace X :=
  r1Criteria.euler inferInstance inferInstance hn

/-- Abelian fundamental groups of preregular spaces of dimension at most one
are finitely generated. -/
theorem r1_fg_of_abelian [AbelianFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace X :=
  r1Criteria.fg inferInstance

/-- In the path connected preregular case of dimension at most one, finite
generation of the fundamental group gives finite generation of homology. -/
theorem r1_fg_homology [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedHomologySpace X :=
  r1Criteria.homology inferInstance inferInstance

end Preregular

section PreregularDispersion

variable [R1Space X] [HasCountableDispersionSet X]

/-- With preregularity and countable dispersion, Euler characteristic zero gives
an abelian fundamental group in the path connected case. -/
theorem r1_dispersion_abelian_of_euler [PathPreconnectedSpace X]
    [EulerCharacteristicZeroSpace X] : AbelianFundamentalGroupSpace X :=
  r1DispersionCriteria.abelian inferInstance inferInstance

/-- With preregularity and countable dispersion, an infinite abelian fundamental
group gives Euler characteristic zero in the path connected case. -/
theorem r1_dispersion_euler_of_abelian [PathPreconnectedSpace X]
    [AbelianFundamentalGroupSpace X] (hn : ¬FiniteFundamentalGroupSpace X) :
    EulerCharacteristicZeroSpace X :=
  r1DispersionCriteria.euler inferInstance inferInstance hn

/-- Abelian fundamental groups of preregular spaces with countable dispersion
are finitely generated. -/
theorem r1_dispersion_fg_of_abelian [AbelianFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace X :=
  r1DispersionCriteria.fg inferInstance

/-- For path connected preregular spaces with countable dispersion, finite
generation passes to homology. -/
theorem r1_dispersion_fg_homology [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : FinitelyGeneratedHomologySpace X :=
  r1DispersionCriteria.homology inferInstance inferInstance

end PreregularDispersion

end TopologyByExample.CurveRank
