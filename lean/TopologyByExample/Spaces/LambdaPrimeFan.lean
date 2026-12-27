/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrongFrechetUrysohn
public import TopologyByExample.Theorems.Consolidated.TbeOp0149
import Mathlib.Topology.Sequences

/-!
# A countable fan built from a λ′-set in Cantor space

A point of the fan away from its apex codes a ball in Cantor space.
Sequences of balls with radii tending to zero and eventually missing
each point of a λ′-set determine the neighbourhoods at the apex.
A diagonal choice is possible because countably many closed sets cover
the λ′-set away from the countable set of limiting centres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology TopologicalSpace Metric

namespace TopologyByExample.LambdaPrimeFan

open OpenProblems.Solutions.TbeOp0149

/-- A compatible metric used to label the isolated points. -/
@[instance_reducible] def metric : MetricSpace Cantor := metrizableSpaceMetric Cantor

attribute [local instance] metric

/-- Apart from the apex, a point specifies a centre and a radius. -/
inductive Point (H : Set Cantor)
  | apex
  | ballCode (m k : ℕ)

open Point

variable {H : Set Cantor}

instance : Nonempty (Point H) := ⟨apex⟩

instance : Nontrivial (Point H) := ⟨apex, ballCode 0 0, by simp⟩

instance : Countable (Point H) := by
  let f : Point H → Option (ℕ × ℕ)
    | apex => none
    | ballCode i j => some (i, j)
  have hf : Injective f := by
    intro a b h
    cases a <;> cases b <;> simp_all [f]
  exact hf.countable

/-- The apex codes the empty ball. -/
def radius : Point H → ℝ
  | apex => 0
  | ballCode _ k => 1 / (k + 1 : ℝ)

/-- The chosen centre of a coded ball. -/
def centre : Point H → Cantor
  | apex => denseSeq Cantor 0
  | ballCode m _ => denseSeq Cantor m

/-- The ball coded by a point. -/
def cell (x : Point H) : Set Cantor := ball (centre x) (radius x)

/-- The two conditions imposed on a sequence for the neighbourhood test. -/
def Admissible (u : ℕ → Point H) : Prop :=
  (∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, radius (u n) < ε) ∧
    ∀ y ∈ H, ∀ᶠ n in atTop, y ∉ cell (u n)

instance : TopologicalSpace (Point H) where
  IsOpen U := apex ∈ U → ∀ u, Admissible u → ∀ᶠ n in atTop, u n ∈ U
  isOpen_univ := fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hu hv h u ha := (hu h.1 u ha).and (hv h.2 u ha)
  isOpen_sUnion _ h := by
    rintro ⟨V, hv, hx⟩ u ha
    exact ((h V hv) hx u ha).mono fun n hn ↦ mem_sUnion_of_mem hn hv

/-- An admissible sequence tends to the apex by construction. -/
theorem Admissible.tendsto {u : ℕ → Point H} (h : Admissible u) :
    Tendsto u atTop (𝓝 apex) :=
  tendsto_nhds.mpr fun _ ho hm ↦ ho hm _ h

/-- Subsequencing preserves both tests. -/
theorem Admissible.comp {u : ℕ → Point H} (h : Admissible u) {a : ℕ → ℕ}
    (ha : Tendsto a atTop atTop) : Admissible (u ∘ a) :=
  ⟨fun ε hε ↦ ha.eventually (h.1 ε hε), fun y hy ↦ ha.eventually (h.2 y hy)⟩

/-- The closure test at the apex gives an admissible sequence in the given set. -/
theorem exists_admissible {A : Set (Point H)} (h : apex ∈ closure A) :
    ∃ u : ℕ → Point H, Admissible u ∧ ∀ n, u n ∈ A := by
  by_cases ha : apex ∈ A
  · refine ⟨fun _ ↦ apex, ⟨fun _ hε ↦ Eventually.of_forall fun _ ↦ hε,
      fun y _ ↦ Eventually.of_forall fun _ ↦ ?_⟩, fun _ ↦ ha⟩
    exact fun hm ↦ dist_nonneg.not_gt (mem_ball.mp hm)
  by_contra hn
  have ho : IsOpen Aᶜ := by
    intro _ u hu
    by_contra hf
    have hf' : ∃ᶠ n in atTop, u n ∈ A := hf
    obtain ⟨a, h₁, h₂⟩ := frequently_iff_seq_forall.mp hf'
    exact hn ⟨u ∘ a, hu.comp h₁, h₂⟩
  exact ha ((isOpen_compl_iff.mp ho).closure_eq ▸ h)

private theorem convergent_centres {A : Set (Point H)} (h : apex ∈ closure A) :
    ∃ (u : ℕ → Point H) (b : Cantor), Admissible u ∧
      (∀ n, u n ∈ A) ∧ Tendsto (centre ∘ u) atTop (𝓝 b) := by
  obtain ⟨u, hu, ha⟩ := exists_admissible h
  obtain ⟨b, a, hm, hb⟩ := CompactSpace.tendsto_subseq (centre ∘ u)
  exact ⟨u ∘ a, b, hu.comp hm.tendsto_atTop, fun n ↦ ha _, hb⟩

/-- Small balls whose centres tend to b eventually avoid a closed set missing b. -/
theorem avoid_closed {u : ℕ → Point H} {b : Cantor}
    (hr : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, radius (u n) < ε)
    (hb : Tendsto (centre ∘ u) atTop (𝓝 b)) {K : Set Cantor}
    (hc : IsClosed K) (hn : b ∉ K) :
    ∀ᶠ n in atTop, ∀ y ∈ K, y ∉ cell (u n) := by
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (hc.isOpen_compl.mem_nhds hn)
  filter_upwards [hr _ (half_pos hε), hb.eventually (ball_mem_nhds _ (half_pos hε))]
    with n hrn hbn
  intro y hy hm
  have h₁ := (mem_ball.mp hm).trans hrn
  have h₂ : dist (centre (u n)) b < ε / 2 := mem_ball.mp hbn
  exact he (mem_ball.mpr ((dist_triangle _ _ _).trans_lt
    ((add_lt_add h₁ h₂).trans_eq (add_halves ε)))) hy

private theorem shrink (r : ℕ → ℝ) (hr : ∀ n, r n < 1 / ((n : ℝ) + 1)) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, r n < ε := by
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  filter_upwards [eventually_ge_atTop n] with m hm
  exact (hr m).trans_le ((one_div_le_one_div_of_le (by positivity)
    (add_le_add_left (Nat.cast_le.mpr hm) 1)).trans hn.le)

end TopologyByExample.LambdaPrimeFan
