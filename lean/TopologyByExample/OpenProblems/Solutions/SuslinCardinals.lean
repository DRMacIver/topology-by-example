/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import Mathlib.Order.CompleteLatticeIntervals
import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.Sapirovskii.PiCharacterTightness
import TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv7
import all TopologyByExample.OpenProblems.Solutions.DiamondObstructions

/-!
# Cardinal invariants of a compact Suslin interval

The project's compact Suslin interval is first countable, perfectly normal and nonseparable.
We compute bounds on its cardinal invariants and rule out a σ-linked base. In a complete
linear order, for each linked family take the supremum of the infima of its members.
Every closed interval containing a member of the family contains this point, so countably
many such families cannot form a basis on a nonseparable space.

The final bound on the size of completely normal spaces uses Fedorchuk's compactum instead.
This file was written by Codex (OpenAI GPT-6) under Evgenii Pavlov's direction.
-/

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SuslinCardinals

open SuslinProductCone SuslinLine

private theorem cellularity_le (X : Type) [TopologicalSpace X] [CountableSpread X] :
    topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro _ ⟨U, ho, hd, rfl⟩
  exact le_aleph0_iff_set_countable.mpr (ccc_of_countableSpread U ho hd)

private theorem spread (h : ExistsBinarySouslinTree) : CountableSpread (Interval h) := by
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact countableSpread_of_hereditarilyLindelof

private theorem cell (h : ExistsBinarySouslinTree) : topCellularity (Interval h) ≤ ℵ₀ := by
  have := spread h
  exact cellularity_le _

