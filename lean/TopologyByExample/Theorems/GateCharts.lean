/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateTests
public import TopologyByExample.Theorems.GateLabels
public import TopologyByExample.Theorems.GateMesh

/-!
# Exact witnesses for grid tests

Use neighbourhoods preserving strict comparisons with the threshold
and avoiding every boundary face missing the centre. If a test varies
on a grid cube contained in such a neighbourhood, the value at the
centre is exactly at threshold. Thus all the tests on a single cube
give information at a common crossing, even if it lies outside the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset Filter Topology
open scoped NNReal unitInterval

noncomputable section

namespace TopologyByExample.Gate.Labels

open CubicalParity

/-- Threshold test used at the vertices. -/
def flag (x : ℝ) : ZMod 2 := if 1/2 ≤ x then 1 else 0

/-- A flag read at the second value gives the corresponding weak
inequality at the first. -/
def reflects (x y : ℝ) : Prop :=
  (flag y ≠ 0 → 1/2 ≤ x) ∧ (flag y ≠ 1 → x ≤ 1/2)

variable {L : Labels} {M N n : ℕ} {w : Parameters × I}

private theorem eventually_reflects {f : Parameters × I → ℝ} (h : ContinuousAt f w) :
    ∀ᶠ v in 𝓝 w, reflects (f w) (f v) := by
  rcases lt_trichotomy (f w) (1/2) with hl | he | hg
  · filter_upwards [h.eventually (gt_mem_nhds hl)] with v hv
    exact ⟨fun hn ↦ (hn (ite_eq_right (not_le.mpr hv))).elim, fun _ ↦ hl.le⟩
  · exact Eventually.of_forall fun _ ↦ ⟨fun _ ↦ he.ge, fun _ ↦ he.le⟩
  · filter_upwards [h.eventually (lt_mem_nhds hg)] with v hv
    exact ⟨fun _ ↦ hg.le, fun hn ↦ (hn (ite_eq_left (le_of_lt hv))).elim⟩

private theorem eventually_face (i : ℕ) (c : ℝ≥0) :
    ∀ᶠ v in 𝓝 w, v.1 i = c → w.1 i = c := by
  by_cases he : w.1 i = c
  · exact Eventually.of_forall fun _ _ ↦ he
  · have h : Continuous (fun v : Parameters × I ↦ v.1 i) :=
      (continuous_apply _).comp continuous_fst
    filter_upwards [h.continuousAt.eventually (isOpen_ne.mem_nhds he)] with v hv
    exact fun hn ↦ (hv hn).elim

/-- The level, labels and boundary faces read at a sampled point `v`
are reflected in the prescribed point `w`. -/
structure Chart (L : Labels) (M N : ℕ) (w v : Parameters × I) : Prop where
  level : reflects (L.z w) (L.z v)
  labels : L.z w = 1/2 → ∀ i < M, reflects (L.p i w) (L.p i v)
  lower : ∀ i ≤ M, v.1 i = 0 → w.1 i = 0
  upper : ∀ i ≤ M, v.1 i = N → w.1 i = N

private theorem chart_nhds (L : Labels) (M N : ℕ) (w : Parameters × I) :
    {v | L.Chart M N w v} ∈ 𝓝 w := by
  have hl : ∀ᶠ v in 𝓝 w, L.z w = 1/2 → ∀ i < M, reflects (L.p i w) (L.p i v) := by
    by_cases hz : L.z w = 1/2
    · have hh : ∀ᶠ v in 𝓝 w, ∀ i : Fin M, reflects (L.p i w) (L.p i v) :=
        eventually_all.mpr fun i ↦ eventually_reflects (L.localCont w hz i)
      exact hh.mono fun _ h _ i hi ↦ h ⟨i, hi⟩
    · exact Eventually.of_forall fun _ h ↦ (hz h).elim
  have hf (c : ℝ≥0) : ∀ᶠ v in 𝓝 w, ∀ i ≤ M, v.1 i = c → w.1 i = c := by
    have hh : ∀ᶠ v in 𝓝 w, ∀ i : Fin (M + 1), v.1 i = c → w.1 i = c :=
      eventually_all.mpr fun i ↦ eventually_face i c
    exact hh.mono fun _ h i hi ↦ h ⟨i, Nat.lt_succ_of_le hi⟩
  filter_upwards [eventually_reflects (L.cont.continuousAt (x := w)), hl, hf 0, hf N]
    with v hv hL h0 hN
  exact ⟨hv, hL, h0, hN⟩

/-- Vertex tests on the mesh `1/n` of the first `M` label parameters. -/
def tests (L : Labels) (M n : ℕ) : Tests where
  level x := flag (L.z (Mesh.sample M n x))
  flag i x := flag (L.p i (Mesh.sample M n x))

