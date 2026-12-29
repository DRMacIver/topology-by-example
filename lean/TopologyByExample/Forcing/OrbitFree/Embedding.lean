/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitFree.Edges
import TopologyByExample.Forcing.FreeBranches.Preimage

/-!
# Branch embeddings into the union

Each branch has arbitrarily high labels avoiding edges from any given finite set.
It suffices to avoid the levels of those members of the finite set on the branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitFree.Data

open TransitiveModel FreeBranches

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A C j S g α : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

private theorem dominated (d : Data V A C j S) (hg : g ∈ Γ) (ha : α ∈ W) :
    α ⊆ vertex A j g α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro β hb
    have hβ := isOrdinal_aleph1In.isTransitive _ ha hb
    exact (isOrdinal_aleph1In.mem hβ).mem_of_subset_of_mem
      (isOrdinal_aleph1In.mem (d.value _ hg _ ha)) (ih _ hb hβ) (d.inc _ hg _ hβ _ ha hb)

private theorem finite_pre (d : Data V A C j S) (hg : g ∈ Γ) {t : ZFSet.{u}}
    (hf : {x | x ∈ t}.Finite) : {α | α ∈ pre W (embedding V A j g) t}.Finite := by
  refine hf.of_injOn (f := vertex A j g) ?_ ?_
  · intro α hα
    obtain ⟨-, x, hx, he⟩ := ZFSet.mem_sep.mp hα
    rwa [← (pair_mem_pairSep.mp he).2.2]
  exact fun _ hα _ hβ ↦ d.level hg hg (ZFSet.mem_sep.mp hα).1 (ZFSet.mem_sep.mp hβ).1

/-- The restriction of the numbering to any of the allowed branches is an
embedding, including the extension condition used to read off free sets. -/
theorem embeds (d : Data V A C j S) (hg : g ∈ Γ) (hgc : g ⊆ C) :
    embedding V A j g ∈ V ∧ Embeds V (apply S g) (embedding V A j g) (amalgam V A C j S) := by
  have he := embedding_mem d.branch d.code (mem_of_mem_finSubsetsIn aleph1In_mem hg)
  refine ⟨he, ?_, ⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨α, ha, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩
  · intro z hz
    obtain ⟨α, -, x, -, h, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨α, x, h⟩
  · intro α x y hx hy
    exact (pair_mem_pairSep.mp hx).2.2.trans (pair_mem_pairSep.mp hy).2.2.symm
  · intro α x β y hx hy hl
    obtain ⟨ha, hx, rfl⟩ := pair_mem_pairSep.mp hx
    obtain ⟨hb, hy, rfl⟩ := pair_mem_pairSep.mp hy
    exact ⟨d.inc _ hg _ ha _ hb hl, fun hr ↦ pair_mem_pairSep.mpr
      ⟨hx, hy, g, hg, hgc, α, ha, β, hb, rfl, rfl, hr⟩⟩
  · intro β hb y _ x _ he hxy
    obtain rfl := (pair_mem_pairSep.mp he).2.2
    obtain ⟨α, ha, rfl, hs⟩ := d.pull hg hgc hb hxy
    have hw := isOrdinal_aleph1In.isTransitive _ hb ha
    exact ⟨_, hw, pair_mem_pairSep.mpr ⟨hw, d.value _ hg _ hw, rfl⟩, hs⟩
  intro t ht hf γ hγ
  have hp := pre_mem aleph1In_mem he ht
  obtain ⟨β, hb, hl, h⟩ := (d.thin _ hg hgc).above _ hp ((finitePartIn_iff hp).mpr
    ⟨ZFSet.sep_subset, d.finite_pre hg ((finitePartIn_iff ht).mp hf).2⟩) _ hγ
  have hy := d.value _ hg _ hb
  refine ⟨β, hb, _, hy, pair_mem_pairSep.mpr ⟨hb, hy, rfl⟩, hl, d.dominated hg hb hl,
    fun x hx hr ↦ ?_⟩
  obtain ⟨α, ha, rfl, hs⟩ := d.pull hg hgc hb hr
  have hw := isOrdinal_aleph1In.isTransitive _ hb ha
  exact h α (ZFSet.mem_sep.mpr ⟨hw, _, hx,
    pair_mem_pairSep.mpr ⟨hw, d.value _ hg _ hw, rfl⟩⟩) hs

end TopologyByExample.Forcing.OrbitFree.Data
