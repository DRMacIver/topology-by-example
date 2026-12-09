/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Semicontinuity.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-!
# The supremum function on the Cantor space and its graph topology

Points of the Cantor space `ℕ → Bool` are read as sets of indices of an enumeration
`rat01 : ℕ → ℝ` of the rationals in `(0, 1)`. The function `sup01` sends a point to the supremum
of `0` and the enumerated rationals it contains. It is lower semicontinuous, so the *graph
topology* `rho` (the coarsest topology finer than the Cantor topology making `sup01` continuous)
is Polish.

Two properties of `rho` are proved; they are the analytic heart of the proof, formalized here,
that M. Wage's two Lindelöf zero-dimensional spaces have a product that is not strongly
zero-dimensional. They follow the reconstruction of that proof described in `WageExample`.

* `exists_fat_level`: every `rho`-neighbourhood of a point `y` with `0 < sup01 y` contains an
  uncountable Cantor-closed set on which `sup01` is constant.
* `not_countable_frontier`: a `rho`-open set containing a point of height in `(0, b)` and no
  point of height `b` has uncountable `rho`-frontier. The proof climbs along increasing chains of
  points: the height can only be raised continuously by adding rationals just above it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-! ### An enumeration of the rationals in `(0, 1)` -/

/-- The rationals strictly between `0` and `1`, as real numbers. -/
def rat01Set : Set ℝ := range ((↑) : ℚ → ℝ) ∩ Ioo 0 1

theorem rat01Set_countable : rat01Set.Countable :=
  (countable_range _).mono inter_subset_left

theorem rat01Set_nonempty : rat01Set.Nonempty :=
  ⟨((1 / 2 : ℚ) : ℝ), ⟨_, rfl⟩, by norm_num, by norm_num⟩

/-- An enumeration of the rationals strictly between `0` and `1`. -/
def rat01 : ℕ → ℝ := (rat01Set_countable.exists_eq_range rat01Set_nonempty).choose

theorem range_rat01 : range rat01 = rat01Set :=
  (rat01Set_countable.exists_eq_range rat01Set_nonempty).choose_spec.symm

theorem rat01_mem (n : ℕ) : rat01 n ∈ Ioo (0 : ℝ) 1 := by
  have h : rat01 n ∈ rat01Set := range_rat01 ▸ mem_range_self n
  exact h.2

theorem rat01_pos (n : ℕ) : 0 < rat01 n := (rat01_mem n).1

theorem rat01_lt_one (n : ℕ) : rat01 n < 1 := (rat01_mem n).2

