/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitStacks.Index
public import TopologyByExample.Forcing.OrbitStacks.Recursion
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.NSVTower.CohenTower

/-!
# Simultaneous towers for the branches of a tree

Disjoint intervals of levels give disjoint paths in the tree. Even intervals starting
at the same level have disjoint paths when their starting nodes differ. Thus the
tower construction gives almost disjoint differences in both cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitStacks

open TransitiveModel OrbitTree

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R D π N z j b b' i k t a c a' c' U : ZFSet.{u}}

local notation "W" => aleph1In V

theorem tree (h : Start V R D π N z j) : Tree (index V j) := by
  refine ⟨fun {i k} he ↦ ?_, fun {i k t} he he' ↦ ?_, fun {i k t} he he' hl ↦ ?_⟩
  · obtain ⟨-, -, _, -, _, -, _, -, ha, hi, hk⟩ := pair_mem_pairSep.mp he
    exact hi.lt h hk ha
  · obtain ⟨-, -, _, -, _, -, _, hc, ha, hk, ht⟩ := pair_mem_pairSep.mp he'
    obtain ⟨_, hl, hi⟩ := hk.pred h he
    exact hi.anc h ht hc ((isOrdinal_aleph1In.mem hc).mem_trans hl ha)
  obtain ⟨-, -, _, -, _, -, _, hc, -, -, ht⟩ := pair_mem_pairSep.mp he
  obtain ⟨a, ha, hi⟩ := ht.pred h he
  obtain ⟨d, hd, hk⟩ := ht.pred h he'
  have hd' := isOrdinal_aleph1In.isTransitive _ hc hd
  rcases ((isOrdinal_aleph1In.mem hc).mem ha).mem_trichotomous
      (isOrdinal_aleph1In.mem hd') with hp | rfl | hp
  · exact hi.anc h hk hd' hp
  · have heq := (hi.data h).2.2.symm.trans (hk.data h).2.2
    exact (ZFSet.mem_irrefl _ (heq ▸ hl)).elim
  exact (ZFSet.mem_asymm hl (hk.lt h hi hp)).elim

theorem apart (h : Start V R D π N z j) (hc : c ∈ W) (hc' : c' ∈ W)
    (ha : node b a ∈ N) (ht : node b c ∈ N) (ha' : node b' a' ∈ N) (ht' : node b' c' ∈ N)
    (hp : c ⊆ a' ∨ c' ⊆ a ∨ (a = a' ∧ node b a ≠ node b' a')) :
    Apart W (index V j) (apply j (node b a)) (apply j (node b c))
      (apply j (node b' a')) (apply j (node b' c')) := by
  intro x _ hx hx'
  obtain ⟨d, hd, had, hu, hf⟩ := Number.onPath h (Number.of_node h ha) (Number.of_node h ht) hc hx
  obtain ⟨d', -, had', hu', hf'⟩ :=
    Number.onPath h (Number.of_node h ha') (Number.of_node h ht') hc' hx'
  have he := hf.unique h hf'
  obtain rfl := (ZFSet.pair_inj.mp he).1
  rcases hp with hs | hs | ⟨rfl, hn⟩
  · have hm : a' ∈ c := hu.elim (fun e ↦ e ▸ had') ((isOrdinal_aleph1In.mem hc).mem_trans had' ·)
    exact ZFSet.mem_irrefl _ (hs hm)
  · have hm : a ∈ c' := hu'.elim (fun e ↦ e ▸ had) ((isOrdinal_aleph1In.mem hc').mem_trans had ·)
    exact ZFSet.mem_irrefl _ (hs hm)
  exact hn (agree hd had he)

/-- Any ordinary increasing tower supplies the new parts used in the construction. -/
theorem exists_stacks_of_tower (h : Start V R D π N z j) (hu : U ∈ V)
    (ht : IsIncOmega1TowerIn V U) : ∃ B ∈ V, Stacks V N B := by
  obtain ⟨f, hf, r⟩ := (tree h).exists_run (index_mem h.numbers) hu ht
  have hj := h.numbers
  obtain ⟨B, hb, hbf, he⟩ := exists_selector_of_definable h.nodes (powersetIn_mem omega_mem)
    (P := fun t y ↦ y = apply f (apply j t)) (by zfdef) fun _ hn ↦
      ⟨_, apply_mem_codomain r.func (apply_mem_codomain h.num.1 hn), rfl⟩
  refine ⟨B, hb, hbf, fun {_ _} _ hn ↦ ?_, fun {_ _ _} hl hc ha hn ↦ ?_,
    fun {_ _ _ _ _ _} hl hc hl' hc' ha hn ha' hn' hp ↦ ?_⟩
  · rw [he _ hn]
    exact (r.step (apply_mem_codomain h.num.1 hn)).1
  · rw [he _ ha, he _ hn]
    exact r.inc (tree h) (apply_mem_codomain h.num.1 hn)
      (Number.anc h (Number.of_node h ha) (Number.of_node h hn) hc hl)
  rw [he _ ha, he _ hn, he _ ha', he _ hn']
  exact r.sep (tree h) (apply_mem_codomain h.num.1 hn) (apply_mem_codomain h.num.1 hn')
    (Number.anc h (Number.of_node h ha) (Number.of_node h hn) hc hl)
    (Number.anc h (Number.of_node h ha') (Number.of_node h hn') hc' hl')
    (apart h hc hc' ha hn ha' hn' hp)

/-- Under CH one can assign the towers simultaneously to all branches. -/
theorem exists_stacks (h : Start V R D π N z j) (hc : CHIn V) :
    ∃ B ∈ V, Stacks V N B := by
  obtain ⟨_, hm, ht⟩ := exists_incOmega1Tower_of_ch hc
  exact exists_stacks_of_tower h hm ht

assert_standard_axioms exists_stacks

end TopologyByExample.Forcing.OrbitStacks
