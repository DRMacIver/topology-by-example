/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.Darboux
public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Irreducible
import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Sequences
public import Mathlib.Topology.Sober
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.General.Bundle09`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.SmallSetLTwo
section _Consolidated_001

/-!
# `ℓ²(ω₁)` with the small sets closed

The space `TopologyByExample.SmallSetLTwo`.

Let `L = ℓ²(ω₁)` and call a set of `L` *small* if it is norm-closed and all its points are
supported in one countable set of coordinates. The small sets together with `L` are the closed
sets of a topology on `L`, coarser than the norm topology.

* Points are small, so the space is T₁; two nonempty open sets meet, since the union of two small
  sets is small and misses every basis vector on a fresh coordinate. So the whole space is
  irreducible, and being T₁ with more than one point it has no generic point: it is not sober.
* Every open set `U` is path-connected: if `x, y ∈ U` and the complement of `U` is supported in
  the countable set `S`, choose a coordinate `α` outside `S` and the supports of `x` and `y`. The
  polygon `x → x + e_α → y + e_α → y` is norm-continuous, and all its points other than `x` and `y`
  have nonzero `α`-coordinate, so they lie in `U`. Hence the space is locally path-connected.
* Compact sets are closed. A compact set `K` is supported in a countable set: otherwise there are
  `ε > 0` and points `k n ∈ K` with coordinates `α n` such that `ε < |k n (α n)|` and `α n` lies
  outside the supports of the earlier points; these are `ε`-separated in norm, and their tails are
  small sets with empty intersection, contradicting compactness. Similarly, if `k n → y` in norm
  with `k n ∈ K` and `y ∉ K`, the tails of the sequence together with `y` are small sets whose
  intersection misses `K`; so `K` is norm-closed, and hence small.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace SmallSetLTwo

/-- The Hilbert space `ℓ²(ω₁)`. -/
abbrev L : Type := lp (fun _ : OmegaOne ↦ ℝ) 2

/-- The support of a vector of `ℓ²(ω₁)`. -/
def supp (x : L) : Set OmegaOne := {i | x i ≠ 0}

/-- Every vector of `ℓ²(ω₁)` has countable support. -/
theorem supp_countable (x : L) : (supp x).Countable := by
  have h := (memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)).mp (lp.memℓp x)
  refine h.countable_support.mono fun i hi ↦ ?_
  rw [Function.mem_support]
  have : x i ≠ 0 := hi
  positivity

/-- The union of the supports of the points of a set. -/
def suppSet (F : Set L) : Set OmegaOne := ⋃ x ∈ F, supp x

/-- A set is *small* if it is norm-closed and supported in a countable set of coordinates. -/
def Small (F : Set L) : Prop := IsClosed F ∧ (suppSet F).Countable

/-- A closed subset of a small set is small. -/
theorem small_mono {F G : Set L} (hG : Small G) (hFG : F ⊆ G) (hF : IsClosed F) : Small F :=
  ⟨hF, hG.2.mono (biUnion_subset_biUnion_left hFG)⟩

/-- A coordinate outside a countable set. -/
theorem exists_notMem {S : Set OmegaOne} (hS : S.Countable) : ∃ α, α ∉ S := by
  by_contra h
  push Not at h
  have : (univ : Set OmegaOne).Countable := by rwa [eq_univ_of_forall h] at hS
  exact not_countable (α := OmegaOne) (countable_univ_iff.mp this)

/-- A point of a small set vanishes on every coordinate outside its support set. -/
theorem apply_eq_zero {F : Set L} {x : L} (hx : x ∈ F) {α : OmegaOne} (hα : α ∉ suppSet F) :
    x α = 0 := by
  by_contra h
  exact hα (mem_biUnion hx h)

/-- The basis vector at a coordinate. -/
noncomputable def e (α : OmegaOne) : L := lp.single 2 α 1

/-- The basis vector at `α` has `α`-coordinate `1`. -/
theorem e_apply_self (α : OmegaOne) : e α α = 1 := lp.single_apply_self 2 α 1

end SmallSetLTwo

/-- `ℓ²(ω₁)` with the topology whose closed sets are the small sets and the whole space. -/
def SmallSetLTwo : Type := SmallSetLTwo.L

namespace SmallSetLTwo

/-- The topology on `ℓ²(ω₁)` whose closed sets are the small sets and the whole space. -/
@[instance_reducible] def tau : TopologicalSpace L :=
  TopologicalSpace.ofClosed {F : Set L | F = univ ∨ Small F}
    (Or.inr ⟨isClosed_empty, by rw [suppSet, biUnion_empty]; exact countable_empty⟩)
    (fun A hA ↦ by
      by_cases h : ∃ F ∈ A, Small F
      · obtain ⟨F, hFA, hF⟩ := h
        refine Or.inr (small_mono hF (sInter_subset_of_mem hFA) (isClosed_sInter fun G hG ↦ ?_))
        rcases hA hG with rfl | hG
        · exact isClosed_univ
        · exact hG.1
      · push Not at h
        refine Or.inl (sInter_eq_univ.mpr fun G hG ↦ ?_)
        rcases hA hG with rfl | hG'
        · rfl
        · exact (h G hG hG').elim)
    (fun F hF G hG ↦ by
      rcases hF with rfl | hF
      · exact Or.inl (univ_union G)
      rcases hG with rfl | hG
      · exact Or.inl (union_univ F)
      refine Or.inr ⟨hF.1.union hG.1, ?_⟩
      change (⋃ x ∈ F ∪ G, supp x).Countable
      rw [biUnion_union]
      exact hF.2.union hG.2)

/-- The topology whose closed sets are the small sets and the whole space. -/
instance : TopologicalSpace SmallSetLTwo := tau

/-- The identity from `ℓ²(ω₁)` to `SmallSetLTwo`. -/
def toSpace (x : L) : SmallSetLTwo := x

/-- The identity from `SmallSetLTwo` to `ℓ²(ω₁)`. -/
def ofSpace (x : SmallSetLTwo) : L := x

/-- The space is nonempty. -/
instance : Nonempty SmallSetLTwo := ⟨toSpace 0⟩

/-- The closed sets of `SmallSetLTwo`. -/
theorem isClosed_iff {F : Set SmallSetLTwo} : IsClosed F ↔ F = univ ∨ Small (toSpace ⁻¹' F) := by
  rw [← isOpen_compl_iff]
  change Fᶜᶜ ∈ {F : Set L | F = univ ∨ Small F} ↔ _
  rw [compl_compl]
  rfl

/-- The identity from the norm topology is continuous. -/
theorem continuous_toSpace : Continuous toSpace := by
  refine continuous_iff_isClosed.mpr fun F hF ↦ ?_
  rcases isClosed_iff.mp hF with rfl | hF
  · exact isClosed_univ
  · exact hF.1

/-- `SmallSetLTwo` is T₁. -/
instance : T1Space SmallSetLTwo := ⟨fun x ↦ isClosed_iff.mpr <| Or.inr
  ⟨isClosed_singleton (x := ofSpace x), by
    change (⋃ y ∈ ({ofSpace x} : Set L), supp y).Countable
    rw [biUnion_singleton]
    exact supp_countable _⟩⟩

/-- An open set's complement is small unless the set is empty. -/
theorem small_compl {U : Set SmallSetLTwo} (hU : IsOpen U) (hne : U.Nonempty) :
    Small (toSpace ⁻¹' Uᶜ) := by
  rcases isClosed_iff.mp hU.isClosed_compl with h | h
  · obtain ⟨x, hx⟩ := hne
    exact ((compl_eq_univ_sdiff U ▸ h ▸ mem_univ x : x ∈ univ \ U).2 hx).elim
  · exact h

/-- A point with nonzero coordinate outside the support of the complement of an open set lies in
the open set. -/
theorem mem_of_apply_ne_zero {U : Set SmallSetLTwo} {α : OmegaOne}
    (hα : α ∉ suppSet (toSpace ⁻¹' Uᶜ)) {x : L} (hx : x α ≠ 0) : toSpace x ∈ U := by
  by_contra h
  exact hx (apply_eq_zero (F := toSpace ⁻¹' Uᶜ) h hα)

/-! ### Not sober -/

/-- The whole space is irreducible. -/
theorem isPreirreducible_univ : IsPreirreducible (univ : Set SmallSetLTwo) := by
  intro u v hu hv hun hvn
  rw [univ_inter] at hun hvn
  have hus := small_compl hu hun
  have hvs := small_compl hv hvn
  obtain ⟨α, hα⟩ := exists_notMem (hus.2.union hvs.2)
  have h1 : e α α ≠ 0 := by rw [e_apply_self]; exact one_ne_zero
  exact ⟨toSpace (e α), mem_univ _, mem_of_apply_ne_zero (fun h ↦ hα (Or.inl h)) h1,
    mem_of_apply_ne_zero (fun h ↦ hα (Or.inr h)) h1⟩

/-- `SmallSetLTwo` is not sober. -/
theorem not_soberSpace : ¬SoberSpace SmallSetLTwo := by
  intro h
  obtain ⟨x, hx⟩ := QuasiSober.sober ⟨⟨toSpace 0, mem_univ _⟩, isPreirreducible_univ⟩ isClosed_univ
  have hx' : ({x} : Set SmallSetLTwo) = univ := by
    have := hx.def
    rwa [closure_singleton] at this
  obtain ⟨α⟩ : Nonempty OmegaOne := ⟨⊥⟩
  have h0 : toSpace 0 = x := mem_singleton_iff.mp (hx'.symm ▸ mem_univ (toSpace 0))
  have h1 : toSpace (e α) = x := mem_singleton_iff.mp (hx'.symm ▸ mem_univ (toSpace (e α)))
  have : e α = 0 := h1.trans h0.symm
  have := congrArg (fun y : L ↦ y α) this
  simp [e_apply_self] at this

/-! ### Locally path-connected -/

/-- The straight path between two points of `ℓ²(ω₁)`, in `SmallSetLTwo`. -/
noncomputable def seg (a b : L) : Path (toSpace a) (toSpace b) where
  toFun t := toSpace ((1 - (t : ℝ)) • a + (t : ℝ) • b)
  continuous_toFun := continuous_toSpace.comp (by fun_prop)
  source' := by simp
  target' := by simp

/-- Coordinates of a point of a segment. -/
theorem seg_apply_coord (a b : L) (t : unitInterval) (α : OmegaOne) :
    ((1 - (t : ℝ)) • a + (t : ℝ) • b) α = (1 - (t : ℝ)) * a α + t * b α := by
  rw [lp.coeFn_add, Pi.add_apply, lp.coeFn_smul, lp.coeFn_smul]
  simp

/-- Two points of an open set are joined in it. -/
theorem joinedIn {U : Set SmallSetLTwo} (hU : IsOpen U) {x y : L} (hx : toSpace x ∈ U)
    (hy : toSpace y ∈ U) : JoinedIn U (toSpace x) (toSpace y) := by
  have hne : U.Nonempty := ⟨_, hx⟩
  obtain ⟨α, hα⟩ := exists_notMem (((small_compl hU hne).2.union (supp_countable x)).union
    (supp_countable y))
  have hαU : α ∉ suppSet (toSpace ⁻¹' Uᶜ) := fun h ↦ hα (Or.inl (Or.inl h))
  have hxα : x α = 0 := by by_contra h; exact hα (Or.inl (Or.inr h))
  have hyα : y α = 0 := by by_contra h; exact hα (Or.inr h)
  have heα := e_apply_self α
  have hadd : ∀ z : L, (z + e α) α = z α + 1 := fun z ↦ by rw [lp.coeFn_add, Pi.add_apply, heα]
  have j1 : JoinedIn U (toSpace x) (toSpace (x + e α)) := by
    refine ⟨seg x (x + e α), fun t ↦ ?_⟩
    change toSpace ((1 - (t : ℝ)) • x + (t : ℝ) • (x + e α)) ∈ U
    by_cases ht : (t : ℝ) = 0
    · have h : (1 - (t : ℝ)) • x + (t : ℝ) • (x + e α) = x := by simp [ht]
      rw [h]
      exact hx
    · refine mem_of_apply_ne_zero hαU ?_
      rw [seg_apply_coord, hadd, hxα]
      simpa using ht
  have j2 : JoinedIn U (toSpace (x + e α)) (toSpace (y + e α)) := by
    refine ⟨seg _ _, fun t ↦ ?_⟩
    change toSpace ((1 - (t : ℝ)) • (x + e α) + (t : ℝ) • (y + e α)) ∈ U
    refine mem_of_apply_ne_zero hαU ?_
    rw [seg_apply_coord, hadd, hadd, hxα, hyα]
    ring_nf
    exact one_ne_zero
  have j3 : JoinedIn U (toSpace (y + e α)) (toSpace y) := by
    refine ⟨seg (y + e α) y, fun t ↦ ?_⟩
    change toSpace ((1 - (t : ℝ)) • (y + e α) + (t : ℝ) • y) ∈ U
    by_cases ht : (t : ℝ) = 1
    · have h : (1 - (t : ℝ)) • (y + e α) + (t : ℝ) • y = y := by simp [ht]
      rw [h]
      exact hy
    · refine mem_of_apply_ne_zero hαU ?_
      rw [seg_apply_coord, hadd, hyα]
      intro h
      exact ht (by linarith)
  exact (j1.trans j2).trans j3

/-- `SmallSetLTwo` is locally path-connected: every open set is path-connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace SmallSetLTwo := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun x U hU hx ↦ ?_
  refine Filter.mem_of_superset (hU.mem_nhds hx) fun y hy ↦ ?_
  exact joinedIn (x := ofSpace x) (y := ofSpace y) hU hx hy

/-! ### KC -/

/-- If a sequence of points of a compact set `K` has all its tails closed and the tails have no
common point in `K`, we have a contradiction. -/
theorem false_of_tails {K : Set SmallSetLTwo} (hK : IsCompact K) (k : ℕ → SmallSetLTwo)
    (hkK : ∀ n, k n ∈ K)
    (T : ℕ → Set SmallSetLTwo) (hT : ∀ m, IsClosed (T m)) (hkT : ∀ m n, m ≤ n → k n ∈ T m)
    (hempty : K ∩ ⋂ m, T m = ∅) : False := by
  have := hK.inter_iInter_nonempty T hT fun u ↦ ⟨k (u.sup id), hkK _,
    mem_iInter₂.mpr fun m hm ↦ hkT m _ (Finset.le_sup (f := id) hm)⟩
  rw [hempty] at this
  exact not_nonempty_empty this

/-- A compact subset of `SmallSetLTwo` is supported in a countable set. -/
theorem suppSet_countable {K : Set SmallSetLTwo} (hK : IsCompact K) :
    (suppSet (toSpace ⁻¹' K)).Countable := by
  by_contra hunc
  let A : ℕ → Set OmegaOne := fun m ↦ {α | ∃ k ∈ toSpace ⁻¹' K, 1 / ((m : ℝ) + 1) < |k α|}
  have hsub : suppSet (toSpace ⁻¹' K) ⊆ ⋃ m, A m := by
    intro α hα
    obtain ⟨k, hk, hkα⟩ := mem_iUnion₂.mp hα
    have hpos : 0 < |k α| := abs_pos.mpr hkα
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
    exact mem_iUnion.mpr ⟨m, k, hk, hm⟩
  obtain ⟨m, hm⟩ : ∃ m, ¬(A m).Countable := by
    by_contra h
    push Not at h
    exact hunc ((countable_iUnion h).mono hsub)
  set ε : ℝ := 1 / ((m : ℝ) + 1) with hε
  have hεpos : 0 < ε := by positivity
  have step : ∀ S : Set OmegaOne, S.Countable →
      ∃ k : L, toSpace k ∈ K ∧ ∃ α, α ∉ S ∧ ε < |k α| := by
    intro S hS
    obtain ⟨α, hαA, hαS⟩ := nonempty_of_not_subset fun h ↦ hm (hS.mono h)
    obtain ⟨k, hk, hkα⟩ := hαA
    exact ⟨k, hk, α, hαS, hkα⟩
  choose kk hkK α hαS hαk using step
  let c : ℕ → {S : Set OmegaOne // S.Countable} := fun n ↦ Nat.rec ⟨∅, countable_empty⟩
    (fun _ S ↦ ⟨S.val ∪ supp (kk S.val S.property), S.property.union (supp_countable _)⟩) n
  let k : ℕ → L := fun n ↦ kk (c n).val (c n).property
  have hmono : Monotone fun n ↦ (c n).val :=
    monotone_nat_of_le_succ fun n ↦ subset_union_left
  have hsupp : ∀ j n, j < n → supp (k j) ⊆ (c n).val := fun j n hjn ↦
    (subset_union_right : supp (k j) ⊆ (c (j + 1)).val).trans (hmono hjn)
  have hsep : ∀ j n, j < n → ε ≤ dist (k n) (k j) := by
    intro j n hjn
    set a := α (c n).val (c n).property
    have hja : k j a = 0 := by
      by_contra h
      exact hαS (c n).val (c n).property (hsupp j n hjn h)
    have h1 : ε < |k n a| := hαk _ _
    have h2 : ‖(k n - k j) a‖ ≤ ‖k n - k j‖ := lp.norm_apply_le_norm (by norm_num) _ a
    rw [lp.coeFn_sub, Pi.sub_apply, hja, sub_zero, Real.norm_eq_abs] at h2
    rw [dist_eq_norm]
    linarith
  have hsep' : ∀ i j, i ≠ j → ε ≤ dist (k i) (k j) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · rw [dist_comm]; exact hsep i j h
    · exact hsep j i h
  let T : ℕ → Set SmallSetLTwo := fun m ↦ ofSpace ⁻¹' range fun i ↦ k (i + m)
  have hT : ∀ m, IsClosed (T m) := by
    intro m
    refine isClosed_iff.mpr (Or.inr ⟨?_, ?_⟩)
    · change IsClosed (range fun i ↦ k (i + m))
      refine Metric.isClosed_of_pairwise_le_dist hεpos ?_
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      exact hsep' _ _ fun h ↦ hne (by simp only [h])
    · change (⋃ x ∈ range fun i ↦ k (i + m), supp x).Countable
      rw [biUnion_range]
      exact countable_iUnion fun i ↦ supp_countable _
  refine false_of_tails hK (fun n ↦ toSpace (k n)) (fun n ↦ hkK _ _) T hT
    (fun m n hmn ↦ ⟨n - m, by simp only [Nat.sub_add_cancel hmn]; rfl⟩) ?_
  refine eq_empty_of_forall_notMem fun z ⟨_, hz⟩ ↦ ?_
  obtain ⟨i, hi⟩ := mem_iInter.mp hz 0
  obtain ⟨j, hj⟩ := mem_iInter.mp hz (i + 1)
  have hij : k (i + 0) = k (j + (i + 1)) := hi.trans hj.symm
  have := hsep' (i + 0) (j + (i + 1)) (by omega)
  rw [hij, dist_self] at this
  linarith

/-- A compact subset of `SmallSetLTwo` is norm-closed. -/
theorem isClosed_preimage {K : Set SmallSetLTwo} (hK : IsCompact K) : IsClosed (toSpace ⁻¹' K) := by
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  by_contra hyK
  obtain ⟨k, hkK, hky⟩ := mem_closure_iff_seq_limit.mp hy
  let T : ℕ → Set SmallSetLTwo := fun m ↦ ofSpace ⁻¹' insert y (range fun i ↦ k (i + m))
  have hT : ∀ m, IsClosed (T m) := by
    intro m
    refine isClosed_iff.mpr (Or.inr ⟨?_, ?_⟩)
    · change IsClosed (insert y (range fun i ↦ k (i + m)))
      exact ((hky.comp (tendsto_add_atTop_nat m)).isCompact_insert_range).isClosed
    · change (⋃ x ∈ insert y (range fun i ↦ k (i + m)), supp x).Countable
      rw [biUnion_insert, biUnion_range]
      exact (supp_countable y).union (countable_iUnion fun i ↦ supp_countable _)
  refine false_of_tails hK (fun n ↦ toSpace (k n)) hkK T hT
    (fun m n hmn ↦ Or.inr ⟨n - m, by simp only [Nat.sub_add_cancel hmn]; rfl⟩) ?_
  refine eq_empty_of_forall_notMem fun z ⟨hzK, hz⟩ ↦ ?_
  have hzy : ofSpace z ≠ y := fun h ↦ hyK (h ▸ hzK)
  have hpos : 0 < dist (ofSpace z) y := dist_pos.mpr hzy
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.mp hky) _ hpos
  rcases mem_iInter.mp hz N with h | ⟨i, hi⟩
  · exact hzy h
  · have := hN (i + N) (by omega)
    rw [show k (i + N) = ofSpace z from hi] at this
    exact lt_irrefl _ this

/-- `SmallSetLTwo` is KC: compact sets are closed. -/
theorem kcSpace : KCSpace SmallSetLTwo :=
  ⟨fun _ hK ↦ isClosed_iff.mpr (Or.inr ⟨isClosed_preimage hK, suppSet_countable hK⟩)⟩

end SmallSetLTwo

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SparseSpikes
section _Consolidated_002

/-!
# The real line refined by thin spikes

A set `N` of reals is thin at `p` when `N ∩ (p - r, p + r)` has outer measure `o(r)`. A spike at
`p` is a real function vanishing at `p`, continuous at every other point, whose nonzero set is thin
at `p`. We give the reals the initial topology of the identity and all spikes.

* The evaluation in the power of the reals indexed by the identity and the spikes is a closed
  embedding: at a limit point with first coordinate `a`, every coordinate continuous at `a` is
  forced, and a spike `f` at `a` factors as `|t - a| * g t` with `g` another spike at `a`, so it is
  forced to vanish. Hence the space is realcompact.
* Every compact set is finite: an infinite compact set contains points whose usual coordinates
  converge fast to some `p`, and a spike at `p` equal to `1` at them has no cluster value.
* The space is connected: a basic neighbourhood of a point is a usual neighbourhood minus a set
  thin at the point. For a clopen partition into `A` and `B`, the outer measure of `B ∩ [a, t]`
  has derivative the indicator of `B` everywhere, by Carathéodory additivity along intervals,
  which contradicts Darboux's theorem.

The declarations are in the namespace `TopologyByExample.SparseSpikes`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.SparseSpikes

/-- A set of reals is thin at `p` when its outer measure near `p` is little-o of the radius. -/
def Thin (p : ℝ) (N : Set ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ r, 0 < r → r < δ →
    volume (N ∩ Ioo (p - r) (p + r)) ≤ ENNReal.ofReal (ε * r)

/-- Subsets of thin sets are thin. -/
theorem thinMono {p : ℝ} {N M : Set ℝ} (hNM : N ⊆ M) (hM : Thin p M) : Thin p N := by
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := hM ε hε
  exact ⟨δ, hδ, fun r hr hrδ ↦ (measure_mono (inter_subset_inter_left _ hNM)).trans (h r hr hrδ)⟩

/-- The empty set is thin. -/
theorem thinEmpty (p : ℝ) : Thin p ∅ :=
  fun _ _ ↦ ⟨1, one_pos, fun r _ _ ↦ by simp⟩

/-- Thinness in filter form. -/
theorem thinIff {p : ℝ} {N : Set ℝ} : Thin p N ↔ ∀ ε > 0, ∀ᶠ r in 𝓝[>] (0 : ℝ),
    volume (N ∩ Ioo (p - r) (p + r)) ≤ ENNReal.ofReal (ε * r) := by
  refine forall₂_congr fun ε _ ↦ ?_
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff]
  constructor
  · rintro ⟨δ, hδ, h⟩
    refine ⟨δ, hδ, fun r hr hrpos ↦ h r hrpos ?_⟩
    rw [Real.dist_eq, sub_zero] at hr
    exact (le_abs_self r).trans_lt hr
  · rintro ⟨δ, hδ, h⟩
    refine ⟨δ, hδ, fun r hr hrδ ↦ h ?_ hr⟩
    rw [Real.dist_eq, sub_zero, abs_of_pos hr]
    exact hrδ

/-- A finite union of thin sets is thin. -/
theorem thinBiUnion {ι : Type*} {p : ℝ} (I : Finset ι) (N : ι → Set ℝ)
    (h : ∀ i ∈ I, Thin p (N i)) : Thin p (⋃ i ∈ I, N i) := by
  rw [thinIff]
  intro ε hε
  have hε' : 0 < ε / (I.card + 1) := div_pos hε (by positivity)
  have hall : ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ i ∈ I,
      volume (N i ∩ Ioo (p - r) (p + r)) ≤ ENNReal.ofReal (ε / (I.card + 1) * r) :=
    (I.eventually_all).2 fun i hi ↦ thinIff.1 (h i hi) _ hε'
  filter_upwards [hall, self_mem_nhdsWithin] with r hr hrpos
  rw [iUnion₂_inter]
  refine (measure_biUnion_finset_le I _).trans ?_
  refine (Finset.sum_le_sum hr).trans ?_
  rw [Finset.sum_const, nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul
    (Nat.cast_nonneg _)]
  refine ENNReal.ofReal_le_ofReal ?_
  have hr0 : 0 < r := hrpos
  have hc : (I.card : ℝ) * (ε / (I.card + 1)) ≤ ε := by
    rw [mul_div_assoc']
    refine (div_le_iff₀ (by positivity)).2 ?_
    nlinarith
  calc (I.card : ℝ) * (ε / (I.card + 1) * r) = (I.card * (ε / (I.card + 1))) * r := by ring
    _ ≤ ε * r := mul_le_mul_of_nonneg_right hc hr0.le

/-- A spike at some point: vanishing there, continuous elsewhere, with thin nonzero set. -/
def IsSpike (f : ℝ → ℝ) : Prop :=
  ∃ p, f p = 0 ∧ (∀ t, t ≠ p → ContinuousAt f t) ∧ Thin p {t | f t ≠ 0}

/-- The coordinates: the identity and the spikes. -/
abbrev Coord : Type := Option {f : ℝ → ℝ // IsSpike f}

/-- The function attached to a coordinate. -/
def coord : Coord → ℝ → ℝ
  | none => id
  | some f => f.val

/-- The reals refined by thin spikes. -/
@[ext] structure Sp where
  /-- The underlying real number. -/
  x : ℝ

/-- The evaluation of all coordinates. -/
def embed (a : Sp) : Coord → ℝ := fun c ↦ coord c a.x

/-- The initial topology of the coordinates. -/
instance : TopologicalSpace Sp := TopologicalSpace.induced embed inferInstance

/-- The evaluation is continuous. -/
theorem continuousEmbed : Continuous embed := continuous_induced_dom

/-- Each coordinate is continuous. -/
theorem continuousCoord (c : Coord) : Continuous fun a : Sp ↦ coord c a.x :=
  (continuous_apply c).comp continuousEmbed

/-- The usual coordinate is continuous. -/
theorem continuousX : Continuous fun a : Sp ↦ a.x := continuousCoord none

/-- The evaluation is an embedding. -/
theorem isEmbeddingEmbed : Topology.IsEmbedding embed :=
  ⟨⟨rfl⟩, fun _ _ h ↦ Sp.ext (congrFun h none)⟩

/-- The quotient of a spike at `a` by the distance to `a`. -/
noncomputable def quot (f : ℝ → ℝ) (a : ℝ) (t : ℝ) : ℝ := by
  classical
  exact if t = a then 0 else f t / |t - a|

/-- Dividing a spike at `a` by the distance to `a` gives a spike at `a`. -/
theorem quotSpike {f : ℝ → ℝ} {a : ℝ} (hc : ∀ t, t ≠ a → ContinuousAt f t)
    (hthin : Thin a {t | f t ≠ 0}) : IsSpike (quot f a) := by
  classical
  refine ⟨a, by simp [quot], fun t ht ↦ ?_, thinMono (fun t ht ↦ ?_) hthin⟩
  · have hev : (fun s ↦ f s / |s - a|) =ᶠ[𝓝 t] quot f a := by
      filter_upwards [isOpen_ne.mem_nhds ht] with s hs
      simp [quot, hs]
    refine ContinuousAt.congr ?_ hev
    exact (hc t ht).div (continuous_abs.continuousAt.comp (continuousAt_id.sub continuousAt_const))
      (abs_ne_zero.2 (sub_ne_zero.2 ht))
  · intro hf
    apply ht
    simp only [quot, mem_ofPred_eq] at ht ⊢
    split_ifs at ht with h
    · exact (ht rfl).elim
    · simp [hf] at ht

/-- A spike at `a` is the distance to `a` times its quotient. -/
theorem quotMul {f : ℝ → ℝ} {a : ℝ} (hfa : f a = 0) (t : ℝ) : f t = |t - a| * quot f a t := by
  classical
  by_cases ht : t = a
  · simp [ht, hfa, quot]
  · simp only [quot, ht, ↓reduceIte]
    rw [mul_div_cancel₀ _ (abs_ne_zero.2 (sub_ne_zero.2 ht))]

/-- The set of all evaluations is closed. -/
theorem isClosedRange : IsClosed (range embed) := by
  refine isClosed_of_closure_subset fun φ hφ ↦ ?_
  set a := φ none
  have key : ∀ c, φ c = coord c a := by
    intro c
    rcases c with _ | ⟨f, p, hfp, hcont, hthin⟩
    · rfl
    by_contra hne
    by_cases hpa : a = p
    · subst hpa
      set g : {f : ℝ → ℝ // IsSpike f} := ⟨quot f a, quotSpike hcont hthin⟩
      have hval : coord (some ⟨f, a, hfp, hcont, hthin⟩) a = 0 := hfp
      rw [hval] at hne
      set c := |φ (some ⟨f, a, hfp, hcont, hthin⟩)| / 2
      have hc : 0 < c := by positivity
      set M := |φ (some g)| + 1
      have hM : 0 < M := by positivity
      set W : Set (Coord → ℝ) := (fun ψ ↦ ψ none) ⁻¹' Metric.ball a (c / M) ∩
        (fun ψ ↦ ψ (some g)) ⁻¹' Metric.ball (φ (some g)) 1 ∩
        (fun ψ ↦ ψ (some ⟨f, a, hfp, hcont, hthin⟩)) ⁻¹'
          Metric.ball (φ (some ⟨f, a, hfp, hcont, hthin⟩)) c
      have hW : IsOpen W :=
        (((continuous_apply (none : Coord)).isOpen_preimage _ Metric.isOpen_ball).inter
          ((continuous_apply (some g)).isOpen_preimage _ Metric.isOpen_ball)).inter
          ((continuous_apply (some ⟨f, a, hfp, hcont, hthin⟩ : Coord)).isOpen_preimage _
            Metric.isOpen_ball)
      obtain ⟨_, ⟨⟨h1, h2⟩, h3⟩, ⟨b, rfl⟩⟩ := mem_closure_iff.1 hφ W hW
        ⟨⟨Metric.mem_ball_self (by positivity), Metric.mem_ball_self one_pos⟩,
          Metric.mem_ball_self hc⟩
      simp only [mem_preimage, Metric.mem_ball, Real.dist_eq, embed, coord] at h1 h2 h3
      have hg : |quot f a b.x| < M := by
        have := abs_sub_abs_le_abs_sub (quot f a b.x) (φ (some g))
        change |quot f a b.x - φ (some g)| < 1 at h2
        simp only [M]
        linarith
      have hf : |f b.x| < c := by
        rw [quotMul hfp b.x, abs_mul, abs_abs]
        calc |b.x - a| * |quot f a b.x| ≤ |b.x - a| * M :=
              mul_le_mul_of_nonneg_left hg.le (abs_nonneg _)
          _ < c / M * M := mul_lt_mul_of_pos_right h1 hM
          _ = c := div_mul_cancel₀ c hM.ne'
      have := abs_sub_abs_le_abs_sub (φ (some ⟨f, a, hfp, hcont, hthin⟩)) (f b.x)
      rw [abs_sub_comm] at this
      simp only [c] at hf h3
      linarith
    · have hfc := hcont a hpa
      set c := |φ (some ⟨f, p, hfp, hcont, hthin⟩) - f a| / 2
      have hc : 0 < c := by
        have : φ (some ⟨f, p, hfp, hcont, hthin⟩) - f a ≠ 0 := sub_ne_zero.2 hne
        positivity
      obtain ⟨δ, hδ, hfδ⟩ := Metric.continuousAt_iff.1 hfc c hc
      set W : Set (Coord → ℝ) := (fun ψ ↦ ψ none) ⁻¹' Metric.ball a δ ∩
        (fun ψ ↦ ψ (some ⟨f, p, hfp, hcont, hthin⟩)) ⁻¹'
          Metric.ball (φ (some ⟨f, p, hfp, hcont, hthin⟩)) c
      have hW : IsOpen W :=
        ((continuous_apply (none : Coord)).isOpen_preimage _ Metric.isOpen_ball).inter
          ((continuous_apply (some ⟨f, p, hfp, hcont, hthin⟩ : Coord)).isOpen_preimage _
            Metric.isOpen_ball)
      obtain ⟨_, ⟨h1, h2⟩, ⟨b, rfl⟩⟩ := mem_closure_iff.1 hφ W hW
        ⟨Metric.mem_ball_self hδ, Metric.mem_ball_self hc⟩
      simp only [mem_preimage, Metric.mem_ball, Real.dist_eq, embed, coord] at h1 h2
      have h3 := hfδ (show dist b.x a < δ by rw [Real.dist_eq]; exact h1)
      rw [Real.dist_eq] at h3
      have := abs_sub_le (φ (some ⟨f, p, hfp, hcont, hthin⟩)) (f b.x) (f a)
      rw [abs_sub_comm] at h2
      simp only [c] at h2 h3
      linarith
  exact ⟨⟨a⟩, funext fun c ↦ (key c).symm⟩

/-- The refined line is realcompact. -/
theorem realcompactSpace : RealcompactSpace Sp :=
  RealcompactSpace.of_isClosedEmbedding ⟨isEmbeddingEmbed, isClosedRange⟩

/-- Around a point of an open set, the open set contains a usual neighbourhood minus a set thin at
the point. -/
theorem localThin {O : Set Sp} (hO : IsOpen O) {a : Sp} (ha : a ∈ O) :
    ∃ δ > 0, ∃ N, Thin a.x N ∧ ∀ t, |t - a.x| < δ → t ∉ N → (⟨t⟩ : Sp) ∈ O := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
  have hVn : V ∈ 𝓝 (embed a) := hV.mem_nhds ha
  rw [nhds_pi, Filter.mem_pi] at hVn
  obtain ⟨I, hI, t, ht, hsub⟩ := hVn
  have good : ∀ i : Coord, ∃ N, Thin a.x N ∧ ∀ᶠ s in 𝓝 a.x, s ∉ N → coord i s ∈ t i := by
    intro i
    rcases i with _ | ⟨f, p, hfp, hcont, hthin⟩
    · refine ⟨∅, thinEmpty _, ?_⟩
      filter_upwards [ht none] with s hs _
      exact hs
    · by_cases hpa : a.x = p
      · refine ⟨{s | f s ≠ 0}, hpa ▸ hthin, Eventually.of_forall fun s hs ↦ ?_⟩
        have hs0 : f s = 0 := by simpa using hs
        have hmem : embed a (some ⟨f, p, hfp, hcont, hthin⟩) ∈ t (some ⟨f, p, hfp, hcont, hthin⟩) :=
          mem_of_mem_nhds (ht _)
        have e : f s = embed a (some ⟨f, p, hfp, hcont, hthin⟩) := by
          change f s = f a.x
          rw [hs0, hpa]
          exact hfp.symm
        change f s ∈ t (some ⟨f, p, hfp, hcont, hthin⟩)
        rw [e]
        exact hmem
      · refine ⟨∅, thinEmpty _, ?_⟩
        filter_upwards [hcont a.x hpa (ht (some ⟨f, p, hfp, hcont, hthin⟩))] with s hs _
        exact hs
  choose N hN hev using good
  have hall := (Filter.eventually_all_finite hI).2 fun i _ ↦ hev i
  obtain ⟨δ, hδ, hδall⟩ := Metric.eventually_nhds_iff.1 hall
  refine ⟨δ, hδ, ⋃ i ∈ hI.toFinset, N i, thinBiUnion _ _ fun i _ ↦ hN i, fun s hs hsN ↦ ?_⟩
  refine hsub fun i hi ↦ hδall (by rwa [Real.dist_eq]) i hi fun hsi ↦ hsN ?_
  exact mem_iUnion₂.2 ⟨i, hI.mem_toFinset.2 hi, hsi⟩

/-- The outer measure of the part of `B` between `a` and `t`. -/
noncomputable def mass (B : Set ℝ) (a t : ℝ) : ℝ := (volume (B ∩ Icc a t)).toReal

/-- Increments of the mass are outer measures of the part in a half-open interval. -/
theorem massSub (B : Set ℝ) {a t t' : ℝ} (hat : a ≤ t) (htt : t ≤ t') :
    mass B a t' - mass B a t = (volume (B ∩ Ioc t t')).toReal := by
  have hsplit := measure_inter_add_sdiff (μ := volume) (B ∩ Icc a t')
    (measurableSet_Icc (a := a) (b := t))
  have e1 : B ∩ Icc a t' ∩ Icc a t = B ∩ Icc a t := by
    ext s
    simp only [mem_inter_iff, mem_Icc]
    constructor
    · rintro ⟨⟨hB, -, -⟩, h⟩
      exact ⟨hB, h⟩
    · rintro ⟨hB, h1, h2⟩
      exact ⟨⟨hB, h1, h2.trans htt⟩, h1, h2⟩
  have e2 : (B ∩ Icc a t') \ Icc a t = B ∩ Ioc t t' := by
    ext s
    simp only [Set.mem_sdiff, mem_inter_iff, mem_Icc, mem_Ioc]
    constructor
    · rintro ⟨⟨hB, h1, h2⟩, h⟩
      exact ⟨hB, lt_of_not_ge fun h' ↦ h ⟨h1, h'⟩, h2⟩
    · rintro ⟨hB, h1, h2⟩
      exact ⟨⟨hB, hat.trans h1.le, h2⟩, fun h ↦ (not_le.2 h1) h.2⟩
  rw [e1, e2] at hsplit
  have hfin1 : volume (B ∩ Icc a t) ≠ ⊤ :=
    ((measure_mono inter_subset_right).trans_lt (by simp)).ne
  have hfin2 : volume (B ∩ Ioc t t') ≠ ⊤ :=
    ((measure_mono inter_subset_right).trans_lt (by simp)).ne
  unfold mass
  rw [← hsplit, ENNReal.toReal_add hfin1 hfin2]
  ring

/-- The slopes of the mass. -/
theorem slopeMass (B : Set ℝ) {a x y : ℝ} (hx : a ≤ x) (hy : a ≤ y) (hxy : y ≠ x) :
    _root_.slope (mass B a) x y = (volume (B ∩ Ioc (min x y) (max x y))).toReal / |y - x| := by
  rw [slope_def_field]
  rcases lt_or_gt_of_ne hxy with h | h
  · rw [min_eq_right h.le, max_eq_left h.le, abs_of_neg (sub_neg.2 h), ← massSub B hy h.le]
    rw [div_neg, ← neg_div, neg_sub]
  · rw [min_eq_left h.le, max_eq_right h.le, abs_of_pos (sub_pos.2 h), massSub B hx h.le]

/-- The length of the interval between two points. -/
theorem volumeJ {x y : ℝ} : volume (Ioc (min x y) (max x y)) = ENNReal.ofReal |y - x| := by
  rw [Real.volume_Ioc, max_sub_min_eq_abs', abs_sub_comm]

/-- Points between `x` and `y` are within `|y - x|` of `x`. -/
theorem subsetJ {x y s : ℝ} (hs : s ∈ Ioc (min x y) (max x y)) : |s - x| ≤ |y - x| := by
  obtain ⟨h1, h2⟩ := hs
  rcases le_total x y with h | h
  · rw [min_eq_left h] at h1
    rw [max_eq_right h] at h2
    rw [abs_of_pos (sub_pos.2 h1), abs_of_nonneg (sub_nonneg.2 h)]
    linarith
  · rw [min_eq_right h] at h1
    rw [max_eq_left h] at h2
    rw [abs_of_nonpos (by linarith), abs_of_nonpos (sub_nonpos.2 h)]
    linarith

/-- Inside a clopen set the mass of its complement has derivative given by the indicator. -/
theorem hasDerivMass {A : Set Sp} (hA : IsClopen A) {a b x : ℝ} (hx : x ∈ Icc a b) :
    HasDerivWithinAt (mass {s | (⟨s⟩ : Sp) ∉ A} a)
      (by classical exact if (⟨x⟩ : Sp) ∈ A then 0 else 1) (Icc a b) x := by
  classical
  set B : Set ℝ := {s | (⟨s⟩ : Sp) ∉ A}
  rw [hasDerivWithinAt_iff_tendsto_slope, Metric.tendsto_nhdsWithin_nhds]
  intro ε hε
  have hε4 : 0 < ε / 4 := by positivity
  by_cases hxA : (⟨x⟩ : Sp) ∈ A
  · obtain ⟨δ, hδ, N, hN, hNA⟩ := localThin hA.isOpen hxA
    obtain ⟨δ', hδ', hN'⟩ := hN (ε / 4) hε4
    refine ⟨min δ (δ' / 2), lt_min hδ (by positivity), fun y hy hyd ↦ ?_⟩
    rw [Real.dist_eq] at hyd
    have hyx : y ≠ x := hy.2
    have hh : 0 < |y - x| := abs_pos.2 (sub_ne_zero.2 hyx)
    have hif : (if (⟨x⟩ : Sp) ∈ A then (0 : ℝ) else 1) = 0 := by simp [hxA]
    rw [hif, slopeMass B hx.1 hy.1.1 hyx, Real.dist_eq, sub_zero]
    have hsub : B ∩ Ioc (min x y) (max x y) ⊆
        N ∩ Ioo (x - 2 * |y - x|) (x + 2 * |y - x|) := by
      rintro s ⟨hsB, hsJ⟩
      have hs := subsetJ hsJ
      refine ⟨?_, ?_, ?_⟩
      · by_contra hsN
        exact hsB (hNA s (hs.trans_lt (hyd.trans_le (min_le_left _ _))) hsN)
      · have := neg_abs_le (s - x)
        linarith
      · have := le_abs_self (s - x)
        linarith
    have hle := (measure_mono hsub).trans (hN' (2 * |y - x|) (by positivity)
      (by linarith [hyd.trans_le (min_le_right δ (δ' / 2))]))
    have hreal := ENNReal.toReal_le_of_le_ofReal (by positivity) hle
    rw [abs_of_nonneg (div_nonneg ENNReal.toReal_nonneg hh.le), div_lt_iff₀ hh]
    nlinarith
  · obtain ⟨δ, hδ, N, hN, hNA⟩ := localThin hA.isClosed.isOpen_compl (show (⟨x⟩ : Sp) ∈ Aᶜ from hxA)
    obtain ⟨δ', hδ', hN'⟩ := hN (ε / 4) hε4
    refine ⟨min δ (δ' / 2), lt_min hδ (by positivity), fun y hy hyd ↦ ?_⟩
    rw [Real.dist_eq] at hyd
    have hyx : y ≠ x := hy.2
    have hh : 0 < |y - x| := abs_pos.2 (sub_ne_zero.2 hyx)
    have hif : (if (⟨x⟩ : Sp) ∈ A then (0 : ℝ) else 1) = 1 := by simp [hxA]
    rw [hif, slopeMass B hx.1 hy.1.1 hyx, Real.dist_eq]
    have hcover : Ioc (min x y) (max x y) ⊆ (B ∩ Ioc (min x y) (max x y)) ∪
        (N ∩ Ioo (x - 2 * |y - x|) (x + 2 * |y - x|)) := by
      intro s hsJ
      have hs := subsetJ hsJ
      by_cases hsN : s ∈ N
      · refine Or.inr ⟨hsN, ?_, ?_⟩
        · have := neg_abs_le (s - x)
          linarith
        · have := le_abs_self (s - x)
          linarith
      · exact Or.inl ⟨hNA s (hs.trans_lt (hyd.trans_le (min_le_left _ _))) hsN, hsJ⟩
    have hNle := hN' (2 * |y - x|) (by positivity)
      (by linarith [hyd.trans_le (min_le_right δ (δ' / 2))])
    have hJ : ENNReal.ofReal |y - x| ≤ volume (B ∩ Ioc (min x y) (max x y)) +
        ENNReal.ofReal (ε / 4 * (2 * |y - x|)) := by
      rw [← volumeJ]
      exact (measure_mono hcover).trans ((measure_union_le _ _).trans (add_le_add le_rfl hNle))
    have hBJ : volume (B ∩ Ioc (min x y) (max x y)) ≤ ENNReal.ofReal |y - x| := by
      rw [← volumeJ]
      exact measure_mono inter_subset_right
    have hfin : volume (B ∩ Ioc (min x y) (max x y)) ≠ ⊤ :=
      (hBJ.trans_lt ENNReal.ofReal_lt_top).ne
    have hup := ENNReal.toReal_le_of_le_ofReal hh.le hBJ
    have hlow := ENNReal.toReal_mono (ENNReal.add_ne_top.2 ⟨hfin, ENNReal.ofReal_ne_top⟩) hJ
    rw [ENNReal.toReal_add hfin ENNReal.ofReal_ne_top, ENNReal.toReal_ofReal hh.le,
      ENNReal.toReal_ofReal (by positivity)] at hlow
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, div_lt_iff₀ hh, lt_div_iff₀ hh]
    constructor <;> nlinarith

/-- A clopen set containing a point contains every larger point. -/
theorem noSplit {A : Set Sp} (hA : IsClopen A) {a b : ℝ} (hab : a < b) (ha : (⟨a⟩ : Sp) ∈ A)
    (hb : (⟨b⟩ : Sp) ∉ A) : False := by
  classical
  have hm := exists_hasDerivWithinAt_eq_of_gt_of_lt hab.le (fun x hx ↦ hasDerivMass hA hx)
    (m := 1 / 2) (by simp [ha]) (by simp [hb]; norm_num)
  obtain ⟨y, -, hy⟩ := hm
  simp only at hy
  split_ifs at hy <;> norm_num at hy

/-- The refined line is connected. -/
theorem preconnectedSpace : PreconnectedSpace Sp := by
  refine preconnectedSpace_iff_clopen.2 fun A hA ↦ ?_
  by_contra hne
  push Not at hne
  obtain ⟨u, hu⟩ := hne.1
  obtain ⟨v, hvA⟩ := (ne_univ_iff_exists_notMem _).1 hne.2
  rcases lt_trichotomy u.x v.x with h | h | h
  · exact noSplit hA h hu hvA
  · exact hvA (Sp.ext h ▸ hu)
  · exact noSplit hA.compl h hvA (fun h' ↦ h' hu)

/-- A spike at `p` equal to `1` on a set `Z`. -/
noncomputable def spikeFn (p : ℝ) (Z : Set ℝ) (t : ℝ) : ℝ := by
  classical
  exact if t = p then 0 else max 0 (1 - Metric.infDist t Z / (t - p) ^ 2)

/-- The spike equals `1` on `Z` away from `p`. -/
theorem spikeFnOne {p : ℝ} {Z : Set ℝ} {z : ℝ} (hz : z ∈ Z) (hzp : z ≠ p) :
    spikeFn p Z z = 1 := by
  simp [spikeFn, hzp, Metric.infDist_zero_of_mem hz]

/-- The nonzero set of the spike lies near the points of `Z`. -/
theorem spikeNear {p : ℝ} {Z : Set ℝ} (hZ : Z.Nonempty) {t : ℝ} (ht : spikeFn p Z t ≠ 0) :
    t ≠ p ∧ ∃ z ∈ Z, |t - z| < (t - p) ^ 2 := by
  classical
  by_cases htp : t = p
  · simp [spikeFn, htp] at ht
  refine ⟨htp, ?_⟩
  simp only [spikeFn, htp, ↓reduceIte] at ht
  have hpos : 0 < (t - p) ^ 2 := by
    have : t - p ≠ 0 := sub_ne_zero.2 htp
    positivity
  have hlt : Metric.infDist t Z < (t - p) ^ 2 := by
    by_contra hge
    push Not at hge
    apply ht
    refine max_eq_left ?_
    rw [sub_nonpos, le_div_iff₀ hpos, one_mul]
    exact hge
  obtain ⟨z, hz, hd⟩ := (Metric.infDist_lt_iff hZ).1 hlt
  exact ⟨z, hz, by rwa [Real.dist_eq] at hd⟩

/-- A spike equal to `1` along a sequence converging fast to `p`. -/
theorem spikeIsSpike {p : ℝ} {s : ℕ → ℝ} (hs0 : ∀ k, 0 < |s k - p|)
    (hs : ∀ k, |s k - p| ≤ (1 / 4) ^ (k + 1)) : IsSpike (spikeFn p (range s)) := by
  classical
  refine ⟨p, by simp [spikeFn], fun t ht ↦ ?_, ?_⟩
  · have hev : (fun t' ↦ max 0 (1 - Metric.infDist t' (range s) / (t' - p) ^ 2)) =ᶠ[𝓝 t]
        spikeFn p (range s) := by
      filter_upwards [isOpen_ne.mem_nhds ht] with t' ht'
      simp [spikeFn, ht']
    refine ContinuousAt.congr ?_ hev
    have hne : (t - p) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.2 ht)
    exact continuousAt_const.max (continuousAt_const.sub
      ((Metric.continuous_infDist_pt _).continuousAt.div (by fun_prop) hne))
  rw [thinIff]
  intro ε hε
  obtain ⟨K, hK⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 4 : ℝ) < 1)
  have hfar : ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ k ∈ Finset.range K, 2 * r < |s k - p| := by
    refine (Finset.range K).eventually_all.2 fun k _ ↦ ?_
    have h0 : Tendsto (fun r : ℝ ↦ 2 * r) (𝓝 0) (𝓝 0) := by
      have hc : Continuous fun r : ℝ ↦ 2 * r := by fun_prop
      simpa using hc.tendsto 0
    exact (h0.mono_left nhdsWithin_le_nhds).eventually (gt_mem_nhds (hs0 k))
  have hsmall : ∀ᶠ r in 𝓝[>] (0 : ℝ), r < 1 / 4 :=
    (nhdsWithin_le_nhds (s := Ioi (0 : ℝ))) (gt_mem_nhds (by norm_num))
  filter_upwards [hfar, hsmall, self_mem_nhdsWithin] with r hr hr4 hr0
  have hr0' : 0 < r := hr0
  have hsub : {t | spikeFn p (range s) t ≠ 0} ∩ Ioo (p - r) (p + r) ⊆
      ⋃ j, Metric.ball (s (K + j)) (2 * r * |s (K + j) - p|) := by
    rintro t ⟨ht, htr⟩
    obtain ⟨htp, _, ⟨k, rfl⟩, hk⟩ := spikeNear (range_nonempty s) ht
    have htr' : |t - p| < r := abs_sub_lt_iff.2 ⟨by linarith [htr.2], by linarith [htr.1]⟩
    have hsq : (t - p) ^ 2 = |t - p| * |t - p| := by rw [abs_mul_abs_self, sq]
    have htp0 : 0 < |t - p| := abs_pos.2 (sub_ne_zero.2 htp)
    have htri : |s k - p| ≤ |s k - t| + |t - p| := abs_sub_le _ _ _
    have htri' : |t - p| ≤ |t - s k| + |s k - p| := abs_sub_le _ _ _
    have hsq_le : (t - p) ^ 2 ≤ |t - p| * r := by
      rw [hsq]
      exact mul_le_mul_of_nonneg_left htr'.le htp0.le
    have hA : |s k - t| < |t - p| * r := by
      rw [abs_sub_comm]
      linarith
    have hB : |t - p| * r < r * r := mul_lt_mul_of_pos_right htr' hr0'
    have hB' : r * r < r := by nlinarith
    have hkr : |s k - p| < 2 * r := by linarith
    have hkK : K ≤ k := by
      by_contra hlt
      push Not at hlt
      exact absurd (hr k (Finset.mem_range.2 hlt)) (not_lt.2 hkr.le)
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hkK
    refine mem_iUnion.2 ⟨j, ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    have hC : |t - p| * r ≤ |t - p| / 4 := by nlinarith
    have h43 : |t - p| < 4 / 3 * |s (K + j) - p| := by linarith
    have hD : |t - p| * r < 4 / 3 * |s (K + j) - p| * r := mul_lt_mul_of_pos_right h43 hr0'
    have hE : 0 ≤ |s (K + j) - p| * r := by positivity
    linarith
  refine (measure_mono hsub).trans ((measure_iUnion_le _).trans ?_)
  simp only [Real.volume_ball]
  have hterm : ∀ j : ℕ, ENNReal.ofReal (2 * (2 * r * |s (K + j) - p|)) ≤
      ENNReal.ofReal (4 * r * (1 / 4) ^ (K + 1) * (1 / 4) ^ j) := by
    intro j
    refine ENNReal.ofReal_le_ofReal ?_
    have h1 := hs (K + j)
    rw [show K + j + 1 = (K + 1) + j by ring, pow_add] at h1
    nlinarith
  refine (tsum_le_tsum hterm).trans ?_
  have hsum : Summable fun j : ℕ ↦ 4 * r * (1 / 4) ^ (K + 1) * (1 / 4 : ℝ) ^ j :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  rw [← ENNReal.ofReal_tsum_of_nonneg (fun j ↦ by positivity) hsum, tsum_mul_left,
    tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
  refine ENNReal.ofReal_le_ofReal ?_
  have hK' : (1 / 4 : ℝ) ^ (K + 1) = (1 / 4) ^ K * (1 / 4) := pow_succ _ _
  rw [hK']
  have : (1 / 4 : ℝ) ^ K * r ≤ ε / 2 * r := mul_le_mul_of_nonneg_right hK.le hr0'.le
  norm_num
  nlinarith

/-- Every compact subset of the refined line is finite. -/
theorem anticompactSpace : AnticompactSpace Sp := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  let u : ℕ → Sp := fun n ↦ (Set.Infinite.natEmbedding K hinf n : Sp)
  have huK : ∀ n, u n ∈ K := fun n ↦ (Set.Infinite.natEmbedding K hinf n).property
  have huinj : Function.Injective u :=
    Subtype.val_injective.comp (Set.Infinite.natEmbedding K hinf).injective
  obtain ⟨p, -, φ, hφ, hlim⟩ := (hK.image continuousX).tendsto_subseq
    (x := fun n ↦ (u n).x) (fun n ↦ mem_image_of_mem _ (huK n))
  have hne : ∀ᶠ n in atTop, (u (φ n)).x ≠ p := by
    have hsub : {n | ¬ (u (φ n)).x ≠ p}.Subsingleton := fun m hm n hn ↦ by
      simp only [ne_eq, not_not, mem_ofPred_eq] at hm hn
      exact hφ.injective (huinj (Sp.ext (hm.trans hn.symm)))
    rw [← Nat.cofinite_eq_atTop]
    exact Filter.eventually_cofinite.2 hsub.finite
  have hsmall : ∀ k, ∀ᶠ n in atTop,
      0 < |(u (φ n)).x - p| ∧ |(u (φ n)).x - p| ≤ (1 / 4) ^ (k + 1) := by
    intro k
    filter_upwards [hne, hlim.eventually (Metric.closedBall_mem_nhds p (by positivity :
      (0 : ℝ) < (1 / 4) ^ (k + 1)))] with n hn hn'
    refine ⟨abs_pos.2 (sub_ne_zero.2 hn), ?_⟩
    simpa [Metric.mem_closedBall, Real.dist_eq] using hn'
  obtain ⟨ψ, hψ, hP⟩ := Filter.extraction_forall_of_eventually hsmall
  set w : ℕ → Sp := fun k ↦ u (φ (ψ k))
  set s : ℕ → ℝ := fun k ↦ (w k).x
  have hf : IsSpike (spikeFn p (range s)) := spikeIsSpike (fun k ↦ (hP k).1) (fun k ↦ (hP k).2)
  obtain ⟨q, -, hq⟩ := hK.exists_clusterPt (f := map w atTop)
    (le_principal_iff.2 (mem_map.2 (Eventually.of_forall fun k ↦ huK _)))
  have hslim : Tendsto s atTop (𝓝 p) := hlim.comp hψ.tendsto_atTop
  have hqx : q.x = p := by
    have h1 := hq.map continuousX.continuousAt tendsto_map
    have h2 : map (fun a : Sp ↦ a.x) (map w atTop) ≤ 𝓝 p := by
      rw [map_map]
      exact hslim
    exact eq_of_nhds_neBot (h1.neBot.mono (inf_le_inf_left _ h2))
  have h1 := hq.map (continuousCoord (some ⟨_, hf⟩)).continuousAt tendsto_map
  have h2 : map (fun a : Sp ↦ coord (some ⟨_, hf⟩) a.x) (map w atTop) ≤ 𝓝 1 := by
    rw [map_map]
    have : (fun a : Sp ↦ coord (some ⟨_, hf⟩) a.x) ∘ w = fun _ ↦ 1 := by
      funext k
      exact spikeFnOne (mem_range_self k) (sub_ne_zero.1 (abs_pos.1 (hP k).1))
    rw [this, Filter.map_const]
    exact pure_le_nhds 1
  have h3 := eq_of_nhds_neBot (h1.neBot.mono (inf_le_inf_left _ h2))
  have h4 : coord (some ⟨_, hf⟩) q.x = 0 := by
    change spikeFn p (range s) q.x = 0
    rw [hqx]
    simp [spikeFn]
  rw [h4] at h3
  exact zero_ne_one h3

/-- The refined line is not totally disconnected. -/
theorem notTotallyDisconnectedSpace : ¬ TotallyDisconnectedSpace Sp := by
  intro h
  have := h.isTotallyDisconnected_univ univ subset_rfl (preconnectedSpace.isPreconnected_univ)
  have h01 := this (mem_univ (⟨0⟩ : Sp)) (mem_univ (⟨1⟩ : Sp))
  exact zero_ne_one (congrArg Sp.x h01)

end TopologyByExample.SparseSpikes

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.Strands
section _Consolidated_003

/-!
# A locally path connected space with unique sequential limits that is not KC

The space `TopologyByExample.Strands`.

Take two points `a` and `b` joined by uncountably many open arcs (strands) `{i} × (0, 1)`,
`i ∈ ℝ`. Strand points have their usual neighbourhoods inside their strand.

* A neighbourhood of `a` contains `{i} × (0, εᵢ)` for every `i`, and `{i} × (0, 1/2 + εᵢ)` for all
  `i` outside a finite set.
* A neighbourhood of `b` contains `{i} × (1 - εᵢ, 1)` for every `i`, and `{i} × (1/2 - εᵢ, 1)`
  for all `i` outside a countable set.

These basic neighbourhoods are unions of arcs ending at `a` (or `b`), so the space is locally
path connected. Strand points are separated from every other point by disjoint open sets. A
sequence meets only countably many strands, and the basic neighbourhoods of `a` and of `b` with
`εᵢ = 1/4` that exclude those strands at `b` are disjoint on the sequence; so limits of sequences
are unique. The set `K` made of `a` and the first halves of all strands is compact (a
neighbourhood of `a` contains all but finitely many of the first halves), but `b` lies in its
closure, since a neighbourhood of `b` reaches the midpoints of uncountably many strands. So `K` is
a compact set that is not closed, and `K × {a}` is a compact subset of the square that is not
closed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Two points joined by strands indexed by `ℝ`. -/
inductive Strands : Type
  /-- The first end point. -/
  | a : Strands
  /-- The second end point. -/
  | b : Strands
  /-- The point with parameter `t` on strand `i`. -/
  | pt (i : ℝ) (t : Ioo (0 : ℝ) 1) : Strands

namespace Strands

/-- The topology described in the module docstring. -/
instance instTopologicalSpace : TopologicalSpace Strands where
  IsOpen U := (∀ i t, pt i t ∈ U → ∃ δ > 0, ∀ s : Ioo (0 : ℝ) 1, |(s : ℝ) - t| < δ → pt i s ∈ U) ∧
    (a ∈ U → ∃ F : Finset ℝ, ∃ ε : ℝ → ℝ, (∀ i, 0 < ε i) ∧
      ∀ i (t : Ioo (0 : ℝ) 1), ((t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i)) → pt i t ∈ U) ∧
    (b ∈ U → ∃ C : Set ℝ, C.Countable ∧ ∃ ε : ℝ → ℝ, (∀ i, 0 < ε i) ∧
      ∀ i (t : Ioo (0 : ℝ) 1), (1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ))) →
        pt i t ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨∅, fun _ ↦ 1, fun _ ↦ one_pos, fun _ _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨∅, countable_empty, fun _ ↦ 1, fun _ ↦ one_pos, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun i t h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨δ₁, hδ₁, h₁⟩ := hU.1 i t h.1
      obtain ⟨δ₂, hδ₂, h₂⟩ := hV.1 i t h.2
      exact ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun s hs ↦
        ⟨h₁ s (hs.trans_le (min_le_left _ _)), h₂ s (hs.trans_le (min_le_right _ _))⟩⟩
    · obtain ⟨F₁, ε₁, hε₁, h₁⟩ := hU.2.1 h.1
      obtain ⟨F₂, ε₂, hε₂, h₂⟩ := hV.2.1 h.2
      refine ⟨F₁ ∪ F₂, fun i ↦ min (ε₁ i) (ε₂ i), fun i ↦ lt_min (hε₁ i) (hε₂ i),
        fun i t ht ↦ ⟨h₁ i t ?_, h₂ i t ?_⟩⟩
      · rcases ht with ht | ⟨hF, ht⟩
        · exact Or.inl (ht.trans_le (min_le_left _ _))
        · exact Or.inr ⟨fun hi ↦ hF (Finset.mem_union_left _ hi),
            ht.trans_le (add_le_add_right (min_le_left _ _) _)⟩
      · rcases ht with ht | ⟨hF, ht⟩
        · exact Or.inl (ht.trans_le (min_le_right _ _))
        · exact Or.inr ⟨fun hi ↦ hF (Finset.mem_union_right _ hi),
            ht.trans_le (add_le_add_right (min_le_right _ _) _)⟩
    · obtain ⟨C₁, hC₁, ε₁, hε₁, h₁⟩ := hU.2.2 h.1
      obtain ⟨C₂, hC₂, ε₂, hε₂, h₂⟩ := hV.2.2 h.2
      refine ⟨C₁ ∪ C₂, hC₁.union hC₂, fun i ↦ min (ε₁ i) (ε₂ i), fun i ↦ lt_min (hε₁ i) (hε₂ i),
        fun i t ht ↦ ⟨h₁ i t ?_, h₂ i t ?_⟩⟩
      · rcases ht with ht | ⟨hC, ht⟩
        · exact Or.inl (lt_of_le_of_lt (sub_le_sub_left (min_le_left _ _) 1) ht)
        · exact Or.inr ⟨fun hi ↦ hC (Or.inl hi),
            lt_of_le_of_lt (sub_le_sub_left (min_le_left _ _) _) ht⟩
      · rcases ht with ht | ⟨hC, ht⟩
        · exact Or.inl (lt_of_le_of_lt (sub_le_sub_left (min_le_right _ _) 1) ht)
        · exact Or.inr ⟨fun hi ↦ hC (Or.inr hi),
            lt_of_le_of_lt (sub_le_sub_left (min_le_right _ _) _) ht⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i t ⟨U, hUS, h⟩ ↦ ?_, fun ⟨U, hUS, h⟩ ↦ ?_, fun ⟨U, hUS, h⟩ ↦ ?_⟩
    · obtain ⟨δ, hδ, h'⟩ := (hS U hUS).1 i t h
      exact ⟨δ, hδ, fun s hs ↦ ⟨U, hUS, h' s hs⟩⟩
    · obtain ⟨F, ε, hε, h'⟩ := (hS U hUS).2.1 h
      exact ⟨F, ε, hε, fun i t ht ↦ ⟨U, hUS, h' i t ht⟩⟩
    · obtain ⟨C, hC, ε, hε, h'⟩ := (hS U hUS).2.2 h
      exact ⟨C, hC, ε, hε, fun i t ht ↦ ⟨U, hUS, h' i t ht⟩⟩

theorem isOpen_iff {U : Set Strands} : IsOpen U ↔
    (∀ i t, pt i t ∈ U → ∃ δ > 0, ∀ s : Ioo (0 : ℝ) 1, |(s : ℝ) - t| < δ → pt i s ∈ U) ∧
    (a ∈ U → ∃ F : Finset ℝ, ∃ ε : ℝ → ℝ, (∀ i, 0 < ε i) ∧
      ∀ i (t : Ioo (0 : ℝ) 1), ((t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i)) → pt i t ∈ U) ∧
    (b ∈ U → ∃ C : Set ℝ, C.Countable ∧ ∃ ε : ℝ → ℝ, (∀ i, 0 < ε i) ∧
      ∀ i (t : Ioo (0 : ℝ) 1), (1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ))) →
        pt i t ∈ U) :=
  Iff.rfl

/-- The closed strand `i` as a map from `ℝ`, constant `a` on `(-∞, 0]` and `b` on `[1, ∞)`. -/
noncomputable def strand (i : ℝ) (s : ℝ) : Strands :=
  if h : s ∈ Ioo (0 : ℝ) 1 then pt i ⟨s, h⟩ else if s ≤ 0 then a else b

theorem strand_of_mem {i s : ℝ} (h : s ∈ Ioo (0 : ℝ) 1) : strand i s = pt i ⟨s, h⟩ := by
  simp only [strand, h, ↓reduceDIte]

theorem strand_of_nonpos {i s : ℝ} (h : s ≤ 0) : strand i s = a := by
  have h' : s ∉ Ioo (0 : ℝ) 1 := fun h' ↦ (not_lt.mpr h) h'.1
  simp only [strand, h', h, ↓reduceDIte, ↓reduceIte]

theorem strand_of_one_le {i s : ℝ} (h : 1 ≤ s) : strand i s = b := by
  have h' : s ∉ Ioo (0 : ℝ) 1 := fun h' ↦ (not_lt.mpr h) h'.2
  have h'' : ¬ s ≤ 0 := by linarith
  simp only [strand, h', h'', ↓reduceDIte, ↓reduceIte]

theorem continuous_strand (i : ℝ) : Continuous (strand i) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun s hs ↦ ?_
  have hU' := isOpen_iff.mp hU
  rcases lt_or_ge 0 s with h0 | h0
  · rcases lt_or_ge s 1 with h1 | h1
    · have hm : s ∈ Ioo (0 : ℝ) 1 := ⟨h0, h1⟩
      rw [mem_preimage, strand_of_mem hm] at hs
      obtain ⟨δ, hδ, hδU⟩ := hU'.1 i _ hs
      refine Filter.mem_of_superset (Ioo_mem_nhds (show max 0 (s - δ) < s from
        max_lt h0 (by linarith)) (show s < min 1 (s + δ) from lt_min h1 (by linarith)))
        fun r hr ↦ ?_
      have hr1 := hr.1
      have hr2 := hr.2
      have hr' : r ∈ Ioo (0 : ℝ) 1 :=
        ⟨(le_max_left _ _).trans_lt hr1, hr2.trans_le (min_le_left _ _)⟩
      rw [mem_preimage, strand_of_mem hr']
      refine hδU ⟨r, hr'⟩ (abs_sub_lt_iff.mpr ⟨?_, ?_⟩)
      · have := min_le_right 1 (s + δ)
        change r - s < δ
        linarith
      · have := le_max_right 0 (s - δ)
        change s - r < δ
        linarith
    · rw [mem_preimage, strand_of_one_le h1] at hs
      obtain ⟨C, -, ε, hε, hεU⟩ := hU'.2.2 hs
      have hεi := hε i
      refine Filter.mem_of_superset (Ioi_mem_nhds (show max 0 (1 - ε i) < s from
        max_lt (by linarith) (by linarith))) fun r hr ↦ ?_
      have hr' : max 0 (1 - ε i) < r := hr
      have hr0 : 0 < r := (le_max_left _ _).trans_lt hr'
      rw [mem_preimage]
      by_cases hr1 : r < 1
      · rw [strand_of_mem ⟨hr0, hr1⟩]
        exact hεU i ⟨r, hr0, hr1⟩ (Or.inl ((le_max_right _ _).trans_lt hr'))
      · rw [strand_of_one_le (not_lt.mp hr1)]
        exact hs
  · rw [mem_preimage, strand_of_nonpos h0] at hs
    obtain ⟨F, ε, hε, hεU⟩ := hU'.2.1 hs
    have hεi := hε i
    refine Filter.mem_of_superset (Iio_mem_nhds (show s < min 1 (ε i) from
      lt_min (by linarith) (by linarith))) fun r hr ↦ ?_
    have hr' : r < min 1 (ε i) := hr
    rw [mem_preimage]
    by_cases hr0 : 0 < r
    · rw [strand_of_mem ⟨hr0, hr'.trans_le (min_le_left _ _)⟩]
      exact hεU i _ (Or.inl (hr'.trans_le (min_le_right _ _)))
    · rw [strand_of_nonpos (not_lt.mp hr0)]
      exact hs

/-- A basic neighbourhood of `a`. -/
def nbhdA (F : Finset ℝ) (ε : ℝ → ℝ) : Set Strands := {x | match x with
  | a => True
  | b => False
  | pt i t => (t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i)}

/-- A basic neighbourhood of `b`. -/
def nbhdB (C : Set ℝ) (ε : ℝ → ℝ) : Set Strands := {x | match x with
  | a => False
  | b => True
  | pt i t => 1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ))}

/-- An open interval of radius `r` around the point with parameter `t` on strand `i`. -/
def interval (i t r : ℝ) : Set Strands := {x | match x with
  | a => False
  | b => False
  | pt j s => j = i ∧ |(s : ℝ) - t| < r}

theorem isOpen_nbhdA (F : Finset ℝ) {ε : ℝ → ℝ} (hε : ∀ i, 0 < ε i) : IsOpen (nbhdA F ε) := by
  refine isOpen_iff.mpr ⟨fun i t h ↦ ?_, fun _ ↦ ⟨F, ε, hε, fun i t ht ↦ ht⟩, fun h ↦ h.elim⟩
  change (t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i) at h
  rcases h with h | ⟨hF, h⟩
  · refine ⟨ε i - t, by linarith, fun s hs ↦ Or.inl ?_⟩
    have := (abs_sub_lt_iff.mp hs).1
    linarith
  · refine ⟨1 / 2 + ε i - t, by linarith, fun s hs ↦ Or.inr ⟨hF, ?_⟩⟩
    have := (abs_sub_lt_iff.mp hs).1
    linarith

theorem isOpen_nbhdB {C : Set ℝ} (hC : C.Countable) {ε : ℝ → ℝ} (hε : ∀ i, 0 < ε i) :
    IsOpen (nbhdB C ε) := by
  refine isOpen_iff.mpr ⟨fun i t h ↦ ?_, fun h ↦ h.elim, fun _ ↦ ⟨C, hC, ε, hε, fun i t ht ↦ ht⟩⟩
  change 1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ)) at h
  rcases h with h | ⟨hC', h⟩
  · refine ⟨t - (1 - ε i), by linarith, fun s hs ↦ Or.inl ?_⟩
    have := (abs_sub_lt_iff.mp hs).2
    linarith
  · refine ⟨t - (1 / 2 - ε i), by linarith, fun s hs ↦ Or.inr ⟨hC', ?_⟩⟩
    have := (abs_sub_lt_iff.mp hs).2
    linarith

theorem isOpen_interval (i t r : ℝ) : IsOpen (interval i t r) := by
  refine isOpen_iff.mpr ⟨fun j s h ↦ ?_, fun h ↦ h.elim, fun h ↦ h.elim⟩
  obtain ⟨rfl, h⟩ := (h : j = i ∧ |(s : ℝ) - t| < r)
  refine ⟨r - |(s : ℝ) - t|, by linarith, fun s' hs' ↦ ⟨rfl, ?_⟩⟩
  calc |(s' : ℝ) - t| ≤ |(s' : ℝ) - s| + |(s : ℝ) - t| := abs_sub_le _ _ _
    _ < r := by linarith

instance : LocallyPathConnectedSpace Strands := by
  refine ⟨fun x ↦ hasBasis_self.mpr fun W hW ↦ ?_⟩
  obtain ⟨U, hUW, hU, hxU⟩ := mem_nhds_iff.mp hW
  have hU' := isOpen_iff.mp hU
  cases x with
  | a =>
    obtain ⟨F, ε, hε, hF⟩ := hU'.2.1 hxU
    refine ⟨nbhdA F ε, (isOpen_nbhdA F hε).mem_nhds trivial, ⟨a, trivial, fun y hy ↦ ?_⟩,
      fun y hy ↦ hUW ?_⟩
    · cases y with
      | a => exact JoinedIn.refl trivial
      | b => exact hy.elim
      | pt i t =>
        have ht : (t : ℝ) < ε i ∨ (i ∉ F ∧ (t : ℝ) < 1 / 2 + ε i) := hy
        refine ⟨⟨⟨fun s ↦ strand i ((s : ℝ) * t),
          (continuous_strand i).comp (continuous_subtypeVal.mul continuous_const)⟩, ?_, ?_⟩,
          fun s ↦ ?_⟩
        · change strand i ((0 : ℝ) * t) = a
          rw [zero_mul]; exact strand_of_nonpos le_rfl
        · change strand i ((1 : ℝ) * t) = pt i t
          rw [one_mul]; exact strand_of_mem t.property
        · change strand i ((s : ℝ) * t) ∈ nbhdA F ε
          have hle : (s : ℝ) * t ≤ t := mul_le_of_le_one_left t.property.1.le s.property.2
          by_cases hr : 0 < (s : ℝ) * t
          · rw [strand_of_mem ⟨hr, hle.trans_lt t.property.2⟩]
            change (s : ℝ) * t < ε i ∨ (i ∉ F ∧ (s : ℝ) * t < 1 / 2 + ε i)
            rcases ht with ht | ⟨hiF, ht⟩
            · exact Or.inl (hle.trans_lt ht)
            · exact Or.inr ⟨hiF, hle.trans_lt ht⟩
          · rw [strand_of_nonpos (not_lt.mp hr)]; trivial
    · cases y with
      | a => exact hxU
      | b => exact hy.elim
      | pt i t => exact hF i t hy
  | b =>
    obtain ⟨C, hC, ε, hε, hF⟩ := hU'.2.2 hxU
    refine ⟨nbhdB C ε, (isOpen_nbhdB hC hε).mem_nhds trivial, ⟨b, trivial, fun y hy ↦ ?_⟩,
      fun y hy ↦ hUW ?_⟩
    · cases y with
      | a => exact hy.elim
      | b => exact JoinedIn.refl trivial
      | pt i t =>
        have ht : 1 - ε i < (t : ℝ) ∨ (i ∉ C ∧ 1 / 2 - ε i < (t : ℝ)) := hy
        refine ⟨⟨⟨fun s ↦ strand i (1 - (s : ℝ) * (1 - t)),
          (continuous_strand i).comp (continuous_const.sub
            (continuous_subtypeVal.mul continuous_const))⟩, ?_, ?_⟩, fun s ↦ ?_⟩
        · change strand i (1 - (0 : ℝ) * (1 - t)) = b
          rw [zero_mul, sub_zero]; exact strand_of_one_le le_rfl
        · change strand i (1 - (1 : ℝ) * (1 - t)) = pt i t
          rw [one_mul, sub_sub_cancel]; exact strand_of_mem t.property
        · change strand i (1 - (s : ℝ) * (1 - t)) ∈ nbhdB C ε
          have h1t : 0 < 1 - (t : ℝ) := by linarith [t.property.2]
          have hle : (t : ℝ) ≤ 1 - (s : ℝ) * (1 - t) := by
            have := mul_le_of_le_one_left h1t.le s.property.2
            linarith
          by_cases hr : 1 - (s : ℝ) * (1 - t) < 1
          · rw [strand_of_mem ⟨t.property.1.trans_le hle, hr⟩]
            change 1 - ε i < 1 - (s : ℝ) * (1 - t) ∨
              (i ∉ C ∧ 1 / 2 - ε i < 1 - (s : ℝ) * (1 - t))
            rcases ht with ht | ⟨hiC, ht⟩
            · exact Or.inl (ht.trans_le hle)
            · exact Or.inr ⟨hiC, ht.trans_le hle⟩
          · rw [strand_of_one_le (not_lt.mp hr)]; trivial
    · cases y with
      | a => exact hy.elim
      | b => exact hxU
      | pt i t => exact hF i t hy
  | pt i t =>
    obtain ⟨δ, hδ, hδU⟩ := hU'.1 i t hxU
    have ht0 := t.property.1
    have ht1 := t.property.2
    set r := min δ (min (t : ℝ) (1 - t)) with hr
    have hr0 : 0 < r := lt_min hδ (lt_min ht0 (by linarith))
    have hrδ : r ≤ δ := min_le_left _ _
    have hrt : r ≤ t := (min_le_right _ _).trans (min_le_left _ _)
    have hrt' : r ≤ 1 - t := (min_le_right _ _).trans (min_le_right _ _)
    refine ⟨interval i t r, (isOpen_interval i t r).mem_nhds ⟨rfl, by simpa using hr0⟩,
      ⟨pt i t, ⟨rfl, by simpa using hr0⟩, fun y hy ↦ ?_⟩, fun y hy ↦ hUW ?_⟩
    · cases y with
      | a => exact hy.elim
      | b => exact hy.elim
      | pt j s =>
        obtain ⟨rfl, hs⟩ := (hy : j = i ∧ |(s : ℝ) - t| < r)
        have key : ∀ σ : unitInterval, |((t : ℝ) + σ * (s - t)) - t| < r := fun σ ↦ by
          rw [add_sub_cancel_left, abs_mul, abs_of_nonneg σ.property.1]
          exact (mul_le_of_le_one_left (abs_nonneg _) σ.property.2).trans_lt hs
        have hmem : ∀ σ : unitInterval, (t : ℝ) + σ * (s - t) ∈ Ioo (0 : ℝ) 1 := fun σ ↦ by
          have := abs_sub_lt_iff.mp (key σ)
          constructor <;> linarith [this.1, this.2]
        refine ⟨⟨⟨fun σ ↦ strand j ((t : ℝ) + σ * (s - t)), (continuous_strand j).comp
          (continuous_const.add (continuous_subtypeVal.mul continuous_const))⟩, ?_, ?_⟩,
          fun σ ↦ ?_⟩
        · change strand j ((t : ℝ) + (0 : ℝ) * (s - t)) = pt j t
          rw [zero_mul, add_zero]; exact strand_of_mem t.property
        · change strand j ((t : ℝ) + (1 : ℝ) * (s - t)) = pt j s
          rw [one_mul, add_sub_cancel]; exact strand_of_mem s.property
        · change strand j ((t : ℝ) + σ * (s - t)) ∈ interval j t r
          rw [strand_of_mem (hmem σ)]
          exact ⟨rfl, key σ⟩
    · cases y with
      | a => exact hy.elim
      | b => exact hy.elim
      | pt j s =>
        obtain ⟨rfl, hs⟩ := (hy : j = i ∧ |(s : ℝ) - t| < r)
        exact hδU s (hs.trans_le hrδ)

/-- A strand point is separated from any other point by disjoint open sets. -/
theorem exists_separation (i : ℝ) (t : Ioo (0 : ℝ) 1) (y : Strands) (hy : y ≠ pt i t) :
    ∃ U V : Set Strands, IsOpen U ∧ IsOpen V ∧ pt i t ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  have ht0 := t.property.1
  have ht1 := t.property.2
  cases y with
  | a =>
    refine ⟨interval i t (t / 2), nbhdA {i} (fun _ ↦ t / 2), isOpen_interval _ _ _,
      isOpen_nbhdA _ (fun _ ↦ by linarith), ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩,
      trivial,
      disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
    cases z with
    | a => exact hzU
    | b => exact hzU
    | pt j s =>
      obtain ⟨rfl, hs⟩ := (hzU : j = i ∧ |(s : ℝ) - t| < t / 2)
      have hzV' : (s : ℝ) < t / 2 ∨ (j ∉ ({j} : Finset ℝ) ∧ (s : ℝ) < 1 / 2 + t / 2) := hzV
      have := (abs_sub_lt_iff.mp hs).2
      rcases hzV' with h | ⟨h, -⟩
      · linarith
      · exact h (Finset.mem_singleton_self j)
  | b =>
    refine ⟨interval i t ((1 - t) / 2), nbhdB {i} (fun _ ↦ (1 - t) / 2), isOpen_interval _ _ _,
      isOpen_nbhdB (countable_singleton i) (fun _ ↦ by linarith),
      ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩, trivial, disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
    cases z with
    | a => exact hzU
    | b => exact hzU
    | pt j s =>
      obtain ⟨rfl, hs⟩ := (hzU : j = i ∧ |(s : ℝ) - t| < (1 - t) / 2)
      have hzV' : 1 - (1 - t) / 2 < (s : ℝ) ∨
          (j ∉ ({j} : Set ℝ) ∧ 1 / 2 - (1 - t) / 2 < (s : ℝ)) := hzV
      have := (abs_sub_lt_iff.mp hs).1
      rcases hzV' with h | ⟨h, -⟩
      · linarith
      · exact h rfl
  | pt j s =>
    by_cases hji : j = i
    · subst hji
      have hst : (s : ℝ) ≠ t := fun h ↦ hy (by rw [Subtype.ext h])
      have hpos : 0 < |(s : ℝ) - t| := abs_pos.mpr (sub_ne_zero.mpr hst)
      refine ⟨interval j t (|(s : ℝ) - t| / 2), interval j s (|(s : ℝ) - t| / 2),
        isOpen_interval _ _ _, isOpen_interval _ _ _, ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩,
        ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩, disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
      cases z with
      | a => exact hzU
      | b => exact hzU
      | pt k w =>
        obtain ⟨-, h₁⟩ := (hzU : k = j ∧ |(w : ℝ) - t| < |(s : ℝ) - t| / 2)
        obtain ⟨-, h₂⟩ := (hzV : k = j ∧ |(w : ℝ) - s| < |(s : ℝ) - t| / 2)
        have : |(s : ℝ) - t| ≤ |(w : ℝ) - t| + |(w : ℝ) - s| := by
          calc |(s : ℝ) - t| = |((w : ℝ) - t) - ((w : ℝ) - s)| := by ring_nf
            _ ≤ |(w : ℝ) - t| + |(w : ℝ) - s| := abs_sub _ _
        linarith
    · refine ⟨interval i t 1, interval j s 1, isOpen_interval _ _ _, isOpen_interval _ _ _,
        ⟨rfl, by rw [sub_self, abs_zero]; linarith⟩, ⟨rfl, by simp⟩,
        disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
      cases z with
      | a => exact hzU
      | b => exact hzU
      | pt k w =>
        obtain ⟨rfl, -⟩ := (hzU : k = i ∧ |(w : ℝ) - t| < 1)
        exact hji (hzV : k = j ∧ _).1.symm

/-- The index of the strand of a point (`0` for the end points). -/
def index : Strands → ℝ
  | pt i _ => i
  | _ => 0

/-- No sequence converges to both `a` and `b`. -/
theorem not_tendsto_a_b {u : ℕ → Strands} (ha : Tendsto u atTop (𝓝 a))
    (hb : Tendsto u atTop (𝓝 b)) : False := by
  have hC : (range (index ∘ u)).Countable := countable_range _
  obtain ⟨n, hn₁, hn₂⟩ := ((ha.eventually ((isOpen_nbhdA ∅ (ε := fun _ ↦ 1 / 4)
    (fun _ ↦ by norm_num)).mem_nhds trivial)).and (hb.eventually ((isOpen_nbhdB hC
    (ε := fun _ ↦ 1 / 4) (fun _ ↦ by norm_num)).mem_nhds trivial))).exists
  have hi : index (u n) ∈ range (index ∘ u) := ⟨n, rfl⟩
  revert hn₁ hn₂ hi
  cases u n with
  | a => exact fun _ h _ ↦ h
  | b => exact fun h _ _ ↦ h
  | pt i t =>
    intro hn₁ hn₂ hi
    have h₁ : (t : ℝ) < 1 / 4 ∨ (i ∉ (∅ : Finset ℝ) ∧ (t : ℝ) < 1 / 2 + 1 / 4) := hn₁
    have h₂ : 1 - 1 / 4 < (t : ℝ) ∨ (i ∉ range (index ∘ u) ∧ 1 / 2 - 1 / 4 < (t : ℝ)) := hn₂
    rcases h₂ with h₂ | ⟨h₂, -⟩
    · rcases h₁ with h₁ | ⟨-, h₁⟩ <;> linarith
    · exact h₂ hi

instance : UniqueSequentialLimitsSpace Strands := by
  refine ⟨fun {u x y} hx hy ↦ ?_⟩
  by_contra hxy
  have key : ∀ U V : Set Strands, IsOpen U → IsOpen V → x ∈ U → y ∈ V → Disjoint U V → False :=
    fun U V hU hV hxU hyV hUV ↦
      let ⟨_, hn₁, hn₂⟩ :=
        ((hx.eventually (hU.mem_nhds hxU)).and (hy.eventually (hV.mem_nhds hyV))).exists
      disjoint_left.mp hUV hn₁ hn₂
  cases x with
  | pt i t =>
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := exists_separation i t y (Ne.symm hxy)
    exact key U V hU hV hxU hyV hUV
  | a =>
    cases y with
    | pt j s =>
      obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := exists_separation j s a hxy
      exact key V U hV hU hxV hyU hUV.symm
    | a => exact hxy rfl
    | b => exact not_tendsto_a_b hx hy
  | b =>
    cases y with
    | pt j s =>
      obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := exists_separation j s b hxy
      exact key V U hV hU hxV hyU hUV.symm
    | a => exact not_tendsto_a_b hy hx
    | b => exact hxy rfl

/-- The point `a` together with the first halves of all strands. -/
def firstHalves : Set Strands := {x | match x with
  | a => True
  | b => False
  | pt _ t => (t : ℝ) ≤ 1 / 2}

theorem isCompact_firstHalves : IsCompact firstHalves := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (show a ∈ firstHalves from trivial))
  obtain ⟨F, ε, hε, hF⟩ := (isOpen_iff.mp (hU i₀)).2.1 hi₀
  have hL : IsCompact (⋃ i ∈ F, strand i '' Icc 0 (1 / 2)) :=
    F.isCompact_biUnion fun i _ ↦ isCompact_Icc.image (continuous_strand i)
  have hLK : (⋃ i ∈ F, strand i '' Icc 0 (1 / 2)) ⊆ firstHalves := by
    intro x hx
    obtain ⟨i, -, r, hr, rfl⟩ := mem_iUnion₂.mp hx
    by_cases hr0 : 0 < r
    · rw [strand_of_mem ⟨hr0, by linarith [hr.2]⟩]
      exact hr.2
    · rw [strand_of_nonpos (not_lt.mp hr0)]
      trivial
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover U hU (hLK.trans hcov)
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  cases x with
  | a => exact mem_biUnion (Finset.mem_insert_self _ _) hi₀
  | b => exact hx.elim
  | pt i s =>
    have hs : (s : ℝ) ≤ 1 / 2 := hx
    by_cases hiF : i ∈ F
    · have hmem : pt i s ∈ ⋃ i ∈ F, strand i '' Icc 0 (1 / 2) :=
        mem_biUnion hiF ⟨s, ⟨s.property.1.le, hs⟩, strand_of_mem s.property⟩
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht hmem)
      exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj
    · exact mem_biUnion (Finset.mem_insert_self _ _)
        (hF i s (Or.inr ⟨hiF, by linarith [hε i]⟩))

theorem b_mem_closure_firstHalves : b ∈ closure firstHalves := by
  refine mem_closure_iff.mpr fun o ho hbo ↦ ?_
  obtain ⟨C, hC, ε, hε, hU⟩ := (isOpen_iff.mp ho).2.2 hbo
  obtain ⟨i, hi⟩ : ∃ i, i ∉ C := by
    by_contra h
    push Not at h
    exact Cardinal.not_countable_real (hC.mono fun i _ ↦ h i)
  let t : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
  refine ⟨pt i t, hU i t (Or.inr ⟨hi, ?_⟩), show (1 / 2 : ℝ) ≤ 1 / 2 from le_rfl⟩
  change 1 / 2 - ε i < 1 / 2
  linarith [hε i]

theorem not_kcSpace : ¬ KCSpace Strands := fun h ↦ by
  have := (h.isClosed_of_isCompact _ isCompact_firstHalves).closure_eq ▸
    b_mem_closure_firstHalves
  exact this

theorem not_kcSquare : ¬ KCSquare Strands := fun h ↦ by
  have hc := h.kc.isClosed_of_isCompact (firstHalves ×ˢ {a})
    (isCompact_firstHalves.prod isCompact_singleton)
  have hmem : (b, a) ∈ closure (firstHalves ×ˢ ({a} : Set Strands)) := by
    rw [closure_prod_eq]
    exact ⟨b_mem_closure_firstHalves, subset_closure rfl⟩
  rw [hc.closure_eq] at hmem
  exact hmem.1

end Strands

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ThetaSpace
section _Consolidated_004

/-!
# Theta spaces: many arcs between two points, with filtered neighbourhoods

Fix a type `ι` and a filter `F` on `ι`. The space `TP F` consists of two points `x` and `y` and,
for each `i ∈ ι`, an open arc `{b i t | 0 < t < 1}` joining them. A set `U` is open when each of
its traces on the arcs is open, when `x ∈ U` forces `U` to contain an initial segment of every
arc and the whole first half `(0, 1/2]` of the arcs indexed by some member of `F`, and
symmetrically for `y` with final segments and second halves.

* Every arc, closed up with `x` and `y`, is a continuous image of `[0, 1]`. The open set of points
  of `U` whose initial segment lies in `U` is an arc-connected neighbourhood of `x` (two of its
  points are joined through `x`, or along their common arc), so `TP F` is locally arc connected.
* If `F` contains the complements of countable sets and `ι` is uncountable (we use the
  co-countable filter on `ℝ`), every compact set meets only finitely many arcs; such a set lies
  in the closed Hausdorff subspace formed by `x`, `y` and finitely many arcs, so it is closed, and
  likewise in the square. Thus `TP F` and its square are KC (hence `TP F` has unique sequential
  limits), while `x` and `y` cannot be separated: their neighbourhoods share the midpoint of an arc
  indexed by a member of `F`.
* If `F` is a free ultrafilter on `ℕ`, deleting `x`, `y` and the rational points of every arc
  leaves a totally disconnected set, so there is a countable dispersion set. The midpoints of the
  arcs accumulate at `x`, but a sequence of midpoints converging to `x` would make its sequence of
  indices converge to `F`, which is impossible in `βℕ`; so the set of midpoints is sequentially
  closed but not closed, and `TP F` is not sequential.

The declarations are in the namespace `TopologyByExample.ThetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.ThetaSpace