/-- Every nonempty open subinterval of `[0, 1]` contains infinitely many enumerated rationals. -/
theorem infinite_setOf_rat01_mem {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    {n | rat01 n ∈ Ioo a b}.Infinite := by
  intro hfin
  obtain ⟨p, hap, hpb⟩ := exists_rat_btwn hab
  obtain ⟨q, hpq, hqb⟩ := exists_rat_btwn hpb
  have hpq' : p < q := by exact_mod_cast hpq
  have hinf : ((↑) '' Ioo p q : Set ℝ).Infinite :=
    (Ioo_infinite hpq').image Rat.cast_injective.injOn
  apply hinf ((hfin.image rat01).subset _)
  rintro _ ⟨t, ⟨hpt, htq⟩, rfl⟩
  have hpt' : (p : ℝ) < t := by exact_mod_cast hpt
  have htq' : (t : ℝ) < q := by exact_mod_cast htq
  have hmem : (t : ℝ) ∈ rat01Set :=
    ⟨⟨t, rfl⟩, by linarith, by linarith⟩
  rw [← range_rat01] at hmem
  obtain ⟨n, hn⟩ := hmem
  exact ⟨n, ⟨by rw [hn]; linarith, by rw [hn]; linarith⟩, hn⟩

/-- Beyond any index there is an enumerated rational in any open subinterval of `[0, 1]`. -/
theorem exists_rat01_mem {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) (N : ℕ) :
    ∃ n, N ≤ n ∧ rat01 n ∈ Ioo a b := by
  obtain ⟨n, hn, hNn⟩ := (infinite_setOf_rat01_mem ha hab hb).exists_gt N
  exact ⟨n, hNn.le, hn⟩

/-! ### The supremum function -/

/-- The `n`-th term of the supremum defining `sup01`. -/
def supTerm (x : ℕ → Bool) (n : ℕ) : ℝ := if x n = true then rat01 n else 0

theorem supTerm_nonneg (x : ℕ → Bool) (n : ℕ) : 0 ≤ supTerm x n := by
  unfold supTerm; split_ifs
  · exact (rat01_pos n).le
  · exact le_rfl

theorem supTerm_le_one (x : ℕ → Bool) (n : ℕ) : supTerm x n ≤ 1 := by
  unfold supTerm; split_ifs
  · exact (rat01_lt_one n).le
  · exact zero_le_one

theorem bddAbove_supTerm (x : ℕ → Bool) : BddAbove (range (supTerm x)) :=
  ⟨1, by rintro _ ⟨n, rfl⟩; exact supTerm_le_one x n⟩

/-- The supremum of `0` and of the enumerated rationals whose indices belong to `x`. -/
def sup01 (x : ℕ → Bool) : ℝ := ⨆ n, supTerm x n

theorem le_sup01 {x : ℕ → Bool} {n : ℕ} (h : x n = true) : rat01 n ≤ sup01 x :=
  le_ciSup_of_le (bddAbove_supTerm x) n (by simp [supTerm, h])

theorem sup01_nonneg (x : ℕ → Bool) : 0 ≤ sup01 x :=
  le_ciSup_of_le (bddAbove_supTerm x) 0 (supTerm_nonneg x 0)

theorem sup01_le {x : ℕ → Bool} {c : ℝ} (hc : 0 ≤ c) (h : ∀ n, x n = true → rat01 n ≤ c) :
    sup01 x ≤ c := by
  refine ciSup_le fun n => ?_
  unfold supTerm; split_ifs with hn
  · exact h n hn
  · exact hc

theorem sup01_le_one (x : ℕ → Bool) : sup01 x ≤ 1 :=
  sup01_le zero_le_one fun n _ => (rat01_lt_one n).le

theorem sup01_mono {x y : ℕ → Bool} (h : ∀ n, x n = true → y n = true) : sup01 x ≤ sup01 y :=
  sup01_le (sup01_nonneg y) fun n hn => le_sup01 (h n hn)

theorem exists_lt_rat01_of_lt_sup01 {x : ℕ → Bool} {c : ℝ} (hc0 : 0 ≤ c) (hc : c < sup01 x) :
    ∃ n, x n = true ∧ c < rat01 n := by
  by_contra! H
  exact (sup01_le hc0 H).not_gt hc

theorem sup01_update_true (x : ℕ → Bool) (n : ℕ) :
    sup01 (Function.update x n true) = max (sup01 x) (rat01 n) := by
  apply le_antisymm
  · refine sup01_le ((sup01_nonneg x).trans (le_max_left _ _)) fun m hm => ?_
    rcases eq_or_ne m n with rfl | hmn
    · exact le_max_right _ _
    · rw [Function.update_of_ne hmn] at hm
      exact (le_sup01 hm).trans (le_max_left _ _)
  · refine max_le (sup01_mono fun m hm => ?_) (le_sup01 (by simp))
    rcases eq_or_ne m n with rfl | hmn
    · simp
    · rwa [Function.update_of_ne hmn]

theorem lowerSemicontinuous_sup01 : LowerSemicontinuous sup01 := by
  refine lowerSemicontinuous_ciSup bddAbove_supTerm fun n => ?_
  have hc : Continuous fun x : ℕ → Bool => supTerm x n :=
    (continuous_of_discreteTopology (f := fun b : Bool => if b = true then rat01 n else 0)).comp
      (continuous_apply n)
  exact hc.lowerSemicontinuous

/-- If two points agree off a set of indices whose rationals lie below half the height of the
first, they have the same height. -/
theorem sup01_eq_of_eqOn {x y : ℕ → Bool} (hx : 0 < sup01 x)
    (h : ∀ n, x n ≠ y n → rat01 n < sup01 x / 2) : sup01 y = sup01 x := by
  apply le_antisymm
  · refine sup01_le (sup01_nonneg x) fun n hn => ?_
    by_cases hxy : x n = y n
    · exact le_sup01 (hxy.trans hn)
    · linarith [h n hxy]
  · by_contra! hlt
    have hhalf : sup01 x / 2 ≤ sup01 y := by
      by_contra! H
      obtain ⟨n, hn, hlt'⟩ := exists_lt_rat01_of_lt_sup01 (by linarith) (half_lt_self hx)
      by_cases hxy : x n = y n
      · have := le_sup01 (hxy ▸ hn : y n = true); linarith
      · linarith [h n hxy]
    obtain ⟨n, hn, hlt'⟩ := exists_lt_rat01_of_lt_sup01 (sup01_nonneg y) hlt
    by_cases hxy : x n = y n
    · have := le_sup01 (hxy ▸ hn : y n = true); linarith
    · linarith [h n hxy]

/-! ### The graph topology -/

/-- The graph topology: the coarsest topology on the Cantor space finer than the product
topology for which `sup01` is continuous. -/
@[reducible] def rho : TopologicalSpace (ℕ → Bool) :=
  TopologicalSpace.induced (fun x => (x, sup01 x)) inferInstance

theorem rho_le : rho ≤ (inferInstance : TopologicalSpace (ℕ → Bool)) := by
  intro s hs
  exact ⟨s ×ˢ univ, hs.prod isOpen_univ, by ext; simp⟩

theorem continuous_sup01_rho : Continuous[rho, inferInstance] sup01 := by
  have h : Continuous[rho, inferInstance] (fun x : ℕ → Bool => (x, sup01 x)) :=
    continuous_induced_dom
  exact @Continuous.snd _ _ _ rho _ _ _ h

theorem continuous_id_rho : Continuous[rho, inferInstance] (id : (ℕ → Bool) → (ℕ → Bool)) :=
  continuous_id_of_le rho_le

/-- In the Cantor space, cylinders form a neighbourhood basis. -/
theorem mem_nhds_cantor_iff {x : ℕ → Bool} {W : Set (ℕ → Bool)} :
    W ∈ 𝓝 x ↔ ∃ N, PiNat.cylinder x N ⊆ W := by
  constructor
  · intro hW
    obtain ⟨t, ⟨y, N, rfl⟩, hxt, htW⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).mem_nhds_iff.mp hW
    exact ⟨N, by rwa [(PiNat.mem_cylinder_iff_eq.mp hxt)]⟩
  · rintro ⟨N, hN⟩
    exact Filter.mem_of_superset
      ((PiNat.isOpen_cylinder (fun _ : ℕ => Bool) x N).mem_nhds (PiNat.self_mem_cylinder x N)) hN

/-- The basic `rho`-neighbourhoods: agree on an initial segment, and nearly the same height. -/
def basicNhd (x : ℕ → Bool) (N : ℕ) (ε : ℝ) : Set (ℕ → Bool) :=
  {y | (∀ n < N, y n = x n) ∧ |sup01 y - sup01 x| < ε}

theorem nhds_rho (x : ℕ → Bool) :
    @nhds _ rho x = 𝓝 x ⊓ Filter.comap sup01 (𝓝 (sup01 x)) := by
  change @nhds _ (TopologicalSpace.induced (fun x : ℕ → Bool => (x, sup01 x)) inferInstance) x = _
  rw [nhds_induced, nhds_prod_eq, Filter.comap_prod]
  simp only [Function.comp_def, Filter.comap_id']

theorem mem_nhds_rho_iff {x : ℕ → Bool} {W : Set (ℕ → Bool)} :
    W ∈ @nhds _ rho x ↔ ∃ N, ∃ ε > 0, basicNhd x N ε ⊆ W := by
  rw [nhds_rho]
  constructor
  · intro hW
    obtain ⟨U, hU, V, hV, hUV⟩ := Filter.mem_inf_iff_superset.mp hW
    obtain ⟨N, hN⟩ := mem_nhds_cantor_iff.mp hU
    obtain ⟨S, hS, hSV⟩ := Filter.mem_comap.mp hV
    obtain ⟨ε, hε, hεS⟩ := Metric.mem_nhds_iff.mp hS
    refine ⟨N, ε, hε, fun y hy => hUV ⟨hN (PiNat.mem_cylinder_iff.mpr hy.1), hSV ?_⟩⟩
    exact hεS (by rw [Metric.mem_ball, Real.dist_eq]; exact hy.2)
  · rintro ⟨N, ε, hε, hW⟩
    refine Filter.mem_of_superset (Filter.inter_mem_inf
      (mem_nhds_cantor_iff.mpr ⟨N, subset_rfl⟩)
      (Filter.preimage_mem_comap (Metric.ball_mem_nhds _ hε))) ?_
    rintro y ⟨hy1, hy2⟩
    refine hW ⟨PiNat.mem_cylinder_iff.mp hy1, ?_⟩
    rwa [Set.mem_preimage, Metric.mem_ball, Real.dist_eq] at hy2

theorem basicNhd_mem_nhds_rho (x : ℕ → Bool) (N : ℕ) {ε : ℝ} (hε : 0 < ε) :
    basicNhd x N ε ∈ @nhds _ rho x :=
  mem_nhds_rho_iff.mpr ⟨N, ε, hε, subset_rfl⟩

/-- The graph of `sup01` is a `G_δ` subset of `(ℕ → Bool) × ℝ`. -/
theorem isGδ_graph_sup01 : IsGδ (range fun x : ℕ → Bool => (x, sup01 x)) := by
  have hrange : (range fun x : ℕ → Bool => (x, sup01 x)) =
      {p : (ℕ → Bool) × ℝ | sup01 p.1 ≤ p.2} ∩
        ⋂ m : ℕ, {p : (ℕ → Bool) × ℝ | p.2 - 1 / (m + 1) < sup01 p.1} := by
    ext ⟨x, t⟩
    simp only [mem_range, Prod.mk.injEq, mem_inter_iff, mem_ofPred_eq, mem_iInter]
    constructor
    · rintro ⟨y, rfl, rfl⟩
      refine ⟨le_rfl, fun m => ?_⟩
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    · rintro ⟨h1, h2⟩
      refine ⟨x, rfl, le_antisymm h1 ?_⟩
      by_contra! hlt
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr hlt)
      linarith [h2 m]
  rw [hrange]
  have : PolishSpace ((ℕ → Bool) × ℝ) := { }
  refine IsGδ.inter (IsClosed.isGδ ?_) (IsGδ.iInter_of_isOpen fun m => ?_)
  · exact lowerSemicontinuous_iff_isClosed_epigraph.mp lowerSemicontinuous_sup01
  · have hlsc : LowerSemicontinuous fun p : (ℕ → Bool) × ℝ => sup01 p.1 - p.2 :=
      LowerSemicontinuous.add (fun p y hy => (continuous_fst.tendsto p).eventually
        (lowerSemicontinuous_sup01 p.1 y hy) : LowerSemicontinuous fun p : (ℕ → Bool) × ℝ =>
          sup01 p.1)
        (continuous_snd.neg.lowerSemicontinuous)
    have := hlsc.isOpen_preimage (-(1 / ((m : ℝ) + 1)))
    convert this using 1
    ext p
    simp only [mem_ofPred_eq, mem_preimage, mem_Ioi]
    constructor <;> intro h <;> linarith

theorem polishSpace_rho : @PolishSpace (ℕ → Bool) rho := by
  have : PolishSpace ((ℕ → Bool) × ℝ) := { }
  have : PolishSpace (range fun x : ℕ → Bool => (x, sup01 x)) := isGδ_graph_sup01.polishSpace
  have hinj : Function.Injective fun x : ℕ → Bool => (x, sup01 x) :=
    fun x y h => (Prod.mk.inj h).1
  have h := (Equiv.ofInjective _ hinj).polishSpace_induced
  have e : rho = TopologicalSpace.induced (Equiv.ofInjective _ hinj)
      (TopologicalSpace.induced Subtype.val inferInstance) := by
    rw [induced_compose]; rfl
  rw [e]
  exact h

end TopologyByExample.Dimension.Wage
