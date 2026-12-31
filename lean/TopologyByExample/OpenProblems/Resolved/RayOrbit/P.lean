/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemainderPoints
public import TopologyByExample.Spaces.TinyBundle006
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# P-points lifted to a remainder

Take the limit along a P-ultrafilter of a closed discrete sequence
in a locally compact normal space. After passing to a member of the
ultrafilter, every prescribed neighbourhood contains a tail of the
sequence. Thicken each term inside the first finitely many prescribed
neighbourhoods that contain it. Compact neighbourhoods keep the
exceptional terms out of the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.RayOrbit

open Set Filter Topology

open SetTheory

/-- The part of the Čech–Stone compactification outside the image of the space. -/
abbrev Rest (X : Type) [TopologicalSpace X] :=
  {p : StoneCech X // p ∉ range (stoneCechUnit : X → StoneCech X)}

variable {X : Type} [TopologicalSpace X]

/-- Every countable intersection of neighbourhoods of this point is a neighbourhood. -/
def AtP (x : X) := ∀ W : ℕ → Set X, (∀ i, W i ∈ 𝓝 x) → (⋂ i, W i) ∈ 𝓝 x

theorem lifted_p [T2Space X] [NormalSpace X] [LocallyCompactSpace X] {U : Ultrafilter ℕ}
    (hu : IsPPointUltrafilter U) (d : ℕ → X) (hc : ∀ A, IsClosed (d '' A))
    (p : Rest X) (hp : Tendsto (stoneCechUnit ∘ d) (U : Filter ℕ) (𝓝 p.val)) :
    AtP p := by
  intro W hw
  have hf (i) : ∃ F ∈ 𝓝 p.val, IsClosed F ∧
      (Subtype.val : Rest X → StoneCech X) ⁻¹' F ⊆ W i := by
    have h := hw i
    rw [nhds_subtype_eq_comap] at h
    obtain ⟨V, hv, ht⟩ := mem_comap.mp h
    obtain ⟨F, hF, hF', hs⟩ := exists_mem_nhds_isClosed_subset hv
    exact ⟨F, hF, hF', (preimage_mono hs).trans ht⟩
  choose F hF hF' hFW using hf
  let A (i) := (stoneCechUnit ∘ d) ⁻¹' interior (F i)
  have ha (i) : A i ∈ U := hp (interior_mem_nhds.mpr (hF i))
  obtain ⟨B, hb, hba⟩ := RemainderPoints.exists_almost_subset hu A ha
  choose K hK hK' using fun n ↦ exists_compact_mem_nhds (d n)
  let J (n : ℕ) := {i | i ≤ n ∧ n ∈ A i}
  let V (n) := K n ∩ ⋂ i ∈ J n, stoneCechUnit ⁻¹' F i
  let D := ⋃ n ∈ B, V n
  have hd : d '' B ⊆ interior D := by
    rintro _ ⟨n, hn, rfl⟩
    apply mem_interior_iff_mem_nhds.mpr
    refine mem_of_superset (show V n ∈ 𝓝 (d n) from ?_) fun _ h ↦
      mem_iUnion₂.mpr ⟨n, hn, h⟩
    have hj : (J n).Finite := (finite_Iic n).subset fun _ h ↦ h.1
    exact inter_mem (hK' n) ((biInter_mem hj).mpr fun i hi ↦
      continuous_stoneCechUnit.continuousAt (mem_interior_iff_mem_nhds.mp hi.2))
  let E := (interior D)ᶜ
  have h₀ : p.val ∈ closure (stoneCechUnit '' (d '' B)) :=
    mem_closure_of_tendsto hp (show ∀ᶠ n in U, stoneCechUnit (d n) ∈ _ from
      (show ∀ᶠ n in U, n ∈ B from hb).mono fun n h ↦ ⟨_, ⟨n, h, rfl⟩, rfl⟩)
  have hn : p.val ∉ closure (stoneCechUnit '' E) :=
    disjoint_left.mp (disjoint_stoneCech_hulls (hc B) isOpen_interior.isClosed_compl
      (disjoint_compl_right.mono_left hd)) h₀
  have ho : IsOpen {q : Rest X | q.val ∉ closure (stoneCechUnit '' E)} :=
    isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  refine mem_of_superset (ho.mem_nhds hn) fun q hq ↦ mem_iInter.mpr fun i ↦ ?_
  have hq' : q.val ∈ closure (stoneCechUnit '' D) := by
    have h : q.val ∈ closure (stoneCechUnit '' D) ∪ closure (stoneCechUnit '' E) := by
      rw [← closure_union, ← image_union]
      apply closure_mono (s := range stoneCechUnit) _ (denseRange_stoneCechUnit q.val)
      rintro _ ⟨x, rfl⟩
      exact ⟨x, (Classical.em (x ∈ interior D)).imp (fun h ↦ interior_subset h) id, rfl⟩
    exact h.resolve_right hq
  let L := ⋃ n ∈ (B \ A i) ∪ Iio i, K n
  have hl : IsCompact L := ((hba i).union (finite_Iio i)).isCompact_biUnion fun n _ ↦ hK n
  have hs : stoneCechUnit '' D ⊆ F i ∪ stoneCechUnit '' L := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn, h₁, h₂⟩ := mem_iUnion₂.mp hx
    by_cases h : i ∈ J n
    · exact Or.inl (mem_iInter₂.mp h₂ i h)
    · have hn' : n ∈ (B \ A i) ∪ Iio i := by
        rcases le_or_gt i n with hh | hh
        · exact Or.inl ⟨hn, fun ha ↦ h ⟨hh, ha⟩⟩
        · exact Or.inr hh
      exact Or.inr ⟨x, mem_iUnion₂.mpr ⟨n, hn', h₁⟩, rfl⟩
  have hh := closure_minimal hs
    ((hF' i).union (hl.image continuous_stoneCechUnit).isClosed) hq'
  exact hFW i (hh.resolve_right fun h ↦ q.prop (image_subset_range _ _ h))

/-- A P-point with a nonsingleton orbit has a disconnected orbit. -/
theorem disconnected_orbit [T35Space X] {p : X} (hp : AtP p) (h : X ≃ₜ X)
    (hne : p ≠ h p) : ¬ IsConnected {q | ∃ k : X ≃ₜ X, k p = q} := by
  intro hc
  let S := {q | ∃ k : X ≃ₜ X, k p = q}
  have : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hc.isPreconnected
  obtain ⟨f, hf, hne'⟩ := separatesPoints_continuous_of_t35Space_Icc hne
  have hfc : Continuous f := hf
  have hl : IsLocallyConstant (fun q : S ↦ f q.val) := by
    apply (IsLocallyConstant.iff_eventually_eq _).mpr
    intro q
    obtain ⟨k, hk⟩ := q.prop
    let W (n : ℕ) := (f ∘ k) ⁻¹' Metric.ball (f q.val) (1 / ((n : ℝ) + 1))
    have hw (n) : W n ∈ 𝓝 p := (hfc.comp k.continuous).continuousAt
      (show Metric.ball (f q.val) (1 / ((n : ℝ) + 1)) ∈ 𝓝 ((f ∘ k) p) by
        rw [Function.comp_apply, hk]
        exact Metric.ball_mem_nhds _ (by positivity))
    have hy : ∀ᶠ y in 𝓝 q, k.symm y.val ∈ ⋂ n, W n :=
      (k.symm.continuous.comp continuous_subtypeVal).continuousAt
        (by change _ ∈ 𝓝 (k.symm q.val); rw [← hk, k.symm_apply_apply]; exact hp W hw)
    filter_upwards [hy] with y hy
    apply eq_of_forall_dist_le
    intro ε he
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
    have h : dist (f (k (k.symm y.val))) (f q.val) < 1 / ((n : ℝ) + 1) :=
      Metric.mem_ball.mp (mem_iInter.mp hy n)
    rw [k.apply_symm_apply] at h
    exact (h.trans hn).le
  exact hne' (hl.apply_eq_of_preconnectedSpace ⟨p, Homeomorph.refl _, rfl⟩ ⟨h p, h, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.RayOrbit