/-- The open unit interval, parametrising the arcs. -/
abbrev J : Type := Ioo (0 : ℝ) 1

/-- Points of the theta space over a filter `F` on `ι`. -/
inductive TP {ι : Type} (F : Filter ι) : Type
  /-- The first end point. -/
  | x : TP F
  /-- The second end point. -/
  | y : TP F
  /-- The point with parameter `t` on the arc `i`. -/
  | b (i : ι) (t : J) : TP F

namespace TP

variable {ι : Type} {F : Filter ι}

theorem b_injective {i j : ι} {s t : J} (h : (b i s : TP F) = b j t) : i = j ∧ s = t := by
  cases h; exact ⟨rfl, rfl⟩

/-- The trace of a set on the arc `i`. -/
def sl (U : Set (TP F)) (i : ι) : Set J := {t | b i t ∈ U}

/-- The neighbourhood condition at `x`. -/
def XCond (F : Filter ι) (U : Set (TP F)) : Prop :=
  (∀ i, ∃ ε > 0, ∀ t : J, (t : ℝ) < ε → b i t ∈ U) ∧
    {i | ∀ t : J, (t : ℝ) ≤ 1 / 2 → b i t ∈ U} ∈ F

/-- The neighbourhood condition at `y`. -/
def YCond (F : Filter ι) (U : Set (TP F)) : Prop :=
  (∀ i, ∃ ε > 0, ∀ t : J, 1 - ε < (t : ℝ) → b i t ∈ U) ∧
    {i | ∀ t : J, 1 / 2 ≤ (t : ℝ) → b i t ∈ U} ∈ F

