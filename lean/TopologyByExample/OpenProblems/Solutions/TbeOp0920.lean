/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Solutions.TbeOp0920.CircleArc
public import TopologyByExample.OpenProblems.Solutions.TbeOp0920.Realization
import Mathlib.Tactic

/-!
# TBE-OP-0920: a metric simple closed curve whose semispan exceeds its span

We disprove `HoustonAndNadlerContinua.LelekSimpleClosedCurveSpanEqualsSemiSpan`, the question
attributed to Lelek (Houston Problem Book, Problem 201) whether every metric simple closed curve
`C` satisfies `σ(C) = σ₀(C)`, where the span `σ` uses connected relations with equal projections
and the semispan `σ₀` connected relations whose first projection lies in the second.

On the circle `ℝ / ℤ` the arc `K = {(red t, blue t)}` has second projection the whole circle,
first projection missing `0`, and is disjoint from its transpose (`CircleArc`).
`TbeOp0920.realize_relation` gives a compatible metric whose pairs at distance at least `r` are
exactly the pairs of `K` and their reversals, so `K` witnesses semispan at least `r`.
By `TbeOp0920.orientation_threshold` there is `δ < r` such that every connected relation at
distance at least `δ` misses `0` in one projection. A relation with equal projections then lies
over the arc obtained by cutting the circle at `0`, and an arc has span zero (`no_span_off_cut`).

The metric is not induced by an embedding in the plane; the formal statement and the catalogue
quantify over all compatible metrics. The question for planar curves with the Euclidean metric,
which the later literature on spans of simple closed curves studies, is not addressed here. The
printed problem was not read. Hoehn and Karassev, *Equivalent metrics and the spans of
graphs*, Colloq. Math. 114 (2009), Example 6.3, give the same strict inequality. Their
Theorem 3.2 also prescribes distances on closed relations.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0920

local notation "S" => AddCircle (1 : ℝ)

private theorem no_span_off_cut {Z : Set (S × S)} (hc : IsCompact Z) (hz : IsConnected Z)
    (heq : Prod.fst '' Z = Prod.snd '' Z) (hcut : ∀ p ∈ Z, p.1 ≠ 0 ∧ p.2 ≠ 0)
    (hd : ∀ p ∈ Z, p.1 ≠ p.2) : False := by
  let e := AddCircle.equivIco (1 : ℝ) 0
  let a (x : S) : ℝ := (e x).val
  have hi : Function.Injective a := fun _ _ h => e.injective (Subtype.ext h)
  have ha (x : S) (hx : x ≠ 0) : ContinuousAt a x :=
    continuousAt_subtypeVal.comp (AddCircle.continuousAt_equivIco 1 0 (by simpa using hx))
  have h₁ : ContinuousOn (fun p : S × S => a p.1) Z := fun p hp =>
    ((ha _ (hcut p hp).1).comp continuous_fst.continuousAt).continuousWithinAt
  have h₂ : ContinuousOn (fun p : S × S => a p.2) Z := fun p hp =>
    ((ha _ (hcut p hp).2).comp continuous_snd.continuousAt).continuousWithinAt
  have hne (p) (hp : p ∈ Z) : a p.1 - a p.2 ≠ 0 := sub_ne_zero.mpr (hi.ne (hd p hp))
  rcases hz.isPreconnected.mapsTo_Ioi_or_Iio (h₁.sub h₂) hne with hpos | hneg
  · obtain ⟨p, hp, hmax⟩ := hc.exists_isMaxOn hz.nonempty h₁
    have hmem : p.1 ∈ Prod.snd '' Z := heq ▸ mem_image_of_mem Prod.fst hp
    obtain ⟨q, hq, hqp⟩ := hmem
    have hs : 0 < a q.1 - a q.2 := hpos hq
    rw [hqp] at hs
    exact (hmax hq).not_gt (sub_pos.mp hs)
  · obtain ⟨p, hp, hmax⟩ := hc.exists_isMaxOn hz.nonempty h₂
    have hmem : p.2 ∈ Prod.fst '' Z := heq.symm ▸ mem_image_of_mem Prod.snd hp
    obtain ⟨q, hq, hqp⟩ := hmem
    have hs : a q.1 - a q.2 < 0 := hneg hq
    rw [hqp] at hs
    exact (hmax hq).not_gt (sub_neg.mp hs)

