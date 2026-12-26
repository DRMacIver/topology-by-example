/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SharpAlgebra
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.SetTheory.Cardinal.Finsupp
import TopologyByExample.Theorems.SparseTwin022

/-!
# Bounded families in the base space

For a discrete index set `D` we consider all families indexed by `D` with values in the base space,
with the supremum norm. The space is contractible by a uniform cutting process, its cardinality is
at most the continuum for countable `D`, and it is not separable if `D` is infinite. We also
consider the subspace of families with finite support.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace BoundedContinuousFunction unitInterval Cardinal

namespace TopologyByExample.SharpGraphs

/-- A topological group in which every point can be cut down continuously to zero is path
connected. -/
theorem pathConnected_of_cut {E : Type} [TopologicalSpace E] [Zero E] (c : I → E → E)
    (h : ∀ x, Continuous fun t ↦ c t x) (h0 : ∀ x, c 0 x = 0) (h1 : ∀ x, c 1 x = x) :
    PathConnectedSpace E := by
  have key (x : E) : Joined 0 x := ⟨⟨⟨fun t ↦ c t x, h x⟩, h0 x, h1 x⟩⟩
  exact ⟨⟨0⟩, fun x y ↦ (key x).symm.trans (key y)⟩

variable {F : Type} [NormedField F] [TrivialNorm F]

/-- Multiplication by a fixed element is continuous. -/
theorem Base.continuous_mul_left (r : Base F) : Continuous fun s ↦ Base.mul r s := by
  refine Metric.continuous_iff.mpr fun s ε hε ↦ ⟨ε, hε, fun t ht ↦ ?_⟩
  rw [dist_eq_norm, ← _root_.map_sub]
  rw [dist_eq_norm] at ht
  exact (Base.norm_mul_le_right _ _).trans_lt ht

theorem Base.continuous_mul_right (r : Base F) : Continuous fun s ↦ Base.mul s r :=
  (Base.continuous_mul_left r).congr fun s ↦ Base.mul_comm r s

/-- Families in the base space with the supremum norm. -/
abbrev Grid (F D : Type) [NormedField F] [TopologicalSpace D] : Type := D →ᵇ Base F

section

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

/-- Every family in the base space is bounded. -/
noncomputable def Grid.ofFun (f : D → Base F) : Grid F D :=
  BoundedContinuousFunction.ofNormedAddCommGroupDiscrete f 1 fun _ ↦ Base.norm_le_one _

@[simp] theorem Grid.ofFun_apply (f : D → Base F) (d : D) : Grid.ofFun f d = f d := rfl

/-- The family cut down to a part of the interval. -/
noncomputable def Grid.cut (t : I) (f : Grid F D) : Grid F D :=
  Grid.ofFun fun d ↦ Base.mul (Base.upTo t) (f d)

theorem Grid.cut_zero (f : Grid F D) : Grid.cut 0 f = 0 := by
  ext1 d
  simp [Grid.cut, Base.upTo_zero]

theorem Grid.cut_one (f : Grid F D) : Grid.cut 1 f = f := by
  ext1 d
  simp [Grid.cut, Base.one_mul]

theorem Grid.cut_apply_eq_zero (t : I) {f : Grid F D} {d : D} (h : f d = 0) :
    Grid.cut t f d = 0 := by
  simp [Grid.cut, h]

theorem Grid.continuous_cut (f : Grid F D) : Continuous fun t ↦ Grid.cut t f := by
  refine Metric.continuous_iff.mpr fun s ε hε ↦ ⟨ε, hε, fun t ht ↦ ?_⟩
  refine lt_of_le_of_lt ?_ ht
  rw [dist_eq_norm]
  refine (BoundedContinuousFunction.norm_le dist_nonneg).mpr fun d ↦ ?_
  change ‖Base.mul (Base.upTo t) (f d) - Base.mul (Base.upTo s) (f d)‖ ≤ _
  rw [← LinearMap.sub_apply, ← _root_.map_sub]
  refine (Base.norm_mul_le_left _ _).trans ?_
  rw [Base.norm_upTo_sub t.property s.property]
  exact le_rfl

instance : PathConnectedSpace (Grid F D) :=
  pathConnected_of_cut Grid.cut Grid.continuous_cut Grid.cut_zero Grid.cut_one

