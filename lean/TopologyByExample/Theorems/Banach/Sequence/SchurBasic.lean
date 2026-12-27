/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.NormedSpace
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Constructions

/-!
# The Schur property

The Schur property asks that weak convergence of sequences imply norm
convergence. We also give the finite-coordinate consequence of the Baire
category theorem used in checking the Schur property for ℓ¹ sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Banach

/-- Every weakly null sequence converges in norm to zero. -/
def HasSchurProperty (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∀ x : ℕ → E, (∀ f : E →L[ℝ] ℝ, Tendsto (fun n ↦ f (x n)) atTop (𝓝 0)) →
    Tendsto x atTop (𝓝 0)

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The scalar field has the Schur property. -/
theorem hasSchurProperty_real : HasSchurProperty ℝ :=
  fun _ h ↦ h (ContinuousLinearMap.id ℝ ℝ)

/-- The Schur property passes to linearly embedded subspaces. -/
theorem HasSchurProperty.of_isEmbedding (h : HasSchurProperty F)
    {i : E →L[ℝ] F} (hi : IsEmbedding i) : HasSchurProperty E := by
  intro x hx
  rw [hi.tendsto_nhds_iff, map_zero]
  exact h _ fun f ↦ hx (f.comp i)

/-- The Schur property is invariant under isomorphism. -/
theorem HasSchurProperty.of_equiv (h : HasSchurProperty F) (e : E ≃L[ℝ] F) :
    HasSchurProperty E :=
  h.of_isEmbedding (i := e.toContinuousLinearMap) e.toHomeomorph.isEmbedding

/-- Weak convergence to any limit implies convergence in norm. -/
theorem HasSchurProperty.tendsto (h : HasSchurProperty E) {x : ℕ → E} {y : E}
    (hx : ∀ f : E →L[ℝ] ℝ, Tendsto (fun n ↦ f (x n)) atTop (𝓝 (f y))) :
    Tendsto x atTop (𝓝 y) := by
  have hu : Tendsto (fun n ↦ x n - y) atTop (𝓝 0) := by
    refine h _ fun f ↦ ?_
    simpa only [map_sub, sub_self] using (hx f).sub_const (f y)
  simpa only [sub_add_cancel, zero_add] using hu.add_const y

/-- On a Baire product, pointwise convergence to zero gives a uniform
one-sided estimate on some family with finitely many fixed coordinates. -/
theorem exists_finset_of_tendsto_on_pi {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [Nonempty (∀ i, Y i)] [BaireSpace (∀ i, Y i)]
    (f : ℕ → (∀ i, Y i) → ℝ) (hf : ∀ n, Continuous (f n))
    (ht : ∀ y, Tendsto (fun n ↦ f n y) atTop (𝓝 0)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (s : Finset ι) (x : ∀ i, Y i) (N : ℕ),
      ∀ y : ∀ i, Y i, (∀ i ∈ s, y i = x i) → ∀ n ≥ N, f n y ≤ ε := by
  let A (N : ℕ) := ⋂ n ≥ N, {y | f n y ≤ ε}
  have hc (N : ℕ) : IsClosed (A N) :=
    isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_le (hf n) continuous_const
  have hU : ⋃ N, A N = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((ht y).eventually_lt_const hε)
    exact mem_iUnion.mpr ⟨N, mem_iInter₂.mpr fun n hn ↦ (hN n hn).le⟩
  obtain ⟨N, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hc hU
  rw [mem_interior_iff_mem_nhds, nhds_pi, Filter.mem_pi'] at hx
  obtain ⟨s, V, hV, h⟩ := hx
  refine ⟨s, x, N, fun y hy ↦ mem_iInter₂.mp (h ?_)⟩
  intro i hi
  rw [hy i hi]
  exact mem_of_mem_nhds (hV i)

end TopologyByExample.Banach
