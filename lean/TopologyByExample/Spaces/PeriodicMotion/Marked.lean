/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Base
public import TopologyByExample.Spaces.PeriodicMotion.Color
public import TopologyByExample.Spaces.PeriodicMotion.Line.Color
import TopologyByExample.Spaces.PeriodicMotion.Tests
import TopologyByExample.Spaces.PeriodicMotion.Line.Tests

/-!
# Colourings with a test sequence on the countable-dimensional spaces

The test sequence reads the image of its limit from each sufficiently late
translated observation. Copy this first colour by induction on the support rank.
The second colour marks the first successful test of each nonidentity element.
The shifts coding finite patterns are eventually unaffected by both changes.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

open Set Filter Topology
open TopologyByExample.ContactRigid

namespace TopologyByExample.PeriodicMotion

section Copy

variable {G Y : Type} [Group G] [MulAction G Y] {p : Y} {r : Y → ℕ}

open scoped Classical in
private noncomputable def copyColor (c : Y → Color) (T : Y → Y)
    (hT : ∀ x, T x = x ∨ r (T x) < r x) (x : Y) : Fin 3 :=
  if _h : T x = x then (c x).1 else copyColor c T hT (T x)
termination_by r x
decreasing_by exact (hT x).resolve_left _h

/-- Change a colouring on the observations of a test sequence, so that the sequence converges and
its marked observations detect every nonidentity element. -/
private theorem copy_color (b : Y → Color) (h0 : b p = (0, 0)) {S M : Set Y} {T : Y → Y}
    (drop : ∀ x, T x = x ∨ r (T x) < r x)
    (read : ∀ g : G, (S \ {x | T (g • x) = g • p}).Finite)
    (rare : ∀ g : G, {x ∈ S | g • x ∈ M}.Finite)
    (safe : ∀ y ∈ insert p S, y ∉ M) (sees : ∀ g : G, g ≠ 1 → ∃ y ∈ S, g • y ∈ M)
    (late : ∀ g : G, (S \ {x | T (g • x) ≠ g • x}).Finite)
    (init : ∀ y ∈ S, T y ≠ y) :
    ∃ c : Y → Color, (∀ x, T x = x → x ∉ M → c x = b x) ∧
      (∀ U ∈ @nhds Y (coarse G c) p, (S \ U).Finite) ∧
      (∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert p S, (c y).2 = 0) ∧
      ∀ g : G, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2 := by
  classical
  let c (x : Y) : Color :=
    (copyColor b T drop x, if x ∈ M then 2 else if T x = x then (b x).2 else 0)
  have lower (x : Y) : (c x).1 = (c (T x)).1 := by
    by_cases h : T x = x
    · rw [h]
    · change copyColor b T drop x = copyColor b T drop (T x)
      rw [copyColor, dite_eq_right h]
  refine ⟨c, ?_, ?_, ?_, ?_, ?_⟩
  · intro x ht hm
    unfold c
    rw [copyColor, dite_eq_left ht, ite_eq_right hm, ite_eq_left ht]
  · let := coarse G c
    intro U hU
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨t, ht⟩ := coarse_open.mp ho p hx
    refine (t.finite_toSet.biUnion fun g _ ↦ read g).subset ?_
    rintro x ⟨hs, hu⟩
    by_contra hn
    refine hu (hv (ht fun g hg _ ↦ ?_))
    have he : T (g • x) = g • p := by_contra fun h ↦ hn (mem_biUnion hg ⟨hs, h⟩)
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

end Copy

/-- A colouring of the countable-dimensional space with all finite patterns and a sequence that
converges to the origin and detects every nonidentity affine motion. -/
public theorem marked (K : Type) [Field K] [Countable K] [Infinite K] :
    ∃ (c : X K → Color) (S : Set (X K)), Patterns c ∧
      (∀ U ∈ @nhds (X K) (coarse (action K) c) 0, (S \ U).Finite) ∧
      (∀ g : action K, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert 0 S, (c y).2 = 0) ∧
      ∀ g : action K, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2 := by
  obtain ⟨S, T, M, drop, stable, read, rare, safe, sees, late, init⟩ := tests K
  obtain ⟨b, hb, h0⟩ := patterns_exists K
  obtain ⟨c, hc, h⟩ := copy_color b h0 drop read rare safe sees late init
  refine ⟨c, S, fun t f ↦ ?_, h⟩
  have st := (eventually_all_finset t).mpr fun x _ ↦ stable x
  exact ((hb t f).and_eventually st).mono fun n hn x hx ↦
    (hc _ (hn.2 x hx).1 (hn.2 x hx).2).trans (hn.1 x hx)

/-- A colouring of the countable-dimensional projective space with all finite patterns and a
sequence that converges to the distinguished line and detects every nonidentity motion. -/
public theorem Line.marked (K : Type) [Field K] [Countable K] [Infinite K] :
    ∃ (c : Line.P K → Color) (S : Set (Line.P K)), Line.Patterns c ∧
      (∀ U ∈ @nhds (Line.P K) (coarse (Line.group K) c) (Line.pt K), (S \ U).Finite) ∧
      (∀ g : Line.group K, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert (Line.pt K) S, (c y).2 = 0) ∧
      ∀ g : Line.group K, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2 := by
  obtain ⟨S, T, M, drop, stable, read, rare, safe, sees, late, init⟩ := Line.tests K
  obtain ⟨b, hb, h0⟩ := Line.patterns_exists K
  obtain ⟨c, hc, h⟩ := copy_color b h0 drop read rare safe sees late init
  refine ⟨c, S, fun t f ↦ ?_, h⟩
  have st := (eventually_all_finset t).mpr fun x _ ↦ stable x
  exact ((hb t f).and_eventually st).mono fun n hn x hx ↦
    (hc _ (hn.2 x hx).1 (hn.2 x hx).2).trans (hn.1 x hx)

end TopologyByExample.PeriodicMotion
