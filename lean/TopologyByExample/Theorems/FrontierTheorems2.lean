/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Order.OrderClosed
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfLineCharts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Further general-topology implications surfaced by frontier mining

Formalises ZFC implications connecting `ω`-boundedness, local orderability,
generalised ordered spaces, local metrizability, manifold charts,
metacompactness, zero-dimensional homology, compact open bases, and covering
dimension.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample

universe u v

private theorem card_iUnion_le_mul_same {I Y : Type u} (A : I → Set Y)
    {κ μ : Cardinal.{u}} (hI : #I ≤ κ) (hA : ∀ i, #(A i) ≤ μ) :
    #(⋃ i, A i) ≤ κ * μ := by
  calc #(⋃ i, A i) ≤ Cardinal.sum (fun i ↦ #(A i)) := Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : I ↦ μ) := Cardinal.sum_le_sum _ _ hA
    _ = #I * μ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ κ * μ := mul_le_mul_left hI μ

private theorem card_iUnion_le_mul_zero {I : Type 0} {Y : Type u} (A : I → Set Y)
    {κ : Cardinal.{0}} {μ : Cardinal.{u}}
    (hI : #I ≤ κ) (hA : ∀ i, #(A i) ≤ μ) :
    #(⋃ i, A i) ≤ Cardinal.lift.{u, 0} κ * μ := by
  have heq : (⋃ i : I, A i) = ⋃ i : ULift.{u} I, A i.down := by
    ext x; simp [ULift.exists]
  rw [heq]
  exact card_iUnion_le_mul_same (fun i : ULift.{u} I ↦ A i.down)
    (by simpa [Cardinal.mk_uLift] using Cardinal.lift_le.{u, 0}.mpr hI) (fun i ↦ hA i.down)

variable {X : Type*} [TopologicalSpace X]

/-! ### 1. `ω`-bounded separable spaces and cardinality bounds -/

/-- Every separable `ω`-bounded space is compact: the closure of a countable dense
subset is compact and equals the whole space. -/
theorem compactSpace_of_omegaBounded_of_separable
    (hω : ∀ s : Set X, s.Countable → IsCompact (closure s)) [hS : SeparableSpace X] :
    CompactSpace X := by
  obtain ⟨D, hDc, hDd⟩ := hS.exists_countable_dense
  exact isCompact_univ_iff.mp (hDd.closure_eq ▸ hω D hDc)

/-- Every separable Hausdorff space has cardinality at most `2 ^ 𝔠`. -/
private theorem card_le_two_pow_continuum_of_separable_t2
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] [SeparableSpace Y] :
    #Y ≤ 2 ^ 𝔠 := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense Y
  let φ : Y → Set (Set D) := fun x ↦ {A : Set D | x ∈ closure (Subtype.val '' A)}
  have hφ : Injective φ := by
    intro x y hEq
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hne
    let A : Set D := Subtype.val ⁻¹' U
    have hxA : A ∈ φ x := by
      rw [mem_ofPred_eq, mem_closure_iff]
      intro W hWo hxW
      obtain ⟨z, ⟨hzW, hzU⟩, hzD⟩ := hDd.inter_open_nonempty (W ∩ U) (hWo.inter hUo) ⟨x, hxW, hxU⟩
      exact ⟨z, hzW, ⟨z, hzD⟩, hzU, rfl⟩
    have hyA : A ∈ φ y := hEq ▸ hxA
    obtain ⟨z, hzV, ⟨d, hdU, rfl⟩⟩ := mem_closure_iff.mp hyA V hVo hyV
    exact Set.disjoint_left.mp hdisj hdU hzV
  have : Countable D := hDc.to_subtype
  have hDle : #D ≤ ℵ₀ := Cardinal.mk_le_aleph0
  calc #Y ≤ #(Set (Set D)) := Cardinal.mk_le_of_injective hφ
    _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ #D) := by rw [Cardinal.mk_set, Cardinal.mk_set]
    _ ≤ (2 : Cardinal) ^ ((2 : Cardinal) ^ ℵ₀) := Cardinal.power_le_power_left (by norm_num)
        (Cardinal.power_le_power_left (by norm_num) hDle)
    _ = (2 : Cardinal) ^ 𝔠 := by rw [Cardinal.two_power_aleph0]

/-- Every compact separable locally Hausdorff space has cardinality at most `2 ^ 𝔠`. -/
theorem card_le_two_pow_continuum_of_compact_of_locallyHausdorff_of_separable
    [CompactSpace X] [hL : LocallyHausdorffSpace X] [hS : SeparableSpace X] :
    #X ≤ 2 ^ 𝔠 := by
  choose s hs hT2 using hL.out
  let U : X → Set X := fun x ↦ interior (s x)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hs x)⟩)
  have hcardU : ∀ x : X, #(U x) ≤ 2 ^ 𝔠 := by
    intro x
    have hT2U : T2Space (U x) :=
      have : T2Space (s x) := hT2 x
      (IsEmbedding.inclusion (interior_subset : U x ⊆ s x)).t2Space
    have hSepU : SeparableSpace (U x) :=
      (isOpen_interior : IsOpen (U x)).isOpenEmbedding_subtypeVal.separableSpace
    have := hT2U; have := hSepU
    exact card_le_two_pow_continuum_of_separable_t2
  have hsub : (univ : Set X) = ⋃ x ∈ t, U x :=
    Subset.antisymm (fun y hy ↦ by simpa using ht hy) (subset_univ _)
  have heqU : (⋃ x ∈ t, U x) = ⋃ x : t, U x.val := by ext y; simp
  calc #X = #(univ : Set X) := (Cardinal.mk_univ (α := X)).symm
    _ = #(⋃ x : t, U x.val) := by rw [hsub, heqU]
    _ ≤ ℵ₀ * (2 ^ 𝔠) :=
        card_iUnion_le_mul_same (fun x : t ↦ U x.val) (Cardinal.lt_aleph0_of_finite t).le
          (fun x ↦ hcardU x.val)
    _ = 2 ^ 𝔠 := by
      have hle : ℵ₀ ≤ (2 : Cardinal) ^ 𝔠 :=
        Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
      exact (Cardinal.mul_eq_max_of_aleph0_le_right Cardinal.aleph0_ne_zero hle).trans
        (max_eq_right hle)

/-- Every separable `ω`-bounded locally orderable space has cardinality at most `2 ^ 𝔠`. -/
theorem card_le_two_pow_continuum_of_locallyOrderable_of_omegaBounded_of_separable
    [LocallyOrderableSpace X]
    (hω : ∀ s : Set X, s.Countable → IsCompact (closure s)) [SeparableSpace X] :
    #X ≤ 2 ^ 𝔠 := by
  have : CompactSpace X := compactSpace_of_omegaBounded_of_separable hω
  have : LocallyHausdorffSpace X := LocallyOrderableSpace.locally_hausdorff
  exact card_le_two_pow_continuum_of_compact_of_locallyHausdorff_of_separable

/-! ### 2. Zero-dimensional spaces with finitely generated homology -/

