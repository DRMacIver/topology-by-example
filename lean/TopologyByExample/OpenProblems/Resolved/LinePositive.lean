/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Spaces.PeriodicMotion.Profile
public import TopologyByExample.Spaces.PeriodicMotion.Line.Pairs
public import TopologyByExample.Spaces.PeriodicMotion.Line.Color
import TopologyByExample.Spaces.PeriodicMotion.Line.Tests
import TopologyByExample.Spaces.ContactRigid.Marked

/-!
# A discrete compact-open group acting on projective space

The test sequence reads the image of the first line from every sufficiently late
translated observation. Copy this first colour by induction on the support rank.
The second colour marks the first successful test of each nonidentity element.
The shifts coding finite patterns are eventually unaffected by both changes.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.ContactRigid
open TopologyByExample.TorsionAction
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

open TopologyByExample.PeriodicMotion TopologyByExample.PeriodicMotion.Line

variable {K : Type} [Field K]

open scoped Classical in
private noncomputable def copyColor (c : P K → Color) (T : P K → P K)
    (hT : ∀ x, T x = x ∨ rankP (T x) < rankP x) (x : P K) : Fin 3 :=
  if _h : T x = x then (c x).1 else copyColor c T hT (T x)
termination_by rankP x
decreasing_by exact (hT x).resolve_left _h

public theorem marked (K : Type) [Field K] [Countable K] [Infinite K] :
    ∃ (c : P K → Color) (S : Set (P K)), Patterns c ∧
      (∀ U ∈ @nhds (P K) (coarse (group K) c) (pt K), (S \ U).Finite) ∧
      (∀ g : group K, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert (pt K) S, (c y).2 = 0) ∧
      ∀ g : group K, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2 := by
  classical
  obtain ⟨S, T, M, drop, stable, read, rare, safe, sees, late, init⟩ := tests K
  obtain ⟨b, hb, h0⟩ := Line.patterns_exists K
  let c (x : P K) : Color :=
    (copyColor b T drop x, if x ∈ M then 2 else if T x = x then (b x).2 else 0)
  have lower (x : P K) : (c x).1 = (c (T x)).1 := by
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
  · let := coarse (group K) c
    intro U hU
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨t, ht⟩ := coarse_open.mp ho (pt K) hx
    refine (t.finite_toSet.biUnion fun g _ ↦ read g).subset ?_
    rintro x ⟨hs, hu⟩
    by_contra hn
    refine hu (hv (ht fun g hg _ ↦ ?_))
    have he : T (g • x) = g • pt K :=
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

/-- The fixed point property follows from the action fixing late even lines. -/
public theorem hfpp [TopologicalSpace (P K)]
    (he : ∀ e : P K ≃ₜ P K, ∃ g : group K, ∀ x, e x = g • x) :
    HomeomorphismFixedPointProperty (P K) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := he e
  obtain ⟨x, hx⟩ := fixed g
  exact ⟨x, (hg x).trans hx⟩

/-- TBE-OP-6342. The projective realization with a discrete compact-open group. -/
public theorem op6342 : HomeomorphismProfile00001111101110001101000 := by
  have : Countable F := countable_field
  obtain ⟨c, S, hp, conv, avoid, hs, detect⟩ := marked F
  have r := rich hp
  obtain ⟨t, ht, hconn, hc, he, hm, _, hk, hu, _⟩ :=
    decorated_rich r (separates two r) (of_two two) (pt F) S conv avoid
  obtain ⟨htwo, htor, hnc, hnm, hcnt, hslh, hcdh, _⟩ :=
    properties (Line.uncountable F) (Line.faithful r) two hm period hc he
  refine ⟨P F, t, htwo, htor, hnc, ht, hconn, hnm, hcnt, discrete_test hk hu ?_ ?_,
    hfpp he, hslh, hcdh⟩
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

end TopologyByExample.OpenProblems.Resolved.Motion.Line
