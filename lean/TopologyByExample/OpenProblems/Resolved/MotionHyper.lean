/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionPositive
public import TopologyByExample.OpenProblems.Resolved.LinePositive
import TopologyByExample.Spaces.ContactRigid.Coarse
import TopologyByExample.Spaces.PeriodicMotion.Line.Chart
import TopologyByExample.Spaces.PeriodicMotion.Line.Color
import TopologyByExample.Spaces.ContactRigid.Marked

/-!
# Four connected T₁ realizations with a periodic uncountable homeomorphism group

Projective motions always fix late even lines. Affine motions include
nontrivial translations. In both cases the coarser topology retains
exactly the same homeomorphisms and the same compact test for discreteness.
In the unmarked examples, compact sets stay finite and the affine chart
remains preconnected, so the obstruction to continuous compact-open group
operations still applies.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.ContactRigid
open TopologyByExample.TorsionAction
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.PeriodicMotion

private theorem detects {G Y : Type} [Group G] [MulAction G Y] [TopologicalSpace Y]
    {c : Y → Color} {S : Set Y} {p : Y}
    (he : ∀ e : Y ≃ₜ Y, ∃ g : G, ∀ x, e x = g • x)
    (hk : IsCompact (insert p S)) (hu : IsOpen {x | (c x).2 ≠ 2})
    (hs : ∀ y ∈ insert p S, (c y).2 = 0)
    (detect : ∀ g : G, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2) :
    CompactOpenHomeoGroup Y := by
  refine discrete_test hk hu ?_ ?_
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

/-- TBE-OP-6267. The affine action with finite compact sets. -/
public theorem op6267 : HomeomorphismProfile00001011101100001001000 := by
  have : Countable F := countable_field
  obtain ⟨c, hp, -⟩ := patterns_exists F
  have r := rich hp
  obtain ⟨t, ht, hn, hnc, hconn, hc, he, _, hslh, _, _, hf⟩ :=
    hyper_rich r (separates two r) (of_two two) (0 : X F) ∅ (by simp) (by simp)
  obtain ⟨htwo, htor, hcnt, hcdh⟩ :=
    action_properties (uncountable F) (fun _ _ ↦ faithful) two period hc he
  exact ⟨X F, t, htwo, htor, hnc, hn, ht, hcnt,
    negative (fun v ↦ hc (shift v)) (hf rfl), free hc, hslh, hcdh⟩

/-- TBE-OP-6311. The affine action with a discrete compact-open group. -/
public theorem op6311 : HomeomorphismProfile00001111101100001001000 := by
  have : Countable F := countable_field
  obtain ⟨c, S, hp, conv, avoid, hs, detect⟩ := marked F
  have r := rich hp
  obtain ⟨t, ht, hn, hnc, hconn, hc, he, _, hslh, hk, hu, _⟩ :=
    hyper_rich r (separates two r) (of_two two) (0 : X F) S conv avoid
  obtain ⟨htwo, htor, hcnt, hcdh⟩ :=
    action_properties (uncountable F) (fun _ _ ↦ faithful) two period hc he
  exact ⟨X F, t, htwo, htor, hnc, hn, ht, hcnt,
    detects he hk hu hs detect, free hc, hslh, hcdh⟩

namespace Line

open TopologyByExample.PeriodicMotion.Line

/-- TBE-OP-6295. The projective action with finite compact sets. -/
public theorem op6295 : HomeomorphismProfile00001011101110001001000 := by
  have : Countable F := countable_field
  obtain ⟨c, hp, -⟩ := Line.patterns_exists F
  have r := Line.rich hp
  obtain ⟨t, ht, hn, hnc, hconn, hc, he, hm, hslh, _, _, hf⟩ :=
    hyper_rich r (separates two r) (of_two two) (pt F) ∅ (by simp) (by simp)
  obtain ⟨htwo, htor, hcnt, hcdh⟩ :=
    action_properties (Line.uncountable F) (Line.faithful r) two period hc he
  obtain ⟨g, hg, eq⟩ := moved_chart F
  have hpre : IsPreconnected (range (chart (I := ℕ) (K := F))) := by rw [eq]; exact hm g hg
  exact ⟨P F, t, htwo, htor, hnc, hn, ht, hcnt,
    bad_of_preconnected hc (hf rfl) hpre, hfpp he, hslh, hcdh⟩

/-- TBE-OP-6339. The projective action with a discrete compact-open group. -/
public theorem op6339 : HomeomorphismProfile00001111101110001001000 := by
  have : Countable F := countable_field
  obtain ⟨c, S, hp, conv, avoid, hs, detect⟩ := marked F
  have r := Line.rich hp
  obtain ⟨t, ht, hn, hnc, hconn, hc, he, _, hslh, hk, hu, _⟩ :=
    hyper_rich r (separates two r) (of_two two) (pt F) S conv avoid
  obtain ⟨htwo, htor, hcnt, hcdh⟩ :=
    action_properties (Line.uncountable F) (Line.faithful r) two period hc he
  exact ⟨P F, t, htwo, htor, hnc, hn, ht, hcnt,
    detects he hk hu hs detect, hfpp he, hslh, hcdh⟩

end Line

end TopologyByExample.OpenProblems.Resolved.Motion
