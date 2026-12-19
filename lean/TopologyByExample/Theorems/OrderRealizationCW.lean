/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Theorems.CWComplexProperties
public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Topology.CWComplex.Classical.Finite

/-!
# The order complex of a finite poset is a finite CW-complex

The geometric realization of the order complex of a finite partial order `α`
(`McCord.Realization α`: barycentric coordinates supported on a chain) is a CW-complex. Its
`n`-cells are the chains `s` with `n + 1` elements; the open cell of `s` is the set of points
whose support is exactly `s`. Enumerate `s` as `v₀, …, vₙ`; a point of the open cell is
determined by its weights at `v₁, …, vₙ`, which range over the open corner simplex
`{x : Fin n → ℝ | 0 < xᵢ, ∑ xᵢ < 1}`. A homeomorphism of `Fin n → ℝ` carrying this convex body
to the unit ball (`exists_homeomorph_image_interior_closure_frontier_eq_unitBall`) gives the
characteristic map. A boundary point of the ball goes to a point with a vanishing weight on
`s`, whose support is a smaller chain. Since there are finitely many cells, no condition on
the topology beyond these is needed (`Topology.CWComplex.mkFinite`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.McCord.Realization

universe u

variable {α : Type u} [PartialOrder α]

/-- The realization is Hausdorff, as a subspace of `α → ℝ`. -/
theorem t2Space [Fintype α] : T2Space (Realization α) :=
  inferInstanceAs (T2Space {w : α → ℝ // (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
    ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a})

/-- The open corner simplex in `Fin n → ℝ`. -/
def corner (n : ℕ) : Set (Fin n → ℝ) := {x | (∀ i, 0 < x i) ∧ ∑ i, x i < 1}

/-- The closed corner simplex in `Fin n → ℝ`. -/
def closedCorner (n : ℕ) : Set (Fin n → ℝ) := {x | (∀ i, 0 ≤ x i) ∧ ∑ i, x i ≤ 1}

theorem isOpen_corner (n : ℕ) : IsOpen (corner n) := by
  have h₁ : IsOpen {x : Fin n → ℝ | ∀ i, 0 < x i} := by
    rw [ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦ isOpen_lt continuous_const (continuous_apply i)
  exact h₁.inter (isOpen_lt (continuous_finsetSum _ fun i _ ↦ continuous_apply i)
    continuous_const)

theorem isClosed_closedCorner (n : ℕ) : IsClosed (closedCorner n) := by
  have h₁ : IsClosed {x : Fin n → ℝ | ∀ i, 0 ≤ x i} := by
    rw [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)
  exact h₁.inter (isClosed_le (continuous_finsetSum _ fun i _ ↦ continuous_apply i)
    continuous_const)

theorem corner_subset (n : ℕ) : corner n ⊆ closedCorner n :=
  fun _ hx ↦ ⟨fun i ↦ (hx.1 i).le, hx.2.le⟩

theorem closure_corner_subset (n : ℕ) : closure (corner n) ⊆ closedCorner n :=
  closure_minimal (corner_subset n) (isClosed_closedCorner n)

theorem convex_corner (n : ℕ) : Convex ℝ (corner n) := by
  intro x hx y hy a b ha hb hab
  refine ⟨fun i ↦ ?_, ?_⟩
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rcases ha.lt_or_eq with ha | rfl
    · exact add_pos_of_pos_of_nonneg (mul_pos ha (hx.1 i)) (mul_nonneg hb (hy.1 i).le)
    · rw [zero_add] at hab
      subst hab
      simpa using hy.1 i
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
      ← Finset.mul_sum]
    rcases ha.lt_or_eq with ha | rfl
    · calc a * ∑ i, x i + b * ∑ i, y i < a * 1 + b * 1 := by
            exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hx.2 ha)
              (mul_le_mul_of_nonneg_left hy.2.le hb)
        _ = 1 := by rw [mul_one, mul_one, hab]
    · rw [zero_add] at hab
      subst hab
      simpa using hy.2

