/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.PPoints
public import TopologyByExample.Spaces.TinyBundle001

/-!
# Recoding non-P-points into the tree alphabet

Use a partition witnessing the failure of the P-point property for the row coordinate,
while recording the original natural number within that row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Kannan SetTheory Cardinal

/-- The tag-zero coding of a pair of natural numbers. -/
def letter (n k : ℕ) : D := (n, 0, reindex ℕ Aux k)

/-- A partition witnessing failure of the P-point property gives a row-filter extension. -/
theorem recode_nonPPoint {p : Ultrafilter ℕ} (hf : IsFreeUltrafilter p)
    (hp : ¬IsPPointUltrafilter p) :
    ∃ r : ℕ → ℕ, ((p.map fun k ↦ letter (r k) k) : Filter D) ≤ rows := by
  obtain ⟨r, hr, ht⟩ := bad_partition hf ((pPoint_iff hf).not.mp hp)
  refine ⟨r, fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := mem_bind.mp hu
  obtain ⟨N, hn⟩ := mem_atTop_sets.mp hv
  change {k | letter (r k) k ∈ U} ∈ p
  by_contra he
  let B := {k | N < r k} ∩ {k | letter (r k) k ∈ U}ᶜ
  have hb : B ∈ (p : Filter ℕ) := inter_mem (hr N) (Ultrafilter.compl_mem_iff_notMem.mpr he)
  apply ht B hb
  intro n
  by_cases h : N ≤ n
  · have ha := mem_cofinite.mp (mem_map.mp (hs n (hn n h)))
    refine (ha.preimage (reindex ℕ Aux).injective.injOn).subset ?_
    rintro k ⟨⟨_, hk⟩, hrk⟩
    change r k = n at hrk
    change letter n k ∉ U
    exact hrk ▸ (show letter (r k) k ∉ U from hk)
  exact finite_empty.subset fun k hk ↦ (h ((show r k = n from hk.2) ▸
    (show N < r k from hk.1.1).le)).elim

/-- Simultaneously recode a sequence of non-P-points without increasing any base size. -/
theorem nonPPoint_assignment {p : ℕ → Ultrafilter ℕ} {κ : Cardinal.{0}}
    (hp : RKIncomparable p) (hb : ∀ i, SmallBase (p i : Filter ℕ) κ)
    (hn : ∀ i, ¬IsPPointUltrafilter (p i)) :
    ∃ v : ℕ → Ultrafilter D, (∀ i, (v i : Filter D) ≤ rows) ∧ RKIncomparable v ∧
      ∀ i, SmallBase (v i : Filter D) κ := by
  choose r hr using fun i ↦ recode_nonPPoint (hp.free i) (hn i)
  let f (i k : ℕ) := letter (r i k) k
  let g (d : D) := (reindex ℕ Aux).symm d.2.2
  exact ⟨_, hr, hp.encode f g (fun _ _ ↦ (reindex ℕ Aux).symm_apply_apply _),
    fun i ↦ (hb i).map (f i)⟩

end TopologyByExample.TreePiWeights
