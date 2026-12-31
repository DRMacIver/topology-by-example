/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitFree.Capture
public import TopologyByExample.Forcing.OrbitFree.Embedding
public import TopologyByExample.Forcing.OrbitFree.Formula
import TopologyByExample.Forcing.FreeBranches.Preimage

/-!
# Thinness of the union over the shifts

A finite list of levels on the branch through a bounded set may have its
upper bound on a different branch. The test at the largest level of the list
gives an upper bound on the required branch as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitFree.Data

open TransitiveModel FreeBranches

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A C j S g X : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

private theorem pull_bounded (d : Data V A C j S) (hg : g ∈ Γ) (hgc : g ⊆ C)
    (hm : X ∈ V) (hb : BoundedSetIn V W (amalgam V A C j S) X) :
    BoundedSetIn V W (apply S g) (pre W (embedding V A j g) X) := by
  intro t ht hf
  obtain ⟨hs, hfin⟩ := (finitePartIn_iff ht).mp hf
  have hw : t ⊆ W := fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).1
  by_cases hn : ∃ α, α ∈ t
  swap
  · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun α ha ↦ (hn ⟨α, ha⟩).elim⟩
  obtain ⟨β, hβ, hmax⟩ := Set.exists_max_image _ ZFSet.rank hfin hn
  have hts : t ⊆ insert β β := by
    intro α ha
    rcases (isOrdinal_aleph1In.mem (hw ha)).mem_trichotomous
        (isOrdinal_aleph1In.mem (hw hβ)) with hlt | rfl | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact ZFSet.mem_insert _ _
    exact ((hmax α ha).not_gt (ZFSet.rank_lt_of_mem hgt)).elim
  have hmem (α) (ha : α ∈ t) : vertex A j g α ∈ X := by
    obtain ⟨-, x, hx, he⟩ := ZFSet.mem_sep.mp (hs ha)
    rwa [← (pair_mem_pairSep.mp he).2.2]
  obtain ⟨u, hu, he⟩ := exists_mem_finSubsetsIn hm (hfin.image (vertex A j g))
    fun _ ⟨α, ha, e⟩ ↦ e ▸ hmem α ha
  have hum := mem_of_mem_finSubsetsIn hm hu
  obtain ⟨y, -, hy⟩ := hb _ hum ((finitePartIn_iff hum).mpr ((mem_finSubsetsIn_iff hm).mp hu))
  have hp (α) (ha : α ∈ t) := (hy _ ((he _).mpr ⟨α, ha, rfl⟩)).2
  obtain ⟨-, -, k, hk, hkc, b, hb, γ, hγ, hv, rfl, -⟩ := pair_mem_pairSep.mp (hp β hβ)
  obtain rfl := d.level hg hk (hw hβ) hb hv
  apply d.upper k hk hkc g hg hgc β (hw hβ) (d.inj _ hk _ hg _ (hw hβ) _ (hw hβ) hv.symm)
    t (mem_finSubsetsIn_of_finite aleph1In_mem hfin hw) hts
  refine ⟨γ, hγ, fun α ha ↦ ?_⟩
  obtain ⟨a, halt, hva, hr⟩ := d.pull hk hkc hγ (hp α ha)
  obtain rfl := d.level hg hk (hw ha) (isOrdinal_aleph1In.isTransitive _ hγ halt) hva
  exact ⟨halt, hr⟩

/-- The common relation for all allowed changes is thin. -/
theorem amalgam_thin (d : Data V A C j S) : FreePoset.Thin V (amalgam V A C j S) := by
  refine ⟨amalgam_mem d.branch d.club d.code d.rel, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨x, hx, y, hy, rfl, g, hg, hc, α, ha, β, hb, rfl, rfl, he⟩ :=
      ZFSet.mem_pairSep.mp hp
    exact ⟨_, hx, _, hy, rfl, d.inc _ hg _ ha _ hb ((d.thin _ hg hc).lt _ _ he)⟩
  · intro X hm hs hb
    by_contra hu
    obtain ⟨g, hg, hgc, h⟩ := d.capture hm hb hu
    obtain ⟨he, he'⟩ := d.embeds hg hgc
    refine hu (countable_of_pre he hm aleph1In_mem he'.func (fun x hx ↦ ?_)
      ((d.thin _ hg hgc).bounded _ (pre_mem aleph1In_mem he hm) ZFSet.sep_subset
        (d.pull_bounded hg hgc hm hb)))
    obtain ⟨α, ha, hv⟩ := h x hx
    exact ⟨α, ha, pair_mem_pairSep.mpr ⟨ha, hs hx, hv⟩⟩
  intro t ht hf γ hγ
  have he := (d.embeds (empty_mem_finSubsetsIn aleph1In_mem)
    (fun x hx ↦ (ZFSet.notMem_empty x hx).elim)).2
  obtain ⟨-, -, y, hy, -, -, hl, h⟩ := he.above _ ht hf γ hγ
  exact ⟨y, hy, hl, h⟩

end TopologyByExample.Forcing.OrbitFree.Data