/-- The family with a single entry. -/
noncomputable def Grid.unit (d : D) (r : Base F) : Grid F D := by
  classical exact Grid.ofFun (Pi.single d r)

@[simp] theorem Grid.unit_self (d : D) (r : Base F) : Grid.unit d r d = r := by
  classical exact Pi.single_eq_same (M := fun _ : D ↦ Base F) d r

theorem Grid.unit_of_ne {d e : D} (h : e ≠ d) (r : Base F) : Grid.unit d r e = 0 := by
  classical exact Pi.single_eq_of_ne (M := fun _ : D ↦ Base F) h r

theorem Grid.unit_sub (d : D) (r s : Base F) :
    Grid.unit d (r - s) = Grid.unit d r - Grid.unit d s := by
  ext1 e
  by_cases h : e = d
  · subst h
    simp
  · simp [Grid.unit_of_ne h]

theorem Grid.norm_unit (d : D) (r : Base F) : ‖Grid.unit d r‖ = ‖r‖ := by
  refine le_antisymm ((BoundedContinuousFunction.norm_le (norm_nonneg _)).mpr fun e ↦ ?_) ?_
  · by_cases h : e = d
    · rw [h, Grid.unit_self]
    · rw [Grid.unit_of_ne h, norm_zero]
      exact norm_nonneg _
  · simpa using (Grid.unit d r).norm_coe_le_norm d

theorem Grid.continuous_unit (d : D) : Continuous fun r : Base F ↦ Grid.unit d r := by
  refine Metric.continuous_iff.mpr fun s ε hε ↦ ⟨ε, hε, fun t ht ↦ ?_⟩
  rwa [dist_eq_norm, ← Grid.unit_sub, Grid.norm_unit, ← dist_eq_norm]

variable (F D) in
/-- The families with finite support. -/
def finSupp : Submodule F (Grid F D) where
  carrier := {f | {d | f d ≠ 0}.Finite}
  zero_mem' := by simp
  add_mem' := fun {f g} hf hg ↦ (hf.union hg).subset fun d hd ↦ by
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hd (by simp [h.1, h.2])
  smul_mem' := fun c f hf ↦ hf.subset fun d hd h ↦ hd (by simp [h])

omit [TrivialNorm F] [DiscreteTopology D] in
theorem mem_finSupp {f : Grid F D} : f ∈ finSupp F D ↔ {d | f d ≠ 0}.Finite := Iff.rfl

theorem Grid.unit_mem (d : D) (r : Base F) : Grid.unit d r ∈ finSupp F D :=
  (finite_singleton d).subset fun e he ↦ by
    by_contra h
    exact he (Grid.unit_of_ne h r)

instance : PathConnectedSpace (finSupp F D) :=
  pathConnected_of_cut
    (fun t f ↦ ⟨Grid.cut t f.val, f.property.subset fun _ hd h ↦
      hd (Grid.cut_apply_eq_zero t h)⟩)
    (fun f ↦ (Grid.continuous_cut f.val).subtype_mk _)
    (fun f ↦ Subtype.ext (Grid.cut_zero f.val)) (fun f ↦ Subtype.ext (Grid.cut_one f.val))

/-- A family with finite support is the sum of its entries. -/
theorem Grid.eq_sum_unit {f : Grid F D} {s : Finset D} (hs : ∀ d, d ∉ s → f d = 0) :
    f = ∑ d ∈ s, Grid.unit d (f d) := by
  classical
  ext1 e
  rw [_root_.sum_apply]
  by_cases h : e ∈ s
  · rw [Finset.sum_eq_single_of_mem e h fun d _ hd ↦ Grid.unit_of_ne hd.symm _, Grid.unit_self]
  · rw [hs e h, Finset.sum_eq_zero fun d hd ↦ Grid.unit_of_ne (ne_of_mem_of_not_mem hd h).symm _]

omit [TrivialNorm F] in
/-- A space whose points are finite sums of values of countably many continuous maps from the base
space is separable. -/
theorem separable_of_sums [Countable F] {E D : Type} [TopologicalSpace E] [AddCommMonoid E]
    [ContinuousAdd E] [Countable D] (u : D → Base F → E) (hu : ∀ d, Continuous (u d))
    (h : ∀ x, ∃ (s : Finset D) (r : D → Base F), x = ∑ d ∈ s, u d (r d)) : SeparableSpace E := by
  have h1 : IsSeparable (⋃ s : Finset D, range fun r : D → Base F ↦ ∑ d ∈ s, u d (r d)) :=
    .iUnion fun s ↦ isSeparable_range
      (continuous_finsetSum _ fun d _ ↦ (hu d).comp (continuous_apply d))
  refine isSeparable_univ_iff.mp (h1.mono fun x _ ↦ ?_)
  obtain ⟨s, r, hx⟩ := h x
  exact mem_iUnion.mpr ⟨s, r, hx.symm⟩

