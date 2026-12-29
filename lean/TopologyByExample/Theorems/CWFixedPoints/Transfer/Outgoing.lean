/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Accept
public import TopologyByExample.Theorems.CWFixedPoints.Local.Several
import TopologyByExample.Theorems.CWFixedPoints.Transfer.Units

/-!
# Outgoing charges along links between cells

Every integer assignment supported on later cells with a link from the
current cell has disjoint placements in its interior. Shorten the paths
so that the receiving cells accept them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tower

variable {X : Type} [TopologicalSpace X] [T2Space X] {n : ℕ} (T : Tower X n)

theorem outgoing (i : Fin n) (v : Fin n → ℤ)
    (hv : ∀ j, v j ≠ 0 → T.linked i j) :
    ∃ (Q : Plan (T.stage (i.val + 1)).incl T.accepts)
      (B : ∀ a, (Q.model a).Placement (T.dim i)),
      (∀ a, i < Q.target a) ∧ Q.charge = v ∧
      (Pairwise fun a b ↦ Disjoint (B a).outer (B b).outer) ∧
      (∀ a, (B a).outer ⊆ range (T.step i).chart) ∧
      ∀ a, range (Q.model a).path ⊆ range (T.step i).chart := by
  obtain ⟨κ, hκ, target, w, htarget, hw, hs⟩ := signed_units v
  have ha (a : κ) := hv _ (htarget a)
  choose b s hb he using fun a ↦ (ha a).2
  choose U hU hA using fun (a : κ) x ↦ T.accepts_near (target a) (T.chart i x)
  let V := fun a x ↦ T.chart i ⁻¹' U a x
  obtain ⟨M, B, hm, hd, hu, hp⟩ := place_many (T.step i).chart_embedding b hb V
    (fun a x ↦ (T.chart i).continuous.continuousAt.preimage_mem_nhds (hU a x)) w hw
  have hl (a : κ) : (M a).locus ⊆ (B a).outer := (B a).locus_subset.trans (B a).core_subset
  have hacc (a : κ) : T.accepts (target a)
      ((T.stage (i.val + 1)).incl.comp (M a).path) := by
    obtain ⟨d, x, hd, hx⟩ := hd a
    refine hA a x _ (range_subset_iff.mpr ?_) ⟨(s a).comp d, ?_⟩
    · intro t
      rw [ContinuousMap.comp_apply, hd]
      exact hx t
    intro t
    simp only [ContinuousMap.comp_apply, hd]
    exact he a (d t)
  let Q : Plan (T.stage (i.val + 1)).incl T.accepts :=
    ⟨κ, M, target, fun a b h ↦ (hp h).mono (hl a) (hl b), hacc⟩
  refine ⟨Q, B, fun a ↦ (ha a).1, ?_, hp, hu, ?_⟩
  · funext j
    change (∑ a, if target a = j then (M a).weight else 0) = v j
    simp_rw [hm]
    exact hs j
  intro a
  obtain ⟨d, _, hd, -⟩ := hd a
  exact range_subset_iff.mpr fun t ↦ ⟨_, (hd t).symm⟩

end TopologyByExample.FixedPointIndex.Tower
