/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Bodies
public import TopologyByExample.Forcing.Cichon.InternalCategory.Trees
public import TopologyByExample.Forcing.Cichon.InternalCategory.Laws
public import TopologyByExample.Forcing.Cichon.Families.Change

/-!
# Covers by binary tree bodies and by Baire meagre sets

The four countable tables give both directions in any transitive model
containing them. Covering Baire space uses at least one valid code. Its
trees cover every binary real with only finitely many complete blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet Filter

/-- The charts for the change of space and both changes of code are internal. -/
structure Charts (N : Set ZFSet.{u}) : Prop where
  /-- Coding Baire reals. -/
  forward : chart id encode ∈ N
  /-- Reading binary reals containing infinitely many blocks. -/
  inverse : chart encode id ∈ N
  /-- Selecting words outside a tree. -/
  holes : holeChart ∈ N
  /-- The stage trees for a Baire code. -/
  stages : stageChart ∈ N

theorem eventually_charts (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] :
    ∀ᶠ t in frames B, Charts t.N := by
  filter_upwards [(chart_fixed id encode).in_extension B, (chart_fixed encode id).in_extension B,
    holeChart_fixed.in_extension B, stageChart_fixed.in_extension B] with _ hf hi hh hs
  exact ⟨hf, hi, hh, hs⟩

/-- A cover of Cantor space by closed nowhere dense sets presented by trees. -/
def TreeCover (N : Set ZFSet.{u}) [TransitiveModel N] (F : ZFSet.{u}) : Prop :=
  (∀ T ∈ F, IsNowhereDenseTree T) ∧ ∀ y ∈ cantorRealsIn N, ∃ T ∈ F, InTreeBody y T

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K : ZFSet.{u}}

theorem Charts.covering (hc : Charts N) (hr : Internal N MeagreRegion)
    (hK : K ∈ N) (ho : IsOrdinal K) (hi : omega ⊆ K) :
    (∃ F ∈ N, HasInjectionIn N F K ∧ CoveringIn (omegaFunsIn N) (MeagreIn N) F) ↔
      ∃ F ∈ N, HasInjectionIn N F K ∧ TreeCover N F := by
  constructor
  · intro h
    obtain ⟨D, hd, hj, _, hv⟩ := (covers_iff hK).mp ((hr.baire.covers_cov_iff hK).mpr h)
    obtain ⟨F, hf, ht, he⟩ := trees hc.stages hK ho hi ⟨hd, hj⟩
    refine ⟨F, hf.1, hf.2, ht, fun y hy => ?_⟩
    by_contra hm
    obtain ⟨z, hz, _⟩ := readsReal_inside (id_mem_omegaFunsIn (N := N))
    obtain ⟨c, hc', a, ha, hv'⟩ := hv z hz
    have hu := escape_unbounded ha (y := y)
      fun n hn => hm ⟨_, he c hc' a ha hv'.1 n, hn⟩
    obtain ⟨f, hf, hl⟩ := hu.decode hc.inverse hy
    obtain ⟨x, hx, hg⟩ := readsReal_inside hf
    obtain ⟨d, hd, b, hb, hv⟩ := hv x hx
    obtain ⟨n, hn⟩ := covered hb hg hv hl
    exact hm ⟨_, he d hd b hb hv.1 n, hn⟩
  · rintro ⟨D, hd, hj, ht, hv⟩
    obtain ⟨F, hf, hm, he⟩ := pull_family hc.forward hc.holes hK ⟨hd, hj⟩ ht
    refine ⟨F, hf.1, hf.2, hm, fun f h => ?_⟩
    obtain ⟨y, hy, hl⟩ := links_exists hc.forward h
    obtain ⟨T, hT, hb⟩ := hv y hy
    exact ⟨_, he T hT, mem_pull h hy hl hb⟩

end TopologyByExample.Forcing.Reflection.Cantor