/-- A grid whose unit cubes each lie in one of the reflecting neighbourhoods. -/
structure Adapted (L : Labels) (M N n : ℕ) : Prop where
  pos : 0 < n
  point : ∀ x : Vertex, (∀ i, x i ≤ N * n) →
    ∃ w, (∀ i, w.1 i ≤ (N : ℝ≥0)) ∧ ∀ v : Vertex,
      (∀ i, x i ≤ v i ∧ v i ≤ x i + 1) → L.Chart M N w (Mesh.sample M n v)

/-- A sufficiently fine grid reflects the prescribed comparisons and faces. -/
theorem adapted (L : Labels) (M N : ℕ) : ∃ n, L.Adapted M N n := by
  obtain ⟨n, hn, h⟩ := Mesh.refine M N _ (L.chart_nhds M N)
  exact ⟨n, hn, h⟩

/-- Exact inequalities read at one common crossing from the tests in a cube. -/
structure Reading (L : Labels) (M N n : ℕ) (x : Vertex) (D : Finset ℕ)
    (w : Parameters × I) : Prop where
  level : L.z w = 1/2
  bound : ∀ i, w.1 i ≤ N
  on : ∀ i < M, VariesFrom ((L.tests M n).flag i) x D 0 → 1/2 ≤ L.p i w
  off : ∀ i < M, VariesFrom ((L.tests M n).flag i) x D 1 → L.p i w ≤ 1/2
  low : ∀ i < M, x i = 0 → w.1 (i + 1) = 0
  high : ∀ i < M, x i = N * n → w.1 (i + 1) = N
  base : x M = N * n → w.1 0 = N

private theorem divide_eq {a k n : ℕ} (hn : 0 < n) (he : a = k * n) :
    ((a : ℝ) / n).toNNReal = k := by
  rw [he, Nat.cast_mul, mul_div_cancel_right₀ _ (Nat.cast_ne_zero.mpr hn.ne')]
  simp

/-- Whenever the level test varies on an adapted cube, the label comparisons
from all its vertices hold weakly at a single crossing. -/
theorem Adapted.read (h : L.Adapted M N n) {x : Vertex} {D : Finset ℕ}
    (hx : ∀ i, x i ≤ N * n)
    (hc : ∀ c, VariesFrom (L.tests M n).level x D c) :
    ∃ w, L.Reading M N n x D w := by
  obtain ⟨w, hw, hchart⟩ := h.point x hx
  have hh (v : Vertex) (hv : InCube x D v) : L.Chart M N w (Mesh.sample M n v) := by
    refine hchart v fun i ↦ ⟨(hv i).1, (hv i).2.trans ?_⟩
    unfold top
    split <;> omega
  have hz : L.z w = 1/2 := by
    obtain ⟨v, hv, hne⟩ := hc 0
    obtain ⟨u, hu, hnu⟩ := hc 1
    exact le_antisymm ((hh u hu).level.2 hnu) ((hh v hv).level.1 hne)
  have ha := hchart x (fun i ↦ ⟨le_rfl, Nat.le_succ _⟩)
  refine ⟨w, hz, hw, ?_, ?_, ?_, ?_, ?_⟩
  · rintro i hi ⟨v, hv, he⟩
    exact ((hh v hv).labels hz i hi).1 he
  · rintro i hi ⟨v, hv, he⟩
    exact ((hh v hv).labels hz i hi).2 he
  · intro i hi he
    apply ha.lower (i + 1) hi
    simp [Mesh.label x hi, he]
  · intro i hi he
    exact ha.upper (i + 1) hi ((Mesh.label x hi).trans (divide_eq h.pos he))
  · intro he
    exact ha.upper 0 (Nat.zero_le _) ((Mesh.base ..).trans (divide_eq h.pos he))

/-- An adapted grid starts with the first label on the lower parameter face. -/
theorem tests_base {x : Vertex} (L : Labels) (n : ℕ) (he : x M = 0) :
    (L.tests M n).flag 0 x = 1 := by
  have hl := L.first (Mesh.sample M n x) (by simp [Mesh.base, he])
  simp only [tests, flag, hl]
  norm_num

/-- An adapted grid starts on the lower side of the time-separating level. -/
theorem tests_start {x : Vertex} (L : Labels) (n : ℕ) (he : x (M + 1) = 0) :
    (L.tests M n).level x = 0 := by
  have h : L.z (Mesh.sample M n x) = 0 := by
    rw [← Prod.eta (Mesh.sample M n x), Mesh.start he, L.start]
  simp only [tests, flag, h]
  norm_num

/-- The upper time face lies above the time-separating level. -/
theorem tests_finish {x : Vertex} (L : Labels) (hn : 0 < n) (hN : 0 < N)
    (he : x (M + 1) = N * n) : (L.tests M n).level x = 1 := by
  have h : L.z (Mesh.sample M n x) = 1 := by
    rw [← Prod.eta (Mesh.sample M n x), Mesh.finish hn hN he, L.finish]
  simp only [tests, flag, h]
  norm_num

end TopologyByExample.Gate.Labels