/-- Every zero-dimensional space with finitely generated total homology has only finitely
many open sets (without requiring `T₀`). -/
theorem finite_opens_of_zeroDimensional_of_finitelyGeneratedHomology
    {Y : Type*} [TopologicalSpace Y] [ZeroDimensionalSpace Y]
    [hFG : FinitelyGeneratedHomologySpace Y] : Finite (Opens Y) := by
  classical
  have := hFG.fg 0
  have hfinπ : Finite (ZerothHomotopy Y) :=
    (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ Y))).resolve_left
        (not_subsingleton ℤ)
  let key : Y → Set (Set Y) := fun x ↦ {U | IsOpen U ∧ x ∈ U}
  have hkey_eq : ∀ {x y : Y}, Joined x y → key x = key y := by
    intro x y hxy
    obtain ⟨γ⟩ := hxy
    ext U
    simp only [key, mem_ofPred_eq]
    constructor
    · rintro ⟨hUo, hxU⟩
      obtain ⟨C, hCc, hxC, hCU⟩ := exists_isClopen_mem_of_isOpen hUo hxU
      refine ⟨hUo, hCU ?_⟩
      have hpc : IsClopen (γ ⁻¹' C) := hCc.preimage γ.continuous
      have h0 : (0 : unitInterval) ∈ γ ⁻¹' C := by simpa using hxC
      have h1 : (1 : unitInterval) ∈ γ ⁻¹' C := by
        have := isClopen_iff.mp hpc
        rcases this with he | hu
        · simp [he] at h0
        · rw [hu]; trivial
      simpa using h1
    · rintro ⟨hUo, hyU⟩
      obtain ⟨C, hCc, hyC, hCU⟩ := exists_isClopen_mem_of_isOpen hUo hyU
      refine ⟨hUo, hCU ?_⟩
      have hpc : IsClopen (γ ⁻¹' C) := hCc.preimage γ.continuous
      have h1 : (1 : unitInterval) ∈ γ ⁻¹' C := by simpa using hyC
      have h0 : (0 : unitInterval) ∈ γ ⁻¹' C := by
        rcases isClopen_iff.mp hpc with he | hu
        · simp [he] at h1
        · rw [hu]; trivial
      simpa using h0
  let descend : ZerothHomotopy Y → Set (Set Y) :=
    Quotient.lift key (fun _ _ h ↦ hkey_eq h)
  have hfinRange : Finite (range descend) := by
    exact Set.finite_range descend |>.to_subtype
  have hkey_mem : ∀ x : Y, key x ∈ range descend := fun x ↦ ⟨ZerothHomotopy.mk x, rfl⟩
  let encode : Opens Y → Set (range descend) :=
    fun U ↦ {k | (U : Set Y) ∈ k.val}
  have hinj : Injective encode := by
    intro U₁ U₂ h
    ext x
    have hx := congrArg (fun S : Set (range descend) ↦ (⟨key x, hkey_mem x⟩ : range descend) ∈ S) h
    simp only [encode, mem_ofPred_eq, key] at hx
    constructor
    · intro hx1; exact (hx.mp ⟨U₁.isOpen, hx1⟩).2
    · intro hx2; exact (hx.mpr ⟨U₂.isOpen, hx2⟩).2
  exact Finite.of_injective encode hinj

/-! ### 3. Lindelöf locally metrizable spaces have cardinality at most `𝔠` -/

private theorem card_le_continuum_of_secondCountable_t2
    {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y] [T2Space Y] :
    #Y ≤ 𝔠 := by
  obtain ⟨B, hBc, -, hBb⟩ := TopologicalSpace.exists_countable_basis Y
  let φ : Y → Set B := fun x ↦ {b | x ∈ b.val}
  have hφ : Injective φ := by
    intro x y hEq
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hne
    obtain ⟨b, hbB, hxb, hbU⟩ := hBb.exists_subset_of_mem_open hxU hUo
    have hyb : y ∈ b := (congrArg (fun S : Set B ↦ (⟨b, hbB⟩ : B) ∈ S) hEq).mp hxb
    exact Set.disjoint_left.mp hdisj (hbU hyb) hyV
  have : Countable B := hBc.to_subtype
  calc #Y ≤ #(Set B) := Cardinal.mk_le_of_injective hφ
    _ = (2 : Cardinal) ^ #B := Cardinal.mk_set
    _ ≤ (2 : Cardinal) ^ ℵ₀ :=
      Cardinal.power_le_power_left (by norm_num) Cardinal.mk_le_aleph0
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- Every Lindelöf locally metrizable space has cardinality at most `𝔠`. -/
theorem card_le_continuum_of_lindelof_of_locallyMetrizable
    [LindelofSpace X] [hL : LocallyMetrizableSpace X] : #X ≤ 𝔠 := by
  cases isEmpty_or_nonempty X with
  | inl _ => simp
  | inr _ =>
    choose s hs hm using hL.out
    let V : X → Set X := fun x ↦ interior (s x)
    obtain ⟨c, hc⟩ := isLindelof_univ.indexed_countable_subcover V (fun _ ↦ isOpen_interior)
      (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hs x)⟩)
    let U : ℕ → Set X := fun n ↦ V (c n)
    have hUo : ∀ n, IsOpen (U n) := fun _ ↦ isOpen_interior
    have hcov : (⋃ n, U n) = univ := Subset.antisymm (subset_univ _) (by simpa [U] using hc)
    let ms (n : ℕ) : MetricSpace (U n) :=
      let : MetrizableSpace (s (c n)) := hm (c n)
      let : MetrizableSpace (U n) :=
        (IsEmbedding.inclusion (interior_subset : U n ⊆ s (c n))).metrizableSpace
      metrizableSpaceMetric (U n)
    let d (n : ℕ) (x y : U n) : ℝ := (ms n).dist x y
    let K (S : Set ℕ) (f : ℕ → ℕ → ℕ) : Set X :=
      {x | (∀ n, n ∈ S ↔ x ∈ U n) ∧
        ∀ n ∈ S, ∀ m ∈ S, ∀ (hx : x ∈ U n) (z : U n), z.val ∉ U m →
          1 / ((f n m : ℝ) + 1) ≤ d n ⟨x, hx⟩ z}
    have hKclosed : ∀ S f, IsClosed (K S f) := by
      intro S f
      rw [← closure_subset_iff_isClosed]
      intro x hx
      obtain ⟨n₀, hn₀⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
      have hn₀S : n₀ ∈ S := by
        obtain ⟨y, hyU, hyK⟩ := mem_closure_iff.mp hx (U n₀) (hUo n₀) hn₀
        exact (hyK.1 n₀).mpr hyU
      have hmem : ∀ n, n ∈ S ↔ x ∈ U n := by
        intro n
        constructor
        · intro hnS
          by_contra hxnot
          let r : ℝ := 1 / ((f n₀ n : ℝ) + 1)
          have hr : 0 < r := by positivity
          let O : Set X := Subtype.val '' @Metric.ball (U n₀) (ms n₀).toPseudoMetricSpace
            ⟨x, hn₀⟩ r
          have hOopen : IsOpen O := by
            let := ms n₀
            exact (hUo n₀).isOpenMap_subtypeVal _ Metric.isOpen_ball
          have hxO : x ∈ O := by
            let := ms n₀
            exact ⟨⟨x, hn₀⟩, Metric.mem_ball_self hr, rfl⟩
          obtain ⟨y, hyO, hyK⟩ := mem_closure_iff.mp hx O hOopen hxO
          obtain ⟨y', hy'ball, rfl⟩ := hyO
          have hle : r ≤ d n₀ ⟨y'.val, y'.property⟩ ⟨x, hn₀⟩ :=
            hyK.2 n₀ hn₀S n hnS y'.property ⟨x, hn₀⟩ hxnot
          have hlt : d n₀ ⟨y'.val, y'.property⟩ ⟨x, hn₀⟩ < r := by
            let := ms n₀
            have := Metric.mem_ball.mp hy'ball
            exact this
          linarith
        · intro hxn
          obtain ⟨y, hyU, hyK⟩ := mem_closure_iff.mp hx (U n) (hUo n) hxn
          exact (hyK.1 n).mpr hyU
      refine ⟨hmem, fun n hnS m hmS hxn z hzm ↦ ?_⟩
      by_contra hlt
      push Not at hlt
      let r : ℝ := 1 / ((f n m : ℝ) + 1) - d n ⟨x, hxn⟩ z
      have hr : 0 < r := by linarith
      let O : Set X := Subtype.val '' @Metric.ball (U n) (ms n).toPseudoMetricSpace ⟨x, hxn⟩ r
      have hOopen : IsOpen O := by
        let := ms n
        exact (hUo n).isOpenMap_subtypeVal _ Metric.isOpen_ball
      have hxO : x ∈ O := by
        let := ms n
        exact ⟨⟨x, hxn⟩, Metric.mem_ball_self hr, rfl⟩
      obtain ⟨y, hyO, hyK⟩ := mem_closure_iff.mp hx O hOopen hxO
      obtain ⟨y', hy'ball, rfl⟩ := hyO
      have hge := hyK.2 n hnS m hmS y'.property z hzm
      have htri : d n y' z ≤ d n y' ⟨x, hxn⟩ + d n ⟨x, hxn⟩ z := by
        let := ms n
        exact dist_triangle y' ⟨x, hxn⟩ z
      have hdb : d n y' ⟨x, hxn⟩ < r := by
        let := ms n
        exact Metric.mem_ball.mp hy'ball
      linarith
    have hKcard : ∀ S f, #(K S f) ≤ 𝔠 := by
      intro S f
      cases isEmpty_or_nonempty (K S f) with
      | inl _ => simp
      | inr hne =>
        obtain ⟨x₀, hx₀⟩ := hne
        obtain ⟨n₀, hn₀⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x₀)
        have hn₀S : n₀ ∈ S := (hx₀.1 n₀).mpr hn₀
        have hsub : K S f ⊆ U n₀ := fun x hx ↦ (hx.1 n₀).mp hn₀S
        have hLind : LindelofSpace (K S f) :=
          isLindelof_iff_lindelofSpace.mp
            (isLindelof_univ.of_isClosed_subset (hKclosed S f) (subset_univ _))
        have hMet : MetrizableSpace (K S f) := by
          let := ms n₀
          exact (IsEmbedding.inclusion hsub).metrizableSpace
        have : LindelofSpace (K S f) := hLind
        have : MetrizableSpace (K S f) := hMet
        have : SeparableSpace (K S f) := inferInstance
        have : SecondCountableTopology (K S f) := inferInstance
        have : T2Space (K S f) := inferInstance
        exact card_le_continuum_of_secondCountable_t2
    have hKcover : (univ : Set X) = ⋃ p : Set ℕ × (ℕ → ℕ → ℕ), K p.1 p.2 := by
      ext x
      simp only [mem_univ, mem_iUnion, true_iff]
      let S : Set ℕ := {n | x ∈ U n}
      have hex : ∀ n m : ℕ, ∃ k : ℕ,
          (n ∈ S → m ∈ S → ∀ (hx : x ∈ U n) (z : U n), z.val ∉ U m →
            1 / ((k : ℝ) + 1) ≤ d n ⟨x, hx⟩ z) := by
        intro n m
        by_cases hnm : n ∈ S ∧ m ∈ S
        · have hxn : x ∈ U n := hnm.1
          have hxm : x ∈ U m := hnm.2
          let := ms n
          have hnhds : Subtype.val ⁻¹' U m ∈ 𝓝 (⟨x, hxn⟩ : U n) :=
            ((hUo m).preimage continuous_subtypeVal).mem_nhds hxm
          obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hnhds
          obtain ⟨k, hk⟩ := exists_nat_gt (1 / ε)
          refine ⟨k, fun _ _ hx z hzm ↦ ?_⟩
          have hge : ε ≤ d n ⟨x, hx⟩ z := by
            by_contra hlt
            push Not at hlt
            exact hzm (hball (by
              rw [Metric.mem_ball]
              simpa [d, dist_comm] using hlt))
          have hpos : (0 : ℝ) < (k : ℝ) + 1 := by positivity
          have h1 : 1 / ((k : ℝ) + 1) ≤ ε := by
            rw [div_le_iff₀ hpos]
            have := (div_lt_iff₀ hε).mp hk
            linarith
          exact h1.trans hge
        · exact ⟨0, fun hn hm ↦ (hnm ⟨hn, hm⟩).elim⟩
      choose f hf using hex
      exact ⟨(S, f), ⟨fun _ ↦ Iff.rfl, fun n hn m hm ↦ hf n m hn hm⟩⟩
    have hidx : #(Set ℕ × (ℕ → ℕ → ℕ)) ≤ 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_set,
        Cardinal.mk_pi, Cardinal.mk_pi]
      have h1 : (2 : Cardinal) ^ (#ℕ) = 𝔠 := by simp [Cardinal.two_power_aleph0]
      have h2 : Cardinal.prod (fun _ : ℕ ↦ Cardinal.prod (fun _ : ℕ ↦ #ℕ)) ≤ 𝔠 := by
        have hinner : Cardinal.prod (fun _ : ℕ ↦ #ℕ) = 𝔠 := by
          simp only [Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_nat]
          exact le_antisymm
            (calc ℵ₀ ^ ℵ₀ ≤ (2 ^ ℵ₀) ^ ℵ₀ :=
                  Cardinal.power_le_power_right (Cardinal.cantor ℵ₀).le
              _ = 2 ^ (ℵ₀ * ℵ₀) := by rw [← Cardinal.power_mul]
              _ = 2 ^ ℵ₀ := by rw [Cardinal.aleph0_mul_aleph0]
              _ = 𝔠 := Cardinal.two_power_aleph0)
            (calc 𝔠 = 2 ^ ℵ₀ := Cardinal.two_power_aleph0.symm
              _ ≤ ℵ₀ ^ ℵ₀ := Cardinal.power_le_power_right (by norm_num))
        refine (by simp_rw [hinner] : Cardinal.prod _ = Cardinal.prod (fun _ : ℕ ↦ 𝔠)).trans_le ?_
        rw [Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_nat,
          ← Cardinal.two_power_aleph0, ← Cardinal.power_mul]
        simp only [Cardinal.lift_id, Cardinal.aleph0_mul_aleph0, le_refl]
      calc (2 : Cardinal) ^ (#ℕ) * _ ≤ 𝔠 * 𝔠 := mul_le_mul' h1.le h2
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    calc #X = #(univ : Set X) := (Cardinal.mk_univ (α := X)).symm
      _ = #(⋃ p : Set ℕ × (ℕ → ℕ → ℕ), K p.1 p.2) := by rw [hKcover]
      _ ≤ Cardinal.lift.{_, 0} 𝔠 * 𝔠 :=
          card_iUnion_le_mul_zero (fun p : Set ℕ × (ℕ → ℕ → ℕ) ↦ K p.1 p.2) hidx
            (fun p ↦ hKcard p.1 p.2)
      _ = 𝔠 * 𝔠 := by simp
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum

/-! ### 4. Connected and pseudocompact Hausdorff half-space manifolds -/

private theorem card_closure_le_continuum_of_firstCountable_t2
    {Y : Type u} [TopologicalSpace Y] [FirstCountableTopology Y] [T2Space Y]
    {A : Set Y} (hA : #A ≤ 𝔠) : #(closure A) ≤ 𝔠 := by
  have hseq : ∀ x : closure A, ∃ f : ULift.{u} ℕ → A,
      Tendsto (fun n : ℕ ↦ (f ⟨n⟩).val) atTop (𝓝 x.val) := by
    rintro ⟨x, hx⟩
    obtain ⟨g, hgA, hgt⟩ := mem_closure_iff_seq_limit.mp hx
    exact ⟨fun n ↦ ⟨g n.down, hgA n.down⟩, hgt⟩
  choose φ hφ using hseq
  have hinj : Injective φ := by
    intro x y hEq
    ext
    exact tendsto_nhds_unique (hφ x) (hEq ▸ hφ y)
  calc #(closure A) ≤ #(ULift.{u} ℕ → A) := Cardinal.mk_le_of_injective hinj
    _ = (#A) ^ #(ULift.{u} ℕ) := by
      rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id]
    _ = (#A) ^ ℵ₀ := by simp
    _ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hA
    _ = 𝔠 := by
      rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]

private theorem exists_secondCountable_open_nhds_of_half
    (hM : LocalModels.Variable true X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SecondCountableTopology U := by
  obtain ⟨n, hn⟩ := hM.out x
  cases n with
  | zero =>
    obtain ⟨e, hx⟩ := show LocalModels.At x (Fin 0 → ℝ) from hn
    have hSC : SecondCountableTopology e.source :=
      (e.open_target.isOpenEmbedding_subtypeVal.comp
        e.toHomeomorphSourceTarget.isOpenEmbedding).secondCountableTopology
    exact ⟨e.source, e.open_source, hx, hSC⟩
  | succ n =>
    obtain ⟨e, hx⟩ := show LocalModels.At x ((Fin n → ℝ) × Ici (0 : ℝ)) from hn
    have hSC : SecondCountableTopology e.source :=
      (e.open_target.isOpenEmbedding_subtypeVal.comp
        e.toHomeomorphSourceTarget.isOpenEmbedding).secondCountableTopology
    exact ⟨e.source, e.open_source, hx, hSC⟩

private theorem card_le_continuum_of_connected_of_locallySecondCountable_t2
    [PreconnectedSpace X] [T2Space X]
    (hLSC : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SecondCountableTopology U) :
    #X ≤ 𝔠 := by
  cases isEmpty_or_nonempty X with
  | inl _ => simp
  | inr hne =>
    have hFC : FirstCountableTopology X := by
      refine ⟨fun x ↦ ?_⟩
      obtain ⟨U, hUo, hxU, hSC⟩ := hLSC x
      have : SecondCountableTopology U := hSC
      have : FirstCountableTopology U := inferInstance
      have hsub := hUo.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨x, hxU⟩
      rw [← hsub]
      infer_instance
    choose U hUo hxU hUSC using hLSC
    have hUcard : ∀ x : X, #(U x) ≤ 𝔠 := fun x ↦ by
      have : SecondCountableTopology (U x) := hUSC x
      have : T2Space (U x) := inferInstance
      exact card_le_continuum_of_secondCountable_t2
    let x₀ : X := hne.some
    have hΩcard : #OmegaOne = Cardinal.aleph 1 := by
      change Cardinal.mk (Ordinal.omega 1).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    let recA : OmegaOne → Set X := fun α ↦
      WellFounded.fix (InvImage.wf OmegaOne.toOrd Ordinal.lt_wf)
        (fun a ih ↦
          if h0 : a = ⊥ then {x₀}
          else closure (⋃ b : {b : OmegaOne // b < a}, ⋃ y ∈ ih b.val
            (OmegaOne.toOrd_lt_toOrd.mpr b.property), U y)) α
    have hrecA_eq : ∀ a : OmegaOne, recA a =
        if a = ⊥ then {x₀}
        else closure (⋃ b : {b : OmegaOne // b < a}, ⋃ y ∈ recA b.val, U y) :=
      fun a ↦ WellFounded.fix_eq _ _ a
    have hA_card : ∀ a : OmegaOne, #(recA a) ≤ 𝔠 := by
      intro a
      suffices P : ∀ a : OmegaOne, #(recA a) ≤ 𝔠 from P a
      refine fun a ↦ (InvImage.wf OmegaOne.toOrd Ordinal.lt_wf).induction
        (C := fun a ↦ #(recA a) ≤ 𝔠) a fun a ih ↦ ?_
      rw [hrecA_eq a]
      split_ifs with h0
      · simp [(Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum).le]
      · have hprev_card : #(⋃ b : {b : OmegaOne // b < a}, ⋃ y ∈ recA b.val, U y) ≤ 𝔠 := by
          have hb_card : #{b : OmegaOne // b < a} ≤ ℵ₀ := by
            have : Countable {b : OmegaOne // b < a} := (OmegaOne.countable_Iio a).to_subtype
            exact Cardinal.mk_le_aleph0
          have hpair : ∀ b : {b : OmegaOne // b < a}, #(⋃ y ∈ recA b.val, U y) ≤ 𝔠 := fun b ↦ by
            have heq : (⋃ y ∈ recA b.val, U y) = ⋃ y : recA b.val, U y.val := by ext z; simp
            rw [heq]
            have := card_iUnion_le_mul_same (fun y : recA b.val ↦ U y.val)
              (ih b.val (OmegaOne.toOrd_lt_toOrd.mpr b.property)) (fun y ↦ hUcard y.val)
            exact this.trans (by
              simp only [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum, le_refl])
          have := card_iUnion_le_mul_zero (fun b : {b : OmegaOne // b < a} ↦ ⋃ y ∈ recA b.val, U y)
            hb_card hpair
          exact this.trans (by
            simp [Cardinal.aleph0_mul_continuum])
        exact card_closure_le_continuum_of_firstCountable_t2 hprev_card
    let M : Set X := ⋃ a : OmegaOne, recA a
    have hM_ne : M.Nonempty :=
      ⟨x₀, mem_iUnion.mpr ⟨⊥, by rw [hrecA_eq ⊥, ite_eq_left rfl]; exact mem_singleton x₀⟩⟩
    have hM_open : IsOpen M := by
      rw [isOpen_iff_forall_mem_open]
      intro y hy
      obtain ⟨a, hya⟩ := mem_iUnion.mp hy
      obtain ⟨a', ha', -⟩ := OmegaOne.exists_gt_and_forall_gt a (fun _ ↦ a)
      refine ⟨U y, ?_, hUo y, hxU y⟩
      intro z hz
      refine mem_iUnion.mpr ⟨a', ?_⟩
      rw [hrecA_eq a', ite_eq_right (ne_of_gt (lt_of_le_of_lt bot_le ha'))]
      exact subset_closure (mem_iUnion.mpr ⟨⟨a, ha'⟩, mem_iUnion₂.mpr ⟨y, hya, hz⟩⟩)
    have hM_closed : IsClosed M := by
      rw [← closure_subset_iff_isClosed]
      intro z hz
      obtain ⟨y, hyM, hyt⟩ := mem_closure_iff_seq_limit.mp hz
      choose f hf using fun n ↦ mem_iUnion.mp (hyM n)
      obtain ⟨β, hβ0, hβ⟩ := OmegaOne.exists_gt_and_forall_gt (f 0) f
      refine mem_iUnion.mpr ⟨β, ?_⟩
      rw [hrecA_eq β, ite_eq_right (ne_of_gt (lt_of_le_of_lt bot_le hβ0))]
      exact mem_closure_of_tendsto hyt (Eventually.of_forall fun n ↦
        mem_iUnion.mpr ⟨⟨f n, hβ n⟩, mem_iUnion₂.mpr ⟨y n, hf n, hxU (y n)⟩⟩)
    have hMuniv : M = univ := by
      rcases isClopen_iff.mp ⟨hM_closed, hM_open⟩ with he | hu
      · exact (hM_ne.ne_empty he).elim
      · exact hu
    calc #X = #(univ : Set X) := (Cardinal.mk_univ (α := X)).symm
      _ = #M := by rw [hMuniv]
      _ ≤ Cardinal.lift.{_, 0} (Cardinal.aleph 1) * 𝔠 :=
          card_iUnion_le_mul_zero recA hΩcard.le hA_card
      _ = Cardinal.aleph 1 * 𝔠 := by simp
      _ ≤ 𝔠 * 𝔠 := mul_le_mul_left Cardinal.aleph_one_le_continuum 𝔠
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum

/-- Every connected Hausdorff locally Euclidean (possibly with boundary) space has
cardinality at most `𝔠`. -/
theorem card_le_continuum_of_connected_of_locallyEuclideanHalf_of_t2
    [PreconnectedSpace X] [T2Space X] (hM : LocalModels.Variable true X) : #X ≤ 𝔠 :=
  card_le_continuum_of_connected_of_locallySecondCountable_t2
    (exists_secondCountable_open_nhds_of_half hM)

/-- Every pseudocompact Hausdorff locally Euclidean (possibly with boundary) space has
finitely many connected components and hence cardinality at most `𝔠`. -/
theorem card_le_continuum_of_pseudocompact_of_locallyEuclideanHalf_of_t2
    [hP : PseudocompactSpace X] [T2Space X] (hM : LocalModels.Variable true X) : #X ≤ 𝔠 := by
  classical
  have hLC : LocallyConnectedSpace X := by
    refine ⟨fun x ↦ Filter.hasBasis_iff.mpr fun U ↦ ⟨fun hU ↦ ?_, fun ⟨V, ⟨hVo, hxV, _⟩, hVU⟩ ↦
      Filter.mem_of_superset (hVo.mem_nhds hxV) hVU⟩⟩
    obtain ⟨V, hVnhds, hVo, hVU, hVc⟩ := LocalModels.localContractible_of_half hM x U hU
    exact ⟨V, ⟨hVo, mem_of_mem_nhds hVnhds, isConnected_iff_connectedSpace.mpr (by
      have : ContractibleSpace V := hVc; exact inferInstance)⟩, hVU⟩
  have hopen_comp : ∀ c : ConnectedComponents X, IsOpen (ConnectedComponents.mk ⁻¹' {c}) := by
    intro c
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    have hxc : ConnectedComponents.mk x = c := hx
    refine ⟨connectedComponent x, ?_, isOpen_connectedComponent, mem_connectedComponent⟩
    intro y hy
    change ConnectedComponents.mk y = c
    rw [← hxc]
    exact ConnectedComponents.coe_eq_coe.mpr
      (connectedComponent_eq (connectedComponent_eq hy ▸ mem_connectedComponent))
  have hfin : Finite (ConnectedComponents X) := by
    by_contra hinf
    have : Infinite (ConnectedComponents X) := not_finite_iff_infinite.mp hinf
    let e : ℕ ↪ ConnectedComponents X := Infinite.natEmbedding _
    let g : ConnectedComponents X → ℝ := fun c ↦
      if h : ∃ n : ℕ, e n = c then (h.choose : ℝ) else 0
    have hcont : Continuous (g ∘ ConnectedComponents.mk) := by
      rw [continuous_def]
      intro W _
      rw [show (g ∘ ConnectedComponents.mk) ⁻¹' W =
          ⋃ c ∈ {c : ConnectedComponents X | g c ∈ W}, ConnectedComponents.mk ⁻¹' {c} by
        ext x; simp]
      exact isOpen_biUnion fun c _ ↦ hopen_comp c
    obtain ⟨⟨M, hM⟩, -⟩ := hP.bddAbove_and_bddBelow_range ⟨g ∘ ConnectedComponents.mk, hcont⟩
    obtain ⟨n, hn⟩ := exists_nat_gt M
    obtain ⟨x, hx⟩ := Quot.exists_rep (e n)
    have hle : g (ConnectedComponents.mk x) ≤ M := hM ⟨x, rfl⟩
    have hgx : g (ConnectedComponents.mk x) = (n : ℝ) := by
      change g (Quot.mk _ x) = n
      rw [hx]
      have hex_n : ∃ k : ℕ, e k = e n := ⟨n, rfl⟩
      simp only [g, dite_eq_left hex_n]
      exact_mod_cast e.injective hex_n.choose_spec
    linarith
  have hcomp_card : ∀ c : ConnectedComponents X, #(ConnectedComponents.mk ⁻¹' {c} : Set X) ≤ 𝔠 := by
    intro c
    let C : Set X := ConnectedComponents.mk ⁻¹' {c}
    have hCpc : PreconnectedSpace C := by
      obtain ⟨x, hx⟩ := Quot.exists_rep c
      have heq : C = connectedComponent x := by
        ext y
        change ConnectedComponents.mk y = c ↔ y ∈ connectedComponent x
        rw [← hx]
        change ConnectedComponents.mk y = ConnectedComponents.mk x ↔ y ∈ connectedComponent x
        rw [ConnectedComponents.coe_eq_coe]
        exact ⟨fun h ↦ h ▸ mem_connectedComponent, fun h ↦ (connectedComponent_eq h).symm⟩
      rw [heq]
      exact isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
    have hCLSC : ∀ y : C, ∃ U : Set C, IsOpen U ∧ y ∈ U ∧ SecondCountableTopology U := by
      intro y
      obtain ⟨U, hUo, hyU, hSC⟩ := exists_secondCountable_open_nhds_of_half hM y.val
      refine ⟨Subtype.val ⁻¹' U, hUo.preimage continuous_subtypeVal, hyU, ?_⟩
      have : SecondCountableTopology U := hSC
      have hcomp : IsEmbedding
          ((Subtype.val : U → X) ∘ (fun z : (Subtype.val ⁻¹' U : Set C) ↦
            (⟨z.val.val, z.property⟩ : U))) :=
        (IsEmbedding.subtypeVal (p := (· ∈ C))).comp
          (IsEmbedding.subtypeVal (p := (· ∈ Subtype.val ⁻¹' U)))
      exact ((IsEmbedding.subtypeVal (p := (· ∈ U))).of_comp_iff.mp hcomp).secondCountableTopology
    have := hCpc
    exact card_le_continuum_of_connected_of_locallySecondCountable_t2 hCLSC
  have hcomp_cov : (univ : Set X) = ⋃ c : ConnectedComponents X, ConnectedComponents.mk ⁻¹' {c} :=
    by ext x; simp
  calc #X = #(univ : Set X) := (Cardinal.mk_univ (α := X)).symm
    _ = #(⋃ c : ConnectedComponents X, ConnectedComponents.mk ⁻¹' {c}) := by rw [hcomp_cov]
    _ ≤ ℵ₀ * 𝔠 :=
        card_iUnion_le_mul_same (fun c : ConnectedComponents X ↦ ConnectedComponents.mk ⁻¹' {c})
          (Cardinal.lt_aleph0_of_finite _).le hcomp_card
    _ = 𝔠 := (Cardinal.mul_eq_max_of_aleph0_le_right Cardinal.aleph0_ne_zero
        Cardinal.aleph0_le_continuum).trans (max_eq_right Cardinal.aleph0_le_continuum)

/-! ### 5. Metacompact locally Euclidean half-space manifolds -/

set_option linter.longDeclaration false in
/-- Constant-multiplicity Baire patch lemma: a non-discrete metacompact locally
Euclidean (possibly with boundary) space contains a nonempty open patch `W` homeomorphic
to an open ball in `ℝⁿ` (`n ≥ 1`) such that every compact subset of `W` is closed in `X`. -/
private theorem exists_euclidean_patch_compact_isClosed
    [hMC : MetacompactSpace X] (hM : LocalModels.Variable true X) (hnd : ¬DiscreteTopology X) :
    ∃ (n : ℕ) (W : Set X) (φ : OpenPartialHomeomorph X (Fin (n + 1) → ℝ)),
      IsOpen W ∧ W ⊆ φ.source ∧ φ '' W = Metric.ball (0 : Fin (n + 1) → ℝ) 1 ∧
      (∀ K : Set X, K ⊆ W → IsCompact K → IsClosed K) := by
  classical
  have hex_pos : ∃ x₀ : X, ∃ n : ℕ, LocalModels.ModelAt true x₀ (n + 1) := by
    by_contra hnone
    push Not at hnone
    apply hnd
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    obtain ⟨n, hn⟩ := hM.out x
    cases n with
    | zero =>
      obtain ⟨e, hx⟩ := show LocalModels.At x (Fin 0 → ℝ) from hn
      have hsing : e.source = {x} := by
        ext y
        constructor
        · intro hy
          have : e y = e x := Subsingleton.elim _ _
          exact e.injOn hy hx this
        · rintro rfl; exact hx
      exact hsing ▸ e.open_source
    | succ n => exact (hnone x n hn).elim
  obtain ⟨x₀, n, hmodel₀⟩ := hex_pos
  obtain ⟨e₀, hx₀⟩ := show LocalModels.At x₀ ((Fin n → ℝ) × Ici (0 : ℝ)) from hmodel₀
  -- Choose an open chart covering every point; each chart is Hausdorff.
  have hchart_t2 : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ T2Space U := by
    intro x
    obtain ⟨k, hk⟩ := hM.out x
    cases k with
    | zero =>
      obtain ⟨e, hx⟩ := show LocalModels.At x (Fin 0 → ℝ) from hk
      have hT2 : T2Space e.source :=
        (e.open_target.isOpenEmbedding_subtypeVal.comp
          e.toHomeomorphSourceTarget.isOpenEmbedding).isEmbedding.t2Space
      exact ⟨e.source, e.open_source, hx, hT2⟩
    | succ k =>
      obtain ⟨e, hx⟩ := show LocalModels.At x ((Fin k → ℝ) × Ici (0 : ℝ)) from hk
      have hT2 : T2Space e.source :=
        (e.open_target.isOpenEmbedding_subtypeVal.comp
          e.toHomeomorphSourceTarget.isOpenEmbedding).isEmbedding.t2Space
      exact ⟨e.source, e.open_source, hx, hT2⟩
  choose U hUo hxU hUt2 using hchart_t2
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ :=
    hMC.pointFinite_refinement (range U) (by rintro _ ⟨x, rfl⟩; exact hUo x)
      (eq_univ_iff_forall.mpr fun x ↦ mem_sUnion.mpr ⟨U x, ⟨x, rfl⟩, hxU x⟩)
  have hVt2 : ∀ v ∈ V, T2Space v := by
    intro v hv
    obtain ⟨_, ⟨x, rfl⟩, hsub⟩ := hVref v hv
    have : T2Space (U x) := hUt2 x
    exact (IsEmbedding.inclusion hsub).t2Space
  -- Shrink the chart at x₀ to an interior Euclidean ball B₀ ⊆ e₀.source.
  have hy₀ : e₀ x₀ ∈ e₀.target := e₀.map_source hx₀
  obtain ⟨r₀, hr₀, hball₀⟩ := Metric.isOpen_iff.mp e₀.open_target (e₀ x₀) hy₀
  let c₀ : (Fin n → ℝ) × ℝ := ((e₀ x₀).1, (e₀ x₀).2.val + r₀ / 2)
  let ε : ℝ := r₀ / 4
  have hε : 0 < ε := by dsimp [ε]; linarith
  have hsub_pos : ∀ p : (Fin n → ℝ) × ℝ, dist p c₀ < ε → 0 < p.2 := fun p hp ↦ by
    have h2 : |p.2 - c₀.2| < ε := lt_of_le_of_lt (le_max_right _ _) hp
    have := (abs_lt.mp h2).1
    dsimp [c₀, ε] at this
    have h0 : 0 ≤ (e₀ x₀).2.val := (e₀ x₀).2.property
    linarith
  have hsub_target : ∀ p : (Fin n → ℝ) × ℝ, ∀ hp : dist p c₀ < ε,
      (p.1, (⟨p.2, (hsub_pos p hp).le⟩ : Ici (0 : ℝ))) ∈ e₀.target := by
    intro p hp
    have h2 : |p.2 - c₀.2| < ε := lt_of_le_of_lt (le_max_right _ _) hp
    refine hball₀ ?_
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    constructor
    · exact lt_trans (lt_of_le_of_lt (le_max_left _ _) hp) (by dsimp [ε]; linarith)
    · change |p.2 - (e₀ x₀).2.val| < r₀
      have htri : |p.2 - (e₀ x₀).2.val| ≤ |p.2 - c₀.2| + |c₀.2 - (e₀ x₀).2.val| :=
        abs_sub_le p.2 c₀.2 (e₀ x₀).2.val
      have hcc : c₀.2 - (e₀ x₀).2.val = r₀ / 2 := by dsimp [c₀]; ring
      rw [hcc, abs_of_pos (by linarith : 0 < r₀ / 2)] at htri
      dsimp [ε] at h2; linarith
  -- Map `Fin (n+1) → ℝ` into `(Fin n → ℝ) × ℝ`.
  let eFin : (Fin (n + 1) → ℝ) ≃ₜ ((Fin n → ℝ) × ℝ) :=
    { toFun := fun f ↦ (fun i ↦ f i.castSucc, f (Fin.last n))
      invFun := fun p ↦ Fin.snoc p.1 p.2
      left_inv := fun f ↦ by
        ext i
        exact Fin.lastCases (by simp) (fun j ↦ by simp) i
      right_inv := fun ⟨g, t⟩ ↦ by
        apply Prod.ext
        · ext j; simp
        · simp
      continuous_toFun := (continuous_pi fun i ↦ continuous_apply _).prodMk (continuous_apply _)
      continuous_invFun := continuous_pi fun i ↦
        Fin.lastCases (by simpa [Fin.snoc_last] using continuous_snd) (fun j ↦ by
          change Continuous fun p : (Fin n → ℝ) × ℝ ↦ Fin.snoc (α := fun _ ↦ ℝ) p.1 p.2 j.castSucc
          have : (fun p : (Fin n → ℝ) × ℝ ↦ Fin.snoc (α := fun _ ↦ ℝ) p.1 p.2 j.castSucc) =
              fun p ↦ p.1 j := by funext p; exact Fin.snoc_castSucc _ _ _
          rw [this]
          exact (continuous_apply j).comp continuous_fst) i }
  let B₀ : Set ((Fin n → ℝ) × ℝ) := Metric.ball c₀ ε
  -- Build Baire argument on `B₀`.
  let ι := {v : Set X // v ∈ V}
  let emb (p : B₀) : X := e₀.symm (p.val.1, ⟨p.val.2, (hsub_pos p.val p.property).le⟩)
  have hemb_cont : Continuous emb := by
    have hto : Continuous (fun p : B₀ ↦
        ((p.val.1, (⟨p.val.2, (hsub_pos p.val p.property).le⟩ : Ici (0 : ℝ))) :
          (Fin n → ℝ) × Ici (0 : ℝ))) :=
      (continuous_fst.comp continuous_subtypeVal).prodMk
        ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)
    exact e₀.continuousOn_symm.comp_continuous hto fun p ↦ hsub_target p.val p.property
  let F (k : ℕ) : Set B₀ := {p | (hVpf (emb p)).toFinset.card ≤ k}
  have hFclosed : ∀ k : ℕ, IsClosed (F k) := by
    intro k
    rw [← isOpen_compl_iff]
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    have hgt : k < (hVpf (emb p)).toFinset.card := Nat.lt_of_not_ge hp
    let S : Finset ι := (hVpf (emb p)).toFinset
    let O : Set B₀ := ⋂ v ∈ S, emb ⁻¹' v.val
    refine ⟨O, ?_, isOpen_biInter_finset fun v _ ↦ (hVo v.val v.property).preimage hemb_cont,
      mem_iInter₂.mpr fun v hv ↦ (Set.Finite.mem_toFinset (hVpf (emb p))).mp hv⟩
    intro q hq
    have hsubS : S ⊆ (hVpf (emb q)).toFinset := by
      intro v hv
      exact (Set.Finite.mem_toFinset (hVpf (emb q))).mpr (mem_iInter₂.mp hq v hv)
    exact not_le_of_gt (lt_of_lt_of_le hgt (Finset.card_le_card hsubS))
  have hFcov : (⋃ k : ℕ, F k) = univ :=
    eq_univ_iff_forall.mpr fun p ↦ mem_iUnion.mpr ⟨(hVpf (emb p)).toFinset.card,
      (le_rfl : (hVpf (emb p)).toFinset.card ≤ _)⟩
  have hBaire : BaireSpace B₀ :=
    Metric.isOpen_ball.isOpenEmbedding_subtypeVal.baireSpace
  have : Nonempty B₀ := ⟨⟨c₀, Metric.mem_ball_self hε⟩⟩
  obtain ⟨k₀, ⟨p₁, hp₁⟩⟩ :=
    nonempty_interior_of_iUnion_of_closed hFclosed hFcov
  let W₀ : Set B₀ := interior (F k₀)
  have hW₀_open : IsOpen W₀ := isOpen_interior
  have hW₀_ne : W₀.Nonempty := ⟨p₁, hp₁⟩
  -- Pick a point of maximum multiplicity inside W₀.
  have hmax : ∃ p₀ ∈ W₀, ∀ q ∈ W₀,
      (hVpf (emb q)).toFinset.card ≤ (hVpf (emb p₀)).toFinset.card := by
    let vals : Finset ℕ := (Finset.range (k₀ + 1)).filter fun j ↦
      ∃ q ∈ W₀, (hVpf (emb q)).toFinset.card = j
    have hvals_ne : vals.Nonempty := by
      refine ⟨(hVpf (emb p₁)).toFinset.card, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ?_,
        p₁, hp₁, rfl⟩⟩
      exact Nat.lt_succ_of_le (interior_subset hp₁)
    obtain ⟨p₀, hp₀W, hp₀eq⟩ := (Finset.mem_filter.mp (Finset.max'_mem vals hvals_ne)).2
    refine ⟨p₀, hp₀W, fun q hq ↦ ?_⟩
    rw [hp₀eq]
    exact Finset.le_max' vals _ (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (interior_subset hq)), q, hq, rfl⟩)
  obtain ⟨p₀, hp₀W, hp₀max⟩ := hmax
  let S₀ : Finset ι := (hVpf (emb p₀)).toFinset
  let W₁ : Set B₀ := W₀ ∩ ⋂ v ∈ S₀, emb ⁻¹' v.val
  have hW₁_open : IsOpen W₁ :=
    hW₀_open.inter (isOpen_biInter_finset fun v _ ↦ (hVo v.val v.property).preimage hemb_cont)
  have hp₀W₁ : p₀ ∈ W₁ :=
    ⟨hp₀W, mem_iInter₂.mpr fun v hv ↦ (Set.Finite.mem_toFinset (hVpf (emb p₀))).mp hv⟩
  -- Inside W₁, no V-member outside S₀ intersects emb '' W₁.
  have hno_other : ∀ q ∈ W₁, ∀ v : ι, emb q ∈ v.val → v ∈ S₀ := by
    intro q hq v hqv
    by_contra hvnot
    have hsubS : S₀ ⊆ (hVpf (emb q)).toFinset := fun w hw ↦
      (Set.Finite.mem_toFinset _).mpr (mem_iInter₂.mp hq.2 w hw)
    have hmem_v : v ∈ (hVpf (emb q)).toFinset := (Set.Finite.mem_toFinset _).mpr hqv
    have hss : S₀ ⊂ (hVpf (emb q)).toFinset := Finset.ssubset_iff_subset_ne.mpr
      ⟨hsubS, fun hEq ↦ hvnot (hEq ▸ hmem_v)⟩
    exact not_lt_of_ge (hp₀max q hq.1) (Finset.card_lt_card hss)
  -- Pick a small open ball inside eFin ⁻¹' (Subtype.val '' W₁).
  let W₂ : Set (Fin (n + 1) → ℝ) := eFin ⁻¹' (Subtype.val '' W₁)
  have hW₂_open : IsOpen W₂ :=
    (Metric.isOpen_ball.isOpenMap_subtypeVal _ hW₁_open).preimage eFin.continuous
  let t₀ : Fin (n + 1) → ℝ := eFin.symm p₀.val
  have ht₀ : t₀ ∈ W₂ := by
    change eFin (eFin.symm p₀.val) ∈ Subtype.val '' W₁
    rw [eFin.apply_symm_apply]
    exact ⟨p₀, hp₀W₁, rfl⟩
  obtain ⟨δ, hδ, hball_sub⟩ := Metric.isOpen_iff.mp hW₂_open t₀ ht₀
  -- Affine homeomorphism sending `Metric.ball t₀ δ` to `Metric.ball 0 1`.
  let aff : (Fin (n + 1) → ℝ) ≃ₜ (Fin (n + 1) → ℝ) :=
    { toFun := fun t ↦ δ⁻¹ • (t - t₀)
      invFun := fun s ↦ δ • s + t₀
      left_inv := fun t ↦ by ext i; change δ * (δ⁻¹ * (t i - t₀ i)) + t₀ i = t i; field_simp; ring
      right_inv := fun s ↦ by ext i; change δ⁻¹ * (δ * s i + t₀ i - t₀ i) = s i; field_simp; ring
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  let φ₀ : OpenPartialHomeomorph X ((Fin n → ℝ) × ℝ) :=
    e₀.trans
      { toFun := fun q ↦ (q.1, q.2.val)
        invFun := fun p ↦ (p.1, ⟨max 0 p.2, le_max_left _ _⟩)
        source := {q | 0 < q.2.val}
        target := {p | 0 < p.2}
        map_source' := fun _ hq ↦ hq
        map_target' := fun p hp ↦ by
          have hpos : (0 : ℝ) < p.2 := hp
          simpa [max_eq_right hpos.le] using hp
        left_inv' := fun q hq ↦ by
          apply Prod.ext
          · rfl
          · apply Subtype.ext; exact max_eq_right hq.le
        right_inv' := fun p hp ↦ by
          apply Prod.ext
          · rfl
          · exact max_eq_right hp.le
        open_source := isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)
        open_target := isOpen_lt continuous_const continuous_snd
        continuousOn_toFun := by fun_prop
        continuousOn_invFun := by fun_prop }
  let φ : OpenPartialHomeomorph X (Fin (n + 1) → ℝ) :=
    φ₀.trans (eFin.symm.trans aff).toOpenPartialHomeomorph
  let W : Set X := emb '' ((Subtype.val : B₀ → _) ⁻¹' (eFin '' Metric.ball t₀ δ))
  have hB₀_pos : ∀ p ∈ B₀, 0 < p.2 := fun p hp ↦ by
    have h2 : |p.2 - c₀.2| < ε := lt_of_le_of_lt (le_max_right _ _) hp
    have := (abs_lt.mp h2).1
    have h0 : (0 : ℝ) ≤ (e₀ x₀).2.val := (e₀ x₀).2.property
    dsimp [c₀, ε] at this; linarith
  have hW_eq_pre : W = φ.source ∩ φ ⁻¹' Metric.ball 0 1 := by
    ext x; constructor
    · rintro ⟨q, hq, rfl⟩
      have hq' := hsub_target q.val q.property
      have hq_pos : 0 < q.val.2 := hB₀_pos q.val q.property
      have hemb_src : emb q ∈ e₀.source := e₀.map_target hq'
      refine ⟨⟨⟨hemb_src, ?_⟩, trivial⟩, ?_⟩
      · simp [emb, e₀.right_inv hq', hq_pos]
      · obtain ⟨t, ht, hteq⟩ := hq
        change aff (eFin.symm ((e₀ (emb q)).1, (e₀ (emb q)).2.val)) ∈ Metric.ball 0 1
        have hpair : ((e₀ (emb q)).1, (e₀ (emb q)).2.val) = q.val := by
          simp [emb, e₀.right_inv hq']
        rw [hpair, ← hteq, eFin.symm_apply_apply]
        rw [Metric.mem_ball, dist_zero_right]
        rw [Metric.mem_ball, dist_eq_norm] at ht
        change ‖δ⁻¹ • (t - t₀)‖ < 1
        rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hδ.le)]
        rwa [inv_mul_lt_one₀ hδ]
    · rintro ⟨⟨⟨hx_src, hx_pos⟩, _⟩, hx_ball⟩
      let p : (Fin n → ℝ) × ℝ := ((e₀ x).1, (e₀ x).2.val)
      let t : Fin (n + 1) → ℝ := eFin.symm p
      have ht_ball : t ∈ Metric.ball t₀ δ := by
        rw [Metric.mem_ball, dist_eq_norm]
        have hx_ball' : aff (eFin.symm p) ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := hx_ball
        rw [Metric.mem_ball, dist_zero_right] at hx_ball'
        change ‖δ⁻¹ • (t - t₀)‖ < 1 at hx_ball'
        rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hδ.le)] at hx_ball'
        rwa [inv_mul_lt_one₀ hδ] at hx_ball'
      have hp_img : p ∈ Subtype.val '' W₁ := by
        have : eFin t ∈ Subtype.val '' W₁ := hball_sub ht_ball
        simpa [t] using this
      obtain ⟨q, hqW₁, hq_eq⟩ := hp_img
      refine ⟨q, ⟨t, ht_ball, by simpa [t] using hq_eq.symm⟩, ?_⟩
      have hq' := hsub_target q.val q.property
      change e₀.symm (q.val.1, ⟨_, _⟩) = x
      have hpair : (q.val.1, (⟨q.val.2, (hsub_pos q.val q.property).le⟩ : Ici (0 : ℝ))) = e₀ x :=
        Prod.ext (congrArg (Prod.fst : (Fin n → ℝ) × ℝ → _) hq_eq)
          (Subtype.ext (congrArg (Prod.snd : (Fin n → ℝ) × ℝ → _) hq_eq))
      rw [hpair, e₀.left_inv hx_src]
  refine ⟨n, W, φ, ?_, ?_, ?_, ?_⟩
  · rw [hW_eq_pre]
    exact φ.continuousOn.isOpen_inter_preimage φ.open_source Metric.isOpen_ball
  · rw [hW_eq_pre]; exact inter_subset_left
  · rw [hW_eq_pre]
    ext s; constructor
    · rintro ⟨x, ⟨_, hxb⟩, rfl⟩; exact hxb
    · intro hs
      let t : Fin (n + 1) → ℝ := aff.symm s
      have ht_ball : t ∈ Metric.ball t₀ δ := by
        rw [Metric.mem_ball, dist_eq_norm]
        rw [Metric.mem_ball, dist_zero_right] at hs
        change ‖(δ • s + t₀) - t₀‖ < δ
        rw [add_sub_cancel_right, norm_smul, Real.norm_of_nonneg hδ.le]
        exact (mul_lt_iff_lt_one_right hδ).mpr hs
      have hp_img : eFin t ∈ Subtype.val '' W₁ := hball_sub ht_ball
      obtain ⟨q, _, hq_eq⟩ := hp_img
      have hq_tgt := hsub_target q.val q.property
      have hq_pos : 0 < q.val.2 := hB₀_pos q.val q.property
      have hemb_src : emb q ∈ φ.source :=
        ⟨⟨e₀.map_target hq_tgt, by simp [emb, e₀.right_inv hq_tgt, hq_pos]⟩, trivial⟩
      have hφ_eq : φ (emb q) = s := by
        change aff (eFin.symm ((e₀ (emb q)).1, (e₀ (emb q)).2.val)) = s
        have h1 : e₀ (emb q) = (q.val.1, ⟨q.val.2, (hsub_pos q.val q.property).le⟩) :=
          e₀.right_inv hq_tgt
        have hpair : ((e₀ (emb q)).1, (e₀ (emb q)).2.val) = eFin t := by
          rw [h1]; exact hq_eq
        rw [hpair, eFin.symm_apply_apply]
        exact aff.apply_symm_apply s
      exact ⟨emb q, ⟨hemb_src, by change φ (emb q) ∈ Metric.ball 0 1; rw [hφ_eq]; exact hs⟩, hφ_eq⟩
  · intro K hKW hKc
    rw [← isOpen_compl_iff]
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨v, hvV, hzv⟩ := mem_sUnion.mp (hVcov.symm ▸ mem_univ z)
    by_cases hvs : (⟨v, hvV⟩ : ι) ∈ S₀
    · have : T2Space v := hVt2 v hvV
      have hKv : K ⊆ v := fun x hxK ↦ by
        obtain ⟨q, hq, rfl⟩ := hKW hxK
        have hqW₁ : q ∈ W₁ := by
          obtain ⟨t, ht, hteq⟩ := hq
          have : eFin t ∈ Subtype.val '' W₁ := hball_sub ht
          rw [hteq] at this
          obtain ⟨q', hq'W₁, hq'eq⟩ := this
          have : q' = q := Subtype.ext hq'eq
          exact this ▸ hq'W₁
        exact mem_iInter₂.mp hqW₁.2 ⟨v, hvV⟩ hvs
      have hclosed_in_v : IsClosed (Subtype.val ⁻¹' K : Set v) := by
        have hEq : (Subtype.val : v → X) '' (Subtype.val ⁻¹' K) = K := by
          ext x
          constructor
          · rintro ⟨y, hy, rfl⟩; exact hy
          · intro hx; exact ⟨⟨x, hKv hx⟩, hx, rfl⟩
        exact (IsEmbedding.subtypeVal.isCompact_iff.mpr (hEq.symm ▸ hKc)).isClosed
      have hopen_diff : IsOpen (v \ K) := by
        have := (hVo v hvV).isOpenMap_subtypeVal _ hclosed_in_v.isOpen_compl
        convert this using 1
        ext x; constructor
        · rintro ⟨hxv, hxK⟩; exact ⟨⟨x, hxv⟩, hxK, rfl⟩
        · rintro ⟨⟨x, hxv⟩, hxK, rfl⟩; exact ⟨hxv, hxK⟩
      exact ⟨v \ K, fun x hx ↦ hx.2, hopen_diff, hzv, hz⟩
    · refine ⟨v, ?_, hVo v hvV, hzv⟩
      intro x hxV hxK
      obtain ⟨q, hq, rfl⟩ := hKW hxK
      have hqW₁ : q ∈ W₁ := by
        obtain ⟨t, ht, hteq⟩ := hq
        have : eFin t ∈ Subtype.val '' W₁ := hball_sub ht
        rw [hteq] at this
        obtain ⟨q', hq'W₁, hq'eq⟩ := this
        have : q' = q := Subtype.ext hq'eq
        exact this ▸ hq'W₁
      exact hvs (hno_other q hqW₁ ⟨v, hvV⟩ hxV)

/-- A non-discrete metacompact locally Euclidean (possibly with boundary) space admits a
nonconstant continuous real function, so it is not strongly connected. -/
theorem discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_stronglyConnected
    [MetacompactSpace X] (hM : LocalModels.Variable true X) [hSC : StronglyConnectedSpace X] :
    DiscreteTopology X := by
  classical
  by_contra hnd
  obtain ⟨n, W, φ, hWo, hWsub, hWimg, hKclosed⟩ :=
    exists_euclidean_patch_compact_isClosed hM hnd
  let K : Set X := φ.symm '' Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)
  have hKsubW : K ⊆ W := by
    rintro _ ⟨t, ht, rfl⟩
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq, φ.left_inv (hWsub hwW)]
    exact hwW
  have hKc : IsCompact K := by
    refine (isCompact_closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)).image_of_continuousOn ?_
    refine φ.continuousOn_symm.mono ?_
    intro t ht
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq]
    exact φ.map_source (hWsub hwW)
  have hKcl : IsClosed K := hKclosed K hKsubW hKc
  let f : X → ℝ := fun x ↦ if x ∈ W then max 0 (1 / 2 - ‖φ x‖) else 0
  have hf_cont : Continuous f := by
    rw [← continuousOn_univ]
    have hcov : (univ : Set X) = W ∪ Kᶜ := by
      ext x; simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
      exact (em (x ∈ K)).imp (fun hx ↦ hKsubW hx) id
    rw [hcov]
    refine ContinuousOn.union_of_isOpen ?_ ?_ hWo hKcl.isOpen_compl
    · refine ((continuousOn_const (c := (0 : ℝ))).sup
        ((continuousOn_const (c := (1 / 2 : ℝ))).sub (φ.continuousOn.mono hWsub).norm)).congr
        fun x hx ↦ ?_
      simp [f, hx]
    · refine (continuousOn_const (c := (0 : ℝ))).congr fun x hx ↦ ?_
      by_cases hxW : x ∈ W
      · simp only [f, ite_eq_left hxW, max_eq_left_iff]
        have hnot : φ x ∉ Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2) := fun hb ↦
          hx ⟨φ x, hb, φ.left_inv (hWsub hxW)⟩
        rw [Metric.mem_closedBall, dist_zero_right] at hnot
        linarith
      · simp [f, hxW]
  let c := φ.symm 0
  let p := φ.symm (fun _ ↦ 3 / 4)
  have hcW : c ∈ W := hKsubW ⟨0, by simp, rfl⟩
  have hp_ball : (fun _ : Fin (n + 1) ↦ (3 / 4 : ℝ)) ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
    rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro _; norm_num
  have hpW : p ∈ W := by
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ hp_ball
    change φ.symm _ ∈ W
    rw [← hweq, φ.left_inv (hWsub hwW)]; exact hwW
  have hfc : f c = 1 / 2 := by
    have hφc : φ c = 0 := φ.right_inv (by
      obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ (Metric.mem_ball_self zero_lt_one)
      rw [← hweq]; exact φ.map_source (hWsub hwW))
    simp [f, hcW, hφc]
  have hfp : f p = 0 := by
    have hφp : φ p = (fun _ ↦ 3 / 4) := φ.right_inv (by
      obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ hp_ball
      rw [← hweq]; exact φ.map_source (hWsub hwW))
    have hnorm : (3 / 4 : ℝ) ≤ ‖(fun _ : Fin (n + 1) ↦ (3 / 4 : ℝ))‖ := by
      have := norm_le_pi_norm (fun _ : Fin (n + 1) ↦ (3 / 4 : ℝ)) 0
      simp only [Real.norm_eq_abs, abs_of_pos (show (0 : ℝ) < 3 / 4 by norm_num)] at this
      exact this
    simp only [f, ite_eq_left hpW, hφp, max_eq_left_iff]
    linarith
  have heq := hSC.apply_eq_apply ⟨f, hf_cont⟩ c p
  change f c = f p at heq
  linarith

/-- A metacompact locally Euclidean (possibly with boundary) basically disconnected space
is discrete. -/
theorem discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_basicallyDisconnected
    [MetacompactSpace X] (hM : LocalModels.Variable true X) [hBD : BasicallyDisconnectedSpace X] :
    DiscreteTopology X := by
  classical
  by_contra hnd
  obtain ⟨n, W, φ, hWo, hWsub, hWimg, hKclosed⟩ :=
    exists_euclidean_patch_compact_isClosed hM hnd
  let K : Set X := φ.symm '' Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)
  have hKsubW : K ⊆ W := by
    rintro _ ⟨t, ht, rfl⟩
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq, φ.left_inv (hWsub hwW)]; exact hwW
  have hKc : IsCompact K := by
    refine (isCompact_closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)).image_of_continuousOn ?_
    refine φ.continuousOn_symm.mono ?_
    intro t ht
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq]; exact φ.map_source (hWsub hwW)
  have hKcl : IsClosed K := hKclosed K hKsubW hKc
  let f : X → ℝ := fun x ↦ if x ∈ W then max 0 (1 / 2 - ‖φ x‖) else 0
  have hf_cont : Continuous f := by
    rw [← continuousOn_univ]
    have hcov : (univ : Set X) = W ∪ Kᶜ := by
      ext x; simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
      exact (em (x ∈ K)).imp (fun hx ↦ hKsubW hx) id
    rw [hcov]
    refine ContinuousOn.union_of_isOpen ?_ ?_ hWo hKcl.isOpen_compl
    · exact ((continuousOn_const (c := (0 : ℝ))).sup
        ((continuousOn_const (c := (1 / 2 : ℝ))).sub (φ.continuousOn.mono hWsub).norm)).congr
        fun x hx ↦ by simp [f, hx]
    · refine (continuousOn_const (c := (0 : ℝ))).congr fun x hx ↦ ?_
      by_cases hxW : x ∈ W
      · simp only [f, ite_eq_left hxW, max_eq_left_iff]
        have hnot : φ x ∉ Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2) := fun hb ↦
          hx ⟨φ x, hb, φ.left_inv (hWsub hxW)⟩
        rw [Metric.mem_closedBall, dist_zero_right] at hnot
        linarith
      · simp [f, hxW]
  let U : Set X := {x | f x ≠ 0}
  have hUcoz : IsCozero U := ⟨f, hf_cont, by ext x; simp [U]⟩
  have hclU_open : IsOpen (closure U) := hBD.out U hUcoz
  have hUK : U ⊆ K := by
    intro x hx
    change f x ≠ 0 at hx
    by_cases hxW : x ∈ W
    · simp only [f, ite_eq_left hxW] at hx
      have hlt : ‖φ x‖ < 1 / 2 := by
        by_contra hge; push Not at hge
        have : max 0 (1 / 2 - ‖φ x‖) = 0 := max_eq_left (by linarith)
        exact hx this
      refine ⟨φ x, by rw [Metric.mem_closedBall, dist_zero_right]; linarith,
        φ.left_inv (hWsub hxW)⟩
    · simp [f, hxW] at hx
  have hclU_sub_K : closure U ⊆ K := closure_minimal hUK hKcl
  let q : Fin (n + 1) → ℝ := fun _ ↦ 1 / 2
  have hq_ball : q ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
    rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro _; norm_num
  have hq_tgt : q ∈ φ.target := by
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ hq_ball
    rw [← hweq]; exact φ.map_source (hWsub hwW)
  have hq_norm : ‖q‖ = 1 / 2 := by
    apply le_antisymm
    · rw [pi_norm_le_iff_of_nonneg (by norm_num)]; intro _; norm_num
    · simp [q]
  have hq_clU : φ.symm q ∈ closure U := by
    have h0 : Tendsto (fun m : ℕ ↦ (1 : ℝ) / ((m : ℝ) + 3)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop
        (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have h1 : Tendsto (fun m : ℕ ↦ (1 - 1 / ((m : ℝ) + 3)) • q) atTop (𝓝 q) := by
      have hsub : Tendsto (fun m : ℕ ↦ (1 : ℝ) - 1 / ((m : ℝ) + 3)) atTop (𝓝 (1 - 0)) :=
        tendsto_const_nhds.sub h0
      simpa using hsub.smul_const q
    have htend : Tendsto (fun m : ℕ ↦ φ.symm ((1 - 1 / ((m : ℝ) + 3)) • q)) atTop (𝓝 (φ.symm q)) :=
      (φ.continuousOn_symm.continuousAt (φ.open_target.mem_nhds hq_tgt)).tendsto.comp h1
    refine mem_closure_of_tendsto htend (Eventually.of_forall fun m ↦ ?_)
    have hs_pos : 0 < 1 - 1 / ((m : ℝ) + 3) := by
      have : (1 : ℝ) / ((m : ℝ) + 3) < 1 := by rw [div_lt_one (by positivity)]; linarith
      linarith
    have hs_lt : 1 - 1 / ((m : ℝ) + 3) < 1 := by
      have : (0 : ℝ) < 1 / ((m : ℝ) + 3) := by positivity
      linarith
    have hsm_norm : ‖(1 - 1 / ((m : ℝ) + 3)) • q‖ < 1 / 2 := by
      rw [norm_smul, Real.norm_of_nonneg hs_pos.le, hq_norm]; nlinarith
    have hsm_W : φ.symm ((1 - 1 / ((m : ℝ) + 3)) • q) ∈ W := hKsubW ⟨_, by
      rw [Metric.mem_closedBall, dist_zero_right]; linarith, rfl⟩
    have hsm_tgt : (1 - 1 / ((m : ℝ) + 3)) • q ∈ φ.target := by
      have hmb : (1 - 1 / ((m : ℝ) + 3)) • q ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
        rw [Metric.mem_ball, dist_zero_right]; linarith
      rw [← hWimg] at hmb
      obtain ⟨w, hwW, hweq⟩ := hmb
      rw [← hweq]; exact φ.map_source (hWsub hwW)
    change f _ ≠ 0
    simp only [f, ite_eq_left hsm_W, φ.right_inv hsm_tgt]
    have : 0 < max 0 (1 / 2 - ‖(1 - 1 / ((m : ℝ) + 3)) • q‖) :=
      lt_max_of_lt_right (by linarith)
    exact ne_of_gt this
  have htend_out : Tendsto (fun m : ℕ ↦ (1 + 1 / ((m : ℝ) + 3)) • q) atTop (𝓝 q) := by
    have h0 : Tendsto (fun m : ℕ ↦ (1 : ℝ) / ((m : ℝ) + 3)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop
        (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have hadd : Tendsto (fun m : ℕ ↦ (1 : ℝ) + 1 / ((m : ℝ) + 3)) atTop (𝓝 (1 + 0)) :=
      tendsto_const_nhds.add h0
    simpa using hadd.smul_const q
  have hmem_ev := (htend_out.eventually
    ((φ.continuousOn_symm.continuousAt (φ.open_target.mem_nhds hq_tgt)).preimage_mem_nhds
      (hclU_open.mem_nhds hq_clU))).and
    (htend_out.eventually (Metric.isOpen_ball.mem_nhds hq_ball))
  obtain ⟨m, hmcl, hmb⟩ := hmem_ev.exists
  have hmK : φ.symm ((1 + 1 / ((m : ℝ) + 3)) • q) ∈ K := hclU_sub_K hmcl
  obtain ⟨t, htcb, hteq⟩ := hmK
  have hmt : (1 + 1 / ((m : ℝ) + 3)) • q ∈ φ.target := by
    have hmb' : (1 + 1 / ((m : ℝ) + 3)) • q ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := hmb
    rw [← hWimg] at hmb'
    obtain ⟨w, hwW, hweq⟩ := hmb'
    rw [← hweq]; exact φ.map_source (hWsub hwW)
  have htt : t ∈ φ.target := by
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ (by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at htcb; linarith : t ∈ Metric.ball 0 1)
    rw [← hweq]; exact φ.map_source (hWsub hwW)
  have hteq' : t = (1 + 1 / ((m : ℝ) + 3)) • q := φ.symm.injOn htt hmt hteq
  rw [hteq', Metric.mem_closedBall, dist_zero_right, norm_smul,
    Real.norm_of_nonneg (by positivity), hq_norm] at htcb
  have : (0 : ℝ) < 1 / ((m : ℝ) + 3) := by positivity
  linarith

/-- A metacompact locally Euclidean (possibly with boundary) F-space is discrete. -/
theorem discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_fSpace
    [MetacompactSpace X] (hM : LocalModels.Variable true X) [hF : FSpace X] :
    DiscreteTopology X := by
  classical
  by_contra hnd
  obtain ⟨n, W, φ, hWo, hWsub, hWimg, hKclosed⟩ :=
    exists_euclidean_patch_compact_isClosed hM hnd
  let K : Set X := φ.symm '' Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)
  have hKsubW : K ⊆ W := by
    rintro _ ⟨t, ht, rfl⟩
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq, φ.left_inv (hWsub hwW)]; exact hwW
  have hKc : IsCompact K := by
    refine (isCompact_closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)).image_of_continuousOn ?_
    refine φ.continuousOn_symm.mono ?_
    intro t ht
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq]; exact φ.map_source (hWsub hwW)
  have hKcl : IsClosed K := hKclosed K hKsubW hKc
  let mkBump (g : (Fin (n + 1) → ℝ) → ℝ) (hg : Continuous g) : C(X, ℝ) :=
    ⟨fun x ↦ if x ∈ W then g (φ x) * max 0 (1 / 2 - ‖φ x‖) else 0, by
      rw [← continuousOn_univ]
      have hcov : (univ : Set X) = W ∪ Kᶜ := by
        ext x; simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
        exact (em (x ∈ K)).imp (fun hx ↦ hKsubW hx) id
      rw [hcov]
      refine ContinuousOn.union_of_isOpen ?_ ?_ hWo hKcl.isOpen_compl
      · exact ((hg.comp_continuousOn (φ.continuousOn.mono hWsub)).mul
          ((continuousOn_const (c := (0 : ℝ))).sup
            ((continuousOn_const (c := (1 / 2 : ℝ))).sub (φ.continuousOn.mono hWsub).norm))).congr
            fun x hx ↦ by simp [hx]
      · refine (continuousOn_const (c := (0 : ℝ))).congr fun x hx ↦ ?_
        by_cases hxW : x ∈ W
        · simp only [ite_eq_left hxW]
          have hnot : φ x ∉ Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2) := fun hb ↦
            hx ⟨φ x, hb, φ.left_inv (hWsub hxW)⟩
          rw [Metric.mem_closedBall, dist_zero_right] at hnot
          have : max 0 (1 / 2 - ‖φ x‖) = 0 := max_eq_left (by linarith)
          simp only [this, mul_zero]
        · simp [hxW]⟩
  let f₁ := mkBump (fun t ↦ max 0 (t 0)) (by fun_prop)
  let f₂ := mkBump (fun t ↦ max 0 (-t 0)) (by fun_prop)
  have hdisj : Disjoint {x | f₁ x ≠ 0} {x | f₂ x ≠ 0} := by
    rw [Set.disjoint_left]
    intro x h1 h2
    change f₁ x ≠ 0 at h1; change f₂ x ≠ 0 at h2
    by_cases hxW : x ∈ W
    · simp only [f₁, f₂, mkBump, ContinuousMap.coe_mk, ite_eq_left hxW, mul_ne_zero_iff] at h1 h2
      have hp1 : 0 < φ x 0 := by
        by_contra hle; push Not at hle; exact h1.1 (max_eq_left hle)
      have hp2 : φ x 0 < 0 := by
        by_contra hge; push Not at hge; exact h2.1 (max_eq_left (by linarith))
      linarith
    · simp [f₁, mkBump, hxW] at h1
  have h0_tgt : (0 : Fin (n + 1) → ℝ) ∈ φ.target := by
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ (Metric.mem_ball_self zero_lt_one)
    rw [← hweq]; exact φ.map_source (hWsub hwW)
  have hc_mem : ∀ s : ℝ, s ≠ 0 →
      let t : Fin (n + 1) → ℝ := fun _ ↦ s
      Tendsto (fun m : ℕ ↦ φ.symm ((1 / ((m : ℝ) + 4)) • t)) atTop (𝓝 (φ.symm 0)) := by
    intro s _ t
    have h0 : Tendsto (fun m : ℕ ↦ (1 : ℝ) / ((m : ℝ) + 4)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop
        (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have ht : Tendsto (fun m : ℕ ↦ (1 / ((m : ℝ) + 4)) • t) atTop (𝓝 0) := by
      simpa using h0.smul_const t
    exact (φ.continuousOn_symm.continuousAt (φ.open_target.mem_nhds h0_tgt)).tendsto.comp ht
  have hcl1 : φ.symm 0 ∈ closure {x | f₁ x ≠ 0} := by
    refine mem_closure_of_tendsto (hc_mem 1 one_ne_zero) (Eventually.of_forall fun m ↦ ?_)
    let v : Fin (n + 1) → ℝ := (1 / ((m : ℝ) + 4)) • (fun _ ↦ (1 : ℝ))
    have hnorm : ‖v‖ < 1 / 2 := by
      rw [pi_norm_lt_iff (by norm_num)]; intro i
      change |1 / ((m : ℝ) + 4) * 1| < 1 / 2
      rw [mul_one, abs_of_pos (by positivity)]
      rw [div_lt_div_iff₀ (by positivity) (by norm_num)]; linarith
    have hv_tgt : v ∈ φ.target := by
      obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ (by
        rw [Metric.mem_ball, dist_zero_right]; linarith : v ∈ Metric.ball 0 1)
      rw [← hweq]; exact φ.map_source (hWsub hwW)
    have hv_W : φ.symm v ∈ W :=
      hKsubW ⟨v, by rw [Metric.mem_closedBall, dist_zero_right]; linarith, rfl⟩
    change f₁ (φ.symm v) ≠ 0
    simp only [f₁, mkBump, ContinuousMap.coe_mk, ite_eq_left hv_W, φ.right_inv hv_tgt]
    refine mul_ne_zero (ne_of_gt (lt_max_of_lt_right ?_))
      (ne_of_gt (lt_max_of_lt_right (by linarith)))
    change 0 < 1 / ((m : ℝ) + 4) * 1; positivity
  have hcl2 : φ.symm 0 ∈ closure {x | f₂ x ≠ 0} := by
    refine mem_closure_of_tendsto (hc_mem (-1) (by norm_num)) (Eventually.of_forall fun m ↦ ?_)
    let v : Fin (n + 1) → ℝ := (1 / ((m : ℝ) + 4)) • (fun _ ↦ (-1 : ℝ))
    have hnorm : ‖v‖ < 1 / 2 := by
      rw [pi_norm_lt_iff (by norm_num)]; intro i
      change |1 / ((m : ℝ) + 4) * (-1)| < 1 / 2
      rw [mul_neg_one, abs_neg, abs_of_pos (by positivity)]
      rw [div_lt_div_iff₀ (by positivity) (by norm_num)]; linarith
    have hv_tgt : v ∈ φ.target := by
      obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ (by
        rw [Metric.mem_ball, dist_zero_right]; linarith : v ∈ Metric.ball 0 1)
      rw [← hweq]; exact φ.map_source (hWsub hwW)
    have hv_W : φ.symm v ∈ W :=
      hKsubW ⟨v, by rw [Metric.mem_closedBall, dist_zero_right]; linarith, rfl⟩
    change f₂ (φ.symm v) ≠ 0
    simp only [f₂, mkBump, ContinuousMap.coe_mk, ite_eq_left hv_W, φ.right_inv hv_tgt]
    refine mul_ne_zero (ne_of_gt (lt_max_of_lt_right ?_))
      (ne_of_gt (lt_max_of_lt_right (by linarith)))
    change 0 < -(1 / ((m : ℝ) + 4) * (-1)); ring_nf; positivity
  exact Set.disjoint_left.mp (hF.out f₁ f₂ hdisj) hcl1 hcl2

/-- A metacompact locally Euclidean (possibly with boundary) strongly zero-dimensional
space is discrete. -/
theorem discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_stronglyZeroDimensional
    [MetacompactSpace X] (hM : LocalModels.Variable true X)
    [hSZ : StronglyZeroDimensionalSpace X] : DiscreteTopology X := by
  classical
  by_contra hnd
  obtain ⟨n, W, φ, hWo, hWsub, hWimg, hKclosed⟩ :=
    exists_euclidean_patch_compact_isClosed hM hnd
  let K : Set X := φ.symm '' Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)
  have hKsubW : K ⊆ W := by
    rintro _ ⟨t, ht, rfl⟩
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq, φ.left_inv (hWsub hwW)]; exact hwW
  have hKc : IsCompact K := by
    refine (isCompact_closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)).image_of_continuousOn ?_
    refine φ.continuousOn_symm.mono ?_
    intro t ht
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq]; exact φ.map_source (hWsub hwW)
  have hKcl : IsClosed K := hKclosed K hKsubW hKc
  let A : Set X := {φ.symm 0}
  let B : Set X := φ.symm '' Metric.sphere (0 : Fin (n + 1) → ℝ) (1 / 2)
  have hAz : ZeroSets.IsZeroSet A := by
    let f : X → ℝ := fun x ↦ if x ∈ W then min (1 / 2) ‖φ x‖ else 1 / 2
    have hfc : Continuous f := by
      rw [← continuousOn_univ]
      have hcov : (univ : Set X) = W ∪ Kᶜ := by
        ext x; simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
        exact (em (x ∈ K)).imp (fun hx ↦ hKsubW hx) id
      rw [hcov]
      refine ContinuousOn.union_of_isOpen ?_ ?_ hWo hKcl.isOpen_compl
      · exact ((continuousOn_const (c := (1 / 2 : ℝ))).inf (φ.continuousOn.mono hWsub).norm).congr
          fun x hx ↦ by simp [f, hx]
      · refine (continuousOn_const (c := (1 / 2 : ℝ))).congr fun x hx ↦ ?_
        by_cases hxW : x ∈ W
        · simp only [f, ite_eq_left hxW, min_eq_left_iff]
          have hnot : φ x ∉ Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2) := fun hb ↦
            hx ⟨φ x, hb, φ.left_inv (hWsub hxW)⟩
          rw [Metric.mem_closedBall, dist_zero_right] at hnot; linarith
        · simp [f, hxW]
    refine ⟨f, hfc, ?_⟩
    ext x
    constructor
    · intro hx
      change f x = 0 at hx
      by_cases hxW : x ∈ W
      · simp only [f, ite_eq_left hxW] at hx
        have hzero : ‖φ x‖ = 0 := by
          rcases min_cases (1 / 2 : ℝ) ‖φ x‖ with ⟨heq, _⟩ | ⟨heq, _⟩
          · linarith
          · linarith
        rw [norm_eq_zero] at hzero
        exact mem_singleton_iff.mpr (by rw [← hzero, φ.left_inv (hWsub hxW)])
      · simp [f, hxW] at hx
    · rintro rfl
      have h0W : φ.symm 0 ∈ W := hKsubW ⟨0, by simp, rfl⟩
      have h0tgt : (0 : Fin (n + 1) → ℝ) ∈ φ.target := by
        obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ (Metric.mem_ball_self zero_lt_one)
        rw [← hweq]; exact φ.map_source (hWsub hwW)
      change f (φ.symm 0) = 0
      simp [f, h0W, φ.right_inv h0tgt]
  have hBz : ZeroSets.IsZeroSet B := by
    let K3 : Set X := φ.symm '' Metric.closedBall (0 : Fin (n + 1) → ℝ) (3 / 4)
    have hK3subW : K3 ⊆ W := by
      rintro _ ⟨t, ht, rfl⟩
      have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
        rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
      obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
      rw [← hweq, φ.left_inv (hWsub hwW)]; exact hwW
    have hK3c : IsCompact K3 := by
      refine (isCompact_closedBall (0 : Fin (n + 1) → ℝ) (3 / 4)).image_of_continuousOn ?_
      refine φ.continuousOn_symm.mono ?_
      intro t ht
      have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
        rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
      obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
      rw [← hweq]; exact φ.map_source (hWsub hwW)
    have hK3cl : IsClosed K3 := hKclosed K3 hK3subW hK3c
    let f : X → ℝ := fun x ↦ if x ∈ W then min (1 / 4) |‖φ x‖ - 1 / 2| else 1 / 4
    have hfc : Continuous f := by
      rw [← continuousOn_univ]
      have hcov : (univ : Set X) = W ∪ K3ᶜ := by
        ext x; simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
        exact (em (x ∈ K3)).imp (fun hx ↦ hK3subW hx) id
      rw [hcov]
      refine ContinuousOn.union_of_isOpen ?_ ?_ hWo hK3cl.isOpen_compl
      · exact ((continuousOn_const (c := (1 / 4 : ℝ))).inf
          (((φ.continuousOn.mono hWsub).norm.sub
            (continuousOn_const (c := (1 / 2 : ℝ)))).abs)).congr
          fun x hx ↦ by simp [f, hx]
      · refine (continuousOn_const (c := (1 / 4 : ℝ))).congr fun x hx ↦ ?_
        by_cases hxW : x ∈ W
        · simp only [f, ite_eq_left hxW, min_eq_left_iff]
          have hnot : φ x ∉ Metric.closedBall (0 : Fin (n + 1) → ℝ) (3 / 4) := fun hb ↦
            hx ⟨φ x, hb, φ.left_inv (hWsub hxW)⟩
          rw [Metric.mem_closedBall, dist_zero_right] at hnot
          have := le_abs_self (‖φ x‖ - 1 / 2)
          linarith
        · simp [f, hxW]
    refine ⟨f, hfc, ?_⟩
    ext x
    constructor
    · intro hx
      change f x = 0 at hx
      by_cases hxW : x ∈ W
      · simp only [f, ite_eq_left hxW] at hx
        have hzero : |‖φ x‖ - 1 / 2| = 0 := by
          rcases min_cases (1 / 4 : ℝ) |‖φ x‖ - 1 / 2| with ⟨heq, _⟩ | ⟨heq, _⟩
          · linarith
          · linarith
        rw [abs_eq_zero] at hzero
        exact ⟨φ x, by rw [Metric.mem_sphere, dist_zero_right]; linarith,
          φ.left_inv (hWsub hxW)⟩
      · simp [f, hxW] at hx
    · rintro ⟨t, ht, rfl⟩
      have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
        rw [Metric.mem_ball]; rw [Metric.mem_sphere] at ht; linarith
      have ht_tgt : t ∈ φ.target := by
        obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
        rw [← hweq]; exact φ.map_source (hWsub hwW)
      have htW : φ.symm t ∈ W := hKsubW ⟨t, Metric.sphere_subset_closedBall ht, rfl⟩
      change f (φ.symm t) = 0
      simp only [f, ite_eq_left htW, φ.right_inv ht_tgt]
      rw [Metric.mem_sphere, dist_zero_right] at ht
      simp [ht]
  have hAB : Disjoint A B := by
    rw [Set.disjoint_left]
    rintro _ rfl ⟨t, ht, hteq⟩
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_sphere] at ht; linarith
    have ht_tgt : t ∈ φ.target := by
      obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
      rw [← hweq]; exact φ.map_source (hWsub hwW)
    have h0_tgt : (0 : Fin (n + 1) → ℝ) ∈ φ.target := by
      obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ (Metric.mem_ball_self zero_lt_one)
      rw [← hweq]; exact φ.map_source (hWsub hwW)
    have ht0 : t = 0 := φ.symm.injOn ht_tgt h0_tgt hteq
    rw [ht0, Metric.mem_sphere, dist_self] at ht
    linarith
  obtain ⟨U, hUcl, hAU, hBU⟩ := hSZ.out A B hAz hBz hAB
  have hcb_tgt : ∀ t ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) (1 / 2), t ∈ φ.target := by
    intro t ht
    have ht1 : t ∈ Metric.ball (0 : Fin (n + 1) → ℝ) 1 := by
      rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith
    obtain ⟨w, hwW, hweq⟩ := hWimg.symm ▸ ht1
    rw [← hweq]; exact φ.map_source (hWsub hwW)
  have hconn : IsConnected (K) :=
    ((convex_closedBall (0 : Fin (n + 1) → ℝ) (1 / 2)).isConnected
      ⟨0, by simp⟩).image _ (φ.continuousOn_symm.mono hcb_tgt)
  let q : Fin (n + 1) → ℝ := fun _ ↦ 1 / 2
  have hq_sp : q ∈ Metric.sphere (0 : Fin (n + 1) → ℝ) (1 / 2) := by
    rw [Metric.mem_sphere, dist_zero_right]
    apply le_antisymm
    · rw [pi_norm_le_iff_of_nonneg (by norm_num)]; intro _; norm_num
    · simp [q]
  have hqB : φ.symm q ∈ B := ⟨q, hq_sp, rfl⟩
  have hqK : φ.symm q ∈ K := ⟨q, Metric.sphere_subset_closedBall hq_sp, rfl⟩
  have h0K : φ.symm 0 ∈ K := ⟨0, by simp, rfl⟩
  obtain ⟨z, _, hzU, hznU⟩ := hconn.isPreconnected U Uᶜ hUcl.isOpen hUcl.isClosed.isOpen_compl
    (fun z _ ↦ em (z ∈ U)) ⟨φ.symm 0, h0K, hAU rfl⟩ ⟨φ.symm q, hqK, hBU hqB⟩
  exact hznU hzU

/-! ### 6. Fixed-dimension half-space manifolds with countable dispersion sets -/

set_option linter.longDeclaration false in
/-- A non-discrete fixed-dimension locally Euclidean (possibly with boundary) space with
a countable dispersion set has dimension `1`, i.e., is locally homeomorphic to `[0, ∞)`. -/
theorem locallyHalfLine_of_countableDispersion_of_not_discrete_of_fixedHalf
    [hD : HasCountableDispersionSet X] (hM : LocalModels.Fixed true X)
    (hnd : ¬DiscreteTopology X) : LocalModels.Charts X (Ici (0 : ℝ)) := by
  obtain ⟨n, hn⟩ := hM.out
  cases n with
  | zero =>
    exfalso
    apply hnd
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    obtain ⟨e, hx⟩ := show LocalModels.At x (Fin 0 → ℝ) from hn x
    have hsing : e.source = {x} := by
      ext y; constructor
      · intro hy; exact e.injOn hy hx (Subsingleton.elim _ _)
      · rintro rfl; exact hx
    exact hsing ▸ e.open_source
  | succ k =>
    cases k with
    | zero =>
      refine ⟨fun x ↦ ?_⟩
      obtain ⟨e, hx⟩ := show LocalModels.At x ((Fin 0 → ℝ) × Ici (0 : ℝ)) from hn x
      let h : ((Fin 0 → ℝ) × Ici (0 : ℝ)) ≃ₜ Ici (0 : ℝ) :=
        { toFun := Prod.snd
          invFun := fun y ↦ (Fin.elim0, y)
          left_inv := fun ⟨f, _⟩ ↦ Prod.ext (funext fun i ↦ i.elim0) rfl
          right_inv := fun _ ↦ rfl
          continuous_toFun := continuous_snd
          continuous_invFun := continuous_const.prodMk continuous_id }
      exact LocalModels.At.change (show LocalModels.At x ((Fin 0 → ℝ) × Ici (0 : ℝ)) from ⟨e, hx⟩) h
    | succ m =>
      exfalso
      obtain ⟨D, hDc, hDt⟩ := hD.exists_set
      cases isEmpty_or_nonempty X with
      | inl _ => exact hnd inferInstance
      | inr hne =>
        obtain ⟨e, hx⟩ := show LocalModels.At hne.some ((Fin (m + 1) → ℝ) × Ici (0 : ℝ)) from
          hn hne.some
        have hy : e hne.some ∈ e.target := e.map_source hx
        obtain ⟨r₀, hr₀, hball₀⟩ := Metric.isOpen_iff.mp e.open_target (e hne.some) hy
        let c₀ : (Fin (m + 1) → ℝ) × ℝ := ((e hne.some).1, (e hne.some).2.val + r₀ / 2)
        let ε : ℝ := r₀ / 4
        have hε : 0 < ε := by dsimp [ε]; linarith
        have hsub_pos : ∀ p : (Fin (m + 1) → ℝ) × ℝ, dist p c₀ < ε → 0 < p.2 := fun p hp ↦ by
          have h2 : |p.2 - c₀.2| < ε := lt_of_le_of_lt (le_max_right _ _) hp
          have := (abs_lt.mp h2).1
          dsimp [c₀, ε] at this
          have h0 : 0 ≤ (e hne.some).2.val := (e hne.some).2.property
          linarith
        have hsub_t : ∀ p : (Fin (m + 1) → ℝ) × ℝ, ∀ hp : dist p c₀ < ε,
            (p.1, (⟨p.2, (hsub_pos p hp).le⟩ : Ici (0 : ℝ))) ∈ e.target := by
          intro p hp
          have h2 : |p.2 - c₀.2| < ε := lt_of_le_of_lt (le_max_right _ _) hp
          refine hball₀ ?_
          rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
          constructor
          · exact lt_trans (lt_of_le_of_lt (le_max_left _ _) hp) (by dsimp [ε]; linarith)
          · change |p.2 - (e hne.some).2.val| < r₀
            have htri : |p.2 - (e hne.some).2.val| ≤ |p.2 - c₀.2| + |c₀.2 - (e hne.some).2.val| :=
              abs_sub_le p.2 c₀.2 (e hne.some).2.val
            have hcc : c₀.2 - (e hne.some).2.val = r₀ / 2 := by dsimp [c₀]; ring
            rw [hcc, abs_of_pos (by linarith : 0 < r₀ / 2)] at htri
            dsimp [ε] at h2; linarith
        let embed : Metric.ball c₀ ε → X := fun p ↦
          e.symm (p.val.1, ⟨p.val.2, (hsub_pos p.val p.property).le⟩)
        have hembed_inj : Injective embed := by
          intro p q hpq
          have heq := e.symm.injOn (hsub_t p.val p.property) (hsub_t q.val q.property) hpq
          apply Subtype.ext
          exact Prod.ext (congrArg (Prod.fst : ((Fin (m + 1) → ℝ) × Ici (0 : ℝ)) → _) heq)
            (congrArg (fun z : (Fin (m + 1) → ℝ) × Ici (0 : ℝ) ↦ z.2.val) heq)
        have hembed_cont : Continuous embed := by
          have hto : Continuous (fun p : Metric.ball c₀ ε ↦
              ((p.val.1, (⟨p.val.2, (hsub_pos p.val p.property).le⟩ : Ici (0 : ℝ))) :
                (Fin (m + 1) → ℝ) × Ici (0 : ℝ))) :=
            (continuous_fst.comp continuous_subtypeVal).prodMk
              ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)
          exact e.continuousOn_symm.comp_continuous hto fun p ↦ hsub_t p.val p.property
        let C : Set ((Fin (m + 1) → ℝ) × ℝ) :=
          Subtype.val '' (embed ⁻¹' D)
        have hCc : C.Countable := (hDc.preimage hembed_inj).image _
        -- Choose two distinct points in B \ C with distinct first coordinates.
        let line (s : ℝ) : (Fin (m + 1) → ℝ) × ℝ :=
          (Function.update c₀.1 0 (c₀.1 0 + s), c₀.2)
        have hline_mem : ∀ s : ℝ, |s| < ε → line s ∈ Metric.ball c₀ ε := by
          intro s hs
          rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
          constructor
          · rw [dist_pi_lt_iff hε]; intro i
            by_cases hi : i = 0
            · subst hi; simpa [line] using hs
            · simpa [line, hi] using hε
          · simpa [line] using hε
        have hline_inj : Injective line := by
          intro s₁ s₂ h
          have := congrArg (fun p : (Fin (m + 1) → ℝ) × ℝ ↦ p.1 0) h
          simp [line] at this; linarith
        -- Pick s₁ ∈ (-ε/2, 0) and s₂ ∈ (0, ε/2) avoiding C.
        have hunct_pos : ¬(Ioo (0 : ℝ) (ε / 2)).Countable := by
          intro h
          have := Cardinal.not_countable_real
          exact (not_le_of_gt (by
            simpa [Cardinal.mk_Ioo_real (show (0 : ℝ) < ε / 2 by linarith)] using
              Cardinal.aleph0_lt_continuum)) h.le_aleph0
        have hunct_neg : ¬(Ioo (-ε / 2) (0 : ℝ)).Countable := by
          intro h
          exact (not_le_of_gt (by
            simpa [Cardinal.mk_Ioo_real (show -ε / 2 < (0 : ℝ) by linarith)] using
              Cardinal.aleph0_lt_continuum)) h.le_aleph0
        have hex_t : ∃ s₁ ∈ Ioo (-ε / 2) (0 : ℝ), line s₁ ∉ C := by
          by_contra h; push Not at h
          exact hunct_neg ((hCc.preimage hline_inj).mono
            (show Ioo (-ε / 2) (0 : ℝ) ⊆ line ⁻¹' C from h))
        have hex_s : ∃ s₂ ∈ Ioo (0 : ℝ) (ε / 2), line s₂ ∉ C := by
          by_contra h; push Not at h
          exact hunct_pos ((hCc.preimage hline_inj).mono
            (show Ioo (0 : ℝ) (ε / 2) ⊆ line ⁻¹' C from h))
        obtain ⟨s₁, hs₁, hns₁⟩ := hex_t
        obtain ⟨s₂, hs₂, hns₂⟩ := hex_s
        -- Use a family of broken-line paths indexed by t ∈ (-ε/2, ε/2) via the second coordinate.
        let mid (t : ℝ) : (Fin (m + 1) → ℝ) × ℝ :=
          (Function.update c₀.1 0 (c₀.1 0 + (s₁ + s₂) / 2), c₀.2 + t)
        let seg₁ (t : ℝ) (u : unitInterval) : (Fin (m + 1) → ℝ) × ℝ :=
          (1 - (u : ℝ)) • line s₁ + (u : ℝ) • mid t
        let seg₂ (t : ℝ) (u : unitInterval) : (Fin (m + 1) → ℝ) × ℝ :=
          (1 - (u : ℝ)) • mid t + (u : ℝ) • line s₂
        have hmid_mem : ∀ t ∈ Ioo (-ε / 2) (ε / 2), mid t ∈ Metric.ball c₀ ε := by
          intro t ht
          rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
          constructor
          · rw [dist_pi_lt_iff hε]; intro i
            by_cases hi : i = 0
            · subst hi; simp only [mid, Real.dist_eq, Function.update_self, add_sub_cancel_left]
              rw [abs_lt]; constructor <;> linarith [hs₁.1, hs₁.2, hs₂.1, hs₂.2]
            · simpa [mid, hi] using hε
          · simp only [mid, Real.dist_eq, add_sub_cancel_left]
            rw [abs_lt]; constructor <;> linarith [ht.1, ht.2]
        have hs1B : line s₁ ∈ Metric.ball c₀ ε :=
          hline_mem s₁ (by rw [abs_lt]; constructor <;> linarith [hs₁.1, hs₁.2])
        have hs2B : line s₂ ∈ Metric.ball c₀ ε :=
          hline_mem s₂ (by rw [abs_lt]; constructor <;> linarith [hs₂.1, hs₂.2])
        have hbad_ct : ({t : ℝ | ∃ u : unitInterval, u ≠ 0 ∧ seg₁ t u ∈ C} ∪
            {t : ℝ | ∃ u : unitInterval, u ≠ 1 ∧ seg₂ t u ∈ C}).Countable := by
          refine Set.Countable.union ?_ ?_
          · have hsub1 : ∀ p ∈ C,
                Set.Subsingleton {t : ℝ | ∃ u : unitInterval, u ≠ 0 ∧ seg₁ t u = p} := by
              intro p _ t₁ ⟨u₁, hu₁, h1⟩ t₂ ⟨u₂, hu₂, h2⟩
              have hu1p : (0 : ℝ) < u₁ :=
                lt_of_le_of_ne u₁.property.1 (Ne.symm (by simpa using hu₁))
              have hu2p : (0 : ℝ) < u₂ :=
                lt_of_le_of_ne u₂.property.1 (Ne.symm (by simpa using hu₂))
              have hx1 := congrArg (fun q : (Fin (m + 1) → ℝ) × ℝ ↦ q.1 0) h1
              have hx2 := congrArg (fun q : (Fin (m + 1) → ℝ) × ℝ ↦ q.1 0) h2
              have hu_eq : (u₁ : ℝ) = (u₂ : ℝ) := by
                simp only [seg₁, line, mid, Prod.fst_add, Prod.smul_fst, Pi.add_apply,
                  Pi.smul_apply, smul_eq_mul, Function.update_self] at hx1 hx2
                have hdiff : s₁ < (s₁ + s₂) / 2 := by linarith [hs₁.2, hs₂.1]
                nlinarith
              have hy1 := congrArg Prod.snd h1
              have hy2 := congrArg Prod.snd h2
              simp only [seg₁, line, mid, Prod.snd_add, Prod.smul_snd, smul_eq_mul] at hy1 hy2
              rw [hu_eq] at hy1
              nlinarith
            exact (hCc.biUnion fun p hp ↦ (hsub1 p hp).countable).mono fun t ⟨u, hu, hC⟩ ↦
              mem_iUnion₂.mpr ⟨seg₁ t u, hC,
                show t ∈ {t₁ | ∃ u₁ : unitInterval, u₁ ≠ 0 ∧ seg₁ t₁ u₁ = seg₁ t u} from
                  ⟨u, hu, rfl⟩⟩
          · have hsub2 : ∀ p ∈ C,
                Set.Subsingleton {t : ℝ | ∃ u : unitInterval, u ≠ 1 ∧ seg₂ t u = p} := by
              intro p _ t₁ ⟨u₁, hu₁, h1⟩ t₂ ⟨u₂, hu₂, h2⟩
              have hu1p : (u₁ : ℝ) < 1 := lt_of_le_of_ne u₁.property.2 (by simpa using hu₁)
              have hu2p : (u₂ : ℝ) < 1 := lt_of_le_of_ne u₂.property.2 (by simpa using hu₂)
              have hx1 := congrArg (fun q : (Fin (m + 1) → ℝ) × ℝ ↦ q.1 0) h1
              have hx2 := congrArg (fun q : (Fin (m + 1) → ℝ) × ℝ ↦ q.1 0) h2
              have hu_eq : (u₁ : ℝ) = (u₂ : ℝ) := by
                simp only [seg₂, line, mid, Prod.fst_add, Prod.smul_fst, Pi.add_apply,
                  Pi.smul_apply, smul_eq_mul, Function.update_self] at hx1 hx2
                have hdiff : (s₁ + s₂) / 2 < s₂ := by linarith [hs₁.2, hs₂.1]
                nlinarith
              have hy1 := congrArg Prod.snd h1
              have hy2 := congrArg Prod.snd h2
              simp only [seg₂, line, mid, Prod.snd_add, Prod.smul_snd, smul_eq_mul] at hy1 hy2
              rw [hu_eq] at hy1
              nlinarith
            exact (hCc.biUnion fun p hp ↦ (hsub2 p hp).countable).mono fun t ⟨u, hu, hC⟩ ↦
              mem_iUnion₂.mpr ⟨seg₂ t u, hC,
                show t ∈ {t₁ | ∃ u₁ : unitInterval, u₁ ≠ 1 ∧ seg₂ t₁ u₁ = seg₂ t u} from
                  ⟨u, hu, rfl⟩⟩
        have hex_good : ∃ t ∈ Ioo (-ε / 2) (ε / 2),
            (∀ u : unitInterval, seg₁ t u ∉ C) ∧ (∀ u : unitInterval, seg₂ t u ∉ C) := by
          by_contra h; push Not at h
          have hsub_bad : Ioo (-ε / 2) (ε / 2) ⊆
              {t : ℝ | ∃ u : unitInterval, u ≠ 0 ∧ seg₁ t u ∈ C} ∪
              {t : ℝ | ∃ u : unitInterval, u ≠ 1 ∧ seg₂ t u ∈ C} := by
            intro t ht
            by_cases h1 : ∃ u : unitInterval, seg₁ t u ∈ C
            · obtain ⟨u, hu⟩ := h1
              left
              refine ⟨u, fun hu0 ↦ hns₁ ?_, hu⟩
              simpa [seg₁, hu0] using hu
            · push Not at h1
              obtain ⟨u, hu⟩ := h t ht h1
              right
              refine ⟨u, fun hu1 ↦ hns₂ ?_, hu⟩
              simpa [seg₂, hu1] using hu
          have hunct_t : ¬(Ioo (-ε / 2) (ε / 2)).Countable := fun hc ↦
            (not_le_of_gt (by
              simpa [Cardinal.mk_Ioo_real (show -ε / 2 < ε / 2 by linarith)] using
                Cardinal.aleph0_lt_continuum)) hc.le_aleph0
          exact hunct_t (hbad_ct.mono hsub_bad)
        obtain ⟨t, ht, hseg1, hseg2⟩ := hex_good
        have hmt : mid t ∈ Metric.ball c₀ ε := hmid_mem t ht
        have hpc1 : IsConnected (embed '' (Subtype.val ⁻¹' (range (seg₁ t)))) := by
          let g₁ : unitInterval → Metric.ball c₀ ε := fun u ↦ ⟨seg₁ t u,
            (convex_ball c₀ ε) hs1B hmt (by linarith [u.property.2]) u.property.1 (by ring)⟩
          have hc : Continuous g₁ :=
            (by fun_prop : Continuous (seg₁ t)).subtype_mk _
          have heq : range (embed ∘ g₁) = embed '' (Subtype.val ⁻¹' (range (seg₁ t))) := by
            ext z
            constructor
            · rintro ⟨u, rfl⟩
              exact ⟨g₁ u, ⟨u, rfl⟩, rfl⟩
            · rintro ⟨p, ⟨u, hu⟩, rfl⟩
              exact ⟨u, congrArg embed (Subtype.ext hu)⟩
          rw [← heq]
          exact isConnected_range (hembed_cont.comp hc)
        have hpc2 : IsConnected (embed '' (Subtype.val ⁻¹' (range (seg₂ t)))) := by
          let g₂ : unitInterval → Metric.ball c₀ ε := fun u ↦ ⟨seg₂ t u,
            (convex_ball c₀ ε) hmt hs2B (by linarith [u.property.2]) u.property.1 (by ring)⟩
          have hc : Continuous g₂ :=
            (by fun_prop : Continuous (seg₂ t)).subtype_mk _
          have heq : range (embed ∘ g₂) = embed '' (Subtype.val ⁻¹' (range (seg₂ t))) := by
            ext z
            constructor
            · rintro ⟨u, rfl⟩
              exact ⟨g₂ u, ⟨u, rfl⟩, rfl⟩
            · rintro ⟨p, ⟨u, hu⟩, rfl⟩
              exact ⟨u, congrArg embed (Subtype.ext hu)⟩
          rw [← heq]
          exact isConnected_range (hembed_cont.comp hc)
        have hmid_mem_inter : (embed ⟨mid t, hmt⟩) ∈
            (embed '' (Subtype.val ⁻¹' (range (seg₁ t)))) ∩
            (embed '' (Subtype.val ⁻¹' (range (seg₂ t)))) :=
          ⟨⟨⟨mid t, hmt⟩, ⟨1, by simp [seg₁]⟩, rfl⟩,
            ⟨⟨mid t, hmt⟩, ⟨0, by simp [seg₂]⟩, rfl⟩⟩
        have hconn : IsPreconnected
            ((embed '' (Subtype.val ⁻¹' (range (seg₁ t)))) ∪
              (embed '' (Subtype.val ⁻¹' (range (seg₂ t))))) :=
          hpc1.isPreconnected.union' ⟨_, hmid_mem_inter⟩ hpc2.isPreconnected
        have hsub_Dc : (embed '' (Subtype.val ⁻¹' (range (seg₁ t)))) ∪
            (embed '' (Subtype.val ⁻¹' (range (seg₂ t)))) ⊆ Dᶜ := by
          rintro z (⟨p, ⟨u, hu⟩, rfl⟩ | ⟨p, ⟨u, hu⟩, rfl⟩) hd
          · exact hseg1 u ⟨p, hd, hu.symm⟩
          · exact hseg2 u ⟨p, hd, hu.symm⟩
        have hsubsing := hDt _ hsub_Dc hconn
        have heq := hsubsing
          (Or.inl ⟨⟨line s₁, hs1B⟩, ⟨0, by simp [seg₁]⟩, rfl⟩)
          (Or.inr ⟨⟨line s₂, hs2B⟩, ⟨1, by simp [seg₂]⟩, rfl⟩)
        have := congrArg (fun p : Metric.ball c₀ ε ↦ p.val.1 0) (hembed_inj heq)
        simp [line] at this; linarith [hs₁.2, hs₂.1]

/-! ### 8. Metrizable spaces with a compact open basis have covering dimension ≤ 1 -/

private theorem coveringDimLe_zero_of_compact_zeroDim
    {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [ZeroDimensionalSpace Y] :
    CoveringDimLe Y 0 := by
  classical
  intro m U hUo hUcov
  have hex : ∀ x : Y, ∃ (i : Fin m) (C : Set Y), IsClopen C ∧ x ∈ C ∧ C ⊆ U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ x)
    obtain ⟨C, hCc, hxC, hCU⟩ := exists_isClopen_mem_of_isOpen (hUo i) hi
    exact ⟨i, C, hCc, hxC, hCU⟩
  choose idx C hCc hxC hCU using hex
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover C (fun x ↦ (hCc x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxC x⟩)
  let L : List Y := t.toList
  let D (j : Fin L.length) : Set Y := C (L[j]) \ ⋃ l : {l : Fin L.length // l < j}, C (L[l.val])
  have hDopen : ∀ j, IsOpen (D j) := fun j ↦
    (hCc _).isOpen.sdiff (isClosed_iUnion_of_finite fun l ↦ (hCc _).isClosed)
  have hDdisj : ∀ j₁ j₂, j₁ ≠ j₂ → Disjoint (D j₁) (D j₂) := by
    have hlt : ∀ j₁ j₂, j₁ < j₂ → Disjoint (D j₁) (D j₂) := by
      intro j₁ j₂ h12
      rw [Set.disjoint_left]
      intro y hy1 hy2
      exact hy2.2 (mem_iUnion.mpr ⟨⟨j₁, h12⟩, hy1.1⟩)
    intro j₁ j₂ hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hlt j₁ j₂ h
    · exact (hlt j₂ j₁ h).symm
  have hDcov : ∀ y : Y, ∃ j : Fin L.length, y ∈ D j := by
    intro y
    have hex_j : ∃ j : Fin L.length, y ∈ C (L[j]) := by
      obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.mp (ht (mem_univ y))
      obtain ⟨j, hj⟩ := List.mem_iff_get.mp (Finset.mem_toList.mpr hxt)
      refine ⟨j, ?_⟩
      change y ∈ C (L.get j)
      exact hj ▸ hyx
    let S : Finset (Fin L.length) := Finset.univ.filter fun j ↦ y ∈ C (L[j])
    have hSne : S.Nonempty :=
      let ⟨j, hj⟩ := hex_j; ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj⟩⟩
    let j₀ := S.min' hSne
    refine ⟨j₀, (Finset.mem_filter.mp (S.min'_mem hSne)).2, ?_⟩
    intro hmem
    obtain ⟨⟨l, hl⟩, hyl⟩ := mem_iUnion.mp hmem
    exact not_lt_of_ge (S.min'_le l (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hyl⟩)) hl
  let V (i : Fin m) : Set Y := ⋃ j : {j : Fin L.length // idx (L[j.val]) = i}, D j.val
  refine ⟨V, fun i ↦ isOpen_iUnion fun j ↦ hDopen j.val,
    fun i ↦ iUnion_subset fun j ↦ sdiff_subset.trans (by
      have hj : idx (L[j.val]) = i := j.property
      exact (hCU (L[j.val])).trans_eq (congrArg U hj)), ?_, ?_⟩
  · ext y; simp only [mem_univ, mem_iUnion, iff_true]
    obtain ⟨j, hj⟩ := hDcov y
    exact ⟨idx (L[j]), mem_iUnion.mpr ⟨⟨j, rfl⟩, hj⟩⟩
  · intro y
    obtain ⟨j₀, hj₀⟩ := hDcov y
    have hsub : {i : Fin m | y ∈ V i} ⊆ {idx (L[j₀])} := by
      intro i hi
      obtain ⟨⟨j, hji⟩, hyl⟩ := mem_iUnion.mp hi
      have heq : j = j₀ := by
        by_contra hne
        exact Set.disjoint_left.mp (hDdisj j j₀ hne) hyl hj₀
      exact mem_singleton_iff.mpr (hji.symm.trans (by subst heq; rfl))
    exact (Set.ncard_le_ncard hsub (finite_singleton _)).trans (by simp)

/-- Every metrizable space with a basis of compact open sets has covering dimension `0`. -/
theorem coveringDimLe_zero_of_prespectral_of_metrizable
    [hP : PrespectralSpace X] [MetrizableSpace X] : CoveringDimLe X 0 := by
  classical
  have hclopen_basis : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ K : Set X, IsCompact K ∧ IsOpen K ∧ IsClosed K ∧ x ∈ K ∧ K ⊆ U := by
    intro x U hUo hxU
    obtain ⟨K, ⟨hKo, hKc⟩, hxK, hKU⟩ := hP.isTopologicalBasis.exists_subset_of_mem_open hxU hUo
    exact ⟨K, hKc, hKo, hKc.isClosed, hxK, hKU⟩
  have : KCSpace X := ⟨fun _ hK ↦ hK.isClosed⟩
  have hZD : ZeroDimensionalSpace X := zeroDimensionalSpace_of_kcSpace_of_prespectral
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  -- Cover by compact open sets, refine to locally finite open cover.
  choose Kx hKx_c hKx_o hKx_cl hxKx _ using fun x : X ↦ hclopen_basis x univ isOpen_univ trivial
  obtain ⟨W, hWo, hWcov, hWlf, hWref⟩ := paracompactSpace_iff_sets.1 inferInstance
    (range Kx) (by rintro _ ⟨x, rfl⟩; exact hKx_o x)
    (eq_univ_iff_forall.mpr fun x ↦ mem_sUnion.mpr ⟨Kx x, ⟨x, rfl⟩, hxKx x⟩)
  -- Each compact open set meets only finitely many members of W.
  have hK_fin : ∀ K : Set X, IsCompact K → {w : W | (w.val ∩ K).Nonempty}.Finite := by
    intro K hKc
    have hloc : ∀ y : X, ∃ O ∈ 𝓝 y, {w : W | (w.val ∩ O).Nonempty}.Finite :=
      fun y ↦ hWlf y
    choose O hOnhds hOfin using hloc
    obtain ⟨t, _, ht⟩ := hKc.elim_nhds_subcover O (fun y _ ↦ hOnhds y)
    refine (t.finite_toSet.biUnion fun y _ ↦ hOfin y).subset ?_
    rintro w ⟨z, hzw, hzK⟩
    obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.mp (ht hzK)
    exact mem_iUnion₂.mpr ⟨y, hyt, z, hzw, hzy⟩
  -- Chain equivalence relation on W.
  let step (w₁ w₂ : W) : Prop := (w₁.val ∩ w₂.val).Nonempty
  let rel : W → W → Prop := Relation.ReflTransGen step
  have hrel_symm : ∀ {a b : W}, rel a b → rel b a := by
    intro a b h
    induction h with
    | refl => exact .refl
    | tail _ hst ih => exact .head (by simpa [step, inter_comm] using hst) ih
  have hrel_eq : Equivalence rel := ⟨fun _ ↦ .refl, hrel_symm, fun h1 h2 ↦ h1.trans h2⟩
  let Cset : Setoid W := ⟨rel, hrel_eq⟩
  -- Each equivalence class is countable.
  have hclass_ct : ∀ c : Quotient Cset, {w : W | Quotient.mk Cset w = c}.Countable := by
    intro c
    obtain ⟨w₀, rfl⟩ := Quot.exists_rep c
    let L : ℕ → Set W := Nat.rec {w₀} (fun _ prev ↦ {w : W | ∃ p ∈ prev, step p w})
    have hLfin : ∀ n, (L n).Finite := by
      intro n
      induction n with
      | zero => exact finite_singleton w₀
      | succ n ih =>
        refine (ih.biUnion (t := fun p ↦ {w : W | step p w}) fun p _ ↦ ?_).subset
          fun w ⟨p, hp, hpw⟩ ↦
          mem_iUnion₂.mpr ⟨p, hp, hpw⟩
        obtain ⟨_, ⟨x, rfl⟩, hsub⟩ := hWref p.val p.property
        exact (hK_fin (Kx x) (hKx_c x)).subset fun w ⟨z, hzp, hzw⟩ ↦ ⟨z, hzw, hsub hzp⟩
    have hsub : {w : W | Quotient.mk Cset w = Quotient.mk Cset w₀} ⊆ ⋃ n, L n := by
      intro w hw
      have hr : rel w₀ w := hrel_symm (Quotient.exact hw)
      have hmem : ∀ {b : W}, rel w₀ b → b ∈ ⋃ n, L n := by
        intro b hwb
        induction hwb with
        | refl => exact mem_iUnion.mpr ⟨0, mem_singleton w₀⟩
        | tail _ hst ih =>
          obtain ⟨n, hn⟩ := mem_iUnion.mp ih
          exact mem_iUnion.mpr ⟨n + 1, _, hn, hst⟩
      exact hmem hr
    exact (countable_iUnion fun n ↦ (hLfin n).countable).mono hsub
  -- Associated clopen partition of X.
  let E (c : Quotient Cset) : Set X := ⋃ w : {w : W | Quotient.mk Cset w = c}, w.val.val
  have hEo : ∀ c, IsOpen (E c) := fun _ ↦ isOpen_iUnion fun w ↦ hWo w.val.val w.val.property
  have hEdisj : ∀ c₁ c₂, c₁ ≠ c₂ → Disjoint (E c₁) (E c₂) := by
    intro c₁ c₂ hne
    rw [Set.disjoint_left]
    intro x h1 h2
    obtain ⟨w₁, hx1⟩ := mem_iUnion.mp h1
    obtain ⟨w₂, hx2⟩ := mem_iUnion.mp h2
    have hst : step w₁.val w₂.val := ⟨x, hx1, hx2⟩
    have heq : Quotient.mk Cset w₁.val = Quotient.mk Cset w₂.val := Quotient.sound (.single hst)
    exact hne (w₁.property.symm.trans (heq.trans w₂.property))
  have hEcov : (⋃ c, E c) = univ := by
    ext x; simp only [mem_univ, mem_iUnion, iff_true]
    obtain ⟨w, hwW, hxw⟩ := mem_sUnion.mp (hWcov.symm ▸ mem_univ x)
    exact ⟨Quotient.mk Cset ⟨w, hwW⟩, mem_iUnion.mpr ⟨⟨⟨w, hwW⟩, rfl⟩, hxw⟩⟩
  have hEcl : ∀ c, IsClosed (E c) := fun c ↦ by
    rw [← isOpen_compl_iff]
    have : (E c)ᶜ = ⋃ c' ∈ ({c}ᶜ : Set (Quotient Cset)), E c' := by
      ext x; constructor
      · intro hx
        obtain ⟨c', hc'⟩ := mem_iUnion.mp (hEcov.symm ▸ mem_univ x)
        refine mem_iUnion₂.mpr ⟨c', fun h ↦ hx (h ▸ hc'), hc'⟩
      · rintro hx
        obtain ⟨c', hc'ne, hc'⟩ := mem_iUnion₂.mp hx
        exact fun hxE ↦ Set.disjoint_left.mp (hEdisj c' c hc'ne) hc' hxE
    rw [this]
    exact isOpen_biUnion fun c' _ ↦ hEo c'
  -- Partition each E c into pairwise disjoint compact clopen pieces P (c, n).
  have hEpiece : ∀ c : Quotient Cset, ∃ P : ℕ → Set X,
      (∀ n, IsCompact (P n) ∧ IsClopen (P n) ∧ P n ⊆ E c) ∧
      (∀ n₁ n₂, n₁ ≠ n₂ → Disjoint (P n₁) (P n₂)) ∧
      (⋃ n, P n) = E c := by
    intro c
    have hne : {w : W | Quotient.mk Cset w = c}.Nonempty := by
      obtain ⟨w, rfl⟩ := Quot.exists_rep c
      exact ⟨w, rfl⟩
    obtain ⟨f, hf⟩ := (hclass_ct c).exists_eq_range hne
    have hC : ∀ n, ∃ K : Set X, IsCompact K ∧ IsClopen K ∧ (f n).val ∩ E c ⊆ K ∧ K ⊆ E c := by
      intro n
      obtain ⟨_, ⟨x, rfl⟩, hsub⟩ := hWref (f n).val (f n).property
      refine ⟨Kx x ∩ E c, (hKx_c x).inter_right (hEcl c),
        ⟨(hKx_cl x).inter (hEcl c), (hKx_o x).inter (hEo c)⟩,
        fun z ⟨hz1, hz2⟩ ↦ ⟨hsub hz1, hz2⟩, inter_subset_right⟩
    choose K hKc hKcl hKsub hKE using hC
    let P (n : ℕ) : Set X := K n \ ⋃ l : {l : ℕ // l < n}, K l.val
    refine ⟨P, fun n ↦ ?_, ?_, ?_⟩
    · have hclosed_u : IsClosed (⋃ l : {l : ℕ // l < n}, K l.val) :=
        isClosed_iUnion_of_finite fun l ↦ (hKcl l.val).isClosed
      have hopen_u : IsOpen (⋃ l : {l : ℕ // l < n}, K l.val) :=
        isOpen_iUnion fun l ↦ (hKcl l.val).isOpen
      refine ⟨(hKc n).of_isClosed_subset ((hKcl n).isClosed.sdiff hopen_u) sdiff_subset,
        ⟨(hKcl n).isClosed.sdiff hopen_u, (hKcl n).isOpen.sdiff hclosed_u⟩,
        sdiff_subset.trans (hKE n)⟩
    · have hlt : ∀ n₁ n₂, n₁ < n₂ → Disjoint (P n₁) (P n₂) := fun n₁ n₂ h12 ↦
        Set.disjoint_left.mpr fun z hz1 hz2 ↦ hz2.2 (mem_iUnion.mpr ⟨⟨n₁, h12⟩, hz1.1⟩)
      intro n₁ n₂ hne
      rcases lt_or_gt_of_ne hne with h | h
      · exact hlt n₁ n₂ h
      · exact (hlt n₂ n₁ h).symm
    · ext z; constructor
      · rintro hz
        obtain ⟨n, hn⟩ := mem_iUnion.mp hz
        exact hKE n hn.1
      · intro hz
        obtain ⟨w, hzw⟩ := mem_iUnion.mp hz
        have hw_mem : w.val ∈ range f :=
          hf ▸ (show w.val ∈ {w : W | Quotient.mk Cset w = c} from w.property)
        obtain ⟨n, hn⟩ := hw_mem
        have hzn : z ∈ K n := hKsub n ⟨hn.symm ▸ hzw, hz⟩
        let n₀ := Nat.find (p := fun k ↦ z ∈ K k) ⟨n, hzn⟩
        refine mem_iUnion.mpr ⟨n₀, Nat.find_spec (p := fun k ↦ z ∈ K k) ⟨n, hzn⟩, ?_⟩
        intro hmem
        obtain ⟨⟨l, hl⟩, hzl⟩ := mem_iUnion.mp hmem
        exact Nat.find_min (p := fun k ↦ z ∈ K k) ⟨n, hzn⟩ hl hzl
  choose P hPprop hPdisj hPcov using hEpiece
  -- Apply compact zero-dim refinement on each piece independently.
  intro m U hUo hUcov
  have hpiece_ref : ∀ p : Quotient Cset × ℕ,
      ∃ Vp : Fin m → Set X, (∀ i, IsOpen (Vp i)) ∧ (∀ i, Vp i ⊆ U i ∩ P p.1 p.2) ∧
        (⋃ i, Vp i) = P p.1 p.2 ∧ (∀ x, {i : Fin m | x ∈ Vp i}.ncard ≤ 1) := by
    intro ⟨c, n⟩
    have : CompactSpace (P c n) := isCompact_iff_compactSpace.mp (hPprop c n).1
    have : ZeroDimensionalSpace X := hZD
    have : ZeroDimensionalSpace (P c n) :=
      zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
    obtain ⟨V', hV'o, hV'sub, hV'cov, hV'ord⟩ :=
      coveringDimLe_zero_of_compact_zeroDim (Y := P c n) m
        (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_subtypeVal)
        (by ext ⟨x, _⟩; simpa using mem_iUnion.mp (hUcov.symm ▸ mem_univ x))
    refine ⟨fun i ↦ Subtype.val '' V' i,
      fun i ↦ (hPprop c n).2.1.isOpen.isOpenMap_subtypeVal _ (hV'o i),
      fun i ↦ by rintro _ ⟨x, hx, rfl⟩; exact ⟨hV'sub i hx, x.property⟩,
      by ext x; constructor
         · rintro hx; obtain ⟨i, ⟨y, _, rfl⟩⟩ := mem_iUnion.mp hx; exact y.property
         · intro hx
           obtain ⟨i, hi⟩ := mem_iUnion.mp (hV'cov.symm ▸ mem_univ (⟨x, hx⟩ : P c n))
           exact mem_iUnion.mpr ⟨i, ⟨x, hx⟩, hi, rfl⟩,
      fun x ↦ by
        by_cases hx : x ∈ P c n
        · have heq : {i : Fin m | x ∈ Subtype.val '' V' i} =
              {i : Fin m | (⟨x, hx⟩ : P c n) ∈ V' i} := by
            ext i; exact ⟨fun ⟨⟨_, _⟩, h, he⟩ ↦ by cases he; exact h, fun h ↦ ⟨⟨x, hx⟩, h, rfl⟩⟩
          rw [heq]; exact hV'ord ⟨x, hx⟩
        · have hemp : {i : Fin m | x ∈ Subtype.val '' V' i} = ∅ := by
            ext i; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false, not_exists,
              not_and]
            rintro y _ rfl; exact hx y.property
          rw [hemp]; simp⟩
  choose Vp hVpo hVpsub hVpcov hVpord using hpiece_ref
  let V (i : Fin m) : Set X := ⋃ p : Quotient Cset × ℕ, Vp p i
  refine ⟨V, fun i ↦ isOpen_iUnion fun p ↦ hVpo p i,
    fun i ↦ iUnion_subset fun p ↦ (hVpsub p i).trans inter_subset_left, ?_, ?_⟩
  · ext x; simp only [mem_univ, mem_iUnion, iff_true]
    obtain ⟨c, hc⟩ := mem_iUnion.mp (hEcov.symm ▸ mem_univ x)
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((hPcov c).symm ▸ hc)
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((hVpcov (c, n)).symm ▸ hn)
    exact ⟨i, mem_iUnion.mpr ⟨(c, n), hi⟩⟩
  · intro x
    obtain ⟨c, hc⟩ := mem_iUnion.mp (hEcov.symm ▸ mem_univ x)
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((hPcov c).symm ▸ hc)
    have hsub : {i : Fin m | x ∈ V i} ⊆ {i : Fin m | x ∈ Vp (c, n) i} := by
      intro i hi
      obtain ⟨⟨c', n'⟩, hmem⟩ := mem_iUnion.mp hi
      have hP' : x ∈ P c' n' := (hVpsub (c', n') i hmem).2
      have hcc : c' = c := by
        by_contra hne
        exact Set.disjoint_left.mp (hEdisj c' c hne) ((hPprop c' n').2.2 hP') hc
      subst hcc
      have hnn : n' = n := by
        by_contra hne
        exact Set.disjoint_left.mp (hPdisj c' n' n hne) hP' hn
      subst hnn
      exact hmem
    exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hVpord (c, n) x)

/-- Every metrizable space with a basis of compact open sets has covering dimension at
most `1`. -/
theorem dimAtMostOne_of_prespectral_of_metrizable
    [PrespectralSpace X] [MetrizableSpace X] : DimAtMostOneSpace X :=
  ⟨CoveringDimLe.mono coveringDimLe_zero_of_prespectral_of_metrizable (Nat.zero_le 1)⟩

end TopologyByExample
