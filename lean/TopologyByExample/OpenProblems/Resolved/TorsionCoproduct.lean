/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart03
import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart08
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.LeafBundle015
import TopologyByExample.Theorems.TinyBundle021

/-!
# Two torsion profiles from invariant summands

Use the nonabelian witness of 6194 as a fixed left summand. Its connectedness
and the abelian action on the right prevent mixing. The left summand admits
a fixed-point-free homeomorphism, so the right summand controls the fixed-point
property of the sum. It also prevents the sum from having a countable dense set.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.TorsionCoproduct

open TopologicalSpace HomeoGroups HomeomorphismProfiles Solutions

private theorem assemble (Y : Type) [TopologicalSpace Y] [T2Space Y]
    [AbelianHomeomorphismGroup Y] [TorsionHomeomorphismGroup Y] [CompactOpenHomeoGroup Y]
    [FinitelyManyOrbitsSpace Y] [OpenOrbitsSpace Y] [CountableDenseHomogeneousSpace Y]
    (hY : ¬MetrizableSpace Y) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), T1Space Z ∧ T2Space Z ∧ ¬CompactSpace Z ∧
      ¬MetrizableSpace Z ∧ ¬CountableHomeomorphismGroup Z ∧ ¬AbelianHomeomorphismGroup Z ∧
      TorsionHomeomorphismGroup Z ∧ CompactOpenHomeoGroup Z ∧ ¬HomogeneousSpace Z ∧
      FinitelyManyOrbitsSpace Z ∧ OpenOrbitsSpace Z ∧
      (HomeomorphismFixedPointProperty Z ↔ HomeomorphismFixedPointProperty Y) ∧
      ¬StronglyLocallyHomogeneousSpace Z ∧ CountableDenseHomogeneousSpace Z := by
  obtain ⟨X, t, hu, hnc, ht, hnm, hcnt, hna, htor, hcog, -⟩ :=
    AgyHomeo2VanMillProd.tbe_op_6194
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hnc inferInstance
  have : Nonempty Y := not_isEmpty_iff.mp fun _ ↦ hY inferInstance
  have hnd : ¬DiscreteTopology X := fun _ ↦ hnm inferInstance
  have : PreconnectedSpace X := by
    by_contra hn
    exact hnd (uniquelyHomogeneous_disconnected_discrete hn)
  have : HomogeneousSpace X := uniquelyHomogeneous_homogeneous
  have : FinitelyManyOrbitsSpace X := homogeneous_finitelyManyOrbits
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  have inv := sum_preserves_inl_of_nonabelian_abelian (Y := Y) hna
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance,
    fun h ↦ hnc (compactSpace_sum_iff.mp h).1, fun h ↦ hnm (metrizableSpace_sum_iff.mp h).1,
    fun _ ↦ hcnt (sum_countableHomeo_reflects (Y := Y)).1,
    fun _ ↦ hna (sum_abelian_reflects (Y := Y)).1,
    sum_torsion_of_inv inv, sum_compactOpenHomeoGroup_of_inv inv,
    sum_not_homogeneous_of_inv inv, sum_finitelyManyOrbits, sum_openOrbits,
    ⟨?_, fun _ ↦ sum_hfpp_of_right_of_inv inv⟩, ?_, ?_⟩
  · intro hf
    by_contra hn
    apply sum_not_hfpp_of_both _ hn hf
    intro _
    have : Subsingleton X := uniquelyHomogeneous_hfpp_subsingleton
    exact hnc inferInstance
  · intro h
    have := (sum_slh_iff.mp h).1
    exact hnd slh_uniquelyHomogeneous_t0_discrete
  · refine ⟨fun D _ hc hd _ _ ↦ False.elim ?_⟩
    have hs : SeparableSpace (X ⊕ Y) := ⟨⟨D, hc, hd⟩⟩
    have := (separableSpace_sum_iff.mp hs).2
    have : DiscreteTopology Y := separable_t1_cdh_torsion_discrete
    exact hY inferInstance

/-- TBE-OP-6610. Both summands admit fixed-point-free homeomorphisms. -/
public theorem op6610 : HomeomorphismProfile00001100001100101100000 := by
  obtain ⟨Y, t, hu, hnc, ht, hnm, -, ha, htor, -, hcog, hcdh⟩ :=
    AgyHomeoUncountableCog.op6234
  have : HomogeneousSpace Y := uniquelyHomogeneous_homogeneous
  have : FinitelyManyOrbitsSpace Y := homogeneous_finitelyManyOrbits
  have : OpenOrbitsSpace Y := homogeneous_openOrbits
  obtain ⟨Z, tZ, h₁, h₂, hc, hm, hn, hb, hr, hg, hh, hfin, ho, hf, hs, hd⟩ := assemble Y hnm
  refine ⟨Z, tZ, h₁, h₂, hc, hm, hn, hb, hr, hg, hh, hfin, ho, ?_, hs, hd⟩
  intro h
  have := hf.mp h
  have : Subsingleton Y := uniquelyHomogeneous_hfpp_subsingleton
  exact hnc inferInstance

/-- TBE-OP-6618. Every homeomorphism fixes a point in the right summand. -/
public theorem op6618 : HomeomorphismProfile00001100001110101100000 := by
  obtain ⟨Y, t, _, ht, -, hnm, -, ha, htor, hcog, -, hfo, hoo, hy, -, hcdh⟩ :=
    AgyHomeoUncountableCog.op6650
  obtain ⟨Z, tZ, h₁, h₂, hc, hm, hn, hb, hr, hg, hh, hfin, ho, hf, hs, hd⟩ := assemble Y hnm
  exact ⟨Z, tZ, h₁, h₂, hc, hm, hn, hb, hr, hg, hh, hfin, ho, hf.mpr hy, hs, hd⟩

end TopologyByExample.OpenProblems.Resolved.TorsionCoproduct
