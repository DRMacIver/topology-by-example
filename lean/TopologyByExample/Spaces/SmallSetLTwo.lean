/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Topology.Sober
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.Sequences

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