/-- Lelek's equality fails for the compatible metric defined by the directed arc in the torus. -/
theorem disproved : ¬ LelekSimpleClosedCurveSpanEqualsSemiSpan := by
  intro H
  let K := range (fun t : unitInterval => (red t, blue t))
  have hK := isCompact_range (continuous_red.prodMk continuous_blue)
  have hne : K.Nonempty := range_nonempty _
  have hdg : ∀ p ∈ K, p.1 ≠ p.2 := by rintro _ ⟨t, rfl⟩; exact red_ne_blue t
  have hrev : ∀ p ∈ K, p.swap ∉ K := by
    rintro _ ⟨s, rfl⟩ ⟨t, he⟩
    exact no_swap t s ⟨congrArg Prod.fst he, congrArg Prod.snd he⟩
  have hmiss : ∀ p ∈ K, p.1 ≠ 0 := by rintro _ ⟨t, rfl⟩; exact red_ne_zero t
  obtain ⟨Y, _, e, r, hr, he⟩ := realize_relation K hK hne hdg
  let g (p : S × S) := dist (e p.1) (e p.2)
  have hg : Continuous g := (e.continuous.comp continuous_fst).dist
    (e.continuous.comp continuous_snd)
  obtain ⟨δ, hδ, hδ', hone⟩ := orientation_threshold K hK 0 hmiss hrev g hg hr
    (fun p => (he p.1 p.2).mp)
  have hsemi : HasSemiSpanGe Y r := by
    let k (t : unitInterval) := (e (red t), e (blue t))
    have hc : IsConnected (range k) :=
      isConnected_range ((e.continuous.comp continuous_red).prodMk
        (e.continuous.comp continuous_blue))
    refine ⟨range k, hc, hc.nonempty, ?_, ?_⟩
    · rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
      obtain ⟨s, hs⟩ := surjective_blue (red t)
      exact ⟨k s, mem_range_self _, congrArg e hs⟩
    · rintro _ ⟨t, rfl⟩
      exact (he _ _).mpr (Or.inl (mem_range_self t))
  obtain ⟨R, hR, -, hRproj, hRdist⟩ := H Y
    ⟨e.symm.trans (AddCircle.homeomorphCircle one_ne_zero)⟩ r hr hsemi δ hδ hδ'
  let back (p : Y × Y) := (e.symm p.1, e.symm p.2)
  let Z := closure (back '' R)
  have hconn : IsConnected Z := (hR.image back
    ((e.symm.continuous.comp continuous_fst).prodMk
      (e.symm.continuous.comp continuous_snd)).continuousOn).closure
  have heq : Prod.fst '' Z = Prod.snd '' Z := by
    dsimp only [Z]
    rw [← isClosedMap_fst_of_compactSpace.closure_image_eq_of_continuous continuous_fst,
      ← isClosedMap_snd_of_compactSpace.closure_image_eq_of_continuous continuous_snd]
    congr 1
    calc
      _ = e.symm '' (Prod.fst '' R) := by simp [back, image_image]
      _ = e.symm '' (Prod.snd '' R) := by rw [hRproj]
      _ = _ := by simp [back, image_image]
  have hsep : Z ⊆ {p | δ ≤ g p} := by
    apply closure_minimal _ (isClosed_le continuous_const hg)
    rintro _ ⟨p, hp, rfl⟩
    simpa only [mem_ofPred_eq, back, g, e.apply_symm_apply] using hRdist p hp
  have hdiag (p) (hp : p ∈ Z) : p.1 ≠ p.2 := by
    intro he
    have hle := hsep hp
    change δ ≤ dist (e p.1) (e p.2) at hle
    rw [he, dist_self] at hle
    exact hδ.not_ge hle
  apply no_span_off_cut isClosed_closure.isCompact hconn heq _ hdiag
  rcases hone Z hconn.isPreconnected (fun _ hp => hsep hp) with h | h
  · intro p hp
    obtain ⟨q, hq, eq⟩ := heq.symm ▸ mem_image_of_mem Prod.snd hp
    exact ⟨h p hp, eq ▸ h q hq⟩
  · intro p hp
    obtain ⟨q, hq, eq⟩ := heq ▸ mem_image_of_mem Prod.fst hp
    exact ⟨eq ▸ h q hq, h p hp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0920
