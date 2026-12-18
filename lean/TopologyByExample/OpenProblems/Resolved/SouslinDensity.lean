/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.SuslinLine
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Order.Separable

/-!
# Souslin lines and dense unions of discrete sets

The classical Souslin-line examples for Maurice's problem and its variants
use two properties of a single line. Hereditary Lindelöfness makes all discrete
subspaces countable. Nonseparability precludes any countable dense union of
such subspaces. The countable chain condition also makes every disjoint family
of nonempty open sets a countable union of singleton families.

For the local-density variant we use diamond to get both a Souslin line and
the continuum hypothesis. All results give just one direction of consistency.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SouslinDensity

open SuslinLine

private theorem hl (h : ExistsBinarySouslinTree) : HereditarilyLindelofSpace (Space h) :=
  hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

private theorem no_dense (h : ExistsBinarySouslinTree)
    (D : ℕ → Set (Space h)) (hd : ∀ n, IsDiscrete (D n)) : ¬ Dense (⋃ n, D n) := by
  have := hl h
  have hc (n : ℕ) : (D n).Countable :=
    (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete (hd n)
  exact fun he ↦ not_separableSpace h ⟨_, countable_iUnion hc, he⟩

private theorem no_closed_dense (h : ExistsBinarySouslinTree) :
    ¬ GeneralAndOrdered.HasSigmaClosedDiscreteDense (Space h) := by
  rintro ⟨D, hd, he⟩
  exact no_dense h D (fun n ↦ (hd n).2) he

private theorem go (h : ExistsBinarySouslinTree) : IsGOSpace (Space h) :=
  ⟨inferInstance, inferInstance, _, isTopologicalBasis_isOpen_ordConnected, fun _ hv ↦ hv.2⟩

/-- TBE-OP-0109, Maurice's problem for perfect GO-spaces. -/
public theorem op0109 (h : ExistsBinarySouslinTree) :
    GeneralAndOrdered.MauricesProblemPerfectGO :=
  ⟨Space h, inferInstance, go h, fun _ hf ↦ PerfectlyNormalSpace.closed_gdelta hf,
    no_closed_dense h⟩

/-- TBE-OP-0301, the linearly ordered version. -/
public theorem op0301 (h : ExistsBinarySouslinTree) :
    Opit1MobiOrderedCpMauldin.MauriceVanWouwePerfectLotsNoSigmaDiscreteDense :=
  ⟨Space h, inferInstance, exists_linearOrder_orderTopology h,
    fun _ hf ↦ PerfectlyNormalSpace.closed_gdelta hf, no_closed_dense h⟩

/-- TBE-OP-0422. Under diamond the entire line has cardinality ℵ₁. -/
public theorem not_op0422 (h : OrdinalCombinatorics.Diamond) :
    ¬ Opit2Ch01To17.BennettLutzerPerfectGOLocalDensitySigmaClosedDiscrete := by
  let ht := SetTheory.existsBinarySouslinTree_of_diamond h
  intro he
  apply no_closed_dense ht
  apply he (Space ht) (go ht) (fun _ hf ↦ PerfectlyNormalSpace.closed_gdelta hf)
  intro x
  refine ⟨univ, isOpen_univ, mem_univ x, ?_⟩
  calc topDensity (univ : Set (Space ht)) ≤ #(univ : Set (Space ht)) :=
         csInf_le' ⟨univ, dense_univ, Cardinal.mk_univ⟩
       _ = #(Space ht) := Cardinal.mk_univ
       _ = 𝔠 := cardinality_continuum ht
       _ = ℵ₁ := SetTheory.ch_of_diamond h
       _ ≤ Cardinal.aleph 2 := Cardinal.aleph_le_aleph.mpr (by norm_num)

/-- TBE-OP-1703. Each disjoint family of nonempty open sets is countable. -/
public theorem op1703 (h : ExistsBinarySouslinTree) :
    Opit1SetTheoretic.WatsonLotsSigmaDiscreteOpenNoSigmaDiscreteDense := by
  refine ⟨Space h, inferInstance, inferInstance, inferInstance, ?_, no_closed_dense h⟩
  intro 𝒰 ho hd
  have : Countable 𝒰 := (countableChainCondition h 𝒰 ho hd).to_subtype
  obtain ⟨e, hi⟩ := Countable.exists_injective_nat 𝒰
  let V (n : ℕ) := {U : Set (Space h) | ∃ t : 𝒰, e t = n ∧ t.val = U}
  refine ⟨V, ?_, ?_⟩
  · ext U
    refine ⟨fun hu ↦ ?_, fun hu ↦ mem_iUnion.mpr ⟨_, ⟨U, hu⟩, rfl, rfl⟩⟩
    obtain ⟨n, t, -, rfl⟩ := mem_iUnion.mp hu
    exact t.property
  intro n x
  refine ⟨univ, isOpen_univ, mem_univ x, ?_⟩
  rintro ⟨_, t, ht, rfl⟩ ⟨_, s, hs, rfl⟩ _ _
  exact Subtype.ext (congrArg (Subtype.val : 𝒰 → Set (Space h)) (hi (ht.trans hs.symm)))

/-- TBE-OP-1722. Closedness of the discrete layers is unnecessary. -/
public theorem op1722 (h : ExistsBinarySouslinTree) :
    RecentProgress2.ReedZfcRegularPerfectFirstCountableNoSigmaDiscreteDense :=
  ⟨Space h, inferInstance, inferInstance, inferInstance,
    fun _ hf ↦ PerfectlyNormalSpace.closed_gdelta hf, inferInstance, no_dense h⟩

end TopologyByExample.OpenProblems.Resolved.SouslinDensity
