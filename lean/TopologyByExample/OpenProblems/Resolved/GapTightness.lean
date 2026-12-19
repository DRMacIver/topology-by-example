/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.FrechetGap
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Tightness-preserving embeddings into groups and vector spaces

The normal Fréchet–Urysohn space from the coherent gap is Tychonoff, has
tightness exactly ℵ₀, and does not embed into any countably tight Hausdorff
topological group. This also rules out embeddings into the underlying
additive groups of Hausdorff topological vector spaces of countable tightness.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.FrechetGap

open TkachukCpOpenProblems Solutions

/-- TBE-OP-1994. No embedding into a countably tight group exists for this space. -/
public theorem op1994 :
    ¬ RecentProgress2.ArhangelskiiCountablyTightEmbedsInCountablyTightGroup := by
  obtain ⟨X, _, _, _, _, h⟩ := no_countably_tight_group
  intro he
  exact h (he X inferInstance CompactHausdorff.sequential_countablyTight)

/-- TBE-OP-1449. Use the additive group of the proposed vector space. -/
public theorem op1449 : ¬ CountablyTightEmbedsInCountablyTightTvs := by
  intro h
  apply op1994
  intro X _ ht hc
  obtain ⟨E, _, _, _, e, ⟨h₂, ha, hn, _⟩, hct, he⟩ := h X ht hc
  have : IsTopologicalAddGroup E := { continuous_add := ha, continuous_neg := hn }
  exact ⟨Multiplicative E, inferInstance, inferInstance, fun x ↦ Multiplicative.ofAdd (e x),
    inferInstance, h₂, hct, he⟩

/-- TBE-OP-1094. Requiring the image to be closed only strengthens the demand. -/
public theorem op1094 : ¬ CountablyTightClosedEmbedsInCountablyTightTvs := by
  intro h
  apply op1449
  intro X _ ht hc
  obtain ⟨E, a, m, t, e, hv, hct, he⟩ := h X ht hc
  exact ⟨E, a, m, t, e, hv, hct, he.isEmbedding⟩

/-- A discrete space embeds by transpositions in a discrete group. -/
private theorem discrete_embedding (X : Type) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ CountablyTightSpace G ∧ IsEmbedding e := by
  classical
  let G := Equiv.Perm (Option X)
  let t : TopologicalSpace G := ⊥
  have : DiscreteTopology G := ⟨rfl⟩
  let e (x : X) : G := Equiv.swap none (some x)
  have hi : Function.Injective e := by
    intro x y he
    have he' := congrArg (fun f : Equiv.Perm (Option X) ↦ f none) he
    change Equiv.swap none (some x) none = Equiv.swap none (some y) none at he'
    rw [Equiv.swap_apply_left, Equiv.swap_apply_left] at he'
    exact Option.some.inj he'
  refine ⟨G, inferInstance, t, e, ?_, inferInstance,
    CompactHausdorff.sequential_countablyTight, ?_⟩
  · exact
      { continuous_mul := continuous_of_discreteTopology
        continuous_inv := continuous_of_discreteTopology }
  · exact (IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_of_discreteTopology
      hi (fun _ _ ↦ isOpen_discrete _)).isEmbedding

/-- TBE-OP-3310. A non-discrete T₁ space has infinite tightness. -/
public theorem op3310 : ¬ TopologicalGroups.ComfortClosedEmbeddingPreservingTightness := by
  obtain ⟨X, _, _, _, _, h⟩ := no_countably_tight_group
  have hn : ¬ DiscreteTopology X := fun _ ↦ h (discrete_embedding X)
  have hi : Infinite X := ⟨fun _ ↦ hn inferInstance⟩
  have hl : ℵ₀ ≤ topTightness X := by
    by_contra! hlt
    apply hn
    apply discreteTopology_iff_forall_isClosed.mpr
    intro S
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨B, hb, hb', hx'⟩ := TbeOp0434.topTightness_le_iff.mp
      (le_refl (topTightness X)) S x hx
    have hf : B.Finite := lt_aleph0_iff_set_finite.mp (hb'.trans_lt hlt)
    exact hb (hf.isClosed.closure_eq ▸ hx' : x ∈ B)
  intro he
  obtain ⟨G, g, t, hg, h₂, heq, e, he'⟩ := he X inferInstance hi hl
  apply h
  refine ⟨G, g, t, e, hg, h₂, TbeOp4634.topTightness_le_aleph0_iff.mp ?_, he'.isEmbedding⟩
  rw [heq]
  exact TbeOp4634.topTightness_le_aleph0_iff.mpr CompactHausdorff.sequential_countablyTight

assert_standard_axioms op1994
assert_standard_axioms op1449
assert_standard_axioms op1094
assert_standard_axioms op3310

end TopologyByExample.OpenProblems.Resolved.FrechetGap
