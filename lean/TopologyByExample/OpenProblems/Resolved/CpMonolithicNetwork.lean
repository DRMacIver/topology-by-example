/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Theorems.CpCountability
import Mathlib.Topology.UniformSpace.UniformApproximation
import Mathlib.Order.Interval.Set.IsoIoo

/-!
# Recovering a countable network from uniform approximants

Let B be a subspace of Cₚ(X) with a countable network. Endow X with the
initial topology for the functions in B. Evaluation into Cₚ(B) gives this
topology a countable network. If B uniformly approximates every continuous
function with values in [-1,1], all real continuous functions remain
continuous in the new topology. Passing back to pointwise function spaces
therefore gives the desired network.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpMonolithic

open TkachukCpOpenProblems

private theorem convert_network {X : Type} [TopologicalSpace X] :
    HasCountableNetwork X ↔ CountableNetwork X := by
  constructor
  · rintro ⟨N, hc, hn⟩
    exact ⟨N, hc, fun x U ho hx ↦ hn U ho x hx⟩
  · intro h
    obtain ⟨N, hc, hn⟩ := h.out
    exact ⟨N, hc, fun U ho x hx ↦ hn x U ho hx⟩

private theorem cp {X : Type} [TopologicalSpace X] (hX : CountableNetwork X) :
    CountableNetwork (CpSpace X) :=
  (CountableNetwork.invariant PointwiseFunctionSpace.homeomorphSubtype).mp
    (PointwiseFunctionSpace.countableNetwork hX inferInstance)

/-- Countable networks pull back along embeddings. -/
public theorem subnetwork {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {i : Z → X} (hi : IsEmbedding i) (h : HasCountableNetwork X) :
    HasCountableNetwork Z := by
  have := convert_network.mp h
  exact convert_network.mpr (CountableNetwork.of_isInducing hi.isInducing)

/-- Omega-monolithicity passes to subspaces. -/
public theorem mono {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {i : Z → X} (hi : IsEmbedding i) (h : IsOmegaMonolithic X) :
    IsOmegaMonolithic Z := by
  intro A hA
  let j : closure A → closure (i '' A) :=
    fun z ↦ ⟨i z.val,
      image_closure_subset_closure_image hi.continuous (mem_image_of_mem i z.property)⟩
  have hj : IsEmbedding j :=
    IsEmbedding.subtypeVal.of_comp_iff.mp (hi.comp IsEmbedding.subtypeVal)
  exact subnetwork hj (h _ (hA.image i))

private theorem transfer {X Y : Type} [TopologicalSpace X] [tY : TopologicalSpace Y]
    (u : Y ≃ X) (hY : CountableNetwork Y) (B : Set (CpSpace X))
    (hc : ∀ g ∈ B, Continuous (g.val ∘ u))
    (h : ∀ f : CpSpace X, (∀ x, |f.val x| ≤ 1) → ∀ ε : ℝ, 0 < ε →
      ∃ g ∈ B, ∀ x, |g.val x - f.val x| < ε) : CountableNetwork (CpSpace X) := by
  let v := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let k : ℝ → ℝ := Subtype.val ∘ v
  have hk : IsEmbedding k := IsEmbedding.subtypeVal.comp v.isEmbedding
  have hall (f : CpSpace X) : Continuous (f.val ∘ u) := by
    apply hk.isInducing.continuous_iff.mpr
    let f' : CpSpace X := ⟨k ∘ f.val, hk.continuous.comp f.property⟩
    have hf' : ∀ x, |f'.val x| ≤ 1 := fun x ↦ (abs_lt.mpr (v (f.val x)).property).le
    refine continuous_of_uniform_approx_of_continuous fun w hw ↦ ?_
    obtain ⟨ε, hε, hw'⟩ := Metric.mem_uniformity_dist.mp hw
    obtain ⟨g, hg, hg'⟩ := h f' hf' ε hε
    refine ⟨_, hc g hg, fun y ↦ hw' ?_⟩
    change dist (f'.val (u y)) (g.val (u y)) < ε
    rw [dist_comm, Real.dist_eq]
    exact hg' _
  let j (f : CpSpace X) : CpSpace Y := ⟨_, hall f⟩
  let p (f : CpSpace Y) : X → ℝ := f.val ∘ u.symm
  have hx : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  have hy : IsInducing (Subtype.val : CpSpace Y → Y → ℝ) := ⟨rfl⟩
  have hj : Continuous j := hy.continuous_iff.mpr (continuous_pi fun y ↦
    (continuous_apply (u y)).comp hx.continuous)
  have hp : Continuous p := continuous_pi fun x ↦ (continuous_apply (u.symm x)).comp hy.continuous
  have he : p ∘ j = (Subtype.val : CpSpace X → X → ℝ) := by
    funext f x
    change f.val (u (u.symm x)) = f.val x
    rw [u.apply_symm_apply]
  have := cp hY
  exact CountableNetwork.of_isInducing (IsInducing.of_comp hj hp (he.symm ▸ hx))

/-- A subspace of countable network weight uniformly approximating all bounded
unit-ball functions forces the full pointwise function space to have a countable network. -/
public theorem network {X : Type} [tX : TopologicalSpace X] (B : Set (CpSpace X))
    (hb : HasCountableNetwork B)
    (h : ∀ f : CpSpace X, (∀ x, |f.val x| ≤ 1) → ∀ ε : ℝ, 0 < ε →
      ∃ g ∈ B, ∀ x, |g.val x - f.val x| < ε) : HasCountableNetwork (CpSpace X) := by
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  let ev (x : X) : CpSpace B := ⟨fun g ↦ g.val.val x,
    (continuous_apply x).comp (hi.continuous.comp continuous_subtypeVal)⟩
  have := cp (convert_network.mp hb)
  let t := TopologicalSpace.induced ev inferInstance
  have he : IsInducing (ev ∘ WithTopology.ofTopology (t := t)) :=
    isInducing_comp_ofTopology_induced ev
  refine convert_network.mpr (@transfer X (WithTopology X t) tX inferInstance
    (WithTopology.equiv X t)
    (CountableNetwork.of_isInducing he) B ?_ h)
  intro g hg
  have hi' : IsInducing (Subtype.val : CpSpace B → B → ℝ) := ⟨rfl⟩
  exact ((continuous_apply (⟨g, hg⟩ : B)).comp hi'.continuous).comp he.continuous

end TopologyByExample.OpenProblems.Resolved.CpMonolithic
