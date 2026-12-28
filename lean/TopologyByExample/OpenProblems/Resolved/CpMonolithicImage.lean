/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpMonolithicSlice
import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpaces
import TopologyByExample.Theorems.CpSeparable

/-!
# Countable additivity of omega-monolithicity in pointwise function spaces

For the closure of a given countable family it suffices to work on the
quotient separating just those coordinates. This quotient has a coarser
separable metric topology. Its pointwise space is therefore separable,
and pullback identifies it with a closed subspace containing the family.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpMonolithic

open TkachukCpOpenProblems Solutions.CpDimensionQuotients

variable {X : Type} [TopologicalSpace X]

private theorem reduce (Y : ℕ → Set (CpSpace X)) (hY : ⋃ n, Y n = univ)
    (hy : ∀ n, IsOmegaMonolithic (Y n)) (A : Set (CpSpace X))
    {Q : Type} [t : TopologicalSpace Q] [hm : MetrizableSpace Q] [hs : SeparableSpace Q]
    (q : C(X, Q)) (hq : Function.Surjective q)
    (hf : ∀ f ∈ A, ∀ x y, q x = q y → f.val x = f.val y) :
    HasCountableNetwork (closure A) := by
  have hc : TopologicalSpace.coinduced q inferInstance ≤ t := q.continuous.coinduced_le
  let _ : TopologicalSpace Q := TopologicalSpace.coinduced q inferInstance
  let p : C(X, Q) := ⟨q, continuous_coinduced_rng⟩
  have hp : IsQuotientMap p := ⟨⟨rfl⟩, hq⟩
  have hsep : SeparableCompression Q := ⟨t, hc, hm, hs⟩
  have hpc : SeparableSpace (CpSpace Q) :=
    (Homeomorph.separableSpace_iff PointwiseFunctionSpace.homeomorphSubtype).mp
      (PointwiseFunctionSpace.separable hsep inferInstance inferInstance)
  have he : IsEmbedding (pull p) :=
    IsEmbedding.subtypeVal.comp (equil p hp).isEmbedding
  let Z (n : ℕ) := pull p ⁻¹' Y n
  have hZ : ⋃ n, Z n = univ := by
    unfold Z
    rw [← preimage_iUnion, hY, preimage_univ]
  have hz (n : ℕ) : IsOmegaMonolithic (Z n) :=
    mono (he.restrict (mapsTo_preimage (pull p) (Y n))) (hy n)
  have hn := separable Z hZ hz
  have hr := subnetwork (equil p hp).symm.isEmbedding hn
  have hsub : closure A ⊆ range (pull p) :=
    closure_minimal (fun f h ↦ (mem_pull_iff p hp f).mpr (hf f h)) (closed_pull p hp)
  exact subnetwork (IsEmbedding.inclusion hsub) hr

/-- Yes to Tkachuk, volume 2, Problem 4.7.10, due to F. Casarrubias-Segura.
A countable cover by omega-monolithic subspaces suffices in ZFC. -/
public theorem op2752 : CpCountableUnionOmegaMonolithicIsOmegaMonolithic := by
  intro X _ Y _ hY hy A hA
  have : Countable A := hA.to_subtype
  have hm := modelMetric A
  have hs := modelSecond A
  exact reduce Y hY hy A (project A) (onto_project A) fun f hf _ _ he ↦
    congrFun (congrArg Subtype.val he) ⟨f, hf⟩

end TopologyByExample.OpenProblems.Resolved.CpMonolithic