private theorem density (h : ExistsBinarySouslinTree) : ℵ₀ < topDensity (Interval h) := by
  by_contra! hle
  obtain ⟨D, hd, he⟩ : ∃ D : Set (Interval h), Dense D ∧ #D = topDensity (Interval h) :=
    csInf_mem (s := {κ : Cardinal.{0} | ∃ D : Set (Interval h), Dense D ∧ #D = κ})
      ⟨_, univ, dense_univ, rfl⟩
  exact interval_not_separable h
    ⟨⟨D, le_aleph0_iff_set_countable.mp (he.le.trans hle), hd⟩⟩

private theorem tight (h : ExistsBinarySouslinTree) : CountablyTightSpace (Interval h) :=
  CompactHausdorff.sequential_countablyTight

private theorem tight_le (h : ExistsBinarySouslinTree) : topTightness (Interval h) ≤ ℵ₀ := by
  refine csInf_le' ?_
  intro A x hx
  obtain ⟨B, hs, hc, hb⟩ := (tight h).out A x hx
  exact ⟨B, hs, le_aleph0_iff_set_countable.mpr hc, hb⟩

private theorem separable_of_linked_basis {X : Type} [CompleteLinearOrder X]
    [TopologicalSpace X] [OrderTopology X] (B : ℕ → Set (Set X))
    (hB : ∀ n, ∀ U ∈ B n, ∀ V ∈ B n, (U ∩ V).Nonempty)
    (hb : IsTopologicalBasis (⋃ n, B n)) : SeparableSpace X := by
  let f : ℕ → X := fun n ↦ sSup (sInf '' B n)
  refine ⟨⟨range f, countable_range _, fun x ↦ mem_closure_iff.mpr ?_⟩⟩
  intro W ho hx
  obtain ⟨a, b, _, hmem, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds (ho.mem_nhds hx)
  obtain ⟨U, hu, hxu, hu'⟩ := hb.mem_nhds_iff.mp hmem
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  refine ⟨f n, hsub ⟨?_, ?_⟩, mem_range_self n⟩
  · exact (le_sInf fun y hy ↦ (hu' hy).1).trans (le_sSup (mem_image_of_mem sInf hn))
  · apply sSup_le
    rintro _ ⟨V, hv, rfl⟩
    obtain ⟨y, hy, hy'⟩ := hB n U hn V hv
    exact (sInf_le hy').trans (hu' hy).2

/-- TBE-OP-0600. Such a basis would make the interval separable. -/
public theorem op0600 (h : ExistsBinarySouslinTree) :
    ¬ PearlTopologyProceedings1.PearlS25CompactCccNoSigmaLinkedBaseMapsCubeW1 := by
  intro H
  have hn : ¬ ∃ B : ℕ → Set (Set (Interval h)),
      (∀ n, ∀ U ∈ B n, ∀ V ∈ B n, (U ∩ V).Nonempty) ∧ IsTopologicalBasis (⋃ n, B n) := by
    rintro ⟨B, hB, hb⟩
    exact interval_not_separable h (separable_of_linked_basis B hB hb)
  obtain ⟨f, hf, hs⟩ := H (Interval h) inferInstance inferInstance (cell h) hn
  have := tight h
  exact DiamondObstructions.not_tight_cube
    (CompactHausdorff.countablyTightSpace_of_continuous_surjective_compact_t2 hf hs)

/-- TBE-OP-0212. Apply the established equivalence with TBE-OP-1680. -/
public theorem op0212 (h : ExistsBinarySouslinTree) :
    PearlTopologyProceedings1.PearlA06CompactCellularityTightnessLtDensityZfc := by
  apply AgyProfilesEquiv7.op1680_iff_op0212.mp
  refine ⟨Interval h, inferInstance, inferInstance, inferInstance, ?_⟩
  exact lt_of_le_of_lt ((mul_le_mul' (cell h) (tight_le h)).trans
    (mul_eq_self (le_refl ℵ₀)).le) (density h)

/-- TBE-OP-1019. A first countable compact witness. -/
public theorem op1019 (h : ExistsBinarySouslinTree) :
    PearlTopologyProceedings2.ArhangelskiiP19FirstCountableCompactDensityNeqCellularityZfc :=
  ⟨Interval h, inferInstance, inferInstance, inferInstance, inferInstance,
    (lt_of_le_of_lt (cell h) (density h)).ne'⟩

/-- TBE-OP-1354. First countability gives radiality. -/
public theorem op1354 (h : ExistsBinarySouslinTree) :
    PearlTopologyProceedings2.ArhangelskiiS13P1CompactRadialCellularityLtDensityZfc :=
  ⟨Interval h, inferInstance, inferInstance, inferInstance, CompactHausdorff.frechetUrysohn_radial,
    lt_of_le_of_lt (cell h) (density h)⟩

/-- TBE-OP-1788. Apply Šapirovskiĭ's countable local π-character estimate. -/
public theorem op1788 (h : ExistsBinarySouslinTree) :
    PearlTopologyProceedings2.RudinB4CompactCccCountablePiCharNonseparable := by
  have := tight h
  refine ⟨Interval h, inferInstance, inferInstance, inferInstance, cell h, ?_,
    interval_not_separable h⟩
  exact ciSup_le' fun x ↦ Sapirovskii.topPiCharacterAt_le_aleph0_of_countablyTightSpace x

/-- TBE-OP-2949. Nonseparability already rules out hereditary separability. -/
public theorem op2949 (h : ExistsBinarySouslinTree) :
    CardinalInvariantsAndPartitions.TallFirstCountableT5CccNotHereditarilySeparableZfc :=
  ⟨Interval h, inferInstance, inferInstance, inferInstance, inferInstance, cell h,
    fun _ ↦ interval_not_separable h CompactHausdorff.hereditarilySeparable_separable⟩

/-- TBE-OP-2553. Diamond gives both the Suslin interval and CH. -/
public theorem op2553 (d : OrdinalCombinatorics.Diamond) :
    Opit1SetTheoretic.DowCompactCccWeightContinuumDensityContinuum := by
  let h := SetTheory.existsBinarySouslinTree_of_diamond d
  have hch := SetTheory.ch_of_diamond d
  have := spread h
  have := tight h
  obtain ⟨B, hb, hB⟩ :=
    (CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum
      (X := Interval h) ccc_of_countableSpread).out
  refine ⟨Interval h, inferInstance, inferInstance, inferInstance, cell h, le_antisymm ?_ ?_, ?_⟩
  · exact le_trans (csInf_le' ⟨B, hb, rfl⟩) hB
  · rw [hch, aleph_one_le_iff]
    by_contra! hw
    obtain ⟨C, hc, he⟩ : ∃ C : Set (Set (Interval h)),
        IsTopologicalBasis C ∧ #C = topWeight (Interval h) :=
      csInf_mem (s := {κ : Cardinal.{0} | ∃ C : Set (Set (Interval h)),
        IsTopologicalBasis C ∧ #C = κ}) ⟨_, _, isTopologicalBasis_opens, rfl⟩
    have := hc.secondCountableTopology (le_aleph0_iff_set_countable.mp (he.le.trans hw))
    exact interval_not_separable h inferInstance
  · rw [hch, lt_aleph_one_iff]
    exact (density h).not_ge

/-- TBE-OP-1681. Countable spread gives the cellularity bound for Fedorchuk's space. -/
public theorem op1681 (h : OrdinalCombinatorics.Diamond) :
    ¬ PearlTopologyProceedings2.RudinA8HereditarilyNormalCccCountablyTightCardLeC := by
  intro H
  have : CountableSpread (Fedorchuk.Space h) := countableSpread_of_hereditarilySeparable
  exact Fedorchuk.not_cardinalityAtMostContinuum
    (H (Fedorchuk.Space h) inferInstance inferInstance (cellularity_le _)
      (Fedorchuk.countablyTightSpace h))

end TopologyByExample.OpenProblems.Solutions.SuslinCardinals
