/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.TowerUltrafilterPoints

/-!
# The R-point condition fails at a tower-generated P-point

Under CH there is a point of the Stone–Čech remainder that lies outside the closure
of every Fσ set missing it. Any witness to the R-point property would contradict this.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RPointTower

open Set EncyclopediaAndHandbook
open scoped Cardinal

/-- TBE-OP-2598 fails under CH. -/
theorem counterexample (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ ConsistentEveryPointOmegaStarIsRPoint := by
  obtain ⟨p, _, hp, -⟩ := TowerUltrafilter.exists_pair_points
    ((towerNumber_eq_aleph_one_of_continuum_eq hc).trans hc.symm)
  intro h
  obtain ⟨U, -, ⟨F, hf, he⟩, hcl, hsmall⟩ := h p
  have hu : p ∉ U := by
    intro hx
    apply hsmall {p} (singleton_subset_iff.mpr hx) _ (subset_closure rfl)
    rw [Cardinal.mk_singleton]
    exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum
  let W (n : ℕ) := (F n)ᶜ
  have hw : #(range W) < 𝔠 :=
    (Cardinal.mk_range_le.trans_eq Cardinal.mk_nat).trans_lt Cardinal.aleph0_lt_continuum
  have hi := hp (range W) hw (by
    rintro _ ⟨n, rfl⟩
    exact ⟨(hf n).isOpen_compl, fun hx => hu (he.symm ▸ mem_iUnion.mpr ⟨n, hx⟩)⟩)
  obtain ⟨x, hx, hxU⟩ := mem_closure_iff.mp hcl _ isOpen_interior hi
  rw [he] at hxU
  obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
  exact mem_sInter.mp (interior_subset hx) (W n) (mem_range_self n) hn

end TopologyByExample.OpenProblems.Resolved.RPointTower
