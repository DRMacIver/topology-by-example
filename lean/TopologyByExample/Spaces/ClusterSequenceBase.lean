/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SingularHomologyBase
import TopologyByExample.Spaces.CWCircleBase
import Mathlib.Tactic.TypeStar

/-!
# Shared infrastructure for cofinite-cluster and absorbing-point topologies

This module formalises the absorption-topology construction on a metric space `E` with a
`1`-separated sequence `d : ℕ → E` carrying a cofinite-cluster condition and an optional
absorbing point `z : E` over a closed subset `B ⊆ E`.

## Main definitions

* `TopologyByExample.ClusterSequence.ClusterData`: geometric data `(d, z, B)` in a metric space.
* `TopologyByExample.ClusterSequence.ClusterSpace`: the underlying type `E` equipped with the
  absorption topology.

## Main statements

* `ClusterSpace.isEmbedding_of_path`: injective paths in `E` meeting `B` finitely when they pass
  through `z` remain embeddings in `ClusterSpace`.
* `ClusterSpace.not_weakHausdorffSpace`, `ClusterSpace.not_kTwoHausdorff`,
  `ClusterSpace.not_locallyHausdorffSpace`, `ClusterSpace.not_soberSpace`,
  `ClusterSpace.not_firstCountableTopology`, `ClusterSpace.not_homogeneousSpace`: separation,
  sobriety, countability, and homogeneity failures coming from the cofinite cluster `d`.
* `ClusterSpace.semiregularSpace`: semiregularity of the absorption topology.
* `ClusterSpace.not_gdelta_points`: failure of `G_δ` points at `z` when `B` is uncountable.
* `not_trivialFirstHomology_of_retract_circle`, `not_finitelyGeneratedHomology_of_circle_family`:
  homological obstructions from circle retractions.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Metric
open scoped OnePoint CategoryTheory

namespace TopologyByExample.ClusterSequence

/-- Geometric data for a cofinite-cluster and optional absorbing-point topology on a metric
space `E`. Setting `B = ∅` disables the absorbing-point condition. -/
structure ClusterData (E : Type) [MetricSpace E] where
  /-- The sequence carrying the cofinite-cluster condition. -/
  d : ℕ → E
  /-- The absorbing point (active when `B` is nonempty). -/
  z : E
  /-- The closed subset absorbed by `z` (empty when unused). -/
  B : Set E
  /-- Distinct points of `d` are at distance at least `1`. -/
  hdSep : ∀ m n : ℕ, m ≠ n → 1 ≤ dist (d m) (d n)
  /-- `z` is at distance at least `1` from every point of `d`. -/
  hzSep : ∀ n : ℕ, 1 ≤ dist z (d n)
  /-- `B` is closed in the metric topology. -/
  hBClosed : IsClosed B
  /-- `z` does not belong to `B`. -/
  hzNotMemB : z ∉ B
  /-- Every point of `B` is at distance at least `1` from every point of `d`. -/
  hBSep : ∀ n : ℕ, ∀ b ∈ B, 1 ≤ dist (d n) b
  /-- No point of `d` is isolated in `E`. -/
  hdNotIsolated : ∀ n : ℕ, ∀ r : ℝ, 0 < r → ∃ y ∈ Metric.ball (d n) r, y ≠ d n

/-- A type synonym for `E` carrying the cofinite-cluster / absorbing-point topology. -/
@[ext]
structure ClusterSpace {E : Type} [MetricSpace E] (data : ClusterData E) where
  /-- The underlying point in the metric space `E`. -/
  val : E

namespace ClusterData

variable {E : Type} [MetricSpace E]

/-- `data.d` is injective. -/
theorem d_injective (data : ClusterData E) : Function.Injective data.d := by
  intro m n h
  by_contra hne
  have h1 := data.hdSep m n hne
  rw [h, dist_self] at h1
  linarith

/-- `range data.d` is infinite. -/
theorem infinite_range_d (data : ClusterData E) : (range data.d).Infinite :=
  infinite_range_of_injective data.d_injective

/-- `data.z` is not in `range data.d`. -/
theorem z_notMem_range_d (data : ClusterData E) : data.z ∉ range data.d := by
  rintro ⟨n, hn⟩
  have h1 := data.hzSep n
  rw [hn, dist_self] at h1
  linarith

/-- `data.B` is disjoint from `range data.d`. -/
theorem disjoint_B_range_d (data : ClusterData E) : Disjoint data.B (range data.d) := by
  rw [Set.disjoint_left]
  rintro b hb ⟨n, rfl⟩
  have h1 := data.hBSep n (data.d n) hb
  rw [dist_self] at h1
  linarith

/-- Any `δ`-separated subset of a metric space is closed. -/
theorem isClosed_of_sep {S : Set E} {δ : ℝ} (hδ : 0 < δ)
    (hsep : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → δ ≤ dist x y) : IsClosed S := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro x hx
  by_cases hhit : ∃ y ∈ S, dist x y < δ / 2
  · obtain ⟨y, hyS, hxy⟩ := hhit
    have hpos : 0 < dist x y := dist_pos.mpr (fun h ↦ hx (h ▸ hyS))
    refine ⟨min (dist x y) (δ / 2 - dist x y), lt_min hpos (by linarith), fun u hu huS ↦ ?_⟩
    rw [Metric.mem_ball] at hu
    have hu1 : dist u x < dist x y := lt_of_lt_of_le hu (min_le_left _ _)
    have hu2 : dist u x < δ / 2 - dist x y := lt_of_lt_of_le hu (min_le_right _ _)
    have huy : u ≠ y := by
      intro h
      rw [h, dist_comm] at hu1
      exact lt_irrefl _ hu1
    have h1 := hsep u huS y hyS huy
    have h2 : dist u y ≤ dist u x + dist x y := dist_triangle u x y
    linarith
  · push Not at hhit
    refine ⟨δ / 2, by linarith, fun u hu huS ↦ ?_⟩
    rw [Metric.mem_ball, dist_comm] at hu
    linarith [hhit u huS]

/-- `range data.d` is closed in the metric topology. -/
theorem isClosed_range_d (data : ClusterData E) : IsClosed (range data.d) := by
  refine isClosed_of_sep (δ := 1) zero_lt_one ?_
  rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
  exact data.hdSep m n (fun h ↦ hne (congrArg data.d h))

end ClusterData

namespace ClusterSpace

variable {E : Type} [MetricSpace E] {data : ClusterData E}

/-- A compact subset of `E` meets `range data.d` in finitely many points. -/
theorem finite_inter_range_d_of_isCompact {K : Set E} (hK : IsCompact K) :
    (K ∩ range data.d).Finite := by
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : E ↦ Metric.ball x (1 / 4))
    (fun _ ↦ Metric.isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (by norm_num)⟩)
  have hball_sub : ∀ x : E, (Metric.ball x (1 / 4) ∩ range data.d).Subsingleton := by
    rintro x _ ⟨h1, ⟨m, rfl⟩⟩ _ ⟨h2, ⟨n, rfl⟩⟩
    by_contra hne
    have hmn : m ≠ n := fun h ↦ hne (congrArg data.d h)
    have hsep := data.hdSep m n hmn
    have htri : dist (data.d m) (data.d n) ≤ dist (data.d m) x + dist x (data.d n) :=
      dist_triangle _ _ _
    rw [Metric.mem_ball] at h1 h2
    rw [dist_comm x (data.d n)] at htri
    linarith
  have hfin : (⋃ x ∈ t, Metric.ball x (1 / 4) ∩ range data.d).Finite :=
    t.finite_toSet.biUnion fun x _ ↦ (hball_sub x).finite
  refine hfin.subset ?_
  intro y ⟨hyK, hyD⟩
  obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.mp (ht hyK)
  exact mem_iUnion₂.mpr ⟨x, hxt, hyx, hyD⟩

