/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.CpTailCompact
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.TinyBundle001
import Mathlib.Analysis.Convex.PathConnected

/-!
# Cellular compactness of the pointwise interval function space

TBE-OP-3147, Problem 55 in V. V. Tkachuk, *Cp-theory in 2022*, Questions and
Answers in General Topology 41 (2023).

Each open set in a cellular family contains a cylinder determined by
finitely many coordinates. The countable chain condition lets us collect
all the coordinates in one countable set. A compact family realizing all
assignments on that set then meets every cylinder.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpTail

variable {X : Type} [TopologicalSpace X] [T35Space X]

private theorem dense_subtype : DenseRange (@Subtype.val (X → unitInterval) Continuous) := by
  intro f
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, le_rfl, zero_le_one⟩)
  apply closure_mono _ (PointwiseFunctionSpace.denseRange_toFun f)
  rintro _ ⟨g, rfl⟩
  exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩

omit [T35Space X] in
private theorem test_set (U : Set (CpUnitInterval X)) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ (S : Set X) (f : CpUnitInterval X), S.Countable ∧
      ∀ g : CpUnitInterval X, (∀ x ∈ S, g.val x = f.val x) → g ∈ U := by
  obtain ⟨f, hf⟩ := hn
  have hi : IsInducing (Subtype.val : CpUnitInterval X → X → unitInterval) := ⟨rfl⟩
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨F, W, hw, hF⟩ := isOpen_pi_iff.mp hv f.val hf
  refine ⟨F, f, F.countable_toSet, fun g hg ↦ hF fun x hx ↦ ?_⟩
  rw [hg x hx]
  exact (hw x hx).2

omit [TopologicalSpace X] [T35Space X] in
private theorem extend_enum [Infinite X] (S : Set X) (hs : S.Countable) :
    ∃ e : ℕ ↪ X, S ⊆ range e := by
  let i := Infinite.natEmbedding X
  let A := S ∪ range i
  have ha : A.Countable := hs.union (countable_range i)
  have hi : A.Infinite := (infinite_range_of_injective i.injective).mono subset_union_right
  let := ha.to_subtype
  let := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ A) := nonempty_equiv_of_countable
  refine ⟨⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective⟩, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := e.surjective ⟨x, Or.inl hx⟩
  exact ⟨n, congrArg Subtype.val hn⟩

/-- TBE-OP-3147. A dense countably compact subspace suffices for cellular compactness. -/
public theorem op3147 : TkachukCpIDenseCountablyCompactImpliesCellularCompact := by
  classical
  intro X t hX h 𝒰 ho hd
  cases finite_or_infinite X with
  | inl hf =>
    have : DiscreteTopology X := inferInstance
    have : CompactSpace (CpUnitInterval X) := by
      refine (isCompact_iff_compactSpace (s := {f : X → unitInterval | Continuous f})).mp ?_
      have he : {f : X → unitInterval | Continuous f} = univ :=
        eq_univ_of_forall fun _ ↦ continuous_of_discreteTopology
      rw [he]
      exact isCompact_univ
    exact ⟨univ, isCompact_univ, fun U hu ↦ by simpa using (ho U hu).2⟩
  | inr hi =>
    have hab : IsDenseInducing (Subtype.val : CpUnitInterval X → X → unitInterval) :=
      ⟨⟨rfl⟩, dense_subtype⟩
    have hc : 𝒰.Countable := ccc_of_isDenseInducing
      hab ccc_pi_of_separable 𝒰 ho hd
    let := hc.to_subtype
    choose S f hs hf using fun U : 𝒰 ↦
      test_set U.val (ho U.val U.property).1 (ho U.val U.property).2
    obtain ⟨e, he⟩ := extend_enum (⋃ U, S U) (countable_iUnion hs)
    obtain ⟨K, hk, hl⟩ := compact_lift h e
    refine ⟨K, hk, fun U hu ↦ ?_⟩
    let u : 𝒰 := ⟨U, hu⟩
    obtain ⟨g, hg, heq⟩ := hl fun n ↦ (f u).val (e n)
    refine ⟨g, hg, hf u g fun x hx ↦ ?_⟩
    obtain ⟨n, rfl⟩ := he (mem_iUnion.mpr ⟨u, hx⟩)
    exact heq n

end TopologyByExample.OpenProblems.Resolved.CpTail
