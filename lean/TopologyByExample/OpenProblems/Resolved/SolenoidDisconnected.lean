/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidRules
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# The tuple group is hereditarily disconnected

At torsion labels all projected rotations are confined to finite sets,
so connected subsets have fixed values there. On each marker cell
the torsion labels determine the continuous character by density.
Rational evaluations of rotations are then constant by the same
finite-set argument.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

private theorem dense_torsion : Dense {p : P | ∃ n : ℕ, 0 < n ∧ n • p = 0} := by
  classical
  let e : ℚ → T := fun q ↦ ev q (path 1)
  have hd : DenseRange e := by
    have hr : Surjective (fun x : ℝ ↦ (x : T)) := QuotientAddGroup.mk_surjective
    have he : e = (fun x : ℝ ↦ (x : T)) ∘ ((↑) : ℚ → ℝ) := by
      funext q
      change (↑((q : ℝ) * 1) : T) = (↑(q : ℝ) : T)
      rw [mul_one]
    rw [he]
    exact hr.denseRange.comp Rat.denseRange_cast (AddCircle.continuous_mk' _)
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hU x hx
  have h : ∀ i, ∃ q, i ∈ F → e q ∈ u i := by
    intro i
    by_cases hi : i ∈ F
    · obtain ⟨q, hq⟩ := hd.exists_mem_open (hu i hi).1 ⟨_, (hu i hi).2⟩
      exact ⟨q, fun _ ↦ hq⟩
    · exact ⟨0, fun hi' ↦ (hi hi').elim⟩
  choose q hq using h
  let p : P := fun i ↦ if i ∈ F then e (q i) else 0
  let n := ∏ i ∈ F, (q i).den
  refine ⟨p, hsub (fun i hi ↦ ?_), n, Finset.prod_pos (fun i _ ↦ (q i).den_pos), ?_⟩
  · change i ∈ F at hi
    simpa [p, hi] using hq i hi
  · funext i
    rw [Pi.smul_apply, Pi.zero_apply]
    by_cases hi : i ∈ F
    · have he : (q i).den • e (q i) = 0 := by
        rw [show e (q i) = ev (q i) (path 1) from rfl, ev_den, ev_path_one, smul_zero]
      obtain ⟨k, hk⟩ : (q i).den ∣ n := Finset.dvd_prod_of_mem _ hi
      rw [hk, mul_comm, mul_smul]
      simp [p, hi, he]
    · simp [p, hi]

private theorem obs_eq_of_torsion {C : Set H} (hC : IsPreconnected C)
    {x y : H} (hx : x ∈ C) (hy : y ∈ C) (j : J) {n : ℕ}
    (hn : 0 < n) (ht : n • j.label = 0) : ev 1 (obs x j).a = ev 1 (obs y j).a := by
  let f : H → T := fun z ↦ ev 1 (obs z j).a
  have hf : Continuous f := (ev_cont 1).comp
    (cont_a.comp ((continuous_apply j).comp obs_emb.continuous))
  have h (z : H) : n • f z = 0 := by
    obtain ⟨B, _, hB⟩ := obs_mem z
    obtain ⟨_, g, _, hg⟩ := hB j.mark
    change n • ev 1 (obs z j).a = 0
    rw [(hg j (eqOn_refl _ _)).2, ← map_nsmul, ht, map_zero]
  exact (AddCircle.finite_torsion 1 hn).countable.isTotallyDisconnected _
    (image_subset_iff.mpr fun z _ ↦ h z) (hC.image f hf.continuousOn)
    (mem_image_of_mem f hx) (mem_image_of_mem f hy)

private theorem projected_eq {C : Set H} (hC : IsPreconnected C)
    {x y : H} (hx : x ∈ C) (hy : y ∈ C) (i : J) :
    ev 1 (obs x i).a = ev 1 (obs y i).a := by
  obtain ⟨B, hB, h⟩ := obs_mem x
  obtain ⟨D, hD, k⟩ := obs_mem y
  obtain ⟨_, f, hf, hr⟩ := h i.mark
  obtain ⟨_, g, hg, hs⟩ := k i.mark
  have he : {p : P | ∃ n : ℕ, 0 < n ∧ n • p = 0} ⊆ {p | f p = g p} := by
    rintro p ⟨n, hn, hp⟩
    obtain ⟨j, hj, rfl⟩ := all_labels (hB.union hD) i.mark p
    change f j.label = g j.label
    rw [← (hr j (hj.mono subset_union_left)).2, ← (hs j (hj.mono subset_union_right)).2]
    exact obs_eq_of_torsion hC hx hy j hn hp
  rw [(hr i (eqOn_refl _ _)).2, (hs i (eqOn_refl _ _)).2]
  exact closure_minimal he (isClosed_eq hf hg) (dense_torsion i.label)

/-- Every connected subset of the tuple group is a singleton or empty. -/
theorem disconnected : TotallyDisconnectedSpace H where
  isTotallyDisconnected_univ C _ hC x hx y hy := by
    apply obs_emb.injective
    funext i
    let v : H → W := fun z ↦ obs z i
    have hv : Continuous v := (continuous_apply i).comp obs_emb.continuous
    have hs : (v x).s = (v y).s :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        (hC.image _ (cont_s.comp hv).continuousOn)
        (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    have ha : (v x).a = (v y).a := by
      apply Subtype.ext
      funext q
      let f : H → T := fun z ↦ ev q (v z).a - ev q (v y).a
      have hf : Continuous f :=
        ((ev_cont q).comp (cont_a.comp hv)).sub continuous_const
      have h (z : H) (hz : z ∈ C) : q.den • f z = 0 := by
        have he : ev 1 (v z).a = ev 1 (v y).a := projected_eq hC hz hy i
        simp only [f, smul_sub, ev_den, he, sub_self]
      have he : f x = f y := (AddCircle.finite_torsion 1 q.den_pos).countable.isTotallyDisconnected
        _ (image_subset_iff.mpr h) (hC.image f hf.continuousOn)
        (mem_image_of_mem f hx) (mem_image_of_mem f hy)
      exact sub_eq_zero.mp (he.trans (sub_self _))
    exact W.mk.injEq .. |>.mpr ⟨ha, hs⟩

end TopologyByExample.OpenProblems.Resolved.Solenoid