/-- The absorption topology on `ClusterSpace data`. -/
instance instTopologicalSpace : TopologicalSpace (ClusterSpace data) where
  IsOpen s :=
    IsOpen (ClusterSpace.mk ⁻¹' s) ∧
    (((ClusterSpace.mk ⁻¹' s) ∩ range data.d).Nonempty →
      (range data.d \ (ClusterSpace.mk ⁻¹' s)).Finite) ∧
    (data.z ∈ ClusterSpace.mk ⁻¹' s → (data.B \ (ClusterSpace.mk ⁻¹' s)).Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp, fun _ ↦ by simp⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, ?_, ?_⟩
    · rintro ⟨x, ⟨hxs, hxt⟩, hxd⟩
      have h1 := hs.2.1 ⟨x, hxs, hxd⟩
      have h2 := ht.2.1 ⟨x, hxt, hxd⟩
      have hsub : range data.d \ (ClusterSpace.mk ⁻¹' (s ∩ t)) =
          (range data.d \ (ClusterSpace.mk ⁻¹' s)) ∪ (range data.d \ (ClusterSpace.mk ⁻¹' t)) := by
        ext y; simp only [Set.mem_sdiff, mem_preimage, mem_inter_iff, mem_union]; tauto
      rw [hsub]
      exact h1.union h2
    · rintro ⟨hzs, hzt⟩
      have h1 := hs.2.2 hzs
      have h2 := ht.2.2 hzt
      have hsub : data.B \ (ClusterSpace.mk ⁻¹' (s ∩ t)) =
          (data.B \ (ClusterSpace.mk ⁻¹' s)) ∪ (data.B \ (ClusterSpace.mk ⁻¹' t)) := by
        ext y; simp only [Set.mem_sdiff, mem_preimage, mem_inter_iff, mem_union]; tauto
      rw [hsub]
      exact h1.union h2
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rintro ⟨x, hx, hxd⟩
      rw [preimage_sUnion, mem_iUnion₂] at hx
      obtain ⟨s, hsS, hxs⟩ := hx
      have hfin := (hS s hsS).2.1 ⟨x, hxs, hxd⟩
      refine hfin.subset ?_
      intro y ⟨hyd, hynot⟩
      refine ⟨hyd, fun hys ↦ hynot ?_⟩
      exact mem_sUnion.mpr ⟨s, hsS, hys⟩
    · intro hz
      rw [preimage_sUnion, mem_iUnion₂] at hz
      obtain ⟨s, hsS, hzs⟩ := hz
      have hfin := (hS s hsS).2.2 hzs
      refine hfin.subset ?_
      intro y ⟨hyB, hynot⟩
      refine ⟨hyB, fun hys ↦ hynot ?_⟩
      exact mem_sUnion.mpr ⟨s, hsS, hys⟩

/-- Characterisation of open sets in `ClusterSpace data`. -/
theorem isOpen_iff {s : Set (ClusterSpace data)} :
    IsOpen s ↔
      IsOpen (ClusterSpace.mk ⁻¹' s) ∧
      (((ClusterSpace.mk ⁻¹' s) ∩ range data.d).Nonempty →
        (range data.d \ (ClusterSpace.mk ⁻¹' s)).Finite) ∧
      (data.z ∈ ClusterSpace.mk ⁻¹' s → (data.B \ (ClusterSpace.mk ⁻¹' s)).Finite) :=
  Iff.rfl

/-- Helper to show a set `mk '' U` is open from a metric-open set `U ⊆ E`. -/
theorem isOpen_image_mk {U : Set E} (hU : IsOpen U)
    (hD : (U ∩ range data.d).Nonempty → (range data.d \ U).Finite)
    (hB : data.z ∈ U → (data.B \ U).Finite) :
    IsOpen (ClusterSpace.mk (data := data) '' U) := by
  have hpre : ClusterSpace.mk (data := data) ⁻¹' (ClusterSpace.mk '' U) = U :=
    preimage_image_eq U (fun _ _ h ↦ congrArg ClusterSpace.val h)
  rw [isOpen_iff, hpre]
  exact ⟨hU, hD, hB⟩

/-- The canonical map `E → ClusterSpace data` is continuous. -/
theorem continuous_mk : Continuous (ClusterSpace.mk (data := data)) :=
  continuous_def.mpr fun _ hs ↦ hs.1

/-- `ClusterSpace data` is T₁. -/
instance instT1Space : T1Space (ClusterSpace data) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  have hpre : ClusterSpace.mk (data := data) ⁻¹' ({x}ᶜ) = {x.val}ᶜ := by
    ext y; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff,
        ClusterSpace.ext_iff]
  rw [hpre]
  refine ⟨isClosed_singleton.isOpen_compl, fun _ ↦ ?_, fun _ ↦ ?_⟩
  · exact (finite_singleton x.val).subset (fun y hy ↦ by simpa using hy.2)
  · exact (finite_singleton x.val).subset (fun y hy ↦ by simpa using hy.2)

/-! ### Lemma E2: embedded arcs -/

/-- Any injective path in `E` that meets `B` finitely whenever it passes through `z` is an
embedding into `ClusterSpace data`. -/
theorem isEmbedding_of_path {x y : E} (p : Path x y) (hinj : Function.Injective p)
    (hBfin : data.z ∈ range p → (range p ∩ data.B).Finite) :
    IsEmbedding (ClusterSpace.mk (data := data) ∘ p) := by
  have hcont : Continuous (ClusterSpace.mk (data := data) ∘ p) :=
    continuous_mk.comp p.continuous
  have hinj' : Function.Injective (ClusterSpace.mk (data := data) ∘ p) :=
    Function.Injective.comp (fun _ _ h ↦ congrArg ClusterSpace.val h) hinj
  refine ⟨⟨?_⟩, hinj'⟩
  -- Compare topologies on `unitInterval`: `inst ≤ induced` by continuity; prove `induced ≤ inst`.
  refine le_antisymm hcont.le_induced ?_
  intro V hV
  -- For every `t ∈ V`, construct an open set `U_t` in `ClusterSpace data` with `p t ∈ U_t`
  -- and `(mk ∘ p) ⁻¹' U_t ⊆ V`.
  have hpt : ∀ t ∈ V, ∃ U : Set (ClusterSpace data),
      IsOpen U ∧ ClusterSpace.mk (p t) ∈ U ∧ (ClusterSpace.mk (data := data) ∘ p) ⁻¹' U ⊆ V := by
    intro t htV
    let K : Set E := p '' Vᶜ
    have hKcomp : IsCompact K := hV.isClosed_compl.isCompact.image p.continuous
    have hKcl : IsClosed K := hKcomp.isClosed
    have hpt_notK : p t ∉ K := by
      rintro ⟨s, hs, hst⟩
      exact hs (hinj hst ▸ htV)
    by_cases hmemD : p t ∈ range data.d
    · let W : Set E := (K ∪ {data.z})ᶜ
      have hWopen : IsOpen W := (hKcl.union isClosed_singleton).isOpen_compl
      have hptW : p t ∈ W := by
        refine fun h ↦ h.elim hpt_notK ?_
        intro hz
        exact data.z_notMem_range_d (mem_singleton_iff.mp hz ▸ hmemD)
      have hU : IsOpen (ClusterSpace.mk (data := data) '' W) := by
        refine isOpen_image_mk hWopen (fun _ ↦ ?_) (fun hz ↦ (hz (Or.inr rfl)).elim)
        have hsub : range data.d \ W ⊆ (K ∩ range data.d) ∪ {data.z} := by
          intro u ⟨huD, huW⟩
          simp only [W, mem_compl_iff, not_not, mem_union, mem_singleton_iff] at huW
          rcases huW with huK | rfl
          · exact Or.inl ⟨huK, huD⟩
          · exact Or.inr rfl
        exact ((finite_inter_range_d_of_isCompact hKcomp).union (finite_singleton _)).subset hsub
      refine ⟨ClusterSpace.mk '' W, hU, ⟨p t, hptW, rfl⟩, fun s hs ↦ ?_⟩
      rw [mem_preimage, Function.comp_apply] at hs
      obtain ⟨w, hwW, hwp⟩ := hs
      have hEq : w = p s := congrArg ClusterSpace.val hwp
      subst hEq
      by_contra hsV
      exact hwW (Or.inl ⟨s, hsV, rfl⟩)
    · by_cases hEqz : p t = data.z
      · let W : Set E := (K ∪ range data.d)ᶜ
        have hWopen : IsOpen W := (hKcl.union data.isClosed_range_d).isOpen_compl
        have hptW : p t ∈ W := fun h ↦ h.elim hpt_notK hmemD
        have hU : IsOpen (ClusterSpace.mk (data := data) '' W) := by
          refine isOpen_image_mk hWopen ?_ ?_
          · rintro ⟨u, huW, huD⟩
            exact (huW (Or.inr huD)).elim
          · intro _
            have hfin : (range p ∩ data.B).Finite := hBfin ⟨t, hEqz⟩
            refine hfin.subset ?_
            intro u ⟨huB, huW⟩
            simp only [W, mem_compl_iff, not_not, mem_union] at huW
            rcases huW with ⟨s, _, rfl⟩ | huD
            · exact ⟨⟨s, rfl⟩, huB⟩
            · exact (Set.disjoint_left.mp data.disjoint_B_range_d huB huD).elim
        refine ⟨ClusterSpace.mk '' W, hU, ⟨p t, hptW, rfl⟩, fun s hs ↦ ?_⟩
        rw [mem_preimage, Function.comp_apply] at hs
        obtain ⟨w, hwW, hwp⟩ := hs
        have hEq : w = p s := congrArg ClusterSpace.val hwp
        subst hEq
        by_contra hsV
        exact hwW (Or.inl ⟨s, hsV, rfl⟩)
      · let W : Set E := (K ∪ range data.d ∪ {data.z})ᶜ
        have hWopen : IsOpen W :=
          ((hKcl.union data.isClosed_range_d).union isClosed_singleton).isOpen_compl
        have hptW : p t ∈ W := by
          rintro ((h | h) | h)
          · exact hpt_notK h
          · exact hmemD h
          · exact hEqz h
        have hU : IsOpen (ClusterSpace.mk (data := data) '' W) := by
          refine isOpen_image_mk hWopen ?_ ?_
          · rintro ⟨u, huW, huD⟩
            exact (huW (Or.inl (Or.inr huD))).elim
          · intro hz
            exact (hz (Or.inr rfl)).elim
        refine ⟨ClusterSpace.mk '' W, hU, ⟨p t, hptW, rfl⟩, fun s hs ↦ ?_⟩
        rw [mem_preimage, Function.comp_apply] at hs
        obtain ⟨w, hwW, hwp⟩ := hs
        have hEq : w = p s := congrArg ClusterSpace.val hwp
        subst hEq
        by_contra hsV
        exact hwW (Or.inl (Or.inl ⟨s, hsV, rfl⟩))
  choose U hUopen hUmem hUsub using hpt
  let Wbig : Set (ClusterSpace data) := ⋃ (t : unitInterval) (ht : t ∈ V), U t ht
  have hWbig : IsOpen Wbig := isOpen_iUnion fun t ↦ isOpen_iUnion fun ht ↦ hUopen t ht
  refine ⟨Wbig, hWbig, ?_⟩
  ext t
  simp only [Wbig, mem_preimage, Function.comp_apply, mem_iUnion]
  exact ⟨fun ⟨s, hs, hts⟩ ↦ hUsub s hs hts, fun ht ↦ ⟨t, ht, hUmem t ht⟩⟩

/-! ### Failures of weak Hausdorff, k₂-Hausdorff, locally Hausdorff, sober -/

/-- Continuous map from `OnePoint ℕ` sending `∞ ↦ d k₀` and `n ↦ d (n + 2)`. -/
private def onePointMap (data : ClusterData E) (k₀ : ℕ) : OnePoint ℕ → ClusterSpace data
  | ∞ => ClusterSpace.mk (data.d k₀)
  | (n : ℕ) => ClusterSpace.mk (data.d (n + 2))

private theorem continuous_onePointMap (data : ClusterData E) (k₀ : ℕ) :
    Continuous (onePointMap data k₀) := by
  rw [continuous_def]
  intro U hU
  by_cases hinf : (∞ : OnePoint ℕ) ∈ onePointMap data k₀ ⁻¹' U
  · rw [OnePoint.isOpen_iff_of_mem hinf]
    have hd0 : data.d k₀ ∈ ClusterSpace.mk ⁻¹' U := hinf
    have hfin : (range data.d \ (ClusterSpace.mk ⁻¹' U)).Finite :=
      hU.2.1 ⟨data.d k₀, hd0, ⟨k₀, rfl⟩⟩
    have hsub : ((↑) : ℕ → OnePoint ℕ) ⁻¹' (onePointMap data k₀ ⁻¹' U)ᶜ ⊆
        (fun n : ℕ ↦ data.d (n + 2)) ⁻¹' (range data.d \ (ClusterSpace.mk ⁻¹' U)) := by
      intro n hn
      exact ⟨⟨n + 2, rfl⟩, hn⟩
    have hinj : Function.Injective (fun n : ℕ ↦ data.d (n + 2)) :=
      data.d_injective.comp (fun _ _ h ↦ by omega)
    exact ⟨isClosed_discrete _, ((hfin.preimage hinj.injOn).subset hsub).isCompact⟩
  · rw [OnePoint.isOpen_iff_of_notMem hinf]
    exact isOpen_discrete _

/-- `ClusterSpace data` is not weak Hausdorff. -/
theorem not_weakHausdorffSpace (data : ClusterData E) :
    ¬WeakHausdorffSpace (ClusterSpace data) := by
  intro hwh
  have hcl : IsClosed (range (onePointMap data 0)) :=
    hwh.out (OnePoint ℕ) (onePointMap data 0) (continuous_onePointMap data 0)
  have hopen : IsOpen (range (onePointMap data 0))ᶜ := hcl.isOpen_compl
  have hd1 : data.d 1 ∈ ClusterSpace.mk (data := data) ⁻¹' (range (onePointMap data 0))ᶜ := by
    rintro ⟨x, hx⟩
    cases x with
    | infty =>
      have := data.d_injective (congrArg ClusterSpace.val hx)
      omega
    | coe n =>
      have := data.d_injective (congrArg ClusterSpace.val hx)
      omega
  have hfin := hopen.2.1 ⟨data.d 1, hd1, ⟨1, rfl⟩⟩
  have hinf : (range data.d \ (ClusterSpace.mk (data := data) ⁻¹'
      (range (onePointMap data 0))ᶜ)).Infinite := by
    refine (infinite_range_of_injective
      (data.d_injective.comp (fun a b (h : a + 2 = b + 2) ↦ by omega))).mono ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨⟨n + 2, rfl⟩, not_not.mpr ⟨(n : ℕ), rfl⟩⟩
  exact hinf hfin

/-- `ClusterSpace data` is not k₂-Hausdorff. -/
theorem not_kTwoHausdorff (data : ClusterData E) :
    ¬CompactTests.KTwoHausdorff (ClusterSpace data) := by
  intro hk2
  have hcl : IsClosed {x : OnePoint ℕ | onePointMap data 0 x = onePointMap data 1 x} :=
    hk2.out (OnePoint ℕ) (onePointMap data 0) (onePointMap data 1)
      (continuous_onePointMap data 0)
      (continuous_onePointMap data 1)
  have heq : {x : OnePoint ℕ | onePointMap data 0 x = onePointMap data 1 x} = {∞}ᶜ := by
    ext x
    cases x with
    | infty =>
      simp only [Set.mem_ofPred_eq, onePointMap, mem_compl_iff, mem_singleton_iff,
        not_true_eq_false, iff_false]
      intro h
      have := data.d_injective (congrArg ClusterSpace.val h)
      omega
    | coe n =>
      simp only [onePointMap, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff,
          OnePoint.coe_ne_infty, not_false_eq_true]
  rw [heq, isClosed_compl_iff] at hcl
  have huniv : IsCompact (univ : Set ℕ) := by
    have := ((OnePoint.isOpen_iff_of_mem (mem_singleton (∞ : OnePoint ℕ))).mp hcl).2
    simpa only [OnePoint.coe_preimage_infty, compl_empty] using this
  exact Set.infinite_univ huniv.finite_of_discrete

/-- `ClusterSpace data` is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace (data : ClusterData E) :
    ¬LocallyHausdorffSpace (ClusterSpace data) := by
  intro hlh
  obtain ⟨s, hs_nhds, hs_t2⟩ := hlh.out (ClusterSpace.mk (data.d 0))
  obtain ⟨U, hUs, hUopen, hd0U⟩ := mem_nhds_iff.mp hs_nhds
  have hfinU : (range data.d \ (ClusterSpace.mk ⁻¹' U)).Finite :=
    hUopen.2.1 ⟨data.d 0, hd0U, ⟨0, rfl⟩⟩
  have hinf : (range data.d \ (ClusterSpace.mk ⁻¹' U) ∪ {data.d 0}).Finite :=
    hfinU.union (finite_singleton _)
  obtain ⟨y, hyD, hyNot⟩ := (data.infinite_range_d.sdiff hinf).nonempty
  obtain ⟨n, rfl⟩ := hyD
  have hdnU : ClusterSpace.mk (data := data) (data.d n) ∈ U := by
    by_contra h
    exact hyNot (Or.inl ⟨⟨n, rfl⟩, h⟩)
  have hne : (⟨ClusterSpace.mk (data.d 0), hUs hd0U⟩ : s) ≠
      ⟨ClusterSpace.mk (data.d n), hUs hdnU⟩ := by
    intro h
    apply hyNot
    exact Or.inr (congrArg (fun p : s ↦ p.val.val) h.symm)
  obtain ⟨V₀, V₁, hV₀, hV₁, h0V₀, hnV₁, hdisj⟩ := @t2_separation s _ hs_t2 _ _ hne
  obtain ⟨W₀, hW₀open, rfl⟩ := isOpen_induced_iff.mp hV₀
  obtain ⟨W₁, hW₁open, rfl⟩ := isOpen_induced_iff.mp hV₁
  have hfin0 : (range data.d \ (ClusterSpace.mk ⁻¹' (W₀ ∩ U))).Finite :=
    (hW₀open.inter hUopen).2.1 ⟨data.d 0, ⟨h0V₀, hd0U⟩, ⟨0, rfl⟩⟩
  have hfin1 : (range data.d \ (ClusterSpace.mk ⁻¹' (W₁ ∩ U))).Finite :=
    (hW₁open.inter hUopen).2.1 ⟨data.d n, ⟨hnV₁, hdnU⟩, ⟨n, rfl⟩⟩
  obtain ⟨w, hwD, hwNot⟩ := (data.infinite_range_d.sdiff (hfin0.union hfin1)).nonempty
  have hw0 : ClusterSpace.mk (data := data) w ∈ W₀ ∩ U := by
    by_contra h
    exact hwNot (Or.inl ⟨hwD, h⟩)
  have hw1 : ClusterSpace.mk (data := data) w ∈ W₁ ∩ U := by
    by_contra h
    exact hwNot (Or.inr ⟨hwD, h⟩)
  exact Set.disjoint_left.mp hdisj
    (show (⟨ClusterSpace.mk w, hUs hw0.2⟩ : s) ∈ Subtype.val ⁻¹' W₀ from hw0.1)
    (show (⟨ClusterSpace.mk w, hUs hw0.2⟩ : s) ∈ Subtype.val ⁻¹' W₁ from hw1.1)

/-- `ClusterSpace data` is not sober: `range (mk ∘ d)` is a closed irreducible set with no
generic point. -/
theorem not_soberSpace (data : ClusterData E) : ¬SoberSpace (ClusterSpace data) := by
  intro hsob
  let D : Set (ClusterSpace data) := ClusterSpace.mk '' range data.d
  have hDcl : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff]
    have hpre : ClusterSpace.mk (data := data) ⁻¹' Dᶜ = (range data.d)ᶜ := by
      ext y; simp [D]
    rw [hpre]
    refine ⟨data.isClosed_range_d.isOpen_compl, ?_, ?_⟩
    · rintro ⟨x, hx1, hx2⟩; exact (hx1 hx2).elim
    · intro _
      have : data.B \ (range data.d)ᶜ = ∅ := by
        ext y
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
        exact fun hyB hyD ↦ Set.disjoint_left.mp data.disjoint_B_range_d hyB hyD
      rw [this]; exact finite_empty
  have hDirr : IsIrreducible D := by
    refine ⟨⟨ClusterSpace.mk (data.d 0), ⟨data.d 0, ⟨0, rfl⟩, rfl⟩⟩, ?_⟩
    intro U V hU hV ⟨_, ⟨_, ⟨m, rfl⟩, rfl⟩, hmU⟩ ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, hnV⟩
    have hfinU : (range data.d \ (ClusterSpace.mk ⁻¹' U)).Finite :=
      hU.2.1 ⟨data.d m, hmU, ⟨m, rfl⟩⟩
    have hfinV : (range data.d \ (ClusterSpace.mk ⁻¹' V)).Finite :=
      hV.2.1 ⟨data.d n, hnV, ⟨n, rfl⟩⟩
    obtain ⟨w, hwD, hwNot⟩ := (data.infinite_range_d.sdiff (hfinU.union hfinV)).nonempty
    have hwU : ClusterSpace.mk (data := data) w ∈ U := by
      by_contra h; exact hwNot (Or.inl ⟨hwD, h⟩)
    have hwV : ClusterSpace.mk (data := data) w ∈ V := by
      by_contra h; exact hwNot (Or.inr ⟨hwD, h⟩)
    exact ⟨ClusterSpace.mk w, ⟨w, hwD, rfl⟩, hwU, hwV⟩
  obtain ⟨x, hx⟩ := hsob.sober hDirr hDcl
  have hclx : closure ({x} : Set (ClusterSpace data)) = {x} := isClosed_singleton.closure_eq
  have hDeq : D = {x} := hx.symm.trans hclx
  have h0 : ClusterSpace.mk (data := data) (data.d 0) ∈ ({x} : Set (ClusterSpace data)) :=
    hDeq ▸ ⟨data.d 0, ⟨0, rfl⟩, rfl⟩
  have h1 : ClusterSpace.mk (data := data) (data.d 1) ∈ ({x} : Set (ClusterSpace data)) :=
    hDeq ▸ ⟨data.d 1, ⟨1, rfl⟩, rfl⟩
  have heq : data.d 0 = data.d 1 :=
    congrArg ClusterSpace.val ((mem_singleton_iff.mp h0).trans (mem_singleton_iff.mp h1).symm)
  have := data.d_injective heq
  omega

/-! ### Failure of first countability and homogeneity -/

/-- `𝓝 (mk (d 0))` is not countably generated. -/
theorem not_isCountablyGenerated_nhds_d0 (data : ClusterData E) :
    ¬(𝓝 (ClusterSpace.mk (data := data) (data.d 0))).IsCountablyGenerated := by
  intro hcg
  obtain ⟨U, hUbase⟩ := (𝓝 (ClusterSpace.mk (data := data) (data.d 0))).exists_antitone_basis
  -- For each `j`, pick `k j` strictly increasing (hence injective) with `k j ≥ 1` and
  -- `mk (d (k j)) ∈ U j`.
  have hstep : ∀ (j : ℕ) (N : ℕ), ∃ k : ℕ, N < k ∧
      ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧
        ClusterSpace.mk (data := data) '' Metric.ball (data.d k) r ⊆ U j := by
    intro j N
    have hmem : U j ∈ 𝓝 (ClusterSpace.mk (data := data) (data.d 0)) := hUbase.mem j
    obtain ⟨W, hWU, hWopen, hd0W⟩ := mem_nhds_iff.mp hmem
    have hfin := hWopen.2.1 ⟨data.d 0, hd0W, ⟨0, rfl⟩⟩
    have hfinN : (data.d '' (Finset.range (N + 1) : Set ℕ)).Finite :=
      (Finset.finite_toSet _).image _
    obtain ⟨x, hxD, hxNot⟩ := (data.infinite_range_d.sdiff (hfin.union hfinN)).nonempty
    obtain ⟨k, rfl⟩ := hxD
    have hNk : N < k := by
      by_contra hle
      push Not at hle
      exact hxNot (Or.inr ⟨k, Finset.mem_range.mpr (by omega), rfl⟩)
    have hdkW : data.d k ∈ ClusterSpace.mk (data := data) ⁻¹' W := by
      by_contra h
      exact hxNot (Or.inl ⟨⟨k, rfl⟩, h⟩)
    obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hWopen.1 (data.d k) hdkW
    refine ⟨k, hNk, min r₀ (1 / 8), lt_min hr₀pos (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num), ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hWU (hr₀sub (Metric.ball_subset_ball (min_le_left _ _) hw))
  -- Build a strictly increasing sequence `k : ℕ → ℕ` recursively.
  let buildK : ℕ → ℕ := Nat.rec (hstep 0 0).choose (fun j prev ↦ (hstep (j + 1) prev).choose)
  have hbuildK_gt : ∀ j, buildK j < buildK (j + 1) := fun j ↦
    (hstep (j + 1) (buildK j)).choose_spec.1
  have hbuildK_strict : StrictMono buildK := strictMono_nat_of_lt_succ hbuildK_gt
  have hbuildK_ball : ∀ j, ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧
      ClusterSpace.mk (data := data) '' Metric.ball (data.d (buildK j)) r ⊆ U j := by
    intro j
    cases j with
    | zero => exact (hstep 0 0).choose_spec.2
    | succ j => exact (hstep (j + 1) (buildK j)).choose_spec.2
  have hy_exists : ∀ j : ℕ, ∃ y : E,
      dist y (data.d (buildK j)) < 1 / 4 ∧ y ≠ data.d (buildK j) ∧
      ClusterSpace.mk (data := data) y ∈ U j := by
    intro j
    obtain ⟨r, hrpos, hr4, hrsub⟩ := hbuildK_ball j
    obtain ⟨y, hyball, hyne⟩ := data.hdNotIsolated (buildK j) r hrpos
    exact ⟨y, lt_trans (Metric.mem_ball.mp hyball) hr4, hyne, hrsub ⟨y, hyball, rfl⟩⟩
  choose y hyDist hyNe hyMem using hy_exists
  -- `range y` is `1/2`-separated, hence closed in `E`.
  have hyClosed : IsClosed (range y) := by
    refine ClusterData.isClosed_of_sep (δ := 1 / 2) (by norm_num) ?_
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    have hij : i ≠ j := fun h ↦ hne (congrArg y h)
    have hki : buildK i ≠ buildK j := hbuildK_strict.injective.ne hij
    have h1 := data.hdSep (buildK i) (buildK j) hki
    have htri1 : dist (data.d (buildK i)) (data.d (buildK j)) ≤
        dist (data.d (buildK i)) (y j) + dist (y j) (data.d (buildK j)) := dist_triangle _ _ _
    have htri2 : dist (data.d (buildK i)) (y j) ≤
        dist (data.d (buildK i)) (y i) + dist (y i) (y j) := dist_triangle _ _ _
    have hi : dist (data.d (buildK i)) (y i) < 1 / 4 := by simpa [dist_comm] using hyDist i
    have hj : dist (y j) (data.d (buildK j)) < 1 / 4 := hyDist j
    linarith
  -- `range y` misses `range data.d`, `data.z`, and `data.B`.
  have hyDisjD : Disjoint (range y) (range data.d) := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨m, hm⟩
    rcases eq_or_ne (buildK i) m with hkm | hkm
    · exact hyNe i (hm.symm.trans (congrArg data.d (Eq.symm hkm)))
    · have h1 := data.hdSep (buildK i) m hkm
      have h2 := hyDist i
      rw [← hm, dist_comm] at h2
      linarith
  have hyNotZ : data.z ∉ range y := by
    rintro ⟨i, hi⟩
    have h1 := data.hzSep (buildK i)
    have h2 := hyDist i
    rw [hi] at h2
    linarith
  have hyDisjB : Disjoint (range y) data.B := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ hb
    have h1 := data.hBSep (buildK i) (y i) hb
    have h2 := hyDist i
    rw [dist_comm] at h2
    linarith
  let V : Set (ClusterSpace data) := ClusterSpace.mk '' (range y)ᶜ
  have hVopen : IsOpen V := by
    refine isOpen_image_mk hyClosed.isOpen_compl ?_ ?_
    · intro _
      have : range data.d \ (range y)ᶜ = ∅ := by
        ext w
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
        exact fun hwD hwY ↦ Set.disjoint_left.mp hyDisjD hwY hwD
      rw [this]; exact finite_empty
    · intro _
      have : data.B \ (range y)ᶜ = ∅ := by
        ext w
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
        exact fun hwB hwY ↦ Set.disjoint_left.mp hyDisjB hwY hwB
      rw [this]; exact finite_empty
  have hd0V : ClusterSpace.mk (data := data) (data.d 0) ∈ V :=
    ⟨data.d 0, fun h ↦ Set.disjoint_left.mp hyDisjD h ⟨0, rfl⟩, rfl⟩
  obtain ⟨j, hj⟩ := hUbase.mem_iff.mp (hVopen.mem_nhds hd0V)
  obtain ⟨w, hwNotY, hwy⟩ := hj (hyMem j)
  exact hwNotY ⟨j, congrArg ClusterSpace.val hwy.symm⟩

/-- `ClusterSpace data` is not first countable. -/
theorem not_firstCountableTopology (data : ClusterData E) :
    ¬FirstCountableTopology (ClusterSpace data) := fun h ↦
  not_isCountablyGenerated_nhds_d0 data (h.nhds_generated_countable _)

/-- At any point `g ∉ range data.d` with `g ≠ data.z`, the neighbourhood filter is countably
generated (it agrees with the metric neighbourhood filter). -/
theorem isCountablyGenerated_nhds_of_outside (data : ClusterData E) {g : E}
    (hgD : g ∉ range data.d) (hgZ : g ≠ data.z) :
    (𝓝 (ClusterSpace.mk (data := data) g)).IsCountablyGenerated := by
  have hcl : IsClosed (range data.d ∪ {data.z}) := data.isClosed_range_d.union isClosed_singleton
  have hgNot : g ∉ range data.d ∪ {data.z} := fun h ↦ h.elim hgD hgZ
  obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hcl.isOpen_compl g hgNot
  -- The balls `mk '' ball g (1 / (n + 1))` for small `n` form a countable neighbourhood basis.
  have hnhds : 𝓝 (ClusterSpace.mk (data := data) g) =
      Filter.map (ClusterSpace.mk (data := data)) (𝓝 g) := by
    refine le_antisymm ?_ (continuous_mk.continuousAt.tendsto)
    intro s hs
    obtain ⟨r, hrpos, hrsub⟩ := Metric.mem_nhds_iff.mp hs
    let r' := min r r₀
    have hr'pos : 0 < r' := lt_min hrpos hr₀pos
    have hball_open : IsOpen (ClusterSpace.mk (data := data) '' Metric.ball g r') := by
      refine isOpen_image_mk Metric.isOpen_ball ?_ ?_
      · rintro ⟨u, hu, huD⟩
        exact (hr₀sub (Metric.ball_subset_ball (min_le_right _ _) hu) (Or.inl huD)).elim
      · intro hz
        exact (hr₀sub (Metric.ball_subset_ball (min_le_right _ _) hz) (Or.inr rfl)).elim
    have hmem : ClusterSpace.mk (data := data) '' Metric.ball g r' ∈
        𝓝 (ClusterSpace.mk (data := data) g) :=
      hball_open.mem_nhds ⟨g, Metric.mem_ball_self hr'pos, rfl⟩
    exact Filter.mem_of_superset hmem (by
      rintro _ ⟨w, hw, rfl⟩
      exact hrsub (Metric.ball_subset_ball (min_le_left _ _) hw))
  rw [hnhds]
  infer_instance

/-- If `E` has any point outside `range data.d ∪ {data.z}`, then `ClusterSpace data` is not
homogeneous. -/
theorem not_homogeneousSpace (data : ClusterData E) {g : E}
    (hgD : g ∉ range data.d) (hgZ : g ≠ data.z) :
    ¬HomogeneousSpace (ClusterSpace data) := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (ClusterSpace.mk g) (ClusterSpace.mk (data.d 0))
  have hcg : (𝓝 (ClusterSpace.mk (data := data) g)).IsCountablyGenerated :=
    isCountablyGenerated_nhds_of_outside data hgD hgZ
  have hmap : Filter.map e (𝓝 (ClusterSpace.mk (data := data) g)) =
      𝓝 (ClusterSpace.mk (data := data) (data.d 0)) := by
    rw [← he]
    exact e.map_nhds_eq _
  have hcg0 : (𝓝 (ClusterSpace.mk (data := data) (data.d 0))).IsCountablyGenerated := by
    rw [← hmap]
    infer_instance
  exact not_isCountablyGenerated_nhds_d0 data hcg0

/-! ### Non-`G_δ` point at `z` when `B` is uncountable -/

/-- When `B` is uncountable, `{mk z}` is not a `G_δ` set. -/
theorem not_isGδ_singleton_z (data : ClusterData E) (hBunc : ¬data.B.Countable) :
    ¬IsGδ ({ClusterSpace.mk (data := data) data.z} : Set (ClusterSpace data)) := by
  intro hgδ
  rw [isGδ_iff_eq_iInter_nat] at hgδ
  obtain ⟨U, hUopen, hUeq⟩ := hgδ
  have hfin : ∀ n : ℕ, (data.B \ (ClusterSpace.mk (data := data) ⁻¹' U n)).Finite := by
    intro n
    have hz : ClusterSpace.mk (data := data) data.z ∈ U n := by
      have : ClusterSpace.mk (data := data) data.z ∈ ⋂ m, U m := by
        rw [← hUeq]; exact mem_singleton _
      exact mem_iInter.mp this n
    exact (hUopen n).2.2 hz
  have hcnt : (⋃ n : ℕ, data.B \ (ClusterSpace.mk (data := data) ⁻¹' U n)).Countable :=
    countable_iUnion fun n ↦ (hfin n).countable
  have hne : (data.B \ ⋃ n : ℕ, data.B \ (ClusterSpace.mk (data := data) ⁻¹' U n)).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hBunc (hcnt.mono hemp)
  obtain ⟨b, hbB, hbNot⟩ := hne
  have hbU : ClusterSpace.mk (data := data) b ∈ ⋂ n : ℕ, U n := by
    rw [mem_iInter]
    intro n
    by_contra h
    exact hbNot (mem_iUnion.mpr ⟨n, hbB, h⟩)
  rw [← hUeq, mem_singleton_iff] at hbU
  have hbz : b = data.z := congrArg ClusterSpace.val hbU
  exact data.hzNotMemB (hbz ▸ hbB)

/-- When `B` is uncountable, `ClusterSpace data` does not have `G_δ` points. -/
theorem not_gdelta_points (data : ClusterData E) (hBunc : ¬data.B.Countable) :
    ¬∀ x : ClusterSpace data, IsGδ ({x} : Set (ClusterSpace data)) := fun h ↦
  not_isGδ_singleton_z data hBunc (h (ClusterSpace.mk data.z))

/-! ### Semiregularity -/

/-- Helper: `interior (closure (interior (closure V))) = interior (closure V)`. -/
private theorem interior_closure_regular {X : Type*} [TopologicalSpace X] (V : Set X) :
    interior (closure (interior (closure V))) = interior (closure V) := by
  refine subset_antisymm ?_ ?_
  · exact interior_mono (closure_minimal interior_subset isClosed_closure)
  · exact interior_maximal (subset_closure.trans (closure_mono subset_rfl)) isOpen_interior

/-- Regular-open neighbourhood inside `W` at a point `x₀ ∈ range data.d`. -/
private theorem semiregular_at_d (data : ClusterData E) {x₀ : E} {W : Set (ClusterSpace data)}
    (hWopen : IsOpen W) (hxW : ClusterSpace.mk (data := data) x₀ ∈ W) (hxD : x₀ ∈ range data.d) :
    ∃ V : Set (ClusterSpace data), IsOpen V ∧ ClusterSpace.mk x₀ ∈ V ∧
      interior (closure V) ⊆ W := by
  have hfin : (range data.d \ (ClusterSpace.mk ⁻¹' W)).Finite :=
    hWopen.2.1 ⟨x₀, hxW, hxD⟩
  have hr_exists : ∀ n : ℕ, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W →
      ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧ Metric.closedBall (data.d n) r ⊆ ClusterSpace.mk ⁻¹' W := by
    intro n hn
    obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hWopen.1 (data.d n) hn
    refine ⟨min (r₀ / 2) (1 / 8), lt_min (by linarith) (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num), ?_⟩
    exact (Metric.closedBall_subset_ball (lt_of_le_of_lt (min_le_left _ _) (by linarith))).trans
      hr₀sub
  classical
  let r : ℕ → ℝ := fun n ↦
    if h : data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W then (hr_exists n h).choose else 0
  have hr_pos : ∀ n, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W → 0 < r n := by
    intro n h; simp only [r, h, ↓reduceDIte]; exact (hr_exists n h).choose_spec.1
  have hr_lt : ∀ n, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W → r n < 1 / 4 := by
    intro n h; simp only [r, h, ↓reduceDIte]; exact (hr_exists n h).choose_spec.2.1
  have hr_sub : ∀ n, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W →
      Metric.closedBall (data.d n) (r n) ⊆ ClusterSpace.mk ⁻¹' W := by
    intro n h; simp only [r, h, ↓reduceDIte]; exact (hr_exists n h).choose_spec.2.2
  let V₀ : Set E := ⋃ (n : ℕ) (_ : data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W),
    Metric.ball (data.d n) (r n)
  let C₀ : Set E := ⋃ (n : ℕ) (_ : data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W),
    Metric.closedBall (data.d n) (r n)
  let F : Set E := range data.d \ (ClusterSpace.mk ⁻¹' W)
  have hV₀open : IsOpen V₀ := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  have hV₀notZ : data.z ∉ V₀ := by
    simp only [V₀, mem_iUnion, Metric.mem_ball, not_exists]
    intro n hn hlt
    linarith [data.hzSep n, hr_lt n hn]
  have hVopen : IsOpen (ClusterSpace.mk (data := data) '' V₀) := by
    refine isOpen_image_mk hV₀open (fun _ ↦ ?_) (fun hz ↦ (hV₀notZ hz).elim)
    refine hfin.subset ?_
    rintro _ ⟨⟨n, rfl⟩, hnot⟩
    refine ⟨⟨n, rfl⟩, fun hnW ↦ hnot ?_⟩
    exact mem_iUnion₂.mpr ⟨n, hnW, Metric.mem_ball_self (hr_pos n hnW)⟩
  have hxV : ClusterSpace.mk (data := data) x₀ ∈ ClusterSpace.mk '' V₀ := by
    obtain ⟨n, rfl⟩ := hxD
    exact ⟨data.d n, mem_iUnion₂.mpr ⟨n, hxW, Metric.mem_ball_self (hr_pos n hxW)⟩, rfl⟩
  have hC₀cl : IsClosed C₀ := by
    rw [← isOpen_compl_iff, Metric.isOpen_iff]
    intro p hp
    by_cases hnear : ∃ n : ℕ, data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W ∧
        dist p (data.d n) < 1 / 2
    · obtain ⟨n, hnW, hpn⟩ := hnear
      have hgt : r n < dist p (data.d n) := by
        by_contra hle
        push Not at hle
        exact hp (mem_iUnion₂.mpr ⟨n, hnW, hle⟩)
      refine ⟨min (dist p (data.d n) - r n) (1 / 4), lt_min (by linarith) (by norm_num),
        fun q hq hqC ↦ ?_⟩
      rw [Metric.mem_ball] at hq
      obtain ⟨m, hmW, hqm⟩ := mem_iUnion₂.mp hqC
      rw [Metric.mem_closedBall] at hqm
      by_cases hmn : m = n
      · subst hmn
        have htri : dist p (data.d m) ≤ dist p q + dist q (data.d m) := dist_triangle _ _ _
        have hq1 : dist p q < dist p (data.d m) - r m := by
          rw [dist_comm]; exact lt_of_lt_of_le hq (min_le_left _ _)
        linarith
      · have h1 := data.hdSep m n hmn
        have hq2 : dist q p < 1 / 4 := lt_of_lt_of_le hq (min_le_right _ _)
        have htri1 : dist (data.d m) (data.d n) ≤ dist (data.d m) p + dist p (data.d n) :=
          dist_triangle _ _ _
        have htri2 : dist (data.d m) p ≤ dist (data.d m) q + dist q p :=
          dist_triangle _ _ _
        rw [dist_comm (data.d m) q] at htri2
        linarith [hr_lt m hmW]
    · push Not at hnear
      refine ⟨1 / 4, by norm_num, fun q hq hqC ↦ ?_⟩
      rw [Metric.mem_ball] at hq
      obtain ⟨m, hmW, hqm⟩ := mem_iUnion₂.mp hqC
      rw [Metric.mem_closedBall] at hqm
      have htri : dist p (data.d m) ≤ dist p q + dist q (data.d m) := dist_triangle _ _ _
      rw [dist_comm p q] at htri
      linarith [hnear m hmW, hr_lt m hmW]
  have hCFcl : IsClosed (ClusterSpace.mk (data := data) '' (C₀ ∪ F)) := by
    rw [← isOpen_compl_iff]
    have hcompl : (ClusterSpace.mk (data := data) '' (C₀ ∪ F))ᶜ =
        ClusterSpace.mk '' (C₀ ∪ F)ᶜ := by
      ext ⟨u⟩; simp only [mem_compl_iff, mem_image, mem_union, mk.injEq, exists_eq_right, not_or,
          compl_sup, mem_inter_iff]
    rw [hcompl]
    refine isOpen_image_mk (hC₀cl.union hfin.isClosed).isOpen_compl ?_ ?_
    · rintro ⟨u, hu, ⟨n, rfl⟩⟩
      by_cases hnW : data.d n ∈ ClusterSpace.mk (data := data) ⁻¹' W
      · exact (hu (Or.inl (mem_iUnion₂.mpr
          ⟨n, hnW, Metric.mem_closedBall_self (hr_pos n hnW).le⟩))).elim
      · exact (hu (Or.inr ⟨⟨n, rfl⟩, hnW⟩)).elim
    · intro _
      have : data.B \ (C₀ ∪ F)ᶜ = ∅ := by
        ext u
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false,
          not_and]
        rintro huB (huC | huF)
        · obtain ⟨n, hnW, hun⟩ := mem_iUnion₂.mp huC
          rw [Metric.mem_closedBall, dist_comm] at hun
          linarith [data.hBSep n u huB, hr_lt n hnW]
        · exact Set.disjoint_left.mp data.disjoint_B_range_d huB huF.1
      rw [this]; exact finite_empty
  have hcl_sub : closure (ClusterSpace.mk (data := data) '' V₀) ⊆
      ClusterSpace.mk '' (C₀ ∪ F) := by
    refine closure_minimal ?_ hCFcl
    rintro _ ⟨u, hu, rfl⟩
    obtain ⟨n, hnW, hun⟩ := mem_iUnion₂.mp hu
    exact ⟨u, Or.inl (mem_iUnion₂.mpr ⟨n, hnW, Metric.ball_subset_closedBall hun⟩), rfl⟩
  refine ⟨ClusterSpace.mk '' V₀, hVopen, hxV, fun y hy ↦ ?_⟩
  have hyCF : y ∈ ClusterSpace.mk '' (C₀ ∪ F) := hcl_sub (interior_subset hy)
  obtain ⟨u, huCF, rfl⟩ := hyCF
  rcases huCF with huC | huF
  · obtain ⟨n, hnW, hun⟩ := mem_iUnion₂.mp huC
    exact hr_sub n hnW hun
  · obtain ⟨⟨m, rfl⟩, hmNotW⟩ := huF
    have hIntOpen : IsOpen (interior (closure (ClusterSpace.mk (data := data) '' V₀))) :=
      isOpen_interior
    have hopen_int : IsOpen (ClusterSpace.mk (data := data) ⁻¹'
        interior (closure (ClusterSpace.mk '' V₀))) := hIntOpen.1
    obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hopen_int (data.d m) hy
    obtain ⟨q, hqball, hqne⟩ :=
      data.hdNotIsolated m (min ε (1 / 4)) (lt_min hεpos (by norm_num))
    have hqCF : ClusterSpace.mk (data := data) q ∈ ClusterSpace.mk '' (C₀ ∪ F) :=
      hcl_sub (interior_subset (hεsub (Metric.ball_subset_ball (min_le_left _ _) hqball)))
    obtain ⟨w, hwCF, hwq⟩ := hqCF
    have hEq : w = q := congrArg ClusterSpace.val hwq
    rw [hEq] at hwCF
    have hq4 : dist q (data.d m) < 1 / 4 :=
      lt_of_lt_of_le (Metric.mem_ball.mp hqball) (min_le_right _ _)
    rcases hwCF with hqC | hqF
    · obtain ⟨n, hnW, hqn⟩ := mem_iUnion₂.mp hqC
      rw [Metric.mem_closedBall] at hqn
      have hnm : n ≠ m := fun h ↦ hmNotW (h ▸ hnW)
      have h1 := data.hdSep n m hnm
      have htri : dist (data.d n) (data.d m) ≤ dist (data.d n) q + dist q (data.d m) :=
        dist_triangle _ _ _
      rw [dist_comm (data.d n) q] at htri
      linarith [hr_lt n hnW]
    · obtain ⟨⟨n, rfl⟩, _⟩ := hqF
      have hnm : n ≠ m := fun h ↦ hqne (congrArg data.d h)
      linarith [data.hdSep n m hnm]

/-- Regular-open neighbourhood inside `W` at a point `x₀ ∉ range data.d ∪ {data.z}`. -/
private theorem semiregular_at_outside (data : ClusterData E)
    (hBInf : data.B = ∅ ∨ ∀ x : E, ∃ r > 0, (data.B \ Metric.closedBall x r).Infinite)
    {x₀ : E} {W : Set (ClusterSpace data)}
    (hWopen : IsOpen W) (hxW : ClusterSpace.mk (data := data) x₀ ∈ W)
    (hxD : x₀ ∉ range data.d) (hxZ : x₀ ≠ data.z) :
    ∃ V : Set (ClusterSpace data), IsOpen V ∧ ClusterSpace.mk x₀ ∈ V ∧
      interior (closure V) ⊆ W := by
  have hclDZ : IsClosed (range data.d ∪ {data.z}) :=
    data.isClosed_range_d.union isClosed_singleton
  obtain ⟨r₁, hr₁pos, hr₁sub⟩ :=
    Metric.isOpen_iff.mp (hWopen.1.inter hclDZ.isOpen_compl) x₀ ⟨hxW, fun h ↦ h.elim hxD hxZ⟩
  have hrB : ∃ r₂ > 0, data.B = ∅ ∨ (data.B \ Metric.closedBall x₀ r₂).Infinite := by
    rcases hBInf with hBempty | hInf
    · exact ⟨1, zero_lt_one, Or.inl hBempty⟩
    · obtain ⟨r₂, hr₂pos, hr₂inf⟩ := hInf x₀
      exact ⟨r₂, hr₂pos, Or.inr hr₂inf⟩
  obtain ⟨r₂, hr₂pos, hr₂B⟩ := hrB
  let r := min (r₁ / 2) r₂
  have hrpos : 0 < r := lt_min (by linarith) hr₂pos
  have hcb_sub : Metric.closedBall x₀ r ⊆
      (ClusterSpace.mk (data := data) ⁻¹' W) ∩ (range data.d ∪ {data.z})ᶜ :=
    (Metric.closedBall_subset_ball
      (lt_of_le_of_lt (min_le_left _ _) (by linarith))).trans hr₁sub
  have hball_open : IsOpen (ClusterSpace.mk (data := data) '' Metric.ball x₀ r) := by
    refine isOpen_image_mk Metric.isOpen_ball ?_ ?_
    · rintro ⟨u, hu, huD⟩
      exact ((hcb_sub (Metric.ball_subset_closedBall hu)).2 (Or.inl huD)).elim
    · intro hz
      exact ((hcb_sub (Metric.ball_subset_closedBall hz)).2 (Or.inr rfl)).elim
  have hcl_z : IsClosed (ClusterSpace.mk (data := data) ''
      (Metric.closedBall x₀ r ∪ {data.z})) := by
    rw [← isOpen_compl_iff]
    have hcompl : (ClusterSpace.mk (data := data) ''
        (Metric.closedBall x₀ r ∪ {data.z}))ᶜ =
        ClusterSpace.mk '' (Metric.closedBall x₀ r ∪ {data.z})ᶜ := by
      ext ⟨u⟩; simp only [union_singleton, image_insert_eq, mem_compl_iff, mem_insert_iff,
          mk.injEq, mem_image, mem_closedBall, exists_eq_right, not_or, not_le]
    rw [hcompl]
    refine isOpen_image_mk (Metric.isClosed_closedBall.union isClosed_singleton).isOpen_compl
      ?_ (fun hz ↦ (hz (Or.inr rfl)).elim)
    intro _
    have : range data.d \ (Metric.closedBall x₀ r ∪ {data.z})ᶜ = ∅ := by
      ext u
      simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
      rintro huD (huCB | rfl)
      · exact (hcb_sub huCB).2 (Or.inl huD)
      · exact data.z_notMem_range_d huD
    rw [this]; exact finite_empty
  have hcl_sub : closure (ClusterSpace.mk (data := data) '' Metric.ball x₀ r) ⊆
      ClusterSpace.mk '' (Metric.closedBall x₀ r ∪ {data.z}) := by
    refine closure_minimal ?_ hcl_z
    rintro _ ⟨u, hu, rfl⟩
    exact ⟨u, Or.inl (Metric.ball_subset_closedBall hu), rfl⟩
  refine ⟨ClusterSpace.mk '' Metric.ball x₀ r, hball_open,
    ⟨x₀, Metric.mem_ball_self hrpos, rfl⟩, fun y hy ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hcl_sub (interior_subset hy)
  rcases hu with huCB | rfl
  · exact (hcb_sub huCB).1
  · rcases hr₂B with hBempty | hBinf'
    · have hcl_only : IsClosed (ClusterSpace.mk (data := data) '' Metric.closedBall x₀ r) := by
        rw [← isOpen_compl_iff]
        have hcompl : (ClusterSpace.mk (data := data) '' Metric.closedBall x₀ r)ᶜ =
            ClusterSpace.mk '' (Metric.closedBall x₀ r)ᶜ := by
          ext ⟨u⟩; simp only [mem_compl_iff, mem_image, mem_closedBall, mk.injEq, exists_eq_right,
              not_le]
        rw [hcompl]
        refine isOpen_image_mk Metric.isClosed_closedBall.isOpen_compl ?_
          (fun _ ↦ by simp [hBempty])
        intro _
        have : range data.d \ (Metric.closedBall x₀ r)ᶜ = ∅ := by
          ext u
          simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false,
            not_and]
          exact fun huD huCB ↦ (hcb_sub huCB).2 (Or.inl huD)
        rw [this]; exact finite_empty
      have hz_in : ClusterSpace.mk (data := data) data.z ∈
          ClusterSpace.mk '' Metric.closedBall x₀ r := by
        refine closure_minimal ?_ hcl_only (interior_subset hy)
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨u, Metric.ball_subset_closedBall hu, rfl⟩
      obtain ⟨w, hwCB, hwz⟩ := hz_in
      have hEq : w = data.z := congrArg ClusterSpace.val hwz
      subst hEq
      exact ((hcb_sub hwCB).2 (Or.inr rfl)).elim
    · have hIntOpen : IsOpen (interior (closure
          (ClusterSpace.mk (data := data) '' Metric.ball x₀ r))) := isOpen_interior
      have hfinB : (data.B \ (ClusterSpace.mk (data := data) ⁻¹'
          interior (closure (ClusterSpace.mk '' Metric.ball x₀ r)))).Finite :=
        hIntOpen.2.2 hy
      have hsubB : data.B \ Metric.closedBall x₀ r₂ ⊆
          data.B \ (ClusterSpace.mk (data := data) ⁻¹'
            interior (closure (ClusterSpace.mk '' Metric.ball x₀ r))) := by
        intro b ⟨hbB, hbNot⟩
        refine ⟨hbB, fun hbInt ↦ ?_⟩
        obtain ⟨w, hw, hwb⟩ := hcl_sub (interior_subset hbInt)
        have hEq : w = b := congrArg ClusterSpace.val hwb
        subst hEq
        rcases hw with hwCB | rfl
        · exact hbNot (Metric.closedBall_subset_closedBall (min_le_right _ _) hwCB)
        · exact data.hzNotMemB hbB
      exact (hBinf' (hfinB.subset hsubB)).elim

/-- Semiregularity of `ClusterSpace data`, assuming the two `B`-side conditions (both automatic
when `B = ∅`). -/
theorem semiregularSpace (data : ClusterData E)
    (hBInf : data.B = ∅ ∨ ∀ x : E, ∃ r > 0, (data.B \ Metric.closedBall x r).Infinite)
    (hZ : data.B = ∅ ∨
      ∀ W : Set (ClusterSpace data), IsOpen W → ClusterSpace.mk data.z ∈ W →
        ∃ V : Set (ClusterSpace data), IsOpen V ∧ ClusterSpace.mk data.z ∈ V ∧
          interior (closure V) ⊆ W) :
    SemiregularSpace (ClusterSpace data) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro s hs
    rw [← hs]
    exact isOpen_interior
  · intro x W hxW hWopen
    suffices ∃ V : Set (ClusterSpace data), IsOpen V ∧ x ∈ V ∧ interior (closure V) ⊆ W by
      obtain ⟨V, hVopen, hxV, hVsub⟩ := this
      refine ⟨interior (closure V), interior_closure_regular V, ?_, hVsub⟩
      exact interior_maximal subset_closure hVopen hxV
    obtain ⟨x₀⟩ := x
    by_cases hxD : x₀ ∈ range data.d
    · exact semiregular_at_d data hWopen hxW hxD
    · by_cases hxZ : x₀ = data.z
      · subst hxZ
        rcases hZ with hBempty | hZcase
        · obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hWopen.1 data.z hxW
          let r := min (r₀ / 2) (1 / 2)
          have hrpos : 0 < r := lt_min (by linarith) (by norm_num)
          have hball_open : IsOpen (ClusterSpace.mk (data := data) '' Metric.ball data.z r) := by
            refine isOpen_image_mk Metric.isOpen_ball ?_ (fun _ ↦ by simp [hBempty])
            rintro ⟨u, hu, ⟨n, rfl⟩⟩
            have h1 := data.hzSep n
            have h2 : dist (data.d n) data.z < 1 / 2 :=
              lt_of_lt_of_le (Metric.mem_ball.mp hu) (min_le_right _ _)
            rw [dist_comm] at h2
            linarith
          have hcl : IsClosed (ClusterSpace.mk (data := data) '' Metric.closedBall data.z r) := by
            rw [← isOpen_compl_iff]
            have hcompl : (ClusterSpace.mk (data := data) '' Metric.closedBall data.z r)ᶜ =
                ClusterSpace.mk '' (Metric.closedBall data.z r)ᶜ := by
              ext ⟨u⟩; simp only [mem_compl_iff, mem_image, mem_closedBall, mk.injEq,
                  exists_eq_right, not_le]
            rw [hcompl]
            refine isOpen_image_mk Metric.isClosed_closedBall.isOpen_compl ?_
              (fun _ ↦ by simp [hBempty])
            intro _
            have : range data.d \ (Metric.closedBall data.z r)ᶜ = ∅ := by
              ext u
              simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false,
                not_and]
              rintro ⟨n, rfl⟩ hle
              have h1 := data.hzSep n
              have h2 : dist (data.d n) data.z ≤ 1 / 2 := le_trans hle (min_le_right _ _)
              rw [dist_comm] at h2
              linarith
            rw [this]; exact finite_empty
          refine ⟨ClusterSpace.mk '' Metric.ball data.z r, hball_open,
            ⟨data.z, Metric.mem_ball_self hrpos, rfl⟩, ?_⟩
          refine interior_subset.trans ((closure_minimal ?_ hcl).trans ?_)
          · rintro _ ⟨u, hu, rfl⟩; exact ⟨u, Metric.ball_subset_closedBall hu, rfl⟩
          · rintro _ ⟨u, hu, rfl⟩
            exact hr₀sub (Metric.closedBall_subset_ball
              (lt_of_le_of_lt (min_le_left _ _) (by linarith)) hu)
        · exact hZcase W hWopen hxW
      · exact semiregular_at_outside data hBInf hWopen hxW hxD hxZ

end ClusterSpace

/-! ### Homology obstructions from circle retractions -/

/-- A constant continuous map induces the zero map on first singular homology. -/
theorem singularHomologyMap_const_eq_zero {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (y₀ : Y) (x : SingularHomology ℤ X 1) :
    singularHomologyMap ℤ (ContinuousMap.const X y₀) 1 x = 0 := by
  let f₁ : C(X, PUnit) := ContinuousMap.const X PUnit.unit
  let f₂ : C(PUnit, Y) := ContinuousMap.const PUnit y₀
  have hcomp : ContinuousMap.const X y₀ = f₂.comp f₁ := rfl
  rw [hcomp, singularHomologyMap_comp]
  have hsub : Subsingleton (SingularHomology ℤ PUnit 1) :=
    totallyDisconnected_singularHomology_subsingleton ℤ (by omega)
  change (singularHomologyMap ℤ f₂ 1) ((singularHomologyMap ℤ f₁ 1) x) = 0
  rw [Subsingleton.elim ((singularHomologyMap ℤ f₁ 1) x) 0, map_zero]

/-- If `Circle` is a retract of `X`, then `X` does not have trivial first homology. -/
theorem not_trivialFirstHomology_of_retract_circle {X : Type} [TopologicalSpace X]
    (i : C(Circle, X)) (r : C(X, Circle)) (hri : r.comp i = ContinuousMap.id Circle) :
    ¬TrivialFirstHomologySpace X := by
  intro htriv
  have hsubX : Subsingleton (SingularHomology ℤ X 1) := htriv.out
  apply CWManifolds.circle_not_trivialFirstHomology
  refine ⟨⟨fun a b ↦ ?_⟩⟩
  have hmap : singularHomologyMap ℤ i 1 ≫ singularHomologyMap ℤ r 1 =
      𝟙 (SingularHomology ℤ Circle 1) := by
    rw [← singularHomologyMap_comp, hri, singularHomologyMap_id]
  have ha : singularHomologyMap ℤ r 1 (singularHomologyMap ℤ i 1 a) = a :=
    congrArg (fun f ↦ f a) hmap
  have hb : singularHomologyMap ℤ r 1 (singularHomologyMap ℤ i 1 b) = b :=
    congrArg (fun f ↦ f b) hmap
  rw [← ha, ← hb, Subsingleton.elim (singularHomologyMap ℤ i 1 a) (singularHomologyMap ℤ i 1 b)]

/-- If `X` admits a `ℤ`-indexed family of circle inclusions `j n : Circle → X` and continuous
projections `p n : X → Circle` with `p n ∘ j n = id` and `p n ∘ j m` constant for `m ≠ n`, then
`X` does not have finitely generated homology. -/
theorem not_finitelyGeneratedHomology_of_circle_family {X : Type} [TopologicalSpace X]
    (j : ℤ → C(Circle, X)) (p : ℤ → C(X, Circle))
    (hself : ∀ n : ℤ, (p n).comp (j n) = ContinuousMap.id Circle)
    (hne : ∀ m n : ℤ, m ≠ n → ∃ c : Circle, (p n).comp (j m) = ContinuousMap.const Circle c) :
    ¬FinitelyGeneratedHomologySpace X := by
  intro hfg
  -- Obtain a nonzero element `x₀ ∈ H₁(S¹; ℤ)`.
  have hnotSub : ¬Subsingleton (SingularHomology ℤ Circle 1) := fun h ↦
    CWManifolds.circle_not_trivialFirstHomology ⟨h⟩
  have : Nontrivial (SingularHomology ℤ Circle 1) := not_subsingleton_iff_nontrivial.mp hnotSub
  obtain ⟨a, b, hab⟩ := exists_pair_ne (SingularHomology ℤ Circle 1)
  let x₀ : SingularHomology ℤ Circle 1 := a - b
  have hx₀ : x₀ ≠ 0 := sub_ne_zero.mpr hab
  -- `c n := (j n)_* x₀ ∈ H₁(X; ℤ)`.
  let c : ℤ → SingularHomology ℤ X 1 := fun n ↦ singularHomologyMap ℤ (j n) 1 x₀
  -- Since `H₁(X; ℤ)` is finitely generated over the Noetherian ring `ℤ`, its submodule
  -- `N = span (range c)` is finitely generated, hence spanned by `c '' F` for some `F : Finset ℤ`.
  have hfin : Module.Finite ℤ (SingularHomology ℤ X 1) := hfg.fg 1
  have hnoeth : IsNoetherian ℤ (SingularHomology ℤ X 1) :=
    isNoetherian_of_isNoetherianRing_of_finite ℤ (SingularHomology ℤ X 1)
  let N : Submodule ℤ (SingularHomology ℤ X 1) := Submodule.span ℤ (range c)
  have hNfg : N.FG := IsNoetherian.noetherian N
  obtain ⟨S, hS⟩ := hNfg
  have hSsub : ∀ s ∈ S, ∃ F : Finset ℤ, s ∈ Submodule.span ℤ (c '' (F : Set ℤ)) := by
    intro s hs
    have hsN : s ∈ N := by
      rw [← hS]; exact Submodule.subset_span hs
    obtain ⟨T, hTsub, hsT⟩ := Submodule.mem_span_finite_of_mem_span hsN
    classical
    have hchoose : ∀ t ∈ T, ∃ n : ℤ, c n = t := fun t ht ↦ hTsub ht
    let F : Finset ℤ := T.attach.image fun t ↦ (hchoose t.val t.property).choose
    refine ⟨F, Submodule.span_mono ?_ hsT⟩
    intro t ht
    exact ⟨(hchoose t ht).choose, Finset.mem_image.mpr ⟨⟨t, ht⟩, Finset.mem_attach _ _, rfl⟩,
      (hchoose t ht).choose_spec⟩
  classical
  let Fbig : Finset ℤ := S.biUnion fun s ↦ if h : s ∈ S then (hSsub s h).choose else ∅
  have hNle : N ≤ Submodule.span ℤ (c '' (Fbig : Set ℤ)) := by
    rw [← hS, Submodule.span_le]
    intro s hs
    have hsub := (hSsub s hs).choose_spec
    refine Submodule.span_mono (image_mono ?_) hsub
    intro n hn
    refine Finset.mem_biUnion.mpr ⟨s, hs, ?_⟩
    split_ifs with h
    · exact hn
    · exact (h hs).elim
  -- Pick `n₀ ∉ Fbig`.
  obtain ⟨n₀, hn₀⟩ := Infinite.exists_notMem_finset Fbig
  have hcn₀ : c n₀ ∈ Submodule.span ℤ (c '' (Fbig : Set ℤ)) :=
    hNle (Submodule.subset_span ⟨n₀, rfl⟩)
  -- Apply `(p n₀)_*` to `c n₀`: it vanishes on `span (c '' Fbig)` yet equals `x₀ ≠ 0`.
  have hzero : ∀ v ∈ Submodule.span ℤ (c '' (Fbig : Set ℤ)),
      singularHomologyMap ℤ (p n₀) 1 v = 0 := by
    intro v hv
    refine Submodule.span_induction ?_ (map_zero _) (fun u w _ _ hu hw ↦ by simp [hu, hw])
      (fun r u _ hu ↦ by simp [hu]) hv
    rintro _ ⟨m, hmF, rfl⟩
    have hmn₀ : m ≠ n₀ := fun h ↦ hn₀ (h ▸ hmF)
    obtain ⟨y₀, hy₀⟩ := hne m n₀ hmn₀
    change (singularHomologyMap ℤ (j m) 1 ≫ singularHomologyMap ℤ (p n₀) 1) x₀ = 0
    rw [← singularHomologyMap_comp, hy₀]
    exact singularHomologyMap_const_eq_zero y₀ x₀
  have h0 := hzero (c n₀) hcn₀
  have h1 : singularHomologyMap ℤ (p n₀) 1 (c n₀) = x₀ := by
    change (singularHomologyMap ℤ (j n₀) 1 ≫ singularHomologyMap ℤ (p n₀) 1) x₀ = x₀
    rw [← singularHomologyMap_comp, hself n₀, singularHomologyMap_id]
    rfl
  exact hx₀ (h1.symm.trans h0)

end TopologyByExample.ClusterSequence
