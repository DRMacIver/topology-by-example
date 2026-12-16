/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.LinearAlgebra.Finsupp.Supported
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Fin.Tuple
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Subpath
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.CWComplexes.Bundle01
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.CWComplexes.Bundle03`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CWSubdivision
section _Consolidated_001

/-!
# Metric control of singular subdivision

Subdivision of the standard simplex shrinks the mesh geometrically.
Uniform continuity transfers the estimate to each singular simplex of a finite chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Convexity

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X : Type*} [MetricSpace X] {n : ℕ}

private theorem small_single (s : C(StdSimplex ℝ (Fin (n + 1)), X)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ k ≥ N, ∀ t ∈ (((sdSingular ℚ X n) ^ k) (Finsupp.single s 1)).support,
      (∀ x y, dist (t x) (t y) < ε) ∧ Set.range t ⊆ Set.range s := by
  classical
  let emb : StdSimplex ℝ (Fin (n + 1)) → (Fin (n + 1) → ℝ) := fun x j ↦ x.weights j
  have hemb : Topology.IsEmbedding emb :=
    StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))
  let e := hemb.toHomeomorph
  have : CompactSpace (Set.range emb) := isCompact_iff_compactSpace.mp
    (isCompact_range hemb.continuous)
  obtain ⟨δ, hδ, hdist⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (s.continuous.comp e.symm.continuous)) ε hε
  have hs (a b : StdSimplex ℝ (Fin (n + 1))) (hab : simplexDist a b < δ) :
      dist (s a) (s b) < ε := by
    simpa only [Function.comp_apply, e.symm_apply_apply] using
      hdist (a := e a) (b := e b) hab
  have hratio : (n : ℝ) / (n + 1) < 1 := by
    rw [div_lt_one (by positivity)]
    linarith
  have hpos : 0 ≤ (n : ℝ) / (n + 1) := by positivity
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1
    ((tendsto_pow_atTop_nhds_zero_of_lt_one hpos hratio).eventually (gt_mem_nhds hδ))
  refine ⟨N, fun k hk t ht ↦ ?_⟩
  rw [sdSingular_pow_single] at ht
  obtain ⟨g, hg, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support ht)
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hg)
  have hstd : HasMesh (StdSimplex.single : Fin (n + 1) → StdSimplex ℝ (Fin (n + 1))) 1 := by
    intro i j
    rw [simplexDist_le_iff zero_le_one]
    intro l
    simp only [StdSimplex.single, Finsupp.single_apply]
    split_ifs <;> norm_num
  have hmesh := sdAff_pow_support_mesh ℚ n n k StdSimplex.single u hu 1 zero_le_one hstd
  rw [mul_one] at hmesh
  refine ⟨fun x y ↦ hs (affineSimplex u x) (affineSimplex u y) ?_, ?_⟩
  · exact (simplexDist_affineSimplex_le (pow_nonneg hpos k) hmesh x y).trans_lt (hN k hk)
  · rintro _ ⟨x, rfl⟩
    exact ⟨affineSimplex u x, rfl⟩

/-- Every sufficiently deep subdivision of a chain is supported on simplices of diameter
less than `ε`, each contained in the image of some simplex of the original chain. -/
theorem subdivision_small (c : ConcreteChain ℚ X n) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ k ≥ N, ∀ t ∈ (((sdSingular ℚ X n) ^ k) c).support,
      (∀ x y, dist (t x) (t y) < ε) ∧ ∃ s ∈ c.support, Set.range t ⊆ Set.range s := by
  classical
  choose K hK using fun s : C(StdSimplex ℝ (Fin (n + 1)), X) ↦ small_single s hε
  refine ⟨c.support.sup K, fun k hk t ht ↦ ?_⟩
  have hexp : c = ∑ s ∈ c.support, c s • Finsupp.single s (1 : ℚ) := by
    conv_lhs => rw [← Finsupp.sum_single c]
    rw [Finsupp.sum]
    exact Finset.sum_congr rfl fun s _ ↦ by simp
  rw [hexp, map_sum, Finsupp.mem_support_iff, Finsupp.coe_finsetSum, Finset.sum_apply] at ht
  obtain ⟨s, hs, hst⟩ := Finset.exists_ne_zero_of_sum_ne_zero ht
  rw [map_smul] at hst
  obtain ⟨hd, hr⟩ := hK s k ((Finset.le_sup hs).trans hk) t
    (Finsupp.support_smul (Finsupp.mem_support_iff.mpr hst))
  exact ⟨hd, s, hs, hr⟩

end TopologyByExample.CWComplexes.Lefschetz

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWSubmetrizable
section _Consolidated_002

/-!
# CW-complexes are submetrizable

Every CW-complex admits a continuous injection into a normed space, so its topology is finer
than a metrizable one.

The target is the space of bounded families `(a_e, w_e)` indexed by the cells `e`, where `a_e` is
a real number and `w_e` is a vector of `ℝⁿ` for `n` the dimension of `e`, with the supremum norm
throughout. The map is the limit of a sequence of maps built by recursion on the dimension,
starting from the zero map. Given the `n`-th map `g`, the next one agrees with `g` outside the
open `n`-cells, and sends the point `Φ v` of an open `n`-cell `e` with characteristic map `Φ`,
where `‖v‖ < 1`, to
`‖v‖ • g (Φ (‖v‖⁻¹ • v)) + (1 - ‖v‖) • δ_e (1, v)`;
here `δ_e (1, v)` is the family with entry `(1, v)` at `e` and zero elsewhere, and the first term
is zero when `v = 0`.

The `n`-th map is bounded by `1`, has zero entries at the cells of dimension at least `n`, is
continuous on every closed cell of dimension less than `n`, and is injective on the union of
those cells: the entry at an `n`-cell `e` of the value of the next map at `Φ v` is
`(1 - ‖v‖) • (1, v)`, which determines `e` and `v`. The maps are eventually constant on each
closed cell, so they have a limit, which is continuous because a CW-complex has the weak
topology, and injective.

## Main statements

* `TopologyByExample.cw_submetrizable`: every CW-complex is submetrizable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Metric
open scoped ENNReal

namespace TopologyByExample

namespace CWComplexes.Submetrizable

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A map continuous on each of finitely many closed sets is continuous on their union. -/
private theorem continuousOn_biUnion_finite {Y ι : Type*} [TopologicalSpace Y] {A : Set ι}
    {S : ι → Set X} {f : X → Y} (ha : A.Finite) (hc : ∀ i ∈ A, IsClosed (S i))
    (hf : ∀ i ∈ A, ContinuousOn f (S i)) : ContinuousOn f (⋃ i ∈ A, S i) := by
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    simp only [biUnion_empty]
    exact continuousOn_empty _
  | @insert i A _ hfin ih =>
    rw [biUnion_insert]
    exact (hf i (mem_insert _ _)).union_of_isClosed
      (ih (fun j hj ↦ hc j (mem_insert_of_mem _ hj)) (fun j hj ↦ hf j (mem_insert_of_mem _ hj)))
      (hc i (mem_insert _ _))
      (hfin.isClosed_biUnion fun j hj ↦ hc j (mem_insert_of_mem _ hj))

/-- A map out of the image of a compact set under a map into a Hausdorff space is continuous
there as soon as its composite with that map is continuous on the compact set. -/
private theorem continuousOn_image_of_comp [T2Space X] {V Y : Type*} [TopologicalSpace V]
    [TopologicalSpace Y] {K : Set V} {p : V → X} {F : X → Y} (hK : IsCompact K)
    (hKc : IsClosed K) (hp : ContinuousOn p K) (hF : ContinuousOn (F ∘ p) K) :
    ContinuousOn F (p '' K) := by
  rw [continuousOn_iff_isClosed]
  intro t ht
  refine ⟨p '' (K ∩ (F ∘ p) ⁻¹' t), ?_, ?_⟩
  · exact ((hK.of_isClosed_subset (hF.preimage_isClosed_of_isClosed hKc ht)
      inter_subset_left).image_of_continuousOn (hp.mono inter_subset_left)).isClosed
  · ext x
    constructor
    · rintro ⟨hx, v, hv, rfl⟩
      exact ⟨⟨v, ⟨hv, hx⟩, rfl⟩, v, hv, rfl⟩
    · rintro ⟨⟨v, ⟨hv, hx⟩, rfl⟩, -⟩
      exact ⟨hx, v, hv, rfl⟩

variable [cw : Topology.CWComplex (univ : Set X)]

/-- The type of the entry at a cell: a real number and a vector of the Euclidean space of the
dimension of the cell. -/
private abbrev Entry (X : Type u) [TopologicalSpace X] [cw : Topology.CWComplex (univ : Set X)]
    (c : Σ n, cw.cell n) : Type :=
  ℝ × (Fin c.1 → ℝ)

/-- The target of the embedding: the bounded families of entries, indexed by the cells, with the
supremum norm. -/
private def Target (X : Type u) [TopologicalSpace X] [cw : Topology.CWComplex (univ : Set X)] :
    Type u :=
  lp (Entry X) ∞

private noncomputable instance : NormedAddCommGroup (Target X) :=
  lp.normedAddCommGroup (E := Entry X) (p := ∞)

private noncomputable instance : NormedSpace ℝ (Target X) :=
  lp.instNormedSpace (𝕜 := ℝ) (E := Entry X) (p := ∞)

/-- The entry of a family at a cell. -/
private def entry (f : Target X) (c : Σ n, cw.cell n) : Entry X c :=
  (show lp (Entry X) ∞ from f) c

private theorem entry_zero (c : Σ n, cw.cell n) : entry (0 : Target X) c = 0 :=
  rfl

private theorem entry_add (f g : Target X) (c : Σ n, cw.cell n) :
    entry (f + g) c = entry f c + entry g c :=
  rfl

private theorem entry_smul (a : ℝ) (f : Target X) (c : Σ n, cw.cell n) :
    entry (a • f) c = a • entry f c :=
  rfl

open Classical in
/-- The family whose entry at the cell `i` is `(1, v)` and whose other entries vanish. -/
private noncomputable def cellVec (n : ℕ) (i : cw.cell n) (v : Fin n → ℝ) : Target X :=
  lp.single (E := Entry X) ∞ ⟨n, i⟩ ((1 : ℝ), v)

open Classical in
private theorem entry_cellVec_self (n : ℕ) (i : cw.cell n) (v : Fin n → ℝ) :
    entry (cellVec n i v) ⟨n, i⟩ = ((1 : ℝ), v) :=
  lp.single_apply_self _ _ _

open Classical in
private theorem entry_cellVec_of_ne (n : ℕ) (i : cw.cell n) (v : Fin n → ℝ)
    {c : Σ n, cw.cell n} (hc : c ≠ ⟨n, i⟩) : entry (cellVec n i v) c = 0 :=
  lp.single_apply_ne _ _ _ hc

open Classical in
private theorem norm_cellVec_le (n : ℕ) (i : cw.cell n) {v : Fin n → ℝ} (hv : ‖v‖ ≤ 1) :
    ‖cellVec n i v‖ ≤ 1 := by
  have h : ‖cellVec n i v‖ = ‖((1 : ℝ), v)‖ :=
    lp.norm_single (E := Entry X) (by simp) ⟨n, i⟩ ((1 : ℝ), v)
  rw [h]
  simp [Prod.norm_def, hv]

open Classical in
private theorem continuous_cellVec (n : ℕ) (i : cw.cell n) :
    Continuous (cellVec (X := X) n i) :=
  (lp.isometry_single (E := Entry X) (p := ∞) ⟨n, i⟩).continuous.comp
    (continuous_const.prodMk continuous_id)

/-- The value across the cell `i` at the point of coordinate `v`, from the map `g` on the cells
of smaller dimension. -/
private noncomputable def cellValue (n : ℕ) (i : cw.cell n) (g : X → Target X)
    (v : Fin n → ℝ) : Target X :=
  ‖v‖ • g (cw.map n i (‖v‖⁻¹ • v)) + (1 - ‖v‖) • cellVec n i v

open Classical in
/-- One step of the recursion: extend `g` across the open `n`-cells. -/
private noncomputable def step (n : ℕ) (g : X → Target X) (x : X) : Target X :=
  if h : ∃ i : cw.cell n, x ∈ cwOpenCell n i then
    cellValue n h.choose g ((cw.map n h.choose).symm x)
  else g x

/-- The stages of the recursion. -/
private noncomputable def stage : ℕ → X → Target X
  | 0 => fun _ ↦ 0
  | n + 1 => step n (stage n)

/-- The point lies in an open cell of dimension less than `n`. -/
private def Low (n : ℕ) (x : X) : Prop := ∃ m < n, ∃ j : cw.cell m, x ∈ cwOpenCell m j

private theorem openCell_unique {n : ℕ} {i j : cw.cell n} {x : X}
    (hi : x ∈ cwOpenCell n i) (hj : x ∈ cwOpenCell n j) : i = j := by
  by_contra hne
  exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨n, i⟩) (mem_univ ⟨n, j⟩)
    (by simpa using hne)) hi hj

private theorem exists_of_mem_openCell {n : ℕ} {i : cw.cell n} {x : X}
    (hx : x ∈ cwOpenCell n i) : ∃ v ∈ ball (0 : Fin n → ℝ) 1, cw.map n i v = x :=
  hx

private theorem Low.notMem_openCell {n k : ℕ} {x : X} (h : Low n x) (hk : n ≤ k)
    (i : cw.cell k) : x ∉ cwOpenCell k i := by
  obtain ⟨m, hm, j, hj⟩ := h
  exact fun hi ↦ disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨m, j⟩) (mem_univ ⟨k, i⟩)
    fun e ↦ (hm.trans_le hk).ne (congrArg Sigma.fst e)) hj hi

private theorem Low.mono {n k : ℕ} {x : X} (h : Low n x) (hk : n ≤ k) : Low k x := by
  obtain ⟨m, hm, j, hj⟩ := h
  exact ⟨m, hm.trans_le hk, j, hj⟩

private theorem Low.succ {n : ℕ} {x : X} (h : Low (n + 1) x) :
    Low n x ∨ ∃ i : cw.cell n, x ∈ cwOpenCell n i := by
  obtain ⟨m, hm, j, hj⟩ := h
  rcases (Nat.le_of_lt_succ hm).lt_or_eq with hlt | rfl
  · exact Or.inl ⟨m, hlt, j, hj⟩
  · exact Or.inr ⟨j, hj⟩

private theorem exists_low (x : X) : ∃ n, Low n x := by
  have hx : x ∈ ⋃ n, ⋃ j : cw.cell n, cwOpenCell n j :=
    (Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm ▸ mem_univ x
  obtain ⟨n, j, hj⟩ := mem_iUnion₂.mp hx
  exact ⟨n + 1, n, n.lt_succ_self, j, hj⟩

/-! ### The step on and off the new cells -/

private theorem step_of_mem {n : ℕ} {i : cw.cell n} (g : X → Target X) {x : X}
    (hx : x ∈ cwOpenCell n i) : step n g x = cellValue n i g ((cw.map n i).symm x) := by
  have h : ∃ i : cw.cell n, x ∈ cwOpenCell n i := ⟨i, hx⟩
  have he : h.choose = i := openCell_unique h.choose_spec hx
  unfold step
  rw [dite_eq_left h, he]

/-- The step across the open cell `i`, in the coordinate of the cell. -/
private theorem step_map {n : ℕ} (i : cw.cell n) (g : X → Target X) {v : Fin n → ℝ}
    (hv : v ∈ ball (0 : Fin n → ℝ) 1) : step n g (cw.map n i v) = cellValue n i g v := by
  rw [step_of_mem (i := i) (x := cw.map n i v) g (mem_image_of_mem _ hv),
    (cw.map n i).left_inv (by rw [cw.source_eq]; exact hv)]

private theorem step_of_forall_notMem {n : ℕ} (g : X → Target X) {x : X}
    (hx : ∀ i : cw.cell n, x ∉ cwOpenCell n i) : step n g x = g x :=
  dite_eq_right fun ⟨i, hi⟩ ↦ hx i hi

private theorem step_cases (n : ℕ) (g : X → Target X) (x : X) :
    (∃ i : cw.cell n, ∃ v ∈ ball (0 : Fin n → ℝ) 1,
      x = cw.map n i v ∧ step n g x = cellValue n i g v) ∨
    ((∀ i : cw.cell n, x ∉ cwOpenCell n i) ∧ step n g x = g x) := by
  by_cases h : ∃ i : cw.cell n, x ∈ cwOpenCell n i
  · obtain ⟨i, hi⟩ := h
    obtain ⟨v, hv, rfl⟩ := exists_of_mem_openCell hi
    exact Or.inl ⟨i, v, hv, rfl, step_map i g hv⟩
  · have h' : ∀ i : cw.cell n, x ∉ cwOpenCell n i := fun i hi ↦ h ⟨i, hi⟩
    exact Or.inr ⟨h', step_of_forall_notMem g h'⟩

/-! ### Stability -/

/-- The stages are eventually constant at each point. -/
private theorem stage_eq_of_low {n k : ℕ} {x : X} (h : Low n x) (hk : n ≤ k) :
    stage k x = stage n x := by
  induction k, hk using Nat.le_induction with
  | base => rfl
  | succ k hk ih => exact (step_of_forall_notMem _ (h.notMem_openCell hk)).trans ih

/-! ### The bound -/

private theorem norm_cellValue_le {n : ℕ} (i : cw.cell n) {g : X → Target X}
    (hg : ∀ y, ‖g y‖ ≤ 1) {v : Fin n → ℝ} (hv : ‖v‖ ≤ 1) : ‖cellValue n i g v‖ ≤ 1 := by
  unfold cellValue
  calc ‖‖v‖ • g (cw.map n i (‖v‖⁻¹ • v)) + (1 - ‖v‖) • cellVec n i v‖
      ≤ ‖‖v‖ • g (cw.map n i (‖v‖⁻¹ • v))‖ + ‖(1 - ‖v‖) • cellVec n i v‖ := norm_add_le _ _
    _ = ‖v‖ * ‖g (cw.map n i (‖v‖⁻¹ • v))‖ + (1 - ‖v‖) * ‖cellVec n i v‖ := by
        rw [norm_smul, norm_smul, norm_norm, Real.norm_of_nonneg (sub_nonneg.mpr hv)]
    _ ≤ ‖v‖ * 1 + (1 - ‖v‖) * 1 :=
        add_le_add (mul_le_mul_of_nonneg_left (hg _) (norm_nonneg _))
          (mul_le_mul_of_nonneg_left (norm_cellVec_le n i hv) (sub_nonneg.mpr hv))
    _ = 1 := by ring

private theorem norm_step_le {n : ℕ} {g : X → Target X} (hg : ∀ y, ‖g y‖ ≤ 1) (x : X) :
    ‖step n g x‖ ≤ 1 := by
  rcases step_cases n g x with ⟨i, v, hv, -, he⟩ | ⟨-, he⟩
  · rw [he]
    exact norm_cellValue_le i hg (mem_ball_zero_iff.mp hv).le
  · rw [he]
    exact hg x

/-- Every stage is bounded by `1`. -/
private theorem norm_stage_le : ∀ (n : ℕ) (x : X), ‖stage n x‖ ≤ 1
  | 0 => fun _ ↦ by simp [stage]
  | n + 1 => norm_step_le (norm_stage_le n)

/-! ### The support -/

/-- The entries of the values of `g` at the cells of dimension at least `n` vanish. -/
private def Supported (n : ℕ) (g : X → Target X) : Prop :=
  ∀ (y : X) (c : Σ m, cw.cell m), n ≤ c.1 → entry (g y) c = 0

private theorem cellValue_apply_of_ne {n : ℕ} (i : cw.cell n) {g : X → Target X}
    (hg : Supported n g) (v : Fin n → ℝ) {c : Σ m, cw.cell m} (hc : n ≤ c.1)
    (hne : c ≠ ⟨n, i⟩) : entry (cellValue n i g v) c = 0 := by
  unfold cellValue
  rw [entry_add, entry_smul, entry_smul, hg _ c hc, entry_cellVec_of_ne n i v hne, smul_zero,
    smul_zero, add_zero]

private theorem cellValue_apply_self {n : ℕ} (i : cw.cell n) {g : X → Target X}
    (hg : Supported n g) (v : Fin n → ℝ) :
    entry (cellValue n i g v) ⟨n, i⟩ = (1 - ‖v‖) • ((1 : ℝ), v) := by
  unfold cellValue
  rw [entry_add, entry_smul, entry_smul, hg _ ⟨n, i⟩ le_rfl, entry_cellVec_self, smul_zero,
    zero_add]

private theorem Supported.step {n : ℕ} {g : X → Target X} (hg : Supported n g) :
    Supported (n + 1) (step n g) := by
  intro x c hc
  rcases step_cases n g x with ⟨i, v, hv, -, he⟩ | ⟨-, he⟩
  · rw [he]
    refine cellValue_apply_of_ne i hg v (Nat.le_of_succ_le hc) fun e ↦ ?_
    subst e
    exact Nat.not_succ_le_self n hc
  · rw [he]
    exact hg x c (Nat.le_of_succ_le hc)

/-- The entries of the `n`-th stage at the cells of dimension at least `n` vanish. -/
private theorem supported_stage : ∀ n : ℕ, Supported n (stage (X := X) n)
  | 0 => fun _ c _ ↦ entry_zero c
  | n + 1 => (supported_stage n).step

/-! ### Injectivity -/

/-- The entry at an `n`-cell of the step vanishes outside the open cell. -/
private theorem step_apply_of_notMem {n : ℕ} {i : cw.cell n} {g : X → Target X}
    (hg : Supported n g) {x : X} (hx : x ∉ cwOpenCell n i) :
    entry (step n g x) ⟨n, i⟩ = 0 := by
  rcases step_cases n g x with ⟨i', v, hv, rfl, he⟩ | ⟨-, he⟩
  · rw [he]
    refine cellValue_apply_of_ne i' hg v le_rfl fun e ↦ hx ?_
    obtain rfl : i = i' := by simpa using e
    exact mem_image_of_mem _ hv
  · rw [he]
    exact hg x ⟨n, i⟩ le_rfl

/-- A point of an open `n`-cell is determined by the value of the step at it. -/
private theorem step_inj_of_mem {n : ℕ} {i : cw.cell n} {g : X → Target X}
    (hg : Supported n g) {x y : X} (hx : x ∈ cwOpenCell n i)
    (he : step n g x = step n g y) : x = y := by
  obtain ⟨v, hv, rfl⟩ := exists_of_mem_openCell hx
  have hv1 : ‖v‖ < 1 := mem_ball_zero_iff.mp hv
  have hxv : entry (step n g (cw.map n i v)) ⟨n, i⟩ = (1 - ‖v‖) • ((1 : ℝ), v) := by
    rw [step_map i g hv, cellValue_apply_self i hg v]
  have hy : y ∈ cwOpenCell n i := by
    by_contra hy
    have h0 := step_apply_of_notMem hg hy
    rw [← he, hxv] at h0
    have h1 := congrArg Prod.fst h0
    simp only [Prod.smul_fst, smul_eq_mul, mul_one, Prod.fst_zero] at h1
    linarith
  obtain ⟨w, hw, rfl⟩ := exists_of_mem_openCell hy
  have hyw : entry (step n g (cw.map n i w)) ⟨n, i⟩ = (1 - ‖w‖) • ((1 : ℝ), w) := by
    rw [step_map i g hw, cellValue_apply_self i hg w]
  have h : (1 - ‖v‖) • ((1 : ℝ), v) = (1 - ‖w‖) • ((1 : ℝ), w) := by
    rw [← hxv, ← hyw, he]
  have h1 : 1 - ‖v‖ = 1 - ‖w‖ := by simpa using congrArg Prod.fst h
  have h2 : (1 - ‖v‖) • v = (1 - ‖w‖) • w := congrArg Prod.snd h
  rw [← h1] at h2
  rw [smul_right_injective _ (sub_pos.mpr hv1).ne' h2]

private theorem step_inj {n : ℕ} {g : X → Target X} (hg : Supported n g)
    (hinj : ∀ x y, Low n x → Low n y → g x = g y → x = y) {x y : X}
    (hx : Low (n + 1) x) (hy : Low (n + 1) y) (he : step n g x = step n g y) : x = y := by
  rcases hx.succ with hx' | ⟨i, hi⟩
  · rcases hy.succ with hy' | ⟨j, hj⟩
    · rw [step_of_forall_notMem g (hx'.notMem_openCell le_rfl),
        step_of_forall_notMem g (hy'.notMem_openCell le_rfl)] at he
      exact hinj x y hx' hy' he
    · exact (step_inj_of_mem hg hj he.symm).symm
  · exact step_inj_of_mem hg hi he

/-- The `n`-th stage is injective on the union of the open cells of dimension less than `n`. -/
private theorem stage_inj : ∀ (n : ℕ) (x y : X), Low n x → Low n y →
    stage n x = stage n y → x = y
  | 0 => fun _ _ ⟨m, hm, _⟩ ↦ (Nat.not_lt_zero m hm).elim
  | n + 1 => fun _ _ hx hy he ↦ step_inj (supported_stage n) (stage_inj n) hx hy he

/-! ### Continuity -/

/-- The value across a cell is continuous in the coordinate of the cell, when `g` is bounded and
continuous on the frontier of the cell. -/
private theorem continuous_cellValue {n : ℕ} (i : cw.cell n) {g : X → Target X}
    (hc : ContinuousOn g (Topology.CWComplex.cellFrontier (C := (univ : Set X)) n i))
    (hb : ∀ y, ‖g y‖ ≤ 1) : Continuous (cellValue n i g) := by
  have hA : Continuous fun v : Fin n → ℝ ↦ ‖v‖ • g (cw.map n i (‖v‖⁻¹ • v)) := by
    rw [continuous_iff_continuousAt]
    intro v
    by_cases hv : v = 0
    · subst hv
      refine continuousAt_of_locally_lipschitz zero_lt_one 1 fun w _ ↦ ?_
      rw [norm_zero, zero_smul, dist_zero_right, dist_zero_right, norm_smul, norm_norm, one_mul]
      exact mul_le_of_le_one_right (norm_nonneg _) (hb _)
    · have hmaps : MapsTo (fun w : Fin n → ℝ ↦ ‖w‖⁻¹ • w) {0}ᶜ (sphere 0 1) := by
        intro w hw
        rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
          inv_mul_cancel₀ (norm_ne_zero_iff.mpr hw)]
      have hnorm : ContinuousOn (fun w : Fin n → ℝ ↦ ‖w‖⁻¹ • w) {0}ᶜ :=
        (continuousOn_id.norm.inv₀ fun w hw ↦ norm_ne_zero_iff.mpr hw).smul continuousOn_id
      have hcomp : ContinuousOn (fun w : Fin n → ℝ ↦ g (cw.map n i (‖w‖⁻¹ • w))) {0}ᶜ :=
        hc.comp (((cw.continuousOn n i).mono sphere_subset_closedBall).comp hnorm hmaps)
          fun w hw ↦ mem_image_of_mem _ (hmaps hw)
      exact (continuous_norm.continuousOn.smul hcomp).continuousAt
        (isOpen_compl_singleton.mem_nhds hv)
  exact hA.add ((continuous_const.sub continuous_norm).smul (continuous_cellVec n i))

/-- The formula for the step across the cell `i` also holds on the frontier of the cell. -/
private theorem step_map_of_mem_closedBall {n : ℕ} (i : cw.cell n) (g : X → Target X)
    (hlow : ∀ x ∈ Topology.CWComplex.cellFrontier (C := (univ : Set X)) n i, Low n x)
    {v : Fin n → ℝ} (hv : v ∈ closedBall (0 : Fin n → ℝ) 1) :
    step n g (cw.map n i v) = cellValue n i g v := by
  rcases (mem_closedBall_zero_iff.mp hv).lt_or_eq with hlt | heq
  · exact step_map i g (mem_ball_zero_iff.mpr hlt)
  · have hf : cw.map n i v ∈ Topology.CWComplex.cellFrontier (C := (univ : Set X)) n i :=
      mem_image_of_mem _ (mem_sphere_zero_iff_norm.mpr heq)
    rw [step_of_forall_notMem g ((hlow _ hf).notMem_openCell le_rfl)]
    unfold cellValue
    rw [heq, inv_one, one_smul, one_smul, sub_self, zero_smul, add_zero]

variable [T2Space X]

private theorem low_of_mem_skeletonLT {n : ℕ} {x : X}
    (hx : x ∈ Topology.CWComplex.skeletonLT (univ : Set X) n) : Low n x := by
  obtain ⟨m, hm, j, hj⟩ := Topology.CWComplex.mem_skeletonLT_iff.mp hx
  exact ⟨m, by exact_mod_cast hm, j, hj⟩

private theorem low_of_mem_closedCell {m : ℕ} {j : cw.cell m} {x : X}
    (hx : x ∈ cwClosedCell m j) : Low (m + 1) x :=
  low_of_mem_skeletonLT (by
    exact_mod_cast Topology.CWComplex.closedCell_subset_skeletonLT (C := (univ : Set X)) m j hx)

private theorem low_of_mem_cellFrontier {n : ℕ} {i : cw.cell n} {x : X}
    (hx : x ∈ Topology.CWComplex.cellFrontier (C := (univ : Set X)) n i) : Low n x :=
  low_of_mem_skeletonLT
    (Topology.CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) n i hx)

private theorem continuousOn_cellFrontier {n : ℕ} {g : X → Target X}
    (hg : ∀ m < n, ∀ j : cw.cell m, ContinuousOn g (cwClosedCell m j)) (i : cw.cell n) :
    ContinuousOn g (Topology.CWComplex.cellFrontier (C := (univ : Set X)) n i) := by
  obtain ⟨I, hI⟩ := Topology.CWComplex.cellFrontier_subset_finite_closedCell
    (C := (univ : Set X)) n i
  have h : ContinuousOn g (⋃ m ∈ Iio n, ⋃ j ∈ (I m : Set (cw.cell m)), cwClosedCell m j) :=
    continuousOn_biUnion_finite (finite_Iio n)
      (fun m _ ↦ (I m).finite_toSet.isClosed_biUnion
        fun j _ ↦ Topology.CWComplex.isClosed_closedCell)
      (fun m hm ↦ continuousOn_biUnion_finite (I m).finite_toSet
        (fun j _ ↦ Topology.CWComplex.isClosed_closedCell) (fun j _ ↦ hg m hm j))
  exact h.mono hI

private theorem continuousOn_step {n : ℕ} {g : X → Target X} (hb : ∀ y, ‖g y‖ ≤ 1)
    (hg : ∀ m < n, ∀ j : cw.cell m, ContinuousOn g (cwClosedCell m j)) :
    ∀ m < n + 1, ∀ j : cw.cell m, ContinuousOn (step n g) (cwClosedCell m j) := by
  intro m hm j
  rcases (Nat.le_of_lt_succ hm).eq_or_lt with rfl | hlt
  · refine continuousOn_image_of_comp (isCompact_closedBall _ _) isClosed_closedBall
      (cw.continuousOn m j) ?_
    exact (continuous_cellValue j (continuousOn_cellFrontier hg j) hb).continuousOn.congr
      fun v hv ↦ step_map_of_mem_closedBall j g (fun x hx ↦ low_of_mem_cellFrontier hx) hv
  · exact (hg m hlt j).congr fun x hx ↦
      step_of_forall_notMem g ((low_of_mem_closedCell hx).notMem_openCell hlt)

/-- The `n`-th stage is continuous on every closed cell of dimension less than `n`. -/
private theorem continuousOn_stage : ∀ n : ℕ, ∀ m < n, ∀ j : cw.cell m,
    ContinuousOn (stage n) (cwClosedCell m j)
  | 0 => fun m hm ↦ (Nat.not_lt_zero m hm).elim
  | n + 1 => continuousOn_step (norm_stage_le n) (continuousOn_stage n)

/-- A CW-complex admits a continuous injection into a normed space. -/
private theorem exists_continuous_injective :
    ∃ φ : X → Target X, Continuous φ ∧ Function.Injective φ := by
  choose d hd using exists_low (X := X)
  have hφ {n : ℕ} {x : X} (hx : Low n x) : stage (d x) x = stage n x :=
    (stage_eq_of_low (hd x) (le_max_left _ n)).symm.trans (stage_eq_of_low hx (le_max_right _ _))
  refine ⟨fun x ↦ stage (d x) x, ?_, fun x y he ↦ ?_⟩
  · rw [continuous_iff_isClosed]
    intro t ht
    refine cw.closed' _ (subset_univ _) fun m j ↦ ?_
    have hc : ContinuousOn (fun x ↦ stage (d x) x) (cwClosedCell m j) :=
      (continuousOn_stage (m + 1) m m.lt_succ_self j).congr
        fun x hx ↦ hφ (low_of_mem_closedCell hx)
    have h := hc.preimage_isClosed_of_isClosed Topology.CWComplex.isClosed_closedCell ht
    rwa [inter_comm] at h
  · have hx : Low (max (d x) (d y)) x := (hd x).mono (le_max_left _ _)
    have hy : Low (max (d x) (d y)) y := (hd y).mono (le_max_right _ _)
    simp only [hφ hx, hφ hy] at he
    exact stage_inj _ x y hx hy he

end CWComplexes.Submetrizable

/-- A space with a continuous injection into a metrizable space is submetrizable. -/
private theorem submetrizableSpace_of_injective_continuous {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [MetrizableSpace Y] {f : X → Y} (hi : Function.Injective f)
    (hc : Continuous f) : SubmetrizableSpace X := by
  refine ⟨_, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace X := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

open CWComplexes.Submetrizable in
/-- Every CW-complex is submetrizable. -/
theorem cw_submetrizable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] :
    SubmetrizableSpace X := by
  have : T2Space X := CWComplexes.cw_t2
  obtain ⟨cw⟩ := ‹CWComplexSpace X›.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨φ, hc, hi⟩ := exists_continuous_injective (X := X)
  exact submetrizableSpace_of_injective_continuous hi hc

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWTorsionIntermediate
section _Consolidated_003

/-!
# Intermediate coverings

If a regular covering has group $G$, the orbit space for any subgroup $H$ of $G$
is an intermediate cover, even if $H$ is not normal. Its sheets are the images
of the original sheets, with equal images counted only once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.CWComplexes

universe u

variable {E X B G : Type u} [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace B]
    [Group G] [MulAction G E] {p : E → X} {q : E → B} {r : B → X}

private lemma covering_sheets (ho : IsOpenMap r) (hc : Continuous r) {V : Set X} (hv : IsOpen V)
    {x : X} (hx : x ∈ V) (S : G → Set B) (hs : ∀ g, IsOpen (S g))
    (hi : ∀ g, InjOn r (S g)) (hu : ∀ g, SurjOn r (S g) V)
    (hd : ∀ g h, (S g ∩ S h).Nonempty → S g = S h)
    (he : r ⁻¹' V ⊆ ⋃ g, S g) : IsEvenlyCovered r x (r ⁻¹' {x}) := by
  have : Nonempty (X → B) := by
    obtain ⟨b, _, _⟩ := hu 1 hx
    exact ⟨fun _ ↦ b⟩
  let ι := ↥(range S)
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := ⟨rfl⟩
  have : Nonempty ι := ⟨⟨_, 1, rfl⟩⟩
  let U : ι → Set B := fun i ↦ i.val
  have hti (i : ι) : InjOn r (U i) := by
    obtain ⟨s, g, rfl⟩ := i
    exact hi g
  have htu (i : ι) : SurjOn r (U i) V := by
    obtain ⟨s, g, rfl⟩ := i
    exact hu g
  have hw (i : ι) {W : Set X} (hW : W ⊆ V) : IsOpen W ↔ IsOpen (r ⁻¹' W ∩ U i) := by
    constructor
    · obtain ⟨s, g, rfl⟩ := i
      exact fun h ↦ (h.preimage hc).inter (hs g)
    · intro h
      have e : r '' (r ⁻¹' W ∩ U i) = W := by
        refine Subset.antisymm ?_ ?_
        · rintro _ ⟨b, ⟨hb, _⟩, rfl⟩
          exact hb
        · intro y hy
          obtain ⟨b, hb, rfl⟩ := htu i (hW hy)
          exact ⟨b, ⟨hy, hb⟩, rfl⟩
      exact e ▸ ho _ h
  have hdis : Pairwise (onFun Disjoint U) := by
    rintro ⟨_, g, rfl⟩ ⟨_, h, rfl⟩ hne
    exact disjoint_left.mpr fun x hx hy ↦ hne (Subtype.ext (hd g h ⟨x, hx, hy⟩))
  have hex : r ⁻¹' V ⊆ ⋃ i, U i := by
    intro b hb
    obtain ⟨g, hg⟩ := mem_iUnion.mp (he hb)
    exact mem_iUnion.mpr ⟨⟨S g, g, rfl⟩, hg⟩
  let t := IsOpen.trivializationDiscrete (f := r) U V hv hw hti htu hdis hex
  exact (IsEvenlyCovered.of_trivialization (t := t) hx).to_isEvenlyCovered_preimage

/-- A factor of a regular cover by a subgroup of its group is again a cover. -/
theorem covering_factor (H : Subgroup G) (hp : IsQuotientCoveringMap p G)
    (hq : IsQuotientCoveringMap q H) (hr : ∀ e, r (q e) = p e) : IsCoveringMap r := by
  have := hp.toContinuousConstSMul
  have := hp.isCancelSMul
  have hc : Continuous r := hq.toIsQuotientMap.continuous_iff.mpr
    ((show r ∘ q = p from funext hr).symm ▸ hp.continuous)
  have ho : IsOpenMap r := by
    intro W hw
    have e : r '' W = p '' (q ⁻¹' W) := by
      rw [← show r ∘ q = p from funext hr, image_comp, image_preimage_eq _ hq.surjective]
    rw [e]
    exact hp.isCoveringMap.isOpenMap _ (hw.preimage hq.continuous)
  intro x
  obtain ⟨a, rfl⟩ := hp.surjective x
  obtain ⟨D, ha, hd⟩ := hp.disjoint a
  let U := interior D
  have hinj : InjOn p U := by
    intro b hb c hc he
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp he
    have hg1 := hd g ⟨b, ⟨c, interior_subset hc, hg⟩, interior_subset hb⟩
    rw [hg1] at hg
    exact hg.symm.trans (one_smul G _)
  let S : G → Set B := fun g ↦ (fun b ↦ q (g • b)) '' U
  have hS (g : G) (b : E) : r (q (g • b)) = p b := (hr _).trans (hp.map_smul g)
  refine covering_sheets ho hc (hp.isCoveringMap.isOpenMap U isOpen_interior)
    ⟨a, mem_interior_iff_mem_nhds.mpr ha, rfl⟩ S ?_ ?_ ?_ ?_ ?_
  · intro g
    exact (hq.isCoveringMap.isOpenMap.comp (Homeomorph.smul g).isOpenMap) U isOpen_interior
  · rintro g _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩ he
    exact congrArg (fun b ↦ q (g • b)) (hinj hb hc ((hS _ _).symm.trans (he.trans (hS _ _))))
  · rintro g _ ⟨b, hb, rfl⟩
    exact ⟨_, ⟨b, hb, rfl⟩, hS g b⟩
  · rintro g k ⟨_, ⟨b, hb, rfl⟩, ⟨c, hc, he⟩⟩
    have hcb := hinj hc hb ((hS k c).symm.trans ((congrArg r he).trans (hS g b)))
    subst c
    obtain ⟨h, hh⟩ := hq.apply_eq_iff_mem_orbit.mp he
    have hk : h.val * g = k := IsCancelSMul.right_cancel _ _ b ((mul_smul _ _ _).trans hh)
    have heq : (fun b ↦ q (k • b)) = fun b ↦ q (g • b) := by
      funext b
      rw [← hk, mul_smul]
      exact hq.map_smul h
    exact congrArg (fun f ↦ f '' U) heq.symm
  · intro b hb
    obtain ⟨c, rfl⟩ := hq.surjective b
    obtain ⟨d, hd, he⟩ := hb
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp ((hr c).symm.trans he.symm)
    exact mem_iUnion.mpr ⟨g, d, hd, congrArg q hg⟩

/-- The intermediate quotient exists for every subgroup, including infinite ones. -/
theorem intermediate_cover (H : Subgroup G) (hp : IsQuotientCoveringMap p G) :
    ∃ (B : Type u) (_ : TopologicalSpace B) (q : E → B) (r : B → X),
      IsQuotientCoveringMap q H ∧ IsCoveringMap r ∧ r ∘ q = p := by
  have := hp.toContinuousConstSMul
  let B := Quotient (MulAction.orbitRel H E)
  let q : E → B := Quotient.mk _
  have hq : IsQuotientCoveringMap q H := by
    refine { toIsQuotientMap := isQuotientMap_quotient_mk'
             apply_eq_iff_mem_orbit := Quotient.eq''
             continuous_const_smul := fun g ↦ continuous_const_smul g.val
             disjoint := ?_ }
    intro e
    obtain ⟨U, hu, hd⟩ := hp.disjoint e
    exact ⟨U, hu, fun g hg ↦ Subtype.ext (hd g.val hg)⟩
  let r : B → X := Quotient.lift p (by
    rintro a b ⟨g, hg⟩
    exact (congrArg p hg).symm.trans (hp.map_smul g.val))
  exact ⟨B, inferInstance, q, r, hq, covering_factor H hp hq (r := r) (fun _ ↦ rfl), rfl⟩

end TopologyByExample.CWComplexes

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWTorsionLocal
section _Consolidated_004

/-!
# Semilocal simple connectivity of compact CW complexes

Removing the centre of a newly attached positive-dimensional cell leaves a space
homotopy equivalent to the previous subcomplex. Together with the open cell this
gives a cover by two open subspaces on which we can test semilocal simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes

/-- Any two paths with the same endpoints in a sufficiently small neighbourhood
are homotopic relative to their endpoints in the ambient space. -/
def SemilocallySimple (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ {a b : X} (p q : Path a b),
    (∀ t, p t ∈ U) → (∀ t, q t ∈ U) → p.Homotopic q

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Semilocal simple connectivity transfers across a homotopy equivalence. -/
lemma SemilocallySimple.of_equiv (e : ContinuousMap.HomotopyEquiv X Y) (h : SemilocallySimple Y) :
    SemilocallySimple X := by
  intro x
  obtain ⟨U, ho, hx, hu⟩ := h (e x)
  refine ⟨e ⁻¹' U, ho.preimage e.continuous, hx, ?_⟩
  intro a b p q hp hq
  apply Path.Homotopic.Quotient.eq.mp
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  apply E.fullyFaithfulFunctor.map_injective
    (X := FundamentalGroupoid.mk a) (Y := FundamentalGroupoid.mk b)
  exact Path.Homotopic.Quotient.eq.mpr
    (hu (p.map e.continuous) (q.map e.continuous) hp hq)

private lemma local_of_open {x : X} {V : Set X} (ho : IsOpen V) (hx : x ∈ V)
    (h : SemilocallySimple V) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ {a b : X} (p q : Path a b),
      (∀ t, p t ∈ U) → (∀ t, q t ∈ U) → p.Homotopic q := by
  obtain ⟨U, hu, hxu, h⟩ := h ⟨x, hx⟩
  refine ⟨Subtype.val '' U, ho.isOpenMap_subtypeVal _ hu, ⟨_, hxu, rfl⟩, ?_⟩
  intro a b p q hp hq
  have hsub : Subtype.val '' U ⊆ V := fun _ ⟨v, _, e⟩ ↦ e ▸ v.property
  have ha : a ∈ V := by simpa using hsub (hp 0)
  have hb : b ∈ V := by simpa using hsub (hp 1)
  let lift (r : Path a b) (hr : ∀ t, r t ∈ Subtype.val '' U) : Path (⟨a, ha⟩ : V) ⟨b, hb⟩ :=
    { toFun := fun t ↦ ⟨r t, hsub (hr t)⟩
      continuous_toFun := r.continuous.subtype_mk _
      source' := Subtype.ext r.source
      target' := Subtype.ext r.target }
  have hl (r : Path a b) (hr : ∀ t, r t ∈ Subtype.val '' U) (t) : lift r hr t ∈ U :=
    (Subtype.val_injective.mem_set_image (s := U) (a := lift r hr t)).mp (hr t)
  exact (h (lift p hp) (lift q hq) (hl p hp) (hl q hq)).map
    ⟨Subtype.val, continuous_subtypeVal⟩

private lemma attach_simple [T2Space Y] {A : Set Y} {n : ℕ} (ca : CellAttach Y A n)
    (h : SemilocallySimple A) : SemilocallySimple Y := by
  intro y
  by_cases hy : y ∈ A
  · cases n with
    | zero =>
      have hA : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
      exact local_of_open hA hy h
    | succ k =>
      exact local_of_open isClosed_singleton.isOpen_compl
        (show y ∈ ({ca.center}ᶜ : Set Y) from fun he ↦ ca.center_mem_compl (he ▸ hy))
        (h.of_equiv ca.puncturedHomotopyEquiv)
  · have := ca.openCell_contractible
    exact local_of_open ca.isClosed_A.isOpen_compl hy fun _ ↦
      ⟨univ, isOpen_univ, mem_univ _, fun p q _ _ ↦ SimplyConnectedSpace.paths_homotopic p q⟩

/-- Every compact CW complex is semilocally simply connected. -/
theorem cw_compact_semilocallySimple [h : CWComplexSpace X] [CompactSpace X] :
    SemilocallySimple X := by
  classical
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let := cw
  have : Finite (Σ n, cw.cell n) :=
    CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  have aux : ∀ S : Finset (Σ n, cw.cell n), IsClosed (⋃ c ∈ S, cwOpenCell c.1 c.2) →
      SemilocallySimple (⋃ c ∈ S, cwOpenCell c.1 c.2 : Set X) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hS
      by_cases hn : S.Nonempty
      · obtain ⟨c, hc, _, hc', ⟨ca⟩⟩ := cw_peel_max_cell S hn hS
        have hsub : (⋃ i ∈ S.erase c, cwOpenCell i.1 i.2) ⊆ (⋃ i ∈ S, cwOpenCell i.1 i.2) :=
          iUnion₂_subset fun i hi _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase hi) hx
        exact attach_simple ca ((ih _ (Finset.erase_ssubset hc) hc').of_equiv
          (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv)
      · rintro ⟨y, hy⟩
        simp [Finset.not_nonempty_iff_eq_empty.mp hn] at hy
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, cw.cell n)), cwOpenCell c.1 c.2) = univ := by
    ext x
    simp only [Finset.mem_univ, iUnion_true, mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by
      exact (show (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ from
        CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    exact mem_iUnion.mpr ⟨⟨n, i⟩, hi⟩
  have hs := aux Finset.univ (by rw [hall]; exact isClosed_univ)
  rw [hall] at hs
  exact hs.of_equiv (Homeomorph.Set.univ X).symm.toHomotopyEquiv

end TopologyByExample.CWComplexes

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWTorsionCover
section _Consolidated_005

/-!
# The universal covering by path classes

Paths out of a fixed point, modulo endpoint-preserving homotopy, form a covering
space when the base is path connected, locally path connected and semilocally
simply connected. Prepending loops gives its action by deck transformations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval
open Path.Homotopic.Quotient

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- The endpoints and homotopy classes of paths out of a fixed basepoint. -/
structure PathCover (x : X) where
  /-- The endpoint of the path. -/
  proj : X
  /-- The homotopy class with endpoints fixed. -/
  path : Path.Homotopic.Quotient x proj

namespace PathCover

variable {x : X}

/-- Append another path at the endpoint. -/
abbrev append (e : PathCover x) {y : X} (p : Path e.proj y) : PathCover x :=
  ⟨y, e.path.trans (.mk p)⟩

instance : TopologicalSpace (PathCover x) where
  IsOpen s := ∀ e ∈ s, ∃ U : Set X, IsOpen U ∧ e.proj ∈ U ∧
    ∀ {y : X} (p : Path e.proj y), (∀ t, p t ∈ U) → e.append p ∈ s
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  isOpen_inter := by
    intro s t hs ht e he
    obtain ⟨U, hu, heu, hU⟩ := hs e he.1
    obtain ⟨V, hv, hev, hV⟩ := ht e he.2
    exact ⟨U ∩ V, hu.inter hv, ⟨heu, hev⟩, fun p hp ↦
      ⟨hU p (fun t ↦ (hp t).1), hV p (fun t ↦ (hp t).2)⟩⟩
  isOpen_sUnion := by
    intro S h e he
    obtain ⟨s, hs, hes⟩ := mem_sUnion.mp he
    obtain ⟨U, hu, heu, hU⟩ := h s hs e hes
    exact ⟨U, hu, heu, fun p hp ↦ mem_sUnion.mpr ⟨s, hs, hU p hp⟩⟩

/-- The endpoint projection is continuous. -/
theorem continuous_proj : Continuous (proj (x := x)) := by
  rw [continuous_def]
  intro U hu e he
  exact ⟨U, hu, he, fun {y} p hp ↦ show y ∈ U from p.target ▸ hp 1⟩

/-- Local path connectivity makes the endpoint projection open. -/
theorem isOpenMap_proj [LocallyPathConnectedSpace X] : IsOpenMap (proj (x := x)) := by
  intro s hs
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨e, he, rfl⟩
  obtain ⟨U, hu, heu, hU⟩ := hs e he
  apply mem_of_superset (pathComponentIn_mem_nhds (hu.mem_nhds heu))
  rintro y ⟨p, hp⟩
  exact ⟨e.append p, hU p hp, rfl⟩

instance : MulAction (FundamentalGroup X x)ᵐᵒᵖ (PathCover x) where
  smul g e := ⟨e.proj, g.unop.toPath.trans e.path⟩
  one_smul e := congrArg (PathCover.mk e.proj) (refl_trans e.path)
  mul_smul g h e := congrArg (PathCover.mk e.proj) (trans_assoc g.unop.toPath h.unop.toPath e.path)

instance : ContinuousConstSMul (FundamentalGroup X x)ᵐᵒᵖ (PathCover x) where
  continuous_const_smul g := by
    rw [continuous_def]
    intro s hs e he
    obtain ⟨U, hu, heu, hU⟩ := hs (g • e) he
    refine ⟨U, hu, heu, ?_⟩
    intro y p hp
    have h : (g • e).append p = g • e.append p :=
      congrArg (PathCover.mk y) (trans_assoc g.unop.toPath e.path (.mk p))
    change g • e.append p ∈ s
    exact mem_of_eq_of_mem h.symm (hU p hp)

private lemma smul_free {g : (FundamentalGroup X x)ᵐᵒᵖ} (e : PathCover x) (h : g • e = e) :
    g = 1 := by
  have hh : g.unop.toPath.trans e.path = e.path := by
    change PathCover.mk e.proj _ = PathCover.mk e.proj _ at h
    exact eq_of_heq (PathCover.mk.inj h).2
  have h1 := congrArg (fun p ↦ Path.Homotopic.Quotient.trans p e.path.symm) hh
  rw [trans_assoc, trans_symm, trans_refl] at h1
  exact MulOpposite.unop_injective (congrArg FundamentalGroup.fromPath h1)

private def sheet (e : PathCover x) (U : Set X) : Set (PathCover x) :=
  {d | ∃ (p : Path e.proj d.proj), (∀ t, p t ∈ U) ∧ e.path.trans (.mk p) = d.path}

private lemma open_sheet (e : PathCover x) {U : Set X} (ho : IsOpen U) :
    IsOpen (e.sheet U) := by
  rintro d ⟨p, hp, hpd⟩
  refine ⟨U, ho, p.target ▸ hp 1, ?_⟩
  intro y q hq
  refine ⟨p.trans q, ?_, ?_⟩
  · intro t
    rw [Path.trans_apply]
    split
    · exact hp _
    · exact hq _
  · rw [mk_trans, ← trans_assoc, hpd]

/-- The endpoint projection is the quotient covering for the action by
prepending loops. The opposite group converts the composition convention
on the fundamental group to a left action. -/
theorem quotientCover [PathConnectedSpace X] [LocallyPathConnectedSpace X]
    (h : SemilocallySimple X) :
    IsQuotientCoveringMap (proj (x := x)) (FundamentalGroup X x)ᵐᵒᵖ where
  toIsQuotientMap := isOpenMap_proj.isQuotientMap continuous_proj
    fun y ↦ ⟨⟨y, .mk (PathConnectedSpace.somePath x y)⟩, rfl⟩
  apply_eq_iff_mem_orbit := by
    rintro ⟨y, p⟩ ⟨z, q⟩
    constructor
    · rintro (rfl : y = z)
      refine ⟨MulOpposite.op (FundamentalGroup.fromPath (p.trans q.symm)), ?_⟩
      change PathCover.mk y ((p.trans q.symm).trans q) = _
      rw [trans_assoc, symm_trans, trans_refl]
    · rintro ⟨g, he⟩
      exact (congrArg proj he).symm
  disjoint e := by
    obtain ⟨U, ho, he, hu⟩ := h e.proj
    have he' : e ∈ e.sheet U := ⟨Path.refl _, fun _ ↦ he, trans_refl _⟩
    refine ⟨e.sheet U, (open_sheet e ho).mem_nhds he', ?_⟩
    rintro g ⟨_, ⟨d, ⟨p, hp, hpd⟩, rfl⟩, q, hq, hqd⟩
    apply smul_free d
    have hq' : Path.Homotopic.Quotient.mk p = .mk q := Path.Homotopic.Quotient.eq.mpr
      (hu p q hp hq)
    exact congrArg (PathCover.mk d.proj)
      (hqd.symm.trans ((congrArg e.path.trans hq'.symm).trans hpd))

private lemma mk_cast_eq {y z : X} (q : Path.Homotopic.Quotient x y) (e : z = y) :
    PathCover.mk z (q.cast rfl e) = PathCover.mk y q := by
  subst z
  rw [cast_rfl_rfl]

private lemma trans_cast_eq {a b c d : X} (q : Path.Homotopic.Quotient x a) (p : Path a b)
    (hc : c = a) (hd : d = b) :
    (q.cast rfl hc).trans (.mk (p.cast hc hd)) = (q.trans (.mk p)).cast rfl hd := by
  subst c d
  simp

private lemma explicit_lift {a b : X} (q : Path.Homotopic.Quotient x a) (p : Path a b) :
    ∃ G : C(I, PathCover x), proj ∘ G = p ∧ G 0 = ⟨a, q⟩ ∧ G 1 = ⟨b, q.trans (.mk p)⟩ := by
  let F : I → PathCover x := fun t ↦
    ⟨p t, (q.cast rfl p.source).trans (.mk (p.subpath 0 t))⟩
  have hc : Continuous F := by
    rw [continuous_def]
    intro s hs
    rw [isOpen_iff_mem_nhds]
    intro t ht
    obtain ⟨U, ho, hU, h⟩ := hs (F t) ht
    have hN : ordConnectedComponent (p ⁻¹' U) t ∈ 𝓝 t :=
      ordConnectedComponent_mem_nhds.mpr ((ho.preimage p.continuous).mem_nhds hU)
    apply mem_of_superset hN
    intro u hu
    have hh : ∀ r, p.subpath t u r ∈ U := by
      intro r
      have hr : p.subpath t u r ∈ range (p.subpath t u) := ⟨r, rfl⟩
      rw [p.range_subpath] at hr
      exact image_subset_iff.mpr (mem_ordConnectedComponent.mp hu) hr
    have he : (F t).append (p.subpath t u) = F u := by
      simp only [append, F, trans_assoc, Path.Homotopic.mk_subpath_trans_mk_subpath]
    change F u ∈ s
    exact mem_of_eq_of_mem he.symm (h (p.subpath t u) hh)
  refine ⟨⟨F, hc⟩, rfl, ?_, ?_⟩
  · change F 0 = _
    unfold F
    rw [Path.subpath_self, mk_refl, trans_refl, mk_cast_eq]
  · change F 1 = _
    unfold F
    rw [Path.subpath_zero_one, trans_cast_eq, mk_cast_eq]

instance : PathConnectedSpace (PathCover x) where
  nonempty := ⟨⟨x, .refl x⟩⟩
  joined := by
    rintro ⟨a, p⟩ ⟨b, q⟩
    obtain ⟨r, hr⟩ := Path.Homotopic.Quotient.mk_surjective (p.symm.trans q)
    obtain ⟨G, _, h₀, h₁⟩ := explicit_lift p r
    rw [hr, ← trans_assoc, trans_symm, refl_trans] at h₁
    exact ⟨⟨G, h₀, h₁⟩⟩

private lemma monodromy_eq (hp : IsCoveringMap (proj (x := x))) {a b : X}
    (q : Path.Homotopic.Quotient x a) (p : Path.Homotopic.Quotient a b) :
    (hp.monodromy p ⟨⟨a, q⟩, rfl⟩).val = ⟨b, q.trans p⟩ := by
  obtain ⟨p, rfl⟩ := Path.Homotopic.Quotient.mk_surjective p
  obtain ⟨G, hG, h₀, h₁⟩ := explicit_lift q p
  exact (hp.monodromy_eq_apply_one hG h₀).trans h₁

/-- The space of based path classes is simply connected whenever its endpoint
projection is a covering map. -/
theorem simplyConnected (hp : IsCoveringMap (proj (x := x))) :
    SimplyConnectedSpace (PathCover x) := by
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨inferInstance, ?_⟩
  rintro ⟨a, q⟩ ⟨b, r⟩
  refine ⟨fun p p' ↦ hp.injective_path_homotopic_map _ _ ?_⟩
  have h (p : Path.Homotopic.Quotient (PathCover.mk a q) (PathCover.mk b r)) :
      q.trans (p.map ⟨proj, hp.continuous⟩) = r := by
    have hh := congrArg Subtype.val (hp.monodromy_map p)
    have hq := (monodromy_eq hp q (p.map ⟨proj, hp.continuous⟩)).symm.trans hh
    exact eq_of_heq (PathCover.mk.inj hq).2
  have he := congrArg q.symm.trans ((h p).trans (h p').symm)
  rw [← trans_assoc, ← trans_assoc, symm_trans, refl_trans, refl_trans] at he
  exact he

end PathCover

end TopologyByExample.CWComplexes

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWTorsionLift
section _Consolidated_006

/-!
# Lifting a finite CW structure to a regular cover

Choose one lift of each characteristic disk and translate by the group of the
covering. Only finitely many translates of a compact set meet any given compact
set. This gives both closure finiteness and the weak topology on the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Metric Function

namespace TopologyByExample.CWComplexes

universe u

namespace LiftCells

variable {E X G : Type u} [TopologicalSpace E] [TopologicalSpace X] [Group G] [MulAction G E]
  {p : E → X}

private lemma cover_t2 [T2Space X] (hp : IsCoveringMap p) : T2Space E := by
  constructor
  intro a b h
  by_cases he : p a = p b
  · exact hp.isSeparatedMap a b he h
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation he
  exact ⟨_, _, hu.preimage hp.continuous, hv.preimage hp.continuous, ha, hb, hd.preimage p⟩

private lemma compact_nhds [LocallyCompactSpace X] (hp : IsCoveringMap p) (e : E) :
    ∃ K ∈ 𝓝 e, IsCompact K := by
  obtain ⟨φ, he, _⟩ := hp.isLocalHomeomorph e
  obtain ⟨K, hc, hi, hK⟩ := exists_compact_subset φ.open_target (φ.map_source he)
  refine ⟨φ.symm '' K, ?_, hc.image_of_continuousOn (φ.continuousOn_symm.mono hK)⟩
  filter_upwards [φ.open_source.mem_nhds he,
    (φ.continuousAt he).preimage_mem_nhds (mem_interior_iff_mem_nhds.mp hi)] with x hx hx'
  exact ⟨φ x, hx', φ.left_inv hx⟩

private lemma finite_translates [T2Space X] (hp : IsQuotientCoveringMap p G) {K L : Set E}
    (hK : IsCompact K) (hL : IsCompact L) :
    ∃ S : Finset G, ∀ g : G, ∀ e ∈ K, g • e ∈ L → g ∈ S := by
  have := hp.toContinuousConstSMul
  let U : G → Set (E × E) := fun g ↦ interior {z | ∀ h : G, h • z.1 = z.2 → h = g}
  have hcov : {z : E × E | p z.2 = p z.1} ⊆ ⋃ g, U g := by
    rintro ⟨a, b⟩ he
    change p b = p a at he
    obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp he
    obtain ⟨V, hv, hd⟩ := hp.disjoint a
    refine mem_iUnion.mpr ⟨g, mem_interior_iff_mem_nhds.mpr ?_⟩
    have hV : (fun b : E ↦ g⁻¹ • b) ⁻¹' V ∈ 𝓝 (g • a) :=
      (continuous_const_smul (g⁻¹)).continuousAt.preimage_mem_nhds (by simpa)
    filter_upwards [prod_mem_nhds hv hV] with z hz
    intro h hh
    have h1 := hd (g⁻¹ * h) ⟨g⁻¹ • z.2, ⟨z.1, hz.1, by simp only [mul_smul, hh]⟩, hz.2⟩
    exact (inv_mul_eq_one.mp h1).symm
  have hc := (hK.prod hL).inter_right
    (isClosed_eq (hp.continuous.comp continuous_snd) (hp.continuous.comp continuous_fst))
  obtain ⟨S, hS⟩ := hc.elim_finite_subcover U (fun _ ↦ isOpen_interior)
    (inter_subset_right.trans hcov)
  refine ⟨S, fun g e he hg ↦ ?_⟩
  obtain ⟨h, hh, hu⟩ := mem_iUnion₂.mp (hS (a := (e, g • e)) ⟨⟨he, hg⟩, hp.map_smul g⟩)
  exact (interior_subset hu g rfl).symm ▸ hh

variable [cw : CWComplex (univ : Set X)]

private abbrev Disk (n : ℕ) := ↥(closedBall (0 : Fin n → ℝ) 1)

private lemma lift_disk (hp : IsQuotientCoveringMap p G) (n : ℕ) (j : cw.cell n) :
    ∃ f : (Fin n → ℝ) → E, ContinuousOn f (closedBall 0 1) ∧
      ∀ v ∈ closedBall 0 1, p (f v) = cw.map n j v := by
  classical
  let a : Disk n := ⟨0, mem_closedBall_self zero_le_one⟩
  have hcv := convex_closedBall (0 : Fin n → ℝ) (1 : ℝ)
  have := hcv.contractibleSpace ⟨_, a.property⟩
  have := Convex.locallyPathConnectedSpace _ hcv
  let F : C(Disk n, X) := ⟨fun v ↦ cw.map n j v.val, (cw.continuousOn n j).domRestrict⟩
  obtain ⟨e, he⟩ := hp.surjective (F a)
  obtain ⟨L, ⟨_, hL⟩, _⟩ := hp.isCoveringMap.existsUnique_continuousMap_lifts F a e he
  let f : (Fin n → ℝ) → E := fun v ↦ if h : v ∈ closedBall 0 1 then L ⟨v, h⟩ else e
  have hf (v : Disk n) : f v.val = L v := dite_eq_left v.property
  refine ⟨f, continuousOn_iff_continuous_domRestrict.mpr ?_, ?_⟩
  · rw [show (closedBall 0 1).domRestrict f = L from funext hf]
    exact L.continuous
  · intro v hv
    exact (congrArg p (hf ⟨v, hv⟩)).trans (congrFun hL ⟨v, hv⟩)

variable (hp : IsQuotientCoveringMap p G)

private def liftMap (n : ℕ) (j : G × cw.cell n) : (Fin n → ℝ) → E :=
  fun v ↦ j.1 • (lift_disk hp n j.2).choose v

private lemma continuous_liftMap (n : ℕ) (j : G × cw.cell n) :
    ContinuousOn (liftMap hp n j) (closedBall 0 1) := by
  have := hp.toContinuousConstSMul
  exact (continuous_const_smul j.1).comp_continuousOn (lift_disk hp n j.2).choose_spec.1

private lemma proj_liftMap (n : ℕ) (j : G × cw.cell n) {v : Fin n → ℝ}
    (hv : v ∈ closedBall 0 1) : p (liftMap hp n j v) = cw.map n j.2 v :=
  (hp.map_smul j.1).trans ((lift_disk hp n j.2).choose_spec.2 _ hv)

private lemma left_inv (n : ℕ) (j : G × cw.cell n) {v : Fin n → ℝ} (hv : v ∈ ball 0 1) :
    (cw.map n j.2).symm (p (liftMap hp n j v)) = v := by
  rw [proj_liftMap hp n j (ball_subset_closedBall hv)]
  exact (cw.map n j.2).left_inv (by rw [cw.source_eq]; exact hv)

private def liftEquiv (n : ℕ) (j : G × cw.cell n) : PartialEquiv (Fin n → ℝ) E where
  toFun := liftMap hp n j
  invFun e := (cw.map n j.2).symm (p e)
  source := ball 0 1
  target := liftMap hp n j '' ball 0 1
  map_source' v hv := ⟨v, hv, rfl⟩
  map_target' := by
    rintro _ ⟨v, hv, rfl⟩
    rwa [left_inv hp n j hv]
  left_inv' _ hv := left_inv hp n j hv
  right_inv' := by
    rintro _ ⟨v, hv, rfl⟩
    rw [left_inv hp n j hv]

private lemma continuous_inv (n : ℕ) (j : G × cw.cell n) :
    ContinuousOn (liftEquiv hp n j).symm (liftEquiv hp n j).target := by
  refine (cw.continuousOn_symm n j.2).comp hp.continuous.continuousOn ?_
  rintro _ ⟨v, hv, rfl⟩
  rw [proj_liftMap hp n j (ball_subset_closedBall hv)]
  exact (cw.map n j.2).map_source (by rw [cw.source_eq]; exact hv)

private lemma disjoint_cells :
    (univ : Set (Σ n, G × cw.cell n)).PairwiseDisjoint
      (fun c ↦ liftMap hp c.1 c.2 '' ball 0 1) := by
  have := hp.isCancelSMul
  rintro ⟨n, g, i⟩ _ ⟨m, h, j⟩ _ hne
  apply disjoint_left.mpr
  rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
  change liftMap hp m (h, j) w = liftMap hp n (g, i) v at he
  have hproj := congrArg p he
  rw [proj_liftMap hp _ _ (ball_subset_closedBall hw),
    proj_liftMap hp _ _ (ball_subset_closedBall hv)] at hproj
  have hij := CWComplex.eq_of_not_disjoint_openCell (C := (univ : Set X)) (j := j) (i := i)
    (not_disjoint_iff.mpr ⟨cw.map n i v, ⟨w, hw, hproj⟩, ⟨v, hv, rfl⟩⟩)
  cases hij
  have hwv := (cw.map _ _).injOn (by rw [cw.source_eq]; exact hw)
    (by rw [cw.source_eq]; exact hv) hproj
  subst w
  have hhg : h = g := IsCancelSMul.right_cancel h g _ he
  subst h
  exact hne rfl

variable [T2Space X] [CompactSpace X]

private lemma finite_near {L : Set E} (hL : IsCompact L) :
    ∃ S : Finset G, ∀ e ∈ L, ∀ n (j : cw.cell n), p e ∈ cwClosedCell n j →
      ∃ g ∈ S, e ∈ liftMap hp n (g, j) '' closedBall 0 1 := by
  have : Finite (Σ n, cw.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let K := ⋃ i : Σ n, cw.cell n, (lift_disk hp i.1 i.2).choose '' closedBall 0 1
  have hK : IsCompact K := isCompact_iUnion fun i ↦
    (isCompact_closedBall _ _).image_of_continuousOn (lift_disk hp i.1 i.2).choose_spec.1
  obtain ⟨S, hS⟩ := finite_translates hp hK hL
  refine ⟨S, ?_⟩
  rintro e he n j ⟨v, hv, hev⟩
  have h := ((lift_disk hp n j).choose_spec.2 v hv).trans hev
  obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp h.symm
  have hk : (lift_disk hp n j).choose v ∈ K :=
    mem_iUnion.mpr ⟨⟨n, j⟩, v, hv, rfl⟩
  exact ⟨g, hS g _ hk (mem_of_eq_of_mem hg he), v, hv, hg⟩

private lemma finite_frontier (n : ℕ) (j : G × cw.cell n) :
    ∃ I : ∀ m, Finset (G × cw.cell m), MapsTo (liftMap hp n j) (sphere 0 1)
      (⋃ (m < n) (i ∈ I m), liftMap hp m i '' closedBall 0 1) := by
  classical
  have hc := (isCompact_sphere (0 : Fin n → ℝ) 1).image_of_continuousOn
    ((continuous_liftMap hp n j).mono sphere_subset_closedBall)
  obtain ⟨S, hS⟩ := finite_near hp hc
  obtain ⟨I, hI⟩ := cw.mapsTo' n j.2
  refine ⟨fun m ↦ S ×ˢ I m, ?_⟩
  intro v hv
  obtain ⟨m, hm, hw⟩ := mem_iUnion₂.mp (hI hv)
  obtain ⟨i, hi, hvi⟩ := mem_iUnion₂.mp hw
  obtain ⟨g, hg, hgi⟩ := hS _ ⟨v, hv, rfl⟩ m i (by
    rw [proj_liftMap hp _ _ (sphere_subset_closedBall hv)]
    exact hvi)
  exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion₂.mpr ⟨(g, i), Finset.mem_product.mpr ⟨hg, hi⟩, hgi⟩⟩

omit [TopologicalSpace E] [T2Space X] [CompactSpace X] in
private lemma mem_closed (e : E) : ∃ (n : ℕ) (j : cw.cell n), p e ∈ cwClosedCell n j := by
  have hu : (⋃ (n : ℕ) (i : cw.cell n), cwClosedCell n i) = univ := cw.union'
  exact mem_iUnion₂.mp (hu.symm ▸ mem_univ (p e))

private lemma cover_cells :
    (⋃ (n : ℕ) (j : G × cw.cell n), liftMap hp n j '' closedBall 0 1) = univ := by
  refine eq_univ_iff_forall.mpr fun e ↦ ?_
  obtain ⟨n, i, hi⟩ := mem_closed (p := p) e
  obtain ⟨_, h⟩ := finite_near hp (isCompact_singleton (x := e))
  obtain ⟨g, _, hg⟩ := h e rfl n i hi
  exact mem_iUnion₂.mpr ⟨n, (g, i), hg⟩

private lemma weak_topology (A : Set E)
    (h : ∀ n (j : G × cw.cell n), IsClosed (A ∩ liftMap hp n j '' closedBall 0 1)) :
    IsClosed A := by
  have : Finite (Σ n, cw.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro e he
  obtain ⟨K, hk, hc⟩ := compact_nhds hp.isCoveringMap e
  obtain ⟨S, hS⟩ := finite_near hp hc
  let V := ⋃ g : S, ⋃ i : Σ n, cw.cell n, A ∩ liftMap hp i.1 (g.val, i.2) '' closedBall 0 1
  have hV : IsClosed V := isClosed_iUnion_of_finite fun _ ↦
    isClosed_iUnion_of_finite fun _ ↦ h _ _
  have heV : e ∈ Vᶜ := by
    intro hv
    obtain ⟨_, _, heA, _⟩ := mem_iUnion₂.mp hv
    exact he heA
  filter_upwards [hk, hV.isOpen_compl.mem_nhds heV] with y hy hny
  intro hyA
  obtain ⟨n, i, hi⟩ := mem_closed (p := p) y
  obtain ⟨g, hg, hgi⟩ := hS y hy n i hi
  exact hny (mem_iUnion₂.mpr ⟨⟨g, hg⟩, ⟨n, i⟩, hyA, hgi⟩)

@[instance_reducible] private def liftedCW : CWComplex (univ : Set E) where
  cell n := G × cw.cell n
  map := liftEquiv hp
  source_eq _ _ := rfl
  continuousOn := continuous_liftMap hp
  continuousOn_symm := continuous_inv hp
  pairwiseDisjoint' := disjoint_cells hp
  mapsTo' := finite_frontier hp
  closed' A _ := weak_topology hp A
  union' := cover_cells hp

end LiftCells

/-- The total space of a regular covering of a compact CW complex is a CW complex. -/
theorem regularCover_cw {E X G : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [Group G] [MulAction G E] [h : CWComplexSpace X] [CompactSpace X]
    {p : E → X} (hp : IsQuotientCoveringMap p G) : CWComplexSpace E := by
  have := h.t2
  let := h.cw.some
  exact ⟨LiftCells.cover_t2 hp.isCoveringMap, ⟨LiftCells.liftedCW hp⟩⟩

/-- The universal cover of a connected compact aspherical CW complex is contractible. -/
theorem contractible_pathCover {X : Type u} [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] [PreconnectedSpace X] [AsphericalSpace X] (x : X) :
    ContractibleSpace (PathCover x) := by
  have : Nonempty X := ⟨x⟩
  have := cw_locallyPathConnected (X := X)
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  have := regularCover_cw hp
  have := PathCover.simplyConnected hp.isCoveringMap
  have : AsphericalSpace (PathCover x) :=
    ⟨fun e n hn ↦ by
      have := AsphericalSpace.out e.proj n hn
      exact (coveringHomotopyGroupEquiv hp.isCoveringMap e hn).subsingleton⟩
  exact cw_simplyConnected_aspherical_contractible

end TopologyByExample.CWComplexes

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CWTorusEquiv
section _Consolidated_007

/-!
# Homotopy uniqueness for compact quotients of contractible covers

For a regular covering with contractible total space and compact Hausdorff base,
the deck group determines the homotopy type of the base. To build a map upstairs
we construct a family of contractions on the target, parametrised by the source
and equivariant under simultaneous translation. Each step contracts in the
coordinates of a single sheet, with a cutoff supported in a trivialising open set.
Compactness lets us compose finitely many steps so the final value is independent
of the starting point. This yields both existence and homotopy uniqueness of
equivariant maps, without choosing cell structures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Function
open scoped unitInterval

namespace TopologyByExample.CWComplexes

namespace CoverComparison

variable {X Y E F G H : Type*} [TopologicalSpace E] [TopologicalSpace F]
    [TopologicalSpace X] [TopologicalSpace Y] [Group G] [Group H]
    [MulAction G E] [MulAction H F] {p : E → X} {q : F → Y}

private lemma coords (hp : IsQuotientCoveringMap p G) (x : X) :
    ∃ (V : Set X) (c : E → G), IsOpen V ∧ x ∈ V ∧
      (∀ e, p e ∈ V → ∀ᶠ d in 𝓝 e, c d = c e) ∧
      ∀ e, p e ∈ V → ∀ g : G, c (g • e) = g * c e := by
  classical
  have := hp.toContinuousConstSMul
  obtain ⟨a, rfl⟩ := hp.surjective x
  obtain ⟨D, ha, hd⟩ := hp.disjoint a
  let U := interior D
  have ho : IsOpen U := isOpen_interior
  have hex (e : E) (h : p e ∈ p '' U) : ∃ g : G, g⁻¹ • e ∈ U := by
    obtain ⟨d, hd, he⟩ := h
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp he.symm
    change g • d = e at hg
    exact ⟨g, by rw [← hg, inv_smul_smul]; exact hd⟩
  let c : E → G := fun e ↦ if h : p e ∈ p '' U then (hex e h).choose else 1
  have hmem (e : E) (h : p e ∈ p '' U) : (c e)⁻¹ • e ∈ U := by
    unfold c
    rw [dite_eq_left h]
    exact (hex e h).choose_spec
  have huniq (d : E) (g : G) (hdg : g⁻¹ • d ∈ U) : c d = g := by
    have h := hmem d ⟨_, hdg, hp.map_smul _⟩
    have hh := hd ((c d)⁻¹ * g)
      ⟨_, ⟨_, interior_subset hdg, mul_smul _ _ _ |>.trans
        (congrArg ((c d)⁻¹ • ·) (smul_inv_smul g d))⟩, interior_subset h⟩
    exact inv_mul_eq_one.mp hh
  refine ⟨p '' U, c, hp.isCoveringMap.isOpenMap _ ho, ⟨a, mem_interior_iff_mem_nhds.mpr ha, rfl⟩,
    ?_, ?_⟩
  · intro e he
    filter_upwards [(ho.preimage (continuous_const_smul (c e)⁻¹)).mem_nhds (hmem e he)]
      with d hd'
    exact huniq d _ hd'
  · intro e he g
    apply huniq
    rw [mul_inv_rev, mul_smul, inv_smul_smul]
    exact hmem e he

private def Collapses (p : E → X) (φ : G →* H) (F : Type*) [TopologicalSpace F]
    [MulAction H F] (s : Set X) : Prop :=
  ∃ L : C(I × E × F, F), (∀ e z, L (0, e, z) = z) ∧
    (∀ t e z (g : G), L (t, g • e, φ g • z) = φ g • L (t, e, z)) ∧
    ∀ e, p e ∈ s → ∀ z w, L (1, e, z) = L (1, e, w)

omit [TopologicalSpace X] in
private lemma collapse_union {φ : G →* H} {s t : Set X} (hs : Collapses p φ F s)
    (ht : Collapses p φ F t) : Collapses p φ F (s ∪ t) := by
  obtain ⟨L, l₀, leq, l₁⟩ := hs
  obtain ⟨M, m₀, meq, m₁⟩ := ht
  refine ⟨⟨fun u ↦ M (u.1, u.2.1, L u),
    M.continuous.comp (continuous_fst.prodMk
      ((continuous_fst.comp continuous_snd).prodMk L.continuous))⟩, ?_, ?_, ?_⟩
  · intro e z
    exact (m₀ e _).trans (l₀ e z)
  · intro t e z g
    change M (t, g • e, L (t, g • e, φ g • z)) = φ g • M (t, e, L (t, e, z))
    rw [leq, meq]
  · intro e he z w
    change M (1, e, L (1, e, z)) = M (1, e, L (1, e, w))
    rcases he with he | he
    · rw [l₁ e he z w]
    · exact m₁ e he _ _

variable [CompactSpace X] [T2Space X] [ContractibleSpace F] [ContinuousConstSMul H F]

private lemma collapse_local (hp : IsQuotientCoveringMap p G) (φ : G →* H) (x : X) :
    ∃ K ∈ 𝓝 x, Collapses p φ F K := by
  obtain ⟨V, c, ho, hx, hc, heq⟩ := coords hp x
  obtain ⟨K, hk, hi, hsub⟩ := exists_compact_subset ho hx
  obtain ⟨ρ, hρ, _, hs, hb⟩ := exists_continuousMap_one_of_isCompact_subset_isOpen hk ho hsub
  let r : X → I := fun y ↦ ⟨ρ y, hb y⟩
  have hr : Continuous r := ρ.continuous.subtype_mk _
  obtain ⟨z₀, ⟨D⟩⟩ := id_nullhomotopic F
  let L : H → I × E × F → F := fun h u ↦ h • D (u.1 * r (p u.2.1), h⁻¹ • u.2.2)
  have hL (h : H) : Continuous (L h) :=
    (continuous_const_smul h).comp (D.continuous.comp
      ((continuous_fst.mul
        (hr.comp (hp.continuous.comp (continuous_fst.comp continuous_snd)))).prodMk
        ((continuous_const_smul h⁻¹).comp (continuous_snd.comp continuous_snd))))
  have hzero (h : H) (u : I × E × F) (hu : u.1 * r (p u.2.1) = 0) : L h u = u.2.2 := by
    dsimp [L]
    simp [hu]
  let M : I × E × F → F := fun u ↦ L (φ (c u.2.1)) u
  have hM : Continuous M := by
    rw [continuous_iff_continuousAt]
    intro u
    by_cases hu : p u.2.1 ∈ V
    · apply (hL (φ (c u.2.1))).continuousAt.congr_of_eventuallyEq
      filter_upwards [(continuous_fst.comp continuous_snd).continuousAt.eventually
        (hc _ hu)] with v hv
      exact congrArg (fun g ↦ L (φ g) v) hv
    · apply (continuous_snd.comp continuous_snd).continuousAt.congr_of_eventuallyEq
      have hz := notMem_tsupport_iff_eventuallyEq.mp (mt (@hs _) hu)
      filter_upwards [(hp.continuous.comp
        (continuous_fst.comp continuous_snd)).continuousAt.eventually hz] with v hv
      apply hzero
      have hv' : r (p v.2.1) = 0 := Subtype.ext hv
      rw [hv', mul_zero]
  refine ⟨K, mem_interior_iff_mem_nhds.mp hi, ⟨M, hM⟩, fun e z ↦ hzero _ _ (zero_mul _), ?_, ?_⟩
  · intro t e z g
    change M (t, g • e, φ g • z) = φ g • M (t, e, z)
    by_cases he : p e ∈ V
    · dsimp [M, L]
      rw [hp.map_smul, heq e he, map_mul, mul_inv_rev, mul_smul, mul_smul, inv_smul_smul]
    · have hz : r (p e) = 0 :=
        Subtype.ext ((notMem_tsupport_iff_eventuallyEq.mp (mt (@hs _) he)).eq_of_nhds)
      have hg : r (p (g • e)) = 0 := by rw [hp.map_smul, hz]
      exact (hzero _ (t, g • e, φ g • z) (by simp [hg])).trans
        (congrArg (φ g • ·) (hzero _ (t, e, z) (by simp [hz])).symm)
  · intro e he z w
    have h1 : r (p e) = 1 := Subtype.ext (hρ he)
    change M (1, e, z) = M (1, e, w)
    simp [M, L, h1]

private lemma collapse (hp : IsQuotientCoveringMap p G) (φ : G →* H) :
    Collapses p φ F univ := by
  classical
  choose K hk h using collapse_local (F := F) hp φ
  obtain ⟨S, hu, hs⟩ := isCompact_univ.elim_nhds_subcover K (fun x _ ↦ hk x)
  rw [← eq_univ_of_univ_subset hs]
  clear hs hu
  induction S using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    exact ⟨⟨fun u ↦ u.2.2, continuous_snd.comp continuous_snd⟩, fun _ _ ↦ rfl,
      fun _ _ _ _ ↦ rfl, fun _ h ↦ h.elim⟩
  | insert x S _ ih =>
    rw [Finset.set_biUnion_insert]
    exact collapse_union (h x) ih

private lemma equivariant (hp : IsQuotientCoveringMap p G) (φ : G →* H) :
    ∃ f : C(E, F), ∀ (g : G) e, f (g • e) = φ g • f e := by
  obtain ⟨L, _, he, h1⟩ := collapse (F := F) hp φ
  obtain ⟨z⟩ := (inferInstance : Nonempty F)
  refine ⟨⟨fun e ↦ L (1, e, z), L.continuous.comp
    (continuous_const.prodMk (continuous_id.prodMk continuous_const))⟩, ?_⟩
  intro g e
  exact (h1 _ (mem_univ _) z _).trans (he 1 e z g)

private lemma descend (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q H)
    (φ : G →* H) :
    ∃ (f : C(E, F)) (b : C(X, Y)), (∀ (g : G) e, f (g • e) = φ g • f e) ∧
      ∀ e, b (p e) = q (f e) := by
  obtain ⟨f, hf⟩ := equivariant (F := F) hp φ
  let P : C(E, X) := ⟨p, hp.continuous⟩
  let R : C(E, Y) := ⟨q ∘ f, hq.continuous.comp f.continuous⟩
  have h : FactorsThrough R P := by
    intro a b hab
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp hab
    change g • b = a at hg
    subst a
    change q (f (g • b)) = q (f b)
    rw [hf, hq.map_smul]
  have hP : IsQuotientMap P := hp.toIsQuotientMap
  exact ⟨f, hP.lift R h, hf, DFunLike.congr_fun (hP.lift_comp R h)⟩

private lemma homotopic (hp : IsQuotientCoveringMap p G) [ContractibleSpace E] (f : C(E, E))
    (b : C(X, X)) (hf : ∀ (g : G) e, f (g • e) = g • f e) (hb : ∀ e, b (p e) = p (f e)) :
    b.Homotopic (ContinuousMap.id X) := by
  have := hp.toContinuousConstSMul
  obtain ⟨L, h0, he, h1⟩ := collapse (F := E) hp (MonoidHom.id G)
  let P : C(I × E, I × X) :=
    ⟨Prod.map id p, continuous_id.prodMap hp.continuous⟩
  have hP : IsQuotientMap P :=
    (IsOpenQuotientMap.id.prodMap hp.isOpenQuotientMap).isQuotientMap
  have aux (f : C(E, E)) (b : C(X, X)) (hf : ∀ (g : G) e, f (g • e) = g • f e)
      (hb : ∀ e, b (p e) = p (f e)) :
      ∃ c : C(X, X), b.Homotopic c ∧ ∀ e, c (p e) = p (L (1, e, e)) := by
    let R : C(I × E, X) :=
      ⟨fun u ↦ p (L (u.1, u.2, f u.2)), hp.continuous.comp (L.continuous.comp
        (continuous_fst.prodMk (continuous_snd.prodMk (f.continuous.comp continuous_snd))))⟩
    have h : FactorsThrough R P := by
      rintro ⟨t, a⟩ ⟨s, d⟩ h
      change (t, p a) = (s, p d) at h
      obtain ⟨rfl, had⟩ := Prod.mk.inj h
      obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp had
      change g • d = a at hg
      subst a
      change p (L (t, g • d, f (g • d))) = p (L (t, d, f d))
      rw [hf]
      exact (congrArg p (he t d (f d) g)).trans (hp.map_smul _)
    let D := hP.lift R h
    have hd (t : I) (e : E) : D (t, p e) = p (L (t, e, f e)) :=
      DFunLike.congr_fun (hP.lift_comp R h) (t, e)
    refine ⟨⟨fun x ↦ D (1, x), D.continuous.comp (continuous_const.prodMk continuous_id)⟩,
      ⟨{ toContinuousMap := D, map_zero_left := ?_, map_one_left := fun _ ↦ rfl }⟩,
      fun e ↦ (hd 1 e).trans (congrArg p (h1 e (mem_univ _) _ _))⟩
    intro x
    obtain ⟨e, rfl⟩ := hp.surjective x
    exact (hd 0 e).trans ((congrArg p (h0 e (f e))).trans (hb e).symm)
  obtain ⟨c, hc, hc'⟩ := aux f b hf hb
  obtain ⟨d, hd, hd'⟩ :=
    aux (ContinuousMap.id E) (ContinuousMap.id X) (fun _ _ ↦ rfl) (fun _ ↦ rfl)
  have hcd : c = d := ContinuousMap.ext fun x ↦ by
    obtain ⟨e, rfl⟩ := hp.surjective x
    exact (hc' e).trans (hd' e).symm
  exact hc.trans (hcd.symm ▸ hd.symm)

end CoverComparison

open CoverComparison

/-- Compact Hausdorff quotients of contractible regular covers are homotopy equivalent
when the groups acting on the covers are isomorphic. -/
theorem homotopyEquiv_of_regularCovers {X Y E F G H : Type*} [TopologicalSpace E]
    [TopologicalSpace F] [TopologicalSpace X] [TopologicalSpace Y] [Group G] [Group H]
    [MulAction G E] [MulAction H F] [CompactSpace X] [T2Space X] [CompactSpace Y]
    [T2Space Y] [ContractibleSpace E] [ContractibleSpace F] {p : E → X} {q : F → Y}
    (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q H) (φ : G ≃* H) :
    Nonempty (ContinuousMap.HomotopyEquiv X Y) := by
  have := hp.toContinuousConstSMul
  have := hq.toContinuousConstSMul
  obtain ⟨f, b, hf, hb⟩ := descend hp hq φ.toMonoidHom
  obtain ⟨g, c, hg, hc⟩ := descend hq hp φ.symm.toMonoidHom
  refine ⟨⟨b, c, homotopic hp (g.comp f) _ ?_ ?_, homotopic hq (f.comp g) _ ?_ ?_⟩⟩
  · intro a e
    simp [hf, hg]
  · intro e
    simp [hb, hc]
  · intro a z
    simp [hg, hf]
  · intro z
    simp [hc, hb]

end TopologyByExample.CWComplexes

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CWTupleChains
section _Consolidated_008

/-!
# Augmented rational chains on finite tuples

We index by tuple length, so length zero is the augmentation. Prepending a vertex
contracts the chain complex, which forces a diagonal coefficient in any augmented
chain endomorphism vanishing in high degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

/-- Rational chains on tuples of length `n`. -/
abbrev K (A : Type*) (n : ℕ) := (Fin n → A) →₀ ℚ

variable {A : Type*}

/-- The alternating deletion map on tuples. -/
def del (n : ℕ) : K A (n + 1) →ₗ[ℚ] K A n :=
  ∑ i : Fin (n + 1), (-1 : ℚ) ^ i.val • Finsupp.lmapDomain ℚ ℚ (fun w ↦ w ∘ i.succAbove)

theorem del_single {n : ℕ} (w : Fin (n + 1) → A) (r : ℚ) :
    del n (Finsupp.single w r) =
      ∑ i : Fin (n + 1), (-1 : ℚ) ^ i.val • Finsupp.single (w ∘ i.succAbove) r := by
  simp only [del, LinearMap.sum_apply, LinearMap.smul_apply, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single]

/-- Cone with vertex `a`. -/
def prepend (a : A) (n : ℕ) : K A n →ₗ[ℚ] K A (n + 1) :=
  Finsupp.lmapDomain ℚ ℚ (fun w ↦ Fin.cons a w)

theorem prepend_single (a : A) {n : ℕ} (w : Fin n → A) (r : ℚ) :
    prepend a n (Finsupp.single w r) = Finsupp.single (Fin.cons a w) r :=
  Finsupp.mapDomain_single

theorem del_prepend_zero (a : A) (c : K A 0) : del 0 (prepend a 0 c) = c := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | single w r =>
    rw [prepend_single, del_single, Fin.sum_univ_one]
    simp only [Fin.val_zero, pow_zero, one_smul]
    rw [Subsingleton.elim (Fin.cons a w ∘ (0 : Fin 1).succAbove) w]

theorem del_prepend (a : A) (n : ℕ) (c : K A (n + 1)) :
    del (n + 1) (prepend a (n + 1) c) = c - prepend a n (del n c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add, hx, hy]
    abel
  | single w r =>
    rw [prepend_single, del_single, Fin.sum_univ_succ, del_single, map_sum]
    simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_succ, pow_succ, mul_neg_one, neg_smul,
      Finset.sum_neg_distrib, map_smul, prepend_single, ← sub_eq_add_neg]
    have h0 : Fin.cons a w ∘ (0 : Fin (n + 2)).succAbove = w := by funext i; simp
    rw [h0]
    congr 1
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have he : Fin.cons a w ∘ i.succ.succAbove = Fin.cons a (w ∘ i.succAbove) := by
      funext j
      cases j using Fin.cases <;> simp
    rw [he]

theorem del_del (n : ℕ) (c : K A (n + 2)) : del n (del (n + 1) c) = 0 := by
  induction n with
  | zero =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single w r =>
      rw [← Fin.cons_self_tail w, ← prepend_single, del_prepend, map_sub, del_prepend_zero,
        sub_self]
  | succ n ih =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single w r =>
      rw [← Fin.cons_self_tail w, ← prepend_single, del_prepend, map_sub, del_prepend, ih,
        map_zero, sub_zero, sub_self]


section Trace

section
variable [Fintype A]

private def tr {n : ℕ} (f : K A n →ₗ[ℚ] K A n) : ℚ :=
  ∑ w, f (Finsupp.single w 1) w

private theorem expand {m n : ℕ} (f : K A m →ₗ[ℚ] K A n) (c : K A m) (w : Fin n → A) :
    f c w = ∑ v, c v * f (Finsupp.single v 1) w := by
  conv_lhs => rw [← Finsupp.univ_sum_single c, map_sum, Finset.sum_apply']
  refine Finset.sum_congr rfl fun v _ ↦ ?_
  have he : Finsupp.single v (c v) = c v • Finsupp.single v (1 : ℚ) := by
    rw [Finsupp.smul_single, smul_eq_mul, mul_one]
  rw [he, map_smul, Finsupp.smul_apply, smul_eq_mul]

private theorem tr_comm {m n : ℕ} (f : K A m →ₗ[ℚ] K A n) (g : K A n →ₗ[ℚ] K A m) :
    tr (f.comp g) = tr (g.comp f) := by
  unfold tr
  simp only [LinearMap.comp_apply]
  simp_rw [expand f (g _), expand g (f _)]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ ↦ Finset.sum_congr rfl fun _ _ ↦ mul_comm _ _

end

/-- An augmentation-preserving chain endomorphism vanishing on tuples of length
`d + 2` has a nonzero diagonal coefficient in some positive length at most `d + 1`. -/
theorem diagonal [Finite A] (a : A) (d : ℕ) (F : ∀ n, K A n →ₗ[ℚ] K A n)
    (h0 : ∀ c, F 0 c = c)
    (hd : ∀ n, n ≤ d + 1 → ∀ c, del n (F (n + 1) c) = F n (del n c))
    (ht : ∀ c, F (d + 2) c = 0) :
    ∃ n ≤ d, ∃ w, F (n + 1) (Finsupp.single w 1) w ≠ 0 := by
  classical
  by_contra! h
  let := Fintype.ofFinite A
  let D (n : ℕ) := tr ((del n).comp ((F (n + 1)).comp (prepend a n)))
  have hD (n : ℕ) (hn : n ≤ d + 1) : D n ≠ 0 := by
    induction n with
    | zero =>
      simp [D, tr, hd 0 hn, del_prepend_zero, h0]
    | succ n ih =>
      apply ne_of_eq_of_ne _ (neg_ne_zero.mpr (ih (by omega)))
      dsimp only [D]
      rw [tr_comm (del n)]
      unfold tr
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun w _ ↦ ?_
      simp only [LinearMap.comp_apply, hd (n + 1) hn, del_prepend, map_sub, Finsupp.sub_apply,
        h n (by omega) w, zero_sub]
  apply hD (d + 1) le_rfl
  simp [D, tr, ht]

end Trace

end TopologyByExample.CWComplexes.Lefschetz

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CWOrderedChains
section _Consolidated_009

/-!
# Ordered labels on singular simplices

Coning the boundary at the least vertex label, discarding repetitions, gives a
chain map supported on strictly increasing tuples. A simplex labelled with fewer
labels than vertices therefore maps to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWComplexes.Lefschetz

variable {A : Type*} [LinearOrder A]

/-- Extend a function on basis elements by linearity. -/
def extend {I V : Type*} [AddCommGroup V] [Module ℚ V] (f : I → V) :
    (I →₀ ℚ) →ₗ[ℚ] V :=
  Finsupp.lsum ℚ fun i ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ).smulRight (f i)

@[simp]
theorem extend_single {I V : Type*} [AddCommGroup V] [Module ℚ V] (f : I → V)
    (i : I) (c : ℚ) : extend f (Finsupp.single i c) = c • f i := by
  simp only [extend, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]

theorem lift_support {I J : Type*} {s : Set J} (f : (I →₀ ℚ) →ₗ[ℚ] (J →₀ ℚ))
    (c : I →₀ ℚ) (h : ∀ i ∈ c.support, f (Finsupp.single i 1) ∈ Finsupp.supported ℚ ℚ s) :
    f c ∈ Finsupp.supported ℚ ℚ s := by
  have he : f c = ∑ i ∈ c.support, c i • f (Finsupp.single i 1) := by
    simp_rw [← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one, ← map_sum]
    rw [← Finsupp.sum, Finsupp.sum_single]
  rw [he]
  exact Submodule.sum_mem _ fun i hi ↦ Submodule.smul_mem _ _ (h i hi)

/-- Cone with a repeated or out-of-order initial vertex suppressed. -/
def cone (a : A) (n : ℕ) : K A n →ₗ[ℚ] K A (n + 1) :=
  extend fun w ↦ if ∀ i, a < w i then Finsupp.single (Fin.cons a w) 1 else 0

private theorem cone_eq (a : A) {n : ℕ} (w : Fin n → A) (r : ℚ) (h : ∀ i, a < w i) :
    cone a n (Finsupp.single w r) = prepend a n (Finsupp.single w r) := by
  simp [cone, h, prepend_single, Finsupp.smul_single]

private theorem cone_prepend (a : A) (n : ℕ) (c : K A n) :
    cone a (n + 1) (prepend a n c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single w r =>
    have h : ¬∀ i, a < (Fin.cons a w : Fin (n + 1) → A) i := fun he ↦ by simpa using he 0
    simp [prepend_single, cone, h]

private theorem cone_boundary (a : A) {n : ℕ} (w : Fin (n + 1) → A) (r : ℚ)
    (h : StrictMono w) (ha : ∀ i, a ≤ w i) :
    del (n + 1) (cone a (n + 1) (Finsupp.single w r)) =
      Finsupp.single w r - cone a n (del n (Finsupp.single w r)) := by
  by_cases he : a = w 0
  · have ht : ∀ i, a < Fin.tail w i := fun i ↦ he ▸ h (Fin.succ_pos i)
    have hw : w = Fin.cons a (Fin.tail w) := by rw [he, Fin.cons_self_tail]
    conv => lhs; rw [hw, ← prepend_single, cone_prepend, map_zero]
    symm
    apply sub_eq_zero.mpr
    conv_rhs => rw [hw, ← prepend_single]
    cases n with
    | zero =>
      rw [del_prepend_zero, cone_eq _ _ _ ht, prepend_single, ← hw]
    | succ m =>
      rw [del_prepend, map_sub, cone_prepend, sub_zero, cone_eq _ _ _ ht, prepend_single, ← hw]
  have ht : ∀ i, a < w i := fun i ↦ (lt_of_le_of_ne (ha 0) he).trans_le
    (h.monotone (Fin.zero_le i))
  rw [cone_eq a w r ht, del_prepend, del_single, map_sum, map_sum]
  simp only [map_smul]
  congr 1
  exact Finset.sum_congr rfl fun i _ ↦ congrArg (_ • ·)
    (cone_eq a (w ∘ i.succAbove) r (fun j ↦ ht _)).symm

private def Sorted (A : Type*) [LinearOrder A] (n : ℕ) (S : Set A) :=
  Finsupp.supported ℚ ℚ {w : Fin n → A | StrictMono w ∧ ∀ i, w i ∈ S}

private theorem cone_sorted {a : A} {n : ℕ} {S : Set A} (ha : a ∈ S)
    (c : K A n) (hc : c ∈ Sorted A n S) :
    cone a n c ∈ Sorted A (n + 1) S := by
  apply lift_support
  intro w hw
  obtain ⟨h, hs⟩ := (Finsupp.mem_supported ℚ c).mp hc (show w ∈ c.support from hw)
  rw [cone, extend_single, one_smul]
  split_ifs with hlt
  · apply Finsupp.single_mem_supported
    exact ⟨Fin.strictMono_cons.mpr ⟨hlt, h⟩, fun i ↦ by cases i using Fin.cases <;> simp [ha, hs]⟩
  · exact Submodule.zero_mem _

private theorem cone_fill {a : A} {n : ℕ} {S : Set A} (ha : ∀ b ∈ S, a ≤ b)
    (c : K A (n + 1)) (hc : c ∈ Sorted A (n + 1) S) (hz : del n c = 0) :
    del (n + 1) (cone a (n + 1) c) = c := by
  suffices he : del (n + 1) (cone a (n + 1) c) = c - cone a n (del n c) by
    simpa [hz] using he
  have hsum : ∑ w ∈ c.support, Finsupp.single w (c w) = c := Finsupp.sum_single c
  conv_lhs => rw [← hsum, map_sum, map_sum]
  have hf : ∀ w ∈ c.support, del (n + 1) (cone a (n + 1) (Finsupp.single w (c w))) =
      Finsupp.single w (c w) - cone a n (del n (Finsupp.single w (c w))) := by
    intro w hw
    obtain ⟨h, hs⟩ := (Finsupp.mem_supported ℚ c).mp hc (show w ∈ c.support from hw)
    exact cone_boundary a w _ h fun i ↦ ha _ (hs i)
  rw [Finset.sum_congr rfl hf]
  rw [Finset.sum_sub_distrib, ← map_sum, ← map_sum, hsum]

variable {X : Type*} [TopologicalSpace X] (v : X → A)

/-- Singular simplex of degree `n`. -/
abbrev Simplex (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- Labels on the image of a singular simplex. -/
def labels {n : ℕ} (s : Simplex X n) : Set A := Set.range (v ∘ s)

/-- The least label occurring on the simplex exists. -/
theorem least [Finite A] {n : ℕ} (s : Simplex X n) :
    ∃ a ∈ labels v s, ∀ b ∈ labels v s, a ≤ b  := by
    classical
    let t := (Set.toFinite (labels v s)).toFinset
    have hm (a : A) : a ∈ t ↔ a ∈ labels v s := by simp [t]
    have ht : t.Nonempty := ⟨v (s (.single 0)), (hm _).mpr ⟨_, rfl⟩⟩
    exact ⟨t.min' ht, (hm _).mp (t.min'_mem ht),
      fun b hb ↦ t.min'_le b ((hm _).mpr hb)⟩

variable [Finite A]

/-- Label a singular simplex by coning the labelled boundary at the least label. -/
def label : ∀ n, ConcreteChain ℚ X n →ₗ[ℚ] K A (n + 1)
  | 0 => extend fun s ↦ Finsupp.single (fun _ ↦ v (s (.single 0))) 1
  | n + 1 => extend fun s ↦ cone (least v s).choose (n + 1)
      (label n (concreteBoundary ℚ X n (Finsupp.single s 1)))

/-- Labelling respects augmentation. -/
theorem label_zero (s : Simplex X 0) (r : ℚ) :
    del 0 (label v 0 (Finsupp.single s r)) = Finsupp.single Fin.elim0 r := by
  rw [label, extend_single, map_smul, del_single, Fin.sum_univ_one]
  simp only [Fin.val_zero, pow_zero, one_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
  congr 1
  exact Subsingleton.elim _ _

private theorem faces_sorted {n : ℕ} (s : Simplex X (n + 1))
    (ih : ∀ t : Simplex X n,
      label v n (Finsupp.single t 1) ∈ Sorted A (n + 1) (labels v t)) :
    label v n (concreteBoundary ℚ X n (Finsupp.single s 1)) ∈ Sorted A (n + 1) (labels v s) := by
    rw [concreteBoundary_single, map_sum]
    refine Submodule.sum_mem _ fun i _ ↦ ?_
    rw [map_smul]
    refine Submodule.smul_mem _ _ ?_
    have hi := ih (s.comp (stdFaceMap i))
    refine Finsupp.supported_mono (M := ℚ) (R := ℚ) ?_ hi
    rintro w ⟨h, hw⟩
    refine ⟨h, fun j ↦ ?_⟩
    obtain ⟨x, hx⟩ := hw j
    exact ⟨stdFaceMap i x, hx⟩

private theorem label_sorted (n : ℕ) (s : Simplex X n) :
    label v n (Finsupp.single s 1) ∈ Sorted A (n + 1) (labels v s) := by
  induction n with
  | zero =>
    rw [label, extend_single, one_smul]
    exact Finsupp.single_mem_supported _ _ ⟨fun i j hij ↦ by omega, fun _ ↦ ⟨.single 0, rfl⟩⟩
  | succ n ih =>
    rw [label, extend_single, one_smul]
    exact cone_sorted (least v s).choose_spec.1 _ (faces_sorted v s ih)

/-- The labelling map takes faces to the alternating boundary. -/
theorem del_label (n : ℕ) (c : ConcreteChain ℚ X (n + 1)) :
    del (n + 1) (label v (n + 1) c) = label v n (concreteBoundary ℚ X n c) := by
  induction n with
  | _ =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | single s r =>
      have he : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by
        rw [Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [he, map_smul, map_smul, map_smul, map_smul]
      conv_lhs => rw [label, extend_single, one_smul]
      congr 1
      apply cone_fill (least v s).choose_spec.2 _ (faces_sorted v s (label_sorted v _))
      first
      | rw [concreteBoundary_single, Fin.sum_univ_two, map_add, map_add, map_smul, map_smul,
          map_smul, map_smul, label_zero, label_zero]; simp
      | rename_i m ih
        rw [ih, ← LinearMap.comp_apply (concreteBoundary ℚ X m),
          concreteBoundary_comp_concreteBoundary, LinearMap.zero_apply, map_zero]


/-- Each output tuple is strictly increasing and draws its labels from the simplex. -/
theorem label_support {n : ℕ} (s : Simplex X n) {w : Fin (n + 1) → A}
    (h : w ∈ (label v n (Finsupp.single s 1)).support) :
    StrictMono w ∧ ∀ i, w i ∈ labels v s :=
  (Finsupp.mem_supported ℚ _).mp (label_sorted v n s) h

end TopologyByExample.CWComplexes.Lefschetz

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CWHopfBase
section _Consolidated_010

/-!
# Coefficients for the Hopf algebra argument

All constructions in a single argument use one field, including the acyclic
models and all tensor products. The field can be chosen independently for
each invocation of the theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

/-- The coefficient field used throughout a graded chain calculation. -/
class Coefficients where
  /-- Underlying type. -/
  k : Type
  /-- Field operations. -/
  field : Field k

attribute [instance_reducible, instance] Coefficients.field

/-- The field selected by the coefficient instance. -/
scoped notation "𝕜" => Coefficients.k

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

/-- Extend a function on basis elements by linearity. -/
def extend {I V : Type*} [AddCommGroup V] [Module 𝕜 V] (f : I → V) :
    (I →₀ 𝕜) →ₗ[𝕜] V :=
  Finsupp.lsum 𝕜 fun i ↦ (LinearMap.id : 𝕜 →ₗ[𝕜] 𝕜).smulRight (f i)

@[simp]
theorem extend_single {I V : Type*} [AddCommGroup V] [Module 𝕜 V] (f : I → V)
    (i : I) (c : 𝕜) : extend f (Finsupp.single i c) = c • f i := by
  simp only [extend, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CWHopfChains
section _Consolidated_011

/-!
# Augmented graded chains in a homogeneous basis

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

/-- The free vector space with basis `I`. -/
abbrev V (I : Type*) := I →₀ 𝕜

/-- Basis element as a chain. -/
def e {I : Type*} (i : I) : V I := Finsupp.single i 1

variable {I J K : Type*} {W : Type*} [AddCommGroup W] [Module 𝕜 W]

@[simp]
theorem extend_e (f : I → W) (i : I) : extend f (e i) = f i := by
  simp [e]

/-- Linear induction on chains, allowing an arbitrary scalar operation. -/
@[elab_as_elim]
theorem lin {P : V I → Prop} (x : V I) (zero : P 0)
    (add : ∀ x y, P x → P y → P (x + y)) (smul : ∀ (r : 𝕜) x, P x → P (r • x))
    (basis : ∀ i, P (e i)) : P x := by
  induction x using Finsupp.induction_linear with
  | zero => exact zero
  | add => exact add _ _ ‹_› ‹_›
  | single i r => simpa [e] using smul r _ (basis i)

/-- A map applied to a pair of basis indices extends bilinearly. -/
def bil (f : I → J → W) : V I →ₗ[𝕜] V J →ₗ[𝕜] W :=
  extend fun i ↦ extend (f i)

@[simp]
theorem bil_e (f : I → J → W) (i : I) (j : J) : bil f (e i) (e j) = f i j := by
  simp [bil]

/-- Tensor of chains in the product basis. -/
def tens : V I →ₗ[𝕜] V J →ₗ[𝕜] V (I × J) := bil fun i j ↦ e (i, j)

@[simp]
theorem tens_e (i : I) (j : J) : tens (e i) (e j) = e (i, j) := by simp [tens]

/-- Linear extension from elementary tensors. -/
def lift (f : V I →ₗ[𝕜] V J →ₗ[𝕜] W) : V (I × J) →ₗ[𝕜] W :=
  extend fun p ↦ f (e p.1) (e p.2)

@[simp]
theorem lift_tens (f : V I →ₗ[𝕜] V J →ₗ[𝕜] W) (x : V I) (y : V J) :
    lift f (tens x y) = f x y := by
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis j => simp [lift]

/-- Homogeneous chains. -/
def G (deg : I → ℕ) (n : ℕ) : Submodule 𝕜 (V I) := Finsupp.supported 𝕜 𝕜 {i | deg i = n}

@[simp]
theorem e_mem (deg : I → ℕ) (i : I) : e i ∈ G deg (deg i) :=
  Finsupp.single_mem_supported _ _ rfl

/-- Induction inside a homogeneous component. -/
@[elab_as_elim]
theorem glin {deg : I → ℕ} {n : ℕ} {P : V I → Prop} {x : V I} (hx : x ∈ G deg n)
    (zero : P 0) (add : ∀ x y, P x → P y → P (x + y)) (smul : ∀ (r : 𝕜) x, P x → P (r • x))
    (basis : ∀ i, deg i = n → P (e i)) : P x := by
  classical
  have he : x = ∑ i ∈ x.support, x i • e i := by
    simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finsupp.sum, Finsupp.sum_single]
  rw [he]
  exact Finset.sum_induction _ P add zero fun i hi ↦ smul _ _ (basis i
    ((Finsupp.mem_supported 𝕜 _).mp hx hi))

/-- The standard augmentation vanishes in positive degrees. -/
def aug (deg : I → ℕ) : V I →ₗ[𝕜] 𝕜 := extend fun i ↦ if deg i = 0 then 1 else 0

@[simp]
theorem aug_e (deg : I → ℕ) (i : I) : aug deg (e i) = if deg i = 0 then 1 else 0 := by
  simp [aug]

/-- An augmented chain complex presented in a graded basis. -/
structure Chains where
  /-- Basis. -/
  B : Type u
  /-- Degree of a basis vector. -/
  g : B → ℕ
  /-- Differential. -/
  d : V B →ₗ[𝕜] V B
  /-- Differential lowers degree, and vanishes in degree zero. -/
  dg : ∀ i, d (e i) ∈ G g (g i - 1)
  /-- No outgoing differential from degree zero. -/
  dz : ∀ i, g i = 0 → d (e i) = 0
  /-- Square zero. -/
  dd : ∀ x, d (d x) = 0
  /-- Augmentation kills boundaries. -/
  ad : ∀ x, aug g (d x) = 0

namespace Chains

variable (C : Chains.{u})

/-- A cycle with zero augmentation. -/
def Cycle (x : V C.B) : Prop := C.d x = 0 ∧ aug C.g x = 0

/-- The augmented complex is exact. -/
def Acyclic : Prop := ∀ n, ∀ x ∈ G C.g n, C.Cycle x → ∃ y ∈ G C.g (n + 1), C.d y = x

theorem d_mem {n : ℕ} {x : V C.B} (hx : x ∈ G C.g n) : C.d x ∈ G C.g (n - 1) := by
  refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun i hi ↦ ?_)
  · rw [map_add]
    exact Submodule.add_mem _ ha hb
  · rw [map_smul]
    exact Submodule.smul_mem _ r ha
  · exact hi ▸ C.dg i

theorem d_zero {x : V C.B} (hx : x ∈ G C.g 0) : C.d x = 0 := by
  exact glin hx (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
    (fun r _ ha ↦ by simp [ha]) C.dz

theorem aug_zero {n : ℕ} {x : V C.B} (hx : x ∈ G C.g n) (hn : n ≠ 0) :
    aug C.g x = 0 := by
  exact glin hx (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
    (fun r _ ha ↦ by simp [ha]) (fun i hi ↦ by simp [hi, hn])

end Chains

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CWHopfModels
section _Consolidated_012

/-!
# Acyclic models for natural maps on augmented chains over a field

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open CategoryTheory

universe v

/-- A functor to augmented chain complexes. -/
structure Diagram (D : Type v) [Category.{u} D] where
  /-- The assigned complex. -/
  obj : D → Chains.{u}
  /-- Maps on total chains. -/
  map : ∀ {X Y : D}, (X ⟶ Y) → V (obj X).B →ₗ[𝕜] V (obj Y).B
  /-- Preservation of composition. -/
  comp : ∀ {X Y Z} (f : X ⟶ Y) (g : Y ⟶ Z) x, map (f ≫ g) x = map g (map f x)
  /-- Naturality of differential. -/
  dm : ∀ {X Y} (f : X ⟶ Y) x, (obj Y).d (map f x) = map f ((obj X).d x)
  /-- Preservation of degrees. -/
  gm : ∀ {X Y} (f : X ⟶ Y) {n x}, x ∈ G (obj X).g n → map f x ∈ G (obj Y).g n
  /-- Preservation of augmentation. -/
  am : ∀ {X Y} (f : X ⟶ Y) x, aug (obj Y).g (map f x) = aug (obj X).g x

variable {D : Type v} [Category.{u} D] {F T : Diagram D}

/-- Families of linear maps. -/
abbrev Maps (F T : Diagram D) :=
  ∀ X, V (F.obj X).B →ₗ[𝕜] V (T.obj X).B

/-- Naturality of a linear family. -/
def Natural (α : Maps F T) : Prop :=
  ∀ {X Y : D} (f : X ⟶ Y) x, α Y (F.map f x) = T.map f (α X x)

/-- A natural transformation of augmented chain complexes. -/
structure Transform (F T : Diagram D) where
  /-- Component maps. -/
  app : Maps F T
  /-- Naturality. -/
  nat : Natural (F := F) (T := T) app
  /-- Chain equation. -/
  d : ∀ X x, (T.obj X).d (app X x) = app X ((F.obj X).d x)
  /-- Preservation of degrees. -/
  g : ∀ X {n x}, x ∈ G (F.obj X).g n → app X x ∈ G (T.obj X).g n
  /-- Preservation of augmentation. -/
  a : ∀ X x, aug (T.obj X).g (app X x) = aug (F.obj X).g x

/-- Each basis vector is the image of a specified generator by a unique map. -/
structure Free (F : Diagram D) where
  /-- Index set for the models. -/
  I : Type u
  /-- Representing object for each generator. -/
  M : I → D
  /-- Distinguished basis vector on each model. -/
  gen : ∀ i, (F.obj (M i)).B
  /-- Index the basis by morphisms out of the models. -/
  idx : ∀ X, (Σ i, M i ⟶ X) ≃ (F.obj X).B
  /-- Degree of generators is preserved. -/
  deg : ∀ X i (f : M i ⟶ X), (F.obj X).g (idx X ⟨i, f⟩) = (F.obj (M i)).g (gen i)
  /-- The generator maps to the corresponding basis vector. -/
  rep : ∀ X i (f : M i ⟶ X), F.map f (e (gen i)) = e (idx X ⟨i, f⟩)

namespace Free

variable (S : Free F)

/-- Images of all model generators. -/
abbrev Values (T : Diagram D) := ∀ i, V (T.obj (S.M i)).B

/-- A choice of generator images extends canonically to a natural map. -/
def extendValues (w : S.Values T) : Maps F T :=
  fun X ↦ extend fun b ↦
    let z := (S.idx X).symm b
    T.map z.2 (w z.1)

theorem extendValues_apply (w : S.Values T) {X : D} {i : S.I} (f : S.M i ⟶ X) :
    S.extendValues (T := T) w X (e (S.idx X ⟨i, f⟩)) = T.map f (w i) := by
  rw [extendValues, extend_e]
  exact congrArg (fun z : Σ j, S.M j ⟶ X ↦ T.map z.2 (w z.1))
    ((S.idx X).symm_apply_apply ⟨i, f⟩)

theorem extendValues_natural (w : S.Values T) :
    Natural (F := F) (T := T) (S.extendValues (T := T) w) := by
  intro X Y g x
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis b =>
    obtain ⟨⟨i, f⟩, rfl⟩ := (S.idx X).surjective b
    rw [S.extendValues_apply, ← S.rep, ← F.comp, S.rep, S.extendValues_apply, T.comp]

/-- A target exact on the source models, each with a chosen vertex available. -/
def Exact (T : Diagram D) : Prop := ∀ i, (T.obj (S.M i)).Acyclic ∧
    ∃ b, (T.obj (S.M i)).g b = 0

end Free

/-- Lifting problem for either a map (`k = 0`) or a homotopy (`k = 1`).
The equation is `d H = β + s • H d`. -/
structure Problem (F T : Diagram D) where
  /-- Degree shift. -/
  k : ℕ
  /-- Sign in the differential formula. -/
  s : 𝕜
  /-- Inhomogeneous term. -/
  β : Maps F T
  /-- Naturality of the term. -/
  nat : Natural (F := F) (T := T) β
  /-- Degree bound. -/
  bg : ∀ X {n x}, x ∈ G (F.obj X).g n → β X x ∈ G (T.obj X).g (n + k - 1)
  /-- Low-degree obstruction vanishes. -/
  bz : ∀ X {n x}, x ∈ G (F.obj X).g n → n + k = 0 → β X x = 0
  /-- Integrability condition. -/
  bd : ∀ X x, (T.obj X).d (β X x) = -(s • β X ((F.obj X).d x))
  /-- Zero augmentation. -/
  ba : ∀ X x, aug (T.obj X).g (β X x) = 0

namespace Problem

variable (P : Problem F T) (S : Free F)

/-- Choose a prescribed filling, falling back to zero outside the admissible inputs. -/
def pick (C : Chains.{u}) (j : ℕ) (x : V C.B) : V C.B := by
  classical
  exact if h : ∃ y ∈ G C.g j, C.d y = x ∧ aug C.g y = if j = 0 then 1 else 0
    then h.choose else 0

private theorem pick_spec (C : Chains.{u}) (h : C.Acyclic ∧ ∃ b, C.g b = 0) {j : ℕ}
    {x : V C.B} (hx : x ∈ G C.g (j - 1)) (hc : C.Cycle x) (hz : j = 0 → x = 0) :
    pick C j x ∈ G C.g j ∧ C.d (pick C j x) = x ∧
      aug C.g (pick C j x) = if j = 0 then 1 else 0 := by
  suffices he : ∃ y ∈ G C.g j, C.d y = x ∧ aug C.g y = if j = 0 then 1 else 0 by
    rw [pick, dite_eq_left he]
    exact he.choose_spec
  cases j with
  | zero =>
    obtain ⟨b, hb⟩ := h.2
    exact ⟨e b, hb ▸ e_mem C.g b, by rw [C.dz b hb, hz rfl], by simp [hb]⟩
  | succ n =>
    obtain ⟨y, hy, he⟩ := h.1 n x hx hc
    exact ⟨y, hy, he, by simpa using C.aug_zero hy (Nat.succ_ne_zero n)⟩

/-- Recursive choices of generator images for a natural lift. -/
def build : ℕ → S.Values T
  | 0 => 0
  | n + 1 => fun i ↦
    let X := S.M i
    let v := e (S.gen i)
    pick (T.obj X) (n + P.k) (P.β X v + P.s •
      S.extendValues (T := T) (build n) X ((F.obj X).d v))

private def stage (n : ℕ) : Maps F T := S.extendValues (T := T) (P.build S n)

private theorem stage_spec (h : S.Exact T) (n : ℕ) (X : D) {x : V (F.obj X).B}
    (hx : x ∈ G (F.obj X).g n) :
    P.stage S (n + 1) X x ∈ G (T.obj X).g (n + P.k) ∧
    (T.obj X).d (P.stage S (n + 1) X x) =
      P.β X x + P.s • P.stage S n X ((F.obj X).d x) ∧
    aug (T.obj X).g (P.stage S (n + 1) X x) =
      (if P.k = 0 then aug (F.obj X).g x else 0) := by
  induction n using Nat.strong_induction_on generalizing X with
  | ind n ih =>
  refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun j hj ↦ ?_)
  · refine ⟨by rw [map_add]; exact Submodule.add_mem _ ha.1 hb.1, ?_, ?_⟩
    · simp only [map_add, ha.2.1, hb.2.1, smul_add]
      abel
    · simp only [map_add, ha.2.2, hb.2.2]
      split <;> simp
  · refine ⟨by rw [map_smul]; exact Submodule.smul_mem _ r ha.1, ?_, ?_⟩
    · simp only [map_smul, ha.2.1, smul_add]
      rw [smul_comm r P.s]
    · simp only [map_smul, ha.2.2]
      split <;> simp
  obtain ⟨⟨i, f⟩, rfl⟩ := (S.idx X).surjective j
  rw [S.deg] at hj
  let Y := S.M i
  let v := e (S.gen i)
  have hv : v ∈ G (F.obj Y).g n := hj ▸ e_mem _ _
  let a := (F.obj Y).d v
  let z := P.β Y v + P.s • P.stage S n Y a
  have ha : a ∈ G (F.obj Y).g (n - 1) := (F.obj Y).d_mem hv
  have hz : z ∈ G (T.obj Y).g (n + P.k - 1) ∧ (T.obj Y).Cycle z ∧
      (n + P.k = 0 → z = 0) := by
    cases n with
    | zero =>
      have az : a = 0 := (F.obj Y).d_zero hv
      have he : z = P.β Y v := by simp [z, az]
      rw [he]
      refine ⟨P.bg Y hv, ⟨?_, P.ba Y v⟩, P.bz Y hv⟩
      rw [P.bd, (F.obj Y).d_zero hv]
      simp
    | succ m =>
      obtain ⟨hg, hd, hu⟩ := ih m (by omega) Y ha
      refine ⟨Submodule.add_mem _ (P.bg Y hv) (Submodule.smul_mem _ _ ?_), ⟨?_, ?_⟩,
        fun he ↦ by omega⟩
      · rwa [show m + 1 + P.k - 1 = m + P.k by omega]
      · dsimp only [z]
        rw [map_add, map_smul, P.bd, hd]
        simp [a, (F.obj Y).dd]
      · dsimp only [z]
        rw [map_add, map_smul, P.ba, hu]
        simp [a, (F.obj Y).ad]
  have hp := pick_spec (T.obj Y) (h i) hz.1 hz.2.1 hz.2.2
  have he : P.stage S (n + 1) X (e (S.idx X ⟨i, f⟩)) = T.map f (pick (T.obj Y) (n + P.k) z) := by
    rw [stage, S.extendValues_apply]
    rfl
  rw [he]
  refine ⟨T.gm f hp.1, ?_, ?_⟩
  · rw [T.dm, hp.2.1, ← S.rep, P.nat, F.dm]
    have hn : Natural (F := F) (T := T) (P.stage S n) :=
      S.extendValues_natural (T := T) _
    rw [hn f]
    simp only [z, a, v, Y, map_add, map_smul]
  · rw [T.am, hp.2.2, aug_e, S.deg, hj]
    split_ifs <;> first | rfl | omega

/-- The linear natural solution, assembled degree by degree. -/
def solve : Maps F T := S.extendValues (T := T)
  (fun i ↦ P.build S ((F.obj (S.M i)).g (S.gen i) + 1) i)

theorem solve_nat : Natural (F := F) (T := T) (P.solve S) :=
  S.extendValues_natural (T := T) _

private theorem solve_stage {X : D} {n : ℕ} {x : V (F.obj X).B} (hx : x ∈ G (F.obj X).g n) :
    P.solve S X x = P.stage S (n + 1) X x := by
  refine glin hx (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
    (fun _ _ ha ↦ by simp [ha]) (fun b hb ↦ ?_)
  obtain ⟨⟨i, f⟩, rfl⟩ := (S.idx X).surjective b
  rw [S.deg] at hb
  rw [solve, stage, S.extendValues_apply, S.extendValues_apply, hb]

theorem solve_d (h : S.Exact T) (X : D) (x : V (F.obj X).B) :
    (T.obj X).d (P.solve S X x) =
      P.β X x + P.s • P.solve S X ((F.obj X).d x) := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, ha, hb, smul_add]; abel
  | smul r _ ha => simp only [map_smul, ha, smul_add]; rw [smul_comm r P.s]
  | basis b =>
    have hb := e_mem (F.obj X).g b
    rw [P.solve_stage S hb, (P.stage_spec S h _ _ hb).2.1]
    by_cases hz : (F.obj X).g b = 0
    · simp [(F.obj X).dz b hz]
    rw [P.solve_stage S ((F.obj X).dg b), Nat.sub_add_cancel (by omega)]

end Problem

namespace Free

variable (S : Free F)

/-- Constructing an augmented chain map as a lifting problem. -/
def mapProblem (F T : Diagram D) : Problem F T where
  k := 0
  s := 1
  β := 0
  nat := by intro X Y f x; simp
  bg := by intros; simp
  bz := by intros; simp
  bd := by intros; simp
  ba := by intros; simp

/-- Existence in the acyclic models theorem. -/
def transform (h : S.Exact T) : Transform F T where
  app := (mapProblem F T).solve S
  nat := (mapProblem F T).solve_nat S
  d X x := by
    rw [(mapProblem F T).solve_d S h]
    simp [mapProblem]
  g X n x hx := by
    rw [(mapProblem F T).solve_stage S hx]
    exact ((mapProblem F T).stage_spec S h _ _ hx).1
  a X x := by
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis b =>
      have hb := e_mem (F.obj X).g b
      rw [(mapProblem F T).solve_stage S hb, ((mapProblem F T).stage_spec S h _ _ hb).2.2]
      exact ite_eq_left rfl

private def homotopyProblem (f g : Transform F T) : Problem F T where
  k := 1
  s := -1
  β := f.app - g.app
  nat := by intro X Y a x; simp [f.nat a, g.nat a]
  bg := by
    intro X n x hx
    exact Submodule.sub_mem _ (f.g X hx) (g.g X hx)
  bz := by intro X n x hx hn; omega
  bd := by intro X x; simp [f.d, g.d]
  ba := by intro X x; simp [f.a, g.a]

/-- Uniqueness up to chain homotopy, evaluated on cycles. -/
theorem homologous (h : S.Exact T) (f g : Transform F T) (X : D) {x : V (F.obj X).B}
    (hx : (F.obj X).d x = 0) : ∃ y, (T.obj X).d y = f.app X x - g.app X x := by
  refine ⟨(homotopyProblem f g).solve S X x, ?_⟩
  rw [(homotopyProblem f g).solve_d S h, hx, map_zero, smul_zero, add_zero]
  rfl

end Free

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.CWHopfMorphism
section _Consolidated_013

/-!
# Augmented chain maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

/-- A morphism of augmented chain complexes preserving degrees. -/
structure Morphism (A B : Chains.{u}) where
  /-- Map of total chains. -/
  app : V A.B →ₗ[𝕜] V B.B
  /-- Chain equation. -/
  d : ∀ x, B.d (app x) = app (A.d x)
  /-- Preservation of degrees. -/
  g : ∀ {n x}, x ∈ G A.g n → app x ∈ G B.g n
  /-- Preservation of augmentation. -/
  a : ∀ x, aug B.g (app x) = aug A.g x

namespace Morphism

variable {A B C : Chains.{u}}

/-- Composition of augmented chain maps. -/
def comp (f : Morphism B C) (g : Morphism A B) : Morphism A C where
  app := f.app.comp g.app
  d := fun x ↦ by simp only [LinearMap.comp_apply, f.d, g.d]
  g := fun h ↦ f.g (g.g h)
  a := fun x ↦ by simp only [LinearMap.comp_apply, f.a, g.a]

/-- Identity augmented chain map. -/
def id (A : Chains.{u}) : Morphism A A where
  app := LinearMap.id
  d _ := rfl
  g h := h
  a _ := rfl

end Morphism

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.CWHopfSplit
section _Consolidated_014

/-!
# Splitting singular chains over a field

Over a field, homology admits a linear choice of representative cycles.
The resulting projection is chain homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

/-- A deformation retraction of singular chains over a field onto homology. -/
structure Split (X : Type*) [TopologicalSpace X] where
  /-- Projection onto homology. -/
  p : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] SingularHomology 𝕜 X n
  /-- Choice of representative cycles. -/
  i : ∀ n, SingularHomology 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X n
  /-- Chain homotopy. -/
  h : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X (n + 1)
  /-- Projection recovers the class. -/
  pi : ∀ n x, p n (i n x) = x
  /-- Boundaries project to zero. -/
  pd : ∀ n x, p n (concreteBoundary 𝕜 X n x) = 0
  /-- Representatives are cycles. -/
  di : ∀ n x, concreteBoundary 𝕜 X n (i (n + 1) x) = 0
  /-- Homotopy identity in degree zero. -/
  dh_zero : ∀ x, concreteBoundary 𝕜 X 0 (h 0 x) = x - i 0 (p 0 x)
  /-- Homotopy identity in positive degrees. -/
  dh : ∀ n x, concreteBoundary 𝕜 X (n + 1) (h (n + 1) x) +
    h n (concreteBoundary 𝕜 X n x) = x - i (n + 1) (p (n + 1) x)
  /-- Homotopic self-maps induce the same action. -/
  homotopy : ∀ (f g : C(X, X)), ContinuousMap.Homotopic f g → ∀ n x,
    p n (concreteMapChain 𝕜 f n (i n x)) = p n (concreteMapChain 𝕜 g n (i n x))

namespace Splitting

variable (X : Type*) [TopologicalSpace X]

private abbrev K := concreteSingularChainComplex 𝕜 X
private abbrev Z (n : ℕ) := LinearMap.ker ((K X).sc n).g.hom

private def iso (n : ℕ) :=
  singularHomologyIsoConcrete 𝕜 X n ≪≫ ((K X).sc n).moduleCatHomologyIso

private def q (n : ℕ) : Z X n →ₗ[𝕜] SingularHomology 𝕜 X n :=
  (iso X n).inv.hom.comp ((K X).sc n).moduleCatLeftHomologyData.π.hom

private lemma onto (n : ℕ) : Function.Surjective (q X n) := by
  intro x
  obtain ⟨z, hz⟩ := Submodule.mkQ_surjective _ ((iso X n).hom x)
  refine ⟨z, ?_⟩
  change (iso X n).inv (Submodule.Quotient.mk z) = _
  rw [show Submodule.Quotient.mk z = (iso X n).hom x from hz]
  simp

private lemma cycle_zero (x : ConcreteChain 𝕜 X 0) : x ∈ Z X 0 := by
  have he : ((K X).sc 0).g = 0 := (K X).shape _ _ (by simp)
  rw [LinearMap.mem_ker, he]
  rfl

private lemma cycle (n : ℕ) (x : ConcreteChain 𝕜 X (n + 1)) :
    x ∈ Z X (n + 1) ↔ concreteBoundary 𝕜 X n x = 0 := by
  rw [LinearMap.mem_ker]
  change (K X).d (n + 1) ((ComplexShape.down ℕ).next (n + 1)) x = 0 ↔ _
  rw [show (ComplexShape.down ℕ).next (n + 1) = n by simp, concreteSingularChainComplex_d_succ]
  rfl

private lemma boundary (n : ℕ) (x : Z X n) :
    q X n x = 0 ↔ x.val ∈ LinearMap.range (concreteBoundary 𝕜 X n) := by
  change (iso X n).inv (Submodule.Quotient.mk x) = 0 ↔ _
  rw [map_eq_zero_iff _ (ConcreteCategory.bijective_of_isIso (iso X n).inv).1,
    Submodule.Quotient.mk_eq_zero]
  have he : ((K X).sc n).f =
      eqToHom (congrArg (K X).X (by simp : (ComplexShape.down ℕ).prev n = n + 1)) ≫
      (K X).d (n + 1) n := by
    change (K X).d ((ComplexShape.down ℕ).prev n) n = _
    simp
  constructor
  · rintro ⟨w, hw⟩
    have hw' : ((K X).sc n).f w = x.val := congrArg Subtype.val hw
    rw [he, ConcreteCategory.comp_apply, concreteSingularChainComplex_d_succ] at hw'
    exact ⟨_, hw'⟩
  rintro ⟨w, hw⟩
  refine ⟨(eqToHom (congrArg (K X).X (by simp : n + 1 = (ComplexShape.down ℕ).prev n)) :
    (K X).X (n + 1) ⟶
    (K X).X ((ComplexShape.down ℕ).prev n)) w, Subtype.ext ?_⟩
  change ((K X).sc n).f _ = _
  rw [he, ← ConcreteCategory.comp_apply, eqToHom_trans_assoc]
  rw [eqToHom_refl, Category.id_comp, concreteSingularChainComplex_d_succ]
  exact hw

private lemma map_cycle (f : C(X, X)) (n : ℕ) (x : Z X n) :
    ∃ y : Z X n, y.val = concreteMapChain 𝕜 f n x.val ∧
      q X n y = singularHomologyMap 𝕜 f n (q X n x) := by
  let S := (K X).sc n
  let a := concreteSingularChainMap 𝕜 f
  let b : S ⟶ S := (HomologicalComplex.shortComplexFunctor _ _ n).map a
  let c := S.moduleCatCyclesIso.inv ≫ ShortComplex.cyclesMap b ≫ S.moduleCatCyclesIso.hom
  refine ⟨c x, ?_, ?_⟩
  · have he : c ≫ S.moduleCatLeftHomologyData.i = S.moduleCatLeftHomologyData.i ≫ b.τ₂ := by
      unfold c
      rw [Category.assoc, Category.assoc, ShortComplex.moduleCatCyclesIso_hom_i,
        ShortComplex.cyclesMap_i, ShortComplex.moduleCatCyclesIso_inv_iCycles_assoc]
    exact congrArg (fun m ↦ m x) he
  have hnat : singularHomologyMap 𝕜 f n ≫ (singularHomologyIsoConcrete 𝕜 X n).hom =
      (singularHomologyIsoConcrete 𝕜 X n).hom ≫ ShortComplex.homologyMap b :=
    singularHomologyIsoConcrete_naturality 𝕜 f n
  have he : c ≫ S.moduleCatLeftHomologyData.π ≫ (iso X n).inv =
      S.moduleCatLeftHomologyData.π ≫ (iso X n).inv ≫ singularHomologyMap 𝕜 f n := by
    apply (cancel_mono (singularHomologyIsoConcrete 𝕜 X n).hom).mp
    simp only [iso, Iso.trans_inv, Category.assoc, Iso.inv_hom_id, Category.comp_id, hnat,
      Iso.inv_hom_id_assoc]
    unfold c
    rw [Category.assoc, Category.assoc, ← ShortComplex.moduleCatCyclesIso_inv_π,
      ← ShortComplex.moduleCatCyclesIso_inv_π_assoc, Iso.hom_inv_id_assoc,
      ShortComplex.homologyπ_naturality]
  exact congrArg (fun m ↦ m x) he

private lemma lift_boundary {V W : Type*} [AddCommGroup V] [AddCommGroup W]
    [Module 𝕜 V] [Module 𝕜 W] (f : V →ₗ[𝕜] W) :
    ∃ k : W →ₗ[𝕜] V, ∀ x ∈ LinearMap.range f, f (k x) = x := by
  obtain ⟨j, hj⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨k, hk⟩ := j.exists_extend
  refine ⟨k, fun x hx ↦ ?_⟩
  have he : k x = j ⟨x, hx⟩ := LinearMap.congr_fun hk ⟨x, hx⟩
  rw [he]
  exact congrArg Subtype.val (LinearMap.congr_fun hj ⟨x, hx⟩)

private lemma split : Nonempty (Split X) := by
  choose j hj using fun n ↦ (q X n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (onto X n))
  choose p₀ hp using fun n ↦ (q X n).exists_extend
  let p : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] SingularHomology 𝕜 X n := p₀
  let i : ∀ n, SingularHomology 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X n :=
    fun n ↦ (Z X n).subtype.comp (j n)
  have hp' (n) (z : Z X n) : p n z.val = q X n z := LinearMap.congr_fun (hp n) z
  have pi (n) (x) : p n (i n x) = x :=
    (hp' n (j n x)).trans (LinearMap.congr_fun (hj n) x)
  have di (n) (x) : concreteBoundary 𝕜 X n (i (n + 1) x) = 0 :=
    (cycle X n _).mp (j (n + 1) x).property
  let d := concreteBoundary 𝕜 X
  have dd (n) (x) : d n (d (n + 1) x) = 0 :=
    LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary 𝕜 X n) x
  have pd (n) (x) : p n (d n x) = 0 := by
    have hc : d n x ∈ Z X n := by
      cases n with
      | zero => exact cycle_zero X _
      | succ n => exact (cycle X n _).mpr (dd n _)
    exact (hp' n ⟨_, hc⟩).trans ((boundary X n _).mpr ⟨x, rfl⟩)
  choose l hl using fun n ↦ lift_boundary (d n)
  let k := fun n ↦ l n - (i (n + 1)).comp ((p (n + 1)).comp (l n))
  have dk (n) (x) (hx : x ∈ LinearMap.range (d n)) : d n (k n x) = x := by
    simp only [k, LinearMap.sub_apply, LinearMap.comp_apply, map_sub, hl n x hx]
    rw [show d n (i (n + 1) (p (n + 1) (l n x))) = 0 from di n _, sub_zero]
  have pk (n) (x) : p (n + 1) (k n x) = 0 := by
    simp only [k, LinearMap.sub_apply, LinearMap.comp_apply, map_sub, pi, sub_self]
  let r : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X n
    | 0 => LinearMap.id
    | n + 1 => LinearMap.id - (k n).comp (d n)
  have rd (n) (x) : r n (d n x) = d n x := by
    cases n with
    | zero => rfl
    | succ n => simp [r, dd]
  let h := fun n ↦ (k n).comp (r n - (i n).comp (p n))
  have dh (n) (x) : d n (h n x) = r n x - i n (p n x) := by
    apply dk
    have hc : r n x ∈ Z X n := by
      cases n with
      | zero => exact cycle_zero X _
      | succ n =>
        apply (cycle X n _).mpr
        change d n (x - k n (d n x)) = 0
        rw [map_sub, dk n _ ⟨x, rfl⟩, sub_self]
    have hz : r n x - i n (p n x) ∈ Z X n :=
      (Z X n).sub_mem hc (j n _).property
    apply (boundary X n ⟨_, hz⟩).mp
    rw [← hp']
    change p n (r n x - i n (p n x)) = 0
    rw [map_sub, pi]
    cases n with
    | zero => exact sub_self _
    | succ n => simp [r, pk]
  refine ⟨⟨p, i, h, pi, pd, di, dh 0, ?_, ?_⟩⟩
  · intro n x
    change d (n + 1) _ + h n (d n x) = _
    rw [dh]
    change x - k n (d n x) - _ + k n (r n (d n x) - i n (p n (d n x))) = _
    rw [rd, pd, map_zero, sub_zero]
    abel
  intro f g hfg n x
  obtain ⟨a, ha, ha'⟩ := map_cycle X f n (j n x)
  obtain ⟨b, hb, hb'⟩ := map_cycle X g n (j n x)
  change p n (concreteMapChain 𝕜 f n (j n x).val) =
    p n (concreteMapChain 𝕜 g n (j n x).val)
  rw [← ha, ← hb, hp', hp', ha', hb', singularHomologyMap_congr_homotopic 𝕜 hfg n]

end Splitting

/-- Singular chains over a field split over their homology in all degrees. -/
theorem exists_split (X : Type*) [TopologicalSpace X] : Nonempty (Split X) :=
  Splitting.split X

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.CWHopfTensor
section _Consolidated_015

/-!
# Tensor products of augmented graded chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable (A B : Chains.{u})

/-- Multiplication by the sign of the degree. -/
def sign : V A.B →ₗ[𝕜] V A.B := extend fun i ↦ (-1 : 𝕜) ^ A.g i • e i

theorem sign_mem {n : ℕ} {x : V A.B} (h : x ∈ G A.g n) :
    sign A x = (-1 : 𝕜) ^ n • x := by
  refine glin h (by simp) (fun x y hx hy ↦ by simp [hx, hy, smul_add])
    (fun r x hx ↦ by rw [map_smul, hx, smul_comm]) (fun i hi ↦ by simp [sign, hi])

@[simp]
theorem sign_e (i : A.B) : sign A (e i) = (-1 : 𝕜) ^ A.g i • e i :=
  sign_mem A (e_mem _ _)

theorem sign_d (x : V A.B) : sign A (A.d x) = -A.d (sign A x) := by
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb, add_comm]
  | smul r a ha => simp [ha]
  | basis i =>
    rw [sign_e, map_smul]
    by_cases hi : A.g i = 0
    · simp [A.dz i hi]
    rw [sign_mem A (A.dg i)]
    obtain ⟨m, hm⟩ : ∃ m, A.g i = m + 1 := ⟨A.g i - 1, by omega⟩
    simp [hm, pow_succ]

/-- Degree of an elementary tensor. -/
def tensorDegree (p : A.B × B.B) := A.g p.1 + B.g p.2

/-- Tensor differential in the product basis. -/
def tensorDifferential : V (A.B × B.B) →ₗ[𝕜] V (A.B × B.B) :=
  extend fun p ↦ tens (A.d (e p.1)) (e p.2) + tens (sign A (e p.1)) (B.d (e p.2))

private theorem diff_tens (x : V A.B) (y : V B.B) :
    tensorDifferential A B (tens x y) = tens (A.d x) y + tens (sign A x) (B.d y) := by
  induction x using lin with
  | zero => simp
  | add x x' hx hx' => simp [hx, hx', add_add_add_comm]
  | smul r x hx => simp [hx, smul_add]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add y y' hy hy' => simp [hy, hy', add_add_add_comm]
    | smul r y hy => simp [hy, smul_add]
    | basis j => simp [tensorDifferential]

private theorem aug_deg (x : V A.B) (y : V B.B) :
    aug (tensorDegree A B) (tens x y) = aug A.g x * aug B.g y := by
  induction x using lin with
  | zero => simp
  | add x x' hx hx' => simp [hx, hx', add_mul]
  | smul r x hx => simp [hx, mul_assoc]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add y y' hy hy' => simp [hy, hy', mul_add]
    | smul r y hy => simp [hy, mul_left_comm]
    | basis j => simp [tensorDegree, and_comm, ← ite_and]

private theorem mem_deg {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) : tens x y ∈ G (tensorDegree A B) (n + m) := by
  refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun i hi ↦ ?_)
  · simp only [map_add, LinearMap.add_apply]
    exact Submodule.add_mem _ ha hb
  · simp only [map_smul, LinearMap.smul_apply]
    exact Submodule.smul_mem _ r ha
  refine glin hy (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun j hj ↦ ?_)
  · rw [map_add]
    exact Submodule.add_mem _ ha hb
  · rw [map_smul]
    exact Submodule.smul_mem _ r ha
  rw [tens_e, ← hi, ← hj]
  exact e_mem (tensorDegree A B) (i, j)

/-- Tensor product with the graded Leibniz differential. -/
abbrev tensor : Chains.{u} where
  B := A.B × B.B
  g := tensorDegree A B
  d := tensorDifferential A B
  dg := by
    rintro ⟨i, j⟩
    rw [← tens_e, diff_tens, sign_e]
    apply Submodule.add_mem
    · by_cases hi : A.g i = 0
      · simp [A.dz i hi]
      rw [show tensorDegree A B (i,j) - 1 = A.g i - 1 + B.g j by simp only [tensorDegree]; omega]
      exact mem_deg A B (A.dg i) (e_mem _ _)
    · by_cases hj : B.g j = 0
      · simp [B.dz j hj]
      rw [show tensorDegree A B (i,j) - 1 = A.g i + (B.g j - 1) by simp only [tensorDegree]; omega]
      exact mem_deg A B (Submodule.smul_mem _ _ (e_mem _ _)) (B.dg j)
  dz := by
    rintro ⟨i, j⟩ h
    obtain ⟨hi, hj⟩ := Nat.add_eq_zero_iff.mp h
    rw [← tens_e, diff_tens, A.dz i hi, B.dz j hj]
    simp
  dd := by
    intro x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, diff_tens, map_add, diff_tens, diff_tens, A.dd, B.dd, sign_d]
      simp
  ad := by
    intro x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, diff_tens, map_add, aug_deg, aug_deg, A.ad, B.ad]
      simp

theorem d_tens (x : V A.B) (y : V B.B) :
    (tensor A B).d (tens x y) = tens (A.d x) y + tens (sign A x) (B.d y) :=
  diff_tens A B x y

theorem aug_tens (x : V A.B) (y : V B.B) :
    aug (tensor A B).g (tens x y) = aug A.g x * aug B.g y := aug_deg A B x y

theorem tens_mem {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) : tens x y ∈ G (tensor A B).g (n + m) :=
  mem_deg A B hx hy

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.CWHopfTensorMap
section _Consolidated_016

/-!
# Tensor products of chain maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {A B C D : Chains.{u}} (f : Morphism A B) (g : Morphism C D)

theorem Morphism.sign_app (x : V A.B) : sign B (f.app x) = f.app (sign A x) := by
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | basis i => rw [sign_mem B (f.g (e_mem _ _)), sign_e, map_smul]

/-- Tensor product of the two underlying linear maps. -/
def tmapLinear : V (A.B × C.B) →ₗ[𝕜] V (B.B × D.B) :=
  extend fun p ↦ tens (f.app (e p.1)) (g.app (e p.2))

private theorem map_tens (x : V A.B) (y : V C.B) :
    tmapLinear f g (tens x y) = tens (f.app x) (g.app y) := by
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis j => simp [tmapLinear]

/-- Tensor product of two augmented chain maps. -/
def tmap : Morphism (tensor A C) (tensor B D) where
  app := tmapLinear f g
  d := by
    intro z
    induction z using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, map_tens, d_tens, d_tens, map_add, map_tens, map_tens,
        f.d, g.d, f.sign_app]
  g := by
    intro n x hx
    refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun p hp ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ r ha
    obtain ⟨i, j⟩ := p
    rw [← hp, ← tens_e, map_tens]
    exact tens_mem B D (f.g (e_mem _ _)) (g.g (e_mem _ _))
  a := by
    intro z
    induction z using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, map_tens, aug_tens, aug_tens, f.a, g.a]

@[simp]
theorem tmap_tens (x : V A.B) (y : V C.B) :
    (tmap f g).app (tens x y) = tens (f.app x) (g.app y) :=
  map_tens f g x y

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.CWHopfTensorBraid
section _Consolidated_017

/-!
# Graded interchange of the two middle factors

Interchanging a degree `n` and a degree `m` factor multiplies the tensor by
`(-1)^(n*m)`. Lowering either degree by one changes this coefficient by the
sign of the other factor, so the interchange is a chain map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable (A B : Chains.{u})

theorem sign_tens (x : V A.B) (y : V B.B) :
    sign (tensor A B) (tens x y) = tens (sign A x) (sign B y) := by
  induction x using lin with
  | zero => simp
  | add x x' hx hx' => simp [hx, hx']
  | smul r x hx => simp [hx]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add y y' hy hy' => simp [hy, hy']
    | smul r y hy => simp [hy]
    | basis j =>
      rw [sign_mem (tensor A B) (tens_mem A B (e_mem _ _) (e_mem _ _)), sign_e, sign_e]
      rw [pow_add, mul_smul]
      simp only [map_smul, LinearMap.smul_apply]
      exact smul_comm _ _ _

theorem sign_grading {n : ℕ} {x : V A.B} (hx : x ∈ G A.g n) : sign A x ∈ G A.g n := by
  rw [sign_mem A hx]
  exact Submodule.smul_mem _ _ hx

/-- The graded interchange on the product basis. -/
def braidLinear : V ((A.B × A.B) × B.B × B.B) →ₗ[𝕜] V ((A.B × B.B) × A.B × B.B) :=
  extend fun p ↦ (-1 : 𝕜) ^ (A.g p.1.2 * B.g p.2.1) • e ((p.1.1, p.2.1), p.1.2, p.2.2)

private theorem interchange {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a x) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a y) (tens x b) := by
  refine glin hx (by simp) (fun u v hu hv ↦ by simp [hu, hv, smul_add])
    (fun r u hu ↦ by
      simp only [map_smul, LinearMap.smul_apply, hu]
      exact smul_comm _ _ _) (fun i hi ↦ ?_)
  refine glin hy (by simp) (fun u v hu hv ↦ by simp [hu, hv, smul_add])
    (fun r u hu ↦ by
      simp only [map_smul, LinearMap.smul_apply, hu]
      exact smul_comm _ _ _) (fun j hj ↦ ?_)
  induction a using lin with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, LinearMap.add_apply, ha, hb, smul_add]
  | smul _ _ ha => simp only [map_smul, LinearMap.smul_apply, ha]; exact smul_comm _ _ _
  | basis k =>
    induction b using lin with
    | zero => simp
    | add _ _ ha hb => simp only [map_add, ha, hb, smul_add]
    | smul _ _ ha => simp only [map_smul, ha]; exact smul_comm _ _ _
    | basis l => simp [braidLinear, hi, hj]

private theorem interchange_dx {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a (A.d x)) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a (sign B y)) (tens (A.d x) b) := by
  cases n with
  | zero => simp [A.d_zero hx]
  | succ n =>
    rw [interchange A B (A.d_mem hx) hy, sign_mem B hy]
    simp only [Nat.add_sub_cancel, Nat.succ_mul, pow_add, map_smul, LinearMap.smul_apply,
      smul_smul, mul_assoc]
    rw [← mul_pow]
    norm_num

private theorem interchange_dy {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    braidLinear A B (tens (tens a (sign A x)) (tens (B.d y) b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a (B.d y)) (tens x b) := by
  cases m with
  | zero => simp [B.d_zero hy]
  | succ m =>
    rw [interchange A B (sign_grading A hx) (B.d_mem hy), sign_mem A hx]
    simp only [Nat.add_sub_cancel, Nat.mul_succ, pow_add, map_smul, LinearMap.smul_apply,
      smul_smul]

private theorem interchange_d {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    (tensor (tensor A B) (tensor A B)).d
      (braidLinear A B (tens (tens a x) (tens y b))) =
      braidLinear A B ((tensor (tensor A A) (tensor B B)).d
        (tens (tens a x) (tens y b))) := by
  rw [interchange A B hx hy, map_smul, d_tens, d_tens, d_tens, d_tens, d_tens, d_tens,
    sign_tens, sign_tens]
  simp only [map_add, LinearMap.add_apply,
    interchange_dx A B hx hy, interchange_dy A B hx hy,
    interchange A B (sign_grading A hx) (sign_grading B hy), interchange A B hx hy, smul_add]
  exact add_add_add_comm _ _ _ _

/-- Interchange the middle tensor factors with the Koszul sign. -/
def braid : Morphism (tensor (tensor A A) (tensor B B)) (tensor (tensor A B) (tensor A B)) where
  app := braidLinear A B
  d := by
    intro z
    induction z using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨⟨i, j⟩, k, l⟩ := p
      simpa only [tens_e] using
        interchange_d A B (e_mem _ j) (e_mem _ k) (e i) (e l)
  g := by
    intro n z hz
    refine glin hz (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun p hp ↦ ?_)
    · rw [map_add]
      exact Submodule.add_mem _ ha hb
    · rw [map_smul]
      exact Submodule.smul_mem _ r ha
    obtain ⟨⟨i,j⟩, k,l⟩ := p
    change A.g i + A.g j + (B.g k + B.g l) = n at hp
    rw [← hp, add_add_add_comm, braidLinear, extend_e]
    exact Submodule.smul_mem _ _ (e_mem (tensor (tensor A B) (tensor A B)).g ((i,k),j,l))
  a := by
    intro z
    induction z using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis p =>
      obtain ⟨⟨i, j⟩, k, l⟩ := p
      rw [braidLinear, extend_e, map_smul, aug_e, aug_e]
      simp only [tensorDegree, smul_eq_mul]
      by_cases hj : A.g j = 0
      · simp [hj, and_assoc]
      · simp [hj]

theorem braid_tens {n m : ℕ} {x : V A.B} {y : V B.B}
    (hx : x ∈ G A.g n) (hy : y ∈ G B.g m) (a : V A.B) (b : V B.B) :
    (braid A B).app (tens (tens a x) (tens y b)) =
      (-1 : 𝕜) ^ (n * m) • tens (tens a y) (tens x b) :=
  interchange A B hx hy a b

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.CWHopfTrace
section _Consolidated_018

/-!
# Euler characteristic from a graded commutator

A degree-raising map and a lowering map whose graded commutator is the identity
force the alternating sum of dimensions to vanish. The argument works in odd
and even degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

open LinearMap Finset

/-- The supertrace of a graded commutator is zero. -/
theorem trace_zero (H : ℕ → Type*) [∀ n, AddCommGroup (H n)] [∀ n, Module 𝕜 (H n)]
    [∀ n, Module.Finite 𝕜 (H n)] (N : ℕ) (hN : ∀ n, N ≤ n → Subsingleton (H n))
    (m : ℕ) (_hm : 0 < m) (M : ∀ n, H n →ₗ[𝕜] H (m + n)) (D : ∀ n, H (m + n) →ₗ[𝕜] H n)
    (hlo : ∀ n < m, ∀ x, D n (M n x) = x)
    (hhi : ∀ n, ∀ x, D (m + n) (M (m + n) x) = x + (-1 : 𝕜) ^ m • M n (D n x)) :
    (↑(∑ n ∈ range N, (-1 : ℤ) ^ n * (Module.finrank 𝕜 (H n) : ℤ) : ℤ) : 𝕜) = 0 := by
  let t (n : ℕ) := (-1 : 𝕜) ^ n * trace 𝕜 _ (D n ∘ₗ M n)
  let e (n : ℕ) := (-1 : 𝕜) ^ n * (Module.finrank 𝕜 (H n) : 𝕜)
  let f (n : ℕ) := t n - e n
  have low (n : ℕ) (hn : n < m) : f n = 0 := by
    have he : D n ∘ₗ M n = LinearMap.id := LinearMap.ext (hlo n hn)
    simp only [f, t, e, he, trace_id, sub_self]
  have high (n : ℕ) : f (m + n) = t n := by
    have he : D (m + n) ∘ₗ M (m + n) =
        LinearMap.id + (-1 : 𝕜) ^ m • (M n ∘ₗ D n) := LinearMap.ext (hhi n)
    dsimp only [f, t, e]
    rw [he, map_add, trace_id, map_smul, smul_eq_mul, trace_comp_comm', pow_add]
    have hs : (-1 : 𝕜) ^ m * (-1) ^ m = 1 := by rw [← mul_pow]; simp
    linear_combination (-1 : 𝕜) ^ n * trace 𝕜 _ (D n ∘ₗ M n) * hs
  have top (n : ℕ) : f (N + n) = 0 := by
    have := hN (N + n) (by omega)
    have he : D (N + n) ∘ₗ M (N + n) = LinearMap.id := LinearMap.ext fun _ ↦
      Subsingleton.elim _ _
    simp only [f, t, e, he, trace_id, sub_self]
  have eq : ∑ n ∈ range (m + N), f n = ∑ n ∈ range N, t n := by
    rw [sum_range_add, sum_eq_zero (fun i hi ↦ low i (mem_range.mp hi)), zero_add]
    exact sum_congr rfl fun i _ ↦ high i
  rw [Nat.add_comm m N, sum_range_add, sum_eq_zero (s := range m) (fun i _ ↦ top i),
    add_zero] at eq
  simp only [f, sum_sub_distrib, sub_eq_self] at eq
  unfold e at eq
  push_cast
  exact eq

end TopologyByExample.CWComplexes.Hopf

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.CWWhiteheadContractible
section _Consolidated_019

/-!
# Simply connected aspherical compact CW-complexes are contractible

We prove Whitehead's theorem for compact (hence finite) simply connected aspherical CW-complexes:
if `X` is a compact CW-complex that is simply connected (`π₁(X) = 0`) and aspherical
(`π_n(X) = 0` for all `n ≥ 2`), then `X` is contractible
(`cw_compact_simplyConnected_aspherical_contractible`) and therefore integrally acyclic
(`cw_compact_simplyConnected_aspherical_acyclic`).

The proof proceeds by finite induction on the `k`-skeleton `X^(k)`:
* On `X^(0)` (a finite discrete set of points), contract each 0-cell to a chosen basepoint `x₀`
  along a path using `PathConnectedSpace X`.
* Given a contraction `H_k : I × X^(k) → X` to `x₀`, for each `(k + 1)`-cell `Φ : D^(k+1) → X`
  the boundary map on `({0} × D^(k+1)) ∪ (I × ∂D^(k+1))` sends `{1} × ∂D^(k+1)` to `x₀`, defining
  an element of `π_{k+1}(X, x₀) = 0`. A null-homotopy rel boundary composed with radial projection
  from `(1, 0)` extends `H_k` continuously over `I × D^(k+1)`.
* Since `X` has finitely many cells (`cw_compact_finiteCells`), gluing over the finitely many
  compact closed cells produces a continuous contraction on `I × X^(k+1)` and, at the top
  dimension, on `I × X`.

## References

* J. H. C. Whitehead, *Combinatorial homotopy. I*, Bull. Amer. Math. Soc. 55 (1949), 213–245.
* A. Hatcher, *Algebraic Topology*, Cambridge University Press (2002), Theorem 4.5.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u

section CubeDiskHelpers

/-- Linear map from the unit cube `Fin n → I` to the closed `ℓ^∞` unit ball `closedBall 0 1`. -/
private def cubeToBall (n : ℕ) (u : Fin n → I) : Fin n → ℝ :=
  fun i ↦ 2 * (u i : ℝ) - 1

private theorem continuous_cubeToBall (n : ℕ) : Continuous (cubeToBall n) :=
  continuous_pi fun i ↦
    (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply i))).sub continuous_const

private theorem cubeToBall_mem_closedBall (n : ℕ) (u : Fin n → I) :
    cubeToBall n u ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
  rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
  intro i
  dsimp only [cubeToBall]
  rw [Real.norm_eq_abs, abs_le]
  have h0 : (0 : ℝ) ≤ (u i : ℝ) := (u i).property.1
  have h1 : (u i : ℝ) ≤ 1 := (u i).property.2
  exact ⟨by linarith, by linarith⟩

private theorem cubeToBall_mem_sphere_iff (n : ℕ) (u : Fin n → I) :
    cubeToBall n u ∈ Metric.sphere (0 : Fin n → ℝ) 1 ↔ u ∈ Cube.boundary (Fin n) := by
  rw [mem_sphere_zero_iff_norm, Cube.boundary]
  have hle : ‖cubeToBall n u‖ ≤ 1 :=
    mem_closedBall_zero_iff.mp (cubeToBall_mem_closedBall n u)
  constructor
  · intro hnorm
    by_contra hnot
    have hlt : ‖cubeToBall n u‖ < 1 := (pi_norm_lt_iff zero_lt_one).mpr fun i ↦ by
      have hi0 : u i ≠ 0 := fun h ↦ hnot ⟨i, Or.inl h⟩
      have hi1 : u i ≠ 1 := fun h ↦ hnot ⟨i, Or.inr h⟩
      have h0 : (0 : ℝ) < (u i : ℝ) :=
        lt_of_le_of_ne (u i).property.1 (fun h ↦ hi0 (Subtype.ext h.symm))
      have h1 : (u i : ℝ) < 1 :=
        lt_of_le_of_ne (u i).property.2 (fun h ↦ hi1 (Subtype.ext h))
      dsimp only [cubeToBall]
      rw [Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith, by linarith⟩
    linarith
  · rintro ⟨i, hi | hi⟩
    · refine le_antisymm hle ?_
      calc (1 : ℝ) = |2 * (u i : ℝ) - 1| := by rw [hi]; norm_num
        _ = ‖cubeToBall n u i‖ := (Real.norm_eq_abs _).symm
        _ ≤ ‖cubeToBall n u‖ := norm_le_pi_norm _ i
    · refine le_antisymm hle ?_
      calc (1 : ℝ) = |2 * (u i : ℝ) - 1| := by rw [hi]; norm_num
        _ = ‖cubeToBall n u i‖ := (Real.norm_eq_abs _).symm
        _ ≤ ‖cubeToBall n u‖ := norm_le_pi_norm _ i

/-- Clamped inverse from `Fin n → ℝ` back to `Fin n → I`. -/
private def ballToCube (n : ℕ) (v : Fin n → ℝ) : Fin n → I :=
  fun i ↦ ⟨max 0 (min 1 ((v i + 1) / 2)), le_max_left _ _,
    max_le zero_le_one (min_le_left _ _)⟩

private theorem continuous_ballToCube (n : ℕ) : Continuous (ballToCube n) :=
  continuous_pi fun i ↦
    (continuous_const.max (continuous_const.min
      (((continuous_apply i).add continuous_const).div_const 2))).subtype_mk _

private theorem cubeToBall_ballToCube {n : ℕ} {v : Fin n → ℝ}
    (hv : v ∈ Metric.closedBall (0 : Fin n → ℝ) 1) :
    cubeToBall n (ballToCube n v) = v := by
  ext i
  have hi : |v i| ≤ 1 := by
    simpa [Real.norm_eq_abs] using (norm_le_pi_norm v i).trans (mem_closedBall_zero_iff.mp hv)
  rcases abs_le.mp hi with ⟨h1, h2⟩
  simp only [cubeToBall, ballToCube]
  rw [min_eq_right (by linarith), max_eq_right (by linarith)]
  ring

private theorem ballToCube_mem_boundary_of_sphere {n : ℕ} {v : Fin n → ℝ}
    (hv : v ∈ Metric.sphere (0 : Fin n → ℝ) 1) :
    ballToCube n v ∈ Cube.boundary (Fin n) := by
  rw [← cubeToBall_mem_sphere_iff n, cubeToBall_ballToCube (Metric.sphere_subset_closedBall hv)]
  exact hv

end CubeDiskHelpers

section NullHomotopyFromPi

variable {X : Type u} [TopologicalSpace X]

/-- In a simply connected aspherical space, every `n`-loop (`n ≥ 1`) is homotopic rel boundary
to the constant loop. -/
private theorem genLoop_homotopic_const [SimplyConnectedSpace X] [AsphericalSpace X]
    (x₀ : X) (n : ℕ) (hn : 1 ≤ n) (f : GenLoop (Fin n) X x₀) :
    GenLoop.Homotopic f GenLoop.const := by
  by_cases h2 : 2 ≤ n
  · have hsub : Subsingleton (HomotopyGroup.Pi n X x₀) := AsphericalSpace.out x₀ n h2
    exact Quotient.exact (@Subsingleton.elim (HomotopyGroup.Pi n X x₀) hsub
      (Quotient.mk _ f) (Quotient.mk _ GenLoop.const))
  · have hn1 : n = 1 := by omega
    subst hn1
    let γ : Path x₀ x₀ :=
      { toFun := fun t ↦ f.val (fun _ ↦ t)
        continuous_toFun := f.val.continuous.comp (continuous_pi fun _ ↦ continuous_id)
        source' := f.property _ ⟨0, Or.inl rfl⟩
        target' := f.property _ ⟨0, Or.inr rfl⟩ }
    have hγ : γ.Homotopic (Path.refl x₀) := SimplyConnectedSpace.paths_homotopic γ (Path.refl x₀)
    obtain ⟨H⟩ := hγ
    refine ⟨{
      toContinuousMap := ⟨fun p ↦ H (p.1, p.2 0),
        H.continuous.comp (continuous_fst.prodMk ((continuous_apply 0).comp continuous_snd))⟩
      map_zero_left := fun u ↦ by
        have h : H (0, u 0) = γ (u 0) := H.map_zero_left (u 0)
        change H (0, u 0) = f.val u
        rw [h]
        change f.val (fun _ ↦ u 0) = f.val u
        congr 1; ext i; fin_cases i; rfl
      map_one_left := fun u ↦ H.map_one_left (u 0)
      prop' := fun t u hu ↦ by
        have hfu : f.val u = x₀ := f.property u hu
        obtain ⟨i, hi | hi⟩ := hu
        · have hu0 : u 0 = 0 := by fin_cases i; exact hi
          change H (t, u 0) = f.val u
          rw [hu0, hfu]
          exact (H.prop' t 0 (Or.inl rfl)).trans γ.source
        · have hu0 : u 0 = 1 := by fin_cases i; exact hi
          change H (t, u 0) = f.val u
          rw [hu0, hfu]
          exact (H.prop' t 1 (Or.inr rfl)).trans γ.target }⟩

/-- Unfold the bottom face `{0} × D^n` and side walls `I × ∂D^n` onto `D^n`. -/
private def unfoldBox (n : ℕ) (v : Fin n → ℝ) : I × (Fin n → ℝ) :=
  if ‖v‖ ≤ 1 / 2 then
    (0, (2 : ℝ) • v)
  else
    (⟨min 1 (max 0 (2 * ‖v‖ - 1)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩,
      (‖v‖⁻¹ : ℝ) • v)

private theorem unfoldBox_side_smul (n : ℕ) (t : I) {v : Fin n → ℝ}
    (hv : v ∈ Metric.sphere (0 : Fin n → ℝ) 1) :
    unfoldBox n ((((t : ℝ) + 1) / 2) • v) = (t, v) := by
  have hv1 : ‖v‖ = 1 := mem_sphere_zero_iff_norm.mp hv
  have hc_pos : 0 < ((t : ℝ) + 1) / 2 := by linarith [t.property.1]
  have hnorm : ‖(((t : ℝ) + 1) / 2) • v‖ = ((t : ℝ) + 1) / 2 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hc_pos, hv1, mul_one]
  by_cases ht0 : (t : ℝ) = 0
  · have hle : ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by rw [hnorm, ht0]; norm_num
    simp only [unfoldBox, hle, ↓reduceIte]
    apply Prod.ext
    · ext; exact ht0.symm
    · rw [ht0, smul_smul]; norm_num
  · have hgt : ¬ ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
      rw [hnorm]; push Not
      have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
      linarith
    simp only [unfoldBox, hgt, ↓reduceIte]
    apply Prod.ext
    · ext
      have h2 : 2 * ‖(((t : ℝ) + 1) / 2) • v‖ - 1 = (t : ℝ) := by rw [hnorm]; ring
      change min 1 (max 0 (2 * ‖(((t : ℝ) + 1) / 2) • v‖ - 1)) = (t : ℝ)
      rw [h2, max_eq_right t.property.1, min_eq_right t.property.2]
    · change (‖(((t : ℝ) + 1) / 2) • v‖⁻¹ : ℝ) • ((((t : ℝ) + 1) / 2) • v) = v
      rw [hnorm, smul_smul, inv_mul_cancel₀ hc_pos.ne', one_smul]

/-- Assemble the boundary map on `D^n` from `g₀` on `{0} × D^n` and `gS` on `I × ∂D^n`. -/
private def assembleBoundary (n : ℕ) (g₀ : (Fin n → ℝ) → X) (gS : I × (Fin n → ℝ) → X)
    (v : Fin n → ℝ) : X :=
  if ‖v‖ ≤ 1 / 2 then g₀ ((2 : ℝ) • v) else gS (unfoldBox n v)

private theorem continuousOn_assembleBoundary (n : ℕ)
    (g₀ : (Fin n → ℝ) → X) (hg₀ : ContinuousOn g₀ (Metric.closedBall 0 1))
    (gS : I × (Fin n → ℝ) → X)
    (hgS : ContinuousOn gS (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1))
    (h0 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (0, v) = g₀ v) :
    ContinuousOn (assembleBoundary n g₀ gS) (Metric.closedBall 0 1) := by
  let D1 := Metric.closedBall (0 : Fin n → ℝ) 1 ∩ {v | ‖v‖ ≤ 1 / 2}
  let D2 := Metric.closedBall (0 : Fin n → ℝ) 1 ∩ {v | 1 / 2 ≤ ‖v‖}
  have hD1_cl : IsClosed D1 :=
    isClosed_closedBall.inter (isClosed_le continuous_norm continuous_const)
  have hD2_cl : IsClosed D2 :=
    isClosed_closedBall.inter (isClosed_le continuous_const continuous_norm)
  have hf1 : ContinuousOn (fun v ↦ g₀ ((2 : ℝ) • v)) D1 :=
    hg₀.comp (continuous_const_smul (2 : ℝ)).continuousOn fun v hv ↦ by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]
      have : ‖v‖ ≤ 1 / 2 := hv.2
      linarith
  let u2 : (Fin n → ℝ) → I × (Fin n → ℝ) := fun v ↦
    (⟨min 1 (max 0 (2 * ‖v‖ - 1)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩,
      (‖v‖⁻¹ : ℝ) • v)
  have hu2_cont : ContinuousOn u2 D2 := by
    refine ContinuousOn.prodMk ?_ ?_
    · exact ((continuous_const.min (continuous_const.max
        ((continuous_const.mul continuous_norm).sub continuous_const))).subtype_mk _).continuousOn
    · exact (continuous_norm.continuousOn.inv₀ (fun v hv ↦ by
        have : (1 / 2 : ℝ) ≤ ‖v‖ := hv.2; linarith)).smul continuousOn_id
  have hu2_maps : MapsTo u2 D2 (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1) := fun v hv ↦ by
    have hpos : 0 < ‖v‖ := by have : (1 / 2 : ℝ) ≤ ‖v‖ := hv.2; linarith
    refine ⟨mem_univ _, ?_⟩
    simp only [u2, mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (inv_nonneg.mpr hpos.le), inv_mul_cancel₀ hpos.ne']
  have hf2 : ContinuousOn (fun v ↦ gS (u2 v)) D2 := hgS.comp hu2_cont hu2_maps
  have hcov : Metric.closedBall (0 : Fin n → ℝ) 1 = D1 ∪ D2 := by
    ext v; simp only [D1, D2, mem_union, mem_inter_iff, mem_ofPred_eq]
    constructor
    · intro hv
      rcases le_total ‖v‖ (1 / 2) with h | h
      · exact Or.inl ⟨hv, h⟩
      · exact Or.inr ⟨hv, h⟩
    · rintro (⟨hv, _⟩ | ⟨hv, _⟩) <;> exact hv
  rw [hcov]
  refine ContinuousOn.union_of_isClosed ?_ ?_ hD1_cl hD2_cl
  · exact hf1.congr fun v hv ↦ by
      have hle : ‖v‖ ≤ 1 / 2 := hv.2
      simp only [assembleBoundary, hle, ↓reduceIte]
  · exact hf2.congr fun v hv ↦ by
      unfold assembleBoundary
      by_cases hle : ‖v‖ ≤ 1 / 2
      · simp only [hle, ↓reduceIte]
        have hn_eq : ‖v‖ = 1 / 2 := le_antisymm hle hv.2
        have hu_eq : u2 v = (0, (2 : ℝ) • v) := by
          apply Prod.ext
          · ext; simp [u2, hn_eq]
          · simp only [u2, hn_eq]; norm_num
        have hsph : (2 : ℝ) • v ∈ Metric.sphere (0 : Fin n → ℝ) 1 := by
          rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num),
            hn_eq]; norm_num
        change g₀ ((2 : ℝ) • v) = gS (u2 v)
        rw [hu_eq, h0 _ hsph]
      · simp only [hle, ↓reduceIte, unfoldBox, u2]

/-- Radial scale `λ(t, v) = max (1 - t) ‖v‖` from the top center `(1, 0)`. -/
private def radLam (n : ℕ) (p : I × (Fin n → ℝ)) : ℝ :=
  max (1 - (p.1 : ℝ)) ‖p.2‖

private theorem continuous_radLam (n : ℕ) : Continuous (radLam n) :=
  (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).max
    (continuous_norm.comp continuous_snd)

private theorem radLam_nonneg (n : ℕ) (p : I × (Fin n → ℝ)) : 0 ≤ radLam n p :=
  le_max_of_le_right (norm_nonneg p.2)

/-- Radial parameter `s(t, v) = clamp(1 - λ(t, v)) ∈ I`. -/
private def radS (n : ℕ) (p : I × (Fin n → ℝ)) : I :=
  ⟨max 0 (min 1 (1 - radLam n p)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem continuous_radS (n : ℕ) : Continuous (radS n) :=
  (continuous_const.max (continuous_const.min
    (continuous_const.sub (continuous_radLam n)))).subtype_mk _

/-- Radial projection from `(1, 0)` onto `D^n` via the inverse of `unfoldBox`. -/
private def radU (n : ℕ) (p : I × (Fin n → ℝ)) : Fin n → ℝ :=
  if radLam n p = 0 then 0
  else if ‖p.2‖ ≤ 1 - (p.1 : ℝ) then
    ((2 * (1 - (p.1 : ℝ)))⁻¹ : ℝ) • p.2
  else
    (((2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) : ℝ) • p.2

private theorem continuousOn_radU (n : ℕ) :
    ContinuousOn (radU n) {p : I × (Fin n → ℝ) | radLam n p ≠ 0} := by
  let P1 := {p : I × (Fin n → ℝ) | radLam n p ≠ 0 ∧ ‖p.2‖ ≤ 1 - (p.1 : ℝ)}
  let P2 := {p : I × (Fin n → ℝ) | radLam n p ≠ 0 ∧ 1 - (p.1 : ℝ) ≤ ‖p.2‖}
  let A1 : I × (Fin n → ℝ) → Fin n → ℝ := fun p ↦ ((2 * (1 - (p.1 : ℝ)))⁻¹ : ℝ) • p.2
  let A2 : I × (Fin n → ℝ) → Fin n → ℝ := fun p ↦
    (((2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) : ℝ) • p.2
  have hA1 : ContinuousOn A1 P1 := by
    have hc1 : Continuous (fun p : I × (Fin n → ℝ) ↦ 2 * (1 - (p.1 : ℝ))) :=
      continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp continuous_fst))
    have hc1_inv : ContinuousOn (fun p : I × (Fin n → ℝ) ↦ (2 * (1 - (p.1 : ℝ)))⁻¹) P1 :=
      hc1.continuousOn.inv₀ fun p hp ↦ by
        have hpos : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp.1)
        have : 0 < 1 - (p.1 : ℝ) := by simpa [radLam, max_eq_left hp.2] using hpos
        linarith
    exact hc1_inv.smul continuousOn_snd
  have hA2 : ContinuousOn A2 P2 := by
    have hnorm_ne : ∀ p ∈ P2, ‖p.2‖ ≠ 0 := fun p hp ↦ by
      have hpos : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp.1)
      have : 0 < ‖p.2‖ := by simpa [radLam, max_eq_right hp.2] using hpos
      exact this.ne'
    have h1t : Continuous (fun p : I × (Fin n → ℝ) ↦ 1 - (p.1 : ℝ)) :=
      continuous_const.sub (continuous_subtypeVal.comp continuous_fst)
    have hnp : Continuous (fun p : I × (Fin n → ℝ) ↦ ‖p.2‖) :=
      continuous_norm.comp continuous_snd
    have hc2 : ContinuousOn
        (fun p : I × (Fin n → ℝ) ↦ (2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) P2 :=
      (continuousOn_const.sub (h1t.continuousOn.div hnp.continuousOn hnorm_ne)).div
        (continuous_const.mul hnp).continuousOn
        (fun p hp ↦ mul_ne_zero (by norm_num) (hnorm_ne p hp))
    exact hc2.smul continuousOn_snd
  have hagree : ∀ p ∈ P1 ∩ P2, A1 p = A2 p := fun p ⟨hp1, hp2⟩ ↦ by
    have heq : ‖p.2‖ = 1 - (p.1 : ℝ) := le_antisymm hp1.2 hp2.2
    have hpos : 0 < ‖p.2‖ := by
      have : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp1.1)
      simpa [radLam, max_eq_right hp2.2] using this
    have hne : 1 - (p.1 : ℝ) ≠ 0 := heq ▸ hpos.ne'
    simp only [A1, A2, heq, div_self hne]
    congr 1; field_simp [hne]; ring
  have hcov : {q : I × (Fin n → ℝ) | radLam n q ≠ 0} = P1 ∪ P2 := by
    ext q; simp only [P1, P2, mem_union, mem_ofPred_eq]
    constructor
    · intro hq
      rcases le_total ‖q.2‖ (1 - (q.1 : ℝ)) with h | h
      · exact Or.inl ⟨hq, h⟩
      · exact Or.inr ⟨hq, h⟩
    · rintro (⟨hq, _⟩ | ⟨hq, _⟩) <;> exact hq
  rw [hcov]
  intro p hp
  have h1_at : p ∈ P1 → ContinuousWithinAt (radU n) P1 p := fun hp1 ↦
    (hA1 p hp1).congr (fun q hq ↦ by simp [radU, hq.1, hq.2, A1]) (by simp [radU, hp1.1, hp1.2, A1])
  have h2_at : p ∈ P2 → ContinuousWithinAt (radU n) P2 p := fun hp2 ↦
    (hA2 p hp2).congr
      (fun q hq ↦ by
        by_cases hq1 : ‖q.2‖ ≤ 1 - (q.1 : ℝ)
        · rw [show radU n q = A1 q by simp [radU, hq.1, hq1, A1]]
          exact hagree q ⟨⟨hq.1, hq1⟩, hq⟩
        · simp [radU, hq.1, hq1, A2])
      (by
        by_cases hp1 : ‖p.2‖ ≤ 1 - (p.1 : ℝ)
        · rw [show radU n p = A1 p by simp [radU, hp2.1, hp1, A1]]
          exact hagree p ⟨⟨hp2.1, hp1⟩, hp2⟩
        · simp [radU, hp2.1, hp1, A2])
  rcases hp with hp1 | hp2
  · by_cases hp2 : p ∈ P2
    · exact (h1_at hp1).union (h2_at hp2)
    · have hlt : ‖p.2‖ < 1 - (p.1 : ℝ) := lt_of_le_of_ne hp1.2 fun heq ↦ hp2 ⟨hp1.1, heq.ge⟩
      have hopen : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ ‖q.2‖ < 1 - (q.1 : ℝ)} :=
        (isOpen_ne.preimage (continuous_radLam n)).inter
          (isOpen_lt (continuous_norm.comp continuous_snd)
            (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)))
      have hsub : {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ ‖q.2‖ < 1 - (q.1 : ℝ)} ⊆ P1 :=
        fun q hq ↦ ⟨hq.1, hq.2.le⟩
      exact (((h1_at hp1).mono hsub).continuousAt (hopen.mem_nhds ⟨hp1.1, hlt⟩)).continuousWithinAt
  · by_cases hp1 : p ∈ P1
    · exact (h1_at hp1).union (h2_at hp2)
    · have hlt : 1 - (p.1 : ℝ) < ‖p.2‖ := lt_of_le_of_ne hp2.2 fun heq ↦ hp1 ⟨hp2.1, heq.ge⟩
      have hopen : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ 1 - (q.1 : ℝ) < ‖q.2‖} :=
        (isOpen_ne.preimage (continuous_radLam n)).inter
          (isOpen_lt (continuous_const.sub (continuous_subtypeVal.comp continuous_fst))
            (continuous_norm.comp continuous_snd))
      have hsub : {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ 1 - (q.1 : ℝ) < ‖q.2‖} ⊆ P2 :=
        fun q hq ↦ ⟨hq.1, hq.2.le⟩
      exact (((h2_at hp2).mono hsub).continuousAt (hopen.mem_nhds ⟨hp2.1, hlt⟩)).continuousWithinAt

/-- **Radial-cone cell extension lemma:** if `X` is simply connected and aspherical, `n ≥ 1`,
and `g₀, gS` agree on `{0} × ∂D^n` with `gS (1, ·) = x₀`, then there is a continuous homotopy
`G : I × D^n → X` extending `g₀` at `t = 0`, `x₀` at `t = 1`, and `gS` on `I × ∂D^n`. -/
private theorem exists_cell_homotopy_extension [SimplyConnectedSpace X] [AsphericalSpace X]
    (x₀ : X) (n : ℕ) (hn : 1 ≤ n)
    (g₀ : (Fin n → ℝ) → X) (hg₀ : ContinuousOn g₀ (Metric.closedBall 0 1))
    (gS : I × (Fin n → ℝ) → X)
    (hgS : ContinuousOn gS (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1))
    (h0 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (0, v) = g₀ v)
    (h1 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (1, v) = x₀) :
    ∃ G : I × (Fin n → ℝ) → X,
      ContinuousOn G (univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1) ∧
      (∀ v ∈ Metric.closedBall (0 : Fin n → ℝ) 1, G (0, v) = g₀ v) ∧
      (∀ v ∈ Metric.closedBall (0 : Fin n → ℝ) 1, G (1, v) = x₀) ∧
      (∀ (t : I), ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, G (t, v) = gS (t, v)) := by
  let B := assembleBoundary n g₀ gS
  have hB_cont : ContinuousOn B (Metric.closedBall 0 1) :=
    continuousOn_assembleBoundary n g₀ hg₀ gS hgS h0
  let loop : GenLoop (Fin n) X x₀ :=
    ⟨⟨fun u ↦ B (cubeToBall n u),
      hB_cont.comp_continuous (continuous_cubeToBall n) (cubeToBall_mem_closedBall n)⟩,
     fun u hu ↦ by
       have hsph : cubeToBall n u ∈ Metric.sphere (0 : Fin n → ℝ) 1 :=
         (cubeToBall_mem_sphere_iff n u).mpr hu
       have hn1 : ‖cubeToBall n u‖ = 1 := mem_sphere_zero_iff_norm.mp hsph
       have hnot : ¬ ‖cubeToBall n u‖ ≤ 1 / 2 := by rw [hn1]; norm_num
       change assembleBoundary n g₀ gS (cubeToBall n u) = x₀
       simp only [assembleBoundary, hnot, ↓reduceIte]
       have huf : unfoldBox n (cubeToBall n u) = (1, cubeToBall n u) := by
         simp only [unfoldBox, hnot, ↓reduceIte]
         apply Prod.ext
         · ext; change min 1 (max 0 (2 * ‖cubeToBall n u‖ - 1)) = 1; rw [hn1]; norm_num
         · change (‖cubeToBall n u‖⁻¹ : ℝ) • cubeToBall n u = cubeToBall n u
           rw [hn1, inv_one, one_smul]
       rw [huf]
       exact h1 _ hsph⟩
  obtain ⟨H⟩ := genLoop_homotopic_const x₀ n hn loop
  let G : I × (Fin n → ℝ) → X := fun p ↦ H (radS n p, ballToCube n (radU n p))
  have hG_cont : ContinuousOn G (univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1) := by
    intro p _
    by_cases h0' : radLam n p = 0
    · rw [ContinuousWithinAt]
      have hs1 : radS n p = 1 := by ext; simp [radS, h0']
      have hGp : G p = x₀ := by
        change H (radS n p, ballToCube n (radU n p)) = x₀
        rw [hs1]; exact H.map_one_left _
      rw [hGp]
      intro V hV
      obtain ⟨W, U, hW_open, _, h1W, hUuniv, hWU_sub⟩ :=
        generalized_tube_lemma isCompact_singleton isCompact_univ
          (isOpen_interior.preimage H.continuous) fun q hq ↦ by
            have hq1 : q.1 = 1 := hq.1
            change H (q.1, q.2) ∈ interior V
            rw [hq1]
            have hH1 : H (1, q.2) = x₀ := H.map_one_left q.2
            rw [hH1]
            exact mem_interior_iff_mem_nhds.mpr hV
      have hmem : radS n ⁻¹' W ∈ 𝓝 p :=
        (hW_open.preimage (continuous_radS n)).mem_nhds
          (by rw [mem_preimage, hs1]; exact h1W (mem_singleton 1))
      change G ⁻¹' V ∈ 𝓝[univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1] p
      refine Filter.mem_of_superset (nhdsWithin_le_nhds hmem) fun q hq ↦ ?_
      exact interior_subset (s := V) (hWU_sub (a := (radS n q, ballToCube n (radU n q)))
        ⟨hq, hUuniv (mem_univ _)⟩)
    · have hopen_nz : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0} :=
        isOpen_ne.preimage (continuous_radLam n)
      exact (H.continuous.continuousAt.comp
        ((continuous_radS n).continuousAt.prodMk
          ((continuous_ballToCube n).continuousAt.comp
            ((continuousOn_radU n).continuousAt (hopen_nz.mem_nhds h0'))))).continuousWithinAt
  refine ⟨G, hG_cont, ?_, ?_, ?_⟩
  · intro v hv
    have hv_le : ‖v‖ ≤ 1 := mem_closedBall_zero_iff.mp hv
    have hlam1 : radLam n (0, v) = 1 := by
      simp only [radLam, Icc.coe_zero, sub_zero]
      exact max_eq_left hv_le
    have hs0 : radS n (0, v) = 0 := by ext; simp [radS, hlam1]
    have hu : radU n (0, v) = (1 / 2 : ℝ) • v := by
      have hle : ‖v‖ ≤ 1 - ((0 : I) : ℝ) := by simpa using hv_le
      simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hle]
      congr 1; norm_num
    change H (radS n (0, v), ballToCube n (radU n (0, v))) = g₀ v
    rw [hs0, hu]
    have hH0 : H (0, ballToCube n ((1 / 2 : ℝ) • v)) =
        loop.val (ballToCube n ((1 / 2 : ℝ) • v)) := H.map_zero_left _
    rw [hH0]
    change B (cubeToBall n (ballToCube n ((1 / 2 : ℝ) • v))) = g₀ v
    have hhalf_mem : (1 / 2 : ℝ) • v ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]
      linarith
    rw [cubeToBall_ballToCube hhalf_mem]
    have hle : ‖(1 / 2 : ℝ) • v‖ ≤ 1 / 2 := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]; linarith
    simp only [B, assembleBoundary, hle, ↓reduceIte, smul_smul]
    norm_num
  · intro v _
    by_cases hv0 : v = 0
    · subst hv0
      have hlam0 : radLam n (1, (0 : Fin n → ℝ)) = 0 := by simp [radLam]
      have hs1 : radS n (1, (0 : Fin n → ℝ)) = 1 := by ext; simp [radS, hlam0]
      change H (radS n (1, 0), _) = x₀
      rw [hs1]
      exact H.map_one_left _
    · have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv0
      have hlam_eq : radLam n (1, v) = ‖v‖ := by simp [radLam]
      have hnot : ¬ ‖v‖ ≤ 1 - ((1 : I) : ℝ) := by simpa using hv0
      have hu : radU n (1, v) = (‖v‖⁻¹ : ℝ) • v := by
        simp only [radU, hlam_eq, hpos.ne', ↓reduceIte, hnot]
        congr 1; simp only [Icc.coe_one, sub_self, zero_div, sub_zero]
        have hne : ‖v‖ ≠ 0 := hpos.ne'
        field_simp [hne]
      have hsph : radU n (1, v) ∈ Metric.sphere (0 : Fin n → ℝ) 1 := by
        rw [hu, mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs,
          abs_of_nonneg (inv_nonneg.mpr hpos.le), inv_mul_cancel₀ hpos.ne']
      exact (H.prop' (radS n (1, v)) (ballToCube n (radU n (1, v)))
        (ballToCube_mem_boundary_of_sphere hsph)).trans
        (loop.property _ (ballToCube_mem_boundary_of_sphere hsph))
  · intro t v hv
    have hv1 : ‖v‖ = 1 := mem_sphere_zero_iff_norm.mp hv
    have hlam1 : radLam n (t, v) = 1 := by
      simp only [radLam, hv1]
      exact max_eq_right (by linarith [t.property.1])
    have hs0 : radS n (t, v) = 0 := by ext; simp [radS, hlam1]
    have hu : radU n (t, v) = (((t : ℝ) + 1) / 2) • v := by
      by_cases ht0 : (t : ℝ) = 0
      · have hle : ‖v‖ ≤ 1 - (t : ℝ) := by rw [hv1, ht0]; norm_num
        simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hle]
        congr 1; rw [ht0]; norm_num
      · have hnot : ¬ ‖v‖ ≤ 1 - (t : ℝ) := by
          rw [hv1]; push Not
          have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
          linarith
        simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hnot]
        congr 1; rw [hv1]; ring
    change H (radS n (t, v), ballToCube n (radU n (t, v))) = gS (t, v)
    rw [hs0, hu]
    have hH0 : H (0, ballToCube n ((((t : ℝ) + 1) / 2) • v)) =
        loop.val (ballToCube n ((((t : ℝ) + 1) / 2) • v)) := H.map_zero_left _
    rw [hH0]
    have hmem : (((t : ℝ) + 1) / 2) • v ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs,
        abs_of_nonneg (by linarith [t.property.1]), hv1, mul_one]
      linarith [t.property.2]
    change B (cubeToBall n (ballToCube n ((((t : ℝ) + 1) / 2) • v))) = gS (t, v)
    rw [cubeToBall_ballToCube hmem]
    by_cases ht0 : (t : ℝ) = 0
    · have hle : ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [t.property.1]), hv1,
          ht0]; norm_num
      have hB : B ((((t : ℝ) + 1) / 2) • v) = g₀ ((2 : ℝ) • ((((t : ℝ) + 1) / 2) • v)) := by
        simp only [B, assembleBoundary, hle, ↓reduceIte]
      rw [hB, smul_smul, ht0]
      have ht_eq : t = 0 := Subtype.ext ht0
      rw [ht_eq, h0 v hv]
      norm_num
    · have hnot : ¬ ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [t.property.1]), hv1, mul_one]
        push Not
        have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        linarith
      have hB : B ((((t : ℝ) + 1) / 2) • v) = gS (unfoldBox n ((((t : ℝ) + 1) / 2) • v)) := by
        simp only [B, assembleBoundary, hnot, ↓reduceIte]
      rw [hB, unfoldBox_side_smul n t hv]

end NullHomotopyFromPi

section SkeletonContraction

variable {X : Type u} [TopologicalSpace X]

/-- Finite closed pasting lemma for `ContinuousOn`. -/
private theorem continuousOn_biUnion_of_finite {α β γ : Type*} [TopologicalSpace α]
    [TopologicalSpace β] {f : α → β} {s : Set γ} (hs : s.Finite) {t : γ → Set α}
    (hcl : ∀ i ∈ s, IsClosed (t i)) (hcont : ∀ i ∈ s, ContinuousOn f (t i)) :
    ContinuousOn f (⋃ i ∈ s, t i) := by
  classical
  induction s, hs using Set.Finite.induction_on with
  | empty => simp
  | @insert a s' ha hs' ih =>
    rw [Set.biUnion_insert]
    exact ContinuousOn.union_of_isClosed
      (hcont a (mem_insert a s'))
      (ih (fun i hi ↦ hcl i (mem_insert_of_mem a hi)) (fun i hi ↦ hcont i (mem_insert_of_mem a hi)))
      (hcl a (mem_insert a s'))
      (hs'.isClosed_biUnion fun i hi ↦ hcl i (mem_insert_of_mem a hi))

/-- The `k`-skeleton of a CW-complex on `univ : Set X`. -/
private def skeleton [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) : Set X :=
  ⋃ (m ≤ k) (i : hCW.cell m), cwClosedCell m i

private theorem isClosed_skeleton [T2Space X] [CompactSpace X]
    [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) :
    IsClosed (skeleton (X := X) k) := by
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfin_m : (Set.Iic k).Finite := Set.finite_Iic k
  have heq : skeleton (X := X) k =
      ⋃ m ∈ Set.Iic k, ⋃ i : hCW.cell m, cwClosedCell m i := by
    ext x; simp [skeleton]
  rw [heq]
  refine hfin_m.isClosed_biUnion fun m _ ↦ ?_
  have hfi : Finite (hCW.cell m) :=
    Finite.of_injective (fun i : hCW.cell m ↦ (⟨m, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa using h
  exact isClosed_iUnion_of_finite fun i ↦
    Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)

private theorem cellFrontier_subset_skeleton
    [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) (i : hCW.cell (k + 1)) :
    hCW.map (k + 1) i '' Metric.sphere 0 1 ⊆ skeleton (X := X) k := by
  obtain ⟨Iset, hI⟩ := hCW.mapsTo' (k + 1) i
  rintro _ ⟨v, hv, rfl⟩
  have hmem := hI hv
  simp only [mem_iUnion] at hmem
  obtain ⟨m, hm, j, _, hxj⟩ := hmem
  exact mem_iUnion₂.mpr ⟨m, Nat.lt_succ_iff.mp hm, mem_iUnion.mpr ⟨j, hxj⟩⟩

/-- Every closed `m`-cell is covered by open cells of dimension `≤ m`. -/
private theorem closedCell_subset_iUnion_openCell_le
    [hCW : Topology.CWComplex (Set.univ : Set X)] :
    ∀ (m : ℕ) (i : hCW.cell m),
      cwClosedCell m i ⊆ ⋃ (r ≤ m) (l : hCW.cell r), cwOpenCell r l := by
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    rintro i _ ⟨v, hv, rfl⟩
    by_cases hball : v ∈ Metric.ball (0 : Fin m → ℝ) 1
    · exact mem_iUnion₂.mpr ⟨m, le_rfl, mem_iUnion.mpr ⟨i, ⟨v, hball, rfl⟩⟩⟩
    · have hsph : v ∈ Metric.sphere (0 : Fin m → ℝ) 1 := by
        rw [Metric.mem_sphere, dist_zero_right]
        rw [Metric.mem_ball, dist_zero_right, not_lt] at hball
        exact le_antisymm (mem_closedBall_zero_iff.mp hv) hball
      obtain ⟨Iset, hI⟩ := hCW.mapsTo' m i
      have hmem := hI hsph
      simp only [mem_iUnion] at hmem
      obtain ⟨r, hr, j, _, hxj⟩ := hmem
      have hih := ih r hr j hxj
      simp only [mem_iUnion] at hih
      obtain ⟨r', hr', l, hxl⟩ := hih
      exact mem_iUnion₂.mpr ⟨r', hr'.trans hr.le, mem_iUnion.mpr ⟨l, hxl⟩⟩

/-- Base case: contracting the finite 0-skeleton `X^(0)` to `x₀`. -/
private theorem exists_skeleton_contraction_zero [T2Space X] [CompactSpace X]
    [PathConnectedSpace X] [hCW : Topology.CWComplex (Set.univ : Set X)] (x₀ : X) :
    ∃ H : I × X → X,
      ContinuousOn H (univ ×ˢ skeleton (X := X) 0) ∧
      (∀ x ∈ skeleton (X := X) 0, H (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) 0, H (1, x) = x₀) := by
  classical
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfi : Finite (hCW.cell 0) :=
    Finite.of_injective (fun i : hCW.cell 0 ↦ (⟨0, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa using h
  let γ (x : X) : Path x x₀ := PathConnectedSpace.somePath x x₀
  refine ⟨fun p ↦ γ p.2 p.1, ?_, fun x _ ↦ (γ x).source, fun x _ ↦ (γ x).target⟩
  have hsk0_fin : (skeleton (X := X) 0).Finite := by
    have heq : skeleton (X := X) 0 = ⋃ i : hCW.cell 0, {hCW.map 0 i 0} := by
      ext x
      simp only [skeleton, cwClosedCell, Topology.RelCWComplex.closedCell, Nat.le_zero,
        iUnion_iUnion_eq_left, mem_iUnion, mem_image, mem_singleton_iff]
      constructor
      · rintro ⟨i, v, _, rfl⟩
        refine ⟨i, congrArg (hCW.map 0 i) ?_⟩
        ext j; exact j.elim0
      · rintro ⟨i, rfl⟩
        exact ⟨i, 0, Metric.mem_closedBall_self zero_le_one, rfl⟩
    rw [heq]
    exact Set.finite_iUnion fun _ ↦ Set.finite_singleton _
  rw [show (univ : Set I) ×ˢ skeleton (X := X) 0 = ⋃ x ∈ skeleton (X := X) 0, univ ×ˢ {x} by
    ext ⟨t, y⟩; simp]
  refine continuousOn_biUnion_of_finite hsk0_fin
    (fun x _ ↦ isClosed_univ.prod isClosed_singleton) fun x _ ↦ ?_
  exact ((γ x).continuous.comp continuous_fst).continuousOn.congr fun ⟨t, y⟩ hy ↦ by
    have hyx : y = x := hy.2
    subst hyx; rfl

/-- Inductive step: extending a contraction from `X^(k)` to `X^(k + 1)`. -/
private theorem exists_skeleton_contraction_succ [T2Space X] [CompactSpace X]
    [SimplyConnectedSpace X] [AsphericalSpace X]
    [hCW : Topology.CWComplex (Set.univ : Set X)] (x₀ : X) (k : ℕ)
    (H : I × X → X)
    (hH_cont : ContinuousOn H (univ ×ˢ skeleton (X := X) k))
    (hH0 : ∀ x ∈ skeleton (X := X) k, H (0, x) = x)
    (hH1 : ∀ x ∈ skeleton (X := X) k, H (1, x) = x₀) :
    ∃ H' : I × X → X,
      ContinuousOn H' (univ ×ˢ skeleton (X := X) (k + 1)) ∧
      (∀ x ∈ skeleton (X := X) (k + 1), H' (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) (k + 1), H' (1, x) = x₀) := by
  classical
  have hcell_ext : ∀ i : hCW.cell (k + 1),
      ∃ G : I × (Fin (k + 1) → ℝ) → X,
        ContinuousOn G (univ ×ˢ Metric.closedBall 0 1) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (0, v) = hCW.map (k + 1) i v) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (1, v) = x₀) ∧
        (∀ (t : I), ∀ v ∈ Metric.sphere 0 1, G (t, v) = H (t, hCW.map (k + 1) i v)) := fun i ↦ by
    refine exists_cell_homotopy_extension x₀ (k + 1) (Nat.succ_pos k)
      (hCW.map (k + 1) i) (hCW.continuousOn (k + 1) i)
      (fun p ↦ H (p.1, hCW.map (k + 1) i p.2)) ?_ ?_ ?_
    · refine hH_cont.comp
        (continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd
          (fun p hp ↦ Metric.sphere_subset_closedBall hp.2))) ?_
      rintro ⟨t, v⟩ ⟨_, hv⟩
      exact ⟨mem_univ t, cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩⟩
    · intro v hv
      exact hH0 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
    · intro v hv
      exact hH1 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
  choose G hG_cont hG0 hG1 hGS using hcell_ext
  let H' : I × X → X := fun p ↦
    if p.2 ∈ skeleton (X := X) k then H p
    else if h : ∃ i : hCW.cell (k + 1), p.2 ∈ cwOpenCell (k + 1) i then
      G h.choose (p.1, (hCW.map (k + 1) h.choose).symm p.2)
    else x₀
  have hdisj_sk : ∀ (i : hCW.cell (k + 1)) (x : X),
      x ∈ cwOpenCell (k + 1) i → x ∉ skeleton (X := X) k := by
    intro i x hxi hsk
    simp only [skeleton, mem_iUnion] at hsk
    obtain ⟨m, hm, j, hxj⟩ := hsk
    have hcov := closedCell_subset_iUnion_openCell_le m j hxj
    simp only [mem_iUnion] at hcov
    obtain ⟨r, hr, l, hxl⟩ := hcov
    have hne : (⟨k + 1, i⟩ : Σ n, hCW.cell n) ≠ ⟨r, l⟩ := by
      intro heq
      have : k + 1 = r := congrArg Sigma.fst heq
      omega
    exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne) hxi hxl
  have hH'_cell : ∀ (i : hCW.cell (k + 1)) (t : I) (v : Fin (k + 1) → ℝ),
      v ∈ Metric.closedBall 0 1 → H' (t, hCW.map (k + 1) i v) = G i (t, v) := by
    intro i t v hv
    by_cases hball : v ∈ Metric.ball (0 : Fin (k + 1) → ℝ) 1
    · have hopen : hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) i := ⟨v, hball, rfl⟩
      have hnot_sk : hCW.map (k + 1) i v ∉ skeleton (X := X) k := hdisj_sk i _ hopen
      have hex : ∃ j : hCW.cell (k + 1), hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) j := ⟨i, hopen⟩
      have huniq : hex.choose = i := by
        by_contra hne
        have hne' : (⟨k + 1, hex.choose⟩ : Σ n, hCW.cell n) ≠ ⟨k + 1, i⟩ := fun h ↦
          hne (eq_of_heq (Sigma.mk.inj h).2)
        exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne')
          hex.choose_spec hopen
      simp only [H', hnot_sk, ↓reduceIte, hex, ↓reduceDIte, huniq]
      have hv_src : v ∈ (hCW.map (k + 1) i).source := by rw [hCW.source_eq]; exact hball
      rw [(hCW.map (k + 1) i).left_inv hv_src]
    · have hsph : v ∈ Metric.sphere (0 : Fin (k + 1) → ℝ) 1 := by
        rw [Metric.mem_sphere, dist_zero_right]
        rw [Metric.mem_ball, dist_zero_right, not_lt] at hball
        exact le_antisymm (mem_closedBall_zero_iff.mp hv) hball
      have hsk : hCW.map (k + 1) i v ∈ skeleton (X := X) k :=
        cellFrontier_subset_skeleton k i ⟨v, hsph, rfl⟩
      simp only [H', hsk, ↓reduceIte]
      exact (hGS i t v hsph).symm
  have hH'_cont_cell : ∀ i : hCW.cell (k + 1),
      ContinuousOn H' (univ ×ˢ cwClosedCell (k + 1) i) := by
    intro i
    let Φ : (I × (Fin (k + 1) → ℝ)) → I × X := fun p ↦ (p.1, hCW.map (k + 1) i p.2)
    have hΦ_cont : ContinuousOn Φ (univ ×ˢ Metric.closedBall 0 1) :=
      continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd fun _ hp ↦ hp.2)
    have hcomp_dom : IsCompact ((univ : Set I) ×ˢ Metric.closedBall (0 : Fin (k + 1) → ℝ) 1) :=
      isCompact_univ.prod (isCompact_closedBall 0 1)
    rw [continuousOn_iff_isClosed]
    intro F hF
    let S := Φ '' ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F)
    have hpre : (univ ×ˢ cwClosedCell (k + 1) i) ∩ H' ⁻¹' F = S := by
      ext ⟨t, x⟩
      constructor
      · rintro ⟨⟨_, ⟨v, hv, rfl⟩⟩, hxF⟩
        refine ⟨(t, v), ⟨⟨mem_univ t, hv⟩, ?_⟩, rfl⟩
        change G i (t, v) ∈ F
        rw [← hH'_cell i t v hv]
        exact hxF
      · rintro ⟨⟨t', v⟩, ⟨⟨_, hv⟩, hvF⟩, hteq⟩
        rcases Prod.mk.inj hteq with ⟨rfl, rfl⟩
        refine ⟨⟨mem_univ t', ⟨v, hv, rfl⟩⟩, ?_⟩
        change H' (t', hCW.map (k + 1) i v) ∈ F
        rw [hH'_cell i t' v hv]
        exact hvF
    refine ⟨S, ?_, ?_⟩
    · have hsub_comp : IsCompact ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F) :=
        hcomp_dom.of_isClosed_subset
          ((hG_cont i).preimage_isClosed_of_isClosed (isClosed_univ.prod isClosed_closedBall) hF)
          inter_subset_left
      exact (hsub_comp.image_of_continuousOn (hΦ_cont.mono inter_subset_left)).isClosed
    · rw [← hpre]
      ext p
      simp [and_comm]
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfi : Finite (hCW.cell (k + 1)) :=
    Finite.of_injective (fun i : hCW.cell (k + 1) ↦ (⟨k + 1, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa using h
  have hsk_eq : skeleton (X := X) (k + 1) =
      skeleton (X := X) k ∪ ⋃ i : hCW.cell (k + 1), cwClosedCell (k + 1) i := by
    ext x
    simp only [skeleton, mem_union, mem_iUnion]
    constructor
    · rintro ⟨m, hm, i, hxi⟩
      rcases Nat.lt_or_eq_of_le hm with hlt | rfl
      · exact Or.inl ⟨m, Nat.lt_succ_iff.mp hlt, i, hxi⟩
      · exact Or.inr ⟨i, hxi⟩
    · rintro (⟨m, hm, i, hxi⟩ | ⟨i, hxi⟩)
      · exact ⟨m, hm.trans (Nat.le_succ k), i, hxi⟩
      · exact ⟨k + 1, le_rfl, i, hxi⟩
  refine ⟨H', ?_, ?_, ?_⟩
  · rw [hsk_eq, Set.prod_union, Set.prod_iUnion]
    refine ContinuousOn.union_of_isClosed ?_ ?_
      (isClosed_univ.prod (isClosed_skeleton k))
      (isClosed_iUnion_of_finite fun i ↦ isClosed_univ.prod
        (Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)))
    · exact hH_cont.congr fun p hp ↦ by simp [H', hp.2]
    · rw [← biUnion_univ]
      exact continuousOn_biUnion_of_finite Set.finite_univ
        (fun i _ ↦ isClosed_univ.prod
          (Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)))
        fun i _ ↦ hH'_cont_cell i
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH0 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (0, hCW.map (k + 1) i v) = hCW.map (k + 1) i v
      rw [hH'_cell i 0 v hv, hG0 i v hv]
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH1 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (1, hCW.map (k + 1) i v) = x₀
      rw [hH'_cell i 1 v hv, hG1 i v hv]

/-- **Whitehead's theorem for compact simply connected aspherical CW-complexes:**
every compact, simply connected, aspherical CW-complex is contractible. -/
theorem cw_compact_simplyConnected_aspherical_contractible
    [hCW : CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] :
    ContractibleSpace X := by
  have : T2Space X := hCW.t2
  obtain ⟨cw⟩ := hCW.cw
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  have hfin : Finite (Σ n, cw.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  let : Fintype (Σ n, cw.cell n) := Fintype.ofFinite _
  let N : ℕ := Finset.univ.sup (fun p : Σ n, cw.cell n ↦ p.1)
  have hsk_univ : skeleton (X := X) N = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ (univ : Set X) := mem_univ x
    rw [← cw.union'] at hx
    obtain ⟨m, i, hxi⟩ := mem_iUnion₂.mp hx
    have hm : m ≤ N := Finset.le_sup (f := fun p : Σ n, cw.cell n ↦ p.1)
      (Finset.mem_univ ⟨m, i⟩)
    exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨i, hxi⟩⟩
  have hind : ∀ k : ℕ, ∃ H : I × X → X,
      ContinuousOn H (univ ×ˢ skeleton (X := X) k) ∧
      (∀ x ∈ skeleton (X := X) k, H (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) k, H (1, x) = x₀) := by
    intro k
    induction k with
    | zero => exact exists_skeleton_contraction_zero x₀
    | succ k ih =>
      obtain ⟨H, hHc, hH0, hH1⟩ := ih
      exact exists_skeleton_contraction_succ x₀ k H hHc hH0 hH1
  obtain ⟨H, hHc, hH0, hH1⟩ := hind N
  rw [hsk_univ, univ_prod_univ, continuousOn_univ] at hHc
  exact ⟨⟨{
    toFun := ContinuousMap.const X ()
    invFun := ContinuousMap.const Unit x₀
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ H (σ p.1, p.2),
        hHc.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)⟩
      map_zero_left := fun x ↦ by
        simp only [ContinuousMap.comp_apply, ContinuousMap.const_apply, unitInterval.symm_zero]
        exact hH1 x (by rw [hsk_univ]; exact mem_univ x)
      map_one_left := fun x ↦ by
        simp only [ContinuousMap.id_apply, unitInterval.symm_one]
        exact hH0 x (by rw [hsk_univ]; exact mem_univ x) }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- Every compact, simply connected, aspherical CW-complex is integrally acyclic. -/
theorem cw_compact_simplyConnected_aspherical_acyclic
    [CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] :
    AcyclicSpace X :=
  have : ContractibleSpace X := cw_compact_simplyConnected_aspherical_contractible
  contractible_acyclic

end SkeletonContraction

end TopologyByExample.CWComplexes

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.ManifoldArcs
section _Consolidated_020

/-!
# Local arcs on the sphere and the real projective plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample

/-- A space locally modelled on a locally arc-connected space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_chartedSpace (H X : Type*) [TopologicalSpace H]
    [TopologicalSpace X] [ChartedSpace H X] [LocallyInjectivelyPathConnectedSpace H] :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let e := chartAt H x
  let : LocallyInjectivelyPathConnectedSpace e.symm.source
      := locallyInjectivelyPathConnectedSpace_open e.symm.open_source
  let u : e.target := ⟨e x, e.map_source (mem_chart_source H x)⟩
  have he : e.symm.source.domRestrict e.symm u = x := e.left_inv (mem_chart_source H x)
  exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image
    e.symm.isOpenEmbedding_restrict u hU (he ▸ hx)

local notation "E" => EuclideanSpace ℝ (Fin 3)
local notation "S²" => sphere (0 : E) 1

/-- The stereographic charts give arc-connected open neighbourhoods on the sphere. -/
theorem Sphere.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace S² := by
  let := locallyInjectivelyPathConnectedSpace_of_normedSpace (F := EuclideanSpace ℝ (Fin 2))
  exact locallyInjectivelyPathConnectedSpace_of_chartedSpace (EuclideanSpace ℝ (Fin 2)) _

namespace RealProjectivePlane

/-- The antipodal quotient map carries open sets of the sphere to open sets. -/
theorem isOpenMap_ofSphere : IsOpenMap ofSphere := by
  have := t2Space
  have hq := (continuous_ofSphere.isClosedMap).isQuotientMap continuous_ofSphere surjective_ofSphere
  intro U hU
  apply hq.isOpen_preimage.mp
  have he : ofSphere ⁻¹' (ofSphere '' U) = U ∪ (fun x : S² ↦ -x) ⁻¹' U := by
    ext x
    constructor
    · rintro ⟨y, hy, he⟩
      rcases (ofSphere_eq_iff _ _).mp he with h | h
      · exact Or.inl (h ▸ hy)
      · exact Or.inr (show -x ∈ U from (Subtype.ext h : y = -x) ▸ hy)
    · rintro (hx | hx)
      · exact ⟨x, hx, rfl⟩
      · exact ⟨-x, hx, (ofSphere_eq_iff _ _).mpr (Or.inr rfl)⟩
  rw [he]
  exact hU.union (hU.preimage continuous_neg)

/-- The quotient by antipodal identification is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RealProjectivePlane := by
  let := Sphere.locallyInjectivelyPathConnectedSpace
  refine ⟨fun z U hU hz ↦ ?_⟩
  obtain ⟨x, rfl⟩ := surjective_ofSphere z
  have hx : x ≠ -x := by
    intro h
    have h' : (x : E) = -(x : E) := congrArg Subtype.val h
    have hz : (2 : ℝ) • (x : E) = 0 := by
      rw [two_smul]
      exact eq_neg_iff_add_eq_zero.mp h'
    exact sphere_ne_zero x ((smul_eq_zero.mp hz).resolve_left two_ne_zero)
  obtain ⟨A, B, hA, hB, hAx, hBx, hd⟩ := t2_separation hx
  let W := (A ∩ (fun y : S² ↦ -y) ⁻¹' B) ∩ ofSphere ⁻¹' U
  have hW : IsOpen W :=
    (hA.inter (hB.preimage continuous_neg)).inter (hU.preimage continuous_ofSphere)
  obtain ⟨V, hV, hxV, hVW, hAV⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x W hW ⟨⟨hAx,
      hBx⟩, hz⟩
  refine ⟨ofSphere '' V, isOpenMap_ofSphere _ hV, mem_image_of_mem _ hxV,
    image_subset_iff.mpr (fun _ h ↦ (hVW h).2), ?_⟩
  apply injectivelyPathConnectedSpace_image_of_continuousOn continuous_ofSphere.continuousOn _ hAV
  intro y hy u hu he
  rcases (ofSphere_eq_iff _ _).mp he with h | h
  · exact h
  · have hneg : y = -u := Subtype.ext h
    exact (Set.disjoint_left.mp hd (hVW hy).1.1 (hneg ▸ (hVW hu).1.2)).elim

end RealProjectivePlane

end TopologyByExample

end

end _Consolidated_020