theorem XCond.mono {U V : Set (TP F)} (h : XCond F U) (hUV : U ⊆ V) : XCond F V :=
  ⟨fun i ↦ let ⟨ε, hε, h'⟩ := h.1 i; ⟨ε, hε, fun t ht ↦ hUV (h' t ht)⟩,
    mem_of_superset h.2 fun _ hi t ht ↦ hUV (hi t ht)⟩

theorem YCond.mono {U V : Set (TP F)} (h : YCond F U) (hUV : U ⊆ V) : YCond F V :=
  ⟨fun i ↦ let ⟨ε, hε, h'⟩ := h.1 i; ⟨ε, hε, fun t ht ↦ hUV (h' t ht)⟩,
    mem_of_superset h.2 fun _ hi t ht ↦ hUV (hi t ht)⟩

theorem XCond.inter {U V : Set (TP F)} (hU : XCond F U) (hV : XCond F V) : XCond F (U ∩ V) := by
  refine ⟨fun i ↦ ?_, mem_of_superset (inter_mem hU.2 hV.2) fun i hi t ht ↦ ⟨hi.1 t ht, hi.2 t ht⟩⟩
  obtain ⟨ε, hε, h⟩ := hU.1 i
  obtain ⟨δ, hδ, h'⟩ := hV.1 i
  exact ⟨min ε δ, lt_min hε hδ, fun t ht ↦
    ⟨h t (ht.trans_le (min_le_left _ _)), h' t (ht.trans_le (min_le_right _ _))⟩⟩