theorem corner_nonempty (n : ℕ) : (corner n).Nonempty := by
  refine ⟨fun _ ↦ 1 / (n + 1), fun i ↦ by positivity, ?_⟩
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [mul_one_div, div_lt_one (by positivity)]
  linarith

theorem isBounded_corner (n : ℕ) : Bornology.IsBounded (corner n) := by
  refine (Metric.isBounded_Icc (0 : Fin n → ℝ) 1).subset fun x hx ↦ ⟨fun i ↦ (hx.1 i).le, ?_⟩
  intro i
  calc x i ≤ ∑ j, x j := Finset.single_le_sum (fun j _ ↦ (hx.1 j).le) (Finset.mem_univ i)
    _ ≤ 1 := hx.2.le

/-- A homeomorphism of `Fin n → ℝ` carrying the open corner simplex onto the unit ball. -/
theorem exists_homeomorph_corner (n : ℕ) :
    ∃ h : (Fin n → ℝ) ≃ₜ (Fin n → ℝ), h '' corner n = ball 0 1 ∧
      h '' closure (corner n) = closedBall 0 1 ∧ h '' frontier (corner n) = sphere 0 1 := by
  have := exists_homeomorph_image_interior_closure_frontier_eq_unitBall (convex_corner n)
    (by rw [(isOpen_corner n).interior_eq]; exact corner_nonempty n) (isBounded_corner n)
  rwa [(isOpen_corner n).interior_eq] at this

/-- The chosen homeomorphism of `Fin n → ℝ` carrying the open corner simplex onto the unit
ball. -/
def ballHomeo (n : ℕ) : (Fin n → ℝ) ≃ₜ (Fin n → ℝ) := (exists_homeomorph_corner n).choose

theorem ballHomeo_corner (n : ℕ) : ballHomeo n '' corner n = ball 0 1 :=
  (exists_homeomorph_corner n).choose_spec.1

theorem ballHomeo_closure (n : ℕ) : ballHomeo n '' closure (corner n) = closedBall 0 1 :=
  (exists_homeomorph_corner n).choose_spec.2.1

theorem ballHomeo_frontier (n : ℕ) : ballHomeo n '' frontier (corner n) = sphere 0 1 :=
  (exists_homeomorph_corner n).choose_spec.2.2

