/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.CompactCoarsening
import TopologyByExample.Spaces.RigidAttachments
import TopologyByExample.Theorems.SparseTwin007

/-!
# A rigid locally arc connected space that is neither sober nor well-filtered

Attach shrinking rigid dendrites to the space of all real sequences at the points of a dense
sequence. This gives a rigid, completely metrizable, locally connected space `Z` that contains the
space `K` of real sequences as a closed subspace. The complement of a compact set in `K` is path
connected. Now make the topology coarser along `K`: an open set that meets `K` has to contain all
points of `K` outside of a compact set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactCoarsening

open FrontierMined

/-- The space of real sequences. -/
private abbrev E : Type := ℕ → ℝ

/-- Changing late coordinates does not lead into a closed set. -/
private theorem exists_late {F : Set E} (hF : IsClosed F) {x : E} (hx : x ∉ F) :
    ∃ N, ∀ z : E, (∀ i < N, z i = x i) → z ∉ F := by
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.mp hF.isOpen_compl x hx
  refine ⟨I.sup id + 1, fun z hz ↦ hI fun i hi ↦ ?_⟩
  rw [hz i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
  exact (hu i hi).2

private theorem joined_update {F : Set E} {x : E} {N : ℕ}
    (hN : ∀ z : E, (∀ i < N, z i = x i) → z ∉ F) (c : ℝ) :
    JoinedIn Fᶜ x (Function.update x N c) := by
  refine JoinedIn.ofLine (f := fun t ↦ Function.update x N ((1 - t) * x N + t * c)) ?_ ?_ ?_ ?_
  · exact (continuous_const.update N (by fun_prop)).continuousOn
  · simp
  · simp
  · rintro _ ⟨t, -, rfl⟩
    exact hN _ fun i hi ↦ Function.update_of_ne hi.ne _ _

/-- The complement of a compact set of real sequences is path connected. -/
private theorem joinedIn_compl {F : Set E} (hF : IsCompact F) {x y : E} (hx : x ∉ F)
    (hy : y ∉ F) : JoinedIn Fᶜ x y := by
  obtain ⟨N, hN⟩ := exists_late hF.isClosed hx
  obtain ⟨N', hN'⟩ := exists_late hF.isClosed hy
  let n := max N N'
  obtain ⟨M, hM⟩ := (hF.image (continuous_apply n)).bddAbove
  have hM' (z : E) (hz : z n = M + 1) : z ∉ F := fun h ↦ by
    have h1 := hM (mem_image_of_mem _ h)
    change z n ≤ M at h1
    linarith
  have h1 := joined_update (N := n)
    (fun z hz ↦ hN z fun i hi ↦ hz i (hi.trans_le (le_max_left _ _))) (M + 1)
  have h2 := joined_update (N := n)
    (fun z hz ↦ hN' z fun i hi ↦ hz i (hi.trans_le (le_max_right _ _))) (M + 1)
  refine (h1.trans (JoinedIn.ofLine (f := fun t i ↦ (1 - t) * Function.update x n (M + 1) i +
    t * Function.update y n (M + 1) i) ?_ ?_ ?_ ?_)).trans h2.symm
  · exact Continuous.continuousOn (by fun_prop)
  · simp
  · simp
  · rintro _ ⟨t, -, rfl⟩
    refine hM' _ ?_
    simp only [Function.update_self]
    ring

/-- The real sequences with rigid dendrites attached. -/
private abbrev Z : Type := RigidAttachment E (denseSeq E)

private abbrev incl : E → Z := RigidAttachment.baseIncl

private theorem isClosedEmbedding_incl : IsClosedEmbedding incl :=
  RigidAttachment.isClosedEmbedding_baseIncl

private abbrev K : Set Z := range incl

private instance : Fact (IsClosed K) := ⟨isClosedEmbedding_incl.isClosed_range⟩

private theorem joinedIn_diff (F : Set Z) (_ : F ⊆ K) (hF : IsCompact F) (x : Z) (hx : x ∈ K \ F)
    (y : Z) (hy : y ∈ K \ F) : JoinedIn (K \ F) x y := by
  obtain ⟨⟨a, rfl⟩, ha⟩ := hx
  obtain ⟨⟨b, rfl⟩, hb⟩ := hy
  obtain ⟨γ, hγ⟩ := joinedIn_compl (isClosedEmbedding_incl.isCompact_preimage hF) ha hb
  exact ⟨γ.map isClosedEmbedding_incl.continuous, fun t ↦ ⟨mem_range_self _, hγ t⟩⟩

/-- The constant sequences with natural values. -/
private def w (n : ℕ) : Z := incl fun _ ↦ n

private theorem not_cluster (x : Z) : ¬ MapClusterPt x atTop w := by
  intro h
  let r : Z → ℝ := fun z ↦ (RigidAttachment.baseRetract z : E) 0
  have hr : Continuous r := (continuous_apply 0).comp (RigidAttachment.baseRetract).continuous
  have h1 := mapClusterPt_iff_frequently.mp h _
    ((isOpen_Iio.preimage hr).mem_nhds (show r x < r x + 1 by linarith))
  obtain ⟨n, hn, hn'⟩ := (h1.and_eventually
    ((tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop (r x + 1))).exists
  have h2 : (n : ℝ) < r x + 1 := hn
  exact h2.not_ge hn'

private theorem properties : LocallyArcConnectedSpace (Coarse K) ∧
    TopologyByExample.RigidSpace (Coarse K) ∧ ¬ TopologyByExample.SoberSpace (Coarse K) ∧
      ¬ TopologyByExample.WellFilteredSpace (Coarse K) := by
  have : MetrizableSpace Z := RigidAttachment.metrizableSpace
  have : IsCompletelyMetrizableSpace Z := RigidAttachment.isCompletelyMetrizableSpace
  have : LocallyConnectedSpace Z := RigidAttachment.locallyConnectedSpace
  have : LocallyPathConnectedSpace Z :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have hw (n : ℕ) : w n ∈ K := mem_range_self _
  have hKc : ¬ IsCompact K := fun h ↦ by
    obtain ⟨x, -, hx⟩ := h.exists_mapClusterPt_of_frequently
      (Eventually.of_forall (f := atTop) hw).frequently
    exact not_cluster x hx
  have hK2 : K.Nontrivial := by
    refine ⟨w 0, hw 0, w 1, hw 1, fun h ↦ ?_⟩
    have h1 : ((0 : ℕ) : ℝ) = (1 : ℕ) := congrFun (isClosedEmbedding_incl.injective h) 0
    exact zero_ne_one (Nat.cast_injective h1)
  exact ⟨locallyArcConnectedSpace joinedIn_diff,
    rigidSpace hK2 (RigidAttachment.rigidSpace_of_dense (denseRange_denseSeq E)),
    not_soberSpace hKc, not_wellFilteredSpace hw not_cluster⟩

/-- There is a rigid locally arc connected space that is not sober. -/
public theorem op10760 : Curated100Frontier10760 :=
  ⟨Coarse K, inferInstance, properties.1, properties.2.1, properties.2.2.1⟩

/-- There is a rigid locally arc connected space that is not well-filtered. -/
public theorem op10862 : Curated100Frontier10862 :=
  ⟨Coarse K, inferInstance, properties.1, properties.2.1, properties.2.2.2⟩

end TopologyByExample.OpenProblems.Resolved.CompactCoarsening
