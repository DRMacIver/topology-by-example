/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Topology.Algebra.MetricSpace.Lipschitz
import Mathlib.Topology.Algebra.Module.ModuleTopology
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Tactic.TypeStar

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
