/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Trees
public import TopologyByExample.Theorems.IndecomposableInverseLimits

/-!
# Uniform limits of composites of small retractions

Choose successively larger trees so that composing on the right by the new
retraction changes every previous composite by at most a summable bound.
The limit of each row of composites is a retraction onto the corresponding
tree. These limits satisfy the bonding equations exactly.

The uniform limit argument follows the approach to approximate inverse
systems in the project's InverseApproximationLimit module. Here we retain
each finite tree pointwise, which gives coordinate surjectivity directly.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X] [CompactSpace X]

/-- Nested finite trees with a uniformly controlled sequence of partial composites
in each row. The entry at row `i`, column `n` is the composite starting at the
`i`-th retraction and ending just before the `n`-th retraction. -/
structure TreeSequence (X : Type) [MetricSpace X] [CompactSpace X] where
  /-- The chosen retractions. -/
  tree : ℕ → TreeMap X
  /-- Each tree includes all earlier trees. -/
  nested : Monotone fun n ↦ (tree n).carrier
  /-- The partial composites. -/
  row : ℕ → ℕ → C(X, X)
  /-- Empty composites act as identities. -/
  diagonal : ∀ i, row i i = ContinuousMap.id X
  /-- Append the next retraction. -/
  append : ∀ i n, i ≤ n → row i (n + 1) = (row i n).comp (tree n).map
  /-- Appending a retraction changes all previous composites by a small amount. -/
  bound : ∀ i n, dist (row i n) (row i (n + 1)) ≤ 1 / 2 / 2 ^ n

private theorem next_tree (hX : IsDendroid X) (n : ℕ) (S : TreeMap X)
    (a : ℕ → C(X, X)) :
    ∃ T : TreeMap X, S.carrier ⊆ T.carrier ∧
      ∀ i ≤ n, dist (a i) ((a i).comp T.map) ≤ 1 / 2 / 2 ^ n := by
  let f : X → Fin (n + 1) → X := fun x i ↦ a i.val x
  have hf : Continuous f := continuous_pi fun i ↦ (a i.val).continuous
  have hu := CompactSpace.uniformContinuous_of_continuous hf
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp hu (1 / 2 / 2 ^ n) (by positivity)
  obtain ⟨A, ha, hA⟩ := S.generators hX
  obtain ⟨T, hat, ht⟩ := exists_tree hX ha hδ
  have hsub := hA T.carrier (isCompact_iff_compactSpace.mpr T.tree.1.1)
    (isConnected_iff_connectedSpace.mpr T.tree.1.2.2.1) hat
  refine ⟨T, hsub, fun i hi ↦ (ContinuousMap.dist_le (by positivity)).mpr fun x ↦ ?_⟩
  exact (dist_le_pi_dist (f x) (f (T.map x)) ⟨i, Nat.lt_succ_of_le hi⟩).trans (hd (ht x)).le

/-- Every metric dendroid admits such a nested sequence. -/
theorem exists_sequence (hX : IsDendroid X) : Nonempty (TreeSequence X) := by
  obtain ⟨S, _, _⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) zero_lt_one
  choose next hsub hd using next_tree hX
  let step (n : ℕ) (p : TreeMap X × (ℕ → C(X, X))) : TreeMap X × (ℕ → C(X, X)) :=
    let T := next n p.1 p.2
    (T, fun i ↦ if i ≤ n then (p.2 i).comp T.map else p.2 i)
  let stages : ℕ → TreeMap X × (ℕ → C(X, X)) :=
    Nat.rec (motive := fun _ ↦ TreeMap X × (ℕ → C(X, X))) (S, fun _ ↦ ContinuousMap.id X) step
  let T (n : ℕ) := (stages (n + 1)).1
  let a (i n : ℕ) := (stages n).2 i
  have hnext (n : ℕ) : T n = next n (stages n).1 (stages n).2 := rfl
  have ha (i n : ℕ) :
      a i (n + 1) = if i ≤ n then (a i n).comp (T n).map else a i n := rfl
  have hdiag (i n : ℕ) (hn : n ≤ i) : a i n = ContinuousMap.id X := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [ha, ite_eq_right (by omega : ¬ i ≤ n)]
      exact ih (by omega)
  refine ⟨T, monotone_nat_of_le_succ ?_, a, fun i ↦ hdiag i i le_rfl, ?_, ?_⟩
  · intro n
    rw [hnext (n + 1)]
    exact hsub (n + 1) (stages (n + 1)).1 (stages (n + 1)).2
  · intro i n hi
    rw [ha, ite_eq_left hi]
  · intro i n
    rw [ha]
    split
    · rename_i hi
      exact hd n (stages n).1 (stages n).2 i hi
    · rw [dist_self]
      positivity

namespace TreeSequence

variable (D : TreeSequence X)

/-- For a fixed row, the partial composites converge uniformly to a continuous map. -/
theorem row_limit (i : ℕ) : ∃ g : C(X, X), Tendsto (D.row i) atTop (𝓝 g) :=
  cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two (C := 1) (D.bound i))

/-- The limiting map of a row. -/
noncomputable def coord (i : ℕ) : C(X, X) := (D.row_limit i).choose

/-- Pointwise convergence of the partial composites. -/
theorem tendsto_coord (i : ℕ) (x : X) :
    Tendsto (fun n ↦ D.row i n x) atTop (𝓝 (D.coord i x)) :=
  (continuous_eval_const x).tendsto _ |>.comp (D.row_limit i).choose_spec

