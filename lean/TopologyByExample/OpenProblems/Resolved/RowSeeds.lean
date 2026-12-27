/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RowSpace
public import TopologyByExample.OpenProblems.Resolved.SharpSeeds
import Mathlib.LinearAlgebra.StdBasis

/-!
# Prescribed vectors for the discontinuous quadratic function

At each index we prescribe three pairs: a unit vector in the first member, a unit vector in the
second member, and a pair of equal members with half the unit as entry. They are linearly
independent. The quadratic function vanishes on the first two and has norm one half on the third.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace BoundedContinuousFunction unitInterval Cardinal

namespace TopologyByExample.SharpGraphs

variable {F : Type} [NormedField F] [TrivialNorm F]
  {D L : Type} [TopologicalSpace D] [DiscreteTopology D] [TopologicalSpace L] [DiscreteTopology L]

/-- The entry of the first member of a prescribed pair. -/
noncomputable def entry₁ : Fin 3 → Base F := ![Base.upTo 1, 0, Base.upTo (1 / 2)]

/-- The entry of the second member of a prescribed pair. -/
noncomputable def entry₂ : Fin 3 → Base F := ![0, Base.upTo 1, Base.upTo (1 / 2)]

omit [TrivialNorm F] in
theorem norm_half : ‖(Base.upTo (1 / 2) : Base F)‖ = 1 / 2 :=
  Base.norm_upTo ⟨by norm_num, by norm_num⟩

omit [TrivialNorm F] in
theorem norm_unit_one : ‖(Base.upTo 1 : Base F)‖ = 1 :=
  Base.norm_upTo (right_mem_Icc.mpr zero_le_one)

theorem coeff_zero {c d : F} (h : c • (Base.upTo 1 : Base F) + d • Base.upTo (1 / 2) = 0) :
    c = 0 ∧ d = 0 := by
  have h1 := congrArg (Base.mul (Base.upTo (1 / 2))) h
  rw [_root_.map_add, _root_.map_smul, _root_.map_smul, Base.mul_comm _ (Base.upTo 1),
    Base.one_mul, Base.upTo_mul_self, _root_.map_zero] at h1
  have hc : c = 0 := by
    by_contra hc
    have h2 : c • ((Base.upTo 1 : Base F) - Base.upTo (1 / 2)) = 0 := by
      rw [smul_sub, sub_eq_zero]
      exact add_right_cancel (h.trans h1.symm)
    have h3 := congrArg norm h2
    rw [Base.norm_smul_eq hc, Base.norm_upTo_sub (right_mem_Icc.mpr zero_le_one)
      ⟨by norm_num, by norm_num⟩, norm_zero] at h3
    norm_num at h3
  refine ⟨hc, ?_⟩
  by_contra hd
  rw [hc, zero_smul, zero_add] at h
  have h3 := congrArg norm h
  rw [Base.norm_smul_eq hd, norm_half, norm_zero] at h3
  norm_num at h3

theorem linearIndependent_entries :
    LinearIndependent F fun i : Fin 3 ↦ ((entry₁ i, entry₂ i) : Base F × Base F) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  rw [Fin.sum_univ_three] at hg
  have h1 := (Prod.ext_iff.mp hg).1
  have h2 := (Prod.ext_iff.mp hg).2
  simp only [entry₁, entry₂, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, smul_zero,
    add_zero, zero_add, Prod.fst_zero, Prod.snd_zero] at h1 h2
  intro i
  fin_cases i
  · exact (coeff_zero h1).1
  · exact (coeff_zero h2).1
  · exact (coeff_zero h1).2

variable (F D L) in
/-- The prescribed pairs. -/
noncomputable def seed (i : Σ _ : ℕ × L, Fin 3) : finPairs F D L :=
  ⟨(0, Rows.unit i.1 (entry₁ i.2), Rows.unit i.1 (entry₂ i.2)),
    mem_finPairs.mpr ⟨Rows.unit_mem _ _, Rows.unit_mem _ _⟩⟩

