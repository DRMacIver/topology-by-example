/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.Hits
import TopologyByExample.Forcing.Tracked.Cut
import TopologyByExample.Forcing.Tracked.Step
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closure from the old clopen condition

For each finite live path choose a height. If it is in the closure then
the entire fibre at this height lies in the closure. Otherwise a test
up to this height already misses the set. One ordinal closed under the
choice then detects the whole closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y p s i A B C D : ZFSet.{u}}

private theorem Agrees.fills (g : Agrees V W H F (aleph1In W))
    (h0 : Splits V H (aleph1In V)) (h : Splits W F (aleph1In W))
    (hl : Lines W F (aleph1In W)) (hh : (boundary V H).Holds W)
    (hD : D ∈ W) (hd : D ⊆ ends W)
    (hp : p ∈ branches W) (had : (space W F).Adh D p) :
    ∃ a ∈ aleph1In W, ∀ x ∈ paths W,
      restrict x a = restrict p a → (space W F).Adh D x := by
  obtain ⟨a, ha, hs⟩ := g.saturate_old h0 h hl hh D hD hd p hp had
  refine ⟨a, ha, fun x _ he U hu hxu ↦ ?_⟩
  obtain ⟨y, hy, hyu, ht⟩ := g.old_end h0 h (branches_eq_of_aleph1_eq g.ord ▸ hp) ha he hu hxu
  exact hs y hy ht U hu hyu

/-- Either the closure contains the fibre or a neighbourhood containing
the fibre misses the set. -/
private def Detects (V : Set ZFSet.{u}) [TransitiveModel V] (H D p a : ZFSet.{u}) : Prop :=
  (∀ x ∈ paths V, restrict x a = restrict p a → (space V H).Adh D x) ∨
    ∃ B ∈ powersetIn V (powersetIn V (paths V)), IsBase V H a B ∧
      ∃ U ∈ B, p ∈ U ∧ ∀ y ∈ D, y ∉ U

private theorem detects (h : Splits V H (aleph1In V))
    (hs : (space V H).Adh D p → ∃ a ∈ aleph1In V,
      ∀ x ∈ paths V, restrict x a = restrict p a → (space V H).Adh D x) :
    ∃ a ∈ aleph1In V, Detects V H D p a := by
  by_cases ha : (space V H).Adh D p
  · obtain ⟨a, hm, h'⟩ := hs ha
    exact ⟨a, hm, .inl h'⟩
  unfold Space.Adh at ha
  push Not at ha
  obtain ⟨B, hb, hpb, hd⟩ := ha
  obtain ⟨a, hm, ha⟩ := base_bound h.mem hb
  have hm' := trans aleph1In_mem hm
  exact ⟨a, hm, .inr ⟨_, base_power h.mem hm', basis_code h.mem hm', B, ha, hpb, hd⟩⟩

private theorem detect_all (h : Splits V H (aleph1In V)) (hD : D ∈ V)
    (hs : ∀ p ∈ branches V, (space V H).Adh D p → ∃ a ∈ aleph1In V,
      ∀ x ∈ paths V, restrict x a = restrict p a → (space V H).Adh D x) :
    ∃ a ∈ aleph1In V, ∀ x ∈ paths V, Near V H a D x → (space V H).Adh D x := by
  have hK := paths_mem (V := V)
  have hR := branches_mem (V := V)
  have hB : (space V H).B ∈ V := base_mem h.mem aleph1In_mem
  have hH := h.mem
  have hP := powersetIn_mem hK
  have hPP := powersetIn_mem hP
  have hF := finSubsetsIn_mem hP
  have hw := omega_mem (M := V)
  obtain ⟨f, hf, hfn, he⟩ := exists_selector_of_definable hR aleph1In_mem
    (P := Detects V H D) (by unfold Detects Space.Adh IsBase IsTest read; zfdef)
    fun p hp ↦ detects h (hs p hp)
  obtain ⟨a, ha, hc⟩ := exists_closed_nodes hf hfn
  refine ⟨a, ha, fun x hx hn ↦ ?_⟩
  have hm := trans aleph1In_mem ha
  have ho := isOrdinal_aleph1In.mem ha
  by_cases hl : restrict x a ∈ nodes V a
  · have hp := (mem_nodes.mp hl).1
    have hfa := hc _ hl
    have hfm := trans hm hfa
    have hf' := ho.subset_of_mem hfa
    rcases he _ hp with hu | ⟨B, hb, ht, U, hu, hpu, hd⟩
    · exact hu x hx (restrict_restrict_of_subset hf').symm
    rw [ht.eq h.mem hfm hb] at hu
    have hq := near_congr (h.sub (isOrdinal_aleph1In.subset_of_mem ha)) hm ho hx
      (mem_paths.mpr (nodes_path hl)) (nodes_full hl).symm hn
    obtain ⟨y, hy, hyu⟩ := near_down h.mem hfm hm hf' hq U hu hpu
    exact (hd y hy hyu).elim
  have hd : dom x ⊆ a := by_contra fun e ↦ hl (node_of_unbounded (mem_paths.mp hx) ha e)
  have hx' : x ∈ ends V := ZFSet.mem_sdiff.mpr ⟨hx, fun h' ↦ hl (by
    rw [(mem_paths.mp hx).full hd]
    exact mem_nodes.mpr ⟨h', hd⟩)⟩
  intro U hu hxu
  obtain ⟨B, hb, hxb, hbu⟩ := h.at_terminal hx' ha hd hu hxu
  obtain ⟨y, hy, hyb⟩ := hn B hb hxb
  exact ⟨y, hy, hbu hyb⟩

theorem Agrees.saturated (g : Agrees V W H F (aleph1In W))
    (h0 : Splits V H (aleph1In V)) (h : Splits W F (aleph1In W))
    (hl : Lines W F (aleph1In W)) (hh : (boundary V H).Holds W) : Saturated W F :=
  fun _ hD hd _ ↦ detect_all h hD fun _ hp ↦ g.fills h0 h hl hh hD hd hp

end TopologyByExample.Forcing.Tracked