/-- Since the diagonal is the identity, the geometric tail estimate gives
uniform convergence of the limiting coordinates to the identity. -/
theorem coord_dist (i : ℕ) (x : X) : dist x (D.coord i x) ≤ 1 / 2 ^ i := by
  have h : dist (D.row i i) (D.coord i) ≤ 1 / 2 ^ i :=
    dist_le_of_le_geometric_two_of_tendsto (C := 1) (D.bound i) (D.row_limit i).choose_spec i
  rw [D.diagonal] at h
  exact ContinuousMap.dist_le (by positivity) |>.mp h x

/-- Each row factors through the following row by the appropriate retraction. -/
theorem row_factor (i n : ℕ) (hn : i + 1 ≤ n) :
    D.row i n = (D.tree i).map.comp (D.row (i + 1) n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    rw [D.append i i le_rfl, D.diagonal, D.diagonal, ContinuousMap.id_comp,
      ContinuousMap.comp_id]
  | succ n hn ih =>
    rw [D.append i n (by omega), D.append (i + 1) n hn, ih, ContinuousMap.comp_assoc]

/-- The limiting maps satisfy the bonding equations. -/
theorem coord_bond (i : ℕ) (x : X) :
    (D.tree i).map (D.coord (i + 1) x) = D.coord i x := by
  have h := (D.tree i).map.continuous.continuousAt.tendsto.comp (D.tendsto_coord (i + 1) x)
  apply tendsto_nhds_unique _ (D.tendsto_coord i x)
  apply h.congr'
  filter_upwards [eventually_ge_atTop (i + 1)] with n hn
  rw [D.row_factor i n hn]
  rfl

/-- The limiting maps take values in their corresponding trees. -/
theorem coord_mem (i : ℕ) (x : X) : D.coord i x ∈ (D.tree i).carrier := by
  rw [← D.coord_bond]
  exact (D.tree i).mem _

/-- Each limiting map fixes its entire tree. -/
theorem coord_fixes (i : ℕ) {x : X} (hx : x ∈ (D.tree i).carrier) : D.coord i x = x := by
  apply tendsto_nhds_unique (D.tendsto_coord i x)
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop i] with n hn
  induction n, hn using Nat.le_induction with
  | base => rw [D.diagonal, ContinuousMap.id_apply]
  | succ n hn ih =>
    rw [D.append i n hn, ContinuousMap.comp_apply, (D.tree n).fixes (D.nested hn hx)]
    exact ih

/-- The stage spaces of the inverse sequence, with their subspace topologies. -/
abbrev Stage (n : ℕ) := ↥(D.tree n).carrier

/-- Bonding maps obtained by restricting the original retractions. -/
def bond (n : ℕ) : C(D.Stage (n + 1), D.Stage n) :=
  ⟨fun x ↦ ⟨(D.tree n).map x.val, (D.tree n).mem _⟩,
    ((D.tree n).map.continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- The map from the dendroid into the actual inverse limit. -/
noncomputable def lift : C(X, SequentialInverseLimit.Limit D.bond) :=
  SequentialInverseLimit.lift D.bond
    (fun i ↦ ⟨fun x ↦ ⟨D.coord i x, D.coord_mem i x⟩, (D.coord i).continuous.subtype_mk _⟩)
    (fun i x ↦ Subtype.ext (D.coord_bond i x))

/-- The limiting coordinates recover the original point. -/
theorem coord_tendsto (x : X) : Tendsto (fun i ↦ D.coord i x) atTop (𝓝 x) := by
  have h : Tendsto (fun i : ℕ ↦ 1 / (2 : ℝ) ^ i) atTop (𝓝 0) := by
    simpa only [div_pow, one_pow] using
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  filter_upwards [h.eventually (gt_mem_nhds hε)] with i hi
  rw [dist_comm]
  exact (D.coord_dist i x).trans_lt hi

/-- Compatibility and the uniform tail estimate give a continuous injection. -/
theorem injective_lift : Function.Injective D.lift := by
  intro x y h
  have he : (fun i ↦ D.coord i x) = fun i ↦ D.coord i y :=
    funext fun i ↦ congrArg (fun z : SequentialInverseLimit.Limit D.bond ↦ (z.val i).val) h
  exact tendsto_nhds_unique (he ▸ D.coord_tendsto x) (D.coord_tendsto y)

/-- A compact subset of the inverse limit with full coordinate projections is the
whole inverse limit. Each projection is full because each coordinate fixes its tree. -/
theorem surjective_lift : Function.Surjective D.lift := by
  intro z
  apply (SequentialInverseLimit.mem_compact_iff_projections D.bond
    (isCompact_range D.lift.continuous) z).mpr
  intro n
  exact ⟨D.lift (z.val n).val, mem_range_self _, Subtype.ext (D.coord_fixes n (z.val n).property)⟩

/-- The dendroid is homeomorphic to the inverse limit of the nested trees. -/
noncomputable def homeomorph : X ≃ₜ SequentialInverseLimit.Limit D.bond :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective D.lift ⟨D.injective_lift, D.surjective_lift⟩) D.lift.continuous

end TreeSequence

end TopologyByExample.OpenProblems.Solutions.TbeOp0718