theorem YCond.inter {U V : Set (TP F)} (hU : YCond F U) (hV : YCond F V) : YCond F (U ∩ V) := by
  refine ⟨fun i ↦ ?_, mem_of_superset (inter_mem hU.2 hV.2) fun i hi t ht ↦ ⟨hi.1 t ht, hi.2 t ht⟩⟩
  obtain ⟨ε, hε, h⟩ := hU.1 i
  obtain ⟨δ, hδ, h'⟩ := hV.1 i
  refine ⟨min ε δ, lt_min hε hδ, fun t ht ↦ ⟨h t ?_, h' t ?_⟩⟩
  · linarith [min_le_left ε δ]
  · linarith [min_le_right ε δ]

instance : TopologicalSpace (TP F) where
  IsOpen U := (∀ i, IsOpen (sl U i)) ∧ (x ∈ U → XCond F U) ∧ (y ∈ U → YCond F U)
  isOpen_univ := ⟨fun _ ↦ by simp [sl], fun _ ↦ ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩,
    by simp⟩, fun _ ↦ ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩, by simp⟩⟩
  isOpen_inter U V hU hV := ⟨fun i ↦ (hU.1 i).inter (hV.1 i),
    fun h ↦ (hU.2.1 h.1).inter (hV.2.1 h.2), fun h ↦ (hU.2.2 h.1).inter (hV.2.2 h.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i ↦ ?_, fun ⟨u, hu, hxu⟩ ↦ ((hS u hu).2.1 hxu).mono (subset_sUnion_of_mem hu),
      fun ⟨u, hu, hyu⟩ ↦ ((hS u hu).2.2 hyu).mono (subset_sUnion_of_mem hu)⟩
    have : sl (⋃₀ S) i = ⋃ u ∈ S, sl u i := by ext; simp [sl]
    rw [this]
    exact isOpen_biUnion fun u hu ↦ (hS u hu).1 i

theorem isOpen_iff {U : Set (TP F)} :
    IsOpen U ↔ (∀ i, IsOpen (sl U i)) ∧ (x ∈ U → XCond F U) ∧ (y ∈ U → YCond F U) := Iff.rfl

/-- The points of an arc with parameter in `S`. -/
def bo (i : ι) (S : Set J) : Set (TP F) := {p | ∃ t ∈ S, p = b i t}

theorem isOpen_bo (i : ι) {S : Set J} (hS : IsOpen S) : IsOpen (bo (F := F) i S) := by
  have hx : (x : TP F) ∉ bo i S := by rintro ⟨_, _, h⟩; cases h
  have hy : (y : TP F) ∉ bo i S := by rintro ⟨_, _, h⟩; cases h
  refine ⟨fun j ↦ ?_, fun h ↦ (hx h).elim, fun h ↦ (hy h).elim⟩
  by_cases hj : j = i
  · subst hj
    convert hS
    ext t
    simp only [sl, bo, mem_ofPred_eq]
    exact ⟨fun ⟨s, hs, h⟩ ↦ (b_injective h).2 ▸ hs, fun h ↦ ⟨t, h, rfl⟩⟩
  · convert isOpen_empty
    ext t
    simp only [sl, bo, mem_ofPred_eq, mem_empty_iff_false, iff_false]
    exact fun ⟨s, _, h⟩ ↦ hj (b_injective h).1

/-! ### Arcs -/

/-- The closed arc `i`, parametrised by `[0, 1]`. -/
noncomputable def br (i : ι) (t : Icc (0 : ℝ) 1) : TP F :=
  if h₀ : (t : ℝ) = 0 then x else if h₁ : (t : ℝ) = 1 then y else
    b i ⟨t, lt_of_le_of_ne t.property.1 (Ne.symm h₀), lt_of_le_of_ne t.property.2 h₁⟩

theorem br_zero (i : ι) : br (F := F) i ⟨0, by simp⟩ = x := by simp [br]

theorem br_one (i : ι) : br (F := F) i ⟨1, by simp⟩ = y := by simp [br]

theorem br_mem (i : ι) (t : J) : br (F := F) i ⟨t, t.property.1.le, t.property.2.le⟩ = b i t := by
  simp [br, t.property.1.ne', t.property.2.ne]

theorem br_eq_x {i : ι} {t : Icc (0 : ℝ) 1} : br (F := F) i t = x ↔ (t : ℝ) = 0 := by
  unfold br
  split_ifs <;> simp_all

theorem br_eq_y {i : ι} {t : Icc (0 : ℝ) 1} : br (F := F) i t = y ↔ (t : ℝ) = 1 := by
  unfold br
  split_ifs <;> simp_all

theorem br_eq_b' {i j : ι} {t : Icc (0 : ℝ) 1} {s : J} :
    br (F := F) i t = b j s ↔ i = j ∧ (t : ℝ) = s := by
  unfold br
  split_ifs with h₀ h₁
  · simp only [false_iff, not_and]
    exact fun _ h ↦ s.property.1.ne' (h ▸ h₀)
  · simp only [false_iff, not_and]
    exact fun _ h ↦ s.property.2.ne (h ▸ h₁)
  · simp [Subtype.ext_iff]

/-- Equal points on two closed arcs are a common end point, or the same point of one arc. -/
theorem br_eq_br {i j : ι} {s t : Icc (0 : ℝ) 1} (h : br (F := F) i s = br j t) :
    ((s : ℝ) = 0 ∧ (t : ℝ) = 0) ∨ ((s : ℝ) = 1 ∧ (t : ℝ) = 1) ∨ (i = j ∧ s = t) := by
  cases hp : br (F := F) i s with
  | x => rw [hp] at h; exact Or.inl ⟨br_eq_x.1 hp, br_eq_x.1 h.symm⟩
  | y => rw [hp] at h; exact Or.inr (Or.inl ⟨br_eq_y.1 hp, br_eq_y.1 h.symm⟩)
  | b k r =>
    rw [hp] at h
    obtain ⟨rfl, h₁⟩ := br_eq_b'.1 hp
    obtain ⟨rfl, h₂⟩ := br_eq_b'.1 h.symm
    exact Or.inr (Or.inr ⟨rfl, Subtype.ext (h₁.trans h₂.symm)⟩)

theorem br_injective (i : ι) : Function.Injective (br (F := F) i) := by
  intro s t h
  rcases br_eq_br h with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨-, h₁⟩
  · exact Subtype.ext (h₁.trans h₂.symm)
  · exact Subtype.ext (h₁.trans h₂.symm)
  · exact h₁

theorem continuous_br (i : ι) : Continuous (br (F := F) i) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun t ht ↦ ?_
  by_cases h₀ : (t : ℝ) = 0
  · have hx : x ∈ U := by simpa [br, h₀] using ht
    obtain ⟨ε, hε, hεU⟩ := (hU.2.1 hx).1 i
    refine ⟨{s | (s : ℝ) < min ε 1}, fun s hs ↦ ?_,
      isOpen_lt continuous_subtypeVal continuous_const, by
        change (t : ℝ) < min ε 1
        rw [h₀]
        exact lt_min hε one_pos⟩
    have hs' : (s : ℝ) < min ε 1 := hs
    by_cases hs₀ : (s : ℝ) = 0
    · simpa [br, hs₀] using hx
    · have hs₁ : (s : ℝ) ≠ 1 := by linarith [min_le_right ε 1]
      simp only [mem_preimage, br, hs₀, hs₁, ↓reduceDIte]
      exact hεU _ (hs'.trans_le (min_le_left _ _))
  by_cases h₁ : (t : ℝ) = 1
  · have hy : y ∈ U := by simpa [br, h₁] using ht
    obtain ⟨ε, hε, hεU⟩ := (hU.2.2 hy).1 i
    refine ⟨{s | max (1 - ε) 0 < (s : ℝ)}, fun s hs ↦ ?_,
      isOpen_lt continuous_const continuous_subtypeVal, by
        change max (1 - ε) 0 < (t : ℝ)
        rw [h₁]
        exact max_lt (by linarith) one_pos⟩
    have hs' : max (1 - ε) 0 < (s : ℝ) := hs
    by_cases hs₁ : (s : ℝ) = 1
    · have hs₀ : (s : ℝ) ≠ 0 := by rw [hs₁]; norm_num
      simpa [br, hs₀, hs₁] using hy
    · have hs₀ : (s : ℝ) ≠ 0 := by linarith [le_max_right (1 - ε) 0]
      simp only [mem_preimage, br, hs₀, hs₁, ↓reduceDIte]
      exact hεU _ ((le_max_left _ _).trans_lt hs')
  · set t' : J := ⟨t, lt_of_le_of_ne t.property.1 (Ne.symm h₀), lt_of_le_of_ne t.property.2 h₁⟩
      with ht'
    have htU : b i t' ∈ U := by
      simpa [br, h₀, h₁] using ht
    obtain ⟨W, hW, hWsl⟩ := isOpen_induced_iff.1 (hU.1 i)
    have htW : (t : ℝ) ∈ W := by
      have : t' ∈ sl U i := htU
      rw [← hWsl] at this
      exact this
    refine ⟨{s | (s : ℝ) ∈ W ∩ Ioo 0 1}, fun s hs ↦ ?_,
      (hW.inter isOpen_Ioo).preimage continuous_subtypeVal,
      ⟨htW, lt_of_le_of_ne t.property.1 (Ne.symm h₀), lt_of_le_of_ne t.property.2 h₁⟩⟩
    obtain ⟨hsW, hs0, hs1⟩ := hs
    have : (⟨s, hs0, hs1⟩ : J) ∈ sl U i := by rw [← hWsl]; exact hsW
    change br i s ∈ U
    rw [show br (F := F) i s = b i ⟨s, hs0, hs1⟩ from br_eq_b'.2 ⟨rfl, rfl⟩]
    exact this

theorem lt_add_mul_sub {lo a c r : ℝ} (ha : lo < a) (hc : lo < c) (h0 : 0 ≤ r) (h1 : r ≤ 1) :
    lo < a + r * (c - a) := by
  rcases h0.eq_or_lt with rfl | h0
  · simpa using ha
  · nlinarith [mul_pos h0 (sub_pos.2 hc), mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 ha).le]

theorem add_mul_sub_lt {hi a c r : ℝ} (ha : a < hi) (hc : c < hi) (h0 : 0 ≤ r) (h1 : r ≤ 1) :
    a + r * (c - a) < hi := by
  rcases h0.eq_or_lt with rfl | h0
  · simpa using ha
  · nlinarith [mul_pos h0 (sub_pos.2 hc), mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 ha).le]

/-- The affine path in `[0, 1]` from `a` to `c`. -/
noncomputable def aff (a c : Icc (0 : ℝ) 1) : Path a c where
  toFun s := ⟨a + s * (c - a), by
    constructor <;> nlinarith [a.property.1, a.property.2, c.property.1, c.property.2,
      s.property.1, s.property.2]⟩
  continuous_toFun := by fun_prop
  source' := by ext; simp
  target' := by ext; simp

theorem aff_apply (a c : Icc (0 : ℝ) 1) (s : unitInterval) :
    ((aff a c s : Icc (0 : ℝ) 1) : ℝ) = a + s * (c - a) := rfl

theorem aff_injective {a c : Icc (0 : ℝ) 1} (h : a ≠ c) : Function.Injective (aff a c) := by
  intro s t hst
  have := congrArg Subtype.val hst
  simp only [aff_apply] at this
  have hca : (c : ℝ) - a ≠ 0 := sub_ne_zero.2 fun h' ↦ h (Subtype.ext h'.symm)
  exact Subtype.ext (mul_right_cancel₀ hca (by linarith))

/-- The arc `i` between the parameters `a` and `c`. -/
noncomputable def seg (i : ι) (a c : Icc (0 : ℝ) 1) : Path (br (F := F) i a) (br i c) :=
  (aff a c).map (continuous_br i)

theorem seg_apply (i : ι) (a c : Icc (0 : ℝ) 1) (s : unitInterval) :
    seg (F := F) i a c s = br i (aff a c s) := rfl

theorem seg_injective (i : ι) {a c : Icc (0 : ℝ) 1} (h : a ≠ c) :
    Function.Injective (seg (F := F) i a c) :=
  (br_injective i).comp (aff_injective h)

/-- Two injective paths meeting only at the junction concatenate to an injective path. -/
theorem injective_trans {X : Type*} [TopologicalSpace X] {a c d : X} (γ : Path a c) (δ : Path c d)
    (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (h : ∀ s t, γ s = δ t → (s : ℝ) = 1 ∧ (t : ℝ) = 0) : Function.Injective (γ.trans δ) := by
  have key : ∀ s t : unitInterval, (s : ℝ) ≤ 1 / 2 → ¬ (t : ℝ) ≤ 1 / 2 →
      (γ.trans δ) s ≠ (γ.trans δ) t := by
    intro s t hs ht heq
    rw [Path.trans_apply, Path.trans_apply, dite_eq_left hs, dite_eq_right ht] at heq
    have := (h _ _ heq).2
    simp only at this
    exact ht (by linarith)
  intro s t hst
  by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
  · rw [Path.trans_apply, Path.trans_apply, dite_eq_left hs, dite_eq_left ht] at hst
    have := congrArg Subtype.val (hγ hst)
    exact Subtype.ext (by simp only at this; linarith)
  · exact (key s t hs ht hst).elim
  · exact (key t s ht hs hst.symm).elim
  · rw [Path.trans_apply, Path.trans_apply, dite_eq_right hs, dite_eq_right ht] at hst
    have := congrArg Subtype.val (hδ hst)
    exact Subtype.ext (by simp only at this; linarith)

/-- A path whose values lie in `V`, as a path in `V`. -/
def pathIn {X : Type*} [TopologicalSpace X] {V : Set X} {p q : V} (γ : Path (p : X) q)
    (h : ∀ s, γ s ∈ V) : Path p q where
  toFun s := ⟨γ s, h s⟩
  continuous_toFun := γ.continuous.subtype_mk _
  source' := Subtype.ext γ.source
  target' := Subtype.ext γ.target

theorem pathIn_injective {X : Type*} [TopologicalSpace X] {V : Set X} {p q : V}
    {γ : Path (p : X) q} (h : ∀ s, γ s ∈ V) (hγ : Function.Injective γ) :
    Function.Injective (pathIn γ h) := fun _ _ hst ↦ hγ (congrArg Subtype.val hst)

/-! ### Local arc connectedness -/

/-- The flip exchanging the two end points and reversing the arcs. -/
def flip : TP F → TP F
  | x => y
  | y => x
  | b i t => b i ⟨1 - t, by linarith [t.property.2], by linarith [t.property.1]⟩

theorem flip_flip (p : TP F) : flip (flip p) = p := by
  cases p with
  | x => rfl
  | y => rfl
  | b i t => simp [flip]

theorem continuous_flip : Continuous (flip (F := F)) := by
  refine continuous_def.2 fun U hU ↦ ⟨fun i ↦ ?_, fun hx ↦ ?_, fun hy ↦ ?_⟩
  · have hσ : Continuous fun t : J ↦
        (⟨1 - t, by linarith [t.property.2], by linarith [t.property.1]⟩ : J) :=
      (continuous_const.sub continuous_subtypeVal).subtype_mk _
    exact (hU.1 i).preimage hσ
  · obtain ⟨h₁, h₂⟩ := hU.2.2 hx
    refine ⟨fun i ↦ ?_, mem_of_superset h₂ fun i hi t ht ↦ hi _ (by simp; linarith)⟩
    obtain ⟨ε, hε, h⟩ := h₁ i
    exact ⟨ε, hε, fun t ht ↦ h _ (by simp; linarith)⟩
  · obtain ⟨h₁, h₂⟩ := hU.2.1 hy
    refine ⟨fun i ↦ ?_, mem_of_superset h₂ fun i hi t ht ↦ hi _ (by simp; linarith)⟩
    obtain ⟨ε, hε, h⟩ := h₁ i
    exact ⟨ε, hε, fun t ht ↦ h _ (by simp; linarith)⟩

/-- The flip as a homeomorphism. -/
def flipHomeomorph : TP F ≃ₜ TP F where
  toFun := flip
  invFun := flip
  left_inv := flip_flip
  right_inv := flip_flip
  continuous_toFun := continuous_flip
  continuous_invFun := continuous_flip

/-- The star of `U` at `x`: `x` and the points whose initial segment lies in `U`. -/
def star (U : Set (TP F)) : Set (TP F) :=
  {p | p = x ∨ ∃ i t, p = b i t ∧ ∀ s : J, s ≤ t → b i s ∈ U}

theorem star_subset {U : Set (TP F)} (hx : x ∈ U) : star U ⊆ U := by
  rintro p (rfl | ⟨i, t, rfl, h⟩)
  · exact hx
  · exact h t le_rfl

theorem isOpen_star {U : Set (TP F)} (hU : IsOpen U) (hx : x ∈ U) : IsOpen (star U) := by
  refine ⟨fun i ↦ isOpen_iff_forall_mem_open.2 fun t ht ↦ ?_, fun _ ↦ ?_,
    fun h ↦ by rcases h with h | ⟨_, _, h, _⟩ <;> cases h⟩
  · obtain ⟨i', t', he, hseg⟩ := (show b i t ∈ star U from ht).resolve_left (by simp)
    obtain ⟨rfl, rfl⟩ := b_injective he
    obtain ⟨W, hW, hWsl⟩ := isOpen_induced_iff.1 (hU.1 i)
    have htW : (t : ℝ) ∈ W := by
      have : t ∈ sl U i := hseg t le_rfl
      rw [← hWsl] at this
      exact this
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hW _ htW
    refine ⟨{s | (s : ℝ) < t + δ}, fun s hs ↦ Or.inr ⟨i, s, rfl, fun r hr ↦ ?_⟩,
      isOpen_lt continuous_subtypeVal continuous_const, by simp [hδ]⟩
    by_cases hrt : r ≤ t
    · exact hseg r hrt
    · have hr' : (r : ℝ) ∈ W := hball (by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        have : (t : ℝ) < r := not_le.1 hrt
        have : (r : ℝ) ≤ s := hr
        have : (s : ℝ) < t + δ := hs
        constructor <;> linarith)
      have : r ∈ sl U i := by rw [← hWsl]; exact hr'
      exact this
  · obtain ⟨h₁, h₂⟩ := hU.2.1 hx
    refine ⟨fun i ↦ ?_, mem_of_superset h₂ fun i hi t ht ↦
      Or.inr ⟨i, t, rfl, fun s hs ↦ hi s (le_trans (show (s : ℝ) ≤ t from hs) ht)⟩⟩
    obtain ⟨ε, hε, h⟩ := h₁ i
    exact ⟨ε, hε, fun t ht ↦ Or.inr ⟨i, t, rfl, fun s hs ↦
      h s (lt_of_le_of_lt (show (s : ℝ) ≤ t from hs) ht)⟩⟩

/-- The path from `x` along the arc `i` to the parameter `t`. -/
noncomputable def toB (i : ι) (t : J) : Path (x : TP F) (b i t) :=
  (seg i ⟨0, by simp⟩ ⟨t, t.property.1.le, t.property.2.le⟩).cast (br_zero i).symm
    (br_mem i t).symm

theorem toB_apply (i : ι) (t : J) (s : unitInterval) :
    toB (F := F) i t s = br i (aff ⟨0, by simp⟩ ⟨t, t.property.1.le, t.property.2.le⟩ s) := rfl

theorem toB_injective (i : ι) (t : J) : Function.Injective (toB (F := F) i t) :=
  seg_injective i (fun h ↦ t.property.1.ne (congrArg Subtype.val h))

theorem toB_mem_star {U : Set (TP F)} {i : ι} {t : J} (ht : b i t ∈ star U) (s : unitInterval) :
    toB i t s ∈ star U := by
  obtain ⟨i', t', he, hseg⟩ := ht.resolve_left (by simp)
  obtain ⟨rfl, rfl⟩ := b_injective he
  rw [toB_apply]
  unfold br
  split_ifs with h₀ h₁
  · exact Or.inl rfl
  · exfalso
    simp only [aff_apply] at h₁
    nlinarith [t.property.2, s.property.2, s.property.1, t.property.1]
  · refine Or.inr ⟨i, _, rfl, fun r hr ↦ hseg r (le_trans hr ?_)⟩
    change (_ : ℝ) ≤ t
    simp only [aff_apply]
    nlinarith [t.property.1, s.property.2]

instance injectivelyPathConnectedSpace_star (U : Set (TP F)) : InjectivelyPathConnectedSpace
    (star U) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  -- arcs from `x`
  have hx : (x : TP F) ∈ star U := Or.inl rfl
  let fromX : ∀ (i : ι) (t : J) (ht : b i t ∈ star U), Path (⟨x, hx⟩ : star U) ⟨b i t, ht⟩ :=
    fun i t ht ↦ pathIn (toB i t) (toB_mem_star ht)
  have fromX_inj : ∀ i t ht, Function.Injective (fromX i t ht) := fun i t _ ↦
    pathIn_injective _ (toB_injective i t)
  have hp' := hp
  have hq' := hq
  rcases hp' with rfl | ⟨i, t, rfl, -⟩ <;> rcases hq' with rfl | ⟨j, s, rfl, -⟩
  · exact (hpq rfl).elim
  · exact ⟨fromX j s _, fromX_inj j s _⟩
  · exact ⟨(fromX i t hp).symm, (fromX_inj i t hp).comp fun _ _ h ↦ by simpa using h⟩
  · by_cases hij : i = j
    · subst hij
      have hts : t ≠ s := fun h ↦ hpq (by subst h; rfl)
      have hne : (⟨t, t.property.1.le, t.property.2.le⟩ : Icc (0 : ℝ) 1) ≠
          ⟨s, s.property.1.le, s.property.2.le⟩ :=
        fun h ↦ hts (Subtype.ext (Subtype.mk.inj h))
      let γ : Path (b i t : TP F) (b i s) :=
        (seg i ⟨t, t.property.1.le, t.property.2.le⟩ ⟨s, s.property.1.le, s.property.2.le⟩).cast
          (br_mem i t).symm (br_mem i s).symm
      have hmem : ∀ r, γ r ∈ star U := fun r ↦ by
        obtain ⟨_, _, he, hsegt⟩ := hp.resolve_left (by simp)
        obtain ⟨_, _, he', hsegs⟩ := hq.resolve_left (by simp)
        obtain ⟨rfl, rfl⟩ := b_injective he
        obtain ⟨rfl, rfl⟩ := b_injective he'
        change br i (aff _ _ r) ∈ star U
        unfold br
        split_ifs with h₀ h₁
        · exact Or.inl rfl
        · exfalso
          simp only [aff_apply] at h₁
          exact (add_mul_sub_lt t.property.2 s.property.2 r.property.1 r.property.2).ne h₁
        · refine Or.inr ⟨i, _, rfl, fun r' hr' ↦ ?_⟩
          rcases le_total t s with hle | hle
          · refine hsegs r' (le_trans hr' ?_)
            change (_ : ℝ) ≤ s
            simp only [aff_apply]
            have : (t : ℝ) ≤ s := hle
            nlinarith [r.property.2, r.property.1]
          · refine hsegt r' (le_trans hr' ?_)
            change (_ : ℝ) ≤ t
            simp only [aff_apply]
            have : (s : ℝ) ≤ t := hle
            nlinarith [r.property.2, r.property.1]
      exact ⟨pathIn γ hmem, pathIn_injective _ (seg_injective i hne)⟩
    · refine ⟨(fromX i t hp).symm.trans (fromX j s hq), injective_trans _ _
        ((fromX_inj i t hp).comp fun _ _ h ↦ by simpa using h) (fromX_inj j s hq) ?_⟩
      intro r r' h
      have h' := congrArg Subtype.val h
      change toB i t (σ r) = toB j s r' at h'
      rw [toB_apply, toB_apply] at h'
      rcases br_eq_br h' with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, -⟩
      · simp only [aff_apply] at h₁ h₂
        have ht0 := t.property.1
        have hs0 := s.property.1
        constructor
        · have : (σ r : ℝ) = 0 := by
            rcases mul_eq_zero.1 (show (σ r : ℝ) * t = 0 by linarith) with h | h
            · exact h
            · linarith
          simp only [coe_symm_eq] at this
          linarith
        · rcases mul_eq_zero.1 (show (r' : ℝ) * s = 0 by linarith) with h | h
          · exact h
          · linarith
      · exfalso
        simp only [aff_apply] at h₁
        nlinarith [t.property.2, (σ r).property.2, (σ r).property.1, t.property.1]
      · exact (hij h₁).elim

instance : LocallyInjectivelyPathConnectedSpace (TP F) := by
  have atX : ∀ U : Set (TP F), IsOpen U → x ∈ U →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := fun U hU hx ↦
    ⟨star U, isOpen_star hU hx, Or.inl rfl, star_subset hx, inferInstance⟩
  refine ⟨fun p U hU hp ↦ ?_⟩
  cases p with
  | x => exact atX U hU hp
  | y =>
    obtain ⟨V, hV, hxV, hVU, hVa⟩ := atX (flip ⁻¹' U) (hU.preimage continuous_flip) hp
    refine ⟨flip ⁻¹' V, hV.preimage continuous_flip, hxV, fun q hq ↦ ?_, ?_⟩
    · have := hVU hq
      rwa [mem_preimage, flip_flip] at this
    · have he : flipHomeomorph '' V = flip ⁻¹' V := by
        ext q
        simp only [mem_image, mem_preimage]
        exact ⟨fun ⟨r, hr, hrq⟩ ↦ by rw [← hrq]; simpa [flipHomeomorph, flip_flip] using hr,
          fun h ↦ ⟨flip q, h, flip_flip q⟩⟩
      rw [← he]
      exact injectivelyPathConnectedSpace_of_homeomorph (flipHomeomorph.image V) hVa
  | b i t =>
    obtain ⟨W, hW, hWsl⟩ := isOpen_induced_iff.1 (hU.1 i)
    have htW : (t : ℝ) ∈ W := by
      have : t ∈ sl U i := hp
      rw [← hWsl] at this
      exact this
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hW _ htW
    let S : Set J := {s | (s : ℝ) ∈ Metric.ball (t : ℝ) δ}
    refine ⟨bo i S, isOpen_bo i (Metric.isOpen_ball.preimage continuous_subtypeVal),
      ⟨t, by simp [S, hδ], rfl⟩, ?_, ⟨fun p q hpq ↦ ?_⟩⟩
    · rintro _ ⟨s, hs, rfl⟩
      have : s ∈ sl U i := by rw [← hWsl]; exact hball hs
      exact this
    · obtain ⟨_, s, hs, rfl⟩ := p
      obtain ⟨_, s', hs', rfl⟩ := q
      have hne : (⟨s, s.property.1.le, s.property.2.le⟩ : Icc (0 : ℝ) 1) ≠
          ⟨s', s'.property.1.le, s'.property.2.le⟩ :=
        fun h ↦ hpq (by
          have : s = s' := Subtype.ext (Subtype.mk.inj h)
          subst this; rfl)
      let γ : Path (b i s : TP F) (b i s') :=
        (seg i ⟨s, s.property.1.le, s.property.2.le⟩ ⟨s', s'.property.1.le, s'.property.2.le⟩).cast
          (br_mem i s).symm (br_mem i s').symm
      have hmem : ∀ r, γ r ∈ bo i S := fun r ↦ by
        change br i (aff _ _ r) ∈ bo i S
        have h0 : 0 < ((aff (⟨s, s.property.1.le, s.property.2.le⟩ : Icc (0 : ℝ) 1)
            ⟨s', s'.property.1.le, s'.property.2.le⟩ r : Icc (0 : ℝ) 1) : ℝ) := by
          simp only [aff_apply]
          exact lt_add_mul_sub s.property.1 s'.property.1 r.property.1 r.property.2
        have h1 : ((aff (⟨s, s.property.1.le, s.property.2.le⟩ : Icc (0 : ℝ) 1)
            ⟨s', s'.property.1.le, s'.property.2.le⟩ r : Icc (0 : ℝ) 1) : ℝ) < 1 := by
          simp only [aff_apply]
          exact add_mul_sub_lt s.property.2 s'.property.2 r.property.1 r.property.2
        refine ⟨⟨_, h0, h1⟩, ?_, by simp [br, h0.ne', h1.ne]⟩
        have hs1 : (s : ℝ) ∈ Metric.ball (t : ℝ) δ := hs
        have hs2 : (s' : ℝ) ∈ Metric.ball (t : ℝ) δ := hs'
        rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hs1 hs2
        change _ ∈ Metric.ball (t : ℝ) δ
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        simp only [aff_apply]
        have l := lt_add_mul_sub (lo := (t : ℝ) - δ) (a := s) (c := s') (by linarith [hs1.1])
          (by linarith [hs2.1]) r.property.1 r.property.2
        have u := add_mul_sub_lt (hi := (t : ℝ) + δ) (a := s) (c := s') (by linarith [hs1.2])
          (by linarith [hs2.2]) r.property.1 r.property.2
        constructor <;> linarith
      exact ⟨pathIn γ hmem, pathIn_injective _ (seg_injective i hne)⟩

/-! ### Some open sets -/

theorem b_mem_bo {i j : ι} {S : Set J} {s : J} : (b j s : TP F) ∈ bo i S ↔ j = i ∧ s ∈ S := by
  constructor
  · rintro ⟨t, ht, h⟩
    obtain ⟨rfl, rfl⟩ := b_injective h
    exact ⟨rfl, ht⟩
  · rintro ⟨rfl, hs⟩
    exact ⟨s, hs, rfl⟩

theorem x_notMem_bo {i : ι} {S : Set J} : (x : TP F) ∉ bo i S := by
  rintro ⟨_, _, h⟩; cases h

theorem y_notMem_bo {i : ι} {S : Set J} : (y : TP F) ∉ bo i S := by
  rintro ⟨_, _, h⟩; cases h

theorem b_mem_setOf {Q : ι → J → Prop} {i : ι} {t : J} :
    (b i t : TP F) ∈ {p : TP F | ∃ i t, p = b i t ∧ Q i t} ↔ Q i t := by
  constructor
  · rintro ⟨_, _, h, hq⟩
    obtain ⟨rfl, rfl⟩ := b_injective h
    exact hq
  · exact fun h ↦ ⟨i, t, rfl, h⟩

/-- A union of open pieces of the arcs is open. -/
theorem isOpen_arcs (P : ι → Set J) (hP : ∀ i, IsOpen (P i)) :
    IsOpen {p : TP F | ∃ i t, p = b i t ∧ t ∈ P i} := by
  refine ⟨fun i ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have : sl {p : TP F | ∃ i t, p = b i t ∧ t ∈ P i} i = P i := by
      ext t
      exact b_mem_setOf (Q := fun i t ↦ t ∈ P i)
    rw [this]
    exact hP i
  · obtain ⟨_, _, h, -⟩ := h; cases h
  · obtain ⟨_, _, h, -⟩ := h; cases h

/-- A neighbourhood of `x`: the arcs outside `A`, and initial segments `(0, c i)` of the others. -/
def ux (A : Set ι) (c : ι → ℝ) : Set (TP F) :=
  {p | p = x ∨ ∃ i t, p = b i t ∧ (i ∉ A ∨ (t : ℝ) < c i)}

/-- A neighbourhood of `y`: the arcs outside `A`, and final segments `(c i, 1)` of the others. -/
def uy (A : Set ι) (c : ι → ℝ) : Set (TP F) :=
  {p | p = y ∨ ∃ i t, p = b i t ∧ (i ∉ A ∨ c i < (t : ℝ))}

theorem x_mem_ux {A : Set ι} {c : ι → ℝ} : (x : TP F) ∈ ux A c := Or.inl rfl

theorem y_mem_uy {A : Set ι} {c : ι → ℝ} : (y : TP F) ∈ uy A c := Or.inl rfl

theorem y_notMem_ux {A : Set ι} {c : ι → ℝ} : (y : TP F) ∉ ux A c := by simp [ux]

theorem x_notMem_uy {A : Set ι} {c : ι → ℝ} : (x : TP F) ∉ uy A c := by simp [uy]

theorem b_mem_ux {A : Set ι} {c : ι → ℝ} {i : ι} {t : J} :
    (b i t : TP F) ∈ ux A c ↔ i ∉ A ∨ (t : ℝ) < c i := by
  refine ⟨fun h ↦ ?_, fun h ↦ Or.inr ⟨i, t, rfl, h⟩⟩
  rcases h with h | h
  · cases h
  · exact b_mem_setOf.1 h

theorem b_mem_uy {A : Set ι} {c : ι → ℝ} {i : ι} {t : J} :
    (b i t : TP F) ∈ uy A c ↔ i ∉ A ∨ c i < (t : ℝ) := by
  refine ⟨fun h ↦ ?_, fun h ↦ Or.inr ⟨i, t, rfl, h⟩⟩
  rcases h with h | h
  · cases h
  · exact b_mem_setOf.1 h

theorem isOpen_ux {A : Set ι} (hA : Aᶜ ∈ F) {c : ι → ℝ} (hc : ∀ i, 0 < c i) :
    IsOpen (ux (F := F) A c) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨fun i ↦ ⟨c i, hc i, fun t ht ↦ b_mem_ux.2 (Or.inr ht)⟩,
    mem_of_superset hA fun i hi t _ ↦ b_mem_ux.2 (Or.inl hi)⟩, fun h ↦ (y_notMem_ux h).elim⟩
  by_cases hi : i ∈ A
  · have : sl (ux (F := F) A c) i = {t : J | (t : ℝ) < c i} := by
      ext t
      exact b_mem_ux.trans (by simp [hi])
    rw [this]
    exact isOpen_lt continuous_subtypeVal continuous_const
  · have : sl (ux (F := F) A c) i = univ := by
      ext t
      exact b_mem_ux.trans (by simp [hi])
    rw [this]
    exact isOpen_univ

theorem isOpen_uy {A : Set ι} (hA : Aᶜ ∈ F) {c : ι → ℝ} (hc : ∀ i, c i < 1) :
    IsOpen (uy (F := F) A c) := by
  refine ⟨fun i ↦ ?_, fun h ↦ (x_notMem_uy h).elim, fun _ ↦
    ⟨fun i ↦ ⟨1 - c i, by linarith [hc i], fun t ht ↦ b_mem_uy.2 (Or.inr (by linarith))⟩,
    mem_of_superset hA fun i hi t _ ↦ b_mem_uy.2 (Or.inl hi)⟩⟩
  by_cases hi : i ∈ A
  · have : sl (uy (F := F) A c) i = {t : J | c i < (t : ℝ)} := by
      ext t
      exact b_mem_uy.trans (by simp [hi])
    rw [this]
    exact isOpen_lt continuous_const continuous_subtypeVal
  · have : sl (uy (F := F) A c) i = univ := by
      ext t
      exact b_mem_uy.trans (by simp [hi])
    rw [this]
    exact isOpen_univ

/-- The end points cannot be separated when `F` is a proper filter. -/
theorem not_t2Space [F.NeBot] : ¬T2Space (TP F) := by
  intro _
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation (show (x : TP F) ≠ y by simp)
  obtain ⟨i, hi₁, hi₂⟩ := Filter.nonempty_of_mem (inter_mem (hU.2.1 hxU).2 (hV.2.2 hyV).2)
  let m : J := ⟨1 / 2, by norm_num, by norm_num⟩
  exact hUV.ne_of_mem (hi₁ m le_rfl) (hi₂ m le_rfl) rfl

/-! ### Compact sets meet finitely many arcs -/

/-- The end points and the arcs indexed by `A`. -/
def fj (A : Set ι) : Set (TP F) := {p | p = x ∨ p = y ∨ ∃ i ∈ A, ∃ t, p = b i t}

theorem b_mem_fj {A : Set ι} {i : ι} {t : J} : (b i t : TP F) ∈ fj A ↔ i ∈ A := by
  constructor
  · rintro (h | h | ⟨j, hj, s, h⟩)
    · cases h
    · cases h
    · obtain ⟨rfl, -⟩ := b_injective h
      exact hj
  · exact fun h ↦ Or.inr (Or.inr ⟨i, h, t, rfl⟩)

theorem fj_mono {A B : Set ι} (h : A ⊆ B) : fj (F := F) A ⊆ fj B := by
  rintro p (rfl | rfl | ⟨i, hi, t, rfl⟩)
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr ⟨i, h hi, t, rfl⟩)

theorem isClosed_fj (A : Set ι) : IsClosed (fj (F := F) A) := by
  have : (fj (F := F) A)ᶜ = {p | ∃ i t, p = b i t ∧ t ∈ {_s : J | i ∉ A}} := by
    ext p
    cases p with
    | x => simp [fj]
    | y => simp [fj]
    | b i t => exact (not_congr b_mem_fj).trans (b_mem_setOf (Q := fun i _ ↦ i ∉ A)).symm
  rw [← isOpen_compl_iff, this]
  exact isOpen_arcs _ fun _ ↦ isOpen_const

/-- Two distinct points of `fj A` have neighbourhoods that are disjoint on `fj A`. -/
theorem exists_sep {A : Set ι} (hA : Aᶜ ∈ F) {p q : TP F} (hp : p ∈ fj A) (hq : q ∈ fj A)
    (hpq : p ≠ q) : ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := by
  have swap : ∀ {p q : TP F}, (∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ q ∈ U ∧ p ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V) → ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := fun ⟨U, V, hU, hV, hq, hp, h⟩ ↦
    ⟨V, U, hV, hU, hp, hq, fun z hz hzV hzU ↦ h z hz hzU hzV⟩
  have hxy : ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := by
    refine ⟨ux A fun _ ↦ 1 / 2, uy A fun _ ↦ 1 / 2, isOpen_ux hA fun _ ↦ by norm_num,
      isOpen_uy hA fun _ ↦ by norm_num, x_mem_ux, y_mem_uy, ?_⟩
    rintro z (rfl | rfl | ⟨i, hi, t, rfl⟩) hU hV
    · exact x_notMem_uy hV
    · exact y_notMem_ux hU
    · rcases b_mem_ux.1 hU with h | h
      · exact h hi
      rcases b_mem_uy.1 hV with h' | h'
      · exact h' hi
      · exact lt_asymm h h'
  have hxb : ∀ i ∈ A, ∀ t : J, ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ b i t ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := by
    intro i _ t
    refine ⟨ux A fun _ ↦ (t : ℝ) / 2, bo i {s | (t : ℝ) / 2 < s},
      isOpen_ux hA fun _ ↦ half_pos t.property.1,
      isOpen_bo i (isOpen_lt continuous_const continuous_subtypeVal), x_mem_ux,
      ⟨t, half_lt_self t.property.1, rfl⟩, ?_⟩
    rintro z (rfl | rfl | ⟨j, hj, s, rfl⟩) hU hV
    · exact x_notMem_bo hV
    · exact y_notMem_ux hU
    · obtain ⟨rfl, hs⟩ := b_mem_bo.1 hV
      rcases b_mem_ux.1 hU with h | h
      · exact h hj
      · exact lt_asymm h hs
  have hyb : ∀ i ∈ A, ∀ t : J, ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ y ∈ U ∧ b i t ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := by
    intro i _ t
    have h₁ : (t : ℝ) < (1 + t) / 2 := by linarith [t.property.2]
    refine ⟨uy A fun _ ↦ (1 + (t : ℝ)) / 2, bo i {s | (s : ℝ) < (1 + t) / 2},
      isOpen_uy hA fun _ ↦ by linarith [t.property.2],
      isOpen_bo i (isOpen_lt continuous_subtypeVal continuous_const), y_mem_uy,
      ⟨t, h₁, rfl⟩, ?_⟩
    rintro z (rfl | rfl | ⟨j, hj, s, rfl⟩) hU hV
    · exact x_notMem_uy hU
    · exact y_notMem_bo hV
    · obtain ⟨rfl, hs⟩ := b_mem_bo.1 hV
      rcases b_mem_uy.1 hU with h | h
      · exact h hj
      · exact lt_asymm h hs
  have hbb : ∀ (i j : ι) (t s : J), (b i t : TP F) ≠ b j s → ∃ U V : Set (TP F), IsOpen U ∧
      IsOpen V ∧ b i t ∈ U ∧ b j s ∈ V ∧ ∀ z ∈ fj A, z ∈ U → z ∉ V := by
    intro i j t s hne
    by_cases hij : i = j
    · subst hij
      have hts : t ≠ s := fun h ↦ hne (h ▸ rfl)
      obtain ⟨u, v, hu, hv, htu, hsv, huv⟩ := t2_separation hts
      refine ⟨bo i u, bo i v, isOpen_bo i hu, isOpen_bo i hv, ⟨t, htu, rfl⟩, ⟨s, hsv, rfl⟩, ?_⟩
      rintro z - ⟨r, hr, rfl⟩ ⟨r', hr', h⟩
      obtain ⟨-, rfl⟩ := b_injective h
      exact huv.ne_of_mem hr hr' rfl
    · refine ⟨bo i univ, bo j univ, isOpen_bo i isOpen_univ, isOpen_bo j isOpen_univ,
        ⟨t, trivial, rfl⟩, ⟨s, trivial, rfl⟩, ?_⟩
      rintro z - ⟨r, -, rfl⟩ ⟨r', -, h⟩
      exact hij (b_injective h).1
  rcases hp with rfl | rfl | ⟨i, hi, t, rfl⟩ <;> rcases hq with rfl | rfl | ⟨j, hj, s, rfl⟩
  · exact (hpq rfl).elim
  · exact hxy
  · exact hxb j hj s
  · exact swap hxy
  · exact (hpq rfl).elim
  · exact hyb j hj s
  · exact swap (hxb i hi t)
  · exact swap (hyb i hi t)
  · exact hbb i j t s hpq

theorem t2Space_fj {A : Set ι} (hA : Aᶜ ∈ F) : T2Space (fj (F := F) A) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hpU, hqV, h⟩ :=
    exists_sep hA p.property q.property fun h ↦ hpq (Subtype.ext h)
  exact ⟨_, _, hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal, hpU, hqV,
    Set.disjoint_left.2 fun z hzU hzV ↦ h z z.property hzU hzV⟩

/-- The indices of the arcs that a set meets. -/
def arcs (K : Set (TP F)) : Set ι := {i | ∃ t, b i t ∈ K}

theorem subset_fj_arcs (K : Set (TP F)) : K ⊆ fj (arcs K) := by
  intro p hp
  cases p with
  | x => exact Or.inl rfl
  | y => exact Or.inr (Or.inl rfl)
  | b i t => exact Or.inr (Or.inr ⟨i, ⟨t, hp⟩, t, rfl⟩)

/-- If `F` contains the complements of the countable sets, a compact set meets finitely many
arcs. -/
theorem finite_arcs (hF : ∀ C : Set ι, C.Countable → Cᶜ ∈ F) {K : Set (TP F)}
    (hK : IsCompact K) : (arcs K).Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  let C : Set ι := range fun n ↦ (e n : ι)
  have hCi : C.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hCK : ∀ i ∈ C, ∃ t, b i t ∈ K := by
    rintro _ ⟨n, rfl⟩
    exact (e n).property
  have : Nonempty J := ⟨⟨1 / 2, by norm_num, by norm_num⟩⟩
  choose! tt htt using hCK
  have hC : Cᶜ ∈ F := hF C (countable_range _)
  have hUx : IsOpen (ux (F := F) C fun i ↦ tt i) := isOpen_ux hC fun i ↦ (tt i).property.1
  have hUy : IsOpen (uy (F := F) C fun i ↦ tt i) := isOpen_uy hC fun i ↦ (tt i).property.2
  have hcover : K ⊆ ⋃ i : ι, (ux (F := F) C fun i ↦ tt i) ∪ (uy C fun i ↦ tt i) ∪ bo i univ := by
    intro p _
    obtain ⟨i₀, -⟩ := hCi.nonempty
    cases p with
    | x => exact mem_iUnion.2 ⟨i₀, Or.inl (Or.inl x_mem_ux)⟩
    | y => exact mem_iUnion.2 ⟨i₀, Or.inl (Or.inr y_mem_uy)⟩
    | b i t => exact mem_iUnion.2 ⟨i, Or.inr ⟨t, trivial, rfl⟩⟩
  obtain ⟨G, hG⟩ := hK.elim_finite_subcover
    (fun i : ι ↦ (ux (F := F) C fun i ↦ tt i) ∪ (uy C fun i ↦ tt i) ∪ bo i univ)
    (fun i ↦ (hUx.union hUy).union (isOpen_bo i isOpen_univ)) hcover
  · obtain ⟨j, hjC, hjG⟩ := (hCi.sdiff G.finite_toSet).nonempty
    have := hG (htt j hjC)
    simp only [mem_iUnion, exists_prop] at this
    obtain ⟨i, hiG, (h | h) | h⟩ := this
    · rcases b_mem_ux.1 h with h | h
      · exact h hjC
      · exact lt_irrefl _ h
    · rcases b_mem_uy.1 h with h | h
      · exact h hjC
      · exact lt_irrefl _ h
    · obtain ⟨rfl, -⟩ := b_mem_bo.1 h
      exact hjG hiG

/-- A space is KC when every compact set lies in a closed Hausdorff subspace. -/
theorem kcSpace_of_cover {X : Type*} [TopologicalSpace X]
    (h : ∀ K : Set X, IsCompact K → ∃ Y, IsClosed Y ∧ K ⊆ Y ∧ T2Space Y) :
    TopologyByExample.KCSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  obtain ⟨Y, hY, hKY, _⟩ := h K hK
  have hK' : IsCompact ((↑) ⁻¹' K : Set Y) := by
    rw [Topology.IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
      inter_eq_right.2 hKY]
    exact hK
  have := hY.isClosedMap_subtypeVal _ hK'.isClosed
  rwa [Subtype.image_preimage_coe, inter_eq_right.2 hKY] at this

theorem kcSpace (hF : ∀ C : Set ι, C.Countable → Cᶜ ∈ F) : TopologyByExample.KCSpace (TP F) :=
  kcSpace_of_cover fun K hK ↦ ⟨fj (arcs K), isClosed_fj _, subset_fj_arcs K,
    t2Space_fj (hF _ (finite_arcs hF hK).countable)⟩

theorem kcSquare (hF : ∀ C : Set ι, C.Countable → Cᶜ ∈ F) : KCSquare (TP F) := by
  refine ⟨kcSpace_of_cover fun K hK ↦ ?_⟩
  set A := arcs (Prod.fst '' K) ∪ arcs (Prod.snd '' K)
  have hA : A.Finite := (finite_arcs hF (hK.image continuous_fst)).union
    (finite_arcs hF (hK.image continuous_snd))
  have := t2Space_fj (F := F) (hF _ hA.countable)
  exact ⟨fj A ×ˢ fj A, (isClosed_fj A).prod (isClosed_fj A), fun p hp ↦
    ⟨fj_mono subset_union_left (subset_fj_arcs _ (mem_image_of_mem _ hp)),
      fj_mono subset_union_right (subset_fj_arcs _ (mem_image_of_mem _ hp))⟩,
    (Homeomorph.Set.prod _ _).isEmbedding.t2Space⟩

/-! ### A countable dispersion set -/

/-- The end points and the rational points of the arcs. -/
def ratPts : Set (TP F) :=
  {p | p = x ∨ p = y ∨ ∃ i t, p = b i t ∧ (t : ℝ) ∈ range ((↑) : ℚ → ℝ)}

theorem countable_ratPts [Countable ι] : (ratPts : Set (TP F)).Countable := by
  have : (ratPts : Set (TP F)) ⊆ {x, y} ∪
      range fun iq : ι × ℚ ↦ br iq.1 (projIcc 0 1 zero_le_one (iq.2 : ℝ)) := by
    rintro p (rfl | rfl | ⟨i, t, rfl, q, hq⟩)
    · exact Or.inl (Or.inl rfl)
    · exact Or.inl (Or.inr rfl)
    · refine Or.inr ⟨(i, q), br_eq_b'.2 ⟨rfl, ?_⟩⟩
      simp only
      rw [hq, projIcc_of_mem _ ⟨t.property.1.le, t.property.2.le⟩]
  exact Countable.mono this (((countable_singleton _).insert _).union (countable_range _))

/-- Everything on the arcs except the part of the arc `j` from the parameter `r` on. -/
def cutL (j : ι) (r : ℝ) : Set (TP F) :=
  {p | ∃ i t, p = b i t ∧ t ∈ {w : J | i = j → (w : ℝ) < r}}

/-- The part of the arc `j` after the parameter `r`. -/
def cutR (j : ι) (r : ℝ) : Set (TP F) :=
  {p | ∃ i t, p = b i t ∧ t ∈ {w : J | i = j ∧ r < (w : ℝ)}}

theorem b_mem_cutL {i j : ι} {t : J} {r : ℝ} :
    (b i t : TP F) ∈ cutL j r ↔ (i = j → (t : ℝ) < r) :=
  b_mem_setOf (Q := fun i t ↦ i = j → (t : ℝ) < r)

theorem b_mem_cutR {i j : ι} {t : J} {r : ℝ} :
    (b i t : TP F) ∈ cutR j r ↔ i = j ∧ r < (t : ℝ) :=
  b_mem_setOf (Q := fun i t ↦ i = j ∧ r < (t : ℝ))

theorem isOpen_cutL (j : ι) (r : ℝ) : IsOpen (cutL (F := F) j r) := by
  refine isOpen_arcs _ fun i ↦ ?_
  by_cases h : i = j
  · simpa [h] using isOpen_lt continuous_subtypeVal (continuous_const (y := r))
  · simp [h]

theorem isOpen_cutR (j : ι) (r : ℝ) : IsOpen (cutR (F := F) j r) := by
  refine isOpen_arcs _ fun i ↦ ?_
  by_cases h : i = j
  · simpa [h] using isOpen_lt (continuous_const (y := r)) continuous_subtypeVal
  · simp [h]

theorem disjoint_cut (j : ι) (r : ℝ) : Disjoint (cutL (F := F) j r) (cutR j r) := by
  refine Set.disjoint_left.2 ?_
  rintro _ ⟨i, t, rfl, h⟩ h'
  obtain ⟨hij, hr⟩ := b_mem_cutR.1 h'
  exact lt_asymm (h hij) hr

theorem isTotallyDisconnected_compl_ratPts :
    IsTotallyDisconnected (ratPts : Set (TP F))ᶜ := by
  have hb : ∀ z ∈ (ratPts : Set (TP F))ᶜ, ∃ i t, z = b i t ∧
      (t : ℝ) ∉ range ((↑) : ℚ → ℝ) := by
    intro z hz
    cases z with
    | x => exact (hz (Or.inl rfl)).elim
    | y => exact (hz (Or.inr (Or.inl rfl))).elim
    | b i t => exact ⟨i, t, rfl, fun h ↦ hz (Or.inr (Or.inr ⟨i, t, rfl, h⟩))⟩
  have hcov : ∀ (j : ι) (r : ℚ), (ratPts : Set (TP F))ᶜ ⊆ cutL j r ∪ cutR j r := by
    intro j r z hz
    obtain ⟨i, t, rfl, ht⟩ := hb z hz
    by_cases hij : i = j
    · rcases lt_or_gt_of_ne (show (t : ℝ) ≠ r from fun h ↦ ht ⟨r, h.symm⟩) with h | h
      · exact Or.inl (b_mem_cutL.2 fun _ ↦ h)
      · exact Or.inr (b_mem_cutR.2 ⟨hij, h⟩)
    · exact Or.inl (b_mem_cutL.2 fun h ↦ (hij h).elim)
  have key : ∀ p ∈ (ratPts : Set (TP F))ᶜ, ∀ q ∈ (ratPts : Set (TP F))ᶜ, p ≠ q →
      ∃ u v : Set (TP F), IsOpen u ∧ IsOpen v ∧ (ratPts : Set (TP F))ᶜ ⊆ u ∪ v ∧ p ∈ u ∧
        q ∈ v ∧ Disjoint u v := by
    intro p hp q hq hpq
    obtain ⟨i, t, rfl, -⟩ := hb p hp
    obtain ⟨j, s, rfl, -⟩ := hb q hq
    by_cases hij : i = j
    · subst hij
      have hts : (t : ℝ) ≠ s := fun h ↦ hpq (by rw [Subtype.ext h])
      rcases lt_or_gt_of_ne hts with h | h
      · obtain ⟨r, hr₁, hr₂⟩ := exists_rat_btwn h
        exact ⟨cutL i r, cutR i r, isOpen_cutL i r, isOpen_cutR i r, hcov i r,
          b_mem_cutL.2 fun _ ↦ hr₁, b_mem_cutR.2 ⟨rfl, hr₂⟩, disjoint_cut i r⟩
      · obtain ⟨r, hr₁, hr₂⟩ := exists_rat_btwn h
        exact ⟨cutR i r, cutL i r, isOpen_cutR i r, isOpen_cutL i r,
          union_comm (cutL (F := F) i r) _ ▸ hcov i r,
          b_mem_cutR.2 ⟨rfl, hr₂⟩, b_mem_cutL.2 fun _ ↦ hr₁, (disjoint_cut i r).symm⟩
    · obtain ⟨r, -, hr₂⟩ := exists_rat_btwn s.property.1
      exact ⟨cutL j r, cutR j r, isOpen_cutL j r, isOpen_cutR j r, hcov j r,
        b_mem_cutL.2 fun h ↦ (hij h).elim, b_mem_cutR.2 ⟨rfl, hr₂⟩, disjoint_cut j r⟩
  intro s hs hpre p hp q hq
  by_contra hpq
  obtain ⟨u, v, hu, hv, hcov', hpu, hqv, huv⟩ := key p (hs hp) q (hs hq) hpq
  obtain ⟨z, -, hzu, hzv⟩ := hpre u v hu hv (hs.trans hcov') ⟨p, hp, hpu⟩ ⟨q, hq, hqv⟩
  exact huv.ne_of_mem hzu hzv rfl

theorem hasCountableDispersionSet [Countable ι] : HasCountableDispersionSet (TP F) :=
  ⟨⟨ratPts, countable_ratPts, isTotallyDisconnected_compl_ratPts⟩⟩

/-! ### Failure of sequentiality over a free ultrafilter -/

/-- The midpoint of the arcs. -/
noncomputable def mid : J := ⟨1 / 2, by norm_num, by norm_num⟩

/-- A sequence of midpoints converging to an end point has indices converging to `F`. -/
theorem tendsto_of_tendsto_end {k : ℕ → ι} {p : TP F} (hp : p = x ∨ p = y)
    (h : Tendsto (fun n ↦ (b (k n) mid : TP F)) atTop (𝓝 p)) : Tendsto k atTop F := by
  rw [tendsto_def]
  intro A hA
  rcases hp with rfl | rfl
  · have hU : IsOpen (ux (F := F) Aᶜ fun _ ↦ 1 / 2) :=
      isOpen_ux (by rwa [compl_compl]) fun _ ↦ by norm_num
    filter_upwards [h (hU.mem_nhds x_mem_ux)] with n hn
    rcases b_mem_ux.1 hn with h | h
    · simpa using h
    · exact absurd h (lt_irrefl _)
  · have hU : IsOpen (uy (F := F) Aᶜ fun _ ↦ 1 / 2) :=
      isOpen_uy (by rwa [compl_compl]) fun _ ↦ by norm_num
    filter_upwards [h (hU.mem_nhds y_mem_uy)] with n hn
    rcases b_mem_uy.1 hn with h | h
    · simpa using h
    · exact absurd h (lt_irrefl _)

end TP

/-- No sequence of natural numbers converges to a free ultrafilter. -/
theorem not_tendsto_hyperfilter (k : ℕ → ℕ) : ¬Tendsto k atTop (hyperfilter ℕ : Filter ℕ) := by
  intro hk
  have _ : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have _ := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  have h := (Ultrafilter.tendsto_pure_self (hyperfilter ℕ)).comp hk
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ h).exists
  have hmem : ({k n} : Set ℕ) ∈ hyperfilter ℕ := by
    rw [← hn]
    exact Ultrafilter.mem_pure.2 (mem_singleton _)
  exact notMem_hyperfilter_of_finite (finite_singleton _) hmem

open TP in
/-- Over a free ultrafilter on `ℕ`, the midpoints of the arcs form a sequentially closed set
whose closure contains `x`. -/
theorem not_sequentialSpace : ¬SequentialSpace (TP (hyperfilter ℕ : Filter ℕ)) := by
  intro _
  let E : Set (TP (hyperfilter ℕ : Filter ℕ)) := range fun n ↦ b n mid
  have hxE : x ∈ closure E := by
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨i, hi⟩ := Filter.nonempty_of_mem (hU.2.1 hxU).2
    exact ⟨b i mid, hi mid le_rfl, i, rfl⟩
  have hE : IsSeqClosed E := by
    intro u p hu hup
    choose k hk using hu
    have hu' : u = fun n ↦ b (k n) mid := funext fun n ↦ (hk n).symm
    rw [hu'] at hup
    cases p with
    | x => exact (not_tendsto_hyperfilter k (tendsto_of_tendsto_end (Or.inl rfl) hup)).elim
    | y => exact (not_tendsto_hyperfilter k (tendsto_of_tendsto_end (Or.inr rfl) hup)).elim
    | b j t =>
      by_cases ht : t = mid
      · exact ⟨j, by rw [ht]⟩
      · exfalso
        have hN : IsOpen (bo (F := (hyperfilter ℕ : Filter ℕ)) j {w | w ≠ mid}) :=
          isOpen_bo j isOpen_ne
        obtain ⟨n, hn⟩ := (hup.eventually (hN.mem_nhds ⟨t, ht, rfl⟩)).exists
        have hn' : b (k n) mid ∈ bo j {w | w ≠ mid} := hn
        exact absurd rfl (b_mem_bo.1 hn').2
  obtain ⟨n, hn⟩ := hE.isClosed.closure_subset hxE
  cases hn

theorem cocountable_compl_mem (C : Set ℝ) (hC : C.Countable) : Cᶜ ∈ (cocountable : Filter ℝ) :=
  mem_cocountable.2 (by rwa [compl_compl])

theorem cocountable_neBot : (cocountable : Filter ℝ).NeBot := by
  refine ⟨fun h ↦ Cardinal.not_countable_real ?_⟩
  have h' : (∅ : Set ℝ) ∈ (cocountable : Filter ℝ) := h.symm ▸ mem_bot
  simpa using mem_cocountable.1 h'

end TopologyByExample.ThetaSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.ThinGrid
section _Consolidated_005

/-!
# A `P`-space of cardinality `𝔠` that is not radial

Call a subset of `ω₁ × ω₁` *small* if all but countably many of its rows are countable; small sets
form a σ-ideal containing every set with countable rows and every set lying in countably many
rows. The space consists of the grid `ω₁ × ω₁`, an apex, and continuum many further points. Every
point but the apex is isolated, and the open neighbourhoods of the apex are the sets containing it
whose complement in the grid is small. It is a `P`-space of cardinality `𝔠`, and the apex lies in
the closure of the grid.

No well-ordered set `S` of grid points converges to the apex. For each `ξ < ω₁`, eventually the
rows of the points of `S` exceed `ξ`, say from `s(ξ)` on; the points `s(ξ)` have countable rows (a
point `s(ξ)` in row `α` has `ξ < α`), so eventually `S` avoids them, say from `s₁` on. Comparing
`s₁` with `s(α₁)`, where `α₁` is the row of `s₁`, gives a contradiction either way. Only the
linearity of the order of `S` is used.

The declarations are in the namespace `TopologyByExample.ThinGrid`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.ThinGrid

/-- A subset of `ω₁ × ω₁` is *small* if all but countably many of its rows are countable. -/
def Small (Z : Set (OmegaOne × OmegaOne)) : Prop :=
  {α | ¬ {β | (α, β) ∈ Z}.Countable}.Countable

/-- Subsets of small sets are small. -/
theorem smallMono {Z W : Set (OmegaOne × OmegaOne)} (h : Z ⊆ W) (hW : Small W) : Small Z := by
  refine Set.Countable.mono ?_ hW
  intro α hα hc
  exact hα (Set.Countable.mono (fun β (hβ : (α, β) ∈ Z) => h hβ) hc)

/-- Countable unions of small sets are small. -/
theorem smallIUnion {ι : Type*} [Countable ι] (Z : ι → Set (OmegaOne × OmegaOne))
    (h : ∀ i, Small (Z i)) : Small (⋃ i, Z i) := by
  refine (Set.countable_iUnion h).mono fun α hα => ?_
  by_contra hn
  simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_not] at hn
  exact hα ((countable_iUnion hn).mono fun β hβ => by simpa using hβ)

/-- A set with countable rows is small. -/
theorem smallOfRows {Z : Set (OmegaOne × OmegaOne)} (h : ∀ α, {β | (α, β) ∈ Z}.Countable) :
    Small Z :=
  Set.countable_empty.mono fun α hα => (hα (h α)).elim

/-- The points of `ω₁ × ω₁`, an apex, and continuum many further points. -/
def Space : Type := Option ((OmegaOne × OmegaOne) ⊕ ℝ)

/-- The apex. -/
def apex : Space := none

/-- The grid points. -/
def grid (z : OmegaOne × OmegaOne) : Space := some (Sum.inl z)

/-- The grid embedding is injective. -/
theorem gridInjective : Function.Injective grid := fun _ _ h =>
  Sum.inl_injective (Option.some_injective _ h)

/-- The topology: every point except the apex is isolated, and the neighbourhoods of the apex are
the sets containing it whose complement in the grid is small. -/
instance : TopologicalSpace Space where
  IsOpen U := apex ∈ U → Small {z | grid z ∉ U}
  isOpen_univ _ := smallOfRows fun _ => by simp
  isOpen_inter U V hU hV h := by
    refine smallMono (W := ⋃ b : Bool, if b then {z | grid z ∉ U} else {z | grid z ∉ V}) ?_
      (smallIUnion _ fun b => ?_)
    · intro z hz
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or] at hz
      rcases hz with hz | hz
      · exact mem_iUnion.2 ⟨true, hz⟩
      · exact mem_iUnion.2 ⟨false, hz⟩
    · cases b
      · exact hV h.2
      · exact hU h.1
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
    refine smallMono ?_ (hS U hUS hU)
    intro z hz
    exact fun hzU => hz (mem_sUnion_of_mem hzU hUS)

/-- Open sets of the space. -/
theorem isOpenIff {U : Set Space} : IsOpen U ↔ (apex ∈ U → Small {z | grid z ∉ U}) := Iff.rfl

/-- The space is a `P`-space. -/
theorem pSpace : PSpace Space where
  isOpen_of_isGδ s hs := by
    obtain ⟨T, hTo, hTc, rfl⟩ := hs
    intro h
    have := hTc.to_subtype
    refine smallMono ?_ (smallIUnion (fun t : T => {z | grid z ∉ (t : Set Space)})
      fun t => hTo t t.property (h t t.property))
    intro z hz
    simp only [mem_ofPred_eq, mem_sInter, not_forall] at hz
    obtain ⟨t, ht, hzt⟩ := hz
    exact mem_iUnion.2 ⟨⟨t, ht⟩, hzt⟩

/-- There are at most continuum many countable ordinals. -/
theorem omegaOneLe : #OmegaOne ≤ 𝔠 := by
  unfold TopologyByExample.OmegaOne
  rw [Cardinal.mk_toType]
  simpa using aleph0_lt_continuum

/-- The space has the cardinality of the continuum. -/
theorem card : #Space = 𝔠 := by
  apply le_antisymm
  · change #(Option ((OmegaOne × OmegaOne) ⊕ ℝ)) ≤ 𝔠
    simp only [mk_option, mk_sum, mk_prod, lift_id, mk_real]
    have h1 : #OmegaOne * #OmegaOne ≤ 𝔠 := (mul_le_mul' omegaOneLe omegaOneLe).trans (by simp)
    exact add_le_of_le aleph0_le_continuum (add_le_of_le aleph0_le_continuum h1 le_rfl)
      (one_le_aleph0.trans aleph0_le_continuum)
  · rw [← mk_real]
    exact mk_le_of_injective (f := fun r : ℝ => (some (Sum.inr r) : Space))
      fun a b h => Sum.inr_injective (Option.some_injective _ h)

/-- The apex lies in the closure of the grid, which is not small. -/
theorem apexMemClosure : apex ∈ closure (range grid) := by
  refine mem_closure_iff.2 fun o ho hao => ?_
  by_contra hne
  rw [not_nonempty_iff_eq_empty] at hne
  have hall : {z | grid z ∉ o} = (Set.univ : Set (OmegaOne × OmegaOne)) :=
    Set.eq_univ_of_forall fun z hz => (hne.subset ⟨hz, z, rfl⟩ : grid z ∈ (∅ : Set Space)).elim
  have hsmall := ho hao
  rw [hall] at hsmall
  apply not_countable_univ (α := OmegaOne)
  refine Set.Countable.mono ?_ hsmall
  intro α _ hc
  exact not_countable_univ (α := OmegaOne) (by simpa using hc)

/-- The space is not radial: no well-ordered set of grid points converges to the apex. -/
theorem notRadial : ¬ RadialSpace Space := by
  intro hrad
  obtain ⟨S, hne, lo, -, hSA, hlim⟩ := hrad.out (range grid) apex apexMemClosure
  have hpt : ∀ s : S, ∃ z, grid z = s.val := fun s => hSA s.property
  choose pt hpt using hpt
  have avoid : ∀ Z, Small Z → ∃ s0 : S, ∀ s, s0 ≤ s → pt s ∉ Z := by
    intro Z hZ
    have hU : IsOpen (grid '' Z)ᶜ := by
      intro _
      refine smallMono ?_ hZ
      intro z hz
      by_contra hzZ
      apply hz
      rintro ⟨w, hw, hwz⟩
      exact hzZ (gridInjective hwz ▸ hw)
    have hmem : apex ∈ (grid '' Z)ᶜ := by
      rintro ⟨w, -, hw⟩
      exact Option.some_ne_none _ hw
    obtain ⟨s0, hs0⟩ := Filter.eventually_atTop.1 (hlim (hU.mem_nhds hmem))
    exact ⟨s0, fun s hs hsZ => hs0 s hs ⟨pt s, hsZ, hpt s⟩⟩
  have step : ∀ ξ : OmegaOne, ∃ s0 : S, ∀ s, s0 ≤ s → ξ < (pt s).1 := by
    intro ξ
    have hZ : Small {z : OmegaOne × OmegaOne | z.1 ≤ ξ} := by
      refine Set.Countable.mono ?_ (OmegaOne.countable_Iic ξ)
      intro α hα
      by_contra hle
      apply hα
      refine Set.countable_empty.mono ?_
      intro β hβ
      exact hle hβ
    obtain ⟨s0, hs0⟩ := avoid _ hZ
    exact ⟨s0, fun s hs => not_le.1 (hs0 s hs)⟩
  choose s0 hs0 using step
  have hW : Small (range fun ξ => pt (s0 ξ)) := by
    apply smallOfRows
    intro α
    refine ((OmegaOne.countable_Iio α).image fun ξ => (pt (s0 ξ)).2).mono ?_
    rintro β ⟨ξ, hξ⟩
    simp only at hξ
    refine ⟨ξ, ?_, ?_⟩
    · have := hs0 ξ (s0 ξ) le_rfl
      rw [hξ] at this
      exact this
    · simp only [hξ]
  obtain ⟨s1, hs1⟩ := avoid _ hW
  rcases le_total s1 (s0 (pt s1).1) with h | h
  · exact hs1 _ h ⟨_, rfl⟩
  · exact lt_irrefl _ (hs0 _ s1 h)

end TopologyByExample.ThinGrid

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.ThirdRoot
section _Consolidated_006

/-!
# A rigid totally disconnected space with a sequence having two limits

The second root is the limit of two disjoint sequences of children. Adjoin
a third root as a second limit of the first sequence. The second sequence
still converges to the second root alone. This distinguishes the added roots,
because every injective sequence converging to the third root also converges
to the second.

Collapsing the two new roots gives a continuous map back to the original
two-root space. A connected subset lies in a single fibre, which is finite
and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.ThirdRoot

open SecondRoot (child child_injective child_tendsto separate_children)

local notation "Y" => SecondRoot.X
local notation "p" => SecondRoot.X.added

/-- The two-root space with a third root. -/
inductive X where
  /-- Points of the two-root space. -/
  | old : Y → X
  /-- The new root. -/
  | added : X

open X

/-- Indices of children converging to both added roots. -/
def even (n : ℕ) := Infinite.natEmbedding BranchCard.I (2 * n)

/-- Indices of children converging only to the second root. -/
def odd (n : ℕ) := Infinite.natEmbedding BranchCard.I (2 * n + 1)

private theorem even_inj : Function.Injective even := by
  intro m n h
  have := (Infinite.natEmbedding BranchCard.I).injective h
  omega

private theorem odd_inj : Function.Injective odd := by
  intro m n h
  have := (Infinite.natEmbedding BranchCard.I).injective h
  omega

/-- Each open set containing the third root must contain a tail of the even sequence. -/
instance : TopologicalSpace X where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (added ∈ U → ∀ᶠ n in atTop, old (child (even n)) ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun h ↦ (hu.2 h.1).and (hv.2 h.2)⟩
  isOpen_sUnion F hf := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hf U hu).1
    rintro ⟨U, hu, hp⟩
    exact ((hf U hu).2 hp).mono fun _ h ↦ mem_sUnion.mpr ⟨U, hu, h⟩

private theorem open_iff {U : Set X} : IsOpen U ↔ IsOpen (old ⁻¹' U) ∧
    (added ∈ U → ∀ᶠ n in atTop, old (child (even n)) ∈ U) := Iff.rfl

private theorem old_inj : Function.Injective old := fun _ _ h ↦ old.inj h

private theorem old_open : IsOpenEmbedding old := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ (open_iff.mp h).1) old_inj ?_
  intro U hu
  rw [open_iff, preimage_image_eq _ old_inj]
  exact ⟨hu, by rintro ⟨_, _, h⟩; cases h⟩

private theorem avoids {u : ℕ → X} (hu : Function.Injective u) (x : X) :
    ∀ᶠ n in atTop, u n ≠ x := by
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
  simp only [not_not]
  exact (finite_singleton x).preimage hu.injOn

instance : T1Space X where
  t1 x := by
    rw [← isOpen_compl_iff, open_iff]
    cases x with
    | added =>
      have he : old ⁻¹' ({added} : Set X)ᶜ = univ := by ext; simp
      exact ⟨he.symm ▸ isOpen_univ, fun h ↦ (h rfl).elim⟩
    | old x =>
      have he : old ⁻¹' ({old x} : Set X)ᶜ = {x}ᶜ := by ext; simp
      exact ⟨he.symm ▸ isClosed_singleton.isOpen_compl, fun _ ↦
        avoids (old_inj.comp (child_injective.comp even_inj)) (old x)⟩

/-- Identify the third root with the second one. -/
def collapse : X → Y
  | old x => x
  | added => p

private theorem collapse_continuous : Continuous collapse := by
  rw [continuous_def]
  intro U hu
  exact open_iff.mpr ⟨hu, fun h ↦ (child_tendsto even_inj).eventually (hu.eventually_mem h)⟩

instance : TotallyDisconnectedSpace X where
  isTotallyDisconnected_univ := by
    intro A _ ha
    rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha'⟩
    · exact subsingleton_empty
    have hi := (ha.image collapse collapse_continuous.continuousOn).subsingleton
    have hf : A.Finite := by
      refine ((finite_singleton (old (collapse a))).insert added).subset ?_
      rintro (x | _) hx
      · exact Or.inr (congrArg old (hi (mem_image_of_mem _ hx) (mem_image_of_mem _ ha')))
      exact Or.inl rfl
    exact ha.isDiscrete_iff_subsingleton.mp hf.isDiscrete

private theorem even_first : Tendsto (old ∘ child ∘ even) atTop (𝓝 (old p)) :=
  (old_open.continuous.tendsto p).comp (child_tendsto even_inj)

private theorem even_second : Tendsto (old ∘ child ∘ even) atTop (𝓝 added) :=
  tendsto_nhds.mpr fun _ hu h ↦ (open_iff.mp hu).2 h

/-- The even sequence converges to two distinct roots. -/
theorem notUS : ¬ UniqueSequentialLimitsSpace X := by
  intro hu
  cases hu.eq_of_tendsto even_first even_second

private theorem same_collapse {u : ℕ → X} {a b : X} (ha : Tendsto u atTop (𝓝 a))
    (hb : Tendsto u atTop (𝓝 b)) : collapse a = collapse b :=
  UniqueSequentialLimitsSpace.eq_of_tendsto ((collapse_continuous.tendsto a).comp ha)
    ((collapse_continuous.tendsto b).comp hb)

private theorem second_limit {u : ℕ → X} (hu : Function.Injective u)
    (h : Tendsto u atTop (𝓝 added)) : Tendsto u atTop (𝓝 (old p)) := by
  have ht := (old_open.continuous.tendsto p).comp ((collapse_continuous.tendsto added).comp h)
  apply ht.congr'
  filter_upwards [avoids hu added] with n hn
  change old (collapse (u n)) = u n
  cases he : u n with
  | added => exact (hn he).elim
  | old y => rfl

private theorem odd_first : Tendsto (old ∘ child ∘ odd) atTop (𝓝 (old p)) :=
  (old_open.continuous.tendsto p).comp (child_tendsto odd_inj)

private theorem odd_unique {z : X} (h : Tendsto (old ∘ child ∘ odd) atTop (𝓝 z)) :
    z = old p := by
  cases z with
  | old y => exact congrArg old (same_collapse h odd_first)
  | added =>
    obtain ⟨U, hu, hU, havoid⟩ := separate_children (f := even) (g := odd) (by
      intro n m he
      have hn : 2 * n = 2 * m + 1 := (Infinite.natEmbedding BranchCard.I).injective he
      omega)
    let V := insert added (old '' U)
    have he : old ⁻¹' V = U := by ext; simp [V]
    have ho : IsOpen V := by
      rw [open_iff, he]
      exact ⟨hu, fun _ ↦ Eventually.of_forall fun n ↦ Or.inr ⟨_, hU n, rfl⟩⟩
    obtain ⟨n, hn⟩ := (h.eventually (ho.eventually_mem (mem_insert _ _))).exists
    exact (havoid n (he ▸ (show child (odd n) ∈ old ⁻¹' V from hn))).elim

private theorem fixed_added (e : X ≃ₜ X) : e added = added := by
  have hp : e (old p) ≠ added := by
    intro he
    have h := (e.continuous.tendsto _).comp odd_first
    rw [he] at h
    have ht := second_limit (e.injective.comp (old_inj.comp (child_injective.comp odd_inj))) h
    have he' : e.symm (old p) = old p := odd_unique (by
      simpa [Function.comp_def] using (e.symm.continuous.tendsto _).comp ht)
    have : old p = added := (e.symm_apply_eq.mp he').trans he
    cases this
  have hc := same_collapse ((e.continuous.tendsto added).comp even_second)
    ((e.continuous.tendsto (old p)).comp even_first)
  cases ha : e added with
  | added => rfl
  | old y =>
    cases hb : e (old p) with
    | added => exact (hp hb).elim
    | old z =>
      rw [ha, hb] at hc
      have he := e.injective (ha.trans ((congrArg old (show y = z from hc)).trans hb.symm))
      cases he

instance : RigidSpace X where
  out e := by
    have he : e '' range old = range old := by
      have h : range old = ({added} : Set X)ᶜ := by
        ext y
        cases y <;> simp
      rw [h, e.image_compl, image_singleton, fixed_added]
    let a := old_open.toIsEmbedding.toHomeomorph
    let b := (e.image (range old)).trans (Homeomorph.setCongr he)
    let g := a.trans (b.trans a.symm)
    have hg : g = Homeomorph.refl _ :=
      RigidSpace.out g
    apply Homeomorph.ext
    rintro (x | _)
    · have hx : a.symm (b (a x)) = x := DFunLike.congr_fun hg x
      exact congrArg Subtype.val (a.symm_apply_eq.mp hx)
    exact fixed_added e

instance : Uncountable X := old_inj.uncountable

instance : HasNontrivialConvergentSequence X where
  out := ⟨_, _, old_inj.comp (child_injective.comp even_inj), even_first⟩

/-- The first sequence together with the second root is infinite and compact. -/
theorem notAnticompact : ¬ AnticompactSpace X := by
  intro h
  exact (infinite_range_of_injective (old_inj.comp (child_injective.comp even_inj)))
    ((h.finite_of_isCompact _ even_first.isCompact_insert_range).subset (subset_insert _ _))

private theorem even_discrete : IsDiscrete (range (old ∘ child ∘ even)) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  let g (m : ℕ) := if m = n then even (n + 1) else even m
  obtain ⟨U, ho, hU, havoid⟩ := separate_children (f := fun _ ↦ even n) (g := g) (by
    intro _ m
    by_cases h : m = n <;> simp [g, h, even_inj.eq_iff, Ne.symm])
  refine ⟨old '' U, old_open.isOpenMap _ ho, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨_, hU 0, rfl⟩, mem_range_self n⟩)⟩
  rintro _ ⟨⟨y, hy, he⟩, m, rfl⟩
  have hmy : y = child (even m) := old_inj he
  subst y
  have hmn : m = n := by
    by_contra hne
    exact havoid m (by simpa [g, hne] using hy)
  subst m
  exact rfl

/-- Adjoining either limit to the even sequence gives a compact set.
Their intersection is an infinite discrete subspace. -/
theorem notCoherent : ¬ CoherentSpace X := by
  intro h
  have hs (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have he : a = b := by simpa [SpecLE] using hab
      exact he ▸ ha
  have hc := h.isCompact_inter _ _ even_first.isCompact_insert_range (hs _)
    even_second.isCompact_insert_range (hs _)
  have he (A : Set X) : insert (old p) A ∩ insert added A = A := by
    ext z
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  exact (infinite_range_of_injective (old_inj.comp (child_injective.comp even_inj)))
    (hc.finite even_discrete)

open BranchCard Cardinal

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- The original vertices inside the three-root space. -/
def oldTree : Branch.X k → X := old ∘ SecondRoot.X.old

/-- Adding the roots does not change the original topology. -/
theorem emb : IsOpenEmbedding oldTree := old_open.comp SecondRoot.old_open

/-- Each added root is a limit of original vertices. -/
theorem dense : DenseRange oldTree := by
  have h : ∀ᶠ n in atTop, (old ∘ child ∘ even) n ∈ range oldTree := by
    filter_upwards [avoids (old_inj.comp (child_injective.comp even_inj)) (old p)] with n hn
    change old (child (even n)) ∈ range oldTree
    cases he : child (even n) with
    | old x => exact ⟨x, rfl⟩
    | added => exact (hn (congrArg old he)).elim
  rintro ((x | _) | _)
  · exact subset_closure (mem_range_self x)
  · exact mem_closure_of_tendsto even_first h
  exact mem_closure_of_tendsto even_second h

private theorem subtree_closed (x : Branch.X k) (hx : Branch.val k x ≠ []) :
    IsClosed (oldTree '' Branch.basic k x ∅) := by
  have he : oldTree '' Branch.basic k x ∅ =
      collapse ⁻¹' (SecondRoot.X.old '' Branch.basic k x ∅) := by
    ext z
    cases z <;> simp [oldTree, collapse]
  exact he ▸ (SecondRoot.subtree_clopen x hx).isClosed.preimage collapse_continuous

-- Take a non-root vertex whose label is larger than some other label.
private theorem large_vertex : ∃ x y : List I, x ≠ [] ∧ k y < k x := by
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  rcases lt_or_gt_of_ne (BranchCard.inj.ne (show [i] ≠ [i,i] by simp)) with h | h
  · exact ⟨[i,i], [i], by simp, h⟩
  exact ⟨[i], [i,i], by simp, h⟩

-- Any neighbourhood of that vertex contains an uncountable closed discrete
-- family of children. Separate all these children by a single open cover of X.
private theorem wide_cover {x y : List I} (hx : x ≠ []) (hxy : k y < k x)
    {V : Set X} (ho : IsOpen V) (hv : oldTree (Branch.pt k x) ∈ V) :
    ∃ W : X → Set X, (∀ z, IsOpen (W z)) ∧ (∀ z, z ∈ W z) ∧
      ∀ A : Set X, A.Countable → ¬ V ⊆ ⋃ z ∈ A, W z := by
  obtain ⟨T, ht, hsub⟩ := (Branch.nhds k (Branch.pt k x) _).mp
    ((ho.preimage emb.continuous).mem_nhds hv)
  have hsize : k y ≤ #(Tᶜ : Set I) := by
    rw [mk_compl_of_infinite T (ht.trans_le (BranchCard.bound x))]
    exact BranchCard.bound y
  obtain ⟨B, hb⟩ := le_mk_iff_exists_set.mp hsize
  let S : Set I := Subtype.val '' B
  have hs : #S = k y := (mk_image_eq Subtype.val_injective).trans hb
  let f (j : I) := oldTree (Branch.pt k (j :: x))
  let D := f '' S
  have hi : Function.Injective f := fun _ _ h ↦ (List.cons.inj (emb.injective h)).1
  have hu : ¬ D.Countable := by
    intro hc
    have hm : #D ≤ ℵ₀ := mk_le_aleph0_iff.mpr hc.to_subtype
    rw [show #D = #S from mk_image_eq hi, hs] at hm
    exact (large y).not_ge hm
  have hd : D ⊆ V := by
    rintro _ ⟨_, ⟨j, _, rfl⟩, rfl⟩
    exact hsub (Or.inr ⟨j.val, j.property, List.suffix_refl _⟩)
  have isolate (z : X) : ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ U ∩ D ⊆ {z} := by
    by_cases hz : z = oldTree (Branch.pt k x)
    · subst z
      refine ⟨oldTree '' Branch.basic k (Branch.pt k x) S, emb.isOpenMap _
        (Branch.basic_open k _ _ (hs.trans_lt hxy)), ⟨_, Branch.mem_basic _ _ _, rfl⟩, ?_⟩
      rintro _ ⟨⟨w, hw, he⟩, j, hj, rfl⟩
      have he' : w = Branch.pt k (j :: x) := emb.injective he
      subst w
      rcases hw with h | ⟨b, hbs, hbj⟩
      · exact congrArg oldTree h
      have he : b :: x = j :: x := hbj.eq_of_length rfl
      exact (hbs ((List.cons.inj he).1.symm ▸ hj)).elim
    by_cases hz' : z ∈ oldTree '' Branch.basic k (Branch.pt k x) ∅
    · obtain ⟨w, hw, rfl⟩ := hz'
      obtain ⟨j, _, hj⟩ := Or.resolve_left hw (fun h ↦ hz (congrArg oldTree h))
      refine ⟨oldTree '' Branch.basic k w ∅, emb.isOpenMap _
        (Branch.basic_open k _ _ (Branch.empty_lt _ _)), ⟨_, Branch.mem_basic _ _ _, rfl⟩, ?_⟩
      rintro _ ⟨⟨a, ha, he⟩, b, _, rfl⟩
      have he' : a = Branch.pt k (b :: x) := emb.injective he
      subst a
      have he : Branch.val k w = b :: x :=
        (Branch.basic_suffix k ha).eq_of_length_le hj.length_le
      exact congrArg oldTree (show Branch.pt k (b :: x) = w from he.symm)
    refine ⟨_, (subtree_closed (Branch.pt k x) hx).isOpen_compl, hz', ?_⟩
    rintro _ ⟨h, j, _, rfl⟩
    exact (h ⟨_, Or.inr ⟨j, notMem_empty j, List.suffix_refl _⟩, rfl⟩).elim
  choose W hW hm hi using isolate
  refine ⟨W, hW, hm, fun A ha hc ↦ hu (ha.mono ?_)⟩
  intro z hz
  obtain ⟨w, hw, hwz⟩ := mem_iUnion₂.mp (hc (hd hz))
  exact (show z = w from hi w ⟨hwz, hz⟩).symm ▸ hw

/-- No countable subcover suffices for the neighbourhood found above. -/
theorem notLindelof : ¬ LindelofSpace X := by
  intro h
  obtain ⟨_, _, hx, hxy⟩ := large_vertex
  obtain ⟨W, ho, hm, hn⟩ := wide_cover hx hxy isOpen_univ (mem_univ _)
  obtain ⟨A, ha, hc⟩ := isLindelof_univ.elim_countable_subcover W ho
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hm z⟩)
  exact hn A ha hc

/-- At the chosen vertex, no neighbourhood is way below the entire space. -/
theorem notCoreCompact : ¬ CoreCompactSpace X := by
  intro h
  obtain ⟨x, _, hx, hxy⟩ := large_vertex
  obtain ⟨V, hv, hm, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ
    (oldTree (Branch.pt k x)) (mem_univ _)
  obtain ⟨W, ho, hz, hn⟩ := wide_cover hx hxy hv hm
  have hc := hw.2 (W '' univ) (by rintro _ ⟨z, _, rfl⟩; exact ho z)
    (fun z _ ↦ ⟨_, ⟨z, mem_univ _, rfl⟩, hz z⟩)
  obtain ⟨A, _, ha, hcov⟩ :=
    (exists_subset_image_finite_and («p» := fun t ↦ V ⊆ ⋃₀ t)).mp hc
  exact hn A ha.countable (by simpa using hcov)

end TopologyByExample.Spaces.ThirdRoot

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.TraceCodeSpace
section _Consolidated_007

/-!
# A P-space of cardinality `𝔠` whose weight exceeds `𝔠`

The space `TopologyByExample.TraceCodeSpace`.

Let `G = (ℕ → ℝ) × (ℕ → ℕ → Bool)`, a set of cardinality `𝔠`. A point `(s, h)` of `G` codes a
countable set of reals `{s k}` and a countable family of its subsets, the `n`-th consisting of the
`s k` with `h n k = true`. For `T ⊆ ℝ` let `A T` be the set of codes whose family contains the
trace of `T`. This family of `2^𝔠` subsets of `G` is *independent* in the sense that no `A T` is
covered by countably many other members: given countably many sets `T' ≠ T`, choose for each a
real `α` on which `T` and `T'` differ, and code the set of these reals together with the trace of
`T` alone.

The space is `G` with one extra point `∞`; every point of `G` is isolated, and a set containing
`∞` is open when it contains every point of `G` outside some countable union of members `A T`.
Countable unions of countable families are countable, so this is a P-space; it has cardinality
`𝔠`. In a base, each member around `∞` contains all of `G` outside countably many members `A T`,
and by independence every `T` must occur among these countably many for some basic set inside the
complement of `A T`. So a base of size at most `𝔠` would mention at most `𝔠` sets `T`, fewer than
`2^𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample

namespace TraceCodeSpace

/-- Codes of a countable set of reals together with a countable family of its subsets. -/
abbrev Code : Type := (ℕ → ℝ) × (ℕ → ℕ → Bool)

/-- The codes whose family contains the trace of `T`. -/
def A (T : Set ℝ) : Set Code := {g | ∃ n, ∀ k, (g.1 k ∈ T ↔ g.2 n k = true)}

/-- No member `A T` is covered by countably many other members. -/
theorem exists_mem_A_notMem (T : Set ℝ) {C : Set (Set ℝ)} (hC : C.Countable) (hT : T ∉ C) :
    ∃ g ∈ A T, ∀ T' ∈ C, g ∉ A T' := by
  classical
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hC
  let α : ℕ → ℝ := fun m ↦ Classical.epsilon fun x ↦ ¬(x ∈ T ↔ x ∈ f m)
  refine ⟨(α, fun _ k ↦ decide (α k ∈ T)), ⟨0, fun k ↦ (decide_eq_true_iff).symm⟩, ?_⟩
  rintro T' hT' ⟨n, hn⟩
  obtain ⟨m, rfl⟩ := hf hT'
  have hne : ∃ x, ¬(x ∈ T ↔ x ∈ f m) := by
    by_contra h
    push Not at h
    exact hT (Set.ext h ▸ hT')
  have hspec := Classical.epsilon_spec hne
  exact hspec (by simpa using (hn m).symm)

end TraceCodeSpace

/-- `G` with one extra point at which neighbourhoods omit countably many members `A T`. -/
def TraceCodeSpace : Type := Option TraceCodeSpace.Code

namespace TraceCodeSpace

/-- The topology of `TraceCodeSpace`: points of `G` are isolated, and a neighbourhood of the
extra point contains all of `G` outside countably many members `A T`. -/
instance : TopologicalSpace TraceCodeSpace where
  IsOpen U := (none : Option Code) ∈ U →
    ∃ C : Set (Set ℝ), C.Countable ∧ ∀ g, (∀ T ∈ C, g ∉ A T) → (some g : Option Code) ∈ U
  isOpen_univ _ := ⟨∅, countable_empty, fun _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV h := by
    obtain ⟨C, hC, hCU⟩ := hU h.1
    obtain ⟨D, hD, hDV⟩ := hV h.2
    exact ⟨C ∪ D, hC.union hD, fun g hg ↦
      ⟨hCU g fun T hT ↦ hg T (Or.inl hT), hDV g fun T hT ↦ hg T (Or.inr hT)⟩⟩
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.mp h
    obtain ⟨C, hC, hCU⟩ := hS U hUS hU
    exact ⟨C, hC, fun g hg ↦ mem_sUnion.mpr ⟨U, hUS, hCU g hg⟩⟩

/-- The open sets of `TraceCodeSpace`. -/
theorem isOpen_iff {U : Set TraceCodeSpace} : IsOpen U ↔ ((none : Option Code) ∈ U →
    ∃ C : Set (Set ℝ), C.Countable ∧ ∀ g, (∀ T ∈ C, g ∉ A T) → (some g : Option Code) ∈ U) :=
  Iff.rfl

/-- `TraceCodeSpace` is a P-space. -/
theorem pSpace : PSpace TraceCodeSpace := by
  refine ⟨fun s ⟨S, hSo, hSc, hs⟩ ↦ isOpen_iff.mpr fun hn ↦ ?_⟩
  subst hs
  have : ∀ t ∈ S, ∃ C : Set (Set ℝ), C.Countable ∧
      ∀ g, (∀ T ∈ C, g ∉ A T) → (some g : Option Code) ∈ t :=
    fun t ht ↦ isOpen_iff.mp (hSo t ht) (mem_sInter.mp hn t ht)
  choose C hC hCt using this
  refine ⟨⋃ t ∈ S, ⋃ (ht : t ∈ S), C t ht, hSc.biUnion fun t _ ↦ countable_iUnion fun ht ↦ hC t ht,
    fun g hg ↦ mem_sInter.mpr fun t ht ↦ hCt t ht g fun T hT ↦ hg T ?_⟩
  exact mem_biUnion ht (mem_iUnion.mpr ⟨ht, hT⟩)

/-- `TraceCodeSpace` has cardinality `𝔠`. -/
theorem mk_space : #TraceCodeSpace = 𝔠 := by
  have hreal : #(ℕ → ℝ) = 𝔠 := by
    rw [mk_arrow, mk_real, mk_nat]
    simp [continuum_power_aleph0]
  have hbool : #(ℕ → ℕ → Bool) = 𝔠 := by
    rw [mk_arrow, mk_arrow, mk_bool, mk_nat]
    simp [two_power_aleph0, continuum_power_aleph0]
  change #(Option Code) = 𝔠
  rw [mk_option, mk_prod, hreal, hbool]
  simpa using continuum_add_nat 1

/-- `TraceCodeSpace` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum TraceCodeSpace := by
  rintro ⟨B, hB, hBc⟩
  classical
  have hC : ∀ b : B, ∃ C : Set (Set ℝ), C.Countable ∧ ((none : Option Code) ∈ b.val →
      ∀ g, (∀ T ∈ C, g ∉ A T) → (some g : Option Code) ∈ b.val) := by
    intro b
    by_cases hn : (none : Option Code) ∈ b.val
    · obtain ⟨C, hC, hCb⟩ := isOpen_iff.mp (hB.isOpen b.property) hn
      exact ⟨C, hC, fun _ ↦ hCb⟩
    · exact ⟨∅, countable_empty, fun h ↦ (hn h).elim⟩
  choose C hCc hCb using hC
  have he : ∀ b : B, ∃ e : ℕ → Set ℝ, C b ⊆ range e := fun b ↦
    countable_iff_exists_subset_range.mp (hCc b)
  choose e he using he
  have hsurj : Function.Surjective fun p : B × ℕ ↦ e p.1 p.2 := by
    intro T
    let N : Set TraceCodeSpace := {x | ∀ g, x = (some g : Option Code) → g ∉ A T}
    have hNo : IsOpen N := isOpen_iff.mpr fun _ ↦ ⟨{T}, countable_singleton T,
      fun g hg g' hg' ↦ Option.some_injective _ hg' ▸ hg T rfl⟩
    have hnN : (none : Option Code) ∈ N := fun g hg ↦ (Option.some_ne_none g hg.symm).elim
    obtain ⟨b, hbB, hnb, hbN⟩ := hB.exists_subset_of_mem_open hnN hNo
    have hT : T ∈ C ⟨b, hbB⟩ := by
      by_contra hT
      obtain ⟨g, hgT, hg⟩ := exists_mem_A_notMem T (hCc ⟨b, hbB⟩) hT
      exact hbN (hCb ⟨b, hbB⟩ hnb g hg) g rfl hgT
    obtain ⟨n, hn⟩ := he ⟨b, hbB⟩ hT
    exact ⟨(⟨b, hbB⟩, n), hn⟩
  have h1 : #(Set ℝ) ≤ #(B × ℕ) := mk_le_of_surjective hsurj
  rw [mk_set, mk_real, mk_prod, mk_nat] at h1
  simp only [lift_id] at h1
  have h2 : #B * ℵ₀ ≤ 𝔠 := (mul_le_mul' hBc le_rfl).trans continuum_mul_aleph0.le
  exact (cantor 𝔠).not_ge (h1.trans h2)

end TraceCodeSpace

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.TwoLimitSequence
section _Consolidated_008

/-!
# A convergent sequence with two limits

In this file we define `TopologyByExample.TwoLimitSequence`, the natural numbers together with two
extra points `lim false` and `lim true`. Each natural number is isolated, and a basic neighbourhood
of `lim i` is `lim i` together with all natural numbers from some point on. So the sequence of
natural numbers converges to both extra points, and any two neighbourhoods of the two limits meet:
the space is not Hausdorff, and every continuous map to a Hausdorff space identifies the two limits.
It is the one-point compactification of a countable discrete space with its point at infinity
doubled.

Points are closed, so the space is T₁. Each natural number is a clopen singleton, and the two limits
can be separated by open sets inside the set of limits; so a connected subset has at most one
point, and the space is totally disconnected. It is compact (the union of the sequence and one limit
is compact, and one point remains) and countable, with countable neighbourhood bases, so it is
second countable.

## Main definitions

* `TopologyByExample.TwoLimitSequence`: the space.
* `TopologyByExample.TwoLimitSequence.limNhd`: the basic neighbourhoods of the limits.

## Main statements

* `TopologyByExample.TwoLimitSequence.isOpen_iff`,
  `TopologyByExample.TwoLimitSequence.hasBasis_nhds_lim`,
  `TopologyByExample.TwoLimitSequence.nhds_nat`: open sets and neighbourhoods.
* Instances: `Countable`, `FirstCountableTopology`, `T1Space`, `CompactSpace`,
  `TotallyDisconnectedSpace`.
* `TopologyByExample.TwoLimitSequence.secondCountableTopology`: the space is second countable.
* `TopologyByExample.TwoLimitSequence.tendsto_nat`: the sequence converges to both limits.
* `TopologyByExample.TwoLimitSequence.not_t2Space`: the space is not Hausdorff.
* `TopologyByExample.TwoLimitSequence.eq_of_continuous`: a continuous map to a Hausdorff space
  takes the same value at the two limits.

## Tags

convergent sequence, two limits, T₁, not Hausdorff, totally disconnected, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The points of a convergent sequence with two limits: the natural numbers and two limits. -/
inductive TwoLimitSequence : Type
  /-- The terms of the sequence. -/
  | nat (n : ℕ)
  /-- The two limits. -/
  | lim (i : Bool)
  deriving DecidableEq

namespace TwoLimitSequence

/-- An encoding of the points, used to show that there are countably many. -/
def encode : TwoLimitSequence → ℕ ⊕ Bool
  | nat n => .inl n
  | lim i => .inr i

/-- The encoding of the points is injective. -/
theorem encode_injective : Function.Injective encode := by
  rintro (_ | _) (_ | _) h <;> simp_all [encode]

/-- The space is countable. -/
instance instCountable : Countable TwoLimitSequence := encode_injective.countable

/-- No term of the sequence is a limit. -/
@[simp] theorem nat_ne_lim (n : ℕ) (i : Bool) : nat n ≠ lim i := nofun

/-- The terms of the sequence are distinct. -/
theorem nat_injective : Function.Injective nat := fun _ _ h ↦ nat.inj h

/-- A set is open if, whenever it contains a limit, it contains all large natural numbers. -/
instance instTopologicalSpace : TopologicalSpace TwoLimitSequence where
  IsOpen U := ∀ i, lim i ∈ U → ∀ᶠ n in atTop, nat n ∈ U
  isOpen_univ := by simp
  isOpen_inter s t hs ht i hi := (hs i hi.1).and (ht i hi.2)
  isOpen_sUnion S hS i := fun ⟨t, ht, hi⟩ ↦ ((hS t ht) i hi).mono fun _ h ↦ ⟨t, ht, h⟩

/-- The open sets of the space, by definition. -/
theorem isOpen_iff {U : Set TwoLimitSequence} :
    IsOpen U ↔ ∀ i, lim i ∈ U → ∀ᶠ n in atTop, nat n ∈ U :=
  Iff.rfl

/-- The basic neighbourhood of `lim i`: the limit together with all `nat n` with `N ≤ n`. -/
def limNhd (i : Bool) (N : ℕ) : Set TwoLimitSequence :=
  {x | match x with
    | nat n => N ≤ n
    | lim j => j = i}

/-- The terms of the sequence in `limNhd i N` are those from `N` on. -/
@[simp] theorem nat_mem_limNhd {i : Bool} {N n : ℕ} : nat n ∈ limNhd i N ↔ N ≤ n := Iff.rfl

/-- The only limit in `limNhd i N` is `lim i`. -/
@[simp] theorem lim_mem_limNhd {i j : Bool} {N : ℕ} : lim j ∈ limNhd i N ↔ j = i := Iff.rfl

/-- The basic neighbourhoods of the limits are open. -/
theorem isOpen_limNhd (i : Bool) (N : ℕ) : IsOpen (limNhd i N) := fun _ _ ↦
  eventually_ge_atTop N

/-- The basic neighbourhoods of `lim i` form a base of its neighbourhoods. -/
theorem hasBasis_nhds_lim (i : Bool) : (𝓝 (lim i)).HasBasis (fun _ ↦ True) (limNhd i) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨N, _, hN⟩ ↦
    mem_of_superset ((isOpen_limNhd i N).mem_nhds rfl) hN⟩⟩
  obtain ⟨U, hUt, hU, hiU⟩ := mem_nhds_iff.1 ht
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hU i hiU)
  refine ⟨N, trivial, fun x hx ↦ hUt ?_⟩
  cases x with
  | nat n => exact hN n hx
  | lim j => exact (show j = i from hx) ▸ hiU

/-- The terms of the sequence are isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set TwoLimitSequence) := by
  rintro i ⟨⟩

/-- The neighbourhoods of a term of the sequence are the sets containing it. -/
theorem nhds_nat (n : ℕ) : 𝓝 (nat n) = pure (nat n) :=
  isOpen_singleton_iff_nhds_eq_pure _ |>.1 (isOpen_singleton_nat n)

/-- The sequence converges to both limits. -/
theorem tendsto_nat (i : Bool) : Tendsto nat atTop (𝓝 (lim i)) :=
  (hasBasis_nhds_lim i).tendsto_right_iff.2 fun N _ ↦ eventually_ge_atTop N

/-- The space is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology TwoLimitSequence where
  nhds_generated_countable
    | nat n => by rw [nhds_nat]; infer_instance
    | lim i => (hasBasis_nhds_lim i).isCountablyGenerated

/-- The space is second countable: it is countable and first countable. -/
theorem secondCountableTopology : SecondCountableTopology TwoLimitSequence := inferInstance

/-- Points are closed: the space is T₁. -/
instance instT1Space : T1Space TwoLimitSequence where
  t1 x := by
    rw [← isOpen_compl_iff]
    intro i _
    cases x with
    | nat k => exact (eventually_ne_atTop k).mono fun n hn h ↦ hn (nat.inj h)
    | lim j => exact Eventually.of_forall fun n h ↦ nat_ne_lim n j h

/-- The space is compact: the sequence with one limit is compact, and one point remains. -/
instance instCompactSpace : CompactSpace TwoLimitSequence where
  isCompact_univ := by
    have : (univ : Set TwoLimitSequence) = insert (lim false) (range nat) ∪ {lim true} := by
      ext (_ | (_ | _)) <;> simp
    rw [this]
    exact (tendsto_nat false).isCompact_insert_range.union isCompact_singleton

/-- The terms of the sequence are clopen singletons. -/
theorem isClopen_singleton_nat (n : ℕ) : IsClopen ({nat n} : Set TwoLimitSequence) :=
  ⟨isClosed_singleton, isOpen_singleton_nat n⟩

/-- A preconnected set containing a term of the sequence contains nothing else. -/
theorem subset_singleton_of_isPreconnected {t : Set TwoLimitSequence} (ht : IsPreconnected t)
    {n : ℕ} (hn : nat n ∈ t) : t ⊆ {nat n} :=
  ht.subset_isClopen (isClopen_singleton_nat n) ⟨nat n, hn, rfl⟩

/-- The space is totally disconnected. -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace TwoLimitSequence where
  isTotallyDisconnected_univ t _ ht := by
    intro x hx y hy
    cases x with
    | nat n => exact (subset_singleton_of_isPreconnected ht hx hy).symm
    | lim i =>
      cases y with
      | nat n => exact subset_singleton_of_isPreconnected ht hy hx
      | lim j =>
        by_contra hij
        have hij : i ≠ j := fun h ↦ hij (h ▸ rfl)
        obtain ⟨z, hzt, hzi, hzj⟩ := ht (limNhd i 0) (limNhd j 0) (isOpen_limNhd i 0)
          (isOpen_limNhd j 0)
          (fun z _ ↦ by
            cases z with
            | nat n => simp
            | lim k =>
              simp only [mem_union, lim_mem_limNhd]
              cases i <;> cases j <;> cases k <;> simp_all)
          ⟨lim i, hx, rfl⟩ ⟨lim j, hy, rfl⟩
        cases z with
        | nat n => exact nat_ne_lim n i (subset_singleton_of_isPreconnected ht hzt hx).symm
        | lim k => exact hij ((show k = i from hzi).symm.trans hzj)

/-- Two neighbourhoods of the two limits meet. -/
theorem nonempty_inter {U V : Set TwoLimitSequence} (hU : U ∈ 𝓝 (lim false))
    (hV : V ∈ 𝓝 (lim true)) : (U ∩ V).Nonempty :=
  let ⟨n, h⟩ :=
    (((tendsto_nat false).eventually_mem hU).and ((tendsto_nat true).eventually_mem hV)).exists
  ⟨nat n, h⟩

/-- The space is not Hausdorff: the two limits cannot be separated. -/
theorem not_t2Space : ¬T2Space TwoLimitSequence := fun _ ↦ by
  obtain ⟨U, V, hU, hV, hfU, htV, hUV⟩ := t2_separation (x := lim false) (y := lim true) (by simp)
  exact (nonempty_inter (hU.mem_nhds hfU) (hV.mem_nhds htV)).ne_empty hUV.inter_eq

/-- Every continuous map from the space to a Hausdorff space takes the same value at the two
limits. -/
theorem eq_of_continuous {Y : Type*} [TopologicalSpace Y] [T2Space Y] {f : TwoLimitSequence → Y}
    (hf : Continuous f) : f (lim false) = f (lim true) :=
  tendsto_nhds_unique ((hf.tendsto _).comp (tendsto_nat false))
    ((hf.tendsto _).comp (tendsto_nat true))

end TwoLimitSequence

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function
open scoped NNReal

/-! ### The convergent sequence with two limits -/

namespace TwoLimitSequence

/-- A term of the sequence in the closure of a set lies in the set. -/
theorem nat_mem_of_mem_closure {s : Set TwoLimitSequence} {n : ℕ} (h : nat n ∈ closure s) :
    nat n ∈ s := by
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.1 h _ (isOpen_singleton_nat n) rfl
  exact hx

/-- An open set containing all large terms of the sequence has both limits in its closure. -/
theorem lim_mem_closure {s : Set TwoLimitSequence} (h : ∀ᶠ n in atTop, nat n ∈ s) (i : Bool) :
    lim i ∈ closure s :=
  mem_closure_of_tendsto (tendsto_nat i) h

/-- The convergent sequence with two limits is not semiregular: a regular open set containing one
limit contains all large terms, so its closure contains a neighbourhood of the other limit. -/
theorem not_semiregularSpace : ¬SemiregularSpace TwoLimitSequence := by
  intro h
  rw [semiregularSpace_iff_isRegularOpen] at h
  obtain ⟨V, hV, hfV, hVU⟩ := h.isOpen_iff.1 (isOpen_limNhd false 0) (lim false) rfl
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hV.isOpen false hfV)
  have hsub : limNhd true N ⊆ closure V := by
    rintro (n | j) hx
    · exact subset_closure (hN n hx)
    · rw [show j = true from hx]
      exact lim_mem_closure (eventually_atTop.2 ⟨N, hN⟩) true
  have hmem : lim true ∈ V := by
    rw [← hV]
    exact interior_maximal hsub (isOpen_limNhd true N) rfl
  exact absurd (hVU hmem) (by simp)

/-- The convergent sequence with two limits is not extremally disconnected: the closure of the open
set of even terms contains the limits but no odd term, so it is not open. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected TwoLimitSequence := by
  intro h
  set E : Set TwoLimitSequence := range fun n ↦ nat (2 * n)
  have hE : IsOpen E := isOpen_iff.2 fun i ⟨n, hn⟩ ↦ by cases hn
  have hlim : lim false ∈ closure E :=
    (mem_closure_iff_nhds_basis (hasBasis_nhds_lim false)).2 fun N _ ↦
      ⟨nat (2 * N), ⟨N, rfl⟩, by simp; omega⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((h.open_closure E hE) false hlim)
  obtain ⟨n, hn⟩ := nat_mem_of_mem_closure (hN (2 * N + 1) (by omega))
  have := nat.inj hn
  omega

/-- The convergent sequence with two limits is scattered: a nonempty set contains an isolated term
of the sequence, or else a limit, isolated in it by `limNhd i 0`. -/
instance instScatteredSpace : ScatteredSpace TwoLimitSequence := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hnat : ∃ n, nat n ∈ s
  · obtain ⟨n, h⟩ := hnat
    exact ⟨_, h, _, (isOpen_singleton_nat n).mem_nhds rfl, inter_subset_left⟩
  push Not at hnat
  obtain ⟨x, hx⟩ := hs
  rcases x with n | i
  · exact absurd hx (hnat n)
  · refine ⟨_, hx, _, (isOpen_limNhd i 0).mem_nhds rfl, ?_⟩
    rintro (n | j) ⟨hy, hy'⟩
    · exact absurd hy' (hnat n)
    · rw [show j = i from hy]
      rfl

end TwoLimitSequence

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.UncountablePetalBouquet
section _Consolidated_009

/-!
# The uncountable petal bouquet

Let `Y = Σ _ : OmegaOne, Set.Ioc (0 : ℝ) 1` be the disjoint union of `ω₁` copies of the
half-open interval `(0, 1]`. Each copy is locally compact, Hausdorff, and metrizable (hence
completely normal), so `Y` is locally compact, Hausdorff, and completely normal.

Its one-point compactification `UncountablePetalBouquet := OnePoint Y` is compact, Hausdorff,
completely normal, arc connected, and locally arc connected, but not perfectly normal because
the point at infinity is closed and not a `G_δ` set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint
open scoped unitInterval

namespace TopologyByExample

/-- The disjoint union of `ω₁` copies of the half-open unit interval `(0, 1]`. -/
abbrev PetalBase : Type := Σ _ : OmegaOne, Ioc (0 : ℝ) 1

/-- The uncountable petal bouquet: the one-point compactification of `⨆_{α : ω₁} (0, 1]`. -/
abbrev UncountablePetalBouquet : Type := OnePoint PetalBase

namespace UncountablePetalBouquet

/-! ### Properties of the base space `PetalBase` -/

/-- Inclusion of the `α`-th petal `(0, 1]` into `PetalBase`. -/
def petalMk (α : OmegaOne) (r : Ioc (0 : ℝ) 1) : PetalBase :=
  ⟨α, r⟩

private theorem isOpenEmbedding_petal (α : OmegaOne) :
    IsOpenEmbedding (petalMk α) :=
  @Topology.IsOpenEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ α

private theorem isClosedEmbedding_petal (α : OmegaOne) :
    IsClosedEmbedding (petalMk α) :=
  @Topology.IsClosedEmbedding.sigmaMk OmegaOne (fun _ ↦ Ioc (0 : ℝ) 1) _ α

private theorem isCompact_Ioc_ge {δ : ℝ} (hδ : 0 < δ) :
    IsCompact {r : Ioc (0 : ℝ) 1 | δ ≤ r.val} := by
  by_cases hδ1 : δ ≤ 1
  · let f : Icc δ 1 → Ioc (0 : ℝ) 1 := fun x ↦ ⟨x.val, lt_of_lt_of_le hδ x.property.1, x.property.2⟩
    have hf : Continuous f := continuous_subtypeVal.subtype_mk _
    have heq : {r : Ioc (0 : ℝ) 1 | δ ≤ r.val} = range f := by
      ext r
      exact ⟨fun hr ↦ ⟨⟨r.val, hr, r.property.2⟩, rfl⟩, fun ⟨x, hx⟩ ↦ hx ▸ x.property.1⟩
    rw [heq]
    exact isCompact_range hf
  · have hemp : {r : Ioc (0 : ℝ) 1 | δ ≤ r.val} = ∅ := by
      ext r
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_le]
      exact lt_of_le_of_lt r.property.2 (not_le.mp hδ1)
    rw [hemp]
    exact isCompact_empty

/-- `PetalBase` is weakly locally compact: each point `⟨α, r⟩` has the compact neighbourhood
`Sigma.mk α '' {t | r / 2 ≤ t}`. -/
instance instWeaklyLocallyCompactSpacePetalBase : WeaklyLocallyCompactSpace PetalBase where
  exists_compact_mem_nhds x := by
    rcases x with ⟨α, r⟩
    have hr : 0 < r.val := r.property.1
    let K : Set (Ioc (0 : ℝ) 1) := {t | r.val / 2 ≤ t.val}
    have hKcomp : IsCompact K := isCompact_Ioc_ge (half_pos hr)
    let U : Set (Ioc (0 : ℝ) 1) := {t | r.val / 2 < t.val}
    have hUo : IsOpen U := isOpen_Ioi.preimage continuous_subtypeVal
    have hrU : r ∈ U := half_lt_self hr
    have hUK : U ⊆ K := fun _ ht ↦ le_of_lt (show r.val / 2 < _ from ht)
    refine ⟨petalMk α '' K, hKcomp.image (isOpenEmbedding_petal α).continuous, ?_⟩
    refine mem_of_superset
      (((isOpenEmbedding_petal α).isOpenMap U hUo).mem_nhds ⟨r, hrU, rfl⟩)
      (image_mono hUK)

/-- `PetalBase` is completely normal, being a disjoint union of metrizable (hence completely normal)
copies of `(0, 1]`. -/
instance instCompletelyNormalSpacePetalBase : CompletelyNormalSpace PetalBase := by
  refine ⟨fun s t hst hts ↦ separatedNhds_iff_disjoint.mp ?_⟩
  have hsep (α : OmegaOne) : ∃ U V : Set (Ioc (0 : ℝ) 1),
      IsOpen U ∧ IsOpen V ∧
      petalMk α ⁻¹' s ⊆ U ∧ petalMk α ⁻¹' t ⊆ V ∧ Disjoint U V := by
    have h1 : Disjoint (closure (petalMk α ⁻¹' s)) (petalMk α ⁻¹' t) :=
      (hst.preimage (petalMk α)).mono_left
        ((isOpenEmbedding_petal α).continuous.closure_preimage_subset s)
    have h2 : Disjoint (petalMk α ⁻¹' s) (closure (petalMk α ⁻¹' t)) :=
      (hts.preimage (petalMk α)).mono_right
        ((isOpenEmbedding_petal α).continuous.closure_preimage_subset t)
    exact separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h1 h2)
  choose U V hUo hVo hsU htV hUV using hsep
  refine ⟨⋃ α, petalMk α '' U α, ⋃ α, petalMk α '' V α,
    isOpen_iUnion fun α ↦ (isOpenEmbedding_petal α).isOpenMap _ (hUo α),
    isOpen_iUnion fun α ↦ (isOpenEmbedding_petal α).isOpenMap _ (hVo α),
    fun x hx ↦ mem_iUnion.mpr ⟨x.1, x.2, hsU x.1 hx, rfl⟩,
    fun x hx ↦ mem_iUnion.mpr ⟨x.1, x.2, htV x.1 hx, rfl⟩, ?_⟩
  refine disjoint_left.mpr fun x hxU hxV ↦ ?_
  obtain ⟨α, r₁, hr₁, h1⟩ := mem_iUnion.mp hxU
  obtain ⟨β, r₂, hr₂, h2⟩ := mem_iUnion.mp hxV
  have heq : (⟨α, r₁⟩ : PetalBase) = ⟨β, r₂⟩ := h1.trans h2.symm
  cases heq
  exact disjoint_left.mp (hUV α) hr₁ hr₂

/-! ### Basic separation, compactness, and non-perfect-normality -/

/-- The petal point `⟨⊥, 1⟩` in `UncountablePetalBouquet`. -/
def basePoint : UncountablePetalBouquet :=
  OnePoint.some ⟨⊥, ⟨1, zero_lt_one, le_rfl⟩⟩

/-- `UncountablePetalBouquet` is nonempty. -/
theorem nonempty : Nonempty UncountablePetalBouquet := ⟨∞⟩

/-- `UncountablePetalBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial UncountablePetalBouquet :=
  ⟨⟨∞, basePoint, (OnePoint.coe_ne_infty _).symm⟩⟩

/-- `UncountablePetalBouquet` is compact. -/
theorem compactSpace : CompactSpace UncountablePetalBouquet := inferInstance

/-- `UncountablePetalBouquet` is Hausdorff. -/
theorem t2Space : T2Space UncountablePetalBouquet := inferInstance

/-- `UncountablePetalBouquet` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace UncountablePetalBouquet :=
  completelyNormalSpace_onePoint

/-- Every compact subset of `PetalBase` meets only finitely many petals. -/
theorem finite_fst_image_of_isCompact {K : Set PetalBase} (hK : IsCompact K) :
    (Sigma.fst '' K).Finite := by
  have hcov : K ⊆ ⋃ α : OmegaOne, range (petalMk α) := fun x _ ↦
    mem_iUnion.mpr ⟨x.1, x.2, rfl⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover
    (fun α ↦ range (petalMk α))
    (fun α ↦ (isOpenEmbedding_petal α).isOpen_range) hcov
  refine s.finite_toSet.subset ?_
  rintro α ⟨x, hxK, rfl⟩
  obtain ⟨β, hβs, r, hr⟩ := mem_iUnion₂.mp (hs hxK)
  have hβα : β = x.1 := congrArg Sigma.fst hr
  exact hβα ▸ hβs

/-- `UncountablePetalBouquet` is not perfectly normal: `{∞}` is closed and not `G_δ`. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UncountablePetalBouquet := by
  intro hPN
  have hcl : IsClosed ({∞} : Set UncountablePetalBouquet) := isClosed_singleton
  obtain ⟨U, hUo, hUeq⟩ := isGδ_iff_eq_iInter_nat.mp hcl.isGδ
  have hcomp (n : ℕ) :
      IsCompact ((OnePoint.some : PetalBase → UncountablePetalBouquet) ⁻¹' (U n)ᶜ) := by
    have hinf : (∞ : UncountablePetalBouquet) ∈ U n := by
      have : (∞ : UncountablePetalBouquet) ∈ ⋂ m, U m := hUeq ▸ mem_singleton ∞
      exact mem_iInter.mp this n
    have hUn : IsOpen (U n) := hUo n
    have heq : ((OnePoint.some : PetalBase → UncountablePetalBouquet) ''
        ((OnePoint.some : PetalBase → UncountablePetalBouquet) ⁻¹' (U n)ᶜ))ᶜ = U n := by
      ext x
      cases x using OnePoint.rec with
      | infty => exact ⟨fun _ ↦ hinf, fun _ ↦ OnePoint.infty_notMem_image_coe⟩
      | coe p =>
        exact ⟨fun h ↦ by_contra fun hp ↦ h ⟨p, hp, rfl⟩,
          fun hp ⟨q, hq, hqp⟩ ↦ hq (OnePoint.coe_injective hqp ▸ hp)⟩
    rw [← heq] at hUn
    exact (OnePoint.isOpen_compl_image_coe.mp hUn).2
  let S : Set OmegaOne := ⋃ n : ℕ, Sigma.fst ''
    ((OnePoint.some : PetalBase → UncountablePetalBouquet) ⁻¹' (U n)ᶜ)
  have hSc : S.Countable :=
    countable_iUnion fun n ↦ (finite_fst_image_of_isCompact (hcomp n)).countable
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hSc
  let α : OmegaOne := Order.succ β
  let p : PetalBase := ⟨α, ⟨1, zero_lt_one, le_rfl⟩⟩
  have hnotmem : (OnePoint.some p : UncountablePetalBouquet) ∉ ⋂ n, U n := by
    rw [← hUeq]
    exact fun h ↦ OnePoint.coe_ne_infty p (mem_singleton_iff.mp h)
  simp only [mem_iInter, not_forall] at hnotmem
  obtain ⟨n, hnp⟩ := hnotmem
  have hαS : α ∈ S := mem_iUnion.mpr ⟨n, p, hnp, rfl⟩
  exact not_lt_of_ge (hβ hαS) (Order.lt_succ β)

/-! ### Basic star neighbourhoods of `∞` -/

/-- The star neighbourhood of `∞` omitting `{r ≥ δ}` on petals in the finite set `F`. -/
def starNbhd (F : Finset OmegaOne) (δ : ℝ) : Set UncountablePetalBouquet :=
  {x | OnePoint.rec True (fun p : PetalBase ↦ p.1 ∉ F ∨ p.2.val < δ) x}

theorem infty_mem_starNbhd (F : Finset OmegaOne) (δ : ℝ) :
    (∞ : UncountablePetalBouquet) ∈ starNbhd F δ := trivial

theorem coe_mem_starNbhd_iff (F : Finset OmegaOne) (δ : ℝ) (p : PetalBase) :
    (OnePoint.some p : UncountablePetalBouquet) ∈ starNbhd F δ ↔ p.1 ∉ F ∨ p.2.val < δ :=
  Iff.rfl

theorem starNbhd_empty_one : starNbhd ∅ 1 = univ := by
  ext x
  cases x using OnePoint.rec with
  | infty => simp [infty_mem_starNbhd]
  | coe p => simp [coe_mem_starNbhd_iff]

/-- Every star neighbourhood `starNbhd F δ` with `0 < δ` is open. -/
theorem isOpen_starNbhd (F : Finset OmegaOne) {δ : ℝ} (hδ : 0 < δ) :
    IsOpen (starNbhd F δ) := by
  let K : Set PetalBase := ⋃ α ∈ (F : Set OmegaOne),
    petalMk α '' {r : Ioc (0 : ℝ) 1 | δ ≤ r.val}
  have hKcl : IsClosed K :=
    F.finite_toSet.isClosed_biUnion fun α _ ↦
      (isClosedEmbedding_petal α).isClosedMap _
        (isClosed_Ici.preimage continuous_subtypeVal)
  have hKcomp : IsCompact K :=
    F.finite_toSet.isCompact_biUnion fun α _ ↦
      (isCompact_Ioc_ge hδ).image (isOpenEmbedding_petal α).continuous
  have heq : starNbhd F δ = ((OnePoint.some : PetalBase → UncountablePetalBouquet) '' K)ᶜ := by
    ext x
    cases x using OnePoint.rec with
    | infty =>
      simp only [infty_mem_starNbhd, mem_compl_iff, true_iff]
      exact OnePoint.infty_notMem_image_coe
    | coe p =>
      rw [coe_mem_starNbhd_iff]
      constructor
      · intro hp hmem
        obtain ⟨q, hqK, hqp⟩ := hmem
        have hqeq : q = p := OnePoint.coe_injective hqp
        subst hqeq
        obtain ⟨α, hαF, r, hrδ, hrp⟩ := mem_iUnion₂.mp hqK
        rcases q with ⟨β, s⟩
        cases hrp
        rcases hp with hnotF | hlt
        · exact hnotF hαF
        · exact not_lt_of_ge hrδ hlt
      · intro h
        by_cases hαF : p.1 ∈ F
        · right
          by_contra hge
          refine h ⟨p, mem_iUnion₂.mpr ⟨p.1, hαF, p.2, not_lt.mp hge, rfl⟩, rfl⟩
        · exact Or.inl hαF
  rw [heq]
  exact OnePoint.isOpen_compl_image_coe.mpr ⟨hKcl, hKcomp⟩

/-- Every open neighbourhood of `∞` contains `starNbhd F δ` for some `F` and `0 < δ ≤ 1`. -/
theorem exists_starNbhd_subset {U : Set UncountablePetalBouquet} (hUo : IsOpen U) (hinf : ∞ ∈ U) :
    ∃ (F : Finset OmegaOne) (δ : ℝ), 0 < δ ∧ δ ≤ 1 ∧ starNbhd F δ ⊆ U := by
  classical
  let K : Set PetalBase := (OnePoint.some : PetalBase → UncountablePetalBouquet) ⁻¹' Uᶜ
  have hKcomp : IsCompact K := by
    have heq : ((OnePoint.some : PetalBase → UncountablePetalBouquet) '' K)ᶜ = U := by
      ext x
      cases x using OnePoint.rec with
      | infty => exact ⟨fun _ ↦ hinf, fun _ ↦ OnePoint.infty_notMem_image_coe⟩
      | coe p =>
        exact ⟨fun h ↦ by_contra fun hp ↦ h ⟨p, hp, rfl⟩,
          fun hp ⟨q, hq, hqp⟩ ↦ hq (OnePoint.coe_injective hqp ▸ hp)⟩
    rw [← heq] at hUo
    exact (OnePoint.isOpen_compl_image_coe.mp hUo).2
  let F : Finset OmegaOne := (finite_fst_image_of_isCompact hKcomp).toFinset
  have hKF : ∀ p ∈ K, p.1 ∈ F := fun p hp ↦
    (Finite.mem_toFinset _).mpr ⟨p, hp, rfl⟩
  have hfiber (α : OmegaOne) : ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧
      ∀ r : Ioc (0 : ℝ) 1, (⟨α, r⟩ : PetalBase) ∈ K → δ ≤ r.val := by
    let Kα : Set (Ioc (0 : ℝ) 1) := petalMk α ⁻¹' K
    have hKα_comp : IsCompact Kα :=
      (isClosedEmbedding_petal α).isCompact_preimage hKcomp
    let Sα : Set ℝ := Subtype.val '' Kα
    have hSα_comp : IsCompact Sα := hKα_comp.image continuous_subtypeVal
    rcases Sα.eq_empty_or_nonempty with hE | hNE
    · refine ⟨1, zero_lt_one, le_rfl, fun r hr ↦ ?_⟩
      have : r.val ∈ Sα := ⟨r, hr, rfl⟩
      rw [hE] at this
      exact this.elim
    · obtain ⟨m, hmS, hmin⟩ := hSα_comp.exists_isMinOn hNE continuousOn_id
      obtain ⟨r₀, -, rfl⟩ := hmS
      exact ⟨r₀.val, r₀.property.1, r₀.property.2, fun r hr ↦ hmin ⟨r, hr, rfl⟩⟩
  choose δf hδpos hδle1 hδmin using hfiber
  rcases F.eq_empty_or_nonempty with hFe | hFne
  · refine ⟨∅, 1, zero_lt_one, le_rfl, fun x _ ↦ ?_⟩
    cases x using OnePoint.rec with
    | infty => exact hinf
    | coe p =>
      by_contra hpU
      have hpF : p.1 ∈ F := hKF p hpU
      rw [hFe] at hpF
      exact Finset.notMem_empty _ hpF
  · let δ : ℝ := F.inf' hFne δf
    have hδp : 0 < δ := (Finset.lt_inf'_iff hFne).mpr fun α _ ↦ hδpos α
    have hδ1 : δ ≤ 1 := by
      obtain ⟨α₀, hα₀⟩ := hFne
      exact (Finset.inf'_le δf hα₀).trans (hδle1 α₀)
    refine ⟨F, δ, hδp, hδ1, fun x hx ↦ ?_⟩
    cases x using OnePoint.rec with
    | infty => exact hinf
    | coe p =>
      by_contra hpU
      have hpF : p.1 ∈ F := hKF p hpU
      rw [coe_mem_starNbhd_iff] at hx
      rcases hx with hnotF | hlt
      · exact hnotF hpF
      · exact not_lt_of_ge ((Finset.inf'_le δf hpF).trans (hδmin p.1 p.2 hpU)) hlt

/-! ### Radial arcs and arc connectedness of star neighbourhoods -/

/-- The radial map from `∞` to `coe ⟨α, r⟩` along petal `α`. -/
def radialFun (α : OmegaOne) (r : Ioc (0 : ℝ) 1) (t : I) : UncountablePetalBouquet :=
  if h : t.val = 0 then ∞
  else OnePoint.some ⟨α, ⟨t.val * r.val,
    mul_pos (lt_of_le_of_ne t.property.1 (Ne.symm h)) r.property.1,
    (mul_le_of_le_one_left r.property.1.le t.property.2).trans r.property.2⟩⟩

theorem radialFun_zero (α : OmegaOne) (r : Ioc (0 : ℝ) 1) :
    radialFun α r 0 = ∞ := by
  simp [radialFun]

theorem radialFun_one (α : OmegaOne) (r : Ioc (0 : ℝ) 1) :
    radialFun α r 1 = OnePoint.some ⟨α, r⟩ := by
  simp [radialFun]

theorem radialFun_injective (α : OmegaOne) (r : Ioc (0 : ℝ) 1) :
    Function.Injective (radialFun α r) := by
  intro t₁ t₂ h
  by_cases h1 : t₁.val = 0 <;> by_cases h2 : t₂.val = 0
  · exact Subtype.ext (h1.trans h2.symm)
  · simp only [radialFun, h1, h2, ↓reduceDIte] at h
    exact (OnePoint.coe_ne_infty _ h.symm).elim
  · simp only [radialFun, h1, h2, ↓reduceDIte] at h
    exact (OnePoint.coe_ne_infty _ h).elim
  · simp only [radialFun, h1, h2, ↓reduceDIte] at h
    have hp := OnePoint.coe_injective h
    have hr := congrArg (fun p : PetalBase ↦ p.2.val) hp
    dsimp only at hr
    exact Subtype.ext (mul_right_cancel₀ r.property.1.ne' hr)

theorem continuous_radialFun (α : OmegaOne) (r : Ioc (0 : ℝ) 1) :
    Continuous (radialFun α r) := by
  rw [continuous_iff_continuousAt]
  intro t₀
  by_cases ht₀ : t₀.val = 0
  · rw [ContinuousAt, radialFun, dite_eq_left ht₀]
    intro U hU
    obtain ⟨W, hWU, hWo, hinfW⟩ := mem_nhds_iff.mp hU
    obtain ⟨F, δ, hδpos, -, hsub⟩ := exists_starNbhd_subset hWo hinfW
    let ε : ℝ := δ / r.val
    have hε : 0 < ε := div_pos hδpos r.property.1
    have ht₀mem : t₀ ∈ (Subtype.val : I → ℝ) ⁻¹' Iio ε := by
      change t₀.val < ε
      rw [ht₀]
      exact hε
    change radialFun α r ⁻¹' U ∈ 𝓝 t₀
    refine mem_of_superset ((isOpen_Iio.preimage continuous_subtypeVal).mem_nhds ht₀mem)
      fun t ht ↦ hWU (hsub ?_)
    by_cases htz : t.val = 0
    · simp [radialFun, htz, infty_mem_starNbhd]
    · simp only [radialFun, htz, ↓reduceDIte]
      rw [coe_mem_starNbhd_iff]
      right
      exact (lt_div_iff₀ r.property.1).mp ht
  · have hpos : 0 < t₀.val := lt_of_le_of_ne t₀.property.1 (Ne.symm ht₀)
    let S : Set I := {t : I | 0 < t.val}
    have hopen : IsOpen S := isOpen_Ioi.preimage continuous_subtypeVal
    let g : S → UncountablePetalBouquet :=
      fun t ↦ OnePoint.some ⟨α, ⟨t.val.val * r.val, mul_pos t.property r.property.1,
        (mul_le_of_le_one_left r.property.1.le t.val.property.2).trans r.property.2⟩⟩
    have hg : Continuous g :=
      OnePoint.continuous_coe.comp (continuous_sigmaMk.comp
        (((continuous_subtypeVal.comp continuous_subtypeVal).mul continuous_const).subtype_mk _))
    have hcontOn : ContinuousOn (radialFun α r) S := by
      rw [continuousOn_iff_continuous_domRestrict]
      have heq : S.domRestrict (radialFun α r) = g := by
        funext t
        have hne : t.val.val ≠ 0 := ne_of_gt t.property
        simp [Set.domRestrict, radialFun, hne, g]
      rw [heq]
      exact hg
    exact hcontOn.continuousAt (hopen.mem_nhds hpos)

/-- The radial path from `∞` to `coe ⟨α, r⟩`. -/
def radialPath (α : OmegaOne) (r : Ioc (0 : ℝ) 1) :
    Path (∞ : UncountablePetalBouquet) (OnePoint.some ⟨α, r⟩) where
  toFun := radialFun α r
  continuous_toFun := continuous_radialFun α r
  source' := radialFun_zero α r
  target' := radialFun_one α r

theorem radialPath_mem_starNbhd {F : Finset OmegaOne} {δ : ℝ} {α : OmegaOne} {r : Ioc (0 : ℝ) 1}
    (hr : (OnePoint.some ⟨α, r⟩ : UncountablePetalBouquet) ∈ starNbhd F δ) (t : I) :
    radialPath α r t ∈ starNbhd F δ := by
  change radialFun α r t ∈ starNbhd F δ
  by_cases ht : t.val = 0
  · simp [radialFun, ht, infty_mem_starNbhd]
  · simp only [radialFun, ht, ↓reduceDIte]
    rw [coe_mem_starNbhd_iff] at hr ⊢
    rcases hr with hnotF | hlt
    · exact Or.inl hnotF
    · right
      exact lt_of_le_of_lt (mul_le_of_le_one_left r.property.1.le t.property.2) hlt

/-- Every star neighbourhood `starNbhd F δ` is arc connected. -/
theorem injectivelyPathConnectedSpace_starNbhd (F : Finset OmegaOne) (δ : ℝ) :
    InjectivelyPathConnectedSpace (starNbhd F δ) := by
  refine ⟨fun ⟨x, hx⟩ ⟨y, hy⟩ hxy ↦ ?_⟩
  have hne : x ≠ y := fun h ↦ hxy (Subtype.ext h)
  suffices h : ∃ p : Path x y, Function.Injective p ∧ ∀ t : I, p t ∈ starNbhd F δ by
    obtain ⟨p, hpinj, hpmem⟩ := h
    refine ⟨{
      toFun := fun t ↦ ⟨p t, hpmem t⟩
      continuous_toFun := p.continuous.subtype_mk hpmem
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }, ?_⟩
    intro t₁ t₂ ht
    exact hpinj (congrArg Subtype.val ht)
  cases x using OnePoint.rec with
  | infty =>
    cases y using OnePoint.rec with
    | infty => exact (hne rfl).elim
    | coe q =>
      exact ⟨radialPath q.1 q.2, radialFun_injective q.1 q.2, radialPath_mem_starNbhd hy⟩
  | coe p =>
    cases y using OnePoint.rec with
    | infty =>
      refine ⟨(radialPath p.1 p.2).symm, ?_, fun t ↦ radialPath_mem_starNbhd hx (σ t)⟩
      exact (radialFun_injective p.1 p.2).comp (fun a b h ↦ by simpa using congrArg σ h)
    | coe q =>
      by_cases hα : p.1 = q.1
      · rcases p with ⟨α, r₁⟩
        rcases q with ⟨β, r₂⟩
        dsimp only at hα
        subst hα
        have hrne : r₁.val ≠ r₂.val := fun h ↦
          hne (congrArg (fun r : Ioc (0 : ℝ) 1 ↦ (OnePoint.some ⟨α, r⟩ : UncountablePetalBouquet))
            (Subtype.ext h))
        let seg (t : I) : Ioc (0 : ℝ) 1 :=
          ⟨(1 - t.val) * r₁.val + t.val * r₂.val,
            by
              have h1 : 0 ≤ 1 - t.val := sub_nonneg.mpr t.property.2
              have h2 : 0 ≤ t.val := t.property.1
              have hpos : 0 < min r₁.val r₂.val := lt_min r₁.property.1 r₂.property.1
              nlinarith [min_le_left r₁.val r₂.val, min_le_right r₁.val r₂.val],
            by
              have h1 : 0 ≤ 1 - t.val := sub_nonneg.mpr t.property.2
              have h2 : 0 ≤ t.val := t.property.1
              nlinarith [r₁.property.2, r₂.property.2]⟩
        have hseg_cont : Continuous seg :=
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
        have hseg0 : seg 0 = r₁ := Subtype.ext (by simp [seg])
        have hseg1 : seg 1 = r₂ := Subtype.ext (by simp [seg])
        refine ⟨{
          toFun := fun t ↦ OnePoint.some ⟨α, seg t⟩
          continuous_toFun := OnePoint.continuous_coe.comp (continuous_sigmaMk.comp hseg_cont)
          source' := by rw [hseg0]
          target' := by rw [hseg1] }, ?_, ?_⟩
        · intro t₁ t₂ h
          have heq : (seg t₁).val = (seg t₂).val :=
            congrArg (fun w : PetalBase ↦ w.2.val) (OnePoint.coe_injective h)
          dsimp only [seg] at heq
          have hsub : (t₁.val - t₂.val) * (r₂.val - r₁.val) = 0 := by linarith
          rcases mul_eq_zero.mp hsub with h0 | h0
          · exact Subtype.ext (sub_eq_zero.mp h0)
          · exact (hrne (sub_eq_zero.mp h0).symm).elim
        · intro t
          change (OnePoint.some ⟨α, seg t⟩ : UncountablePetalBouquet) ∈ starNbhd F δ
          rw [coe_mem_starNbhd_iff] at hx hy ⊢
          by_cases hαF : α ∈ F
          · right
            have h1 : r₁.val < δ := hx.resolve_left (not_not.mpr hαF)
            have h2 : r₂.val < δ := hy.resolve_left (not_not.mpr hαF)
            have ht1 : 0 ≤ 1 - t.val := sub_nonneg.mpr t.property.2
            have ht2 : 0 ≤ t.val := t.property.1
            change (1 - t.val) * r₁.val + t.val * r₂.val < δ
            by_cases ht0 : t.val = 0
            · rw [ht0]; linarith
            · have htpos : 0 < t.val := lt_of_le_of_ne ht2 (Ne.symm ht0)
              nlinarith
          · exact Or.inl hαF
      · let path12 := (radialPath p.1 p.2).symm.trans (radialPath q.1 q.2)
        refine ⟨path12, ?_, ?_⟩
        · intro t₁ t₂ heq
          have hhalf (t : I) (ht : t.val < 1 / 2) :
              ∃ r : Ioc (0 : ℝ) 1, path12 t = OnePoint.some ⟨p.1, r⟩ := by
            have hle : t.val ≤ 2⁻¹ := by linarith
            have hsym : (σ (⟨2 * t.val, by linarith [t.property.1], by linarith⟩ : I)).val ≠ 0 := by
              change 1 - 2 * t.val ≠ 0
              linarith
            have heval : path12 t =
                radialFun p.1 p.2 (σ ⟨2 * t.val, by linarith [t.property.1], by linarith⟩) := by
              simp [path12, Path.trans_apply, hle, radialPath]
            rw [heval, radialFun, dite_eq_right hsym]
            exact ⟨_, rfl⟩
          have hhalf2 (t : I) (ht : 1 / 2 < t.val) :
              ∃ r : Ioc (0 : ℝ) 1, path12 t = OnePoint.some ⟨q.1, r⟩ := by
            have hnle : ¬t.val ≤ 2⁻¹ := by linarith
            have hnz : (⟨2 * t.val - 1, by linarith, by linarith [t.property.2]⟩ : I).val ≠ 0 := by
              change 2 * t.val - 1 ≠ 0
              linarith
            have heval : path12 t =
                radialFun q.1 q.2 ⟨2 * t.val - 1, by linarith, by linarith [t.property.2]⟩ := by
              simp [path12, Path.trans_apply, hnle, radialPath]
            rw [heval, radialFun, dite_eq_right hnz]
            exact ⟨_, rfl⟩
          have hat_half (t : I) (ht : t.val = 1 / 2) : path12 t = ∞ := by
            have hle : t.val ≤ 2⁻¹ := by linarith
            have hsym : (σ (⟨2 * t.val, by linarith [t.property.1], by linarith⟩ : I)).val = 0 := by
              change 1 - 2 * t.val = 0
              linarith
            have heval : path12 t = radialFun p.1 p.2
                (σ ⟨2 * t.val, by linarith [t.property.1], by linarith⟩) := by
              simp [path12, Path.trans_apply, hle, radialPath]
            rw [heval, radialFun, dite_eq_left hsym]
          rcases lt_trichotomy t₁.val (1 / 2) with h1 | h1 | h1 <;>
            rcases lt_trichotomy t₂.val (1 / 2) with h2 | h2 | h2
          · have hle1 : t₁.val ≤ 1 / 2 := le_of_lt h1
            have hle2 : t₂.val ≤ 1 / 2 := le_of_lt h2
            simp only [path12, Path.trans_apply, dite_eq_left hle1, dite_eq_left hle2,
              Path.symm_apply] at heq
            have hinj := radialFun_injective p.1 p.2 heq
            have hval := congrArg (fun s : I ↦ s.val) hinj
            change 1 - 2 * t₁.val = 1 - 2 * t₂.val at hval
            exact Subtype.ext (by linarith)
          · obtain ⟨r, hr⟩ := hhalf t₁ h1
            rw [hr, hat_half t₂ h2] at heq
            exact (OnePoint.coe_ne_infty _ heq).elim
          · obtain ⟨r₁, hr₁⟩ := hhalf t₁ h1
            obtain ⟨r₂, hr₂⟩ := hhalf2 t₂ h2
            rw [hr₁, hr₂] at heq
            have hpq : (⟨p.1, r₁⟩ : PetalBase) = ⟨q.1, r₂⟩ := OnePoint.coe_injective heq
            exact (hα (by injection hpq)).elim
          · obtain ⟨r, hr⟩ := hhalf t₂ h2
            rw [hat_half t₁ h1, hr] at heq
            exact (OnePoint.coe_ne_infty _ heq.symm).elim
          · exact Subtype.ext (h1.trans h2.symm)
          · obtain ⟨r, hr⟩ := hhalf2 t₂ h2
            rw [hat_half t₁ h1, hr] at heq
            exact (OnePoint.coe_ne_infty _ heq.symm).elim
          · obtain ⟨r₁, hr₁⟩ := hhalf2 t₁ h1
            obtain ⟨r₂, hr₂⟩ := hhalf t₂ h2
            rw [hr₁, hr₂] at heq
            have hpq : (⟨q.1, r₁⟩ : PetalBase) = ⟨p.1, r₂⟩ := OnePoint.coe_injective heq
            have hqp : q.1 = p.1 := by injection hpq
            exact (hα hqp.symm).elim
          · obtain ⟨r, hr⟩ := hhalf2 t₁ h1
            rw [hr, hat_half t₂ h2] at heq
            exact (OnePoint.coe_ne_infty _ heq).elim
          · have hn1 : ¬t₁.val ≤ 1 / 2 := not_le.mpr h1
            have hn2 : ¬t₂.val ≤ 1 / 2 := not_le.mpr h2
            simp only [path12, Path.trans_apply, dite_eq_right hn1, dite_eq_right hn2] at heq
            have hinj := radialFun_injective q.1 q.2 heq
            have hval := congrArg (fun s : I ↦ s.val) hinj
            change 2 * t₁.val - 1 = 2 * t₂.val - 1 at hval
            exact Subtype.ext (by linarith)
        · intro t
          by_cases hle : t.val ≤ 1 / 2
          · simp only [path12, Path.trans_apply, dite_eq_left hle, Path.symm_apply]
            exact radialPath_mem_starNbhd hx _
          · simp only [path12, Path.trans_apply, dite_eq_right hle]
            exact radialPath_mem_starNbhd hy _

/-- `UncountablePetalBouquet` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace UncountablePetalBouquet := by
  have h := injectivelyPathConnectedSpace_starNbhd ∅ 1
  rw [starNbhd_empty_one] at h
  exact (Homeomorph.injectivelyPathConnectedSpace_iff
      (Homeomorph.Set.univ UncountablePetalBouquet)).mp h

/-- `UncountablePetalBouquet` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    UncountablePetalBouquet := by
  refine ⟨fun x U hUo hxU ↦ ?_⟩
  cases x using OnePoint.rec with
  | infty =>
    obtain ⟨F, δ, hδpos, -, hsub⟩ := exists_starNbhd_subset hUo hxU
    exact ⟨starNbhd F δ, isOpen_starNbhd F hδpos, infty_mem_starNbhd F δ, hsub,
      injectivelyPathConnectedSpace_starNbhd F δ⟩
  | coe p =>
    rcases p with ⟨α, r⟩
    let emb : Ioc (0 : ℝ) 1 → UncountablePetalBouquet :=
      fun s ↦ OnePoint.some ⟨α, s⟩
    have hemb : IsOpenEmbedding emb := OnePoint.isOpenEmbedding_coe.comp (isOpenEmbedding_petal α)
    have hpre : IsOpen (emb ⁻¹' U) := hUo.preimage hemb.continuous
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hpre r hxU
    let W : Set (Ioc (0 : ℝ) 1) := Metric.ball r ε
    have hWo : IsOpen W := Metric.isOpen_ball
    have hWarc : InjectivelyPathConnectedSpace W := by
      refine ⟨fun ⟨s₁, hs₁⟩ ⟨s₂, hs₂⟩ hne ↦ ?_⟩
      have hne' : s₁.val ≠ s₂.val := fun h ↦ hne (Subtype.ext (Subtype.ext h))
      let seg (t : I) : Ioc (0 : ℝ) 1 :=
        ⟨(1 - t.val) * s₁.val + t.val * s₂.val,
          by
            have h1 : 0 ≤ 1 - t.val := sub_nonneg.mpr t.property.2
            have h2 : 0 ≤ t.val := t.property.1
            have hpos : 0 < min s₁.val s₂.val := lt_min s₁.property.1 s₂.property.1
            nlinarith [min_le_left s₁.val s₂.val, min_le_right s₁.val s₂.val],
          by
            have h1 : 0 ≤ 1 - t.val := sub_nonneg.mpr t.property.2
            have h2 : 0 ≤ t.val := t.property.1
            nlinarith [s₁.property.2, s₂.property.2]⟩
      have hmem (t : I) : seg t ∈ W := by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hs₁ hs₂ ⊢
        have h1 : 0 ≤ 1 - t.val := sub_nonneg.mpr t.property.2
        have h2 : 0 ≤ t.val := t.property.1
        rw [abs_lt] at hs₁ hs₂ ⊢
        have hval : (seg t).val - r.val =
            (1 - t.val) * (s₁.val - r.val) + t.val * (s₂.val - r.val) := by
          dsimp only [seg]
          ring
        rw [hval]
        by_cases ht0 : t.val = 0
        · rw [ht0]; simpa using hs₁
        · have htpos : 0 < t.val := lt_of_le_of_ne h2 (Ne.symm ht0)
          constructor <;> nlinarith [hs₁.1, hs₁.2, hs₂.1, hs₂.2]
      have hseg_cont : Continuous (fun t : I ↦ (⟨seg t, hmem t⟩ : W)) :=
        ((((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)).subtype_mk _).subtype_mk _
      refine ⟨{
        toFun := fun t ↦ ⟨seg t, hmem t⟩
        continuous_toFun := hseg_cont
        source' := by apply Subtype.ext; apply Subtype.ext; simp [seg]
        target' := by apply Subtype.ext; apply Subtype.ext; simp [seg] }, ?_⟩
      intro t₁ t₂ h
      have heq : (seg t₁).val = (seg t₂).val := congrArg (fun w : W ↦ w.val.val) h
      dsimp only [seg] at heq
      have hsub : (t₁.val - t₂.val) * (s₂.val - s₁.val) = 0 := by linarith
      rcases mul_eq_zero.mp hsub with h0 | h0
      · exact Subtype.ext (sub_eq_zero.mp h0)
      · exact (hne' (sub_eq_zero.mp h0).symm).elim
    refine ⟨emb '' W, hemb.isOpenMap W hWo, ⟨r, Metric.mem_ball_self hεpos, rfl⟩,
      image_subset_iff.mpr hball, ?_⟩
    exact (Homeomorph.injectivelyPathConnectedSpace_iff (hemb.homeomorphImage W)).mp hWarc

end UncountablePetalBouquet

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.VanDouwenTopology
section _Consolidated_010

/-!
# The topology of van Douwen's countable space

For each member of the labelled maximal almost-disjoint family, every subset
together with the assigned limit is declared closed. Their complements
generate the topology on the actual carrier of natural numbers. The family
members converge along their cofinite filters, so adjoining their assigned
limits produces compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VanDouwen

open MADSlicing

/-- The countable carrier equipped below with the topology of a labelled family. -/
def Space (_d : LabelledFamily) := ℕ

/-- Complements of subsets of family members with their assigned limit adjoined. -/
def subbasis (d : LabelledFamily) : Set (Set (Space d)) :=
  {U | ∃ A ∈ d.family, ∃ B ⊆ A, U = (insert (d.label A) B)ᶜ}

instance (d : LabelledFamily) : TopologicalSpace (Space d) := generateFrom (subbasis d)

/-- Every prescribed subset with its assigned limit is closed. -/
theorem isClosed_insert_label (d : LabelledFamily) {A B : Set ℕ}
    (hA : A ∈ d.family) (hB : B ⊆ A) :
    IsClosed (insert (d.label A) B : Set (Space d)) := by
  apply isOpen_compl_iff.mp
  exact isOpen_generateFrom_of_mem ⟨A, hA, B, hB, rfl⟩

/-- Surjectivity of the labels makes every singleton closed. -/
instance (d : LabelledFamily) : T1Space (Space d) := by
  constructor
  intro x
  obtain ⟨A, hA, hL⟩ := d.label_surjective x
  convert isClosed_insert_label d hA (empty_subset A) using 1
  ext y
  rw [hL]
  exact ⟨Or.inl, fun h ↦ h.elim id False.elim⟩

/-- Each family member converges cofinally to its assigned limit. -/
theorem tendsto_member (d : LabelledFamily) {A : Set ℕ} (hA : A ∈ d.family) :
    Tendsto (fun x : A ↦ (x.val : Space d)) cofinite
      (@nhds (Space d) inferInstance (d.label A)) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro U ⟨C, hC, B, hB, rfl⟩ hx
  have hAC : A ≠ C := by
    intro h
    subst C
    exact hx (mem_insert _ _)
  have hfin : (A ∩ insert (d.label C) B).Finite := by
    apply ((d.maximal.finite_inter hA hC hAC).union (finite_singleton (d.label C))).subset
    rintro x ⟨hxA, hx⟩
    rcases hx with rfl | hx
    · exact Or.inr rfl
    · exact Or.inl ⟨hxA, hB hx⟩
  apply mem_cofinite.mpr
  apply (hfin.preimage Subtype.val_injective.injOn).subset
  intro x hx
  exact ⟨x.property, by simpa only [mem_compl_iff, mem_preimage, not_not] using hx⟩

/-- A family member with its assigned limit adjoined is compact. -/
theorem isCompact_insert_label (d : LabelledFamily) {A : Set ℕ} (hA : A ∈ d.family) :
    IsCompact (insert (d.label A) A : Set (Space d)) := by
  have h := @Tendsto.isCompact_insert_range_of_cofinite (Space d) A inferInstance
    (fun x : A ↦ x.val) (d.label A) (tendsto_member d hA)
  convert h using 1
  ext x
  constructor
  · rintro (hx | hx)
    · exact Or.inl hx
    · exact Or.inr ⟨⟨x, hx⟩, rfl⟩
  · rintro (hx | ⟨y, rfl⟩)
    · exact Or.inl hx
    · exact Or.inr y.property

/-- The union of finitely many whole family members and their labels. -/
def hull (d : LabelledFamily) (F : Set (Set ℕ)) : Set (Space d) :=
  ⋃ A ∈ F, insert (d.label A) A

/-- A finite family hull is compact. -/
theorem isCompact_hull (d : LabelledFamily) {F : Set (Set ℕ)}
    (hF : F.Finite) (hFA : F ⊆ d.family) : IsCompact (hull d F) :=
  hF.isCompact_biUnion (fun _ hA ↦ isCompact_insert_label d (hFA hA))

/-- Enlarging the finite family enlarges its hull. -/
theorem hull_mono (d : LabelledFamily) {F G : Set (Set ℕ)} (hFG : F ⊆ G) :
    hull d F ⊆ hull d G := by
  rintro x hx
  obtain ⟨A, hA, hx⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨A, hFG hA, hx⟩

/-- The complement of each nonempty open set lies in a finite family hull. -/
theorem exists_finite_hull_of_isOpen (d : LabelledFamily) {U : Set (Space d)}
    (hU : IsOpen U) {x : Space d} (hx : x ∈ U) :
    ∃ F : Set (Set ℕ), F.Finite ∧ F ⊆ d.family ∧ Uᶜ ⊆ hull d F := by
  induction hU with
  | basic U hU =>
    obtain ⟨A, hA, B, hB, rfl⟩ := hU
    refine ⟨{A}, finite_singleton _, singleton_subset_iff.mpr hA, ?_⟩
    intro y hy
    apply mem_iUnion₂.mpr
    refine ⟨A, mem_singleton A, ?_⟩
    exact insert_subset_insert hB (not_not.mp hy)
  | univ => exact ⟨∅, finite_empty, empty_subset _, by simp⟩
  | inter U V _ _ ihU ihV =>
    obtain ⟨F, hF, hFA, hUF⟩ := ihU hx.1
    obtain ⟨G, hG, hGA, hVG⟩ := ihV hx.2
    refine ⟨F ∪ G, hF.union hG, union_subset hFA hGA, ?_⟩
    intro y hy
    rcases not_and_or.mp hy with hy | hy
    · exact hull_mono d subset_union_left (hUF hy)
    · exact hull_mono d subset_union_right (hVG hy)
  | sUnion S _ ih =>
    obtain ⟨V, hV, hxV⟩ := hx
    obtain ⟨F, hF, hFA, hVF⟩ := ih V hV hxV
    exact ⟨F, hF, hFA, fun y hy ↦ hVF (fun hyV ↦ hy ⟨V, hV, hyV⟩)⟩

end TopologyByExample.VanDouwen

end
end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.VanDouwenCompact
section _Consolidated_011

/-!
# Compactness and hyperconnectedness of van Douwen's space

A proper closed set lies in a finite union of compact convergent sets. Such
a finite union omits infinitely many points, so two nonempty open sets always
intersect. These statements concern the actual topology generated by the
labelled family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.VanDouwen

open MADSlicing

instance (d : LabelledFamily) : Infinite (Space d) := inferInstanceAs (Infinite ℕ)
instance (d : LabelledFamily) : Countable (Space d) := inferInstanceAs (Countable ℕ)

/-- Every finite family hull omits infinitely many points. -/
theorem infinite_compl_hull (d : LabelledFamily) {F : Set (Set ℕ)}
    (hF : F.Finite) (hFA : F ⊆ d.family) : (hull d F)ᶜ.Infinite := by
  have hp := positive_univ d.maximal.toIsAlmostDisjointFamily d.infinite
  have hinf := (hp.infinite_sdiff_sUnion d.maximal.toIsAlmostDisjointFamily hF hFA).sdiff
    (hF.image d.label)
  apply hinf.mono
  rintro x ⟨⟨_, hxF⟩, hxL⟩ hx
  obtain ⟨A, hA, hxA⟩ := mem_iUnion₂.mp hx
  rcases hxA with rfl | hxA
  · exact hxL (mem_image_of_mem _ hA)
  · exact hxF (mem_sUnion.mpr ⟨A, hA, hxA⟩)

/-- The closed complement of a nonempty open set is compact. -/
theorem isCompact_compl_of_isOpen (d : LabelledFamily) {U : Set (Space d)}
    (hU : IsOpen U) (hUne : U.Nonempty) : IsCompact Uᶜ := by
  obtain ⟨x, hx⟩ := hUne
  obtain ⟨F, hF, hFA, hUF⟩ := exists_finite_hull_of_isOpen d hU hx
  exact (isCompact_hull d hF hFA).of_isClosed_subset hU.isClosed_compl hUF

/-- Each proper closed subset is compact. -/
theorem isCompact_of_isClosed_ne_univ (d : LabelledFamily) {K : Set (Space d)}
    (hK : IsClosed K) (hne : K ≠ univ) : IsCompact K := by
  have h := isCompact_compl_of_isOpen d hK.isOpen_compl
    (nonempty_compl.mpr hne)
  simpa only [compl_compl] using h

/-- Van Douwen's countable topology is compact. -/
instance (d : LabelledFamily) : CompactSpace (Space d) := by
  classical
  constructor
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (0 : ℕ)))
  have hK := isCompact_compl_of_isOpen d (hU i) ⟨(0 : ℕ), hi⟩
  obtain ⟨J, hJ⟩ := hK.elim_finite_subcover U hU (fun x _ ↦ hcov (mem_univ x))
  refine ⟨insert i J, ?_⟩
  intro x _
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self i J, hx⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hJ hx)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- Any two nonempty open sets have infinite intersection. -/
theorem infinite_inter_of_isOpen (d : LabelledFamily) {U V : Set (Space d)}
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Infinite := by
  classical
  obtain ⟨x, hx⟩ := hUne
  obtain ⟨y, hy⟩ := hVne
  obtain ⟨F, hF, hFA, hUF⟩ := exists_finite_hull_of_isOpen d hU hx
  obtain ⟨G, hG, hGA, hVG⟩ := exists_finite_hull_of_isOpen d hV hy
  apply (infinite_compl_hull d (hF.union hG) (union_subset hFA hGA)).mono
  intro z hz
  constructor
  · by_contra hn
    exact hz (hull_mono d subset_union_left (hUF hn))
  · by_contra hn
    exact hz (hull_mono d subset_union_right (hVG hn))

/-- Van Douwen's space is hyperconnected. -/
instance (d : LabelledFamily) : PreirreducibleSpace (Space d) :=
  PreirreducibleSpace.of_forall_nonempty_inter
    (fun _ _ hU hV hUne hVne ↦ (infinite_inter_of_isOpen d hU hV hUne hVne).nonempty)

end TopologyByExample.VanDouwen

end
end

end _Consolidated_011
