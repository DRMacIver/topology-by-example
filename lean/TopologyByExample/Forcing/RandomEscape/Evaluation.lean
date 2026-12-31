/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.RandomEscape.Book
public import TopologyByExample.Forcing.RandomEscape.Names

/-!
# Evaluation at corresponding filters

Paired labels give trees with corresponding nodes. The convention of
falling back to the full tree for bad names is respected because the
change preserves both pruning and measure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
The common tree measure was applied by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {α i p q x y s : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The forcing up through an initial segment. -/
abbrev Book.poset (b : Book M) {α : ZFSet.{u}} (ha : Stage M α) :=
  fsIterPoset M.carrier b.book b.book_mem b.func α ha

namespace Change

variable {c : Change M}

/-- Correspondence of two filters on the same initial segment. -/
def Correspond (c : Change M) (α : ZFSet.{u}) (G H : Set ZFSet.{u}) :=
  ∀ p ∈ fsDomain M.carrier α, ∀ q ∈ fsDomain M.carrier α, c.Links p q → (p ∈ G ↔ q ∈ H)

theorem Correspond.symm (h : c.Correspond α G H) : c.Correspond α H G :=
  fun _ hp _ hq hl ↦ (h _ hq _ hp hl.symm).symm

theorem Twin.symm (h : c.Twin i x y) : c.Twin i y x := ⟨h.2, h.1⟩

theorem Twin.rows (h : c.Twin i x y) (hi : i ∈ aleph2In M.carrier)
    (hx : x ∈ aleph1In M.carrier) (hy : y ∈ aleph1In M.carrier) (hx0 : x ≠ ∅) :
    Rows c.atStage flipGraph c.rel i (apply (apply c.e i) x) (apply (apply c.e i) y) := by
  have hf := (c.stage i hi).2.2.1
  exact h.1.2 hx0 _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc c.enum hi⟩)
    (pair_apply_mem_of_isFunc c.enum hi)
    _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hf hx⟩) (pair_apply_mem_of_isFunc hf hx)
    _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hf hy⟩) (pair_apply_mem_of_isFunc hf hy)

private theorem eval_map (h : c.Twin i x y) (hi : i ∈ aleph2In M.carrier)
    (hx : x ∈ aleph1In M.carrier) (hy : y ∈ aleph1In M.carrier) (hx0 : x ≠ ∅)
    {ha : Stage M i} (hg : IsGeneric (c.poset ha) G) (hh : IsGeneric (c.poset ha) H)
    (hc : c.Correspond i G H)
    (hs : s ∈ fsRndEvalTree (apply (apply c.e i) x) (genericSet (c.poset ha) G)) :
    twist c.atStage i s ∈ fsRndEvalTree (apply (apply c.e i) y) (genericSet (c.poset ha) H) := by
  obtain ⟨hs, p, hp, hpg⟩ := mem_fsRndEvalTree.mp hs
  have hm := fsDomain_mem (trans aleph2In_mem hi)
  have hf := (c.stage i hi).2.2.1
  have ht := ((mem_funsIn rndBinSeqs_mem (cntSubsetsIn_mem hm)).mp (apply_mem_codomain hf hx)).2
  have hu := ((mem_funsIn rndBinSeqs_mem (cntSubsetsIn_mem hm)).mp (apply_mem_codomain hf hy)).2
  have ht' := twist_mem (d := c.atStage) (i := i) hs
  obtain ⟨q, hq, hl⟩ :=
    h.rows hi hx hy hx0 _ _ (pair_apply_mem_of_isFunc ht hs) _ _ (pair_apply_mem_of_isFunc hu ht')
    ((relabel_iff hs).mpr rfl) p hp
  have hg' := (mem_genericSet hg.subset).mp hpg
  exact mem_fsRndEvalTree.mpr ⟨ht', q, hq, (mem_genericSet hh.subset).mpr
    ((hc p (hg.subset hg') q (Links.stage hl ha (hg.subset hg')) hl).mp hg')⟩

private theorem invariants {T U : ZFSet.{u}} (ht : T ⊆ rndBinSeqs) (hu : U ⊆ rndBinSeqs)
    (h : ∀ s ∈ rndBinSeqs, s ∈ T ↔ twist c.atStage i s ∈ U) :
    (rndIsPrunedTree T ↔ rndIsPrunedTree U) ∧ rndMeas T = rndMeas U := by
  by_cases he : i = c.atStage
  · simp only [twist, he, ↓reduceIte] at h
    exact ⟨flip_pruned_iff ht hu h, flip_meas h⟩
  simp only [twist, he, ↓reduceIte] at h
  have htu : T = U := ZFSet.ext fun s ↦
    ⟨fun hs ↦ (h s (ht hs)).mp hs, fun hs ↦ (h s (hu hs)).mpr hs⟩
  rw [htu]
  exact ⟨Iff.rfl, rfl⟩

theorem Twin.eff (h : c.Twin i x y) (hi : i ∈ aleph2In M.carrier)
    (hx : x ∈ aleph1In M.carrier) (hy : y ∈ aleph1In M.carrier)
    {ha : Stage M i} (hg : IsGeneric (c.poset ha) G) (hh : IsGeneric (c.poset ha) H)
    (hc : c.Correspond i G H) (hs : s ∈ rndBinSeqs) :
    s ∈ fsRndEffTree (apply c.e i) (genericSet (c.poset ha) G) x ↔
      twist c.atStage i s ∈ fsRndEffTree (apply c.e i) (genericSet (c.poset ha) H) y := by
  by_cases hx0 : x = ∅
  · rw [h.1.1.mp hx0, hx0, fsRndEffTree_empty, fsRndEffTree_empty]
    exact iff_of_true hs (twist_mem hs)
  have hy0 := mt h.1.1.mpr hx0
  let T := fsRndEvalTree (apply (apply c.e i) x) (genericSet (c.poset ha) G)
  let U := fsRndEvalTree (apply (apply c.e i) y) (genericSet (c.poset ha) H)
  have he : ∀ t ∈ rndBinSeqs, t ∈ T ↔ twist c.atStage i t ∈ U := by
    intro t ht
    refine ⟨eval_map h hi hx hy hx0 hg hh hc, fun hu ↦ ?_⟩
    simpa only [twist_twist ht] using eval_map h.symm hi hy hx hy0 hh hg hc.symm hu
  obtain ⟨hpr, hm⟩ := invariants (fsRndEvalTree_subset _ _) (fsRndEvalTree_subset _ _) he
  unfold fsRndEffTree
  have hgood : (x ≠ ∅ ∧ rndIsPrunedTree T ∧ 0 < rndMeas T) ↔
      (y ≠ ∅ ∧ rndIsPrunedTree U ∧ 0 < rndMeas U) := by
    rw [hm, hpr]
    exact and_congr (not_congr h.1.1) Iff.rfl
  split
  next h1 => rw [ite_eq_left (hgood.mp h1)]; exact he s hs
  next h1 => rw [ite_eq_right (mt hgood.mpr h1)]; exact iff_of_true hs (twist_mem hs)

end Change

end TopologyByExample.Forcing.RandomEscape