instance [Countable F] [Countable D] : SeparableSpace (finSupp F D) := by
  refine separable_of_sums (fun d r ↦ ⟨Grid.unit d r, Grid.unit_mem d r⟩)
    (fun d ↦ (Grid.continuous_unit d).subtype_mk _) fun x ↦ ?_
  refine ⟨x.property.toFinset, x.val, Subtype.ext ?_⟩
  rw [AddSubmonoidClass.coe_finsetSum]
  exact Grid.eq_sum_unit fun d hd ↦ by
    by_contra h
    exact hd (x.property.mem_toFinset.mpr h)

instance [Countable F] [Finite D] : SeparableSpace (Grid F D) := by
  have := Fintype.ofFinite D
  exact separable_of_sums Grid.unit Grid.continuous_unit fun x ↦
    ⟨Finset.univ, x, Grid.eq_sum_unit fun d hd ↦ (hd (Finset.mem_univ d)).elim⟩

omit [TrivialNorm F] in
/-- There are at most continuum many elements of the base space. -/
theorem mk_base_le_continuum [Countable F] : #(Base F) ≤ 𝔠 :=
  cardinal_mk_le_continuum_of_secondCountable_t0

omit [DiscreteTopology D] in
omit [TrivialNorm F] in
theorem mk_grid_le [Countable F] [Countable D] : #(Grid F D) ≤ 𝔠 := by
  have h : Injective fun f : Grid F D ↦ (f : D → Base F) := DFunLike.coe_injective
  refine (mk_le_of_injective h).trans ?_
  rw [mk_pi, prod_const, lift_id, lift_id]
  exact (power_le_power_right mk_base_le_continuum).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le)

/-- For an infinite index set the space of all families is not separable. -/
theorem not_separableSpace_grid [Infinite D] : ¬ SeparableSpace (Grid F D) := by
  classical
  intro hs
  let j := Infinite.natEmbedding D
  let χ (s : Set ℕ) : Grid F D := Grid.ofFun fun d ↦ if d ∈ j '' s then Base.upTo 1 else 0
  have h1 : ‖(Base.upTo 1 : Base F)‖ = 1 := Base.norm_upTo (right_mem_Icc.mpr zero_le_one)
  have hχ {s t : Set ℕ} (h : s ≠ t) : 1 ≤ dist (χ s) (χ t) := by
    have aux {s t : Set ℕ} {n : ℕ} (hn : n ∈ s) (hn' : n ∉ t) : 1 ≤ dist (χ s) (χ t) := by
      refine le_trans (le_of_eq ?_) (BoundedContinuousFunction.dist_coe_le_dist (j n))
      simp only [χ, Grid.ofFun_apply, j.injective.mem_set_image, hn, hn', ite_true, ite_false,
        dist_zero_right, h1]
    obtain ⟨n, hn⟩ := Set.symmDiff_nonempty.mpr h
    rcases hn with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact aux h1 h2
    · rw [dist_comm]
      exact aux h1 h2
  obtain ⟨c, hc, hd⟩ := exists_countable_dense (Grid F D)
  choose g hg hgd using fun s ↦ hd.exists_dist_lt (χ s) (half_pos one_pos)
  have hi : Injective fun s ↦ (⟨g s, hg s⟩ : c) := by
    intro s t hst
    by_contra hne
    have e : g s = g t := congrArg Subtype.val hst
    have h2 := dist_triangle_right (χ s) (χ t) (g s)
    have h3 := hgd s
    have h4 := hgd t
    rw [← e] at h4
    linarith [hχ hne]
  have : Countable c := hc.to_subtype
  have h3 : Countable (Set ℕ) := hi.countable
  obtain ⟨f, hf⟩ := h3.exists_injective_nat
  exact Function.cantor_injective f hf

end

end TopologyByExample.SharpGraphs
