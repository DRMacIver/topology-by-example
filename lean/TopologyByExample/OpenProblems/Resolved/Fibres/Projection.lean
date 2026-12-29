/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Widths.Power
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Pseudocompactness from countable projections

Suppose an embedding into the product of a countably compact space and
a compact cube maps onto the first factor together with every countable
projection. An unbounded real function would give countably many finite
coordinate tests. Lift a cluster point on their union. All other coordinates
can be prescribed independently whenever a neighbourhood of the lift is
tested.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

variable {X Q J T : Type} [TopologicalSpace X] [TopologicalSpace Q] [TopologicalSpace T]

theorem test {e : X → Q × (J → T)} (he : IsInducing e) {x : X} {A : Set X}
    (ha : A ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 (e x).1, ∃ I : Set J, I.Finite ∧ ∃ W : J → Set T,
      (∀ j, W j ∈ 𝓝 ((e x).2 j)) ∧
      ∀ y, (e y).1 ∈ V → (∀ j ∈ I, (e y).2 j ∈ W j) → y ∈ A := by
  rw [he.nhds_eq_comap] at ha
  obtain ⟨B, hB, he'⟩ := Filter.mem_comap.mp ha
  obtain ⟨V, hv, U, hu, hsub⟩ := mem_nhds_prod_iff.mp hB
  rw [nhds_pi] at hu
  obtain ⟨I, hI, W, hw, hW⟩ := Filter.mem_pi.mp hu
  exact ⟨V, hv, I, hI, W, hw, fun y hy h ↦ he' (hsub ⟨hy, hW h⟩)⟩

theorem restriction {e : X → Q × (J → T)} (he : IsInducing e) {x : X} {A : Set X}
    (ha : A ∈ 𝓝 x) :
    ∃ I : Set J, I.Finite ∧
      ∀ y, (e y).1 = (e x).1 → (∀ j ∈ I, (e y).2 j = (e x).2 j) → y ∈ A := by
  obtain ⟨V, hv, I, hI, W, hw, h⟩ := test he ha
  exact ⟨I, hI, fun y hy hj ↦ h y (hy.symm ▸ mem_of_mem_nhds hv)
    fun j hji ↦ (hj j hji).symm ▸ mem_of_mem_nhds (hw j)⟩

theorem projection [CountablyCompactSpace Q] [CompactSpace T] [Nonempty T]
    {e : X → Q × (J → T)} (he : IsInducing e)
    (hs : ∀ q : Q, ∀ S : Set J, S.Countable → ∀ v : J → T,
      ∃ x, (e x).1 = q ∧ ∀ j ∈ S, (e x).2 j = v j) : PseudocompactSpace X := by
  classical
  suffices h : ∀ f : C(X, ℝ), BddAbove (range f) by
    refine ⟨fun f ↦ ⟨h f, ?_⟩⟩
    obtain ⟨M, hM⟩ := h (-f)
    exact ⟨-M, forall_mem_range.mpr fun x ↦ neg_le.mp (hM (mem_range_self x))⟩
  intro f
  by_contra h
  have hx (n : ℕ) : ∃ x, (n : ℝ) < f x := by
    by_contra! hn
    exact h ⟨n, forall_mem_range.mpr hn⟩
  choose x hx using hx
  choose I hI hi using fun n ↦ restriction he
    (show {y | (n : ℝ) < f y} ∈ 𝓝 (x n) from
      f.continuous.continuousAt (lt_mem_nhds (hx n)))
  let S := ⋃ n, I n
  have hS : S.Countable := countable_iUnion fun n ↦ (hI n).countable
  let r (n) := (e (x n)).1
  let u (n) := (e (x n)).2
  obtain ⟨q, -, hq⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace Q)) r
      (.of_forall fun _ ↦ mem_univ _)
  obtain ⟨p, hp, hr⟩ := mapClusterPt_iff_ultrafilter.mp hq
  let v := lim (p.map u : Filter (J → T))
  have hv : Tendsto u p (𝓝 v) := (p.map u).le_nhds_lim
  obtain ⟨y, hy, heq⟩ := hs q S hS v
  obtain ⟨m, hm⟩ := exists_nat_gt (f y)
  obtain ⟨V, hV, L, hL, W, hW, htest⟩ := test he
    (show {z | f z < (m : ℝ)} ∈ 𝓝 y from f.continuous.continuousAt (gt_mem_nhds hm))
  let w (n) := S.piecewise (u n) (e y).2
  have hw : ∀ᶠ n in (p : Filter ℕ), ∀ j ∈ L, w n j ∈ W j := by
    refine (Filter.eventually_all_finite hL).mpr fun j _ ↦ ?_
    by_cases hj : j ∈ S
    · have ht : W j ∈ 𝓝 (v j) := (heq j hj) ▸ hW j
      filter_upwards [(tendsto_pi_nhds.mp hv j).eventually ht] with n hn
      rw [show w n j = u n j from piecewise_eq_of_mem _ _ _ hj]
      exact hn
    exact .of_forall fun n ↦ by
      rw [show w n j = (e y).2 j from piecewise_eq_of_notMem _ _ _ hj]
      exact mem_of_mem_nhds (hW j)
  obtain ⟨n, hn, hv', hw'⟩ := (((eventually_ge_atTop m).filter_mono hp).and
    ((hr.eventually (hy ▸ hV)).and hw)).exists
  obtain ⟨z, hz, hz'⟩ := hs (r n) (S ∪ L) (hS.union hL.countable) (w n)
  have hlo : (n : ℝ) < f z := hi n z hz fun j hj ↦ by
    rw [hz' j (.inl (mem_iUnion.mpr ⟨n, hj⟩))]
    exact piecewise_eq_of_mem _ _ _ (mem_iUnion.mpr ⟨n, hj⟩)
  have hhi : f z < (m : ℝ) := htest z (hz.symm ▸ hv') fun j hj ↦ by
    rw [hz' j (.inr hj)]
    exact hw' j hj
  exact (not_lt_of_ge (Nat.cast_le.mpr hn : (m : ℝ) ≤ n)) (hlo.trans hhi)

end TopologyByExample.OpenProblems.Resolved.Fibres
