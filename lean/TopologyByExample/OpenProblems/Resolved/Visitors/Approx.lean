/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Stages
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Simultaneous approximations in one block

Around each term of a sequence one may prescribe an arbitrary neighbourhood.
Choose a high enough height in each case, and avoid the countably many bad
tags with the spare parameter. This places all approximations within their
prescribed neighbourhoods while preserving convergence to a single visitor.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped _root_.OnePoint


private theorem close_node {n : ℕ} {x : W} (hx : x ∈ level n) (j : ℕ)
    {U : Set W} (hU : U ∈ 𝓝 x) :
    ∃ k : ℕ, ∀ᶠ d : D in cofinite, node n x ↑d ↑(height (j, k)) ∈ U := by
  have hd := tends_injective (s := fun k ↦ height (j, k))
    (fun _ _ h ↦ congrArg Prod.snd (height.injective h))
  have he : Tendsto (fun p : D × ℕ ↦ node n x ↑p.1 ↑(height (j, p.2)))
      (cofinite ×ˢ atTop) (𝓝 x) := by
    have hu := ((continuous_node n).tendsto (x, ∞, ∞)).comp
      (tendsto_const_nhds.prodMk_nhds ((tends_letter.comp tendsto_fst).prodMk_nhds
        (hd.comp tendsto_snd)))
    rwa [show node n x ∞ ∞ = x from node_restore (level_support _ hx)] at hu
  obtain ⟨V, hV, B, hB, hb⟩ := mem_prod_iff.mp (he hU)
  obtain ⟨k, hk⟩ := Filter.nonempty_of_mem hB
  exact ⟨k, mem_of_superset hV fun d h ↦ hb (show (d, k) ∈ V ×ˢ B from ⟨h, hk⟩)⟩

theorem copy {n : ℕ} {x : ℕ → W} (hx : ∀ j, x j ∈ level n)
    {p : W} (hp : p ∉ level n) (h : Tendsto x atTop (𝓝 p))
    (U : ℕ → Set W) (hU : ∀ j, U j ∈ 𝓝 (x j)) :
    ∃ z, Good (level n) z ∧ ∀ j, step n z j ∈ U j := by
  choose k hk using fun j ↦ close_node (hx j) j (hU j)
  let bad (j : ℕ) := {d : D | node n (x j) ↑d ↑(height (j, k j)) ∉ U j}
  have hb : (⋃ j, bad j).Countable :=
    countable_iUnion fun j ↦ (mem_cofinite.mp (hk j)).countable
  let tag (d : D) := code (p, x, k, d)
  have ht : Injective tag := fun _ _ he ↦ congrArg (fun z : Data ↦ z.2.2.2) (code.injective he)
  obtain ⟨d, hd⟩ : ∃ d, tag d ∉ ⋃ j, bad j := by
    by_contra! h
    exact Set.not_countable_univ (α := D)
      ((hb.preimage ht).mono (fun d _ ↦ h d))
  refine ⟨(p, x, k, d), ⟨hp, hx, h⟩, fun j ↦ ?_⟩
  exact by_contra fun he ↦ hd (mem_iUnion.mpr ⟨j, he⟩)

theorem crowded_level {n : ℕ} {x : W} (hx : x ∈ level n) {U : Set W} (hU : U ∈ 𝓝 x) :
    ∃ y ∈ level (n + 1), y ∈ U ∧ y ≠ x := by
  obtain ⟨u, hu, hu'⟩ := tends_origin
  let v (i : ℕ) : W := if i = 0 then x else u i
  have hv (i : ℕ) : v i ∈ level n := by
    unfold v
    split
    · exact hx
    exact level_mono (Nat.zero_le _) (hu _)
  have hv' : Tendsto v atTop (𝓝 origin) := hu'.congr' <| by
    filter_upwards [eventually_gt_atTop 0] with i hi
    simp [v, hi.ne']
  let V (i : ℕ) : Set W := if i = 0 then U else univ
  have hm (i : ℕ) : V i ∈ 𝓝 (v i) := by
    by_cases hi : i = 0
    · simpa [V, v, hi] using hU
    simp [V, hi]
  obtain ⟨z, hz, hs⟩ := copy hv (fun h ↦ missing_origin (level_le _ h)) hv' V hm
  refine ⟨step n z 0, level_succ.mpr (.inr ⟨z, hz, .inr (mem_range_self _)⟩),
    by simpa [V] using hs 0, fun he ↦ ?_⟩
  exact OnePoint.coe_ne_infty (code z) (by
    have := level_tag hx
    rw [← he] at this
    simp [step] at this)

end

end TopologyByExample.OpenProblems.Resolved.Visitors