omit [DiscreteTopology D] in
theorem linearIndependent_seed : LinearIndependent F fun i ↦ (seed F D L i).val := by
  classical
  let e : Pairs F D L →ₗ[F] (ℕ × L → Base F × Base F) :=
    { toFun := fun a p ↦ (a.2.1 p.1 p.2, a.2.2 p.1 p.2)
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
  refine LinearIndependent.of_comp e ?_
  have h := Pi.linearIndependent_single (R := F) (Ms := fun _ : ℕ × L ↦ Base F × Base F)
    (fun _ (i : Fin 3) ↦ ((entry₁ i, entry₂ i) : Base F × Base F))
    fun _ ↦ linearIndependent_entries
  convert h using 1
  funext i p
  by_cases hp : p = i.1
  · subst hp
    exact (Prod.ext (Rows.unit_self _ _) (Rows.unit_self _ _)).trans
      (Pi.single_eq_same (M := fun _ : ℕ × L ↦ Base F × Base F) _ _).symm
  · exact (Prod.ext (Rows.unit_of_ne hp _) (Rows.unit_of_ne hp _)).trans
      (Pi.single_eq_of_ne (M := fun _ : ℕ × L ↦ Base F × Base F) hp _).symm

omit [DiscreteTopology D] in
/-- The values of the quadratic function at the prescribed pairs. -/
theorem Q_seed (p : ℕ × L) (j : Fin 3) :
    ((rowQuadratic F D L).Q (seed F D L ⟨p, j⟩)).val =
      Grid.unit p (Base.mul (entry₁ j) (entry₂ j)) := by
  ext1 r
  rw [Q_apply]
  by_cases h : r = p
  · subst h
    rw [Grid.unit_self]
    change Base.mul (Rows.unit r (entry₁ j) r.1 r.2) (Rows.unit r (entry₂ j) r.1 r.2) = _
    rw [Rows.unit_self, Rows.unit_self]
  · rw [Grid.unit_of_ne h]
    change Base.mul (Rows.unit p (entry₁ j) r.1 r.2) (Rows.unit p (entry₂ j) r.1 r.2) = _
    rw [Rows.unit_of_ne h, LinearMap.map_zero, LinearMap.zero_apply]

/-- Rows with a single entry tend to zero if the index of the row tends to infinity. -/
theorem tendsto_unit {ι : Type} {l : Filter ι} {p : ι → ℕ × L}
    (h : Tendsto (fun i ↦ (p i).1) l atTop) (r : Base F) :
    Tendsto (fun i ↦ Rows.unit (p i) r) l (𝓝 0) := by
  refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [h.eventually_gt_atTop n] with i hi
  exact (Rows.unit_row_ne hi.ne _).symm

omit [DiscreteTopology D] in
theorem tendsto_seed {ι : Type} {l : Filter ι} {p : ι → ℕ × L}
    (h : Tendsto (fun i ↦ (p i).1) l atTop) (j : Fin 3) :
    Tendsto (fun i ↦ seed F D L ⟨p i, j⟩) l (𝓝 0) :=
  tendsto_subtype_rng.mpr
    (tendsto_const_nhds.prodMk_nhds ((tendsto_unit h _).prodMk_nhds (tendsto_unit h _)))

variable (F D L) in
/-- The outcome of the diagonal construction for the product of the members of a pair. -/
abbrev RowSkeleton (K : Type) (k₀ : K) : Type :=
  Skeleton (finPairs F D L) K k₀ (finSupp F (ℕ × L)) (rowQuadratic F D L).Q
    (A := fun _ ↦ Σ _ : ℕ × L, Fin 3) (fun _ ↦ seed F D L)
    fun i ↦ -(rowQuadratic F D L).Q (seed F D L i)

variable [Countable F] [Countable D] [Countable L] [CompleteSpace F] {K : Type} [Countable K]
  {k₀ : K}

variable (F D L K k₀) in
omit [CompleteSpace F] in
omit [DiscreteTopology D] in
theorem nonempty_rowSkeleton : Nonempty (RowSkeleton F D L K k₀) :=
  nonempty_skeleton mk_pairs_le mk_finSupp_le _ _ (fun _ ↦ linearIndependent_seed) _

omit [Countable F] [Countable D] [Countable L] [CompleteSpace F] [Countable K] in
omit [DiscreteTopology D] in
theorem compatible_row {refl : K → Prop} (h : ¬ refl k₀) :
    Compatible (rowQuadratic F D L) refl k₀ := fun h' ↦ (h h').elim

omit [Countable F] [Countable D] [Countable L] [CompleteSpace F] [Countable K] in
omit [DiscreteTopology D] in
/-- The distinguished coordinate is anchored by the pairs of equal members. -/
theorem anchored_row [Nonempty L] (S : RowSkeleton F D L K k₀) {refl : K → Prop}
    (h : ∀ k, k ≠ k₀ → refl k) : Anchored S refl := by
  intro k
  by_cases hk : k = k₀
  swap
  · exact .inl (h k hk)
  let l₀ : L := Classical.arbitrary L
  refine .inr (.inr ⟨hk, fun n ↦ seed F D L ⟨(n, l₀), 2⟩, tendsto_seed tendsto_id 2,
    fun n ↦ S.seed_mem k₀ _, fun n ↦ S.lam_seed _, fun t ht ↦ ?_⟩)
  by_contra h0
  have h1 : Tendsto (fun n : ℕ ↦ ‖t • ((rowQuadratic F D L).Q (seed F D L ⟨(n, l₀), 2⟩)).val‖)
      atTop (𝓝 0) := by
    have h3 := ((continuous_norm.comp (continuous_subtypeVal
      (p := fun f ↦ f ∈ finSupp F (ℕ × L)))).tendsto 0).comp ht
    rw [show (norm ∘ Subtype.val) (0 : finSupp F (ℕ × L)) = 0 from norm_zero] at h3
    exact h3
  have h2 (n : ℕ) : 1 / 2 ≤ ‖t • ((rowQuadratic F D L).Q (seed F D L ⟨(n, l₀), 2⟩)).val‖ := by
    refine le_trans (le_of_eq ?_) (BoundedContinuousFunction.norm_coe_le_norm _ (n, l₀))
    rw [_root_.smul_apply, Base.norm_smul_eq h0, Q_seed, Grid.unit_self]
    change _ = ‖Base.mul (Base.upTo (1 / 2)) (Base.upTo (1 / 2))‖
    rw [Base.upTo_mul_self, norm_half]
  have := ge_of_tendsto' h1 h2
  norm_num at this

end TopologyByExample.SharpGraphs
