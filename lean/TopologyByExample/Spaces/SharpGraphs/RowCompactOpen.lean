/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.RowSeeds
public import TopologyByExample.Spaces.SharpGraphs.SharpCompactOpen
import Mathlib.Order.Filter.Curry

/-!
# The compact-open topology for the discontinuous quadratic function

If the rows are finite, then the polar form is controlled by finitely many convergent sequences, and
the homeomorphism group of the graph is a topological group in the compact-open topology. If the
rows are infinite, then multiplication is not continuous. In both cases the graph carries no
topological group structure if no coordinate is reflected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace BoundedContinuousFunction unitInterval Cardinal

namespace TopologyByExample.SharpGraphs

section

variable {F : Type} [NormedField F] [TrivialNorm F]
  {D L : Type} [TopologicalSpace D] [DiscreteTopology D] [TopologicalSpace L] [DiscreteTopology L]

omit [DiscreteTopology D] in
theorem polar_symm (a c : finPairs F D L) :
    (rowQuadratic F D L).polar a c = (rowQuadratic F D L).polar c a := by
  refine Subtype.ext ?_
  ext1 p
  rw [polar_apply, polar_apply, Base.mul_comm, add_comm, Base.mul_comm (a.val.2.2 p.1 p.2)]

omit [DiscreteTopology D] in
theorem polar_sub (a b c : finPairs F D L) : (rowQuadratic F D L).polar (a - b) c =
    (rowQuadratic F D L).polar a c - (rowQuadratic F D L).polar b c := by
  refine Subtype.ext ?_
  ext1 p
  change ((rowQuadratic F D L).polar (a - b) c).val p =
    ((rowQuadratic F D L).polar a c).val p - ((rowQuadratic F D L).polar b c).val p
  rw [polar_apply, polar_apply, polar_apply]
  change Base.mul (a.val.2.1 p.1 p.2 - b.val.2.1 p.1 p.2) _ +
    Base.mul (a.val.2.2 p.1 p.2 - b.val.2.2 p.1 p.2) _ = _
  rw [_root_.map_sub, _root_.map_sub, LinearMap.sub_apply, LinearMap.sub_apply]
  abel

omit [DiscreteTopology D] in
theorem polar_seed_zero (c : finPairs F D L) (p : ℕ × L) :
    ((rowQuadratic F D L).polar (seed F D L ⟨p, 0⟩) c).val = Grid.unit p (c.val.2.2 p.1 p.2) := by
  ext1 r
  rw [polar_apply]
  change Base.mul (Rows.unit p (Base.upTo 1) r.1 r.2) _ + Base.mul (Rows.unit p 0 r.1 r.2) _ = _
  by_cases h : r = p
  · subst h
    rw [Rows.unit_self, Rows.unit_self, Grid.unit_self, Base.one_mul, LinearMap.map_zero,
      LinearMap.zero_apply, add_zero]
  · rw [Rows.unit_of_ne h, Rows.unit_of_ne h, Grid.unit_of_ne h, LinearMap.map_zero,
      LinearMap.zero_apply, LinearMap.zero_apply, add_zero]

omit [DiscreteTopology D] in
theorem polar_seed_one (c : finPairs F D L) (p : ℕ × L) :
    ((rowQuadratic F D L).polar (seed F D L ⟨p, 1⟩) c).val = Grid.unit p (c.val.2.1 p.1 p.2) := by
  ext1 r
  rw [polar_apply]
  change Base.mul (Rows.unit p 0 r.1 r.2) _ + Base.mul (Rows.unit p (Base.upTo 1) r.1 r.2) _ = _
  by_cases h : r = p
  · subst h
    rw [Rows.unit_self, Rows.unit_self, Grid.unit_self, Base.one_mul, LinearMap.map_zero,
      LinearMap.zero_apply, zero_add]
  · rw [Rows.unit_of_ne h, Rows.unit_of_ne h, Grid.unit_of_ne h, LinearMap.map_zero,
      LinearMap.zero_apply, LinearMap.zero_apply, add_zero]

