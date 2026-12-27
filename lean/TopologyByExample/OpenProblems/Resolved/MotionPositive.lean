/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionNegative
public import TopologyByExample.OpenProblems.Resolved.MotionColor
import TopologyByExample.OpenProblems.Resolved.MotionTests
import TopologyByExample.OpenProblems.Resolved.ContactRigidMarked

/-!
# A discrete compact-open group of uncountably many periodic motions

The test sequence reads the image of the origin from each sufficiently late
translated observation. Copy this first colour by induction on the support rank.
The second colour marks the first successful test of each nonidentity element.
The shifts coding finite patterns are eventually unaffected by both changes.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.Resolved.ContactRigid
open TopologyByExample.OpenProblems.Resolved.TorsionAction
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {K : Type} [Field K]

open scoped Classical in
private noncomputable def copyColor (c : X K → Color) (T : X K → X K)
    (hT : ∀ x, T x = x ∨ rank (T x) < rank x) (x : X K) : Fin 3 :=
  if _h : T x = x then (c x).1 else copyColor c T hT (T x)
termination_by rank x
decreasing_by exact (hT x).resolve_left _h

public theorem marked (K : Type) [Field K] [Countable K] [Infinite K] :
    ∃ (c : X K → Color) (S : Set (X K)), Patterns c ∧
      (∀ U ∈ @nhds (X K) (coarse (action K) c) 0, (S \ U).Finite) ∧
      (∀ g : action K, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert 0 S, (c y).2 = 0) ∧
      ∀ g : action K, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2 := by
  classical
  obtain ⟨S, T, M, drop, stable, read, rare, safe, sees, late, init⟩ := tests K
  obtain ⟨b, hb, h0⟩ := patterns_exists K
  let c (x : X K) : Color :=
    (copyColor b T drop x, if x ∈ M then 2 else if T x = x then (b x).2 else 0)
  have lower (x : X K) : (c x).1 = (c (T x)).1 := by
    by_cases h : T x = x
    · rw [h]
    · change copyColor b T drop x = copyColor b T drop (T x)
      rw [copyColor, dite_eq_right h]
  refine ⟨c, S, ?_, ?_, ?_, ?_, ?_⟩
  · intro t f
    have st := (eventually_all_finset t).mpr fun x _ ↦ stable x
    refine ((hb t f).and_eventually st).mono fun n hn x hx ↦ ?_
    obtain ⟨ht, hm⟩ := hn.2 x hx
    rw [← hn.1 x hx]
    unfold c
    rw [copyColor, dite_eq_left ht, ite_eq_right hm, ite_eq_left ht]
  · let := coarse (action K) c
    intro U hU
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨t, ht⟩ := coarse_open.mp ho 0 hx
    refine (t.finite_toSet.biUnion fun g _ ↦ read g).subset ?_
    rintro x ⟨hs, hu⟩
    by_contra hn
    refine hu (hv (ht fun g hg _ ↦ ?_))
    have he : T (g • x) = g • (0 : X K) :=
      by_contra fun h ↦ hn (mem_biUnion hg ⟨hs, h⟩)
    rw [lower (g • x), he]
  · intro g
    refine ((rare g).union (late g)).subset ?_
    rintro x ⟨hs, hn⟩
    by_cases hm : g • x ∈ M
    · exact .inl ⟨hs, hm⟩
    refine .inr ⟨hs, fun h ↦ hn ?_⟩
    change (c (g • x)).2 = 0
    simp only [c, hm, ↓reduceIte, show T (g • x) ≠ g • x from h]
  · intro x hx
    have hm := safe x hx
    rcases hx with rfl | hx
    · simp [c, hm, h0]
    · simp [c, hm, init x hx]
  · intro g hg
    obtain ⟨x, hx, hm⟩ := sees g hg
    exact ⟨x, hx, by simp [c, hm]⟩

/-- TBE-OP-6314. The affine realization with a discrete compact-open group. -/
public theorem op6314 : HomeomorphismProfile00001111101100001101000 := by
  have : Countable F := countable_field
  obtain ⟨c, S, hp, conv, avoid, hs, detect⟩ := marked F
  have r := rich hp
  obtain ⟨t, ht, hconn, hc, he, hm, _, hk, hu, _⟩ :=
    decorated_rich r (separates two r) (of_two two) (0 : X F) S conv avoid
  obtain ⟨htwo, htor, hnc, hnm, hcnt, hslh, hcdh, hgrp⟩ :=
    properties (uncountable F) (fun _ _ ↦ faithful) two hm period hc he
  refine ⟨X F, t, htwo, htor, hnc, ht, hconn, hnm, hcnt, discrete_test hk hu ?_ ?_,
    free hc, hslh, hcdh, hgrp⟩
  · intro y hy
    change (c y).2 ≠ 2
    rw [hs y hy]
    decide
  intro e he' z
  obtain ⟨g, hg⟩ := he e
  by_cases h : g = 1
  · rw [hg, h, one_smul]
  obtain ⟨y, hy, h2⟩ := detect g h
  have hn : (c (e y)).2 ≠ 2 := he' (.inr hy)
  rw [hg] at hn
  exact (hn h2).elim

end TopologyByExample.OpenProblems.Resolved.Motion