/-- The `n`-cells: chains with `n + 1` elements. -/
def Cell (α : Type u) [PartialOrder α] (n : ℕ) : Type u :=
  {s : Finset α // IsChain (· ≤ ·) (s : Set α) ∧ s.card = n + 1}

instance [Finite α] (n : ℕ) : Finite (Cell α n) := by
  unfold Cell
  infer_instance

/-- An enumeration of a cell's vertices. -/
def enum {n : ℕ} (s : Cell α n) : Fin (n + 1) ≃ s.val :=
  (s.val.equivFin.trans (finCongr s.property.2)).symm

/-- The barycentric weights, indexed by the enumeration: weight `1 - ∑ xᵢ` at `v₀` and `xᵢ` at
`vᵢ₊₁`. -/
def coeff {n : ℕ} (x : Fin n → ℝ) : Fin (n + 1) → ℝ := Fin.cons (1 - ∑ i, x i) x

open Classical in
/-- The affine map from the corner simplex onto the closed simplex of a cell. -/
def affine {n : ℕ} (s : Cell α n) (x : Fin n → ℝ) : α → ℝ :=
  fun a ↦ if ha : a ∈ s.val then coeff x ((enum s).symm ⟨a, ha⟩) else 0

theorem affine_enum {n : ℕ} (s : Cell α n) (x : Fin n → ℝ) (j : Fin (n + 1)) :
    affine s x (enum s j) = coeff x j := by
  simp [affine]

theorem affine_of_not_mem {n : ℕ} (s : Cell α n) (x : Fin n → ℝ) {a : α} (ha : a ∉ s.val) :
    affine s x a = 0 := by
  simp [affine, ha]

theorem continuous_affine {n : ℕ} (s : Cell α n) : Continuous (affine s) := by
  refine continuous_pi fun a ↦ ?_
  by_cases ha : a ∈ s.val
  · simp only [affine, ha, dite_true]
    generalize (enum s).symm ⟨a, ha⟩ = j
    cases j using Fin.cases with
    | zero =>
      have : Continuous fun x : Fin n → ℝ ↦ 1 - ∑ i, x i :=
        continuous_const.sub (continuous_finsetSum _ fun i _ ↦ continuous_apply i)
      simpa [coeff] using this
    | succ i => simpa [coeff] using continuous_apply i
  · simp only [affine, ha, dite_false]
    exact continuous_const

theorem sum_affine [Fintype α] {n : ℕ} (s : Cell α n) (x : Fin n → ℝ) : ∑ a, affine s x a = 1 := by
  classical
  rw [← Finset.sum_subset (Finset.subset_univ s.val) fun a _ ha ↦ affine_of_not_mem s x ha,
    ← Finset.sum_coe_sort, ← (enum s).sum_comp]
  simp only [affine_enum, coeff, Fin.sum_cons]
  ring

theorem coeff_nonneg {n : ℕ} {x : Fin n → ℝ} (hx : x ∈ closedCorner n) (j : Fin (n + 1)) :
    0 ≤ coeff x j := by
  induction j using Fin.cases with
  | zero => simpa [coeff] using hx.2
  | succ i => simpa [coeff] using hx.1 i

theorem affine_mem [Fintype α] {n : ℕ} (s : Cell α n) {x : Fin n → ℝ} (hx : x ∈ closedCorner n) :
    (∀ a, 0 ≤ affine s x a) ∧ (∑ a, affine s x a) = 1 ∧
      ∀ ⦃a b⦄, 0 < affine s x a → 0 < affine s x b → a ≤ b ∨ b ≤ a := by
  have hs (a : α) (h : 0 < affine s x a) : a ∈ s.val := by
    by_contra ha
    rw [affine_of_not_mem s x ha] at h
    exact lt_irrefl _ h
  refine ⟨fun a ↦ ?_, sum_affine s x, fun a b ha hb ↦ ?_⟩
  · by_cases ha : a ∈ s.val
    · obtain ⟨j, hj⟩ := (enum s).surjective ⟨a, ha⟩
      rw [show a = enum s j from congrArg Subtype.val hj.symm, affine_enum]
      exact coeff_nonneg hx j
    · rw [affine_of_not_mem s x ha]
  · by_cases hab : a = b
    · exact Or.inl hab.le
    exact s.property.1 (hs a ha) (hs b hb) hab

theorem coeff_pos {n : ℕ} {x : Fin n → ℝ} (hx : x ∈ corner n) (j : Fin (n + 1)) :
    0 < coeff x j := by
  induction j using Fin.cases with
  | zero => simpa [coeff] using hx.2
  | succ i => simpa [coeff] using hx.1 i

theorem affine_pos_iff {n : ℕ} (s : Cell α n) {y : Fin n → ℝ} (hy : y ∈ corner n) (a : α) :
    0 < affine s y a ↔ a ∈ s.val := by
  constructor
  · intro h
    by_contra ha
    rw [affine_of_not_mem s y ha] at h
    exact lt_irrefl _ h
  · intro ha
    obtain ⟨j, hj⟩ := (enum s).surjective ⟨a, ha⟩
    rw [show a = enum s j from congrArg Subtype.val hj.symm, affine_enum]
    exact coeff_pos hy j

theorem zero_mem_closedCorner (n : ℕ) : (0 : Fin n → ℝ) ∈ closedCorner n :=
  ⟨fun _ ↦ le_rfl, by simp⟩

theorem symm_mem_iff {n : ℕ} {S T : Set (Fin n → ℝ)} (h : ballHomeo n '' S = T)
    {x : Fin n → ℝ} : (ballHomeo n).symm x ∈ S ↔ x ∈ T := by
  subst h
  constructor
  · intro hx
    exact ⟨_, hx, by simp⟩
  · rintro ⟨y, hy, rfl⟩
    simpa using hy

section CW

variable [Fintype α]

open Classical in
/-- The support of a point of the realization: the vertices of positive weight. -/
def cwSupport (w : Realization α) : Finset α := Finset.univ.filter fun a ↦ 0 < w.val a

theorem mem_cwSupport {w : Realization α} {a : α} : a ∈ cwSupport w ↔ 0 < w.val a := by
  simp [cwSupport]

theorem cwSupport_isChain (w : Realization α) : IsChain (· ≤ ·) (cwSupport w : Set α) :=
  fun _ ha _ hb _ ↦ w.property.2.2 (mem_cwSupport.1 ha) (mem_cwSupport.1 hb)

theorem cwSupport_nonempty (w : Realization α) : (cwSupport w).Nonempty := by
  obtain ⟨a, ha⟩ := exists_pos_weight w
  exact ⟨a, mem_cwSupport.2 ha⟩

/-- The cell whose open cell contains a given point: the chain of its support. -/
def cellOf (w : Realization α) : Cell α ((cwSupport w).card - 1) :=
  ⟨cwSupport w, cwSupport_isChain w, by have := (cwSupport_nonempty w).card_pos; omega⟩

open Classical in
/-- The point of the closed simplex of a cell `s` with corner coordinates `y` (a fixed point of
that simplex when `y` lies outside the closed corner simplex). -/
def point {n : ℕ} (s : Cell α n) (y : Fin n → ℝ) : Realization α :=
  if hy : y ∈ closedCorner n then ⟨affine s y, affine_mem s hy⟩
  else ⟨affine s 0, affine_mem s (zero_mem_closedCorner n)⟩

theorem point_val {n : ℕ} (s : Cell α n) {y : Fin n → ℝ} (hy : y ∈ closedCorner n) :
    (point s y).val = affine s y := by
  simp [point, hy]

/-- The corner coordinates of a point relative to a cell: its weights at `v₁, …, vₙ`. -/
def coords {n : ℕ} (s : Cell α n) (w : Realization α) : Fin n → ℝ :=
  fun i ↦ w.val (enum s i.succ)

theorem continuous_coords {n : ℕ} (s : Cell α n) : Continuous (coords s) :=
  continuous_pi fun i ↦ continuous_weight (α := α) (enum s i.succ : α)

theorem coords_point {n : ℕ} (s : Cell α n) {y : Fin n → ℝ} (hy : y ∈ closedCorner n) :
    coords s (point s y) = y := by
  funext i
  simp only [coords, point_val s hy, affine_enum, coeff, Fin.cons_succ]

theorem sum_enum {n : ℕ} (s : Cell α n) (w : Realization α) (hw : ∀ a ∉ s.val, w.val a = 0) :
    ∑ j, w.val (enum s j) = 1 := by
  classical
  have h₁ : ∑ j, w.val (enum s j) = ∑ a : s.val, w.val a :=
    (enum s).sum_comp (fun a : s.val ↦ w.val a)
  rw [h₁, Finset.sum_coe_sort s.val (fun a ↦ w.val a),
    Finset.sum_subset (Finset.subset_univ s.val) fun a _ ha ↦ hw a ha]
  exact w.property.2.1

theorem coords_mem_closedCorner {n : ℕ} (s : Cell α n) (w : Realization α)
    (hw : ∀ a ∉ s.val, w.val a = 0) : coords s w ∈ closedCorner n := by
  refine ⟨fun i ↦ w.property.1 _, ?_⟩
  have h₁ := sum_enum s w hw
  rw [Fin.sum_univ_succ] at h₁
  have h₀ := w.property.1 (enum s 0)
  simp only [coords]
  linarith

theorem point_coords {n : ℕ} (s : Cell α n) (w : Realization α)
    (hw : ∀ a ∉ s.val, w.val a = 0) : point s (coords s w) = w := by
  apply Subtype.ext
  rw [point_val s (coords_mem_closedCorner s w hw)]
  funext a
  by_cases ha : a ∈ s.val
  · obtain ⟨j, hj⟩ := (enum s).surjective ⟨a, ha⟩
    rw [show a = enum s j from congrArg Subtype.val hj.symm, affine_enum]
    clear hj
    induction j using Fin.cases with
    | zero =>
      have h₁ := sum_enum s w hw
      rw [Fin.sum_univ_succ] at h₁
      simp only [coeff, Fin.cons_zero, coords]
      linarith
    | succ i => simp [coeff, coords]
  · rw [affine_of_not_mem s _ ha, hw a ha]

theorem eq_zero_of_forall_pos_iff {n : ℕ} (s : Cell α n) {w : Realization α}
    (hw : ∀ a, 0 < w.val a ↔ a ∈ s.val) (a : α) (ha : a ∉ s.val) : w.val a = 0 :=
  le_antisymm (not_lt.1 (mt (hw a).1 ha)) (w.property.1 a)

theorem coords_mem_corner {n : ℕ} (s : Cell α n) {w : Realization α}
    (hw : ∀ a, 0 < w.val a ↔ a ∈ s.val) : coords s w ∈ corner n := by
  refine ⟨fun i ↦ (hw _).2 (enum s i.succ).property, ?_⟩
  have h₁ := sum_enum s w (eq_zero_of_forall_pos_iff s hw)
  rw [Fin.sum_univ_succ] at h₁
  have h₀ := (hw _).2 (enum s 0).property
  simp only [coords]
  linarith

/-- The characteristic map of a cell. -/
def cellMap {n : ℕ} (s : Cell α n) : PartialEquiv (Fin n → ℝ) (Realization α) where
  toFun x := point s ((ballHomeo n).symm x)
  invFun w := ballHomeo n (coords s w)
  source := ball 0 1
  target := {w | ∀ a, 0 < w.val a ↔ a ∈ s.val}
  map_source' x hx := by
    have hy := (symm_mem_iff (ballHomeo_corner n)).2 hx
    intro a
    rw [point_val s (corner_subset n hy)]
    exact affine_pos_iff s hy a
  map_target' w hw :=
    (symm_mem_iff (ballHomeo_corner n)).1 (by simpa using coords_mem_corner s hw)
  left_inv' x hx := by
    have hy := (symm_mem_iff (ballHomeo_corner n)).2 hx
    simp only [coords_point s (corner_subset n hy), Homeomorph.apply_symm_apply]
  right_inv' w hw := by
    simp only [Homeomorph.symm_apply_apply]
    exact point_coords s w (eq_zero_of_forall_pos_iff s hw)

theorem image_ball {n : ℕ} (s : Cell α n) :
    cellMap s '' ball 0 1 = {w | ∀ a, 0 < w.val a ↔ a ∈ s.val} :=
  (cellMap s).image_source_eq_target

theorem continuousOn_cellMap {n : ℕ} (s : Cell α n) :
    ContinuousOn (cellMap s) (closedBall 0 1) := by
  have hc : Continuous fun x ↦ affine s ((ballHomeo n).symm x) :=
    (continuous_affine s).comp (ballHomeo n).symm.continuous
  have hy (x : closedBall (0 : Fin n → ℝ) 1) : (ballHomeo n).symm x.val ∈ closedCorner n :=
    closure_corner_subset n ((symm_mem_iff (ballHomeo_closure n)).2 x.property)
  rw [continuousOn_iff_continuous_domRestrict]
  have he : (closedBall (0 : Fin n → ℝ) 1).domRestrict (cellMap s) =
      fun x ↦ (⟨affine s ((ballHomeo n).symm x.val), affine_mem s (hy x)⟩ : Realization α) := by
    funext x
    exact Subtype.ext (point_val s (hy x))
  rw [he]
  exact (hc.comp continuous_subtypeVal).subtype_mk _

theorem continuous_cellMap_symm {n : ℕ} (s : Cell α n) : Continuous (cellMap s).symm :=
  (ballHomeo n).continuous.comp (continuous_coords s)

theorem mem_image_cellOf (w : Realization α) : w ∈ cellMap (cellOf w) '' ball 0 1 := by
  rw [image_ball]
  intro a
  exact mem_cwSupport.symm

theorem pairwiseDisjoint_cellMap :
    (univ : Set (Σ n, Cell α n)).PairwiseDisjoint (fun ni ↦ cellMap ni.2 '' ball 0 1) := by
  rintro ⟨n, s⟩ - ⟨m, t⟩ - hne
  simp only [Function.onFun, image_ball]
  refine Set.disjoint_left.2 fun w hs ht ↦ hne ?_
  have hst : s.val = t.val := Finset.ext fun a ↦ (hs a).symm.trans (ht a)
  have hnm : n = m := by
    have h₁ := s.property.2
    rw [hst, t.property.2] at h₁
    omega
  subst hnm
  exact congrArg (Sigma.mk n) (Subtype.ext hst)

theorem mapsTo_cellMap {n : ℕ} (s : Cell α n) :
    MapsTo (cellMap s) (sphere 0 1) (⋃ (m < n) (j : Cell α m), cellMap j '' closedBall 0 1) := by
  intro x hx
  have hfr := (symm_mem_iff (ballHomeo_frontier n)).2 hx
  rw [frontier, (isOpen_corner n).interior_eq] at hfr
  set y := (ballHomeo n).symm x with hy_def
  have hy : y ∈ closedCorner n := closure_corner_subset n hfr.1
  set w : Realization α := cellMap s x with hw_def
  have hwval : w.val = affine s y := point_val s hy
  have hsub : cwSupport w ⊆ s.val := by
    intro a ha
    by_contra h
    have := mem_cwSupport.1 ha
    rw [hwval, affine_of_not_mem s y h] at this
    exact lt_irrefl _ this
  obtain ⟨j, hj⟩ : ∃ j, coeff y j = 0 := by
    by_contra hpos
    push Not at hpos
    have hp (j : Fin (n + 1)) : 0 < coeff y j := lt_of_le_of_ne (coeff_nonneg hy j) (hpos j).symm
    refine hfr.2 ⟨fun i ↦ by simpa [coeff] using hp i.succ, ?_⟩
    simpa [coeff] using hp 0
  have hnot : (enum s j : α) ∉ cwSupport w := by
    rw [mem_cwSupport, hwval, affine_enum, hj]
    exact lt_irrefl 0
  have hlt : (cwSupport w).card < n + 1 := by
    rw [← s.property.2]
    exact Finset.card_lt_card ((Finset.ssubset_iff_of_subset hsub).2 ⟨_, (enum s j).property, hnot⟩)
  have hpos := (cwSupport_nonempty w).card_pos
  simp only [mem_iUnion]
  exact ⟨_, by omega, cellOf w, image_mono ball_subset_closedBall (mem_image_cellOf w)⟩

/-- The CW structure of the realization: one `n`-cell for each chain with `n + 1` elements. -/
@[instance_reducible]
def cwComplex : Topology.CWComplex (univ : Set (Realization α)) :=
  Topology.CWComplex.mkFinite univ (fun n ↦ Cell α n) (fun _ s ↦ cellMap s)
    (Filter.eventually_atTop.2 ⟨Fintype.card α, fun n hn ↦ ⟨fun s ↦ by
      have h₁ := Finset.card_le_univ s.val
      rw [s.property.2] at h₁
      omega⟩⟩)
    (fun _ ↦ inferInstance) (fun _ _ ↦ rfl) (fun _ s ↦ continuousOn_cellMap s)
    (fun _ s ↦ (continuous_cellMap_symm s).continuousOn) pairwiseDisjoint_cellMap
    (fun _ s ↦ mapsTo_cellMap s)
    (eq_univ_of_forall fun w ↦ mem_iUnion₂.2
      ⟨_, cellOf w, image_mono ball_subset_closedBall (mem_image_cellOf w)⟩)

instance cwComplexSpace : CWComplexSpace (Realization α) :=
  ⟨t2Space, ⟨cwComplex⟩⟩

end CW

end TopologyByExample.McCord.Realization