omit [DiscreteTopology D] in
theorem norm_polar_seed_zero (c : finPairs F D L) (p : ℕ × L) :
    ‖(rowQuadratic F D L).polar (seed F D L ⟨p, 0⟩) c‖ = ‖c.val.2.2 p.1 p.2‖ :=
  (congrArg norm (polar_seed_zero c p)).trans (Grid.norm_unit _ _)

omit [DiscreteTopology D] in
theorem norm_polar_seed_one (c : finPairs F D L) (p : ℕ × L) :
    ‖(rowQuadratic F D L).polar (seed F D L ⟨p, 1⟩) c‖ = ‖c.val.2.1 p.1 p.2‖ :=
  (congrArg norm (polar_seed_one c p)).trans (Grid.norm_unit _ _)

omit [TrivialNorm F] [DiscreteTopology L] in
/-- On a compact set of finitely supported families, all but finitely many entries of a fixed row
are uniformly small. -/
theorem row_small_cofinite {E : Type} [TopologicalSpace E] {g : E → Rows F L} (hg : Continuous g)
    (hf : ∀ x, g x ∈ finRows F L) {C : Set E} (hC : IsCompact C) {ε : ℝ} (hε : 0 < ε) (n : ℕ) :
    ∀ᶠ m in cofinite, ∀ x ∈ C, ‖g x n m‖ < ε := by
  refine hC.induction_on (p := fun s ↦ ∀ᶠ m in cofinite, ∀ x ∈ s, ‖g x n m‖ < ε)
    (.of_forall fun _ _ h ↦ h.elim)
    (fun s t hst ht ↦ ht.mono fun m hm x hx ↦ hm x (hst hx))
    (fun s t hs ht ↦ (hs.and ht).mono fun m hm x hx ↦ hx.elim (hm.1 x) (hm.2 x)) fun x _ ↦ ?_
  have h1 : Continuous fun y ↦ g y n := (continuous_apply n).comp hg
  refine ⟨{y | dist (g y n) (g x n) < ε}, mem_nhdsWithin_of_mem_nhds
    (h1.continuousAt.eventually (Metric.ball_mem_nhds _ hε)), ?_⟩
  have h2 : {m : L | g x n m ≠ 0}.Finite :=
    Set.Finite.subset ((hf x).image Prod.snd) fun m hm ↦ ⟨(n, m), hm, rfl⟩
  filter_upwards [h2.compl_mem_cofinite] with m hm y hy
  have hm' : g x n m = 0 := not_not.mp hm
  have h4 := (BoundedContinuousFunction.dist_coe_le_dist (f := g y n) (g := g x n) m).trans_lt hy
  rwa [hm', dist_zero_right] at h4

omit [TrivialNorm F] in
/-- On a compact set of finitely supported families, the entries of a fixed row tend to zero
uniformly. -/
theorem row_small {E : Type} [TopologicalSpace E] {g : E → Rows F ℕ} (hg : Continuous g)
    (hf : ∀ x, g x ∈ finRows F ℕ) {C : Set E} (hC : IsCompact C) {ε : ℝ} (hε : 0 < ε) (n : ℕ) :
    ∀ᶠ m in atTop, ∀ x ∈ C, ‖g x n m‖ < ε :=
  Nat.cofinite_eq_atTop ▸ row_small_cofinite hg hf hC hε n

end

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  {D L : Type} [TopologicalSpace D] [DiscreteTopology D] [TopologicalSpace L] [DiscreteTopology L]
  [Countable D] [Countable L] {K : Type} [Countable K] {k₀ : K} {refl : K → Prop}

omit [Countable D] [Countable L] in
omit [Countable F] [CompleteSpace F] [DiscreteTopology D] [Countable K] in
theorem seedPoint_snd_fst (S : RowSkeleton F D L K k₀) (i : Σ _ : ℕ × L, Fin 3) :
    ((seedPoint S refl i).val.1 k₀).2 = seed F D L i := by
  rw [seedPoint_fst]

omit [Countable D] [Countable L] in
omit [Countable F] [CompleteSpace F] [DiscreteTopology D] [Countable K] in
theorem tendsto_seedPoint_row (S : RowSkeleton F D L K k₀) {ι : Type} {l : Filter ι}
    {p : ι → ℕ × L} (h : Tendsto (fun i ↦ (p i).1) l atTop) (j : Fin 3) :
    Tendsto (fun i ↦ seedPoint S refl ⟨p i, j⟩) l (𝓝 origin) :=
  tendsto_seedPoint (tendsto_seed h j) fun _ ↦ rfl

omit [Countable D] [Countable L] in
/-- If the rows are finite, then the homeomorphism group is a topological group in the
compact-open topology. -/
theorem compactOpen_row [Finite L] [Nonempty L] (S : RowSkeleton F D L K k₀)
    (hc : Compatible (rowQuadratic F D L) refl k₀) (ha : Anchored S refl)
    (hr : ∀ k, ¬ refl k) : CompactOpenHomeoGroup (Sharp S refl) := by
  have hC (j : Fin 3) : IsCompact (⋃ l : L, insert origin
      (range fun n : ℕ ↦ seedPoint S refl ⟨(n, l), j⟩)) :=
    isCompact_iUnion fun l ↦
      (tendsto_seedPoint_row S (p := fun n ↦ (n, l)) tendsto_id j).isCompact_insert_range
  refine compactOpen_of_control hc ha hr polar_sub ((hC 0).union (hC 1)) (c := 2)
    fun m ε hm n ↦ ?_
  have h1 (p : ℕ × L) : ‖m.val.2.2 p.1 p.2‖ ≤ ε := by
    have := hm _ (.inl (mem_iUnion.mpr ⟨p.2, .inr ⟨p.1, rfl⟩⟩))
    rwa [seedPoint_snd_fst, polar_symm, norm_polar_seed_zero] at this
  have h2 (p : ℕ × L) : ‖m.val.2.1 p.1 p.2‖ ≤ ε := by
    have := hm _ (.inr (mem_iUnion.mpr ⟨p.2, .inr ⟨p.1, rfl⟩⟩))
    rwa [seedPoint_snd_fst, polar_symm, norm_polar_seed_one] at this
  have h0 : 0 ≤ ε := (norm_nonneg _).trans (h1 (0, Classical.arbitrary L))
  refine (BoundedContinuousFunction.norm_le (by positivity)).mpr fun p ↦ ?_
  change ‖((rowQuadratic F D L).polar m n).val p‖ ≤ _
  rw [polar_apply, two_mul]
  exact (norm_add_le _ _).trans (add_le_add ((Base.norm_mul_le_left _ _).trans (h2 p))
    ((Base.norm_mul_le_left _ _).trans (h1 p)))

omit [Countable D] [Countable L] in
omit [Countable F] [CompleteSpace F] [Countable K] in
omit [DiscreteTopology D] in
/-- If the rows are infinite, then the homeomorphism group is not a topological group in the
compact-open topology. -/
theorem not_compactOpen_row [Infinite L] (S : RowSkeleton F D L K k₀)
    (hc : Compatible (rowQuadratic F D L) refl k₀) : ¬ CompactOpenHomeoGroup (Sharp S refl) := by
  have hl : Tendsto (fun p : ℕ × L ↦ p.1) ((atTop : Filter ℕ).curry cofinite) atTop :=
    tendsto_fst.mono_left curry_le_prod
  have hsnd : Continuous fun a : finPairs F D L ↦ a.val.2 :=
    continuous_snd.comp continuous_subtypeVal
  have hne : ((atTop : Filter ℕ).curry (cofinite : Filter L)).NeBot := ⟨fun h ↦ by
    have h1 : ∀ᶠ _ in (atTop : Filter ℕ).curry (cofinite : Filter L), False := by
      rw [h]
      exact eventually_bot
    rw [eventually_curry_iff] at h1
    exact h1.exists.elim fun _ h2 ↦ h2.exists.elim fun _ h3 ↦ h3⟩
  refine not_compactOpen hc (l := (atTop : Filter ℕ).curry cofinite)
    (s := fun p ↦ seedPoint S refl ⟨p, 0⟩) (t := fun p ↦ seedPoint S refl ⟨p, 1⟩)
    (fun _ ↦ seedPoint_mem _) (fun _ ↦ seedPoint_mem _) (tendsto_seedPoint_row S hl 0)
    (tendsto_seedPoint_row S hl 1) (fun C hC ε hε ↦ ?_) (fun C hC ε hε ↦ ?_) fun p ↦ ?_
  · rw [eventually_curry_iff]
    refine .of_forall fun n ↦ ?_
    filter_upwards [row_small_cofinite (continuous_snd.comp hsnd)
      (fun a ↦ (mem_finPairs.mp a.property).2) hC hε n] with m hm c hcC
    rw [seedPoint_snd_fst, norm_polar_seed_zero]
    exact hm c hcC
  · rw [eventually_curry_iff]
    refine .of_forall fun n ↦ ?_
    filter_upwards [row_small_cofinite (continuous_fst.comp hsnd)
      (fun a ↦ (mem_finPairs.mp a.property).1) hC hε n] with m hm c hcC
    rw [seedPoint_snd_fst, norm_polar_seed_one]
    exact hm c hcC
  · rw [seedPoint_snd_fst, seedPoint_snd_fst, norm_polar_seed_zero]
    change 1 ≤ ‖Rows.unit p (Base.upTo 1) p.1 p.2‖
    rw [Rows.unit_self, norm_unit_one]

omit [Countable D] [Countable L] in
/-- Without reflections the graph carries no topological group structure. -/
theorem not_admits_row [Nonempty L] (S : RowSkeleton F D L K k₀)
    (hc : Compatible (rowQuadratic F D L) refl k₀) (ha : Anchored S refl)
    (hr : ∀ k, ¬ refl k) : ¬ AdmitsTopologicalGroupStructure (Sharp S refl) := by
  let l₀ : L := Classical.arbitrary L
  refine not_admitsTopologicalGroup hc ha hr
    (tendsto_seedPoint_row S (p := fun n ↦ (n, l₀)) tendsto_id 0)
    (tendsto_seedPoint_row S (p := fun n ↦ (n, l₀)) tendsto_id 1) fun h ↦ ?_
  have hzero (p : ℕ × L) (j : Fin 3) : (seedPoint S refl ⟨p, j⟩).val.2 = 0 := by
    rw [seedPoint_snd, add_neg_cancel]
  have h1 := ((continuous_norm.comp (continuous_snd.comp continuous_subtypeVal)).tendsto
    (origin : Sharp S refl)).comp h
  have h2 : (norm ∘ Prod.snd ∘ Subtype.val) (origin : Sharp S refl) = 0 := by
    rw [comp_apply, comp_apply, origin_val]
    exact norm_zero
  rw [h2] at h1
  have h3 (n : ℕ) : 1 ≤ ((norm ∘ Prod.snd ∘ Subtype.val) ∘ fun n : ℕ ↦
      act (seedPoint S refl ⟨(n, l₀), 0⟩) (seedPoint S refl ⟨(n, l₀), 1⟩)) n := by
    rw [comp_apply, comp_apply, comp_apply, act_snd hc, hzero, hzero, smul_zero, zero_add,
      add_zero, seedPoint_snd_fst, seedPoint_snd_fst, norm_polar_seed_zero]
    change 1 ≤ ‖Rows.unit (n, l₀) (Base.upTo 1) (n, l₀).1 (n, l₀).2‖
    rw [Rows.unit_self, norm_unit_one]
  have := ge_of_tendsto' h1 h3
  norm_num at this

end TopologyByExample.SharpGraphs
